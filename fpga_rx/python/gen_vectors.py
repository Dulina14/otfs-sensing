"""Generate the test data for the FPGA receiver chain (and the SDR TX frame).

Uses the isac_sim scenario (project_5p85: 5.85 GHz, OTFS, UAV with 4 rotors,
clutter, -80 dBm TX->RX leakage) and turns it into what the hardware sees:

  data/tx_frame_sc16.bin  OTFS/CP-OFDM time samples for the SDR replay buffer
                          (int16 I,Q interleaved, 4384 samples per symbol)
  data/rx_in.bin          received ADC samples (14-bit, left-justified to int16,
                          DC offset included) -> DMA -> rx_frontend
  data/ref_in.bin         per symbol and FFT bin: MMSE weight W (x 2^13, complex)
                          and static-cancel gain G (x 2^12), 4 x int16 -> DMA -> csi_est
  data/model_out.bin      expected chain output (range bins x symbols after MTI)
  data/board_params.tcl   register values + DDR addresses for run_on_board.tcl
  data/model_*.png        what the output should look like

Run from this folder:   python gen_vectors.py --symbols 2048
"""
from __future__ import annotations

import argparse
import json
import os
import sys
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))   # fyp2/ -> isac_sim

from isac_sim.config import project_5p85                      # noqa: E402
from isac_sim.target import make_scatterers                   # noqa: E402
from isac_sim.channel import channel_grid                     # noqa: E402
from isac_sim.waveform import make_tx_grid                    # noqa: E402

import rx_model as rm                                          # noqa: E402

FS = 122.88e6
NUSED = 3276
T_SYM = (rm.NFFT + rm.CP_DEFAULT) / FS       # 35.677 us

# DDR layout used by run_on_board.tcl (Zybo: 512 MB at 0x0000_0000)
ADDR_RX = 0x1000_0000
ADDR_REF = 0x1400_0000
ADDR_OUT = 0x1C00_0000


def used_bins():
    """FFT bin of each used subcarrier n = 0..3275 (centred on DC)."""
    return (np.arange(NUSED) - NUSED // 2) % rm.NFFT


def build_scenario(n_sym: int, seed: int):
    s = project_5p85(n_symbols=n_sym, schedule="continuous", seed=seed)
    rng = np.random.default_rng(seed)
    t = np.arange(n_sym) * T_SYM
    scat = make_scatterers(s, t, rng)
    x_tf, _ = make_tx_grid(s, rng)                 # (3276, n_sym), unit power
    theta = channel_grid(s, scat)                  # sqrt(per-RE SNR) units
    return s, rng, x_tf, theta


def ofdm_modulate(grid_used: np.ndarray, cp: int) -> np.ndarray:
    """(3276, n_sym) -> time samples (n_sym*(4096+cp),), orthonormal IFFT."""
    n_sym = grid_used.shape[1]
    full = np.zeros((rm.NFFT, n_sym), dtype=np.complex128)
    full[used_bins(), :] = grid_used
    t = np.fft.ifft(full, axis=0, norm="ortho")
    t = np.vstack([t[-cp:], t])
    return t.T.reshape(-1)


def quantise_iq(x: np.ndarray, bits: int, left_justify: int = 0):
    fs = (1 << (bits - 1)) - 1
    i = np.clip(np.round(x.real), -fs - 1, fs).astype(np.int64) << left_justify
    q = np.clip(np.round(x.imag), -fs - 1, fs).astype(np.int64) << left_justify
    return i, q


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--symbols", type=int, default=2048, help="OFDM symbols (2803 = 0.1 s CPI)")
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--adc-dbfs", type=float, default=-18.0, help="RMS level at the ADC")
    ap.add_argument("--dc", type=float, nargs=2, default=[40.0, -25.0], help="ADC DC offset (14-bit LSB)")
    ap.add_argument("--lam", type=float, default=1.0, help="MMSE regularisation lambda")
    ap.add_argument("--window", choices=["hann", "none"], default="hann")
    ap.add_argument("--r-keep", type=int, default=256)
    ap.add_argument("--leak-shift", type=int, default=6)
    ap.add_argument("--mti-shift", type=int, default=7)
    ap.add_argument("--out", default=os.path.join(HERE, "..", "data"))
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    t0 = time.time()
    n_sym = a.symbols

    # ---------------- scenario -> TX grid and received TF grid ----------------
    s, rng, x_tf, theta = build_scenario(n_sym, a.seed)
    print(s.summary())
    print(f"symbols: {n_sym}  ({n_sym * T_SYM * 1e3:.1f} ms CPI, PRF {1 / T_SYM / 1e3:.2f} kHz)")

    # ---------------- TX frame for the SDR replay buffer ----------------
    tx = ofdm_modulate(x_tf, rm.CP_DEFAULT)
    tx_scale = 10 ** (-15 / 20) * 32767 / np.sqrt(np.mean(np.abs(tx) ** 2))   # -15 dBFS RMS
    ti, tq = quantise_iq(tx * tx_scale, 16)
    rm.write_samples(os.path.join(a.out, "tx_frame_sc16.bin"), ti, tq)

    # ---------------- RX: channel, noise, ADC ----------------
    y_tf = x_tf * theta                                     # noise-free grid (per-RE units)
    rx = ofdm_modulate(y_tf, rm.CP_DEFAULT)
    rx = rx + (rng.standard_normal(rx.shape) + 1j * rng.standard_normal(rx.shape)) / np.sqrt(2)
    adc_scale = 10 ** (a.adc_dbfs / 20) * 8191 / np.sqrt(np.mean(np.abs(rx) ** 2))
    rx_adc = rx * adc_scale + (a.dc[0] + 1j * a.dc[1])
    ri, rq = quantise_iq(rx_adc, 14, left_justify=2)          # AD9648 14-bit -> int16
    rm.write_samples(os.path.join(a.out, "rx_in.bin"), ri, rq)
    noise_lsb = adc_scale * 4                                 # thermal noise RMS in int16 LSB
    print(f"ADC: RMS {a.adc_dbfs} dBFS, thermal noise {20*np.log10(adc_scale/8191):.1f} dBFS "
          f"({noise_lsb:.0f} LSB int16)")

    # ---------------- reference stream: MMSE weight W and static-cancel gain G ----------------
    win = np.hanning(NUSED) if a.window == "hann" else np.ones(NUSED)
    win = win / win.mean()
    w_tf = np.conj(x_tf) / (np.abs(x_tf) ** 2 + a.lam) * win[:, None]
    D = np.zeros((n_sym, rm.NFFT), dtype=np.complex128)
    W = np.zeros((n_sym, rm.NFFT), dtype=np.complex128)
    D[:, used_bins()] = x_tf.T
    W[:, used_bins()] = w_tf.T
    W[:, 0] = 0          # null the DC bin: a zero-IF receiver's DC residual lives there
    wr, wi = quantise_iq(W * 8192, 16)
    rho = np.real(D * (wr + 1j * wi)) / 8192.0                 # what the static part looks like in Q
    G = rm.static_gain(rho, a.leak_shift)
    g_q = np.clip(np.round(G * 4096), -32768, 32767).astype(np.int64)
    rm.write_ref(os.path.join(a.out, "ref_in.bin"), wr, wi, g_q)
    print(f"ref: |W| clipped {np.mean(np.abs(W*8192) > 32767)*100:.3f} %, "
          f"G clipped {np.mean(np.abs(G*4096) > 32767)*100:.3f} %")

    # ---------------- choose csi_shift: CSI noise RMS about 2^10 ----------------
    cfg = rm.ChainCfg(leak_shift=a.leak_shift, mti_shift=a.mti_shift, r_keep=a.r_keep,
                      pkt_syms=n_sym)
    # thermal noise per FFT bin after the 1/4096 FFT, times RMS of W
    noise_bin = noise_lsb * 64 / 2 ** cfg.fft1_shift
    w_rms = np.sqrt(np.mean(np.abs(wr[:, used_bins()] + 1j * wi[:, used_bins()]) ** 2))
    cfg.csi_shift = int(np.clip(np.round(np.log2(noise_bin * w_rms / 1024)), 0, 31))
    print(f"noise per FFT bin {noise_bin:.1f} LSB, W RMS {w_rms:.0f} -> csi_shift = {cfg.csi_shift}")

    # ---------------- bit-accurate model ----------------
    print("running the chain model (front end is a per-sample loop, ~10 s per 1000 symbols) ...")
    res = rm.run_chain(ri, rq, wr, wi, g_q, cfg)
    out = res["out"]
    print("saturation flags:", res["flags"])
    o = np.empty(out.size * 2, dtype="<i2")
    o[0::2], o[1::2] = out.real.reshape(-1), out.imag.reshape(-1)
    o.tofile(os.path.join(a.out, "model_out.bin"))

    # ---------------- parameters for the board script ----------------
    rx_bytes = len(ri) * 4
    ref_bytes = wr.size * 8
    out_bytes = out.size * 4
    assert ADDR_RX + rx_bytes <= ADDR_REF, "rx_in too large for the DDR layout"
    assert ADDR_REF + ref_bytes <= ADDR_OUT, "ref_in too large for the DDR layout"
    f1 = rm.schedule_word([2, 2, 2, 2, 1, 1], fwd=True)
    f2 = rm.schedule_word([2] * 6, fwd=False)
    with open(os.path.join(a.out, "board_params.tcl"), "w") as f:
        f.write("# generated by gen_vectors.py - do not edit\n")
        f.write(f"set N_SYM      {n_sym}\n")
        f.write(f"set RX_BYTES   {rx_bytes}\n")
        f.write(f"set REF_BYTES  {ref_bytes}\n")
        f.write(f"set OUT_BYTES  {out_bytes}\n")
        f.write(f"set RX_SYM_BYTES  {(rm.NFFT + cfg.cp_len) * 4}\n")
        f.write(f"set REF_SYM_BYTES {rm.NFFT * 8}\n")
        f.write(f"set ADDR_RX    0x{ADDR_RX:08X}\n")
        f.write(f"set ADDR_REF   0x{ADDR_REF:08X}\n")
        f.write(f"set ADDR_OUT   0x{ADDR_OUT:08X}\n")
        f.write(f"set REG_CTRL_RUN   0x{cfg.ctrl_word(0):X}\n")
        f.write(f"set REG_CTRL_RESET 0x{cfg.ctrl_word(1):X}\n")
        for k in ["start_skip", "cp_len", "dc_shift", "leak_shift", "csi_shift", "r_keep",
                  "mti_shift", "pkt_syms"]:
            f.write(f"set REG_{k.upper():<11s}{getattr(cfg, k)}\n")
        f.write(f"set REG_FFT1_CFG   0x{f1:04X}\n")
        f.write(f"set REG_FFT2_CFG   0x{f2:04X}\n")
    meta = dict(cfg=cfg.as_dict(), n_sym=n_sym, seed=a.seed, lam=a.lam, window=a.window,
                adc_dbfs=a.adc_dbfs, t_sym=T_SYM, fc=s.fc, range_bin_m=299792458 / (2 * rm.NFFT * 30e3),
                target_range_m=s.range_m, flags=res["flags"])
    with open(os.path.join(a.out, "meta.json"), "w") as f:
        json.dump(meta, f, indent=2)

    # ---------------- plots ----------------
    try:
        from analyze import plot_output
        plot_output(out, meta, os.path.join(a.out, "model"), title="Python model")
    except Exception as e:     # plotting is optional
        print("plotting skipped:", e)
    print(f"files written to {os.path.abspath(a.out)}  ({time.time() - t0:.0f} s)")


if __name__ == "__main__":
    main()

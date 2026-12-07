"""Check and visualise the receiver-chain output (from the board or the model).

    python analyze.py                       # plots the model output only
    python analyze.py --board ../data/out.bin

With --board, the board output is compared with data/model_out.bin, then the
same plots are made for the board data:
  *_range_time.png     |range profile| vs slow time (after MTI)
  *_range_doppler.png  range-Doppler map
  *_spectrogram.png    STFT of the UAV range bin (body + micro-Doppler) and
                       the rotor part after NSP + SET (isac_sim)
"""
from __future__ import annotations

import argparse
import json
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))

import rx_model as rm   # noqa: E402


def settle_symbols(meta):
    cfg = meta["cfg"]
    return min(meta["n_sym"] // 3, 4 * (1 << max(cfg["leak_shift"], cfg["mti_shift"])))


def target_bin(out, meta, min_m=2.0):
    s0 = settle_symbols(meta)
    p = np.mean(np.abs(out[s0:]) ** 2, axis=0)
    k0 = int(np.ceil(min_m / meta["range_bin_m"]))
    return k0 + int(np.argmax(p[k0:]))


def plot_output(out, meta, prefix, title=""):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    t_sym = meta["t_sym"]
    dr = meta["range_bin_m"]
    n_sym, R = out.shape
    s0 = settle_symbols(meta)
    k = target_bin(out, meta)
    rng_m = np.arange(R) * dr

    # range-time
    p = 20 * np.log10(np.abs(out) + 1e-3)
    fig, ax = plt.subplots(figsize=(8, 4.5))
    im = ax.imshow(p.T, aspect="auto", origin="lower", cmap="viridis",
                   extent=[0, n_sym * t_sym * 1e3, 0, R * dr], vmin=p.max() - 60, vmax=p.max())
    ax.axvline(s0 * t_sym * 1e3, color="w", ls="--", lw=0.8)
    ax.set_xlabel("slow time [ms]  (dashed: estimators settled)")
    ax.set_ylabel("range [m]")
    ax.set_title(f"{title}: range profile after MTI (target bin {k} = {k*dr:.1f} m)")
    fig.colorbar(im, label="dB")
    fig.tight_layout(); fig.savefig(prefix + "_range_time.png", dpi=130); plt.close(fig)

    # range-Doppler
    x = out[s0:]
    w = np.hanning(x.shape[0])[:, None]
    rd = np.fft.fftshift(np.fft.fft(x * w, axis=0), axes=0)
    f = np.fft.fftshift(np.fft.fftfreq(x.shape[0], t_sym))
    pr = 20 * np.log10(np.abs(rd) + 1e-3)
    fig, ax = plt.subplots(figsize=(8, 4.5))
    im = ax.imshow(pr, aspect="auto", origin="lower", cmap="viridis",
                   extent=[0, R * dr, f[0] / 1e3, f[-1] / 1e3], vmin=pr.max() - 60, vmax=pr.max())
    ax.set_xlim(0, min(R * dr, 4 * meta["target_range_m"]))
    ax.set_xlabel("range [m]"); ax.set_ylabel("Doppler [kHz]")
    ax.set_title(f"{title}: range-Doppler map")
    fig.colorbar(im, label="dB")
    fig.tight_layout(); fig.savefig(prefix + "_range_doppler.png", dpi=130); plt.close(fig)

    # spectrogram of the target bin (+ rotor extraction with isac_sim if available)
    sig = out[s0:, k]
    fs = 1 / t_sym
    panels = [("target bin (STFT)", sig)]
    try:
        from isac_sim.pipeline import extract_rotor
        rot = extract_rotor(sig, fs, method="amfm")["final"]
        panels.append(("rotor after NSP", rot))
    except Exception as e:
        print("rotor extraction skipped:", e)
    from isac_sim.tfa import stft, set_transform
    fig, axs = plt.subplots(1, len(panels) + 1, figsize=(5 * (len(panels) + 1), 4.2), squeeze=False)
    for ax, (name, xx) in zip(axs[0], panels):
        tf = stft(xx, fs, win_s=2.5e-3, nfft=256, hop=4)
        ax.imshow(tf.db(-50), aspect="auto", origin="lower", cmap="jet",
                  extent=[tf.t[0] * 1e3, tf.t[-1] * 1e3, tf.f[0] / 1e3, tf.f[-1] / 1e3])
        ax.set_title(name); ax.set_xlabel("time [ms]"); ax.set_ylabel("Doppler [kHz]")
    st = set_transform(panels[-1][1], fs, win_s=2.5e-3, nfft=256, hop=4)
    ax = axs[0][-1]
    ax.imshow(st.db(-50), aspect="auto", origin="lower", cmap="jet",
              extent=[st.t[0] * 1e3, st.t[-1] * 1e3, st.f[0] / 1e3, st.f[-1] / 1e3])
    ax.set_title(f"SET of '{panels[-1][0]}'"); ax.set_xlabel("time [ms]")
    fig.suptitle(f"{title}: micro-Doppler at {k*dr:.1f} m")
    fig.tight_layout(); fig.savefig(prefix + "_spectrogram.png", dpi=130); plt.close(fig)
    print(f"plots: {prefix}_*.png   (target bin {k}, {k*dr:.1f} m)")


def compare(board, model, meta):
    """Board vs model. The Xilinx FFT cores round after every stage and numpy does not,
    so the match is not bit-exact: expect about 20 dB over the whole map (the output is
    mostly noise, and rounding noise is ~20 dB below it) and > 30 dB on the UAV bin."""
    n = min(len(board), len(model))
    b, m = board[:n], model[:n]
    s0 = settle_symbols(meta)
    k = target_bin(m, meta)

    def snr(x, e):
        return 10 * np.log10(np.sum(np.abs(x) ** 2) / max(np.sum(np.abs(e) ** 2), 1e-12))
    err = b - m
    s_all, s_tgt = snr(m[s0:], err[s0:]), snr(m[s0:, k], err[s0:, k])
    print(f"compared {n} symbols (after {s0} settling symbols): SNR whole map {s_all:.1f} dB, "
          f"UAV bin {k} {s_tgt:.1f} dB, max |error| {np.max(np.abs(err[s0:])):.0f} LSB, "
          f"identical samples {np.mean(err == 0) * 100:.1f} %")
    ok = s_all > 15 and s_tgt > 25
    print("PASS" if ok else "CHECK: board and model differ more than FFT rounding explains")
    return ok


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default=os.path.join(HERE, "..", "data"))
    ap.add_argument("--board", default=None, help="out.bin read back from the board")
    a = ap.parse_args()
    meta = json.load(open(os.path.join(a.data, "meta.json")))
    R = meta["cfg"]["r_keep"]
    model = rm.read_output(os.path.join(a.data, "model_out.bin"), R)
    if a.board is None:
        plot_output(model, meta, os.path.join(a.data, "model"), "Python model")
        return
    board = rm.read_output(a.board, R)
    compare(board, model, meta)
    plot_output(board, meta, os.path.join(a.data, "board"), "FPGA (Zybo)")


if __name__ == "__main__":
    main()

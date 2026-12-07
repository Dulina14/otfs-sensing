"""Bit-accurate model of the FPGA sensing receiver chain (fpga_rx/rtl).

    ADC samples -> rx_frontend (DC removal, CP removal)
                -> FFT 4096 (Xilinx xfft, scaled 1/4096)          [float model, ~1 LSB]
                -> csi_est (MMSE weight + static-channel cancel)   [bit-exact]
                -> IFFT 4096 (Xilinx xfft, scaled 1/4096)         [float model, ~1 LSB]
                -> range_mti (keep R_KEEP bins, MTI, framing)      [bit-exact]

The custom RTL blocks are modelled bit for bit (same integer arithmetic,
rounding and saturation), so the iverilog/xsim testbenches compare exactly.
The Xilinx FFT cores are modelled with numpy (the IP rounds after every stage,
so hardware and model differ by about 1 LSB there).

Integer conventions (match the RTL):
  sample word  = {Q[31:16], I[15:0]}            int16 pairs, I first in memory
  ref word     = {0, G, W_im, W_re}             4 x int16, W_re first in memory
  >>  on numpy int64 is an arithmetic (floor) shift, same as Verilog >>>
"""
from __future__ import annotations

from dataclasses import dataclass, asdict

import numpy as np

NFFT = 4096
LB = 12
CP_DEFAULT = 288
LF = 8          # csi_est: fractional bits of the running-mean accumulator A
QW = 28         # csi_est: width of Q fed to the accumulator
AW = 36         # csi_est: accumulator width
MF = 8          # range_mti: fractional bits of the clutter map
CW = 26         # range_mti: clutter-map width


@dataclass
class ChainCfg:
    dc_bypass: int = 0
    dc_shift: int = 14
    start_skip: int = 0
    cp_len: int = CP_DEFAULT
    leak_en: int = 1
    leak_shift: int = 6
    csi_shift: int = 6
    r_keep: int = 256
    mti_bypass: int = 0
    mti_shift: int = 7
    pkt_syms: int = 1024
    fft1_shift: int = 10          # total shift of the forward FFT schedule [2,2,2,2,1,1]
    fft2_shift: int = 12          # total shift of the range IFFT schedule

    def ctrl_word(self, soft_reset: int) -> int:
        return (soft_reset & 1) | (self.dc_bypass << 1) | (self.leak_en << 2) | (self.mti_bypass << 3)

    def as_dict(self):
        return asdict(self)


# ----------------------------------------------------------------------------- helpers
def rnd(x, s):
    """Round-half-up arithmetic right shift (RTL function rnd)."""
    x = np.asarray(x, dtype=np.int64)
    if s == 0:
        return x
    return (x + (np.int64(1) << (s - 1))) >> s


def sat(x, bits):
    lo, hi = -(1 << (bits - 1)), (1 << (bits - 1)) - 1
    x = np.asarray(x, dtype=np.int64)
    return np.clip(x, lo, hi), np.any((x < lo) | (x > hi))


def wrap(x, bits):
    x = np.asarray(x, dtype=np.int64) & ((1 << bits) - 1)
    return np.where(x >= (1 << (bits - 1)), x - (1 << bits), x)


def gear(n, lim):
    """min(lim, floor(log2(n+1))), n = symbols since reset (saturates at 65535)."""
    n = min(n, 0xFFFF)
    return min(lim, (n + 1).bit_length() - 1)


def schedule_word(shifts, fwd: bool) -> int:
    """FFT config word: bit0 = FWD_INV, bits[12:1] = SCALE_SCH (stage 0 in the LSBs)."""
    sch = 0
    for i, s in enumerate(shifts):
        sch |= (s & 3) << (2 * i)
    return (sch << 1) | (1 if fwd else 0)


# ----------------------------------------------------------------------------- blocks
def frontend(i16: np.ndarray, q16: np.ndarray, cfg: ChainCfg):
    """rx_frontend.v. Returns (I, Q) arrays of shape (n_sym, NFFT) and a saturation flag."""
    n = len(i16)
    acc_i = acc_q = 0
    sh = cfg.dc_shift
    out_i = np.empty(n, dtype=np.int64)
    out_q = np.empty(n, dtype=np.int64)
    xi_l = i16.astype(np.int64).tolist()
    xq_l = q16.astype(np.int64).tolist()
    keep = np.zeros(n, dtype=bool)
    sym_len = cfg.cp_len + NFFT
    skip = cfg.start_skip
    pos = 0
    satf = False
    for idx in range(n):
        xi, xq = xi_l[idx], xq_l[idx]
        dci, dcq = acc_i >> sh, acc_q >> sh
        if cfg.dc_bypass:
            di, dq = xi, xq
        else:
            di, dq = xi - dci, xq - dcq
        acc_i += xi - dci
        acc_q += xq - dcq
        if skip:
            skip -= 1
            continue
        if pos >= cfg.cp_len:
            if di > 32767 or di < -32768 or dq > 32767 or dq < -32768:
                satf = True
            out_i[idx] = min(max(di, -32768), 32767)
            out_q[idx] = min(max(dq, -32768), 32767)
            keep[idx] = True
        pos = 0 if pos == sym_len - 1 else pos + 1
    oi, oq = out_i[keep], out_q[keep]
    n_sym = len(oi) // NFFT
    return oi[: n_sym * NFFT].reshape(n_sym, NFFT), oq[: n_sym * NFFT].reshape(n_sym, NFFT), satf


def xfft_model(re, im, fwd: bool, total_shift: int):
    """Xilinx xfft (scaled, unnormalised DFT then 2^-total_shift), rounded to int16."""
    x = re.astype(np.float64) + 1j * im.astype(np.float64)
    if fwd:
        y = np.fft.fft(x, axis=-1)
    else:
        y = np.fft.ifft(x, axis=-1) * x.shape[-1]
    y = y / 2.0 ** total_shift
    yr, s1 = sat(np.round(y.real), 16)
    yi, s2 = sat(np.round(y.imag), 16)
    return yr, yi, bool(s1 or s2)


def csi_est(yr, yi, wr, wi, g, cfg: ChainCfg):
    """csi_est.v, bit-exact. Inputs (n_sym, NFFT) int arrays: Y, W (complex), G (real)."""
    n_sym = yr.shape[0]
    Ar = np.zeros(NFFT, dtype=np.int64)
    Ai = np.zeros(NFFT, dtype=np.int64)
    out_r = np.empty((n_sym, NFFT), dtype=np.int64)
    out_i = np.empty((n_sym, NFFT), dtype=np.int64)
    satf = False
    for m in range(n_sym):
        Yr, Yi = yr[m].astype(np.int64), yi[m].astype(np.int64)
        Wr, Wi = wr[m].astype(np.int64), wi[m].astype(np.int64)
        G = g[m].astype(np.int64)
        qsr = rnd(Yr * Wr - Yi * Wi, cfg.csi_shift)
        qsi = rnd(Yr * Wi + Yi * Wr, cfg.csi_shift)
        qar, s1 = sat(qsr, QW)
        qai, s2 = sat(qsi, QW)
        aqr, _ = sat(Ar >> LF, 25)
        aqi, _ = sat(Ai >> LF, 25)
        if cfg.leak_en:
            cr, ci = qsr - rnd(aqr * G, 12), qsi - rnd(aqi * G, 12)
        else:
            cr, ci = qsr, qsi
        o_r, s3 = sat(cr, 16)
        o_i, s4 = sat(ci, 16)
        ge = gear(m, cfg.leak_shift)
        Ar = wrap(Ar + (((qar << LF) - Ar) >> ge), AW)
        Ai = wrap(Ai + (((qai << LF) - Ai) >> ge), AW)
        out_r[m], out_i[m] = o_r, o_i
        if m >= (1 << cfg.leak_shift):               # RTL ignores the start-up transient
            satf |= bool(s1 or s2 or s3 or s4)
    return out_r, out_i, satf


def static_gain(rho: np.ndarray, leak_shift: int) -> np.ndarray:
    """Offline part of the static canceller: G_n = rho_n / B_(n-1), where B is the
    running mean of rho with the same gear schedule as the hardware accumulator.
    rho: (n_sym, NFFT) real. Returns G (float); G_0 = 0, guard bins (B = 0) -> 0."""
    n_sym = rho.shape[0]
    G = np.zeros_like(rho)
    B = np.zeros(rho.shape[1])
    for m in range(n_sym):
        if m > 0:
            with np.errstate(divide="ignore", invalid="ignore"):
                G[m] = np.where(B > 1e-12, rho[m] / B, 0.0)
        B = B + (rho[m] - B) / 2.0 ** gear(m, leak_shift)
    return G


def range_mti(xr, xi, cfg: ChainCfg):
    """range_mti.v, bit-exact. Inputs (n_sym, NFFT); outputs (n_sym, r_keep)."""
    R = cfg.r_keep
    n_sym = xr.shape[0]
    Cr = np.zeros(R, dtype=np.int64)
    Ci = np.zeros(R, dtype=np.int64)
    out_r = np.empty((n_sym, R), dtype=np.int64)
    out_i = np.empty((n_sym, R), dtype=np.int64)
    satf = False
    for m in range(n_sym):
        x_r = xr[m, :R].astype(np.int64)
        x_i = xi[m, :R].astype(np.int64)
        if cfg.mti_bypass:
            y_r, y_i = x_r, x_i
        else:
            y_r, y_i = x_r - (Cr >> MF), x_i - (Ci >> MF)
        g = gear(m, cfg.mti_shift)
        Cr = wrap(Cr + (((x_r << MF) - Cr) >> g), CW)
        Ci = wrap(Ci + (((x_i << MF) - Ci) >> g), CW)
        o_r, s1 = sat(y_r, 16)
        o_i, s2 = sat(y_i, 16)
        out_r[m], out_i[m] = o_r, o_i
        satf |= bool(s1 or s2)
    return out_r, out_i, satf


# ----------------------------------------------------------------------------- file I/O
def read_samples(path):
    """int16 interleaved I,Q -> (I, Q)."""
    a = np.fromfile(path, dtype="<i2")
    return a[0::2].astype(np.int64), a[1::2].astype(np.int64)


def write_samples(path, i, q):
    a = np.empty(2 * len(i), dtype="<i2")
    a[0::2], a[1::2] = i, q
    a.tofile(path)


def read_ref(path):
    """4 x int16 per bin: W_re, W_im, G, 0 -> arrays (n_sym, NFFT)."""
    a = np.fromfile(path, dtype="<i2").astype(np.int64).reshape(-1, NFFT, 4)
    return a[..., 0], a[..., 1], a[..., 2]


def write_ref(path, wr, wi, g):
    a = np.stack([wr, wi, g, np.zeros_like(g)], axis=-1).astype("<i2")
    a.tofile(path)


def read_output(path, r_keep):
    a = np.fromfile(path, dtype="<i2").astype(np.int64)
    n = len(a) // (2 * r_keep)
    a = a[: n * 2 * r_keep]
    return (a[0::2] + 1j * a[1::2]).reshape(n, r_keep)


# ----------------------------------------------------------------------------- whole chain
def run_chain(i16, q16, wr, wi, g, cfg: ChainCfg, keep_intermediate=False):
    fe_i, fe_q, s_fe = frontend(i16, q16, cfg)
    n_sym = min(fe_i.shape[0], wr.shape[0])
    fe_i, fe_q = fe_i[:n_sym], fe_q[:n_sym]
    y_r, y_i, s_f1 = xfft_model(fe_i, fe_q, True, cfg.fft1_shift)
    c_r, c_i, s_csi = csi_est(y_r, y_i, wr[:n_sym], wi[:n_sym], g[:n_sym], cfg)
    r_r, r_i, s_f2 = xfft_model(c_r, c_i, False, cfg.fft2_shift)
    o_r, o_i, s_mti = range_mti(r_r, r_i, cfg)
    flags = dict(fe_sat=s_fe, fft1_sat=s_f1, csi_sat=s_csi, fft2_sat=s_f2, mti_sat=s_mti)
    out = dict(out=o_r + 1j * o_i, flags=flags)
    if keep_intermediate:
        out.update(fe=(fe_i, fe_q), fft1=(y_r, y_i), csi=(c_r, c_i), rng=(r_r, r_i))
    return out

"""Time-frequency analysis: STFT spectrogram and the synchroextracting transform (SET).

SET (Yu, Yu & Xu, IEEE TIE 2017; paper Sec. III-C):
  1. STFT G(t, w) with window g
  2. instantaneous-frequency estimate  w0(t, w) = w - Im{ G_g'(t, w) / G(t, w) }
     (G_g' = STFT with the window derivative; equivalent to eq. 38 but exact)
  3. keep G only where w0(t, w) falls in bin w (the "synchroextracting operator")
"""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np
from numpy.lib.stride_tricks import sliding_window_view


@dataclass
class TFR:
    S: np.ndarray       # (n_freq, n_time) complex
    f: np.ndarray       # (n_freq,) Hz, ascending (fftshifted)
    t: np.ndarray       # (n_time,) s

    def db(self, floor_db: float = -80):
        p = np.abs(self.S) ** 2
        p = p / (p.max() + 1e-300)
        return np.maximum(10 * np.log10(p + 1e-300), floor_db)


def _gauss(win_len: int, sigma: float):
    n = np.arange(win_len) - (win_len - 1) / 2
    g = np.exp(-0.5 * (n / sigma) ** 2)
    dg = -n / sigma ** 2 * g          # derivative w.r.t. sample index
    return g, dg


def stft(x: np.ndarray, fs: float, win_s: float = 2.5e-3, nfft: int = 256, hop: int = 1,
         return_deriv: bool = False):
    """Centred, two-sided STFT with a Gaussian window (sigma = win_s / 6 ... support ~ win_s)."""
    x = np.asarray(x, dtype=complex)
    L = max(8, int(round(win_s * fs)) | 1)          # odd length
    sigma = L / 6.0
    g, dg = _gauss(L, sigma)
    nfft = max(nfft, L)
    pad = L // 2
    xp = np.pad(x, (pad, pad))
    frames = sliding_window_view(xp, L)[::hop]       # (n_time, L)
    S = np.fft.fftshift(np.fft.fft(frames * g, n=nfft, axis=1), axes=1).T
    f = np.fft.fftshift(np.fft.fftfreq(nfft, 1 / fs))
    t = np.arange(0, len(x), hop) / fs
    tfr = TFR(S, f, t[: S.shape[1]])
    if not return_deriv:
        return tfr
    Sd = np.fft.fftshift(np.fft.fft(frames * dg, n=nfft, axis=1), axes=1).T
    return tfr, Sd


def instantaneous_frequency(x: np.ndarray, fs: float, **kw):
    """IF estimate per TF cell. For a tone e^{j w0 n}: G_g'/G = -j (w0 - w),
    hence w0 = w - Im(G_g'/G). The frame reference offset cancels in the ratio."""
    tfr, Sd = stft(x, fs, return_deriv=True, **kw)
    with np.errstate(divide="ignore", invalid="ignore"):
        ratio = Sd / tfr.S
    f_hat = tfr.f[:, None] - fs / (2 * np.pi) * np.imag(ratio)
    return tfr, f_hat


def set_transform(x: np.ndarray, fs: float, win_s: float = 2.5e-3, nfft: int = 256, hop: int = 1,
                  rel_threshold: float = 1e-3) -> TFR:
    """Synchroextracting transform."""
    tfr, f_hat = instantaneous_frequency(x, fs, win_s=win_s, nfft=nfft, hop=hop)
    df = tfr.f[1] - tfr.f[0]
    mag = np.abs(tfr.S)
    keep = (np.abs(f_hat - tfr.f[:, None]) < df / 2) & (mag > rel_threshold * mag.max())
    return TFR(np.where(keep, tfr.S, 0), tfr.f, tfr.t)

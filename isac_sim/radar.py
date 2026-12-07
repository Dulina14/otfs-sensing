"""Sensing processing on the received TF grid (paper Sec. III-A and Fig. 4 block 1)."""
from __future__ import annotations

import numpy as np
from scipy.ndimage import uniform_filter

from .config import C, Scenario


def remove_data(y: np.ndarray, x: np.ndarray, method: str = "divide", snr_re: float = 1.0) -> np.ndarray:
    """Remove the known transmitted symbols to obtain the CSI grid.

    divide  : Y / X                      (paper eq. 16; zero-forcing)
    matched : Y X* / E|X|^2              (matched filter; best for OTFS TF symbols)
    wiener  : Y X* / (|X|^2 + 1/snr_re)  (regularised division)
    """
    if method == "divide":
        return y / x
    if method == "matched":
        return y * np.conj(x) / np.mean(np.abs(x) ** 2)
    if method == "wiener":
        return y * np.conj(x) / (np.abs(x) ** 2 + 1.0 / snr_re)
    raise ValueError(f"unknown estimator {method!r}")


def cancel_static(y: np.ndarray, x: np.ndarray) -> np.ndarray:
    """Remove zero-Doppler returns (static clutter + TX leakage) BEFORE data removal.

    Per subcarrier, the static channel is estimated by least squares over the CPI,
    h_s[n] = sum_m Y X* / sum_m |X|^2, and its contribution X h_s is subtracted.
    This matters for OTFS: its TF symbols are Gaussian-like, so with a matched
    filter strong static returns leave a data-dependent 'self-noise' floor that is
    white in slow time and cannot be removed afterwards by MTI or NSP.
    """
    h = np.sum(y * np.conj(x), axis=1, keepdims=True) / np.sum(np.abs(x) ** 2, axis=1, keepdims=True)
    return y - x * h


def range_profiles(csi: np.ndarray, window: str = "none") -> np.ndarray:
    """TRM = IDFT along subcarriers (paper eq. 17-18). Row k <-> range k*dR."""
    N = csi.shape[0]
    if window == "hann":
        w = np.hanning(N).astype(np.float32)
        csi = csi * (w / w.mean())[:, None]
    elif window != "none":
        raise ValueError(window)
    return np.fft.ifft(csi, axis=0)


def range_axis(s: Scenario) -> np.ndarray:
    return np.arange(s.n_subcarriers) * C / (2 * s.n_subcarriers * s.scs)


def range_doppler_map(trm: np.ndarray, max_bin: int | None = None, window: bool = True):
    """FFT along slow time (assumes uniform slow time). Returns RD power map
    (range bins x Doppler bins, Doppler fftshifted)."""
    x = trm[:max_bin] if max_bin else trm
    M = x.shape[1]
    w = np.hanning(M) if window else np.ones(M)
    rd = np.fft.fftshift(np.fft.fft(x * w[None, :], axis=1), axes=1)
    return np.abs(rd) ** 2


def mti(trm: np.ndarray) -> np.ndarray:
    """Zero-Doppler notch: subtract the slow-time mean of every range bin."""
    return trm - trm.mean(axis=1, keepdims=True)


def find_target_bin(trm: np.ndarray, s: Scenario, min_range_m: float = 2.0, use_mti: bool = True) -> int:
    """Peak range bin after (optional) MTI, ignoring the leakage region near 0 m."""
    x = mti(trm) if use_mti else trm
    p = np.mean(np.abs(x) ** 2, axis=1)
    k0 = int(np.ceil(min_range_m / s.range_resolution))
    return k0 + int(np.argmax(p[k0:]))


def ca_cfar_2d(power: np.ndarray, guard=(2, 2), train=(8, 8), pfa: float = 1e-6):
    """Simple 2-D cell-averaging CFAR. Returns boolean detection mask."""
    g0, g1 = guard
    t0, t1 = train
    big = uniform_filter(power, size=(2 * (g0 + t0) + 1, 2 * (g1 + t1) + 1), mode="wrap")
    small = uniform_filter(power, size=(2 * g0 + 1, 2 * g1 + 1), mode="wrap")
    n_big = (2 * (g0 + t0) + 1) * (2 * (g1 + t1) + 1)
    n_small = (2 * g0 + 1) * (2 * g1 + 1)
    n_train = n_big - n_small
    noise = (big * n_big - small * n_small) / n_train
    alpha = n_train * (pfa ** (-1.0 / n_train) - 1)
    return power > alpha * noise

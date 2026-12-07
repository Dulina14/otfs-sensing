"""Transmit resource grids: OFDM (QAM per RE) and ISFFT-based OTFS."""
from __future__ import annotations

import numpy as np

from .config import Scenario


def qam(order: int, shape, rng: np.random.Generator) -> np.ndarray:
    """Unit-average-power square QAM symbols (order 4, 16, 64, ...)."""
    m = int(round(np.sqrt(order)))
    if m * m != order:
        raise ValueError("square QAM only")
    levels = np.arange(-(m - 1), m, 2, dtype=float)
    i = rng.choice(levels, size=shape)
    q = rng.choice(levels, size=shape)
    scale = np.sqrt(2 * (order - 1) / 3)
    return (i + 1j * q) / scale


def isfft(x_dd: np.ndarray) -> np.ndarray:
    """ISFFT: DD grid (delay l along axis 0, Doppler k along axis 1) -> TF grid
    (subcarrier along axis 0, symbol along axis 1).
    X_TF[m, n] = 1/sqrt(MN) sum_k sum_l X_DD[l, k] exp(j2pi(nk/N - ml/M))."""
    return np.fft.fft(np.fft.ifft(x_dd, axis=1, norm="ortho"), axis=0, norm="ortho")


def sfft(x_tf: np.ndarray) -> np.ndarray:
    """SFFT, inverse of :func:`isfft`."""
    return np.fft.fft(np.fft.ifft(x_tf, axis=0, norm="ortho"), axis=1, norm="ortho")


def make_tx_grid(s: Scenario, rng: np.random.Generator):
    """Return (X_tf, X_dd_frames). X_tf has shape (n_subcarriers, n_symbols)."""
    N, M = s.n_subcarriers, s.n_symbols
    if s.waveform == "ofdm":
        x = qam(s.qam_order, (N, M), rng).astype(np.complex64)
        return x, None
    if s.waveform == "otfs":
        F = s.otfs_frame_symbols
        n_frames = int(np.ceil(M / F))
        x_dd = qam(s.qam_order, (N, n_frames * F), rng)
        x_tf = np.empty_like(x_dd)
        for f in range(n_frames):
            sl = slice(f * F, (f + 1) * F)
            x_tf[:, sl] = isfft(x_dd[:, sl])
        return x_tf[:, :M].astype(np.complex64), x_dd[:, :M]
    raise ValueError(f"unknown waveform {s.waveform!r}")

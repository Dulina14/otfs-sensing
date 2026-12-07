"""Received resource grid for monostatic sensing (paper eq. 12, generalised).

Y[n, m] = X[n, m] * Theta[n, m] + W[n, m]
Theta[n, m] = sum_s a_s(m) exp(-j 2 pi (fc + n dF) 2 R_s(m) / c)

Unlike the paper's separable k_R (x) k_D model, each scatterer uses its own
instantaneous range, so range migration and micro-range are included.
W has unit variance per RE (amplitudes are already in sqrt(SNR) units).
"""
from __future__ import annotations

from typing import List

import numpy as np

from .config import C, Scenario
from .target import Scatterer


def channel_grid(s: Scenario, scatterers: List[Scatterer]) -> np.ndarray:
    N, M = s.n_subcarriers, len(scatterers[0].range_m)
    n_df = (np.arange(N) * s.scs)[:, None]
    theta = np.zeros((N, M), dtype=np.complex64)
    for sc in scatterers:
        tau = 2 * sc.range_m / C                                   # (M,)
        slow = sc.amp * np.exp(-2j * np.pi * s.fc * tau)          # (M,)
        if np.ptp(tau) == 0:                                       # static: outer product
            fast = np.exp(-2j * np.pi * n_df[:, 0] * tau[0])
            theta += np.outer(fast, slow).astype(np.complex64)
        else:
            theta += (np.exp(-2j * np.pi * n_df * tau[None, :]) * slow[None, :]).astype(np.complex64)
    return theta


def received_grid(s: Scenario, x_tf: np.ndarray, theta: np.ndarray, rng: np.random.Generator,
                  noise: bool = True) -> np.ndarray:
    y = x_tf * theta
    if noise:
        w = (rng.standard_normal(y.shape, dtype=np.float32)
             + 1j * rng.standard_normal(y.shape, dtype=np.float32)) / np.float32(np.sqrt(2))
        y = y + w
    return y.astype(np.complex64)

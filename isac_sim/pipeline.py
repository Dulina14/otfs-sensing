"""End-to-end sensing chain (paper Fig. 4) and rotor extraction."""
from __future__ import annotations

from dataclasses import dataclass
from typing import Dict, List, Optional

import numpy as np

from .channel import channel_grid, received_grid
from .config import Scenario
from .decomposition import decompose, highpass_baseline, nsp_complex
from .features import estimate_rotation_rate
from .radar import cancel_static, find_target_bin, range_profiles, remove_data
from .schedule import Schedule, make_schedule, to_uniform
from .target import Scatterer, make_scatterers, slow_time_components
from .waveform import make_tx_grid


@dataclass
class SensingResult:
    scenario: Scenario
    schedule: Schedule
    scatterers: List[Scatterer]
    truth: Dict[str, np.ndarray]       # ideal range-gated slow-time components (uniform grid)
    trm: Optional[np.ndarray]          # time-range matrix (range bins x symbols)
    k_target: int
    s_mix: np.ndarray                  # extracted slow-time signal on uniform grid
    csi_noise_var: float               # empirical noise variance per CSI element

    @property
    def fs(self):
        return self.schedule.fs


def run_sensing(s: Scenario, full_grid: bool = True, keep_trm_bins: int = 200) -> SensingResult:
    """Simulate one CPI.

    full_grid=True : Tx grid -> scatterers -> Rx grid + noise -> CSI -> IDFT -> target row
    full_grid=False: fast model, s_mix = sum of ideal range-gated components + noise with the
                     same post-range-compression noise level (variance 1/N per sample).
    """
    rng = np.random.default_rng(s.seed)
    sched = make_schedule(s)
    scat = make_scatterers(s, sched.t, rng)
    truth_raw = slow_time_components(s, scat)
    truth = {k: to_uniform(v, sched, "zero") for k, v in truth_raw.items()}

    if not full_grid:
        M = len(sched.t)
        noise = (rng.standard_normal(M) + 1j * rng.standard_normal(M)) / np.sqrt(2 * s.n_subcarriers)
        x = sum(truth_raw.values()) + noise
        return SensingResult(s, sched, scat, truth, None, -1, to_uniform(x, sched, s.gap_fill),
                             1.0 / s.n_subcarriers)

    x_tf, _ = make_tx_grid(s, rng)
    theta = channel_grid(s, scat)
    y = received_grid(s, x_tf, theta, rng)
    del theta
    if s.static_cancel:
        y = cancel_static(y, x_tf)
    csi = remove_data(y, x_tf, s.estimator, snr_re=1.0)
    # empirical CSI noise level (for the record): re-run without target is expensive,
    # so estimate from the far range bins of the TRM instead.
    del y
    trm = range_profiles(csi, s.range_window)
    del csi
    k = find_target_bin(trm, s)
    tail = trm[s.n_subcarriers // 2: s.n_subcarriers // 2 + 500]
    noise_var = float(np.mean(np.abs(tail - tail.mean(axis=1, keepdims=True)) ** 2))
    s_mix = to_uniform(trm[k].astype(complex), sched, s.gap_fill)
    return SensingResult(s, sched, scat, truth, trm[:keep_trm_bins].copy(), k, s_mix, noise_var)


FIRST_STAGE = dict(lam1=0.03, lam2=10.0)   # tuned on the paper scenario (see README)
FINAL_STAGE = dict(lam1=0.1, lam2=1.0)


def extract_rotor(x: np.ndarray, fs: float, method: str = "amfm", n_final: int = 2,
                  f_rot: float | None = None, highpass_hz: float = 800.0, lowpass_hz: float | None = None,
                  first_kw: dict | None = None, final_kw: dict | None = None) -> Dict[str, np.ndarray]:
    """Rotor micro-Doppler extraction.

    method in {"nsp", "amfm", "rmd", "rmd_paper"} - operator-based (two stages):
        first : x - NSP(x)   - the first NSP pass captures the dominant narrow-band
                               part (static clutter + body + vibration); its residual
                               keeps the wide-band rotor ("first decomposition")
        final : NSP applied n_final more times to the first result ("final decomposition")
    method == "highpass" - baseline: zero-phase high-pass at `highpass_hz`.

    "rmd" needs the rotation period; if f_rot is None it is estimated from the
    cadence of the first-stage output.
    """
    if method == "highpass":
        y = highpass_baseline(x, fs, highpass_hz, lowpass_hz=lowpass_hz)
        return {"first": y, "final": y}
    k1 = dict(FIRST_STAGE, **(first_kw or {}))
    k2 = dict(FINAL_STAGE, **(final_kw or {}))
    scale = np.sqrt(np.mean(np.abs(x) ** 2))
    z = x / scale
    base = "amfm" if method in ("rmd", "rmd_paper") else method
    u0, _ = nsp_complex(z, base, **k1)
    first = z - u0
    out = {"first": first * scale}
    if method == "rmd":
        if f_rot is None:
            f_rot, _ = estimate_rotation_rate(first, fs)
        k2 = dict(k2, period=int(round(fs / f_rot)))
        out["f_rot_used"] = f_rot
    passes = decompose(first, method, n_passes=n_final, normalise=False, **k2) if n_final > 0 else [first]
    out["final"] = passes[-1] * scale
    return out

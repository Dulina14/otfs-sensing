"""UAV + environment scattering model (Wei et al. 2024, Sec. II-B).

Each scatterer is described by its two-way range R(t) and its echo amplitude
a(t) at the sensing-symbol timestamps. Amplitudes are normalised so that the
per-resource-element noise variance is 1, i.e. |a|^2 is the per-RE SNR.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Dict, List

import numpy as np

from .config import Scenario

# Paper eq. (40): sum-of-sines RCS fit for a carbon-fibre blade (from ref. [35])
PAPER_RCS_A = np.array([1.133, 0.425, 0.7121, -0.1588, 0.1046, 0.0027])
PAPER_RCS_B = np.array([356.8, 1445, 608, 1946, 2236, 3513])
PAPER_RCS_C = np.array([-0.1997, -2.464, 1.695, 1.319, -0.1277, -0.2433])


@dataclass
class Scatterer:
    name: str
    group: str            # "body", "vibration", "rotor", "clutter", "leakage"
    range_m: np.ndarray   # (M,) one-way range at each sensing symbol
    amp: np.ndarray       # (M,) complex amplitude (sqrt of per-RE SNR), excl. range phase


def paper_rcs_shape(t: np.ndarray, fr: float, phi: float) -> np.ndarray:
    """Normalised (mean = 1) periodic blade RCS following eq. (6)-(7).

    Interpretation: the u1() gate makes the sum-of-sines repeat every
    rotation, so we evaluate it on tau = (t + phi/(2 pi fr)) mod (1/fr).
    The fit can go negative, so the magnitude is used (RCS >= 0).
    """
    def g(tau):
        arg = PAPER_RCS_B[:, None] * fr / 100.0 * tau[None, :] + PAPER_RCS_C[:, None]
        return np.abs((PAPER_RCS_A[:, None] * np.sin(arg)).sum(axis=0))

    period = 1.0 / fr
    tau = np.mod(t + phi / (2 * np.pi * fr), period)
    ref = g(np.linspace(0, period, 2000, endpoint=False)).mean()
    return g(tau) / ref


def _amp_from_rcs(s: Scenario, rcs, rng_m) -> np.ndarray:
    return np.sqrt(s.per_re_snr(s.radar_power_w(rcs, rng_m)))


def _gaussian_process(n: int, fs: float, std_hz: float, rng) -> np.ndarray:
    """Unit-power complex Gaussian process with Gaussian Doppler spectrum."""
    w = (rng.standard_normal(n) + 1j * rng.standard_normal(n)) / np.sqrt(2)
    f = np.fft.fftfreq(n, 1 / fs)
    h = np.exp(-0.25 * (f / std_hz) ** 2)
    x = np.fft.ifft(np.fft.fft(w) * h)
    return x / np.sqrt(np.mean(np.abs(x) ** 2))


def make_scatterers(s: Scenario, t: np.ndarray, rng: np.random.Generator) -> List[Scatterer]:
    th = np.deg2rad(s.elevation_deg)
    R0, v = s.range_m, s.velocity_mps
    out: List[Scatterer] = []

    # 1) body translation, eq. (3)
    r_body = R0 + v * t
    out.append(Scatterer("body", "body", r_body, _amp_from_rcs(s, s.body_rcs_m2, r_body).astype(complex)))

    # 2) body vibration, eq. (9)
    if s.vib_rcs_m2 > 0:
        r_vib = R0 + v * t + s.vib_amp_m * np.sin(2 * np.pi * s.vib_freq_hz * t) * np.cos(th) * np.cos(
            np.deg2rad(s.vib_azimuth_deg)) * np.cos(np.deg2rad(s.vib_elevation_deg))
        out.append(Scatterer("vibration", "vibration", r_vib,
                             _amp_from_rcs(s, s.vib_rcs_m2, r_vib).astype(complex)))

    # 3) rotor blades, eq. (5)-(8)
    for k in range(s.n_rotors):
        fr = s.rotor_rate_rps * (1 + s.rotor_rate_spread * (rng.uniform(-1, 1) if s.n_rotors > 1 else 0))
        phi_rotor = 0.0 if s.n_rotors == 1 else rng.uniform(0, 2 * np.pi)
        for b in range(s.blades_per_rotor):
            phi = phi_rotor + 2 * np.pi * b / s.blades_per_rotor
            if s.rotor_rcs_model == "paper":
                rcs_blade = s.rotor_rcs_mean_m2 * paper_rcs_shape(t, fr, phi)
            else:
                rcs_blade = np.full_like(t, s.rotor_rcs_mean_m2)
            K = s.points_per_blade
            for p in range(K):
                radius = (s.blade_length_m / 2) * (p + 1) / K
                r = R0 + v * t + radius * np.cos(th) * np.cos(2 * np.pi * fr * t + phi)
                amp = _amp_from_rcs(s, rcs_blade / K, r).astype(complex)
                out.append(Scatterer(f"rotor{k}_blade{b}_pt{p}", "rotor", r, amp))

    # 4) clutter
    fs = 1.0 / np.median(np.diff(t)) if len(t) > 1 else 1.0
    for i, (rc, rcs, dstd) in enumerate(s.clutter):
        amp = _amp_from_rcs(s, rcs, rc) * np.ones(len(t), dtype=complex)
        if dstd > 0:
            amp = amp * _gaussian_process(len(t), fs, dstd, rng)
        else:
            amp = amp * np.exp(1j * rng.uniform(0, 2 * np.pi))
        out.append(Scatterer(f"clutter{i}", "clutter", np.full_like(t, rc), amp))

    # 5) direct TX->RX leakage (defined by received power, not radar equation)
    if s.leakage_dbm is not None:
        p = 10 ** ((s.leakage_dbm - 30) / 10)
        amp = np.sqrt(s.per_re_snr(p)) * np.ones(len(t), dtype=complex)
        out.append(Scatterer("leakage", "leakage", np.full_like(t, s.leakage_range_m / 2), amp))

    return out


def slow_time_components(s: Scenario, scatterers: List[Scatterer]) -> Dict[str, np.ndarray]:
    """Ideal range-gated slow-time signals per group: a(t) exp(-j 4 pi R(t) / lambda).

    Only scatterers inside the target's range cell are included. This matches
    the paper's s_uav = d(k_p) k_D model and is used for fast Monte-Carlo runs
    and as ground truth.
    """
    lam = s.wavelength
    half = s.range_resolution / 2
    groups: Dict[str, np.ndarray] = {}
    for sc in scatterers:
        if np.abs(np.mean(sc.range_m) - s.range_m) > half:
            continue
        sig = sc.amp * np.exp(-1j * 4 * np.pi * sc.range_m / lam)
        groups[sc.group] = groups.get(sc.group, 0) + sig
    return groups

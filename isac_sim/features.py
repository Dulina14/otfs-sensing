"""Micro-Doppler features -> physical meaning.

* rotation rate  : cadence-velocity diagram (CVD) with a harmonic-sum search
* max Doppler    : per-frame Doppler extent of the rotor spectrogram
* blade length   : L cos(theta) = lambda * f_max / (2 pi f_rot)   (paper eq. 5 convention,
                   L = tip-to-tip, tip radius L/2, two-way Doppler)
"""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np

from .tfa import TFR, set_transform, stft


def spectral_spread(x: np.ndarray, fs: float):
    """(RMS bandwidth, mean frequency) of a complex signal [Hz]."""
    P = np.abs(np.fft.fft(x)) ** 2
    f = np.fft.fftfreq(len(x), 1 / fs)
    m = float((P * f).sum() / P.sum())
    return float(np.sqrt((P * (f - m) ** 2).sum() / P.sum())), m


def cadence_velocity(tfr: TFR, exclude_hz: float = 0.0):
    """CVD: FFT along time of each Doppler row of |S| (mean removed).
    Returns (cadence_freqs [Hz], CVD |C| (n_doppler x n_cadence), summed cadence spectrum)."""
    mag = np.abs(tfr.S)
    rows = np.abs(tfr.f) >= exclude_hz
    mag = mag[rows]
    mag = mag - mag.mean(axis=1, keepdims=True)
    dt = tfr.t[1] - tfr.t[0]
    n = mag.shape[1]
    nfft = int(2 ** np.ceil(np.log2(8 * n)))
    C = np.abs(np.fft.rfft(mag * np.hanning(n)[None, :], n=nfft, axis=1))
    fc = np.fft.rfftfreq(nfft, dt)
    return fc, C, C.sum(axis=0)


def estimate_rotation_rate(x: np.ndarray, fs: float, f_lo: float = 20.0, f_hi: float = 400.0,
                           exclude_hz: float = 300.0, win_s: float = 2.5e-3):
    """Cadence frequency of the micro-Doppler pattern from the CVD.

    The peak in [f_lo, f_hi] is chosen by spec(f) + 0.5 spec(2f) (rewards harmonic
    support without the sub-harmonic bias of a long harmonic sum).
    IMPORTANT: cadence != rotation rate in general. For a single blade it is the
    rotation rate; for an even-bladed rotor with Nb blades the pattern repeats
    Nb/... times per revolution (2 for a 2-blade prop). Pass the right
    `cadence_per_rev` to :func:`rotor_features` (it is a blade-count hypothesis).
    Returns (cadence_hz, (cadence_axis, cadence_spectrum)).
    """
    tfr = stft(x, fs, win_s=win_s, nfft=256, hop=max(1, int(fs * 2e-4)))
    fc, _, spec = cadence_velocity(tfr, exclude_hz)
    band = (fc >= f_lo) & (fc <= f_hi)
    cand = fc[band]
    score = spec[band] + 0.5 * np.interp(2 * cand, fc, spec, right=0)
    return float(cand[np.argmax(score)]), (fc, spec)


def max_doppler(tfr: TFR, rel_db: float = -25.0, exclude_hz: float = 300.0, pct: float = 90.0) -> float:
    """Doppler extent: in each frame, the largest |f| whose power is within rel_db
    of that CPI's peak; returns the pct-th percentile across frames."""
    p = np.abs(tfr.S) ** 2
    p[np.abs(tfr.f) < exclude_hz] = 0
    thr = p.max() * 10 ** (rel_db / 10)
    absf = np.abs(tfr.f)[:, None] * (p > thr)
    per_frame = absf.max(axis=0)
    per_frame = per_frame[per_frame > 0]
    return float(np.percentile(per_frame, pct)) if len(per_frame) else 0.0


def blade_length(f_max: float, f_rot: float, wavelength: float, elevation_deg: float | None = None) -> float:
    """Tip-to-tip rotor length L (paper convention). Without elevation, returns L*cos(theta)."""
    lc = wavelength * f_max / (2 * np.pi * f_rot)
    return lc / np.cos(np.deg2rad(elevation_deg)) if elevation_deg is not None else lc


@dataclass
class RotorFeatures:
    rotation_rate_hz: float
    max_doppler_hz: float
    blade_length_m: float
    tip_speed_mps: float

    def __str__(self):
        return (f"rotation rate ~ {self.rotation_rate_hz:.1f} rev/s ({self.rotation_rate_hz*60:.0f} rpm), "
                f"max micro-Doppler ~ {self.max_doppler_hz:.0f} Hz, "
                f"rotor length L ~ {self.blade_length_m:.3f} m, tip speed ~ {self.tip_speed_mps:.1f} m/s")


def rotor_features(x: np.ndarray, fs: float, wavelength: float, elevation_deg: float | None,
                   win_s: float = 2.5e-3, exclude_hz: float = 300.0, cadence_per_rev: int = 1) -> RotorFeatures:
    """Rotation rate from the CVD cadence (/ cadence_per_rev); maximum micro-Doppler
    from the SET ridges (STFT extents are biased upwards by the window's spread)."""
    fcad, _ = estimate_rotation_rate(x, fs, exclude_hz=exclude_hz, win_s=win_s)
    fr = fcad / cadence_per_rev
    st = set_transform(x, fs, win_s=win_s, nfft=256)
    fmax = max_doppler(st, rel_db=-10.0, exclude_hz=exclude_hz, pct=95.0)
    L = blade_length(fmax, fr, wavelength, elevation_deg)
    return RotorFeatures(fr, fmax, L, np.pi * L * fr)

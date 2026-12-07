"""Scenario configuration and presets.

Two presets are provided:

* ``paper_table1()``  - the simulation set-up of Wei et al. (2024), Table I
  (3.5 GHz, 5G NR PDSCH-as-radar, DJI M300-like rotor at 50 m).
* ``project_5p85()``  - our Group 20 ISAC head (5.85 GHz, OTFS, 6 dBi
  patches, 21.76 dBm, 1e-4 m^2 rotor RCS) - an *assumed* small-quad scenario.

Every value that the paper does not state explicitly is marked "ASSUMPTION"
so it is easy to find and change.
"""
from __future__ import annotations

from dataclasses import dataclass, field, replace
from typing import List, Tuple

import numpy as np

C = 299_792_458.0          # speed of light [m/s]
K_B = 1.380649e-23         # Boltzmann constant [J/K]
T0 = 290.0                 # reference noise temperature [K]


@dataclass
class Scenario:
    # ---------------- waveform / resource grid ----------------
    fc: float = 3.5e9                 # carrier [Hz]
    scs: float = 30e3                 # subcarrier spacing [Hz]
    n_subcarriers: int = 3276         # paper "N" (rows of the CSI matrix)
    n_symbols: int = 1840             # paper "M" (sensing symbols in one CPI)
    waveform: str = "ofdm"            # "ofdm" (QAM per RE) or "otfs" (QAM in DD + ISFFT)
    qam_order: int = 16
    otfs_frame_symbols: int = 20      # OTFS frame length N_doppler (symbols per ISFFT block)
    estimator: str = "divide"         # "divide" (paper eq. 16), "matched", "wiener"
    static_cancel: bool = False       # subtract LS static channel (clutter+leakage) before data removal

    # ---------------- slow-time schedule ----------------
    # "continuous"  : one sensing symbol every OFDM symbol period (no gaps)
    # "uniform_cpi" : n_symbols spread uniformly across cpi_s (paper-figure equivalent)
    # "tdd"         : real DDDSU timestamps with uplink gaps
    schedule: str = "uniform_cpi"
    cpi_s: float = 0.1
    tdd_pattern: str = "DDDSU"
    s_slot_dl_symbols: int = 4        # ASSUMPTION: 40 cycles x (3*14+4) = 1840 in 0.1 s
    gap_fill: str = "zero"            # for "tdd": "zero" or "linear"

    # ---------------- link budget ----------------
    tx_power_dbm: float = 28.0
    gt_dbi: float = 18.0
    gr_dbi: float = 18.0
    noise_figure_db: float = 7.0      # ASSUMPTION (paper does not state NF)
    system_loss_db: float = 0.0

    # ---------------- UAV geometry / motion ----------------
    range_m: float = 50.0
    velocity_mps: float = 5.0         # radial, + = moving away
    azimuth_deg: float = 0.0
    elevation_deg: float = 30.0

    # body
    body_rcs_m2: float = 0.1
    vib_rcs_m2: float = 0.1           # paper eq. 10 uses gamma_body for the vibrating scatterer too
    vib_freq_hz: float = 100.0
    vib_amp_m: float = 0.05
    vib_azimuth_deg: float = 10.0
    vib_elevation_deg: float = 0.0

    # rotors
    rotor_rate_rps: float = 80.0      # revolutions per second
    blade_length_m: float = 0.5       # paper "L": tip radius is L/2 (eq. 5)
    n_rotors: int = 1
    blades_per_rotor: int = 2
    points_per_blade: int = 1         # 1 = tip scatterer only (paper); >1 = line blade
    rotor_rate_spread: float = 0.0    # fractional spread of rate between rotors
    rotor_rcs_model: str = "paper"    # "paper" (eq. 6 shape) or "constant"
    rotor_rcs_mean_m2: float = 1e-3   # ASSUMPTION: mean RCS per blade (scales eq. 6 shape)

    # ---------------- environment ----------------
    # list of (range [m], RCS [m^2], doppler std [Hz]) static/slow clutter scatterers
    clutter: List[Tuple[float, float, float]] = field(
        default_factory=lambda: [(50.3, 1.0, 0.0), (20.0, 10.0, 0.0), (85.0, 30.0, 0.0)])  # ASSUMPTION
    leakage_dbm: float | None = None  # direct TX->RX coupling (received power), None = off
    leakage_range_m: float = 0.3      # effective path length of the leakage

    # ---------------- processing ----------------
    range_window: str = "none"        # "none" or "hann" across subcarriers
    seed: int = 1

    # ======== derived quantities ========
    @property
    def wavelength(self) -> float:
        return C / self.fc

    @property
    def bandwidth(self) -> float:
        return self.n_subcarriers * self.scs

    @property
    def symbol_period(self) -> float:
        """Average OFDM symbol duration incl. CP (NR: slot/14)."""
        mu_slot = 1e-3 / (self.scs / 15e3)
        return mu_slot / 14.0

    @property
    def range_resolution(self) -> float:
        return C / (2.0 * self.bandwidth)

    @property
    def noise_power_w(self) -> float:
        """Total thermal noise in the occupied bandwidth (input referred)."""
        return K_B * T0 * self.bandwidth * 10 ** (self.noise_figure_db / 10)

    def radar_power_w(self, rcs_m2, range_m) -> np.ndarray:
        """Monostatic radar equation (paper eq. 41) - total received power [W]."""
        pt = 10 ** ((self.tx_power_dbm - 30) / 10)
        g = 10 ** ((self.gt_dbi + self.gr_dbi) / 10)
        ls = 10 ** (self.system_loss_db / 10)
        return pt * g * self.wavelength ** 2 * np.asarray(rcs_m2) / (
            (4 * np.pi) ** 3 * np.asarray(range_m) ** 4 * ls)

    def per_re_snr(self, power_w) -> np.ndarray:
        """Per resource-element SNR (= wideband input SNR, since P/N over N*dF)."""
        return np.asarray(power_w) / self.noise_power_w

    def summary(self) -> str:
        pr_body = self.radar_power_w(self.body_rcs_m2, self.range_m)
        pr_rotor = self.radar_power_w(self.rotor_rcs_mean_m2, self.range_m)
        n_dbm = 10 * np.log10(self.noise_power_w) + 30
        lines = [
            f"fc = {self.fc/1e9:.3f} GHz, lambda = {self.wavelength*100:.2f} cm, "
            f"B = {self.bandwidth/1e6:.2f} MHz, dR = {self.range_resolution:.3f} m",
            f"grid = {self.n_subcarriers} subcarriers x {self.n_symbols} symbols, "
            f"waveform = {self.waveform}, estimator = {self.estimator}, schedule = {self.schedule}",
            f"noise = {n_dbm:.2f} dBm,  body echo = {10*np.log10(pr_body)+30:.2f} dBm "
            f"(raw SNR {10*np.log10(pr_body/self.noise_power_w):.1f} dB)",
            f"mean blade echo = {10*np.log10(pr_rotor)+30:.2f} dBm "
            f"(raw SNR {10*np.log10(pr_rotor/self.noise_power_w):.1f} dB, "
            f"+{10*np.log10(self.n_subcarriers):.1f} dB after range compression)",
            f"body Doppler = {-2*self.velocity_mps/self.wavelength:.1f} Hz, "
            f"max rotor micro-Doppler = {expected_rotor_fmax(self):.0f} Hz, "
            f"max vibration micro-Doppler = {expected_vib_fmax(self):.0f} Hz",
        ]
        return "\n".join(lines)


def expected_rotor_fmax(s: Scenario) -> float:
    """Peak blade-tip micro-Doppler from eq. (5): 2 * (L/2) * 2*pi*fr * cos(theta) / lambda."""
    return 2 * (s.blade_length_m / 2) * 2 * np.pi * s.rotor_rate_rps * np.cos(
        np.deg2rad(s.elevation_deg)) / s.wavelength


def expected_vib_fmax(s: Scenario) -> float:
    return 2 * s.vib_amp_m * 2 * np.pi * s.vib_freq_hz * np.cos(np.deg2rad(s.elevation_deg)) * np.cos(
        np.deg2rad(s.vib_azimuth_deg)) / s.wavelength


# ------------------------------------------------------------------ presets
def paper_table1(**overrides) -> Scenario:
    """Wei et al. 2024, Table I (with the assumptions marked in Scenario).

    One rotor with one blade-tip scatterer, matching the single sinusoid of the
    paper's Fig. 6(b)/7 (ASSUMPTION - Table I does not give the blade count).
    """
    return replace(Scenario(n_rotors=1, blades_per_rotor=1), **overrides)


def project_5p85(**overrides) -> Scenario:
    """Group 20 ISAC head, README section 4 budget, with an ASSUMED small quadcopter."""
    s = Scenario(
        fc=5.85e9, scs=30e3, n_subcarriers=3276, n_symbols=1840,
        waveform="otfs", estimator="matched", otfs_frame_symbols=20, static_cancel=True,
        schedule="continuous",
        tx_power_dbm=21.76, gt_dbi=6.0, gr_dbi=6.0, noise_figure_db=1.29,
        range_m=30.0, velocity_mps=2.0, elevation_deg=30.0,
        body_rcs_m2=0.01,                          # ASSUMPTION small quad body
        vib_rcs_m2=0.002, vib_freq_hz=120.0, vib_amp_m=0.002,  # ASSUMPTION
        rotor_rate_rps=100.0, blade_length_m=0.24,  # ASSUMPTION ~9.4 inch props, 6000 rpm
        n_rotors=4, blades_per_rotor=2, rotor_rate_spread=0.03,
        rotor_rcs_model="paper", rotor_rcs_mean_m2=1e-4 / 8,  # README: 1e-4 m^2 total rotor RCS
        clutter=[(30.4, 0.5, 0.0), (12.0, 5.0, 0.0), (55.0, 20.0, 0.0)],  # ASSUMPTION
        leakage_dbm=-80.0, leakage_range_m=0.3,
        range_window="hann",
    )
    return replace(s, **overrides)

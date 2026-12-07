"""Plot helpers (matplotlib, file output)."""
from __future__ import annotations

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402

from .tfa import TFR  # noqa: E402


def spectrogram_ax(ax, tfr: TFR, title: str, dyn_db: float = 50, cmap: str = "viridis", ref=None):
    p = np.abs(tfr.S) ** 2
    ref = p.max() if ref is None else ref
    db = 10 * np.log10(p / ref + 1e-300)
    im = ax.imshow(db, aspect="auto", origin="lower", cmap=cmap, vmin=-dyn_db, vmax=0,
                   extent=[tfr.t[0], tfr.t[-1], tfr.f[0] / 1e3, tfr.f[-1] / 1e3])
    ax.set_xlabel("Time (s)")
    ax.set_ylabel("Doppler (kHz)")
    ax.set_title(title, fontsize=9)
    return im


def set_ax(ax, tfr: TFR, title: str):
    m = np.abs(tfr.S)
    m = m / (m.max() + 1e-300)
    im = ax.imshow(m, aspect="auto", origin="lower", cmap="magma", vmin=0, vmax=0.3,
                   extent=[tfr.t[0], tfr.t[-1], tfr.f[0] / 1e3, tfr.f[-1] / 1e3])
    ax.set_xlabel("Time (s)")
    ax.set_ylabel("Doppler (kHz)")
    ax.set_title(title, fontsize=9)
    return im


def range_doppler_ax(ax, rd_power: np.ndarray, range_axis: np.ndarray, fs_slow: float, wavelength: float,
                     title: str = "Range-Doppler map", dyn_db: float | None = None, vlim: float | None = 150):
    db = 10 * np.log10(rd_power / rd_power.max() + 1e-300)
    if dyn_db is None:   # show everything down to ~3 dB below the median (noise floor)
        dyn_db = -float(np.median(db)) + 3
    M = rd_power.shape[1]
    fd = np.fft.fftshift(np.fft.fftfreq(M, 1 / fs_slow))
    vel = -fd * wavelength / 2           # + = receding (exp(-j4piR/lambda) convention)
    # columns are ascending Doppler = descending velocity -> flip so velocity ascends
    im = ax.imshow(db[:, ::-1], aspect="auto", origin="lower", cmap="viridis", vmin=-dyn_db, vmax=0,
                   extent=[vel[-1], vel[0], range_axis[0], range_axis[len(range_axis) - 1]])
    if vlim:
        ax.set_xlim(-vlim, vlim)
    ax.set_xlabel("Radial velocity (m/s), + = receding")
    ax.set_ylabel("Range (m)")
    ax.set_title(title, fontsize=9)
    return im


def savefig(fig, path):
    fig.tight_layout()
    fig.savefig(path, dpi=130)
    plt.close(fig)

"""Slow-time sampling schedules (when each sensing symbol is transmitted)."""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np

from .config import Scenario


@dataclass
class Schedule:
    t: np.ndarray            # (M,) timestamps of the sensing symbols [s]
    t_uniform: np.ndarray    # uniform slow-time grid used for TF analysis [s]
    index: np.ndarray        # (M,) position of each sensing symbol on the uniform grid
    fs: float                # slow-time sample rate of the uniform grid [Hz]
    kind: str

    @property
    def has_gaps(self) -> bool:
        return len(self.t_uniform) != len(self.t)


def make_schedule(s: Scenario) -> Schedule:
    M = s.n_symbols
    if s.schedule == "continuous":
        T = s.symbol_period
        t = np.arange(M) * T
        return Schedule(t, t.copy(), np.arange(M), 1.0 / T, "continuous")

    if s.schedule == "uniform_cpi":
        T = s.cpi_s / M
        t = np.arange(M) * T
        return Schedule(t, t.copy(), np.arange(M), 1.0 / T, "uniform_cpi")

    if s.schedule == "tdd":
        T = s.symbol_period
        per_slot = 14
        mask_cycle = []
        for c in s.tdd_pattern.upper():
            if c == "D":
                mask_cycle += [True] * per_slot
            elif c == "S":
                mask_cycle += [True] * s.s_slot_dl_symbols + [False] * (per_slot - s.s_slot_dl_symbols)
            elif c == "U":
                mask_cycle += [False] * per_slot
            else:
                raise ValueError(f"bad TDD slot type {c!r}")
        mask_cycle = np.array(mask_cycle)
        n_cycles = int(np.ceil(M / mask_cycle.sum())) + 1
        mask = np.tile(mask_cycle, n_cycles)
        idx = np.flatnonzero(mask)[:M]
        n_uniform = idx[-1] + 1
        t_uniform = np.arange(n_uniform) * T
        return Schedule(t_uniform[idx], t_uniform, idx, 1.0 / T, "tdd")

    raise ValueError(f"unknown schedule {s.schedule!r}")


def to_uniform(x: np.ndarray, sched: Schedule, fill: str = "zero") -> np.ndarray:
    """Place sensing-symbol samples on the uniform slow-time grid, filling gaps."""
    if not sched.has_gaps:
        return np.asarray(x).copy()
    out = np.zeros(len(sched.t_uniform), dtype=complex)
    out[sched.index] = x
    if fill == "zero":
        return out
    if fill == "linear":
        tu = sched.t_uniform
        return (np.interp(tu, sched.t, np.real(x)) + 1j * np.interp(tu, sched.t, np.imag(x)))
    raise ValueError(f"unknown gap fill {fill!r}")

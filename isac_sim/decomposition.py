"""Operator-based signal decomposition: NSP, AM-FM NSP and rmD-NSP.

Implements Algorithm 1 of Wei et al. (2024), eqs. (27)-(36), with sparse
linear algebra so that M ~ 2000-3000 slow-time samples runs in well under a
second per pass.

Model: the wanted component u lies (approximately) in the null space of a
second-order time-varying differential operator

    T = D2 + diag(p) D1 + diag(q)          (eq. 22)

The parameters theta = [p; q] are fitted by regularised least squares
(eq. 32), then the residual r = s - u is updated (eq. 35) together with the
Lagrange multiplier lambda1 (eq. 33) and leakage parameter gamma (eq. 36).

The methods differ only in the operator / regulariser on theta:

* "nsp"       : T = D2 + diag(q)               (FM only, Peng & Hwang 2010)
                regulariser ||D2 q||^2
* "amfm"      : T = D2 + diag(p) D1 + diag(q)  (AM-FM NSP, Hu, Peng & Hwang 2011)
                regulariser ||D2 p||^2 + ||D2 q||^2   (smooth parameters)
* "rmd"       : AM-FM operator + a ROTOR PRIOR: p and q are pushed to repeat every
                rotation, lam_per * (||p - shift_P p||^2 + ||q - shift_P q||^2),
                P = fs / f_rot. OUR INTERPRETATION of "rotor micro-Doppler NSP":
                the paper derives p, q from the rotor model (eq. 25-26) but does not
                say how that prior enters the iterations.
* "rmd_paper" : regulariser M2 = [D2  E] exactly as printed in eq. (28). In our tests
                this is ill-conditioned (needs a ridge) and does not extract the rotor;
                kept only for transparency.

Findings with this implementation (see README): all operator variants perform about
the same; the first pass does most of the work (it captures the strong narrow-band
body/clutter/vibration, whose residual is the rotor); NSP is not a denoiser, and a
single 2nd-order operator cannot model many simultaneous blade components.

Complex signals are decomposed as real and imaginary parts separately
(Sec. III-B, "the operator processes both the real and imaginary parts ...
in an identical manner") and recombined.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import List

import numpy as np
import scipy.sparse as sp
from scipy.sparse.linalg import spsolve


def diff_matrices(M: int):
    """D2 and D1 exactly as eqs. (29)-(30)."""
    main = -2 * np.ones(M)
    main[0] = main[-1] = -1
    D2 = sp.diags([np.ones(M - 1), main, np.ones(M - 1)], [-1, 0, 1], format="csc")
    D1 = sp.diags([-np.ones(M), np.ones(M - 1)], [0, 1], format="csc")
    return D2, D1


@dataclass
class NSPResult:
    u: np.ndarray                  # extracted component
    r: np.ndarray                  # residual
    p: np.ndarray
    q: np.ndarray
    n_iter: int
    gamma: float
    lam1: float
    history: List[float] = field(default_factory=list)


def nsp_real(s: np.ndarray, method: str = "rmd", lam1: float = 1e-2, gamma: float = 0.0,
             lam2: float = 1.0, max_iter: int = 60, tol: float = 1e-6,
             ridge: float = 1e-6, period: int | None = None, lam_per: float = 10.0) -> NSPResult:
    """Algorithm 1 on a real-valued signal."""
    s = np.asarray(s, dtype=float)
    M = len(s)
    D2, D1 = diff_matrices(M)
    E = sp.identity(M, format="csc")
    Z = sp.csc_matrix((M, M))

    if method == "nsp":
        M2 = D2
    elif method == "amfm":
        M2 = sp.bmat([[D2, Z], [Z, D2]], format="csc")
    elif method == "rmd_paper":
        M2 = sp.hstack([D2, E], format="csc")
    elif method == "rmd":
        M2 = sp.bmat([[D2, Z], [Z, D2]], format="csc")
    else:
        raise ValueError(method)
    M2tM2 = (M2.T @ M2).tocsc()
    if method == "rmd":
        if not period or period >= M:
            raise ValueError("rmd needs the rotor period in samples (period=fs/f_rot)")
        Dp = sp.diags([-np.ones(M), np.ones(M - period)], [0, period], shape=(M - period, M), format="csc")
        Pb = sp.bmat([[Dp, None], [None, Dp]], format="csc")
        M2tM2 = (M2tM2 + lam_per * (Pb.T @ Pb)).tocsc()

    r = np.zeros(M)
    s_norm2 = float(s @ s)
    hist = []
    p = np.zeros(M)
    q = np.zeros(M)
    for j in range(max_iter):
        x = s - r
        # (1) theta update, eq. (32)
        if method == "nsp":
            A = sp.diags(x, format="csc")
        else:
            A = sp.hstack([sp.diags(D1 @ x), sp.diags(x)], format="csc")
        lhs = (A.T @ A + lam2 * M2tM2 + ridge * sp.identity(A.shape[1])).tocsc()
        theta = -spsolve(lhs, A.T @ (D2 @ x))
        if method == "nsp":
            p[:] = 0.0
            q = theta
        else:
            p, q = theta[:M], theta[M:]
        T = (D2 + sp.diags(p) @ D1 + sp.diags(q)).tocsc()
        TtT = (T.T @ T).tocsc()

        # (2) lambda1 update, eq. (33)
        y = spsolve((TtT + (1 + gamma) * lam1 * E).tocsc(), s)
        denom = float(y @ y)
        if denom > 0:
            lam1 = (1.0 / (1 + gamma)) * float(y @ s) / denom
            lam1 = float(np.clip(lam1, 1e-12, 1e12))

        # (3) residual update, eq. (35)
        r_new = spsolve((TtT + (1 + gamma) * lam1 * E).tocsc(), TtT @ s + lam1 * gamma * s)

        # (4) gamma update, eq. (36)
        d = s - r_new
        dd = float(d @ d)
        gamma = float(d @ s) / dd - 1 if dd > 0 else 0.0
        gamma = float(np.clip(gamma, 0.0, 1e6))

        change = float(np.sum((r_new - r) ** 2))
        hist.append(change / s_norm2)
        r = r_new
        if change < tol * s_norm2:
            break

    u = (1 + gamma) * (s - r)
    return NSPResult(u=u, r=s - u, p=p, q=q, n_iter=j + 1, gamma=gamma, lam1=lam1, history=hist)


def nsp_complex(s: np.ndarray, method: str = "rmd", **kw):
    """Decompose real and imaginary parts separately and recombine."""
    re = nsp_real(np.real(s), method, **kw)
    im = nsp_real(np.imag(s), method, **kw)
    return re.u + 1j * im.u, (re, im)


def decompose(s: np.ndarray, method: str = "rmd", n_passes: int = 3, normalise: bool = True, **kw):
    """Repeated decomposition: pass 1 = 'first decomposition', last = 'final'.

    Each pass feeds the extracted component of the previous pass back in,
    progressively removing what does not fit the operator model.
    Returns the list of extracted signals after every pass.
    """
    scale = np.sqrt(np.mean(np.abs(s) ** 2)) if normalise else 1.0
    x = s / scale
    outs = []
    for _ in range(n_passes):
        x, _ = nsp_complex(x, method, **kw)
        outs.append(x * scale)
    return outs


def highpass_baseline(s: np.ndarray, fs: float, cutoff_hz: float, order: int = 6,
                      lowpass_hz: float | None = None) -> np.ndarray:
    """Simple baseline: zero-phase Butterworth high-pass on |Doppler| (removes clutter,
    body and most vibration), optionally also low-pass at `lowpass_hz` to discard
    noise outside the expected rotor band."""
    from scipy.signal import butter, sosfiltfilt
    if lowpass_hz is not None and lowpass_hz < fs / 2:
        sos = butter(order, [cutoff_hz, lowpass_hz], btype="bandpass", fs=fs, output="sos")
    else:
        sos = butter(order, cutoff_hz, btype="highpass", fs=fs, output="sos")
    return sosfiltfilt(sos, np.real(s)) + 1j * sosfiltfilt(sos, np.imag(s))

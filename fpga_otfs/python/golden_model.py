"""
Golden model of the OTFS transmitter.

Step 1:  PRBS-15 bit generator  ->  QPSK mapper (3GPP TS 38.211 5.1.3)  ->  delay-Doppler grid mapper
Step 2:  ISFFT  (delay-Doppler grid -> time-frequency grid), float reference + a fixed-point
         model of the two Xilinx FFT IP cores (N-point inverse, then M-point forward)

The Verilog in ../rtl must produce exactly the same numbers as step 1 of this file, and
step 2's numbers within a small tolerance (the FFT IP's internal rounding is not bit-exact).
Run:  python golden_model.py            (writes ../sim/expected_grid.hex and ../sim/expected_tf.hex,
                                         prints walk-throughs, saves and shows the plots)
      python golden_model.py --no-show  (same, but only saves the PNGs)
"""
import os
import numpy as np

# ---------------- parameters (must match the Verilog parameters) ----------------
M = 64          # delay bins   (= subcarriers later). Power of two for now.
N = 16          # Doppler bins (= OFDM symbols later). Power of two for now.
SEED = 0x2B4D   # 15-bit LFSR seed, must not be 0
ORDER = 0       # 0 = delay-first (fill all delay bins of Doppler row 0, then row 1 ...)
                # 1 = Doppler-first
Q15_INV_SQRT2 = 23170   # round(32768 / sqrt(2)) -> 1/sqrt(2) in signed Q1.15


# ---------------- 1. PRBS-15 (x^15 + x^14 + 1), Fibonacci LFSR ----------------
def prbs15(n_bits, seed=SEED):
    """Same rule as rtl/prbs_gen.v:
       new_bit = s[14] XOR s[13];  output new_bit;  s <= {s[13:0], new_bit}"""
    s = seed & 0x7FFF
    out = np.empty(n_bits, dtype=np.uint8)
    for i in range(n_bits):
        b = ((s >> 14) ^ (s >> 13)) & 1
        out[i] = b
        s = ((s << 1) | b) & 0x7FFF
    return out


# ---------------- 2. QPSK mapper, 3GPP TS 38.211 5.1.3 ----------------
def qpsk_map(bits):
    """d = [(1-2*b0) + j(1-2*b1)] / sqrt(2), b0 = first bit of the pair.
       Returns float symbols and the fixed-point (Q1.15) I and Q integers."""
    b0, b1 = bits[0::2].astype(int), bits[1::2].astype(int)
    i_fx = np.where(b0 == 0, Q15_INV_SQRT2, -Q15_INV_SQRT2)
    q_fx = np.where(b1 == 0, Q15_INV_SQRT2, -Q15_INV_SQRT2)
    sym = ((1 - 2 * b0) + 1j * (1 - 2 * b1)) / np.sqrt(2)
    return sym, i_fx, q_fx


# ---------------- 3. Delay-Doppler grid mapper ----------------
def dd_index(i, order=ORDER):
    """Symbol number i -> (delay l, Doppler k)."""
    if order == 0:              # delay-first
        return i % M, i // M
    return i // N, i % N        # Doppler-first


def dd_map(values, order=ORDER):
    """Place a 1-D list of M*N values on the grid X[k, l] (row = Doppler k, column = delay l).
       Memory address used by the RTL = k*M + l."""
    grid = np.zeros((N, M), dtype=values.dtype)
    for i, v in enumerate(values):
        l, k = dd_index(i, order)
        grid[k, l] = v
    return grid


def to_hex32(i_val, q_val):
    """Pack one symbol as 32 bits: {I[15:0], Q[15:0]} (two's complement)."""
    return f"{(int(i_val) & 0xFFFF):04X}{(int(q_val) & 0xFFFF):04X}"


# ---------------- 4. Plot of the final delay-Doppler grid ----------------
def plot_dd_grid(gi, gq, out_png=None, show=True, order=ORDER):
    """Plot X[k, l]: which QPSK point sits in each (delay l, Doppler k) cell,
       the I and Q values, and the constellation. Saves to out_png if given."""
    import matplotlib.pyplot as plt
    from matplotlib.colors import ListedColormap, BoundaryNorm
    from matplotlib.patches import Patch

    # bit pair b0b1 of each cell, recovered from the sign of I / Q
    b0 = (gi < 0).astype(int)
    b1 = (gq < 0).astype(int)
    pair = 2 * b0 + b1                                   # 0..3 -> "00","01","10","11"
    labels = ["00", "01", "10", "11"]
    pts = ["(+1+j)/√2", "(+1−j)/√2", "(−1+j)/√2", "(−1−j)/√2"]
    cat = ["#257de0", "#f47230", "#00b894", "#f2a600"]   # fixed categorical order
    ink, grid_c, axis_c = "#0b0b0b", "#e7e7e7", "#c2c2c2"

    fig = plt.figure(figsize=(15, 9), constrained_layout=True)
    gs = fig.add_gridspec(3, 2, width_ratios=[4, 1.3])
    ax_s = fig.add_subplot(gs[0, 0])
    ax_i = fig.add_subplot(gs[1, 0], sharex=ax_s)
    ax_q = fig.add_subplot(gs[2, 0], sharex=ax_s)
    ax_c = fig.add_subplot(gs[:, 1])
    ext = (-0.5, M - 0.5, N - 0.5, -0.5)                 # Doppler k = 0 at the top

    # (a) QPSK point per cell, bit pair written in the cell as a 2nd encoding
    ax_s.imshow(pair, cmap=ListedColormap(cat), norm=BoundaryNorm(np.arange(-0.5, 4), 4),
                aspect="auto", extent=ext, interpolation="nearest")
    if M * N <= 2048:
        for k in range(N):
            for l in range(M):
                ax_s.text(l, k, labels[pair[k, l]], ha="center", va="center", fontsize=5,
                          color=ink if pair[k, l] == 3 else "white")
    ax_s.set_title(f"QPSK symbol in each DD cell  X[k, l]   (bit pair b0b1, "
                   f"{'delay' if order == 0 else 'Doppler'}-first fill)", loc="left")
    ax_s.legend(handles=[Patch(color=c, label=f"{b}  {p}") for c, b, p in zip(cat, labels, pts)],
                loc="upper left", bbox_to_anchor=(1.0, 1.0), fontsize=8, frameon=False)

    # (b), (c) I and Q in Q1.15 - diverging blue <-> red around 0
    div = ListedColormap(["#ec4647", "#257de0"])         # only ±1/√2 occur in a QPSK grid
    for ax, g, name in ((ax_i, gi, "I"), (ax_q, gq, "Q")):
        im = ax.imshow(g, cmap=div, vmin=-Q15_INV_SQRT2 * 2, vmax=Q15_INV_SQRT2 * 2,
                       aspect="auto", extent=ext, interpolation="nearest")
        cb = fig.colorbar(im, ax=ax, ticks=[-Q15_INV_SQRT2, Q15_INV_SQRT2], pad=0.01)
        cb.ax.set_yticklabels([f"−{Q15_INV_SQRT2}\n(−1/√2)", f"+{Q15_INV_SQRT2}\n(+1/√2)"],
                              fontsize=8)
        cb.outline.set_visible(False)
        ax.set_title(f"{name} component (signed Q1.15)", loc="left")

    for ax in (ax_s, ax_i, ax_q):
        ax.set_ylabel("Doppler bin k")
        ax.set_yticks(range(0, N, max(1, N // 8)))
        ax.set_xticks(range(0, M, max(1, M // 16)))
        for s in ax.spines.values():
            s.set_color(axis_c)
    ax_q.set_xlabel("Delay bin l     (RTL address = k·M + l)")
    plt.setp(ax_s.get_xticklabels() + ax_i.get_xticklabels(), visible=False)

    # (d) constellation with how many cells use each point
    counts = np.bincount(pair.ravel(), minlength=4)
    a = Q15_INV_SQRT2 / 32768
    xy = [(a, a), (a, -a), (-a, a), (-a, -a)]
    ax_c.axhline(0, color=axis_c, lw=1); ax_c.axvline(0, color=axis_c, lw=1)
    for (x, y), c, b, n in zip(xy, cat, labels, counts):
        ax_c.scatter(x, y, s=180, color=c, edgecolor="white", linewidth=2, zorder=3)
        ax_c.annotate(f"{b}\n{n} cells", (x, y), xytext=(0, 16 if y > 0 else -16),
                      textcoords="offset points", ha="center",
                      va="bottom" if y > 0 else "top", fontsize=9, color=ink)
    ax_c.set_xlim(-1.2, 1.2); ax_c.set_ylim(-1.2, 1.2); ax_c.set_aspect("equal")
    ax_c.set_xticks([-1, -0.5, 0, 0.5, 1]); ax_c.set_yticks([-1, -0.5, 0, 0.5, 1])
    ax_c.grid(color=grid_c, lw=0.8)
    for s in ax_c.spines.values():
        s.set_visible(False)
    ax_c.set_xlabel("I"); ax_c.set_ylabel("Q")
    ax_c.set_title(f"QPSK constellation\n({M * N} symbols)", loc="left")

    fig.suptitle(f"OTFS delay-Doppler grid   M = {M} delay × N = {N} Doppler,  "
                 f"PRBS-15 seed 0x{SEED:04X}", x=0.01, ha="left", fontsize=13)
    if out_png:
        fig.savefig(out_png, dpi=150)
    if show:
        plt.show()
    plt.close(fig)


# =====================================================================================
# STEP 2: ISFFT   (delay-Doppler grid  ->  time-frequency grid)
#
#   X_TF[n, m] = 1/sqrt(N*M) * sum_k sum_l X_DD[l, k] * exp(+j2pi n k / N) * exp(-j2pi m l / M)
#
# Array conventions in this file:
#   G[k, l]  = DD grid as written by dd_map()  (row = Doppler k, column = delay l)
#   Y[n, m]  = TF grid                         (row = OFDM symbol n, column = subcarrier m)
# Hardware does it in two passes:
#   pass 1: N-point INVERSE DFT down every column l      (k -> n)   -> buffer P[n, l]
#   pass 2: M-point FORWARD DFT along every row n         (l -> m)   -> output Y[n, m]
# =====================================================================================
A_QPSK = Q15_INV_SQRT2   # |I| = |Q| of every input symbol (integer LSBs)
FULL   = 32767           # largest positive 16-bit value


# ---------------- 5. Float reference ----------------
def isfft_direct(G):
    """The formula above, written as a plain double sum (slow, but obviously right)."""
    Nn, Mm = G.shape
    k = np.arange(Nn)[:, None]
    l = np.arange(Mm)[None, :]
    Y = np.zeros((Nn, Mm), dtype=complex)
    for n in range(Nn):
        for m in range(Mm):
            Y[n, m] = np.sum(G * np.exp(2j * np.pi * (n * k / Nn - m * l / Mm)))
    return Y / np.sqrt(Nn * Mm)


def isfft(G):
    """Same thing with numpy FFTs.
       np.fft.ifft along k gives (1/N) sum_k exp(+j..)  -> multiply by N
       np.fft.fft  along l gives       sum_l exp(-j..)
       total scale N / sqrt(NM) = sqrt(N/M)."""
    Nn, Mm = G.shape
    return np.fft.fft(np.fft.ifft(G, axis=0), axis=1) * np.sqrt(Nn / Mm)


def sfft(Y):
    """Inverse of isfft (the receiver's SFFT): forward DFT along n, inverse DFT along m."""
    Nn, Mm = Y.shape
    return np.fft.fft(np.fft.ifft(Y, axis=1), axis=0) * np.sqrt(Mm / Nn)


# ---------------- 6. Fixed-point model of the Xilinx FFT IP ----------------
# IP configuration this model mirrors (see scripts/create_ip.tcl):
#   Pipelined Streaming I/O, fixed point, SCALED, 16-bit input = 16-bit output,
#   16-bit phase factors (twiddles), convergent rounding, natural-order output.
# The pipelined core works as radix-4 stages (pairs of radix-2 stages, plus one lone radix-2
# stage at the end if log2(L) is odd). After each stage the data is shifted right by the
# number of bits in the scaling schedule (0..3) and rounded. If the result does not fit in
# 16 bits the core raises event_fft_overflow.
# The IP is not bit-exact with this model (its rounding points and twiddle values differ a
# little), but it is very close: the testbench compares with a tolerance.
TW_BITS = 16


def stage_radices(L):
    s = int(np.log2(L))
    return [4] * (s // 2) + ([2] if s % 2 else [])


def _twiddles(e, L, inverse, quantize):
    """exp(-/+ j 2 pi e / L), rounded to TW_BITS-bit signed numbers when quantize=True."""
    w = np.exp((1 if inverse else -1) * 2j * np.pi * e / L)
    if not quantize:
        return w
    s = 2 ** (TW_BITS - 1)
    q = lambda v: np.clip(np.round(v * s), -s, s - 1) / s
    return np.where(e % L == 0, 1.0, q(w.real) + 1j * q(w.imag))   # x1 is done exactly


def _output_order(L):
    """The DIF stages leave the result in digit-reversed order: position -> frequency bin."""
    rad = stage_radices(L)
    bins = np.zeros(L, dtype=int)
    for pos in range(L):
        rem, span, weight, b = pos, L, 1, 0
        for r in rad:
            q = span // r
            b += (rem // q) * weight
            rem, span, weight = rem % q, q, weight * r
        bins[pos] = b
    return bins


def fft_fixed(x, inverse, sched, quantize=True, trace=None):
    """Radix-4 decimation-in-frequency FFT on every row of x (shape (B, L)).
       inverse=True uses exp(+j..) and has NO 1/L factor (same as the IP).
       sched[s] = right shift after stage s (first stage first).
       quantize=False -> pure float, no rounding (used for the self-test and the bounds).
       Returns (y in natural order, overflow flag, list of per-stage peak |I| or |Q|)."""
    x = np.array(x, dtype=complex)
    B, L = x.shape
    rad = stage_radices(L)
    assert len(sched) == len(rad), f"{L}-point needs {len(rad)} schedule entries"
    sgn = 1 if inverse else -1
    span, overflow, peaks = L, False, []
    for r, sh in zip(rad, sched):
        q = span // r
        v = x.reshape(B, L // span, r, q)                # v[b, block, i, j] = x[block*span + i*q + j]
        j = np.arange(q)
        out = np.empty_like(v)
        for p in range(r):                               # r-point DFT of the r inputs spaced q apart
            acc = 0
            for i in range(r):
                acc = acc + v[:, :, i, :] * np.round(np.exp(sgn * 2j * np.pi * i * p / r))  # 1, +-j, -1
            out[:, :, p, :] = acc * _twiddles(j * p, span, inverse, quantize)
        out = out / 2 ** sh                              # scaling schedule
        if quantize:
            out = np.round(out.real) + 1j * np.round(out.imag)   # np.round: ties to even = convergent
            overflow |= bool((out.real > FULL).any() or (out.real < -FULL - 1).any()
                             or (out.imag > FULL).any() or (out.imag < -FULL - 1).any())
        peaks.append(float(max(np.abs(out.real).max(), np.abs(out.imag).max())))
        x = out.reshape(B, L)
        if trace is not None:
            trace.append(x.copy())
        span = q
    y = np.empty_like(x)
    y[:, _output_order(L)] = x                           # natural-order output
    return y, overflow, peaks


def isfft_fixed(G, sched_n, sched_m):
    """Hardware model: integer grid G[k, l] -> integer TF grid Y[n, m].
       Pass 1: N-point inverse FFT on each column l (fed k = 0..N-1)  -> P[n, l]
       Pass 2: M-point forward FFT on each row n    (fed l = 0..M-1)  -> Y[n, m]"""
    y1, ov1, pk1 = fft_fixed(G.T, inverse=True, sched=sched_n)     # rows of G.T = columns of G
    P = y1.T                                                       # ping buffer [n, l]
    Y, ov2, pk2 = fft_fixed(P, inverse=False, sched=sched_m)
    return Y, P, ov1 or ov2, pk1 + pk2


def isfft_gain(sched_n, sched_m, Nn=N, Mm=M):
    """Hardware output = isfft(G) * this gain (unitary ISFFT -> IP with scaling)."""
    return np.sqrt(Nn * Mm) / 2 ** (sum(sched_n) + sum(sched_m))


# ---------------- 7. Worst case over ALL possible QPSK frames ----------------
# Every value inside the FFTs is a LINEAR function of the input grid: v = sum_i c_i * x_i.
# Each x_i is one of (+-A +- jA), so the largest |Re v| any frame can give is
#     sum_i  A * (|Re c_i| + |Im c_i|)
# (pick each x_i on its own to push Re v up), and the same for Im v. That is an exact
# worst case, not a guess, so a schedule that keeps it below 32767 can NEVER overflow.
def _stage_gains(L, inverse):
    """For each stage: the coefficient matrix c[input, node] of the unscaled float FFT."""
    trace = []
    fft_fixed(np.eye(L), inverse, [0] * len(stage_radices(L)), quantize=False, trace=trace)
    return trace                         # trace[s][input i, node]


_UNSCALED_CACHE = {}


def _unscaled_worst(Nn, Mm):
    """Worst-case |I| or |Q| after every stage with NO scaling (computed once per grid size)."""
    if (Nn, Mm) not in _UNSCALED_CACHE:
        peaks = []
        for c in _stage_gains(Nn, True):                  # pass 1: one column of N inputs
            peaks.append(A_QPSK * (np.abs(c.real) + np.abs(c.imag)).sum(axis=0).max())
        # pass 2: node = sum_l C[l, node] * P[n, l],   P[n, l] = sum_k G[k, l] e^{+j2pi nk/N}
        E = np.exp(2j * np.pi * np.outer(np.arange(Nn), np.arange(Nn)) / Nn)   # [n, k]
        for C in _stage_gains(Mm, False):
            coef = E[:, :, None, None] * C[None, None, :, :]                   # [n, k, l, node]
            w = (np.abs(coef.real) + np.abs(coef.imag)).sum(axis=(1, 2))       # [n, node]
            peaks.append(A_QPSK * w.max())
        _UNSCALED_CACHE[(Nn, Mm)] = peaks
    return _UNSCALED_CACHE[(Nn, Mm)]


def worst_case_peaks(sched_n, sched_m, Nn=N, Mm=M):
    """Worst-case |I| or |Q| (in LSBs) after every FFT stage, over every QPSK frame."""
    shifts = np.cumsum(list(sched_n) + list(sched_m))
    return [p / 2 ** s for p, s in zip(_unscaled_worst(Nn, Mm), shifts)]


def worst_case_frame(sched_n, sched_m, Nn=N, Mm=M):
    """The QPSK grid that drives the final output closest to full scale (to test the bound)."""
    C = _stage_gains(Mm, False)[-1]
    E = np.exp(2j * np.pi * np.outer(np.arange(Nn), np.arange(Nn)) / Nn)
    coef = E[:, :, None, None] * C[None, None, :, :]
    w = (np.abs(coef.real) + np.abs(coef.imag)).sum(axis=(1, 2))
    n, node = np.unravel_index(np.argmax(w), w.shape)
    c = coef[n, :, :, node]                                                    # [k, l]
    # maximise Re(c * x):  x_re = +A*sign(Re c),  x_im = -A*sign(Im c)
    return A_QPSK * (np.where(c.real >= 0, 1, -1) - 1j * np.where(c.imag >= 0, 1, -1))


# Keep the worst case this far below 32767, to cover the rounding and twiddle errors
# (a few LSBs) that the linear bound ignores. 1/64 of full scale is plenty.
MARGIN = 512


def choose_schedule(G, Nn=N, Mm=M):
    """Smallest total shift that cannot overflow; among those, the best SQNR on frame G."""
    from itertools import product
    rn, rm = stage_radices(Nn), stage_radices(Mm)
    feasible = []
    for sn in product(*[range(2 if r == 2 else 4) for r in rn]):
        for sm in product(*[range(2 if r == 2 else 4) for r in rm]):
            if max(worst_case_peaks(sn, sm, Nn, Mm)) <= FULL - MARGIN:
                feasible.append((sum(sn) + sum(sm), list(sn), list(sm)))
    best_total = min(t for t, _, _ in feasible)
    cands = [(sn, sm) for t, sn, sm in feasible if t == best_total]
    scored = [(sqnr_db(G, sn, sm), sn, sm) for sn, sm in cands]
    return max(scored), scored


def sqnr_db(G, sched_n, sched_m):
    Y, _, _, _ = isfft_fixed(G, sched_n, sched_m)
    ideal = isfft(G) * isfft_gain(sched_n, sched_m)
    err = Y - ideal
    return 10 * np.log10(np.mean(np.abs(ideal) ** 2) / np.mean(np.abs(err) ** 2))


def scale_sch_word(sched):
    """IP SCALE_SCH field: 2 bits per stage, first stage in bits [1:0] (PG109)."""
    return sum(s << (2 * i) for i, s in enumerate(sched))


def plot_tf_grid(Y, out_png=None, show=True):
    """|X_TF[n, m]| of the hardware output (in LSBs)."""
    import matplotlib.pyplot as plt
    fig, ax = plt.subplots(figsize=(12, 4), constrained_layout=True)
    im = ax.imshow(np.abs(Y), cmap="Blues", aspect="auto", interpolation="nearest",
                   extent=(-0.5, Y.shape[1] - 0.5, Y.shape[0] - 0.5, -0.5))
    cb = fig.colorbar(im, ax=ax, pad=0.01)
    cb.set_label("|X_TF| (LSB)")
    cb.outline.set_visible(False)
    ax.set_xlabel("Subcarrier m")
    ax.set_ylabel("OFDM symbol n")
    ax.set_title(f"Time-frequency grid after the ISFFT (fixed-point model), "
                 f"N = {Y.shape[0]} × M = {Y.shape[1]}", loc="left")
    for s in ax.spines.values():
        s.set_color("#c2c2c2")
    if out_png:
        fig.savefig(out_png, dpi=150)
    if show:
        plt.show()
    plt.close(fig)


def step2(gi, gq, out_dir, show):
    G = gi.astype(float) + 1j * gq.astype(float)

    print("\n" + "=" * 78 + "\nSTEP 2: ISFFT\n" + "=" * 78)

    # 1. float reference: two ways, and the inverse
    Yd, Yf = isfft_direct(G), isfft(G)
    assert np.allclose(Yd, Yf, rtol=0, atol=1e-6 * np.abs(Yd).max()), "direct sum != numpy ISFFT"
    assert np.allclose(sfft(Yf), G, rtol=0, atol=1e-6 * A_QPSK), "sfft(isfft(X)) != X"
    print(f"[float] direct double sum vs numpy FFTs: max diff = {np.abs(Yd - Yf).max():.2e} LSB  OK")
    print(f"[float] sfft(isfft(X)) == X: max diff = {np.abs(sfft(Yf) - G).max():.2e} LSB  OK")
    # self-test of the fixed-point FFT structure (no rounding) against numpy
    for L in (N, M):
        xr = np.random.default_rng(1).standard_normal((3, L)) * 1000
        for inv in (False, True):
            y, _, _ = fft_fixed(xr, inv, [0] * len(stage_radices(L)), quantize=False)
            ref = np.fft.ifft(xr, axis=1) * L if inv else np.fft.fft(xr, axis=1)
            assert np.allclose(y, ref), f"radix-4 model wrong for L={L}, inverse={inv}"
    print(f"[model] radix-4 FFT structure (no rounding) == numpy for L = {N}, {M}  OK")

    # 2. scaling schedule
    (best_sqnr, sn, sm), scored = choose_schedule(G)
    print(f"\n[scaling] conservative PG109 schedule  N: [3,2]  M: [3,2,2]  -> total shift 12")
    print(f"[scaling] worst case over ALL QPSK frames, per stage (limit {FULL - MARGIN} LSB):")
    for name, s_n, s_m in (("conservative", [3, 2], [3, 2, 2]), ("chosen", sn, sm)):
        wc = worst_case_peaks(s_n, s_m)
        print(f"   {name:12s} N{s_n} M{s_m}: " + ", ".join(f"{v:7.0f}" for v in wc)
              + f"   SQNR on this frame {sqnr_db(G, s_n, s_m):5.1f} dB")
    print(f"[scaling] candidates with the minimum total shift {sum(sn) + sum(sm)}:")
    for q, a, b in sorted(scored, reverse=True):
        print(f"   N{a} M{b}: SQNR {q:5.1f} dB")
    one_less = [(a, b) for a in ([sn[0] - 1, sn[1]], [sn[0], sn[1] - 1]) for b in [sm] if min(a) >= 0]
    wc_less = max(worst_case_peaks(one_less[0][0], sm)) if one_less else float("nan")
    print(f"[scaling] one bit less (N{one_less[0][0]} M{sm}) would allow up to {wc_less:.0f} LSB "
          f"-> {'can overflow' if wc_less > FULL else 'fits'}")

    # 3. fixed-point run with the chosen schedule
    Y, P, ovf, peaks = isfft_fixed(G, sn, sm)
    g = isfft_gain(sn, sm)
    ideal = Yf * g
    err = Y - ideal
    max_err = max(np.abs(err.real).max(), np.abs(err.imag).max())
    print(f"\n[fixed] SCALE_SCH: N-point IFFT = {sn} -> {len(sn)*2}'b{scale_sch_word(sn):0{len(sn)*2}b},"
          f"  M-point FFT = {sm} -> {len(sm)*2}'b{scale_sch_word(sm):0{len(sm)*2}b}")
    print(f"[fixed] overall gain = 1/2^{sum(sn) + sum(sm)} = {2.0 ** -(sum(sn) + sum(sm)):.3e}"
          f"   vs unitary 1/sqrt(NM) = {1 / np.sqrt(N * M):.3e}"
          f"   -> hardware = unitary x {g:.6f} (= 1/{1 / g:.0f})")
    print(f"[fixed] peak |I|,|Q| per stage on this frame: " + ", ".join(f"{p:.0f}" for p in peaks)
          + f"   overflow: {ovf}")
    print(f"[fixed] max error vs float = {max_err:.2f} LSB,  RMS output = "
          f"{np.sqrt(np.mean(np.abs(ideal) ** 2) / 2):.0f} LSB per I/Q,  SQNR = {best_sqnr:.1f} dB")

    # stress tests: the frame the bound says is worst, plus random frames
    Gw = worst_case_frame(sn, sm)
    Yw, _, ovw, pkw = isfft_fixed(Gw, sn, sm)
    print(f"[stress] worst-case frame: peak {max(pkw):.0f} LSB (bound {max(worst_case_peaks(sn, sm)):.0f})"
          f", overflow: {ovw}")
    if one_less:
        _, _, ovw2, pkw2 = isfft_fixed(worst_case_frame(*one_less[0]), *one_less[0])
        print(f"[stress] same idea with one bit less, N{one_less[0][0]} M{sm}: "
              f"peak {max(pkw2):.0f}, overflow: {ovw2}   (shows the check is tight)")
    rng = np.random.default_rng(7)
    worst_rand, ov_rand, max_err_rand = 0, False, 0
    for _ in range(200):
        Gr = A_QPSK * (rng.choice([-1, 1], (N, M)) + 1j * rng.choice([-1, 1], (N, M)))
        Yr, _, o, pk = isfft_fixed(Gr, sn, sm)
        e = Yr - isfft(Gr) * g
        worst_rand, ov_rand = max(worst_rand, max(pk)), ov_rand or o
        max_err_rand = max(max_err_rand, np.abs(e.real).max(), np.abs(e.imag).max())
    print(f"[stress] 200 random QPSK frames: largest peak {worst_rand:.0f} LSB, any overflow: {ov_rand},"
          f" max error {max_err_rand:.2f} LSB")

    # 4. expected output file, hardware order: n-major (for n: for m:)
    with open(os.path.join(out_dir, "expected_tf.hex"), "w") as f:
        for n in range(N):
            for m in range(M):
                f.write(to_hex32(Y[n, m].real, Y[n, m].imag) + "\n")

    # walk-through
    print(f"\nWalk-through (pass 1 = {N}-pt IFFT down column l = 0, pass 2 = {M}-pt FFT along row n = 0)")
    print("  input column l = 0:  " + ", ".join(f"({int(G[k, 0].real):+d},{int(G[k, 0].imag):+d})"
                                                for k in range(4)) + ", ...   (k = 0, 1, 2, 3 ...)")
    p_ideal = np.fft.ifft(G, axis=0) * N / 2 ** sum(sn)
    print("  after pass 1, P[n, 0]:")
    for n in range(3):
        print(f"     n={n}: fixed ({int(P[n, 0].real):+6d},{int(P[n, 0].imag):+6d})"
              f"   float ({p_ideal[n, 0].real:+9.2f},{p_ideal[n, 0].imag:+9.2f})")
    print("  after pass 2 = output X_TF[n=0, m]   (line number in expected_tf.hex = n*M + m)")
    print("     m |  unitary float   |  x gain = expected (float) |  fixed I, Q    | hex")
    for m in range(5):
        u = Yf[0, m]
        print(f"    {m:2d} | {u.real:+8.0f}{u.imag:+8.0f}j | {ideal[0, m].real:+9.2f} {ideal[0, m].imag:+9.2f}j     |"
              f" {int(Y[0, m].real):+6d}, {int(Y[0, m].imag):+6d} | {to_hex32(Y[0, m].real, Y[0, m].imag)}")
    print(f"\nWrote {os.path.normpath(os.path.join(out_dir, 'expected_tf.hex'))}"
          f"  ({N * M} lines, n-major, {{I[15:0], Q[15:0]}})")

    png = os.path.normpath(os.path.join(out_dir, "tf_grid.png"))
    plot_tf_grid(Y, out_png=png, show=show)
    print(f"Wrote {png}")
    return sn, sm


if __name__ == "__main__":
    import sys
    n_sym = M * N
    bits = prbs15(2 * n_sym)
    sym, i_fx, q_fx = qpsk_map(bits)
    gi, gq = dd_map(i_fx), dd_map(q_fx)

    # expected memory contents, one line per address (address = k*M + l)
    here = os.path.dirname(os.path.abspath(__file__))
    out_dir = os.path.join(here, "..", "sim")
    os.makedirs(out_dir, exist_ok=True)
    with open(os.path.join(out_dir, "expected_grid.hex"), "w") as f:
        for k in range(N):
            for l in range(M):
                f.write(to_hex32(gi[k, l], gq[k, l]) + "\n")
    with open(os.path.join(out_dir, "expected_bits.txt"), "w") as f:
        f.write("".join(map(str, bits)) + "\n")

    # walk-through of the first symbols
    print(f"Grid: M = {M} delay bins x N = {N} Doppler bins = {n_sym} QPSK symbols = {2*n_sym} bits")
    print(f"First 16 bits: {''.join(map(str, bits[:16]))}\n")
    print(" i | bits |   symbol (float)    | I, Q (Q1.15)    | (l, k)")
    for i in range(6):
        l, k = dd_index(i)
        print(f"{i:2d} |  {bits[2*i]}{bits[2*i+1]}  | {sym[i].real:+.4f} {sym[i].imag:+.4f}j  |"
              f" {i_fx[i]:+6d}, {q_fx[i]:+6d} | ({l}, {k})")
    print(f"\nWrote {os.path.normpath(os.path.join(out_dir, 'expected_grid.hex'))}")

    # plot of the final delay-Doppler mapping  (--no-show: only save the PNG)
    png = os.path.normpath(os.path.join(out_dir, "dd_grid.png"))
    plot_dd_grid(gi, gq, out_png=png, show="--no-show" not in sys.argv)
    print(f"Wrote {png}")

    # step 2: ISFFT
    step2(gi, gq, out_dir, show="--no-show" not in sys.argv)

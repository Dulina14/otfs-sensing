# OTFS transmitter on FPGA, step 1: PRBS → QPSK → delay-Doppler grid

```
prbs_gen ──2 bits──► qpsk_mapper ──I,Q──► dd_grid_mapper ──► block RAM (address = k*M + l)
(PRBS-15)            (3GPP 38.211)        (l = i mod M, k = i div M)
```

| Folder | What is in it |
|---|---|
| `python/golden_model.py` | Reference model of all three blocks. Writes `sim/expected_grid.hex` |
| `rtl/prbs_gen.v` | PRBS-15 (x^15 + x^14 + 1), 2 bits per clock |
| `rtl/qpsk_mapper.v` | QPSK, Q1.15 output (±23170 = ±0.7071) |
| `rtl/dd_grid_mapper.v` | Writes symbols onto the M × N grid in block RAM; stops after one frame |
| `rtl/otfs_tx_step1.v` | Top level connecting the three |
| `tb/tb_otfs_tx_step1.v` | Reads the whole grid back and compares it with the Python file. Prints PASS or FAIL |

Grid for now: **M = 64 delay bins × N = 16 Doppler bins** (small, so simulation is fast).
Change `M`, `N`, `ORDER` and `SEED` in **both** `golden_model.py` and the testbench.

## Run it

1. **Golden vectors**
   ```
   cd python
   python golden_model.py
   ```
   Prints the first symbols (bits → symbol → (l, k)) and writes `sim/expected_grid.hex`.

2. **Simulate in Vivado**
   - New RTL project, part `xcvu9p-flga2104-2L-e` (or pick the VCU118 board).
   - *Add Sources*: everything in `rtl/`. *Add Simulation Sources*: `tb/tb_otfs_tx_step1.v`.
   - Add `sim/expected_grid.hex` as a simulation source too, so Vivado copies it next to the simulator.
   - Set `tb_otfs_tx_step1` as top, then *Run Behavioral Simulation* → *Run All*.
   - The Tcl console should show `PASS: all 1024 grid entries match the Python model`.
   - In the waveform window, look at `u_prbs/m_bits`, `u_qpsk/m_i`, `u_qpsk/m_q`, `u_grid/l`, `u_grid/k`.

   **Or with Icarus Verilog** (quick, free):
   ```
   cd sim
   iverilog -g2012 -o tb.vvp ../tb/tb_otfs_tx_step1.v ../rtl/*.v
   vvp tb.vvp
   gtkwave tb_otfs_tx_step1.vcd      # optional: view the waveforms
   ```

## How the blocks talk: valid / ready
Every link uses the AXI-Stream style handshake: data moves only on a clock edge where
`valid` **and** `ready` are both 1. The PRBS only advances when the QPSK mapper takes its
bits, and the grid mapper drops `ready` when the frame is full, so the whole chain pauses.
The Xilinx FFT IP used in the next steps has the same interface.

## Next steps
1. Read the grid out in both orders, row by row and column by column. That is the corner turn needed for the ISFFT.
2. ISFFT = DFT along delay for each Doppler row, then IDFT along Doppler for each delay column, using the Xilinx FFT IP. Add the same step to `golden_model.py` with numpy first.
3. Heisenberg transform = IFFT per OFDM symbol + cyclic prefix (the normal OFDM modulator).
4. Scale up M and N towards the real grid.

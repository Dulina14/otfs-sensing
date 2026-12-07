# OTFS sensing: ISAC simulation and FPGA baseband

Group 20 final-year project, University of Moratuwa.
An integrated sensing and communication (ISAC) head at 5.85 GHz that uses an OTFS
waveform to detect a UAV and extract its rotor micro-Doppler.

| Folder | What it is |
|---|---|
| [`isac_sim/`](isac_sim) | Python package: OFDM/OTFS ISAC simulation of drone rotor micro-Doppler (scenario presets, channel, radar processing, NSP/SET time-frequency analysis, feature extraction). Reproduces and extends Wei et al., 2024. |
| [`fpga_otfs/`](fpga_otfs) | OTFS **transmitter** on FPGA, step 1: PRBS → QPSK → delay-Doppler grid, with a Python golden model and a self-checking testbench. |
| [`fpga_rx/`](fpga_rx) | Sensing **receiver** chain on FPGA (Zybo prototype): front end → OFDM FFT → CSI estimation with static-channel cancellation → range IFFT → MTI, with a bit-accurate Python model, block testbenches and Vivado Tcl scripts. |

Each FPGA folder has its own README with run instructions.

## Layout

The repository root matches the local `fyp2/` working folder, so relative paths keep working.
For example, `fpga_rx/python/gen_vectors.py` and `analyze.py` import `isac_sim` from the repository root.

```
otfs-sensing/
├── isac_sim/          Python ISAC simulation package
├── fpga_otfs/         OTFS TX: rtl/ tb/ python/ sim/ project_1/ (Vivado project file + IP .xci)
├── fpga_rx/           Sensing RX: rtl/ tb/ python/ scripts/ sim/ data/ docs/
└── requirements.txt   numpy, matplotlib
```

## Setup

```bash
pip install -r requirements.txt
python -c "import isac_sim; print(isac_sim.project_5p85())"
```

## What is not in git

These are generated, so `.gitignore` leaves them out:

- **`fpga_rx/data/*.bin`** (`rx_in.bin`, `ref_in.bin`, `tx_frame_sc16.bin`, `model_out.bin`): run
  `python fpga_rx/python/gen_vectors.py --symbols 2048`.
- **`fpga_rx/vivado/`**: run `source fpga_rx/scripts/create_project.tcl` in Vivado.
- **Vivado build output** (`*.cache`, `*.gen`, `*.runs`, `*.sim`, `*.ip_user_files`, logs, bitstreams):
  Vivado recreates these from the `.xpr` and the `.xci` files.

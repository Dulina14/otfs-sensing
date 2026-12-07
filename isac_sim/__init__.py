"""isac_sim - ISAC (OFDM/OTFS) drone rotor micro-Doppler simulation.

Group 20, University of Moratuwa. Reproduction/extension of
J. Wei et al., "UAV's Rotor Micro-Doppler Feature Extraction Using Integrated
Sensing and Communication Signal: Algorithm Design and Testbed Evaluation", 2024.
"""
from .config import Scenario, paper_table1, project_5p85  # noqa: F401
from .pipeline import extract_rotor, run_sensing  # noqa: F401

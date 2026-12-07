@echo off
rem ===========================================================================
rem run_block_tbs.bat - per-block RTL testbenches in Vivado xsim (no project)
rem Needs sim\*.hex + sim\tb_cfg.vh from python\make_tb_vectors.py
rem Edit VIV if Vivado is installed somewhere else.
rem ===========================================================================
set VIV=D:\AMDDesignTools\2026.1\Vivado\bin
cd /d "%~dp0..\sim"
for %%t in (rx_regs rx_frontend csi_est range_mti) do (
    call "%VIV%\xvlog.bat" -i . ..\tb\tb_%%t.v ..\rtl\%%t.v > xvlog_%%t.log || (echo xvlog failed for %%t & type xvlog_%%t.log & exit /b 1)
    call "%VIV%\xelab.bat" tb_%%t -s snap_%%t > xelab_%%t.log || (echo xelab failed for %%t & type xelab_%%t.log & exit /b 1)
    call "%VIV%\xsim.bat" snap_%%t -R | findstr /C:"tb_" /C:"MISMATCH"
)

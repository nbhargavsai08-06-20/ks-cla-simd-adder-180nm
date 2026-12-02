@echo off
rem PROGRAM_V5_CLA4_HDMI_TOP.bat -- load build_v5\fpga_cla4_hdmi_top.bit into the Boolean board (USB-JTAG).
rem Bhargav Sai N, 2025102032.  Board plugged in (PROG UART micro-USB), power ON.
setlocal
set "VIVBIN=C:\AMDDesignTools\2026.1\Vivado\bin"
cd /d "%~dp0"
if not exist build_v5 mkdir build_v5
call "%VIVBIN%\vivado.bat" -mode batch -nojournal -log build_v5\program_fpga_cla4_hdmi_top.log -source scripts\program.tcl -tclargs build_v5\fpga_cla4_hdmi_top.bit
findstr /C:"PROGRAM:" build_v5\program_fpga_cla4_hdmi_top.log
pause

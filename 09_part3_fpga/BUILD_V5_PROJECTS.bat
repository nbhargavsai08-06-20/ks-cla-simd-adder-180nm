@echo off
rem ===========================================================================
rem BUILD_V5_PROJECTS.bat -- Part III v5: creates the 4 Vivado projects in
rem vivado_projects\ (fpga_cla4_top, fpga_cla4_hdmi_top, fpga_simd_top,
rem fpga_simd_hdmi_top) and builds a bitstream for each into build_v5\.
rem Bhargav Sai N, 2025102032.  Double-click it.  No board needed.  About 15 min.
rem ===========================================================================
setlocal
set "VIVBIN=C:\AMDDesignTools\2026.1\Vivado\bin"
cd /d "%~dp0"
if not exist build_v5 mkdir build_v5
call "%VIVBIN%\vivado.bat" -mode batch -nojournal -log build_v5\create_projects.log -source p3v5\scripts\create_projects.tcl
echo.
echo ===== PART3 v5 SUMMARY =====
findstr /C:"PART3V5:" build_v5\create_projects.log
echo PART3V5: finished > build_v5\BUILD_DONE.txt
echo Done. You can close this window.
pause

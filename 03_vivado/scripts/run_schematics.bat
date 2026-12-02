@echo off
rem run_schematics.bat -- export synthesized schematics (opens and closes the Vivado GUI)
setlocal
set "VIVBIN=C:\AMDDesignTools\2026.1\Vivado\bin"
cd /d "%~dp0.."
if not exist "logs" mkdir "logs"
call "%VIVBIN%\vivado.bat" -mode tcl -nojournal -log "logs\export_schematics.log" -source scripts\export_schematics.tcl
echo STEP3: schematic export finished, exit code %ERRORLEVEL%

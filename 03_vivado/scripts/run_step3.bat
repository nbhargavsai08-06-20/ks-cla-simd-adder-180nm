@echo off
rem ==========================================================================
rem run_step3.bat -- Step 3: Vivado synthesis + XSim post-synthesis simulation
rem Bhargav Sai N, 2025102032
rem Run from anywhere:  "C:\Sem 3\vlsi_pro\03_vivado\scripts\run_step3.bat"
rem Writes ONLY inside 03_vivado\ (cla4_reg\, simd_adder8_reg\, .Xil\).
rem ==========================================================================
setlocal
set "VIVBIN=C:\AMDDesignTools\2026.1\Vivado\bin"
set "GLBL=C:\AMDDesignTools\2026.1\data\verilog\src\glbl.v"
if not exist "%GLBL%" set "GLBL=C:\AMDDesignTools\2026.1\Vivado\data\verilog\src\glbl.v"
if not exist "%GLBL%" (echo STEP3 ERROR: glbl.v not found & exit /b 1)
cd /d "%~dp0.."
for %%T in (cla4_reg simd_adder8_reg) do call :one %%T
echo STEP3: all done
goto :eof

:one
set "T=%~1"
if not exist "%T%\logs" mkdir "%T%\logs"
if not exist "%T%\sim"  mkdir "%T%\sim"
echo ===== STEP3: synthesis of %T% =====
call "%VIVBIN%\vivado.bat" -mode batch -nojournal -log "%T%\logs\synth_%T%.log" -source scripts\synth.tcl -tclargs %T%
echo STEP3: vivado exit code %ERRORLEVEL% for %T%
if not exist "%T%\netlist\%T%_postsynth_funcsim.v" (echo STEP3 ERROR: no netlist for %T%, skipping XSim & goto :eof)
echo ===== STEP3: post-synthesis XSim of %T% =====
pushd "%T%\sim"
call "%VIVBIN%\xvlog.bat" --log xvlog.log "..\netlist\%T%_postsynth_funcsim.v" "..\..\tb\tb_%T%_postsynth.v" "%GLBL%"
echo STEP3: xvlog exit code %ERRORLEVEL%
call "%VIVBIN%\xelab.bat" --log xelab.log -debug typical -L unisims_ver -s snap_%T% work.tb_%T%_postsynth work.glbl
echo STEP3: xelab exit code %ERRORLEVEL%
call "%VIVBIN%\xsim.bat" snap_%T% -R --log xsim.log
echo STEP3: xsim exit code %ERRORLEVEL%
popd
goto :eof

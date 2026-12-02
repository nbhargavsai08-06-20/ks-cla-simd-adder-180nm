## clk_10ns.xdc -- Step 3 timing-only constraint (Bhargav Sai N, 2025102032)
## Used for BOTH cla4_reg and simd_adder8_reg.
## 10 ns period (100 MHz, same as the Boolean board oscillator), 50 % duty cycle.
## No pin (PACKAGE_PIN / IOSTANDARD) constraints and NO input/output delay
## constraints: those depend on the Part III board wrapper and are left unresolved.
create_clock -name clk -period 10.000 -waveform {0.000 5.000} [get_ports clk]

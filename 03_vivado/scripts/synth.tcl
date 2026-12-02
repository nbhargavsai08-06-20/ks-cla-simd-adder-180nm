# ============================================================================
# synth.tcl -- Step 3 Vivado non-project synthesis for one top module
# Bhargav Sai N, 2025102032
# Usage (from 03_vivado\):  vivado -mode batch -source scripts/synth.tcl -tclargs <top>
#   <top> = cla4_reg | simd_adder8_reg
# Reads the EXISTING RTL in place from ..\02_verilog\rtl (nothing is copied).
# Writes only inside 03_vivado\<top>\.
# ============================================================================
set top  [lindex $argv 0]
set part xc7s50csga324-1            ;# speed grade -1 PROVISIONAL (from project_2), pending confirmation

set here [file normalize [file dirname [info script]]]      ;# ...\03_vivado\scripts
set viv  [file normalize [file join $here ..]]              ;# ...\03_vivado
set rtl  [file normalize [file join $viv .. 02_verilog rtl]]
set out  [file join $viv $top]
foreach d {reports netlist schematic} { file mkdir [file join $out $d] }

# ---- dependency trees (testbenches are NOT included) ------------------------
set common {dff_bank.v pg_block4.v prefix_ks4.v sum_block4.v cla4_core.v}
switch -- $top {
    cla4_reg        { set files [concat $common {cla4_reg.v}] }
    simd_adder8_reg { set files [concat $common {carry_gate.v simd_adder8_core.v simd_adder8_reg.v}] }
    default         { error "unknown top '$top'" }
}
set src {}
foreach f $files { lappend src [file join $rtl $f] }
puts "STEP3: top=$top part=$part"
puts "STEP3: sources = $src"

read_verilog $src
read_xdc [list [file join $viv constraints clk_10ns.xdc]]   ;# [list] because the path contains a space ('Sem 3')

# ---- synthesis (Vivado defaults: -flatten_hierarchy rebuilt) ---------------
synth_design -top $top -part $part

# ---- reports ----------------------------------------------------------------
set r [file join $out reports]
report_utilization                -file [file join $r utilization.rpt]
report_utilization -hierarchical  -file [file join $r utilization_hier.rpt]
report_timing_summary -delay_type min_max -report_unconstrained -max_paths 10 -file [file join $r timing_summary.rpt]
report_timing -delay_type max -max_paths 10 -path_type full -file [file join $r timing_setup_paths.rpt]
report_timing -delay_type min -max_paths 10 -path_type full -file [file join $r timing_hold_paths.rpt]
check_timing -verbose             -file [file join $r check_timing.rpt]
report_clocks                     -file [file join $r clocks.rpt]
if {[catch {report_drc -file [file join $r drc.rpt]} msg]} { puts "STEP3: report_drc failed: $msg" }

# list of every cell and its type (evidence for register/LUT structure)
set fh [open [file join $r cells.txt] w]
foreach c [lsort [get_cells -hierarchical -filter {IS_PRIMITIVE}]] {
    puts $fh "[get_property REF_NAME $c]\t$c"
}
close $fh

# ---- netlists / checkpoint --------------------------------------------------
set n [file join $out netlist]
write_checkpoint -force [file join $n ${top}_synth.dcp]
write_verilog -mode funcsim -force [file join $n ${top}_postsynth_funcsim.v]

# ---- schematic evidence (PDF), if this Vivado supports it in batch ----------
if {[catch {write_schematic -format pdf -orientation landscape -force [file join $out schematic ${top}_synth_schematic.pdf]} msg]} {
    puts "STEP3: write_schematic not available in batch: $msg"
}
puts "STEP3: done $top"

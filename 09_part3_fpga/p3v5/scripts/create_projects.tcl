# ============================================================================
# create_projects.tcl -- Part III v5: makes the 4 Vivado projects
#   vivado_projects\fpga_cla4_top       (board only)
#   vivado_projects\fpga_cla4_hdmi_top  (board + monitor)
#   vivado_projects\fpga_simd_top       (board only)
#   vivado_projects\fpga_simd_hdmi_top  (board + monitor)
# then runs synthesis, implementation and write_bitstream in each, and copies
# the .bit + timing/utilisation reports to 09_part3_fpga\build_v5\.
# Bhargav Sai N, 2025102032.
# Usage (from 09_part3_fpga\): vivado -mode batch -source p3v5/scripts/create_projects.tcl [-tclargs <name> ...]
# Sources are imported into each project (import_files); 02_verilog\rtl itself is
# only read, never edited.
# ============================================================================
set part xc7s50csga324-1
set here [file normalize [file dirname [info script]]]
set v5   [file normalize [file join $here ..]]
set p3   [file normalize [file join $v5 ..]]
set rtl2 [file normalize [file join $p3 .. 02_verilog rtl]]
set outd [file join $p3 build_v5]
file mkdir $outd

set all {fpga_cla4_hdmi_top fpga_simd_hdmi_top fpga_cla4_top fpga_simd_top}
set todo [expr {[llength $argv] ? $argv : $all}]

foreach name $todo {
    set dut {dff_bank.v pg_block4.v prefix_ks4.v sum_block4.v cla4_core.v}
    if {[string match fpga_cla4* $name]} {
        set dut [concat $dut {cla4_reg.v}]; set sys p5_cla4_sys.v
    } else {
        set dut [concat $dut {carry_gate.v simd_adder8_core.v simd_adder8_reg.v}]; set sys p5_simd8_sys.v
    }
    set hdmi [string match *hdmi* $name]
    set src {}
    foreach f $dut { lappend src [file join $rtl2 $f] }
    lappend src [file join $p3 rtl p3_common.v] [file join $v5 rtl p5_ctrl.v] [file join $v5 rtl $sys] \
                [file join $v5 tops ${name}.v]
    if {$hdmi} {
        lappend src [file join $p3 rtl p3_dvi_tx.v] [file join $v5 rtl p5_roll_scope.v] [file join $p3 rtl p3_font.vh]
        set xdc [file join $v5 constraints boolean_v5_hdmi.xdc]
    } else {
        set xdc [file join $v5 constraints boolean_v5_board.xdc]
    }
    set pdir [file join $p3 vivado_projects $name]
    puts "PART3V5: create $name in $pdir"
    create_project -force $name $pdir -part $part
    set_property target_language Verilog [current_project]
    import_files -norecurse -fileset sources_1 $src
    import_files -fileset constrs_1 [list $xdc]
    if {$hdmi} {
        set vh [get_files -of_objects [get_filesets sources_1] *p3_font.vh]
        set_property file_type {Verilog Header} $vh
        set_property is_global_include true $vh
    }
    set_property top $name [get_filesets sources_1]
    update_compile_order -fileset sources_1

    launch_runs synth_1 -jobs 4
    wait_on_run synth_1
    if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { puts "PART3V5: $name SYNTH FAILED"; continue }
    launch_runs impl_1 -to_step write_bitstream -jobs 4
    wait_on_run impl_1
    if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { puts "PART3V5: $name IMPL FAILED"; continue }

    open_run impl_1
    set rd [file join $outd $name]; file mkdir $rd
    report_timing_summary -delay_type min_max -max_paths 10 -file [file join $rd timing_summary.rpt]
    report_utilization -file [file join $rd utilization.rpt]
    report_utilization -hierarchical -file [file join $rd utilization_hier.rpt]
    report_power -file [file join $rd power.rpt]
    report_clock_utilization -file [file join $rd clock_utilization.rpt]
    if {[catch {report_timing -from [get_cells -hier -filter {NAME =~ u_sys/u_dut/* && IS_SEQUENTIAL}] \
            -to [get_cells -hier -filter {NAME =~ u_sys/u_dut/* && IS_SEQUENTIAL}] -max_paths 10 -path_type full \
            -file [file join $rd timing_dut_internal.rpt]} m]} { puts "PART3V5: dut timing report failed: $m" }
    set wns [get_property SLACK [get_timing_paths -delay_type max]]
    set whs [get_property SLACK [get_timing_paths -delay_type min]]
    set bit [file join $pdir ${name}.runs impl_1 ${name}.bit]
    file copy -force $bit [file join $outd ${name}.bit]
    puts "PART3V5: $name WNS=$wns ns WHS=$whs ns"
    puts "PART3V5: BITSTREAM [file join $outd ${name}.bit]"
    close_project
}
puts "PART3V5: all done"

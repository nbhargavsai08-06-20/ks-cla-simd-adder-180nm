# ============================================================================
# export_schematics.tcl -- export the SYNTHESIZED schematics from the Vivado GUI
# Bhargav Sai N, 2025102032 · Step 3
# write_schematic needs an open schematic window, so this runs Vivado with its
# GUI: opens each synthesized checkpoint (read-only use), shows the schematic of
# the whole netlist, writes PDF + SVG into 03_vivado\<top>\schematic\, then quits.
# Usage: run_schematics.bat (double-click). Writes only inside 03_vivado.
# ============================================================================
set here [file normalize [file dirname [info script]]]
set viv  [file normalize [file join $here ..]]
start_gui
foreach top {cla4_reg simd_adder8_reg} {
    set out [file join $viv $top schematic]
    file mkdir $out
    open_checkpoint [file join $viv $top netlist ${top}_synth.dcp]
    set objs [concat [get_cells -hierarchical -filter {IS_PRIMITIVE}] [get_ports]]
    if {[catch {
        show_schematic -name sch_$top $objs
        write_schematic -force -format pdf -orientation landscape -scope all -name sch_$top [file join $out ${top}_synth_schematic.pdf]
        write_schematic -force -format svg -scope all -name sch_$top [file join $out ${top}_synth_schematic.svg]
    } msg]} {
        puts "STEP3: schematic export failed for $top: $msg"
    } else {
        puts "STEP3: schematic written for $top"
    }
    close_design
}
stop_gui
exit

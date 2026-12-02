#!/bin/bash
# Opens one layout in Magic, one waveform in GTKWave, or one ngspice plot window, so you can press Win+Shift+S.
# Bhargav Sai N, 2025102032. Run via OPEN_FOR_SCREENSHOT.bat.
R="/mnt/c/Sem 3/vlsi_pro"; AG="$R/tools/screenshot_scripts"
L=( "05_magic/cells/inv/run1_draw/magic inv" "05_magic/cells/nand2/run1_draw/magic nand2" "05_magic/cells/nor2/run1_draw/magic nor2"
    "05_magic/cells/aoi21/run3_pm12c/magic aoi21" "05_magic/cells/oai21/run3_pm12c/magic oai21" "05_magic/cells/tspc11/run2_draw/magic tspc11"
    "05_magic/step5g_cla4/run2/magic cla4_top" "05_magic/step5i_blocks/run1/magic pg_top" "05_magic/step5i_blocks/run1/magic carry_top"
    "05_magic/step5i_blocks/run1/magic sum_top" "05_magic/step5h_simd8/run2/magic simd8_top" "05_magic/step5h_simd8/run2/magic base8_top"
    "05_magic/step5h_simd8/run2/magic carry_gate" )
G=( 01_cla4_reg_latency 02_simd_core_modes 03_simd_reg_pipeline 04_carry_gate_truth_table )
echo "Magic layouts:"; for i in "${!L[@]}"; do echo "  m$i  ${L[$i]##* }"; done
echo "GTKWave views:"; for i in "${!G[@]}"; do echo "  g$i  ${G[$i]}"; done
echo "ngspice: n  (pick a .raw path)"; read -p "choice: " c
case $c in
 m*) set -- ${L[${c#m}]}; cd "$R/$1"; T=$(python3 -c "import os;print(os.path.relpath('$R/given_by_prof/SCN6M_DEEP.09.tech27'))"); CELL=$2 magic -d XR -T "$T" "$AG/view_magic.tcl";;
 g*) cd "$R/03_vivado/gtkwave_screenshots"; gtkwave -a "${G[${c#g}]}.gtkw";;
 n) read -p "raw file (relative to vlsi_pro): " f; read -p "vectors (e.g. v(in) v(out)): " v; cd "$R"
    printf "* plot\n.control\nload '%s'\nset curplottitle=\"Bhargav 2025102032\"\nplot %s title 'Bhargav 2025102032'\n.endc\n.end\n" "$R/$f" "$v" > /tmp/p.cir; ngspice /tmp/p.cir;;
esac

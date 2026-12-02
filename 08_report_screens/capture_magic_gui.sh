#!/bin/bash
# Bhargav Sai N, 2025102032: capture Magic GUI windows of every report layout into 08_report_screens/magic_gui/
# Run by double-clicking CAPTURE_MAGIC_GUI.bat (needs the PC unlocked; do not touch the mouse while it runs).
R="/mnt/c/Sem 3/vlsi_pro"; AG="$R/tools/screenshot_scripts"
OUTW='C:\Sem 3\vlsi_pro\08_report_screens\magic_gui'
L=( "05_magic/cells/inv/run1_draw/magic inv 01" "05_magic/cells/nand2/run1_draw/magic nand2 02" "05_magic/cells/nor2/run1_draw/magic nor2 03"
    "05_magic/cells/aoi21/run3_pm12c/magic aoi21 04" "05_magic/cells/oai21/run3_pm12c/magic oai21 05" "05_magic/cells/tspc11/run2_draw/magic tspc11 06"
    "05_magic/step5g_cla4/run2/magic cla4_top 07" "05_magic/step5i_blocks/run1/magic pg_top 08" "05_magic/step5i_blocks/run1/magic carry_top 09"
    "05_magic/step5i_blocks/run1/magic sum_top 10" "05_magic/step5h_simd8/run2/magic simd8_top 11" "05_magic/step5h_simd8/run2/magic base8_top 12"
    "05_magic/step5h_simd8/run2/magic carry_gate 13" )
for e in "${L[@]}"; do
  set -- $e
  echo "== $3 $2"
  bash "$AG/magic_gui.sh" "$1" "$2" "$OUTW\\$3_$2_gui.png" 1600 1000
done
echo "ALL DONE" > "$R/08_report_screens/magic_gui/DONE.txt"

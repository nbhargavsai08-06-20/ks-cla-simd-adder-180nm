#!/bin/bash
# diagnosis only (Bhargav Sai N, 2025102032): timing of the Step 5G post-layout CLA4 testbench (known fast on Nov 9) under
# today's load, vs the Part II pre-layout SIMD8 bench. Writes only 04_spice/simd8/sim/diag/.
export OMP_NUM_THREADS=1
G5="/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/run2/sim/fmax4/confirm"; G="/mnt/c/Sem 3/vlsi_pro/04_spice/simd8/sim"
echo "load: $(cat /proc/loadavg) | nproc(all): $(nproc --all) | cpu MHz: $(grep -m3 MHz /proc/cpuinfo | tr '\n' ' ')"
# the 5G deck must run from its own folder for its relative includes: write the copy there? NO (never write into 5G).
# Instead copy to a temp dir at the same depth inside our own tree: 04_spice/simd8/sim/diag/x/y/z (6 levels to vlsi_pro, like 5G).
X="$G/diag/a/b/c"; mkdir -p "$X"; cd "$X" || exit 1
sed -e '/^\.tran/d' -e 's|^run$|tran 1p 0.5n\nrusage all|' -e 's|\.\./\.\./\.\./verify/|../../../../../../05_magic/step5g_cla4/run2/verify/|' "$G5/cla4_confirm_T910_c0_tb.sp" > d_5g.sp
grep include d_5g.sp
s=$(date +%s.%N); ngspice -b d_5g.sp 2>&1 | tr '\r' '\n' | grep -v 'Reference value' > d_5g.log; e=$(date +%s.%N)
echo "5G post cla4 0.5 ns: $(awk "BEGIN{print $e - $s}") s"; grep -E 'Total analysis|Total iterations|Transient timepoints|Error' d_5g.log
echo "DIAG2 DONE $(date)" > "$G/diag/DIAG2_DONE.txt"

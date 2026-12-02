#!/bin/bash
# Step 5F-T TSPC11 runner, REV 1 (Bhargav Sai N, 2025102032). NEW file in 05_magic/cells/tspc_scripts_rev1/.
# Copy of ../tspc_scripts/run_tspc_5ft.sh (left unchanged) for run 2 with the approved fix G1 (plan_rev1, joiner #120
# at x 59-70), the concave-corner width check, the rev 1 RC script and a stricter char gate. See README_tspc_scripts_rev1.md.
# Run in WSL, in two steps (the second only after the first has passed):
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/tspc_scripts_rev1/run_tspc_5ft.sh" layout   draw, DRC, extract, LVS, checks
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/tspc_scripts_rev1/run_tspc_5ft.sh" char     characterisation (cases a c d e f)
#   optional 2nd argument = run name (default run2 -> folder 05_magic/cells/tspc11/run2_draw/)
# Writes ONLY into 05_magic/cells/tspc11/<run>_draw/ (and, once, the approved INV copy 05_magic/cells/tspc11/lib/inv.mag).
# 'layout' refuses to start if the run folder exists; 'char' refuses if <run>_draw/sim exists or the layout did not pass.
# Reads in place (never copied or changed): TSMC_180nm.txt, SCN6M_DEEP.09.tech27, the approved plans in
# 05_magic/cells/tspc11/plan/ (tspc9) and plan_rev1/ (tspc11), tspc11/run1_draw/ (only read), the accepted INV 05_magic/cells/inv/run1_draw/magic/inv.mag, 04_spice/cla4/lib/cells_4f.sp,
# the Step 4E testbenches and logs in 04_spice/flipflop/tspc/. Installs nothing.
set -u
MODE=${1:-}
RUNNAME=${2:-run2}
case "$MODE" in layout|char) ;; *) echo "usage: run_tspc_5ft.sh layout|char [runname]"; exit 2;; esac
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"
CELLS="$(dirname "$SCRIPTS")"
TDIR="$CELLS/tspc11"
VLSI="$(cd "$CELLS/../.." && pwd)"
RUNDIR="${RUNNAME}_draw"
RUN="$TDIR/$RUNDIR"
REL="05_magic/cells/tspc11/$RUNDIR"
INVACC="$CELLS/inv/run1_draw/magic/inv.mag"
INVMD5=ee2d7da176a5fc067a2bf66c89c11ea9
TB4E="$VLSI/04_spice/flipflop/tspc"
CELLSSP="$VLSI/04_spice/cla4/lib/cells_4f.sp"
P="python3 -B"   # -B: no __pycache__ written into tspc_scripts/ or plan_tools/
STAT="$RUN/status.log"
ENV="$RUN/env.log"
st() { echo "$1" | tee -a "$STAT"; }
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
protected_md5() {
  md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27" "$INVACC" "$CELLSSP" "$TDIR/plan/make_tspc9_plan.py" "$TDIR/plan/make_tspc11_plan.py" \
         "$TDIR/plan_rev1/make_tspc11_plan.py" "$TDIR/run1_draw/status.log" "$TDIR/lib/inv.mag" "$VLSI/05_magic/docs/step5f_t_tspc_layout_proposal.md" "$VLSI/05_magic/docs/step5f_cla4_layout_proposal.md" \
         "$TB4E/tspc_tcq_tb.sp" "$TB4E/tspc_func_tb.sp"
}

if [ "$MODE" = layout ]; then
  if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name, e.g. run2."; exit 3; fi
  for f in TSMC_180nm.txt SCN6M_DEEP.09.tech27 04_spice/cla4/lib/cells_4f.sp 05_magic/cells/tspc11/plan/make_tspc9_plan.py \
           05_magic/cells/tspc11/plan_rev1/make_tspc11_plan.py 05_magic/cells/inv/run1_draw/magic/inv.mag 04_spice/flipflop/tspc/tspc_tcq_tb.sp; do
    [ -f "$VLSI/$f" ] || { echo "STOP: missing $VLSI/$f"; exit 5; }
  done
  [ "$(md5sum < "$INVACC" | cut -d' ' -f1)" = "$INVMD5" ] || { echo "STOP: accepted inv.mag md5 is not $INVMD5"; exit 6; }
  # approved decision T8: md5-identical copy of the accepted INV in 05_magic/cells/tspc11/lib/ (made once, never overwritten)
  if [ ! -e "$TDIR/lib/inv.mag" ]; then mkdir -p "$TDIR/lib" && cp "$INVACC" "$TDIR/lib/inv.mag" || exit 1; fi
  [ "$(md5sum < "$TDIR/lib/inv.mag" | cut -d' ' -f1)" = "$INVMD5" ] || { echo "STOP: tspc11/lib/inv.mag md5 is not $INVMD5"; exit 6; }
  mkdir -p "$RUN/magic" "$RUN/magic_rc" "$RUN/verify" "$RUN/lvs" || exit 1
  {
    echo "=== Step 5F-T TSPC11 layout run $RUNDIR, $(date) ==="
    echo "vlsi_pro: $VLSI"; head -2 /etc/os-release
    echo "magic:   $(magic --version 2>&1)"; echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)"; echo "python3: $(python3 --version 2>&1)"
    echo "netgen-lvs package: $(dpkg-query -W -f='${Version}' netgen-lvs 2>/dev/null || echo 'not installed')"
    echo "--- md5 of the protected files BEFORE (tech files, accepted INV, cells_4f.sp, approved plans, INV copy, proposals, 4E tbs) ---"
    protected_md5
  } > "$ENV" 2>&1
  echo "manifest of every existing file in vlsi_pro (this run folder excluded) ..."
  manifest > "$RUN/md5_before.txt" 2>>"$ENV"
  echo "files in manifest before: $(wc -l < "$RUN/md5_before.txt")" >> "$ENV"
  : > "$STAT"
  st "=== Step 5F-T TSPC11 $RUNDIR layout (scripts rev 1, plan rev 1: fix G1 joiner #120 = 59 37 70 40) ==="
  # ---- 0. rev 1: concave-corner width check of the plans (the check that would have caught the run1 DRC error) ----
  for c in tspc9 tspc11; do
    $P "$SCRIPTS/check_corners_tspc.py" plan $c > "$RUN/verify/plan_corners_$c.log" 2>&1; st "plan corner check $c: $(tail -1 "$RUN/verify/plan_corners_$c.log")"
  done
  # ---- 1. Magic: draw tspc9, tspc11 (hierarchical), tspc11_flat; DRC with self-test; extraction; CIF/GDS ----
  cd "$RUN/magic" || exit 1
  cp "$TDIR/lib/inv.mag" ./inv.mag
  st "INV copy in the run folder: $(md5sum < inv.mag | cut -d' ' -f1) (accepted $INVMD5)"
  $P "$SCRIPTS/write_tcl_tables_tspc.py" tspc_tables.tcl > tspc_tables.log 2>&1; st "plan tables: $(tail -1 tspc_tables.log)"
  magic -dnull -noconsole -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../../tspc_scripts_rev1/tspc_draw_verify.tcl < /dev/null > magic_console.log 2>&1
  st "magic exit code: $?"
  st "$(grep -m1 '^SELFTEST' tspc_magic.log 2>/dev/null || echo 'SELFTEST | missing')"
  for c in tspc9 tspc11 tspc11_flat; do st "DRC $c: $(grep -m1 'drc list count total' ${c}_drc.log 2>/dev/null || echo 'no DRC log')"; done
  st "magic log ERR lines: $(grep -c '^ERR' tspc_magic.log 2>/dev/null) $(grep '^ERR' tspc_magic.log 2>/dev/null | head -3 | tr '\n' ' ')"
  grep -m2 '^NOTE' tspc_magic.log | while read -r l; do st "  $l"; done
  for f in tspc9.mag tspc11.mag tspc11_flat.mag tspc9.ext tspc11_flat.ext tspc9_lvs.spice tspc9_pex.spice tspc11_flat_lvs.spice tspc11_flat_pex.spice tspc9.cif tspc11_flat.cif tspc11.gds; do
    [ -s "$f" ] && st "made: magic/$f" || st "MISSING: magic/$f"; done
  st "INV copy after Magic: $(md5sum < inv.mag | cut -d' ' -f1) (must equal $INVMD5)"
  # ---- 2. Magic: RC extraction of the flat cell (case f) on a copy, in magic_rc/ ----
  cd "$RUN/magic_rc" || exit 1
  if [ -s ../magic/tspc11_flat.mag ]; then
    cp ../magic/tspc11_flat.mag .
    magic -dnull -noconsole -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../../tspc_scripts_rev1/tspc_rc_extract.tcl < /dev/null > magic_rc_console.log 2>&1
    st "magic (RC) exit code: $? | ERR lines: $(grep -c '^ERR' tspc_rc_magic.log 2>/dev/null) $(grep '^ERR' tspc_rc_magic.log 2>/dev/null | head -2 | tr '\n' ' ')"
    grep '^ATTEMPT\|^RESULT' tspc_rc_magic.log 2>/dev/null | while read -r l; do st "  RC $l"; done
    [ -s tspc11_rc.spice ] && st "made: magic_rc/tspc11_rc.spice, $(grep -c '^R' tspc11_rc.spice) resistor line(s), $(grep '^R' tspc11_rc.spice | grep -ci clk) on clk" || st "MISSING: magic_rc/tspc11_rc.spice"
  fi
  # ---- 3. checks on the drawn geometry and the extracted netlists ----
  cd "$RUN/verify" || exit 1
  $P "$SCRIPTS/check_mag_vs_plan_tspc.py" tspc9 ../magic/tspc9.mag > mag_vs_plan_tspc9.log 2>&1;              st "mag vs plan, tspc9: $(tail -1 mag_vs_plan_tspc9.log)"
  $P "$SCRIPTS/check_mag_vs_plan_tspc.py" tspc11 ../magic/tspc11.mag > mag_vs_plan_tspc11.log 2>&1;           st "mag vs plan, tspc11 parent: $(tail -1 mag_vs_plan_tspc11.log)"
  $P "$SCRIPTS/check_mag_vs_plan_tspc.py" tspc11_flat ../magic/tspc11_flat.mag > mag_vs_plan_flat.log 2>&1;   st "mag vs plan, tspc11_flat: $(tail -1 mag_vs_plan_flat.log)"
  $P "$SCRIPTS/check_cif_cuts_tspc.py" tspc9 ../magic/tspc9.cif > cif_cuts_tspc9.log 2>&1;                    st "cuts tspc9: $(tail -1 cif_cuts_tspc9.log)"
  $P "$SCRIPTS/check_cif_cuts_tspc.py" tspc11 ../magic/tspc11_flat.cif > cif_cuts_tspc11.log 2>&1;            st "cuts tspc11_flat: $(tail -1 cif_cuts_tspc11.log)"
  $P "$SCRIPTS/make_ref_netlists_tspc.py" "$CELLSSP" . > make_ref.log 2>&1;                                   st "reference netlists: $(tail -1 make_ref.log)"
  $P "$SCRIPTS/compare_tspc.py" tspc9 tspc9_ref.spice ../magic/tspc9_lvs.spice ../magic/tspc9_pex.spice ../magic/tspc9.ext tspc9_map.json > device_compare_tspc9.log 2>&1
  st "device/port/bulk/stack/junction checks tspc9: $(tail -1 device_compare_tspc9.log)"
  $P "$SCRIPTS/compare_tspc.py" tspc11 tspc11_ref.spice ../magic/tspc11_flat_lvs.spice ../magic/tspc11_flat_pex.spice ../magic/tspc11_flat.ext tspc11_map.json > device_compare_tspc11.log 2>&1
  st "device/port/bulk/stack/junction checks tspc11: $(tail -1 device_compare_tspc11.log)"
  grep '^STACK' device_compare_tspc11.log | grep pex | while read -r l; do st "  $l"; done
  $P "$SCRIPTS/map_netlist_tspc.py" ../magic/tspc11_flat_lvs.spice tspc11_map.json tspc11_sim_lvs.spice > map_lvs.log 2>&1; st "sim netlist (lvs): $(tail -1 map_lvs.log)"
  $P "$SCRIPTS/map_netlist_tspc.py" ../magic/tspc11_flat_pex.spice tspc11_map.json tspc11_sim_pex.spice > map_pex.log 2>&1; st "sim netlist (pex): $(tail -1 map_pex.log)"
  if [ -s ../magic_rc/tspc11_rc.spice ]; then
    $P "$SCRIPTS/map_netlist_tspc.py" ../magic_rc/tspc11_rc.spice tspc11_map.json tspc11_sim_rc.spice > map_rc.log 2>&1; st "sim netlist (rc): $(tail -1 map_rc.log)"; fi
  $P "$SCRIPTS/clk_rc_hand.py" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27" tspc11_sim_pex.spice tspc11_sim_pex_clkR.spice > clk_rc_hand.log 2>&1; st "hand clk R: $(tail -1 clk_rc_hand.log)"
  $P "$SCRIPTS/ext_cap_totals_tspc.py" ../magic/tspc11_flat.ext ../magic/tspc11_flat_pex.spice tspc11_map.json ../magic_rc/tspc11_rc.spice > cap_totals.log 2>&1; st "cap totals: $(tail -1 cap_totals.log)"
  grep '^clk-net resistors' cap_totals.log | while read -r l; do st "  RC: $l"; done
  # ---- 4. Netgen LVS ----
  cd "$RUN/lvs" || exit 1
  NETGEN=""
  if dpkg-query -W netgen-lvs >/dev/null 2>&1; then NETGEN=$(dpkg-query -L netgen-lvs | grep -E '/bin/netgen' | head -1); fi
  if [ -n "$NETGEN" ] && [ -x "$NETGEN" ]; then
    for pr in "tspc9 tspc9 tspc9" "tspc11 tspc11_flat tspc11"; do
      set -- $pr
      "$NETGEN" -batch lvs "../magic/${2}_lvs.spice $2" "../verify/${1}_ref.spice $3" ../../../tspc_scripts_rev1/netgen_setup.tcl ${1}_lvs_netgen.out > netgen_console_$1.log 2>&1
      st "netgen $1 exit code: $?"
      st "netgen $1: $(grep -h -i -E 'match uniquely|netlists do not match|circuits match|mismatch' ${1}_lvs_netgen.out netgen_console_$1.log | tail -3 | tr '\n' ' ')"
    done
  else st "netgen: SKIPPED, package netgen-lvs is not installed in WSL"; fi
  # ---- 5. existing files unchanged? ----
  { echo "--- md5 of the protected files AFTER ---"; protected_md5; } >> "$ENV" 2>&1
  manifest > "$RUN/md5_after.txt" 2>>"$ENV"
  if diff "$RUN/md5_before.txt" "$RUN/md5_after.txt" > "$RUN/md5_diff.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; else st "existing files: CHANGED, see md5_diff.txt"; fi
  echo "--- files written in $RUNDIR ---" >> "$ENV"; (cd "$RUN" && find . -type f | sort) >> "$ENV"
  echo; echo "Step 5F-T layout run done: $REL (status.log has the one-line results). Paste status.log; run 'char' only after review."
  exit 0
fi

# ======================= char =======================
[ -d "$RUN" ] || { echo "STOP: $RUN does not exist; run 'layout' first"; exit 3; }
[ -e "$RUN/sim" ] && { echo "STOP: $RUN/sim already exists. Nothing was changed."; exit 3; }
grep -q "DRC tspc9: drc list count total = 0" "$STAT" && grep -q "DRC tspc11: drc list count total = 0" "$STAT" && \
  grep -q "DRC tspc11_flat: drc list count total = 0" "$STAT" && grep -q "netgen tspc11: .*match uniquely" "$STAT" && \
  grep -q "netgen tspc9: .*match uniquely" "$STAT" && grep -q "mag vs plan, tspc11 parent: RESULT: PASS" "$STAT" && \
  grep -q "mag vs plan, tspc9: RESULT: PASS" "$STAT" && grep -q "SELFTEST | PASS" "$STAT" && \
  grep -q "device/port/bulk/stack/junction checks tspc11: RESULT: PASS" "$STAT" && grep -q "mag vs plan, tspc11_flat: RESULT: PASS" "$STAT" || \
  { echo "STOP: the layout run did not pass (DRC 0 on all three cells + self-test, Netgen match on both, device checks, mag vs plan on all three); not characterising"; exit 7; }
mkdir -p "$RUN/sim" || exit 1
CST="$RUN/sim/status_char.log"
cs() { echo "$1" | tee -a "$CST" >> "$STAT"; echo "$1"; }
manifest > "$RUN/sim/md5_before_char.txt" 2>/dev/null
cs "=== Step 5F-T TSPC11 $RUNDIR char, $(date), ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice) ==="
SIM="$RUN/sim"; V="$RUN/verify"
ALL="func tcq slew200 load140 load100 load190"
SW="setup1_coarse setup0_coarse hold0_coarse hold1_coarse"
gen() { $P "$SCRIPTS/make_tspc_tbs.py" "$TB4E" "$CELLSSP" "$1" "$2" "$SIM/$1" "${@:3}" > "$SIM/make_tbs_$1.log" 2>&1; cs "testbenches $1: $(tail -1 "$SIM/make_tbs_$1.log")"; }
scale() { awk -v f="$2" '{ if ($1 ~ /^[Cc]/ && NF==4 && $4 ~ /fF$/) { v=$4; sub(/fF$/,"",v); printf "%s %s %s %.6gfF\n",$1,$2,$3,v*f } else print }' "$1" > "$3"; }
mkdir -p "$SIM/e_pex_cw_p20" "$SIM/e_pex_cw_m20"
scale "$V/tspc11_sim_pex.spice" 1.20 "$SIM/e_pex_cw_p20/dut.spice"; scale "$V/tspc11_sim_pex.spice" 0.80 "$SIM/e_pex_cw_m20/dut.spice"
gen a_pre_4e none $ALL $SW setup1_fine setup0_fine hold0_fine hold1_fine setup1_boundary setup0_boundary hold0_boundary hold1_boundary
gen c_post_devices "$V/tspc11_sim_lvs.spice" func tcq
gen d_post_pex "$V/tspc11_sim_pex.spice" $ALL $SW
gen e_pex_cw_p20 "$SIM/e_pex_cw_p20/dut.spice" tcq $SW
gen e_pex_cw_m20 "$SIM/e_pex_cw_m20/dut.spice" tcq $SW
if [ -s "$V/tspc11_sim_rc.spice" ] && [ "$(grep '^R' "$V/tspc11_sim_rc.spice" | grep -ci clk)" -gt 0 ]; then gen f_post_rc "$V/tspc11_sim_rc.spice" $ALL $SW
else cs "case f_post_rc: SKIPPED, the Magic RC netlist has no clk resistor (see magic_rc/tspc_rc_magic.log); case f = f_hand_clkR"; fi
gen f_hand_clkR "$V/tspc11_sim_pex_clkR.spice" $ALL $SW
runone() { (cd "$1" && ngspice -b tb.sp > tb.log 2>&1; echo "ngspice exit code: $?" >> tb.log); }
runcase() {
  local c=$1 d="$SIM/$1"
  for t in $(cd "$d" && ls -d */ 2>/dev/null | tr -d /); do [ -f "$d/$t/tb.sp" ] && runone "$d/$t"; done
  if [ "$c" != a_pre_4e ]; then
    for cond in setup1 setup0 hold0 hold1; do
      [ -f "$d/${cond}_coarse/tb.log" ] || continue
      mkdir -p "$d/${cond}_fine" "$d/${cond}_boundary"
      $P "$SCRIPTS/make_tspc_followup.py" fine "$d/${cond}_coarse/tb.sp" "$d/${cond}_coarse/tb.log" "$d/${cond}_fine/tb.sp" > "$d/${cond}_fine/gen.log" 2>&1
      runone "$d/${cond}_fine"
      $P "$SCRIPTS/make_tspc_followup.py" boundary "$d/${cond}_coarse/tb.sp" "$d/${cond}_boundary/tb.sp" "$d/${cond}_coarse/tb.log" "$d/${cond}_fine/tb.log" > "$d/${cond}_boundary/gen.log" 2>&1
      runone "$d/${cond}_boundary"
    done
  fi
  echo "case $c done $(date +%T)" >> "$SIM/progress.log"
}
# cases run one after the other: ngspice already uses several threads, and parallel jobs slowed it ~40x in the dry run
for c in a_pre_4e c_post_devices d_post_pex f_post_rc f_hand_clkR e_pex_cw_p20 e_pex_cw_m20; do
  [ -d "$SIM/$c" ] && { echo "case $c started $(date +%T)"; runcase "$c"; }
done
for c in $(ls "$SIM"); do [ -d "$SIM/$c" ] || continue
  cs "sim $c: $(grep -l 'FUNCTIONAL TSPC: PASS (32/32' "$SIM/$c"/func/tb.log >/dev/null 2>&1 && echo 'func 32/32 PASS' || echo 'func n/a or FAIL') | ngspice runs: $(ls "$SIM/$c"/*/tb.log 2>/dev/null | wc -l), non-zero exits: $(grep -L 'ngspice exit code: 0' "$SIM/$c"/*/tb.log 2>/dev/null | wc -l)"
  for cond in setup1 setup0 hold0 hold1; do
    LG="$SIM/$c/${cond}_coarse/tb.log"; [ -f "$LG" ] || continue
    [ -f "$SIM/$c/${cond}_fine/tb.log" ] && LG="$LG $SIM/$c/${cond}_fine/tb.log"
    cs "   $cond: $($P "$SCRIPTS/make_tspc_followup.py" report $LG 2>/dev/null | tail -1)"
  done
done
$P "$SCRIPTS/summarize_tspc.py" "$SIM" "$TB4E/logs" "$SIM/summary.json" > "$SIM/sim_summary.md" 2> "$SIM/summarize.err"; cs "summary: $(tail -1 "$SIM/sim_summary.md")"
cs "case a vs Step 4E logs: $(grep -c '| IDENTICAL |' "$SIM/sim_summary.md") of $(grep -cE '\| (IDENTICAL|DIFFERENT|missing) \|' "$SIM/sim_summary.md") test logs identical (every .meas value, RES/NOMINAL and PASS/FAIL line)"
manifest > "$RUN/sim/md5_after_char.txt" 2>/dev/null
if diff "$RUN/sim/md5_before_char.txt" "$RUN/sim/md5_after_char.txt" > "$RUN/sim/md5_diff_char.txt"; then cs "existing files (char): ALL $(wc -l < "$RUN/sim/md5_before_char.txt") UNCHANGED"; else cs "existing files (char): CHANGED, see sim/md5_diff_char.txt"; fi
echo; echo "Step 5F-T char done: $REL/sim (status_char.log, sim_summary.md)"

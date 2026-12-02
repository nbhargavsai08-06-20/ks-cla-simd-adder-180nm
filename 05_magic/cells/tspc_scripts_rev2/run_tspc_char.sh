#!/bin/bash
# Step 5F-T TSPC11 characterisation runner, REV 2 (Bhargav Sai N, 2025102032). NEW file in 05_magic/cells/tspc_scripts_rev2/.
# Only the 'char' part of ../tspc_scripts_rev1/run_tspc_5ft.sh (left unchanged), with ONE difference:
#   case f_post_rc uses the DUT built by merge_rc_tspc.py = the C-extracted netlist (devices, bulks, AS/AD/PS/PD, all C)
#   + all 38 Magic extresist resistors, because the raw Magic RC netlist of run2 has Gnd/Vdd bulks, lost AS/AD and a
#   different C list (see merge_rc_tspc.py). All other cases and every other script are the rev 1 ones, used in place.
# Run in WSL, after the run2 layout review:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/tspc_scripts_rev2/run_tspc_char.sh"        (run name default run2)
# Writes ONLY into 05_magic/cells/tspc11/run2_draw/sim/ (refuses if it exists). Everything else is only read.
set -u
RUNNAME=${1:-run2}
SCRIPTS2="$(cd "$(dirname "$0")" && pwd)"
CELLS="$(dirname "$SCRIPTS2")"
SCRIPTS="$CELLS/tspc_scripts_rev1"   # every other script: rev 1, used in place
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

# ======================= char (rev 2) =======================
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
mkdir -p "$SIM/f_post_rc"
$P "$SCRIPTS2/merge_rc_tspc.py" "$RUN/magic_rc/tspc11_rc.spice" "$V/tspc11_sim_pex.spice" "$V/tspc11_map.json" "$SIM/f_post_rc/dut.spice" > "$SIM/f_post_rc/merge_rc.log" 2>&1
cs "f_post_rc DUT (C extraction + Magic extresist R): $(tail -1 "$SIM/f_post_rc/merge_rc.log")"
cs "  $(grep '^clk pin' "$SIM/f_post_rc/merge_rc.log")"
if grep -q '^RESULT: OK' "$SIM/f_post_rc/merge_rc.log"; then gen f_post_rc "$SIM/f_post_rc/dut.spice" $ALL $SW
else cs "case f_post_rc: SKIPPED, merge failed (see sim/f_post_rc/merge_rc.log); case f = f_hand_clkR"; fi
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
echo; echo "Step 5F-T char done: $REL/sim (status_char.log, sim_summary.md). Paste sim/status_char.log."

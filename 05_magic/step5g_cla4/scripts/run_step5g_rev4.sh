#!/bin/bash
# Step 5G runner rev4 (Bhargav Sai N, 2025102032). Same as rev3 but on a 10 ps period grid: in rev3 the STANDALONE
# 1075 ps testbench also aborted (ngspice-45.2 "Timestep too small", vcin#branch), so the aborts depend on the period
# value, not on alterparam. Every aborted period so far was an odd multiple of 5 ps (1095 1085 1075 1025 975 925 875 825 775);
# every multiple of 10 ps ran to the end (1100 1090 1080 1050 1000 950 900 850 800 750 700, confirm 1100). Coarse = 1100..700
# step 50, fine = LP-10..LP-40 step 10, confirm T, T+10, T+20. Any abort still stops the stage as INVALID.
# rev3 header: Same as rev2 except: make_sims.py sweep names its output
# cla4_<tag>_tb.sp, so the tags are now sweep_coarse / sweep_fine (rev2 passed coarse/fine and then looked for a file that
# did not exist, so fmax2 stopped before any simulation). Outputs go to new names (sim/fmax4, FMAX4_PASS, sim/power4, ...).
# Original rev2 header: fmax, power and report for an existing run whose build and sim PASSED.
# Why: in run2, ngspice-45.2 aborted 7 of the 17 alterparam re-runs of the period sweep ("Timestep too small ...
# vcin#branch"), so those periods were counted as failures and FMAX_PASS = 1100 ps was wrong. rev2 runs every period
# as its own standalone testbench (split_sweep.py; stimulus and checks unchanged) and treats any aborted run as
# INVALID (stop), never as a pass or a fail. Existing files in the run (FMAX_PASS, sim/fmax, ...) are left as they are.
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g_rev4.sh" fmax4   [run]   targeted sweep + 512-vector confirm
#   ... run_step5g_rev4.sh power4 [run]    P1/P2 at 250 MHz and at the confirmed f_op
#   ... run_step5g_rev4.sh report4 [run]   tables vs Step 4F -> <run>/step5g_results_rev4.md
#   ... run_step5g_rev4.sh all4 [run]      the three in order, each only if the previous one passed
# default run = run2. Writes only new files in <run>/ (sim/fmax4, sim/power4, FMAX4_PASS, POWER4_DONE, step5g_results_rev4.md).
set -u
STAGE=${1:-}; RUNNAME=${2:-run2}
case "$STAGE" in fmax4|power4|report4|all4) ;; *) echo "usage: run_step5g_rev4.sh fmax4|power4|report4|all4 [runname]"; exit 2;; esac
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"; S5G="$(dirname "$SCRIPTS")"; VLSI="$(cd "$S5G/../.." && pwd)"
RUN="$S5G/$RUNNAME"; REL="05_magic/step5g_cla4/$RUNNAME"; F4="$VLSI/04_spice/cla4"; P="python3 -B"
PEX=verify/cla4_top_sim_pex.spice
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
st() { echo "$1" | tee -a "$RUN/status.log"; }
st2() { echo "$1" | tee -a "$RUN/status.log" >&2; }
need() { [ -f "$RUN/$1" ] || { echo "STOP: $RUN/$1 missing: the previous stage has not PASSED. Nothing was run."; exit 4; }; }
ngs() { (cd "$1" && ngspice -b "$2" > "${2%.sp}.log" 2>&1; echo "ngspice exit code: $?" >> "${2%.sp}.log"); }
funcres() { grep -h -m1 "FUNC_RESULT" "$1" 2>/dev/null || echo "FUNC_RESULT missing"; }
aborted() { grep -q -i -E "timestep too small|simulation\(s\) aborted" "$1"; }
# run one standalone period; echoes PASS / FAIL / INVALID
period() { local d=$1 p=$2 f="cla4_sweep_P${2}_tb"; ngs "$d" "$f.sp"; local l; l=$(grep -h -m1 '^SWEEP' "$d/$f.log")
  if aborted "$d/$f.log" || [ -z "$l" ]; then st2 "  P=$p ps: INVALID (aborted or no SWEEP line) $l"; echo INVALID; return; fi
  st2 "  $l"; local x; x=$(echo "$l" | sed -n 's/.*failures=\([0-9.]*\).*/\1/p'); [ "${x%.*}" = 0 ] && echo PASS || echo FAIL; }

stage_fmax4() {
  need SIM_PASS; cd "$RUN" || exit 1; [ -e sim/fmax4 ] && { echo "STOP: $RUN/sim/fmax4 exists. Use another run or look at it."; exit 3; }
  mkdir -p sim/fmax4/coarse sim/fmax4/fine sim/fmax4/confirm
  st "=== fmax4 (rev4, 10 ps grid): standalone-period targeted sweep, $(date) ==="
  $P "$SCRIPTS/make_sims.py" sweep "$F4" $PEX sim/fmax4/coarse "$(seq 1100 -50 700 | paste -sd,)" sweep_coarse > sim/fmax4/make_coarse.log 2>&1
  $P "$SCRIPTS/split_sweep.py" sim/fmax4/coarse/cla4_sweep_coarse_tb.sp sim/fmax4/coarse > sim/fmax4/split_coarse.log 2>&1; st "coarse: $(tail -1 sim/fmax4/split_coarse.log)"; grep -q '^RESULT: OK' sim/fmax4/split_coarse.log || { st "FMAX4: STOP, coarse testbenches not made"; return; }
  LP=""; for p in $(seq 1100 -50 700); do r=$(period sim/fmax4/coarse $p | tail -1)
    case $r in PASS) LP=$p;; FAIL) break;; *) st "FMAX4: STOP, period $p ps run is INVALID (see its log). No fmax claimed."; return;; esac; done
  [ -z "$LP" ] && { st "FMAX4: FAIL (1100 ps does not pass)"; return; }
  st "coarse: last passing period $LP ps (descending, stop at first failure)"
  if [ "$LP" -gt 700 ]; then
    $P "$SCRIPTS/make_sims.py" sweep "$F4" $PEX sim/fmax4/fine "$(seq $((LP-10)) -10 $((LP-40)) | paste -sd,)" sweep_fine > sim/fmax4/make_fine.log 2>&1
    $P "$SCRIPTS/split_sweep.py" sim/fmax4/fine/cla4_sweep_fine_tb.sp sim/fmax4/fine > sim/fmax4/split_fine.log 2>&1; st "fine: $(tail -1 sim/fmax4/split_fine.log)"; grep -q '^RESULT: OK' sim/fmax4/split_fine.log || { st "FMAX4: STOP, fine testbenches not made"; return; }
    FP=$LP; for p in $(seq $((LP-10)) -10 $((LP-40))); do r=$(period sim/fmax4/fine $p | tail -1)
      case $r in PASS) FP=$p;; FAIL) break;; *) st "FMAX4: STOP, period $p ps run is INVALID. No fmax claimed."; return;; esac; done
  else FP=$LP; fi
  st "targeted sweep: last passing period $FP ps"
  for T in $FP $((FP+10)) $((FP+20)); do
    $P "$SCRIPTS/make_sims.py" confirm "$F4" $PEX sim/fmax4/confirm $T > sim/fmax4/make_confirm_T$T.log 2>&1
    bad=0; for c in 0 1 2 3; do ngs sim/fmax4/confirm cla4_confirm_T${T}_c${c}_tb.sp; f=sim/fmax4/confirm/cla4_confirm_T${T}_c${c}_tb.log
      aborted $f && bad=1; st "  confirm T=$T c$c: $(funcres $f)"; done
    [ $bad = 1 ] && { st "FMAX4: STOP, a confirm run at T=$T aborted. No fmax claimed."; return; }
    R=0; for c in 0 1 2 3; do x=$(funcres sim/fmax4/confirm/cla4_confirm_T${T}_c${c}_tb.log | sed -n 's/.*registered_failures=\([0-9]*\).*/\1/p'); [ "${x:-1}" = 0 ] || R=1; done
    if [ $R = 0 ]; then echo "$T" > FMAX4_PASS; st "FMAX4: PASS, f_op confirmed at T = $T ps (all 512 vectors, registered outputs 0 failures)"; return; fi
    st "  confirm T=$T: registered-output failures present, trying T+10"
  done
  st "FMAX4: FAIL (no confirmation within +20 ps of the sweep result)"
}
stage_power4() {
  need FMAX4_PASS; cd "$RUN" || exit 1; T=$(cat FMAX4_PASS); [ -e sim/power4 ] && { echo "STOP: $RUN/sim/power4 exists."; exit 3; }
  mkdir -p sim/power4; st "=== power4: P1/P2 at 250 MHz and at f_op (T = $T ps), $(date) ==="
  $P "$SCRIPTS/make_sims.py" power "$F4" $PEX sim/power4 4000 250M > sim/power4/make_250M.log 2>&1
  $P "$SCRIPTS/make_sims.py" power "$F4" $PEX sim/power4 $T fop > sim/power4/make_fop.log 2>&1
  for t in cla4_power_P1_250M_tb.sp cla4_power_P2_250M_tb.sp cla4_power_P1_fop_tb.sp cla4_power_P2_fop_tb.sp; do
    ngs sim/power4 $t; f=sim/power4/${t%.sp}.log; aborted $f && st "  $t: ABORTED (not used)"
    st "  $t: $(grep -h -E '^p_dut' $f | head -1) | $(funcres $f)"; done
  echo ok > POWER4_DONE
}
stage_report4() {
  cd "$RUN" || exit 1
  $P "$SCRIPTS/summarize_step5g_rev4.py" "$RUN" "$F4" > step5g_results_rev4.md 2> summarize_rev4.err; st "report4: $(tail -1 step5g_results_rev4.md)"
  miss=$(comm -23 <(sort "$RUN/md5_before.txt") <(manifest | sort) | wc -l)
  [ "$miss" = 0 ] && st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") files of md5_before.txt UNCHANGED" || st "existing files: $miss CHANGED or missing vs md5_before.txt"
}
case "$STAGE" in
  fmax4) stage_fmax4 ;; power4) stage_power4 ;; report4) stage_report4 ;;
  all4) stage_fmax4; [ -f "$RUN/FMAX4_PASS" ] && stage_power4; [ -f "$RUN/POWER4_DONE" ] && stage_report4 ;;
esac
echo; echo "Step 5G $STAGE done: $REL/status.log"

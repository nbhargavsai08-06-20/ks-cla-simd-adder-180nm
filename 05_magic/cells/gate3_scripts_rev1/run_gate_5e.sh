#!/bin/bash
# Step 5E OAI21 rev 1 runner, gate3_scripts_rev1 (Bhargav Sai N, 2025102032). Copy of gate3_scripts/run_gate_5e.sh;
# changes: plan = <cell>/plan_rev1 (approved Nov 8 fix: rect #30 y2 28 -> 31), default run name run2, oai21 only,
# plan notch check added. Run in WSL:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_rev1/run_gate_5e.sh" oai21     draws the rev 1 plan table
#   optional 3rd argument = run name (default run2)
# Otherwise identical to gate3_scripts/run_gate_5e.sh (unchanged), which is derived from gate_scripts/run_gate_5d.sh.
# Writes ONLY into 05_magic/cells/<cell>/<run>_<mode>/ and refuses to start if that folder already exists.
# Reads in place (never copied or changed): TSMC_180nm.txt, SCN6M_DEEP.09.tech27, the approved plan
# 05_magic/cells/<cell>/plan_rev1/make_<cell>_plan.py, 04_spice/gates/<cell>/<cell>_tb.sp (Step 4C) and its log,
# 04_spice/cla4/lib/cells_4f.sp. Installs nothing. Same flow as the accepted INV, NAND2 and NOR2 runs.
set -u
CELL=${1:-}
MODE=${2:-draw}
RUNNAME=${3:-run2}
case "$CELL" in oai21) ;; *) echo "usage: gate3_scripts_rev1/run_gate_5e.sh oai21 [draw|hand] [runname]  (rev 1 plan exists for oai21 only)"; exit 2;; esac
case "$MODE" in draw|hand) ;; *) echo "usage: run_gate_5e.sh aoi21|oai21 [draw|hand] [runname]"; exit 2;; esac
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"
CELLS="$(dirname "$SCRIPTS")"
CDIR="$CELLS/$CELL"
VLSI="$(cd "$CELLS/../.." && pwd)"
RUNDIR="${RUNNAME}_${MODE}"
RUN="$CDIR/$RUNDIR"
REL="05_magic/cells/$CELL/$RUNDIR"
TB4C="$VLSI/04_spice/gates/$CELL/${CELL}_tb.sp"
LOG4C="$VLSI/04_spice/gates/$CELL/logs/${CELL}_tb.log"
if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name, e.g. run2."; exit 3; fi
if [ "$MODE" = hand ] && [ ! -f "$CDIR/hand/$CELL.mag" ]; then echo "STOP: hand mode needs 05_magic/cells/$CELL/hand/$CELL.mag"; exit 4; fi
for f in TSMC_180nm.txt SCN6M_DEEP.09.tech27 04_spice/cla4/lib/cells_4f.sp "05_magic/cells/$CELL/plan_rev1/make_${CELL}_plan.py" "05_magic/cells/$CELL/fix/${CELL}_drc_fix_proposal.md" \
         "04_spice/gates/$CELL/${CELL}_tb.sp" "04_spice/gates/$CELL/logs/${CELL}_tb.log"; do
  [ -f "$VLSI/$f" ] || { echo "STOP: missing $VLSI/$f"; exit 5; }
done
mkdir -p "$RUN/magic" "$RUN/verify" "$RUN/lvs" "$RUN/sim" || exit 1
ENV="$RUN/env.log"
STAT="$RUN/status.log"
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
{
  echo "=== Step 5E $CELL run $RUNDIR, $(date) ==="
  echo "vlsi_pro: $VLSI"
  head -2 /etc/os-release
  echo "magic:   $(magic --version 2>&1)"
  echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)"
  echo "python3: $(python3 --version 2>&1)"
  echo "netgen-lvs package: $(dpkg-query -W -f='${Version}' netgen-lvs 2>/dev/null || echo 'not installed')"
  echo "--- md5 of the two technology files BEFORE ---"
  md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27"
  echo "--- md5 of the approved plan and proposal, the 4C testbench and the accepted INV/NAND2/NOR2 cells ---"
  md5sum "$CDIR/plan_rev1/make_${CELL}_plan.py" "$CDIR/plan/make_${CELL}_plan.py" "$CDIR/plan/${CELL}_layout_proposal.md" "$CDIR/fix/${CELL}_drc_fix_proposal.md" "$TB4C" "$CELLS/inv/run1_draw/magic/inv.mag" "$CELLS/nand2/run1_draw/magic/nand2.mag" "$CELLS/nor2/run1_draw/magic/nor2.mag"
} > "$ENV" 2>&1
echo "manifest of every existing file in vlsi_pro (this run folder excluded) ..."
manifest > "$RUN/md5_before.txt" 2>>"$ENV"
echo "files in manifest before: $(wc -l < "$RUN/md5_before.txt")" >> "$ENV"
: > "$STAT"
st() { echo "$1" | tee -a "$STAT"; }
st "=== Step 5E $CELL $RUNDIR ==="
P="python3 -B"   # -B: no __pycache__ written into gate3_scripts_rev1/ or plan_tools/

# ---- 1. Magic: draw (or load), DRC with self-test, extraction, CIF/GDS ----
cd "$RUN/magic" || exit 1
$P "$SCRIPTS/write_tcl_table.py" "$CELL" gate_table.tcl > gate_table.log 2>&1; st "plan table: $(tail -1 gate_table.log)"
if [ "$MODE" = hand ]; then cp "$CDIR/hand/$CELL.mag" "./$CELL.mag"; md5sum "$CDIR/hand/$CELL.mag" "./$CELL.mag" >> "$ENV"; fi
CELL=$CELL GATE_MODE=$MODE magic -dnull -noconsole -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../../gate3_scripts_rev1/gate_draw_verify.tcl < /dev/null > magic_console.log 2>&1
st "magic exit code: $?"
st "$(grep -m1 '^SELFTEST' ${CELL}_magic.log 2>/dev/null || echo 'SELFTEST | missing')"
st "DRC $CELL: $(grep -m1 'drc list count total' ${CELL}_drc.log 2>/dev/null || echo 'no DRC log')"
st "magic log ERR lines: $(grep -c '^ERR' ${CELL}_magic.log 2>/dev/null)"
for f in $CELL.mag $CELL.ext ${CELL}_lvs.spice ${CELL}_pex.spice $CELL.cif $CELL.gds; do [ -s "$f" ] && st "made: magic/$f" || st "MISSING: magic/$f"; done

# ---- 2. checks on the drawn geometry and the extracted netlists (python3, standard library only) ----
cd "$RUN/verify" || exit 1
$P "$SCRIPTS/check_mag_vs_plan_gate.py" $CELL ../magic/$CELL.mag > mag_vs_plan.log 2>&1;      st "mag vs approved plan: $(tail -1 mag_vs_plan.log)"
$P "$SCRIPTS/check_plan_notches.py" "$CDIR/plan_rev1/make_${CELL}_plan.py" > plan_notches.log 2>&1; st "plan notch check (rev 1): $(tail -1 plan_notches.log)"
$P "$SCRIPTS/check_cif_cuts_gate.py" $CELL ../magic/$CELL.cif > cif_cuts.log 2>&1;            st "generated cuts vs plan: $(tail -1 cif_cuts.log)"
$P "$SCRIPTS/make_ref_netlist_gate.py" $CELL "$VLSI/04_spice/cla4/lib/cells_4f.sp" ${CELL}_ref.spice > make_ref.log 2>&1; st "reference netlist: $(tail -1 make_ref.log)"
$P "$SCRIPTS/map_models_gate.py" ../magic/${CELL}_lvs.spice ${CELL}_sim_lvs.spice > map_lvs_diff.log 2>&1;  st "model map (lvs netlist): $(tail -1 map_lvs_diff.log)"
$P "$SCRIPTS/map_models_gate.py" ../magic/${CELL}_pex.spice ${CELL}_sim_pex.spice > map_pex_diff.log 2>&1;  st "model map (pex netlist): $(tail -1 map_pex_diff.log)"
$P "$SCRIPTS/compare_gate3.py" $CELL ${CELL}_ref.spice ../magic/${CELL}_lvs.spice ../magic/${CELL}_pex.spice ../magic/$CELL.ext > device_compare.log 2>&1
st "device / port / bulk / inner-input / junction checks: $(tail -1 device_compare.log)"
grep '^INNER' device_compare.log | while read -r l; do st "  $l"; done
$P "$SCRIPTS/ext_cap_totals_gate3.py" ../magic/$CELL.ext ../magic/${CELL}_pex.spice > cap_totals.log 2>&1;  st "cap totals: $(tail -1 cap_totals.log)"

# ---- 3. Netgen LVS ----
cd "$RUN/lvs" || exit 1
NETGEN=""
if dpkg-query -W netgen-lvs >/dev/null 2>&1; then NETGEN=$(dpkg-query -L netgen-lvs | grep -E '/bin/netgen' | head -1); fi
if [ -n "$NETGEN" ] && [ -x "$NETGEN" ]; then
  echo "netgen binary: $NETGEN" > netgen_console.log
  "$NETGEN" -batch lvs "../magic/${CELL}_lvs.spice $CELL" "../verify/${CELL}_ref.spice $CELL" ../../../gate3_scripts_rev1/netgen_setup.tcl ${CELL}_lvs_netgen.out >> netgen_console.log 2>&1
  st "netgen exit code: $?"
  st "netgen: $(grep -h -i -E 'match uniquely|netlists do not match|circuits match|mismatch' ${CELL}_lvs_netgen.out netgen_console.log | tail -3 | tr '\n' ' ')"
else
  st "netgen: SKIPPED, package netgen-lvs is not installed in WSL"
fi

# ---- 4. FO1 simulations: Step 4C testbench, same ngspice for pre- and post-layout; Run 1 only for c/d/e ----
cd "$RUN/sim" || exit 1
$P "$SCRIPTS/make_fo1_tbs_gate3.py" $CELL "$TB4C" ../verify/${CELL}_sim_lvs.spice ../verify/${CELL}_sim_pex.spice . > make_tbs.log 2>&1; st "testbenches: $(tail -1 make_tbs.log)"
for d in a_pre_4c c_post_devices d_post_pex e_post_pex_cw_p20 e_post_pex_cw_m20; do
  if [ -f "$d/tb.sp" ]; then
    (cd "$d" && ngspice -b tb.sp > tb.log 2>&1; echo "ngspice exit code: $?" >> tb.log)
    st "sim $d: $(grep -m1 'TRUTH TABLE' "$d/tb.log" || echo 'no truth-table line') | $(tail -1 "$d/tb.log")"
  else st "sim $d: no testbench"; fi
done
$P "$SCRIPTS/summarize_fo1_gate3.py" $CELL . "$LOG4C" > sim_summary.md 2> summarize.err; st "summary: $(tail -1 sim_summary.md)"

# ---- 5. existing files unchanged? ----
{
  echo "--- md5 of the two technology files AFTER ---"
  md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27"
  echo "--- md5 of the approved plan and proposal, the 4C testbench and the accepted INV/NAND2/NOR2 cells AFTER ---"
  md5sum "$CDIR/plan_rev1/make_${CELL}_plan.py" "$CDIR/plan/make_${CELL}_plan.py" "$CDIR/plan/${CELL}_layout_proposal.md" "$CDIR/fix/${CELL}_drc_fix_proposal.md" "$TB4C" "$CELLS/inv/run1_draw/magic/inv.mag" "$CELLS/nand2/run1_draw/magic/nand2.mag" "$CELLS/nor2/run1_draw/magic/nor2.mag"
} >> "$ENV" 2>&1
manifest > "$RUN/md5_after.txt" 2>>"$ENV"
if diff "$RUN/md5_before.txt" "$RUN/md5_after.txt" > "$RUN/md5_diff.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; else st "existing files: CHANGED, see md5_diff.txt"; fi
echo "--- files written in $RUNDIR ---" >> "$ENV"; (cd "$RUN" && find . -type f | sort) >> "$ENV"
echo
echo "Step 5E $CELL run done: $REL (status.log has the one-line results)"

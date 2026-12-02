#!/bin/bash
# Option C verification runner (Step 5G routing recovery), gate3_scripts_pm12c (Bhargav Sai N, 2025102032).
# Builds a NEW pm12c variant of an accepted AOI21/OAI21 cell from a COPY of the accepted .mag, then runs the same
# checks as the accepted Step 5E runs (DRC + self-tests, extraction, device/port/inner-input/junction compare,
# Netgen LVS, FO1 pre/post with the Step 4C testbench) plus K9 (parent metal2 landing on the new contacts).
# Run in WSL, one cell at a time:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_pm12c/run_gate_pm12c.sh" aoi21
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_pm12c/run_gate_pm12c.sh" oai21
#   optional 2nd argument = run name (default run3) -> writes 05_magic/cells/<cell>/<run>_pm12c/
# Writes ONLY into that new folder and refuses to start if it exists. Reads in place, never changes:
# TSMC_180nm.txt, SCN6M_DEEP.09.tech27, the accepted cell (aoi21/run1_draw or oai21/run2_draw), its plan,
# gate3_scripts/ or gate3_scripts_rev1/ (helpers called in place), 04_spice/gates/<cell>/ (4C tb), cells_4f.sp.
set -u
CELL=${1:-}
RUNNAME=${2:-run3}
case "$CELL" in
  aoi21) ACCRUN=run1_draw; ACCMD5=6331cc819be9e75ebdc37e9a6f324cea; OLD=gate3_scripts ;;
  oai21) ACCRUN=run2_draw; ACCMD5=436d1e6a446b6a404427c33cc8a3df6b; OLD=gate3_scripts_rev1 ;;
  *) echo "usage: run_gate_pm12c.sh aoi21|oai21 [runname]"; exit 2 ;;
esac
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"
CELLS="$(dirname "$SCRIPTS")"
OLDS="$CELLS/$OLD"
CDIR="$CELLS/$CELL"
VLSI="$(cd "$CELLS/../.." && pwd)"
RUNDIR="${RUNNAME}_pm12c"
RUN="$CDIR/$RUNDIR"
REL="05_magic/cells/$CELL/$RUNDIR"
ACC="$CDIR/$ACCRUN/magic"
TB4C="$VLSI/04_spice/gates/$CELL/${CELL}_tb.sp"
LOG4C="$VLSI/04_spice/gates/$CELL/logs/${CELL}_tb.log"
if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name, e.g. run4."; exit 3; fi
for f in TSMC_180nm.txt SCN6M_DEEP.09.tech27 04_spice/cla4/lib/cells_4f.sp "04_spice/gates/$CELL/${CELL}_tb.sp" "04_spice/gates/$CELL/logs/${CELL}_tb.log" \
         "05_magic/cells/$CELL/$ACCRUN/magic/$CELL.mag" "05_magic/cells/$CELL/$ACCRUN/magic/$CELL.cif" "05_magic/cells/$CELL/$ACCRUN/status.log"; do
  [ -f "$VLSI/$f" ] || { echo "STOP: missing $VLSI/$f"; exit 5; }
done
GOT=$(md5sum "$ACC/$CELL.mag" | cut -d' ' -f1)
[ "$GOT" = "$ACCMD5" ] || { echo "STOP: accepted $CELL.mag md5 $GOT is not the accepted $ACCMD5. Nothing was changed."; exit 6; }
mkdir -p "$RUN/magic" "$RUN/verify" "$RUN/lvs" "$RUN/sim" "$RUN/k9" || exit 1
ENV="$RUN/env.log"; STAT="$RUN/status.log"
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
{
  echo "=== Option C $CELL $RUNDIR, $(date) ==="
  echo "vlsi_pro: $VLSI"; head -2 /etc/os-release
  echo "magic:   $(magic --version 2>&1)"
  echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)"
  echo "python3: $(python3 --version 2>&1)"
  echo "netgen-lvs package: $(dpkg-query -W -f='${Version}' netgen-lvs 2>/dev/null || echo 'not installed')"
  echo "--- md5 BEFORE: tech files, accepted cell, 4C testbench ---"
  md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27" "$ACC/$CELL.mag" "$TB4C"
} > "$ENV" 2>&1
echo "manifest of every existing file in vlsi_pro (this run folder excluded) ..."
manifest > "$RUN/md5_before.txt" 2>>"$ENV"
echo "files in manifest before: $(wc -l < "$RUN/md5_before.txt")" >> "$ENV"
: > "$STAT"
st() { echo "$1" | tee -a "$STAT"; }
st "=== Option C (pm12c variant) $CELL $RUNDIR ==="
P="python3 -B"

# ---- 1. copy the accepted cell, build the variant in Magic, DRC, extract ----
cd "$RUN/magic" || exit 1
cp "$ACC/$CELL.mag" "./$CELL.mag"
st "copy of accepted cell: $(md5sum "./$CELL.mag" | cut -d' ' -f1) (accepted $ACCMD5)"
CELL=$CELL magic -dnull -noconsole -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../../gate3_scripts_pm12c/pm12c_variant_verify.tcl < /dev/null > magic_console.log 2>&1
st "magic exit code: $?"
for k in SELFTEST1 SELFTEST2 BEFORE; do st "$(grep -m1 "^$k" ${CELL}_magic.log 2>/dev/null || echo "$k | missing")"; done
grep '^EDIT' ${CELL}_magic.log | while read -r l; do st "  $l"; done
st "DRC $CELL variant: $(grep -m1 'drc list count total' ${CELL}_drc.log 2>/dev/null || echo 'no DRC log')"
grep '^RULE' ${CELL}_drc.log 2>/dev/null | while read -r l; do st "  $l"; done
st "magic log ERR lines: $(grep -c '^ERR' ${CELL}_magic.log 2>/dev/null)"
for f in $CELL.mag $CELL.ext ${CELL}_lvs.spice ${CELL}_pex.spice $CELL.cif $CELL.gds; do [ -s "$f" ] && st "made: magic/$f" || st "MISSING: magic/$f"; done

# ---- 2. variant vs accepted, netlist checks (helpers of the accepted run, called in place) ----
cd "$RUN/verify" || exit 1
$P "$SCRIPTS/check_variant_diff.py" "$ACC/$CELL.mag" ../magic/$CELL.mag "$ACC/$CELL.cif" ../magic/$CELL.cif > variant_diff.log 2>&1; st "variant vs accepted: $(tail -1 variant_diff.log)"
$P "$OLDS/make_ref_netlist_gate.py" $CELL "$VLSI/04_spice/cla4/lib/cells_4f.sp" ${CELL}_ref.spice > make_ref.log 2>&1; st "reference netlist: $(tail -1 make_ref.log)"
$P "$OLDS/map_models_gate.py" ../magic/${CELL}_lvs.spice ${CELL}_sim_lvs.spice > map_lvs_diff.log 2>&1;  st "model map (lvs netlist): $(tail -1 map_lvs_diff.log)"
$P "$OLDS/map_models_gate.py" ../magic/${CELL}_pex.spice ${CELL}_sim_pex.spice > map_pex_diff.log 2>&1;  st "model map (pex netlist): $(tail -1 map_pex_diff.log)"
$P "$OLDS/compare_gate3.py" $CELL ${CELL}_ref.spice ../magic/${CELL}_lvs.spice ../magic/${CELL}_pex.spice ../magic/$CELL.ext > device_compare.log 2>&1
st "device / port / bulk / inner-input / junction checks: $(tail -1 device_compare.log)"
$P "$OLDS/ext_cap_totals_gate3.py" ../magic/$CELL.ext ../magic/${CELL}_pex.spice > cap_totals.log 2>&1;  st "cap totals: $(tail -1 cap_totals.log)"
$P "$OLDS/ext_cap_totals_gate3.py" "$ACC/$CELL.ext" "$ACC/${CELL}_pex.spice" > cap_totals_accepted.log 2>&1;  st "cap totals (accepted, for comparison): $(tail -1 cap_totals_accepted.log)"

# ---- 3. Netgen LVS ----
cd "$RUN/lvs" || exit 1
NETGEN=""
if dpkg-query -W netgen-lvs >/dev/null 2>&1; then NETGEN=$(dpkg-query -L netgen-lvs | grep -E '/bin/netgen' | head -1); fi
if [ -n "$NETGEN" ] && [ -x "$NETGEN" ]; then
  echo "netgen binary: $NETGEN" > netgen_console.log
  "$NETGEN" -batch lvs "../magic/${CELL}_lvs.spice $CELL" "../verify/${CELL}_ref.spice $CELL" "$OLDS/netgen_setup.tcl" ${CELL}_lvs_netgen.out >> netgen_console.log 2>&1
  st "netgen exit code: $?"
  st "netgen: $(grep -h -i -E 'match uniquely|netlists do not match|circuits match|mismatch' ${CELL}_lvs_netgen.out netgen_console.log | tail -3 | tr '\n' ' ')"
else
  st "netgen: SKIPPED, package netgen-lvs is not installed in WSL"
fi

# ---- 4. FO1 simulations (Step 4C testbench, same as the accepted run) ----
cd "$RUN/sim" || exit 1
$P "$OLDS/make_fo1_tbs_gate3.py" $CELL "$TB4C" ../verify/${CELL}_sim_lvs.spice ../verify/${CELL}_sim_pex.spice . > make_tbs.log 2>&1; st "testbenches: $(tail -1 make_tbs.log)"
for d in a_pre_4c c_post_devices d_post_pex e_post_pex_cw_p20 e_post_pex_cw_m20; do
  if [ -f "$d/tb.sp" ]; then
    (cd "$d" && ngspice -b tb.sp > tb.log 2>&1; echo "ngspice exit code: $?" >> tb.log)
    st "sim $d: $(grep -m1 'TRUTH TABLE' "$d/tb.log" || echo 'no truth-table line') | $(tail -1 "$d/tb.log")"
  else st "sim $d: no testbench"; fi
done
$P "$OLDS/summarize_fo1_gate3.py" $CELL . "$LOG4C" > sim_summary.md 2> summarize.err; st "summary (variant):  $(tail -1 sim_summary.md)"
st "summary (accepted): $(grep -m1 '^summary:' "$CDIR/$ACCRUN/status.log" | sed 's/^summary: //')"

# ---- 5. K9: parent metal2 landing on the variant's a/c contacts ----
cd "$RUN/k9" || exit 1
CELL=$CELL magic -dnull -noconsole -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../../gate3_scripts_pm12c/k9_parent_test.tcl < /dev/null > magic_console.log 2>&1
st "k9 magic exit code: $?"
grep -E '^K9|^EXTRACT' k9_${CELL}.log 2>/dev/null | while read -r l; do st "  $l"; done
$P "$SCRIPTS/check_k9.py" k9_${CELL}.log k9_EW.spice $CELL > k9_check.log 2>&1; st "K9: $(tail -1 k9_check.log)"
grep -E '^(FAIL|INFO)' k9_check.log | while read -r l; do st "  $l"; done

# ---- 6. existing files unchanged? ----
{ echo "--- md5 AFTER ---"; md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27" "$ACC/$CELL.mag" "$TB4C"; } >> "$ENV" 2>&1
st "accepted $CELL.mag after: $(md5sum "$ACC/$CELL.mag" | cut -d' ' -f1)"
manifest > "$RUN/md5_after.txt" 2>>"$ENV"
if diff "$RUN/md5_before.txt" "$RUN/md5_after.txt" > "$RUN/md5_diff.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; else st "existing files: CHANGED, see md5_diff.txt"; fi
echo "--- files written in $RUNDIR ---" >> "$ENV"; (cd "$RUN" && find . -type f | sort) >> "$ENV"
echo
echo "Option C $CELL done: $REL (status.log has the one-line results)"

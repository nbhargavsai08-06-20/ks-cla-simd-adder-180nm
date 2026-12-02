#!/bin/bash
# Step 5C INV runner (Bhargav Sai N, 2025102032). Run in WSL:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/inv/scripts/run_inv_5c.sh"            draws the approved rev-1 table
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/inv/scripts/run_inv_5c.sh" hand       checks your own drawing,
#        saved beforehand as 05_magic/cells/inv/hand/inv.mag (only read; a copy is used)
#   optional 2nd argument = run name (default run1), e.g.  ... run_inv_5c.sh draw run2
# Writes ONLY into 05_magic/cells/inv/<run>_<mode>/ and refuses to start if that folder already exists.
# Reads TSMC_180nm.txt, SCN6M_DEEP.09.tech27, 04_spice/inverter/inverter_tb.sp and 04_spice/cla4/lib/cells_4f.sp in place.
# Installs nothing. LVS needs netgen-lvs already installed in WSL (sudo apt install netgen-lvs).
set -u
MODE=${1:-draw}
RUNNAME=${2:-run1}
case "$MODE" in draw|hand) ;; *) echo "usage: run_inv_5c.sh [draw|hand] [runname]"; exit 2;; esac
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"
INV="$(dirname "$SCRIPTS")"
VLSI="$(cd "$INV/../../.." && pwd)"
RUNDIR="${RUNNAME}_${MODE}"
RUN="$INV/$RUNDIR"
if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name, e.g. run2."; exit 3; fi
if [ "$MODE" = hand ] && [ ! -f "$INV/hand/inv.mag" ]; then echo "STOP: hand mode needs 05_magic/cells/inv/hand/inv.mag"; exit 4; fi
for f in TSMC_180nm.txt SCN6M_DEEP.09.tech27 04_spice/inverter/inverter_tb.sp 04_spice/cla4/lib/cells_4f.sp; do
  [ -f "$VLSI/$f" ] || { echo "STOP: missing $VLSI/$f"; exit 5; }
done
mkdir -p "$RUN/magic" "$RUN/verify" "$RUN/lvs" "$RUN/sim" || exit 1
ENV="$RUN/env.log"
STAT="$RUN/status.log"
manifest() { (cd "$VLSI" && find . -path "./05_magic/cells/inv/$RUNDIR" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
{
  echo "=== Step 5C INV run $RUNDIR, $(date) ==="
  echo "vlsi_pro: $VLSI"
  head -2 /etc/os-release
  echo "magic:   $(magic --version 2>&1)"
  echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)"
  echo "python3: $(python3 --version 2>&1)"
  echo "netgen-lvs package: $(dpkg-query -W -f='${Version}' netgen-lvs 2>/dev/null || echo 'not installed')"
  echo "--- md5 of the two technology files BEFORE ---"
  md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27"
} > "$ENV" 2>&1
echo "manifest of every existing file in vlsi_pro (this run folder excluded) ..."
manifest > "$RUN/md5_before.txt" 2>>"$ENV"
echo "files in manifest before: $(wc -l < "$RUN/md5_before.txt")" >> "$ENV"
: > "$STAT"
st() { echo "$1" | tee -a "$STAT"; }

# ---- 1. Magic: draw (or load), DRC with self-test, extraction, CIF/GDS ----
cd "$RUN/magic" || exit 1
if [ "$MODE" = hand ]; then cp "$INV/hand/inv.mag" ./inv.mag; md5sum "$INV/hand/inv.mag" ./inv.mag >> "$ENV"; fi
INV_MODE=$MODE magic -dnull -noconsole -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../scripts/inv_draw_verify.tcl < /dev/null > magic_console.log 2>&1
st "magic exit code: $?"
st "$(grep -m1 '^SELFTEST' inv_magic.log || echo 'SELFTEST | missing')"
st "DRC inv: $(grep -m1 'drc list count total' inv_drc.log 2>/dev/null || echo 'no DRC log')"
for f in inv.mag inv.ext inv_lvs.spice inv_pex.spice inv.cif inv.gds; do [ -s "$f" ] && st "made: magic/$f" || st "MISSING: magic/$f"; done

# ---- 2. checks on the drawn geometry and the extracted netlists (python3, standard library only) ----
cd "$RUN/verify" || exit 1
P="python3 -B"   # -B: no __pycache__ written into scripts/
$P "$SCRIPTS/check_mag_vs_plan.py" ../magic/inv.mag > mag_vs_plan.log 2>&1;                                st "mag vs rev-1 plan: $(tail -1 mag_vs_plan.log)"
$P "$SCRIPTS/check_cif_cuts.py" ../magic/inv.cif > cif_cuts.log 2>&1;                                      st "generated cuts vs plan: $(tail -1 cif_cuts.log)"
$P "$SCRIPTS/make_ref_netlist.py" "$VLSI/04_spice/cla4/lib/cells_4f.sp" inv_ref.spice > make_ref.log 2>&1;  st "reference netlist: $(tail -1 make_ref.log)"
$P "$SCRIPTS/map_models.py" ../magic/inv_lvs.spice inv_sim_lvs.spice > map_lvs_diff.log 2>&1;              st "model map (lvs netlist): $(tail -1 map_lvs_diff.log)"
$P "$SCRIPTS/map_models.py" ../magic/inv_pex.spice inv_sim_pex.spice > map_pex_diff.log 2>&1;              st "model map (pex netlist): $(tail -1 map_pex_diff.log)"
$P "$SCRIPTS/compare_devices.py" inv_ref.spice ../magic/inv_lvs.spice ../magic/inv_pex.spice ../magic/inv.ext > device_compare.log 2>&1; st "device comparison: $(tail -1 device_compare.log)"
$P "$SCRIPTS/ext_cap_totals.py" ../magic/inv.ext ../magic/inv_pex.spice > cap_totals.log 2>&1;            st "cap totals: $(tail -1 cap_totals.log)"

# ---- 3. Netgen LVS ----
cd "$RUN/lvs" || exit 1
NETGEN=""
if dpkg-query -W netgen-lvs >/dev/null 2>&1; then NETGEN=$(dpkg-query -L netgen-lvs | grep -E '/bin/netgen' | head -1); fi
if [ -n "$NETGEN" ] && [ -x "$NETGEN" ]; then
  echo "netgen binary: $NETGEN" > netgen_console.log
  "$NETGEN" -batch lvs "../magic/inv_lvs.spice inv" "../verify/inv_ref.spice inv" ../../scripts/netgen_setup.tcl inv_lvs_netgen.out >> netgen_console.log 2>&1
  st "netgen exit code: $?"
  st "netgen: $(grep -h -i -E 'match uniquely|netlists do not match|circuits match|mismatch' inv_lvs_netgen.out netgen_console.log | tail -3 | tr '\n' ' ')"
else
  st "netgen: SKIPPED, package netgen-lvs is not installed in WSL (sudo apt install netgen-lvs, then rerun with a new run name)"
fi

# ---- 4. FO1 simulations: Step 4A conditions, same ngspice for pre- and post-layout ----
cd "$RUN/sim" || exit 1
$P "$SCRIPTS/make_fo1_tbs.py" "$VLSI/04_spice/inverter/inverter_tb.sp" ../verify/inv_sim_lvs.spice ../verify/inv_sim_pex.spice . > make_tbs.log 2>&1; st "testbenches: $(tail -1 make_tbs.log)"
for d in a_pre_4a c_post_devices d_post_pex e_post_pex_cw_p20 e_post_pex_cw_m20; do
  if [ -f "$d/tb.sp" ]; then (cd "$d" && ngspice -b tb.sp > tb.log 2>&1; echo "ngspice exit code: $?" >> tb.log); st "sim $d: $(tail -1 "$d/tb.log")"; else st "sim $d: no testbench"; fi
done
$P "$SCRIPTS/summarize_fo1.py" . "$VLSI/04_spice/inverter/logs/inverter_tb.log" > sim_summary.md 2> summarize.err; st "summary: $(tail -1 sim_summary.md)"

# ---- 5. existing files unchanged? ----
{
  echo "--- md5 of the two technology files AFTER ---"
  md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27"
} >> "$ENV" 2>&1
manifest > "$RUN/md5_after.txt" 2>>"$ENV"
if diff "$RUN/md5_before.txt" "$RUN/md5_after.txt" > "$RUN/md5_diff.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; else st "existing files: CHANGED, see md5_diff.txt"; fi
echo "--- files written in $RUNDIR ---" >> "$ENV"; (cd "$RUN" && find . -type f | sort) >> "$ENV"
echo
echo "Step 5C INV run done: 05_magic/cells/inv/$RUNDIR (status.log has the one-line results)"

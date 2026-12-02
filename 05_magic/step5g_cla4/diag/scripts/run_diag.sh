#!/bin/bash
# Step 5G delay diagnosis runner (Bhargav Sai N, 2025102032). Run in WSL:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/diag/scripts/run_diag.sh" [runname]   (default run1)
# Writes ONLY into 05_magic/step5g_cla4/diag/<run>/. Refuses to start if that folder exists.
# Reads in place, never changes: run2/verify/cla4_top_sim_pex.spice, run2/sim/post/cla4_tpdscreen_tb.sp,
# 04_spice/cla4/lib/*.sp (md5-checked first), TSMC_180nm.txt (only .include'd). No layout, cell or tech file is touched.
set -u
RUNNAME=${1:-run1}
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"; DIAG="$(dirname "$SCRIPTS")"; S5G="$(dirname "$DIAG")"; VLSI="$(cd "$S5G/../.." && pwd)"
RUN="$DIAG/$RUNNAME"; REL="05_magic/step5g_cla4/diag/$RUNNAME"; P="python3 -B"
INPUTS="05_magic/step5g_cla4/run2/verify/cla4_top_sim_pex.spice:7887f862a9b83ecd0bdf9cd170a0da5f
05_magic/step5g_cla4/run2/sim/post/cla4_tpdscreen_tb.sp:81c87f37488403a67effc2560a00ad67
04_spice/cla4/lib/cells_4f.sp:a1c8b7830fd73ca3b059712cc538227a
04_spice/cla4/lib/cla4_core.sp:11f65e379ae4413306e8c583f36b49e7
04_spice/cla4/lib/cla4_reg.sp:2000db8d793ed35b26d534ef3ccd14a5"
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
st() { echo "$1" | tee -a "$RUN/status.log"; }
if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name, e.g. run2."; exit 3; fi
[ -f "$VLSI/given_by_prof/TSMC_180nm.txt" ] || { echo "STOP: missing $VLSI/given_by_prof/TSMC_180nm.txt"; exit 5; }
while IFS=: read -r p m; do
  got=$(md5sum "$VLSI/$p" | cut -d' ' -f1); [ "$got" = "$m" ] || { echo "STOP: $p md5 $got is not the expected $m. Nothing was changed."; exit 6; }
done <<< "$INPUTS"
mkdir -p "$RUN" || exit 1; : > "$RUN/status.log"
{ echo "=== Step 5G delay diagnosis $RUNNAME, $(date) ==="; head -2 /etc/os-release; echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)";
  echo "python3: $(python3 --version 2>&1)"; echo "cpus: $(nproc)"; md5sum "$VLSI/given_by_prof/TSMC_180nm.txt"; } > "$RUN/env.log" 2>&1
echo "manifest of every existing file (this run folder excluded) ..."
manifest > "$RUN/md5_before.txt"; echo "files before: $(wc -l < "$RUN/md5_before.txt")" >> "$RUN/env.log"
st "=== Step 5G delay diagnosis, $RUNNAME (inputs md5 OK) ==="
cd "$S5G" || exit 1
$P "$SCRIPTS/make_diag.py" . "diag/$RUNNAME" > "$RUN/make_diag.log" 2>&1 || { st "STOP: make_diag.py failed, see make_diag.log"; exit 7; }
st "$(grep VARIANTS "$RUN/make_diag.log")"
$P "$SCRIPTS/nodecap.py" run2/verify/cla4_top_sim_pex.spice qb0,gb1,pb1,p21,c2b,z2,s2,g21,pb2,qcin,cinb,g10,pb3 > "$RUN/nodecap_path.txt" 2>&1
$P "$SCRIPTS/nodecap.py" run2/verify/cla4_top_sim_pex.spice > "$RUN/nodecap_all.txt" 2>&1
NJ=$(nproc); [ "$NJ" -gt 4 ] && NJ=4
st "ngspice: $(ls "$RUN/sim" | wc -l) testbenches, $NJ in parallel (about 10 s each) ..."
(cd "$RUN/sim" && ls | xargs -P "$NJ" -I{} sh -c 'cd {} && ngspice -b diag_{}_tb.sp > diag_{}_tb.log 2>&1; echo "ngspice exit code: $?" >> diag_{}_tb.log')
BAD=0
for d in "$RUN"/sim/*; do v=$(basename "$d"); L="$d/diag_${v}_tb.log"
  if ! grep -q 'ngspice exit code: 0' "$L" || grep -qi 'timestep too small\|simulation(s) aborted' "$L" || [ ! -s "$d/diag_${v}_waves.txt" ]; then st "  $v: INVALID (see $v/diag_${v}_tb.log)"; BAD=1; fi
done
[ "$BAD" = 0 ] && st "ngspice: all runs completed" || st "ngspice: some runs INVALID (listed above); the analysis skips them"
$P "$SCRIPTS/analyze_diag.py" "$RUN" > "$RUN/diag_report.txt" 2> "$RUN/analyze.err"
grep -E '^CHECK|^pre .*bare|^=== stage-group' "$RUN/diag_report.txt" | while read -r l; do st "  $l"; done
st "  worst knock-outs: $(grep -A3 '^=== knock-outs' "$RUN/diag_report.txt" | tail -3 | awk '{printf "%s %s ps; ", $1, $5}')"
(cd "$RUN/sim" && gzip -9 */diag_*_waves.txt) && st "waveform text files gzipped in place (sim/*/diag_*_waves.txt.gz)"
if diff "$RUN/md5_before.txt" <(manifest) > "$RUN/md5_diff.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; else st "existing files: CHANGED, see md5_diff.txt"; fi
st "DONE: full table in $REL/diag_report.txt"

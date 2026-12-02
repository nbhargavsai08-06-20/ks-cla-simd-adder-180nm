#!/bin/bash
# Step 5G runner rev1 (Bhargav Sai N, 2025102032). Same stages as run_step5g.sh, with the run1 fixes:
#  - layout from gen_rev1/ (15 parent metal1 3x3 fills at the run1 Metal1-width neck sites; plan neck check 0)
#  - flat netlist (ext2spice subcircuit off), fallback = netlists of the flattened cell
#  - Netgen reads local copies (the PC path has a space, which broke Netgen file arguments in run1)
# Run in WSL:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g_rev1.sh" build   Magic build, DRC (hier + flat), extract, LVS, K2 well check
#   ... run_step5g_rev1.sh sim      post-layout: 512-vector functional (4 runs), targeted critical paths, hold; pre-layout tpd rerun
#   ... run_step5g_rev1.sh fmax     targeted period sweep (coarse, fine), then 512-vector confirmation at the found period
#   ... run_step5g_rev1.sh power    P1/P2 power at 250 MHz and at the confirmed f_op
#   ... run_step5g_rev1.sh report   tables vs Step 4F
#   ... run_step5g_rev1.sh all      every stage in order; each stage runs only if the previous one PASSED
# optional 2nd argument = run name (default run2). Writes ONLY into 05_magic/step5g_cla4/<run>/.
# build refuses to start if <run>/ exists; later stages refuse unless the previous stage's PASS flag exists.
# Reads in place, never changes: TSMC_180nm.txt, SCN6M_DEEP.09.tech27, the accepted/verified cell .mag files (copied
# after an md5 check), 04_spice/cla4 (testbenches, gen4f.py, analyze_trans.py, sequences, results), the 5E helpers.
set -u
STAGE=${1:-}; RUNNAME=${2:-run2}
case "$STAGE" in build|sim|fmax|power|report|all) ;; *) echo "usage: run_step5g_rev1.sh build|sim|fmax|power|report|all [runname]"; exit 2;; esac
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"; S5G="$(dirname "$SCRIPTS")"; VLSI="$(cd "$S5G/../.." && pwd)"
RUN="$S5G/$RUNNAME"; REL="05_magic/step5g_cla4/$RUNNAME"; F4="$VLSI/04_spice/cla4"; GEN="$S5G/gen_rev1"
CELLS="$VLSI/05_magic/cells"; HELP="$CELLS/gate3_scripts_rev1"
P="python3 -B"
LIBSRC="inv:inv/run1_draw/magic/inv.mag:ee2d7da176a5fc067a2bf66c89c11ea9
nand2:nand2/run1_draw/magic/nand2.mag:ea01d6a641f5560521844199e13f4ced
nor2:nor2/run1_draw/magic/nor2.mag:389799ccfb1b63cbd34aaae912513310
aoi21:aoi21/run3_pm12c/magic/aoi21.mag:1b619f548beda983efbdcde8a65e8794
oai21:oai21/run3_pm12c/magic/oai21.mag:a85f881b9b3afcbba1139c047f49851f
tspc11:tspc11/run2_draw/magic/tspc11.mag:da1552f847f4c5fa49d948846df17e27
tspc9:tspc11/run2_draw/magic/tspc9.mag:b96786e114ad3182116b29aee4fcaa39"
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
st() { echo "$1" | tee -a "$RUN/status.log"; }
need() { [ -f "$RUN/$1" ] || { echo "STOP: $RUN/$1 missing: the previous stage has not PASSED. Nothing was run."; exit 4; }; }
ngs() { (cd "$1" && ngspice -b "$2" > "${2%.sp}.log" 2>&1; echo "ngspice exit code: $?" >> "${2%.sp}.log"); }
funcres() { grep -h -m1 "FUNC_RESULT" "$1" 2>/dev/null || echo "FUNC_RESULT missing"; }
fails0() { local f l x; for f in "$@"; do l=$(grep -h -m1 "FUNC_RESULT" "$f" 2>/dev/null) || { echo 1; return; }; x=$(echo "$l" | sed -n 's/.* failures=\([0-9.]*\).*/\1/p'); [ "${x%.*}" = 0 ] || { echo 1; return; }; done; echo 0; }

stage_build() {
  if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name, e.g. run2."; exit 3; fi
  for f in TSMC_180nm.txt SCN6M_DEEP.09.tech27; do [ -f "$VLSI/$f" ] || { echo "STOP: missing $VLSI/$f"; exit 5; }; done
  (cd "$GEN" && md5sum -c --quiet gen.md5) || { echo "STOP: generated files in gen/ do not match gen/gen.md5. Nothing was changed."; exit 6; }
  while IFS=: read -r c p m; do
    got=$(md5sum "$CELLS/$p" | cut -d' ' -f1); [ "$got" = "$m" ] || { echo "STOP: $p md5 $got is not the accepted/verified $m. Nothing was changed."; exit 6; }
  done <<< "$LIBSRC"
  mkdir -p "$RUN/lib" "$RUN/magic" "$RUN/verify" "$RUN/lvs" "$RUN/sim" || exit 1
  : > "$RUN/status.log"
  { echo "=== Step 5G $RUNNAME build, $(date) ==="; head -2 /etc/os-release; echo "magic: $(magic --version 2>&1)";
    echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)"; echo "python3: $(python3 --version 2>&1)";
    echo "netgen-lvs: $(dpkg-query -W -f='${Version}' netgen-lvs 2>/dev/null || echo 'not installed')";
    md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27"; } > "$RUN/env.log" 2>&1
  echo "manifest of every existing file (this run folder excluded) ..."
  manifest > "$RUN/md5_before.txt"; echo "files before: $(wc -l < "$RUN/md5_before.txt")" >> "$RUN/env.log"
  st "=== Step 5G full registered CLA4, $RUNNAME ==="
  while IFS=: read -r c p m; do cp "$CELLS/$p" "$RUN/lib/$c.mag"; done <<< "$LIBSRC"
  (cd "$RUN/lib" && md5sum *.mag > lib_copies.md5)
  st "child cell copies: $(wc -l < "$RUN/lib/lib_copies.md5") (md5 = accepted/verified sources)"
  cp "$GEN/cla4_top_place.mag" "$RUN/magic/cla4_top.mag"; cp "$GEN/build_paint.tcl" "$RUN/magic/build_paint.tcl"
  cd "$RUN/magic" || exit 1
  magic -dnull -noconsole -T ../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../scripts/build_cla4_rev1.tcl < /dev/null > magic_console.log 2>&1
  st "magic exit code: $?"
  st "$(grep -m1 '^SELFTEST' build_cla4.log || echo 'SELFTEST | missing')"
  st "magic ERR lines: $(grep -c '^ERR' build_cla4.log)"; grep '^ERR' build_cla4.log | head -5 | while read -r l; do st "  $l"; done
  st "$(grep -m1 '^BBOX' build_cla4.log || echo 'BBOX missing')"
  for c in cla4_top cla4_top_flat; do
    st "DRC $c: $(grep -m1 'drc list count total' ${c}_drc.log 2>/dev/null || echo 'no DRC log')"
    grep '^RULE' ${c}_drc.log 2>/dev/null | head -12 | while read -r l; do st "  $l"; done
  done
  for f in cla4_top.mag cla4_top_flat.mag cla4_top.ext cla4_top_lvs.spice cla4_top_pex.spice cla4_top_flat_lvs.spice cla4_top_flat_pex.spice cla4_top.gds; do [ -s "$f" ] && st "made: magic/$f" || st "MISSING: magic/$f"; done
  st "extract feedback: $(grep -m1 '^FEEDBACK' build_cla4.log || echo 'FEEDBACK line missing')"
  grep '^FB' build_cla4.log | head -6 | while read -r l; do st "  $l"; done
  SEL=cla4_top
  if [ ! -s cla4_top_lvs.spice ] || grep -q '^X' cla4_top_lvs.spice; then
    st "netlist: cla4_top_lvs.spice is missing or still has subcircuit calls -> using the netlists of the flattened cell"; SEL=cla4_top_flat; fi
  for k in lvs pex; do sed -e 's/^\.subckt cla4_top_flat /.subckt cla4_top /' "${SEL}_$k.spice" > "../verify/cla4_top_${k}_sel.spice"; done
  st "netlist used: magic/${SEL}_lvs.spice + ${SEL}_pex.spice (M lines $(grep -c '^M' ../verify/cla4_top_lvs_sel.spice), X lines $(grep -c '^X' ../verify/cla4_top_lvs_sel.spice))"
  cd "$RUN/verify" || exit 1
  $P "$SCRIPTS/check_wells.py" ../magic/cla4_top_flat.mag "$S5G/data_rev1/place_5f_g18.json" > wells.log 2>&1; st "K2 n-well gaps: $(tail -1 wells.log)"
  grep -E '^FAIL|vddl-vddo' wells.log | while read -r l; do st "  $l"; done
  $P "$HELP/map_models_gate.py" cla4_top_lvs_sel.spice cla4_top_sim_lvs.spice > map_lvs.log 2>&1; st "model map lvs: $(tail -1 map_lvs.log)"
  $P "$HELP/map_models_gate.py" cla4_top_pex_sel.spice cla4_top_sim_pex.spice > map_pex.log 2>&1; st "model map pex: $(tail -1 map_pex.log)"
  st "pex capacitors: $(grep -c '^C' cla4_top_pex_sel.spice)"
  cd "$RUN/lvs" || exit 1
  NETGEN=""; if dpkg-query -W netgen-lvs >/dev/null 2>&1; then NETGEN=$(dpkg-query -L netgen-lvs | grep -E '/bin/netgen' | head -1); fi
  if [ -n "$NETGEN" ] && [ -x "$NETGEN" ]; then
    cp ../verify/cla4_top_lvs_sel.spice layout.spice; cp "$GEN/cla4_top_ref.spice" reference.spice; cp "$HELP/netgen_setup.tcl" setup.tcl
    "$NETGEN" -batch lvs "layout.spice cla4_top" "reference.spice cla4_top" setup.tcl cla4_top_lvs_netgen.out > netgen_console.log 2>&1
    st "netgen exit code: $?"
    st "netgen: $(grep -h -i -E 'match uniquely|netlists do not match|mismatch' cla4_top_lvs_netgen.out netgen_console.log | tail -3 | tr '\n' ' ')"
  else st "netgen: SKIPPED (netgen-lvs not installed)"; fi
  $P "$SCRIPTS/check_lvs.py" cla4_top_lvs_netgen.out ../verify/cla4_top_lvs_sel.spice "$GEN/cla4_top_ref.spice" ../verify/cla4_top_pex_sel.spice > lvs_check.log 2>&1
  st "LVS + netlist checks: $(tail -1 lvs_check.log)"; grep '^FAIL' lvs_check.log | while read -r l; do st "  $l"; done
  manifest > "$RUN/md5_after_build.txt"
  if diff "$RUN/md5_before.txt" "$RUN/md5_after_build.txt" > "$RUN/md5_diff_build.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; X=0; else st "existing files: CHANGED, see md5_diff_build.txt"; X=1; fi
  cd "$RUN"
  if grep -q '^SELFTEST | PASS' magic/build_cla4.log && grep -q 'drc list count total = 0' magic/cla4_top_drc.log && grep -q 'drc list count total = 0' magic/cla4_top_flat_drc.log \
     && grep -q '^RESULT: PASS' verify/wells.log && grep -q '^RESULT: PASS' lvs/lvs_check.log && [ $X = 0 ]; then
    echo ok > BUILD_PASS; st "BUILD: PASS (DRC 0/0, LVS match, K2 check PASS [provisional])"
  else st "BUILD: FAIL (see above). Later stages will not run."; fi
}

stage_sim() {
  need BUILD_PASS; cd "$RUN" || exit 1
  st "=== sim: post-layout functional / critical path / hold, $(date) ==="
  $P "$SCRIPTS/make_sims.py" stage1 "$F4" verify/cla4_top_sim_pex.spice sim/post > sim/make_stage1.log 2>&1; st "testbenches: $(tail -1 sim/make_stage1.log)"
  for t in cla4_func_c0_tb.sp cla4_func_c1_tb.sp cla4_func_c2_tb.sp cla4_func_c3_tb.sp cla4_tpd_tb.sp cla4_tpdscreen_tb.sp cla4_hold_tb.sp pre_cla4_tpd_tb.sp; do
    st "  running $t ($(date +%H:%M:%S))"; ngs sim/post $t; st "  $t: $(funcres sim/post/${t%.sp}.log) | $(tail -1 sim/post/${t%.sp}.log)"
  done
  for k in tpd tpdscreen hold; do
    (cd "$F4" && $P analyze_trans.py "$RUN/sim/post/cla4_${k}_tb.log" ${k}_sequence.json) > sim/post/cla4_${k}_table.txt 2>&1
    st "  post $k: $(grep -h -E '^WORST_TPD|^MIN_CLK' sim/post/cla4_${k}_table.txt | tr '\n' ' ')"
  done
  (cd "$F4" && $P analyze_trans.py "$RUN/sim/post/pre_cla4_tpd_tb.log" tpd_sequence.json) > sim/post/pre_cla4_tpd_table.txt 2>&1
  st "  pre-layout rerun tpd (this ngspice): $(grep -h '^WORST_TPD' sim/post/pre_cla4_tpd_table.txt)"
  if [ "$(fails0 sim/post/cla4_func_c?_tb.log sim/post/cla4_tpd_tb.log sim/post/cla4_tpdscreen_tb.log sim/post/cla4_hold_tb.log)" = 0 ]; then echo ok > SIM_PASS; st "SIM: PASS (every functional check 0 failures)"; else st "SIM: FAIL (functional failures; see logs). fmax/power will not run."; fi
}

stage_fmax() {
  need SIM_PASS; cd "$RUN" || exit 1
  st "=== fmax: targeted period sweep (4F 41-vector sequence), $(date) ==="
  C=$(seq 1100 -25 700 | paste -sd,)
  $P "$SCRIPTS/make_sims.py" sweep "$F4" verify/cla4_top_sim_pex.spice sim/fmax "$C" sweep_coarse > sim/make_coarse.log 2>&1
  ngs sim/fmax cla4_sweep_coarse_tb.sp; grep -h '^SWEEP' sim/fmax/cla4_sweep_coarse_tb.log | while read -r l; do st "  $l"; done
  LP=$(grep -h '^SWEEP' sim/fmax/cla4_sweep_coarse_tb.log | awk '{split($2,a,"=");split($3,b,"="); if(b[2]==0) p=a[2]; else {print p; exit}}')
  [ -z "$LP" ] && LP=$(grep -h '^SWEEP' sim/fmax/cla4_sweep_coarse_tb.log | awk '{split($2,a,"=");split($3,b,"="); if(b[2]==0) p=a[2]} END{print p}')
  [ -z "$LP" ] && { st "FMAX: FAIL (no passing period in the coarse sweep)"; return; }
  LP=${LP%.*}; Fn=$(seq $((LP-5)) -5 $((LP-20)) | paste -sd,)
  $P "$SCRIPTS/make_sims.py" sweep "$F4" verify/cla4_top_sim_pex.spice sim/fmax "$Fn" sweep_fine > sim/make_fine.log 2>&1
  ngs sim/fmax cla4_sweep_fine_tb.sp; grep -h '^SWEEP' sim/fmax/cla4_sweep_fine_tb.log | while read -r l; do st "  $l"; done
  FP=$(grep -h '^SWEEP' sim/fmax/cla4_sweep_fine_tb.log | awk -v lp=$LP 'BEGIN{p=lp} {split($2,a,"=");split($3,b,"="); if(b[2]==0) p=a[2]; else exit} END{print p}'); FP=${FP%.*}
  st "targeted sweep: last passing period $FP ps"
  for T in $FP $((FP+10)) $((FP+20)); do
    $P "$SCRIPTS/make_sims.py" confirm "$F4" verify/cla4_top_sim_pex.spice sim/fmax $T > sim/make_confirm_T$T.log 2>&1
    for c in 0 1 2 3; do ngs sim/fmax cla4_confirm_T${T}_c${c}_tb.sp; st "  confirm T=$T c$c: $(funcres sim/fmax/cla4_confirm_T${T}_c${c}_tb.log)"; done
    R=$(grep -h '^FAILCHK' sim/fmax/cla4_confirm_T${T}_c?_tb.log | grep -c ' reg ')
    st "  confirm T=$T: registered-output failures $R (core-window failures are expected at short periods, as in 4F)"
    if [ "$R" = 0 ] && [ "$(grep -h 'FUNC_RESULT' sim/fmax/cla4_confirm_T${T}_c?_tb.log | wc -l)" = 4 ]; then echo "$T" > FMAX_PASS; st "FMAX: PASS, f_op confirmed at T = $T ps (all 512 vectors, registered outputs)"; return; fi
  done
  st "FMAX: FAIL (no confirmation within +20 ps of the sweep result)"
}

stage_power() {
  need FMAX_PASS; cd "$RUN" || exit 1; T=$(cat FMAX_PASS)
  st "=== power: P1/P2 at 250 MHz and at f_op (T = $T ps), $(date) ==="
  $P "$SCRIPTS/make_sims.py" power "$F4" verify/cla4_top_sim_pex.spice sim/power 4000 250M > sim/make_power_250M.log 2>&1
  $P "$SCRIPTS/make_sims.py" power "$F4" verify/cla4_top_sim_pex.spice sim/power $T fop > sim/make_power_fop.log 2>&1
  for t in cla4_power_P1_250M_tb.sp cla4_power_P2_250M_tb.sp cla4_power_P1_fop_tb.sp cla4_power_P2_fop_tb.sp; do
    ngs sim/power $t; st "  $t: $(grep -h -E '^p_dut' sim/power/${t%.sp}.log | head -1) | $(funcres sim/power/${t%.sp}.log)"
  done
  echo ok > POWER_DONE
}

stage_report() {
  cd "$RUN" || exit 1
  $P "$SCRIPTS/summarize_step5g.py" "$RUN" "$F4" > step5g_results.md 2> summarize.err; st "report: $(tail -1 step5g_results.md)"
  manifest > "$RUN/md5_after_$(date +%H%M%S).txt"
  if diff "$RUN/md5_before.txt" <(manifest) > /dev/null; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; else st "existing files: CHANGED (compare md5_before.txt)"; fi
}
case "$STAGE" in
  build) stage_build ;; sim) stage_sim ;; fmax) stage_fmax ;; power) stage_power ;; report) stage_report ;;
  all) stage_build; [ -f "$RUN/BUILD_PASS" ] && stage_sim; [ -f "$RUN/SIM_PASS" ] && stage_fmax; [ -f "$RUN/FMAX_PASS" ] && stage_power; [ -d "$RUN" ] && stage_report ;;
esac
echo; echo "Step 5G $STAGE done: $REL/status.log"

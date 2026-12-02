#!/bin/bash
# Step 5H runner (Bhargav Sai N, 2025102032): Part II layouts (carry_gate, cla4_blk, simd8_top, base8_top).
# Run in WSL:  bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5h_simd8/scripts/run_step5h.sh" build [runname]
#   build: generate (gen_simd8_layout.py) + plan check, Magic build/DRC/extract (build_5h.tcl), model-name map,
#          Netgen LVS of carry_gate, simd8_top, base8_top, netlist checks, md5 proof that no existing file changed.
# Writes ONLY into 05_magic/step5h_simd8/<run>/. Reads in place, never changes: TSMC_180nm.txt, SCN6M_DEEP.09.tech27,
# the accepted/verified cell .mag files (copied after an md5 check), the Step 5G generated paint list / placement,
# 04_spice/cla4/lib and 04_spice/simd8/lib, the 5E helpers (map_models_gate.py, netgen_setup.tcl).
set -u
STAGE=${1:-}; RUNNAME=${2:-run1}
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"; S5H="$(dirname "$SCRIPTS")"; VLSI="$(cd "$S5H/../.." && pwd)"
RUN="$S5H/$RUNNAME"; REL="05_magic/step5h_simd8"; CELLS="$VLSI/05_magic/cells"; HELP="$CELLS/gate3_scripts_rev1"
S5G="$VLSI/05_magic/step5g_cla4"; P="python3 -B"
LIBSRC="inv:inv/run1_draw/magic/inv.mag:ee2d7da176a5fc067a2bf66c89c11ea9
nand2:nand2/run1_draw/magic/nand2.mag:ea01d6a641f5560521844199e13f4ced
nor2:nor2/run1_draw/magic/nor2.mag:389799ccfb1b63cbd34aaae912513310
aoi21:aoi21/run3_pm12c/magic/aoi21.mag:1b619f548beda983efbdcde8a65e8794
oai21:oai21/run3_pm12c/magic/oai21.mag:a85f881b9b3afcbba1139c047f49851f
tspc11:tspc11/run2_draw/magic/tspc11.mag:da1552f847f4c5fa49d948846df17e27
tspc9:tspc11/run2_draw/magic/tspc9.mag:b96786e114ad3182116b29aee4fcaa39"
manifest() { (cd "$VLSI" && find . -path "./$REL" -prune -o -path "./04_spice/simd8" -prune -o -type f -print0 | sort -z | xargs -0 md5sum) ; }
st() { echo "$1" | tee -a "$RUN/status.log"; }
SIMD_PORTS="a0,a1,a2,a3,a4,a5,a6,a7,b0,b1,b2,b3,b4,b5,b6,b7,cin,mode,clk,s0,s1,s2,s3,s4,s5,s6,s7,cout0,cout,vddi,vddc,vddo,vddl,gnd"
BASE_PORTS="a0,a1,a2,a3,a4,a5,a6,a7,b0,b1,b2,b3,b4,b5,b6,b7,cin,clk,s0,s1,s2,s3,s4,s5,s6,s7,cout0,cout,vddi,vddc,vddo,vddl,gnd"
PROBES_COMMON="qa0,qa1,qa2,qa3,qa4,qa5,qa6,qa7,qb0,qb1,qb2,qb3,qb4,qb5,qb6,qb7,qcin0,cinb0,sc0,sc1,sc2,sc3,sc4,sc5,sc6,sc7,cout0c,coutc,cin1b"

stage_build() {
  if [ -e "$RUN" ]; then echo "STOP: $RUN already exists. Nothing was changed. Use a new run name."; exit 3; fi
  for f in TSMC_180nm.txt SCN6M_DEEP.09.tech27; do [ -f "$VLSI/$f" ] || { echo "STOP: missing $VLSI/$f"; exit 5; }; done
  while IFS=: read -r c p m; do
    got=$(md5sum "$CELLS/$p" | cut -d' ' -f1); [ "$got" = "$m" ] || { echo "STOP: $p md5 $got is not the accepted/verified $m"; exit 6; }
  done <<< "$LIBSRC"
  mkdir -p "$RUN/lib" "$RUN/gen" "$RUN/magic" "$RUN/verify" "$RUN/lvs" "$RUN/sim" || exit 1
  : > "$RUN/status.log"
  { echo "=== Step 5H $RUNNAME build, $(date) ==="; head -2 /etc/os-release; echo "magic: $(magic --version 2>&1)";
    echo "ngspice: $(ngspice -v 2>&1 | grep -m1 -i ngspice)"; echo "python3: $(python3 --version 2>&1)";
    echo "netgen-lvs: $(dpkg-query -W -f='${Version}' netgen-lvs 2>/dev/null || echo 'not installed')";
    md5sum "$VLSI/given_by_prof/TSMC_180nm.txt" "$VLSI/given_by_prof/SCN6M_DEEP.09.tech27"; } > "$RUN/env.log" 2>&1
  manifest > "$RUN/md5_before.txt"; echo "files before: $(wc -l < "$RUN/md5_before.txt")" >> "$RUN/env.log"
  st "=== Step 5H Part II layouts, $RUNNAME, $(date) ==="
  $P "$SCRIPTS/gen_simd8_layout.py" "$S5G" "$VLSI" "$RUN/gen" > "$RUN/gen/gen.log" 2>&1; st "generator: $(tail -1 "$RUN/gen/gen.log")"
  grep -E '^(cla4_blk|carry_gate|simd8_top|base8_top):' "$RUN/gen/gen.log" | while read -r l; do st "  $l"; done
  for t in simd8_top base8_top; do
    $P "$SCRIPTS/plancheck_5h.py" "$CELLS" "$RUN/gen/flat_$t.json" > "$RUN/gen/plancheck_$t.log" 2>&1; st "plan check $t: $(tail -1 "$RUN/gen/plancheck_$t.log")"
  done
  grep -q '^RESULT: PASS' "$RUN/gen/plancheck_simd8_top.log" && grep -q '^RESULT: PASS' "$RUN/gen/plancheck_base8_top.log" || { st "BUILD: FAIL (plan check)"; return; }
  while IFS=: read -r c p m; do cp "$CELLS/$p" "$RUN/lib/$c.mag"; done <<< "$LIBSRC"
  (cd "$RUN/lib" && md5sum *.mag > lib_copies.md5); st "child cell copies: $(wc -l < "$RUN/lib/lib_copies.md5") (md5 = accepted/verified sources)"
  for c in carry_gate cla4_blk simd8_top base8_top; do cp "$RUN/gen/${c}_place.mag" "$RUN/magic/$c.mag"; cp "$RUN/gen/${c}_paint.tcl" "$RUN/magic/"; done
  cd "$RUN/magic" || exit 1
  magic -dnull -noconsole -T ../../../../given_by_prof/SCN6M_DEEP.09.tech27 ../../scripts/build_5h.tcl < /dev/null > magic_console.log 2>&1
  st "magic exit code: $?"
  st "$(grep -m1 '^SELFTEST' build_5h.log || echo 'SELFTEST | missing')"
  st "magic ERR lines: $(grep -c '^ERR' build_5h.log)"; grep '^ERR' build_5h.log | head -8 | while read -r l; do st "  $l"; done
  grep '^BBOX' build_5h.log | while read -r l; do st "$l"; done
  for c in carry_gate cla4_blk simd8_top base8_top carry_gate_flat simd8_top_flat base8_top_flat; do
    st "DRC $c: $(grep -m1 'drc list count total' ${c}_drc.log 2>/dev/null || echo 'no DRC log')"
    grep '^RULE' ${c}_drc.log 2>/dev/null | head -12 | while read -r l; do st "  $l"; done
  done
  grep '^FEEDBACK' build_5h.log | while read -r l; do st "  $l"; done
  ALL=0
  NETGEN=$(dpkg-query -L netgen-lvs 2>/dev/null | grep -E '/bin/netgen' | head -1); st "netgen binary: ${NETGEN:-NOT FOUND}"
  for c in carry_gate simd8_top base8_top; do
    SEL=$c
    if [ ! -s ${c}_lvs.spice ] || grep -q '^X' ${c}_lvs.spice; then st "netlist: ${c}_lvs.spice missing or hierarchical -> using ${c}_flat"; SEL=${c}_flat; fi
    for k in lvs pex; do sed -e "s/^\.subckt ${c}_flat /.subckt $c /" "${SEL}_$k.spice" > "../verify/${c}_${k}_sel.spice"; done
    st "netlist $c: magic/${SEL}_{lvs,pex}.spice (M lines $(grep -c '^M' ../verify/${c}_lvs_sel.spice), X lines $(grep -c '^X' ../verify/${c}_lvs_sel.spice), C lines $(grep -c '^C' ../verify/${c}_pex_sel.spice))"
    (cd ../verify && $P "$HELP/map_models_gate.py" ${c}_lvs_sel.spice ${c}_sim_lvs.spice > map_${c}_lvs.log 2>&1; $P "$HELP/map_models_gate.py" ${c}_pex_sel.spice ${c}_sim_pex.spice > map_${c}_pex.log 2>&1)
    st "  model map $c: $(tail -1 ../verify/map_${c}_pex.log)"
    mkdir -p ../lvs/$c; cp ../verify/${c}_lvs_sel.spice ../lvs/$c/layout.spice; cp ../gen/${c}_ref.spice ../lvs/$c/reference.spice; cp "$HELP/netgen_setup.tcl" ../lvs/$c/setup.tcl
    (cd ../lvs/$c && "$NETGEN" -batch lvs "layout.spice $c" "reference.spice $c" setup.tcl ${c}_netgen.out > netgen_console.log 2>&1; echo "netgen exit $?" >> netgen_console.log)
    st "  netgen $c: $(grep -h -i -E 'match uniquely|netlists do not match|mismatch' ../lvs/$c/${c}_netgen.out ../lvs/$c/netgen_console.log | tail -2 | tr '\n' ' ')"
    case $c in carry_gate) PO="mode,cout0,cin1b,vdd,gnd"; PR="-";; simd8_top) PO=$SIMD_PORTS; PR="$PROBES_COMMON,cin1,qmode";; base8_top) PO=$BASE_PORTS; PR=$PROBES_COMMON;; esac
    $P "$SCRIPTS/check_lvs_5h.py" $c ../lvs/$c/${c}_netgen.out ../verify/${c}_lvs_sel.spice ../gen/${c}_ref.spice ../verify/${c}_pex_sel.spice "$PO" "$PR" > ../lvs/$c/lvs_check.log 2>&1
    st "  LVS + netlist checks $c: $(tail -1 ../lvs/$c/lvs_check.log)"; grep '^FAIL' ../lvs/$c/lvs_check.log | while read -r l; do st "    $l"; done
    grep -q '^RESULT: PASS' ../lvs/$c/lvs_check.log || ALL=1
  done
  manifest > "$RUN/md5_after_build.txt"
  if diff "$RUN/md5_before.txt" "$RUN/md5_after_build.txt" > "$RUN/md5_diff_build.txt"; then st "existing files: ALL $(wc -l < "$RUN/md5_before.txt") UNCHANGED"; X=0; else st "existing files: CHANGED, see md5_diff_build.txt"; X=1; fi
  cd "$RUN"
  D=0; for c in carry_gate cla4_blk simd8_top base8_top carry_gate_flat simd8_top_flat base8_top_flat; do grep -q 'drc list count total = 0' magic/${c}_drc.log || D=1; done
  if grep -q '^SELFTEST | PASS' magic/build_5h.log && [ $D = 0 ] && [ $ALL = 0 ] && [ $X = 0 ]; then
    echo ok > BUILD_PASS; st "BUILD: PASS (DRC 0 on all 7 cells, LVS match x3, plan check PASS, K2 provisional)"
  else st "BUILD: FAIL (see above)"; fi
}
case "$STAGE" in
  build) stage_build ;;
  *) echo "usage: run_step5h.sh build [runname]"; exit 2 ;;
esac
echo; echo "Step 5H $STAGE done: $REL/$RUNNAME/status.log"

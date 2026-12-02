#!/bin/bash
# Step 5I runner (Bhargav Sai N, 2025102032): build + DRC + extract + LVS for the PG, carry and sum blocks, then
# pre/post-layout block sims. Usage: run_blocks.sh build|sim [run]. Writes only into 05_magic/step5i_blocks/<run>/.
set -u
STAGE=${1:-build}; RUNNAME=${2:-run1}
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"; B="$(dirname "$SCRIPTS")"; VLSI="$(cd "$B/../.." && pwd)"
RUN="$B/$RUNNAME"; S5G="$VLSI/05_magic/step5g_cla4"; HELP="$VLSI/05_magic/cells/gate3_scripts_rev1"
st() { echo "$1" | tee -a "$RUN/status.log"; }
last() { tail -n 1 "$1" 2>/dev/null; }
if [ "$STAGE" = build ]; then
  [ -e "$RUN" ] && { echo "STOP: $RUN exists"; exit 3; }
  mkdir -p "$RUN/lib" "$RUN/magic" "$RUN/lvs" "$RUN/verify" "$RUN/sim" "$RUN/gen"; : > "$RUN/status.log"
  st "=== Step 5I blocks $RUNNAME build $(date) ==="
  (cd "$S5G/run2/lib" && md5sum -c --quiet lib_copies.md5) || { st "STOP: Step 5G lib copies changed"; exit 6; }
  cp "$S5G/run2/lib/"*.mag "$RUN/lib/"; (cd "$RUN/lib" && md5sum *.mag > lib_copies.md5)
  python3 -B "$SCRIPTS/gen_blocks.py" "$RUN/gen" > "$RUN/gen/gen_blocks.log" 2>&1; st "gen: $(last "$RUN/gen/gen_blocks.log")"
  NETGEN=/usr/lib/netgen/bin/netgen
  for blk in pg carry sum; do
    M="$RUN/magic"; cp "$RUN/gen/${blk}_top.mag" "$M/"
    (cd "$M" && BLK=$blk magic -dnull -noconsole -T ../../../../given_by_prof/SCN6M_DEEP.09.tech27 "$SCRIPTS/build_block.tcl" < /dev/null > "magic_${blk}.log" 2>&1)
    st "$blk: magic ERR lines $(grep -c '^ERR' "$M/build_${blk}.log"); $(grep -m1 '^BBOX' "$M/build_${blk}.log"); $(grep -m1 'count total' "$M/${blk}_top_drc.log")"
    grep '^RULE' "$M/${blk}_top_drc.log" | head -8 | while read -r l; do st "  $l"; done
    grep '^ERR' "$M/build_${blk}.log" | head -4 | while read -r l; do st "  $l"; done
    st "$blk: M lines $(grep -c '^M' "$M/${blk}_top_lvs.spice"), X lines $(grep -c '^X' "$M/${blk}_top_lvs.spice"), C lines $(grep -c '^C' "$M/${blk}_top_pex.spice")"
    L="$RUN/lvs/$blk"; mkdir -p "$L"; cp "$M/${blk}_top_lvs.spice" "$L/layout.spice"; cp "$RUN/gen/${blk}_ref.spice" "$L/reference.spice"; cp "$HELP/netgen_setup.tcl" "$L/setup.tcl"
    (cd "$L" && "$NETGEN" -batch lvs "layout.spice ${blk}_top" "reference.spice ${blk}_top" setup.tcl "${blk}_lvs.out" > netgen_console.log 2>&1)
    st "$blk: netgen: $(grep -h -i -E 'match uniquely|do not match|mismatch' "$L/${blk}_lvs.out" | tail -n 2 | tr '\n' ' ')"
    for k in lvs pex; do python3 -B "$HELP/map_models_gate.py" "$M/${blk}_top_$k.spice" "$RUN/verify/${blk}_top_sim_$k.spice" > "$RUN/verify/map_${blk}_$k.log" 2>&1; done
    st "$blk: model map: $(last "$RUN/verify/map_${blk}_pex.log")"
  done
  st "=== build end $(date) ==="
fi
if [ "$STAGE" = sim ]; then
  st "=== Step 5I sims $(date) ==="
  python3 -B "$SCRIPTS/make_block_tbs.py" "$RUN" > "$RUN/sim/make_tbs.log" 2>&1; st "tbs: $(last "$RUN/sim/make_tbs.log")"
  for f in "$RUN"/sim/*_tb.sp; do
    n=$(basename "$f" .sp); (cd "$RUN/sim" && ngspice -b "$n.sp" > "$n.log" 2>&1; echo "ngspice exit code: $?" >> "$n.log") &
  done; wait
  for f in "$RUN"/sim/*_tb.log; do st "$(basename "$f"): $(last "$f")"; done
  python3 -B "$SCRIPTS/analyze_blocks.py" "$RUN" > "$RUN/sim/analyze.log" 2>&1; st "analysis: $(last "$RUN/sim/analyze.log")"
fi

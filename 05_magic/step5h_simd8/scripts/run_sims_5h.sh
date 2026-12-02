#!/bin/bash
# Part II simulation runner (Bhargav Sai N, 2025102032). Run in WSL:
#   bash ".../05_magic/step5h_simd8/scripts/run_sims_5h.sh" <stage> [args]
# stages:
#   stage1 <pre|post>                 func (512 vectors / mode) + tpd screen + handout waveform, simd8 and base8
#   sweep <pre|post> <design> <mode> <T list ps, comma>   one standalone netlist per period (5G rev2 lesson), parallel
#   confirm <pre|post> <design> <mode> <T ps>             all 512 vectors of that mode at T
#   power <pre|post> <design> <mode> <T ps> <tag>         P1 + P2 over 10 cycles
#   gate <pre|post>                   carry-gating cell alone (FO1 inverter load, Step 4/5 style)
# pre-layout sims go to 04_spice/simd8/sim/, post-layout to 05_magic/step5h_simd8/$RUNDIR/sim/ (default run2; run1 had a reference-netlist bug, LVS mismatch). Logs: <dir>/<tb>.log,
# analysis: <tb>.res. Summary lines go to the stage status file. Nothing outside those two folders is written.
set -u
SCRIPTS="$(cd "$(dirname "$0")" && pwd)"; S5H="$(dirname "$SCRIPTS")"; VLSI="$(cd "$S5H/../.." && pwd)"
G="$VLSI/04_spice/simd8"; gen() { python3 -B "$G/gen5h_tb.py" "$@"; }; an() { python3 -B "$G/analyze_5h.py" "$@"; }  # functions: the path has a space ("Sem 3")
RUN="$S5H/${RUNDIR:-run2}"; NP=${NP:-20}
dirof() { if [ "$1" = pre ]; then echo "$G/sim/$2"; else echo "$RUN/sim/$2"; fi; }
netof() { if [ "$1" = pre ]; then echo "-"; else echo "$RUN/verify/$2_top_sim_pex.spice"; fi; }
ST="$S5H/sims_status.log"; st() { echo "$1" | tee -a "$ST"; }
runall() {  # dir, list of tb files -> parallel ngspice
  local d=$1; shift
  printf 'set num_threads=1\n' > "$d/.spiceinit"   # one thread per run: the default thread count x 20 runs gave load 150 on 24 cores
  # ngspice writes its progress line ("Reference value") at every time point; 20 runs doing that on /mnt/c (9p) serialised
  # and crawled. So each run logs to a local WSL temp file, and only the filtered log is copied to the project folder.
  printf '%s\n' "$@" | xargs -P $NP -I{} bash -c 'cd "$0" && f={}; echo "start $f $(date +%T)" >> _progress.txt; t=$(mktemp); ngspice -b "$f" > "$t" 2>&1; echo "ngspice exit code: $?" >> "$t"; tr "\r" "\n" < "$t" | grep -v "Reference value" > "${f%.sp}.log"; rm -f "$t"; echo "done  $f $(date +%T)" >> _progress.txt' "$d"
}
anall() {  # dir kind files...
  local d=$1 k=$2; shift 2
  for f in "$@"; do (cd "$d" && an $k "${f%.sp}.json" "${f%.sp}.log" > "${f%.sp}.res" 2>&1); done
}
S=${1:-}; shift || true
case "$S" in
stage1)
  L=$1; st "=== stage1 $L $(date) ==="
  for D in simd8 base8; do
    d=$(dirof $L $D); mkdir -p "$d"; N=$(netof $L $D)
    if [ "$L" = post ] && [ ! -s "$N" ]; then st "STOP: $N missing (build first)"; exit 4; fi
    for k in func tpd wave; do gen $k $D $L "$N" "$d" > "$d/gen_$k.log" 2>&1; done
  done
  for D in simd8 base8; do d=$(dirof $L $D); (cd "$d" && ls *_tb.sp) ; done > /dev/null
  for D in simd8 base8; do d=$(dirof $L $D); runall "$d" $(cd "$d" && ls *_tb.sp) & done; wait
  for D in simd8 base8; do
    d=$(dirof $L $D)
    anall "$d" check $(cd "$d" && ls *_func_*_tb.sp)
    anall "$d" tpd $(cd "$d" && ls *_tpd_*_tb.sp)
    for r in "$d"/*_func_*.res "$d"/*_tpd_*.res; do st "  $(tail -1 "$r")"; done
    for r in "$d"/*_tpd_*.res; do grep -h -E '^(WORST_TPD|HANDOUT)' "$r" | sed "s|^|  $(basename "$r" .res): |" | while read -r l; do st "$l"; done; done
    st "  $D $L exit codes: $(grep -h 'ngspice exit code' "$d"/*_tb.log | sort | uniq -c | tr '\n' ' ')"
  done ;;
sweep)
  L=$1; D=$2; M=$3; TL=$4; d=$(dirof $L $D)/fmax; mkdir -p "$d"; N=$(netof $L $D); F=()
  for T in ${TL//,/ }; do gen sweep $D $L "$N" "$d" $T $M >> "$d/gen.log" 2>&1; F+=("${D}_${L}_sweep_m${M}_T${T}_tb.sp"); done
  runall "$d" "${F[@]}"; anall "$d" check "${F[@]}"
  for f in "${F[@]}"; do st "SWEEP $D $L m$M $(tail -1 "$d/${f%.sp}.res")"; done ;;
confirm)
  L=$1; D=$2; M=$3; T=$4; d=$(dirof $L $D)/fmax; mkdir -p "$d"; N=$(netof $L $D)
  gen confirm $D $L "$N" "$d" $T $M >> "$d/gen.log" 2>&1
  F=($(cd "$d" && ls ${D}_${L}_confirm_m${M}_T${T}_c?_tb.sp)); runall "$d" "${F[@]}"; anall "$d" check "${F[@]}"
  for f in "${F[@]}"; do st "CONFIRM $D $L m$M T=$T $(tail -1 "$d/${f%.sp}.res")"; done ;;
power)
  L=$1; D=$2; M=$3; T=$4; d=$(dirof $L $D)/power; mkdir -p "$d"; N=$(netof $L $D); F=()
  for c in P1 P2; do gen power $D $L "$N" "$d" $T $M $c >> "$d/gen.log" 2>&1; F+=("${D}_${L}_power_${c}_m${M}_T${T}_tb.sp"); done
  runall "$d" "${F[@]}"; anall "$d" power "${F[@]}"
  for f in "${F[@]}"; do st "POWER $D $L m$M T=$T $(basename $f _tb.sp): $(grep -h '^POWER' "$d/${f%.sp}.res") | $(tail -1 "$d/${f%.sp}.res")"; done ;;
gate)
  for L in pre post; do
    d=$(dirof $L gate); mkdir -p "$d"; N="$RUN/verify/carry_gate_sim_pex.spice"; [ $L = pre ] && N=-
    python3 -B "$G/gen_gate_tb.py" $L "$N" "$d" > "$d/gen.log" 2>&1
    (cd "$d" && ngspice -b carry_gate_${L}_tb.sp 2>&1 | tr "\r" "\n" | grep -v "Reference value" > carry_gate_${L}_tb.log)
    st "GATE $L: $(grep -h -i -E '^(tp_|p_gate)' "$d/carry_gate_${L}_tb.log" | tr -s ' ' | tr '\n' ';') values: $(grep -h -i '^v_' "$d/carry_gate_${L}_tb.log" | awk '{printf "%s ", ($3>0.9)?1:0}') expect: $(cat "$d/carry_gate_${L}_expect.txt")"
  done ;;
*) echo "usage: see header"; exit 2 ;;
esac

#!/bin/bash
# one job (rev3b): fine fmax sweeps -> pick the smallest period that passes with every longer period also passing ->
# 512-vector confirm (bump +10 ps until it passes) -> power P1/P2 at each design's own fmax and at the common (slowest) period.
# Stop switch: file 05_magic/step5h_simd8/STOP_SIMS ends this job within 10 s.
S="/mnt/c/Sem 3/vlsi_pro/05_magic/step5h_simd8"; R="$S/scripts/run_sims_5h.sh"; ST="$S/sims_status.log"
export RUNDIR=run2 NP=12 OMP_NUM_THREADS=1
rm -f "$S/STOP_SIMS"; ME=$$
( while sleep 10; do kill -0 $ME 2>/dev/null || exit 0
    if [ -f "$S/STOP_SIMS" ]; then echo "STOP_SIMS seen $(date +%T)" >> "$ST"; kill $ME; pkill -f run_sims_5h.sh; pkill -f "xargs -P"; pkill -f "ngspice -b"; exit 0; fi
  done ) &
dirof() { if [ "$1" = pre ]; then echo "/mnt/c/Sem 3/vlsi_pro/04_spice/simd8/sim/$2/fmax"; else echo "$S/run2/sim/$2/fmax"; fi; }
# smallest T with failures=0 such that every swept T above it also has failures=0
pick() { local d; d=$(dirof $1 $2)
  for f in "$d"/${2}_${1}_sweep_m${3}_T*_tb.res; do t=${f##*_T}; t=${t%_tb.res}; n=$(grep -o 'failures=[0-9]*' "$f" | tail -1 | cut -d= -f2); echo "$t ${n:-999}"; done |
  sort -n | awk '{T[NR]=$1; F[NR]=$2} END{best=""; for(i=NR;i>=1;i--){ if(F[i]==0) best=T[i]; else break } print best}'; }
echo "=== rev3b fine sweeps $(date) ===" >> "$ST"
bash "$R" sweep post base8 0 $(seq -s, 1520 20 1900)
bash "$R" sweep post simd8 0 $(seq -s, 1410 10 1490)
bash "$R" sweep post simd8 1 $(seq -s, 910 10 990)
bash "$R" sweep pre base8 0 $(seq -s, 1110 10 1190)
bash "$R" sweep pre simd8 0 $(seq -s, 1010 10 1090)
bash "$R" sweep pre simd8 1 $(seq -s, 300 50 650)
declare -A TF
for L in post pre; do for DM in "base8 0" "simd8 0" "simd8 1"; do set -- $DM
  T=$(pick $L $1 $2); [ -z "$T" ] && { echo "FMAXPICK $L $1 m$2: none passes" >> "$ST"; continue; }
  for k in 1 2 3 4 5 6; do
    bash "$R" confirm $L $1 $2 $T
    d=$(dirof $L $1); bad=$(grep -h -o 'failures=[0-9]*' "$d"/${1}_${L}_confirm_m${2}_T${T}_c?_tb.res | grep -v 'failures=0' | wc -l)
    [ "$bad" = 0 ] && break; T=$((T + 10)); done
  echo "FMAX $L $1 m$2 T=$T ps f=$(awk "BEGIN{printf \"%.4f\", 1000/$T}") GHz (confirm 512 vectors, bumps $((k-1)))" | tee -a "$ST"
  TF[$L,$1,$2]=$T
done; done
for L in post pre; do
  TC=0; for DM in "base8 0" "simd8 0" "simd8 1"; do set -- $DM; t=${TF[$L,$1,$2]:-0}; [ $t -gt $TC ] && TC=$t; done
  echo "COMMON $L T=$TC ps" | tee -a "$ST"
  for DM in "base8 0" "simd8 0" "simd8 1"; do set -- $DM
    bash "$R" power $L $1 $2 ${TF[$L,$1,$2]} own
    [ "$TC" != "${TF[$L,$1,$2]}" ] && bash "$R" power $L $1 $2 $TC common
  done
done
echo "JOB DONE $(date)"

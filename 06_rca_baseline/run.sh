#!/bin/bash
# run.sh <netlist> : runs ngspice-41 (conda build, see _sim_tool) in batch mode, log to logs/
NG=$HOME/ngs/run.sh
d=$(dirname "$1"); b=$(basename "$1" .sp)
cd "$d" && mkdir -p logs && $NG -b "$b.sp" > "logs/$b.log" 2>&1; echo "DONE $b rc=$?" >> logs/_done.txt

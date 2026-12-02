#!/bin/bash
# Step 5B / E0 runner, v2 (run 1 stopped: no Tcl clock command in Magic) (Bhargav Sai N, 2025102032). Run in WSL:
#   bash "/mnt/c/Sem 3/vlsi_pro/05_magic/e0/e0_run_v2.sh"
# Writes only inside 05_magic/e0/run2/ (run-1 logs in e0/ are kept unchanged). Reads the two root tech/model files in place.
set -u
cd "$(dirname "$0")" || exit 1
mkdir -p run2 && cd run2 || exit 1
ROOT=../../..
{
  echo "=== E0 environment $(date) ==="
  echo "pwd: $(pwd)"
  head -2 /etc/os-release
  echo "magic: $(magic --version 2>&1)"
  echo "ngspice: $(ngspice -v 2>&1 | grep -m1 ngspice)"
  echo "--- md5 BEFORE ---"
  md5sum "$ROOT/given_by_prof/TSMC_180nm.txt" "$ROOT/given_by_prof/SCN6M_DEEP.09.tech27"
} > e0_env.log 2>&1
magic -dnull -noconsole -T "$ROOT/given_by_prof/SCN6M_DEEP.09.tech27" ../e0_check_v2.tcl < /dev/null > e0_magic_console.log 2>&1
echo "magic exit code: $?" >> e0_env.log
{
  echo "--- md5 AFTER ---"
  md5sum "$ROOT/given_by_prof/TSMC_180nm.txt" "$ROOT/given_by_prof/SCN6M_DEEP.09.tech27"
  echo "--- files in 05_magic/e0/run2 ---"
  ls -la
} >> e0_env.log 2>&1
echo "E0 v2 done. Logs in 05_magic/e0/run2: e0_env.log, e0_magic_console.log, e0_check.log"

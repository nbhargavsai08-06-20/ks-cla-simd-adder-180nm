#!/bin/bash
# Undervolting phase 2 launcher (Bhargav Sai N, 2025102032). Stop: create undervolt_p2/STOP_UV
cd "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4" && NP=12 OMP_NUM_THREADS=1 python3 -B scripts/uv_job2.py "$@"

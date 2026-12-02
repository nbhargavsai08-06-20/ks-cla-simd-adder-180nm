#!/bin/bash
# Re-run only the 1.8 V gear-solver check of undervolt phase 2 (Bhargav Sai N, 2025102032)
cd "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4" && UV_CHECK_ONLY=1 NP=6 OMP_NUM_THREADS=1 python3 -B scripts/uv_job2.py

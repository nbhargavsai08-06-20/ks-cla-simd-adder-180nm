@echo off
rem Step 5H (Bhargav Sai N, 2025102032): runs scripts\job.sh inside WSL Ubuntu and logs to job_console.log
wsl bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5h_simd8/scripts/job.sh" > "%~dp0job_console.log" 2>&1
echo done > "%~dp0JOB_FINISHED.txt"

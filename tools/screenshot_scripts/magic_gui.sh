#!/bin/bash
# GUI screenshots of Magic layouts (Bhargav Sai N, 2025102032). Usage: magic_gui.sh <dir> <cell> <outpng-win-path> [W H]
R="/mnt/c/Sem 3/vlsi_pro"; AG="$R/tools/screenshot_scripts"; CAP='C:\Sem 3\vlsi_pro\tools\screenshot_scripts\cap.ps1'
D="$1"; C="$2"; OUT="$3"; W=${4:-1600}; H=${5:-1000}
cd "$R/$D" || exit 1
T=$(python3 -c "import os;print(os.path.relpath('$R/given_by_prof/SCN6M_DEEP.09.tech27'))")
F=/tmp/mf_$$; rm -f $F; mkfifo $F
CELL=$C magic -d XR -noconsole -T "$T" "$AG/view_magic.tcl" < $F > /tmp/mag_$C.log 2>&1 &
MP=$!; exec 3>$F
sleep 7
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$CAP" -title "(Ubuntu)" -out "$OUT.tmp.png" -w $W -h $H -x 20 -y 20 > /dev/null
echo "view" >&3; sleep 3
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$CAP" -title "(Ubuntu)" -out "$OUT" | tr -d '\r'
rm -f "$(wslpath "$OUT.tmp.png")" 2>/dev/null
echo "quit -noprompt" >&3; exec 3>&-; sleep 2; kill $MP 2>/dev/null; rm -f $F

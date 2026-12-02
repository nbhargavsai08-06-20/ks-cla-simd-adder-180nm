# Option C (Step 5G routing recovery): build the pm12c variant of an accepted AOI21/OAI21 cell, DRC, extract
# (Bhargav Sai N, 2025102032). Run ONLY through run_gate_pm12c.sh. Working directory = <cell>/<run>_pm12c/magic/,
# which holds a COPY of the accepted <cell>.mag (md5 checked by the runner). The accepted file is never opened here.
# Edit (identical for both cells): a and c poly contacts 4x4 -> stacked poly-m1-m2 contacts (pm12c) 5x5
#   a: erase pc (18,35,22,39), paint pm12c (18,35,23,40)
#   c: erase pc (27,35,31,39), paint pm12c (27,35,32,40)
# The existing metal1 pads (18,34,23,40) and (27,34,32,40) already cover both new contacts. Nothing else changes.
set cell $::env(CELL)
set lf [open ${cell}_magic.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; return "" }
    L "OK   | $cmd | $r"; return $r
}
proc DRC_LOG {c fname} {
    select top cell
    set bb [box values]
    drc check
    drc catchup
    set n [drc list count total]
    L "DRC  | $c | box = $bb | errors = $n"
    set f [open $fname w]
    puts $f "DRC log, cell $c (Bhargav Sai N, 2025102032). tech [tech name]"
    puts $f "box checked (lambda) = $bb"
    puts $f "drc list count total = $n"
    if {[catch {drc listall why} w]} { puts $f "drc listall why failed: $w" } else {
        foreach {why boxes} $w { puts $f "RULE | $why | [llength $boxes] box(es) | $boxes" }
    }
    close $f
    return $n
}
L "=== Option C pm12c variant of $cell ==="
T {version}
T {tech name}
T {tech filename}
T {tech lambda}
T {drc style}
T {extract style}
T {drc on}

L "--- DRC self-test 1: 1-lambda poly line must be flagged ---"
T "load ${cell}_drc_selftest"
box values 0 0 1 10
paint poly
set n1 [DRC_LOG ${cell}_drc_selftest ${cell}_drc_selftest.log]
if {$n1 ne "" && $n1 >= 1} { L "SELFTEST1 | PASS | $n1 error(s)" } else { L "SELFTEST1 | FAIL | got '$n1'" }
L "--- DRC self-test 2: two pm12c 3 lambda apart must be flagged (metal2 spacing 4, Mosis #9.2) ---"
T "load ${cell}_drc_selftest2"
box values 0 0 5 5
paint pm12c
box values 8 0 13 5
paint pm12c
set n2 [DRC_LOG ${cell}_drc_selftest2 ${cell}_drc_selftest2.log]
if {$n2 ne "" && $n2 >= 1} { L "SELFTEST2 | PASS | $n2 error(s)" } else { L "SELFTEST2 | FAIL | got '$n2'" }

L "--- load the copy of the accepted $cell and DRC it before the edit ---"
T "load $cell"
set n0 [DRC_LOG $cell ${cell}_drc_before_edit.log]
L "BEFORE | accepted copy DRC errors = $n0 (must be 0)"
foreach {pin ob nb} {a {18 35 22 39} {18 35 23 40} c {27 35 31 39} {27 35 32 40}} {
    box values {*}$ob
    T {erase pc}
    box values {*}$nb
    T {paint pm12c}
    L "EDIT | pin $pin | erased pc [join $ob ,] | painted pm12c [join $nb ,]"
}
T "save $cell"
select top cell
L "BBOX | $cell | [box values]"
set ncell [DRC_LOG $cell ${cell}_drc.log]
L "--- extraction ---"
T {extract warn all}
T {extract all}
T {ext2spice lvs}
T "ext2spice -o ${cell}_lvs.spice"
T {ext2spice cthresh 0}
T {ext2spice format ngspice}
T {ext2spice scale off}
T "ext2spice -o ${cell}_pex.spice"
T "cif write $cell"
T "gds write $cell"
L "=== end: $cell variant DRC errors = $ncell ==="
close $lf
quit -noprompt

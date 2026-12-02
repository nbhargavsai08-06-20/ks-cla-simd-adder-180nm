# Step 5E gate cells: draw the approved plan table, DRC, extract   (Bhargav Sai N, 2025102032)
# Run ONLY through run_gate_5e.sh (batch, no GUI). Working directory = 05_magic/cells/<cell>/<run>/magic/.
# The runner loads the original tech file in place: magic -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27
# Same steps as the accepted INV flow (inv/scripts/inv_draw_verify.tcl); the table comes from gate_table.tcl,
# which write_tcl_table.py generates from the approved plan script.
# CELL     = aoi21 | oai21
# GATE_MODE = draw : paint RECTS in order, add the ports in LABELS order, save <cell>.mag
#             hand : load the hand-drawn <cell>.mag copied here by the runner; nothing painted or saved
set cell $::env(CELL)
set mode draw
if {[info exists ::env(GATE_MODE)]} { set mode $::env(GATE_MODE) }
source gate_table.tcl
set lf [open ${cell}_magic.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; return "" }
    L "OK   | $cmd | $r"; return $r
}
L "=== Step 5E $cell, mode = $mode ==="
T {version}
T {tech name}
T {tech filename}
T {tech version}
T {tech lambda}
T {cif ostyle}
T {extract style}
T {drc style}
T {drc on}

proc DRC_LOG {c fname} {
    select top cell
    set bb [box values]
    L "DRC  | $c | box checked = $bb"
    drc check
    drc catchup
    set n [drc list count total]
    L "DRC  | $c | errors = $n"
    set f [open $fname w]
    puts $f "DRC log, cell $c (Bhargav Sai N, 2025102032). tech [tech name]"
    puts $f "box checked (lambda) = $bb"
    puts $f "drc list count total = $n"
    if {[catch {drc listall why} w]} { puts $f "drc listall why failed: $w" } else {
        if {[llength $w] == 0} { puts $f "drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)" }
        foreach {why boxes} $w { puts $f "RULE | $why | [llength $boxes] box(es) | $boxes" }
    }
    close $f
    return $n
}

L "--- DRC self-test: a 1-lambda-wide poly line must be flagged (Poly width < 2, L12911) ---"
T "load ${cell}_drc_selftest"
box values 0 0 1 10
paint poly
set nst [DRC_LOG ${cell}_drc_selftest ${cell}_drc_selftest.log]
if {$nst ne "" && $nst >= 1} { L "SELFTEST | PASS | DRC engine flagged $nst error(s) on the deliberate violation" } else { L "SELFTEST | FAIL | expected >= 1 error, got '$nst'" }

if {$mode eq "draw"} {
    L "--- draw $cell from the approved plan table ---"
    T "load $cell"
    foreach r $RECTS {
        lassign $r n layer x1 y1 x2 y2 purpose
        box values $x1 $y1 $x2 $y2
        if {[catch {paint $layer} e]} { L "ERR  | PAINT #$n $layer $x1 $y1 $x2 $y2 | $e" } else {
            L "PAINT| #$n | $layer | $x1 $y1 $x2 $y2 | $purpose" }
    }
    foreach l $LABELS {
        lassign $l p name x1 y1 x2 y2
        box values $x1 $y1 $x2 $y2
        T "label $name center m1"
        T "port make"
        L "PORT | expected index $p | $name | $x1 $y1 $x2 $y2"
    }
    T "save $cell"
} else {
    L "--- hand mode: load the hand-drawn $cell.mag (no painting, no save) ---"
    T "load $cell"
}
select top cell
L "BBOX | $cell | [box values]"
L "--- DRC on $cell ---"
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
L "=== end: $cell DRC errors = $ncell ==="
close $lf
quit -noprompt

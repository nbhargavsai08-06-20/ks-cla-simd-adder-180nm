# Step 5C INV: draw (approved rev-1 table), DRC, extract   (Bhargav Sai N, 2025102032)
# Run ONLY through run_inv_5c.sh (batch, no GUI). Working directory = 05_magic/cells/inv/<run>/magic/.
# The runner loads the original tech file in place: magic -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27
# This script never reads, writes or copies the tech file itself.
#
# INV_MODE=draw : paint the approved rev-1 rectangle table (plan/inv_plan_rev1.md) in its exact
#                 paint order 1..19, add the four labels/ports in the order in, out, vdd, gnd, save inv.mag
# INV_MODE=hand : load Bhargav's own hand-drawn inv.mag (the runner put a copy in this folder);
#                 nothing is painted and nothing is saved
# Coordinates are in lambda (box values, as in E0 run 2).

set mode draw
if {[info exists ::env(INV_MODE)]} { set mode $::env(INV_MODE) }
set lf [open inv_magic.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; return "" }
    L "OK   | $cmd | $r"; return $r
}

L "=== Step 5C INV, mode = $mode ==="
L "--- 1. technology as loaded by -T ---"
T {version}
T {tech name}
T {tech version}
T {tech filename}
T {tech lambda}
T {cif ostyle}
T {extract style}
T {drc style}
T {drc on}

# ---- DRC log helper: whole cell, background check forced to finish ----
proc DRC_LOG {cell fname} {
    select top cell
    L "DRC  | $cell | box checked = [box values]"
    drc check
    drc catchup
    set n [drc list count total]
    L "DRC  | $cell | errors = $n"
    set f [open $fname w]
    puts $f "DRC log, cell $cell (Bhargav Sai N, 2025102032). Magic [version], tech [tech name], DRC style [drc style]"
    puts $f "box checked (lambda) = [box values]"
    puts $f "drc list count total = $n"
    if {[catch {drc listall why} w]} {
        puts $f "drc listall why failed: $w"; L "DRC  | $cell | listall: $w"
    } else {
        if {[llength $w] == 0} { puts $f "drc listall why: (empty, no rule violated)" }
        foreach {why boxes} $w {
            puts $f "RULE | $why | [llength $boxes] box(es) | $boxes"
            L "DRC  | $cell | $why | [llength $boxes] box(es) | $boxes"
        }
    }
    close $f
    return $n
}

# ---- 2. DRC self-test: proves the batch DRC engine reports errors (throwaway cell, NOT saved) ----
L "--- 2. DRC self-test: a 1-lambda-wide poly line must be flagged (Poly width < 2, L12911) ---"
T {load inv_drc_selftest}
box values 0 0 1 10
paint poly
set nst [DRC_LOG inv_drc_selftest inv_drc_selftest.log]
if {$nst ne "" && $nst >= 1} { L "SELFTEST | PASS | DRC engine flagged $nst error(s) on the deliberate violation" } else { L "SELFTEST | FAIL | expected >= 1 error, got '$nst'" }

# ---- 3. the INV ----
# Rev-1 rectangle table, paint order 1..19: {# layer x1 y1 x2 y2 purpose}
set RECTS {
    {1  pwell  0  0 24 37 "p-well"}
    {2  nwell  0 37 24 94 "n-well"}
    {3  ndiff  6 11 18 21 "nMOS diffusion (continuous)"}
    {4  pdiff  6 43 18 63 "pMOS diffusion (continuous)"}
    {5  ndc    6 11 10 21 "nMOS source contact"}
    {6  ndc   14 11 18 21 "nMOS drain contact"}
    {7  pdc    6 43 10 63 "pMOS source contact"}
    {8  pdc   14 43 18 63 "pMOS drain contact"}
    {9  psc    6  3 10  7 "p-substrate tie"}
    {10 nsc    6 87 10 91 "n-well tie"}
    {11 poly  11  8 13 66 "gate"}
    {12 poly   6 34 13 40 "input poly pad"}
    {13 pc     7 35 11 39 "input poly contact"}
    {14 m1     0  0 24  8 "GND rail"}
    {15 m1     0 86 24 94 "VDD rail"}
    {16 m1     6  8 10 11 "nMOS source to GND"}
    {17 m1     6 63 10 86 "pMOS source to VDD"}
    {18 m1    14 21 18 43 "output strap"}
    {19 m1     4 34 11 40 "input metal1 pad"}
}
# Labels/ports in cells_4f.sp pin order: {port name x1 y1 x2 y2}
set LABELS {
    {1 in   4 34 11 40}
    {2 out 14 28 18 32}
    {3 vdd  0 86 24 94}
    {4 gnd  0  0 24  8}
}

if {$mode eq "draw"} {
    L "--- 3. draw inv from the rev-1 table ---"
    T {load inv}
    foreach r $RECTS {
        lassign $r n layer x1 y1 x2 y2 purpose
        box values $x1 $y1 $x2 $y2
        if {[catch {paint $layer} e]} {
            L "ERR  | PAINT #$n $layer $x1 $y1 $x2 $y2 | $e"
        } else {
            L "PAINT| #$n | $layer | $x1 $y1 $x2 $y2 | $purpose | box now [box values]"
        }
    }
    foreach l $LABELS {
        lassign $l p name x1 y1 x2 y2
        box values $x1 $y1 $x2 $y2
        T "label $name center m1"
        T "port make"
        L "PORT | expected index $p | $name | $x1 $y1 $x2 $y2"
    }
    T {save inv}
} else {
    L "--- 3. hand mode: load the hand-drawn inv.mag (no painting, no save) ---"
    T {load inv}
}

select top cell
L "BBOX | inv | [box values]"

L "--- 4. DRC on inv ---"
set ninv [DRC_LOG inv inv_drc.log]

L "--- 5. extraction ---"
T {extract warn all}
T {extract all}
T {ext2spice lvs}
T {ext2spice -o inv_lvs.spice}
T {ext2spice cthresh 0}
T {ext2spice format ngspice}
T {ext2spice scale off}
T {ext2spice -o inv_pex.spice}

L "--- 6. mask output (for the cut check) ---"
T {cif write inv}
T {gds write inv}

L "=== end: inv DRC errors = $ninv ==="
close $lf
quit -noprompt

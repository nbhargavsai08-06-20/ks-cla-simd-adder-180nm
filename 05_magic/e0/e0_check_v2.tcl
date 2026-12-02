# Step 5B / E0 technology check  (Bhargav Sai N, 2025102032)
# v2: same as e0_check.tcl but without the Tcl clock command (not available in
# WSL Magic 8.3.105; run 1 stopped at its first line). Run only through e0_run_v2.sh,
# which runs it inside 05_magic/e0/run2/. Writes ONLY into 05_magic/e0/run2/.
# Reads ../../../given_by_prof/SCN6M_DEEP.09.tech27 in place. Never writes, copies or renames it.
#
# Test structures (throwaway, NOT the project INV that Bhargav will draw):
#   e0_box      : one 2x2 lambda poly square (scale check)
#   e0_inv_A    : minimum inverter, Wn = Wp = 4 lambda, L = 2 lambda, NO well/substrate ties
#   e0_inv_B    : same + n-well tie (nsc->vdd) + p-substrate tie (psc->gnd), no pwell
#   e0_inv_C    : same as B + pwell drawn under the nMOS and the p-tie
# Coordinates are in lambda.

set root ../../..
set techfile $root/given_by_prof/SCN6M_DEEP.09.tech27
set lf [open e0_check.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; return "" }
    L "OK   | $cmd | $r"; return $r
}

L "=== E0 start (v2) ==="
L "--- 1. versions and technology as loaded by -T ---"
T {version}
T {tech name}
T {tech version}
T {tech filename}
T {tech lambda}

# If -T did not load the project tech file, try tech load in place (logged).
set tn ""
catch {set tn [tech name]}
set tf ""
catch {set tf [tech filename]}
if {$tn ne "scmos" || ![string match "*SCN6M_DEEP.09*" $tf]} {
    L "NOTE | -T did not give scmos/SCN6M_DEEP.09 (name='$tn', file='$tf'); trying tech load"
    if {[catch {tech load $techfile} r]} {
        L "ERR  | tech load $techfile | $r"
        if {[catch {tech load $root/SCN6M_DEEP.09} r2]} {
            L "ERR  | tech load $root/SCN6M_DEEP.09 | $r2"
        } else { L "OK   | tech load $root/SCN6M_DEEP.09" }
    } else { L "OK   | tech load $techfile" }
    T {tech name}
    T {tech filename}
    T {tech lambda}
}

T {cif ostyle}
T {cif istyle}
T {extract style}
T {drc style}
T {snap lambda}
T {units lambda}
T {scalegrid}

proc P {layer x1 y1 x2 y2} {
    box values $x1 $y1 $x2 $y2
    paint $layer
}
proc LBL {name layer x1 y1 x2 y2} {
    box values $x1 $y1 $x2 $y2
    T "label $name center $layer"
    T "port make"
}
proc DRC_LOG {cell} {
    select top cell
    drc check
    drc catchup
    set n [drc list count total]
    L "DRC  | $cell | errors = $n"
    if {[catch {drc listall why} w]} { L "DRC  | $cell | listall: $w" } else {
        foreach {why boxes} $w { L "DRC  | $cell | $why | [llength $boxes] box(es) | $boxes" }
    }
}
proc EXTRACT {cell} {
    T "extract all"
    T "ext2spice lvs"
    T "ext2spice -o ${cell}_lvs.spice"
    T "ext2spice cthresh 0"
    T "ext2spice format ngspice"
    T "ext2spice scale off"
    T "ext2spice -o ${cell}_pex.spice"
}

L "--- 2. scale check: 2x2 lambda poly square ---"
T {load e0_box}
P poly 0 0 2 2
T {box values}
T {units microns}
T {box values}
T {units lambda}
T {save e0_box}
T {cif write e0_box}
T {gds write e0_box}

# ---- minimum inverter body (shared by A, B, C) ----
proc INV_BODY {} {
    # nMOS: ndiff 12 x 4, gate poly x 5..7 (L = 2), ndc at both ends
    P ndiff 0 0 12 4
    P ndc   0 0 4 4
    P ndc   8 0 12 4
    # pMOS: pdiff 12 x 4 at y 16..20 (12 lambda from ndiff), pdc at both ends
    P pdiff 0 16 12 20
    P pdc   0 16 4 20
    P pdc   8 16 12 20
    # n-well around pMOS (6 lambda overlap, 6 lambda from ndiff)
    P nwell -6 10 18 26
    # common gate poly, 3 lambda end-caps, poly contact for input
    P poly  5 -3 7 23
    P pc    1 8 5 12
    # metal1: rails, straps, output
    P m1 -10 -12 18 -8
    P m1   0  -8  4  0
    P m1 -10  28 18 32
    P m1   0  20  4 28
    P m1   8   4 12 16
    LBL in   m1 1 8 5 12
    LBL out  m1 8 8 12 12
    LBL gnd  m1 -10 -12 18 -8
    LBL vdd  m1 -10 28 18 32
}
proc TIES {} {
    # widen n-well to hold the n-well tie (3 lambda overlap of N-ohmic)
    P nwell -11 10 18 26
    P nsc  -8 16 -4 20
    P m1   -8 20 -4 28
    P psc  -8  0 -4  4
    P m1   -8 -8 -4  0
}

foreach v {A B C} {
    set cell e0_inv_$v
    L "--- 3$v. $cell ---"
    T "load $cell"
    INV_BODY
    if {$v ne "A"} { TIES }
    if {$v eq "C"} { P pwell -11 -6 18 10 }
    select top cell
    T {box values}
    T "save $cell"
    if {[catch {DRC_LOG $cell} r]} { L "ERR  | DRC_LOG $cell | $r" }
    if {[catch {EXTRACT $cell} r]} { L "ERR  | EXTRACT $cell | $r" }
}

L "=== E0 end (v2) ==="
close $lf
quit -noprompt

# Step 5F-T TSPC11: draw the approved plan, DRC, extract   (Bhargav Sai N, 2025102032). NEW file.
# Run ONLY through run_tspc_5ft.sh (batch, no GUI). Working directory = 05_magic/cells/tspc11/<run>/magic/.
# The runner loads the original tech file in place (magic -T ../../../../../given_by_prof/SCN6M_DEEP.09.tech27) and puts an
# md5-checked copy of the accepted INV (inv.mag) in this folder. inv is only READ here; it is never saved.
# Same DRC / extraction steps as the accepted INV, NAND2, NOR2, AOI21 and OAI21 runs.
#   1. DRC self-test (deliberate 1-lambda poly)            -> tspc_drc_selftest.log
#   2. tspc9: paint the approved table, ports, save, DRC, extract (lvs + pex netlists), CIF
#   3. tspc11 (hierarchical parent): tspc9 at x 0, inv at x 66, joiner #120, ports, save, DRC
#   4. tspc11_flat = flatten of tspc11 (labels dropped, the six ports re-made exactly as in the plan),
#      save, DRC, extract (lvs + pex netlists), CIF; GDS of tspc11 (hierarchical)
source tspc_tables.tcl
set ::lasterr 0
set lf [open tspc_magic.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; set ::lasterr 1; return "" }
    set ::lasterr 0; L "OK   | $cmd | $r"; return $r
}
L "=== Step 5F-T TSPC11, draw from the approved plan ==="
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
proc PORTS {labels} {
    foreach l $labels {
        lassign $l p name x1 y1 x2 y2
        box values $x1 $y1 $x2 $y2
        T "label $name center m1"
        T "port make"
        L "PORT | expected index $p | $name | $x1 $y1 $x2 $y2"
    }
}
proc EXTRACT {c} {
    T {extract warn all}
    T {extract all}
    T {ext2spice lvs}
    T "ext2spice -o ${c}_lvs.spice"
    T {ext2spice cthresh 0}
    T {ext2spice format ngspice}
    T {ext2spice scale off}
    T "ext2spice -o ${c}_pex.spice"
}

L "--- 1. DRC self-test: a 1-lambda-wide poly line must be flagged (Poly width < 2, L12911) ---"
T "load tspc_drc_selftest"
box values 0 0 1 10
paint poly
set nst [DRC_LOG tspc_drc_selftest tspc_drc_selftest.log]
if {$nst ne "" && $nst >= 1} { L "SELFTEST | PASS | DRC engine flagged $nst error(s) on the deliberate violation" } else { L "SELFTEST | FAIL | expected >= 1 error, got '$nst'" }

L "--- 2. tspc9: draw from the approved table ---"
T "load tspc9"
foreach r $RECTS9 {
    lassign $r n layer x1 y1 x2 y2 purpose
    box values $x1 $y1 $x2 $y2
    if {[catch {paint $layer} e]} { L "ERR  | PAINT #$n $layer $x1 $y1 $x2 $y2 | $e" } else { L "PAINT| #$n | $layer | $x1 $y1 $x2 $y2 | $purpose" }
}
PORTS $LABELS9
T "save tspc9"
select top cell
L "BBOX | tspc9 | [box values]"
set n9 [DRC_LOG tspc9 tspc9_drc.log]
EXTRACT tspc9
T "cif write tspc9"

L "--- 3. tspc11 parent: instances + joiner + ports ---"
T "load tspc11"
foreach i $INST11 {
    lassign $i c x y
    box values $x $y $x $y
    T "getcell $c"
    L "INST | $c | lower-left placed at $x $y"
}
foreach r $PARENT11 {
    lassign $r n layer x1 y1 x2 y2 purpose
    box values $x1 $y1 $x2 $y2
    if {[catch {paint $layer} e]} { L "ERR  | PAINT #$n $layer $x1 $y1 $x2 $y2 | $e" } else { L "PAINT| #$n | $layer | $x1 $y1 $x2 $y2 | $purpose" }
}
PORTS $LABELS11
T "save tspc11"
select top cell
L "BBOX | tspc11 | [box values]"
set n11 [DRC_LOG tspc11 tspc11_drc.log]
T "gds write tspc11"

L "--- 4. tspc11_flat: flattened copy, ports re-made, DRC, extraction ---"
set fl [T "flatten -nolabels tspc11_flat"]
set nolab 1
if {$::lasterr} {
    L "NOTE | flatten -nolabels not accepted; using plain flatten and erasing the copied labels"
    T "flatten tspc11_flat"
    set nolab 0
}
T "load tspc11_flat"
if {!$nolab} { box values 0 0 $W11 $H11; T "erase labels" }
PORTS $LABELS11
T "save tspc11_flat"
select top cell
L "BBOX | tspc11_flat | [box values]"
set nf [DRC_LOG tspc11_flat tspc11_flat_drc.log]
EXTRACT tspc11_flat
T "cif write tspc11_flat"
L "=== end: DRC errors tspc9 = $n9, tspc11 = $n11, tspc11_flat = $nf ==="
close $lf
quit -noprompt

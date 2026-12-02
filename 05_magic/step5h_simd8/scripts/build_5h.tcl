# Step 5H: build, DRC and extract the Part II layouts (Bhargav Sai N, 2025102032)
# carry_gate -> cla4_blk -> simd8_top, base8_top. Same procedure as the accepted Step 5G build (build_cla4_rev1.tcl):
# DRC self-test, hierarchical + flattened DRC, 'extract all', flat netlists (ext2spice subcircuit off), flattened fallback.
# Run ONLY through run_step5h.sh. Working directory = 05_magic/step5h_simd8/<run>/magic/.
# Child cells are md5-checked COPIES in ../lib; the accepted cell files are never opened.
set lf [open build_5h.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; return "" }
    L "OK   | $cmd | [string range $r 0 300]"; return $r
}
proc DRC_LOG {c fname} {
    load $c
    select top cell
    set bb [box values]
    drc check
    drc catchup
    set n [drc list count total]
    set f [open $fname w]
    puts $f "DRC log, cell $c (Bhargav Sai N, 2025102032). tech [tech name]"
    puts $f "box checked (lambda) = $bb"
    puts $f "drc list count total = $n"
    if {[catch {drc listall why} w]} { puts $f "drc listall why failed: $w" } else {
        foreach {why boxes} $w { puts $f "RULE | $why | [llength $boxes] box(es) | [lrange $boxes 0 59]" }
    }
    close $f
    L "DRC  | $c | box $bb | errors $n"
    return $n
}
proc NETLISTS {tag} {
    T {ext2spice lvs}
    T {ext2spice hierarchy off}
    T {ext2spice subcircuit off}
    T {ext2spice subcircuit top on}
    T "ext2spice -o ${tag}_lvs.spice"
    T {ext2spice cthresh 0}
    T {ext2spice format ngspice}
    T {ext2spice scale off}
    T {ext2spice hierarchy off}
    T {ext2spice subcircuit off}
    T {ext2spice subcircuit top on}
    T "ext2spice -o ${tag}_pex.spice"
}
proc EXTRACT {c} {
    load $c
    T {extract warn all}
    T {extract all}
    if {[catch {feedback count} nfb]} { L "FEEDBACK | $c | count failed: $nfb" } else {
        L "FEEDBACK | $c | count $nfb"; catch {feedback clear}
    }
    NETLISTS $c
}
proc BUILD {c} {
    T "load $c"
    T "cellname list children $c"
    if {[catch {source ${c}_paint.tcl} e]} { L "ERR  | source ${c}_paint.tcl | $e" }
    L "PAINT | ${c}_paint.tcl sourced"
    T "save $c"
    select top cell
    L "BBOX | $c | [box values]"
}
L "=== Step 5H build ==="
T {version}
T {tech name}
T {tech filename}
T {tech lambda}
T {drc on}
T {addpath ../lib}
L "--- DRC self-test: 1-lambda poly line must be flagged ---"
load s5h_drc_selftest
box values 0 0 1 10
paint poly
set nst [DRC_LOG s5h_drc_selftest s5h_drc_selftest.log]
if {$nst ne "" && $nst >= 1} { L "SELFTEST | PASS | $nst error(s)" } else { L "SELFTEST | FAIL | got '$nst'" }
foreach c {carry_gate cla4_blk simd8_top base8_top} { BUILD $c }
foreach c {carry_gate cla4_blk simd8_top base8_top} { DRC_LOG $c ${c}_drc.log }
L "--- extraction ---"
foreach c {carry_gate simd8_top base8_top} { EXTRACT $c }
T {load simd8_top}
T {cif write simd8_top}
T {gds write simd8_top}
T {load base8_top}
T {gds write base8_top}
T {load carry_gate}
T {gds write carry_gate}
L "--- flattened copies: DRC again (n-well check, fallback netlists) ---"
foreach c {carry_gate simd8_top base8_top} {
    load $c
    select top cell
    T "flatten ${c}_flat"
    T "load ${c}_flat"
    T "save ${c}_flat"
    DRC_LOG ${c}_flat ${c}_flat_drc.log
    load ${c}_flat
    T {extract warn all}
    T {extract all}
    NETLISTS ${c}_flat
}
L "=== end ==="
close $lf
quit -noprompt

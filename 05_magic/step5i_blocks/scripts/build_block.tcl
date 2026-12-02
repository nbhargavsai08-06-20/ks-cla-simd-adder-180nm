# Step 5I: build, DRC and extract one CLA4 sub-block (Bhargav Sai N, 2025102032). Block name from env BLK.
# Working dir = 05_magic/step5i_blocks/<run>/magic/. Child cells = md5-checked copies in ../lib.
set blk $::env(BLK); set top ${blk}_top
set lf [open build_${blk}.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} { if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; return "" }; L "OK   | $cmd | [string range $r 0 200]"; return $r }
proc DRC_LOG {c fname} {
    load $c; select top cell; set bb [box values]; drc check; drc catchup; set n [drc list count total]
    set f [open $fname w]; puts $f "DRC log, cell $c (Bhargav Sai N, 2025102032). tech [tech name]"
    puts $f "box checked (lambda) = $bb"; puts $f "drc list count total = $n"
    if {![catch {drc listall why} w]} { foreach {why boxes} $w { puts $f "RULE | $why | [llength $boxes] box(es) | [lrange $boxes 0 39]" } }
    close $f; L "DRC  | $c | box $bb | errors $n"; return $n
}
L "=== Step 5I block $blk ==="
T {tech name}; T {drc on}; T {addpath ../lib}
T "load $top"
if {[catch {source ../gen/${blk}_paint.tcl} e]} { L "ERR  | source paint | $e" }
T "save $top"
select top cell; L "BBOX | $top | [box values]"
DRC_LOG $top ${top}_drc.log
load $top
T {extract warn all}; T {extract all}
if {![catch {feedback count} nfb]} { L "FEEDBACK | count $nfb" }
T {ext2spice lvs}; T {ext2spice hierarchy off}; T {ext2spice subcircuit off}; T {ext2spice subcircuit top on}
T "ext2spice -o ${top}_lvs.spice"
T {ext2spice cthresh 0}; T {ext2spice format ngspice}; T {ext2spice scale off}; T {ext2spice hierarchy off}
T {ext2spice subcircuit off}; T {ext2spice subcircuit top on}
T "ext2spice -o ${top}_pex.spice"
T "gds write $top"
L "=== end ==="
close $lf
quit -noprompt

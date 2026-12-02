# Step 5F-T case f: resistance extraction of the flattened TSPC11 (Bhargav Sai N, 2025102032).
# tspc_scripts_rev1/ (run 2). Run ONLY through run_tspc_5ft.sh. Working directory = 05_magic/cells/tspc11/<run>/magic_rc/,
# which holds a copy of ../magic/tspc11_flat.mag made by the runner (the files in ../magic are not touched).
# rev 1 change: in run1 'extresist all' printed "Couldn't find def corresponding to box" and wrote no resistor
# (0 R lines). This version sets the box and selection on the whole cell first, and then tries the extresist
# forms below one by one, stopping at the first one whose tspc11_flat.res.ext holds a resistor on clk.
# Every attempt and its resistor counts are written to tspc_rc_magic.log, so the report can say which one worked.
set ::lasterr 0
set lf [open tspc_rc_magic.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc T {cmd} {
    if {[catch {uplevel #0 $cmd} r]} { L "ERR  | $cmd | $r"; set ::lasterr 1; return "" }
    set ::lasterr 0; L "OK   | $cmd | $r"; return $r
}
proc rescount {} {
    # number of resistors in tspc11_flat.res.ext, and how many of them touch a clk node
    set n 0; set nc 0
    if {![file exists tspc11_flat.res.ext]} { return [list 0 0 missing] }
    set f [open tspc11_flat.res.ext r]
    while {[gets $f line] >= 0} {
        if {[string match "resist *" $line]} { incr n; if {[string match -nocase "*clk*" $line]} { incr nc } }
    }
    close $f
    return [list $n $nc [file size tspc11_flat.res.ext]]
}
L "=== Step 5F-T case f (rev 1): RC extraction of tspc11_flat ==="
T {version}
T {extract style}
T "load tspc11_flat"
T {select top cell}
T {box values 0 0 90 94}
T {extract warn all}
T {extract do resistance}
T {extract all}
T {ext2sim labels on}
T {ext2sim}
set found ""
foreach att {
    {extresist tolerance 10 ; extresist}
    {extresist tolerance 10 ; extresist all}
    {extresist tolerance 1000 ; extresist}
    {extresist tolerance 0.1 ; extresist}
    {extresist tolerance 10 ; extresist include clk}
} {
    if {[file exists tspc11_flat.res.ext]} { file delete tspc11_flat.res.ext }
    foreach c [split $att ";"] { T [string trim $c] }
    set rc [rescount]
    L "ATTEMPT | $att | resistors [lindex $rc 0], on clk [lindex $rc 1], res.ext size [lindex $rc 2]"
    if {[lindex $rc 1] > 0} { set found $att; break }
}
if {$found eq ""} {
    L "RESULT | no extresist form gave a clk resistor; tspc11_rc.spice is written without extresist data"
} else { L "RESULT | used: $found" }
T {ext2spice lvs}
T {ext2spice cthresh 0}
T {ext2spice rthresh 0}
T {ext2spice format ngspice}
T {ext2spice scale off}
if {$found ne ""} { T {ext2spice extresist on} } else { T {ext2spice extresist off} }
T "ext2spice -o tspc11_rc.spice"
L "=== end ==="
close $lf
quit -noprompt

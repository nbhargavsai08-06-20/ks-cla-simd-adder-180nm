# K9 (Option C): can a PARENT cell land metal2 on the variant cell's a/c pm12c? (Bhargav Sai N, 2025102032)
# Run ONLY through run_gate_pm12c.sh. Working directory = <cell>/<run>_pm12c/k9/. Child = ../magic/<cell>.mag (the variant).
# Every case: one instance of the child + parent metal2 only (no parent contacts). DRC hierarchical, then flattened.
#   CTRL : instance only                                   expect 0 / 0
#   E    : parent m2 exactly on both pm12c (5x5)            expect 0 / 0
#   EW   : E + 3-wide m2 wires leaving upward (route style) expect 0 / 0
#   W5   : 5-wide m2 strips over the pm12c, up to y110      expect 0 / 0
#   V3   : 3-wide m2 strips partly over the pm12c           expect 0 / 0 (tells whether partial landings are legal)
#   H    : 3-wide m2 strips leaving left (a) / right (c)    expect 0 / 0
#   NEG  : a's m2 widened to x26, 1 lambda from c's m2      expect >= 1 (metal2 spacing; self-test of the parent check)
set cell $::env(CELL)
set lf [open k9_${cell}.log w]
proc L {s} { puts $::lf $s; flush $::lf }
proc DRC_N {c} {
    load $c
    select top cell
    drc check
    drc catchup
    set n [drc list count total]
    set w ""
    if {[catch {drc listall why} ww]} { set w "listall failed" } else { foreach {why boxes} $ww { append w "$why ([llength $boxes]); " } }
    return [list $n $w]
}
addpath ../magic
set CASES {
    CTRL {}
    E    {{18 35 23 40} {27 35 32 40}}
    EW   {{18 35 23 40} {27 35 32 40} {19 40 22 80} {28 40 31 80}}
    W5   {{18 35 23 110} {27 35 32 110}}
    V3   {{19 35 22 80} {28 35 31 80}}
    H    {{-20 36 23 39} {27 36 60 39}}
    NEG  {{18 35 26 40} {27 35 32 40}}
}
L "=== K9 parent-metal2-on-pm12c test, child $cell (variant) ==="
L "tech [tech name], lambda [tech lambda]"
foreach {cs rects} $CASES {
    set top k9_${cs}
    load $top
    box values 0 0 0 0
    getcell $cell
    set ib [box values]
    lassign $ib dx dy
    foreach r $rects {
        lassign $r x1 y1 x2 y2
        box values [expr {$x1+$dx}] [expr {$y1+$dy}] [expr {$x2+$dx}] [expr {$y2+$dy}]
        paint m2
    }
    if {$cs eq "EW"} {
        box values [expr {19+$dx}] [expr {78+$dy}] [expr {22+$dx}] [expr {80+$dy}]; label na center m2
        box values [expr {28+$dx}] [expr {78+$dy}] [expr {31+$dx}] [expr {80+$dy}]; label nc center m2
    }
    save $top
    lassign [DRC_N $top] nh wh
    load $top
    select top cell
    flatten ${top}_flat
    save ${top}_flat
    lassign [DRC_N ${top}_flat] nf wf
    L "K9 | $cs | instance bbox $ib | hier $nh | flat $nf | hier why: $wh | flat why: $wf"
}
L "--- connectivity: hierarchical extraction of EW (parent nets na, nc must land on child ports a, c) ---"
load k9_EW
if {[catch {extract all; ext2spice lvs; ext2spice hierarchy on; ext2spice -o k9_EW.spice} e]} { L "EXTRACT | ERR | $e" } else { L "EXTRACT | OK | k9_EW.spice" }
close $lf
quit -noprompt

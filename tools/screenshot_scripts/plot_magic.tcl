# Render a layout with Magic's own plot pnm (Bhargav Sai N, 2025102032). env CELL, OUT, [EXPAND], [PW]
addpath ../lib
load $::env(CELL)
select top cell
if {![info exists ::env(EXPAND)] || $::env(EXPAND) ne "0"} { expand }
set bb [box values]
puts "BBOX $bb"
set pw 1600; if {[info exists ::env(PW)]} { set pw $::env(PW) }
catch {plot parameter pnmmaxwidth $pw}
if {[catch {plot pnm $::env(OUT) $pw *} e]} { puts "PLOTERR $e" } else { puts "PLOTOK" }
quit -noprompt

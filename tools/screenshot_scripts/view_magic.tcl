# open a cell for a screenshot (Bhargav Sai N, 2025102032). env CELL, optional env EXPAND=0
addpath ../lib
load $::env(CELL)
select top cell
if {![info exists ::env(EXPAND)] || $::env(EXPAND) ne "0"} { expand }
select clear
view

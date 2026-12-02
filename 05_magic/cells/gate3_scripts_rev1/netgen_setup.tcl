# Netgen setup for the Step 5E AOI21 / OAI21 LVS (Bhargav Sai N, 2025102032), same settings as the accepted INV LVS
# circuit1 = extracted <cell>_lvs.spice, circuit2 = <cell>_ref.spice (from cells_4f.sp).
# Source/drain are interchangeable; W and L are compared with a 0.1 % tolerance;
# AS/AD/PS/PD are not compared here (the reference has none; compare_gate.py checks them).
if {[catch {permute default} e]} { puts "setup: permute default: $e" }
foreach dev {nfet pfet} {
    foreach c {-circuit1 -circuit2} {
        if {[catch {permute "$c $dev" 1 3} e]} { puts "setup: permute $c $dev: $e" }
        if {[catch {property "$c $dev" tolerance {w 0.001} {l 0.001}} e]} { puts "setup: tolerance $c $dev: $e" }
        if {[catch {property "$c $dev" delete as ad ps pd} e]} { puts "setup: delete $c $dev: $e" }
    }
}

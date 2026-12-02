"""Approved Step 5C INV rev-1 rectangle table (plan/inv_plan_rev1.md), shared by the check scripts.
Bhargav Sai N, 2025102032. Coordinates in lambda: (#, layer, x1, y1, x2, y2, purpose), in paint order."""
RECTS = [
    (1, 'pwell', 0, 0, 24, 37, 'p-well'),
    (2, 'nwell', 0, 37, 24, 94, 'n-well'),
    (3, 'ndiff', 6, 11, 18, 21, 'nMOS diffusion (continuous)'),
    (4, 'pdiff', 6, 43, 18, 63, 'pMOS diffusion (continuous)'),
    (5, 'ndc', 6, 11, 10, 21, 'nMOS source contact'),
    (6, 'ndc', 14, 11, 18, 21, 'nMOS drain contact'),
    (7, 'pdc', 6, 43, 10, 63, 'pMOS source contact'),
    (8, 'pdc', 14, 43, 18, 63, 'pMOS drain contact'),
    (9, 'psc', 6, 3, 10, 7, 'p-substrate tie'),
    (10, 'nsc', 6, 87, 10, 91, 'n-well tie'),
    (11, 'poly', 11, 8, 13, 66, 'gate'),
    (12, 'poly', 6, 34, 13, 40, 'input poly pad'),
    (13, 'pc', 7, 35, 11, 39, 'input poly contact'),
    (14, 'm1', 0, 0, 24, 8, 'GND rail'),
    (15, 'm1', 0, 86, 24, 94, 'VDD rail'),
    (16, 'm1', 6, 8, 10, 11, 'nMOS source to GND'),
    (17, 'm1', 6, 63, 10, 86, 'pMOS source to VDD'),
    (18, 'm1', 14, 21, 18, 43, 'output strap'),
    (19, 'm1', 4, 34, 11, 40, 'input metal1 pad'),
]
# ports in cells_4f.sp order: (index, name, x1, y1, x2, y2), all on metal1
PORTS = [(1, 'in', 4, 34, 11, 40), (2, 'out', 14, 28, 18, 32), (3, 'vdd', 0, 86, 24, 94), (4, 'gnd', 0, 0, 24, 8)]
# contact cuts expected from cifoutput "squares 09 18 36" (plan/inv_plan_rev1_checks.txt), lambda
CUTS = {
    'CCA': sorted([(7, 12, 9, 14), (7, 18, 9, 20), (15, 12, 17, 14), (15, 18, 17, 20),
                   (7, 46, 9, 48), (7, 52, 9, 54), (7, 58, 9, 60),
                   (15, 46, 17, 48), (15, 52, 17, 54), (15, 58, 17, 60),
                   (7, 4, 9, 6), (7, 88, 9, 90)]),
    'CCP': [(8, 36, 10, 38)],
}
# hand calculations, plan rev 0 section 5 (unchanged in rev 1) [Derived]
HAND = {'nfet': dict(w=0.90e-6, l=0.18e-6, a=0.405e-12, p=2.70e-6),
        'pfet': dict(w=1.80e-6, l=0.18e-6, a=0.81e-12, p=4.50e-6)}

#!/usr/bin/env python3
"""Step 5D NAND2 layout PLAN (Bhargav Sai N, 2025102032). Nothing is drawn in Magic.
Run from this folder:  python3 -B make_nand2_plan.py
Writes nand2_plan_checks.txt, nand2_plan_dimensioned.png, nand2_stick.png (this folder only).
Uses ../../plan_tools (validated on the accepted INV, see plan_tools/validate_on_inv.txt).
Sizes from 04_spice/cla4/lib/cells_4f.sp (.subckt nand2 a b y vdd gnd): NMOS 2 in series W = 20,
A next to Y; PMOS 2 in parallel W = 20; L = 2 (lambda). Row template from Step 5C (H = 94)."""
import os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '../../plan_tools'))
import plan_report as pr

W, H = 32, 94
RECTS = [  # (#, layer, x1, y1, x2, y2, purpose) in Magic paint order
    (1,  'pwell', 0,  0, 32, 37, 'p-well'),
    (2,  'nwell', 0, 37, 32, 94, 'n-well'),
    (3,  'ndiff', 6, 11, 26, 31, 'nMOS diffusion, one rectangle (series stack gnd | B | n1 | A | y)'),
    (4,  'pdiff', 6, 43, 26, 63, 'pMOS diffusion, one rectangle (vdd | B | y | A | vdd)'),
    (5,  'ndc',   6, 11, 10, 31, 'nMOS source contact (gnd)'),
    (6,  'ndc',  22, 11, 26, 31, 'nMOS drain contact (y), next to gate A'),
    (7,  'pdc',   6, 43, 10, 63, 'pMOS source contact (vdd), B side'),
    (8,  'pdc',  14, 43, 18, 63, 'pMOS shared drain contact (y)'),
    (9,  'pdc',  22, 43, 26, 63, 'pMOS source contact (vdd), A side'),
    (10, 'psc',   6,  3, 10,  7, 'p-substrate tie'),
    (11, 'nsc',   6, 87, 10, 91, 'n-well tie'),
    (12, 'poly', 11,  8, 13, 66, 'gate B (outer: next to gnd)'),
    (13, 'poly', 19,  8, 21, 66, 'gate A (inner: next to y)'),
    (14, 'poly',  6, 34, 13, 40, 'B poly pad'),
    (15, 'pc',    7, 35, 11, 39, 'B poly contact'),
    (16, 'poly', 19, 34, 26, 40, 'A poly pad'),
    (17, 'pc',   21, 35, 25, 39, 'A poly contact'),
    (18, 'm1',    0,  0, 32,  8, 'GND rail'),
    (19, 'm1',    0, 86, 32, 94, 'VDD rail'),
    (20, 'm1',    6,  8, 10, 11, 'nMOS source to GND'),
    (21, 'm1',    6, 63, 10, 86, 'pMOS source (B side) to VDD'),
    (22, 'm1',   22, 63, 26, 86, 'pMOS source (A side) to VDD'),
    (23, 'm1',   14, 27, 18, 43, 'output: vertical from the pMOS drain'),
    (24, 'm1',   14, 27, 26, 31, 'output: over the nMOS to its drain contact #6'),
    (25, 'm1',    4, 34, 11, 40, 'B metal1 pin pad'),
    (26, 'm1',   21, 34, 28, 40, 'A metal1 pin pad'),
]
LABELS = [('a', 21, 34, 28, 40), ('b', 4, 34, 11, 40), ('y', 14, 34, 18, 38),
          ('vdd', 0, 86, 32, 94), ('gnd', 0, 0, 32, 8)]          # port order = cells_4f.sp
CELLS_SP = os.path.join(HERE, '../../../../04_spice/cla4/lib/cells_4f.sp')
DIMS = [('v', W + 3, 0, 94, 'H = 94'), ('v', W + 3, 11, 31, 'Wn = 20 (each, series)'),
        ('v', W + 3, 43, 63, 'Wp = 20 (each, parallel)'), ('v', -2, 0, 8, 'rail 8'), ('v', -2, 86, 94, 'rail 8'),
        ('v', -2, 34, 40, 'pins y 34-40'), ('v', -9, 31, 43, 'n-p gap 12'),
        ('h', -4, 0, 32, 'cell width W = 32'), ('h', 67, 11, 13, 'L 2'), ('h', 67, 19, 21, 'L 2'),
        ('h', 22, 13, 19, 'n1: 6'), ('h', 41, 11, 14, '3'), ('h', 41, 18, 21, '3')]

STICK = [('ndiff', [(6, 21), (26, 21)]), ('pdiff', [(6, 53), (26, 53)]),
         ('poly', [(12, 8), (12, 66)]), ('poly', [(20, 8), (20, 66)]), ('poly', [(12, 37), (9, 37)]), ('poly', [(20, 37), (23, 37)]),
         ('m1', [(0, 4), (32, 4)]), ('m1', [(0, 90), (32, 90)]), ('m1', [(8, 4), (8, 21)]),
         ('m1', [(8, 53), (8, 90)]), ('m1', [(24, 53), (24, 90)]), ('m1', [(16, 53), (16, 29), (24, 29), (24, 21)]),
         ('m1', [(5, 37), (9, 37)]), ('m1', [(23, 37), (27, 37)]),
         ('x', (8, 21)), ('x', (24, 21)), ('x', (8, 53)), ('x', (16, 53)), ('x', (24, 53)), ('x', (8, 5)), ('x', (8, 89)),
         ('x', (9, 37)), ('x', (23, 37)),
         ('label', (2, 37, 'b')), ('label', (30, 37, 'a')), ('label', (16, 40, 'y')), ('label', (36, 90, 'vdd')), ('label', (36, 4, 'gnd')),
         ('note', (12, 70, 'B')), ('note', (20, 70, 'A')), ('note', (16, 24, 'n1')), ('note', (4, 5, 'p-tie')), ('note', (4, 89, 'n-tie')),
         ('note', (16, 16, 'nMOS series W 20')), ('note', (16, 58, 'pMOS parallel W 20'))]

if __name__ == '__main__':
    A = pr.analyse('nand2', RECTS, LABELS, W, H, CELLS_SP, 'nand2')
    nf, ncut = pr.write_checks('nand2', A, RECTS, LABELS, W, H, os.path.join(HERE, 'nand2_plan_checks.txt'), CELLS_SP)
    pr.plan_fig('nand2', RECTS, LABELS, W, H, os.path.join(HERE, 'nand2_plan_dimensioned.png'), DIMS,
                'nMOS series: gnd | B | n1 | A | y      pMOS parallel: vdd | B | y | A | vdd')
    pr.stick_fig('nand2', STICK, os.path.join(HERE, 'nand2_stick.png'), W, H)
    print(open(os.path.join(HERE, 'nand2_plan_checks.txt')).read().splitlines()[-1])

#!/usr/bin/env python3
"""Step 5E AOI21 layout PLAN (Bhargav Sai N, 2025102032). Nothing is drawn in Magic.
Run from this folder:  python3 -B make_aoi21_plan.py
Writes aoi21_plan_checks.txt, aoi21_plan_dimensioned.png, aoi21_stick.png (this folder only).
Uses ../../plan_tools (validated on the accepted INV, see plan_tools/validate_on_inv.txt; reused for NAND2/NOR2).
Sizes from 04_spice/cla4/lib/cells_4f.sp (.subckt aoi21 a b c y vdd gnd), = Step 4C aoi21_tb.sp:
  nMOS: A series B (A next to Y) W = 20 each, C parallel W = 10;  pMOS: A || B at VDD W = 40 each, C series
  (next to Y) W = 40; L = 2 (lambda). Row template from Step 5C/5D (H = 94).
Common gate order B | A | C (left to right), from the Euler paths of both networks:
  nMOS  gnd | B | n1 | A | y | C | gnd   (y shared by A and C: one output region)
  pMOS  p1  | B | vdd | A | p1 | C | y   (p1 at both ends of the A/B pair: metal1 strap along the pMOS bottom)"""
import os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '../../plan_tools'))
import plan_report as pr
import matplotlib.axes
# The shared Step 5D plan tool (plan_tools/, unchanged) writes "Step 5D" into its titles and headers.
# This plan belongs to Step 5E, so the label is corrected here at run time, without editing plan_tools.
_set_title = matplotlib.axes.Axes.set_title
matplotlib.axes.Axes.set_title = lambda self, t, *a, **k: _set_title(self, t.replace('Step 5D', 'Step 5E'), *a, **k)
def _relabel(path):
    t = open(path).read().replace('Step 5D', 'Step 5E', 1)
    open(path, 'w').write(t)

W, H = 42, 94
RECTS = [  # (#, layer, x1, y1, x2, y2, purpose) in Magic paint order
    (1,  'pwell', 0,  0, 42, 37, 'p-well'),
    (2,  'nwell', 0, 37, 42, 94, 'n-well'),
    (3,  'ndiff', 6, 11, 26, 31, 'nMOS diffusion, W 20 part: gnd | B | n1 | A | y'),
    (4,  'ndiff', 21, 11, 34, 21, 'nMOS diffusion, W 10 part: y | C | gnd (stepped, clear of gate C above y 21)'),
    (5,  'pdiff', 6, 43, 34, 83, 'pMOS diffusion, one rectangle: p1 | B | vdd | A | p1 | C | y'),
    (6,  'ndc',   6, 11, 10, 29, 'nMOS source contact (gnd), B side'),
    (7,  'ndc',  22, 11, 26, 29, 'nMOS shared drain contact (y), A and C'),
    (8,  'ndc',  30, 11, 34, 21, 'nMOS source contact (gnd), C side'),
    (9,  'pdc',   6, 43, 10, 83, 'pMOS p1 contact, left end'),
    (10, 'pdc',  14, 49, 18, 83, 'pMOS shared source contact (vdd), starts at y 49 to clear the p1 strap'),
    (11, 'pdc',  22, 43, 26, 83, 'pMOS p1 contact, between A and C'),
    (12, 'pdc',  30, 43, 34, 83, 'pMOS drain contact (y), next to gate C'),
    (13, 'psc',   6,  3, 10,  7, 'p-substrate tie'),
    (14, 'nsc',   6, 87, 10, 91, 'n-well tie'),
    (15, 'poly', 11,  8, 13, 86, 'gate B (nMOS outer, next to gnd)'),
    (16, 'poly', 19,  8, 21, 86, 'gate A (nMOS inner, next to y)'),
    (17, 'poly', 27,  8, 29, 86, 'gate C'),
    (18, 'pc',   10, 35, 14, 39, 'B poly contact, centred on the gate'),
    (19, 'pc',   18, 35, 22, 39, 'A poly contact, centred on the gate'),
    (20, 'pc',   27, 35, 31, 39, 'C poly contact, flush left with the gate, 2 lambda poly pad to the right'),
    (21, 'm1',    0,  0, 42,  8, 'GND rail'),
    (22, 'm1',    0, 86, 42, 94, 'VDD rail'),
    (23, 'm1',    6,  8, 10, 11, 'nMOS source (B side) to GND'),
    (24, 'm1',   30,  8, 34, 11, 'nMOS source (C side) to GND'),
    (25, 'm1',   14, 83, 18, 86, 'pMOS source to VDD'),
    (26, 'm1',    6, 43, 26, 46, 'p1 strap along the bottom of the pMOS (joins #9 and #11)'),
    (27, 'm1',    9, 34, 14, 40, 'B pin pad 5 x 6 (room for a 5 x 5 m2c)'),
    (28, 'm1',   18, 34, 23, 40, 'A pin pad 5 x 6'),
    (29, 'm1',   27, 34, 32, 40, 'C pin pad 5 x 6'),
    (30, 'm1',   22, 24, 38, 28, 'output: from the nMOS drain contact #7, over gate C, above the W 10 nMOS'),
    (31, 'm1',   35, 24, 38, 47, 'output: vertical, 3 lambda right of the C pin pad'),
    (32, 'm1',   33, 43, 38, 47, 'output: joins the vertical to the pMOS drain contact #12'),
]
LABELS = [('a', 18, 34, 23, 40), ('b', 9, 34, 14, 40), ('c', 27, 34, 32, 40), ('y', 35, 30, 38, 36),
          ('vdd', 0, 86, 42, 94), ('gnd', 0, 0, 42, 8)]          # port order = cells_4f.sp
CELLS_SP = os.path.join(HERE, '../../../../04_spice/cla4/lib/cells_4f.sp')
DIMS = [('v', W + 3, 0, 94, 'H = 94'), ('v', W + 3, 11, 31, 'Wn A,B = 20'), ('v', W + 9, 11, 21, 'Wn C = 10'),
        ('v', W + 3, 43, 83, 'Wp = 40 (all)'), ('v', -2, 0, 8, 'rail 8'), ('v', -2, 86, 94, 'rail 8'),
        ('v', -2, 34, 40, 'pins y 34-40'), ('v', -9, 31, 43, 'n-p gap 12'), ('v', -9, 43, 46, 'p1 strap 3'),
        ('h', -4, 0, 42, 'cell width W = 42'), ('h', 87.5, 11, 13, 'L 2'), ('h', 87.5, 19, 21, 'L 2'), ('h', 87.5, 27, 29, 'L 2'),
        ('h', 22, 13, 19, 'n1: 6'), ('h', 32, 21, 26, 'y: 5'), ('h', 15, 21, 27, '6'), ('h', 41.5, 14, 18, 'pad 4 gap'),
        ('h', 41.5, 23, 27, '4')]
STICK = [('ndiff', [(6, 21), (26, 21)]), ('ndiff', [(23.5, 21), (23.5, 16), (34, 16)]), ('pdiff', [(6, 63), (34, 63)]),
         ('poly', [(12, 8), (12, 86)]), ('poly', [(20, 8), (20, 86)]), ('poly', [(28, 8), (28, 86)]),
         ('m1', [(0, 4), (42, 4)]), ('m1', [(0, 90), (42, 90)]), ('m1', [(8, 4), (8, 21)]), ('m1', [(32, 4), (32, 16)]),
         ('m1', [(16, 63), (16, 90)]), ('m1', [(8, 63), (8, 44.5), (24, 44.5), (24, 63)]),
         ('m1', [(24, 21), (24, 26), (36.5, 26), (36.5, 45), (32, 45), (32, 63)]),
         ('m1', [(11.5, 37), (12, 37)]), ('m1', [(20, 37), (20.5, 37)]), ('m1', [(28, 37), (29.5, 37)]),
         ('x', (8, 21)), ('x', (24, 21)), ('x', (32, 16)), ('x', (8, 63)), ('x', (16, 63)), ('x', (24, 63)), ('x', (32, 63)),
         ('x', (8, 5)), ('x', (8, 89)), ('x', (12, 37)), ('x', (20, 37)), ('x', (29, 37)),
         ('label', (12, 32.5, 'b')), ('label', (20, 32.5, 'a')), ('label', (29.5, 32.5, 'c')), ('label', (40, 33, 'y')),
         ('label', (46, 90, 'vdd')), ('label', (46, 4, 'gnd')),
         ('note', (12, 84.5, 'B')), ('note', (20, 84.5, 'A')), ('note', (28, 84.5, 'C')),
         ('note', (16, 25, 'n1')), ('note', (16, 70, 'vdd')), ('note', (4, 63, 'p1')), ('note', (24, 70, 'p1')),
         ('note', (4, 5, 'p-tie')), ('note', (4, 89, 'n-tie')),
         ('note', (16, 13.5, 'nMOS (A-B) || C')), ('note', (20, 54, 'pMOS (A || B) - C'))]

if __name__ == '__main__':
    A = pr.analyse('aoi21', RECTS, LABELS, W, H, CELLS_SP, 'aoi21')
    nf, ncut = pr.write_checks('aoi21', A, RECTS, LABELS, W, H, os.path.join(HERE, 'aoi21_plan_checks.txt'), CELLS_SP)
    _relabel(os.path.join(HERE, 'aoi21_plan_checks.txt'))
    pr.plan_fig('aoi21', RECTS, LABELS, W, H, os.path.join(HERE, 'aoi21_plan_dimensioned.png'), DIMS,
                'nMOS: gnd | B | n1 | A | y | C | gnd      pMOS: p1 | B | vdd | A | p1 | C | y')
    pr.stick_fig('aoi21', STICK, os.path.join(HERE, 'aoi21_stick.png'), W, H)
    print(open(os.path.join(HERE, 'aoi21_plan_checks.txt')).read().splitlines()[-1])

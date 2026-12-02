#!/usr/bin/env python3
"""Step 5E OAI21 layout PLAN, REVISION 1 (Bhargav Sai N, 2025102032). PROPOSED, not approved, nothing drawn.
Only change vs the approved plan/make_oai21_plan.py: rectangle #30 y2 = 28 -> 31 (see ../fix/oai21_drc_fix_proposal.md).
Run from this folder:  python3 -B make_oai21_plan.py
Writes oai21_plan_checks.txt, oai21_plan_dimensioned.png, oai21_stick.png (this folder only).
Uses ../../plan_tools (validated on the accepted INV, see plan_tools/validate_on_inv.txt; reused for NAND2/NOR2).
Sizes from 04_spice/cla4/lib/cells_4f.sp (.subckt oai21 a b c y vdd gnd), = Step 4C oai21_tb.sp:
  nMOS: A || B at GND W = 20 each, C series (next to Y) W = 20;  pMOS: A series B (A next to Y) W = 40 each,
  C parallel W = 20; L = 2 (lambda). Row template from Step 5C/5D (H = 94). Dual of the AOI21 plan.
Common gate order B | A | C (left to right), from the Euler paths of both networks:
  nMOS  n1  | B | gnd | A | n1 | C | y   (n1 at both ends of the A/B pair: metal1 strap above the nMOS)
  pMOS  vdd | B | p1 | A | y | C | vdd   (y shared by A and C: one output region)"""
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
    (3,  'ndiff', 6, 11, 34, 31, 'nMOS diffusion, one rectangle: n1 | B | gnd | A | n1 | C | y'),
    (4,  'pdiff', 6, 43, 26, 83, 'pMOS diffusion, W 40 part: vdd | B | p1 | A | y'),
    (5,  'pdiff', 21, 63, 34, 83, 'pMOS diffusion, W 20 part: y | C | vdd (stepped, clear of gate C below y 63)'),
    (6,  'ndc',   6, 11, 10, 31, 'nMOS n1 contact, left end'),
    (7,  'ndc',  14, 11, 18, 25, 'nMOS shared source contact (gnd), ends at y 25 to clear the n1 strap'),
    (8,  'ndc',  22, 11, 26, 31, 'nMOS n1 contact, between A and C'),
    (9,  'ndc',  30, 11, 34, 31, 'nMOS drain contact (y), next to gate C'),
    (10, 'pdc',   6, 43, 10, 83, 'pMOS source contact (vdd), B side'),
    (11, 'pdc',  22, 43, 26, 83, 'pMOS shared drain contact (y), A and C'),
    (12, 'pdc',  30, 63, 34, 83, 'pMOS source contact (vdd), C side'),
    (13, 'psc',   6,  3, 10,  7, 'p-substrate tie'),
    (14, 'nsc',   6, 87, 10, 91, 'n-well tie'),
    (15, 'poly', 11,  8, 13, 86, 'gate B (pMOS outer, next to vdd)'),
    (16, 'poly', 19,  8, 21, 86, 'gate A (pMOS inner, next to y)'),
    (17, 'poly', 27,  8, 29, 86, 'gate C'),
    (18, 'pc',   10, 35, 14, 39, 'B poly contact, centred on the gate'),
    (19, 'pc',   18, 35, 22, 39, 'A poly contact, centred on the gate'),
    (20, 'pc',   27, 35, 31, 39, 'C poly contact, flush left with the gate, 2 lambda poly pad to the right'),
    (21, 'm1',    0,  0, 42,  8, 'GND rail'),
    (22, 'm1',    0, 86, 42, 94, 'VDD rail'),
    (23, 'm1',   14,  8, 18, 11, 'nMOS source to GND'),
    (24, 'm1',    6, 83, 10, 86, 'pMOS source (B side) to VDD'),
    (25, 'm1',   30, 83, 34, 86, 'pMOS source (C side) to VDD'),
    (26, 'm1',    6, 28, 26, 31, 'n1 strap along the top of the nMOS (joins #6 and #8)'),
    (27, 'm1',    9, 34, 14, 40, 'B pin pad 5 x 6 (room for a 5 x 5 m2c)'),
    (28, 'm1',   18, 34, 23, 40, 'A pin pad 5 x 6'),
    (29, 'm1',   27, 34, 32, 40, 'C pin pad 5 x 6'),
    (30, 'm1',   33, 24, 38, 31, 'output: joins the nMOS drain contact #9 to the vertical (rev 1: y2 28 -> 31, fills the 1-lambda notch Magic flagged in run1_draw)'),
    (31, 'm1',   35, 24, 38, 60, 'output: vertical, 3 lambda right of the C pin pad'),
    (32, 'm1',   22, 56, 38, 60, 'output: over gate C, below the W 20 pMOS, to the pMOS drain contact #11'),
]
LABELS = [('a', 18, 34, 23, 40), ('b', 9, 34, 14, 40), ('c', 27, 34, 32, 40), ('y', 35, 40, 38, 46),
          ('vdd', 0, 86, 42, 94), ('gnd', 0, 0, 42, 8)]          # port order = cells_4f.sp
CELLS_SP = os.path.join(HERE, '../../../../04_spice/cla4/lib/cells_4f.sp')
DIMS = [('v', W + 3, 0, 94, 'H = 94'), ('v', W + 3, 11, 31, 'Wn = 20 (all)'), ('v', W + 3, 43, 83, 'Wp A,B = 40'),
        ('v', W + 9, 63, 83, 'Wp C = 20'), ('v', -2, 0, 8, 'rail 8'), ('v', -2, 86, 94, 'rail 8'),
        ('v', -2, 34, 40, 'pins y 34-40'), ('v', -9, 31, 43, 'n-p gap 12'), ('v', -9, 28, 31, 'n1 strap 3'),
        ('h', -4, 0, 42, 'cell width W = 42'), ('h', 5.5, 11, 13, 'L 2'), ('h', 5.5, 19, 21, 'L 2'), ('h', 5.5, 27, 29, 'L 2'),
        ('h', 66, 13, 19, 'p1: 6'), ('h', 50, 21, 26, 'y: 5'), ('h', 75, 21, 27, '6'), ('h', 20, 13, 19, 'gnd 6'),
        ('h', 41.5, 14, 18, 'pad 4 gap'), ('h', 41.5, 23, 27, '4')]
STICK = [('ndiff', [(6, 21), (34, 21)]), ('pdiff', [(6, 63), (26, 63)]), ('pdiff', [(23.5, 63), (23.5, 73), (34, 73)]),
         ('poly', [(12, 8), (12, 86)]), ('poly', [(20, 8), (20, 86)]), ('poly', [(28, 8), (28, 86)]),
         ('m1', [(0, 4), (42, 4)]), ('m1', [(0, 90), (42, 90)]), ('m1', [(16, 4), (16, 18)]),
         ('m1', [(8, 63), (8, 90)]), ('m1', [(32, 73), (32, 90)]), ('m1', [(8, 21), (8, 29.5), (24, 29.5), (24, 21)]),
         ('m1', [(32, 21), (32, 26), (36.5, 26), (36.5, 58), (24, 58), (24, 63)]),
         ('m1', [(11.5, 37), (12, 37)]), ('m1', [(20, 37), (20.5, 37)]), ('m1', [(28, 37), (29.5, 37)]),
         ('x', (8, 21)), ('x', (16, 18)), ('x', (24, 21)), ('x', (32, 21)), ('x', (8, 63)), ('x', (24, 63)), ('x', (32, 73)),
         ('x', (8, 5)), ('x', (8, 89)), ('x', (12, 37)), ('x', (20, 37)), ('x', (29, 37)),
         ('label', (12, 41.5, 'b')), ('label', (20, 41.5, 'a')), ('label', (29.5, 41.5, 'c')), ('label', (40, 45, 'y')),
         ('label', (46, 90, 'vdd')), ('label', (46, 4, 'gnd')),
         ('note', (12, 9.5, 'B')), ('note', (20, 9.5, 'A')), ('note', (28, 9.5, 'C')),
         ('note', (16, 70, 'p1')), ('note', (16, 24, 'gnd')), ('note', (4, 21, 'n1')), ('note', (24, 33, 'n1')),
         ('note', (4, 5, 'p-tie')), ('note', (4, 89, 'n-tie')),
         ('note', (16, 14, 'nMOS (A || B) - C')), ('note', (16, 52, 'pMOS (A-B) || C'))]

if __name__ == '__main__':
    A = pr.analyse('oai21', RECTS, LABELS, W, H, CELLS_SP, 'oai21')
    nf, ncut = pr.write_checks('oai21', A, RECTS, LABELS, W, H, os.path.join(HERE, 'oai21_plan_checks.txt'), CELLS_SP)
    _relabel(os.path.join(HERE, 'oai21_plan_checks.txt'))
    pr.plan_fig('oai21', RECTS, LABELS, W, H, os.path.join(HERE, 'oai21_plan_dimensioned.png'), DIMS,
                'nMOS: n1 | B | gnd | A | n1 | C | y      pMOS: vdd | B | p1 | A | y | C | vdd')
    pr.stick_fig('oai21', STICK, os.path.join(HERE, 'oai21_stick.png'), W, H)
    print(open(os.path.join(HERE, 'oai21_plan_checks.txt')).read().splitlines()[-1])

#!/usr/bin/env python3
"""Step 5F-T TSPC11 assembly PLAN, REV 1 (Bhargav Sai N, 2025102032). APPROVED Nov 8 2026 (T1-T9, proposal section 5.2).
REV 1 (fix G1, approved by Bhargav Nov 8 2026 21:16 after tspc11/run1_draw): joiner #120 (62,37,70,40) -> (59,37,70,40).
  run1 Magic DRC: 1 x "Metal1 width < 3" at {62 40 65 41}: the joiner (y 37-40) met the tspc9 qb9 strap #47 (y 38-41)
  with a 1-lambda offset, and x 59-62 / y 37-38 was empty. Extending the joiner 3 lambda left fills that corner.
  Nothing else differs from ../plan/make_tspc11_plan.py (left unchanged); tspc9 (../plan/make_tspc9_plan.py) is unchanged.
TSPC11 = parent cell tspc11 = instance of tspc9 (new, make_tspc9_plan.py) at x 0
                            + instance of the accepted INV (copy of inv/run1_draw/magic/inv.mag, md5 ee2d7da1) at x 66
                            + one metal1 joiner (#120) in the parent: qb9 -> INV in.
RECTS below is the FLAT view (all three parts in TSPC11 coordinates), used to check the flattened cell, its cuts
and its junctions. #1-49 = tspc9 (make_tspc9_plan.py, unchanged), #101-119 = the accepted INV table
(inv/scripts/inv_rev1_table.py, x + 66), #120 = the only parent paint.
Run from this folder:  python3 -B make_tspc11_plan.py
Writes tspc11_plan_checks.txt, tspc11_plan_dimensioned.png, tspc11_stick.png (this folder only)."""
import os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '../../plan_tools'))
import plan_report as pr
import matplotlib.axes
_set_title = matplotlib.axes.Axes.set_title
matplotlib.axes.Axes.set_title = lambda self, t, *a, **k: _set_title(self, t.replace('Step 5D', 'Step 5F-T'), *a, **k)

W, H = 90, 94
RECTS = [  # (#, layer, x1, y1, x2, y2, purpose) in Magic paint order
    (1, 'pwell', 0, 0, 66, 37, 'tspc9 #1: p-well'),
    (2, 'nwell', 0, 37, 66, 94, 'tspc9 #2: n-well'),
    (3, 'ndiff', 6, 11, 14, 21, 'tspc9 #3: MN1 (W10): x | d | (gnd contact)'),
    (4, 'ndiff', 14, 11, 34, 31, 'tspc9 #4: MN2B/MN2A (W20): gnd | clk | s2 | x | y'),
    (5, 'ndiff', 40, 11, 60, 31, 'tspc9 #5: MN3A/MN3B (W20): qb9 | clk | s3 | y | gnd'),
    (6, 'pdiff', 6, 43, 26, 83, 'tspc9 #6: MP1A/MP1B (W40): vdd | d | s1 | clk | x'),
    (7, 'pdiff', 40, 63, 60, 83, 'tspc9 #7: MP2/MP3 (W20): y | clk | vdd | y | qb9'),
    (8, 'ndc', 6, 11, 10, 21, 'tspc9 #8: x (MN1 drain)'),
    (9, 'ndc', 14, 11, 18, 21, 'tspc9 #9: gnd (MN1, MN2B source)'),
    (10, 'ndc', 30, 11, 34, 31, 'tspc9 #10: y (MN2A drain)'),
    (11, 'ndc', 40, 11, 44, 31, 'tspc9 #11: qb9 (MN3A drain)'),
    (12, 'ndc', 56, 11, 60, 31, 'tspc9 #12: gnd (MN3B source)'),
    (13, 'pdc', 6, 43, 10, 83, 'tspc9 #13: vdd (MP1A source)'),
    (14, 'pdc', 22, 43, 26, 83, 'tspc9 #14: x (MP1B drain)'),
    (15, 'pdc', 40, 63, 44, 83, 'tspc9 #15: y (MP2 drain)'),
    (16, 'pdc', 48, 63, 52, 83, 'tspc9 #16: vdd (MP2, MP3 source)'),
    (17, 'pdc', 56, 63, 60, 83, 'tspc9 #17: qb9 (MP3 drain)'),
    (18, 'psc', 6, 3, 10, 7, 'tspc9 #18: p-substrate tie'),
    (19, 'nsc', 6, 87, 10, 91, 'tspc9 #19: n-well tie'),
    (20, 'poly', 11, 8, 13, 86, 'tspc9 #20: col 1, gate d (MP1A, MN1)'),
    (21, 'poly', 19, 3, 21, 86, 'tspc9 #21: col 2, gate clk (MP1B, MN2B)'),
    (22, 'poly', 27, 8, 29, 38, 'tspc9 #22: col 3, gate x (MN2A only)'),
    (23, 'poly', 45, 3, 47, 86, 'tspc9 #23: col 4, gate clk (MP2, MN3A)'),
    (24, 'poly', 53, 8, 55, 86, 'tspc9 #24: col 5, gate y (MP3, MN3B)'),
    (25, 'poly', 19, 3, 47, 5, 'tspc9 #25: clk poly bridge under the GND rail (joins col 2 and col 4)'),
    (26, 'pc', 10, 35, 14, 39, 'tspc9 #26: d poly contact'),
    (27, 'pc', 25, 34, 29, 38, 'tspc9 #27: x poly contact (col 3)'),
    (28, 'pc', 44, 52, 48, 56, 'tspc9 #28: clk poly contact (col 4)'),
    (29, 'pc', 52, 44, 56, 48, 'tspc9 #29: y poly contact (col 5)'),
    (30, 'm1', 0, 0, 66, 8, 'tspc9 #30: GND rail'),
    (31, 'm1', 0, 86, 66, 94, 'tspc9 #31: VDD rail'),
    (32, 'm1', 14, 8, 18, 11, 'tspc9 #32: gnd contact to rail'),
    (33, 'm1', 56, 8, 60, 11, 'tspc9 #33: gnd contact to rail'),
    (34, 'm1', 6, 83, 10, 86, 'tspc9 #34: vdd contact to rail'),
    (35, 'm1', 48, 83, 52, 86, 'tspc9 #35: vdd contact to rail'),
    (36, 'm1', 6, 21, 10, 27, 'tspc9 #36: x: up from the nMOS contact'),
    (37, 'm1', 6, 24, 26, 27, 'tspc9 #37: x: strap above the nMOS (gnd contact ends y 21)'),
    (38, 'm1', 22, 27, 26, 43, 'tspc9 #38: x: vertical to the pMOS contact'),
    (39, 'm1', 22, 34, 29, 39, 'tspc9 #39: x: block over the col-3 poly contact'),
    (40, 'm1', 9, 34, 14, 40, 'tspc9 #40: d pin pad 5 x 6'),
    (41, 'm1', 30, 28, 37, 31, 'tspc9 #41: y: jog right from the nMOS contact'),
    (42, 'm1', 34, 28, 37, 66, 'tspc9 #42: y: vertical'),
    (43, 'm1', 37, 45, 56, 48, 'tspc9 #43: y: strap to the col-5 poly contact'),
    (44, 'm1', 34, 63, 44, 66, 'tspc9 #44: y: jog into the pMOS contact'),
    (45, 'm1', 44, 51, 49, 57, 'tspc9 #45: clk pin pad 5 x 6 (on the col-4 poly contact)'),
    (46, 'm1', 40, 31, 44, 41, 'tspc9 #46: qb9: up from the nMOS contact'),
    (47, 'm1', 40, 38, 62, 41, 'tspc9 #47: qb9: horizontal'),
    (48, 'm1', 59, 41, 62, 66, 'tspc9 #48: qb9: vertical'),
    (49, 'm1', 56, 63, 62, 66, 'tspc9 #49: qb9: join to the pMOS contact'),
    (101, 'pwell', 66, 0, 90, 37, 'inv #1 (accepted INV at x+66): p-well'),
    (102, 'nwell', 66, 37, 90, 94, 'inv #2 (accepted INV at x+66): n-well'),
    (103, 'ndiff', 72, 11, 84, 21, 'inv #3 (accepted INV at x+66): nMOS diffusion (continuous)'),
    (104, 'pdiff', 72, 43, 84, 63, 'inv #4 (accepted INV at x+66): pMOS diffusion (continuous)'),
    (105, 'ndc', 72, 11, 76, 21, 'inv #5 (accepted INV at x+66): nMOS source contact'),
    (106, 'ndc', 80, 11, 84, 21, 'inv #6 (accepted INV at x+66): nMOS drain contact'),
    (107, 'pdc', 72, 43, 76, 63, 'inv #7 (accepted INV at x+66): pMOS source contact'),
    (108, 'pdc', 80, 43, 84, 63, 'inv #8 (accepted INV at x+66): pMOS drain contact'),
    (109, 'psc', 72, 3, 76, 7, 'inv #9 (accepted INV at x+66): p-substrate tie'),
    (110, 'nsc', 72, 87, 76, 91, 'inv #10 (accepted INV at x+66): n-well tie'),
    (111, 'poly', 77, 8, 79, 66, 'inv #11 (accepted INV at x+66): gate'),
    (112, 'poly', 72, 34, 79, 40, 'inv #12 (accepted INV at x+66): input poly pad'),
    (113, 'pc', 73, 35, 77, 39, 'inv #13 (accepted INV at x+66): input poly contact'),
    (114, 'm1', 66, 0, 90, 8, 'inv #14 (accepted INV at x+66): GND rail'),
    (115, 'm1', 66, 86, 90, 94, 'inv #15 (accepted INV at x+66): VDD rail'),
    (116, 'm1', 72, 8, 76, 11, 'inv #16 (accepted INV at x+66): nMOS source to GND'),
    (117, 'm1', 72, 63, 76, 86, 'inv #17 (accepted INV at x+66): pMOS source to VDD'),
    (118, 'm1', 80, 21, 84, 43, 'inv #18 (accepted INV at x+66): output strap'),
    (119, 'm1', 70, 34, 77, 40, 'inv #19 (accepted INV at x+66): input metal1 pad'),
    (120, 'm1', 59, 37, 70, 40, 'tspc11 parent paint: qb9 joiner (rev 1 fix G1: x from 62 to 59), tspc9 qb9 straps #47/#48 to the INV in pad (inv #19)'),
]
LABELS = [('d', 9, 34, 14, 40), ('clk', 44, 51, 49, 57), ('q', 80, 28, 84, 32), ('qb9', 59, 48, 62, 54),
          ('vdd', 0, 86, 90, 94), ('gnd', 0, 0, 90, 8)]          # port order = cells_4f.sp tspc11
INSTANCES = [('tspc9', 0, 0), ('inv', 66, 0)]                   # (cell, x, y), no rotation or mirror
PARENT_RECTS = [r for r in RECTS if r[0] == 120]
CELLS_SP = os.path.join(HERE, '../../../../04_spice/cla4/lib/cells_4f.sp')
DIMS = [('v', W + 3, 0, 94, 'H = 94'), ('h', -4, 0, 66, 'tspc9 66'), ('h', -4, 66, 90, 'INV 24'),
        ('h', -10, 0, 90, 'TSPC11 W = 90'), ('v', -2, 34, 40, 'd pad'), ('h', 33, 59, 70, 'joiner (rev 1)')]
STICK = [('pdiff', [(6, 63), (26, 63)]), ('pdiff', [(40, 73), (60, 73)]), ('pdiff', [(72, 53), (84, 53)]),
         ('ndiff', [(6, 16), (14, 16)]), ('ndiff', [(14, 21), (34, 21)]), ('ndiff', [(40, 21), (60, 21)]), ('ndiff', [(72, 16), (84, 16)]),
         ('poly', [(12, 8), (12, 86)]), ('poly', [(20, 4), (20, 86)]), ('poly', [(28, 8), (28, 37)]),
         ('poly', [(46, 4), (46, 86)]), ('poly', [(54, 8), (54, 86)]), ('poly', [(20, 4), (46, 4)]), ('poly', [(78, 8), (78, 66)]),
         ('m1', [(0, 0.5), (90, 0.5)]), ('m1', [(0, 90), (90, 90)]),
         ('m1', [(8, 16), (8, 25.5), (24, 25.5), (24, 63)]), ('m1', [(24, 36.5), (27, 36.5)]),
         ('m1', [(32, 21), (32, 29.5), (35.5, 29.5), (35.5, 64.5), (42, 64.5), (42, 73)]), ('m1', [(35.5, 46.5), (54, 46.5)]),
         ('m1', [(42, 21), (42, 39.5), (60.5, 39.5), (60.5, 64.5), (58, 64.5), (58, 73)]), ('m1', [(60.5, 38.5), (74, 38.5)]),
         ('m1', [(82, 16), (82, 53)]), ('m1', [(16, 16), (16, 0.5)]), ('m1', [(58, 21), (58, 0.5)]), ('m1', [(8, 63), (8, 90)]),
         ('m1', [(50, 73), (50, 90)]), ('m1', [(74, 16), (74, 0.5)]), ('m1', [(74, 53), (74, 90)]),
         ('x', (8, 16)), ('x', (16, 16)), ('x', (32, 21)), ('x', (42, 21)), ('x', (58, 21)), ('x', (8, 63)), ('x', (24, 63)),
         ('x', (42, 73)), ('x', (50, 73)), ('x', (58, 73)), ('x', (74, 16)), ('x', (82, 16)), ('x', (74, 53)), ('x', (82, 53)),
         ('x', (12, 37)), ('x', (27, 36)), ('x', (46, 54)), ('x', (54, 46)), ('x', (75, 37)),
         ('label', (11.5, 31, 'd')), ('label', (46.5, 59, 'clk')), ('label', (86, 30, 'q')), ('label', (64, 50, 'qb9')),
         ('note', (16, 26.5, 'x')), ('note', (33, 50, 'y')), ('note', (16, 70, 's1')), ('note', (24, 14, 's2')), ('note', (50, 14, 's3')),
         ('note', (33, 6.5, 'clk poly bridge (y 3-5, under the GND rail)')), ('note', (80, -1.5, 'GND rail y 0-8')), ('note', (78, 70, 'accepted INV')), ('note', (33, 92, 'tspc9 (new, 9T)'))]

if __name__ == '__main__':
    A = pr.analyse('tspc11', RECTS, LABELS, W, H, CELLS_SP, 'tspc11')
    out = os.path.join(HERE, 'tspc11_plan_checks.txt')
    pr.write_checks('tspc11', A, RECTS, LABELS, W, H, out, CELLS_SP)
    t = open(out).read().replace('Step 5D', 'Step 5F-T (plan rev 1, fix G1)', 1); open(out, 'w').write(t)
    pr.plan_fig('tspc11', RECTS, LABELS, W, H, os.path.join(HERE, 'tspc11_plan_dimensioned.png'), DIMS,
                'tspc9 (x 0-66, new 9T) + accepted INV (x 66-90) + qb9 joiner #120 (parent)')
    pr.stick_fig('tspc11', STICK, os.path.join(HERE, 'tspc11_stick.png'), W, H)
    print(t.splitlines()[-1])

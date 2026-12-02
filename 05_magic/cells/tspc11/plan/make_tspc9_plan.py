#!/usr/bin/env python3
"""Step 5F-T tspc9 layout PLAN, the 9-transistor part of TSPC11 (Bhargav Sai N, 2025102032).
APPROVED Nov 8 2026 (decisions T1-T9 of 05_magic/docs/step5f_t_tspc_layout_proposal.md, section 5.1).
The table below is that approved table, unchanged. The Magic draw script reads it with ast (never runs it).
Run from this folder:  python3 -B make_tspc9_plan.py
Writes tspc9_plan_checks.txt, tspc9_plan_dimensioned.png (this folder only).
Uses ../../plan_tools (validated on the accepted INV; unchanged). Reference: .subckt tspc11 in
04_spice/cla4/lib/cells_4f.sp without XMPO/XMNO (the output inverter is the accepted INV cell, not part of tspc9).
Stack order kept from Step 4E: MP1A (d) at VDD, MP1B (clk) next to x; MN2A (x) next to y, MN2B (clk) at GND;
MN3A (clk) next to qb9, MN3B (y) at GND.
Strips: pMOS vdd|d|s1|clk|x (W40) and y|clk|vdd|y|qb9 (W20); nMOS x|d|gnd|clk|s2|x|y (W10/W20, stepped)
and qb9|clk|s3|y|gnd (W20). clk columns 2 and 4 are joined by a poly bridge under the GND rail (#25)."""
import os, sys, re, tempfile
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '../../plan_tools'))
import plan_report as pr
import matplotlib.axes
# plan_tools (unchanged, Step 5D) writes "Step 5D" into its titles; corrected here at run time only.
_set_title = matplotlib.axes.Axes.set_title
matplotlib.axes.Axes.set_title = lambda self, t, *a, **k: _set_title(self, t.replace('Step 5D', 'Step 5F-T'), *a, **k)

W, H = 66, 94
RECTS = [  # (#, layer, x1, y1, x2, y2, purpose) in Magic paint order
    (1, 'pwell', 0, 0, 66, 37, 'p-well'),
    (2, 'nwell', 0, 37, 66, 94, 'n-well'),
    (3, 'ndiff', 6, 11, 14, 21, 'MN1 (W10): x | d | (gnd contact)'),
    (4, 'ndiff', 14, 11, 34, 31, 'MN2B/MN2A (W20): gnd | clk | s2 | x | y'),
    (5, 'ndiff', 40, 11, 60, 31, 'MN3A/MN3B (W20): qb9 | clk | s3 | y | gnd'),
    (6, 'pdiff', 6, 43, 26, 83, 'MP1A/MP1B (W40): vdd | d | s1 | clk | x'),
    (7, 'pdiff', 40, 63, 60, 83, 'MP2/MP3 (W20): y | clk | vdd | y | qb9'),
    (8, 'ndc', 6, 11, 10, 21, 'x (MN1 drain)'),
    (9, 'ndc', 14, 11, 18, 21, 'gnd (MN1, MN2B source)'),
    (10, 'ndc', 30, 11, 34, 31, 'y (MN2A drain)'),
    (11, 'ndc', 40, 11, 44, 31, 'qb9 (MN3A drain)'),
    (12, 'ndc', 56, 11, 60, 31, 'gnd (MN3B source)'),
    (13, 'pdc', 6, 43, 10, 83, 'vdd (MP1A source)'),
    (14, 'pdc', 22, 43, 26, 83, 'x (MP1B drain)'),
    (15, 'pdc', 40, 63, 44, 83, 'y (MP2 drain)'),
    (16, 'pdc', 48, 63, 52, 83, 'vdd (MP2, MP3 source)'),
    (17, 'pdc', 56, 63, 60, 83, 'qb9 (MP3 drain)'),
    (18, 'psc', 6, 3, 10, 7, 'p-substrate tie'),
    (19, 'nsc', 6, 87, 10, 91, 'n-well tie'),
    (20, 'poly', 11, 8, 13, 86, 'col 1, gate d (MP1A, MN1)'),
    (21, 'poly', 19, 3, 21, 86, 'col 2, gate clk (MP1B, MN2B)'),
    (22, 'poly', 27, 8, 29, 38, 'col 3, gate x (MN2A only)'),
    (23, 'poly', 45, 3, 47, 86, 'col 4, gate clk (MP2, MN3A)'),
    (24, 'poly', 53, 8, 55, 86, 'col 5, gate y (MP3, MN3B)'),
    (25, 'poly', 19, 3, 47, 5, 'clk poly bridge under the GND rail (joins col 2 and col 4)'),
    (26, 'pc', 10, 35, 14, 39, 'd poly contact'),
    (27, 'pc', 25, 34, 29, 38, 'x poly contact (col 3)'),
    (28, 'pc', 44, 52, 48, 56, 'clk poly contact (col 4)'),
    (29, 'pc', 52, 44, 56, 48, 'y poly contact (col 5)'),
    (30, 'm1', 0, 0, 66, 8, 'GND rail'),
    (31, 'm1', 0, 86, 66, 94, 'VDD rail'),
    (32, 'm1', 14, 8, 18, 11, 'gnd contact to rail'),
    (33, 'm1', 56, 8, 60, 11, 'gnd contact to rail'),
    (34, 'm1', 6, 83, 10, 86, 'vdd contact to rail'),
    (35, 'm1', 48, 83, 52, 86, 'vdd contact to rail'),
    (36, 'm1', 6, 21, 10, 27, 'x: up from the nMOS contact'),
    (37, 'm1', 6, 24, 26, 27, 'x: strap above the nMOS (gnd contact ends y 21)'),
    (38, 'm1', 22, 27, 26, 43, 'x: vertical to the pMOS contact'),
    (39, 'm1', 22, 34, 29, 39, 'x: block over the col-3 poly contact'),
    (40, 'm1', 9, 34, 14, 40, 'd pin pad 5 x 6'),
    (41, 'm1', 30, 28, 37, 31, 'y: jog right from the nMOS contact'),
    (42, 'm1', 34, 28, 37, 66, 'y: vertical'),
    (43, 'm1', 37, 45, 56, 48, 'y: strap to the col-5 poly contact'),
    (44, 'm1', 34, 63, 44, 66, 'y: jog into the pMOS contact'),
    (45, 'm1', 44, 51, 49, 57, 'clk pin pad 5 x 6 (on the col-4 poly contact)'),
    (46, 'm1', 40, 31, 44, 41, 'qb9: up from the nMOS contact'),
    (47, 'm1', 40, 38, 62, 41, 'qb9: horizontal'),
    (48, 'm1', 59, 41, 62, 66, 'qb9: vertical'),
    (49, 'm1', 56, 63, 62, 66, 'qb9: join to the pMOS contact'),
]
LABELS = [('d', 9, 34, 14, 40), ('clk', 44, 51, 49, 57), ('qb9', 59, 48, 62, 54),
          ('vdd', 0, 86, 66, 94), ('gnd', 0, 0, 66, 8)]          # port order = tspc11 order without q
CELLS_SP = os.path.join(HERE, '../../../../04_spice/cla4/lib/cells_4f.sp')
DIMS = [('v', W + 3, 0, 94, 'H = 94'), ('v', W + 3, 11, 31, 'Wn 20'), ('v', -2, 11, 21, 'MN1 10'),
        ('v', W + 3, 43, 83, 'Wp 40'), ('v', W + 9, 63, 83, 'Wp 20'), ('v', -2, 0, 8, 'rail 8'), ('v', -2, 86, 94, 'rail 8'),
        ('h', -4, 0, 66, 'cell width W = 66'), ('h', 88, 19, 47, 'clk poly bridge y 3-5'),
        ('h', 36.5, 60, 66, 'diff to edge 6')]

def ref_9t(path):
    """the tspc9 reference = .subckt tspc11 of cells_4f.sp minus XMPO/XMNO, ports d clk qb9 vdd gnd (temp file)"""
    t = open(CELLS_SP).read().splitlines()
    i = next(k for k, l in enumerate(t) if l.startswith('.subckt tspc11 '))
    j = next(k for k in range(i, len(t)) if t[k].startswith('.ends'))
    body = [l for l in t[i + 1:j] if not re.match(r'XMP?NO|XMPO', l)]
    open(path, 'w').write('.subckt tspc9 d clk qb9 vdd gnd\n' + '\n'.join(body) + '\n.ends tspc9\n')

if __name__ == '__main__':
    ref = os.path.join(tempfile.mkdtemp(), 'tspc9_ref_from_cells_4f.sp'); ref_9t(ref)
    A = pr.analyse('tspc9', RECTS, LABELS, W, H, ref, 'tspc9')
    out = os.path.join(HERE, 'tspc9_plan_checks.txt')
    pr.write_checks('tspc9', A, RECTS, LABELS, W, H, out, ref)
    t = open(out).read().replace('Step 5D', 'Step 5F-T', 1).replace(ref, 'cells_4f.sp tspc11 minus XMPO/XMNO (temporary reference)')
    t = re.sub(r'\.subckt tspc9 in cells_4f\.sp lines \d+-\d+ \(md5 \w+\)',
               '.subckt tspc9 = .subckt tspc11 of cells_4f.sp without XMPO/XMNO (temporary reference written by ref_9t)', t)
    open(out, 'w').write(t)
    pr.plan_fig('tspc9', RECTS, LABELS, W, H, os.path.join(HERE, 'tspc9_plan_dimensioned.png'), DIMS,
                'nMOS: x|d|gnd|clk|s2|x|y   qb9|clk|s3|y|gnd     pMOS: vdd|d|s1|clk|x   y|clk|vdd|y|qb9')
    print(t.splitlines()[-1])

#!/usr/bin/env python3
"""Step 5E AOI21/OAI21 (derived from gate_scripts/make_gate_layout_fig.py, unchanged): draw the layout exactly as saved by Magic (run1_draw/magic/<cell>.mag) with the contact cuts
Magic generated (run1_draw/magic/<cell>.cif). Bhargav Sai N, 2025102032. This is a picture of the saved
files, not a Magic screenshot. Run in the container (needs matplotlib). Usage: make_gate_layout_fig.py <cell> <cell>.mag <cell>.cif out.png"""
import sys, re
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
cell, mag, cif, out = sys.argv[1:5]
STY = {'pwell': ('#f4e6a1', None, 1), 'nwell': ('#cfe8c6', None, 1),
       'ndiffusion': ('#4caf50', None, 3), 'pdiffusion': ('#c08a3e', None, 3),
       'ntransistor': ('#2e7d32', None, 4), 'ptransistor': ('#8d5a1c', None, 4),
       'ndcontact': ('#4caf50', None, 3), 'pdcontact': ('#c08a3e', None, 3),
       'psubstratepcontact': ('#e0a96d', None, 3), 'nsubstratencontact': ('#81c784', None, 3),
       'polysilicon': ('#e53935', None, 5), 'polycontact': ('#e53935', None, 5),
       'metal1': ('#5c8fd6', None, 6)}
rects, labels, sec = [], [], None
for l in open(mag):
    s = l.split()
    if not s: continue
    if s[0] == '<<': sec = s[1]; continue
    if s[0] == 'rect' and sec in STY: rects.append((sec, *map(int, s[1:5])))
    if s[0] == 'rlabel': labels.append((s[-1], *map(int, s[2:6])))
fig, ax = plt.subplots(figsize=(7.2, 14))
for sec, x1, y1, x2, y2 in sorted(rects, key=lambda r: STY[r[0]][2]):
    c, _, z = STY[sec]
    a = 0.45 if sec == 'metal1' else (0.9 if 'well' not in sec else 1)
    ax.add_patch(Rectangle((x1, y1), x2 - x1, y2 - y1, fc=c, ec='k' if 'contact' in sec else 'none', lw=0.6, alpha=a, zorder=z))
# metal1 also covers every contact tile (stacked type); draw its outline
for sec, x1, y1, x2, y2 in rects:
    if sec == 'metal1':
        ax.add_patch(Rectangle((x1, y1), x2 - x1, y2 - y1, fc='none', ec='#1f4e99', lw=0.5, zorder=7))
txt = open(cif).read(); scale = 1.0; layer = None; ncut = 0
for st in txt.split(';'):
    st = st.strip()
    m = re.match(r'DS\s+\d+\s+(\d+)\s+(\d+)', st)
    if m: scale = int(m.group(1)) / int(m.group(2)); continue
    m = re.match(r'L\s+(\w+)', st)
    if m: layer = m.group(1); continue
    m = re.match(r'B\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)', st)
    if m and layer in ('CCA', 'CCP'):
        L, W, cx, cy = (int(v) * scale / 9 for v in m.groups())
        ax.add_patch(Rectangle((cx - L/2, cy - W/2), L, W, fc='black', zorder=8)); ncut += 1
for n, x1, y1, x2, y2 in labels:
    ax.text((x1 + x2) / 2, (y1 + y2) / 2, n, ha='center', va='center', fontsize=11, weight='bold', zorder=9,
            bbox=dict(fc='white', ec='none', alpha=0.7, pad=1))
Wc = max(r[3] for r in rects)
ax.set_xlim(-2, Wc + 2); ax.set_ylim(-2, 96); ax.set_aspect('equal')
ax.set_xticks(range(0, Wc + 1, 4)); ax.set_yticks(range(0, 95, 10)); ax.grid(lw=0.2)
ax.set_xlabel('x (lambda, 1 lambda = 0.09 um)'); ax.set_ylabel('y (lambda)')
for gx, g in ((12, 'B'), (20, 'A'), (28, 'C')):
    ax.text(gx, 88.5, g, ha='center', va='bottom', fontsize=12, weight='bold', color='#b71c1c', zorder=9)
ax.set_title(f'Bhargav 2025102032\nStep 5E {cell.upper()} as saved by Magic ({cell}.mag)\n{Wc} x 94 lambda, {ncut} generated cuts (black)', fontsize=10)
from matplotlib.patches import Patch
ax.legend(handles=[Patch(fc=STY[k][0], label=n) for k, n in
          [('pwell', 'p-well'), ('nwell', 'n-well'), ('ndiffusion', 'ndiff / ndc'), ('pdiffusion', 'pdiff / pdc'),
           ('ntransistor', 'nMOS gate'), ('ptransistor', 'pMOS gate'), ('polysilicon', 'poly / pc'), ('metal1', 'metal1')]],
          loc='upper center', bbox_to_anchor=(0.5, -0.05), ncol=2, fontsize=8)
plt.tight_layout(); plt.savefig(out, dpi=150)
print('cuts drawn:', ncut, 'rects:', len(rects))

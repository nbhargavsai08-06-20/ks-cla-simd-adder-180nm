#!/usr/bin/env python3
"""Step 5I (Bhargav Sai N, 2025102032): the three CLA4 sub-blocks (PG, carry, sum) cut out of the accepted Step 5G
layout as stand-alone Magic cells, so each block can be DRC'd, LVS'd and simulated on its own (handout Q3/Q5).
For each block: the block's cell instances keep their exact Step 5G position and orientation; every Step 5G parent
route shape of a net that touches a block cell is kept, clipped to the block's rows and x span (contacts only if
fully inside); n-well, p-well and both rails are painted continuously along each row; boundary nets become ports.
Inputs (read only): 05_magic/step5g_cla4/data_rev1/place_5f_g18.json, gen_rev1/paint_list.json, 04_spice/cla4/lib.
Usage: gen_blocks.py <out dir>"""
import json, os, re, sys
H = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
S5G = os.path.join(H, '05_magic', 'step5g_cla4'); LIB = os.path.join(H, '04_spice', 'cla4', 'lib')
OUT = sys.argv[1]; os.makedirs(OUT, exist_ok=True)
P = json.load(open(os.path.join(S5G, 'data_rev1', 'place_5f_g18.json'))); pl = P['place']
SH = json.load(open(os.path.join(S5G, 'gen_rev1', 'paint_list.json')))['shapes']
ROWY = {'R1': 376, 'R2': 282, 'R3': 188, 'R4': 94, 'R5': 0}
FLIP = {'R1': True, 'R2': False, 'R3': True, 'R4': False, 'R5': True}
BLK = {'pg':    ['XG1', 'XG2', 'XG3', 'XG4', 'XP1', 'XP2', 'XP3', 'XP4', 'XCI'],
       'carry': ['XG10', 'XG21', 'XP21', 'XG32', 'XP32', 'XG43', 'XP43', 'XG20', 'XG30', 'XG41', 'XP41', 'XG40'],
       'sum':   ['XS0n', 'XS0o', 'XS1n', 'XS1o', 'XS2n', 'XS2o', 'XS3n', 'XS3o']}
ROUTE_ROWS = {'sum': ['R3', 'R4']}   # sum: keep the pb3/pb4 input wiring that joins in the R3 channel
TOP_PORTS = {'a0', 'a1', 'a2', 'a3', 'b0', 'b1', 'b2', 'b3', 'cin', 'clk', 'q0', 'q1', 'q2', 'q3', 'qc', 's0', 's1', 's2', 's3', 'c4'}
PINS = {'inv': ['in', 'out'], 'nand2': ['a', 'b', 'y'], 'nor2': ['a', 'b', 'y'], 'aoi21': ['a', 'b', 'c', 'y'], 'oai21': ['a', 'b', 'c', 'y']}
OUTPIN = {'inv': 'out', 'nand2': 'y', 'nor2': 'y', 'aoi21': 'y', 'oai21': 'y'}
CONTACT = {'m2c', 'm3c'}
# --- cell library (for the flat LVS reference)
src = {}; cur = None
for ln in open(os.path.join(LIB, 'cells_4f.sp')):
    s = ln.split()
    if not s or s[0].startswith('*'): continue
    if s[0].lower() == '.subckt': cur = s[1]; src[cur] = dict(ports=[x for x in s[2:] if '=' not in x], body=[]); continue
    if s[0].lower() == '.ends': cur = None; continue
    if cur: src[cur]['body'].append(s)
def wval(e): return int(re.fullmatch(r'W=\{(\d+)\*lambda\}', e).group(1)) * 0.09
summary = {}
for blk, cells in BLK.items():
    rows = sorted({pl[c]['row'] for c in cells}, key=lambda r: ROWY[r])
    rr = ROUTE_ROWS.get(blk, rows)
    y0 = min(ROWY[r] for r in rr); y1 = max(ROWY[r] for r in rr) + 94
    x0 = min(pl[c]['x'] for c in cells) - 6; x1 = max(pl[c]['x'] + pl[c]['w'] for c in cells) + 6
    gx = x0 - 8 if len(rows) > 1 else x0     # two cell rows: room for a metal2 gnd strap joining both gnd rails
    nets = {}; [nets.setdefault(n, []).append(c) for c in cells for n in pl[c]['conn'].values()]
    other = {n for c, v in pl.items() if c not in cells for n in v['conn'].values()}
    ports = sorted(n for n in nets if n in other or n in TOP_PORTS)
    ins = sorted(n for n in ports if not any(pl[c]['conn'][OUTPIN[pl[c]['type']]] == n for c in cells))
    outs = sorted(n for n in ports if n not in ins)
    # --- top cell with child uses (same transforms as gen_layout.py)
    m = ['magic', 'tech scmos', 'timestamp 0']
    for n in sorted(cells):
        v = pl[n]; X, Y = v['x'], v['y']; tr = f'1 0 {X} 0 -1 {Y + 94}' if v['flip'] else f'1 0 {X} 0 1 {Y}'
        m += [f"use {v['type']}  {n}", f'transform {tr}', f"box 0 0 {v['w']} 94"]
    m += ['<< end >>']; open(os.path.join(OUT, f'{blk}_top.mag'), 'w').write('\n'.join(m) + '\n')
    S = []
    for r in rows:   # wells and rails, continuous over the block span
        yb = ROWY[r]; fl = FLIP[r]
        nw = (yb, yb + 57) if fl else (yb + 37, yb + 94); pw = (yb + 57, yb + 94) if fl else (yb, yb + 37)
        gy = (yb + 86, yb + 94) if fl else (yb, yb + 8); vy = (yb, yb + 8) if fl else (yb + 86, yb + 94)
        S += [('nwell', (gx, nw[0], x1, nw[1]), None), ('pwell', (gx, pw[0], x1, pw[1]), None),
              ('metal1', (gx, gy[0], x1, gy[1]), 'gnd'), ('metal1', (gx, vy[0], x1, vy[1]), 'vddc')]
    if gx != x0:
        gys = sorted((ROWY[r] + 86 if FLIP[r] else ROWY[r]) for r in rows)
        for g in gys: S.append(('m2c', (gx + 1, g + 1, gx + 6, g + 6), 'gnd'))
        S.append(('metal2', (gx + 1, gys[0] + 1, gx + 6, gys[-1] + 6), 'gnd'))
    kept = dropped = 0
    for lay, rc, net, why in SH:
        if lay in ('nwell', 'pwell') or 'rail fill' in why: continue
        if net not in nets and net not in ('vddc', 'gnd'): continue
        a, b, c, d = rc
        if lay in CONTACT:
            if a >= x0 and c <= x1 and b >= y0 and d <= y1: S.append((lay, tuple(rc), net)); kept += 1
            else: dropped += 1
            continue
        ca, cb, cc, cd = max(a, x0), max(b, y0), min(c, x1), min(d, y1)
        if cc <= ca or cd <= cb: dropped += 1; continue
        if (cc - ca < 3 and c - a >= 3) or (cd - cb < 3 and d - b >= 3): dropped += 1; continue
        S.append((lay, (ca, cb, cc, cd), net)); kept += 1
    # --- labels: ports (and supplies) on a kept metal shape of the net, preferring the block edge
    lab = {}; miss = []
    for p in ports + ['vddc', 'gnd']:
        cand = [(l, r) for l, r, n in S if n == p and l.startswith('metal')]
        if not cand: miss.append(p); continue
        edge = [(l, r) for l, r in cand if r[1] == y0 or r[3] == y1 or r[0] in (x0, gx) or r[2] == x1]
        l, r = (edge or sorted(cand, key=lambda t: -int(t[0][-1])))[0]
        lab[p] = (l, r)
    t = [f'# {blk}_paint.tcl - GENERATED by gen_blocks.py (Bhargav Sai N, 2025102032): {len(S)} shapes, {len(lab)} labels']
    for l, r, n in S: t.append(f'box values {r[0]} {r[1]} {r[2]} {r[3]}; paint {l}')
    for p, (l, r) in lab.items(): t.append(f'box values {r[0]} {r[1]} {r[2]} {r[3]}; label {p} center {l}; port make')
    open(os.path.join(OUT, f'{blk}_paint.tcl'), 'w').write('\n'.join(t) + '\n')
    # --- flat LVS reference + pre-layout block subcircuit (cells_4f)
    dev = []
    for c in cells:
        v = pl[c]; ty = v['type']; mp = dict(zip(src[ty]['ports'], [v['conn'][k] for k in PINS[ty]] + ['vddc', 'gnd']))
        for s in src[ty]['body']:
            if not s[0].upper().startswith('X'): continue
            dev.append((f'M{c}_{s[0]}', [mp.get(a, f'{c}_{a}') for a in s[1:5]], s[5], wval(s[6])))
    o = [f'* {blk}_ref.spice - GENERATED by gen_blocks.py: flat reference of the {blk} block (Bhargav Sai N, 2025102032)',
         f'.subckt {blk}_top ' + ' '.join(ports + ['vddc', 'gnd'])]
    o += [f'{nm} {" ".join(n)} {ty} w={w:.2f}u l=0.18u' for nm, n, ty, w in dev] + [f'.ends {blk}_top']
    open(os.path.join(OUT, f'{blk}_ref.spice'), 'w').write('\n'.join(o) + '\n')
    pre = [f'* {blk}_pre.spice - pre-layout {blk} block from 04_spice/cla4/lib/cells_4f.sp (Bhargav Sai N, 2025102032)',
           f'.subckt {blk}_top ' + ' '.join(ports + ['vddc', 'gnd'])]
    pre += [f"{c} {' '.join(pl[c]['conn'][k] for k in PINS[pl[c]['type']])} vddc gnd {pl[c]['type']}" for c in cells] + [f'.ends {blk}_top']
    open(os.path.join(OUT, f'{blk}_pre.spice'), 'w').write('\n'.join(pre) + '\n')
    summary[blk] = dict(cells=cells, bbox=[gx, y0, x1, y1], cell_rows=rows, route_rows=rr, ports=ports, inputs=ins, outputs=outs,
                        internal=sorted(n for n in nets if n not in ports), shapes=len(S), kept=kept, dropped=dropped,
                        missing_labels=miss, devices=len(dev), nfet=sum(d[2] == 'nfet' for d in dev))
    print(f'{blk}: {len(cells)} cells, bbox {gx},{y0} {x1},{y1} ({x1-gx}x{y1-y0} lambda), {len(dev)} devices, '
          f'in {ins}, out {outs}, shapes {len(S)} (dropped {dropped}), missing labels {miss}')
json.dump(summary, open(os.path.join(OUT, 'blocks.json'), 'w'), indent=1)
print('RESULT: OK' if not any(v['missing_labels'] for v in summary.values()) else 'RESULT: CHECK missing labels')

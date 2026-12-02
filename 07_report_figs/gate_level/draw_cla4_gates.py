#!/usr/bin/env python3
"""Gate-level diagram of the 4-bit Kogge-Stone CLA core (Bhargav Sai N, 2025102032).
Drawn from 04_spice/cla4/lib/cla4_core.sp (25 gates, 146 transistors). Output: cla4_gate_level.png/.svg/.pdf"""
import numpy as np, matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.path import Path
from matplotlib.patches import PathPatch, Circle, Polygon
INK = '#16202b'
fig, ax = plt.subplots(figsize=(20, 13)); ax.set_aspect('equal'); ax.axis('off')
G = {}      # name -> dict(type, x, y, pins{pin:(x,y)}, out(x,y), box)
def bez_and(x0, y0, w, h):
    r = h / 2; v = [(x0, y0 - r), (x0 + w - r, y0 - r)]
    k = 0.5523 * r; xc = x0 + w - r
    verts = [(x0, y0 - r), (xc, y0 - r), (xc + k, y0 - r), (xc + r, y0 - k), (xc + r, y0),
             (xc + r, y0 + k), (xc + k, y0 + r), (xc, y0 + r), (x0, y0 + r), (x0, y0 - r)]
    codes = [Path.MOVETO, Path.LINETO, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.LINETO, Path.CLOSEPOLY]
    return Path(verts, codes), (x0 + w, y0)
def bez_or(x0, y0, w, h, xor=False):
    r = h / 2
    verts = [(x0, y0 + r), (x0 + 0.45 * w, y0 + r), (x0 + 0.85 * w, y0 + 0.6 * r), (x0 + w, y0),
             (x0 + 0.85 * w, y0 - 0.6 * r), (x0 + 0.45 * w, y0 - r), (x0, y0 - r),
             (x0 + 0.28 * w, y0 - 0.4 * r), (x0 + 0.28 * w, y0 + 0.4 * r), (x0, y0 + r)]
    codes = [Path.MOVETO, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CURVE4]
    return Path(verts, codes), (x0 + w, y0)
def shape(p, fc='white'): ax.add_patch(PathPatch(p, fc=fc, ec=INK, lw=1.4, zorder=3))
def bubble(x, y, r=0.07):
    ax.add_patch(Circle((x + r, y), r, fc='white', ec=INK, lw=1.3, zorder=4)); return (x + 2 * r, y)
def lead(p, q): ax.plot([p[0], q[0]], [p[1], q[1]], color=INK, lw=1.2, zorder=2)
COL = {'nand2': '#e6eef8', 'nor2': '#e3f3ea', 'oai21': '#fbf0d9', 'aoi21': '#f3e6f8', 'inv': '#eeeeee', 'xnor2c': '#fde8e8', 'xor2c': '#fde8e8'}
def gate(name, typ, x, y, ins, out, label=None, above=False):
    fc = COL[typ]; pins = {}; w, h = 0.9, 0.7
    x0 = x - w / 2
    if typ in ('nand2', 'nor2', 'xnor2c', 'xor2c'):
        if typ == 'nand2': p, o = bez_and(x0, y, w, h)
        else: p, o = bez_or(x0, y, w, h)
        shape(p, fc)
        if typ in ('xor2c', 'xnor2c'):
            ax.add_patch(PathPatch(Path([(x0 - 0.12, y + h / 2), (x0 + 0.16, y + 0.14), (x0 + 0.16, y - 0.14), (x0 - 0.12, y - h / 2)],
                         [Path.MOVETO, Path.CURVE4, Path.CURVE4, Path.CURVE4]), fc='none', ec=INK, lw=1.4, zorder=3))
        if typ != 'xor2c': o = bubble(*o)
        xin = x0 - 0.3
        for pn, dy in zip(('A', 'B'), (0.18, -0.18)):
            xi = x0 + (0.12 if typ != 'nand2' else 0); lead((xin, y + dy), (xi, y + dy)); pins[pn] = (xin, y + dy)
        bb = (x0 - 0.3, y - h / 2, x0 + w + 0.2, y + h / 2)
    elif typ == 'inv':
        ax.add_patch(Polygon([(x0, y + 0.3), (x0, y - 0.3), (x0 + 0.6, y)], closed=True, fc=fc, ec=INK, lw=1.4, zorder=3))
        o = bubble(x0 + 0.6, y); lead((x0 - 0.3, y), (x0, y)); pins['A'] = (x0 - 0.3, y); bb = (x0 - 0.3, y - 0.3, x0 + 0.8, y + 0.3)
    else:   # aoi21 / oai21: small first-stage gate (a, b) + second stage with c
        h1, w1 = 0.5, 0.55; xs = x0 - 0.2
        p1, o1 = (bez_and if typ == 'aoi21' else bez_or)(xs, y + 0.2, w1, h1); shape(p1, fc)
        x2 = x0 + 0.5
        p2, o2 = (bez_or if typ == 'aoi21' else bez_and)(x2, y, 0.75, 0.75); shape(p2, fc)
        lead(o1, (x2 + (0.12 if typ == 'aoi21' else 0), y + 0.2))
        o = bubble(*o2); xin = xs - 0.3
        for pn, yy in (('a', y + 0.32), ('b', y + 0.08)):
            lead((xin, yy), (xs + (0.08 if typ == 'oai21' else 0), yy)); pins[pn] = (xin, yy)
        lead((xin, y - 0.22), (x2 + (0.12 if typ == 'aoi21' else 0), y - 0.22)); pins['c'] = (xin, y - 0.22)
        bb = (xin, y - 0.4, o[0], y + 0.5)
    o2 = (o[0] + 0.12, o[1]); lead(o, o2)
    ax.text(x + (0.35 if above else 0), (y + 0.62) if above else (y - (0.62 if typ in ('aoi21', 'oai21') else 0.5)), label or f'{name}\n{typ.upper().replace("2C", "2")}', ha='center', va='bottom' if above else 'top', fontsize=7.2, color='#56636f', zorder=5)
    G[name] = dict(pins=pins, out=o2, ins=ins, net=out, bb=bb)
# ---------------- placement (columns by level, one row per bit) ----------------
ROW = {'cin': 14.2, 0: 11.0, 1: 7.6, 2: 4.2, 3: 0.8}
X = dict(L0a=2.2, L0b=4.2, L1=7.6, L2=11.0, L3=14.2, S=17.2)
for i in range(4):
    yb = ROW[i]
    gate(f'XG{i+1}', 'nand2', X['L0a'], yb + 0.5, {'A': f'qa{i}', 'B': f'qb{i}'}, f'gb{i+1}', above=True)
    gate(f'XP{i+1}', 'oai21', X['L0b'], yb - 0.45, {'a': f'qa{i}', 'b': f'qb{i}', 'c': f'gb{i+1}'}, f'pb{i+1}')
gate('XCI', 'inv', X['L0b'], ROW['cin'], {'A': 'qcin'}, 'cinb')
gate('XG10', 'oai21', X['L1'], ROW[0], {'a': 'pb1', 'b': 'cinb', 'c': 'gb1'}, 'g10')
for i, (g, p) in enumerate([('XG21', 'XP21'), ('XG32', 'XP32'), ('XG43', 'XP43')], start=1):
    yb = ROW[i]
    gate(g, 'oai21', X['L1'], yb + 0.55, {'a': f'pb{i+1}', 'b': f'gb{i}', 'c': f'gb{i+1}'}, 'g' + g[2:], above=True)
    gate(p, 'nor2', X['L1'], yb - 0.75, {'A': f'pb{i+1}', 'B': f'pb{i}'}, 'p' + p[2:])
gate('XG20', 'aoi21', X['L2'], ROW[1], {'a': 'p21', 'b': 'qcin', 'c': 'g21'}, 'c2b')
gate('XG30', 'aoi21', X['L2'], ROW[2], {'a': 'g10', 'b': 'p32', 'c': 'g32'}, 'c3b')
gate('XG41', 'aoi21', X['L2'], ROW[3] + 0.55, {'a': 'g21', 'b': 'p43', 'c': 'g43'}, 'g41b', above=True)
gate('XP41', 'nand2', X['L2'], ROW[3] - 0.75, {'A': 'p43', 'B': 'p21'}, 'p41b')
gate('XG40', 'oai21', X['L3'], ROW[3], {'a': 'p41b', 'b': 'cinb', 'c': 'g41b'}, 'c4')
for i, (typ, c) in enumerate([('xnor2c', 'qcin'), ('xnor2c', 'g10'), ('xor2c', 'c2b'), ('xor2c', 'c3b')]):
    gate(f'XS{i}', typ, X['S'], ROW[i] + 0.4, {'A': c, 'B': f'pb{i+1}'}, f's{i}')
# primary inputs
SRC = {}
for i in range(4):
    SRC[f'qa{i}'] = (0.2, ROW[i] + 0.25); SRC[f'qb{i}'] = (0.2, ROW[i] - 0.25)
SRC['qcin'] = (0.2, ROW['cin'])
for n, g in G.items(): SRC[g['net']] = g['out']
for n, (x, y) in SRC.items():
    if n.startswith('q'):
        ax.text(x - 0.1, y, n.replace('q', '').replace('cin', 'Cin').replace('a', 'a').upper() if False else {'qcin': 'Cin'}.get(n, n[1:]), ha='right', va='center', fontsize=10, fontweight='bold')
# ---------------- routing ----------------
boxes = [g['bb'] for g in G.values()]
def hits(y, xa, xb):
    lo, hi = min(xa, xb), max(xa, xb)
    return any(b[1] - 0.05 <= y <= b[3] + 0.05 and b[0] < hi - 1e-6 and b[2] > lo + 1e-6 for b in boxes)
segH = []   # (y, x0, x1, net)
def free(y, x0, x1, net):
    for (yy, a, b, n) in segH:
        if n != net and abs(yy - y) < 0.06 and a < x1 and b > x0: return False
    return not hits(y, x0, x1)
chan_use = {}
def chan_x(xg, side, key):
    k = chan_use.setdefault((round(xg, 2), side), {})
    if key not in k: k[key] = len(k)
    return xg + (0.22 + 0.13 * k[key]) * (1 if side == 'R' else -1)
NETCOL = {}
pal = ['#1f5fa8', '#b5651d', '#17794a', '#9a4fc4', '#c0392b', '#1c9a8c', '#7f6000', '#d35400', '#2c3e50', '#8e44ad', '#16a085', '#c2185b']
def col(net):
    if net not in NETCOL: NETCOL[net] = pal[len(NETCOL) % len(pal)]
    return NETCOL[net]
TRACKS = sorted([y + d for y in (ROW['cin'] - 1.5, ROW[0] - 1.5, ROW[1] - 1.5, ROW[2] - 1.5, ROW[3] - 1.5, ROW['cin'] + 1.0) for d in np.arange(-0.36, 0.37, 0.12)])
def wire(pts, net, lw=1.1):
    xs, ys = zip(*pts); ax.plot(xs, ys, color=col(net), lw=lw, zorder=1, solid_joinstyle='miter')
LOCAL = lambda gname, net: gname.startswith(('XG1','XG2','XG3','XG4','XP1','XP2','XP3','XP4','XCI')) and (net.startswith('q') or net.startswith('gb')) and len(gname) == 3
for gname, g in G.items():
    for pin, net in g['ins'].items():
        xd, yd = g['pins'][pin]
        if LOCAL(gname, net):
            xs, ys = SRC[net]
            if net.startswith('gb'):      # NAND output down to the OAI21 c pin
                xj = xs + 0.15; wire([(xs, ys), (xj, ys), (xj, yd), (xd, yd)], net, 1.3)
            else:
                xb = chan_x(xd, 'L', (net, gname, pin)) - (0.0 if gname.startswith('XG') else 0.9)
                wire([(xs, ys), (xb, ys), (xb, yd), (xd, yd)], net, 1.3)
        else:
            ax.plot([xd - 0.18, xd], [yd, yd], color=col(net), lw=1.3)
            ax.text(xd - 0.2, yd, net, ha='right', va='center', fontsize=8.3, color=col(net), fontweight='bold', zorder=6,
                    bbox=dict(boxstyle='round,pad=0.12', fc='white', ec=col(net), lw=0.6))
# net names at each driver
for n, (x, y) in SRC.items():
    if not n.startswith('q'):
        ax.text(x + 0.05, y + 0.08, n, fontsize=8.5, color=col(n), fontweight='bold', zorder=6)
# outputs
for i in range(4):
    x, y = G[f'XS{i}']['out']; ax.plot([x, 19.4], [y, y], color=INK, lw=1.2); ax.text(19.5, y, f's{i}', va='center', fontsize=11, fontweight='bold')
x, y = G['XG40']['out']; ax.plot([x, x + 0.3, x + 0.3, 19.4], [y, y, y - 1.0, y - 1.0], color=INK, lw=1.2); ax.text(19.5, y - 1.0, 'c4 (Cout)', va='center', fontsize=11, fontweight='bold')
# level headers
for lab, xx in [('Level 0: g̅, p̅\nNAND2 + XNOR2 (OAI21 on the NAND)\ncomplemented out', 3.1), ('Level 1\nOAI21 (G), NOR2 (P)\ntrue out', X['L1']),
                ('Level 2\nAOI21 (G̅), NAND2 (P̅)\ncomplemented out', X['L2']), ('Level 3\nOAI21\nc4 true', X['L3']), ('Sum\nXNOR2 / XOR2 (10T)\ns = p ⊕ c', X['S'])]:
    ax.text(xx, 16.2, lab, ha='center', va='bottom', fontsize=9.5)
    ax.plot([xx, xx], [16.05, 15.8], color='#9aa5b1', lw=0.8)
ax.set_xlim(-1.2, 21.2); ax.set_ylim(-1.6, 17.8)
ax.set_title('Bhargav 2025102032 - 4-bit Kogge-Stone CLA core, gate level (25 gates, 146 transistors; from cla4_core.sp)', fontsize=13, pad=12)
ax.text(-1.0, -1.4, 'Inputs qa/qb/qcin are the input-register Q outputs. Overbar nets (gb, pb, cinb, c2b, c3b, g41b, p41b) are active-low. '
        'AOI21/OAI21 pins: a, b = inner AND/OR pair, c = single input. XNOR2 = NAND2 + OAI21 (10T); XOR2 = NOR2 + AOI21 (10T). '
        'At level 0 the g̅ NAND2 is shared with the p̅ XNOR2 (6T extra per bit).', fontsize=8.5, color='#56636f', wrap=True)
for ext in ('png', 'svg', 'pdf'): fig.savefig(f'cla4_gate_level.{ext}', dpi=170, bbox_inches='tight')
print('ok')

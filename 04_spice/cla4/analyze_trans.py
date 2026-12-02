"""analyze_trans.py - Step 4F (Bhargav 2025102032): tabulate the NGSPICE .meas results of a
transition testbench (L_ launch-Q crossings, O_ last core-output crossings, F_ first crossings,
R_ registered-output crossings, GX/GN glitch extremes). Arithmetic only: every time comes
from the ngspice log. Run from 04_spice/cla4:
   python3 analyze_trans.py logs/cla4_tpd_tb.log tpd_sequence.json
"""
import re, sys, json
sys.path.insert(0, ".")
from gen4f import inbits, expect, fields, INS, OUTS
log, sj = sys.argv[1], sys.argv[2]
J = json.load(open(sj)); seq, per = J["seq"], J["per"]; names = dict((k, n) for k, n in J.get("info", []))
M = {}
for l in open(log):
    m = re.match(r"^(\w+)\s+=\s+([-+\d.eE]+)", l)
    if m: M[m.group(1).lower()] = float(m.group(2))
rows = []
for k in range(1, len(seq) - 1):
    u, v = seq[k - 1], seq[k]
    if u == v: continue
    e = (k + 0.5) * per
    ch = [n for n in INS if inbits(u)[n] != inbits(v)[n]]
    L = {n: M.get(f"l_{k}_{n}") for n in ch}
    if any(x is None for x in L.values()): print("missing launch", k, L); continue
    tl = max(L.values()); nl = max(L, key=L.get)
    for o in OUTS:
        eu, ev = expect(u)[o], expect(v)[o]
        if eu == ev: continue
        to, tf, tr = M.get(f"o_{k}_{o}"), M.get(f"f_{k}_{o}"), M.get(f"r_{k}_{o}")
        rows.append(dict(k=k, name=names.get(k, ""), frm=u, to=v, launch=nl, nlaunch=len(ch), out=o,
                         dir="LH" if ev else "HL", tcq_in=(L[nl] - e) * 1e12, tpd=(to - tl) * 1e12,
                         tpd_first=(tf - tl) * 1e12, clk_to_core=(to - e) * 1e12,
                         tcq_out=(tr - (e + per)) * 1e12 if tr else None,
                         slack=((e + per) - to) * 1e12))
gl = []
for k in range(1, len(seq) - 1):
    for o in OUTS:
        gx, gn = M.get(f"gx_{k}_{o}"), M.get(f"gn_{k}_{o}")
        if gx is None: continue
        lvl = expect(seq[k])[o]
        dev = (1.8 - gn) if lvl else gx
        gl.append((dev, k, o, lvl, gn if lvl else gx))
def fmt(v): a, b, c = fields(v); return f"{a:04b}/{b:04b}/{c}"
print(f"{'k':>3} {'vector':8s} {'from A/B/Cin':>14s} -> {'to':14s} {'launch':6s} {'out':3s} {'dir':3s} {'tCQ,in':>7s} {'tpd':>7s} {'tpd1st':>7s} {'CLK->D':>7s} {'tCQ,out':>7s}")
for r in rows:
    print(f"{r['k']:3d} {r['name']:8s} {fmt(r['frm']):>14s} -> {fmt(r['to']):14s} {r['launch']:6s} {r['out']:3s} {r['dir']:3s} "
          f"{r['tcq_in']:7.2f} {r['tpd']:7.2f} {r['tpd_first']:7.2f} {r['clk_to_core']:7.2f} {(r['tcq_out'] or float('nan')):7.2f}")
w = max(rows, key=lambda r: r["tpd"]); wc = max(rows, key=lambda r: r["clk_to_core"])
print(f"WORST_TPD {w['tpd']:.2f} ps k={w['k']} {w['name']} {fmt(w['frm'])}->{fmt(w['to'])} launch={w['launch']} out={w['out']} {w['dir']}")
print(f"WORST_CLK_TO_CORE {wc['clk_to_core']:.2f} ps k={wc['k']} {wc['name']} out={wc['out']} {wc['dir']} (tCQ,in {wc['tcq_in']:.2f} + tpd {wc['tpd']:.2f})")
mn = min(rows, key=lambda r: r["tpd_first"] + r["tcq_in"])
print(f"MIN_CLK_TO_FIRST_CROSS {mn['tpd_first']+mn['tcq_in']:.2f} ps k={mn['k']} out={mn['out']} {mn['dir']} launch={mn['launch']}")
if gl:
    g = max(gl); print(f"MAX_GLITCH_ON_STATIC_OUTPUT {g[0]:.3f} V deviation: k={g[1]} {g[2]} (static {g[3]}, extreme {g[4]:.3f} V)")
json.dump(rows, open(log.replace(".log", "_table.json"), "w"), indent=0)

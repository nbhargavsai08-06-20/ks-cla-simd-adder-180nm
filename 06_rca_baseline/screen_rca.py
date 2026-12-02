"""screen_rca.py - screening of the 511 random transitions of the RCA 512-vector run (Bhargav Sai N, 2025102032).
Same method as 04_spice/cla4/screen_func.py (read only, functions reused), applied to rca4_func_c0..c3_tb.raw.
Writes screen_top.json and screen_selected.json (8 slowest distinct transitions, re-measured at 1 ps later).
Run from 06_rca_baseline:  python3 screen_rca.py 4e-9
"""
import sys, os, json, importlib.util
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "04_spice", "cla4"))
from screen_func import read_raw, last_cross          # noqa: E402
from gen4f import perm512, inbits, expect, INS, OUTS, QIN   # noqa: E402
per = float(sys.argv[1]); full = perm512(); res = []
for c in range(4):
    D = read_raw(f"rca4_func_c{c}_tb.raw"); t = D["time"]
    seq = full[max(0, 128 * c - 1):128 * (c + 1)]
    vv = lambda node: D.get(f"v({node})", D.get(node))
    for k in range(1, len(seq)):
        u, v = seq[k - 1], seq[k]; e = (k + 0.5) * per
        ch = [n for n in INS if inbits(u)[n] != inbits(v)[n]]
        tl = [last_cross(t, vv(f"xdut.{QIN[n]}"), e, e + per) for n in ch]
        if not ch or None in tl: continue
        tlm = max(tl)
        for o in OUTS:
            if expect(u)[o] == expect(v)[o]: continue
            to = last_cross(t, vv(f"xdut.{o}"), e, e + per)
            res.append(((to - tlm) * 1e12, (to - e) * 1e12, k + max(0, 128 * c - 1), u, v, o))
res.sort(reverse=True)
print(f"screened {len(res)} changing-output events in 511 transitions")
for r in res[:15]:
    print(f"tpd {r[0]:7.1f} ps  CLK->D {r[1]:7.1f} ps  k={r[2]} {r[3]:03x}->{r[4]:03x} out={r[5]}")
json.dump([dict(tpd=r[0], clk2d=r[1], k=r[2], frm=r[3], to=r[4], out=r[5]) for r in res[:40]], open("screen_top.json", "w"))
sel, seen = [], set()
for r in res:
    if (r[3], r[4]) in seen: continue
    seen.add((r[3], r[4])); sel.append(dict(frm=r[3], to=r[4], name=f"S{len(sel)+1}", screen_tpd=round(r[0], 1), screen_out=r[5]))
    if len(sel) == 8: break
json.dump(sel, open("screen_selected.json", "w"), indent=1)

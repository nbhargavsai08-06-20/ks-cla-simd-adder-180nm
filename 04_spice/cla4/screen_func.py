"""screen_func.py - Step 4F (Bhargav 2025102032): SUPPLEMENTARY screening of the 511 random
transitions of the 512-vector functional run. Reads the ngspice binary raw file written by
cla4_func_tb.sp (5 ps max step), finds per cycle the last 0.9 V crossing of every changed
input-register Q and core output (linear interpolation), and ranks the transitions by
tpd = last output crossing - last launching-Q crossing. Not a reported delay: the slowest
transitions are re-measured with NGSPICE .meas at 1 ps in cla4_tpdscreen_tb.sp.
Run from 04_spice/cla4:  python3 screen_func.py 4e-9   (reads cla4_func_c0..c3_tb.raw)
"""
import sys, json, numpy as np
sys.path.insert(0, ".")
from gen4f import perm512, inbits, expect, INS, OUTS, QIN

def read_raw(fn):
    f = open(fn, "rb"); names = []; npts = nv = 0
    while True:
        l = f.readline().decode(errors="replace")
        if l.startswith("No. Variables:"): nv = int(l.split(":")[1])
        elif l.startswith("No. Points:"): npts = int(l.split(":")[1])
        elif l.startswith("Variables:"):
            for _ in range(nv): names.append(f.readline().decode().split()[1].lower())
        elif l.startswith("Binary:"): break
    d = np.fromfile(f, dtype="<f8", count=npts * nv).reshape(npts, nv)
    return {n: d[:, i] for i, n in enumerate(names)}

def last_cross(t, v, a, b, lvl=0.9):
    i0, i1 = np.searchsorted(t, a), np.searchsorted(t, b)
    s = v[i0:i1] - lvl; idx = np.nonzero(s[:-1] * s[1:] < 0)[0]
    if len(idx) == 0: return None
    j = i0 + idx[-1]; return t[j] + (t[j + 1] - t[j]) * (lvl - v[j]) / (v[j + 1] - v[j])

if __name__ == "__main__":
    per = float(sys.argv[1]); full = perm512(); res = []
    for c in range(4):
        D = read_raw(f"cla4_func_c{c}_tb.raw"); t = D["time"]
        seq = full[max(0, 128 * c - 1):128 * (c + 1)]
        def vv(node): return D.get(f"v({node})", D.get(node))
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
    byclk = sorted(res, key=lambda r: -r[1])[:5]
    for r in byclk: print(f"[by CLK->D] {r[1]:7.1f} ps tpd {r[0]:7.1f} k={r[2]} {r[3]:03x}->{r[4]:03x} out={r[5]}")

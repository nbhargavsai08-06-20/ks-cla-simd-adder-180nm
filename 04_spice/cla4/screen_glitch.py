"""screen_glitch.py - Step 4F (Bhargav 2025102032): SUPPLEMENTARY. Same screening as
screen_func.py, but for outputs whose logical value does NOT change: finds glitches that
cross 0.9 V and the time of their last crossing (settling of a static hazard). 5 ps raw data.
Run from 04_spice/cla4:  python3 screen_glitch.py 4e-9
"""
import sys, numpy as np
sys.path.insert(0, ".")
from gen4f import perm512, inbits, expect, INS, OUTS, QIN
from screen_func import read_raw, last_cross
per = float(sys.argv[1]); full = perm512(); res = []
for c in range(4):
    D = read_raw(f"cla4_func_c{c}_tb.raw"); t = D["time"]; seq = full[max(0, 128 * c - 1):128 * (c + 1)]
    for k in range(1, len(seq)):
        u, v = seq[k - 1], seq[k]; e = (k + 0.5) * per
        for o in OUTS:
            if expect(u)[o] != expect(v)[o]: continue
            to = last_cross(t, D[f"v(xdut.{o})"], e, e + per)
            if to is not None: res.append(((to - e) * 1e12, k + max(0, 128 * c - 1), u, v, o))
res.sort(reverse=True)
print(f"{len(res)} static-output glitches crossing 0.9 V in 511 transitions")
for r in res[:10]: print(f"CLK->last glitch crossing {r[0]:7.1f} ps  k={r[1]} {r[2]:03x}->{r[3]:03x} static out={r[4]}")

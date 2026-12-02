#!/usr/bin/env python3
"""Step 5D (same as the accepted Step 5C INV script), decision D5: write a NEW netlist in which only the extracted model names change,
nfet -> CMOSN and pfet -> CMOSP (the names in TSMC_180nm.txt), and prove it with a line diff
(Bhargav Sai N, 2025102032). The Magic output itself is only read. Usage: map_models.py in.spice out.spice"""
import sys, difflib

MAP = {'nfet': 'CMOSN', 'pfet': 'CMOSP'}
src, dst = sys.argv[1], sys.argv[2]
a = open(src).read().splitlines()
b, changed = [], 0
for l in a:
    s = l.split()
    if s and s[0][0] in 'Mm' and len(s) >= 6 and s[5] in MAP:
        s2 = s[:5] + [MAP[s[5]]] + s[6:]
        b.append(' '.join(s2)); changed += 1
    else:
        b.append(l)
open(dst, 'w').write('\n'.join(b) + '\n')
bad = 0
print(f'model-name mapping {src} -> {dst}')
for d in difflib.unified_diff(a, b, src, dst, lineterm='', n=0):
    print(d)
for x, y in zip(a, b):
    if x != y:
        sx, sy = x.split(), y.split()
        others = [i for i in range(max(len(sx), len(sy))) if i != 5 and (sx[i:i+1] != sy[i:i+1])]
        if others or MAP.get(sx[5]) != sy[5]:
            print('NOT ONLY A MODEL NAME CHANGE:', x, '|', y); bad += 1
if len(a) != len(b): bad += 1
print(f'RESULT: {"OK" if bad == 0 and changed > 0 else "FAIL"}, {changed} device line(s) changed, only field 6 (model name) differs')

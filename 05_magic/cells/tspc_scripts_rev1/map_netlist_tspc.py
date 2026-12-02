#!/usr/bin/env python3
"""Step 5F-T, decision D5: write a NEW simulation netlist from an extracted TSPC11 netlist (Bhargav Sai N, 2025102032).
NEW file, extends gate3_scripts_rev1/map_models_gate.py (unchanged). The Magic output itself is only read.
Edits, each proved by the line diff printed below (nothing else may change):
  1. model names nfet -> CMOSN, pfet -> CMOSP (the names in TSMC_180nm.txt)
  2. '.subckt tspc11_flat' -> '.subckt tspc11' (the name the Step 4E testbenches instantiate)
  3. the '.global Vdd Gnd' line is removed: the subckt has explicit vdd/gnd ports and explicit bulks, and a global
     Vdd would tie the 4E clock-only reference DUTs (on vddi0/vddi1) to vdd
  4. internal nets renamed to the reference names (s1 s2 s3 x y) with the unique device-match mapping written by
     compare_tspc.py, so that the 4E probes v(xdut.x) and v(xdut.y) find their nodes. Sub-nodes created by
     resistance extraction (name.suffix) are renamed on their base name.
Usage: map_netlist_tspc.py in.spice map.json out.spice"""
import sys, json, difflib, re

MAP = {'nfet': 'CMOSN', 'pfet': 'CMOSP'}
src, mapf, dst = sys.argv[1:4]
nm = json.load(open(mapf))
def rn(tok):
    if tok in nm: return nm[tok]
    base, dot, rest = tok.partition('.')
    if dot and base in nm: return nm[base] + '.' + rest
    return tok
a = open(src).read().splitlines()
b, cnt = [], dict(model=0, net=0, subckt=0, glob=0)
for l in a:
    s = l.split()
    if s and s[0].lower() == '.global':
        cnt['glob'] += 1; continue
    if s and s[0].lower() == '.subckt' and s[1] == 'tspc11_flat':
        b.append(' '.join(['.subckt', 'tspc11'] + s[2:])); cnt['subckt'] += 1; continue
    if s and s[0][0] in 'MmCcRr' and len(s) >= 4:
        nn = 4 if s[0][0] in 'Mm' else 2
        new = [rn(t) for t in s[1:1 + nn]]
        cnt['net'] += sum(1 for x, y in zip(s[1:1 + nn], new) if x != y)
        s2 = [s[0]] + new + s[1 + nn:]
        if s[0][0] in 'Mm' and len(s) >= 6 and s[5] in MAP: s2[5] = MAP[s[5]]; cnt['model'] += 1
        b.append(' '.join(s2) if s2 != s else l)
    else:
        b.append(l)
open(dst, 'w').write('\n'.join(b) + '\n')
print(f'netlist mapping {src} -> {dst}; internal-net map {nm}')
for d in difflib.unified_diff(a, b, src, dst, lineterm='', n=0): print(d)
# proof: removing the allowed edits from b must give back a
bad = 0
back = []
inv = {v: k for k, v in nm.items()}
def unrn(tok):
    if tok in inv: return inv[tok]
    base, dot, rest = tok.partition('.')
    if dot and base in inv: return inv[base] + '.' + rest
    return tok
ai = [l for l in a if not (l.split() and l.split()[0].lower() == '.global')]
for x, y in zip(ai, b):
    if x == y: continue
    sx, sy = x.split(), y.split()
    if sx[:2] == ['.subckt', 'tspc11_flat'] and sy[:2] == ['.subckt', 'tspc11'] and sx[2:] == sy[2:]: continue
    nn = 4 if sx[0][0] in 'Mm' else 2
    sy2 = [sy[0]] + [unrn(t) for t in sy[1:1 + nn]] + sy[1 + nn:]
    if sx[0][0] in 'Mm' and len(sx) >= 6: sy2[5] = {v: k for k, v in MAP.items()}.get(sy2[5], sy2[5])
    if sy2 != sx: print('NOT AN ALLOWED CHANGE:', x, '|', y); bad += 1
if len(ai) != len(b): bad += 1
ok = bad == 0 and cnt['model'] > 0 and cnt['subckt'] == 1
print(f'RESULT: {"OK" if ok else "FAIL"}, {cnt["model"]} model names, {cnt["net"]} net names, {cnt["subckt"]} subckt name, '
      f'{cnt["glob"]} .global line(s) removed; no other change')

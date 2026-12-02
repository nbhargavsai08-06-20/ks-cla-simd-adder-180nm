#!/usr/bin/env python3
"""Step 5H LVS / netlist checks (Bhargav Sai N, 2025102032), same checks as Step 5G check_lvs.py:
Netgen result, device counts layout = reference = pex, port order, probe nodes present.
Usage: check_lvs_5h.py <cell> <netgen.out> <lvs.spice> <ref.spice> <pex.spice> <port list, comma> <probe list, comma or ->"""
import re, sys
cell, ng, lvs, ref, pex, ports, probes = sys.argv[1:8]
ports = ports.split(','); probes = [] if probes == '-' else probes.split(',')
fails = 0
def P(ok, msg):
    global fails
    print(('PASS | ' if ok else 'FAIL | ') + msg); fails += not ok
t = open(ng).read()
P('match uniquely' in t and 'do not match' not in t.lower(), 'Netgen: "match uniquely" and no "do not match"')
def devs(f):
    c = {}; L = open(f).read().replace('\n+', ' ').splitlines()
    for l in L:
        s = l.split()
        if s and s[0][0] in 'Mm' and len(s) > 5: c[s[5]] = c.get(s[5], 0) + 1
    return c
dl, dr, dp = devs(lvs), devs(ref), devs(pex)
print(f'devices layout {dl} | reference {dr} | pex {dp}')
P(dl == dr, f'device counts equal ({sum(dl.values())} layout, {sum(dr.values())} reference)')
P(dl == dp, 'pex netlist has the same devices as the lvs netlist')
for f, nm in ((lvs, 'lvs'), (pex, 'pex')):
    txt = open(f).read().replace('\n+', ' ')
    m = re.search(r'^\.subckt\s+(\S+)\s+(.*)$', txt, re.M)
    got = m.group(2).split() if m else []
    P(m is not None and got == ports, f'{nm} .subckt {cell} port order = {len(ports)} ports ({" ".join(ports)})' + ('' if got == ports else f' GOT {got}'))
if probes:
    txt = open(pex).read().replace('\n+', ' ')
    nodes = set()
    for l in txt.splitlines():
        s = l.split()
        if not s: continue
        if s[0][0] in 'Mm': nodes.update(s[1:5])
        elif s[0][0] in 'Cc': nodes.update(s[1:3])
    miss = [p for p in probes if p not in nodes]
    P(not miss, f'probed internal nodes present in the pex netlist ({len(probes) - len(miss)}/{len(probes)}; missing {miss})')
print(f'RESULT: {"PASS" if fails == 0 else "FAIL"}, {fails} failed check(s)')

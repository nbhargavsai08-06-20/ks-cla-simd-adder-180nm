#!/usr/bin/env python3
"""Step 5G LVS summary + netlist sanity (Bhargav Sai N, 2025102032). Netgen is the LVS; this script only reads its
output and both netlists. Checks: Netgen 'Circuits match uniquely'; device counts by type equal; extracted .subckt
port order = the 20 approved ports; every node the post-layout testbenches probe exists in the pex netlist.
Usage: check_lvs.py netgen.out cla4_top_lvs.spice cla4_top_ref.spice cla4_top_pex.spice"""
import sys, re, collections
sys.dont_write_bytecode = True
out, lvs, ref, pex = sys.argv[1:5]
PORTS = 'a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo vddl gnd'.split()
PROBE = 'qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin s0 s1 s2 s3 c4 cinb g10 c2b c3b pb1 pb3 pb4 gb1'.split()
fails = []
def chk(ok, msg): print(('PASS | ' if ok else 'FAIL | ') + msg); ok or fails.append(msg)
def read(p):
    txt = open(p).read().replace('\n+', ' ')
    sub = re.search(r'^\.subckt\s+(\S+)\s+(.*)$', txt, re.M | re.I)
    devs = collections.Counter(l.split()[5] for l in txt.splitlines() if l[:1] in 'Mm' and len(l.split()) > 5)
    nodes = set()
    for l in txt.splitlines():
        s = l.split()
        if s and s[0][:1] in 'MmCcRr': nodes.update(x.lower() for x in s[1:5 if s[0][:1] in 'Mm' else 3])
    return sub, devs, nodes
o = open(out, errors='replace').read()
chk('Circuits match uniquely' in o and 'do not match' not in o.lower(), 'Netgen: "Circuits match uniquely" and no "do not match"')
sl, dl, _ = read(lvs); sr, dr, _ = read(ref); sp, dp, npx = read(pex)
print('devices layout', dict(dl), '| reference', dict(dr), '| pex', dict(dp))
chk(dict(dl) == dict(dr) and sum(dl.values()) == 310, f'device counts equal ({sum(dl.values())} layout, {sum(dr.values())} reference, expect 310)')
chk(dict(dp) == dict(dl), 'pex netlist has the same devices as the lvs netlist')
for nm, s in (('lvs', sl), ('pex', sp)):
    ports = s.group(2).split() if s else []
    chk(s is not None and s.group(1) == 'cla4_top' and ports == PORTS, f'{nm} .subckt cla4_top port order = approved 20 ports ({" ".join(ports)})')
miss = [p for p in PROBE if p not in npx]
chk(not miss, f'probed internal nodes present in the pex netlist ({len(PROBE) - len(miss)}/{len(PROBE)}; missing {miss})')
print(f'RESULT: {"PASS" if not fails else "FAIL"}, {len(fails)} failed check(s)')

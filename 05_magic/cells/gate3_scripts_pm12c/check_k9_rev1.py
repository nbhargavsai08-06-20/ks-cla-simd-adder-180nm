#!/usr/bin/env python3
"""K9 result check, rev1: fixes the log regex of check_k9.py (it failed when "flat why:" was empty, the line ends without a space after strip). Otherwise identical. (Bhargav Sai N, 2025102032). Reads k9_<cell>.log and k9_EW.spice written by k9_parent_test.tcl.
PASS if: CTRL, E, EW, W5, H are 0 errors hierarchical AND flattened; NEG flags >= 1 in both (parent check works);
and in the hierarchical netlist of EW the parent nets na / nc connect to the child's ports a / c.
V3 (3-wide partial landing) is reported, not required: it only decides whether the router may use partial landings.
Usage: check_k9.py k9_<cell>.log k9_EW.spice <cell>"""
import sys, re
sys.dont_write_bytecode = True
log, sp, cell = sys.argv[1:4]
res = {}
for ln in open(log):
    m = re.match(r'K9 \| (\w+) \| .*\| hier (\S+) \| flat (\S+) \| hier why: ?(.*?) \| flat why: ?(.*)$', ln.strip())
    if m: res[m.group(1)] = (m.group(2), m.group(3), m.group(4), m.group(5))
fails = []
def chk(ok, msg): print(('PASS | ' if ok else 'FAIL | ') + msg); ok or fails.append(msg)
def num(s):
    try: return int(s)
    except ValueError: return None
for cs in ('CTRL', 'E', 'EW', 'W5', 'H'):
    r = res.get(cs)
    chk(r is not None and num(r[0]) == 0 and num(r[1]) == 0, f'{cs}: hier {r and r[0]} / flat {r and r[1]} (expect 0 / 0) {"" if not r or (r[2] + r[3]).strip("; ") == "" else "| " + r[2] + " | " + r[3]}')
r = res.get('NEG')
chk(r is not None and (num(r[0]) or 0) >= 1 and (num(r[1]) or 0) >= 1, f'NEG self-test: hier {r and r[0]} / flat {r and r[1]} (expect >= 1 each) | {r and r[2]}')
r = res.get('V3')
print(f'INFO | V3 partial 3-wide landing: hier {r and r[0]} / flat {r and r[1]} | {r and (r[2] + " | " + r[3])}')
try:
    txt = open(sp).read().replace('\n+', ' ')
    sub = re.search(r'^\.subckt\s+' + cell + r'\s+(.*)$', txt, re.M | re.I)
    inst = [l for l in txt.splitlines() if l.strip().lower().startswith('x') and l.split()[-1] == cell]
    if not sub or not inst: chk(False, f'EW netlist: subckt {cell} found {bool(sub)}, instance lines {len(inst)}')
    else:
        ports = sub.group(1).split(); nets = inst[0].split()[1:-1]
        mp = dict(zip(ports, nets)); print('INFO | EW instance port map:', mp)
        chk(mp.get('a') == 'na' and mp.get('c') == 'nc', f'EW connectivity: child a -> {mp.get("a")}, c -> {mp.get("c")} (expect na, nc)')
except OSError as e: chk(False, f'EW netlist missing: {e}')
print(f'RESULT: {"PASS" if not fails else "FAIL"}, {len(fails)} failed check(s)')

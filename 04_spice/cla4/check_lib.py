"""check_lib.py - Step 4F (Bhargav 2025102032): textual identity check of lib/cells_4f.sp
against the read-only Step 4A-4E source testbenches. Independent of build_lib.py:
it re-reads each source, checks that every substituted parameter really had that value
in the source's .param lines, and compares device lines token by token.
Run from 04_spice/cla4:  python3 check_lib.py   (exit code 1 on any difference)
"""
import re, sys
from build_lib import SRC   # only the cell -> source mapping and the declared literals

def blocks(fn):
    txt = open(fn).read().splitlines(); out = {}; cur = None
    for l in txt:
        m = re.match(r"\.subckt\s+(\S+)", l)
        if m: cur = m.group(1); out[cur] = []; continue
        if cur and l.startswith(".ends"): cur = None; continue
        if cur and l.strip() and not l.lstrip().startswith("*"): out[cur].append(l.split())
    return out

def params(fn):
    p = {}
    for l in open(fn):
        if l.lower().startswith(".param"):
            for k, v in re.findall(r"(\w+)=(\{[^}]*\}|\S+)", l[6:]): p[k] = v.strip("{}")
    return p

lib = blocks("lib/cells_4f.sp"); bad = 0
for cell, (fn, pm) in SRC.items():
    src = blocks(fn)[cell]; sp = params(fn)
    for k, v in pm.items():
        if sp.get(k) != v: print(f"FAIL {cell}: source {fn} has {k}={sp.get(k)}, library used {v}"); bad += 1
    exp = []
    for line in src:
        nl = []
        for tok in line:
            for k, v in pm.items(): tok = tok.replace("{" + k + "}", "{" + v + "}")
            nl.append(tok)
        exp.append(nl)
    got = lib[cell]
    nd = sum(1 for a, b in zip(exp, got) if a != b) + abs(len(exp) - len(got))
    bad += nd
    print(f"{cell:7s} {len(got):2d} device lines vs {fn[3:]}: {nd} differences")
# the one intended difference: tspc11 source used nfet/pfet wrappers without ldiff terms
t = blocks("../flipflop/tspc/tspc_func_tb.sp")
print("note: tspc_func_tb nfet wrapper:", " ".join(t["nfet"][0]))
print("      library nfet wrapper     :", " ".join(lib["nfet"][0]), " (identical when ldiff = 0; proven by regress/)")
print("TEXT_CHECK", "PASS" if bad == 0 else f"FAIL ({bad})")
sys.exit(1 if bad else 0)

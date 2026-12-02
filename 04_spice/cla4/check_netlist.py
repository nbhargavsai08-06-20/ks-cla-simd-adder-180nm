"""check_netlist.py - Step 4F (Bhargav 2025102032): static checks of the generated netlists.
1. Flattens cla4_reg (lib/*.sp) and counts transistors (pre-layout, loads excluded).
2. Lists every transistor GATE connected to each core output, registered output and
   input-register Q node, with its width -> the load in lambda (revised F3 check).
3. Evaluates the core's gate-level logic (cell Boolean functions applied to the
   netlist connections) for all 512 inputs against A + B + Cin.
Run from 04_spice/cla4:  python3 check_netlist.py <testbench.sp>
"""
import re, sys
from collections import defaultdict

def read_subckts(files):
    sub = {}
    for fn in files:
        cur = None
        for l in open(fn):
            l = l.split("*")[0].strip() if not l.startswith("*") else ""
            if not l: continue
            t = l.split()
            if t[0].lower() == ".subckt": cur = t[1]; sub[cur] = {"ports": [x for x in t[2:] if "=" not in x], "lines": []}; continue
            if t[0].lower().startswith(".ends"): cur = None; continue
            if cur: sub[cur]["lines"].append(t)
    return sub

def flatten(sub, name, conn, path, out):
    s = sub[name]; m = dict(zip(s["ports"], conn))
    for t in s["lines"]:
        if t[0][0] in "Xx":
            cell = [x for x in t[1:] if "=" not in x][-1]; nodes = [x for x in t[1:] if "=" not in x][:-1]
            params = {k: v for k, v in (x.split("=", 1) for x in t[1:] if "=" in x)}
            mapped = [m.get(n, n if n in ("0", "gnd") else f"{path}{n}") for n in nodes]
            if cell in ("nfet", "pfet"):
                w = params["W"].strip("{}").replace("*lambda", "")
                out.append((path + t[0], cell, mapped, float(w)))
            else:
                flatten(sub, cell, mapped, f"{path}{t[0].lower()}.", out)
    return out

sub = read_subckts(["lib/cells_4f.sp", "lib/cla4_core.sp", "lib/cla4_reg.sp"])
tb = sys.argv[1]
devs = []
for l in open(tb):
    t = l.split()
    if t and t[0][0] in "Xx" and not l.startswith("*"):
        cell = t[-1]; devs += flatten(sub, cell, t[1:-1], t[0].lower() + ".", [])
reg = [d for d in devs if d[0].startswith("xdut.")]
loads = [d for d in devs if not d[0].startswith("xdut.")]
core = [d for d in reg if ".xcore." in d[0]]
print(f"TRANSISTORS cla4_reg = {len(reg)} (core {len(core)}, registers {len(reg)-len(core)}); "
      f"testbench load transistors (excluded) = {len(loads)}")
gate = defaultdict(list)
for nm, kind, (d, g, s, b), w in devs:
    gate[g].append((nm, kind, w))
def show(node):
    gs = gate.get(node, []); tot = sum(w for _, _, w in gs)
    print(f"  {node:14s} {tot:5.0f} lambda : " + ", ".join(f"{n.split('.')[-3] if n.count('.')>=3 else n}/{k[0]}{w:.0f}" for n, k, w in gs))
print("LOADS (sum of gate widths on the node):")
for n in ["xdut.s0", "xdut.s1", "xdut.s2", "xdut.s3", "xdut.c4", "q0", "q1", "q2", "q3", "qc",
          "xdut.qa0", "xdut.qb0", "xdut.qa3", "xdut.qcin", "xdut.xcore.cinb", "xdut.xcore.pb1", "xdut.xcore.pb2",
          "xdut.xcore.pb3", "xdut.xcore.pb4", "xdut.xcore.gb1", "xdut.xcore.gb4", "xdut.xcore.g10", "clk"]:
    show(n)

# ---- gate-level logic evaluation of the core netlist
F = {"inv": lambda a: [1 - a[0]], "nand2": lambda a: [1 - (a[0] & a[1])], "nor2": lambda a: [1 - (a[0] | a[1])],
     "aoi21": lambda a: [1 - ((a[0] & a[1]) | a[2])], "oai21": lambda a: [1 - ((a[0] | a[1]) & a[2])],
     "xnor2c": lambda a: [1 - (a[0] ^ a[1])], "xor2c": lambda a: [a[0] ^ a[1]]}
cs = sub["cla4_core"]; bad = 0
for v in range(512):
    a, b, c = v & 15, (v >> 4) & 15, v >> 8
    val = {f"qa{i}": (a >> i) & 1 for i in range(4)}; val.update({f"qb{i}": (b >> i) & 1 for i in range(4)}); val["qcin"] = c
    for t in cs["lines"]:          # netlist order is topological (L0 -> L3 -> sum)
        cell = t[-1]; nodes = t[1:-1]; nin = len(nodes) - 3
        val[nodes[nin]] = F[cell]([val[x] for x in nodes[:nin]])[0]
    s = a + b + c
    got = val["s0"] | val["s1"] << 1 | val["s2"] << 2 | val["s3"] << 3 | val["c4"] << 4
    bad += got != s
print(f"GATE_LOGIC_CHECK 512 vectors, mismatches = {bad} -> {'PASS' if bad == 0 else 'FAIL'}")

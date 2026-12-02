"""compare_regress.py - Step 4F (Bhargav 2025102032): compare every .meas result of the
regression runs (regress/logs/*_lib.log) with the ORIGINAL Step 4A-4E logs (read-only).
Pass: every delay agrees to 0.01 ps and every other value to 1e-6 relative.
Run from 04_spice/cla4:  python3 compare_regress.py
"""
import re, sys
ORIG = {"inverter": "../inverter/logs/inverter_tb.log", "nand2": "../gates/nand2/logs/nand2_tb.log",
        "nor2": "../gates/nor2/logs/nor2_tb.log", "aoi21": "../gates/aoi21/logs/aoi21_tb.log",
        "oai21": "../gates/oai21/logs/oai21_tb.log", "xnor2": "../gates/xnor2/logs/xnor2_tb.log",
        "xor2": "../gates/xor2/logs/xor2_tb.log", "tspc_tcq": "../flipflop/tspc/logs/tspc_tcq_tb.log"}
NUM = r"[-+]?\d*\.?\d+(?:[eE][-+]?\d+)?"
def meas(fn):
    out, seen = {}, {}
    for l in open(fn, errors="replace"):
        m = re.match(rf"^\s*(\w+)\s*=\s*({NUM})", l)
        if m:
            k = m.group(1); seen[k] = seen.get(k, 0) + 1
            out[f"{k}#{seen[k]}"] = float(m.group(2))   # #2 = second run (ldiff) where present
    return out
bad = 0
for n, fo in ORIG.items():
    a, b = meas(fo), meas(f"regress/logs/{n}_lib.log")
    keys = sorted(set(a) | set(b)); worst_ps = 0.0; worst_rel = 0.0; miss = [k for k in keys if k not in a or k not in b]
    for k in keys:
        if k in miss: continue
        x, y = a[k], b[k]
        if abs(x) < 1e-6 and abs(x) > 0 or k.lower().startswith(("tp", "tt", "tr", "tf", "tcq", "t_", "tq")):
            worst_ps = max(worst_ps, abs(x - y) * 1e12)
        elif x != 0: worst_rel = max(worst_rel, abs(x - y) / abs(x))
        elif y != 0: worst_rel = max(worst_rel, abs(y))
    ok = not miss and worst_ps <= 0.01 and worst_rel <= 1e-6
    bad += not ok
    print(f"{n:9s} {len(keys):3d} meas values: max |delta| on times = {worst_ps:.4f} ps, max rel. delta others = {worst_rel:.2e}, missing {len(miss)} -> {'PASS' if ok else 'FAIL'}")
    if miss: print("   missing:", miss[:10])
print("REGRESSION", "PASS" if bad == 0 else f"FAIL ({bad})")
sys.exit(1 if bad else 0)

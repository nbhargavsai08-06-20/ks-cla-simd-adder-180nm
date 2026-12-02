"""summarize.py - Step 4F (Bhargav 2025102032): collect the NGSPICE results from logs/ into
results_summary.json and print the report tables. Arithmetic ([Derived]) only.
Run from 04_spice/cla4:  python3 summarize.py
"""
import re, json, glob, os
R = {}
def grab(fn, pat):
    for l in open(fn):
        m = re.search(pat, l)
        if m: return m
def func(fn):
    m = grab(fn, r"FUNC_RESULT \S+ checks=([\d.]+) failures=([\d.]+)(?: registered_failures=([\d.]+) core_window_failures=([\d.]+))?")
    return [float(x) if x is not None else None for x in m.groups()] if m else None
# functional
R["func_250MHz"] = [func(f) for f in sorted(glob.glob("logs/cla4_func_c?_tb.log"))]
R["confirm"] = {}
for f in sorted(glob.glob("logs/cla4_confirm_*_c?_tb.log")):
    tag = re.search(r"cla4_confirm_(\w+)_c\d", f).group(1)
    reg = sum(1 for l in open(f) if l.startswith("FAILCHK") and " reg " in l)
    core = sum(1 for l in open(f) if l.startswith("FAILCHK") and " core " in l)
    if func(f) is None: continue
    chk = func(f)[0]
    a = R["confirm"].setdefault(tag, dict(checks=0, reg_fail=0, core_fail=0))
    a["checks"] += chk; a["reg_fail"] += reg; a["core_fail"] += core
# sweep
R["sweep"] = []
for f in ("logs/cla4_sweep_coarse_tb.log", "logs/cla4_sweep_fine_tb.log"):
    for l in open(f):
        m = re.match(r"SWEEP per_ps=([\d.]+) failures=([\d.]+)", l)
        if m: R["sweep"].append((float(m.group(1)), float(m.group(2))))
ok = [p for p, n in R["sweep"] if n == 0]; bad = [p for p, n in R["sweep"] if n > 0]
R["sweep_last_pass_ps"], R["sweep_first_fail_ps"] = min(ok), max(bad)
# delays
tpd = json.load(open("logs/cla4_tpd_tb_table.json")); scr = json.load(open("logs/cla4_tpdscreen_tb_table.json"))
hold = json.load(open("logs/cla4_hold_tb_table.json"))
allr = tpd + scr
v1 = [r for r in tpd if r["name"].startswith("V1")]
R["tpd_V1_max"] = max(r["tpd"] for r in v1)
R["tpd_max"] = max(r["tpd"] for r in allr); R["clk_to_D_max"] = max(r["clk_to_core"] for r in allr)
R["tcq_in_max"] = max(r["tcq_in"] for r in allr + hold); R["tcq_in_min"] = min(r["tcq_in"] for r in allr + hold)
R["clk_to_first50_min"] = min(r["tpd_first"] + r["tcq_in"] for r in allr + hold)
R["q_to_first50_min"] = min(r["tpd_first"] for r in allr + hold)
tsu, th = 46.0, 22.0
R["T_handout_V1_ps"] = R["tpd_V1_max"] + tsu + th
R["T_handout_ps"] = R["tpd_max"] + tsu + th
R["T_conv_path_ps"] = R["clk_to_D_max"] + tsu
R["T_conv_sum_ps"] = R["tcq_in_max"] + R["tpd_max"] + tsu
# power
R["power"] = {}
for f in sorted(glob.glob("logs/cla4_power_*_tb.log")):
    tag = re.search(r"cla4_power_(\w+)_tb", f).group(1); d = {}
    for l in open(f):
        m = re.match(r"^(p_\w+) = ([-+\d.eE]+)", l)
        if m: d[m.group(1)] = float(m.group(2)) * 1e6
    c = func(f); d["checks"], d["fail"] = c[0], c[1]
    d["reg_fail"] = sum(1 for l in open(f) if l.startswith("FAILCHK") and " reg " in l)
    R["power"][tag] = d
json.dump(R, open("results_summary.json", "w"), indent=1)
lim = {"T_handout_ps": R["T_handout_ps"], "T_conv_ps": R["T_conv_path_ps"]}
passing = sorted(float(t[1:]) for t, a in R["confirm"].items() if t.startswith("T") and a["reg_fail"] == 0)
if passing: lim["T_min_pass_ps"] = passing[0]
json.dump(lim, open("clock_limits.json", "w"))
for k, v in R.items():
    if k not in ("sweep",): print(k, ":", v)

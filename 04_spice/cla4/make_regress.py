"""make_regress.py - Step 4F (Bhargav 2025102032): FO1 regression testbenches.
Each regress/<name>_lib.sp is the ORIGINAL Step 4A-4E testbench text with its own
.subckt definitions of library cells removed and lib/cells_4f.sp included instead.
Stimulus, .tran, .meas and .control are untouched. Output file names get a _lib suffix.
Run from 04_spice/cla4:  python3 make_regress.py
"""
import re
LIBCELLS = {"nfet", "pfet", "inv", "nand2", "nor2", "aoi21", "oai21", "xnor2c", "xor2c", "tspc11"}
TBS = {"inverter": "../inverter/inverter_tb.sp", "nand2": "../gates/nand2/nand2_tb.sp",
       "nor2": "../gates/nor2/nor2_tb.sp", "aoi21": "../gates/aoi21/aoi21_tb.sp",
       "oai21": "../gates/oai21/oai21_tb.sp", "xnor2": "../gates/xnor2/xnor2_tb.sp",
       "xor2": "../gates/xor2/xor2_tb.sp", "tspc_tcq": "../flipflop/tspc/tspc_tcq_tb.sp"}
for name, fn in TBS.items():
    out, skip, removed = [], False, []
    for l in open(fn).read().splitlines():
        m = re.match(r"\.subckt\s+(\S+)", l)
        if m and m.group(1) in LIBCELLS: skip = True; removed.append(m.group(1)); continue
        if skip:
            if l.startswith(".ends"): skip = False
            continue
        if l.startswith(".include"):
            out.append(".include ../../../given_by_prof/TSMC_180nm.txt")
            out.append(".include ../lib/cells_4f.sp")
            continue
        l = re.sub(r"(wrdata|write)\s+(\S+?)(_waves|\.raw)", lambda m: f"{m.group(1)} {m.group(2)}_lib{m.group(3)}", l)
        out.append(l)
    # library wrappers need ldiff; add it only if the testbench does not define it
    if not any(re.match(r"\.param\s+ldiff", l) for l in out):
        i = next(k for k, l in enumerate(out) if l.startswith(".include ../lib"))
        out[i + 1:i + 1] = ["* added: the library wrappers need ldiff (0 = no diffusion, as in the source)", ".param ldiff=0"]
    hdr = [f"* REGRESSION copy of {fn[3:]} for Step 4F (Bhargav 2025102032).",
           f"* Removed local .subckt: {', '.join(removed)}; replaced by .include ../lib/cells_4f.sp."]
    open(f"regress/{name}_lib.sp", "w").write("\n".join(hdr + out) + "\n")
    print(name, "removed", removed)

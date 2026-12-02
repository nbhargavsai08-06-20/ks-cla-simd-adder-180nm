#!/usr/bin/env python3
# Re-run an existing testbench (unchanged circuit) from a temp copy that only adds `write <raw>`, so ngspice can plot it.
# The original deck is not modified. (Bhargav Sai N, 2025102032)
import os, re, subprocess, sys
deck, raw = sys.argv[1], sys.argv[2]
d = os.path.dirname(os.path.abspath(deck)); out = []
for l in open(deck):
    m = re.match(r'(\s*\.include\s+)(\S+)(.*)', l, re.I)
    if m and not m.group(2).startswith('/'): l = "%s'%s'%s\n" % (m.group(1), os.path.normpath(os.path.join(d, m.group(2).strip("'\""))), m.group(3))
    if re.match(r'\s*wrdata', l, re.I): continue
    out.append(l)
    if re.match(r'\s*run\s*$', l, re.I): out.append("write '%s'\n" % raw)
os.makedirs(os.path.dirname(raw), exist_ok=True)
tmp = raw[:-4] + "_copy.sp"; open(tmp, "w").writelines(out)
r = subprocess.run(["ngspice", "-b", tmp], cwd=os.path.dirname(raw), stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
print(os.path.basename(raw), "exists" if os.path.exists(raw) else "MISSING", r.stdout.strip().splitlines()[-1] if r.stdout.strip() else "")

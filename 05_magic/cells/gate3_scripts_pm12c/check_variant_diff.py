#!/usr/bin/env python3
"""Option C: compare the pm12c variant .mag with the ACCEPTED .mag, pixel by pixel (Bhargav Sai N, 2025102032).
Both files are only read. PASS only if the difference is exactly the approved edit:
  polycontact : accepted minus the a/c boxes (18,35,22,39), (27,35,31,39)
  pm12contact : exactly (18,35,23,40) + (27,35,32,40)
  poly-like (poly | pc | pm12c | fets) : accepted plus the two new boxes, nothing removed
  metal1-like (metal1 | every m1 contact) : identical (the pads already cover the new contacts)
  metal2-like : exactly the two new boxes
  every other layer, every label/port : identical
Optional: two CIF files (accepted, variant) -> cut counts per CIF layer (CC*, CV*).
Usage: check_variant_diff.py accepted.mag variant.mag [accepted.cif variant.cif]"""
import sys, re
sys.dont_write_bytecode = True
def readmag(p):
    lay, cur, labels = {}, None, []
    for ln in open(p):
        m = re.match(r'<< (\S+) >>', ln)
        if m: cur = m.group(1); continue
        t = ln.split()
        if t and t[0] == 'rect' and cur not in (None, 'checkpaint'):
            lay.setdefault(cur, set()).update((x, y) for x in range(int(t[1]), int(t[3])) for y in range(int(t[2]), int(t[4])))
        if t and t[0] == 'rlabel': labels.append(tuple(t[1:]))
        if t and t[0] == 'port': labels.append(('port',) + tuple(t[1:]))
    return lay, labels
def box(x1, y1, x2, y2): return {(x, y) for x in range(x1, x2) for y in range(y1, y2)}
A, la = readmag(sys.argv[1]); B, lb = readmag(sys.argv[2])
PM = {'pm12contact', 'pm12c'}
POLY = {'polysilicon', 'polycontact', 'ntransistor', 'ptransistor'} | PM
M1 = {'metal1', 'polycontact', 'ndcontact', 'pdcontact', 'psubstratepcontact', 'nsubstratencontact', 'm2contact'} | PM
M2 = {'metal2', 'm2contact'} | PM
def U(d, s): return set().union(*[d.get(k, set()) for k in s])
OLD = box(18, 35, 22, 39) | box(27, 35, 31, 39); NEW = box(18, 35, 23, 40) | box(27, 35, 32, 40)
fails = []
def chk(ok, msg): print(('PASS | ' if ok else 'FAIL | ') + msg); ok or fails.append(msg)
chk(OLD <= A.get('polycontact', set()), 'accepted cell has polycontact on both old a/c boxes')
chk(B.get('polycontact', set()) == A.get('polycontact', set()) - OLD, 'variant polycontact = accepted minus the a/c boxes (b contact untouched)')
chk(U(B, PM) == NEW, f'variant pm12c = exactly the two new 5x5 boxes ({len(U(B, PM))} px, expected {len(NEW)})')
chk(U(A, PM) == set(), 'accepted cell has no pm12c')
chk(U(B, POLY) == U(A, POLY) | NEW, 'poly-like layers = accepted + new boxes (nothing removed, nothing else added)')
chk(U(B, M1) == U(A, M1), 'metal1-like layers identical (pads already cover the contacts)')
chk(U(B, M2) == NEW and U(A, M2) == set(), 'metal2-like layers = exactly the two new boxes')
other = (set(A) | set(B)) - POLY - M1 - M2
for k in sorted(other): chk(A.get(k, set()) == B.get(k, set()), f'layer {k} identical ({len(A.get(k, set()))} px)')
def nl(ls): return sorted(('m1-like',) + l[1:] if l[0] in M1 else l for l in ls)
chk(nl(la) == nl(lb), f'labels and ports identical, label layer metal1/contact treated alike ({len(la)} entries)')
if len(sys.argv) > 4:
    def cuts(p):
        c, cur = {}, None
        for ln in open(p):
            m = re.match(r'\s*L\s+(\w+)\s*;', ln)
            if m: cur = m.group(1); continue
            if ln.strip().startswith('B ') and cur: c[cur] = c.get(cur, 0) + 1
        return c
    ca, cb = cuts(sys.argv[3]), cuts(sys.argv[4])
    print('CIF boxes per layer (accepted -> variant):', {k: (ca.get(k, 0), cb.get(k, 0)) for k in sorted(set(ca) | set(cb))})
    for k in sorted(set(ca) | set(cb)):
        if re.match(r'C(C|V)', k) and k != 'CV1':
            chk(ca.get(k, 0) == cb.get(k, 0), f'CIF cut layer {k} count unchanged ({ca.get(k, 0)} -> {cb.get(k, 0)})')
    chk(cb.get('CV1', 0) - ca.get('CV1', 0) >= 2, f'CIF via1 cuts added for the two pm12c ({ca.get("CV1", 0)} -> {cb.get("CV1", 0)})')
print(f'RESULT: {"PASS" if not fails else "FAIL"}, {len(fails)} failed check(s); variant differs from the accepted cell only by the approved edit' if not fails else f'RESULT: FAIL, {len(fails)} failed check(s)')

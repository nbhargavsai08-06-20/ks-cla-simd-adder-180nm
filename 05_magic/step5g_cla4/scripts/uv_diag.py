"""Stage-by-stage check of the undervolt diagnostic waveforms (Bhargav Sai N, 2025102032).
Input reg: q{a,b,cin} at (k+1)T-150ps vs inputs at (k+0.5)T-200ps. Core: s/c4 at (k+1.45)T vs qa+qb+qcin.
Output reg: Q at (k+2)T-150ps vs core at (k+1.45)T. Logic level: > VDD/2."""
import sys, numpy as np
f, V, T = sys.argv[1], float(sys.argv[2]), float(sys.argv[3]) * 1e-12
h = open(f).readline().split(); d = np.loadtxt(f, skiprows=1)
col = {n: i for i, n in enumerate(h)}
def v(n, t): return np.interp(t, d[:, 0], d[:, col[f'v({n})']])
def b(n, t): return int(v(n, t) > V / 2)
N = int(d[-1, 0] / T) - 3; bad = {'inreg': [], 'core': [], 'outreg': []}
for k in range(2, N):
    ti, tq, tc, to = (k+.5)*T-200e-12, (k+1)*T-150e-12, (k+1.45)*T, (k+2)*T-150e-12
    A = sum(b(f'a{i}', ti) << i for i in range(4)); B = sum(b(f'b{i}', ti) << i for i in range(4)); C = b('cin', ti)
    qA = sum(b(f'xdut.qa{i}', tq) << i for i in range(4)); qB = sum(b(f'xdut.qb{i}', tq) << i for i in range(4)); qC = b('xdut.qcin', tq)
    if (qA, qB, qC) != (A, B, C): bad['inreg'].append((k, (A, B, C), (qA, qB, qC)))
    S = sum(b(f'xdut.s{i}', tc) << i for i in range(4)) + (b('xdut.c4', tc) << 4)
    if S != qA + qB + qC: bad['core'].append((k, qA, qB, qC, qA + qB + qC, S, [round(float(v(f'xdut.s{i}', tc)), 3) for i in range(4)] + [round(float(v('xdut.c4', tc)), 3)]))
    Q = sum(b(f'q{i}', to) << i for i in range(4)) + (b('qc', to) << 4)
    if Q != S: bad['outreg'].append((k, S, Q))
print(f'{f}: VDD {V} T {T*1e12:.0f} ps cycles {N-2}')
for s in bad: print(f'  {s}: {len(bad[s])} mismatches', bad[s][:6])

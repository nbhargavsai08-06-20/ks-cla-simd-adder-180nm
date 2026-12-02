#!/usr/bin/env python3
"""Step 5I block testbenches (Bhargav Sai N, 2025102032). For each block (pg, carry, sum) and each netlist (pre =
Step 4F cells, post = extracted block): ideal inputs, 50 ps edges, all 512 adder operating points in the Step 4F
vectors_512.json order (seed 2025102032), one vector per T = 1 ns, Gear integration with a 10 ps
maximum step (the Step 5G undervolt fallback, checked there against the default solver), every output loaded by the handout 20/10 lambda
INV on a separate supply (vddl). Usage: make_block_tbs.py <run dir>"""
import json, os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__))); import blockmodel as M
RUN = sys.argv[1]; INFO = json.load(open(os.path.join(RUN, 'gen', 'blocks.json')))
T = 1000e-12; TR = 50e-12; T0 = 100e-12; V = M.vectors(); N = len(V)
def pwl(seq):
    pts = [f'0 {seq[0] * 1.8:g}']
    for k in range(1, N):
        if seq[k] != seq[k - 1]:
            t = k * T + T0; pts += [f'{t*1e9:.4f}n {seq[k-1]*1.8:g}', f'{(t+TR)*1e9:.4f}n {seq[k]*1.8:g}']
    return 'PWL(' + ' '.join(pts) + ')'
n = 0
for blk, inf in INFO.items():
    for kind in ('pre', 'post'):
        if kind == 'post':
            f = os.path.join(RUN, 'verify', f'{blk}_top_sim_pex.spice')
            txt = open(f).read().replace('\n+', ' ')
            ports = next(l.split()[2:] for l in txt.split('\n') if l.lower().startswith('.subckt'))
            inc = [f'.include ../verify/{blk}_top_sim_pex.spice']
        else:
            ports = inf['ports'] + ['vddc', 'gnd']; inc = [f'.include ../gen/{blk}_pre.spice']
        assert sorted(ports) == sorted(inf['ports'] + ['vddc', 'gnd']), (blk, kind, ports)
        L = [f'* {blk}_{kind}_tb.sp - Step 5I {blk} block, {kind}-layout, 512 operating points, T = 1 ns (Bhargav 2025102032)',
             '.include ../../../../given_by_prof/TSMC_180nm.txt', '.include ../../../../04_spice/cla4/lib/cells_4f.sp'] + inc + [
             '.param lambda=0.09u', '.param lch={2*lambda}', '.param ldiff=0', '.temp 27', '.options method=gear',
             'VDDC vddc 0 1.8', 'VDDL vddl 0 1.8']   # gnd is ngspice's ground alias
        vals = [M.nets(*v) for v in V]
        for p in inf['inputs']: L.append(f'V_{p} {p} 0 {pwl([x[p] for x in vals])}')
        L.append(f'XDUT {" ".join(ports)} {blk}_top')
        for p in inf['outputs']: L.append(f'XL_{p} {p} lo_{p} vddl gnd inv')
        sig = inf['inputs'] + inf['outputs']
        L += [f'.save {" ".join(f"v({s})" for s in sig)} i(VDDC)', f'.tran 1p {(N * T + T0) * 1e9:.3f}n 0 10p', '.control', 'set num_threads=1', 'run',
              f'set curplottitle="Bhargav-2025102032-Step5I-{blk}-{kind}"',
              f'meas tran iavg AVG i(VDDC) FROM={T0*1e9:.3f}n TO={(N*T)*1e9:.3f}n', 'let pavg = -1.8*iavg', 'print pavg',
              'set wr_singlescale', 'set wr_vecnames', f'wrdata {blk}_{kind}_waves.txt {" ".join(f"v({s})" for s in sig)}',
              '.endc', '.end']
        open(os.path.join(RUN, 'sim', f'{blk}_{kind}_tb.sp'), 'w').write('\n'.join(L) + '\n'); n += 1
json.dump(dict(T=T, TR=TR, T0=T0, vectors=V), open(os.path.join(RUN, 'sim', 'tb_info.json'), 'w'))
print(f'RESULT: OK, {n} testbenches')

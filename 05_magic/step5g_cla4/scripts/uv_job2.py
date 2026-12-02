#!/usr/bin/env python3
"""Undervolting study, phase 2 (Bhargav Sai N, 2025102032), Nov 22.
Phase 1 (uv_job.py, results in undervolt/) is valid for VDD 1.8-1.2 V (1.8 V reproduced Step 5G exactly).
At VDD <= 1.0 V every simulation longer than about 240 ns stopped with ngspice 'Timestep too small'
(node vcin#branch), so the 512-vector confirmations and the long sweep points were INVALID.
Phase 2 = the same job (uv_job.do_v, same testbenches, same edits) with ONE change: a simulation that
aborts is re-run with a solver fallback, and the log says which level was used:
  level 1: '.options method=gear' added
  level 2: level 1 + maximum internal time step 10 ps on the .tran line
Checks of the fallback itself: 1.8 V 512-vector confirm at T=910 ps and 1.8 V P1 250 MHz power with
level 1 forced (must give 0 registered failures and P = 525.709 uW, the Step 5G values).
Diagnostics: waveforms of a 0.7 V and a 0.8 V sweep run at T = 6750 ps (diag_V*/diag_waves.txt) to find
which stage fails at 0.7 V. Output: undervolt_p2/ (same layout as undervolt/). Stop: undervolt_p2/STOP_UV."""
import os, re, sys, json, shutil, threading
sys.argv = sys.argv[:1] + ['1.0']          # VS of the imported module is not used
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import uv_job as U
UV2 = os.path.join(U.S5G, 'undervolt_p2'); os.makedirs(UV2, exist_ok=True)
U.UV = UV2; U.LOG = os.path.join(UV2, 'uv_status.log'); U.STOP = os.path.join(UV2, 'STOP_UV')
VS2 = [float(x) for x in os.environ.get('UV_VS', '1.0,0.9,0.8,0.75,0.7,0.65,0.6').split(',')]
orig_run = U.run_ng
def fix(txt, lvl):
    assert '\n.temp 27\n' in txt
    txt = txt.replace('\n.temp 27\n', '\n.temp 27\n* SOLVER FALLBACK level %d (uv_job2.py)\n.options method=gear\n' % lvl, 1)
    if lvl >= 2:
        txt, k = re.subn(r'^(\.?tran 1(?:p|e-12) \S+)$', r'\1 0 10p', txt, flags=re.M); assert k >= 1
    return txt
def run_ng2(d, f):
    t = orig_run(d, f)
    if not t or not U.aborted(t): return t
    for lvl in (1, 2):
        g = f[:-3] + f'_g{lvl}.sp'
        open(os.path.join(d, g), 'w').write(fix(open(os.path.join(d, f)).read(), lvl))
        t = orig_run(d, g)
        U.log(f'SOLVER {os.path.relpath(os.path.join(d, f), UV2)} aborted at level {lvl-1} -> level {lvl}: {"aborted again" if (t and U.aborted(t)) else "completed"}')
        if not t or not U.aborted(t): return t
    return t
U.run_ng = run_ng2
def regress():
    try:
        d = os.path.join(UV2, 'check_gear_V1p80', 'confirm_T910'); os.makedirs(d, exist_ok=True); U.make('confirm', d, 910)
        out = {}
        def one(c):
            f = f'cla4_confirm_T910_c{c}_tb.sp'; p = os.path.join(d, f); U.scale_file(p, 1.8)
            s = fix(open(p).read(), 1); open(p, 'w').write(s); out[c] = orig_run(d, f)
        th = [threading.Thread(target=one, args=(c,)) for c in range(4)]; [x.start() for x in th]; [x.join() for x in th]
        regs = [re.search(r'FUNC_RESULT .*registered_failures=(\d+)', out[c]) for c in range(4)]
        ab = [U.aborted(out[c]) for c in range(4)]
        U.log(f'CHECK gear 1.8V confirm T=910: registered failures {[int(m.group(1)) if m else None for m in regs]} aborted {ab}')
        d = os.path.join(UV2, 'check_gear_V1p80', 'power_250M'); os.makedirs(d, exist_ok=True); U.make('power', d, 4000, '250M')
        f = 'cla4_power_P1_250M_tb.sp'; p = os.path.join(d, f); U.scale_file(p, 1.8); s = fix(open(p).read(), 1); open(p, 'w').write(s)
        t = orig_run(d, f); pd = re.search(r'^p_dut\s*=\s*([-\d.eE+]+)', t, re.M)
        U.log(f'CHECK gear 1.8V P1 250M P_dut={float(pd.group(1))*1e6 if pd else None} uW (Step 5G 525.709)')
    except Exception as ex: U.log(f'CHECK ERROR {ex}')
NODES = ('clk a0 a1 a2 a3 b0 b1 b2 b3 cin xdut.qa0 xdut.qa1 xdut.qa2 xdut.qa3 xdut.qb0 xdut.qb1 xdut.qb2 xdut.qb3 '
         'xdut.qcin xdut.s0 xdut.s1 xdut.s2 xdut.s3 xdut.c4 q0 q1 q2 q3 qc').split()
def diag(V, T=6750):
    try:
        d = os.path.join(UV2, f'diag_V{V:.2f}'.replace('.', 'p')); os.makedirs(d, exist_ok=True)
        U.make('sweep', d, str(T), 'sweep_uv')
        import subprocess
        r = subprocess.run(['python3', '-B', U.SPLIT, os.path.join(d, 'cla4_sweep_uv_tb.sp'), d], capture_output=True, text=True)
        assert 'RESULT: OK' in r.stdout, r.stdout + r.stderr
        os.remove(os.path.join(d, 'cla4_sweep_uv_tb.sp'))
        p = os.path.join(d, f'cla4_sweep_P{T}_tb.sp'); U.scale_file(p, V); txt = open(p).read()
        vs = ' '.join(f'v({n})' for n in NODES)
        txt, k1 = re.subn(r'^\.save .*$', '.save ' + vs, txt, flags=re.M)
        txt, k2 = re.subn(r'^destroy all$', 'set wr_singlescale\nset wr_vecnames\nwrdata diag_waves.txt ' + vs + '\ndestroy all', txt, flags=re.M)
        assert k1 == 1 and k2 == 1, (k1, k2); open(p, 'w').write(txt)
        t = run_ng2(d, f'cla4_sweep_P{T}_tb.sp'); m = re.search(r'SWEEP per_ps=[\d.]+ failures=([\d.]+)', t or '')
        U.log(f'DIAG V={V:g} T={T}: failures {m.group(1) if m else None}, waves in {os.path.relpath(d, UV2)}/diag_waves.txt')
    except Exception as ex: U.log(f'DIAG ERROR V={V:g} {ex}')
if __name__ == '__main__' and os.environ.get('UV_CHECK_ONLY'):
    U.log('=== gear check rerun (read-then-write fix) ==='); regress(); U.log('=== CHECK RERUN DONE ==='); sys.exit(0)
if __name__ == '__main__':
    if os.path.exists(U.STOP): os.remove(U.STOP)
    U.log(f'=== undervolt phase 2 start, VDD list {VS2}, NP={U.NP} ===')
    threading.Thread(target=U.watcher, daemon=True).start()
    th = [threading.Thread(target=regress), threading.Thread(target=diag, args=(0.7,)), threading.Thread(target=diag, args=(0.8,))]
    th += [threading.Thread(target=U.do_v, args=(V,)) for V in VS2]
    [x.start() for x in th]; [x.join() for x in th]
    json.dump(U.RES, open(os.path.join(UV2, 'uv_results.json'), 'w'), indent=1)
    U.log('=== UV PHASE 2 DONE ===')

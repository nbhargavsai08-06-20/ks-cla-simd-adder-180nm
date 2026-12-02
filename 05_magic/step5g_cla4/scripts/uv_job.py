#!/usr/bin/env python3
"""Undervolting study of the post-layout registered CLA4 (Bhargav Sai N, 2025102032). TA suggestion, Nov 22.
For each VDD: fmax (targeted 41-vector sweep -> fine sweep -> all-512-vector confirmation, registered outputs) and
average power over 10 cycles (P1 handout pattern, P2 random) at that VDD's own fmax and at 250 MHz (if it reaches it).
Testbenches = the accepted Step 5G post-layout ones (make_sims.py + split_sweep.py, unchanged), then ONLY these edits:
  .param supply=1.8 -> VDD (all supplies, clock and inputs use {supply}); pass levels 0.18/1.62 V -> 0.1/0.9 x VDD;
  power  -1.8*Q -> -VDD*Q; clock check level 0.9 -> VDD/2; wrdata removed; 'set num_threads=1' added.
Output: 05_magic/step5g_cla4/undervolt/ (V<v>/sweep|fine|confirm|power, uv_status.log, uv_results.csv).
Stop: create the file undervolt/STOP_UV."""
import os, re, sys, json, math, shutil, subprocess, tempfile, threading, time
S5G = os.path.abspath(os.path.join(os.path.dirname(__file__), '..')); VLSI = os.path.abspath(os.path.join(S5G, '..', '..'))
F4 = os.path.join(VLSI, '04_spice', 'cla4'); PEX = os.path.join(S5G, 'run2', 'verify', 'cla4_top_sim_pex.spice')
MK = os.path.join(S5G, 'scripts', 'make_sims.py'); SPLIT = os.path.join(S5G, 'scripts', 'split_sweep.py')
UV = os.path.join(S5G, 'undervolt'); os.makedirs(UV, exist_ok=True)
STOP = os.path.join(UV, 'STOP_UV'); LOG = os.path.join(UV, 'uv_status.log')
VS = [float(x) for x in (sys.argv[1].split(',') if len(sys.argv) > 1 else '1.8,1.6,1.4,1.2,1.0,0.9,0.8,0.7,0.6'.split(','))]
NP = int(os.environ.get('NP', '12')); SEM = threading.Semaphore(NP); LK = threading.Lock(); PROCS = set()
def log(s):
    with LK:
        open(LOG, 'a').write(f'{time.strftime("%H:%M:%S")} {s}\n')
def stopped(): return os.path.exists(STOP)
def r10(x): return int(round(x / 10.0)) * 10
def scale(txt, V):
    n = {}
    def sub(pat, rep, key):
        nonlocal txt; txt, k = re.subn(pat, rep, txt); n[key] = k
    sub(r'^\.param supply=1\.8$', f'.param supply={V:g}', 'supply')
    sub(r'\bgt 0\.18(?![0-9])', f'gt {0.1 * V:.4g}', 'lo')
    sub(r'\blt 1\.62(?![0-9])', f'lt {0.9 * V:.4g}', 'hi')
    sub(r'-1\.8\*Q_', f'-{V:g}*Q_', 'pw')
    sub(r'v\(clk\)=0\.9 ', f'v(clk)={V / 2:.4g} ', 'clk')
    sub(r'^wrdata .*$', '* (wrdata removed for the undervolting runs)', 'wr')
    sub(r'^\.control$', '.control\nset num_threads=1', 'ctl')
    sub(r'(set curplottitle="[^"]*)"', rf'\1-VDD{V:g}"', 'title')
    txt = txt.replace('\n.param supply', f'\n* UNDERVOLT: VDD = {V:g} V, pass levels {0.1*V:.4g} / {0.9*V:.4g} V (uv_job.py)\n.param supply', 1)
    assert n['supply'] == 1 and n['ctl'] == 1, n
    return txt, n
# re.M for ^...$ patterns
_old_subn = re.subn
def _subn(p, r, s, count=0, flags=0): return _old_subn(p, r, s, count=count, flags=flags | re.M)
re.subn = _subn
def run_ng(d, f):
    """run one testbench, return the filtered log text ('' on stop)"""
    if stopped(): return ''
    with SEM:
        if stopped(): return ''
        fd, tmp = tempfile.mkstemp(suffix='.log'); os.close(fd)
        env = dict(os.environ, OMP_NUM_THREADS='1')
        with open(tmp, 'w') as fo:
            p = subprocess.Popen(['ngspice', '-b', f], cwd=d, stdout=fo, stderr=subprocess.STDOUT, env=env)
            with LK: PROCS.add(p)
            rc = p.wait()
            with LK: PROCS.discard(p)
        t = open(tmp, errors='replace').read().replace('\r', '\n'); os.remove(tmp)
        t = '\n'.join(l for l in t.split('\n') if 'Reference value' not in l) + f'\nngspice exit code: {rc}\n'
        open(os.path.join(d, f[:-3] + '.log'), 'w').write(t)
        return t
def aborted(t): return re.search(r'timestep too small|simulation\(s\) aborted', t, re.I) is not None
def make(mode, out, *args):
    r = subprocess.run(['python3', '-B', MK, mode, F4, PEX, out, *map(str, args)], capture_output=True, text=True)
    if 'RESULT: OK' not in r.stdout: raise RuntimeError(f'make_sims {mode} {args}: {r.stdout[-400:]} {r.stderr[-400:]}')
def scale_file(path, V):
    t, n = scale(open(path).read(), V); open(path, 'w').write(t); return n
def sweep_points(V, d, periods):
    """standalone sweep runs at the given periods; returns {T: failures or None(invalid)}"""
    os.makedirs(d, exist_ok=True); periods = sorted(set(periods))
    make('sweep', d, ','.join(str(p) for p in periods), 'sweep_uv')
    r = subprocess.run(['python3', '-B', SPLIT, os.path.join(d, 'cla4_sweep_uv_tb.sp'), d], capture_output=True, text=True)
    assert 'RESULT: OK' in r.stdout, r.stdout + r.stderr
    os.remove(os.path.join(d, 'cla4_sweep_uv_tb.sp'))
    for p in periods: scale_file(os.path.join(d, f'cla4_sweep_P{p}_tb.sp'), V)
    res = {}; th = []
    def one(p):
        t = run_ng(d, f'cla4_sweep_P{p}_tb.sp'); m = re.search(r'SWEEP per_ps=[\d.]+ failures=([\d.]+)', t)
        res[p] = None if (aborted(t) or not m) else int(float(m.group(1)))
        log(f'V={V:g} sweep T={p} ps -> {res[p] if res[p] is not None else "INVALID"}')
    for p in periods: x = threading.Thread(target=one, args=(p,)); x.start(); th.append(x)
    for x in th: x.join()
    return res
def pick(res):
    """smallest T with 0 failures such that every longer valid T also has 0"""
    best = None
    for T in sorted((t for t in res if res[t] is not None), reverse=True):
        if res[T] == 0: best = T
        else: break
    return best
def est(V):   # alpha-power-law guess for the period, only to place the first sweep points
    f = lambda v: v / max(v - 0.45, 0.05) ** 1.4
    return 910.0 * f(V) / f(1.8)
RES = {}
def do_v(V):
    tag = f'V{V:.2f}'.replace('.', 'p'); base = os.path.join(UV, tag); R = {'V': V}; RES[V] = R
    try:
        e = est(V); allres = {}
        pts = [r10(e * k) for k in (0.7, 0.85, 1.0, 1.2, 1.45, 1.8, 2.3)]
        allres.update(sweep_points(V, os.path.join(base, 'sweep1'), pts))
        for k, mult in enumerate(((3.2, 4.5, 6.5, 9.5), (14, 20, 30))):
            if pick(allres) is not None or stopped(): break
            allres.update(sweep_points(V, os.path.join(base, f'sweep_up{k}'), [r10(e * m) for m in mult]))
        if pick(allres) is not None and pick(allres) == min(t for t in allres if allres[t] is not None):
            allres.update(sweep_points(V, os.path.join(base, 'sweep_down'), [r10(e * m) for m in (0.4, 0.5, 0.6)]))
        Tp = pick(allres)
        if Tp is None: R['status'] = 'NO_PASS'; log(f'V={V:g}: no period passes up to {r10(e*30)} ps'); return
        below = [t for t in allres if allres[t] is not None and t < Tp]
        Tf = max(below) if below else r10(Tp * 0.8)
        fine = [p for p in sorted(set(r10(Tf + (Tp - Tf) * k / 5.0) for k in range(1, 5))) if Tf < p < Tp]
        if fine and not stopped(): allres.update(sweep_points(V, os.path.join(base, 'fine'), fine))
        T = pick(allres); R['sweep'] = {str(k): v for k, v in sorted(allres.items())}; R['T_sweep'] = T
        log(f'V={V:g}: sweep pick T={T} ps')
        for b in range(6):
            if stopped(): return
            d = os.path.join(base, f'confirm_T{T}'); os.makedirs(d, exist_ok=True); make('confirm', d, T)
            fs = [f'cla4_confirm_T{T}_c{c}_tb.sp' for c in range(4)]
            for f in fs: scale_file(os.path.join(d, f), V)
            out = {}
            th = [threading.Thread(target=lambda f=f: out.__setitem__(f, run_ng(d, f))) for f in fs]
            [x.start() for x in th]; [x.join() for x in th]
            regf = 0; bad = False
            for f in fs:
                m = re.search(r'FUNC_RESULT .*registered_failures=(\d+)', out[f])
                if aborted(out[f]) or not m: bad = True
                else: regf += int(m.group(1))
            log(f'V={V:g}: confirm T={T} ps -> {"INVALID" if bad else f"registered failures {regf}"}')
            if not bad and regf == 0: break
            T = r10(max(T * 1.02, T + 10))
        else:
            R['status'] = 'NO_CONFIRM'; return
        R['T_fmax'] = T; R['fmax_GHz'] = 1e3 / T; R['status'] = 'OK'
        log(f'FMAX V={V:g} T={T} ps f={1e3/T:.4f} GHz')
        for tagp, Tq in (('fmax', T), ('250M', 4000)):
            if Tq < T or stopped(): continue
            d = os.path.join(base, f'power_{tagp}'); os.makedirs(d, exist_ok=True); make('power', d, Tq, tagp)
            for case in ('P1', 'P2'):
                f = f'cla4_power_{case}_{tagp}_tb.sp'; scale_file(os.path.join(d, f), V); t = run_ng(d, f)
                pd = re.search(r'^p_dut\s*=\s*([-\d.eE+]+)', t, re.M); fr = re.search(r'FUNC_RESULT .*', t)
                R[f'{case}_{tagp}_uW'] = float(pd.group(1)) * 1e6 if pd else None
                log(f'POWER V={V:g} {case} {tagp} T={Tq} ps P_dut={R[f"{case}_{tagp}_uW"]} uW | {fr.group(0) if fr else "no FUNC_RESULT"}')
    except Exception as ex:
        R['status'] = f'ERROR {ex}'; log(f'V={V:g}: ERROR {ex}')
    finally:
        json.dump(RES, open(os.path.join(UV, 'uv_results.json'), 'w'), indent=1)
def watcher():
    while True:
        time.sleep(5)
        if stopped():
            log('STOP_UV seen, killing ngspice')
            with LK:
                for p in list(PROCS): p.kill()
            return
if __name__ == '__main__':
    if os.path.exists(STOP): os.remove(STOP)
    log(f'=== undervolt job start, VDD list {VS}, NP={NP} ===')
    threading.Thread(target=watcher, daemon=True).start()
    th = [threading.Thread(target=do_v, args=(V,)) for V in VS]; [x.start() for x in th]; [x.join() for x in th]
    with open(os.path.join(UV, 'uv_results.csv'), 'w') as f:
        f.write('VDD_V,status,T_fmax_ps,fmax_GHz,P1_fmax_uW,P2_fmax_uW,P1_250M_uW,P2_250M_uW\n')
        for V in sorted(RES, reverse=True):
            R = RES[V]; f.write(','.join(str(R.get(k, '')) for k in ('V', 'status', 'T_fmax', 'fmax_GHz', 'P1_fmax_uW', 'P2_fmax_uW', 'P1_250M_uW', 'P2_250M_uW')) + '\n')
    log('=== UV JOB DONE ===')

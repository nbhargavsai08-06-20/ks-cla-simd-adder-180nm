"""Step 5G delay diagnosis: analysis (Bhargav Sai N, 2025102032). Reads diag/<run>/sim/*/diag_*_waves.txt only.
Definitions = Step 4F analyze_trans.py: tpd = last 50 % crossing of the core output in the k window minus the 50 %
crossing of the LATEST switching input-register Q. Window k = 5 (S2_fwd 1101/0001/1 -> 1001/0110/1): 22.0-26.0 ns.
Stage delay = 50 % (out, last crossing) - 50 % (latest-switching input of that gate, last crossing). Slew = 20-80 %.
usage: python3 analyze_diag.py <run dir>"""
import os, sys, json
RUN = sys.argv[1]; VDD = 1.8; T0, T1 = 22.0e-9, 26.0e-9
G = dict(gb1='qa0 qb0', pb1='qa0 qb0 gb1', gb2='qa1 qb1', pb2='qa1 qb1 gb2', gb3='qa2 qb2', pb3='qa2 qb2 gb3',
         gb4='qa3 qb3', pb4='qa3 qb3 gb4', cinb='qcin', g10='pb1 cinb gb1', g21='pb2 gb1 gb2', p21='pb2 pb1',
         g32='pb3 gb2 gb3', p32='pb3 pb2', g43='pb4 gb3 gb4', p43='pb4 pb3', c2b='p21 qcin g21', c3b='g10 p32 g32',
         g41b='g21 p43 g43', p41b='p43 p21', c4='p41b cinb g41b', x0='qcin pb1', s0='qcin pb1 x0', x1='g10 pb2',
         s1='g10 pb2 x1', z2='c2b pb3', s2='c2b pb3 z2', z3='c3b pb4', s3='c3b pb4 z3')
CELL = dict(gb1='NAND2 XG1', pb1='OAI21 XP1', gb2='NAND2 XG2', pb2='OAI21 XP2', gb3='NAND2 XG3', pb3='OAI21 XP3',
            gb4='NAND2 XG4', pb4='OAI21 XP4', cinb='INV XCI', g10='OAI21 XG10', g21='OAI21 XG21', p21='NOR2 XP21',
            g32='OAI21 XG32', p32='NOR2 XP32', g43='OAI21 XG43', p43='NOR2 XP43', c2b='AOI21 XG20', c3b='AOI21 XG30',
            g41b='AOI21 XG41', p41b='NAND2 XP41', c4='OAI21 XG40', x0='XNOR2 s0: NAND2', s0='XNOR2 s0: OAI21',
            x1='XNOR2 s1: NAND2', s1='XNOR2 s1: OAI21', z2='XOR2 s2: NOR2', s2='XOR2 s2: AOI21', z3='XOR2 s3: NOR2', s3='XOR2 s3: AOI21')
GROUP = dict(gb1='L0', pb1='L0', gb2='L0', pb2='L0', gb3='L0', pb3='L0', gb4='L0', pb4='L0', cinb='L0',
             g10='prefix', g21='prefix', p21='prefix', g32='prefix', p32='prefix', g43='prefix', p43='prefix',
             c2b='prefix', c3b='prefix', g41b='prefix', p41b='prefix', c4='prefix',
             x0='sum', s0='sum', x1='sum', s1='sum', z2='sum', s2='sum', z3='sum', s3='sum')
CORE = ('qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin gb1 gb2 gb3 gb4 pb1 pb2 pb3 pb4 cinb g10 g21 p21 g32 p32 g43 p43 '
        'c2b c3b g41b p41b c4 x0 x1 z2 z3 s0 s1 s2 s3').split()
INS = 'qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin'.split(); OUTS = 's0 s1 s2 s3 c4'.split()

def load(v):
    d = os.path.join(RUN, 'sim', v)
    tb = open(os.path.join(d, 'diag_%s_tb.sp' % v)).read()
    names = ['clk'] + CORE + ['q0', 'q1', 'q2', 'q3', 'qc']   # .save order written by make_diag.py (same in every variant)
    assert len(next(l for l in tb.split('\n') if l.startswith('.save')).split()) - 1 == len(names)
    t = []; cols = [[] for _ in names]
    for l in open(os.path.join(d, 'diag_%s_waves.txt' % v)):
        f = l.split()
        if len(f) < 2 * len(names): continue
        tt = float(f[0])
        if tt < T0 - 0.2e-9 or tt > T1 + 0.2e-9: continue
        t.append(tt)
        for i in range(len(names)): cols[i].append(float(f[2 * i + 1]))
    return t, dict(zip(names, cols))
def crosses(t, y, lev):
    r = []
    for i in range(1, len(t)):
        if t[i] < T0 or t[i - 1] > T1: continue
        a, b = y[i - 1] - lev, y[i] - lev
        if a == 0: continue
        if a * b <= 0 and a != b: r.append((t[i - 1] + (t[i] - t[i - 1]) * a / (a - b), 'R' if b > a else 'F'))
    return r
def info(t, y):
    c = crosses(t, y, VDD / 2)
    if not c: return None
    tl, dr = c[-1]
    lo, hi = (0.2, 0.8) if dr == 'R' else (0.8, 0.2)
    a = [x for x, _ in crosses(t, y, lo * VDD) if x <= tl]; b = [x for x, _ in crosses(t, y, hi * VDD) if x >= tl]
    slew = (b[0] - a[-1]) if a and b else float('nan')
    return dict(t=tl, dir=dr, n=len(c), first=c[0][0], slew=slew)
def analyse(v):
    t, W = load(v); I = {n: info(t, W[n]) for n in W if n != 'clk'}
    sw = [n for n in INS if I.get(n)]
    launch = max(sw, key=lambda n: I[n]['t']); tl = I[launch]['t']
    tpd = {o: (I[o]['t'] - tl) * 1e12 for o in OUTS if I.get(o)}
    def chain(node):
        ch = [node]
        while node in G:
            ins = [x for x in G[node].split() if I.get(x) and I[x]['t'] <= I[node]['t'] + 1e-15]
            if not ins: break
            node = max(ins, key=lambda x: I[x]['t']); ch.append(node)
        return ch[::-1]
    return dict(I=I, launch=launch, tl=tl, tpd=tpd, chain=chain('s2'), sw=sw)
vs = sorted(os.listdir(os.path.join(RUN, 'sim')), key=lambda v: (v not in ('pre', 'bare', 'junc', 'wire', 'full'), v))
R = {}
for v in vs:
    try: R[v] = analyse(v)
    except Exception as e: print('VARIANT %s: NO RESULT (%s)' % (v, e))
F = R['full']; P = R.get('pre'); B = R.get('bare')
print('=== k = 5 S2_fwd 1101/0001/1 -> 1001/0110/1, switching Qs:', ' '.join(F['sw']), '; launch (latest) =', F['launch'])
print('\n%-12s %8s %8s %8s %8s %8s %9s' % ('variant', 's0', 's1', 's2', 's3', 'c4', 'tCQ(b0)'))
for v in R:
    r = R[v]; print('%-12s %s %9.2f' % (v, ' '.join('%8.2f' % r['tpd'].get(o, float('nan')) for o in OUTS), (r['I']['qb0']['t'] - 22.0e-9) * 1e12 if r['I'].get('qb0') else float('nan')))
fs2 = F['tpd']['s2']
print('\nCHECK full s2 tpd = %.2f ps (Step 5G run2 table: 666.62 ps) -> %s' % (fs2, 'PASS' if abs(fs2 - 666.62) < 0.1 else 'MISMATCH'))
if P and B: print('CHECK bare vs pre s2 = %.2f vs %.2f ps (diff %.2f)' % (B['tpd']['s2'], P['tpd']['s2'], B['tpd']['s2'] - P['tpd']['s2']))
for ref in ('full', 'pre'):
    if ref not in R: continue
    print('\n=== critical chain to s2 (%s, back-traced by latest-switching input)' % ref)
    ch = R[ref]['chain']
    print('%-6s %-22s %-7s %4s | %s' % ('node', 'cell', 'group', 'dir', '  '.join('%-24s' % v for v in ('pre', 'bare', 'junc', 'wire', 'full') if v in R)))
    print('%-6s %-22s %-7s %4s | %s' % ('', '', '', '', '  '.join('%-24s' % 'stage ps / slew ps / #x' for v in ('pre', 'bare', 'junc', 'wire', 'full') if v in R)))
    for i, n in enumerate(ch):
        row = []
        for v in ('pre', 'bare', 'junc', 'wire', 'full'):
            if v not in R: continue
            I = R[v]['I']
            if not I.get(n): row.append('%-24s' % '-'); continue
            st = (I[n]['t'] - I[ch[i - 1]]['t']) * 1e12 if i and I.get(ch[i - 1]) else (I[n]['t'] - R[v]['tl']) * 1e12
            row.append('%-24s' % ('%7.2f / %6.2f / %d' % (st, I[n]['slew'] * 1e12, I[n]['n'])))
        print('%-6s %-22s %-7s %4s | %s' % (n, CELL.get(n, 'input reg Q'), GROUP.get(n, 'reg'), R[ref]['I'][n]['dir'], '  '.join(row)))
    print('(first stage = node 50 %% minus latest launch %s 50 %%; it is negative/zero when the chain starts on an earlier Q)' % R[ref]['launch'])
# group totals on the full chain
ch = F['chain']; tot = {}
for v in ('pre', 'full'):
    if v not in R: continue
    I = R[v]['I']; g = {}
    for i in range(1, len(ch)):
        if I.get(ch[i]) and I.get(ch[i - 1]): g[GROUP.get(ch[i], '?')] = g.get(GROUP.get(ch[i], '?'), 0) + (I[ch[i]]['t'] - I[ch[i - 1]]['t']) * 1e12
    tot[v] = g
print('\n=== stage-group totals along the full-variant chain (ps): ' + '; '.join('%s %s' % (v, ', '.join('%s %.2f' % kv for kv in g.items())) for v, g in tot.items()))
print('\n=== attribution, s2 tpd (ps)')
if P and B:
    j, w = R['junc']['tpd']['s2'] - B['tpd']['s2'], R['wire']['tpd']['s2'] - B['tpd']['s2']
    print('pre %.2f | bare %.2f | +junction only %.2f | +wiring only %.2f | interaction %.2f | full %.2f | total %.2f (+%.1f %%)' % (
        P['tpd']['s2'], B['tpd']['s2'], j, w, fs2 - B['tpd']['s2'] - j - w, fs2, fs2 - P['tpd']['s2'], 100 * (fs2 / P['tpd']['s2'] - 1)))
print('\n=== knock-outs: full minus the parasitics (junction + every C) of one net; delta = full - ko')
ks = sorted([v for v in R if v.startswith('ko_')], key=lambda v: -(fs2 - R[v]['tpd']['s2']))
for v in ks: print('%-12s s2 %8.2f  delta %7.2f ps  (%4.1f %% of full-bare)' % (v, R[v]['tpd']['s2'], fs2 - R[v]['tpd']['s2'], 100 * (fs2 - R[v]['tpd']['s2']) / (fs2 - B['tpd']['s2']) if B else 0))
json.dump({v: dict(tpd=R[v]['tpd'], chain=R[v]['chain'], launch=R[v]['launch'],
                   nodes={n: x for n, x in R[v]['I'].items() if x}) for v in R}, open(os.path.join(RUN, 'diag_results.json'), 'w'), indent=0)
print('\nRESULT: diag analysis written')

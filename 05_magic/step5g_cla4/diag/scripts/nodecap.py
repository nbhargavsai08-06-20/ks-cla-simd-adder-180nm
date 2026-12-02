"""Step 5G delay diagnosis: static per-net capacitance of the extracted cla4_top netlist (Bhargav Sai N, 2025102032).
[Est] hand-model numbers, NOT simulation: gate C = Cox*Weff*Leff + 2*CGDO*Weff per gate input (Cox from TOX 4.1 nm);
junction C = CJ*AD/AS + CJSW*PD/PS from the extracted areas/perimeters, at 0 V (Cj0) and as the W&H large-signal
average over a 0-1.8 V swing (Keq); wiring C = extracted C to a rail (Cw_gnd) and to other signal nets (Cw_cpl, counted
once, no Miller factor). Model values are typed in below from TSMC_180nm.txt (CMOSN / CMOSP); the file is not read.
Pre-layout (Step 4F, ldiff = 0) has only the gate C, so 'x' = Cpost / Cgate is the per-net load growth.
usage: python3 nodecap.py <extracted .spice> [net,net,...]"""
import re, sys
f = sys.argv[1]
txt = open(f).read().replace('\n+', ' ')
SUP = {'gnd', 'vddc', 'vddi', 'vddo', 'vddl', '0'}
def val(s):
    m = re.match(r'([-0-9.eE+]+)([a-zA-Z]*)', s); v = float(m.group(1)); u = m.group(2).lower()
    return v * {'f': 1e-15, 'p': 1e-12, 'n': 1e-9, 'u': 1e-6, 'm': 1e-3}.get(u[:1], 1)
mod = {'n': dict(cj=9.68858e-4, pb=0.8, mj=0.3864502, cjsw=2.512138e-10, pbsw=0.809286, mjsw=0.1060414, cgdo=7.08e-10, lint=1.571424e-8, wint=7.904732e-10),
       'p': dict(cj=1.172138e-3, pb=0.8421173, mj=0.4109788, cjsw=2.242609e-10, pbsw=0.8, mjsw=0.3752089, cgdo=6.32e-10, lint=3.028832e-8, wint=0)}
cox = 3.9 * 8.854e-12 / 4.1e-9
def keq(pb, m, V1=0.0, V2=1.8):   # W&H: average junction C factor for a reverse-bias swing V1..V2
    return (pb ** m) / ((V2 - V1) * (1 - m)) * ((pb + V2) ** (1 - m) - (pb + V1) ** (1 - m))
node = {}
def N(n): return node.setdefault(n, dict(wg=0, wc=0, cpl={}, cj0=0, cjeq=0, cg=0, ng=0))
for l in txt.split('\n'):
    t = l.split()
    if not t: continue
    if t[0].startswith('M') and len(t) > 5:
        d, g, s, b, model = t[1:6]; k = 'n' if 'CMOSN' in model else 'p'; p = dict(x.split('=') for x in t[6:] if '=' in x); M = mod[k]
        W = val(p['w']); L = val(p['l']); We = W - 2 * M['wint']; Le = L - 2 * M['lint']
        N(g)['cg'] += cox * We * Le + 2 * M['cgdo'] * We; N(g)['ng'] += 1
        for nn, A, P in ((d, 'ad', 'pd'), (s, 'as', 'ps')):
            a = val(p[A]); pe = val(p[P]); x = N(nn)
            x['cj0'] += M['cj'] * a + M['cjsw'] * pe
            x['cjeq'] += M['cj'] * a * keq(M['pb'], M['mj']) + M['cjsw'] * pe * keq(M['pbsw'], M['mjsw'])
    elif t[0].startswith('C') and len(t) >= 4:
        a, b2, c = t[1], t[2], val(t[3])
        for x, y in ((a, b2), (b2, a)):
            if y in SUP: N(x)['wg'] += c
            else: N(x)['wc'] += c; N(x)['cpl'][y] = N(x)['cpl'].get(y, 0) + c
nets = sys.argv[2].split(',') if len(sys.argv) > 2 else sorted(n for n in node if n not in SUP and '/' not in n and not n.startswith(('a', 'b', 'cin', 'clk', 'q')) or n.startswith(('qa', 'qb', 'qcin')))
print('all values fF [Est]; x = (Cg + Cjeq + Cw_gnd + Cw_cpl) / Cg')
print('%-8s %3s %7s %6s %6s %6s %6s %7s %5s  largest coupling' % ('net', 'ng', 'Cg', 'Cj0', 'Cjeq', 'Cw_gnd', 'Cw_cpl', 'Cpost', 'x'))
for n in nets:
    x = node[n]; post = x['cg'] + x['cjeq'] + x['wg'] + x['wc']; top = sorted(x['cpl'].items(), key=lambda z: -z[1])[:3]
    print('%-8s %3d %7.2f %6.2f %6.2f %6.2f %6.2f %7.2f %5.2f  %s' % (n, x['ng'], x['cg'] * 1e15, x['cj0'] * 1e15, x['cjeq'] * 1e15, x['wg'] * 1e15, x['wc'] * 1e15, post * 1e15,
          post / x['cg'] if x['cg'] else 0, ' '.join('%s:%.2f' % (a, b * 1e15) for a, b in top)))
ci = sorted(n for n in node if re.match(r'^X(G\d+|P\d+|S\d[no]?|CI)/', n))
print('\ncore-cell internal stack nodes: %d, total Cjeq %.2f fF, total wiring %.2f fF (pre-layout: 0)' % (
    len(ci), sum(node[n]['cjeq'] for n in ci) * 1e15, sum(node[n]['wg'] + node[n]['wc'] for n in ci) * 1e15))

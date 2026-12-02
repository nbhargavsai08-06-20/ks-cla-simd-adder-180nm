"""Step 5G rev2 (Bhargav Sai N, 2025102032): split an alterparam period-sweep testbench into one standalone
testbench per period. Reason: in run2, ngspice-45.2 aborted 7 of 17 alterparam re-runs with "Timestep too small ...
vcin#branch" (the first run of a file and every standalone testbench never aborted). Each output file keeps the
header unchanged except .param per and the .tran stop time, and keeps that period's checks and SWEEP line unchanged.
usage: split_sweep.py <sweep tb .sp> <out dir>  -> writes cla4_sweep_P<ps>_tb.sp, prints RESULT line."""
import os, re, sys
src, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)
L = open(src).read().split('\n')
ic = L.index('.control'); ie = L.index('.endc')
head, body, tail = L[:ic], L[ic + 1:ie], L[ie:]
blocks, cur = [], None
for ln in body:
    if ln.startswith('alterparam per='):
        cur = [ln]; blocks.append(cur)
    elif cur is not None: cur.append(ln)
    elif ln.strip(): raise SystemExit('unexpected line before first alterparam: ' + ln)
n = 0
for b in blocks:
    per = b[0].split('=', 1)[1].strip()
    trn = [x for x in b if x.startswith('tran ')]; assert len(trn) == 1, b[:3]
    stop = trn[0].split()[2]
    sw = [x for x in b if x.startswith('echo "SWEEP per_ps=')]; assert len(sw) == 1
    ps = re.search(r'per_ps=([\d.]+)', sw[0]).group(1).split('.')[0]
    h = []
    for x in head:
        if x.startswith('.param per='): x = '.param per=' + per
        elif x.startswith('.tran '): x = '.tran 1p ' + stop
        elif x.startswith('* ') and 'sweep' in x.lower() and not h: x = x + ' [rev2: standalone, period %s ps]' % ps
        h.append(x)
    assert sum(x.startswith('.param per=') for x in h) == 1 and sum(x.startswith('.tran ') for x in h) == 1
    ctrl = [x for x in b[1:] if x.strip() != 'reset']
    open(os.path.join(out, 'cla4_sweep_P%s_tb.sp' % ps), 'w').write('\n'.join(h + ['.control'] + ctrl + tail))
    n += 1
print('RESULT: OK, %d standalone period testbenches from %s' % (n, os.path.basename(src)))

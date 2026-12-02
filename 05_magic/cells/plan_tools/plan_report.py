"""Step 5D: run the plan checks for one cell and draw its figures (Bhargav Sai N, 2025102032).
PLAN ONLY: not Magic DRC, not Magic extraction."""
import os, hashlib
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Patch
import cellplan as cp

TITLE = 'Bhargav 2025102032'
COL = {'pwell': ('#f3e6c8', 1), 'nwell': ('#d9ead3', 1), 'm1': ('#6fa8dc', 0.45),
       'ndiff': ('#38a845', 0.75), 'ndc': ('#38a845', 0.95), 'pdiff': ('#b45f06', 0.75),
       'pdc': ('#b45f06', 0.95), 'psc': ('#b45f06', 0.95), 'nsc': ('#38a845', 0.95),
       'poly': ('#e06666', 0.85), 'pc': ('#e06666', 1)}
ORDER = ['pwell', 'nwell', 'ndiff', 'pdiff', 'ndc', 'pdc', 'psc', 'nsc', 'poly', 'pc', 'm1']

def analyse(cell, rects, labels, W, H, cells_sp, ref_name):
    g, notes = cp.paint(rects, W, H)
    chk = cp.run_rules(g, W, H)
    regs = cp.contact_regions(g)
    devs, nodes, probs = cp.extract(g, labels, W, H)
    txt = open(cells_sp).read()
    ports, refs, span = cp.ref_devices(txt, ref_name)
    cmp_rows, nbad = cp.compare(devs, refs, ports)
    return dict(g=g, notes=notes, chk=chk, regs=regs, devs=devs, nodes=nodes, probs=probs, ports=ports,
                refs=refs, span=span, cmp=cmp_rows, nbad=nbad, md5=hashlib.md5(txt.encode()).hexdigest())

def write_checks(cell, A, rects, labels, W, H, path, cells_sp):
    L = []
    p = L.append
    p(f'Step 5D {cell.upper()} plan checks (Bhargav Sai N, 2025102032). PLAN GEOMETRY ONLY: this is NOT a Magic DRC result.')
    p(f'Cell {W} x {H} lambda = {W*cp.LAMBDA_UM:.2f} x {H*cp.LAMBDA_UM:.2f} um = {W*H*cp.LAMBDA_UM**2:.2f} um2 [Derived from the plan]')
    p('Rules transcribed from SCN6M_DEEP.09.tech27 (line numbers in each row). Distances are conservative square-corner (Chebyshev) gaps.')
    p('')
    p('--- paint-model notes ---')
    p('\n'.join(A['notes']) if A['notes'] else '(none: every rectangle paints as intended)')
    p('')
    p('--- rule checks: status | check | plan value | minimum | tech-file rule | worst location ---')
    for r in A['chk'].rows:
        p(f'{r[0]} | {r[1]} | {r[2]} | {r[3]} | {r[4]} | {r[5]}')
    nf = A['chk'].report()
    p('')
    p('--- contact tiles and generated cuts (cifoutput squares 09 18 36: border 1, cut 2, separation 4) ---')
    ncut = 0
    for t, r in A['regs']:
        cs = cp.cuts(r); ncut += len(cs)
        enc = min(min(q[0] - r[0], q[1] - r[1], r[2] - q[2], r[3] - q[3]) for q in cs) if cs else None
        p(f'{t:3s} tile {r}: {len(cs)} cut(s), enclosure by its own diffusion/poly and metal1 = {enc} | cuts {cs}')
        if not cs or enc < 1: nf += 1; p('FAIL | contact without a fully enclosed cut')
    p(f'total cuts: {ncut}')
    p('')
    p('--- expected connectivity from the plan geometry (mini-extractor; Magic extraction is the authority) ---')
    for d in A['devs']:
        p(f"{d['kind']} gate={d['gate']} s/d={d['sd']} bulk={d['bulk']} W={d['W']} L={d['L']} lambda at {d['box']}")
    for pr in A['probs']: p('FAIL | ' + pr); nf += 1
    p('')
    p(f"--- comparison with .subckt {cell} in cells_4f.sp lines {A['span'][0]}-{A['span'][1]} (md5 {A['md5']}) ---")
    p(f"reference ports: {' '.join(A['ports'])}; plan labels in port order: {' '.join(l[0] for l in labels)}")
    if [l[0] for l in labels] != A['ports']: p('FAIL | label/port order differs from cells_4f.sp'); nf += 1
    for r in A['cmp']: p(r)
    nf += A['nbad']
    p('')
    p('--- diffusion nodes: area and perimeter (perimeter counts every edge, incl. the gate edge, as Magic does) ---')
    p(f"{'net':6s} {'type':4s} {'area l2':>8s} {'area um2':>9s} {'perim l':>8s} {'perim um':>9s} {'gate-edge l':>11s}")
    for (nm, k), v in sorted(A['nodes'].items()):
        p(f"{nm:6s} {k:4s} {v['area']:8d} {v['area']*cp.LAMBDA_UM**2:9.4f} {v['perim']:8d} {v['perim']*cp.LAMBDA_UM:9.3f} {v['gate_edge']:11d}")
    p('')
    p(f'RESULT: {"PASS" if nf == 0 else "FAIL"}, {len(A["chk"].rows)} rule checks, {nf} failure(s), {ncut} cuts, '
      f'{len(A["devs"])} devices vs {len(A["refs"])} in cells_4f.sp')
    open(path, 'w').write('\n'.join(L) + '\n')
    return nf, ncut

def plan_fig(cell, rects, labels, W, H, path, dims, subtitle):
    fig, ax = plt.subplots(figsize=(9.5, 13.5))
    for layer in ORDER:
        for (i, l, x1, y1, x2, y2, _) in rects:
            if l != layer: continue
            c, a = COL[l]
            ax.add_patch(Rectangle((x1, y1), x2 - x1, y2 - y1, facecolor=c, alpha=a, edgecolor='k', lw=0.6))
            if l in cp.CONTACTS:
                for q in cp.cuts((x1, y1, x2, y2)):
                    ax.add_patch(Rectangle((q[0], q[1]), 2, 2, facecolor='k', alpha=0.85))
            if l not in ('pwell', 'nwell'):
                ax.text(x2 - 0.2, y2 - 0.3, f'#{i}', fontsize=5, ha='right', va='top')
    for (t, x1, y1, x2, y2) in labels:
        ax.text((x1 + x2) / 2, (y1 + y2) / 2, t, ha='center', va='center', fontsize=10, weight='bold', color='navy')
    for kind, a, b, c, txt in dims:
        if kind == 'v':
            x, y1, y2 = a, b, c
            ax.annotate('', (x, y1), (x, y2), arrowprops=dict(arrowstyle='<->', lw=0.7))
            ax.text(x + (0.6 if x >= 0 else -0.6), (y1 + y2) / 2, txt, fontsize=7, ha='left' if x >= 0 else 'right', va='center')
        else:
            y, x1, x2 = a, b, c
            ax.annotate('', (x1, y), (x2, y), arrowprops=dict(arrowstyle='<->', lw=0.7))
            ax.text((x1 + x2) / 2, y + 0.7, txt, fontsize=7, ha='center')
    ax.set_xlim(-18, W + 22); ax.set_ylim(-7, H + 3); ax.set_aspect('equal')
    ax.set_xlabel('x (lambda, 1 lambda = 0.09 um)'); ax.set_ylabel('y (lambda)')
    ax.set_title(f'{TITLE} - Step 5D {cell.upper()} plan (to scale, PLAN ONLY, not drawn)\n{subtitle}\n'
                 "black squares = 2x2 cuts generated by 'squares 09 18 36'; #n = rectangle number", fontsize=9)
    ax.grid(True, lw=0.2)
    ax.legend(handles=[Patch(fc=COL[k][0], label=k) for k in ['pwell', 'nwell', 'ndiff', 'pdiff', 'poly', 'm1']],
              loc='upper right', fontsize=7)
    fig.tight_layout(); fig.savefig(path, dpi=200); plt.close(fig)

def stick_fig(cell, spec, path, W, H):
    """Stick diagram (W&H colour convention: green ndiff, brown pdiff, red poly, blue metal1, X contact).
    spec: list of (kind, data); kind in ndiff/pdiff/poly/m1 (polyline points), x (contact point),
    label (x, y, text), note (x, y, text). Points are the centre lines of the plan rectangles (lambda)."""
    fig, ax = plt.subplots(figsize=(6.5, 9.5))
    sty = {'ndiff': ('#38a845', 8, 1), 'pdiff': ('#b45f06', 8, 1), 'poly': ('#e06666', 2.5, 2), 'm1': ('#3d78c4', 3, 3)}
    for kind, d in spec:
        if kind in sty:
            c, lw, z = sty[kind]
            ax.plot([q[0] for q in d], [q[1] for q in d], color=c, lw=lw, zorder=z, solid_capstyle='butt' if 'diff' in kind else 'round')
        elif kind == 'x':
            ax.plot(d[0], d[1], 'kx', ms=10, mew=2, zorder=4)
        elif kind == 'label':
            ax.text(d[0], d[1], d[2], fontsize=11, weight='bold', va='center', ha='center', zorder=5)
        elif kind == 'note':
            ax.text(d[0], d[1], d[2], fontsize=7, ha='center', va='center', color='dimgray', zorder=5)
    ax.axhline(37, color='gray', lw=0.6, ls='--'); ax.text(W + 1, 37.8, 'well boundary', fontsize=6, color='gray')
    ax.set_xlim(-6, W + 9); ax.set_ylim(-3, H + 3); ax.set_aspect('equal'); ax.axis('off')
    ax.set_title(f'{TITLE} - Step 5D {cell.upper()} stick diagram\n(W&H colours: green ndiff, brown pdiff, red poly, '
                 'blue metal1, X contact;\ndrawn on the centre lines of the plan rectangles)', fontsize=9)
    fig.tight_layout(); fig.savefig(path, dpi=200); plt.close(fig)

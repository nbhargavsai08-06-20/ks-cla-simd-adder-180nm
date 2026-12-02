"""Step 5D shared plan checker for standard cells (Bhargav Sai N, 2025102032).

PLAN CHECKS ONLY. This is not Magic DRC and not Magic extraction; Magic's own DRC log and
extraction of the drawn cell are the only pass criteria.

What it does, on a 1-lambda raster built from a rectangle table in Magic paint order:
  1. paint model   : poly over ndiff -> nfet, poly over pdiff -> pfet; a contact (ndc, pdc, psc, nsc, pc)
                     replaces what is under it and carries metal1; metal1 over a contact stays the contact.
                     (This model reproduced Magic's saved inv.mag exactly in Step 5C, run1_draw.)
  2. rule checks   : width / spacing / overlap / overhang / area rules transcribed from
                     SCN6M_DEEP.09.tech27 (line numbers given with every rule).
  3. contact cuts  : generated with the cifoutput rule 'squares 09 18 36' (border 1, cut 2, sep 4 lambda).
  4. connectivity  : a small extractor (diffusion split by transistors, poly, metal1, contacts, wells and
                     ties, labels) that lists the devices, their nets, W, L and the junction area/perimeter
                     of every diffusion node; compared with the reference subcircuit from cells_4f.sp.
  5. figures       : to-scale dimensioned plan and a stick diagram drawn from the same table.
Units: lambda (1 lambda = 0.09 um).
"""
import re
from collections import defaultdict

LAMBDA_UM = 0.09
CONTACTS = {'ndc', 'pdc', 'psc', 'nsc', 'pc'}
NTYPE_DIFF = {'ndiff', 'ndc'}            # conducting n-diffusion (transistor channel excluded)
PTYPE_DIFF = {'pdiff', 'pdc'}
DIFF_ALL = {'ndiff', 'pdiff', 'nfet', 'pfet', 'ndc', 'pdc', 'psc', 'nsc'}
POLY_ALL = {'poly', 'pc', 'nfet', 'pfet'}
M1_ALL = {'m1', 'ndc', 'pdc', 'psc', 'nsc', 'pc'}
N_SIDE = {'ndiff', 'nfet', 'ndc'}
P_SIDE = {'pdiff', 'pfet', 'pdc'}

# ---------------------------------------------------------------- raster / paint model
def paint(rects, width, height):
    """rects: [(id, layer, x1, y1, x2, y2, purpose)] in paint order -> planes {'well','active','metal'}"""
    g = {'well': {}, 'active': {}, 'metal': {}}
    notes = []
    for n, t, x1, y1, x2, y2, _ in rects:
        for x in range(x1, x2):
            for y in range(y1, y2):
                if t in ('pwell', 'nwell'):
                    g['well'][(x, y)] = t
                elif t == 'm1':
                    g['metal'][(x, y)] = g['metal'].get((x, y)) if g['metal'].get((x, y)) in CONTACTS else 'm1'
                elif t in CONTACTS:
                    g['active'][(x, y)] = t; g['metal'][(x, y)] = t
                elif t == 'poly':
                    e = g['active'].get((x, y))
                    new = {None: 'poly', 'poly': 'poly', 'ndiff': 'nfet', 'pdiff': 'pfet', 'nfet': 'nfet', 'pfet': 'pfet'}.get(e)
                    if new is None:
                        notes.append(f'#{n}: poly painted over {e} at {(x, y)} (not modelled, kept {e})'); new = e
                    g['active'][(x, y)] = new
                elif t in ('ndiff', 'pdiff'):
                    e = g['active'].get((x, y))
                    if e not in (None, t): notes.append(f'#{n}: {t} over {e} at {(x, y)} (not modelled, kept {e})')
                    else: g['active'][(x, y)] = t
                else:
                    raise ValueError(t)
    for pl in g:
        for (x, y) in g[pl]:
            if not (0 <= x < width and 0 <= y < height):
                notes.append(f'{pl} material outside the cell at {(x, y)}')
    return g, notes

def cells_of(g, plane, types):
    return {k for k, v in g[plane].items() if v in types}

def components(cells):
    """4-connected components -> dict cell -> component id"""
    comp, cid = {}, 0
    for c in cells:
        if c in comp: continue
        stack = [c]; comp[c] = cid
        while stack:
            x, y = stack.pop()
            for nb in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                if nb in cells and nb not in comp:
                    comp[nb] = cid; stack.append(nb)
        cid += 1
    return comp

def gap(a, b):
    """Chebyshev gap between two unit squares (0 = touching, incl. corner)."""
    return max(abs(a[0] - b[0]) - 1, abs(a[1] - b[1]) - 1, 0)

def corner_only(a, b):
    return abs(a[0] - b[0]) == 1 and abs(a[1] - b[1]) == 1

# ---------------------------------------------------------------- rule checks
class Checker:
    def __init__(self, g, W, H):
        self.g, self.W, self.H = g, W, H
        self.rows = []

    def add(self, name, ok, value, need, rule, where=''):
        self.rows.append(('OK  ' if ok else 'FAIL', name, value, need, rule, where))

    def _plane_cells(self, types):
        out = set()
        for pl in ('well', 'active', 'metal'):
            out |= {k for k, v in self.g[pl].items() if v in types}
        return out

    def width(self, types, d, rule, plane=None):
        cells = cells_of(self.g, plane, types) if plane else self._plane_cells(types)
        bad = []
        for (x, y) in cells:
            ok = any(all((x0 + i, y0 + j) in cells for i in range(d) for j in range(d))
                     for x0 in range(x - d + 1, x + 1) for y0 in range(y - d + 1, y + 1))
            if not ok: bad.append((x, y))
        self.add(f'width {"/".join(sorted(types))} >= {d}', not bad, 'narrowest ok' if not bad else f'{len(bad)} cells', d, rule,
                 str(sorted(bad)[:3]) if bad else '')

    def spacing(self, A, B, d, rule, mode='touching_ok', planeA=None, planeB=None, corner_ok=False):
        ca = cells_of(self.g, planeA, A) if planeA else self._plane_cells(A)
        cb = cells_of(self.g, planeB, B) if planeB else self._plane_cells(B)
        comp = components(ca | cb) if mode == 'touching_ok' and planeA == planeB else None
        worst, where = None, ''
        cb_list = list(cb)
        for a in ca:
            for b in cb_list:
                if a == b: continue
                gp = gap(a, b)
                if gp >= d: continue
                if mode == 'touching_ok' and comp is not None and comp.get(a) == comp.get(b): continue
                if corner_ok and gp == 0 and corner_only(a, b): continue
                if worst is None or gp < worst: worst, where = gp, f'{a}->{b}'
        # report the smallest separation that is checked
        mins = None
        for a in ca:
            for b in cb_list:
                if a == b: continue
                if mode == 'touching_ok' and comp is not None and comp.get(a) == comp.get(b): continue
                if corner_ok and gap(a, b) == 0 and corner_only(a, b): continue
                gp = gap(a, b)
                mins = gp if mins is None else min(mins, gp)
        self.add(f'spacing {"/".join(sorted(A))} to {"/".join(sorted(B))} >= {d} ({mode})', worst is None,
                 mins if mins is not None else 'none present', d, rule, where)

    def overlap(self, well, inner, d, rule):
        """every cell within Chebyshev distance < d of an inner-type cell must be `well`; outside the cell
        boundary counts as a failure (conservative: the neighbour's well is not assumed)."""
        cells = self._plane_cells(inner)
        worst = None
        for (x, y) in cells:
            for i in range(x - d, x + d + 1):
                for j in range(y - d, y + d + 1):
                    if max(abs(i - x), abs(j - y)) > d: continue
                    if max(abs(i - x) - 1, abs(j - y) - 1, 0) >= d: continue
                    inside = 0 <= i < self.W and 0 <= j < self.H
                    if not inside or self.g['well'].get((i, j)) != well:
                        dist = max(abs(i - x) - 1, abs(j - y) - 1, 0)
                        worst = dist if worst is None else min(worst, dist)
        # value = smallest distance from an inner cell to a non-well cell or the cell edge
        val = self._min_dist_to_nonwell(cells, well)
        self.add(f'{well} overlap of {"/".join(sorted(inner))} >= {d}', worst is None, val, d, rule)

    def _min_dist_to_nonwell(self, cells, well):
        m = None
        for (x, y) in cells:
            for i in range(-1, self.W + 1):
                for j in range(-1, self.H + 1):
                    inside = 0 <= i < self.W and 0 <= j < self.H
                    if inside and self.g['well'].get((i, j)) == well: continue
                    dd = max(abs(i - x) - 1, abs(j - y) - 1, 0)
                    m = dd if m is None else min(m, dd)
        return m

    def area(self, types, a, rule):
        cells = self._plane_cells(types)
        comp = components(cells)
        sizes = defaultdict(int)
        for c, i in comp.items(): sizes[i] += 1
        mn = min(sizes.values()) if sizes else None
        self.add(f'area of each {"/".join(sorted(types))} region >= {a}', mn is None or mn >= a, mn, a, rule)

    def transistor_rules(self):
        act = self.g['active']
        for kind, diff in (('nfet', N_SIDE), ('pfet', P_SIDE)):
            fets = cells_of(self.g, 'active', {kind})
            comp = components(fets)
            groups = defaultdict(list)
            for c, i in comp.items(): groups[i].append(c)
            for i, cs in sorted(groups.items(), key=lambda kv: min(kv[1])):
                xs = [c[0] for c in cs]; ys = [c[1] for c in cs]
                x1, x2, y1, y2 = min(xs), max(xs) + 1, min(ys), max(ys) + 1
                tag = f'{kind} at x {x1}..{x2}, y {y1}..{y2}'
                # vertical gate: diffusion left/right, poly above/below
                cap_lo = min(next((k for k in range(0, 12) if act.get((x, y1 - k - 1)) not in ('poly', 'pc')), 12) for x in range(x1, x2))
                cap_hi = min(next((k for k in range(0, 12) if act.get((x, y2 + k)) not in ('poly', 'pc')), 12) for x in range(x1, x2))
                self.add(f'{tag}: poly overhang below', cap_lo >= 3, cap_lo, 3, 'Poly overhang of Transistor >= 3 (L13171-13172)')
                self.add(f'{tag}: poly overhang above', cap_hi >= 3, cap_hi, 3, 'L13171-13172')
                ok_types = diff | {'nfet', 'pfet'}
                ext_l = min(next((k for k in range(0, 12) if act.get((x1 - k - 1, y)) not in ok_types), 12) for y in range(y1, y2))
                ext_r = min(next((k for k in range(0, 12) if act.get((x2 + k, y)) not in ok_types), 12) for y in range(y1, y2))
                self.add(f'{tag}: diffusion overhang left', ext_l >= 4, ext_l, 4, 'Diffusion overhang of Transistor >= 4 (L13174-13175)')
                self.add(f'{tag}: diffusion overhang right', ext_r >= 4, ext_r, 4, 'L13174-13175')

    def report(self):
        nf = sum(1 for r in self.rows if r[0].startswith('FAIL'))
        return nf

# ---------------------------------------------------------------- the rule deck used for every cell
def run_rules(g, W, H):
    c = Checker(g, W, H)
    c.width({'nwell'}, 12, 'N-well width < 12 (L12883-12884)', 'well')
    c.width({'pwell'}, 12, 'P-well width < 12 (L12892-12893)', 'well')
    c.width(DIFF_ALL, 3, 'Diffusion width < 3 (L12895-12896)', 'active')
    c.width(POLY_ALL, 2, 'Poly width < 2 (L12910-12911)', 'active')
    c.width({'pc'}, 4, 'Poly contact width < 4 (L12925-12926)', 'active')
    for t in ('ndc', 'pdc', 'psc', 'nsc'):
        c.width({t}, 4, f'Diffusion contact width < 4 ({t}: L12946-12977)', 'active')
    c.width(M1_ALL, 3, 'Metal1 width < 3 (L12979-12980)', 'metal')
    c.spacing(DIFF_ALL, DIFF_ALL, 3, 'Diffusion spacing < 3 (L13108-13109)', 'touching_ok', 'active', 'active')
    c.spacing({'nwell'}, N_SIDE, 6, 'N-well spacing to N-Diffusion < 6 (L13111-13112)', 'touching_illegal', 'well', 'active')
    c.spacing(N_SIDE, P_SIDE, 12, 'N-Diffusion spacing to P-Diffusion < 12 (L13117-13118)', 'touching_illegal', 'active', 'active')
    c.overlap('nwell', P_SIDE, 6, 'N-well overlap of P-Diffusion < 6 (L13120-13121)')
    c.overlap('pwell', N_SIDE, 6, 'P-well overlap of N-Diffusion < 6 (L13123-13124)')
    c.overlap('nwell', {'nsc'}, 3, 'N-well overlap of N-Ohmic < 3 (L13126-13127)')
    c.overlap('pwell', {'psc'}, 3, 'P-well overlap of P-Ohmic < 3 (L13129-13130)')
    c.spacing({'ndiff', 'ndc'}, {'nsc'}, 9, 'N-Diffusion spacing to N-Ohmic < 9 (L13132-13133)', 'touching_illegal', 'active', 'active')
    c.spacing({'pdiff', 'pdc'}, {'psc'}, 9, 'P-Diffusion spacing to P-Ohmic < 9 (L13135-13136)', 'touching_illegal', 'active', 'active')
    c.spacing({'nwell'}, {'psc'}, 3, 'N-well spacing to P-Ohmic < 3 (L13138-13139)', 'touching_illegal', 'well', 'active')
    c.spacing({'pwell'}, {'nsc'}, 3, 'P-well spacing to N-Ohmic < 3 (L13141-13142)', 'touching_illegal', 'well', 'active')
    c.spacing({'nsc'}, {'psc'}, 6, 'N-Ohmic spacing to P-Ohmic < 6 (L13150-13151)', 'touching_illegal', 'active', 'active')
    c.spacing(N_SIDE, {'psc'}, 4, 'N-Diffusion spacing to P-Ohmic < 4 (L13153-13154)', 'touching_ok', 'active', 'active')
    c.spacing(P_SIDE, {'nsc'}, 4, 'P-Diffusion spacing to N-Ohmic < 4 (L13156-13157)', 'touching_ok', 'active', 'active')
    c.spacing(POLY_ALL, POLY_ALL, 3, 'Poly spacing < 3 (L13159-13160)', 'touching_ok', 'active', 'active')
    c.spacing({'nfet', 'pfet'}, {'nfet', 'pfet'}, 4, 'Transistor (gate) spacing < 4 (L13168-13169)', 'touching_ok', 'active', 'active')
    c.transistor_rules()
    c.spacing({'poly', 'pc'}, {'ndiff', 'pdiff', 'ndc', 'pdc', 'psc', 'nsc'}, 1,
              'Poly spacing to Diffusion < 1 (L13177-13178; corner-to-corner contact at a gate end is allowed, as in the DRC-clean INV)',
              'touching_illegal', 'active', 'active', corner_ok=True)
    c.spacing({'nfet'}, {'psc'}, 4, 'N-Transistor space to P-Ohmic < 4 (L13186-13187)', 'touching_illegal', 'active', 'active')
    c.spacing({'pfet'}, {'nsc'}, 4, 'P-Transistor space to N-Ohmic < 4 (L13189-13190)', 'touching_illegal', 'active', 'active')
    c.area({'psc', 'nsc'}, 16, 'Ohmic-Diffusion area < 16 (L13252-13253)')
    c.spacing({'pc'}, {'poly', 'pc'}, 4, 'Poly spacing to Poly contact < 4 (L13318-13319)', 'touching_ok', 'active', 'active')
    c.spacing({'pc'}, {'pc'}, 2, 'Poly contact spacing < 2 (L13327-13328)', 'touching_ok', 'active', 'active')
    c.spacing({'ndc', 'pdc', 'psc', 'nsc'}, {'ndc', 'pdc', 'psc', 'nsc'}, 2, 'Diffusion contact spacing < 2 (L13330-13331)', 'touching_ok', 'active', 'active')
    c.spacing({'nsc'}, {'pdc'}, 2, 'nsc spacing to pdc < 2 (L13345-13346)', 'touching_illegal', 'active', 'active')
    c.spacing({'psc'}, {'ndc'}, 2, 'psc spacing to ndc < 2 (L13348-13349)', 'touching_illegal', 'active', 'active')
    c.spacing({'nfet', 'pfet'}, {'ndc', 'pdc', 'psc', 'nsc'}, 1, 'Transistor spacing to Diffusion contact < 1 (L13393-13394)', 'touching_illegal', 'active', 'active')
    c.spacing(DIFF_ALL, {'pc'}, 1, 'Diffusion spacing to Poly contact < 1 (L13399-13400)', 'touching_illegal', 'active', 'active')
    c.spacing(DIFF_ALL, {'ndc', 'pdc', 'psc', 'nsc'}, 4, 'Diffusion spacing to Diffusion contact < 4 (L13402-13403)', 'touching_ok', 'active', 'active')
    c.spacing({'pc'}, {'ndc', 'pdc', 'psc', 'nsc'}, 2, 'Poly contact spacing to diffusion contacts < 2 (L13405-13406)', 'touching_illegal', 'active', 'active')
    c.spacing(M1_ALL, M1_ALL, 3, 'Metal1 spacing < 3 (L13408-13409)', 'touching_ok', 'metal', 'metal')
    return c

# ---------------------------------------------------------------- contact cuts (cifoutput squares 09 18 36)
BORDER, CUT, SEP = 1, 2, 4

def contact_regions(g):
    out = []
    for t in CONTACTS:
        cells = cells_of(g, 'active', {t})
        comp = components(cells)
        groups = defaultdict(list)
        for c, i in comp.items(): groups[i].append(c)
        for cs in groups.values():
            xs = [c[0] for c in cs]; ys = [c[1] for c in cs]
            r = (min(xs), min(ys), max(xs) + 1, max(ys) + 1)
            if (r[2] - r[0]) * (r[3] - r[1]) != len(cs): r = r + ('NOT RECTANGULAR',)
            out.append((t, r))
    return sorted(out, key=lambda q: (q[1][0], q[1][1]))

def cuts(r):
    x1, y1, x2, y2 = r[:4]
    def axis(a, b):
        span = b - a - 2 * BORDER
        n = max(0, (span + SEP) // (CUT + SEP))
        used = n * CUT + (n - 1) * SEP
        start = a + BORDER + (span - used) / 2
        return [(start + i * (CUT + SEP), start + i * (CUT + SEP) + CUT) for i in range(n)]
    return [(cx[0], cy[0], cx[1], cy[1]) for cx in axis(x1, x2) for cy in axis(y1, y2)]

# ---------------------------------------------------------------- connectivity (expected extraction)
def extract(g, labels, W, H):
    """labels: [(name, x1, y1, x2, y2)] on metal1. Returns (devices, nodes, netname, problems)."""
    act, met, well = g['active'], g['metal'], g['well']
    parent = {}
    def find(a):
        while parent.setdefault(a, a) != a:
            parent[a] = parent[parent[a]]; a = parent[a]
        return a
    def union(a, b): parent[find(a)] = find(b)
    def nb4(x, y): return ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1))
    groups = [('n', NTYPE_DIFF), ('p', PTYPE_DIFF), ('poly', {'poly', 'pc', 'nfet', 'pfet'}),
              ('psc', {'psc'}), ('nsc', {'nsc'})]
    for (x, y), t in act.items():
        for tag, s in groups:
            if t in s:
                parent.setdefault(('a', x, y), ('a', x, y))
                for n in nb4(x, y):
                    if act.get(n) in s: union(('a', x, y), ('a',) + n)
    for (x, y), t in met.items():
        parent.setdefault(('m', x, y), ('m', x, y))
        for n in nb4(x, y):
            if n in met: union(('m', x, y), ('m',) + n)
        if t in CONTACTS: union(('m', x, y), ('a', x, y))
    for (x, y), t in well.items():
        parent.setdefault(('w', x, y), ('w', x, y))
        for n in nb4(x, y):
            if well.get(n) == t: union(('w', x, y), ('w',) + n)
        a = act.get((x, y))
        if (t == 'pwell' and a == 'psc') or (t == 'nwell' and a == 'nsc'): union(('w', x, y), ('a', x, y))
    # transistor channels are NOT diffusion conductors, but gate cells are poly: handled by the groups above
    # (nfet/pfet are only in the poly group). Names from labels:
    names = {}
    problems = []
    for name, x1, y1, x2, y2 in labels:
        roots = {find(('m', x, y)) for x in range(x1, x2) for y in range(y1, y2) if (x, y) in met}
        if len(roots) != 1: problems.append(f'label {name}: covers {len(roots)} metal nets')
        for r in roots:
            if r in names and names[r] != name: problems.append(f'nets {names[r]} and {name} are shorted')
            names[r] = name
    auto = {}
    def netname(key):
        r = find(key)
        if r in names: return names[r]
        if r not in auto: auto[r] = f'n{len(auto) + 1}'
        return auto[r]
    devices = []
    for kind, dset in (('nfet', NTYPE_DIFF), ('pfet', PTYPE_DIFF)):
        fets = cells_of(g, 'active', {kind})
        comp = components(fets)
        grp = defaultdict(list)
        for c, i in comp.items(): grp[i].append(c)
        for cs in sorted(grp.values(), key=lambda v: min(v)):
            xs = [c[0] for c in cs]; ys = [c[1] for c in cs]
            x1, x2, y1, y2 = min(xs), max(xs) + 1, min(ys), max(ys) + 1
            gate = netname(('a', x1, y1))
            sd = set()
            for y in range(y1, y2):
                for x in (x1 - 1, x2):
                    if act.get((x, y)) in dset: sd.add(netname(('a', x, y)))
            bulk_well = 'pwell' if kind == 'nfet' else 'nwell'
            bulks = {netname(('w', x, y)) for (x, y) in cs if well.get((x, y)) == bulk_well}
            devices.append(dict(kind=kind, gate=gate, sd=sorted(sd), bulk=sorted(bulks), W=y2 - y1, L=x2 - x1,
                                box=(x1, y1, x2, y2)))
    # diffusion nodes: area and Magic-style perimeter (all region edges, incl. edges facing a gate)
    nodes = defaultdict(lambda: dict(area=0, perim=0, gate_edge=0, kind=''))
    for (x, y), t in act.items():
        if t in NTYPE_DIFF or t in PTYPE_DIFF:
            s = NTYPE_DIFF if t in NTYPE_DIFF else PTYPE_DIFF
            nm = netname(('a', x, y)); nd = nodes[(nm, 'n' if s is NTYPE_DIFF else 'p')]
            nd['area'] += 1
            for n in nb4(x, y):
                if act.get(n) not in s:
                    nd['perim'] += 1
                    if act.get(n) in ('nfet', 'pfet'): nd['gate_edge'] += 1
    return devices, dict(nodes), problems

def ref_devices(cells_sp_text, subckt, lam=1.0):
    """flatten X...nfet/pfet W={k*lambda} lines of a cells_4f.sp subckt -> devices in lambda"""
    lines = cells_sp_text.splitlines()
    s = next(i for i, l in enumerate(lines) if l.lower().startswith(f'.subckt {subckt} '))
    e = next(i for i in range(s, len(lines)) if lines[i].lower().startswith('.ends'))
    ports = lines[s].split()[2:]
    devs = []
    for l in lines[s + 1:e]:
        t = l.split()
        if not t or t[0].startswith('*'): continue
        name, d, gg, so, b, model = t[:6]
        m = re.match(r'W=\{(\d+)\*lambda\}', t[6])
        devs.append(dict(name=name, kind=model, gate=gg, sd=sorted({d, so}), bulk=[b], W=int(m.group(1)), L=2))
    return ports, devs, (s + 1, e + 1)

def compare(devs, refs, ports):
    """Port nets must match by name; internal (unlabelled) nets are matched by topology: every one-to-one
    mapping of plan internal nets onto reference internal nets is tried and the first exact match is kept."""
    import itertools
    ref_int = sorted({n for r in refs for n in [r['gate']] + r['sd'] if n not in ports})
    plan_int = sorted({n for d in devs for n in [d['gate']] + d['sd'] if n not in ports})
    best = None
    maps = [dict(zip(perm, ref_int)) for perm in itertools.permutations(plan_int, len(ref_int))] if len(plan_int) >= len(ref_int) else [{}]
    for mp in maps or [{}]:
        ren = lambda n: mp.get(n, n)
        mdevs = [dict(d, gate=ren(d['gate']), sd=sorted(ren(x) for x in d['sd'])) for d in devs]
        out, bad, pool = [], 0, list(mdevs)
        for r in refs:
            hit = next((d for d in pool if d['kind'] == r['kind'] and d['gate'] == r['gate'] and d['sd'] == r['sd']
                        and d['bulk'] == r['bulk'] and d['W'] == r['W'] and d['L'] == r['L']), None)
            if hit: pool.remove(hit)
            else: bad += 1
            out.append(('OK  ' if hit else 'FAIL') + f" | {r['name']}: {r['kind']} g={r['gate']} s/d={r['sd']} b={r['bulk'][0]} "
                       f"W={r['W']} L={r['L']} | " + (f"plan device at {hit['box']}" if hit else 'NO MATCH in plan'))
        for d in pool:
            bad += 1; out.append(f"FAIL | extra plan device {d}")
        if len(plan_int) != len(ref_int):
            bad += 1; out.append(f'FAIL | internal nets: plan {plan_int}, reference {ref_int}')
        note = 'internal-net mapping plan->reference: ' + (', '.join(f'{k}->{v}' for k, v in mp.items()) or 'none needed')
        if best is None or bad < best[1]: best = ([note] + out, bad)
        if bad == 0: break
    return best

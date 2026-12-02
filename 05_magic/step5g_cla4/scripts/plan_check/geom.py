"""Shared geometry helpers for Step 5G rev1 (scratch). Pure numpy, no installs."""
import re, numpy as np
from collections import deque
U = '/mnt/user-data/uploads/vlsi_pro/05_magic/cells/'
MAGF = {'inv': 'inv/run1_draw/magic/inv.mag', 'nand2': 'nand2/run1_draw/magic/nand2.mag',
        'nor2': 'nor2/run1_draw/magic/nor2.mag', 'aoi21': 'aoi21/run3_pm12c/magic/aoi21.mag',
        'oai21': 'oai21/run3_pm12c/magic/oai21.mag', 'tspc11': 'tspc11/run2_draw/magic/tspc11_flat.mag'}
M1L = {'metal1', 'ndcontact', 'pdcontact', 'polycontact', 'psubstratepcontact', 'nsubstratencontact', 'pm12contact'}

def readmag(t):
    lay, cur, labels = {}, None, {}
    for ln in open(U + MAGF[t]):
        m = re.match(r'<< (\S+) >>', ln)
        if m: cur = m.group(1); continue
        m = re.match(r'rect (-?\d+) (-?\d+) (-?\d+) (-?\d+)', ln)
        if m and cur != 'checkpaint': lay.setdefault(cur, []).append(tuple(map(int, m.groups())))
        m = re.match(r'rlabel \S+ (-?\d+) (-?\d+) (-?\d+) (-?\d+) \d+ (\S+)', ln)
        if m: labels[m.group(5)] = tuple(map(int, m.group(1, 2, 3, 4)))
    m1 = [r for k, v in lay.items() if k in M1L for r in v]
    return dict(lay=lay, m1=m1, labels=labels, w=labels['gnd'][2])

CELLS = {t: readmag(t) for t in MAGF}

def xf(r, X, Y, flip):
    x0, y0, x1, y1 = r
    return (X + x0, Y + 94 - y1, X + x1, Y + 94 - y0) if flip else (X + x0, Y + y0, X + x1, Y + y1)

def paint(g, r, v=1):
    g[r[1]:r[3], r[0]:r[2]] = v

def _sat(a):
    s = np.zeros((a.shape[0] + 1, a.shape[1] + 1), np.int64); s[1:, 1:] = a.cumsum(0).cumsum(1); return s
def _win(a, k):           # full[i,j]: k x k window with lower-left (i,j) completely 1
    s = _sat(a); H, W = a.shape
    out = np.zeros_like(a, dtype=bool)
    if H < k or W < k: return out
    tot = s[k:, k:] - s[:-k, k:] - s[k:, :-k] + s[:-k, :-k]
    out[:H - k + 1, :W - k + 1] = tot == k * k
    return out
def _dil(e, k):           # union of k x k windows anchored at set pixels
    s = _sat(e.astype(np.int64)); H, W = e.shape
    out = np.zeros_like(e)
    for_i = np.arange(H); for_j = np.arange(W)
    i0 = np.clip(for_i - k + 1, 0, None); j0 = np.clip(for_j - k + 1, 0, None)
    I1 = for_i + 1; J1 = for_j + 1
    tot = s[I1][:, J1] - s[i0][:, J1] - s[I1][:, j0] + s[i0][:, j0]
    return tot > 0
def width_viol(f, w):
    return f & ~_dil(_win(f, w), w)
def space_viol(f, s):
    pad = s + 2
    F = np.pad(f, pad); E = ~F
    clo = ~_dil(_win(E, s), s)
    return (clo & ~F)[pad:-pad, pad:-pad]

def components(f):
    H, W = f.shape; lab = -np.ones(f.shape, np.int64); n = 0
    ys, xs = np.nonzero(f)
    for y, x in zip(ys, xs):
        if lab[y, x] >= 0: continue
        q = deque([(y, x)]); lab[y, x] = n
        while q:
            a, b = q.popleft()
            for c, d in ((a + 1, b), (a - 1, b), (a, b + 1), (a, b - 1)):
                if 0 <= c < H and 0 <= d < W and f[c, d] and lab[c, d] < 0:
                    lab[c, d] = n; q.append((c, d))
        n += 1
    return lab, n

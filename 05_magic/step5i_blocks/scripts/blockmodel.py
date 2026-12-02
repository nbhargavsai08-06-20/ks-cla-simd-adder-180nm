"""Logic model of the CLA4 sub-blocks, net names as in 04_spice/cla4/lib/cla4_core.sp (Bhargav Sai N, 2025102032)."""
import json, os
def nets(a, b, cin):
    A = [(a >> i) & 1 for i in range(4)]; B = [(b >> i) & 1 for i in range(4)]
    v = {f'qa{i}': A[i] for i in range(4)}; v.update({f'qb{i}': B[i] for i in range(4)}); v['qcin'] = cin
    for i in range(4):
        v[f'gb{i+1}'] = 1 - (A[i] & B[i]); v[f'pb{i+1}'] = 1 - (A[i] ^ B[i])
    v['cinb'] = 1 - cin
    g = {i + 1: A[i] & B[i] for i in range(4)}; p = {i + 1: A[i] ^ B[i] for i in range(4)}
    c1 = g[1] | (p[1] & cin); c2 = g[2] | (p[2] & c1); c3 = g[3] | (p[3] & c2); c4 = g[4] | (p[4] & c3)
    v['g10'] = c1; v['c2b'] = 1 - c2; v['c3b'] = 1 - c3; v['c4'] = c4
    s = a + b + cin
    for i in range(4): v[f's{i}'] = (s >> i) & 1
    assert c4 == (s >> 4) & 1
    return v
def vectors():
    here = os.path.dirname(os.path.abspath(__file__))
    order = json.load(open(os.path.join(here, '..', '..', '..', '04_spice', 'cla4', 'vectors_512.json')))['order']
    return [(k >> 5, (k >> 1) & 15, k & 1) for k in order]

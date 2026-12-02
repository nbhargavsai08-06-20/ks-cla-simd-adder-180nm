"""Small SPICE reader (copy of gate3_scripts_rev1/spice_parse.py, unchanged except this line; Bhargav Sai N, 2025102032). Also reads R lines."""
import re

SUF = {'t': 1e12, 'g': 1e9, 'meg': 1e6, 'k': 1e3, 'm': 1e-3, 'u': 1e-6, 'n': 1e-9, 'p': 1e-12, 'f': 1e-15, 'a': 1e-18}

def num(s):
    m = re.match(r'^([-+]?[0-9.]+(?:e[-+]?\d+)?)(meg|[tgkmunpfa])?', s.lower())
    if not m: raise ValueError(s)
    return float(m.group(1)) * SUF.get(m.group(2) or '', 1.0)

def logical_lines(text):
    out = []
    for l in text.splitlines():
        if l.startswith('+') and out: out[-1] += ' ' + l[1:]
        else: out.append(l)
    return out

def read(path):
    """-> dict(subckt=name, ports=[...], mos=[dict], caps=[(n1, n2, F)], nodes=set, globals=[...])"""
    r = dict(subckt=None, ports=[], mos=[], caps=[], res=[], nodes=set(), globals=[])
    for l in logical_lines(open(path).read()):
        s = l.split()
        if not s or s[0].startswith('*'): continue
        k = s[0].lower()
        if k == '.subckt': r['subckt'], r['ports'] = s[1], s[2:]
        elif k == '.global': r['globals'] = s[1:]
        elif k[0] == 'm':
            d = dict(name=s[0], d=s[1], g=s[2], s=s[3], b=s[4], model=s[5])
            for kv in s[6:]:
                if '=' in kv:
                    a, v = kv.split('=', 1); d[a.lower()] = num(v)
            r['mos'].append(d); r['nodes'].update(s[1:5])
        elif k[0] == 'c':
            r['caps'].append((s[1], s[2], num(s[3]))); r['nodes'].update(s[1:3])
        elif k[0] == 'r':
            r['res'].append((s[0], s[1], s[2], num(s[3]))); r['nodes'].update(s[1:3])
    return r

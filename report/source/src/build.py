import re, html, subprocess, sys
body = open('body.html').read()
# code blocks
def code(m):
    fn, title = m.group(1), m.group(2)
    txt = open('code/' + fn).read().rstrip('\n')
    return f'<div class="code"><div class="codetitle">{title}</div><pre>{html.escape(txt)}</pre></div>'
body = re.sub(r'\{\{CODE:([^:]+):([^}]+)\}\}', code, body)
# number figures and tables
fig = {}; tab = {}
n = [0]
def figrep(m):
    n[0] += 1; i = m.group(1)
    if i: fig[i] = n[0]
    return m.group(0)
for m in re.finditer(r'<figure(?: id="([^"]+)")?', body): pass
out = []; k = 0; t = 0
def cap_fig(m):
    global k
    k += 1
    if m.group(1): fig[m.group(1)] = k
    return m.group(0)
body = re.sub(r'<figure(?: id="([^"]+)")?[^>]*>', cap_fig, body)
k2 = [0]
def figcap(m):
    k2[0] += 1
    return f'<figcaption><b>Figure {k2[0]}.</b> '
body = re.sub(r'<figcaption>', figcap, body)
def cap_tab(m):
    global t
    t += 1
    if m.group(1): tab[m.group(1)] = t
    return m.group(0)
body = re.sub(r'<table(?: id="([^"]+)")?[^>]*>', cap_tab, body)
t2 = [0]
def tabcap(m):
    t2[0] += 1
    return f'<caption><b>Table {t2[0]}.</b> '
body = re.sub(r'<caption>', tabcap, body)
def ref(m):
    r = m.group(1)
    if r in fig: return f'Figure {fig[r]}'
    if r in tab: return f'Table {tab[r]}'
    sys.exit('bad ref ' + r)
body = re.sub(r'\[\[([^\]]+)\]\]', ref, body)
# numbered headings + TOC
parts = 0; sec = [0, 0]; toc = []
def head(m):
    tag, cls, text = m.group(1), m.group(2) or '', m.group(3)
    hid = f'h{len(toc)}'
    mq = re.search(r'\s*\((Q\d+)\)\s*$', text)
    if mq and tag == 'h2': text = mq.group(1) + '. ' + text[:mq.start()]
    plain = re.sub('<[^>]+>', '', text)
    if tag == 'h1' and 'part' not in cls:
        return m.group(0)
    if tag == 'h1':
        toc.append((1, plain, hid))
    elif tag == 'h2':
        if 'nonum' in cls:
            toc.append((1, plain, hid))
        else:
            toc.append((2, plain, hid))
    else:
        return m.group(0)
    return f'<{tag} id="{hid}"{(" class=%s" % chr(34)+cls+chr(34)) if cls else ""}>{text}</{tag}>'
body = re.sub(r'<(h1|h2|h3)(?: class="([^"]+)")?>(.*?)</\1>', head, body)
pages = {}
try:
    pages = {l.split('\t')[0]: l.split('\t')[1].strip() for l in open('pages.tsv')}
except FileNotFoundError: pass
tl = ['<div class="tocl">']
for lev, text, hid in toc:
    if text == 'Contents': continue
    pg = pages.get(hid, '')
    tl.append(f'<div class="t{lev}"><a href="#{hid}">{text}</a><span class="dots"></span><span class="pg">{pg}</span></div>')
tl.append('</div>')
body = body.replace('{{TOC}}', '\n'.join(tl))
body = body.replace('&oplus;', '<span class="op">&oplus;</span>')
import optimg
body = optimg.run(body)
css = open('style.css').read()
open('report.html', 'w').write(f'<!doctype html><html><head><meta charset="utf-8"><title>Bhargav Sai N, 2025102032</title><style>{css}</style></head><body>{body}</body></html>')
print(len(fig), 'figures', len(tab), 'tables', len(toc), 'headings')

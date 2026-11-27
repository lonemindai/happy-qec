#!/usr/bin/env python3
# Presubmit round 2 (F12, F13): save the abstracts of the two papers PRIOR-ART rows 1-2 say were read,
# and of EVERY hit of Q1 (all:"HaPPY code") and Q4 (Ryu-Takayanagi x formal methods), with a
# formal-methods keyword scan of each FULL abstract (no abstract text is printed; round 3 adds authors, date and a topic-word scan, for the checker's size cap). Source: https://export.arxiv.org/api/query
import urllib.request, urllib.parse, xml.etree.ElementTree as ET, re, time, datetime
A = '{http://www.w3.org/2005/Atom}'
TOPIC = re.compile(r'\b(HaPPY|holograph\w*|entrop\w*|perfect tensor\w*|Ryu|Takayanagi|stabili[sz]er\w*)', re.I)
KW = re.compile(r'\b(Lean|Coq|Rocq|Isabelle|Agda|mathlib|proof assistant|formali[sz]\w*|machine-checked|formally verified|interactive theorem)', re.I)
def get(params):
    url = 'https://export.arxiv.org/api/query?' + urllib.parse.urlencode(params)
    with urllib.request.urlopen(url, timeout=60) as r: return ET.fromstring(r.read()), url
def dump(label, params):
    root, url = get(params)
    es = root.findall(A + 'entry')
    print(f'## {label}  ({len(es)} entries)  {url}')
    for e in es:
        i = e.find(A + 'id').text.rsplit('/', 1)[-1]
        t = ' '.join(e.find(A + 'title').text.split())
        s = ' '.join(e.find(A + 'summary').text.split())
        k = sorted(set(m.group(0) for m in KW.finditer(s)))
        tp = sorted(set(m.group(0).lower() for m in TOPIC.finditer(s)))
        au = ', '.join(a.find(A + 'name').text for a in e.findall(A + 'author'))
        pub = e.find(A + 'published').text[:10]
        print(f'{i} | {t}\n    authors: {au[:90]} | published {pub}\n    formal-methods keywords in full abstract: {k if k else "none"}\n    topic words in full abstract: {tp if tp else "none"}\n')
    time.sleep(3)
print('run', datetime.datetime.now(datetime.timezone.utc).strftime('%FT%TZ'))
dump('rows 1-2: QECLean paper and Lean-QEC paper', {'id_list': '2611.21236,2605.16523'})
dump('Q1 all hits: all:"HaPPY code"', {'search_query': 'all:"HaPPY code"', 'max_results': 30})
dump('Q4 all hits: Ryu-Takayanagi x formal methods', {'search_query': 'all:"Ryu-Takayanagi" AND (all:Lean OR all:Coq OR all:"proof assistant" OR all:formalization OR all:"formally verified" OR all:"machine-checked")', 'max_results': 30})

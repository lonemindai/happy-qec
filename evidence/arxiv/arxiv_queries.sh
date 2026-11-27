#!/bin/bash
# Bar 5 broadened arXiv API pass (F10). Each query: hit count (opensearch:totalResults) and the first 8 titles.
cd "$(dirname "$0")"
echo "run $(date -u +%FT%TZ) via https://export.arxiv.org/api/query"
i=0
while IFS= read -r q; do
  i=$((i+1))
  curl -sS -m 60 -G "https://export.arxiv.org/api/query" --data-urlencode "search_query=$q" --data-urlencode "max_results=8" -o q$i.xml -w "" || echo "curl failed Q$i"
  python3 - "$i" "$q" <<'EOF'
import re,sys
i,q=sys.argv[1],sys.argv[2]; t=open(f'q{i}.xml').read()
m=re.search(r'<opensearch:totalResults[^>]*>(\d+)<',t)
print(f"Q{i} total={m.group(1) if m else 'NO-RESPONSE'} bytes={len(t)} :: {q}")
for e in re.findall(r'<entry>(.*?)</entry>',t,re.S):
  print('   ',re.search(r'<id>(.*?)</id>',e).group(1).split('/abs/')[-1],'|',' '.join(re.search(r'<title>(.*?)</title>',e,re.S).group(1).split())[:120])
EOF
  sleep 4
done <<'EOF'
all:"HaPPY code"
all:"holographic code" AND (all:Lean OR all:Coq OR all:Isabelle OR all:"proof assistant" OR all:"formal verification" OR all:"formally verified")
all:"perfect tensor" AND (all:Lean OR all:Coq OR all:Isabelle OR all:"proof assistant" OR all:formalization OR all:"formally verified")
all:"Ryu-Takayanagi" AND (all:Lean OR all:Coq OR all:"proof assistant" OR all:formalization OR all:"formally verified" OR all:"machine-checked")
all:stabilizer AND all:entropy AND (all:"proof assistant" OR all:"Lean 4" OR all:mathlib OR all:"machine-checked" OR all:Isabelle OR all:Coq)
all:"tensor network" AND (all:"Lean 4" OR all:mathlib OR all:"proof assistant" OR all:"machine-checked")
all:"quantum error correction" AND (all:"Lean 4" OR all:mathlib OR all:"proof assistant")
all:"holographic" AND all:"Lean 4"
EOF

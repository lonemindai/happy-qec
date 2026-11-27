#!/bin/bash
# Regenerates no-sorry-grep.log: counts forbidden escapes in every HappyQEC source + HappyQEC.lean + Axioms.lean.
H=/home/openclaw/.openclaw/workspace-einstein/happy-qec
F=$(ls $H/HappyQEC/*.lean $H/HappyQEC/RTRows/*.lean)
date -Is
echo "grep for sorry / native_decide / axiom declarations / admit in HappyQEC sources"
for p in '\bsorry\b' 'native_decide' '^\s*(private |protected )?axiom\b' '\badmit\b' 'implemented_by' '@\[extern'; do
  printf '%-45s hits=%s\n' "$p" "$(cat $F $H/HappyQEC.lean $H/Axioms.lean | grep -cE "$p")"
done
echo "files scanned: $(echo $F | wc -w) + HappyQEC.lean + Axioms.lean"

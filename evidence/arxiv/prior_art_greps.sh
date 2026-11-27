#!/bin/bash
# PRIOR-ART rows 1, 3, 4, 5 (round 3: QECLean and mathlib added): the exact case-insensitive searches over every *.lean file
# of the QECLean checkout, the mathlib checkout at QECLean's pin, and the physlib and TNLean clones; then rows 6 and 7.
# Prints the commit, then for each term the number of matching files and up to 3 example declaration/file hits.
P=/home/openclaw/.openclaw/workspace-einstein/happy-qec/.lake/packages
for R in $P/QEC $P/mathlib /tmp/pa-clones/physlib /tmp/pa-clones/TNLean; do
  echo "== $R  commit $(git -C $R rev-parse HEAD)  run $(date -Is)  lean files: $(find $R -name '*.lean' -not -path "$R/.lake/*" | wc -l)  toolchain: $(cat $R/lean-toolchain 2>/dev/null)"
  echo "  mathlib rev in its lake-manifest.json: $(python3 -I -c "import json,sys
try: print(next((x.get('rev') for x in json.load(open(sys.argv[1]))['packages'] if x.get('name')=='mathlib'), 'none (no mathlib entry)'))
except Exception as e: print('no manifest:', type(e).__name__)" $R/lake-manifest.json)"
  for t in 'cs:HaPPY' 'happy' 'holograph' 'perfect.?tensor' '\bRyu\b|Takayanagi' 'min.?cut|mincut' 'stabili[sz]er' 'stabili[sz]er.*entropy|entropy.*stabili[sz]er' 'von.?Neumann|Sᵥₙ|vonNeumann' 'partial.?trace|traceLeft|traceRight|ptrace' 'symplectic' 'Pauli' 'vonNeumannEntropy' 'partialTrace' 'StabilizerCode'; do
    o=-i; case $t in cs:*) t=${t#cs:}; o=;; esac   # cs: = case-sensitive (mathlib has the English word "happy")
    n=$(grep -rEl $o --include=*.lean --exclude-dir=.lake -e "$t" $R | wc -l)
    printf '  %-48s files=%s\n' "$t${o:+ (-i)}" "$n"
    grep -rEl $o --include=*.lean --exclude-dir=.lake -e "$t" $R | head -1 | sed "s#$R/#      e.g. #"
  done
done
echo "== cited locations (PRIOR-ART row 4): physlib von Neumann entropy definition"
grep -n "def Sᵥₙ" /tmp/pa-clones/physlib/QuantumInfo/Entropy/VonNeumann.lean | sed 's#^#    QuantumInfo/Entropy/VonNeumann.lean:#'
echo "== row 6: /tmp/pa-yoneda/tnq.pdf  sha256 $(sha256sum /tmp/pa-yoneda/tnq.pdf | cut -c1-64)  (text by PyMuPDF; every occurrence of 'Lean', with context)"
python3 -P -W ignore -c "
import fitz, re
t = ' '.join(p.get_text() for p in fitz.open('/tmp/pa-yoneda/tnq.pdf')).replace(chr(10), ' ')
ms = list(re.finditer(r'Lean', t))
print('  chars', len(t), '| occurrences of Lean:', len(ms), '| occurrences of theorem prover / proof assistant / mathlib:', len(re.findall(r'(?i)theorem prover|proof assistant|mathlib', t)))
for m in ms: print('    ...' + t[max(0, m.start() - 90):m.start() + 110] + '...')
"
echo "== row 7: git ls-remote https://github.com/jimscarver/QuantumLogicalFramework  run $(date -Is)"
GIT_TERMINAL_PROMPT=0 git ls-remote https://github.com/jimscarver/QuantumLogicalFramework > /tmp/row7.txt 2>&1; e=$?
sed 's/^/    /' /tmp/row7.txt | head -3; echo "    exit $e"

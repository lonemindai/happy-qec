#!/bin/bash
cd "$(dirname "$0")/../.."
echo "print lines in Axioms.lean: $(grep -c '^#print axioms' lean/Axioms.lean)"
echo "axiom lines: $(grep -cE "depends on axioms|does not depend on any axioms" evidence/build/axioms.log) (of which no axioms at all: $(grep -c "does not depend on any axioms" evidence/build/axioms.log))"
echo "non-standard axiom lines: $(grep "depends on axioms" evidence/build/axioms.log | grep -vcE "\[(propext|Classical.choice|Quot.sound)(, (propext|Classical.choice|Quot.sound))*\]$")"
tail -1 evidence/build/axioms.log
grep -E "hits=" evidence/build/no-sorry-grep.log
grep -E "Build completed|^EXIT" evidence/build/full-build.log
echo "per-module EXIT 0 rows: $(grep -c "| EXIT 0 |" evidence/build/SUMMARY.txt) of $(grep -c "^HappyQEC\." evidence/build/SUMMARY.txt); $(tail -1 evidence/build/SUMMARY.txt)"
bash evidence/bar4_coverage.sh
a=$(sed -n 3p evidence/build/data-sha.log | cut -c1-64); b=$(sed -n 4p evidence/build/data-sha.log | cut -c1-64)
echo "Data.lean built file and part1+part2 hash equal: $([ "$a" = "$b" ] && echo yes || echo NO) (${a:0:8}...${a:60:4}; not a delivered file)"
echo "extract header records the same hash: $(grep -c "${a:0:16}" lean/HappyQEC/Data.lean.extract.txt) line(s)"

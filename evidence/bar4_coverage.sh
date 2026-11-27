#!/usr/bin/env bash
# Bar 4 coverage: every def/theorem/lemma/instance/abbrev/structure name declared at column 0
# (optionally after noncomputable/private/protected/@[...]) in lean/HappyQEC/*.lean, the Data extract
# and RTRows must appear backticked in REPORT.md or INDEX.md (round 2: index split out). rt_row0..41 are covered by the range row.
cd "$(dirname "$0")/.." || exit 2
miss=0; tot=0
for f in $(ls lean/HappyQEC/*.lean | grep -v "/Data.lean$") lean/HappyQEC/Data.lean.extract.txt lean/HappyQEC/RTRows/*.lean; do
  for n in $(grep -oE '^(@\[[^]]*\] )?((noncomputable|private|protected) )*(theorem|lemma|def|abbrev|instance|structure) [^ :({]+' "$f" | awk '{print $NF}'); do
    tot=$((tot+1))
    case $n in rt_row[0-9]*) cat REPORT.md INDEX.md | grep -q "rt_row0 … rt_row41" && continue;; esac
    grep -qE "\`([A-Za-z0-9_.]*\.)?$n( [^\`]*)?\`" <(cat REPORT.md INDEX.md) || { echo "MISSING $f $n"; miss=$((miss+1)); }
  done
done
echo "declarations=$tot missing=$miss"

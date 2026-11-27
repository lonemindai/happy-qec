#!/bin/bash
# compact a lake build log: keep the header, every line naming HappyQEC, errors, sorry, and the time/exit lines.
# (The dropped lines are QECLean's own linter output replayed by lake, and the continuation lines of
# deprecation hints; the full logs stay in happy-qec/logs/.) Round 4: the last two lines account for
# every dropped line, so the reader can check that no HappyQEC message or error was dropped.
K='^20[0-9]{2}-|^lake |HappyQEC|error|sorry|Elapsed|Maximum resident|Build completed|^EXIT|Exit status'
grep -E "$K" "$1"
n=$(wc -l < "$1"); k=$(grep -cE "$K" "$1")
h=$(grep -vE "$K" "$1" | grep -cE '^(warning|info|error):')
hq=$(grep -vE "$K" "$1" | grep -E '^(warning|info|error):' | grep -cvE '^(warning|info): (QEC|Mathlib|Batteries|Aesop|Qq)/')
echo "compact: $n lines in, $k kept, $((n-k)) dropped; dropped message headers (warning:/info:/error: lines): $h, of which not from an upstream package (QEC/Mathlib/Batteries/Aesop/Qq): $hq"

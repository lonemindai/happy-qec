#!/bin/bash
cd "$(dirname "$0")/../.."
grep -E "^\| \*\*(3[a-d]|N)\*\*" REPORT.md | cut -d"|" -f2,3 | cut -c1-140
echo "ledger rows: $(grep -cE "^\| \*\*(3[a-d]|N)\*\*" REPORT.md)"
grep -h "depends on axioms" evidence/build/axioms.log | grep -E "card_regionSet|stabEntropy_presentation|_eq_support|rank_of_certRankB|any_phases|perfectC|stabEntropy_compl|lagrangian|contracted_from_tiles|happy_rt"

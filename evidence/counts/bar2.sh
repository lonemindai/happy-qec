#!/bin/bash
# Bar 2 count: every bridge theorem has an axioms line; timing table; T4 pass-4 result.
cd "$(dirname "$0")/../.."
B='(pairwise_commute_of_allCommuteB|checkMatrix_map_elemOfMask|rowsLinearIndependent_of_check|zeroColsMat_map_elemOfMask|rank_of_certRankB|stabEntropy_of_certRankB|regionOK_sound|MinCut.cutCertOK_sound|perfectB_iff|tile_matches_fiveQubit|contracted_from_tiles|Tile.mulVec_opOfMask|Tile.T513_is_stabilizer_state|vecOf_eq_chainOfMask|ofRows_row_eq_chainOfMask|popc_eq_bitCount)'"'"
grep -E "$B" evidence/build/axioms.log
echo "bridge theorems with axiom lines: $(grep -cE "$B" evidence/build/axioms.log) of 16"
echo "data theorems about the tile rows (not bridges; conjuncts of happy_rt):"; grep -E "tileRows_layout|legs_partition" evidence/build/axioms.log
echo "unbridged kernel checks left (T513_stabilizer_min_weight, pauliAct): $(grep -rcE 'T513_stabilizer_min_weight|pauliAct' lean/HappyQEC/*.lean | awk -F: '{s+=$2} END {print s}')"
cat evidence/timing/pass3/profile-table.txt
echo "T4 qec pass4 (lean timed directly):"; grep -hE "terminated|User time|System time|Elapsed|Maximum res|^EXIT" evidence/timing/pass4/T4_42_indep_qec.run1.log evidence/timing/pass4/T4_42_indep_qec.log
grep -h "KILL" evidence/timing/pass4/memguard-journal.txt | grep -o "KILL pid=[0-9]* [a-z0-9]* [0-9]*MB"

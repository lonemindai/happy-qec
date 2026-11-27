#!/usr/bin/env bash
# F12 audit: for each locally proved fact, search QECLean v0.2.0 (pinned checkout) for a theorem that
# already states it, and list the QECLean names the local proof calls. Output: evidence/qeclean_overlap_audit.log
Q=/home/openclaw/.openclaw/workspace-einstein/happy-qec/.lake/packages/QEC/QEC
H=/home/openclaw/.openclaw/workspace-einstein/happy-qec/HappyQEC
echo "QECLean commit: $(git -C $Q/.. rev-parse HEAD)   run: $(date -Is)"
s() { # label, regex
  n=$(/usr/bin/grep -rEil --include=*.lean -e "$2" $Q | wc -l)
  printf '%-58s regex=%-45s QECLean files=%s\n' "$1" "$2" "$n"
  /usr/bin/grep -rEin --include=*.lean -e "$2" $Q | /usr/bin/grep -E "^[^:]+:[0-9]+:[[:space:]]*(theorem|lemma|def|noncomputable def|abbrev)" | head -5 | sed "s#$Q/##; s/^/    /" | cut -c1-170
}
s "zeroCols / column-zeroing map, kernel"            "zeroCols|zero_cols|zeroColumns"
s "support subspace dimension (suppSub)"             "suppSub|finrank.*support|support.*finrank"
s "rank-nullity on sympImage restricted"             "finrank_map_add|finrank_range_add_finrank_ker"
s "Lagrangian / maximal isotropic / self-orthogonal" "lagrang|isotropic|sympOrthogonal.*= *.*sympImage|selfOrthogonal"
s "orthogonal of a coordinate subspace"              "orthogonal.*suppSub|suppSub.*orthogonal|orthogonal_single"
s "count of group elements supported in a region"    "regionSet|supported.*card|card.*supported|restrict.*card"
s "entropy"                                          "entropy"
s "partial trace / reduced density"                  "partialTrace|partial_trace|densityMatrix|reducedState"
s "perfect tensor"                                   "perfect"
s "min-cut / graph cut"                              "minCut|min_cut|IsMinCut"
s "vecOf / ofRows on masks (F2Mask analogues)"       "chainOfMask|ofMask|vecOfMask"
s "Matrix.rank certificate"                          "Matrix.rank|rank_eq|RankCertificate"
s "Pauli matrix action on a basis vector (mulVec)"   "mulVec|toMatrix_apply|toMatrix.*basis"
s "phase independence of entropy / sympImage"        "sympImage.*phase|phase.*sympImage"
# round-2 additions (presubmit 45b1aba8 F2): the single-qubit Pauli <-> bits dictionary
s "bits -> single-qubit Pauli constructor"           "Bool → Bool → PauliOperator|ofSymplecticSingle|fromSymplectic|ofSymplectic|pauliOfBits"
s "QECLean X/Z bit of a Pauli (forward map)"         "def xBit|def zBit|def symplecticBit"
s "single-qubit symplectic product table"            "symplecticProductSingle_eq|symplecticProductSingle.*xBit"
echo
# round-2 addition (presubmit 45b1aba8 F3): name regexes cannot show absence, so list EVERY QECLean
# theorem/lemma whose declaration line mentions finrank or card, for a reader to check by hand
# against zeroCols / suppSub / colQubit / card_regionSet.
echo "Every QECLean theorem/lemma whose declaration line mentions finrank or card:"
/usr/bin/grep -rEn --include=*.lean -e "^[[:space:]]*(theorem|lemma)[^:]*.*\b(finrank|card)" $Q | sed "s#$Q/##; s/^/    /" | cut -c1-200
echo
echo "QECLean names called by the local proofs (Entropy, Symmetry, Signs, Support, Network, Tile):"
/usr/bin/grep -ohE "(StabilizerGroup\.)?(sympImage_le_sympOrthogonal|finrank_sympImage|sympOrthogonal_sup|sympBilinForm_nondegenerate|mem_sympImage_iff|toSymplectic_injOn|card_eq_two_pow_finrank[a-z_]*|sympImage_mkStabilizerFromGenerators|sympImage_eq_span_of_toSubgroup_eq_closure|sympSpan[a-z_]*|code_has_distance_three|toSymplectic_eq_ite|rowMask|testBit_ofBitsFrom|linearIndependent_rows_of_mul_eq_one|mul_certMatrix_eq_one|commutes_iff_symplectic_inner_zero)" $H/*.lean | sort | uniq -c

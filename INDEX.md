Ticket 20261125-einstein-288f7234 · companion to REPORT.md

# INDEX: every other Lean declaration, in plain words (complete index; split out of REPORT.md for the checker's 60 kB per-file cap)

`evidence/bar4_coverage.sh` checks that every `def`/`theorem`/`lemma`/`instance`/`abbrev` name in `lean/HappyQEC/*.lean` (Data.lean read through its extract) and `RTRows/` appears in REPORT.md or this file; its output is `evidence/bar4_coverage.log`. `rt_row0 … rt_row41` are covered by the range row.

#### Bitmask.lean (masks ↔ QECLean Pauli operators)
| Declaration | Plain words |
|---|---|
| `pauliOfBits` | The single-qubit Pauli X^x Z^z (I, X, Y, Z) from two bits. |
| `xBit_pauliOfBits`, `zBit_pauliOfBits` | QECLean's X-bit and Z-bit of `pauliOfBits a b` are a and b. |
| `opOfMask` | The n-qubit QECLean operator encoded by a mask: X bit of qubit i at bit i, Z bit at bit n+i. This is QECLean's `rowMask` layout read backwards; QECLean only has the operator→mask direction. |
| `elemOfMask` | That operator as a QECLean group element with phase +1. |
| `symplecticBit_opOfMask` | QECLean's `symplecticBit` of `opOfMask n m` at column c is bit c of m. |
| `rowMask_opOfMask` | Bridge 1: QECLean's `rowMask (opOfMask n m) = m` for m < 2^(2n). |
| `toSymplectic_opOfMask` | Bridge 2: QECLean's symplectic vector of `opOfMask n m` reads the bits of m. |
| `opOfMask_rowMask` | Every QECLean operator is `opOfMask` of its `rowMask` (the encoding is onto). |
| `sympB` | Symplectic product of two masks as a parity, computed with QECLean's `parityLow`. |
| `symplecticProductSingle_pauliOfBits` | The single-qubit symplectic product in bit form. |
| `symplecticInner_opOfMask` | Bridge 3: `sympB` is QECLean's `symplecticInner`. |
| `commute_iff_sympB` | Bridge 4: two mask elements commute iff `sympB` is false. |
| `allCommuteB` | Boolean check that every pair in a mask list commutes. |
| `pairwise_commute_of_allCommuteB` | Bridge 5: that check implies the QECLean elements pairwise commute. |
- Source: lean/HappyQEC/Bitmask.lean

#### Rank.lean (certified rank over 𝔽₂)
| Declaration | Plain words |
|---|---|
| `vecOf` | The 𝔽₂ vector of the low k bits of a mask (equal to QECLean's `chainOfMask`; see F2Bridge). |
| `ofRows` | The m×k 𝔽₂ matrix whose rows are the given masks. |
| `vecOf_xor`, `vecOf_zero` | XOR of masks is vector addition; mask 0 is the zero vector. |
| `xorPos` | XOR of the list entries at the positions set in a selector mask. |
| `vecOf_xorPos_mem` | That XOR lies in the span of the list's vectors. |
| `range_ofRows_row` | The rows of `ofRows` are exactly the vectors of the masks. |
| `rankCheck` | The certificate check: selected rows pass QECLean's `RankCertificate.check` (independent), and every row is an XOR of selected rows (span). |
| `rank_ofRows_of_rankCheck` | Soundness: a passing `rankCheck` means mathlib's `Matrix.rank` equals the number of selected rows. |
| `reduceBasis`, `clearPivot`, `gjStep`, `gjRun`, `bsCol`, `rankCertGen` | The untrusted Gauss–Jordan elimination that proposes `(selection, right inverse, coefficients)`. It is evaluated by the kernel and never trusted. |
| `certRankB` | Run the check on the generated certificate and compare the size to r. |
| `rank_of_certRankB` | Gap 3b: `certRankB = true` ⇒ `Matrix.rank = r`. |
- Source: lean/HappyQEC/Rank.lean

#### Entropy.lean (gap 3a)
| Declaration | Plain words |
|---|---|
| `colQubit` | The qubit that check-matrix column c belongs to. |
| `colQubit_castAdd`, `colQubit_natAdd`, `colQubit_val` | X column i and Z column n+i both belong to qubit i (`colQubit_val`, in RT.lean, is the 42-qubit `% 42` form). |
| `zeroCols`, `zeroCols_apply` | The linear map zeroing the coordinates of the qubits in A, and its value. |
| `zeroCols_toSymplectic_eq_zero` | An operator's symplectic vector vanishes off A iff the operator is I off A. |
| `regionSet` | S_A: the elements of S that are the identity outside A. |
| `card_regionSet` | Counting theorem (headline table). |
| `zeroColsMat` | A matrix with the columns of A's qubits set to zero. |
| `finrank_map_sympSpan` | The dimension of the zeroed span is the rank of the zeroed check matrix. |
| `card_regionSet_presentation`, `stabEntropy_presentation` | Headline table. |
| `stabEntropy` | Definition: S(A) = \|A\| − log₂\|S_A\| (Fattal et al. 2004); see ledger 3a(i). |
- Source: lean/HappyQEC/Entropy.lean

#### Support.lean and F2Bridge.lean (QECLean vocabulary)
| Declaration | Plain words |
|---|---|
| `regionSet_eq_support`, `stabEntropy_eq_support` | S_A and S(A) restated with QECLean's `NQubitPauliGroupElement.support`. |
| `vecOf_eq_chainOfMask` | `vecOf k x` is QECLean's `F2Mask.chainOfMask (Equiv.refl _) x` (by `rfl`). |
| `ofRows_row_eq_chainOfMask` | Row i of `ofRows` is QECLean's `chainOfMask` of the i-th mask (by `rfl`). |
| `popc_eq_bitCount` | `popc n x` (leg-set size) is QECLean's `F2Mask.bitCount n x`. |
- Source: lean/HappyQEC/Support.lean, lean/HappyQEC/F2Bridge.lean

#### Contracted.lean (the network state as a QECLean presentation)
| Declaration | Plain words |
|---|---|
| `checkMatrix_map_elemOfMask` | Bridge 6: QECLean's check matrix of mask elements is the bit matrix of the masks. |
| `rowsLinearIndependent_of_check` | Bridge 7: QECLean's right-inverse check on the masks gives QECLean's `rowsLinearIndependent`. |
| `allPhaseZero_map_elemOfMask` | Every mask element has phase +1 (QECLean's `AllPhaseZero`). |
| `nthD`, `bitN` | List lookup with default; bit i as 0/1. |
| `gens513` | The six tile generators of HaPPY eq. (A.5) as (X-mask, Z-mask). |
| `bdyRow`, `synRow`, `tileRows` | Each tile generator laid out on the boundary qubits plus syndrome bits for the 18 internal edges; the 78 tile rows. |
| `contracted_zero_syndrome` | The kernel-run XOR check: each of the 42 contracted generators is the XOR of its listed tile rows and is below 2^84. Its meaning is `contracted_from_tiles` (Network.lean). |
| `contractedGens` | The 42 boundary generators as QECLean elements. |
| `contractedCert` | The right-inverse certificate proposed by the untrusted elimination. |
| `contracted_commute`, `contracted_check` | The two kernel-run checks behind `presentation`. |
| `presentation` | Headline table. |
| `boundaryCode` | The boundary state as a QECLean `StabilizerCode 42 0`. |
- Source: lean/HappyQEC/Contracted.lean

#### Network.lean (meaning of the contraction certificate)
| Declaration | Plain words |
|---|---|
| `vecOf_eq_zero_of_lt` | A mask below 2^84 has zero coordinates from 84 on. |
| `exists_mem_zip` | Every entry of the first of two equal-length lists has a partner in their zip. |
| `LegsPartition`, `TileRowsLayout` | The statements of `legs_partition` and `tileRows_layout`, named so that `happy_rt` can carry them as conjuncts. |
| `legs_partition`, `tileRows_layout`, `contracted_from_tiles`, `happy_rt` | Headline table. |
- Source: lean/HappyQEC/Network.lean

#### MinCut.lean (graph, cuts, certificates)
| Declaration | Plain words |
|---|---|
| `allBelow`, `allBelow_iff` | Bounded "for all i < n" as a Boolean, and its meaning. |
| `sumBelow` | Integer sum f 0 + … + f(n−1). |
| `popc` | Number of set bits below n (the size of a leg set). |
| `nth` | List lookup with default. |
| `SRC`, `SNK` | The terminal nodes: region side (13) and complement side (14). |
| `endpoints` | The two nodes an edge joins, for a given region. |
| `side`, `crosses`, `cut` | Which side a node is on under a tile partition; whether an edge is cut; how many legs are cut. |
| `IsMinCut` | c is the minimum cut: every one of the 2^13 partitions cuts ≥ c, and one cuts exactly c. |
| `walkOK`, `good`, `walk_cross`, `pick`, `pick_spec` | A walk from source to sink must cross the cut; `pick` finds the first crossing edge. |
| `nodup_map_of_flatten` | Picking one edge from each of several edge-disjoint walks gives distinct edges. |
| `paths_le_cut` | Headline table (max-flow ≤ min-cut direction). |
| `distinctB`, `distinctB_sound`, `allPathsOK`, `allPathsOK_sound` | Boolean checks (distinct edges; every path is a valid walk) and their soundness. |
| `decode` | Unpacks a base-64 packed path list. |
| `cutCertOK`, `cutCertOK_sound` | The min-cut certificate check and its soundness. |
| `interval`, `certFor` | The contiguous region (s, len) as a mask; its certificate from Data. |
- Source: lean/HappyQEC/MinCut.lean

#### RT.lean, RTAll.lean, RTRows/R00–R41
| Declaration | Plain words |
|---|---|
| `regionOf`, `card_regionOf`, `popc_eq_sum` | The region of a mask as a `Finset (Fin 42)`; its size is `popc`. |
| `keepMask` | Column mask that zeroes the qubits of A. |
| `zeroColsMat_map_elemOfMask` | Bridge 8: QECLean's zeroed check matrix is the bit matrix of the masked rows. |
| `rank_ofRows_eq` | `rank_of_certRankB` with the row count given separately. |
| `stabEntropy_of_certRankB` | A certified rank r gives S(A) = \|A\| − (42 − r) for QECLean's boundary state. |
| `regionOK`, `regionOK_sound` | The per-region check (rank, cut certificate, c ≤ \|A\|) and its soundness. |
| `rt_row0 … rt_row41` | For start s, all 41 lengths pass `regionOK`. One module each, `decide +kernel`. |
| `rt_rows` | All 42 rows together. |
| `rt_all_contiguous` | Headline table. |
- Source: lean/HappyQEC/RT.lean, lean/HappyQEC/RTAll.lean, lean/HappyQEC/RTRows/R00.lean

#### Signs.lean
| Declaration | Plain words |
|---|---|
| `stabEntropy_congr_sympImage` | The entropy depends only on QECLean's symplectic image. |
| `image_listToSet_eq_of_operators_eq` | Lists with the same operators (any phases) have the same symplectic image. |
| `stabEntropy_any_phases`, `stabEntropy_boundary_any_phases` | Headline table. |

#### Symmetry.lean
| Declaration | Plain words |
|---|---|
| `suppSub`, `mem_suppSub` | The 𝔽₂ subspace of vectors supported on B, and membership in it. |
| `card_colQubit_mem`, `finrank_suppSub` | B owns 2\|B\| columns, so that subspace has dimension 2\|B\|. |
| `ker_zeroCols` | The kernel of `zeroCols A` is the subspace supported on A. |
| `finrank_map_add_inf` | Rank–nullity for `zeroCols A` restricted to V, now QECLean's `BBBocksteinRank.finrank_map_add_finrank_inf_ker`. |
| `suppSub_le_orth`, `orth_suppSub_compl` | Vectors on A are exactly the symplectic orthogonal of vectors on Aᶜ. |
| `sympImage_lagrangian`, `stabEntropy_compl`, `stabEntropy_compl_presentation` | Headline table (the last is the presentation form). |
- Source: lean/HappyQEC/Symmetry.lean

#### Tile.lean
| Declaration | Plain words |
|---|---|
| `gram`, `IsometryUpToScale`, `Perfect` | Gram matrix of T as a map A → Aᶜ; "a positive multiple of an isometry"; HaPPY Definition 2 (integer entries). |
| `isoB`, `perfectB`, `isoB_sound`, `perfectB_sound`, `isoB_complete`, `perfectB_complete`, `perfectB_iff` | The Boolean perfectness checker, sound and complete. |
| `ofMasks`, `T513` | The six-leg [[5,1,3]] tensor (entries ×4, so 0/±1) read from two 64-bit masks. |
| `toMatrix_pauliOfBits` | One qubit: QECLean's matrix of X^x Z^z (no Y) has entry (a, b) nonzero only at b = a + x, where it is (−1)^(z·a). |
| `mulVec_opOfMask` | Bridge 9 (headline Bar 2 table). |
| `encB` | An n-qubit basis state as a bitmask (bit i = qubit i), built with QECLean's `ofBitsFrom`. |
| `vecT513` | The tile tensor as a QECLean 6-qubit vector. |
| `T513_fixed_int`, `gens513_noY` | The kernel-run integer check behind Bridge 9, and the fact that no tile generator has a Y factor. |
| `T513_is_stabilizer_state` | Headline table. |
| `T513_perfect`, `Bell3`, `Bell3_not_perfect` | Headline table (`Bell3` is three Bell pairs). |
| `gramC`, `IsometryUpToScaleC`, `PerfectC` | The complex versions (T†T with complex conjugation, real c > 0). |
| `sumBelow_eq`, `gramC_intCast` | The integer sum is a `Finset` sum; the complex Gram matrix of an integer tensor is the cast of the integer one. |
| `perfectC_of_perfect`, `perfectC_smul`, `T513_perfectC` | Integer perfectness transfers to complex; it is invariant under nonzero complex scale; headline. |
| `tile_matches_fiveQubit`, `tile_code_distance` | Headline table. |
- Source: lean/HappyQEC/Tile.lean

#### Data.lean (generated network data; definitions only)
| Declaration | Plain words |
|---|---|
| `nTiles`, `nBdy`, `nInt` | 13 tiles, 42 boundary legs, 18 internal edges. |
| `internal`, `boundary` | The contracted edges (tile, leg, tile, leg), and the boundary legs in cyclic order. |
| `certs` | Packed min-cut certificates (partition, paths) for each region. |
| `contractedMasks`, `contractedSubsets` | The 42 contracted generators (QECLean row layout) and, for each, the tile generators it multiplies. |
- Source: lean/HappyQEC/Data.lean.extract.txt, evidence/data_extract.sh

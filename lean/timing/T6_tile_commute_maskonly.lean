import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data
/-- bitmask route without the σ-notation translation: the same six tile generators given as
    masks (`elemOfMask 6`), allCommuteB + Bridge 5. Isolates the check from the translation. -/
example : ∀ g ∈ [393, 786, 1541, 1098, 63, 4032].map (elemOfMask 6),
    ∀ h ∈ [393, 786, 1541, 1098, 63, 4032].map (elemOfMask 6), g * h = h * g :=
  pairwise_commute_of_allCommuteB 6 _ (by decide +kernel)

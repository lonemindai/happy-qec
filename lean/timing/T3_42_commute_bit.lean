import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- bitmask route: allCommuteB + Bridge 5. -/
example : ∀ g ∈ contractedGens, ∀ h ∈ contractedGens, g * h = h * g :=
  pairwise_commute_of_allCommuteB 42 contractedMasks (by decide +kernel)

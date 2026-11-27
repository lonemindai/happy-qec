import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open scoped Pauli
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- bitmask route: allCommuteB + Bridge 5, concluding the same QECLean statement. -/
example : ∀ g ∈ FiveQubit_5_1_3.generatorsList, ∀ h ∈ FiveQubit_5_1_3.generatorsList, g * h = h * g := by
  rw [show FiveQubit_5_1_3.generatorsList = [201, 402, 773, 554].map (elemOfMask 5) by decide +kernel]
  exact pairwise_commute_of_allCommuteB 5 _ (by decide +kernel)

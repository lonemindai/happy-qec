import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open scoped Pauli
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data
/-- bitmask route: allCommuteB + Bridge 5, same QECLean statement. -/
example : ∀ g ∈ ([σ[XZZXII], σ[IXZZXI], σ[XIXZZI], σ[ZXIXZI], σ[XXXXXX], σ[ZZZZZZ]] : List (NQubitPauliGroupElement 6)), ∀ h ∈ ([σ[XZZXII], σ[IXZZXI], σ[XIXZZI], σ[ZXIXZI], σ[XXXXXX], σ[ZZZZZZ]] : List (NQubitPauliGroupElement 6)), g * h = h * g := by
  rw [show ([σ[XZZXII], σ[IXZZXI], σ[XIXZZI], σ[ZXIXZI], σ[XXXXXX], σ[ZZZZZZ]] : List (NQubitPauliGroupElement 6)) = [393, 786, 1541, 1098, 63, 4032].map (elemOfMask 6) by decide +kernel]
  exact pairwise_commute_of_allCommuteB 6 _ (by decide +kernel)

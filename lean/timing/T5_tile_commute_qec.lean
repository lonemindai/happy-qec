import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open scoped Pauli
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data
/-- QECLean route: `decide` on the 6 tile generators (HaPPY eq. A.5) as σ-elements on 6 qubits. -/
example : ∀ g ∈ ([σ[XZZXII], σ[IXZZXI], σ[XIXZZI], σ[ZXIXZI], σ[XXXXXX], σ[ZZZZZZ]] : List (NQubitPauliGroupElement 6)), ∀ h ∈ ([σ[XZZXII], σ[IXZZXI], σ[XIXZZI], σ[ZXIXZI], σ[XXXXXX], σ[ZZZZZZ]] : List (NQubitPauliGroupElement 6)), g * h = h * g := by decide

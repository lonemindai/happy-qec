import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open scoped Pauli
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- QECLean route: `decide` on the 16 ordered pairs (as in FiveQubit_5_1_3.presentation). -/
example : ∀ g ∈ FiveQubit_5_1_3.generatorsList, ∀ h ∈ FiveQubit_5_1_3.generatorsList, g * h = h * g := by decide

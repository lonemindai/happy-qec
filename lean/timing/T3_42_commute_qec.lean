import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- QECLean route on the 42 contracted generators: `decide` on 42x42 ordered pairs. -/
example : ∀ g ∈ contractedGens, ∀ h ∈ contractedGens, g * h = h * g := by decide

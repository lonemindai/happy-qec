import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- QECLean exhaustive route on 42 generators: 2^42 coefficient vectors. -/
example : rowsLinearIndependent contractedGens := by decide

import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open scoped Pauli
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- QECLean route: exhaustive `Decidable (rowsLinearIndependent l)` (2^4 coefficient vectors). -/
example : rowsLinearIndependent FiveQubit_5_1_3.generatorsList := by decide

import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open scoped Pauli
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- certificate route: QECLean RankCertificate.check on the masks + Bridge 7. -/
example : rowsLinearIndependent FiveQubit_5_1_3.generatorsList := by
  rw [show FiveQubit_5_1_3.generatorsList = [201, 402, 773, 554].map (elemOfMask 5) by decide +kernel]
  exact rowsLinearIndependent_of_check 5 _ (rankCertGen [201, 402, 773, 554]).2.1 (by decide +kernel)

import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data

/-- certificate route: RankCertificate.check + Bridge 7. -/
example : rowsLinearIndependent contractedGens :=
  rowsLinearIndependent_of_check 42 contractedMasks contractedCert (by decide +kernel)

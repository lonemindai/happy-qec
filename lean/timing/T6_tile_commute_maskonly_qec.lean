import HappyQEC.Contracted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Quantum Quantum.StabilizerGroup Quantum.NQubitPauliGroupElement Quantum.RankCertificate HappyQEC HappyQEC.Data
/-- QECLean `decide` on the same mask-given statement as T6_tile_commute_maskonly. -/
example : ∀ g ∈ [393, 786, 1541, 1098, 63, 4032].map (elemOfMask 6),
    ∀ h ∈ [393, 786, 1541, 1098, 63, 4032].map (elemOfMask 6), g * h = h * g := by decide

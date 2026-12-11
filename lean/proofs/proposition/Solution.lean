-- trureturing-ref: 6249a973776f791ad37508d19405cdb8bb8b7b9a
import Target
import D5.S3.Quantum.Matrix.HayajnehConjectureRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Quantum.Matrix.HayajnehConjectureRefutation.result ?_
  intro n A B hA hB s t hs hst ht N
  exact h n A B hA hB s t hs hst ht N.N N.nonneg N.eq_zero_iff
    N.add_le N.smul_eq N.unitary_invariant

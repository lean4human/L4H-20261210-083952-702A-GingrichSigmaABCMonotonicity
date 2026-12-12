-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Entanglement.GingrichKempeMonotoneRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Entanglement.GingrichKempeMonotoneRefutation.result
  intro ψ hψ n K hK
  exact h ψ hψ 0 n K hK

-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.QuantumBounds.QDeformedCommutatorNegativeQRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro sharpBound
  apply D5.S3.QuantumBounds.QDeformedCommutatorNegativeQRefutation.result
  intro n hn q hq A B htrace
  exact (sharpBound n hn q hq).1 A B htrace

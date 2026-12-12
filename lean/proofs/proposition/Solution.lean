-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumChannels.QutritDivisibilityEntanglementBreakingRefutation

set_option maxRecDepth 4096 in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.QuantumChannels.QutritDivisibilityEntanglementBreakingRefutation.claim
  exact D5.S3.QuantumChannels.QutritDivisibilityEntanglementBreakingRefutation.result

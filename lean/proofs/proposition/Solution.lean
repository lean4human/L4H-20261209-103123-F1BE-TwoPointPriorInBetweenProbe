-- trureturing-ref: 535a61d9363636db5c5fc9d172ae6101e76f057a
import Target
import D5.S3.Estimation.TransmissivityTwoPointProbeRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.Estimation.TransmissivityTwoPointProbeRefutation.claim
  exact D5.S3.Estimation.TransmissivityTwoPointProbeRefutation.result

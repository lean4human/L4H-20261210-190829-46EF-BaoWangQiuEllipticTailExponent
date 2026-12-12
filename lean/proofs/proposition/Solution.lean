-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Analytic.EllipticTailExponent.Result

theorem wishpool_solution : wishpool_target_prop := by
  intro n _
  change IsLUB
    (D5.S3.Analytic.EllipticTailExponent.Defs.lambda10 n '' Set.Ioc 0 (1 / 2)) 2
  have h := D5.S3.Analytic.EllipticTailExponent.Result.result
  unfold D5.S3.Analytic.EllipticTailExponent.Defs.claim at h
  exact h n

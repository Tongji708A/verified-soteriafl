import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

namespace VerifiedSoteriaFL.ShiftedUnbiasedCompressorIdentity

/-- The shifted estimator cancels the shift and recovers the gradient exactly. -/
lemma shifted_estimator_cancels (g s : ℝ) : s + (g - s) = g := by
  ring

/-- When the shift equals the gradient, the compression residual (and its scaled square) is zero. -/
lemma zero_stationary_compression_variance (g s ω : ℝ) (h : s = g) : ω * (g - s) ^ 2 = 0 := by
  rw [h]
  ring

/-- Shifted unbiased compressor: the shift cancels in the estimator, and the
stationary compression variance is zero when the shift equals the gradient. -/
theorem shifted_estimator_exact_expectation_and_zero_stationary_variance (g s ω : ℝ) :
    s + (g - s) = g ∧ (s = g → ω * (g - s) ^ 2 = 0) :=
  ⟨shifted_estimator_cancels g s, zero_stationary_compression_variance g s ω⟩

end VerifiedSoteriaFL.ShiftedUnbiasedCompressorIdentity

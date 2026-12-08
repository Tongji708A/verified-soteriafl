import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace VerifiedSoteriaFL.SoteriaFLSoundnessExtractor

/-- Unshifted direct compression of opposite non-IID gradients has mean zero
and strictly positive compression variance. -/
theorem unshifted_compression_has_strictly_positive_variance_at_non_iid_optimum :
    let g1 : ℝ := 5
    let g2 : ℝ := -5
    let ω : ℝ := 10
    g1 + g2 = 0 ∧ ω * (g1 ^ 2 + g2 ^ 2) = 500 ∧ (500 : ℝ) > 0 := by
  norm_num

/-- A raw shift update without noise is exactly the gradient. -/
theorem transmitting_raw_shift_difference_without_noise_exposes_exact_gradient :
    ∀ s_prev g : ℝ, s_prev + (g - s_prev) = g := by
  intros
  ring

/-- Opposite non-IID gradients cancel in the mean and leave a positive sum of squares. -/
lemma non_iid_pair_cancels_in_the_mean :
    (5 : ℝ) + (-5) = 0 ∧ (5 : ℝ) ^ 2 + (-5) ^ 2 = 50 := by
  norm_num

end VerifiedSoteriaFL.SoteriaFLSoundnessExtractor

import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace VerifiedSoteriaFL.SensitivityReductionClippingGain

/-- The LDP scale factor `1 + ω` is strictly positive when the noise weight is nonnegative. -/
lemma one_add_omega_strictly_positive (ω : ℝ) (hω : 0 ≤ ω) : 0 < 1 + ω := by
  nlinarith

/-- A smaller nonnegative residual clip bound has a strictly smaller square. -/
lemma residual_clip_square_strictly_smaller (τ_res τ_raw : ℝ) (hres : 0 ≤ τ_res)
    (hlt : τ_res < τ_raw) : τ_res ^ 2 < τ_raw ^ 2 := by
  nlinarith

/-- Residual clipping strictly reduces LDP noise variance when the residual
clip bound is smaller than the raw clip bound and both are nonnegative. -/
theorem residual_clipping_strictly_reduces_ldp_noise_variance
    (ω τ_res τ_raw : ℝ) (hω : 0 ≤ ω) (hres : 0 ≤ τ_res) (hlt : τ_res < τ_raw) :
    (1 + ω) * τ_res ^ 2 < (1 + ω) * τ_raw ^ 2 := by
  nlinarith [one_add_omega_strictly_positive ω hω,
    residual_clip_square_strictly_smaller τ_res τ_raw hres hlt]

end VerifiedSoteriaFL.SensitivityReductionClippingGain

import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace VerifiedSoteriaFL.CommunicationPrivacyOptimalScaling

/-- The amplification factor `1 + ω` is strictly larger than one when `ω > 0`. -/
lemma one_plus_omega_strictly_greater_than_one (ω : ℝ) (hω : 0 < ω) : 1 < 1 + ω := by
  nlinarith

/-- Scaling a positive DP variance by `1 + ω` stays positive. -/
lemma amplified_dp_variance_positive (ω σ2 : ℝ) (hω : 0 < ω) (hσ : 0 < σ2) :
    0 < (1 + ω) * σ2 := by
  nlinarith

/-- Compressing after LDP noise multiplies DP variance by `1 + ω`.
When the noise weight and the base variance are both positive, that product
is strictly larger than the unamplified variance. -/
theorem compressing_after_adding_ldp_noise_inflates_dp_variance_by_one_plus_omega
    (ω σ2 : ℝ) (hω : 0 < ω) (hσ : 0 < σ2) : σ2 < (1 + ω) * σ2 := by
  nlinarith [one_plus_omega_strictly_greater_than_one ω hω,
    amplified_dp_variance_positive ω σ2 hω hσ]

end VerifiedSoteriaFL.CommunicationPrivacyOptimalScaling

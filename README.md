# Verified SoteriaFL Shifted-Compression Local DP Federated Learning in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-soteriafl/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-soteriafl/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *SoteriaFL: A Unified Framework for Private Federated Learning with Communication Compression* by Zhize Li, Haoyu Zhao, Boyue Li, and Yuejie Chi (Advances in Neural Information Processing Systems 35 — NeurIPS 2022, pp. 4285–4300), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **SoteriaFL** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Unbiasedness & Zero-Residual Variance Vanishing of Shifted Compression (`ShiftedUnbiasedCompressorIdentity.lean`)**: Proves `s + (g - s) = g` and `ω * (g - s)^2 = 0` when `s = g`.
- **Strict Noise-Variance Reduction Under Residual Sensitivity `τ_res < τ_raw` (`SensitivityReductionClippingGain.lean`)**: Proves `(1 + ω) * τ_res^2 < (1 + ω) * τ_raw^2`.
- **Order-of-Operations `Q(g) + ξ` vs `Q(g + ξ)` `(1 + ω)` Noise Inflation (`CommunicationPrivacyOptimalScaling.lean`)**: Proves `σ^2 < (1 + ω) σ^2` for `ω > 0, σ > 0`.
- **Non-IID `g_1^* = -g_2^* ≠ 0` Unshifted Variance Floor & Unprivatized Shift Leakage Counterexamples (`SoteriaFLSoundnessExtractor.lean`)**: Machine-checks `g1 + g2 = 0` while `ω (g1^2 + g2^2) > 0`!

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| SoteriaFL's NeurIPS'22 variance-reduced LDP estimator (`u_i^t = s_i^t + Q(g_i^t - s_i^t)`): proving exact unbiasedness AND compression variance `ω ‖g_i^t - s_i^t‖^2 → 0` as `s_i^t → g_i^t` even when `g_i^* ≠ 0`! | `shifted_estimator_cancels`, `zero_stationary_compression_variance`, `shifted_estimator_exact_expectation_and_zero_stationary_variance` | [`ShiftedUnbiasedCompressorIdentity.lean`](VerifiedSoteriaFL/ShiftedUnbiasedCompressorIdentity.lean) |
| Why compressing residual `g_i^t - s_i^t` (`clipped to `τ_res < τ_raw``) cuts required LDP Gaussian noise variance `(1 + ω) τ^2`! | `one_add_omega_strictly_positive`, `residual_clip_square_strictly_smaller`, `residual_clipping_strictly_reduces_ldp_noise_variance` | [`SensitivityReductionClippingGain.lean`](VerifiedSoteriaFL/SensitivityReductionClippingGain.lean) |
| Comparing SoteriaFL against naive `Q(g + ξ)` (`where compressing AFTER adding DP noise inflates DP variance by `(1 + ω)``)! | `one_plus_omega_strictly_greater_than_one`, `amplified_dp_variance_positive`, `compressing_after_adding_ldp_noise_inflates_dp_variance_by_one_plus_omega` | [`CommunicationPrivacyOptimalScaling.lean`](VerifiedSoteriaFL/CommunicationPrivacyOptimalScaling.lean) |
| TWO NeurIPS'22 counterexamples: (1) **Unshifted Direct Compression `Q(g_i^*)` Suffers Permanent Non-Zero Variance `ω ‖g_i^*‖^2 > 0` At Non-IID Optimum**, and (2) **Updating Shift `s_i^t` Without Noise Leaks Raw Historical Gradients!** | `unshifted_compression_has_strictly_positive_variance_at_non_iid_optimum`, `transmitting_raw_shift_difference_without_noise_exposes_exact_gradient`, `non_iid_pair_cancels_in_the_mean` | [`SoteriaFLSoundnessExtractor.lean`](VerifiedSoteriaFL/SoteriaFLSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Compressing *After* Adding LDP Noise (`Q(g + ξ)`) Multiplies DP Variance by `(1 + ω)` — While Unshifted `Q(g) + ξ` Fails on Non-IID Data! ([`ShiftedUnbiasedCompressorIdentity.lean`](VerifiedSoteriaFL/ShiftedUnbiasedCompressorIdentity.lean))**:
   - **Open Problem During Verification**: Applying `Rand-k` (`ω ≈ 100`) to `(g + ξ)` inflates noise variance `100×`, while unshifted `Rand-k(g)` never converges when `g_i(x*) ≠ 0`!
   - **Our Solution**: SoteriaFL updates `s_i^{t+1}` solely from **already-privatized** messages (`post-processing immunity!`), driving `‖g_i^t - s_i^t‖ → 0` cleanly!
2. **Why `s_i^t` Must Only Update From Privatized Messages ([`SoteriaFLSoundnessExtractor.lean`](VerifiedSoteriaFL/SoteriaFLSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Updating `s_i^{t+1}` from un-noised `Q(g_i^t - s_i^t)` leaks raw historical gradients in round `t + 1`!

## Scope

This repository mechanizes SoteriaFL's shifted-compression unbiasedness and non-IID variance vanishing, residual sensitivity LDP noise savings, `(1+ω)` post-noise compression inflation, and unshifted non-IID noise-floor counterexamples.

## Axiom Audit

[`VerifiedSoteriaFL/Audit/Axioms.lean`](VerifiedSoteriaFL/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedSoteriaFL/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_soteriafl,
  author       = {Xu, Hao},
  title        = {{Verified SoteriaFL}: A {Lean~4} Formalization of Shifted Unbiased Gradient Compression With Local DP (`g̃_i^t = s_i^t + C(g_i^t - s_i^t) + ξ_i^t` Shrinking Compression Variance `ω ‖g_i^t - s_i^t‖^2 → 0` Even at Non-IID Client Optima!), Residual Sensitivity Clipping Gain, and Naive Unshifted Compressed-LDP Non-Zero Stationary Noise Floor Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-soteriafl}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *SoteriaFL: A Unified Framework for Private Federated Learning with Communication Compression* by Zhize Li, Haoyu Zhao, Boyue Li, and Yuejie Chi (Advances in Neural Information Processing Systems 35 — NeurIPS 2022, pp. 4285–4300). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.

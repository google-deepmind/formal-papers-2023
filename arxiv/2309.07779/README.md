# Convergence Analysis of Online Algorithms for Vector-Valued Kernel Regression (`arXiv:2309.07779v5`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Convergence analysis of online algorithms for vector-valued kernel regression*
- **Author(s)**: Michael Griebel, Peter Oswald
- **Copyright**: Copyright © 2023 Michael Griebel, Peter Oswald (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07779 (`arXiv:2309.07779v5`); arXiv stat.ML (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Notes

This directory formalizes the mathematical framework, examples, convergence theorems, divergence
result, and CONS special-case analysis of `CA_LearningPaper_Revision_Accepted_final.tex`
(`arXiv:2309.07779v5`) in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero `sorry`s. Two local statement discrepancies identified in the source
preprint are refuted by counterexample under standard Lean axioms and formalized in their sharply
repaired forms below.

## Formalization Notes

Source: Michael Griebel and Peter Oswald, *Convergence analysis of online algorithms for
vector-valued kernel regression*, `arXiv:2309.07779v5`
(`CA_LearningPaper_Revision_Accepted_final.tex`).

1. **Logarithmic lower bound in the Section 4.3 divergence argument
   (`CA_LearningPaper_Revision_Accepted_final.tex:1040`, `arXiv:2309.07779v5`)**
   - **Preprint statement**: For `x = μ_m λ ∈ [0, 1 / 2]`, line 1040 writes
     `log (1 - x) ≥ -(log 2) * x`.
   - **Counterexample**: At `x = 1 / 2`, `log (1 - 1 / 2) = -log 2 < -(log 2) / 2` (and more
     generally `-((log 2) * x) > log (1 - x)` on `(0, 1 / 2]`). Refuted under standard Lean axioms
     by `Papers.arxiv_2309_07779.log_one_sub_gt_neg_log_two_false` in
     `Papers/arxiv_2309_07779/DivergenceAndExamples.lean`.
   - **Repair**: Concavity of `log` on `[1 / 2, 1]` yields the sharp chord bound
     `log (1 - x) ≥ -2 * (log 2) * x` for all `x ∈ [0, 1 / 2]`
     (`Papers.arxiv_2309_07779.neg_two_mul_log_two_mul_le_log_one_sub`), which restores all
     subsequent product, sum, and divergence estimates (`prod_one_sub_stepParam_ge`,
     `divSumFactor_lower_bound`, `tendsto_norm_sq_expectation_onlineSeq_atTop`,
     `tendsto_expectation_norm_sq_onlineSeq_atTop`) after absorbing the factor `2` into the constant
     `C` of Section 4.3.

2. **Step-size exponent formula in Theorem 2 (`\label{theo2}`;
   `CA_LearningPaper_Revision_Accepted_final.tex:1130`, `arXiv:2309.07779v5`)**
   - **Preprint statement**: For `-1 ≤ sBar ≤ 0 ≤ s` with `sBar < s ≤ sBar + 2`, Theorem 2 sets
     `t = t_{s, sBar} := max ((s + 1) / (s + 2)) ((sBar + 3) / (sBar + 4))` and claims the
     convergence bound
     `E[‖e^{(m)}‖_{V_{P_ρ}^{sBar}}^2] ≤ C (m + 1)^{-min((s - sBar) / (s + 2), 2 / (sBar + 4))} (A^{sBar - s} ‖u‖_{V_{P_ρ}^s}^2 + A^{2 + sBar} σ^2)`
     for `m ≥ 1`.
   - **Counterexample**: Whenever `s < sBar + 2`, one has `(s + 1) / (s + 2) < (sBar + 3) / (sBar + 4)`,
     so `max` selects `t = (sBar + 3) / (sBar + 4)` (e.g., for `sBar = 0`, `s = 1`, `A = 1 / 2`,
     `σ = 1`, `max (2 / 3) (3 / 4) = 3 / 4`). On the infinite-dimensional Hilbert space
     `V = lp (fun _ : ℕ ↦ ℝ) 2` with strictly positive decreasing geometric measure
     `ρ({k}) = 2^{-(k + 1)}`, taking `u ∈ V_{P_ρ}^1` with `u_k = 2^{-(k + 1) / 2} (k + 1)^{-1}`
     and canonical i.i.d. CONS samples yields a bias term on mode `k = 3n` at step `m = 2^{4k} - 1`
     of order `(m + 1)^{-1 / 4} / (log (m + 1))^2`, which outgrows the claimed rate
     `(m + 1)^{-1 / 3}` for every constant `C`. Refuted under standard Lean axioms in both
     fixed-witness and universal negated forms by
     `Papers.arxiv_2309_07779.theorem2_max_step_exponent_false` and
     `Papers.arxiv_2309_07779.theorem2_max_step_exponent_universal_false` in
     `Papers/arxiv_2309_07779/SpecialCaseCONS.lean`.
   - **Repair**: Replacing `max` with `t = min ((s + 1) / (s + 2)) ((sBar + 3) / (sBar + 4))`
     balances bias and variance across both regimes `s ≤ sBar + 2` (matching Theorem 1 at
     `sBar = 0`, where `(s + 1) / (s + 2) ≤ 3 / 4` for `0 < s ≤ 1`) and `s ≥ sBar + 2`
     (saturation at `t = (sBar + 3) / (sBar + 4)`), yielding the full estimate with universal
     constant `C = 8` for all `-1 ≤ sBar ≤ 0 ≤ s` with `sBar < s`
     (`Papers.arxiv_2309_07779.convergence_theorem2_cons`,
     `Papers.arxiv_2309_07779.convergence_theorem2_cons_L2`).

3. **Minor proof-text typographical omissions in `CA_LearningPaper_Revision_Accepted_final.tex`**:
   the missing square on `‖u‖_{V_{P_ρ}^s}` in line 906 and the stray `A^2` factor in line 945 do not
   affect the theorem and finite-horizon statements on lines 481 and 949, which are proved verbatim.

## Module Overview

- `Papers/arxiv_2309_07779/` — Top-level entry point importing all ten paper modules.
- `Papers/arxiv_2309_07779/Defs.lean` — Feature map `R : Ω → Y →L[ℝ] V`, adjoint evaluation
  `evalFeature`, operator kernel `opKernel`, pointwise rank operator `pointCovOp`, canonical
  `RKHS ℝ (FeatureRKHS R) Ω Y` instance (line 263), orthogonal-complement reduction
  `reducedFeatureMap` onto `(commonEvalKer R)ᗮ`, uniform boundedness, weak
  Borel measurability, and pointwise integrability.
- `Papers/arxiv_2309_07779/CovAndRisk.lean` — Bochner covariance operator `covOp` (`P_ρ`), null
  subspace `covNullSubspace` and injective reduction `covReducedFeatureMap`, least-squares risk
  `lsqRisk`, conditional regression function `regFn` with `L^2_ρ(Ω, Y)` optimality `regFn_isMin_L2`, normal equation and range characterizations
  `covOp_eq_meanFeatureOutput_iff_isMin` / `mem_range_covOp_iff_exists_isMin` /
  `meanFeatureOutput_mem_range_posSqrt`,
  `meanFeatureOutput_eq_integral_regFn`, and noise variance decomposition `noiseVar_eq_add_cond`.
- `Papers/arxiv_2309_07779/OnlineAlgorithm.lean` — Regularization weights `regParam` (`α_m`),
  polynomial step size `stepParam` via `ProbabilityTheory.polyStepSize`,
  feature-space and intrinsic RKHS recursions (`onlineSeq`, `onlineRKHSSeq`,
  `ofFeature_onlineSeq_eq_onlineRKHSSeq`, `onlineRKHSSeq_succ_apply`; `\label{OnlineV}`), finite-prefix Borel factorization, and pointwise one-step squared-norm
  expansions.
- `Papers/arxiv_2309_07779/StochasticStep.lean` — Infinite-sample prefix decoupling, $L^2(P)$
  integrability of iterates and errors, mean trajectory recursion, and the master one-step
  conditional expectation inequality.
- `Papers/arxiv_2309_07779/MainConvergence.lean` — Power-sum inequality, general
  polynomial convergence rate (`onlineErr_rate_general`, `exists_onlineErr_rate_general`),
  Theorem 1 in feature-space, nontrivial, RKHS,
  compact-metric Borel, and compact-metric continuous forms (`convergence_theorem1`,
  `convergence_theorem1_nontrivial`, `convergence_theorem1_rkhs`, `convergence_theorem1_metric`,
  `convergence_theorem1_compactMetric`), Section 4.1 `s = 1` and finite-horizon bounds
  (`convergence_theorem1_s_one`, `convergence_theorem1_s_one_opt`,
  `convergence_finite_horizon_s_one`, `convergence_finite_horizon_s_one_opt`), and Section 4.2
  weighted $L^2_\rho$ square-root identities.
- `Papers/arxiv_2309_07779/DivergenceAndExamples.lean` — Equivalence of `\label{AssR2}`, and trace-norm bound (line 355); scalar RKHS, $\ell^2(\mathbb{N})$ CONS, and
  multiplicative Brownian-bridge / $H_0^1([0, 1])$ examples; Cesàro averaging
  recursion (line 626); concavity inequality counterexample and repair
  (`log_one_sub_gt_neg_log_two_false`, `neg_two_mul_log_two_mul_le_log_one_sub`); and Section 4.3
  divergence without `g ∈ Set.range P_ρ` (`\label{OnlineDiv}`,
  `tendsto_norm_sq_expectation_onlineSeq_atTop`, `tendsto_expectation_norm_sq_onlineSeq_atTop`).
- `Papers/arxiv_2309_07779/SpecialCaseCONSRec.lean` — Section 4.4 CONS feature
  map `consFeatureMap`, covariance diagonalization and spectral scale identification, joint
  `(i_k, ε_k)` process `consSamples`, damping products `prodPi` and sums `sumProdPi`
  (line 1171), coordinatewise moment recursions, and Tonelli expansion.
- `Papers/arxiv_2309_07779/SpecialCaseCONSBounds.lean` — Sharp upper and lower estimates for
  `prodPi`, `sumProdPi`, and weighted variance sums.
- `Papers/arxiv_2309_07779/SpecialCaseCONSLower.lean` — Explicit geometric, head-tail,
  Rademacher, and arbitrary product probability spaces (`consProductMeasure`) and Theorem 3
  (`\label{theo3}`, lines 1140–1145) for arbitrary zero-mean variance-`σ ^ 2` noise laws and
  process families in both witness (`lower_bound_theorem3_cons`,
  `lower_bound_theorem3_cons_process`) and double-supremum (`lower_bound_theorem3_cons_sSup`,
  `lower_bound_theorem3_cons_sSup_process`) forms.
- `Papers/arxiv_2309_07779/SpecialCaseCONS.lean` — $L^2_\rho(\mathbb{N}, \mathbb{R}) \simeq
  V_{P_\rho}^{-1}$ risk identification, refutation of the `max` step-size exponent in Theorem 2
  (`theorem2_max_step_exponent_false`, `theorem2_max_step_exponent_universal_false`), repaired
  Theorem 2 with `min` (`convergence_theorem2_cons`, `convergence_theorem2_cons_L2`), and infinite-dimensional `lp (fun _ : ℕ ↦ ℝ) 2`
  non-vacuity witnesses (`theorem1_nonvacuous_infinite_dim`,
  `theorem2_and_theorem3_nonvacuous_infinite_dim`, `divergence_nonvacuous_infinite_dim`).
- `PaperLib/Analysis/Spectral/CompactPositiveScale.lean` — Reusable spectral scale `V_T^s`
  (`ContinuousLinearMap.MemSpectralScale`, `ContinuousLinearMap.spectralScaleNorm`), eigenbasis
  equivalence with `HilbertBasis.MemHilbertScale`, range characterizations of `V_T^1` and `V_T^2`,
  and spectral cutoff approximation (`ContinuousLinearMap.exists_posSqrt_cutoff_of_memSpectralScale`).

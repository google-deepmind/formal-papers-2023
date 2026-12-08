# A Poisson-Based Approximation Algorithm for Stochastic Bin Packing of Bernoulli Items (`arXiv:2308.13512`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Poisson-Based Approximation Algorithm for Stochastic Bin Packing of Bernoulli Items*
- **Author(s)**: Tomasz Kanas, Krzysztof Rzadca
- **Copyright**: Copyright © 2023 Tomasz Kanas, Krzysztof Rzadca (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.13512 (`arXiv:2308.13512v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Axioms

- **Incomplete proofs**: Zero `sorry`, `admit`, or `native_decide`.

## Overview

This package formalizes all theoretical definitions, algorithms, lemmas, corollaries, and theorems of `arXiv:2308.13512` (Sections 3–8) in Lean 4 (`v4.36.0`) under `namespace Papers.arxiv_2308_13512`. The empirical simulation study on synthetic and Google cluster trace workloads in Section 8 (`main.tex:835–957`) is outside the mathematical scope; all theoretical results of Section 8 (First-Fit Rounded `FFR`, RPAP Combined `RPAPC`, viability, and Corollary `cor:rpapc`) are formalized.

### Module Architecture

- `Papers/arxiv_2308_13512/`: root umbrella importing all submodules.
- `Papers/arxiv_2308_13512/Defs.lean`: scaled Bernoulli and scaled Poisson laws, regularized upper incomplete gamma function `Q` and inverse `Q⁻¹`, exact bin-load distribution `binLaw`, overflow probability, viability predicates, optimal bin count `optBins`, deterministic and stochastic online Any-Fit interfaces (`RealAnyFitPacker`, `StochasticAnyFitPacker`), and Algorithm 1 (`RPAPParams.rpapPack`).
- `Papers/arxiv_2308_13512/StochasticOrder.lean`: Chebyshev viability bound for minor bins, Bernoulli–Poisson stochastic dominance, convolution monotonicity via quantile coupling, Poisson majorization of sums of independent scaled Bernoulli items, scaled Poisson viability equivalence, and full RPAP viability (`rpap_isViablePacking`).
- `Papers/arxiv_2308_13512/GammaInequality.lean`: unconditional proof of the inverse regularized incomplete gamma scaling inequality `Q⁻¹(k, β) ≤ (k / (k + 1)) * Q⁻¹(k + 1, β)` (`lem_inv_gamma_ineq`), closed-form lower bounds `(a! * α)^(1/a) ≤ Q⁻¹(a, 1 - α)`, and small-`α` asymptotics `Q⁻¹(a, 1 - α) / (a! * α)^(1/a) → 1`.
- `Papers/arxiv_2308_13512/Approximation.lean`: bin expectation upper bound via the discount potential (`lem_upper_mean`), Any-Fit average load (`lem_greedy`), subgroup average expected load bounds (`lem_confident_mean`, `lem_minor_mean`, `lem_standard_mean`, `cor_mu_min`), RPAP approximation ratio (`th_approx_ratio`), Section 6.2 parameter optimization (Eqs. 2–5), and small-`α` asymptotic `O(α ^ (-1 / (⌊1 / s_max⌋ + 1)))` (`optimalApproxConst_isBigO`, `optimalApproxConst_general_isBigO`).
- `Papers/arxiv_2308_13512/LowerBoundAndRPAPC.lean`: Section 7 `Ω(α⁻¹/²)` lower bound for every online Any-Fit algorithm (`lem_counterexample`, `th_anyFit_lower_bound`), Section 8 First-Fit Rounded (`ffrPack`, `ffr_isViablePacking`) and RPAP Combined (`RPAPParams.rpapcPack`, `rpapc_isViablePacking`, `cor_rpapc`), plus concrete intended-domain non-vacuity witnesses (`nonvacuity_rpap_and_rpapc`, `nonvacuity_anyFit_lower_bound`).

## Correspondence to `main.tex`

| Paper Reference (`main.tex`) | Lean 4 Declaration (`Papers.arxiv_2308_13512.*`) | Module |
|---|---|---|
| Section 3: Scaled Bernoulli items, viability, `OPT`, Any-Fit | `BernoulliItem`, `binLaw`, `IsViableBin`, `IsViablePacking`, `optBins`, `RealAnyFitPacker`, `StochasticAnyFitPacker` | `Defs.lean` |
| Section 4, Algorithm 1 (`RPAP`, L389–431) | `RPAPParams`, `RPAPParams.rpapPack`, `RPAPParams.allBins` | `Defs.lean` |
| Section 5.1 Lemma (L445): Confident & minor bin viability | `isViableBin_of_sum_sizes_le_one`, `isViableBin_minor`, `viable_confident_and_minor_bins` | `StochasticOrder.lean` |
| Section 5.2 Lemma `lem_bern_poiss` (L472) | `cdf_scaledPoisson_le_scaledBernoulli`, `lem_bern_poiss` | `StochasticOrder.lean` |
| Section 5.2 Lemma `lem_cdf_sum` (L477) | `cdf_conv_le_of_cdf_le`, `lem_cdf_sum` | `StochasticOrder.lean` |
| Section 5.2 Lemma `stochmajorizationlem` (L485) | `overflow_sum_bernoulli_le_poisson` | `StochasticOrder.lean` |
| Section 5.2 Lemma (L491): Scaled Poisson sum viability | `scaledPoissonLaw_overflow_le_iff`, `viable_scaled_poisson_sum_iff` | `StochasticOrder.lean` |
| Section 5.2 Lemma (L499) & RPAP soundness | `isViableBin_standard`, `viable_standard_bins`, `rpap_isViablePacking` | `StochasticOrder.lean` |
| Section 6.1 Lemma `upper_mean` (L525) | `expectation_le_of_overflowProb_le`, `lem_upper_mean` | `Approximation.lean` |
| Section 6.1 Lemma `lem_greedy` (L584) | `avg_load_gt_half_of_pairwise`, `lem_greedy` | `Approximation.lean` |
| Section 6.1 Lemma `lem:confident_mean` (L603) | `lem_confident_mean_of_pairwise`, `lem_confident_mean` | `Approximation.lean` |
| Section 6.1 Lemma `lem:minor_mean` (L612) | `lem_minor_mean_of_pairwise`, `lem_minor_mean` | `Approximation.lean` |
| Section 6.1 Lemma `lem:standard_mean` (L621) | `lem_standard_mean_of_pairwise`, `lem_standard_mean` | `Approximation.lean` |
| Section 6.1 Lemma `lem:inv_gamma_ineq` (L634) | `lem_inv_gamma_ineq`, `poissonCDFInv_div_mono` | `GammaInequality.lean` |
| Section 6.1 Corollary `cor:mu_min` (L640) | `cor_mu_min`, `cor_mu_min_combined` | `Approximation.lean` |
| Section 6.1 Theorem `th:approx-ratio` (L662) | `approx_ratio_of_subgroups`, `th_approx_ratio` | `Approximation.lean` |
| Section 6.2 Parameter optimization (Eqs. 2–5, L678–714) | `optimalPMax`, `optimalPMax_maximizes`, `tendsto_mu0Fn_one`, `mu0_ge_iff_sMin_le`, `approxConst_eq_optimal`, `optimalApproxConst_sMax_one`, `rpap_weights_le_one_of_optimal` | `Approximation.lean` |
| Section 6.2 Small-`α` asymptotics (L709–714) | `tendsto_poissonCDFInv_div_rpow`, `optimalApproxConst_isBigO`, `optimalApproxConst_general_isBigO` | `GammaInequality.lean`, `Approximation.lean` |
| Section 7 Lemma `lem:counterexample` (L756) | `counterexampleCount`, `lem_counterexample_measure`, `lem_counterexample` | `LowerBoundAndRPAPC.lean` |
| Section 7 Theorem (L760): Any-Fit `Ω(α⁻¹/²)` lower bound | `epsSeq`, `anyFitPairItems`, `anyFit_run_pairItems`, `th_anyFit_lower_bound` | `LowerBoundAndRPAPC.lean` |
| Section 8: First-Fit Rounded (`FFR`, L819) | `roundUpSize`, `roundedBinLaw`, `IsFFRViableBin`, `isViableBin_of_ffrViable`, `ffrPack`, `ffr_isViablePacking` | `LowerBoundAndRPAPC.lean` |
| Section 8: RPAP Combined (`RPAPC`) & Corollary `cor:rpapc` (L831) | `RPAPParams.rpapcPack`, `rpapc_isViablePacking`, `cor_rpapc` | `LowerBoundAndRPAPC.lean` |

## Upstream Carriers Reused

- **Mathlib**: `ProbabilityTheory.bernoulliMeasure`, `ProbabilityTheory.poissonMeasure`, `ProbabilityTheory.cdf`, `ProbabilityTheory.HasLaw`, `ProbabilityTheory.iIndepFun`, `ProbabilityTheory.variance`, `MeasureTheory.Measure.conv`, `MeasureTheory.Measure.quantile`, `Asymptotics.IsBigO`.
- **TauCeti**: `TauCeti.lowerIncompleteGamma`, `TauCeti.regularizedGamma`, `TauCeti.inverseRegularizedGamma`, `TauCeti.Probability.poissonMeasure_real_Iic`, `TauCeti.Probability.cdf_bernoulliMeasure`.

## Implementation Notes

- **Regularized gamma indexing convention**: While `main.tex:349` informally writes `P(Poi(λ) ≤ x) = Q(x, λ)`, every subsequent formula and theorem in the paper (`main.tex:421, 494, 499, 635, 648, 700, 710, 1056–1078`) uses the standard regularized upper incomplete gamma function `Q(a, λ) = Γ(a, λ) / Γ(a) = 1 - TauCeti.regularizedGamma a λ`, for which `P(Poi(λ) ≤ n) = Q(n + 1, λ)`. The formalization adopts this standard definition uniformly.
- **Self-contained proof of `lem_inv_gamma_ineq`**: Lemma `lem:inv_gamma_ineq` (`main.tex:634`) is proved unconditionally from first principles in `GammaInequality.lean` (via diagonal monotonicity `Q(k, k) ≤ Q(k + 1, k + 1)` using a change-of-variables covariance argument and a single-sign-change derivative analysis on `[0, 1]`), avoiding external median citations and yielding a clean direct proof of `Q⁻¹(k, β) ≤ (k / (k + 1)) * Q⁻¹(k + 1, β)` for all `k ≥ 2` and `β ∈ [1/2, 1)`.
- **Arbitrary vs. optimal RPAP parameters**: `RealAnyFitPacker` places any item whose weight exceeds `1` into a singleton bin, preserving bin viability and the pairwise weight-sum invariant of `lem_greedy` for arbitrary `(p_max, s_min)`; under the optimal parameter choices of Section 6.2 (Eqs. 2–3), `rpap_weights_le_one_of_optimal` proves that every valid item has deterministic RPAP weight at most `1`.

# Formalization of *Minimaxity under half-Cauchy type priors* (`arXiv:2308.09339v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yuzo Maruyama and Takeru Matsuda, *"Minimaxity under half-Cauchy type priors"* (`arXiv:2308.09339v1`, 2023-08-18).

## Formalization Notes

Notes on statement discrepancies and domain clarifications encountered when formalizing Yuzo Maruyama and Takeru Matsuda, *"Minimaxity under half-Cauchy type priors"* (`arXiv:2308.09339v1`, source file `arxiv_half_cauchy.tex`).

### 1. Lower integration limit in Section 4.2 boundary integral (`arxiv_half_cauchy.tex`, lines 848–851)

- **Source statement**: For $a = 0$, $c_2 = -2$, and $c_1 > 0$, lines 848–850 write
  $$\int_0^1 \frac{\mathrm{d}\kappa}{\kappa\{1 + c_1 \log(1/\kappa)\}^2} = \int_1^\infty \frac{\mathrm{d}t}{(1 + c_1 t)^2} = \left[\frac{1}{c_1(1+c_1t)}\right]_1^\infty = \frac{1}{c_1(1+c_1)}.$$
- **Note**: Under the substitution $t = \log(1/\kappa)$, the upper endpoint $\kappa = 1$ maps to $t = 0$ rather than $t = 1$, and the antiderivative of $(1 + c_1 t)^{-2}$ carries a minus sign omitted inside the printed bracket, so the transformed integral is $\int_0^\infty (1 + c_1 t)^{-2}\,\mathrm{d}t = 1/c_1$. Consequently, the printed expression $1/(c_1(1 + c_1))$ differs from the true integral for every $c_1 > 0$. (The integral remains finite, so the downstream conclusion that the prior at $a = 0, c_2 = -2$ is proper is unchanged.)
- **Formalized value and witness (`ExamplesAndMCMC.lean`)**:
  - `Papers.arxiv_2308_09339.integral_inv_mul_logAdjustedH_neg_two` proves `(∫ κ in (0 : ℝ)..1, κ⁻¹ * logAdjustedH c₁ (-2) κ) = 1 / c₁` for every `0 < c₁`.
  - `Papers.arxiv_2308_09339.erratum_integral_inv_mul_logAdjustedH_neg_two_ne` proves `(∫ κ in (0 : ℝ)..1, κ⁻¹ * logAdjustedH c₁ (-2) κ) ≠ 1 / (c₁ * (1 + c₁))` for every `0 < c₁`.

### 2. Sign of $a$ in Corollary 4.2 Part 1 (Section 4.3, `arxiv_half_cauchy.tex`, line 987)

- **Source statement**: For $-p/2 \le a < p/2 - 2$ and $h(\kappa) = (1 + c_3\kappa)^{c_4}\exp(d\kappa)$ with $c_3 > 0$, line 987 imposes the lower bound
  $$H(1) = d + \frac{c_3 c_4}{1 + c_3} \ge -\left(\frac{p}{2} - a - 2\right)$$
  in order to apply Corollary 3.1 Part 1 (Section 3, line 642).
- **Note**: In Corollary 3.1 Part 1, the lower bound ensuring $p/2 + a + 2 + H_1(1) \ge 0$ is $H(1) \ge -(p/2 + a + 2)$ rather than $-(p/2 - a - 2)$. When $-2 \le a$, we have $-(p/2 - a - 2) \ge -(p/2 + a + 2)$, so the printed condition implies Corollary 3.1 Part 1; however, when $-p/2 \le a < -2$, the inequality reverses and the printed condition neither implies $H(1) \ge -(p/2 + a + 2)$ nor guarantees the Theorem 3.1 / Corollary 3.1 Part 1 sufficiency bound.
- **Counterexample witness and repaired formalization (`ExamplesAndMCMC.lean`, `ExplicitMinimaxPriors.lean`)**:
  - `Papers.arxiv_2308_09339.erratum_cor_minimax_hypergeometric_counterexample` constructs the concrete parameters `p = 6`, `a = -5/2`, `c₃ = 1`, `c₄ = 0`, `d = -3`, `b = 6/13`, verifying that all standing assumptions (`-p/2 < a < p/2 - 2`, `a < 1`, `c₃ > 0`, `d < 0`, `c₄ ≤ -d/c₃`) and the printed inequality `-3 ≥ -7/2` hold, whereas `H(1) = -3 < -5/2 = -(p/2 + a + 2)` and the Theorem 3.1 / Corollary 3.1 Part 1 lower bound `(3p/2 + a) - (p + 2a + 2)/b + (p/2 + a + 2 + H(1))` evaluates to `-1/2 < 0`.
  - `Papers.arxiv_2308_09339.minimax_hypergeometricH_antitone` and `minimax_hypergeometricH_antitone_of_gt` formalize Corollary 4.2 Part 1 under the amended bound `-(p/2 + a + 2) ≤ d + c₃ * c₄ / (1 + c₃)`, while `minimax_hypergeometricH_antitone_of_ge_neg_two` proves that the printed inequality remains valid whenever `-2 ≤ a`.

### Domain & Regularity Clarifications

- **Marginal finiteness at $a = -p/2$**: Lemma 2.1 Part 2 (Section 2, Eq. (2.1)) proves that the marginal density $m(y)$ is finite when either $a > -p/2$ or ($a = -p/2$ and $\int_0^1 \kappa^{-1} h(\kappa)\,\mathrm{d}\kappa < \infty$). In Section 4, Corollaries 4.1 and 4.2 state $-p/2 \le a$ without explicitly repeating the boundary integrability condition, which fails whenever `c₂ ≥ -1` for `logAdjustedH` (`not_integrableOn_inv_mul_logAdjustedH_of_ge_neg_one`) and for all parameters of `hypergeometricH` (`not_integrableOn_inv_mul_hypergeometricH`), while holding for `logAdjustedH` whenever `c₂ < -1` (`integrableOn_inv_mul_logAdjustedH_of_lt_neg_one`). The formalized theorems keep `MarginalFiniteCond` explicit (alongside convenience `_of_gt` and `_of_gt_or_lt_neg_one` corollaries).
- **Upper bound in Corollary 3.1 Part 2 (Section 3, line 648), Corollary 4.1 Part 2 (Section 4.2, line 833), and Corollary 4.2 Part 2 (Section 4.3, line 1000)**: Line 648 imposes $H(1) < (p/2 - a - 2)/2$ (similarly line 833) while line 1000 prints the weak inequality $d + c_3 c_4 / (1 + c_3) \le (p/2 - a - 2)/2$. Since $3p/2 + a > 0$ and $(p + 2a + 2 + 2 H(1))/(3p/2 + a) \le b < 1$ already force $H(1) < (p/2 - a - 2)/2$, `minimax_of_monotone_logDerivRatio`, `minimax_logAdjustedH_monotone`, and `minimax_hypergeometricH_monotone` omit the redundant upper-bound binder on `H(1)` (or `c₂`), strictly generalizing the stated condition from `b < 1`.
- **Differentiability at $\kappa = 1$**: Continuity of $H(\kappa) = \kappa h'(\kappa)/h(\kappa)$ on $[0, 1]$ uses differentiability at the endpoint $\kappa = 1$ (`DifferentiableAt ℝ h 1`), which holds for all explicit modifiers in Section 4 (`differentiableAt_const_one`, `differentiableAt_logAdjustedH`, `differentiableAt_hypergeometricH`).

## Source & Attribution

- **Title**: *Minimaxity under half-Cauchy type priors*
- **Author(s)**: Yuzo Maruyama, Takeru Matsuda
- **Copyright**: Copyright © 2023 Yuzo Maruyama, Takeru Matsuda (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09339 (`arXiv:2308.09339`, `arXiv:2308.09339v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized coverage**: All mathematical definitions, propositions, lemmas, theorems, corollaries, and MCMC sampling/Rao–Blackwellization identities from Sections 1–5 of `arxiv_half_cauchy.tex` are formalized.
- **Outside theorem-proving scope**: Empirical Monte Carlo simulation plots and numerical table values (Figures 1–3) lie outside formal theorem-proving scope; for the two plotted priors in Section 5.1 (Eqs. (5.1) and (5.2), plotted in Section 5.3), their theoretical minimaxity, shrinkage convergence, and non-monotonicity at `p = 10` are proved formally (`prior1_ten_witness`, `prior2_ten_witness`).
- **Source discrepancies & domain refinements**: Two mathematical discrepancies in the source text (Section 4.2 boundary integral constant and Corollary 4.2 Part 1 lower bound sign on $H(1)$), together with explicit `MarginalFiniteCond` hypotheses at $a = -p/2$, are documented with compiling counterexample witnesses and amended theorems in `## Formalization Notes`.

## Module Map

- [Papers/arxiv_2308_09339/](Papers/arxiv_2308_09339/): top-level barrel exporting all paper modules.
- [Defs.lean](Papers/arxiv_2308_09339/Defs.lean): shrinkage priors `priorKappa`, `halfCauchyPriorKappa`, modifier functions `logAdjustedH` and `hypergeometricH`, regularity assumptions `RegularPriorAssumptions`, marginal finiteness `MarginalFiniteCond`, induced prior `priorBeta`, marginal density `marginalDensity` (`radialMarginal`), shrinkage factor `shrinkageFactor`, Bayes estimator `bayesEstimator`, quadratic risk `quadraticRisk`, minimaxity predicate `IsMinimaxGaussianMean`, and functionals `logDerivRatio`, `runningInfH`, `excessH`.
- [PriorProperties.lean](Papers/arxiv_2308_09339/PriorProperties.lean): half-Cauchy scale change of variables (Section 1, Eq. (1.4)), Lemma 2.1 prior propriety (`priorKappa_integrableOn`) and marginal representation/finiteness (`marginalDensity_eq_integral`), differentiation under the integral sign, and Tweedie's formula (`tweedie_bayesEstimator`).
- [GaussianMinimaxRisk.lean](Papers/arxiv_2308_09339/GaussianMinimaxRisk.lean): Lemma 3.1 monotone/antitone correlation inequalities (`integral_mul_ge_mul_integral_of_monotone`), exact Gaussian location minimax risk `p` via `ProbabilityTheory.minimaxRisk` (`minimaxRisk_gaussianLocation_eq`), and Stein's unbiased risk identity.
- [Minimaxity.lean](Papers/arxiv_2308_09339/Minimaxity.lean): continuity, monotonicity, and extreme-value bounds on $H$, $H_1$, $H_2$, SURE discrepancy `sureDelta`, exact SURE quadratic risk formula in the proof of Theorem 3.1 (`quadraticRisk_bayesEstimator_eq`), and pointwise SURE minimaxity (`isMinimaxGaussianMean_bayesEstimator_of_sure_nonneg`).
- [MinimaxityCriterion.lean](Papers/arxiv_2308_09339/MinimaxityCriterion.lean): integration-by-parts identities (`integral_rpow_mul_exp_one_sub_eq`), decomposition of $\Delta(w)$ into $\Delta_1(w)$ and $\Delta_2(w)$ in the proof of Theorem 3.1 (`sureDelta_eq_decomposition`), lower bounds on $\Delta_1$ and $\Delta_2$ (`sureDeltaOne_ge`, `sureDeltaTwo_ge`), Theorem 3.1 (`minimax_of_regularPriorAssumptions`), and Corollary 3.1 (`minimax_of_antitone_logDerivRatio`, `minimax_of_monotone_logDerivRatio`).
- [ShrinkageAsymptotics.lean](Papers/arxiv_2308_09339/ShrinkageAsymptotics.lean): Lemma 3.2 convergence $\phi(s) \to p + 2a$ (`tendsto_shrinkageFactor_atTop`), rate $\liminf_{s \to \infty} s(\phi(s) - (p + 2a)) > 0$, and non-monotonicity (`not_monotone_shrinkageFactor_of_liminf_pos`, `not_monotone_shrinkageFactor_of_monotone_logDerivRatio`).
- [ExamplesAndMCMC.lean](Papers/arxiv_2308_09339/ExamplesAndMCMC.lean): half-Cauchy variant exponent $a_*$ (`halfCauchyVariantParam`), $H$ formulas and monotonicity (`antitoneOn_logDerivRatio_logAdjustedH`, `monotoneOn_logDerivRatio_logAdjustedH`, Lemma 4.1 `antitoneOn_logDerivRatio_hypergeometricH`, `monotoneOn_logDerivRatio_hypergeometricH`), formalization notes counterexamples, Section 5.1 conditional Gaussian factorization (`posteriorBetaCond_prop_gaussian`), independent MH detailed balance (`independentMHAcceptance_detailedBalance`), and Rao–Blackwellization (`raoBlackwell_conditional_mean`, `raoBlackwell_bayesEstimator`).
- [ExplicitMinimaxPriors.lean](Papers/arxiv_2308_09339/ExplicitMinimaxPriors.lean): Section 4.1 exclusion of $a = b = 1/2$ and $p \ge 7$ sharpness/minimaxity for $a_*$, Section 4.2 boundary integrability threshold $c_2 < -1$, Corollary 4.1, and proper-boundary choice (Section 4.2, Eq. (4.2)), Section 4.3 non-integrability at $a = -p/2$ and repaired/recovered Corollary 4.2, Section 5.1 proposal/target integrability, Section 5.3 shrinkage asymptotics, and concrete `p = 10` non-vacuity checks.
- [LaplaceAbelian.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Asymptotics/LaplaceAbelian.lean) (`PaperLib.Analysis.Asymptotics.LaplaceAbelian`): reusable Abelian asymptotics at $0^+$ and $\infty$ for slowly varying functions and Laplace-type weighted beta integrals (Feller Vol. II, Ch. XIII.5, Thm. 4).

## Source-to-Lean Correspondence

| Paper Location | Mathematical Content | Lean Declaration(s) |
|:--- |:--- |:--- |
| Sec. 1, Eq. (1.4) | Half-Cauchy prior & scale transform $\lambda = \sqrt{(1-\kappa)/\kappa}$ | `halfCauchyPriorKappa`, `halfCauchyPriorKappa_changeOfVariables`, `integral_halfCauchyPriorKappa` |
| Sec. 1, Eq. (1.7), Assumptions A.1–A.2 | Shrinkage-weight prior $\pi(\kappa)$ & regularity assumptions | `priorKappa`, `RegularPriorAssumptions`, `logDerivRatio` |
| Sec. 2, Lemma 2.1 Part 1 | Propriety of $\pi(\kappa)$ under $a > 0$ or $a = 0$ & $\int_0^1 \kappa^{-1} h(\kappa)\,\mathrm{d}\kappa < \infty$ | `priorKappa_integrableOn`, `integral_priorKappa_pos` |
| Sec. 2, Lemma 2.1 Part 2, Eq. (2.1) | Marginal density $m(y) = m_*(\|y\|^2)$ & finiteness condition | `MarginalFiniteCond`, `marginalDensity_eq_integral`, `marginalDensity_pos`, `marginalDensity_le_zero` |
| Sec. 2, Eq. (2.3) | Tweedie's formula $\hat{\beta}(y) = y + \nabla \log m(y)$ | `shrinkageFactor`, `bayesEstimator`, `tweedie_bayesEstimator` |
| Sec. 1 & 3 | Minimaxity of $\hat{\beta}(y) = y$ and Gaussian minimax risk $p$ | `quadraticRisk_id`, `isMinimaxGaussianMean_id`, `minimaxRisk_gaussianLocation_eq` |
| Sec. 3, Lemma 3.1 | Monotone/antitone correlation inequalities | `integral_mul_ge_mul_integral_of_monotone`, `integral_mul_le_mul_integral_of_monotone_antitone`, `integral_mul_ge_mul_integral_of_monotone_prob` |
| Sec. 3, Eq. (3.1) & Proof of Theorem 3.1 | $H, H_1, H_2$, SURE risk formula, and $\Delta(w) \ge 0$ criterion | `runningInfH`, `excessH`, `maxExcessH`, `sureDelta`, `quadraticRisk_bayesEstimator_eq`, `isMinimaxGaussianMean_bayesEstimator_of_sure_nonneg` |
| Sec. 3, Proof of Theorem 3.1 | Integration by parts and bounds on $\Delta_1(w), \Delta_2(w)$ | `integral_rpow_mul_exp_one_sub_eq`, `sureDelta_eq_decomposition`, `sureDeltaOne_ge`, `sureDeltaTwo_ge` |
| Sec. 3, Theorem 3.1 | General SURE minimaxity condition | `sureDelta_ge_of_regularPriorAssumptions`, `minimax_of_regularPriorAssumptions` |
| Sec. 3, Corollary 3.1 | Minimaxity for monotone non-increasing / non-decreasing $H$ | `minimax_of_antitone_logDerivRatio`, `minimax_of_monotone_logDerivRatio` |
| Sec. 3, Lemma 3.2 | Limit $\phi(s) \to p + 2a$, $s(\phi(s) - p - 2a) \ge c$, non-monotonicity | `tendsto_shrinkageFactor_atTop`, `not_monotone_shrinkageFactor_of_liminf_pos`, `not_monotone_shrinkageFactor_of_monotone_logDerivRatio` |
| Sec. 4.1, Eq. (4.1) | Exclusion of $a = b = 1/2$, sharpness $p \ge 7$, variant $a_*$ | `halfCauchyVariantParam`, `halfCauchy_not_satisfies_cor_minimax`, `halfCauchyVariantParam_symm_requires_seven`, `isMinimaxGaussianMean_halfCauchyVariant` |
| Sec. 4.2, Corollary 4.1 & Eq. (4.2) | Log-adjusted minimaxity & proper-boundary example ($p \ge 5$) | `minimax_logAdjustedH_antitone`, `minimax_logAdjustedH_monotone`, `isMinimaxGaussianMean_logAdjustedBoundary`, `integrableOn_inv_mul_logAdjustedH_of_lt_neg_one` |
| Sec. 4.3, Lemma 4.1 & Corollary 4.2 | Hypergeometric $H$ monotonicity & repaired/recovered Corollary 4.2 | `antitoneOn_logDerivRatio_hypergeometricH`, `monotoneOn_logDerivRatio_hypergeometricH`, `minimax_hypergeometricH_antitone`, `minimax_hypergeometricH_antitone_of_ge_neg_two`, `minimax_hypergeometricH_monotone` |
| Sec. 5.1 & 5.3 | Full conditionals, independent MH detailed balance, Rao–Blackwellization, shrinkage asymptotics | `posteriorBetaCond_prop_gaussian`, `independentMHAcceptance_detailedBalance`, `raoBlackwell_conditional_mean`, `raoBlackwell_bayesEstimator`, `shrinkageFactor_halfCauchyVariant_asymptotics`, `shrinkageFactor_logAdjustedBoundary_asymptotics` |

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2308_09339'
lake exe axioms --module 'Papers.arxiv_2308_09339'
```

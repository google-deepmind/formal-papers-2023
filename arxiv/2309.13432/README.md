# Objective Bayesian Analysis for the Generalized Exponential Distribution (`arXiv:2309.13432v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results of Aojun Li, Keying Ye, and Min Wang, *Objective
Bayesian analysis for the generalized exponential distribution* (`arXiv:2309.13432v1`), verified
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies and precision notes encountered while formalizing
Aojun Li, Keying Ye, and Min Wang, *Objective Bayesian analysis for the generalized exponential
distribution* (`arXiv:2309.13432v1`, `Version_1.tex`). All
counterexample and amended theorems below are verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

### 1. Boundary Condition $n > a$ When $b = 1$ and Distinctness When $a = 1$ in Theorem 2.1 (`Version_1.tex`, lines 184–187 vs. lines 379–381 and 410)

- **Source location**: Section 2, Theorem 2.1 (lines 184–187), compared
  with Appendix Lemma 1.2 (lines 379–381) and the proof of Theorem 2.1
  (Appendix, line 410) in `arXiv:2309.13432v1`.
- **Source statement**: Theorem 2.1 states: *"For sample size $n > a - 1$, the joint posterior
  distribution of $(\alpha, \lambda)$ under the prior $\pi_p(\alpha, \lambda) = 1/(\alpha^a \lambda^b)$
  is proper if $a \ge 1$ and $b \le 1$."*
- **Discrepancy explanation**:
  1. At the boundary $b = 1$, the last two sentences of the authors' proof in the Appendix
     (`Version_1.tex`, line 410) compute the near-zero antiderivative
     $$\int \lambda^{-1} \frac{1}{\left\{-n\ln(\lambda) - \sum_{i=1}^n \ln(x_i)\right\}^{n-a+1}}\,d\lambda
       = \frac{1}{n(n-a)}\left\{-n\ln(\lambda) - \sum_{i=1}^n \ln(x_i)\right\}^{-(n-a)} + C$$
     and explicitly conclude: *"When $n > a$, the above integral is integrable at $\lambda \to 0$."*
     When $b = 1$ and $a - 1 < n \le a$ (for instance $n = a$), the exponent $n - a + 1$ satisfies
     $0 < n - a + 1 \le 1$, so $\pi(\lambda \mid \bm{X}) \sim C \, \lambda^{-1} (-\ln \lambda)^{-(n-a+1)}$
     as $\lambda \to 0^+$ is not integrable on $(0, \lambda_0]$. In contrast, when $b < 1$, the
     factor $\lambda^{-b}$ is integrable near $0$ whenever $n > a - 1$. (For the main case of
     interest in the paper—the independence Jeffreys prior $a = 1, b = 1$ noted on line 188—the
     condition $n > a = 1$ holds for every integer sample size $n \ge 2$.)
  2. As stated in Appendix Lemma 1.2 (`Version_1.tex`, lines 379–381), integrability as
     $\lambda \to \infty$ when $a = 1$ also requires $n \ge 2$ with not all observations $x_i$
     equal: if $x_1 = \dots = x_n = c > 0$ and $a = 1, b \le 1$, then
     $\pi(\lambda \mid \bm{X}) \ge (\Gamma(n)/n^n)\,\lambda^{n-b} \ge \Gamma(n)/n^n > 0$ for all
     $\lambda \ge 1$. When $a > 1$ (e.g., $a > 1$ and $n \ge 1$), Lemma 1.2 holds without requiring
     $n \ge 2$ or non-constant observations.
- **Lean counterexamples and sharp amended statements**
  (`Papers/arxiv_2309_13432/PosteriorPropriety.lean`):
  - Counterexamples at $b = 1, n = a$:
    `Papers.arxiv_2309_13432.not_integrableOn_marginalPosterior_b_one_n_eq_a` and
    `Papers.arxiv_2309_13432.not_integrableOn_jointPosterior_b_one_n_eq_a` prove that for $n = 2$,
    $a = 2$, $b = 1$, and the distinct positive sample $\bm{X} = (1, 2)$ (which satisfies $n \ge 2$,
    $x_i > 0$ distinct, $a \ge 1$, $b \le 1$, and $n > a - 1$), both
    `¬ IntegrableOn (marginalPosterior ![1, 2] 2 1) (Ioi 0)` and
    `¬ IntegrableOn (fun p ↦ jointPosterior ![1, 2] 2 1 p.1 p.2) (Ioi 0 ×ˢ Ioi 0)` hold.
  - Sharpness of the distinct-observations condition at $a = 1$:
    `Papers.arxiv_2309_13432.not_integrableOn_marginalPosterior_of_all_eq` and
    `Papers.arxiv_2309_13432.not_integrableOn_jointPosterior_of_all_eq` prove that for any
    $n \ge 1$, $c > 0$, $a = 1$, and $b \le 1$, the constant sample $x_i = c$ produces improper
    marginal and joint posteriors.
  - Sharp amended Theorem 2.1: `Papers.arxiv_2309_13432.integrableOn_marginalPosterior_Ioi` and
    `Papers.arxiv_2309_13432.integrableOn_jointPosterior_Ioi_prod` prove posterior propriety for
    all $n \ge 2$ and non-constant positive samples $x_i > 0$ with $a \ge 1$ whenever either
    ($b < 1$ and $n > a - 1$) or ($b = 1$ and $n > a$);
    `Papers.arxiv_2309_13432.integrableOn_marginalPosterior_Ioi_of_one_lt` and
    `Papers.arxiv_2309_13432.integrableOn_jointPosterior_Ioi_prod_of_one_lt` prove propriety for
    $a > 1$ and any $n \ge 1$ without requiring distinctness; and
    `Papers.arxiv_2309_13432.integrableOn_marginalPosterior_indepJeffreys` /
    `Papers.arxiv_2309_13432.integrableOn_jointPosterior_indepJeffreys` specialize to the
    independence Jeffreys prior $(a, b) = (1, 1)$ for all $n \ge 2$.

### 2. Omitted Minus Sign in Intermediate Display (`Version_1.tex`, line 404)

- **Source location**: Appendix, proof of Theorem 2.1 (`Version_1.tex`, line 404) in
  `arXiv:2309.13432v1`.
- **Source statement**: From $1 - e^{-x} < x$ ($x > 0$), line 404 writes the intermediate display
  $-\ln(1 - e^{-\lambda x_i}) > \ln(\lambda x_i)$ before substituting into Equation (A3)
  (line 408).
- **Discrepancy explanation**: Taking $-\ln$ of $1 - e^{-\lambda x_i} < \lambda x_i$ yields
  $-\ln(1 - e^{-\lambda x_i}) > -\ln(\lambda x_i)$; the minus sign on the right-hand side was
  omitted in the intermediate display on line 404, while line 408 immediately uses the negated sum
  $-n\ln(\lambda) - \sum_{i=1}^n \ln(x_i) = \sum_{i=1}^n (-\ln(\lambda x_i))$.
- **Lean counterexample and amended statement**
  (`Papers/arxiv_2309_13432/PosteriorBounds.lean`):
  - `Papers.arxiv_2309_13432.not_forall_log_lt_neg_log_one_sub_exp_neg` refutes the un-negated
    inequality at $\lambda = 2, x_i = 1$.
  - `Papers.arxiv_2309_13432.neg_log_lt_neg_log_one_sub_exp_neg` proves
    $-\ln(\lambda x_i) < -\ln(1 - e^{-\lambda x_i})$ for all $\lambda > 0, x_i > 0$, and
    `Papers.arxiv_2309_13432.marginalPosterior_lt_upper_bound` proves Equation (A3) for all
    $\lambda > 0$ with $\lambda x_i < 1$.

### 3. Bounding Box Sign and $r(n - a) \ge 1$ Condition for Log-Transformed RoU Sampling (`Version_1.tex`, lines 211–240)

- **Source location**: Section 3 (lines 211–225) and Algorithm 1
  (lines 221–241) in `arXiv:2309.13432v1`.
- **Source statement**: Line 219 summarizes: *"As a result of the above, $b^-(r) = 0$, $a(r)$ and
  $b^+(r)$ are either bounded or bounded via a transformation"*, and Algorithm 1 prints uniform
  sampling over $(0, a(r)) \times (0, b^+(r))$.
- **Clarification and boundary counterexample**:
  1. For the untransformed marginal posterior $\pi(\lambda \mid \bm{X})$ on $\lambda > 0$, indeed
     $b^-(r) = 0$ (`Papers.arxiv_2309_13432.rouBoundBMinus_marginalPosterior_eq_zero` for
     $b \le 1, r \ge 0$) and $b^+(r) < \infty$ (`bddAbove_rouBoundBPlus_marginalPosterior`), whereas
     `Papers.arxiv_2309_13432.not_bddAbove_rouBoundA_marginalPosterior` proves $a(r)$ is
     unbounded above whenever $b > 0$ (e.g., $b = 1$).
  2. When passing to the log-transformed kernel $p(z \mid \bm{X}) = \pi(e^z \mid \bm{X}) e^z$ on
     $z \in \mathbb{R}$, $a_{\mathrm{real}}(r)$ and $b_{\mathrm{real}}^+(r)$ are finite for
     $b \le 1, r > 0$ (`bddAbove_rouBoundAReal_logMarginalPosterior`,
     `bddAbove_rouBoundBPlusReal_logMarginalPosterior`), **but**:
     - Because $z = \ln \lambda$ takes negative values on $(0, 1)$, the lower vertical endpoint
       satisfies $b_{\mathrm{real}}^-(r) \le 0$ (`ProbabilityTheory.rouBoundBMinusReal_nonpos`,
       strictly negative since $p(-1 \mid \bm{X}) > 0$) rather than $b^-(r) = 0$, so uniform
       rejection draws $V \sim \mathrm{Uniform}(b_{\mathrm{real}}^-(r), b_{\mathrm{real}}^+(r))$
       (`Papers.arxiv_2309_13432.cond_uniformMeasure_prod_eq_rouUniformMeasureReal_logMarginalPosterior`).
     - At $b = 1$, finiteness (`BddBelow`) of $b_{\mathrm{real}}^-(r)$ holds iff $r(n - a) \ge 1$
       (`Papers.arxiv_2309_13432.bddBelow_rouBoundBMinusReal_logMarginalPosterior`), and
       diverges (`¬ BddBelow`) whenever $r \ge 0$ and $r(n - a) < 1$
       (`Papers.arxiv_2309_13432.not_bddBelow_rouBoundBMinusReal_logMarginalPosterior_b_one`,
       e.g., $r = 1/2, n = 2, a = 1$). For the standard choice $r = 1$ under the independence
       Jeffreys prior $a = 1, b = 1$ and $n \ge 2$, the condition $1 \cdot (n - 1) \ge 1$ holds.

## Source & Attribution

- **Title**: *Objective Bayesian analysis for the generalized exponential distribution*
- **Author(s)**: Aojun Li, Keying Ye, Min Wang
- **Copyright**: Copyright © 2023 Aojun Li, Keying Ye, Min Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13432 (`arXiv:2309.13432v1`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All mathematical definitions, lemmas, propositions, theorems, and corollaries of
`arXiv:2309.13432v1` (Sections 1–5 and Appendix) are formalized under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms or megatheorems. Numerical
Monte Carlo simulation outputs (Section 4, Figures 1–2) and empirical parameter estimates /
diagnostic plots for the 23-ball-bearings dataset (Section 5, Table 2 and Figures 3–5) are
empirical software illustrations rather than mathematical theorems; the analytical Fisher
information derivation (Section 2), exact generalized ratio-of-uniforms and two-stage conditional
Gamma sampling laws (Section 3, Algorithm 1), profile log-likelihood MLE formulation and
estimator evaluation metrics ($\mathrm{SBias}$, $\mathrm{MSE}$, $\mathrm{SRMSE}$, Section 4),
and the Lawless (1982) 23-observation ball-bearings dataset (`ballBearingsData`) with its
Kolmogorov–Smirnov goodness-of-fit statistic (Section 5) are all formalized in Lean 4.

See `## Formalization Notes` for formalization notes and boundary counterexamples
concerning Theorem 2.1 ($b = 1$ with $n = a$ and constant samples when $a = 1$), the Appendix
intermediate inequality on line 404, and the $b = 1$ lower-endpoint threshold $r(n - a) \ge 1$ in
log-transformed ratio-of-uniforms sampling.

## Section-to-Module Mapping

| Paper Section / Result (`Version_1.tex`) | Lean Module | Key Declarations (`namespace Papers.arxiv_2309_13432`) |
|:--- |:--- |:--- |
| Section 1: Generalized exponential distribution $\mathrm{GE}(\alpha, \lambda)$, CDF (Eq. (1)) and PDF (Eq. (2)), specialization at $\alpha = 1$ | `Papers/arxiv_2309_13432/Basic.lean` | `geCDF`, `gePDFReal`, `gePDF`, `geMeasure`, `hasDerivAt_geCDF`, `integrableOn_gePDFReal_Ioi`, `integral_gePDFReal_Ioi`, `integral_gePDFReal_Ioc`, `lintegral_gePDF_eq_one`, `isProbabilityMeasure_geMeasure`, `hasPDF_geMeasure`, `cdf_geMeasure_eq`, `gePDFReal_one_eq_exponentialPDFReal`, `geMeasure_one_eq_expMeasure` |
| Section 2: Fisher information matrix $I(\alpha, \lambda)$, score operator derivation, positive definiteness, and independence Jeffreys proportionality (Eq. (3)) | `Papers/arxiv_2309_13432/FisherInfo.lean` | `geFisherLambdaScale`, `geFisherInfoMatrix`, `isSymm_geFisherInfoMatrix`, `geScoreAlpha`, `geScoreLambda`, `geScoreOp`, `hasLinearScoreOpAt_geMeasure`, `integral_geScoreAlpha_eq_zero`, `integral_geScoreLambda_eq_zero`, `fisherMatrix_geScoreOp_eq`, `geSampleMeasure`, `geSampleScoreOp`, `hasLinearScoreOpAt_geSampleMeasure`, `fisherMatrix_geSampleScoreOp_eq`, `injective_geScoreOp`, `posDef_geFisherInfoMatrix`, `geFisherLambdaScale_pos`, `indepJeffreysPrior_prop_sqrt_diag` |
| Section 2 & 3: Priors (Eqs. (3)–(4)), joint posterior (Eq. (5)), conditional Gamma & marginal posterior (Eqs. (6)–(7)) | `Papers/arxiv_2309_13432/Basic.lean` | `indepJeffreysPrior`, `vaguePrior`, `vaguePrior_one_one`, `geLikelihood`, `jointPosterior`, `geLikelihood_mul_vaguePrior_eq_jointPosterior`, `posteriorAlphaRate`, `posteriorAlphaRate_pos`, `marginalPosterior`, `marginalPosterior_pos`, `jointPosterior_eq_marginalPosterior_mul_gammaPDFReal`, `integrableOn_jointPosterior_alpha`, `integral_jointPosterior_alpha`, `condPosteriorAlpha_eq_gammaPDFReal` |
| Appendix: Lemma 1.1 (Eq. (A1)), Lemma 1.2, Eq. (A2), Eq. (A3), and interval integrability | `Papers/arxiv_2309_13432/PosteriorBounds.lean` | `lemmaBoundAux`, `hasDerivAt_lemmaBoundAux`, `hasDerivAt_lemmaBoundAux_deriv`, `lemma_bound`, `neg_log_lt_neg_log_one_sub_exp_neg`, `mul_sub_half_mul_sq_lt_one_sub_exp_neg`, `exists_lt_mean_of_exists_ne`, `lemma_infty`, `lemma_infty_of_one_lt`, `continuousOn_marginalPosterior_Ioi`, `marginalPosterior_eq_gamma_kernel_mul_ratio`, `tendsto_exp_div_posteriorAlphaRate_atTop`, `integrableOn_marginalPosterior_Ici`, `integrableOn_marginalPosterior_Ici_of_one_lt`, `marginalPosterior_lt_upper_bound`, `hasDerivAt_log_term_antideriv`, `integrableOn_marginalPosterior_Ioc`, `not_forall_log_lt_neg_log_one_sub_exp_neg` |
| Section 2 & Appendix: Theorem 2.1, normalized posterior measures, marginal pushforward, and boundary counterexamples | `Papers/arxiv_2309_13432/PosteriorPropriety.lean` | `integrableOn_marginalPosterior_Ioi`, `integrableOn_marginalPosterior_Ioi_of_lt`, `integrableOn_marginalPosterior_Ioi_of_one_lt`, `integrableOn_jointPosterior_Ioi_prod`, `integrableOn_jointPosterior_Ioi_prod_of_one_lt`, `integral_jointPosterior_Ioi_prod`, `integrableOn_marginalPosterior_indepJeffreys`, `integrableOn_jointPosterior_indepJeffreys`, `marginalPosteriorMeasure`, `jointPosteriorMeasure`, `isProbabilityMeasure_marginalPosteriorMeasure`, `isProbabilityMeasure_jointPosteriorMeasure`, `map_snd_jointPosteriorMeasure_eq_marginalPosteriorMeasure`, `not_integrableOn_marginalPosterior_b_one_n_eq_a`, `not_integrableOn_marginalPosterior_of_all_eq`, `not_integrableOn_jointPosterior_b_one_n_eq_a`, `not_integrableOn_jointPosterior_of_all_eq` |
| Section 3: Direct positive-support generalized ratio-of-uniforms (RoU) asymptotics ($\lambda \to \infty$ and $\lambda \to 0^+$) and enclosing rectangle regimes | `Papers/arxiv_2309_13432/RatioOfUniforms.lean` | `measurable_marginalPosterior`, `marginalPosterior_eq_rpow_neg_mul`, `tendsto_div_one_sub_exp_neg_mul_nhdsWithin_zero`, `tendsto_posteriorAlphaRate_nhdsGT_zero`, `tendsto_marginalPosterior_atTop`, `tendsto_mul_rpow_marginalPosterior_atTop`, `tendsto_marginalPosterior_nhdsWithin_zero_atTop`, `tendsto_marginalPosterior_nhdsWithin_zero_zero`, `tendsto_mul_rpow_marginalPosterior_nhdsWithin_zero`, `bddAbove_rouBoundA_marginalPosterior`, `not_bddAbove_rouBoundA_marginalPosterior`, `bddAbove_rouBoundBPlus_marginalPosterior`, `not_bddAbove_rouBoundBPlus_marginalPosterior_zero`, `rouBoundBMinus_marginalPosterior_eq_zero`, `rouRegion_marginalPosterior_subset` |
| Section 3: Stabilizing log-transformation $Z = \ln \lambda$, whole-line RoU box bounds, $b = 1$ dichotomy $r(n - a) \ge 1$ vs. $< 1$, and change of variables | `Papers/arxiv_2309_13432/LogRatioOfUniforms.lean` | `logMarginalPosterior`, `measurable_logMarginalPosterior`, `continuous_logMarginalPosterior`, `logMarginalPosterior_pos`, `logMarginalPosterior_eq`, `logMarginalPosterior_eq_marginalPosterior_sub_one`, `tendsto_logMarginalPosterior_atBot`, `tendsto_logMarginalPosterior_atTop`, `tendsto_mul_rpow_logMarginalPosterior_atTop`, `tendsto_mul_rpow_logMarginalPosterior_atBot_of_lt_one`, `bddAbove_rouBoundAReal_logMarginalPosterior`, `bddAbove_rouBoundBPlusReal_logMarginalPosterior`, `bddBelow_rouBoundBMinusReal_logMarginalPosterior`, `not_bddBelow_rouBoundBMinusReal_logMarginalPosterior_b_one`, `rouRegionReal_logMarginalPosterior_subset_Ioc_prod_Icc`, `integrableOn_marginalPosterior_Ioi_iff_integrable_logMarginalPosterior`, `integral_logMarginalPosterior_eq_integral_marginalPosterior` |
| Section 3: Direct and log-RoU sampling probability laws, `HasPDF`, uniform rejection sampling, conditional Gamma Markov kernel, and Algorithm 1 joint recovery | `Papers/arxiv_2309_13432/PosteriorSampling.lean` | `logMarginalPosteriorMeasure`, `isProbabilityMeasure_logMarginalPosteriorMeasure`, `map_exp_logMarginalPosteriorMeasure_eq`, `isProbabilityMeasure_rouUniformMeasure_marginalPosterior`, `map_rouRatio_rouUniformMeasure_marginalPosterior_eq`, `hasPDF_rouRatio_rouUniformMeasure_marginalPosterior`, `uniformMeasure_prod_rouRegion_marginalPosterior_eq`, `cond_uniformMeasure_prod_eq_rouUniformMeasure_marginalPosterior`, `isProbabilityMeasure_rouUniformMeasureReal_logMarginalPosterior`, `map_rouRatio_rouUniformMeasureReal_logMarginalPosterior_eq`, `map_exp_rouRatio_rouUniformMeasureReal_logMarginalPosterior_eq`, `hasPDF_rouRatio_rouUniformMeasureReal_logMarginalPosterior`, `cond_uniformMeasure_prod_eq_rouUniformMeasureReal_logMarginalPosterior`, `condPosteriorAlphaKernel`, `isMarkovKernel_condPosteriorAlphaKernel`, `compProd_marginalPosteriorMeasure_condPosteriorAlphaKernel`, `algorithm1_direct_rou_eq_jointPosteriorMeasure`, `algorithm1_log_rou_eq_jointPosteriorMeasure`, `algorithm1_iid_pi_eq_jointPosteriorMeasure` |
| Section 4 & 5: Profile log-likelihood MLE, finite-sample / measure-theoretic $\mathrm{SBias}$ and $\mathrm{SRMSE}$, Lawless (1982) ball-bearings witness (Section 5, Table 1), and K-S statistic (Table 2) | `Papers/arxiv_2309_13432/Simulation.lean` | `geLogLik`, `profileAlphaHat`, `geProfileLogLik`, `geLogLik_eq`, `exp_geLogLik_eq_geLikelihood`, `hasDerivAt_geLogLik_alpha`, `scalarNuisanceScore_geLogLik_profileAlphaHat`, `geProfileLogLik_eq`, `geLogLik_le_geProfileLogLik`, `geLogLik_eq_geProfileLogLik_iff`, `hasDerivAt_geProfileLogLik`, `scaledBias`, `scaledRMSE`, `scaledRMSE_eq_sqrt_empiricalMSE_div`, `scaledRMSE_sq_eq_scaledBias_sq_add`, `scaledBiasOn`, `mseOn`, `scaledRMSEOn`, `mseOn_eq_bias_sq_add_variance`, `scaledRMSEOn_sq_eq_scaledBiasOn_sq_add`, `abs_scaledBiasOn_le_scaledRMSEOn`, `scaledBias_eq_scaledBiasOn_empiricalMeasure`, `scaledRMSE_eq_scaledRMSEOn_empiricalMeasure`, `scaledRMSE_sq_eq_scaledBias_sq_add_empiricalVariance`, `exampleSample`, `exampleSample_valid`, `ballBearingsData`, `ballBearingsData_pos`, `ballBearingsData_not_all_eq`, `ballBearingsData_indepJeffreys_nonvacuous`, `geKolmogorovSmirnovStat`, `geKolmogorovSmirnovStat_eq_sSup`, `ballBearings_ks_wellDefined` |
| Entrypoint umbrella exporting all 8 modules | `Papers/arxiv_2309_13432/` | Publicly imports `Basic`, `FisherInfo`, `PosteriorBounds`, `PosteriorPropriety`, `RatioOfUniforms`, `LogRatioOfUniforms`, `PosteriorSampling`, and `Simulation` |

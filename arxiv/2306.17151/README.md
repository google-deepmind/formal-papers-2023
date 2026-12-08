# Local Risk Bounds for Statistical Aggregation (`arXiv:2306.17151v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Jaouad Mourtada, Tomas Vaškevičius, and Nikita Zhivotovskiy**, *Local Risk Bounds for Statistical Aggregation* (COLT 2023; preprint `arXiv:2306.17151v1`), packaged under `namespace Papers.arxiv_2306_17151` and exported by [Papers/arxiv_2306_17151/](Papers/arxiv_2306_17151/).

## Source & Attribution

- **Title**: *Local Risk Bounds for Statistical Aggregation*
- **Author(s)**: Jaouad Mourtada, Tomas Vaškevičius, Nikita Zhivotovskiy
- **Copyright**: Copyright © 2023 Jaouad Mourtada, Tomas Vaškevičius, Nikita Zhivotovskiy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17151 (`arXiv:2306.17151v1`); COLT 2023 / arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

- Every theorem, lemma, proposition, and benchmark example in `main.tex` is proved inside `namespace Papers.arxiv_2306_17151` strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external axiomatized theorems, and zero `sorry`.
- Domain, measurability, and nondegeneracy assumptions left implicit under the paper's standing conventions (`main.tex` §1.2, `Notation`) are stated explicitly in the Lean signatures—specifically: boundedness and integrability hypotheses where needed; finite-projection measurability (`∀ v : Fin (2 * n) → Bool, MeasurableSet {X₂ₙ : Fin (2 * n) → 𝒳 | boolVecToReal v ∈ sampleProjection ℱ X₂ₙ}`, which is automatically discharged by `measurableSet_sampleProjection_of_countable` whenever `ℱ.Countable` and `∀ f ∈ ℱ, Measurable f`) in Proposition 4; and `1 ≤ d ≤ n`, `1 ≤ s` in `transductive_vc_star` (with `1 ≤ s` derived automatically from `binaryVCDim ℱ = d` and `1 ≤ d` via `binaryVCDim_le_starNumber` in `transductive_vc_star_exact`).
- For the Hanneke–Yang mistake-shell bound in Proposition 4 (Section 3.4 and Appendix A.7), the polynomial estimate $(e(s+1)(n(R_n(f')+R'_n(f'))+k)/d)^d$ holds for $1 \le d \le (s+1)m$; [`StarNumber.lean`](Papers/arxiv_2306_17151/StarNumber.lean) proves the exact binomial bound `card_mistakeShell_le_sum_choose` unconditionally, the stabilized `max m d` bound `card_mistakeShell_le_pow`, and `card_mistakeShell_le_pow_of_le` under $d \le (s+1)m$.
- Three statement adjustments identified during formalization (Theorem 4 `m^2` vs `b^2`, Theorem 5 missing pairwise coordinate-swap invariance of the sample-dependent prior `π`, and Appendix A.6 missing factor `b` in the Term 3 bound `3 b log(3/δ) / n`) are accompanied by compiling Lean 4 counterexamples to the unguarded forms and proofs of the repaired statements; see `## Formalization Notes` below.

## Formalization Notes

1. **Unbound $m^2$ typo in Theorem 4 (Section 3.3, `arXiv:2306.17151v1`)**: The first two displays of Theorem 4 (the ridge FW excess risk bound for $\widehat{f}_\lambda$ and the truncated ridge bound for $\widehat{g}_{\lambda, b}$) write an unbound symbol $m^2$ in the variance terms $2 m^2 \frac{\mathrm{tr}[(\Sigma + \lambda I_d)^{-1} \Sigma]}{n + 1}$ and $8 m^2 \frac{\mathrm{tr}[(\Sigma + \lambda I_d)^{-1} \Sigma]}{n + 1}$, whereas the hypothesis is $|Y| \le b$ almost surely, the third display (the adaptive truncated ridge bound for $\widehat{g}_\lambda$) uses $b^2$, and the Appendix A.8.3 proof establishes all three bounds with $b^2$. The literal $m = 0$ bound is refuted by `Papers.arxiv_2306_17151.improperRidge_m_zero_counterexample` in [`ImproperRidge.lean`](Papers/arxiv_2306_17151/ImproperRidge.lean), and the repaired $b^2$ bounds are proved in `ridgeFW_excess_risk_le`, `truncatedRidge_excess_risk_le`, `adaptiveTruncatedRidge_excess_risk_le`, and `improperRidge_excess_risk_bounds`.
2. **Missing coordinate-swap invariance of $\pi$ and $\gamma$-decoupling in Theorem 5 (Section 3.4 and Appendix A.6, `arXiv:2306.17151v1`)**: Theorem 5 states *"Let $\pi \in \mathcal{P}(\Theta)$ be any probability distribution that may depend on the sample of size $2n$"* without assuming pairwise coordinate-swap invariance $\pi((X_{\varepsilon}, Y_{\varepsilon})) = \pi((X, Y))$ for coordinate swaps $\varepsilon \in \{0, 1\}^n$ between the first and second halves of the $2n$-sample (used explicitly in Appendix A.6). Without swap invariance of $\pi$, `Papers.arxiv_2306_17151.exchangable_priors_non_swap_invariant_counterexample` and `exchangable_priors_non_swap_invariant_counterexample_iInf` in [`TransductiveErrata.lean`](Papers/arxiv_2306_17151/TransductiveErrata.lean) construct an explicit covariate-only observable prior refuting the unguarded statement for all $c_1, c > 0$. Under `∀ ε p, π (coordSwap ε p) = π p`: (a) when the comparison kernel $\gamma$ is also swap-invariant (or fixed), [`TransductiveInvariant.lean`](Papers/arxiv_2306_17151/TransductiveInvariant.lean) proves the exact $3/(2\beta) = 864 b^2 / n$ KL coefficient (`exchangable_priors_transductive_variance_invariant`, `exchangable_priors_transductive_linear_invariant`, `exchangable_priors_transductive_fixed`), and [`Transductive.lean`](Papers/arxiv_2306_17151/Transductive.lean) proves `exchangable_priors_transductive` at $\gamma = \nu_p$ with $864 b^2 \log(3/\delta)/n$; (b) for arbitrary sample-dependent $\gamma$ quantified inside the event without swap invariance, Donsker–Varadhan decoupling in [`Transductive.lean`](Papers/arxiv_2306_17151/Transductive.lean) yields the KL coefficient $3/\beta = 1728 b^2 / n$ (`exchangable_priors_transductive_variance_forall`, `exchangable_priors_transductive_forall`).
3. **Missing factor of $b$ in the Appendix A.6 Term 3 remainder bound (`arXiv:2306.17151v1`)**: Using $|f_\theta(x)| \le b$, the pointwise squared difference satisfies $g(x) \le 4 b^2$, so scaling $h = 1/(3b)$ in Appendix A.6 yields a bound linear in $b$ rather than quadratic in $b$. The linear-in-$b$ bound $\frac{1}{2}V_n(\gamma) - V'_n(\gamma) \le \frac{3 b \log(3/\delta)}{n}$ is refuted at $b = 100$ by `Papers.arxiv_2306_17151.transductiveVarTerm3_three_b_counterexample` in [`TransductiveErrata.lean`](Papers/arxiv_2306_17151/TransductiveErrata.lean), and [`TransductiveInvariant.lean`](Papers/arxiv_2306_17151/TransductiveInvariant.lean) uses $h = 1/(6 b^2)$ to prove the quadratic-in-$b$ bound $\frac{6 b^2 \log(3/\delta)}{n}$.

## Module Map

| Module | Scope |
| :--- | :--- |
| [Papers/arxiv_2306_17151/](Papers/arxiv_2306_17151/) | Root export umbrella re-exporting all 22 modules |
| [`Basic.lean`](Papers/arxiv_2306_17151/Basic.lean) | Risks, variances, progressive mixtures, online-to-batch identity, local/global entropic complexities, Lemma 1 |
| [`QAggregation.lean`](Papers/arxiv_2306_17151/QAggregation.lean) | Exponential weights, unconditional $Q$-aggregation existence/uniqueness, Lemma 2, Proposition 5 (representer theorem, Appendix A.2), two-expert sanity check |
| [`FixedDesign.lean`](Papers/arxiv_2306_17151/FixedDesign.lean) | Stein's Unbiased Risk Estimator (SURE), Theorem 1 (Gaussian exponential weights), Theorem 2 (sub-Gaussian $Q$-aggregation) |
| [`Symmetrization.lean`](Papers/arxiv_2306_17151/Symmetrization.lean) | Rademacher Hoeffding MGF, Ledoux–Talagrand contraction, `coordSwap` invariance, ghost-sample symmetrization, Bernstein tail |
| [`PacBayesSup.lean`](Papers/arxiv_2306_17151/PacBayesSup.lean) | Measurable box minimizers, rational minimax duals, `twoSamplePacBayesSup` swap-MGF contraction |
| [`RandomDesignBase.lean`](Papers/arxiv_2306_17151/RandomDesignBase.lean) | Random-design three-term decomposition, $T_1$ log-partition envelope and tail bound (Lemma 3) |
| [`RandomDesign.lean`](Papers/arxiv_2306_17151/RandomDesign.lean) | $T_2$ envelope and tail bound (Lemma 4), $T_3$ Bernstein tail (Lemma 5), Theorem 3 (`pac_bayes_q_aggregation`) |
| [`ModelAggregation.lean`](Papers/arxiv_2306_17151/ModelAggregation.lean) | Instance-adaptive finite random-design model aggregation (Proposition 1) |
| [`GaussianPriors.lean`](Papers/arxiv_2306_17151/GaussianPriors.lean) | Gaussian posteriors and ridge coincidence (Proposition 2), local/global Gaussian complexities and trace–log-det bounds (Proposition 3) |
| [`GaussianPriorsRandom.lean`](Papers/arxiv_2306_17151/GaussianPriorsRandom.lean) | Unconstrained population-risk minimizer existence and direct random-design / fixed-design Proposition 3 instantiations |
| [`ImproperRidge.lean`](Papers/arxiv_2306_17151/ImproperRidge.lean) | Sherman–Morrison rank-one update (Lemma 6), improper/truncated/adaptive ridge excess risk bounds (Theorem 4), $m = 0$ counterexample |
| [`TransductiveBase.lean`](Papers/arxiv_2306_17151/TransductiveBase.lean) | Split $2n$-sample law, transductive localized prior $\nu_p$, and `transductiveNormSup` swap-MGF bound |
| [`TransductiveDecomp.lean`](Papers/arxiv_2306_17151/TransductiveDecomp.lean) | Deterministic transductive decompositions and Donsker–Varadhan decoupling |
| [`Transductive.lean`](Papers/arxiv_2306_17151/Transductive.lean) | Swap-invariant prior transductive localization bounds (Theorem 5) |
| [`TransductiveInvariant.lean`](Papers/arxiv_2306_17151/TransductiveInvariant.lean) | Exact $3/(2\beta)$ KL coefficient bound for swap-invariant and fixed comparison kernels $\gamma$ (Appendix A.6) |
| [`TransductiveErrata.lean`](Papers/arxiv_2306_17151/TransductiveErrata.lean) | Counterexamples refuting non-swap-invariant Theorem 5 and the linear-in-$b$ Term 3 remainder |
| [`StarNumber.lean`](Papers/arxiv_2306_17151/StarNumber.lean) | Binary VC dimension, star number, $\mathrm{vc}(\mathcal{F}) \le \mathfrak{s}(\mathcal{F})$, Hanneke–Yang mistake-shell Sauer–Shelah, `intThresholds` / `diffClass` example |
| [`TransductiveVCProjection.lean`](Papers/arxiv_2306_17151/TransductiveVCProjection.lean) | Sample projection prior $\pi(S_{2n})$, boolean projection vectors `projBin`, finite-projection measurability, and $Q$-aggregation reduction |
| [`TransductiveVCTail.lean`](Papers/arxiv_2306_17151/TransductiveVCTail.lean) | Two-point comparison posterior identity, localized KL bound, and swap-MGF union tail |
| [`TransductiveVCEnv.lean`](Papers/arxiv_2306_17151/TransductiveVCEnv.lean) | Sample-projection PAC-Bayes localization, excess-risk variance bound, and envelope tails |
| [`TransductiveVCShells.lean`](Papers/arxiv_2306_17151/TransductiveVCShells.lean) | Mistake-shell geometric partition over `localizedProjBin`, Hanneke–Yang log absorption, and swap-tail events |
| [`TransductiveVC.lean`](Papers/arxiv_2306_17151/TransductiveVC.lean) | Proof assembly for Proposition 4 (`transductive_vc_star`, `_measureReal`, `_exists`, `_exact`) and `intThresholds` witnesses |

## Statement Correspondence

All declarations below live inside `namespace Papers.arxiv_2306_17151`.

| Source item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Online-to-batch identity & progressive mixture (Section 1) | `online_to_batch_excess_risk`, `populationRisk_progressiveMixture_le` | `Basic.lean` |
| Global and local entropic complexities & comparison bounds (Section 1) | `globalEntropicComplexity`, `localEntropicComplexity`, `hasDerivAt_mul_globalEntropicComplexity`, `globalEntropicComplexity_eq_integral_localEntropicComplexity`, `localEntropicComplexity_two_mul_le_globalEntropicComplexity_tilted`, `globalEntropicComplexity_tilted_le_localEntropicComplexity` | `Basic.lean` |
| Lemma 1 (PAC-Bayes localization) | `toReal_klDiv_tilted_neg`, `toReal_klDiv_tilted_neg_sub` | `Basic.lean` |
| Lemma 2 ($Q$-aggregation quadratic-loss negative term) | `empiricalRisk_qAggPosterior_sub_le` | `QAggregation.lean` |
| Proposition 5 (representer theorem, Appendix A.2) | `exists_rnDeriv_qAggPosteriorAlpha_eq_exp_quad`, `exists_rnDeriv_qAggPosterior_eq_exp_quad` | `QAggregation.lean` |
| Theorem 1 (localized exponential weights, Gaussian fixed design) | `sure_is_unbiased`, `localized_expWeights_gaussian_model`, `localized_expWeights_gaussian_model_normSq`, `localized_expWeights_gaussian_model_localEntropicComplexity` | `FixedDesign.lean` |
| Theorem 2 (localized $Q$-aggregation, sub-Gaussian fixed design) | `localized_fixedDesign_qAggregation`, `localized_fixedDesign_qAggregation_fixedDesignRisk`, `localized_fixedDesign_qAggregation_measureReal` | `FixedDesign.lean` |
| Lemma 3 (random-design $T_1$ tail bound) | `mgf_T1_le_one`, `bounding_T1_prob` | `RandomDesignBase.lean` |
| Lemma 4 (random-design $T_2$ tail bound) | `mgf_T2_le_one`, `bounding_T2_prob` | `RandomDesign.lean` |
| Lemma 5 (random-design $T_3$ tail bound) | `bounding_T3_prob` | `RandomDesign.lean` |
| Theorem 3 (random-design PAC-Bayes $Q$-aggregation) | `pac_bayes_q_aggregation_oracle`, `pac_bayes_q_aggregation`, `pac_bayes_q_aggregation_measureReal` | `RandomDesign.lean` |
| Proposition 1 (instance-adaptive random-design model aggregation) | `model_aggregation_random_design`, `model_aggregation_random_design_measureReal`, `model_aggregation_random_design_le_log_card` | `ModelAggregation.lean` |
| Proposition 2 (Gaussian priors and ridge coincidence) | `qAggPosterior_gaussianPrior_eq`, `expWeightsPosterior_gaussianPrior_eq`, `qAggEstimator_gaussianPrior_eq_ridge`, `expWeightsEstimator_gaussianPrior_eq_ridge` | `GaussianPriors.lean` |
| Proposition 3 (local vs. global Gaussian entropic complexities) | `globalEntropicComplexity_gaussianPrior_eq`, `localEntropicComplexity_gaussianPrior_eq`, `trace_inv_add_mul_le_log_det_one_add`, `log_det_one_add_le_two_mul_log_mul_trace`, `exists_isMinOn_populationRisk_linearPredictor`, `globalEntropicComplexity_gaussianPrior_randomDesign`, `localEntropicComplexity_gaussianPrior_randomDesign`, `entropicComplexity_gaussianPrior_fixedDesign` | `GaussianPriors.lean`, `GaussianPriorsRandom.lean` |
| Lemma 6 (rank-one ridge leverage update) | `inv_add_vecMulVec_toEuclideanLin_self`, `inner_update_ridge_sub_eq`, `loo_ridge_residual_sq_eq` | `ImproperRidge.lean` |
| Theorem 4 (improper and truncated ridge excess risk bounds) | `ridgeFW_excess_risk_le`, `truncatedRidge_excess_risk_le`, `adaptiveTruncatedRidge_excess_risk_le`, `improperRidge_excess_risk_bounds` | `ImproperRidge.lean` |
| Theorem 5 (transductive localization with almost exchangeable priors) | `exchangable_priors_transductive_variance_forall`, `exchangable_priors_transductive_forall`, `exchangable_priors_transductive`, `exchangable_priors_transductive_variance_invariant`, `exchangable_priors_transductive_linear_invariant`, `exchangable_priors_transductive_fixed` | `Transductive.lean`, `TransductiveInvariant.lean` |
| Example (integer thresholds and star number, Appendix A.7) | `binaryVCDim_intThresholds`, `starNumber_intThresholds`, `starNumber_intSingletons`, `starNumber_diffClass_intThresholds` | `StarNumber.lean` |
| Proposition 4 (transductive VC–star number bound) | `transductive_vc_star`, `transductive_vc_star_measureReal`, `transductive_vc_star_exists`, `transductive_vc_star_exact`, `intThresholds_transductive_vc_star`, `intThresholds_transductive_vc_star_nondegenerate` | `TransductiveVC.lean` |

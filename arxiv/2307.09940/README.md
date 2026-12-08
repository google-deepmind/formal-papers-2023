# Formalization of *"Does genetic diversity help survival?"* (`arXiv:2307.09940`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Luiz Renato Fontes, Fabio P. Machado, and Rinaldo B. Schinazi, *"Does genetic diversity help survival?"* (`arXiv:2307.09940`), built on `Mathlib`, `TauCeti`, and `PaperLib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The items below document factual discrepancies in the compiled source text `main.tex` (`arXiv:2307.09940`) together with compiling counterexamples on genuine population-model carriers in [`Papers/arxiv_2307_09940/Errata.lean`](Papers/arxiv_2307_09940/Errata.lean) and repaired formalizations in the corresponding modules.

### 1. Point-process distribution identity between $A_n$ and $\tilde{A}_n$

- **Source location**: Section 2 (`main.tex` line 67) and Section 4.1 (`main.tex` line 184).
- **Note**: Line 67 writes that $A_n = \{(k, c_k) : 0 \le k \le n,\; G_k \ge n - k\}$ has the same probability distribution as $\tilde{A}_n = \{(k, c_k) : 0 \le k \le n,\; G_k \ge k\}$, and lines 184–185 deduce that $(A_n)$ converges in distribution to $\tilde{A}_\infty$. However, for every $n \ge 2$, the point with first coordinate $0$ belongs to $\tilde{A}_n$ almost surely (since $G_0 \ge 1 > 0$), whereas it belongs to $A_n$ only on the event $\{G_0 \ge n\}$ of probability $\mathbb{E}[(1 - C)^{n - 1}] < 1$.
- **Counterexample**: [`ne_distrib_aliveSet_reversedAliveSet_two`](Papers/arxiv_2307_09940/Errata.lean#L132) proves that on `CanonicalOmega` with $C \sim \mathrm{Unif}(0, 1/2)$, the point-measure laws of $A_2$ and $\tilde{A}_2$ differ because $\mathbb{P}(\tilde{A}_2(\{0\} \times \mathbb{R}) = 1) = 1$ while $\mathbb{P}(A_2(\{0\} \times \mathbb{R}) = 1) = 3/4$.
- **Formalization**: Re-indexing each individual in $A_n$ by its age $a = n - k$ gives $\hat{A}_n = \{(n - k, c_k) : 0 \le k \le n,\; G_k \ge n - k\}$ (`ageAliveSet`), which satisfies both $\hat{A}_n \stackrel{\mathrm{d}}{=} \tilde{A}_n$ as point measures (`identDistrib_ageAliveSet_pointMeasure`) and $|A_n| \stackrel{\mathrm{d}}{=} |\tilde{A}_n|$ as cardinalities (`identDistrib_aliveSet_card_reversedAliveSet_card` in [`Papers/arxiv_2307_09940/Model.lean`](Papers/arxiv_2307_09940/Model.lean)).

### 2. Scaling denominator in Theorem 2 ($a \ln n$ vs. $(1 / a) \ln n$) and missing $\epsilon^2$

- **Source location**: Section 2.1 (`main.tex` lines 122, 127, 133, 134).
- **Note**: After establishing on line 119 that $\mathbb{E}[|A_n|]$ grows asymptotically as $\frac{1}{a} \ln n$, Theorem 2 (line 122) and its proof (lines 127, 133, 134) state that $\frac{|A_n|}{a \ln n} \to 1$ in probability. Since $|A_n| / ((1 / a) \ln n) \to 1$ in probability and $0 < a < 1$, the ratio $|A_n| / (a \ln n)$ converges in probability to $1 / a^2 \ne 1$. In addition, the Chebyshev bound on line 127 omits the $\epsilon^2$ factor in the denominator (and uses $a^2 \ln^2 n$ instead of $(1/a)^2 \ln^2 n$).
- **Counterexample**: [`not_tendstoInMeasure_aliveSet_card_div_mul_log`](Papers/arxiv_2307_09940/Errata.lean#L265) proves that on `CanonicalOmega` with $C \sim \mathrm{Unif}(0, 1/2)$ ($a = 1/2$), $|A_n| / (\frac{1}{2} \ln n)$ does not converge in probability to $1$.
- **Formalization**: [`tendstoInMeasure_aliveSet_card_div_uniform`](Papers/arxiv_2307_09940/PopulationSize.lean#L836) proves the amended Theorem 2, $|A_n| / ((1 / a) \ln n) \to 1$ in probability for all $a \in (0, 1)$, via the Chebyshev bound with $\epsilon^2 ((1/a) \ln n)^2$ in the denominator.

### 3. Binomial trial count in Section 3 ($X_n$ vs. $X_{n-1}$)

- **Source location**: Section 3 (`main.tex` lines 143–145).
- **Note**: For $n \ge 1$ and $X_n = B_{n-1} + Z_n$, line 145 writes that the conditional distribution of $B_{n-1}$ given $(c_1, Z_1), \dots, (c_n, Z_n)$ is $\mathrm{Binomial}(X_n, 1 - c_n)$ rather than $\mathrm{Binomial}(X_{n-1}, 1 - c_n)$. Because $X_n = B_{n-1} + Z_n$ depends on $B_{n-1}$ itself (and at $n = 1$ with $B_0 = 0, Z_1 = 1$, $X_1 = 1$ forces $B_0 = 0$ rather than $\mathrm{Binomial}(1, 1 - c_1)$), using $X_n$ as the binomial trial-count parameter is self-referential and admits no consistent realization.
- **Counterexample**: [`not_self_referential_binomial_succ`](Papers/arxiv_2307_09940/Errata.lean#L365) proves three complementary impossibility statements for $Z \equiv 1$ and $c = 1/2$ on any probability space $(\Omega, P)$: (1) no measurable $B : \Omega \to \mathbb{N}$ can satisfy $B \mid (B + 1) \sim \mathrm{Binomial}(B + 1, 1/2)$, (2) at $n = 1$ deterministic $B_0 \equiv 0$ cannot follow $\mathrm{Binomial}(1, 1/2)$, and (3) no probability measure $Q$ on $\mathbb{N}$ can satisfy $Q\{k\} = \mathrm{Binomial}(k + 1, 1/2)\{k\}$ for all $k$ (since $Q\{0, 1, 2\} = 11/8 > 1$).
- **Formalization**: [`catastropheStepMeasure`](Papers/arxiv_2307_09940/CatastropheChain.lean#L86) defines the transition law from $x = X_{n-1} \in \mathbb{N}_+$ with $\mathrm{Binomial}(X_{n-1}, 1 - c_n)$ survivors plus unit immigration, which forms a probability measure (`isProbabilityMeasure_catastropheStepMeasure`) matching the drift $(1 - c) X_{n-1} + 1$.

### 4. Power-law spatial scaling exponent in Theorem 5 ($\beta = 1 / (1 - \alpha)$ vs. $\beta = 1 + \alpha$)

- **Source location**: Section 4.2 (`main.tex` line 306).
- **Note**: For density $f(x) = (1 - \alpha) x^{-\alpha}$ with $0 < \alpha < 1$, line 306 defines $\beta = 1 / (1 - \alpha)$ in the rescaled window $J_{ik}^{(L)} = (\frac{a_i}{L} + \frac{b_k^i}{L^\beta}, \frac{a_i}{L} + \frac{d_k^i}{L^\beta})$ of line 305. Under that scaling, a surviving point contributes expected mass proportional to $L \cdot f(a_i / L) \cdot L^{-\beta} = L^{1 + \alpha - \beta} \frac{1 - \alpha}{a_i^\alpha} e^{-a_i s}$. Since $\frac{1}{1 - \alpha} - (1 + \alpha) = \frac{\alpha^2}{1 - \alpha} > 0$ for $\alpha \in (0, 1)$, the exponent $\beta = 1 / (1 - \alpha)$ drives every expected rectangle count to $0$ rather than to the stated limiting intensity $\int_{b_k^i}^{d_k^i} \int_{w_j}^{z_j} \frac{1 - \alpha}{a_i^\alpha} e^{-a_i s}\, ds\, dy > 0$.
- **Counterexample**: [`not_tendsto_powerLaw_rect_expected_count_inv_sub_exp`](Papers/arxiv_2307_09940/Errata.lean#L465) proves that for $\alpha = 1/2$ and $\beta = 1 / (1 - \alpha) = 2$ on `CanonicalOmega` with $C \sim \mathrm{Beta}(1/2, 1)$, the expected point count on $[1, 2] \times (0, 1)$ converges to $0$ while the stated intensity integral is strictly positive.
- **Formalization**: [`powerLawRescaledPointMeasure`](Papers/arxiv_2307_09940/PoissonLimitBase.lean#L291) uses the critical exponent $\beta = 1 + \alpha$, under which [`tendsto_powerLaw_rect_expected_count`](Papers/arxiv_2307_09940/PoissonLimitPowerLawRects.lean#L159), [`tendsto_pi_powerLawRescaledPointMeasure_poisson`](Papers/arxiv_2307_09940/PoissonLimitPowerLaw.lean#L1193), and [`tendsto_powerLawRescaledPointMeasure_poisson`](Papers/arxiv_2307_09940/PoissonLimitPowerLaw.lean#L1280) recover the exact stated Poisson intensity $\frac{1 - \alpha}{a_i^\alpha} e^{-a_i s}\, ds\, dy$ and asymptotic independence.

### 5. Sign in the log-Laplace limit of Theorem 5

- **Source location**: Section 4.2 (`main.tex` lines 265 and 287).
- **Note**: On line 258 the proof evaluates $\ln M^{(L)}(\mathbf{t}) \sim -\sum_j \sum_{\ell \in I_j^{(L)}} \mathbb{E}[1 - \exp(-\sum_k t(j,k) F^{(L)}(k, \ell))]$, which carries the required minus sign for a non-negative random variable's Laplace transform $M^{(L)}(\mathbf{t}) \le 1$. Lines 265 and 287 omit that leading minus sign, displaying $\ln M^{(L)}(\mathbf{t}) \sim +\sum_{j,k} (1 - e^{-t(j,k)}) \int_{a_k}^{b_k} \int_{w_j}^{z_j} e^{-sy}\,ds\,dy \ge 0$, which would give a limiting Laplace transform $\ge 1$.
- **Counterexample**: [`tendsto_uniform_laplace_rects_ne_unsigned`](Papers/arxiv_2307_09940/Errata.lean#L646) proves that for $C \sim \mathrm{Unif}(0, 1)$, $R = [1, 2] \times (0, 1)$, and $t = 1$, the intensity $\lambda = \int_0^1 \int_1^2 e^{-sy}\,ds\,dy$ is strictly positive and $M^{(L)}(1) \to \exp(-(1 - e^{-1})\lambda) \ne \exp((1 - e^{-1})\lambda)$.
- **Formalization**: [`tendsto_uniform_laplace_rects`](Papers/arxiv_2307_09940/PoissonLimitUniformRects.lean#L589) and [`tendsto_jointPowerLaw_laplace_rects`](Papers/arxiv_2307_09940/PoissonLimitPowerLawRects.lean#L989) prove the signed limit $\exp(-\sum (1 - e^{-t}) \lambda)$.

## Source & Attribution

- **Title**: *Does genetic diversity help survival?*
- **Author(s)**: Luiz Renato Fontes, Fabio P. Machado, Rinaldo B. Schinazi
- **Copyright**: Copyright © 2023 Luiz Renato Fontes, Fabio P. Machado, Rinaldo B. Schinazi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09940 (`arXiv:2307.09940v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Theorem 1, Theorem 2 (repaired), Section 3 ($Z \equiv 1$ constant-$c$ and random-environment positive recurrence), Lemma 4, Theorem 3, and Theorem 5 (uniform $(0, 1)$ and repaired power-law $\beta = 1 + \alpha$)** are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) across the modules in [`Papers/arxiv_2307_09940/`](Papers/arxiv_2307_09940/).
- **Source citation note**: In Section 3 (`main.tex` lines 147–148), the source prose recalls the external general-$Z$ recurrence criterion $\mathbb{E}[\ln Z] < +\infty$ from Fontes, Machado, and Schinazi (2023) (`\cite{FMS}`) and Neuts (1994) before deducing the two unit-immigration ($Z \equiv 1$) comparison claims on lines 149–152; here, both $Z \equiv 1$ comparison models are proved directly via Foster–Lyapunov drift rather than via that external general-$Z$ theorem, and the general-$Z$ criterion from `[FMS]`/`Neuts` is not formalized.
- **Discrepancy repairs & counterexamples**: Five compiled-source discrepancies (the $A_n$ vs. $\hat{A}_n$ vs. $\tilde{A}_n$ point-measure distribution claim, the Theorem 2 denominator $a \ln n$ vs. $(1/a) \ln n$ and missing $\epsilon^2$, the self-referential binomial trial count $X_n$ vs. $X_{n-1}$, the power-law exponent $\beta = 1 / (1 - \alpha)$ vs. $\beta = 1 + \alpha$, and the omitted minus sign in the log-Laplace limit) are amended in the main modules and refuted on genuine population-model carriers in [`Errata.lean`](Papers/arxiv_2307_09940/Errata.lean); see `## Formalization Notes`.

## Section-to-Module Mapping

| Source section (`main.tex`) | Module | Main results |
|:--- |:--- |:--- |
| Section 1 (`55–60`), Section 2 (`61–69`), Section 4 (`157–170`) | [`Model.lean`](Papers/arxiv_2307_09940/Model.lean) | `shiftedGeometricKernel`, `aliveSet`, `reversedAliveSet`, `ageAliveSet`, `limitPointMeasure`, `limitMarkerSet`, `identDistrib_ageAliveSet_pointMeasure`, `identDistrib_aliveSet_card_reversedAliveSet_card`, `CanonicalOmega`, `canonicalMeasure`, `exists_intendedDomain_population_model` |
| Section 2 (`71–105`), Section 2.1 (`110–135`) | [`PopulationSize.lean`](Papers/arxiv_2307_09940/PopulationSize.lean) | `prob_le_survival_eq`, `lintegral_reversedAliveSet_card`, `tendsto_lintegral_reversedAliveSet_card`, `tendstoInDistribution_aliveSet_card_of_integrable_inv` (Theorem 1.1), `ae_tendsto_reversedAliveSet_card_atTop`, `tendstoInMeasure_aliveSet_card_atTop_of_not_integrable_inv` (Theorem 1.2), `integral_aliveSet_card_uniform`, `variance_aliveSet_card_uniform_le`, `tendstoInMeasure_aliveSet_card_div_uniform` (Amended Theorem 2) |
| Section 3 (`141–152`) | [`CatastropheChain.lean`](Papers/arxiv_2307_09940/CatastropheChain.lean) | `catastropheStepMeasure`, `constCatastropheKernel`, `isIrreducible_constCatastropheKernel`, `isPositiveRecurrent_constCatastropheKernel`, `existsUnique_invariant_constCatastropheKernel`, `randomEnvCatastropheKernel`, `isIrreducible_randomEnvCatastropheKernel`, `isPositiveRecurrent_randomEnvCatastropheKernel`, `existsUnique_invariant_randomEnvCatastropheKernel`, `exists_positiveRecurrent_catastropheChains` |
| Section 4.1 (`175–213`) | [`AccumulationPoint.lean`](Papers/arxiv_2307_09940/AccumulationPoint.lean) | `ae_eventually_lt_of_le_survival` (Lemma 4), `ae_frequently_le_survival`, `ae_tendsto_marker_along_survival`, `ae_accPt_limitMarkerSet_eq_singleton_zero` (Theorem 3), `ae_locallyFinite_limitPointMeasure_slab`, `exists_intendedDomain_accumulationPoint` |
| Section 4.2 (`215–317`, carriers & intensities) | [`PoissonLimitBase.lean`](Papers/arxiv_2307_09940/PoissonLimitBase.lean) | `rescaledPointMeasure`, `uniformRescaledPointMeasure`, `uniformIntensityMeasure`, `powerLawRescaledPointMeasure`, `powerLawIntensityMeasure`, `jointPowerLawRescaledPointMeasure`, `jointPowerLawIntensityMeasure`, `expected_rescaled_rect_eq_integral` |
| Section 4.2 (`215–317`, Laplace bridge) | [`PoissonLimitBridge.lean`](Papers/arxiv_2307_09940/PoissonLimitBridge.lean) | `exists_disjoint_Icc_partition`, `exists_disjoint_Ioo_partition`, `tendsto_rect_laplace_of_expected_count`, `tendsto_laplace_of_simple_rect_approx` |
| Section 4.2 (`224–288`, uniform rectangles) | [`PoissonLimitUniformRects.lean`](Papers/arxiv_2307_09940/PoissonLimitUniformRects.lean) | `tendsto_uniform_rect_expected_count`, `tendsto_uniform_laplace_rects`, `uniformRescaledPointMeasure_strip_lintegral_le`, `uniformRescaledPointMeasure_box_lintegral_le` |
| Section 4.2 (`217–298`, uniform limit) | [`PoissonLimitUniform.lean`](Papers/arxiv_2307_09940/PoissonLimitUniform.lean) | `tendsto_uniformRescaledPointMeasure_poisson` (Theorem 5, Uniform) |
| Section 4.2 (`301–316`, power-law rectangles) | [`PoissonLimitPowerLawRects.lean`](Papers/arxiv_2307_09940/PoissonLimitPowerLawRects.lean) | `betaPDFReal_one_sub_one`, `betaMeasure_one_sub_one_Ioo`, `not_integrable_inv_betaMeasure_one_sub_one`, `tendsto_powerLaw_rect_expected_count`, `tendsto_jointPowerLaw_laplace_rects` |
| Section 4.2 (`217–220`, `301–316`, power-law limit) | [`PoissonLimitPowerLaw.lean`](Papers/arxiv_2307_09940/PoissonLimitPowerLaw.lean) | `tendsto_jointPowerLawRescaledPointMeasure_poisson`, `powerLawSliceLocallyFiniteMeasure`, `isPoissonRandomMeasure_powerLawSliceMeasure`, `iIndepFun_powerLawSliceMeasure`, `tendsto_pi_powerLawRescaledPointMeasure_poisson`, `tendsto_powerLawRescaledPointMeasure_poisson` (Theorem 5, Power-law), `exists_intendedDomain_poissonLimit` |
| Source discrepancies | [`Errata.lean`](Papers/arxiv_2307_09940/Errata.lean) | Counterexamples refuting the five un-repaired source discrepancies on genuine carriers |
| Root umbrella | [`Papers/arxiv_2307_09940/`](Papers/arxiv_2307_09940/) | Re-exports all modules of the formalization |

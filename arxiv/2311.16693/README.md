# Optimal Variable Acceptance Sampling Plan for Exponential Distribution Using Bayesian Estimate under Type I Hybrid Censoring

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Authors:** Ashlyn Maria Mathai, Mahesh Kumar
**Source:** [arXiv:2311.16693v1](https://arxiv.org/abs/2311.16693) (`main.tex`)
**Lean Entrypoint:** [`Papers/arxiv_2311_16693/`](Papers/arxiv_2311_16693/)
**Verification Status:** Lean 4 (`v4.36.0`, `module` system), verified using standard axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external `megatheorem`s.

## Formalization Notes

The notes below record mathematical discrepancies found in the compiled text of Ashlyn Maria Mathai and Mahesh Kumar, *"Optimal variable acceptance sampling plan for exponential distribution using Bayesian estimate under Type I hybrid censoring"* (`main.tex`, `arXiv:2311.16693v1`), together with machine-checked Lean counterexamples on canonical carriers and amended statements.

---

### 1. Double minus sign in the exponential lifetime density (Section 2, Eq. (1), `line 85`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:85`):**
  Prints $f(x, \vartheta) = \frac{1}{\vartheta} \exp\{- \frac{-x}{\vartheta}\}$ for $x \ge 0, \vartheta > 0$.
- **Discrepancy:** With the double minus sign, $-\frac{-x}{\vartheta} = \frac{x}{\vartheta} \to +\infty$ as $x \to \infty$, so $f(x, \vartheta)$ is not integrable on $(0, \infty)$ and does not define a probability density function.
- **Lean counterexample:** `Papers.arxiv_2311_16693.not_integrableOn_literalExpPDF_Ioi` ([`HybridCensoring.lean`](Papers/arxiv_2311_16693/HybridCensoring.lean)) proves that `literalExpPDF θ` is not Lebesgue integrable on `(0, ∞)` for any `θ > 0`.
- **Amended statement:** Using `exponentialPDFReal θ⁻¹` (`θ⁻¹ * Real.exp (-x / θ)` on `0 ≤ x`), `Papers.arxiv_2311_16693.integral_exponentialPDFReal_inv_eq_one` and `Papers.arxiv_2311_16693.integral_id_expMeasure_inv` verify total mass `1` and mean `θ`.

---

### 2. Likelihood and log-likelihood write `γ` and `n - γ` instead of `D` and `n - D` (Section 2, Eq. (3) and unnumbered display, `lines 103–109`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:103–109`):**
  Prints $L(x, \vartheta) = \vartheta^{-\gamma} \exp\!\left\{-\frac{1}{\vartheta}\sum_{i=1}^{\mathcal{D}} x_{i,n} - \frac{n-\gamma}{\vartheta}\mathcal{T}^*\right\}$ and the corresponding log-likelihood with $-\gamma \log\vartheta$ and $n-\gamma$.
- **Discrepancy:** Whenever Data type II occurs ($1 \le \mathcal{D} < \gamma$, $\mathcal{T}^* = \mathcal{T}$), $\gamma$ units have not failed; maximizing the printed expression yields $\frac{1}{\gamma}\bigl(\sum_{i=1}^{\mathcal{D}} x_{i,n} + (n-\gamma)\mathcal{T}\bigr)$ rather than the paper's conditional MLE $\hat{\vartheta}_{MLE}$ in Eq. (4).
- **Lean counterexample:** `Papers.arxiv_2311_16693.exists_literalEq3_maximizer_ne_condMLE` ([`HybridCensoring.lean`](Papers/arxiv_2311_16693/HybridCensoring.lean)) constructs a positive Type-I hybrid sample `(n = 3, γ = 2, T = 2, x = ![1, 3, 4])` in Data type II (`D = 1 < 2`) where `literalEq3Likelihood` attains its unique strict maximum at `3 / 2`, whereas `hybridExpCondMLE` equals `5`.
- **Amended statement:** Replacing $\gamma$ and $n-\gamma$ by $\mathcal{D}$ and $n-\mathcal{D}$ gives `Papers.arxiv_2311_16693.hybridExpLikelihood` and `Papers.arxiv_2311_16693.hybridExpLogLikelihood`, and `Papers.arxiv_2311_16693.hybridExpLikelihood_lt_at_condMLE` proves `hybridExpCondMLE` is the unique strict global maximizer on `(0, ∞)` whenever `1 ≤ D` and `0 < W` (matching Eq. (4)).

---

### 3. Positive exponential sign in the inverted-gamma posterior density (Section 2, Eq. (8), `line 148`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:148`):**
  Prints $h(\vartheta \mid \mathrm{Data}) = \frac{(\mathcal{D}\hat{\vartheta}_{MLE}+a)^{\mathcal{D}+b}}{\Gamma(\mathcal{D}+b)} \vartheta^{-(\mathcal{D}+b+1)} \exp\{(\mathcal{D}\hat{\vartheta}_{MLE}+a)/\vartheta\}$.
- **Discrepancy:** The positive sign in the exponential causes $h(\vartheta \mid \mathrm{Data}) \to +\infty$ as $\vartheta \downarrow 0$ and fails to be integrable on $(0, \infty)$.
- **Lean counterexample:** `Papers.arxiv_2311_16693.not_integrableOn_literalPosteriorPDF_Ioi` ([`BayesianEstimators.lean`](Papers/arxiv_2311_16693/BayesianEstimators.lean)) proves that `literalPosteriorPDF d a b mle` is not integrable on `(0, ∞)` whenever `0 < d + b` and `0 < d * mle + a`.
- **Amended statement:** With the negative exponent `-(d * mle + a) / θ`, `Papers.arxiv_2311_16693.conjugate_inverseGamma_exp_likelihood` and `Papers.arxiv_2311_16693.posterior_withDensity_inverseGamma` prove conjugacy to `TauCeti.Probability.inverseGammaMeasure (d + b) (d * mle + a)`.

---

### 4. degrees of freedom in the posterior chi-squared distribution (Section 2, `line 151`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:151`):**
  States that $(\mathcal{D}\hat{\vartheta}_{MLE}+a)/\vartheta$ is distributed a posteriori as $\chi^2_{2(b+a)}/2$.
- **Discrepancy:** Under $\mathrm{InvGamma}(\mathcal{D}+b, \mathcal{D}\hat{\vartheta}_{MLE}+a)$, the shape parameter is $\mathcal{D}+b$, so the chi-squared degrees of freedom are $2(\mathcal{D}+b)$, independent of the prior scale parameter $a$.
- **Lean counterexample:** `Papers.arxiv_2311_16693.chiSquaredMeasure_ne_printed_line151`, `Papers.arxiv_2311_16693.chiSquaredMeasure_mean_ne_printed_line151`, and the Section 4 concrete witness `Papers.arxiv_2311_16693.chiSquaredMeasure_mean_ne_printed_line151_example` (`a = 1.25, b = 2.5, d = 9`, giving mean `7.5 ≠ 23`) in [`BayesianEstimators.lean`](Papers/arxiv_2311_16693/BayesianEstimators.lean).
- **Amended statement:** `Papers.arxiv_2311_16693.inverseGammaMeasure_chiSquared_bridge` and `Papers.arxiv_2311_16693.inverseGammaMeasure_div_eq_chiSquared_div_two` prove that `2 * r / ϑ ∼ χ²_{2 * (d + b)}` and `r / ϑ ∼ χ²_{2 * (d + b)} / 2` for `ϑ ∼ InvGamma(d + b, r)`.

---

### 5. Non-informative prior limit `a = b = 0` in Eq. (9) (Section 2, `line 155`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:155`):**
  Claims that when $a = b = 0$, the MLE in Eq. (4) agrees with the SEL Bayesian estimator in Eq. (9).
- **Discrepancy:** Substituting $a = b = 0$ into Eq. (9) gives $\widehat{\vartheta}_s = \frac{\mathcal{D}\hat{\vartheta}_{MLE}}{\mathcal{D}-1}$, which differs from $\hat{\vartheta}_{MLE}$ for every $\mathcal{D} > 1$ (and for $\mathcal{D} = 1$, the improper $\mathrm{InvGamma}(1, \hat{\vartheta}_{MLE})$ posterior has infinite mean).
- **Lean counterexamples:** `Papers.arxiv_2311_16693.selHybridEstimate_noninformative_ne_mle` (for `1 < d` and `mle ≠ 0`) and `Papers.arxiv_2311_16693.not_integrable_id_inverseGammaMeasure_one` (for `d = 1`, `mle > 0`) in [`BayesianEstimators.lean`](Papers/arxiv_2311_16693/BayesianEstimators.lean).
- **Amended statement:** `Papers.arxiv_2311_16693.selHybridEstimate_eq_integral_inverseGamma` establishes the exact formula `(d * mle + a) / (d + b - 1)` under the valid posterior mean condition `1 < d + b` and `0 < d * mle + a` (and `2 < d + b` for finite squared-error risk in `selHybridEstimate_optimal_sqErrorLoss`).

---

### 6. Integrability failure of exact Linex posterior expectation for `c < 0` (Section 2, Eq. (13), `lines 164–178`; Section 4, Table 3)

- **Source text (`arXiv:2311.16693v1`, `main.tex:164–178`, and Table 3 `c = -0.5`):**
  Writes the exact Linex Bayes estimator $\widehat{\vartheta}_l = -\frac{1}{c}\ln E(e^{-c\vartheta}\mid\mathrm{Data})$ for general $c \neq 0$, and applies the plan in Table 3 at $c = -0.5$.
- **Discrepancy:** Under the conjugate inverted-gamma posterior $\mathrm{InvGamma}(\mathcal{D}+b, r)$ with $r > 0$, $\vartheta$ has a heavy polynomial right tail ($\propto \vartheta^{-(\mathcal{D}+b+1)}$), so $e^{-c\vartheta}$ grows exponentially as $\vartheta \to \infty$ when $c < 0$ and is not integrable (leaving $E(e^{-c\vartheta}\mid\mathrm{Data}) = +\infty$ as an extended integral).
- **Lean counterexample:** `Papers.arxiv_2311_16693.not_integrable_exp_neg_inverseGamma_of_neg` ([`BayesianEstimators.lean`](Papers/arxiv_2311_16693/BayesianEstimators.lean)) proves `¬ Integrable (fun θ ↦ Real.exp (-c * θ)) (inverseGammaMeasure (d + b) r)` whenever `0 < d + b`, `0 < r`, and `c < 0`.
- **Amended statement:** Exact Bayes optimality (`Papers.arxiv_2311_16693.linexBayesEstimate_optimal`) holds under explicit integrability of `g` and `exp (-c * g)` (satisfied under `InvGamma(d + b, r)` for `c ≥ 0` by `integrable_exp_neg_inverseGamma_of_nonneg`), while Lindley's algebraic approximation (`lindleyLinexEstimate`) remains well-defined whenever `1 + (c / (2 * d)) * (c * mle² - 2 * a + 2 * mle * (b - 1)) > 0`.

---

### 7. Undefined symbols in Childs et al. exact density display (Section 3.1, Eq. (16), `lines 200, 212`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:200, 212`):**
  Line 200 writes $\mathcal{T}_{k,\mathcal{D}}$ in place of $T_{k,\mathcal{D}}$ (defined on line 211), and line 212 writes $A_{k,\mathcal{D}} = (-1)^k \binom{n}{\mathcal{D}}\binom{\mathcal{D}}{k} u^{n-\mathcal{D}+k}$ using an undefined symbol $u$ instead of $v = \exp(-\mathcal{T}/\vartheta)$ from line 211.
- **Discrepancy:** Typographical symbol mismatches in Eq. (16) (cf. Eqs. (17)–(18), which consistently use $T_{k,\mathcal{D}}$ and $v$).
- **Amended statement:** Using `childsShift` ($T_{k,\mathcal{D}}$) and `v = Real.exp (-T / θ)` in `Papers.arxiv_2311_16693.childsCoeff` and `Papers.arxiv_2311_16693.childsMlePDF`, `Papers.arxiv_2311_16693.integral_childsMlePDF_eq_one` and `Papers.arxiv_2311_16693.cond_hasPDF_hybridExpCondMLE` ([`ChildsExactMoments.lean`](Papers/arxiv_2311_16693/ChildsExactMoments.lean), [`ChildsExactLaw.lean`](Papers/arxiv_2311_16693/ChildsExactLaw.lean)) prove from first principles that `childsMlePDF` is the exact conditional PDF of `hybridExpCondMLE`.

---

### 8. Treating the random failure count `D` as a fixed constant in the delta method (Section 3.1, Eqs. (19)–(22), `lines 242–266`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:242–266`, `\label{eq19}`–`\label{eq22}`):**
  Writes $\widehat{\vartheta}_s = U_1(\widehat{\vartheta}_{MLE})$ and $\widehat{\vartheta}_l = U_2(\widehat{\vartheta}_{MLE})$ as univariate functions of $\widehat{\vartheta}_{MLE}$ with a fixed $\mathcal{D}$ inside $U_1$, $U_2$, and their derivatives.
- **Discrepancy:** Under Type-I hybrid censoring, $\mathcal{D}$ is a random variable coupled to the sample (taking values in $\{1, \dots, \gamma\}$ on the observation event) rather than a deterministic constant. Even conditionally on $\mathcal{D} \ge 1$, two positive samples with the same $\widehat{\vartheta}_{MLE}$ can have distinct $\mathcal{D}$ and therefore distinct $\widehat{\vartheta}_s$ and $\widehat{\vartheta}_l$.
- **Lean counterexamples:** `Papers.arxiv_2311_16693.erratum_random_D_sel_not_affine` and `Papers.arxiv_2311_16693.exists_same_condMLE_ne_random_selHybridEstimate` ([`DeltaMethodNormal.lean`](Papers/arxiv_2311_16693/DeltaMethodNormal.lean)) exhibit two positive samples `(n = 4, γ = 3, T = 12)` sharing `hybridExpCondMLE = 15` while having `D = 2` vs `D = 3` and distinct `selHybridEstimate` values.
- **Amended statement:** Conditioning on a fixed count parameter `d : ℝ` (as in `selTransform d a b`, `linexTransform d a b c`, `hybridSelEstimate d a b`, and `hybridLinexEstimate d a b c`), the univariate delta-method approximations (`selApproxLaw`, `linexApproxLaw`) and convergence theorems (`tendstoInDistribution_deltaMethod_of_hasDerivAt`) hold cleanly.

---

### 9. Wording of Sherman expected sample count (Section 3.2, `line 282`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:282`):**
  States that *"expected number of items failed is given by $\frac{1}{1-p_c}$ (see \cite{sherman1965})"*.
- **Discrepancy:** By Sherman's geometric-trials identity (and consistent with lines 280 and 346 of the paper itself), $\frac{1}{1-p_c}$ is the expected number of *samples* inspected until a lot acceptance or rejection decision is reached, rather than the number of failed items.
- **Amended statement:** `Papers.arxiv_2311_16693.tsum_succ_mul_continueProb_pow_eq_expectedSampleCount` ([`AcceptanceSamplingPlan.lean`](Papers/arxiv_2311_16693/AcceptanceSamplingPlan.lean)) proves $\sum_{k=0}^\infty (k + 1) p_c^k (1 - p_c) = (1 - p_c)^{-1}$ as `expectedSampleCount`.

---

### 10. Non-attainment of continuous optimization problems `P₁` and `P₂` over `0 < t₁ < t₂` (Section 3, Eqs. (26)–(28), (32)–(34))

- **Source text (`arXiv:2311.16693v1`, `main.tex:300–326, 364–390`, `\label{eq26}`–`\label{eq28}`, `\label{eq32}`–`\label{eq34}`):**
  Formulates $P_1(n, t_1, t_2)$ and $P_2(n, t_1, t_2)$ as minimizing $\mathrm{ETC} = \frac{C\mu_A}{1 - p_c}$ over $(t_1, t_2) \in \mathbb{R}^2$ subject to $0 < t_1 < t_2$ and long-run risk bounds $P_r(\vartheta_A) \le \alpha$, $P_a(\vartheta_U) \le \beta$.
- **Discrepancy:** Because $p_c = \Phi\!\left(\frac{t_2 - \mu_A}{\sigma_A}\right) - \Phi\!\left(\frac{t_1 - \mu_A}{\sigma_A}\right) > 0$ whenever $t_1 < t_2$, we always have $\mathrm{ETC} > C\mu_A$. Whenever any interior single-sample threshold $t_0 > 0$ strictly satisfies the risk bounds ($p_r(t_0; \vartheta_A) < \alpha$ and $p_a(t_0; \vartheta_U) < \beta$), shrinking $(t_1, t_2) = (t_0, t_0 + \varepsilon)$ with $\varepsilon \downarrow 0$ drives $\mathrm{ETC} \downarrow C\mu_A$ while staying feasible, so no minimum exists on the open set $0 < t_1 < t_2$. (Similarly, under a gap constraint $\delta \le t_2 - t_1$ alone, the open lower bound $0 < t_1$ can also prevent attainment.)
- **Lean counterexamples:** `Papers.arxiv_2311_16693.no_minimizer_of_interior_single_threshold` and `Papers.arxiv_2311_16693.exists_no_minimizer_of_gap_open_zero` ([`AcceptanceSamplingPlan.lean`](Papers/arxiv_2311_16693/AcceptanceSamplingPlan.lean)), together with `Papers.arxiv_2311_16693.no_minimizer_selPlan_of_interior_single_threshold`, `Papers.arxiv_2311_16693.no_minimizer_linexPlan_of_interior_single_threshold`, `Papers.arxiv_2311_16693.exists_nonvacuous_selPlan_witness`, and `Papers.arxiv_2311_16693.exists_nonvacuous_linexPlan_witness` ([`DeltaMethodNormal.lean`](Papers/arxiv_2311_16693/DeltaMethodNormal.lean)).
- **Amended statements:** Minimum attainment holds under the integer-threshold restriction noted in Section 4 (`line 551`: `Papers.arxiv_2311_16693.exists_minimizer_nat_thresholds`, `exists_minimizer_nat_selPlan`, `exists_minimizer_nat_linexPlan`) or under a closed positive gap constraint `δ ≤ t₂ - t₁` with a closed lower bound (`exists_minimizer_of_gap`, `exists_minimizer_of_gap_nonneg`).

---

### 11. Numerical and feasibility discrepancies in Section 4 text and Tables 1–4 (`lines 402–539`)

- **Source text (`arXiv:2311.16693v1`, `main.tex:402–539`):**
  1. **Rows violating $t_1 < t_2$ (`lines 419, 421, 429, 469, 505, 507`):** Six tabulated solver outputs fail the strict threshold ordering constraint $t_1 < t_2$:
     - `Tab:SEL` row 3 (`line 419`): $t_1 = 146.3421 > 146.3394 = t_2$;
     - `Tab:SEL` row 4 (`line 421`): $t_1 = 313.5638 = t_2$;
     - `Tab:SEL` row 8 (`line 429`): $t_1 = 311.1179 = t_2$;
     - `Tab:LL1` row 7 (`line 469`, $c = 0.5$): $t_1 = 367.4918 = t_2$;
     - `Tab:LL2` row 4 (`line 505`, $c = -0.5$): $t_1 = 400.025 > 400.0248 = t_2$;
     - `Tab:LL2` row 5 (`line 507`, $c = -0.5$): $t_1 = 396.9158 = t_2$.
  2. **Duplicated ETC values in `Tab:SEL` rows 10–11 (`lines 433, 435`):** For $\vartheta_A = 3000, \mathcal{T} = 1000$, row 10 ($n=62, \gamma=16$) and row 11 ($n=92, \gamma=10$) print $\mathrm{ETC} = 475.5810$ and $480.9310$, copied from rows 4–5 ($\vartheta_A = 500, \mathcal{T} = 50$). For $d = \gamma$ (in fact for any $d \ge 8$ in row 10 and $d \ge 4$ in row 11), `C * selApproxMean < ETC` strictly exceeds those printed values (`> 476` and `> 481` respectively, with `d = γ` giving `≈ 2813.27` and `≈ 2608.82`).
  3. **Text-vs-table mismatch on `line 402` vs `Tab:comparison` (`line 534`):** For $\vartheta_A = 200, \vartheta_U = 100, \mathcal{T} = 100, \alpha = 0.05, \beta = 0.25$, line 402 states the SEL ETC is `144.1837`, whereas `Tab:comparison` row 1 (`line 534`) prints `123.4077` (which is the $\beta = 0.05$ value from `Tab:SEL` row 1).
- **Lean proofs:** `not_isFeasibleSELPlan_tabSEL_row3`, `not_isFeasibleSELPlan_tabSEL_row4`, `not_isFeasibleSELPlan_tabSEL_row8`, `not_isFeasibleLinexPlan_tabLL1_row7`, `not_isFeasibleLinexPlan_tabLL2_row4`, `not_isFeasibleLinexPlan_tabLL2_row5`, `selExpectedTestingCost_tabSEL_row10_gt`, and `selExpectedTestingCost_tabSEL_row11_gt` in [`CaseStudy.lean`](Papers/arxiv_2311_16693/CaseStudy.lean).

## Source & Attribution

- **Title:** Optimal variable acceptance sampling plan for exponential distribution using Bayesian estimate under Type I hybrid censoring
- **Authors / Creators:** Ashlyn Maria Mathai, Mahesh Kumar (National Institute of Technology Calicut)
- **Source Link & Version:** `https://arxiv.org/abs/2311.16693` (`arXiv:2311.16693v1`, submitted 2023-11-28)
- **Copyright Notice:** Copyright © 2023 Ashlyn Maria Mathai, Mahesh Kumar (retained under the Creative Commons license below).
- **Source License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`, canonical URL: `https://creativecommons.org/licenses/by/4.0/`, legalcode: `https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Disclaimer of Warranties:** Provided without warranties of any kind (see Section 5 of CC BY 4.0).
- **Modification / Adaptation Notice:** This Lean 4 formalization (`Papers/arxiv_2311_16693/` and all modules under `Papers/arxiv_2311_16693/`), together with `README.md`, is an AI-generated adapted work formalizing and proving the mathematics of `arXiv:2311.16693v1`, including explicit statement repairs where recorded in `## Formalization Notes`.
- **Non-Endorsement:** Neither the original authors nor their institutions sponsor or grant endorsement to this formalization.

## Mathematical Scope

This formalization covers all formal definitions, likelihoods, Bayes estimators, exact conditional sampling distributions, delta-method normal approximations, acceptance sampling optimization formulations ($P_1$ and $P_2$), and real-data case study evaluations in `main.tex` (up to `\end{document}`):

- **Formalized results (proved under standard Lean axioms):**
  - **Exponential lifetime & Type-I hybrid censoring scheme (Sections 1–2, Eqs. (1)–(4)):** Mean-parameterized exponential density on `Mathlib`'s `exponentialPDFReal θ⁻¹`, Type-I hybrid termination time `T* = min T X_{(γ-1)}`, failure count `D = min γ #{i | x i ≤ T}`, total time on test `W = ∑ i, min (x i) T*`, order-statistic decomposition, permutation invariance, repaired likelihood/log-likelihood, and proof that the conditional MLE uniquely strictly maximizes the likelihood when `D ≥ 1` and `W > 0` while likelihood is strictly increasing when `D = 0`.
  - **Bayesian inference under SEL and Linex loss (Section 2, Eqs. (5)–(14), `line 163`):** Squared-error loss optimality of the posterior mean, Linex directional asymmetry for `c > 0` and `c < 0` plus strict Jensen comparison with SEL and quadratic small-`c` convergence `linexLoss c η ηHat / c² → (1/2) * sqErrorLoss η ηHat`, exact Linex Bayes optimality, inverted-gamma conjugacy with the Type-I hybrid exponential likelihood, the repaired chi-squared posterior bridge (`2 * r / ϑ ∼ χ²_{2(d+b)}`), non-integrability of `exp (-c * θ)` under inverted-gamma posteriors when `c < 0`, and full derivative-level derivation of Lindley's approximation (`lindleyLinexEstimate`).
  - **Childs et al. (2003) exact conditional MLE law (Section 3.1, Eqs. (16)–(18)):** Unabridged first-principles proof from the i.i.d. exponential product measure using characteristic functions, Fubini's theorem, order-statistic chambers, and combinatorial binomial identities. Establishes nonnegativity everywhere on `ℝ`, unit normalization, `HasPDF`, exact equality with `childsMlePDF`, exact conditional first and second moments, and strict positivity of the variance.
  - **Repetitive group ASP & delta-method plans (Section 3, Eqs. (15), (19)–(34); Section 4):** Exact derivatives of `U₁` and `U₂`, Gaussian pushforwards and first-order delta-method convergence in probability and distribution, Sherman geometric series identities for long-run acceptance/rejection probabilities (`P_a`, `P_r`) and expected sample count `(1 - p_c)⁻¹`, equivalence between raw/standardized normal plan constraints, continuous non-attainment of `P₁` and `P₂` under interior single thresholds, attainment under integer thresholds (`k₁, k₂ : ℕ`) and closed gap constraints (`δ ≤ t₂ - t₁`, `t₀ ≤ t₁` or `0 ≤ t₁`), and concrete non-vacuity witnesses inhabiting all plan assumptions jointly.
  - **Case study & numerical table checks (Section 4, `lines 402–558`):** Exact computation of the 36-appliance case study outcomes (`D`, `T*`, `W`, `ϑ̂_MLE`, `ϑ̂_s = 36091/14 ≈ 2577.9286`, `ϑ̂_l = 31968/11 - 2 * log (1024072955 / 10648) ∈ (2883.2339, 2883.2340)`), infeasibility proofs for the six table rows violating `t₁ < t₂`, and Markov lower bounds proving `Tab:SEL` rows 10–11 printed `ETC` values are strictly smaller than the true plan `ETC`.

- **Explicit boundary on external numerical computations:**
  - The MATLAB genetic-algorithm (GA) heuristic solver runs generating the numerical entries in Tables 1–4 (`Tab:SEL`, `Tab:LL1`, `Tab:LL2`, `Tab:comparison`) and the external Type-I MLE comparison benchmark values attributed to Kumar and Ramyamol (2016) are external numerical outputs rather than formal derivations; where individual table entries violate plan feasibility or the model `ETC` lower bound, exact algebraic counterexamples are formalized in `CaseStudy.lean` and documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section / Content | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Root module export | [`Papers/arxiv_2311_16693/`](Papers/arxiv_2311_16693/) | Re-exports all 7 submodules |
| Sec. 1–2: Exponential lifetime, Type-I HCS, likelihood & MLE (Eqs. (1)–(4)) | [`HybridCensoring.lean`](Papers/arxiv_2311_16693/HybridCensoring.lean) | `exponentialPDFReal_inv_eq`, `hybridTerminationTime`, `hybridFailureCount`, `hybridTotalTimeOnTest`, `hybridExpLikelihood`, `hybridExpCondMLE_eq_cases`, `hybridExpLikelihood_lt_at_condMLE` |
| Sec. 2: SEL & Linex Bayes estimators, $\chi^2$ bridge, Lindley approx. (Eqs. (5)–(14)) | [`BayesianEstimators.lean`](Papers/arxiv_2311_16693/BayesianEstimators.lean) | `sqErrorLoss`, `selBayesEstimate_le_sqErrorLoss`, `conjugate_inverseGamma_exp_likelihood`, `inverseGammaMeasure_chiSquared_bridge`, `selHybridEstimate`, `linexLoss`, `linexBayesEstimate_optimal`, `lindley_exp_neg_approx_formula` |
| Sec. 3.1: Childs et al. exact PDF, normalization, moments (Eqs. (16)–(18)) | [`ChildsExactMoments.lean`](Papers/arxiv_2311_16693/ChildsExactMoments.lean) | `childsGammaKernel`, `childsShift`, `childsCoeff`, `childsTerm3Coeff`, `childsMlePDF`, `childsMleMean`, `childsMleSecondMoment`, `childsMleVar`, `integral_childsMlePDF_eq_one` |
| Sec. 3.1: First-principles proof of exact MLE conditional law & variance (Eqs. (16)–(18)) | [`ChildsExactLaw.lean`](Papers/arxiv_2311_16693/ChildsExactLaw.lean) | `hybridObsEvent`, `measure_hybridObsEvent_eq`, `charFun_map_restrict_hybridObsEvent`, `cond_hasPDF_hybridExpCondMLE`, `cond_integral_hybridExpCondMLE_eq_childsMleMean`, `childsMleVar_pos` |
| Sec. 3 & 4: Repetitive group ASP, Sherman series, continuous non-attainment & integer/gap attainment (Eqs. (15), (23)–(34)) | [`AcceptanceSamplingPlan.lean`](Papers/arxiv_2311_16693/AcceptanceSamplingPlan.lean) | `samplingAcceptProb`, `samplingRejectProb`, `samplingContinueProb`, `longRunAcceptProb`, `longRunRejectProb`, `expectedTestingCost`, `IsFeasibleThresholds`, `no_minimizer_of_interior_single_threshold`, `exists_minimizer_nat_thresholds`, `exists_minimizer_of_gap` |
| Sec. 3: Delta-method normal approximations & $P_1, P_2$ plans (Eqs. (19)–(34)) | [`DeltaMethodNormal.lean`](Papers/arxiv_2311_16693/DeltaMethodNormal.lean) | `selTransform`, `linexTransform`, `selApproxMean`/`Var`/`Law`, `linexApproxMean`/`Var`/`Law`, `tendstoInDistribution_deltaMethod_of_hasDerivAt`, `IsFeasibleSELPlan`, `IsFeasibleLinexPlan`, `exists_nonvacuous_selPlan_witness`, `exists_nonvacuous_linexPlan_witness` |
| Sec. 2 (`line 163`), Sec. 4 Case Study & Tables 1–4 checks (`lines 402–558`) | [`CaseStudy.lean`](Papers/arxiv_2311_16693/CaseStudy.lean) | `linexBayesEstimate_lt_selBayesEstimate_of_pos`, `tendsto_linexLoss_div_sq`, `caseStudyLifetimes`, `caseStudy_sel_estimate`, `caseStudy_linex_estimate_bounds`, `not_isFeasibleSELPlan_tabSEL_row3`, `selExpectedTestingCost_tabSEL_row10_gt` |

# Non-Asymptotic Statistical Test of the Diffusion Coefficient of Stochastic Differential Equations (`arXiv:2307.10888v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2307.10888v2` inside `namespace Papers.arxiv_2307_10888`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing `arXiv:2307.10888v2` (`main_arxiv.tex`) in `namespace Papers.arxiv_2307_10888`. Each item below cites the exact compiled `.tex` location in `arXiv:2307.10888v2` and pairs the formalized positive statement (where applicable) with a compiling counterexample under the paper's standing assumptions.

---

### 1. Marcum Q-Function Series Domain (`lemma:properties_xi`, `eq:markum_q_function`, `main_arxiv.tex` L210–219, `arXiv:2307.10888v2`)

- **Source statement**: Lemma `lemma:properties_xi` (item 3, `L210–219`, `eq:markum_q_function`) states that for all $t > 0$, $\mathbb{P}_{\sigma^2}(S \le t) = 1 - Q_{n/2}(\sqrt{\lambda(\sigma)}, \sqrt{nt / \sigma^2})$, where
  $$Q_m(u, v) = \exp\left(-\frac{u^2 + v^2}{2}\right) \sum_{k = 1 - m}^{\infty} \left(\frac{u}{v}\right)^k I_k(uv).$$
- **Note**:
  1. For odd sample size $n = 2r_0 + 1$ (e.g. $n = 1$, $m = 1/2$, $u = v = 1/4 > 0$), the literal half-integer Bessel series $\exp(-(u^2 + v^2)/2) \sum_{r=0}^{\infty} (u/v)^{r + 1 - 1/2} I_{r + 1 - 1/2}(uv)$ does not equal the noncentral chi-squared upper tail $1 - F_{\chi^2_1(u^2)}(v^2)$; the Bessel series representation requires even degrees of freedom $n = 2m$.
  2. At zero noncentrality ($u = 0$, e.g. zero drift $b = 0$) with even $n = 2m \ge 4$ and $v > 0$, each negative-order summand $k = -d < 0$ is an indeterminate product $(u/v)^{-d} I_{-d}(uv)$ whose $u \to 0^+$ limit is $(v^2/2)^d / d! > 0$, so direct evaluation at $u = 0$ (where $I_{-d}(0) = 0$) omits the $1 \le d \le m - 1$ Poisson–Gamma terms and requires $u > 0$ (or taking a $u \to 0^+$ limit).
- **Lean declarations**:
  - **Amended theorems (`n = 2m`, `m ≥ 1`, `u > 0`, `v > 0`)**: `Papers.arxiv_2307_10888.one_sub_cdf_noncentralChiSquaredMeasure_even_eq_marcumQ` and `Papers.arxiv_2307_10888.measureReal_statNoncentered1D_le_marcumQ` (`OneDimNoncentered.lean`).
  - **Counterexamples**: `Papers.arxiv_2307_10888.marcumQ_series_ne_at_zero_noncentrality` ($n = 4, m = 2, u = 0, v = 1$) and `Papers.arxiv_2307_10888.marcumQ_series_ne_odd_degree` ($n = 1, m = 1/2, u = 1/4, v = 1/4$) (`OneDimNoncentered.lean`).

---

### 2. Moore–Penrose Condition vs. Isometric Factorization (`lemma:S_hat_dist`, `main_arxiv.tex` L411–428, `arXiv:2307.10888v2`)

- **Source statement**: Lemma `lemma:S_hat_dist` (`L420–425`) assumes $C$ is a matrix satisfying $(C^t C)^+ = I - H$, where $H = Z(Z^t Z)^{-1} Z^t \in \mathbb{R}^{n \times n}$, and concludes $\frac{1}{\sigma^2}\|C^t \hat{\xi}\|^2 \sim \chi^2_{n-1}(0)$. Line `428` adds that SVD produces unitary matrices $U, V$ and diagonal $D$ with $n - 1$ non-zero values such that $I - H = U D V^t$, taking $C = U D^{-1/2}$.
- **Note**:
  1. If $C \in \mathbb{R}^{n \times (n-1)}$ is formed from the $n - 1$ non-zero singular columns, $C^T C$ (and $(C^T C)^+$) has dimension $(n - 1) \times (n - 1)$, whereas $I - H$ has dimension $n \times n$.
  2. Even among square matrices $C \in \mathbb{R}^{n \times n}$ ($n = 2, \Delta = 1, \sigma = 1, f = \mathbf{1}_{[0, 1]}$, so $Z = (1, 0)^T \ne 0$), the matrix $C = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}$ satisfies $(C^T C)^+ = I - H$ (`LinearMap.IsMoorePenroseInverse`), yet $C^T \hat{\xi} = 0$ identically so $\|C^T \hat{\xi}\|^2 / \sigma^2$ has law $\delta_0 \ne \chi^2_1(0)$. For $n \ge 2$ and $Z \ne 0$, the intended isometric factorization is $C \in \mathbb{R}^{n \times (n-1)}$ with $C^T C = I_{n-1}$ and $C C^T = I_n - H$.
- **Lean declarations**:
  - **Amended theorems**: `Papers.arxiv_2307_10888.exists_orthonormal_factor_one_sub_estProjMatrix1D`, `Papers.arxiv_2307_10888.hasLaw_statEst1D`, `Papers.arxiv_2307_10888.prop_centeredstat_driftunknown_typeI`, and `Papers.arxiv_2307_10888.prop_centeredstat_driftunknown_typeII` (`OneDimUnknownDrift.lean`).
  - **Counterexample**: `Papers.arxiv_2307_10888.moorePenrose_literal_condition_counterexample` ($n = 2, \Delta = 1, \sigma = 1, f = \mathbf{1}_{[0, 1]}, C = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}$) (`OneDimUnknownDrift.lean`).

---

### 3. Squared Determinant Formula and Non-Negative Support (`prop:law_of_determinant`, `main_arxiv.tex` L591, L619–625, L794, L988–1011, `arXiv:2307.10888v2`)

- **Source statement**: Line `591` defines $\dot{s}_i = \dot{\xi}_{i11}^2 \dot{\xi}_{i22}^2 - \dot{\xi}_{i12}^2 \dot{\xi}_{i21}^2$ (and `L794` writes $\tilde{s}_i = \tilde{\xi}_{i1,1}^2 \tilde{\xi}_{i2,2}^2 - \tilde{\xi}_{i1,2}^2 \tilde{\xi}_{i2,1}^2$), while Proposition `prop:law_of_determinant` (`L619–625`) states that for $x \in \mathbb{R}$, $\mathbb{P}(\dot{s}_i \le x) = 1 - \exp(-\sqrt{x / \det(\Sigma \Sigma^T)})$ with $\mathbb{E}[\dot{s}_i] = 2\sigma_1^2\sigma_2^2$ and $\mathrm{Var}(\dot{s}_i) = 20\sigma_1^4\sigma_2^4$.
- **Note**:
  1. The literal difference of squared products $\dot{\xi}_{i11}^2 \dot{\xi}_{i22}^2 - \dot{\xi}_{i12}^2 \dot{\xi}_{i21}^2$ is symmetric about $0$, so $\mathbb{E}[\dot{s}_i] = 0$ and $\mathbb{P}(\dot{s}_i \le 0) = 1/2$. As shown by the Appendix proof of Proposition `prop:law_of_determinant` (`L988–1011`, invoking Girko 1990 Theorem 4.1.1 for $\dot{s}_i \sim \sigma_1^2 \sigma_2^2 \chi^2_{i,1} \chi^2_{i,2}$), the intended statistic is the squared $2 \times 2$ determinant $\dot{s}_i = (\dot{\xi}_{i11}\dot{\xi}_{i22} - \dot{\xi}_{i12}\dot{\xi}_{i21})^2$.
  2. Since $\dot{s}_i \ge 0$, the CDF formula $1 - \exp(-\sqrt{x / \det(\Sigma\Sigma^T)})$ holds for $x \ge 0$, while $\mathbb{P}(\dot{s}_i \le x) = 0$ for $x < 0$.
- **Lean declarations**:
  - **Amended theorems (`pairDetSq2D`)**: `Papers.arxiv_2307_10888.measureReal_pairDetSq2D_le` ($x \ge 0$), `Papers.arxiv_2307_10888.measureReal_pairDetSq2D_le_of_neg` ($x < 0$), `Papers.arxiv_2307_10888.integral_pairDetSq2D`, `Papers.arxiv_2307_10888.variance_pairDetSq2D`, and `Papers.arxiv_2307_10888.pdf_pairDetSq2D` (`TwoDimKnownDrift.lean`).
  - **Counterexamples (`literalPairDiffSq2D`)**: `Papers.arxiv_2307_10888.integral_and_prob_nonpos_literalPairDiffSq2D` and `Papers.arxiv_2307_10888.exists_literalPairDiffSq2D_counterexample` (`TwoDimKnownDrift.lean`).

---

### 4. Tail-Deviation Sign Guards and Conservative Level in 2D Known-Drift Test (`thm:sub_gaussian`, `thm:chebyshev_bound`, `thm:2d_test`, `main_arxiv.tex` L630–686, `arXiv:2307.10888v2`)

- **Source statement**: Theorem `thm:sub_gaussian` / `thm:chebyshev_bound` (`L630–644`) states for all $t \in \mathbb{R}$ that $\mathbb{P}(\dot{S} - \mathbb{E}[\dot{S}] \le -t) \le \exp(-nt^2 / (96\sigma_1^4\sigma_2^4))$ (`eq:sub_gaussian`, `L636`) and $\mathbb{P}(\dot{S} - \mathbb{E}[\dot{S}] \ge t) \le \frac{1}{n/2}\frac{20\sigma_1^4\sigma_2^4}{t^2}$ (`eq:chebyshev_bound`, `L641`), and Theorem `thm:2d_test` (`L660`) states that $\dot{\Upsilon}$ *"is a test of Type I error $\alpha$ and therefore it is of level $\alpha$"*.
- **Note**:
  1. Both tail bounds require non-negative / positive deviation ($t \ge 0$ in `eq:sub_gaussian` and $t > 0$ in `eq:chebyshev_bound`, with even $n \ge 2$): for $t = -100 < 0$ in `eq:sub_gaussian` and $t = -10 < 0$ in `eq:chebyshev_bound` ($n = 2, \Delta = 1, \sigma_1 = \sigma_2 = 1$), the LHS probability strictly exceeds the RHS bound.
  2. Because `thm:2d_test` derives $\dot{z}_\alpha$ via the Chebyshev upper bound (`L674–686`), the test has conservative level $\alpha$ ($\mathbb{P}_{H_0}(\dot{S} \ge \dot{z}_\alpha) \le \alpha$) rather than exact Type I error equal to $\alpha$.
- **Lean declarations**:
  - **Amended theorems**: `Papers.arxiv_2307_10888.measureReal_statCentered2D_sub_mean_le_neg` ($t \ge 0$), `Papers.arxiv_2307_10888.measureReal_statCentered2D_sub_mean_ge_le` ($t > 0$), and `Papers.arxiv_2307_10888.measureReal_testCentered2DReject_le_alpha` ($\le \alpha$) (`TwoDimKnownDrift.lean`).
  - **Counterexamples**: `Papers.arxiv_2307_10888.exists_sub_gaussian_neg_t_counterexample` ($t = -100 < 0$), `Papers.arxiv_2307_10888.exists_chebyshev_bound_nonpos_t_counterexample` ($t = -10 < 0$) (`TwoDimKnownDrift.lean`), and `Papers.arxiv_2307_10888.exists_testCentered2DReject_typeI_lt_alpha` ($n = 2, \Delta = 1, \sigma_1 = \sigma_2 = 1, \alpha = 1/2$, sinusoidal drift, giving rejection probability $\le e^{-2} < 1/2$) (`Witnesses.lean`).

---

### 5. Out-of-Sample Moment Inflation and Finite-Sample Type I Error in 2D Unknown-Drift Test (`sec:2d_unknown_drift`, `thm:2d_test_unknown drift`, `main_arxiv.tex` L788–824, `arXiv:2307.10888v2`)

- **Source statement**: In Section 3.3, $\hat{\theta}_l$ is estimated on the first $n_e$ increments and substituted into the second subsample ($n_t = n - n_e$). Line `789` shows $\tilde{\xi}_{ij,l} \sim \mathcal{N}(0, \sigma_l^2(1 + h_{ij,l}))$, whereas lines `795–798` write, conditionally on $\hat{\theta}$, $\mathbb{E}[\tilde{s}_i] = 2\sigma_1^2\sigma_2^2(1 - h_{ii,1})(1 - h_{ii,2}) \le 2\sigma_1^2\sigma_2^2$ and $\mathrm{Var}[\tilde{s}_i] = 20\sigma_1^4\sigma_2^4(1 - h_{ii,1})^2(1 - h_{ii,2})^2$. Theorem `thm:2d_test_unknown drift` (`L807–824`) rejects when $\tilde{S} \ge \tilde{z}_\alpha = 2\det(\Sigma_0\Sigma_0^T)(\sqrt{10 / (n_t \alpha)} + 1)$ (`L812–814`), claiming Type I level $\alpha$ (`L815`) and Type II error $\le \beta$ under $n_t > 48(-\log\beta)$ and `eq:cond_2d_power_driftunknown` (`L816–823`).
- **Note**:
  1. Because the second subsample is independent of $\hat{\theta}$, out-of-sample leverage inflates rather than shrinks the moments: unconditionally $\mathbb{E}[\tilde{s}_r] = 2\sigma_1^2\sigma_2^2 + \sigma_1^2\sigma_2^2(h_{r0,0} + h_{r1,0} + h_{r0,1} + h_{r1,1} + h_{r0,0}h_{r1,1} + h_{r1,0}h_{r0,1}) > 2\sigma_1^2\sigma_2^2$ whenever any leverage is positive.
  2. Consequently, at $n_e = 3$, $n = 1000$ ($n_t = 997$), $\Delta = 1$, constant basis $f = (1, 1)$ (so $h_{rj,l} = 1/3 \le C/n_e \le 1$ with $C = 1$), $\sigma_1 = \sigma_2 = 1$, and $\alpha = 1/20$, $\mathbb{E}[\tilde{S}] = 32/9 \approx 3.556$ while $\tilde{z}_\alpha = 2(\sqrt{10 / (997 \cdot 0.05)} + 1) < 2.9$, so the Type I error under $H_0$ strictly exceeds $\alpha = 1/20$.
  3. Conversely, the same variance inflation stochastically dominates the centered known-drift statistic in the lower tail, so the **Type II error bound** (`L816–823`) holds under the pair-count parity $2 \le n - n_e - 1$ and $\mathrm{Even}(n - n_e - 1)$ implicit in `(eq:Stilde2D)` (`L803`).
- **Lean declarations**:
  - **Exact law, moment inflation & Type I counterexample**: `Papers.arxiv_2307_10888.hasLaw_estCenteredIncr2D`, `Papers.arxiv_2307_10888.integral_estPairDetSq2D_ge`, `Papers.arxiv_2307_10888.integral_estPairDetSq2D_gt`, and `Papers.arxiv_2307_10888.exists_testEst2DReject_typeI_gt_alpha` (`TwoDimUnknownDrift.lean`).
  - **Type II error theorem & witness**: `Papers.arxiv_2307_10888.measureReal_statEst2D_sub_mean_le_neg`, `Papers.arxiv_2307_10888.measureReal_not_testEst2DReject_le_beta` (`TwoDimUnknownDriftPower.lean`), and `Papers.arxiv_2307_10888.witness_2d_unknown_drift_typeII` (`Witnesses.lean`).

---

### 6. Small-$\alpha$ Regime in Appendix Quantile Lower Bounds (`quant_bound`, `main_arxiv.tex` L1105–1128, `arXiv:2307.10888v2`)

- **Source statement**: Appendix `quant_bound` (`L1105–1108`) states that for $\alpha \le 1/\sqrt{2\pi} \simeq 0.39$,
  $$q_{\mathcal{N}, 1-\alpha} \ge \sqrt{\log(1/\alpha)} \quad \text{and} \quad q_{\chi^2_n(\lambda), 1-\alpha} \ge n - 1 + 2\sqrt{\log(1/\alpha)}\,\lambda^{1/2} + \lambda + \log(1/\alpha).$$
- **Note**: In the proof (`L1119–1123`), substituting $\log(1/t)^2 / 4 \ge 2\log(1/t) - 2\log\log(1/t)$ into the denominator of Gordon's lower bound $\frac{t\log(1/t)}{2\sqrt{2\pi}\sqrt{2\log(1/t) - 2\log\log(1/t)}}$ reverses the inequality direction, and both bounds fail near the upper end of $(0, 1/\sqrt{2\pi}]$:
  - At $\alpha = 1/4 \le 1/\sqrt{2\pi}$, $q_{\mathcal{N}, 3/4} \le 1 < \sqrt{\log 4}$.
  - At $n = 2, \lambda = 0, \alpha = 3/8 \le 1/\sqrt{2\pi}$, $q_{\chi^2_2(0), 5/8} = 2\log(8/3) < 1 + \log(8/3)$.
  - At $n = 1, \lambda = 4, \alpha = 1/4 \le 1/\sqrt{2\pi}$, $q_{\chi^2_1(4), 3/4} < 4\sqrt{\log 4} + 4 + \log 4$.
  For sufficiently small tail probabilities ($0 < \alpha \le e^{-4}$ for standard normal and $n = 1$, and $0 < \alpha \le e^{-8}$ for all integers $n \ge 1$), both quantile lower bounds hold unconditionally.
- **Lean declarations**:
  - **Amended small-$\alpha$ theorems**: `Papers.arxiv_2307_10888.sqrt_log_one_div_le_gaussianReal_quantile_one_sub` ($0 < \alpha \le e^{-4}$), `Papers.arxiv_2307_10888.le_noncentralChiSquared_quantile_one_one_sub` ($n = 1$, $0 < \alpha \le e^{-4}$), and `Papers.arxiv_2307_10888.le_noncentralChiSquared_quantile_one_sub` ($n \ge 1$, $0 < \alpha \le e^{-8}$) (`QuantileBounds.lean`).
  - **Counterexamples on $\alpha \le 1/\sqrt{2\pi}$**: `Papers.arxiv_2307_10888.not_sqrt_log_one_div_le_gaussianReal_quantile_one_sub_quarter` ($\alpha = 1/4$), `Papers.arxiv_2307_10888.noncentralChiSquared_quantile_two_zero_counterexample` ($n = 2, \lambda = 0, \alpha = 3/8$), and `Papers.arxiv_2307_10888.noncentralChiSquared_quantile_one_four_counterexample` ($n = 1, \lambda = 4, \alpha = 1/4$) (`QuantileBounds.lean`).

## Source & Attribution

- **Title**: *Non-asymptotic statistical test of the diffusion coefficient of stochastic differential equations* (compiled manuscript title: *Non-asymptotic statistical test for the diffusion coefficient in 2-dimensional stochastic diffusions*)
- **Author(s)**: Anna Melnykova, Patricia Reynaud-Bouret, Adeline Samson
- **Copyright**: Copyright © 2023 Anna Melnykova, Patricia Reynaud-Bouret, Adeline Samson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.10888 (`arXiv:2307.10888v2`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2307.10888v2` (`main_arxiv.tex`).
- **Coverage**: All mathematical definitions, lemmas, propositions, theorems, separation-rate bounds, and appendix quantile inequalities across Sections 1–4 and Appendix `quant_bound` are formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` probability and stochastic-process carriers (`ProbabilityTheory.IsPreBrownianReal`, `ProbabilityTheory.IsStandardBrownianVec`, `ProbabilityTheory.pathwiseFlow`, `ProbabilityTheory.gaussianReal`, `TauCeti.Probability.chiSquaredMeasure`, `TauCeti.Probability.noncentralChiSquaredMeasure`, `ProbabilityTheory.expMeasure`, and `MeasureTheory.Measure.quantile`). Section 5 of the manuscript consists of numerical Monte Carlo simulation plots and tables and contains no additional mathematical theorems.
- **Statement discrepancies**: Where a compiled statement in `arXiv:2307.10888v2` omits a domain hypothesis or differs from its proof (such as the Section 3.3 out-of-sample expectation sign and finite-sample Type I bound, or the Appendix `quant_bound` lower tail regime), both the repaired positive result and an explicit counterexample to the literal unguarded statement under the paper's standing assumptions are proved; see `## Formalization Notes`.

## Module Structure

| Module | Contents & Source Correspondence (`main_arxiv.tex`) |
|:--- |:--- |
| `Papers/arxiv_2307_10888/` | Root umbrella exporting all submodules in `namespace Papers.arxiv_2307_10888`. |
| `Papers/arxiv-2307.10888/Defs.lean` | Uniform observation grids (`uniformGrid`), 1D time-drift and state-drift SDE models (`IsTimeDriftSDE1D`, `IsStateDriftSDE1D`, `ApproxDriftErrorBound`), 2D SDE model (`IsTimeDriftSDE2D`), quadratic/determinant test statistics, OLS drift estimators, critical thresholds, and rejection rules (Sections 1–3). |
| `Papers/arxiv-2307.10888/OneDimNoncentered.lean` | Section 2.1: normalized-increment Gaussian law and independence (`hasLaw_normIncr1D`, `iIndepFun_normIncr1D`), noncentral chi-squared law (`hasLaw_statNoncentered1D`), even-`n` Marcum Q-function series (`one_sub_cdf_noncentralChiSquaredMeasure_even_eq_marcumQ`, `measureReal_statNoncentered1D_le_marcumQ`), `u = 0` and odd-`n` counterexamples, and exact Type I / Type II separability (`prop_separability_typeI`, `prop_separability_typeII`). |
| `Papers/arxiv-2307.10888/OneDimCentered.lean` | Sections 2.2.1–2.2.2: exact Type I and Type II characterizations for known time-dependent drift (`prop_centeredstat_driftknown_typeI`, `prop_centeredstat_driftknown_typeII`), and non-asymptotic Type I / Type II bounds for autonomous state-dependent drift `dX_t = b(X_t) dt + σ dW_t` under approximation bound `(A1)` (`statApprox1D_ae_bounds`, `prop_process_dependent_drift_typeI`, `prop_process_dependent_drift_typeII`). |
| `Papers/arxiv-2307.10888/OneDimUnknownDrift.lean` | Section 2.3: OLS drift estimator minimization and Gaussian law (`mseObjective1D_eq_min_iff`, `hasLaw_mseDriftEst1D`), orthogonal projection `I - H` and orthonormal factorization `Cᵀ C = I_{n-1}`, `C Cᵀ = I_n - H` (`exists_orthonormal_factor_one_sub_estProjMatrix1D`), scaled `χ²_{n-1}` law (`hasLaw_statEst1D`), and exact Type I / Type II characterizations (`prop_centeredstat_driftunknown_typeI`, `prop_centeredstat_driftunknown_typeII`). |
| `Papers/arxiv-2307.10888/TwoDimKnownDrift.lean` | Sections 3.1–3.2: standard normal product CDF (`prop_u_exp`), exact exponential/square-root-exponential law, moments, variance, and density of `pairDetSq2D` (`hasLaw_sqrt_pairDetSq2D`, `measureReal_pairDetSq2D_le`, `integral_pairDetSq2D`, `variance_pairDetSq2D`, `pdf_pairDetSq2D`), sub-Gaussian lower tail and Chebyshev upper tail inequalities (`measureReal_statCentered2D_sub_mean_le_neg`, `measureReal_statCentered2D_sub_mean_ge_le`), and 2D test Type I / Type II error bounds (`measureReal_testCentered2DReject_le_alpha`, `measureReal_not_testCentered2DReject_le_beta`). |
| `Papers/arxiv-2307.10888/TwoDimUnknownDrift.lean` | Section 3.3: split-sample 2D OLS drift estimator law (`hasLaw_mseDriftEst2D`), exact `𝒩(0, σ_l² (1 + h_{ij,l}))` law of out-of-sample centered increments (`hasLaw_estCenteredIncr2D`), strict determinant expectation inflation `𝔼[s̃_i] > 2 σ₁² σ₂²` (`integral_estPairDetSq2D_gt`), and finite-sample Type I counterexample (`exists_testEst2DReject_typeI_gt_alpha`). |
| `Papers/arxiv-2307.10888/TwoDimUnknownDriftPower.lean` | Section 3.3: lower sub-Gaussian tail inequality (`measureReal_statEst2D_sub_mean_le_neg`) and Theorem `thm:2d_test_unknown drift` Type II error bound (`measureReal_not_testEst2DReject_le_beta`). |
| `Papers/arxiv-2307.10888/MultipleTesting.lean` | Section 4: `d`-dimensional diagonal-diffusion SDEs (`IsTimeDriftSDED`) and coordinate-wise Bonferroni level-`α` testing for known drift (`measureReal_iUnion_testCentered1DReject_le_alpha`) and unknown linear drift (`measureReal_iUnion_testEst1DReject_le_alpha`). |
| `Papers/arxiv-2307.10888/QuantileBounds.lean` | Appendix `quant_bound`: Gaussian upper quantile bound (`gaussianReal_quantile_one_sub_le`), Birgé (2001) noncentral chi-squared upper bound, median bound (`noncentralChiSquared_quantile_half_le`), Chebyshev lower bound (`le_noncentralChiSquared_quantile`), counterexamples on `α ≤ 1/√(2π)`, and repaired small-`α` lower bounds (`sqrt_log_one_div_le_gaussianReal_quantile_one_sub`, `le_noncentralChiSquared_quantile_one_one_sub`, `le_noncentralChiSquared_quantile_one_sub`). |
| `Papers/arxiv-2307.10888/Witnesses.lean` | Section 3.2 `1 / √n` separation-rate expansion (`cond_2d_power_firstOrder_eq`, `cond_2d_power_approx_bounds`), strict-conservativeness witness for `thm:2d_test` (`exists_testCentered2DReject_typeI_lt_alpha`), and joint non-vacuity witnesses on concrete 1D, 2D, and 3D Brownian SDEs (`witness_1d_time_drift_tests`, `witness_1d_state_dependent_drift_test`, `witness_2d_known_drift_test`, `witness_2d_unknown_drift_typeII`, `witness_3d_bonferroni_multiple_testing`). |

## Typographical Normalizations

In addition to the statement discrepancies documented in `## Formalization Notes`, the following minor typographical slips in `main_arxiv.tex` (`arXiv:2307.10888v2`) are normalized directly to match the surrounding definitions and proofs:

- **Argument order in `(eq:xiapproxbX)` (`L492`)**: Equation `(eq:xiapproxbX)` writes `A(X_{iΔ}, X_{(i-1)Δ})`, whereas assumption `(A1)` (`L484`) and the Euler–Maruyama formula (`L488`) write `A(X_t, X_{t+Δ})`. Both `ApproxDriftErrorBound` and `approxCenteredIncr1D` use the forward order `A (X t ω) (X (t + Δ) ω)` (`A (X (i * Δ) ω) (X ((i + 1) * Δ) ω)` in 0-indexed grid notation).
- **Interval index in proof of `prop:process_dependent_drift` (`L525`)**: The proof display writes `∫_{iΔ}^{(i+1)Δ} b(X_s) ds` for the `i`-th increment `X_{iΔ} - X_{(i-1)Δ}`; `OneDimCentered.lean` uses the matching interval `[iΔ, (i+1)Δ]` for the 0-indexed increment `X_{(i+1)Δ} - X_{iΔ}`.
- **Integration bounds and coordinate index in `(eq:xicenteredestimated2D)` (`L785–787`)**: Equation `(eq:xicenteredestimated2D)` prints `∫_{(2i+j-2)Δ}^{(2i+j-3)Δ} f_{s,l} ds` (`L785`) and `f_{s,1}` (`L787`); `estCenteredIncr2D` and `estLeverage2D` use forward integration limits `[(2i+j-3)Δ, (2i+j-2)Δ]` (`[(nₑ + 1 + 2r + j)Δ, (nₑ + 1 + 2r + j + 1)Δ]` in 0-indexed notation) and coordinate basis `f_{s,l}`.

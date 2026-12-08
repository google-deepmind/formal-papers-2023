# Strong Uniform Convergence Rates of the Linear Wavelet Estimator of a Multivariate Copula Density (`arXiv:2303.05627v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, module system) formalization of Cheikh Tidiane Seck and Salha Mamane, *Strong uniform convergence rates of the linear wavelet estimator of a multivariate copula density*, strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized theorems or conjectures.

## Source & Attribution

- **Title**: *Strong uniform convergence rates of the linear wavelet estimator of a multivariate copula density*
- **Author(s)**: Cheikh Tidiane Seck, Salha Mamane
- **Copyright**: Copyright © 2023 Cheikh Tidiane Seck, Salha Mamane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05627 (`arXiv:2303.05627v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Repaired Statements

Every compiled definition, hypothesis, intermediate lemma, proposition, theorem, and appendix concentration inequality in `main.tex` (lines 1–947 through `\end{document}`; 0 figures) is formalized in `namespace Papers.arxiv_2303_05627` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`ProbabilityTheory.MultivariateCopula d`, `unitUniformMeasure`, `ProbabilityTheory.empiricalCdfOfFintype`, `Measure.infinitePi`, `ProbabilityTheory.iIndepFun`, `ProbabilityTheory.cdf`). Lines 948–1018 sit after `\end{document}` and are not part of the compiled paper.

Four compiled statement discrepancies identified during formalization are proved false on genuine carriers in [`Papers/arxiv-2303.05627/Errata.lean`](Papers/arxiv_2303_05627/Errata.lean) under standard Lean axioms and repaired with full downstream proofs (see [Formalization Notes](#formalization-notes) for full details):

1. **Kernel summation & rank normalization (`Erratum 1`)**: `waveletKernelZ` ($\sum_{l \in \mathbb{Z}}$) replaces the truncated finite-sum kernel `waveletKernelFin` (for which `not_waveletH3Fin_cubicBSpline` refutes `(H.3)`), and `hatEstimatorZ` uses normalized `marginalEmpCdf` pseudo-observations rather than unnormalized sums (`exists_hatEstimatorLit_ne_hatEstimatorFin`).
2. **Boundary bias & localized rank error (`Erratum 2`)**: Theorem 3.1 is repaired on compact interior cubes `interiorCube d δ = [δ, 1 - δ]^d` (`0 < δ ≤ 1/2`), since translation-invariant kernels exhibit persistent boundary bias near `∂[0, 1]^d` (`exists_boundary_bias_lower_bound`), and the rank remainder `R_n` is bounded by spatial localization and empirical box occupancy (`ChungLil.lean`).
3. **Polynomial reproduction (`Erratum 3`)**: `HasPolyReproduction φ N` is included alongside `InBesovInfInf d N α c` in Theorem 3.1, since weak differentiability `Condition1N` alone fails `O(2^{-3j})` bias decay on `quadCopulaDensity` (`exists_bias_violation_without_poly_reproduction`).
4. **Appendix A Proposition 2 (`Erratum 4`)**: `appendixA_prop2_repaired` restores the missing rate conditions `n a_n / |log a_n| → ∞` and `|log a_n| / log log n → ∞` and the `Var[g] ≥ a_n σ₁²` variance scaling (`not_appendixA_prop2_without_rate_conds`, `not_appendixA_prop2_literal_var_scaling`, `not_appendixA_prop2_sqrt_n_var_scaling`).

All hypotheses of the main theorems are jointly instantiated on non-degenerate objects (`d = 2`, centered cubic B-spline `cubicBSpline`, bivariate polynomial copula `quadCopula` with density `quadCopulaDensity ≠ 1`, and resolution `j n = ⌊(log(log(n + 16)))²⌋`) in `Papers.arxiv_2303_05627.main_results_nonvacuous`.

---

## Module Architecture

### Paper Modules (`Papers/arxiv-2303.05627/`)

| Module | Role & Key Declarations |
| :--- | :--- |
| [`Papers/arxiv_2303_05627/`](Papers/arxiv_2303_05627/) | Umbrella re-exporting all 17 paper modules in `Papers.arxiv_2303_05627`. |
| [`Defs.lean`](Papers/arxiv_2303_05627/Defs.lean) | `unitOpenCube`, `unitClosedCube`, `interiorCube`, `phiScaled`, `phiTensorScaled`, `waveletKernelZ`, `waveletKernelFin`, `tensorKernelZ`, `tensorKernelFin`, `kernelSqIntegral`, `kernelFinSqIntegral`. |
| [`Estimators.lean`](Papers/arxiv_2303_05627/Estimators.lean) | `marginalEmpCdf`, `marginalEmpSumLit`, `hatEstimatorZ`, `tildeEstimatorZ`, `hatEstimatorFin`, `tildeEstimatorFin`, `hatEstimatorLit`, `tildeAlpha`, `hatAlpha`, `estRn`, `estDn`, `estBn`, `hatEstimatorZ_sub_eq`, `rateSeq`. |
| [`Hypotheses.lean`](Papers/arxiv_2303_05627/Hypotheses.lean) | `WaveletH1`, `WaveletH2`, `WaveletH1.exists_waveletH2`, `WaveletH3`, `WaveletH3Fin`, `kernelSqIntegral_bounds`, `ResolutionH4`, `HasPolyReproduction`, `Condition1N`, `IsCopulaDensity`, `InBesovInfInf`, `copulaSupNorm`. |
| [`Witnesses.lean`](Papers/arxiv_2303_05627/Witnesses.lean) | `cubicBSpline` (`cubicBSpline_h1`, `cubicBSpline_cond3`, `cubicBSpline_h3`, `cubicBSpline_poly1`, `cubicBSpline_second_moment_eq`), `quadCopula`, `quadCopulaDensity` (`isCopulaDensity_quadCopula`, `quadCopulaDensity_inBesovInfInf`, `quadCopulaDensity_ne_one`), `isCopulaDensity_indep_one`, `const_one_inBesovInfInf`. |
| [`ChungLilLIL.lean`](Papers/arxiv_2303_05627/ChungLilLIL.lean) | Marginal Chung-style uniform LIL `ae_eventually_sup_abs_marginalEmpCdf_sub_le` via countable-rational Ottaviani–Skorokhod + DKW on dyadic blocks. |
| [`ChungLilBox.lean`](Papers/arxiv_2303_05627/ChungLilBox.lean) | Dyadic-2 summability under `ResolutionH4` and uniform empirical box-occupancy bound `ae_eventually_box_occupancy_le`. |
| [`ChungLil.lean`](Papers/arxiv_2303_05627/ChungLil.lean) | Localized rank-error bound `ae_eventually_sup_abs_estRn_le`, `ae_tendsto_sup_abs_estRn_zero` (`d ≥ 1`), and `ae_tendsto_rateSeq_mul_sup_abs_estRn_zero` (`d ≥ 2`). |
| [`UpperBoundAsymptotics.lean`](Papers/arxiv_2303_05627/UpperBoundAsymptotics.lean) | Dyadic blocks `dyadicBlock`, `ResolutionH4` asymptotics, regular grids, and kernel Lipschitz bounds. |
| [`UpperBoundGrid.lean`](Papers/arxiv_2303_05627/UpperBoundGrid.lean) | Centered kernel increments, variance scaling, and discrete grid maximal Bernstein bound for `estDn`. |
| [`UpperBoundFlucTail.lean`](Papers/arxiv_2303_05627/UpperBoundFlucTail.lean) | Localized empirical `L²` covering numbers and Giné–Guillou exponential tail bounds on neighborhoods. |
| [`UpperBoundFluctuation.lean`](Papers/arxiv_2303_05627/UpperBoundFluctuation.lean) | Rational-grid empirical-process fluctuation bound across dyadic blocks via Borel–Cantelli. |
| [`UpperBound.lean`](Papers/arxiv_2303_05627/UpperBound.lean) | Spatial lifting and Lemma 1 (`ae_limsup_rateSeq_sup_estDn_div_sqrt_le`). |
| [`LowerBoundAux.lean`](Papers/arxiv_2303_05627/LowerBoundAux.lean) | Kernel scaling identities, coboundedness Bernstein bound, and lower-bound concentration helpers. |
| [`LowerBound.lean`](Papers/arxiv_2303_05627/LowerBound.lean) | `appendixA_prop2_repaired`, `ae_eventually_exists_rateSeq_abs_estDn_div_sqrt_ge`, and Lemma 2 (`ae_le_liminf_rateSeq_sup_estDn_div_sqrt`). |
| [`RankAndBias.lean`](Papers/arxiv_2303_05627/RankAndBias.lean) | `integral_tildeEstimatorZ_eq`, `estBn_interior_eq_integral`, `integral_tensorKernelZ_mul_multilinear_eq_zero`, and `estBn_interior_bound`. |
| [`MainResults.lean`](Papers/arxiv_2303_05627/MainResults.lean) | Headline theorems (`proposition1_rate`, `remark_kernelSqIntegral_bounds`, `remark_sup_estDn_rate`, `theorem1_interior_rate`, `theorem1_interior_rate_sharp`, `remark_optimal_resolution_rate`, `remark_besov_shifted_rate`, `remark_rank_error_negligible`, Appendix A–B exports) and `main_results_nonvacuous`. |
| [`Errata.lean`](Papers/arxiv_2303_05627/Errata.lean) | Genuine-carrier counterexamples (`not_waveletH3Fin_cubicBSpline`, `exists_hatEstimatorLit_ne_hatEstimatorFin`, `exists_boundary_bias_lower_bound`, `exists_bias_violation_without_poly_reproduction`, `not_appendixA_prop2_without_rate_conds`, `not_appendixA_prop2_literal_var_scaling`, `not_appendixA_prop2_sqrt_n_var_scaling`). |

### Supporting Library Modules (`PaperLib/Probability/EmpiricalProcess/`)

General, paper-independent empirical-process and concentration infrastructure added under standard Lean axioms:

- [`PoissonTiltingLower.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/PoissonTiltingLower.lean): Poisson and compound-Poisson exponential tilting lower tail bounds (`poissonMeasure_self_ge_div_sqrt`, `compoundPoissonMeasure_real_sub_ge_exp_lower`).
- [`DisjointMaxLower.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/DisjointMaxLower.lean): Almost sure lower limit theorem for empirical maxima over disjointly supported function families (`ae_eventually_max_empirical_sub_mean_ge_of_disjoint`, `exists_nontrivial_disjointMaxLower_witness`).
- [`MaximalBernsteinBousquet.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/MaximalBernsteinBousquet.lean): Maximal Bernstein and Bousquet inequalities (`iIndepFun.measureReal_exists_le_abs_sum_range_gt_le_bernstein`, `measureReal_exists_le_iSup_abs_sum_gt_le_bousquet`).
- [`EmpiricalL2Covering.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/EmpiricalL2Covering.lean): Empirical `L²` covering stability under products and Lipschitz cube parameterizations (`coveringNumber_mul_le_of_bdd`, `coveringNumber_empiricalL2_lipschitz_cube_le`).
- [`GineGuillouExpectation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/GineGuillouExpectation.lean): Dudley/Giné–Guillou maximal expectation bound under polynomial covering growth (`integral_iSup_abs_sum_le_of_polynomial_covering`).
- [`GineGuillouTail.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/GineGuillouTail.lean): Giné–Guillou exponential maximal tail bound (`measureReal_exists_le_iSup_abs_sum_gt_le_of_polynomial_covering`).

---

## Verification

Verified on frozen `HEAD` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build \
  PaperLib.Probability.EmpiricalProcess.{PoissonTiltingLower,DisjointMaxLower,MaximalBernsteinBousquet,EmpiricalL2Covering,GineGuillouExpectation,GineGuillouTail}
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2303_05627'
lake exe axioms --module 'Papers.arxiv_2303_05627'
```

## Formalization Notes

### Formalization Errata and Notes: `arXiv:2303.05627v1`

This note documents statement discrepancies encountered when formalizing the compiled LaTeX source (`main.tex`, lines 1–947 through `\end{document}`, `arXiv:2303.05627v1`, dated 2023-03-09) of Cheikh Tidiane Seck and Salha Mamane, *Strong uniform convergence rates of the linear wavelet estimator of a multivariate copula density*, together with formal counterexamples verified in [`Papers/arxiv-2303.05627/Errata.lean`](Papers/arxiv_2303_05627/Errata.lean) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and the repaired downstream theorems in [`Papers/arxiv-2303.05627/MainResults.lean`](Papers/arxiv_2303_05627/MainResults.lean).

---

### Statement Discrepancies with Verified Counterexamples and Repairs

### 1. Truncated Finite-Sum Kernel `(H.3)` and Unnormalized Marginal Rank Sums

- **Source location**: `main.tex:154-158`, `200-215`, `242-243`, and `630-638` (Eq. (5), `ker`).
- **Discrepancy**: Eq. (5) (`main.tex:200-203`) defines the 1D projection kernel by the truncated finite sum
  $$\widetilde{K}(x, y) = \sum_{l=1}^{2^{j_n}} \phi(x - l)\,\phi(y - l),$$
  and hypothesis `(H.3)` (`main.tex:242-243`) assumes $\int_{-\infty}^\infty \widetilde{K}(x, y)\,dx = 1$ for all $y \in \mathbb{R}$. For any father wavelet $\phi$ supported on $[0, B]$ (such as a compactly supported B-spline), whenever $y \le 1$ (in particular $y = 0$), every translate satisfies $y - l \le 0$ for all $l \ge 1$, so $\widetilde{K}(x, 0) = 0$ identically in $x$ and $\int_{\mathbb{R}} \widetilde{K}(x, 0)\,dx = 0 \neq 1$. Even inside $(0, 1)$, translates with $l \le 0$ are needed near $y = 0$ (as noted later in `main.tex:631`, which writes $\sum_{l \in \mathbb{Z}}$). In addition, `main.tex:155` defines $F_{jn}(x_j) = \sum_{i=1}^n \mathbb{I}(X_{ij} \le x_j)$ without the $1/n$ normalization, and `main.tex:157` writes $\mathbf{U}_i$ instead of $\hat{\mathbf{U}}_i$ inside $\hat{\alpha}_{j_0,\mathbf{k}}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2303_05627.not_waveletH3Fin_cubicBSpline` proves `∀ j : ℕ, ¬ WaveletH3Fin cubicBSpline j` (`Errata.lean`).
  - `Papers.arxiv_2303_05627.exists_hatEstimatorLit_ne_hatEstimatorFin` constructs an explicit 1D two-point sample and `u ∈ (0, 1)` where the unnormalized finite-sum estimator `hatEstimatorLit` differs from the normalized empirical-CDF estimator `hatEstimatorFin` (`Errata.lean`).
- **Repair**: Formalize the main theory using the translation-invariant $\mathbb{Z}$-sum kernel `waveletKernelZ` ($\sum_{l \in \mathbb{Z}} \phi(x - l)\phi(y - l)$, matching `main.tex:631`), for which `cubicBSpline_h3 : WaveletH3 cubicBSpline` holds for all $y \in \mathbb{R}$, together with the $1/n$-normalized empirical CDF `marginalEmpCdf` and rank pseudo-observations $\hat{U}_{im} = F_{mn}(X_{im})$ in `hatEstimatorZ` and `hatAlpha`.

### 2. Non-Vanishing Boundary Bias on $(0, 1)^d$ and Rank-Remainder Exponent in Theorem 3.1

- **Source location**: `main.tex:304-311` (Theorem 3.1), `369-374`, and `381-390` (bias bound).
- **Discrepancy**: Theorem 3.1 (`main.tex:304-311`) states the almost sure uniform convergence rate over the entire open cube $I^d = (0, 1)^d$, relying on the bias bound (`main.tex:389`): $\sup_{\mathbf{u} \in I^d} |B_n(\mathbf{u})| = O(2^{-j_n t})$. However, under a translation-invariant kernel `waveletKernelZ` (`K(x, y) = \sum_{l \in \mathbb{Z}} \phi(x-l)\phi(y-l)`) integrated against the copula density on $(0, 1)^d$ (rather than boundary-adapted wavelets on $[0, 1]$), translates intersecting the boundary fail to integrate to $1$ over $I^d$. Even for the constant independence copula density $c \equiv 1$ on $(0, 1)^d$, evaluating at $u_0 = (2^{-j-2}, \dots, 2^{-j-2}) \in (0, 1)^d$ leaves a persistent boundary bias $|B_n(u_0)| \ge 121/9216$ for all $j, n$.
  - Separately, in the rank-remainder estimate (`main.tex:369-374`), the global bound $\sum_{k \in \{1, \dots, 2^{j_n}\}^d} |\phi(2^{j_n} u_m - k_m)| \le \|\theta_\phi\|_\infty^d$ produces $O(2^{(1+d)j_n} \sqrt{\log\log n / n})$ rather than the exponent $2^{(2+2d)/2 j_n} = 2^{(1+d)j_n}$ rewritten on `main.tex:371` as $(j_n 2^{(1+d)j_n}/n)^{1/2}(\log\log n / j_n)^{1/2}$ (which loses a factor $2^{(1+d)j_n/2}$).
- **Lean counterexample**: `Papers.arxiv_2303_05627.exists_boundary_bias_lower_bound` proves for every $d \ge 1$ that `cubicBSpline` and the independence copula $c \equiv 1$ satisfy all hypotheses of Theorem 3.1 (`WaveletH1`, `HasPolyReproduction`, `Condition1N`, `IsCopulaDensity`, `ContinuousOn`, `InBesovInfInf`), yet $\sup_{u \in (0, 1)^d} |B_n(u)| \ge 121/9216$ and fails $O(2^{-j_n(N+\alpha)})$ decay (`Errata.lean`).
- **Repair**:
  1. Restrict the uniform supremum in Theorem 3.1 to arbitrary compact interior subcubes `interiorCube d δ = [δ, 1 - δ]^d` (`0 < δ ≤ 1/2`), proving `theorem1_interior_rate` (for all `d ≥ 1`, with explicit `err n → 0` for `R_n`) and `theorem1_interior_rate_sharp` (for `d ≥ 2`, absorbing `R_n` into the main rate).
  2. Repair the rank-error bound via compact-support spatial localization (`|2^{j_n} s_m - 2^{j_n} u_m| \le B`) and a uniform empirical box-occupancy bound (`ChungLilBox.lean`, `ChungLil.lean`), showing `sup_{u ∈ [0,1]^d} |R_n(u)| = O(2^{j_n} \sqrt{\log\log n / n})` (`ae_eventually_sup_abs_estRn_le`), which converges to `0` a.s. for all `d ≥ 1` (`ae_tendsto_sup_abs_estRn_zero`) and satisfies `r_n * sup |R_n| → 0` a.s. for `d ≥ 2` (`ae_tendsto_rateSeq_mul_sup_abs_estRn_zero`).

### 3. Missing Polynomial Reproduction Hypothesis for Regularity $t > 2$ in Theorem 3.1

- **Source location**: `main.tex:304-311` (Theorem 3.1) and `385-389`.
- **Discrepancy**: Theorem 3.1 assumes `(H.1)-(H.4)`, `Condition1N φ B N`, and $c \in B^t_{\infty,\infty}$ ($0 < t < N + 1$), omitting any vanishing-moment or polynomial-reproduction assumption on the wavelet projection kernel beyond `(H.3)` (order 0). Weak differentiability (`Condition1N`) alone does not imply higher-order moment annihilation. When $N = 2, \alpha = 1$ ($t = 3$), the cubic B-spline `cubicBSpline` satisfies `WaveletH1`, `WaveletH3`, and `Condition1N cubicBSpline 4 3`, and the bivariate polynomial copula density `quadCopulaDensity` belongs to $B^3_{\infty,\infty}((0, 1)^2)$, yet the interior bias at $u = (1/2, 1/2)$ equals $-2^{-2j} + 4 \cdot 2^{-4j}$, which is bounded below in magnitude by $\frac{3}{4} 2^{-2j}$ for $j \ge 4$ instead of $O(2^{-3j})$.
- **Lean counterexample**: `Papers.arxiv_2303_05627.exists_bias_violation_without_poly_reproduction` (`Errata.lean`) proves this under all stated hypotheses of Theorem 3.1 on `quadCopula` and `cubicBSpline`.
- **Repair**: Include the polynomial reproduction condition `HasPolyReproduction φ N` ($\int_{\mathbb{R}} K(x, y)(x - y)^m\,dx = \delta_{m,0}$ for all $0 \le m \le N$) in `theorem1_interior_rate`, `theorem1_interior_rate_sharp`, and `remark_besov_shifted_rate`, under which `estBn_interior_bound` (`RankAndBias.lean`) establishes the sharp $O(2^{-j_n(N+\alpha)})$ interior Besov bias bound.

### 4. Missing Rate Conditions and Variance Scaling Typo in Appendix A Proposition 2

- **Source location**: `main.tex:428-451` and `706-818`.
- **Discrepancy**: Appendix A Proposition 2 (`main.tex:428-451`, quoting Einmahl and Mason 2000) omits the two asymptotic rate hypotheses linking $a_n$ and $n$: $n a_n / |\log a_n| \to \infty$ and $|\log a_n| / \log\log n \to \infty$. Moreover, `main.tex:445-446` states the variance assumption as $\sigma_1 \sqrt{n}\, a_n \le \bar{\sigma}(g_i^{(n)}) \le \sigma_2 \sqrt{n}\, a_n$, whereas the underlying disjoint-support empirical-process bound requires $\operatorname{Var}(g_i^{(n)}(Z)) \ge a_n \sigma_1^2$ (matching `main.tex:713` condition `C.5)` with $a_n = 2^{-d j_n}$). Under the literal $\sqrt{n} a_n$ variance scaling (or even interpreting $\bar{\sigma}(g) = \sqrt{n \operatorname{Var}(g)}$), admissible $a_n$ decay fast enough that Borel–Cantelli forces the empirical indicators to vanish eventually almost surely, refuting the normalized lower bound.
- **Lean counterexamples** (`Errata.lean`):
  - `Papers.arxiv_2303_05627.not_appendixA_prop2_without_rate_conds`: satisfies $\operatorname{Var}(g_i^{(n)}(Z)) \asymp a_n$ with $a_n = (4(n+2)^2)^{-1}$ and refutes the conclusion when the two rate conditions are omitted.
  - `Papers.arxiv_2303_05627.not_appendixA_prop2_literal_var_scaling`: refutes the statement under the literal scaling $\sigma_1 \sqrt{n} a_n \le \sqrt{\operatorname{Var}(g_i^{(n)})} \le \sigma_2 \sqrt{n} a_n$ with $a_n = (8(n+2)^4)^{-1}$.
  - `Papers.arxiv_2303_05627.not_appendixA_prop2_sqrt_n_var_scaling`: refutes the statement even under $\bar{\sigma}(g) = \sqrt{n \operatorname{Var}(g)}$ with $a_n = (8(n+2)^3)^{-1}$, for both normalizations $\sqrt{n \operatorname{Var}(g) \cdot 2|\log a_n|}$ and $\sqrt{n}\,\bar{\sigma}(g)\sqrt{2|\log a_n|}$.
- **Repair**: `Papers.arxiv_2303_05627.appendixA_prop2_repaired` (`LowerBound.lean`, backed by `ProbabilityTheory.ae_eventually_max_empirical_sub_mean_ge_of_disjoint` in [`PaperLib/Probability/EmpiricalProcess/DisjointMaxLower.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/EmpiricalProcess/DisjointMaxLower.lean)) assumes $a_n \sigma_1^2 \le \operatorname{Var}[g_i^{(n)}]$, $n a_n / |\log a_n| \to \infty$, and $|\log a_n| / \log\log n \to \infty$, which are all verified in the copula setting (`a_n = 2^{-d j_n}`) by `(H.4)` to prove Lemma 2 (`lemma2_lower_bound`).

---

### Minor Formalization and Typographical Notes

- **Haar wavelet remark (`main.tex:251-254`)**: The remark cites both Daubechies wavelets and the Haar wavelet $\phi = 1_{[0,1]}$ as satisfying `(H.1)-(H.3)`. The Haar father wavelet is discontinuous at $0$ and $1$ and does not possess a global bounded derivative `(H.1)`; smooth compactly supported father wavelets such as `cubicBSpline` satisfy `(H.1)-(H.3)`.
- **General Besov $B^t_{p,q}$ remark (`main.tex:397-399`)**: The compiled text states the expectation bound $\mathbb{E}(\|\hat{c}_{j_n} - c\|_\infty) = O((\log n/n)^{\frac{t-1/p}{2(t-1/p)+d}})$ via the Sobolev embedding $B^t_{p,q} \subset B^{t-1/p}_{\infty,\infty}$. `remark_besov_shifted_rate` establishes the corresponding almost sure interior uniform convergence rate at shifted regularity $t_{\mathrm{eff}} = N + \alpha$ assuming $c \in B^{N+\alpha}_{\infty,\infty}((0, 1)^d)$.
- **Minor notation typos in Appendix A and Appendix B**: `main.tex:440` writes $\mathbb{P}(g_i^{(n)}(Z) = 0,\, g_j^{(n)}(Z)) = 0$ in place of $\mathbb{P}(g_i^{(n)}(Z) \neq 0,\, g_j^{(n)}(Z) \neq 0) = 0$ (compare `C.1)` at `main.tex:709`); `main.tex:444` omits `<` in $-\infty < \mu_1, \mu_2 < \infty$; `main.tex:469` references the wrong equation label (`tal` instead of `tal2`); `main.tex:472` writes $n_{k-1} \le n \le n_k$ in the maximum index rather than $1 \le q \le n$; `main.tex:596` omits $d$ in $j_{n_k}\log 2$; `main.tex:601` writes $\delta^{-2}$ and $2j_{n_k}$; `main.tex:620` writes $(4\log 2)j_n 2^{-2j_n}$; and `main.tex:768, 771, 801` occasionally write $2^{-2j_n}$ or $2^{-4j_n}$ in place of $2^{-d j_n}$ or $2^{-2d j_n}$. All Lean proofs handle arbitrary dimension $d \ge 1$ directly.
- **Uncompiled trailing draft text (`main.tex:948-1018`)**: Lines 948–1018 lie after `\end{document}` (`main.tex:947`) and are excluded from the compiled preprint.

# Geometric Programming Problems with Triangular and Trapezoidal Two-Fold Uncertainty Distributions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Tapas Mondal, Akshay Kumar Ojha, and Sabyasachi Pani**, *Geometric Programming Problems with Triangular and Trapezoidal Two-fold Uncertainty Distributions* (`arXiv:2302.01710v2`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record formalization notes and statement/calculation discrepancies encountered in `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`: Tapas Mondal, Akshay Kumar Ojha, and Sabyasachi Pani, *Geometric Programming Problems with Triangular and Trapezoidal Two-fold Uncertainty Distributions*), together with the corresponding Lean 4 counterexample witnesses and amended statements in `namespace Papers.arxiv_2302_01710`.

---

### 1. Right-Continuity at Level `1` in the Characterization of Uncertainty Distributions

- **Source location**: `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`), Section 2.1, Theorem 2.1 (lines 166–168, citing B. Liu, *Uncertainty Theory*, 4th edn., 2015).
- **Note**: Theorem 2.1 states that a function $\Phi : \mathbb{R} \to [0, 1]$ is an uncertainty distribution if and only if it is monotonically increasing except $\Phi(x) = 0$ and $\Phi(x) = 1$. For any measurable uncertain variable $\xi$ on an uncertainty space $(\Gamma, L, \mathcal{M})$ satisfying Definition 2.1, writing $\{ \gamma \in \Gamma \mid x_0 < \xi(\gamma) \} = \bigcup_{n=0}^{\infty} \{ \gamma \in \Gamma \mid x_0 + \frac{1}{n+1} < \xi(\gamma) \}$ and applying countable subadditivity together with self-duality forces $\Phi(x_0) = 1$ whenever $\Phi(x) = 1$ for all $x > x_0$ (`uncertaintyDist_eq_one_of_forall_gt_eq_one`). Thus a monotone $[0, 1]$-valued function that is neither identically $0$ nor identically $1$ cannot jump discontinuously to $1$ strictly to the right of a point $x_0$ while remaining $< 1$ at $x_0$.
- **Lean counterexample**: `Papers.arxiv_2302_01710.jumpToOneUD` and `Papers.arxiv_2302_01710.not_isUncertaintyDist_jumpToOneUD` in `Papers/arxiv_2302_01710/UncertaintySpace.lean` ($\Phi(x) = 0$ for $x \le 0$, $x/2$ for $0 < x \le 1$, and $1$ for $x > 1$, so $\Phi(1) = \frac{1}{2} < 1$ while $\Phi(x) = 1$ for all $x > 1$).
- **Formalized statement**: `Papers.arxiv_2302_01710.isUncertaintyDist_iff` adds `(∀ x₀, (∀ x > x₀, Φ x = 1) → Φ x₀ = 1)` to yield the exact necessary and sufficient characterization. For continuous distributions—including all linear, triangular, trapezoidal, and reduced two-fold distributions in the paper—this condition holds automatically (`isUncertaintyDist_of_continuous`).

---

### 2. Branch Order and Switching Thresholds for Optimistic Critical Values in Theorems 3.3(I) and 3.4(I)

- **Source location**: `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`), Section 3.1, Theorem 3.3 part I (lines 383–388 and proof lines 402–413) and Theorem 3.4 part I (lines 448–454).
- **Note**:
  - For $\xi \sim \mathcal{TRI}(a, b, c)$ ($a < b < c$), Theorem 3.3(I) writes $\xi_{\sup}(\alpha) = a + \sqrt{(1-\alpha)(b-a)(c-a)}$ for $0 < \alpha \le \frac{b-a}{c-a}$ and $c - \sqrt{\alpha(c-a)(c-b)}$ for $\frac{b-a}{c-a} \le \alpha < 1$. Because $\xi_{\sup}(\alpha) = \sup\{ r \mid 1 - \Phi(r) \ge \alpha \} = \Phi^{-1}(1 - \alpha) = \xi_{\inf}(1 - \alpha)$, the inequality $\Phi(r) \le 1 - \alpha$ lies in $[b, c]$ when $0 < \alpha \le \frac{c-b}{c-a}$ and in $[a, b]$ when $\frac{c-b}{c-a} \le \alpha < 1$.
  - Analogously, for $\xi \sim \mathcal{TRA}(a, b, c, d)$ ($a < b < c < d$, $D = d + c - a - b$), Theorem 3.4(I) retains the pessimistic switching thresholds $\frac{b-a}{D}$ and $\frac{2c-a-b}{D}$ with unreversed outer branches, whereas $\xi_{\sup}(\alpha) = \Phi^{-1}(1 - \alpha)$ switches at $1 - \frac{2c-a-b}{D} = \frac{d-c}{D}$ and $1 - \frac{b-a}{D} = \frac{d+c-2b}{D}$ with reversed outer branches.
  - Note that the two-fold reduction proofs in Section 3.2 (Theorems 3.5–3.10) invoke only the linear critical-value formula (Theorem 3.2), so Theorems 3.5–3.10 are unaffected.
- **Lean counterexamples**:
  - `Papers.arxiv_2302_01710.exists_triangularUD_optimisticVal_ne_printed` (`Papers/arxiv_2302_01710/SingleAndTwoFoldDistributions.lean`): for a measurable uncertain variable $\xi \sim \mathcal{TRI}(0, 1, 5)$ at $\alpha = \frac{1}{5} \in (0, \frac{b-a}{c-a}]$, $\xi_{\sup}(\frac{1}{5}) = 3$, whereas the printed first-branch expression evaluates to $2 \ne 3$.
  - `Papers.arxiv_2302_01710.exists_trapezoidalUD_optimisticVal_ne_printed` (`Papers/arxiv_2302_01710/SingleAndTwoFoldDistributions.lean`): for a measurable uncertain variable $\xi \sim \mathcal{TRA}(0, 1, 2, 3)$ at $\alpha = \frac{1}{4} \in (0, \frac{b-a}{D}]$, $\xi_{\sup}(\frac{1}{4}) = 2$, whereas the printed first-branch expression evaluates to $\sqrt{3} \ne 2$.
- **Amended statements**: `Papers.arxiv_2302_01710.optimisticVal_of_triangularUD` and `Papers.arxiv_2302_01710.optimisticVal_of_trapezoidalUD`.

---

### 3. Continuity Hypothesis in the Chance-Constrained Deterministic Equivalence (Theorem 4.1)

- **Source location**: `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`), Section 4, Theorem 4.1 (Equations (3)–(4), lines 971–988, citing B. Liu, *Uncertainty Theory*, 4th edn., 2015).
- **Note**: Theorem 4.1 states that for independent uncertain variables $\xi_1, \dots, \xi_n$ with regular uncertainty distributions $\Phi_{\xi_1}, \dots, \Phi_{\xi_n}$ and $\gamma \in (0, 1)$, if the objective and constraint functions are strictly increasing with respect to $\xi_1, \dots, \xi_n$, then the chance-constrained problem (3) is equivalent to the deterministic quantile problem (4). Without continuity of $\tilde{f}_k(\mathbf{x}; \cdot)$ in $(\xi_1, \dots, \xi_n)$ (and integrability of the quantile integrand for the objective), a discontinuous strictly increasing constraint function jumping from $\le 0$ on $(-\infty, \Phi_\xi^{-1}(\gamma))$ to $> 0$ at $\Phi_\xi^{-1}(\gamma)$ satisfies $\mathcal{M}\{\tilde{f}_k(\mathbf{x}; \xi) \le 0\} = \gamma$ while violating $\tilde{f}_k(\mathbf{x}; \Phi_\xi^{-1}(\gamma)) \le 0$.
- **Lean counterexample**: `Papers.arxiv_2302_01710.exists_strictMono_discontinuous_counterexample_thm12` (`Papers/arxiv_2302_01710/UncertainGeometricProgramming.lean`), on a genuine uncertainty space with regular marginal `clamp01` ($\mathcal{L}(0, 1)$), $\gamma = \frac{1}{2}$, continuous strictly increasing integrable objective $f_0(x; u) = x + u_0$, and strictly increasing constraint $f_1(x; u) = (u_0 - \frac{1}{2}) - x$ for $u_0 < \frac{1}{2}$ and $(u_0 + 1) - x$ for $u_0 \ge \frac{1}{2}$: $x = 0$ is the global minimizer of Problem (3), whereas $x = 0$ is infeasible for Problem (4), whose global minimizer is $x = \frac{3}{2}$.
- **Formalized statement**: `Papers.arxiv_2302_01710.isChanceConstrainedOpt_iff_detQuantile_of_strictMono` (and `isChanceConstrainedOpt_iff_detQuantile` under monotonicity). For posynomial geometric programs (Equations (2) to (5)), continuity in the uncertain coefficients holds automatically (`isUncertainGPOpt_iff_detEquivalentGP`).

---

### 4. Dimension Comparison $N \gtrless n + 1$ vs. Dual Feasibility in Posynomial Geometric Programming

- **Source location**: `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`), Section 4 Remark (lines 1015–1021).
- **Note**: Comparing the total number of monomial terms $N$ against $n + 1$ ($n$ primal variables), part I states that if $N \ge n + 1$ then the dual problem (6) is feasible and guaranteed to have a solution, while part II states that if $N < n + 1$ then the dual problem is inconsistent and has no analytical solution. Dual feasibility requires a nonnegative vector $(\delta_0, \delta) \ge 0$ satisfying normality $\sum_i \delta_{i0} = 1$ and orthogonality $\sum_{k, i} \delta_{ik} \alpha_{kij} = 0$, which depends on the rank and conical geometry of the exponent matrix rather than $N \gtrless n + 1$ alone.
- **Lean counterexamples**:
  - `Papers.arxiv_2302_01710.exists_gp_inconsistent_dual_of_ge` and `Papers.arxiv_2302_01710.isGPSlater_and_not_isGPDualFeasible_inconsistentDistinctDualGP` (`Papers/arxiv_2302_01710/GeometricProgrammingDuality.lean`): for $n = 1$ and $N = 2 \ge n + 1$, both $\min_{x_0 > 0} (x_0 + x_0)$ (`inconsistentLinearDualGP`, inconsistent even as an unconstrained real linear system) and $\min_{x_0 > 0} (x_0 + x_0^2)$ (`inconsistentDistinctDualGP`, with distinct monomial exponents) have empty dual feasible sets.
  - `Papers.arxiv_2302_01710.exists_gp_consistent_dual_of_lt` (`Papers/arxiv_2302_01710/GeometricProgrammingDuality.lean`): for $n = 2$ and $N = 2 < n + 1 = 3$, $\min_{x_0, x_1 > 0} x_0 x_1$ subject to $x_0^{-1} x_1^{-1} \le 1$ (`consistentSubdimGP`) has linearly dependent exponent rows and admits exact analytical primal and dual optimal solutions with common value $1$.
- **Formalized statement**: `Papers.arxiv_2302_01710.exists_gpDualOpt_and_primalDualRel_of_isPrimalOpt` proves dual attainment, zero duality gap, and the log-linear primal-dual relations (7) under primal attainment and Slater strict feasibility (`IsGPSlater`).

---

### 5. Fifth-Branch Quantile Coefficient and Expected Objective Coefficients in Section 5 Case II

- **Source location**: `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`), Section 5 Case II, lines 1250, 1274, and 1291 (Equations (11)–(12), Table 2).
- **Note**:
  1. On lines 1250 and 1274, the fifth branch ($\frac{3}{4} \le \gamma \le \frac{141}{160}$) of $\Phi_{\tilde{\beta}_{10}^1}^{-1}(\gamma)$ (for $\mathcal{TRA}(10, 15, 20, 25; 0.5, 0.6)$) and $\Phi_{\tilde{\beta}_{30}^1}^{-1}(\gamma)$ (for $\mathcal{TRA}(15, 20, 25, 30; 0.4, 0.5)$) is printed as $25 - \sqrt{\frac{675}{7} - \frac{200}{21}\gamma}$ and $30 - \sqrt{\frac{675}{7} - \frac{200}{21}\gamma}$. Solving $1 - \frac{21}{20}\frac{(25 - x)^2}{100} + \frac{1}{80} = \gamma$ gives $(25 - x)^2 = \frac{675}{7} - \frac{2000}{21}\gamma$ (a missing factor of $10$ in the $\gamma$ coefficient). At the left endpoint $\gamma = \frac{3}{4}$, $\Phi_{\tilde{\beta}_{10}^1}(20) = \frac{3}{4}$ and $\Phi_{\tilde{\beta}_{30}^1}(25) = \frac{3}{4}$, whereas the printed fifth-branch expressions evaluate to $25 - \sqrt{\frac{625}{7}} \ne 20$ and $30 - \sqrt{\frac{625}{7}} \ne 25$.
  2. On line 1291, the expected objective coefficients $\beta_{i0} = \int_0^1 \Phi_{\tilde{\beta}_{i0}^1}^{-1}(\gamma)\,d\gamma$ are reported as $\beta_{10} \approx 17.745$, $\beta_{20} \approx 44.779$, and $\beta_{30} \approx 21.775$. Exact integration of the true quantile inverses yields $\beta_{10} = \frac{1669 + 4\sqrt{2}}{96} \in (17.4443, 17.4444)$, $\beta_{20} = \frac{1069 + 4\sqrt{2}}{24} \in (44.7773, 44.7774)$, and—by the exact translation $\Phi_{\tilde{\beta}_{30}^1}(x) = \Phi_{\tilde{\beta}_{10}^1}(x - 5)$—$\beta_{30} = \beta_{10} + 5 = \frac{2149 + 4\sqrt{2}}{96} \in (22.4443, 22.4444)$ (whereas $21.775 - 17.745 = 4.03 \ne 5$; numerically integrating the unadjusted $-\frac{200}{21}\gamma$ fifth branch produces $21.7741\dots$).
- **Lean counterexamples and amended statements** (`Papers/arxiv_2302_01710/NumericalExamples.lean`):
  - Fifth-branch counterexamples at $\gamma = \frac{3}{4}$: `Papers.arxiv_2302_01710.caseII_beta10_invUD_at_three_quarters_ne_printed` and `Papers.arxiv_2302_01710.caseII_beta30_invUD_at_three_quarters_ne_printed`; repaired 6-branch quantile inverses: `caseII_beta10_Inv_eq` and `caseII_beta30_Inv_eq`.
  - Exact integral evaluations, shift identity, and discrepancy bounds: `caseII_beta10_exp_eq`, `caseII_beta20_exp_eq`, `caseII_beta30_exp_eq`, `caseII_beta30_exp_eq_add_five`, `caseII_beta10_exp_bounds_and_discrepancy`, `caseII_beta20_exp_bounds_and_discrepancy`, and `caseII_beta30_exp_bounds_and_discrepancy`.
  - Both Case II deterministic GP models are formalized: the exact-integral GP (`exists_caseII_uncertainGP`, `caseIIExactGP`, `strictMonoOn_caseII_exactOptVal`) and the printed-coefficient GP (`caseIIPrintedGP`, matching all nine confidence-level rows of Table 2 via `caseII_table2_all_rows`).

## Source & Attribution

- **Title**: *Geometric Programming Problems with Triangular and Trapezoidal Two-fold Uncertainty Distributions*
- **Author(s)**: Tapas Mondal, Akshay Kumar Ojha, Sabyasachi Pani
- **Copyright**: Copyright © 2023 Tapas Mondal, Akshay Kumar Ojha, Sabyasachi Pani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01710 (`arXiv:2302.01710`, formalized version `arXiv:2302.01710v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Overview

All definitions, theorems, remarks, analytical examples, and numerical benchmark tables of `Reduction_of_Type-2_Uncertainty.tex` (`arXiv:2302.01710v2`) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom extensions or unproved conjectures, inside `namespace Papers.arxiv_2302_01710`:

1. **Uncertain Measures, Regular Distributions, and Product Uncertainty Spaces**:
   - Liu's uncertain measure axioms (`IsUncertainMeasure`: normality, self-duality, nonnegativity, and countable subadditivity), the self-dualization operator `selfDualize`, a finite non-additive uncertain measure witness (`exists_nonadditive_uncertainMeasure`), uncertainty distributions (`uncertaintyDist`, `IsUncertaintyDist`), and their exact characterization (`isUncertaintyDist_iff`) via outer-measure ray covers.
   - Regular uncertainty distributions (`IsRegularUD`), quantile inverses (`invUD`), equivalence with unique preimages on `(0, 1)` (`isRegularUD_iff_existsUnique_inv`), measure inversion (`measure_ge_eq_one_sub_uncertaintyDist`), single-fold optimistic, pessimistic, and expected critical values (`optimisticVal`, `pessimisticVal`, `expectedVal`), Tonelli/Fubini quantile-integral representations (`expectedVal_eq_integral_invUD`), Yang–Liu generalized uncertain measures (`IsGeneralizedUncertainMeasure`), two-fold uncertainty distributions and open-value supports (`twoFoldUD`, `twoFoldSupport`), and Liu's finite product uncertain measure realizing independent uncertain variables with prescribed marginal distributions (`productUncertainMeasure`, `exists_independent_uncertainVars_of_isUncertaintyDist`).
2. **Triangular and Trapezoidal Single-Fold and Two-Fold Distributions and Reductions**:
   - Linear (`linearUD`), triangular (`triangularUD`), and trapezoidal (`trapezoidalUD`) single-fold distributions, their regularity and realizability, closed-form quantile inverses, and exact critical values (`optimisticVal_of_*`, `pessimisticVal_of_*`, `expectedVal_of_*`).
   - Triangular (`triangularTwoFoldUD`) and trapezoidal (`trapezoidalTwoFoldUD`) two-fold distributions, canonical secondary-space band realizations (`triTwoFoldRealization`, `traTwoFoldRealization`), the six optimistic, pessimistic, and expected-value single-fold reductions (`reducedTriOptUD`, `reducedTriPesUD`, `reducedTriExpUD`, `reducedTraOptUD`, `reducedTraPesUD`, `reducedTraExpUD`), regularity and parameter monotonicity/antitonicity, explicit 4-branch and 6-branch quantile inverses identified with `invUD`, closed-form expected-value quantile integrals (`integral_invUD_reducedTri*`, `integral_invUD_reducedTra*`), and Section 3 Examples 1 and 2.
3. **Chance-Constrained and Posynomial Geometric Programming Duality**:
   - Multivariate operational law for continuous monotone (and continuous strictly coordinatewise-increasing) functions of independent regular uncertain variables (`chanceConstrained_le_iff_invUD`, `expectedVal_comp_eq_intervalIntegral_invUD`), deterministic equivalence of chance-constrained optimization (`isChanceConstrainedOpt_iff_detQuantile_of_strictMono`), and reduction of single-fold and two-fold uncertain posynomial geometric programs to deterministic posynomial geometric programs (`detEquivalentGP`, `isUncertainGPOpt_iff_detEquivalentGP`, `exists_uncertainGP_of_reducedUDs`).
   - Posynomial dual geometric programming (`IsGPDualFeasible`, `gpDualObj`, `IsGPDualOpt`, `IsGPSlater`), weighted AM–GM weak duality (`gpDualObj_le_primalObj`), Slater strong duality and log-linear primal-dual optimality conditions (`exists_gpDualOpt_and_primalDualRel_of_isPrimalOpt`, `isPrimalOpt_and_isGPDualOpt_of_primalDualRel`), and closed-form solution and monotonicity of the parametric three-variable benchmark GP (`benchmarkGP`, `benchmarkOptVal`, `benchmarkPrimalSol`).
4. **Numerical Benchmark Cases I and II**:
   - Complete instantiation of the three-variable uncertain GP under triangular two-fold coefficients (Case I) and trapezoidal two-fold coefficients (Case II), closed-form algebraic formulas and rational bounds for all expected objective coefficients, verification of all eighteen confidence-level rows ($\gamma = 0.1, 0.2, \dots, 0.9$) of Tables 1 and 2 (`caseI_table1_all_rows`, `caseII_table2_all_rows`), and strict monotonicity of optimal expected objective values and primal coordinates with respect to $\gamma \in (0, 1)$ (`strictMonoOn_caseI_exactOptVal`, `strictMonoOn_caseII_exactOptVal`).

Five statement or calculation discrepancies identified in `arXiv:2302.01710v2`—together with formal counterexamples on genuine carriers and amended theorems—are documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section (`Reduction_of_Type-2_Uncertainty.tex`, `arXiv:2302.01710v2`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2.1 (Definitions 2.1–2.3, Theorem 2.1) | `Papers/arxiv_2302_01710/UncertaintySpace.lean` | `IsUncertainMeasure`, `selfDualize`, `uncertaintyDist`, `IsUncertaintyDist`, `isUncertaintyDist_iff`, `jumpToOneUD` |
| Section 2.2 & Section 3.1 (Definitions 2.7–2.10, Definition 3.1, Theorem 3.1) | `Papers/arxiv_2302_01710/UncertaintyRegularAndProduct.lean` | `IsRegularUD`, `invUD`, `measure_ge_eq_one_sub_uncertaintyDist`, `optimisticVal`, `pessimisticVal`, `expectedVal`, `IsGeneralizedUncertainMeasure`, `twoFoldUD`, `IsUncertainIndependent`, `productUncertainMeasure` |
| Section 2.1, Section 2.2 & Section 3.1 (Definitions 2.4–2.6, Definitions 2.11–2.12, Theorems 3.2–3.4) | `Papers/arxiv_2302_01710/SingleAndTwoFoldDistributions.lean` | `linearUD`, `triangularUD`, `trapezoidalUD`, `optimisticVal_of_*`, `pessimisticVal_of_*`, `expectedVal_of_*`, `triangularTwoFoldUD`, `trapezoidalTwoFoldUD`, `triTwoFoldRealization`, `traTwoFoldRealization` |
| Section 3.2 (Theorems 3.5–3.10, Figures 1–10) | `Papers/arxiv_2302_01710/TwoFoldReductions.lean` | `reducedTriOptUD`, `reducedTriPesUD`, `reducedTriExpUD`, `reducedTraOptUD`, `reducedTraPesUD`, `reducedTraExpUD`, `reducedTriOptInv`, `reducedTraOptInv` |
| Section 4 & Section 5 (Equations (5) & (8) expected coefficient integrals) | `Papers/arxiv_2302_01710/ReducedQuantileIntegrals.lean` | `integral_invUD_reducedTriOptUD`, `integral_invUD_reducedTriExpUD`, `integral_invUD_reducedTraOptUD`, `integral_invUD_reducedTraExpUD`, `reducedTriPesInv`, `reducedTraPesInv` |
| Section 4 (Equations (5)–(7), Section 4 Remark) & Section 5 parametric GP | `Papers/arxiv_2302_01710/GeometricProgrammingDuality.lean` | `IsGPDualFeasible`, `gpDualObj`, `IsGPDualOpt`, `IsGPSlater`, `gpDualObj_le_primalObj`, `exists_gpDualOpt_and_primalDualRel_of_isPrimalOpt`, `benchmarkGP`, `benchmarkOptVal`, `benchmarkPrimalSol` |
| Section 4 (Equations (1)–(5), Theorem 4.1) | `Papers/arxiv_2302_01710/UncertainGeometricProgramming.lean` | `chanceConstrained_le_iff_invUD`, `expectedVal_comp_eq_intervalIntegral_invUD`, `isChanceConstrainedOpt_iff_detQuantile_of_strictMono`, `detEquivalentGP`, `isUncertainGPOpt_iff_detEquivalentGP`, `exists_uncertainGP_of_reducedUDs` |
| Section 3.2 Examples 1 & 2 and Section 5 (Equations (8)–(12), Tables 1–2, Figures 11–12) | `Papers/arxiv_2302_01710/NumericalExamples.lean` | `example1_tri_*`, `example2_tra_*`, `exists_benchmarkUncertainGP`, `exists_caseI_uncertainGP`, `caseIRoundedGP`, `caseI_table1_all_rows`, `strictMonoOn_caseI_exactOptVal`, `exists_caseII_uncertainGP`, `caseIIExactGP`, `caseIIPrintedGP`, `caseII_table2_all_rows`, `strictMonoOn_caseII_exactOptVal` |
| Paper Umbrella | `Papers/arxiv_2302_01710/` | Re-exports all eight modules above |

# Lean 4 Formalization of Panov (`arXiv:2301.13292`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Evgeny Yu. Panov, *"On the structure of entropy solutions to the Riemann problem
for a degenerate nonlinear parabolic equation"* (`arXiv:2301.13292`, DOI
`10.1007/s10884-024-10361-y`, *Journal of Dynamics and Differential Equations*, 2024).

## Source & Attribution

- **Title**: *On the structure of entropy solutions to the Riemann problem for a degenerate nonlinear parabolic equation*
- **Author(s)**: Evgeny Yu. Panov
- **Copyright**: Copyright © 2024 Evgeny Yu. Panov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13292 (`arXiv:2301.13292v1`); DOI: https://doi.org/10.1007/s10884-024-10361-y; *Journal of Dynamics and Differential Equations*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all compiled definitions, intermediate constructions, jump conditions,
  coercivity and strict-convexity propositions, Figure 1 chord geometry (Section 1), the main
  variational equivalence (Theorem 1), and Remarks 1–2 from `NonltDiff.tex`, together with a
  reusable library module (`PaperLib.Probability.GaussianTail.IntervalLogConcavity`) proving
  univariate and bivariate Gaussian interval log-concavity (Lemma 1 and Corollary 1).
- **Formalization notes**: Two minor localized formula discrepancies in `NonltDiff.tex` (Section 4
  cluster partial derivative formula, lines 385–388, and Remark 1 Gaussian normalization constant,
  line 410) are formally disproved on genuine carriers and sharply repaired without affecting any
  downstream theorem; see [Formalization Notes](#formalization-notes).

## Module Map & Source Correspondence

Package modules: [`Papers/arxiv_2301_13292/`](Papers/arxiv_2301_13292/) (namespace
`Papers.arxiv_2301_13292`).

| Module | Source section / results | Key formalized declarations |
| :--- | :--- | :--- |
| [`PaperLib/Probability/GaussianTail/IntervalLogConcavity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/GaussianTail/IntervalLogConcavity.lean) | Sec. 3: Lemma 1, Corollary 1 | `ProbabilityTheory.strictConvexOn_neg_log_cdf_gaussianReal_sub`, `strictConvexOn_neg_log_cdf_gaussianReal`, `strictConvexOn_neg_log_gaussianQ`, `fderiv_fderiv_neg_log_cdf_gaussianReal_sub_pos` |
| [`Papers/arxiv_2301_13292/PiecewiseGaussian.lean`](Papers/arxiv_2301_13292/PiecewiseGaussian.lean) | Sec. 2 helper calculus | `pwConst`, `strictMono_ereal_gaussCDF`, `hasDerivAt_pieceGauss`, `hasDerivAt_deriv_pieceGauss`, `tendsto_integral_abs_monotone_initial` |
| [`Papers/arxiv_2301_13292/EntropySolution.lean`](Papers/arxiv_2301_13292/EntropySolution.lean) | Sec. 1: Eqs. (1)–(5), Definition 1; Sec. 2 scaling | `upperHalfPlanePi`, `advectiveFlux`, `diffusionPotential`, `IsParabolicEntropySolution`, `IsParabolicWeakSolution`, `IsParabolicEntropySolution.isParabolicWeakSolution`, `IsKruzkovParabolicReduction`, `isParabolicEntropySolution_iff_isKruzkovParabolicReduction`, `IsParabolicEntropySolution.classical_pde_on`, `IsParabolicEntropySolution.scale` |
| [`Papers/arxiv_2301_13292/RankineHugoniot.lean`](Papers/arxiv_2301_13292/RankineHugoniot.lean) | Sec. 1: Eqs. (6)–(8) | `IsParabolicEntropySolution.conservative_pde_on`, `parabolicWeak_jump_identity`, `diffFlux_jump_eq_zero_of_isParabolicWeakSolution`, `rankineHugoniot_of_isParabolicWeakSolution` |
| [`Papers/arxiv_2301_13292/OleinikCondition.lean`](Papers/arxiv_2301_13292/OleinikCondition.lean) | Sec. 1: Eqs. (9)–(12), Figure 1 | `diffusionPotential_eq_sides_along_curve`, `entropy_jump_ineq_of_isParabolicEntropySolution`, `oleinik_of_isParabolicEntropySolution`, `oleinik_rev_of_isParabolicEntropySolution`, `chord_normal_orthogonal`, `oleinik_chord_le`, `oleinik_rev_le_chord`, `burgers_shock_isParabolicEntropySolution`, `not_burgers_nonentropic_shock_isParabolicEntropySolution` |
| [`Papers/arxiv_2301_13292/RiemannAnsatz.lean`](Papers/arxiv_2301_13292/RiemannAnsatz.lean) | Sec. 2: Eq. (13) | `pwConstV`, `pwConstA`, `riemannDim`, `riemannBreak`, `extGaussCDF`, `IsAdmissibleRiemannVec`, `riemannAnsatz`, `riemannAnsatz_ode_of_mem_Ioo`, `riemannAnsatz_conservative_ode_of_mem_Ioo`, `tendsto_integral_abs_riemannAnsatz_sub_initial` |
| [`Papers/arxiv_2301_13292/RiemannJump.lean`](Papers/arxiv_2301_13292/RiemannJump.lean) | Sec. 2: Eqs. (14)–(24) | `riemannClusterLeftIdx`, `riemannLeftDiffDeriv`, `riemannRightDiffDeriv`, `diffFlux_jump_eq_zero`, `riemann_rankineHugoniot_iff`, `riemann_oleinik_iff`, `riemann_rankineHugoniot_pos_pos_iff`, `riemann_rankineHugoniot_pos_zero_iff`, `not_riemann_rankineHugoniot_pos_zero`, `riemann_rankineHugoniot_zero_pos_iff`, `riemann_rankineHugoniot_zero_zero_iff`, `continuousAt_deriv_riemannAnsatz_of_pos_eq` |
| [`Papers/arxiv_2301_13292/EntropyFunctional.lean`](Papers/arxiv_2301_13292/EntropyFunctional.lean) | Sec. 3: Eqs. (25)–(31), Proposition 1, Lemma 1, Corollary 1, Proposition 2 | `riemannCone`, `riemannOpenCone`, `riemannEntropy`, `contDiffOn_riemannEntropy`, `lem2_strictConvexOn_gaussInterval`, `cor1_strictConvexOn_neg_log_gaussCDF`, `isCompact_riemannEntropy_sublevel`, `fderiv_fderiv_riemannEntropy_pos`, `strictConvexOn_riemannEntropy`, `existsUnique_isMinOn_riemannEntropy`, `riemannEntropyMinimizer` |
| [`Papers/arxiv_2301_13292/ClusterOptimality.lean`](Papers/arxiv_2301_13292/ClusterOptimality.lean) | Sec. 4: Eqs. (32)–(34) | `feasibleDirCone`, `isMinOn_riemannEntropy_iff_fderiv_nonneg`, `sum_Ico_mul_nonneg_iff_sum_eq_zero_suffix_nonneg`, `IsMaximalCluster`, `riemannEntropyPartialDeriv_cluster_gt`, `riemannEntropyPartialDeriv_cluster_fst`, `sum_partialDeriv_cluster_eq`, `suffix_sum_partialDeriv_cluster_eq`, `isMinOn_riemannEntropy_iff_all_clusters_rh_oleinik`, `erratum_L388_counterexample` |
| [`Papers/arxiv_2301_13292/SelfSimilarReduction.lean`](Papers/arxiv_2301_13292/SelfSimilarReduction.lean) | Sec. 4 self-similar IBP | `riemannInit`, `riemannSelfSimilarSol`, `selfSimProfile`, `integral_selfSimilar_entropy_eq_oneDim`, `cluster_boundary_sum_nonneg`, `piecewise_ibp_Ioo` |
| [`Papers/arxiv_2301_13292/VariationalBackward.lean`](Papers/arxiv_2301_13292/VariationalBackward.lean) | Sec. 4: Theorem 1 (backward direction) | `isParabolicEntropySolution_riemannSelfSimilarSol_of_isMinOn` |
| [`Papers/arxiv_2301_13292/VariationalTheorem.lean`](Papers/arxiv_2301_13292/VariationalTheorem.lean) | Sec. 4: Theorem 1 (forward direction and full equivalence) | `isMinOn_of_isParabolicEntropySolution_riemannSelfSimilarSol`, `isParabolicEntropySolution_riemannSelfSimilarSol_iff_isMinOn`, `riemannSelfSimilarSol_minimizer_isParabolicEntropySolution`, `eq_riemannEntropyMinimizer_of_isParabolicEntropySolution`, `existsUnique_riemannSelfSimilarSol_isParabolicEntropySolution`, `mixedRiemann_n3_entropy_witness` |
| [`Papers/arxiv_2301_13292/ContinuumVariational.lean`](Papers/arxiv_2301_13292/ContinuumVariational.lean) | Sec. 4: Remark 1, Eqs. (35)–(37) | `riemannEntropyAlt`, `continuumEntropyRaw`, `continuumEntropy`, `continuumEntropyRaw_eq_continuumEntropy_add`, `erratum_L410_counterexample`, `tendsto_meshEntropyAlt_uniform`, `strictConvexOn_continuumEntropy`, `eulerLagrange_iff_continuumEntropy_critical`, `inverse_ode_iff_eulerLagrange` |
| [`Papers/arxiv_2301_13292/ConservationLawLimit.lean`](Papers/arxiv_2301_13292/ConservationLawLimit.lean) | Sec. 4: Remark 2 (`a = 0`) | `quadraticRiemannEntropy`, `riemannEntropy_zero_eq_quadraticRiemannEntropy`, `strictConvexOn_quadraticRiemannEntropy`, `existsUnique_isMinOn_quadraticRiemannEntropy`, `isKruzkovParabolicReduction_riemannSelfSimilarSol_iff_isMinOn`, `isKruzkovParabolicReduction_iff_isMinOn_quadratic`, `existsUnique_riemannSelfSimilarSol_isKruzkovParabolicReduction`, `burgers_shock_n2_kruzkov_witness`, `burgers_rarefaction_n2_kruzkov_witness` |

## Build & Verification

```bash
lake build PaperLib.Probability.GaussianTail.IntervalLogConcavity
lake exe runLinter --no-build PaperLib.Probability.GaussianTail.IntervalLogConcavity
lake exe module-system Papers.arxiv_2301_13292 PaperLib.Probability.GaussianTail.IntervalLogConcavity
lake exe axioms --module Papers.arxiv_2301_13292
lake exe axioms --module PaperLib.Probability.GaussianTail.IntervalLogConcavity
```

## Formalization Notes

Source paper: Evgeny Yu. Panov, *"On the structure of entropy solutions to the Riemann problem for
a degenerate nonlinear parabolic equation"*, `arXiv:2301.13292`,
[https://arxiv.org/abs/2301.13292](https://arxiv.org/abs/2301.13292), DOI:
[10.1007/s10884-024-10361-y](https://doi.org/10.1007/s10884-024-10361-y) (`NonltDiff.tex`).

Both discrepancies below are minor, localized, and cleanly repaired without affecting any
downstream theorem (Proposition 1, Lemma 1, Corollary 1, Proposition 2, Theorem 1, or
Remarks 1–2). Both counterexamples and sharp repairs are formalized under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Section 4 Cluster Partial Derivative Formula (`NonltDiff.tex:385–388`)

- **Source location**: `NonltDiff.tex`, Section 4, lines 385–388 (`arXiv:2301.13292`).
- **Discrepancy**: For a maximal coinciding breakpoint cluster $\xi_k = \dots = \xi_l = c$,
  line 385 restricts
  $$\frac{\partial E}{\partial \xi_i}(\bar\xi_0) = (u_i - u_{i-1})(\xi_i - v_{i-1})$$
  to strict interior indices $k < i < l$, and line 388 asserts
  $$\frac{\partial E}{\partial \xi_l}(\bar\xi_0) = A(u)'(c+).$$
  In fact, whenever $k < l$ (using the paper's 1-based indexing), the quadratic interval $(u_{l-1}, u_l)$ with $a_{l-1} = 0$ also depends on $\xi_l$, contributing $(u_l - u_{l-1})(\xi_l - v_{l-1})$ to $\partial E / \partial \xi_l$; moreover, when $k = l$, both the left-neighbor contribution and $A(u)'(c+)$ appear in $\partial E / \partial \xi_k$.
- **Formal counterexample** (`Papers/arxiv_2301_13292/ClusterOptimality.lean`):
  `Papers.arxiv_2301_13292.erratum_L388_counterexample` exhibits $n = 2$, $u_{\mathrm{node}} = (0, 1, 2)$, $v = (1, -1)$, $a = (0, 0)$, whose unique entropy minimizer is $\xi_0 = (0, 0)$ (maximal cluster $k = 1 < l = 2$ at $c = 0$). Here $A(u)'(0+) = 0$, whereas $\partial E / \partial \xi_2(\xi_0) = 1 \ne 0$.
- **Sharp repair and downstream preservation**:
  - `Papers.arxiv_2301_13292.riemannEntropyPartialDeriv_cluster_gt` establishes the exact formula
    $$\frac{\partial E}{\partial \xi_i}(\bar\xi) = (u_i - u_{i-1})(c - v_{i-1}) + \mathbf{1}_{i = l}\, A(u)'(c+)$$
    for all $k < i \le l$, and `Papers.arxiv_2301_13292.riemannEntropyPartialDeriv_cluster_fst` handles $i = k$ (including $k = l$).
  - When forming the cluster sum (`sum_partialDeriv_cluster_eq`) and suffix sums (`suffix_sum_partialDeriv_cluster_eq`), the missing $(u_l - u_{l-1})(c - v_{l-1})$ term pairs with the preceding terms so the total sum equals $\sum_{i=k'}^{l-1}(c - v_i)(u_{i+1} - u_i) + A(u)'(c+) - A(u)'(c-)$ and every suffix sum for $k < j \le l$ equals $\sum_{i=j-1}^{l-1}(c - v_i)(u_{i+1} - u_i) + A(u)'(c+)$. Consequently, the cluster optimality conditions (33)–(34) remain literally equivalent to the Rankine–Hugoniot and Oleinik jump conditions (21) and (24), and Theorem 1 holds unchanged.

---

### 2. Section 4, Remark 1: Gaussian Normalization Constant in $\ln(F'(z)\,\xi'(u))$ (`NonltDiff.tex:410`)

- **Source location**: `NonltDiff.tex`, Section 4, Remark 1, lines 406–414 (referencing Section 2, line 137; `arXiv:2301.13292`).
- **Discrepancy**: Section 2 (line 137) defines $F(z) = \frac{1}{\sqrt{2\pi}} \int_{-\infty}^z e^{-s^2/2}\,ds$, so $F'(z) = \frac{1}{\sqrt{2\pi}} e^{-z^2/2}$. In Remark 1 (line 410), the paper writes
  $$\ln\bigl(F'((\xi(u) - v(u))/a(u))\,\xi'(u)\bigr) = -\frac{(\xi(u) - v(u))^2}{2a^2(u)} + \ln \xi'(u),$$
  omitting the constant $-\frac{1}{2}\ln(2\pi)$ from $\ln F'(z)$. (The same $(2\pi)^{-1/2}$ normalization factor was omitted earlier in line 306 inside the proof of Lemma 1 without affecting any stated formula there.)
- **Formal counterexample** (`Papers/arxiv_2301_13292/ContinuumVariational.lean`):
  `Papers.arxiv_2301_13292.erratum_L410_counterexample` evaluates `continuumEntropyRaw` (the unnumbered continuum functional preceding Eq. (36)) and `continuumEntropy` (Eq. (36)) on $[\alpha, \beta] = [0, 1]$ with $v \equiv 0$, $a \equiv 1$, and $\xi = \mathrm{id}$, proving that they differ by $\frac{1}{2}\ln(2\pi) \ne 0$.
- **Sharp repair and downstream preservation**:
  `Papers.arxiv_2301_13292.continuumEntropyRaw_eq_continuumEntropy_add` proves the exact identity
  $$J_{\mathrm{raw}}(\xi) = J(\xi) + \frac{1}{2}\ln(2\pi)\int_\alpha^\beta a(u)^2\,du.$$
  Because this additive offset does not depend on $\xi$, mesh convergence (`tendsto_meshEntropyAlt_of_mesh_tendsto`), strict convexity (`strictConvexOn_continuumEntropy`), the first variation, and the Euler–Lagrange equation (Eq. (37), `eulerLagrange_iff_continuumEntropy_critical`, `inverse_ode_iff_eulerLagrange`) are unaffected.

# General Derivative-Free Optimization Methods under Global and Local Lipschitz Continuity of Gradients

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of *General Derivative-Free Optimization Methods under Global and Local Lipschitz Continuity of Gradients* (`arXiv:2311.16850v1`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

1. **Example 1, central finite difference at the origin** (`main.tex`, Section 3, line 395, `arXiv:2311.16850v1`):

   - **Note**: For the univariate $C^1$ function $f(x) = \frac{2}{3}\sqrt{x^3}$ ($x \ge 0$) and $f(x) = -\frac{2}{3}\sqrt{-x^3}$ ($x < 0$), line 395 states that the central finite difference from `\eqref{central}` at $x = 0$ evaluates to
     $$\mathcal{G}(0, \delta) = \frac{f(\delta) - f(-\delta)}{2\delta} = \frac{4\sqrt{\delta}}{3} \quad \text{for all } \delta > 0.$$
     Since $f(\delta) - f(-\delta) = \frac{4}{3}\delta\sqrt{\delta}$, dividing by $2\delta$ omits the factor of $1/2$ and gives $\frac{2\sqrt{\delta}}{3}$ rather than $\frac{4\sqrt{\delta}}{3}$. The qualitative conclusion of Example 1—that $\mathcal{G}(0,\delta)/\delta \to \infty$ as $\delta \downarrow 0$ and central finite differences fail to be a local gradient approximation of $\nabla f$—remains unchanged.
   - **Lean verification** (`Papers/arxiv_2311_16850/Approximations.lean`):
     - `cuspC1Example_centralFiniteDiff_zero` proves `centralFiniteDiff cuspC1Example 0 δ 0 = (2 / 3 : ℝ) * Real.sqrt δ` for every `δ > 0`.
     - `centralFiniteDiff_cuspC1Example_zero_ne_four_thirds` proves `centralFiniteDiff cuspC1Example 0 1 0 = 2 / 3` and `∀ {δ : ℝ}, 0 < δ → centralFiniteDiff cuspC1Example 0 δ 0 ≠ 4 * Real.sqrt δ / 3`.
     - `tendsto_norm_centralFiniteDiff_cuspC1Example_div` and `cuspC1Example_not_isLocalGradApprox_central` establish the repaired limit divergence and failure of `IsLocalGradApprox`.

## Source & Attribution

- **Title**: *General Derivative-Free Optimization Methods under Global and Local Lipschitz Continuity of Gradients*
- **Author(s)**: Pham Duy Khanh, Boris S. Mordukhovich, Dat Ba Tran
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.16850 (`arXiv:2311.16850v1`); arXiv math.OC (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions and theorems are stated on canonical Mathlib types (`EuclideanSpace ℝ (Fin n)`, Hilbert gradients `∇ f x`, `ContDiff ℝ 1`, `IsCompact`, `MapClusterPt`, `IsConnected`, `HasKLPropertyAt`, `HasKLExponentAt`, and `Matrix.Norms.L2Operator` / `Matrix.Norms.Operator`) and proved completely without `sorry`, `admit`, custom axioms, or megatheorems.
- All theoretical results from Sections 1–6 and the analytical objective properties of Section 7 (`leastSquaresObj`, `logResidualObj`, `rosenbrockObj`) are formalized, alongside joint intended-domain non-vacuity witnesses (`cylindricalQuad` and `quarticNorm`). The empirical MATLAB solver comparisons and simulation plots in Section 7 (`Figures 2–7`) are outside formal scope.
- **Domain guard for perturbation radii (`ν k > 0`)**: Definition 3.1 specifies gradient approximations on $\mathbb{R}^n \times (0, \infty)$, and finite differences divide by the radius $\delta$. Accordingly, `DFBRun` theorems in Section 5 (`DFB.lean`) and `GDFParams` in Section 6 (`LocalConvergence.lean`) assume `∀ k, 0 < ν k` rather than `0 ≤ ν k`.
- **Strengthened Corollary 6.4 rate statement**: In Section 6 (`dfb_local_rates_of_kl_exponent`), the rate statement establishes local convergence and R-linear / polynomial KL rates without taking `(∃ τBar > 0, ∀ᶠ k, τBar ≤ τ k)` as an extra hypothesis, deriving the stepsize lower bound directly from boundedness and finite stabilization (`DFBRun.eventually_C_and_tMin_eq`) as carried out in the preprint's proof.
- **Source statement discrepancy**: One numerical factor discrepancy in Example 1 (`main.tex`, line 395, `arXiv:2311.16850v1`) is documented and proved in Lean in `## Formalization Notes`.

## Module Map

| Preprint Section | Lean Module | Main Declarations |
| --- | --- | --- |
| Sections 1–2 (Preliminaries, KL, $C^{1,1}$ vs $C^{1,1}_L$) | [`Preliminaries.lean`](Papers/arxiv_2311_16850/Preliminaries.lean) | `IsC11With`, `IsC11`, `HasKLPropertyAt`, `HasKLExponentAt`, `desingularizingIntegral`, `tendsto_of_kl_descent`, `convergence_rate_of_kl_exponent`, `quarticNorm_isC11_not_isC11With` |
| Section 3 (Gradient Approximations & Finite Differences) | [`Approximations.lean`](Papers/arxiv_2311_16850/Approximations.lean) | `IsGlobalGradApprox`, `IsLocalGradApprox`, `forwardFiniteDiff`, `centralFiniteDiff`, `isGlobalGradApprox_forwardFiniteDiff`, `isLocalGradApprox_forwardFiniteDiff`, `cuspC1Example`, `centralFiniteDiff_cuspC1Example_zero_ne_four_thirds`, `cuspC1Example_not_isLocalGradApprox_forward` |
| Section 4 (Algorithm DFC for $C^{1,1}_L$) | [`DFC.lean`](Papers/arxiv_2311_16850/DFC.lean) | `DFCParams`, `dfcStepIndex`, `dfcRun`, `DFCRun`, `angle_condition_of_norm_sub_le`, `DFCRun.eventually_C_eq`, `DFCRun.tendsto_gradient_zero_or_atBot`, `DFCRun.tendsto_of_kl`, `DFCRun.rates_of_kl_exponent` |
| Section 5 (Algorithm DFB for $C^{1,1}$) | [`DFB.lean`](Papers/arxiv_2311_16850/DFB.lean) | `DFBParams`, `dfbStepIndex`, `dfbBacktrackStepsize`, `dfbRun`, `DFBRun`, `exists_pos_armijo_of_isC11_bounded`, `DFBRun.exists_pos_tau`, `DFBRun.tendsto_atBot_or_cluster_stationary`, `DFBRun.eventually_C_and_tMin_eq`, `DFBRun.tendsto_of_kl_of_bounded`, `DFBRun.rates_of_kl_exponent_of_bounded` |
| Section 6 (Local Convergence of GDF, DFC, and DFB) | [`LocalConvergence.lean`](Papers/arxiv_2311_16850/LocalConvergence.lean) | `GDFParams`, `gdfRun`, `GDFRun`, `gdf_local_convergence`, `gdf_local_rates_of_kl_exponent`, `dfc_local_convergence`, `dfc_local_rates_of_kl_exponent`, `dfb_local_convergence`, `dfb_local_rates_of_kl_exponent`, `example2_stepsize_counterexample` |
| Section 7 (Benchmark Classes & Joint Witnesses) | [`Benchmarks.lean`](Papers/arxiv_2311_16850/Benchmarks.lean) | `leastSquaresObj_isC11With`, `logResidualObj_isC11With`, `isC11_of_contDiff_two`, `rosenbrockObj_isC11`, `rosenbrockObj_not_isC11With`, `cylindricalQuad_dfc_joint_witness`, `cylindricalQuad_dfb_gdf_joint_witness`, `quarticNorm_dfb_joint_witness` |
| Umbrella Export | [`Papers/arxiv_2311_16850/`](Papers/arxiv_2311_16850/) | Re-exports all modules of the formalization |

# Regularization Properties of Dual Subgradient Flow (`arXiv:2305.06682`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Vassilis Apidopoulos, Cesare Molinari, Lorenzo Rosasco, and Silvia Villa,
*"Regularization properties of dual subgradient flow"* (`arXiv:2305.06682`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- [`Papers/arxiv_2305_06682/`](Papers/arxiv_2305_06682/): Root umbrella re-exporting all modules in `namespace Papers.arxiv_2305_06682`.
- [`Defs.lean`](Papers/arxiv_2305_06682/Defs.lean): Core definitions and standing assumptions (`IsProperConvexLsc`, `exactDual`, `inexactDual`, `bregmanDiv`, `lagrangian`, `IsPrimalDualSol`, `NoiseBound`, `HasDualChainRule`, `IsDualSubgradientFlowSol`, `IsTikhonovPath`, `tailAvg`).
- [`DualityAndTikhonov.lean`](Papers/arxiv_2305_06682/DualityAndTikhonov.lean): KKT optimality and qualification conditions (Section 3.1), saddle-point and Lagrangian gap characterizations (Section 3.3), strong-convexity Bregman lower bound (Section 3.4), and Tikhonov regularization rates (Theorem 3.2 / Appendix B).
- [`EnergyDissipation.lean`](Papers/arxiv_2305_06682/EnergyDissipation.lean): Bihari–LaSalle square-root integral lemma (Lemma A.1), dual subgradient flow uniqueness, and energy dissipation of the inexact dual objective (Proposition 4.1).
- [`FlowExistence.lean`](Papers/arxiv_2305_06682/FlowExistence.lean): Unconditional Hilbert-space Proposition 4.1 flow generation (`proposition_4_1_dualSubgradientFlow`) via `GradientFlow.existsUnique_brezis_subgradientFlow` (`PaperLib.Analysis.GradientFlow.HilbertBrezisFlow`), plus sharp measurable primal selection producing `IsDualSubgradientFlowSol` under `IsJointlySublevelBounded`, `IsSublevelBounded`, or `StrongConvexOn`.
- [`LyapunovAnalysis.lean`](Papers/arxiv_2305_06682/LyapunovAnalysis.lean): Dual trajectory distance and symmetrized Bregman divergence bounds (Lemma 4.1), Lyapunov energy functional `(14)`, and its absolute continuity and monotonicity (Proposition 4.2).
- [`MainRates.lean`](Papers/arxiv_2305_06682/MainRates.lean): Tail-averaged Jensen inequalities and trajectory-conditional rate lemmas (`IsDualSubgradientFlowSol.rates`, `.earlyStopping`, `.strongConvex_rates`, `.euclidean_rates`), plus `l1CompressedSensing_witness`.
- [`NonIntegrabilityCounterexample.lean`](Papers/arxiv_2305_06682/NonIntegrabilityCounterexample.lean): Sharp counterexample showing that local Bochner integrability of the primal selection `x` may fail without coercivity (`counterexample_no_integrable_primal_trajectory`).
- [`UnconditionalRates.lean`](Papers/arxiv_2305_06682/UnconditionalRates.lean): Unconditional Theorem 3.1, Corollary 3.1, Section 3.4, Euclidean, and Tikhonov (Theorem 3.2) instantiations with zero trajectory/path assumptions, plus concrete non-smooth $\ell_1$ and strongly convex quadratic trajectory witnesses.

Reusable Hilbert-space Brezis generation, Lipschitz regularity, subdifferential-domain invariance, minimal-selection differential inclusion, energy dissipation, and uniqueness theorems reside in `PaperLib.Analysis.GradientFlow.HilbertBrezisFlow`.

## Fidelity Table

| TeX Item (`RegDF.tex`) | TeX Label / Line | Lean Declaration (`Papers.arxiv_2305_06682`) | Module | Status | Axioms | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Assumption 2.1 | `\label{genass}` (L119) | `IsProperConvexLsc` | `Defs.lean` | Formalized | Standard Lean axioms | Generalized to real Hilbert spaces `H₁`, `H₂` |
| Dual problem & KKT | `\eqref{dualprobl}`, `\eqref{solutionKKT}` (L132–141) | `exactDual`, `IsPrimalDualSol` | `Defs.lean` | Formalized | Standard Lean axioms | Fenchel conjugate via `TauCeti.fenchelConjugate` |
| Assumption 2.2 | `\label{assumptionsolutions}` (L145) | `IsPrimalDualSol` | `Defs.lean` | Formalized | Standard Lean axioms | Existence of KKT primal–dual pair `(xbar, ybar)` |
| Assumption 2.3 | `\label{assumptiondelta}` (L152) | `NoiseBound` | `Defs.lean` | Formalized | Standard Lean axioms | Deterministic noise bound `0 ≤ δ`, `‖f^δ - f‖ ≤ δ` |
| Inexact dual & flow | `\eqref{dualflow}`, `\eqref{DGFP}` (L166–191) | `inexactDual`, `IsDualSubgradientFlowSol` | `Defs.lean`, `FlowExistence.lean` | Formalized | Standard Lean axioms | Coupled primal–dual differential inclusion with producer theorems |
| Assumption 3.1 | `\label{assumptionchainrule}` (L175) | `HasDualChainRule` | `Defs.lean` | Formalized | Standard Lean axioms | Subdifferential chain rule `∂[J⋆(-A* ·)] = -A ∂J⋆(-A* ·)` |
| Bregman divergence | `\eqref{def:bregman}` (L208) | `bregmanDiv`, `bregmanDiv_nonneg`, `bregmanDiv_symmetrized` | `Defs.lean` | Formalized | Standard Lean axioms | Subgradient Bregman divergence `D_J^u(x₁, x₂)` |
| Tail average | `\eqref{basiccor}` (L235) | `tailAvg` | `Defs.lean` | Formalized | Standard Lean axioms | `x̂(t) = (2 / t) • ∫_{t/2}^t x(s) ds` |
| Theorem 3.1 (Rates) | `\label{basiccor}` (L233–247, L649–715) | `dualSubgradientFlow_rates`, `dualSubgradientFlow_rates_of_sublevelBounded`, `dualSubgradientFlow_rates_and_earlyStopping`, `IsDualSubgradientFlowSol.rates` | `UnconditionalRates.lean`, `MainRates.lean` | Formalized | Standard Lean axioms | Unconditional trajectory existence + `\eqref{rateBregman}`, `\eqref{ratefeasibility}`, `\eqref{estimateDinverse}` for `t > 0` under joint sublevel-boundedness |
| Corollary 3.1 (Early stopping) | `\label{earlystop}` (L250–258) | `dualSubgradientFlow_earlyStopping`, `dualSubgradientFlow_euclidean_rates`, `IsDualSubgradientFlowSol.earlyStopping` | `UnconditionalRates.lean`, `MainRates.lean` | Formalized | Standard Lean axioms | Unconditional `O(δ)` rates at `t* = ‖y₀ - ybar‖ / δ` (`δ > 0`, `y₀ ≠ ybar`) |
| Section 3.1 (Qualification) | `\label{discass}` (L277–297) | `isPrimalDualSol_implies_isMin`, `isPrimalDualSol_of_dualMin_of_chainRule`, `isPrimalDualSol_of_primalMin_of_continuousAt` | `DualityAndTikhonov.lean` | Formalized | Standard Lean axioms | Primal/dual optimality and KKT lifting |
| Section 3.3 (Lagrangian & saddle point) | `\label{discussres}` (L315–351) | `lagrangian`, `isPrimalDualSol_iff_saddlePoint`, `bregmanDiv_eq_lagrangian_gap`, `isPrimalMin_of_bregmanDiv_eq_zero` | `DualityAndTikhonov.lean` | Formalized | Standard Lean axioms | Saddle-point equivalence and Lagrangian gap identity |
| Section 3.4 (Strong convexity) | Section 3.4 (L353–364) | `bregmanDiv_ge_of_strongConvexOn`, `dualSubgradientFlow_strongConvex_rates`, `quadratic_strongConvex_trajectory_witness`, `IsDualSubgradientFlowSol.strongConvex_rates` | `DualityAndTikhonov.lean`, `UnconditionalRates.lean`, `MainRates.lean` | Formalized | Standard Lean axioms | Unconditional quadratic primal error bound (coercivity inferred from strong convexity) |
| Theorem 3.2 (Tikhonov path) | `\label{teotikh}`, `\label{TYKgen}` (L365–416) | `exists_isTikhonovPath`, `tikhonov_rates_unconditional`, `tikhonov_optimal_parameter_unconditional`, `IsTikhonovPath`, `isTikhonovPath_iff_coupled`, `tikhonov_interpolated_bound`, `tikhonov_rates`, `tikhonov_optimal_parameter` | `UnconditionalRates.lean`, `DualityAndTikhonov.lean` | Formalized | Standard Lean axioms | Unconditional Tikhonov minimizer existence, explicit rates, and `s* = ‖ybar‖ / δ` |
| Proposition 4.1 (Flow existence & regularity) | `\label{propexistence}` (L466–477) | `proposition_4_1_dualSubgradientFlow`, `exists_isDualSubgradientFlowSol`, `dualSubgradientFlow_unique`, `IsDualSubgradientFlowSol.inexactDual_energy_dissipation` | `FlowExistence.lean`, `EnergyDissipation.lean` | Formalized | Standard Lean axioms | Brezis existence, Lipschitz regularity, domain invariance, uniqueness, and `d/dt D_δ(y(t)) = -‖A x(t) - f^δ‖²` a.e. |
| Lemma 4.1 (Dual distance & Bregman integral) | `\label{lemma bound y}` (L485–536) | `IsDualSubgradientFlowSol.dual_dist_and_symmetrized_bregman_le` | `LyapunovAnalysis.lean` | Formalized | Standard Lean axioms | Bounds `\eqref{boundy}` and `\eqref{boundDsym}` |
| Proposition 4.2 (Lyapunov monotonicity) | `\label{propVdecreasing}` (L541–646) | `lyapunovEnergy`, `IsDualSubgradientFlowSol.lyapunovEnergy_absolutelyContinuous_and_antitone` | `LyapunovAnalysis.lean` | Formalized | Standard Lean axioms | Absolute continuity and non-increasing property of `V(t)` |
| Lemma A.1 (Bihari–LaSalle integral inequality) | Appendix A (L790–840) | `bihari_sqrt_integral_le` | `EnergyDissipation.lean` | Formalized | Standard Lean axioms | Square-root integral comparison inequality |

## Formalization Notes

- **Local Bochner integrability and joint sublevel-boundedness (`RegDF.tex:233–247, 466–477`, `arXiv:2305.06682`)**: Proposition 4.1 (`\label{propexistence}`, `RegDF.tex:466–477`) holds unconditionally in arbitrary real Hilbert spaces `H₁`, `H₂` without coercivity (`Papers.arxiv_2305_06682.proposition_4_1_dualSubgradientFlow`, derived from `GradientFlow.existsUnique_brezis_subgradientFlow`). However, defining the tail average `tailAvg x t = (2 / t) • ∫_{t/2}^t x(s) ds` in Theorem 3.1 (`\label{basiccor}`, `RegDF.tex:233–247`) requires local Bochner integrability of the primal selection `x(t) ∈ ∂J⋆(-A* y(t))`. `Papers.arxiv_2305_06682.counterexample_no_integrable_primal_trajectory` constructs an explicit regularizer `J : ℝ² → EReal` (`0 ≤ J(x) ≤ ‖x‖^2 / 4`) and projection `A : ℝ² →L[ℝ] ℝ¹` satisfying all standing assumptions (`IsProperConvexLsc J`, `IsPrimalDualSol`, `NoiseBound`, `HasDualChainRule`, and nonempty `∂D_δ(y₀)`) for which no coupled trajectory `(x, y)` with locally Bochner-integrable `x` exists (`‖x(t)‖ ≥ c / (T₀ - t)` as `y(t) ↑ 0`). Adding finite-dimensionality and the sharp joint sublevel-boundedness assumption `IsJointlySublevelBounded J A` (implied automatically by `IsSublevelBounded J` or strong convexity `StrongConvexOn`) restores Borel measurable selection and local Bochner integrability (`Papers.arxiv_2305_06682.exists_isDualSubgradientFlowSol`), yielding unconditional instantiations of Theorem 3.1, Corollary 3.1, Section 3.4, and Theorem 3.2.
- **Time-domain positivity in Theorem 3.1 and Corollary 3.1 (`RegDF.tex:233–258`, `arXiv:2305.06682`)**: Where `RegDF.tex` writes $t \ge 0$ informally in formulas involving $1/t$ (Theorem 3.1 `\label{basiccor}`, `RegDF.tex:237`) and $t^* = \|y(0) - \bar{y}\| / \delta$ (Corollary 3.1 `\label{earlystop}`, `RegDF.tex:251`), the Lean statements explicitly require $0 < t$ (and $0 < \delta$, $y_0 \ne \bar{y}$ for $t^* > 0$) to avoid division by zero.

## Scope & Verification Notes

- All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) without custom axioms or `sorry`.
- The Hilbert-space formulation (`H₁`, `H₂`) generalizes the finite-dimensional Euclidean setting (`ℝ^p`, `ℝ^d`) of the paper (`dualSubgradientFlow_euclidean_rates` specializes the unconditional rates to `EuclideanSpace ℝ (Fin p)` and `EuclideanSpace ℝ (Fin d)`).
- `l1CompressedSensing_trajectory_witness`, `l1CompressedSensing_tikhonov_witness`, and `quadratic_strongConvex_trajectory_witness` confirm that all standing assumptions, chain-rule, coercivity, and initial-subdifferential hypotheses are jointly satisfied on non-smooth $\ell_1$ compressed-sensing and strongly convex quadratic problems, yielding concrete trajectories and Tikhonov paths.

## Source & Attribution

- **Title**: Regularization properties of dual subgradient flow
- **Authors / Creators**: Vassilis Apidopoulos, Cesare Molinari, Lorenzo Rosasco, Silvia Villa
- **Source**: `arXiv:2305.06682v1` (<https://arxiv.org/abs/2305.06682>, submitted 2023-05-11)
- **License**: CC0 1.0 Universal (Public Domain Dedication) — <https://creativecommons.org/publicdomain/zero/1.0/> (legal code: <https://creativecommons.org/publicdomain/zero/1.0/legalcode>)
- **Dedication & Warranty Notice**: To the extent possible under law, the authors have waived all copyright and related or neighboring rights to the source manuscript under CC0 1.0. The source work and this formalization are provided "as is", without warranty of any kind, and no endorsement by the original authors is implied.
- **Adaptation Notice**: This Lean 4 formalization and accompanying documentation are an AI-generated adaptation of the mathematical definitions, theorem statements, and proofs from `arXiv:2305.06682`.

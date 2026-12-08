# A Surrogate Data Assimilation Model for the Estimation of Dynamical System in a Limited Area

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Wei Kang, Liang Xu, and Hong Zhou, *A Surrogate Data Assimilation Model for the Estimation of Dynamical System in a Limited Area* (`arXiv:2307.07178v1`, `main_SurrogateDA_1.tex`).

## Formalization Notes

The following discrepancies were identified when formalizing the compiled text of Wei Kang, Liang Xu, and Hong Zhou, *A Surrogate Data Assimilation Model for the Estimation of Dynamical System in a Limited Area* (`arXiv:2307.07178v1`, `main_SurrogateDA_1.tex`):

1. **Repeated eigenvalues and eigenvector orthogonality in Theorem 1 (`\label{thm1}`, line 191) and Corollary 1 (`\label{corollary1}`, line 310)**
   - **Note**: In Theorem 1 and Corollary 1, the matrix $T \in \mathbb{R}^{n \times n}$ is specified only as a matrix whose $i$-th column is a unit eigenvector of the symmetric observability Gramian $G$ associated with eigenvalue $\sigma_i$ ($1 \le i \le n$), and the proof of Theorem 1 (line 237) uses $T^\top = T^{-1}$. While columns of $T$ are automatically pairwise orthogonal when all eigenvalues $\sigma_1, \dots, \sigma_n$ are distinct (`Papers.arxiv_2307_07178.isOrthonormalEigenbasis_of_injective`), when $G$ has repeated eigenvalues a matrix of unit eigenvectors need not have orthogonal columns, in which case the closed-form sums $\epsilon^2 \sum_{i=1}^n \bar w_i^2 / \sigma_i$ and $\sum_{i=1}^n \bar w_i^2 \min\{\epsilon^2 / \sigma_i, \delta^2\}$ can differ from the true QCQP maxima.
   - **Lean counterexamples**: `Papers.arxiv_2307_07178.thm1_nonorthogonal_unit_eigenvectors_counterexample` and `Papers.arxiv_2307_07178.corollary1_nonorthogonal_unit_eigenvectors_counterexample` in `Papers/arxiv_2307_07178/LinearObservability.lean` instantiate the standing linear-system assumptions on $n = m = 2$ with $A = I_2$, $H = I_2 \neq 0$, $W = [1, 0]$, $K = 1$, $\epsilon = 1$, and $\delta = 1$: then $G = 2 I_2$ has full rank $2$ and repeated eigenvalues $\sigma_1 = \sigma_2 = 2$, the invertible unit-eigenvector matrix $T = \begin{pmatrix} 1 & 3/5 \\ 0 & 4/5 \end{pmatrix}$ yields $17/25$ in both formulas, whereas the true QCQP maximum is $1/2$.
   - **Amended formalization**: Formulating $T$ via `Papers.arxiv_2307_07178.IsOrthonormalEigenbasis` ($T \in O(n)$ and $G T = T \operatorname{diag}(\sigma)$), or assuming distinct eigenvalues (`Function.Injective σ`), restores the exact formulas (`Papers.arxiv_2307_07178.isGreatest_qcqp_windowObsGramian`, `Papers.arxiv_2307_07178.isGreatest_indistinguishableErrorSqSet_thm1`, `Papers.arxiv_2307_07178.isGreatest_qcqp_windowObsGramian_of_injective`, and `Papers.arxiv_2307_07178.isGreatest_window_primary_qcqp`).

2. **Zero-eigenvalue division notation in Corollary 1 (`\label{eq_tilderho}`, line 314)**
   - **Note**: Equation `\label{eq_tilderho}` writes $\rho^2 = \sum_{i=1}^n \bar w_i^2 \min\{\epsilon^2 / \sigma_i, \delta^2\}$ for eigenvalues $\sigma_i \ge 0$ of $G$, where Section 2.2 explicitly covers singular Gramians having $\sigma_i = 0$ (line 266). Over $\mathbb{R}$, dividing by $\sigma_i = 0$ is undefined (and totalizes to $0$ in Lean, which would give $\min\{0, \delta^2\} = 0$ instead of $\delta^2$).
   - **Amended formalization**: Interpreting $\epsilon^2 / \sigma_i$ in $[0, \infty]$ (`ℝ≥0∞`) via `Papers.arxiv_2307_07178.clampedInvWeight` yields $\min\{\epsilon^2 / \sigma_i, \delta^2\} = \epsilon^2 / \max\{\sigma_i, \epsilon^2 / \delta^2\}$ for all $\sigma_i \ge 0$, evaluating to $\delta^2$ when $\sigma_i = 0$ (`Papers.arxiv_2307_07178.clampedInvWeight_zero`, `Papers.arxiv_2307_07178.clampedInvWeight_eq_div_modifiedEigenvalue`).

3. **Velocity symbol typo in the 1D shallow-water momentum equation (Section 5, line 651)**
   - **Note**: The second display equation of the 1D shallow water system on line 651 prints $\partial_t(uh) + \partial_x(v^2 h + \frac{1}{2} g h^2) = -g h \frac{dB}{dx}$ with $v^2 h$, whereas line 653 defines $u = u(t, x)$ as the flow velocity (and $v$ does not appear anywhere in Section 5).
   - **Amended formalization**: `Papers.arxiv_2307_07178.shallowWaterMomentumResidual` and `Papers.arxiv_2307_07178.shallowWaterFlux` in `Papers/arxiv_2307_07178/TsunamiPrediction.lean` use the physical flow velocity $u$ (and discharge $q = u h$).

## Source & Attribution

- **Title**: *A Surrogate Data Assimilation Model for the Estimation of Dynamical System in a Limited Area*
- **Author(s)**: Wei Kang, Liang Xu, Hong Zhou
- **Copyright**: Copyright © 2023 Wei Kang, Liang Xu, and Hong Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07178 (`arXiv:2307.07178v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, lemmas, theorems, corollaries, PDE/numerical-scheme operators, grid geometry results, and feedforward neural network architectures in Sections 1–5 of `arXiv:2307.07178v1` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms. Empirical neural-network training runs and Monte Carlo RMSE evaluations reported in Tables 2–3 and Section 5 are numerical experiments outside the scope of formal proof.

## Module Structure

| Source Section / Labels | Lean Module | Key Declarations (`Papers.arxiv_2307_07178.*`) |
|:--- |:--- |:--- |
| Section 2.1–2.2 & Section 4 line 701 | `Papers/arxiv_2307_07178/LinearObservability.lean` | `AreEpsIndistinguishable`, `IsStronglyObservable`, `windowObsGramian`, `isGreatest_indistinguishableErrorSqSet_iff_qcqp`, `iSup_indistinguishableErrorSqSet_eq_qcqp`, `isGreatest_qcqp_windowObsGramian`, `isGreatest_indistinguishableErrorSqSet_thm1`, `modifiedGramian`, `isGreatest_primary_qcqp`, `linearPrimaryObsRadius`, `linearPredictabilityRadius` |
| Section 2.3, Section 3 Def. 2, Section 4.1 line 472, Section 5 line 701 | `Papers/arxiv_2307_07178/NonlinearObservability.lean` | `IsNonlinearOrbitUpTo`, `AreNonlinearEpsIndistinguishable`, `empiricalObsGramian`, `posSemidef_empiricalObsGramian`, `empiricalObsGramian_linear_univ_eq`, `empiricalObsRadius`, `empiricalPredictabilityRadius`, `empiricalObsRadius_eq_of_decoupled`, `IsEffectiveSubspace`, `IsEffectiveRegion`, `OutperformsWorstIndistinguishable`, `IsInadequateEstimator` |
| Section 3–4 | `Papers/arxiv_2307_07178/BurgersDiscretization.lean` | `burgersResidualU`, `burgersResidualV`, `burgersNominalProfile`, `burgersFourierInit`, `fabricatedBoundary`, `sinusoidalBoundary`, `tanhBoundary`, `squareGridRegion`, `card_burgersEffectiveRegion50`, `posDef_implicitDiffusionMatrix`, `burgersSemiImplicitStep`, `burgersPeriodicStep_shiftGrid`, `stackedWindowObs`, `surrogateDAZeroANN`, `tsunamiSurrogateZeroANN`, `lipschitzWith_ann_realize_tanh` |
| Section 5 | `Papers/arxiv_2307_07178/TsunamiPrediction.lean` | `shallowWaterMassResidual`, `shallowWaterMomentumResidual`, `tsunamiSeabed`, `tsunamiLeftDepth`, `tsunamiLeftVelocity`, `tsunamiLeftDepth_pos`, `tsunami_benchmark_grid_and_sensor_identities`, `shallowWaterFlux`, `shallowWaterLaxFriedrichsStep`, `shallowWaterLaxFriedrichsStep_eq_stencil`, `sum_Icc_shallowWaterLaxFriedrichsStep_fst`, `tsunamiPredictabilityRadius` |
| Umbrella export | `Papers/arxiv_2307_07178/` | Re-exports all four modules in `namespace Papers.arxiv_2307_07178` |

## Formalization Notes & Notes

See `## Formalization Notes` for three formalization notes regarding repeated eigenvalues in Theorem 1 / Corollary 1, zero-eigenvalue division notation in Corollary 1, and a velocity symbol typo in the Section 5 momentum flux display equation.

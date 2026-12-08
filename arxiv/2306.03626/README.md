# Understanding Progressive Training Through the Framework of Randomized Coordinate Descent

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algorithms, lemmas, propositions, theorems, and corollaries in Rafał Szlendak, Elnur Gasanov, and Peter Richtárik, *Understanding Progressive Training Through the Framework of Randomized Coordinate Descent* (`arXiv:2306.03626v1`). All declarations are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Understanding Progressive Training Through the Framework of Randomized Coordinate Descent*
- **Author(s)**: Rafał Szlendak, Elnur Gasanov, Peter Richtárik
- **Copyright**: Copyright © 2023 Rafał Szlendak, Elnur Gasanov, Peter Richtárik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03626 (`arXiv:2306.03626v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

- **Missing square on the weighted gradient norm in Lemma 3 (`example_paper.tex:284,760`, `arXiv:2306.03626v1`)**: The displayed equality writes $\mathbb{E}[\|g(x)\|^2] = \|\nabla f(x)\|_{\mathbf{P}^{-1}}$ without the square on the $\mathbf{P}^{-1}$-weighted norm (whereas Definition 1 at `example_paper.tex:204` defines $\|v\|_{\mathbf{L}} := \sqrt{v^\top \mathbf{L} v}$ and Section D.1 at `example_paper.tex:933` writes $\|\nabla f(x)\|_{\mathbf{P}^{-1}}^2$).
  - **Counterexample (`Papers.arxiv_2306_03626.lem_secondMoment_unsquared_counterexample`)**: For $d = 1$, $f(x) = \frac{1}{2}x^2$ ($\mathbf{L} = I_1$, global minimizer $x^* = 0$), deterministic full-coordinate sketch $S^t = \{0\}$ ($\mathbf{P} = I_1$), and $x = 2$, we have $\mathbb{E}[\|g(x)\|^2] = 4 \neq 2 = \sqrt{\nabla f(x)^\top \mathbf{P}^{-1} \nabla f(x)} = \|\nabla f(x)\|_{\mathbf{P}^{-1}}$.
  - **Repaired statement (`Papers.arxiv_2306_03626.lem_secondMoment`)**: Formalizes the squared identity $\mathbb{E}[\|\mathbf{C}\nabla f(x)\|^2] = \|\nabla f(x)\|_{\mathbf{P}^{-1}}^2 \le 2 L_{\mathbf{P}}(f(x) - f^*)$ under `IsLowerBounded f fStar` (and `lem_secondMoment_of_isGlobalMin` at a global minimizer).
- **Permutation indexing convention in RPT (Definition 3, `example_paper.tex:335,395–396,425,434–438`, `arXiv:2306.03626v1`)**: Definition 3 defines $\mathbf{C}_i = \mathrm{Diag}((\xi^i_{\sigma_1})_{d_1}, \dots, (\xi^i_{\sigma_B})_{d_B})$ so block $b$ has rank $\sigma(b)$ and marginal probability $p_{\sigma(b)}$. The subsequent cost, upper-bound, and optimal-schedule formulas write $c_{\sigma_i}$ and $L_{\sigma_i}$ where $\sigma^{-1}$ (`σ.symm`) is intended when $\sigma$ is non-involutive; `Papers.arxiv_2306_03626.rpt_sigma_convention_counterexample` exhibits a 3-cycle where `σ` and `σ.symm` differ, and `Papers.arxiv_2306_03626.expected_rpt_step_cost_eq`, `rptComplexity_le_upperBound`, `lem_upperBound_le`, and `lem_upperBound_attained` use `σ.symm` consistently with Definition 3.
- **Minor index notation in Theorems 1, 4, and 5 (`arXiv:2306.03626v1`)**: Theorem 1 (`example_paper.tex:292`) writes $x^t$ on the left and $k$ on the right; Theorem 4 (`example_paper.tex:917`) writes $K$ for the horizon $T$; Theorem 5 (`example_paper.tex:960`) writes $1/t$ for $1/T$ in the ergodic average. Each is formalized with the consistent iteration index (`k` or `T`).

## Scope & Summary

- **Formalized content**: Every compiled definition, assumption, algorithm, lemma, proposition, theorem, and corollary in `example_paper.tex` (`arXiv:2306.03626v1`, Sections 1–4 and Appendices B–D) is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 5 contains numerical experiments (synthetic quadratics, ridge regression, and ResNet18 on CIFAR-10) rather than mathematical theorems, and Appendix A discusses limitations of prior bounds in Wang et al. (2022).
- **Shared mathematical definitions**: Matrix smoothness (`Optimization.IsMatrixSmooth`) and block-diagonal submatrix eigenvalue bounds (`Matrix.PosSemidef.maxEigenvalue_submatrix_le`, `Matrix.PosSemidef.maxEigenvalue_le_sum_submatrix`) are reused from `PaperLib/Optimization/FirstOrder/MatrixSmoothness.lean`; generic stochastic gradient smoothness/ABC conditions and SGD iterates (`Optimization.IsStochasticGradABC`, `Optimization.sgdIterates`, `Optimization.sgdIterates_memLp_and_descent`) are reused from `PaperLib/Optimization/FirstOrder/StochasticGradientABC.lean`; and scalar $L$-smoothness (`TauCeti.HasLipschitzGrad`) is reused from `PaperLib/Optimization/FirstOrder/Smoothness.lean`.

## Module Overview

| Module | Declarations (`Papers.arxiv_2306_03626.*`) | Paper Correspondence (`example_paper.tex`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2306_03626/Defs.lean` | `quadNormSq`, `IsStronglyConvexDiff`, `IsLowerBounded`, `IsGlobalMin`, `UnbiasedCoordSketch`, `keySmoothnessConst`, `skgdTrajectoryMeasure`, `skgdIterate`, `skgdDiscreteIterate` | Section 1.3 (Definition 1, Assumptions 1–4), Section 2.1–2.2 (Definition 2) |
| `Papers/arxiv_2306_03626/SkGD.lean` | `UnbiasedCoordSketch.expectedSketchSandwich`, `lem_key_quantity`, `lem_generalizedSmoothness`, `lem_secondMoment`, `lem_secondMoment_unsquared_counterexample`, `integral_skgd_step` | Section 2.2–2.3 (Lemmas 1–3), Appendix B.1–B.3 |
| `Papers/arxiv_2306_03626/Convergence.lean` | `existsUnique_globalMin_of_isStronglyConvexDiff`, `thm_rcdStronglyConvex`, `skgdErgodicAvg`, `thm_rcdConvex`, `thm_rcdConvex_complexity`, `expectedSmoothnessConst`, `skgdMinGradIterate`, `thm_rcdNonconvex_of_L_M`, `thm_rcdNonconvex`, `thm_rcdNonconvex_complexity`, `skgd_convergence_witness` | Section 2.3 (Theorems 1–3), Appendix B.4–B.5 |
| `Papers/arxiv_2306_03626/RPT.lean` | `BlockIndex`, `ptBlockGrad`, `ptEpochStep`, `progressiveTraining`, `blockSubmatrix`, `blockSmoothnessConst`, `ptStageWeight`, `ptSketchMatrix`, `ptStageProb`, `ptSketchMeasure`, `ptSketch`, `rptIterate`, `rpt_stronglyConvex`, `rpt_convex`, `rpt_nonconvex`, `rpt_sigma_convention_counterexample`, `rpt_convergence_witness` | Section 1.1 (Algorithm 1), Section 3 (Definition 3, Algorithm 2) |
| `Papers/arxiv_2306_03626/RPTOptimality.lean` | `rptExpectedStepCost`, `expected_rpt_step_cost_eq`, `rptComplexity`, `IsFeasiblePTSchedule`, `IsOptimalPTSchedule`, `lem_twoBounds`, `rptComplexity_le_upperBound`, `lem_upperBound_le`, `lem_upperBound_attained`, `exists_isOptimalPTSchedule`, `cor_optimal_complexity`, `rpt_optimal_complexity_witness` | Section 4 (Assumption 5, Problem (1), Lemmas 4–5, Corollary 1), Appendix B.6–B.7 |
| `Papers/arxiv_2306_03626/Tightness.lean` | `tightnessOffDiagBlock`, `tightnessBlockMatrix`, `prop_reachable_upper_bound_posDef`, `prop_reachable_upper_bound_maxEigenvalue`, `prop_reachable_upper_bound_witness_2x2`, `prop_reachable_upper_bound_witness_4x4` | Appendix C (Proposition 1) |
| `Papers/arxiv_2306_03626/GenericSGD.lean` | `skgdIterate_eq_sgdIterates`, `thm_generic_nonconvex`, `thm_generic_nonconvex_complexity`, `skgd_satisfies_ABC_A`, `skgd_satisfies_ABC_B`, `suboptimal_B_rate_ge_L_P`, `sgdErgodicAvg`, `thm_oldConvex`, `thm_rcdConvex_le_oldConvex_bound`, `generic_sgd_witness` | Appendix D (Assumption 6, Theorem 4, Section D.1, Theorem 5, Section D.2) |
| `Papers/arxiv_2306_03626/` | Public umbrella importing all modules above | Top-level entry point |

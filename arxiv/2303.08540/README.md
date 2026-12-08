# Automatic Scenario Generation for Efficient Solution of Robust Optimal Control Problems

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Marta Zagorowska, Paola Falugi, Edward O'Dwyer, and Eric C. Kerrigan
- **Title**: *Automatic scenario generation for efficient solution of robust optimal control
  problems*
- **Source**: `arXiv:2303.08540v3` (`mainArxiv.tex`, published in
  *International Journal of Robust and Nonlinear Control*, DOI `10.1002/rnc.7038`)

## Source & Attribution

- **Title**: *Automatic scenario generation for efficient solution of robust optimal control problems*
- **Author(s)**: Marta Zagorowska, Paola Falugi, Edward O'Dwyer, Eric C. Kerrigan
- **Copyright**: Copyright © 2023 Marta Zagorowska, Paola Falugi, Edward O'Dwyer, Eric C. Kerrigan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08540 (`arXiv:2303.08540v3`); DOI: https://doi.org/10.1002/rnc.7038; arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification Summary

- **Coverage**: All mathematical definitions, problem formulations, algorithms, theorems,
  remarks, and analytical examples of Sections 2, 3, and 4.1–4.2 of `arXiv:2303.08540v3` are
  formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero
  `sorry`s, together with the underlying mathematical models of the residential building
  (Section 4.3) and centrifugal compressor (Section 4.4) case studies (including $C^1$
  regularity, compactness of uncertainty sets, objective integrand, state bounds, and the
  $2^9 = 512$ extreme-vertex count).
- **Numerical benchmarks**: The empirical Julia/JuMP/Ipopt solver runs, computation timings, and
  500-scenario Monte Carlo validation plots reported in Sections 4.2–4.4 (Tables 1–2 and
  Figures 1–6) are numerical experiments and are not executed inside Lean.
- **Formalization discrepancies**: Three mathematical statement discrepancies in Section 3.3
  (Algorithm 2 stage indexing) and Section 3.4.2 (constraint-dropping convexity and dropped-set
  definition), along with minor indexing/notation clarifications in Section 3.5 and Sections
  4.1–4.2, are documented with compiling Lean counterexamples and repaired theorems under
  `## Formalization Notes` below.

## Mathematical Overview and Module Map

The reusable semi-infinite programming and discrete-time state-rollout theory (relaxed feasible
sets, Berge violation envelopes, minimax epigraph reformulations, exact and
$(\varepsilon, \delta)$-approximate Blankenship–Falk / Mitsos local reduction, convex
inactive-constraint dropping, and period-3 cycling) is imported from
`PaperLib.Optimization.SemiInfinite` (`Basic.lean` and `LocalReduction.lean`) and
`PaperLib.Optimization.Control.StateRollout`. All paper-specific declarations live inside
`namespace Papers.arxiv_2303_08540` and are re-exported by
[`Papers/arxiv_2303_08540/`](Papers/arxiv_2303_08540/):

| Paper section | Source results / equations | Lean module | Key declarations |
| :--- | :--- | :--- | :--- |
| Section 2.2: Carriers & problem data | Section 2, Eq. (3) | [`Defs.lean`](Papers/arxiv_2303_08540/Defs.lean) | `Vec`, `Scenario`, `PolicyParam`, `AugmentedParam`, `RobustControlProblem`, `IsC1Problem`, `IsCompactUncertainty` |
| Sections 2.2–2.3.1, 3.5: Rollout & BIBO | Eqs. (4)–(5), Assumption 2.1, Eq. (31) | [`Rollout.lean`](Papers/arxiv_2303_08540/Rollout.lean) | `rolloutStateHist`, `trajectorySet`, `rollout`, `mem_trajectorySet_iff_eq_rollout`, `IsC1Problem.hasUniformBoundedTrajectories`, `IsC1Problem.isBIBOBounded`, `horizonCost` |
| Sections 2.3.2–2.3.3: SIP & robust solutions | Theorem 2.1, Eqs. (8)–(13), Definitions 2.1–2.4 | [`ProblemFormulation.lean`](Papers/arxiv_2303_08540/ProblemFormulation.lean) | `IsLiftedOptimal`, `IsEpigraphOptimal`, `aggConstraint`, `toSemiInfiniteProgram`, `thm_mainResult_optimal_iff`, `thm_mainResult_previsedMax_optimal_iff`, `gMax`, `IsWorstCaseScenario`, `IsRobustSolution`, `IsRobustToScenarios` |
| Sections 3.1–3.4.1: Exact local reduction | Algorithms 1–2, Theorem 3.1, Remark 1 | [`LocalReduction.lean`](Papers/arxiv_2303_08540/LocalReduction.lean) | `IsExactLocalReductionSeq`, `isOptimal_of_gMax_nonpos`, `gMax_eq_decomposed_max`, `exists_isWorstCaseScenario_from_decomposed`, `thm_convergence`, `thm_convergence_approx`, `rem_boundedG`, `alg2_omitting_k0_counterexample` |
| Section 3.4.2: Constraint dropping | Theorem 3.2, Eqs. (20)–(23) | [`ConstraintDropping.lean`](Papers/arxiv_2303_08540/ConstraintDropping.lean) | `aggStageConstraint`, `gMaxNew`, `toCostIndepSIP`, `thm_cstrDropping`, `convexOn_evalAggStageConstraint_of_affine`, `thm_cstrDropping_setDef_discrepancy`, `cstrDropping_nonlinear_policy_counterexample` |
| Section 3.5.1: Inexact local reduction | Definition 3.1, Algorithm 3, Theorems 3.3–3.4 | [`InexactLocalReduction.lean`](Papers/arxiv_2303_08540/InexactLocalReduction.lean) | `AreSimilarScenarios`, `IsInexactLocalReductionSeq`, `IsC1Problem.thm_cstrSatisfaction`, `IsC1Problem.thm_cstrSatisfaction_posViolation`, `IsC1Problem.thm_cstrSatisfaction_horizonCost`, `IsC1Problem.thm_multipleScenarios` |
| Section 3.5.2: Probabilistic bounds | Theorem 3.5, Eqs. (45)–(55) | [`ProbabilisticBounds.lean`](Papers/arxiv_2303_08540/ProbabilisticBounds.lean) | `unitBallVolConst`, `volume_closedBall_eq_unitBallVolConst`, `constraintBall`, `uniformProb_eq_cond_real`, `sdiff_constraintBallUnion_eq_forall_gt`, `thm_dependenceOnH`, `thm_dependenceOnH_normalized`, `minScenarios_bound_iff` |
| Sections 4.1–4.2: Analytical examples | Section 4.1, Eqs. (56)–(61) | [`Examples.lean`](Papers/arxiv_2303_08540/Examples.lean) | `linearParametric_rollout_x`, `specialPoly`, `exists_unique_max_specialPoly_interior`, `interiorWorstCaseProblem_worstCase_in_interior`, `smoothSat`, `unstableSystemProblem`, `unstable_openLoop_tendsto_atTop` |
| Sections 4.3–4.4: Case-study models | Section 4.3 (building model, Table 1), Section 4.4 (centrifugal compressor model and constraints) | [`CaseStudies.lean`](Papers/arxiv_2303_08540/CaseStudies.lean) | `buildingProblem`, `buildingCaseA`, `buildingCaseB`, `compressorODE`, `contDiffOn_compressorODE`, `compressorStageIntegrand`, `compressorStateConstraints`, `card_compressorExtremeVertices` |

## Formalization Notes

1. **Stage-zero omission in parallel maximization decomposition (`mainArxiv.tex:365,387`, Algorithm 2, Section 3.3, `arXiv:2303.08540v3`)**:
   Section 2.3 defines stage constraints $g_k(x_k, u_k, w_k, d) \le 0$ for all $k = 0, \dots, N - 1$ (Eq. (6), lines 187, 214, 237), whereas Section 3.3 prose (line 365) states $n_g \cdot (N - 1) + 1$ subproblems and Algorithm 2 (line 387) loops over $k = 1, \dots, N - 1$, omitting stage $k = 0$.
   - *Counterexample*: `Papers.arxiv_2303_08540.alg2_omitting_k0_counterexample` in [`LocalReduction.lean`](Papers/arxiv_2303_08540/LocalReduction.lean), built on `Papers.arxiv_2303_08540.omitK0Problem` (a $C^1$ two-stage problem with compact nonempty uncertainty $\mathbb{W} = \mathbb{D} = [-1, 1]$), proves that at $\theta = (0, 0)$ the restricted maximum over the objective and stage $k = 1$ is $\le 0$ while the true worst-case violation is $G_{\max} = 2 > 0$ at $k = 0$.
   - *Repaired statement*: `Papers.arxiv_2303_08540.RobustControlProblem.gMax_eq_decomposed_max` and `Papers.arxiv_2303_08540.RobustControlProblem.exists_isWorstCaseScenario_from_decomposed` decompose $G_{\max}$ over all $1 + N \cdot n_g$ subproblems ($k \in \{0, \dots, N - 1\}$).

2. **Convexity in $(x_k, u_k)$ vs. convexity in $(\mathbf{q}, r)$ for constraint dropping (`mainArxiv.tex:466–481`, Theorem 3.2, Section 3.4.2, `arXiv:2303.08540v3`)**:
   Theorem 3.2 assumes strict convexity of $J_N(\cdot, \cdot)$, convexity of the aggregated stage constraint $G(\mathbf{x}^i, \mathbf{u}^i, \mathbf{w}^i, d^i) = \max_{h,k} e_h^T g_k(x_k^i, u_k^i, w_k^i, d^i)$ (Eq. (21)) in $(x_k^i, u_k^i)$, and convexity of $\mathbb{F}_{\mathrm{new}}$, and invokes Blankenship–Falk Theorems 2.2–2.4. Under nonlinear dynamics $f_k$ or nonlinear feedback policies $\pi_k$, convexity in $(x_k, u_k)$ does not imply convexity of $(\mathbf{q}, r) \mapsto G(\mathbf{z}(\mathbf{q}, r, \mathbf{w}, d), \mathbf{w}, d)$ in $(\mathbf{q}, r)$, and constraint dropping can cycle.
   - *Counterexample*: `Papers.arxiv_2303_08540.cstrDropping_nonlinear_policy_counterexample` in [`ConstraintDropping.lean`](Papers/arxiv_2303_08540/ConstraintDropping.lean), built on `Papers.arxiv_2303_08540.cstrDroppingCounterexample` (a $C^1$ one-stage problem with strictly convex quadratic cost $J_{\mathrm{new}}(\mathbf{q}, r) = q_0^2$, linear stage constraint $g_0$ in $(x_0, u_0)$, and smooth polynomial policy), proves a unique optimum at `cycEmbedQR 9` while Blankenship–Falk constraint dropping enters a period-3 cycle (`4, 6, 2, ...`).
   - *Repaired statement*: `Papers.arxiv_2303_08540.RobustControlProblem.thm_cstrDropping` assumes convexity of the rolled-out constraint in $(\mathbf{q}, r)$ on compact convex $\mathbb{F}_{\mathrm{new}}$, and `Papers.arxiv_2303_08540.RobustControlProblem.convexOn_evalAggStageConstraint_of_affine` proves that convexity in $(x_k, u_k)$ suffices when rollout is affine in $(\mathbf{q}, r)$.

3. **Envelope vs. pointwise definition of the dropped-scenario set $\mathbb{Z}_j$ (`mainArxiv.tex:475`, Theorem 3.2, Section 3.4.2, `arXiv:2303.08540v3`)**:
   Line 475 writes $\mathbb{Z}_j := \{(\mathbf{w}, d) \in \mathbb{H}_j \mid G_{\max,\mathrm{new}}(\mathbf{q}^j, r^j, \mathbb{H}_j) < 0\}$, using the supremum $G_{\max,\mathrm{new}}$ over $\mathbb{H}_j$ rather than pointwise evaluation at $(\mathbf{w}, d)$; whenever $\mathbb{H}_j$ contains an active scenario attaining $0$, this literal set is empty.
   - *Demonstration and formulation*: `Papers.arxiv_2303_08540.RobustControlProblem.thm_cstrDropping_setDef_discrepancy` in [`ConstraintDropping.lean`](Papers/arxiv_2303_08540/ConstraintDropping.lean) formalizes the strict inequality between the two sets, and `thm_cstrDropping` uses `Optimization.SemiInfiniteProgram.inactiveSet` (allowing any subset of pointwise strictly inactive scenarios to be dropped).

4. **Algorithm 3, Theorem 3.3, and 0-based indexing alignments (`mainArxiv.tex:510,528–537,565,631,859,872,886,896`, `arXiv:2303.08540v3`)**:
   - In Algorithm 3 (`mainArxiv.tex:528–537`), the pseudocode loop sequentially updates $\mathbb{H}_{j+1}$ inside `ForAll`, whereas the prose at line 510 specifies inserting $(\mathbf{w}^j, d^j)$ iff it is not similar to any scenario in $\mathbb{H}_j$; `IsInexactLocalReductionSeq` in [`InexactLocalReduction.lean`](Papers/arxiv_2303_08540/InexactLocalReduction.lean) formalizes line 510.
   - In Theorem 3.3 (`mainArxiv.tex:565`), the statement says "two identical scenarios" (meaning similar scenarios) and occasionally writes $d_k^i$ for constant $d^i$, and the proof at line 631 bounds $\|z_k^1 - z_k^2\|_2^2 \le 4\varsigma_z^2$ via finite-horizon BIBO boundedness `IsC1Problem.isBIBOBounded`.
   - In Section 4.1 (`mainArxiv.tex:859,872`), $x_{k+1} = (A+d)x_k + B u_k$ with $x_0 = 0$ and $u_0,\dots,u_4$ yields $\sum_{j=0}^4 u_{4-j}(-0.5+d)^j$ at $x_5$ (so `interiorWorstCaseProblem` uses $N = 5$ and $g_4 = f_4$); in Section 4.2 (`mainArxiv.tex:886,896`), $x_1 = 0.5$ is aligned to 0-based `x_0 = 0.5` alongside $\sum_{k=0}^{N-1} u_k^2$.

5. **Carriers, routine domain conditions, and non-vacuity**:
   - Finite-dimensional vectors and trajectories are modeled on Mathlib's Euclidean $\ell^2$ spaces (`EuclideanSpace ℝ (Fin n)`, `PiLp 2`, and `WithLp 2`).
   - Routine implicit domain conditions (such as $N > 0$ when dividing by $N$ in `AreSimilarScenarios`, $n_g > 0$, $\delta \ge 0$, $\overline{B}(c, \delta) \subseteq \mathbb{Q}_k$, and $0 < \mathrm{Vol}(\mathbb{Q}_k) < \infty$ in Section 3.5.2) are stated explicitly in Lean signatures.
   - Joint satisfiability of all main theorem hypotheses is witnessed unconditionally by `twoStageBenchmark` across [`ProblemFormulation.lean`](Papers/arxiv_2303_08540/ProblemFormulation.lean), [`ConstraintDropping.lean`](Papers/arxiv_2303_08540/ConstraintDropping.lean), [`InexactLocalReduction.lean`](Papers/arxiv_2303_08540/InexactLocalReduction.lean), and [`ProbabilisticBounds.lean`](Papers/arxiv_2303_08540/ProbabilisticBounds.lean), together with the Section 4 control models in [`Examples.lean`](Papers/arxiv_2303_08540/Examples.lean) and [`CaseStudies.lean`](Papers/arxiv_2303_08540/CaseStudies.lean).

## Building and Checking

From the repository root:

```bash
lake build
lake exe runLinter --no-build
```

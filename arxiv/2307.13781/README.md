# An Exact Algorithm for Optimization Problems with Inverse S-shaped Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, exact reformulations, Inner-Outer Approximation
(IOA) algorithm properties, facility location specialization, illustrative example, and cutting
plane outer-approximation method from `arXiv:2307.13781v1`, proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *An Exact Algorithm for Optimization Problems with Inverse S-shaped Function*
- **Author(s)**: Arka Das, Ankur Sinha, Sachin Jayaswal
- **Copyright**: Copyright © 2023 Arka Das, Ankur Sinha, Sachin Jayaswal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.13781 (`arXiv:2307.13781v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers every mathematical definition, formulation equivalence, theorem,
algorithmic correctness and global convergence property, application reduction, and worked example
in the compiled source `main.tex` (Sections 1–3, Section 4.1
cost-function families, and Appendices A–C), under standard Lean axioms with zero external axioms
or sorry placeholders:

- **Included**: inverse S-shaped functions and tangent extensions (`eq:fundef1`–`eq:fundef2`),
  original mixed-integer non-convex problem (`eq:origObj`–`eq:origConst5`), binary-indicator and
  Big-$M$ reformulations (`eq:origObj2`–`eq:origConst12`), Theorem 1 (`th:bigM`), concave
  inner-approximation LP (`eq:innerapproximation`), KKT strong duality
  (`eq:origConst16`–`eq:origConst22`), complementary-slackness Big-$M$ linearization
  (`eq:lin1`–`eq:lin3`), bilevel and single-level `Mod-S^c` formulations
  (`eq:origObj4`–`eq:origConst22`), CMIP convexity, compact-domain minimizer attainment across all
  formulations, Algorithm 1 (`IOAalgo`), Theorem 2 (`th:equal`), Theorem 3 (monotone nondecreasing
  lower bound, repaired strict improvement under uniqueness, and counterexample without
  uniqueness), inductive construction and unconditional global convergence with finite
  $\varepsilon$-stopping of Algorithm 1, Section 3 facility location reduction and convergence
  (`eq:origObj6`–`eq:origConstt7`), Section 4.1 Function Types 1, 2, and 3 (`eq:fundef4`,
  `eq:fundef5`, and cubic), Appendix B worked example (`eq:exorigObj`–`eq:excons24`), and Appendix
  C Kelley cutting-plane method (`Mod-S^c-Linear`, `CuttingPlaneAlgo`) with compact-domain
  attainment, asymptotic gap convergence `UB_C - LB_C → 0`, and finite $\varepsilon$-termination.
- **Out of scope (empirical)**: computational benchmark tables, CPLEX timing plots, and empirical
  managerial-insight experiments in Sections 4.2–4.3 and Appendices D–E.
- **Explicit conventions**: the standard MIP variable nonnegativity constraints $w_j \ge 0$,
  $p_j \ge 0$ (tacit in standard MIP/CPLEX formulations and used in the proof of Theorem 1 and
  Appendix B) and standing inverse S-shaped domain conditions ($0 \le e_j \le z_j^0 \le K_j$,
  nondecreasing nonnegative $\phi_j$ with $\phi_j(0) = 0$ when $e_j = 0$) are stated explicitly.

## Section-to-Module Map

All declarations live in `namespace Papers.arxiv_2307_13781`, exported via
`Papers/arxiv_2307_13781/`:

| Paper Section / Appendix | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| §1–§2 (`eq:origObj`–`eq:origConst5`, `eq:fundef1`–`eq:fundef2`) | `Papers/arxiv_2307_13781/InverseSShaped.lean` | `IsInverseSShaped`, `concaveExt`, `convexExt`, `concaveOn_concaveExt`, `convexOn_convexExt`, `InverseSProblem`, `InverseSProblem.origFeasible`, `InverseSProblem.origObj`, `InverseSProblem.IsOrigOptimal` |
| §2 (`eq:origObj2`–`eq:origConst12`), App. A Thm. 1 (`th:bigM`) | `Papers/arxiv_2307_13781/BigMReformulation.lean` | `BinaryPoint`, `BigMPoint`, `BigMProdFeasible`, `theorem_1_bigM0_acceptable`, `theorem_1_bigM1_acceptable`, `theorem_1_bigM0_tight`, `theorem_1_bigM1_tight`, `isBigMOptimal_iff_isOrigOptimal` |
| §2.1 (`eq:innerapproximation`, `eq:origConst16`–`eq:origConst22`, `eq:lin1`–`eq:lin3`) | `Papers/arxiv_2307_13781/InnerApproxKKT.lean` | `innerApproxFeasible`, `innerApproxVal`, `concaveOn_innerApproxVal`, `IsInnerApproxKKT`, `exists_isInnerApproxKKT`, `exists_innerApproxKKT_iff_optimal`, `IsCompSlackLinearized`, `exists_uniform_bigM2` |
| §2.1 (`eq:origObj4`–`eq:origConst22`, Alg. 1 `IOAalgo`), App. A Thms. 2–3 (`th:equal`) | `Papers/arxiv_2307_13781/IOAAlgorithm.lean` | `BilevelPoint`, `ModSCPoint`, `ModSCLinPoint`, `bilevelObj_image_eq_modSCObj_image`, `modSCLinSlice_convex`, `ioaGridSeq`, `IsIOASequence`, `theorem_2_equal_consecutive_solutions`, `theorem_3_lower_bound_monotone`, `theorem_3_lower_bound_strict_of_unique_opt`, `theorem_3_strict_counterexample` |
| App. C (`sec:cuttingPlane`, `eq:origConst23`–`eq:origConst26`, `CuttingPlaneAlgo`) | `Papers/arxiv_2307_13781/CuttingPlane.lean` | `IsConvexSubgrad`, `ModSCLinearPoint`, `modSCLinearFeasible`, `isKelleyCutFamily_cpCut`, `kelleyRelaxedSet_eq_modSCLinearFeasible`, `modSCLinear_relaxation_lower_bound`, `cuttingPlane_monotone_lb`, `cuttingPlane_exact_of_repeat` |
| §2, §2.1 (compactness & minimizer attainment) | `Papers/arxiv_2307_13781/CompactAttainment.lean` | `innerApproxVal_continuousOn`, `convexOn_univ_continuous_prod2`, `convexOn_univ_continuous_prod3`, `InverseSProblem.isCompact_origFeasible_of_bound`, `InverseSProblem.isCompact_origFeasible_of_convex`, `InverseSProblem.exists_isOrigOptimal`, `InverseSProblem.exists_isBilevelOptimal`, `InverseSProblem.exists_isModSCOptimal`, `InverseSProblem.exists_isModSCLinOptimal` |
| App. C (`Mod-S^c-Linear` attainment & cutting-plane convergence) | `Papers/arxiv_2307_13781/CuttingPlaneConvergence.lean` | `InverseSProblem.exists_isModSCLinearOptimal`, `InverseSProblem.exists_isModSCLinearOptimal_of_convex`, `InverseSProblem.exists_isKelleySeq_modSCLinear`, `InverseSProblem.cuttingPlane_gap_tendsto_zero`, `InverseSProblem.cuttingPlane_terminates_eps` |
| §2.1, §3 (Algorithm 1 inductive construction & global convergence) | `Papers/arxiv_2307_13781/AlgorithmConvergence.lean` | `InverseSProblem.ioaStep`, `InverseSProblem.ioaConstructSeq`, `InverseSProblem.exists_isIOASequence`, `innerApproxVal_sub_le_of_mem`, `InverseSProblem.ioa_gap_tendsto_zero`, `InverseSProblem.ioa_terminates_eps`, `InverseSProblem.theorem_2_unconditional`, `InverseSProblem.theorem_3_unconditional`, `InverseSProblem.algorithm_1_unconditional_convergence`, `FacilityLocationProblem.algorithm_1_unconditional_convergence` |
| §3 (`eq:origObj6`–`eq:origConstt7`), §4.1 (`eq:fundef4`, `eq:fundef5`, cubic), App. B (`eq:exorigObj`–`eq:excons24`) | `Papers/arxiv_2307_13781/FacilityAndExample.lean` | `FacilityLocationProblem`, `flp_reduction_equiv`, `costType1`, `isInverseSShaped_costType1`, `costType1_not_differentiableAt`, `costType2`, `isInverseSShaped_costType2`, `costType2_not_differentiableAt`, `costType3`, `isInverseSShaped_costType3`, `exProblem`, `exProblem_bigM0_eq`, `exProblem_bigM1_eq`, `exProblem_isOrigOptimal`, `exProblem_unique_opt` |
| Joint intended-domain & unconditional convergence witnesses | `Papers/arxiv_2307_13781/JointWitnesses.lean` | `exProblem_joint_theorem_1_and_2`, `strictImprove_joint_theorem_3`, `flpSample_isInverseSShaped`, `flpSample_feasible_nonempty`, `exProblem_unconditional_ioa_convergence`, `exProblem_unconditional_cuttingPlane`, `flpSample_unconditional_convergence` |

## Formalization Notes

Source version inspected: `main.tex` (`arXiv:2307.13781v1`, submitted
2023-07-25, CC BY 4.0). Only compiled text prior to `\end{document}` is formalized.

1. **Strict lower-bound improvement in Appendix A, Theorem 3 (`main.tex:887–893`)**:
   - **Statement nuance**: The third theorem in Appendix A (`main.tex:887–893`) states that if the
     optimal solution of `Mod-S^c` at iteration $c$ is not optimal for the original problem
     `eq:origObj`–`eq:origConst5`, then the lower bound strictly increases at iteration $c + 1$.
     The weak inequality $LB_c \le LB_{c+1}$ holds unconditionally. However, when `Mod-S^c` admits
     multiple optimal solutions, inserting $q^{\tau+c}$ into $S^c$ tightens the inner approximation
     at $q^{\tau+c}$ without raising it at an alternative optimal solution of `Mod-S^c` (such as
     one already lying on $S^c$), so `Mod-S^{c+1}` can attain the exact same optimal value
     $LB_{c+1} = LB_c$.
   - **Counterexample & repaired theorems**: `Papers.arxiv_2307_13781.theorem_3_strict_counterexample`
     (`Papers/arxiv_2307_13781/IOAAlgorithm.lean`) constructs a smooth cubic inverse S-shaped
     instance $\phi(z) = (z - 1)^3 + 1$ on $[0, 2]$ with linear objective and constraint where
     iteration $0$ has optimal `Mod-S^0` value $LB_0 = 0$ at suboptimal $(x, z) = (1/2, 1/2)$
     (original objective $5/8 > 0$) and iteration $1$ on $S^1 = \{0, 1/2, 2\}$ attains the same
     lower bound $LB_1 = 0$ at $(x, z) = (0, 0)$. The formalization proves both the unconditional
     monotone lower-bound property (`InverseSProblem.theorem_3_lower_bound_nondecreasing`,
     `InverseSProblem.theorem_3_lower_bound_monotone`) and the sharp repaired strict-improvement
     theorems when `Mod-S^c` has a unique optimal $z$-projection or $(x, y, z)$-projection
     (`InverseSProblem.theorem_3_lower_bound_strict_of_unique_opt`,
     `InverseSProblem.theorem_3_lower_bound_strict_of_unique_orig`, and unconditional
     `InverseSProblem.theorem_3_unconditional`), together with joint non-vacuity witness
     `Papers.arxiv_2307_13781.strictImprove_joint_theorem_3`.

2. **Iteration-1 inner-approximation evaluation in Appendix B (`main.tex:948–954, 980–981`)**:
   - **Calculation note**: For $\phi(x_1) = x_1^3 - 15 x_1^2 + 75 x_1$ on $[1, 7]$ with concave
     extension $g(x_1) = \phi^\cap(x_1)$ (`eq:exfundef1`) and initial grid $x_1 \in \{1, 7\}$,
     `main.tex:949` writes $g(1) = 1$, $g(7) = 125$ and `main.tex:980–981` reports an iteration-1
     `[EX1-1]` objective value (lower bound) of $-108.214$ at $(x_1, x_2) = (1.5, 4.5)$. Evaluating
     at $x_1 = 1$ gives $g(1) = 1^3 - 15 + 75 = 61 \neq 1$, and over the stated grid $S^1 = \{1, 7\}$
     the exact piecewise-linear inner approximation at $x_1 = 3/2$ is
     $\hat{\phi}^\cap(3/2 \mid \{1, 7\}) = 199/3$, yielding exact iteration-1 lower bound
     $199/3 - 135 = -206/3 \approx -68.667$. The reported value
     $-108.214 \approx -1515/14 = 375/14 - 135$ corresponds to using the grid $\{0, 7\}$ with
     $\phi^\cap(0) = 0$ and $\phi^\cap(7) = 125$. The reported global optimum
     $(x_1, x_2) = (3/2, 9/2)$ and optimal value $-423/8 = -52.875$ (`main.tex:981`) are exact.
   - **Lean verification**: Proved in `Papers/arxiv_2307_13781/FacilityAndExample.lean` via
     `exPhi_at_one`, `exProblem_iter1_exact_S17`, `exProblem_iter1_S07`,
     `exProblem_isOrigOptimal`, and `exProblem_unique_opt`.

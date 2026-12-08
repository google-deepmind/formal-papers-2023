# A Reduction Algorithm for Volterra Integral Equations (`arXiv:2301.08308v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *A Reduction Algorithm for Volterra Integral Equations* by Richard
Gustavson and Sarah Rosen (`arXiv:2301.08308v1`).

## Source & Attribution

- **Title**: *A Reduction Algorithm for Volterra Integral Equations*
- **Authors**: Richard Gustavson and Sarah Rosen (Department of Mathematics, Manhattan College,
  Riverdale, NY 10471, United States)
- **Copyright**: Copyright © 2023 Richard Gustavson and Sarah Rosen, retained under the license
  below.
- **Source**: https://arxiv.org/abs/2301.08308 (`arXiv:2301.08308v1`, 19 January 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original preprint is provided "as-is" and "as-available"
  without warranties or conditions of any kind, as set forth in Section 5 (Disclaimer of Warranties
  and Limitation of Liability) of CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2301_08308/`, the
  umbrella file `Papers/arxiv_2301_08308/`, and the accompanying `README.md` file are an
  AI-generated formalization adapted from `arXiv:2301.08308v1` by translating and formalizing its
  mathematical definitions, algorithm, worked examples, theorems, and proofs in Lean 4. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every mathematical definition, theorem, reduction procedure, and worked example in Sections 2–5 of
`arXiv:2301.08308v1` is formalized and proved inside `namespace Papers.arxiv_2301_08308` under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axiomatic
pillars or conditional conjecture assumptions.

- **Analytic Volterra operators and separable twists**: Volterra integral operators
  $P_K : C(\mathbb{R}, \mathbb{R}) \to_{\mathbb{R}} C(\mathbb{R}, \mathbb{R})$ are defined by real
  Bochner interval integration $P_K(f)(x) = \int_0^x K(x, t) f(t)\,dt$ for continuous kernels
  $K \in C(\mathbb{R} \times \mathbb{R}, \mathbb{R})$. Integration by parts establishes the
  weight-$0$ Rota–Baxter identity (`PaperLib.RingTheory.RotaBaxter.Basic`) for $I = P_1$, and
  separable kernels $K_\omega(x, t) = k_\omega(x) h_\omega(t)$ with nowhere-vanishing $k_\omega$
  satisfy the matching twisted Rota–Baxter identity with unit twists
  $\tau_\omega(x) = k_\omega(x) / k_\omega(0) \in C(\mathbb{R}, \mathbb{R})^\times$.
- **Decorated rooted trees, forests, and integral polynomials**: Finite rooted-tree notions
  (height, leaves, branching points, chains, descendant subtrees $T(v)$, and trunk subtrees
  $B(v)$) are formalized both on `SimpleGraph.IsTree` (`PaperLib.Combinatorics.SimpleGraph.RootedTree`)
  and on planar vertex-edge decorated rooted trees $\mathcal{E}(\Omega)$ (`DecoratedTree`) and
  multiset forests $\mathfrak{E}(\Omega)$ (`DecoratedForest`), together with grafting $\veebar$,
  extension $\Lambda_\omega$, bijection with syntactic monomial integral polynomials,
  operator-linear expressions, and terminal-branch invariants $E(T), N(T), D(T)$.
- **Termination and correctness of the reduction algorithm**: The reduction algorithm is formalized
  both as a nondeterministic rewrite relation `ReductionStep` at arbitrary maximum-height branching
  points (proved strongly normalizing via the explicit potential `forestPotential` and exact step
  dichotomies on $N(T)$ and $D(T)$) and as a deterministic recursive function `reduceForest`
  producing an equivalent branchless forest. This yields constructive operator-linear reductions both
  in place over a fixed separable kernel family with nowhere-vanishing first factors and
  unconditionally for every separable Volterra integral equation.

## Module Overview

All declarations below reside in `namespace Papers.arxiv_2301_08308`.

| Paper section (`arXiv:2301.08308v1`) | Module | Principal contents |
| :--- | :--- | :--- |
| Sections 2–4 (core definitions) | `Papers/arxiv_2301_08308/Defs.lean` | `IsTwistedRotaBaxterOp`, `IsMatchingTwistedRotaBaxter`, `DecoratedTree`, `DecoratedForest`, `IntegralExpr`, `IntegralExpr.IsChainExpr`, `IntegralExpr.IsOperatorLinear`, `MonomialIntegralPoly`, `VolterraEquation`. |
| Section 2 (Eqs. (3), (8), (9); Theorem 1) | `Papers/arxiv_2301_08308/VolterraOperator.lean` | `volterraOp`, `standardVolterraOp`, `standardVolterraRotaBaxter`, `fstKernel` counterexample `not_isRotaBaxterOperator_volterraOp_fstKernel`, separable kernels and benchmarks ($e^{-x+t}, \cos t, \sin(x-t), e^{xt}$), `separableTwist`, and Theorem 1 (`isMatchingTwistedRotaBaxter_volterraOp_separableKernel`, `isMatchingTwistedRotaBaxter_volterraOp_of_eq_mul`, `theorem1_matchingTwistedRotaBaxter_witness`). |
| Section 3 (rooted-tree graph theory) | `Papers/arxiv_2301_08308/RootedTreeGraph.lean` | `treeHeight`, `IsRootedLeaf`, `IsBranchingPoint`, `IsChainTree`, `descendantSubtree` ($T(v)$), `trunkSubtree` ($B(v)$), `DecoratedTree.positions`, `DecoratedTree.Vertex`, `DecoratedTree.toSimpleGraph`, `DecoratedTree.isTree_toSimpleGraph`. |
| Sections 2–4 ($\mathcal{E}(\Omega)$, $\mathfrak{E}(\Omega)$, $E, N, D$) | `Papers/arxiv_2301_08308/DecoratedTree.lean` | `DecoratedForest.graft`, `DecoratedForest.extend`, `DecoratedTree.equivMonomialIntegralPoly`, `toIntegralExpr`, `IntegralExpr.toForest`, `evalWith`, `eval`, `IntegralExpr.isBranchless_of_mem_toForest_of_isOperatorLinear`, `edgeCount`, `terminalBranchCount`, `terminalEdgeSum`. |
| Sections 2–3 (Theorem 3, Eq. (10)) | `Papers/arxiv_2301_08308/IntegralEquation.lean` | `VolterraEquation.eval`, `VolterraEquation.solutionSet`, `VolterraEquation.Equivalent`, `nolExampleEquation`, `olExampleEquation`, `productExampleEquation`, `ibpExampleEquation`, `DecoratedForest.ForestEquivalent`, Theorem 3 (`evalWith_wyeTree_eq`, `forestEquivalent_wyeTree`, `theorem3_wyeTree_witness`), `rewriteBranchPairLeft`, `rewriteBranchPairRight`, and `interior_threeBranch_eval_eq`. |
| Section 4 (branching positions & step invariants) | `Papers/arxiv_2301_08308/ReductionInvariants.lean` | `DecoratedTree.IsMaxBranchingPos`, `DecoratedTree.maxBranchingPos`, `DecoratedTree.terminalEdgeSum_replaceAt_of_hasBranchingPoint`, `(a)`/`(b)` step-invariant dichotomies (`invariant_lt_stepLeft`, `invariant_lt_stepRight`), and strict-inequality counterexample/repair (`not_forall_terminalEdgeSum_lt_edgeCount`, `terminalEdgeSum_le_edgeCount_of_wyeTree_witness`). |
| Section 5 (Theorem 5, Eq. (11)) | `Papers/arxiv_2301_08308/IteratedWye.lean` | `iteratedOpWrap`, `iteratedOpSeq`, `iteratedWyeTree`, `iteratedWyeForestRHS`, and Theorem 5 (`evalWith_iteratedWyeTree_eq`, `eval_iteratedWyeTree_eq`, `iteratedWye_operator_eq`, `forestEquivalent_iteratedWyeTree`, `theorem5_iteratedWye_witness`). |
| Section 2 (Theorem 2) & Section 4 (Algorithm 1, Theorem 4) | `Papers/arxiv_2301_08308/ReductionAlgorithm.lean` | `ReductionStep`, `treePotential`, `forestPotential`, `wellFounded_flip_reductionStep`, `reduceTree`, `reduceForest`, `isBranchless_of_mem_reduceForest`, `forestEquivalent_reduceForest`, `theorem4_reductionAlgorithm_witness`, and constructive Theorem 2 (`VolterraEquation.reduceSeparableOfNeZero`, `VolterraEquation.exists_sameKernel_equivalent_isOperatorLinear`, `VolterraEquation.exists_equivalent_isOperatorLinear_of_isSeparable`, `VolterraEquation.theorem2_vanishingFactor_witness`). |
| Section 5 (Examples 1–2) | `Papers/arxiv_2301_08308/ReductionExamples.lean` | Length-$2$ and length-$3$ iterated wye reductions (`exampleIteratedTwo*`, `exampleIteratedThree*`) and counterexamples/repairs for localized display slips (`not_exampleIteratedTwo_step1_misparenthesized_eq`, `exampleIteratedTwo_step1_operator_eq`, `not_exampleIteratedThree_omitted_a_eq`, `exampleIteratedThree_operator_eq`). |
| Section 5 (Examples 3–4: three-branch star & five-vertex nested tree) | `Papers/arxiv_2301_08308/ReductionExamplesMulti.lean` | Worked reductions and operator identities for the three-branch star tree (`exampleThreeBranch*`) and five-vertex nested branching tree (`exampleNestedFive*`). |
| Umbrella | `Papers/arxiv_2301_08308/` | Re-exports all ten modules above. |

## Formalization Notes

Three localized algebraic/notational slips in `arXiv:2301.08308v1` (`main.tex`) are refuted by counterexample theorems and paired with their sharp repairs inside `namespace Papers.arxiv_2301_08308`:

1. **Strict inequality $D(T) < E(F_0)$ in the proof of Theorem 4 (`main.tex:553`)**: While `main.tex:546` correctly states $D(T) \le E(F_0)$, line `553` writes $D(T) < E(F_0)$ for every tree $T$ in every iteration of Algorithm 1. For any branching wye tree such as $T = \mathrm{wyeTree}(0, 0, 0, (), ()) \in \mathcal{E}(\mathrm{Unit})$ and initial singleton forest $F_0 = \{T\}$, $T$ has a branching point and satisfies $D(T) = 2 = E(T) = E(F_0)$ at iteration $0$. Formalized via `Papers.arxiv_2301_08308.not_forall_terminalEdgeSum_lt_edgeCount` and `Papers.arxiv_2301_08308.not_forall_terminalEdgeSum_lt_forest_edgeCount`, alongside the sharp non-strict inequalities `Papers.arxiv_2301_08308.DecoratedTree.terminalEdgeSum_le_edgeCount`, `Papers.arxiv_2301_08308.terminalEdgeSum_le_edgeCount_of_wyeTree_witness`, and `Papers.arxiv_2301_08308.terminalEdgeSum_le_of_reflTransGen_reductionStep` ($D(T) \le E(F_0)$), which suffice for termination in `Papers.arxiv_2301_08308.wellFounded_flip_reductionStep`.
2. **Misplaced closing parenthesis in Example 1, Iteration 1 (`main.tex:629`)**: In the second term of the Iteration 1 integral representation of Example 1, the closing parenthesis is placed before $\left(\int_{\beta_2} g_2\right)$, yielding $+\tau_\alpha a \left(\int_{\beta_1} \tau_\alpha^{-1} g_1 \left(\int_\alpha f\right)\right)\left(\int_{\beta_2} g_2\right)$ instead of keeping $\int_{\beta_2} g_2$ inside the outer $\beta_1$-integral as in the accompanying tree diagram (`main.tex:613–623`) and Iteration 2 (`main.tex:672–673`). Formalized via `Papers.arxiv_2301_08308.not_exampleIteratedTwo_step1_misparenthesized_eq` (instantiated on $C(\mathbb{R}, \mathbb{R})$ with $k = h = a = f = g_1 = g_2 = 1$ at $x = 1$, where $1/2 \neq 2/3$) and the sharp identity `Papers.arxiv_2301_08308.exampleIteratedTwo_step1_operator_eq`.
3. **Omitted factor $a$ in Example 2, final integral representation (`main.tex:864`)**: In the fourth term of the final integral display of Example 2, the root factor $a$ is omitted, writing $+\tau_\alpha \int_{\beta_1} g_1 \cdots$ instead of $+\tau_\alpha a \int_{\beta_1} g_1 \cdots$ as in the Iteration 3 tree diagram (`main.tex:847`). Formalized via `Papers.arxiv_2301_08308.not_exampleIteratedThree_omitted_a_eq` (instantiated on $C(\mathbb{R}, \mathbb{R})$ with $k = h = f = g_1 = g_2 = g_3 = 1$, $a = 2$ at $x = 1$, where $2/24 \neq 1/24$) and the sharp four-term identity `Papers.arxiv_2301_08308.exampleIteratedThree_operator_eq`.

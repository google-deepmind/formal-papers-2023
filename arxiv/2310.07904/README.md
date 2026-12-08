# From Realizability Modulo Theories to Synthesis Modulo Theories Part 1: Dynamic approach

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the dynamic reactive synthesis modulo theories framework, equi-realizability
of Boolean abstractions, first-order existential `provider` queries and $\exists^*\forall^*$ static
abstraction checks, and every running example and execution trace from `arXiv:2310.07904`, proved
unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *From Realizability Modulo Theories to Synthesis Modulo Theories Part 1: Dynamic approach*
- **Author(s)**: Andoni Rodríguez, Cesar Sanchez
- **Copyright**: Copyright © 2023 Andoni Rodríguez, Cesar Sanchez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07904 (`arXiv:2310.07904v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live inside `namespace Papers.arxiv_2310_07904`, building directly on
`Cslib.ωSequence`, `Cslib.Automata.DA`, and Mathlib's `FirstOrder.Language`
(`Mathlib.ModelTheory.Syntax`, `Mathlib.ModelTheory.Semantics`,
`Mathlib.ModelTheory.Algebra.Ring.Basic`, `Mathlib.ModelTheory.Order`):

- `Papers/arxiv_2310_07904/LTL.lean`: Future Linear Temporal Logic (`LTLFormula`), infinite-trace
  satisfaction on `Cslib.ωSequence`, one-step temporal expansion identities, the trace
  substitution/abstraction transfer theorem (`LTLFormula.satisfies_map_iff`), and first-order
  $\mathrm{LTL}_{\mathcal{T}}$ (`LTLTFormula`).
- `Papers/arxiv_2310_07904/ReactiveGames.lean`: Causal Mealy reactive strategies
  (`ReactiveStrategy`), deterministic Mealy controllers extending `Cslib.Automata.DA`
  (`MealyMachine`), strategy-controller play equivalence (`isRealizable_iff_exists_mealy`), and
  Boolean / first-order realizability predicates.
- `Papers/arxiv_2310_07904/DynamicSynthesis.lean`: Boolean abstraction formulas (`phiLegal`,
  `choiceLTL`, `phiExtra`, `booleanize`), canonical finite exact abstraction with at most
  $2^{2^m}$ environment cells (`exists_exact_booleanAbstraction`), dynamic `ModelProvider` and
  controller composition (`dynamicController`), runtime query satisfiability
  (`dynamicController_query_satisfiable`), soundness of dynamic synthesis
  (`dynamicController_realizes`), full equi-realizability
  (`realizable_iff_booleanize_realizable`), and first-order existential `provider` queries
  (`providerQuery`) and $\exists^*\forall^*$ static abstraction construction
  (`isSoundAbstraction_iff_forall_reactionCheck`, `isSoundAbstraction_buildAllowedFromDecider`).
- `Papers/arxiv_2310_07904/RunningExamples.lean`: Ordered-ring first-order instantiation on
  $\mathbb{Z}$ and $\mathbb{R}$, realizability and unrealizability of $\square(y > x)$,
  $\varphi_{\mathcal{T}}$, and $\varphi_{\mathcal{T}}'$, exact/sound Booleanizations, end-to-end
  dynamic controller synthesis reproducing all five rows of Table 1 (`table1_execution_trace`),
  non-degenerate joint non-vacuity (`dynamicSynthesis_joint_nonvacuity`), and compiling
  counterexamples for the formalization notes below.
- `Papers/arxiv_2310_07904/`: Root umbrella module exporting the four components above.

## Source-to-Lean Correspondence

| Compiled source claim (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2310_07904.*`) |
| :--- | :--- |
| Reactive realizability and controller synthesis (`main.tex:388-415`) | `ReactiveStrategy`, `MealyMachine`, `IsRealizable`, `isRealizable_iff_exists_mealy`, `LTLTFormula.IsRealizable` |
| Equi-realizability of Boolean abstraction (`main.tex:405-410, 457-476`) | `booleanize`, `IsExactAbstraction`, `exists_exact_booleanAbstraction`, `realizable_iff_booleanize_realizable` |
| $\varphi_{\mathcal{T}}$ unrealizable over $\mathcal{T}_{\mathbb{Z}}$ (`main.tex:483-496`) | `phiT`, `phiT_unrealizable_int` |
| $\varphi_{\mathcal{T}}$ realizable over $\mathcal{T}_{\mathbb{R}}$ via $y = 1.5$ (`main.tex:497-498`) | `phiTRealController`, `phiT_realizable_real` |
| Booleanization $\varphi_{\mathbb{B}}$ of $\varphi_{\mathcal{T}}$ over $\mathbb{Z}$ (`main.tex:507-567`) | `partPhiT`, `allowedPhiT`, `isExactAbstraction_phiT_int`, `phiB_unrealizable` |
| $\Phi_{\mathcal{T}} = \square(y > x)$ over $\mathbb{Z}$ (`main.tex:587-589`) | `simpleGtSpec`, `simpleGtController_realizes_int`, `simpleGtSpec_realizable_int` |
| Dynamic `partitioner`–$\mathcal{M}^{\mathbb{B}}$–`provider` soundness & query satisfiability (`main.tex:591-626`) | `ModelProvider`, `dynamicController`, `dynamicController_query_satisfiable`, `dynamicController_realizes`, `LTLTFormula.dynamicController_realizes`, `LTLTFormula.dynamicController_providerQuery_realize` |
| $\varphi_{\mathcal{T}}'$ realizable over $\mathcal{T}_{\mathbb{Z}}$ via $y = 2$ (`main.tex:644-651`) | `phiTPrime`, `phiTPrime_realizable_int` |
| Dynamic synthesis & 5-step execution of $\varphi_{\mathcal{T}}'$ in Table 1 (`main.tex:653-714`) | `partPhiTPrime`, `allowedPhiTPrime`, `isSoundAbstraction_phiTPrime_int`, `boolControllerPhiTPrime_realizes`, `providerPhiTPrime`, `dynamicControllerPhiTPrime_realizes`, `table1_execution_trace` |
| Static $\exists^*\forall^*$ decidability & runtime existential queries (`main.tex:609-626, 752-754`) | `choiceFormula`, `providerQuery`, `reactionCheckSentence`, `existsForallCounterexampleSentence`, `isSoundAbstraction_iff_forall_reactionCheck`, `isSoundAbstraction_buildAllowedFromDecider` |

## Formalization Notes

1. **Globally modality around $\varphi''$ in the running-example Booleanizations (`main.tex:509, 654`, `arXiv:2310.07904`).**
   The motivating specifications are $\varphi_{\mathcal{T}} = \square(R_0 \wedge R_1)$ (`main.tex:483`)
   and $\varphi_{\mathcal{T}}' = \square(R_0 \wedge R_1')$ (`main.tex:645`), whereas the displayed
   Boolean abstractions at `main.tex:509` and `main.tex:654` write
   $\varphi'' \wedge \square(\varphi^{\textit{legal}} \to \varphi^{\textit{extra}})$ with
   $\varphi'' = (s_0 \to \Next s_1) \wedge (\neg s_0 \to s_2)$ (`main.tex:517-518, 656-657`) lacking
   the outer $\square$. Without $\square$ around $\varphi''$, the literal formula is realizable in
   Boolean LTL even under exact one-hot $\varphi^{\textit{legal}}$ (witnessed by the 2-state
   controller in `Papers.arxiv_2310_07904.literalPhiBWithoutAlways_realizable`), which would
   break equi-realizability with $\varphi_{\mathcal{T}}$ over $\mathbb{Z}$. Including the intended
   $\square \varphi''$ (`phiTTemplate`) restores equi-realizability and yields the unrealizability
   proof `Papers.arxiv_2310_07904.phiB_unrealizable`.

2. **Pairwise mutual exclusion in $\varphi^{\textit{legal}}$ (`main.tex:513-514`, `arXiv:2310.07904`).**
   The displayed formula
   $(e_0 \vee e_1 \vee e_2) \wedge (e_0 \to \neg(e_1 \wedge e_2)) \wedge (e_1 \to \neg(e_0 \wedge e_2)) \wedge (e_2 \to \neg(e_0 \wedge e_1))$
   excludes only the simultaneous truth of all three environment variables rather than every
   distinct pair $(e_i \to \neg e_j)$ ($i \ne j$). As verified by
   `Papers.arxiv_2310_07904.literalPhiLegalMainTex_allows_two_true`, the valuation
   `(true, true, false)` satisfies the printed formula while failing to represent a partition. Our
   `Papers.arxiv_2310_07904.phiLegal` formalizes exact pairwise mutual exclusion (one-hot
   encoding, characterized by `satisfies_phiLegal_iff`).

3. **Sound choice restriction on cell $e_0$ in $\varphi^{\textit{extra}'}$ (`main.tex:663`, `arXiv:2310.07904`).**
   For $\varphi_{\mathcal{T}}'$, `Papers.arxiv_2310_07904.choiceC3_satisfiable_at_zero_and_unsat_at_one`
   verifies that choice $c_3 = s_0 \wedge \neg s_1 \wedge \neg s_2$ is satisfiable at $x = 0$
   (via $y = 1$) but unsatisfiable at $x = 1$. Restricting the merged cell $e_0$ ($x < 2$) to
   $\{c_1, c_2\}$ yields a sound Boolean abstraction (`isSoundAbstraction_phiTPrime_int`) that
   suffices for the dynamic synthesis soundness proof (`dynamicControllerPhiTPrime_realizes`).

4. **Step 1 walkthrough substitution value and missing PDF figure (`main.tex:631, 679-690`, `arXiv:2310.07904`).**
   In the prose walkthrough of Table 1 Step 1, `main.tex:679` states input $x = 4$ (matching
   Table 1, `main.tex:702`), whereas `main.tex:686-689` illustrates substitution with
   $[x \leftarrow 5]$; both values lie in partition $e_1$ ($x \ge 2$) and admit the model $y = 2$,
   and `Papers.arxiv_2310_07904.table1_execution_trace` verifies all five rows of Table 1
   (`[4, 4, 1, 0, 2]`). Figure 1 (`figures/architecture.pdf`, `main.tex:631`) is not included in
   the source archive; the four-stage runtime pipeline described in Section 3 (`main.tex:591-626`)
   is formalized directly via `dynamicController`.

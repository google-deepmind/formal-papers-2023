# Proof Generation for CDCL Solvers Using Gauss–Jordan Elimination

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical foundations, data structures, proof-generation
algorithms, and benchmark characterizations in Mate Soos and Randal E. Bryant, *Proof Generation for
CDCL Solvers Using Gauss-Jordan Elimination* (`arXiv:2304.04292`), proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of `Mathlib` and
`CslibFrontier`.

## Source & Attribution

- **Title**: *Proof Generation for CDCL Solvers Using Gauss-Jordan Elimination*
- **Author(s)**: Mate Soos, Randal E. Bryant
- **Copyright**: Copyright © 2023 Mate Soos, Randal E. Bryant (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.04292 (`arXiv:2304.04292v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Overview

All declarations live in `namespace Papers.arxiv_2304_04292` and are exported via the root module
`Papers/arxiv_2304_04292/`:

| Module | Paper sections (`main.tex`) | Main contents |
| :--- | :--- | :--- |
| `Parity.lean` | §1, §2, §2.2 (Eq. (1), ll. 157–163, 395–435, 478–496) | Parity constraints, pairwise sums `P₁ ⊕ P₂`, subset sums `Σ(S)`, exact `2^(k-1)` clausal encoding (`CNF.parityOnEq`), consistent traces, conflict and unit-propagation reason clauses. |
| `ShadowMatrix.lean` | §1, §2.3 (ll. 178–181, 497–564) | Augmented binary matrices over `ZMod 2`, mirrored row swaps/sums on `(parity, shadow)`, origin reconstruction `parity = shadow * M₀`, shadowed Gauss–Jordan elimination, completeness over `𝔽₂`, and Section 2.3 worked example. |
| `BDD.lean` | §1.2, §2.1 (ll. 256–325, 445–476) | Ordered and Reduced BDD (OBDD / ROBDD) primitives (`bddGetStep`, `bddNonterminalCount`, `BDDNodesOrdered`, `BDDNodesReachable`, `IsROBDD`) on `Cslib.BranchingPrograms.BranchingProgram`. |
| `ParityBDD.lean` | §1.2, §2.4 (Fig. 1, ll. 256–325, 599–615) | Exact `2k - 1`-nonterminal ROBDD `parityBDD`, universal OBDD lower bound `2k - 1` under every strict total order, Figure 1 verification, and sum vs. conjunction ROBDD size bounds. |
| `ExtProof.lean` | §1.2, §1.3, §2.1, §2.4 (ll. 325–335, 376–390, 445–476, 617–626) | Extended clausal proof checker layered on `Cslib.Logic.PL.CNF.propagateHints`, blocked/RAT soundness of BDD Tseitin/ITE clauses, refutation soundness, `Cslib.Logic.PL.CNF.checkLRAT` bridge, and stateful `ProofState`. |
| `TrustedBDD.lean` | §2.1 (ll. 445–476) | Trusted BDDs (`TBDD`), bottom-up BDD encoding (`encodeBDD`), semantic soundness (`TBDD.eval_eq_true_of_sat`), leaf-zero (`Ṫ₀`) refutation, constructive RUP implication prover and `tbddUpgrade`, and single-RUP `tbddJustifyClause`. |
| `TBDDConjunction.lean` | §2.1 (ll. 462–465) | Ordered Cartesian-product conjunction BDD (`andBDD`) and constructive proof-generating `tbddConjunction`. |
| `ParityProofGen.lean` | §2.2, §2.4 (ll. 478–496, 583–626) | Ordered `clauseBDD` and single-RUP `tbddOfClause`, `tbddInitialParity` from `2^(k-1)` clauses, single-RUP conflict/unit-prop reason justification, pairwise `tbddParitySum`, optimal greedy minimum-`|var P_a ∆ var P_b|` scheduler, end-to-end Gauss–Jordan + `TBDD` reason justification and refutation, and concrete 3-variable refutation witness. |
| `Benchmarks.lean` | §3.1, §3.2 (ll. 650–671, 717–753) | Urquhart / Tseitin graph parity formulas (recalling `Cslib.Logic.PL.ParitySystem.tseitin` and `CNF.tseitinFormula`), all-vertex sum cancellation to `0 = 1`, and Learning Parity with Noise (LPN) properties and threshold witnesses. |

## Paper-to-Lean Declaration Map

| Source claim (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2304_04292.*`) |
| :--- | :--- |
| Parity constraints & Eq. (1) (`eqn:parity`, ll. 157–163) | `satisfiesParity`, `emptyParity`, `infeasibleParity`, `satisfiesParity_empty`, `not_satisfiesParity_infeasible` |
| Pairwise & subset parity sums `Σ(S)` (ll. 400–409, 510–512) | `paritySum`, `subsetParitySum`, `satisfiesParity_paritySum`, `subsetParitySum_symmDiff`, `satisfiesParity_subsetParitySum` |
| `k`-way parity clausal encoding has `2^(k-1)` clauses (ll. 482–486) | `eval_parityOnEq_iff`, `length_parityOnEq_eq_two_pow_pred`, `exclude_mem_parityOnEq` |
| Parity conflicts, unit propagation & reason clauses (ll. 416–434) | `IsParityConflict`, `conflictReasonClause`, `conflictReasonClause_sound`, `IsParityUnitProp`, `unitPropReasonClause`, `unitPropReasonClause_sound`, `unitProp_implies_literal` |
| Exact `2k - 1` parity ROBDD & minimality for any ordering (Fig. 1, ll. 256–325) | `parityBDD`, `nonterminalCount_parityBDD`, `eval_parityBDD`, `isOrderedBy_parityBDD`, `isROBDD_parityBDD`, `parity_obdd_nonterminalCount_ge`, `figParityBDD_spec` |
| BDD Tseitin/ITE clauses are blocked / valid RAT steps (ll. 325–331, 642) | `iteDefHH`, `iteDefLH`, `iteDefHL`, `iteDefLL`, `eval_iteDef_iff`, `sinkDef_isBlocked`, `iteDef_isBlocked_sequence` |
| Hinted RUP / extended clausal proof soundness & LRAT bridge (ll. 376–390, 455–458) | `checkExtRefutation`, `not_satisfiable_of_checkExtRefutation`, `checkLRAT_of_rupRefutation` |
| Trusted BDDs (`TBDD`): soundness, `Ṫ₀` refutation, conjunction, upgrade, clause justification (ll. 445–476) | `TBDD`, `TBDD.eval_eq_true_of_sat`, `TBDD.refute_of_leafZero`, `tbddConjunction`, `tbddUpgrade`, `tbddJustifyClause`, `tbddJustifyClause_single_rup` |
| Initial parity constraint justification from `2^(k-1)` clauses (ll. 478–496) | `clauseBDD`, `tbddOfClause`, `tbddInitialParity` |
| Shadow matrix invariant, completeness over `𝔽₂`, and §2.3 Example (ll. 178–181, 497–564) | `ShadowedMatrix`, `shadow_invariant_applyRowOps`, `parityEquation_row_eq_subsetParitySum`, `unsat_iff_exists_infeasible_row_reduceVars`, `infeasible_origin_certificate`, `example_applyRowOps_eq`, `example_row1_reconstruct`, `example_row2_reconstruct` |
| Pairwise TBDD sum, greedy `|var P_a ∆ var P_b|` policy, single-RUP reason justification, and end-to-end refutation (ll. 583–626) | `tbddParitySum`, `selectMinSymmDiffPair`, `selectMinSymmDiffPair_spec`, `tbddGreedySumList`, `tbddJustifyConflictReason`, `tbddJustifyConflictReason_single_rup`, `tbddJustifyUnitPropReason`, `tbddJustifyUnitPropReason_single_rup`, `endToEnd_gaussJordan_reason_justification`, `endToEnd_gaussJordan_tbdd_refutation`, `triangle_endToEnd_tbdd_refutation` |
| Binary parity-sum BDD size `O(k_a + k_b)` & binary-conjunction ROBDD upper bound (ll. 599–605) | `paritySum_bdd_nonterminalCount_le`, `robdd_parityConj_nonterminalCount_le`, `robdd_parityConj_nonterminalCount_le_sum`, `not_quadratic_robdd_parityConj` |
| Urquhart / Tseitin graph parity formulas (ll. 650–671) | `urquhartParitySystem`, `urquhartFormula`, `not_holds_urquhart`, `not_satisfiable_urquhartFormula`, `satisfiable_urquhartFormula_iff`, `card_vertices_mem_incidence_eq_two`, `subsetParitySum_urquhart_univ`, `urquhart_gaussJordan_exists_infeasible_row`, `triangle_odd_urquhart_unsat`, `triangle_even_urquhart_sat` |
| Learning Parity with Noise (LPN) & corruption threshold (ll. 717–753) | `LPNInstance`, `lpn_subsetParitySum_ne_infeasible`, `lpn_paritySystem_satisfiable`, `lpn_satisfiableWithThreshold_iff`, `lpn_target_uncorrupted_count`, `lpn_uncorrupted_count_ne_n_sub_k`, `lpn_target_satisfies_atMost_k`, `lpn_target_fails_atMost_pred_k`, `lpn_unsat_atMost_pred_k_of_min_distance`, `exists_lpn_unsat_atMost_pred_k`, `exists_lpn_sat_atMost_pred_k` |

## Upstream Libraries Reused

This formalization directly reuses canonical carriers and theorems from `CslibFrontier` and
`Mathlib` without duplicating them:

- `CslibFrontier.Foundations.Data.BitString.Parity`: `Cslib.parityOn`, `parityOn_symmDiff`,
  `parityOn_insert`, `parityOn_union_of_disjoint`, `card_filter_parityOn_eq`
- `CslibFrontier.Logics.Propositional.CNF` & `CNF.Parity` & `CNF.LRAT`: `Literal`, `Clause`, `CNF`,
  `Clause.exclude`, `CNF.parityOnEq`, `CNF.propagateHints`, `CNF.propagateWith_cons_of_forall_ne`,
  `CNF.eval_of_propagateHints`, `CNF.false_of_propagateHints`, `CNF.checkLRAT`
- `CslibFrontier.Logics.Propositional.ParitySystem`, `Tseitin`, & `ParitySystem.Tseitin`:
  `ParityEquation`, `ParitySystem`, `ParitySystem.tseitin`, `CNF.tseitinFormula`,
  `ParitySystem.not_holds_tseitin`, `CNF.not_satisfiable_tseitinFormula`,
  `CNF.satisfiable_tseitinFormula_iff`
- `CslibFrontier.Foundations.LinearAlgebra.Matrix.GaussJordan`: `Matrix.GaussJordan.eliminate`,
  `pivotRow`, `stage`, `reduceUpTo`, `reduce`, `exists_pivot_of_reduce_ne_zero`
- `CslibFrontier.Computability.BranchingProgram.Basic`: `Cslib.BranchingPrograms.BranchingProgram`,
  `BranchingProgram.Nodes`, `BranchingProgram.Step`
- `Mathlib`: `ZMod 2`, `Matrix`, `Finset`, `Sym2`, `IsStrictTotalOrder`

## Formalization Notes

Three minor prose discrepancies in the compiled preprint (`main.tex`,
`arXiv:2304.04292`) were identified and verified during formalization:

1. **ROBDD size of the conjunction of two parity constraints (`main.tex:599-602`)**: The preprint
   remarks that *"The BDD representation **w** of the conjunction of constraints $P_a$ and $P_b$ can
   be of size $\Theta(k_a \cdot k_b)$, where $k_a$ and $k_b$ are the number of nonzero coefficients
   in $P_a$ and $P_b$, respectively."* While the unreduced product construction has
   $O(k_a \cdot k_b)$ pairs, any **reduced** ordered BDD (ROBDD) for $P_a \land P_b$ under any
   strict total variable ordering tracks at most $2 \times 2 = 4$ prefix-parity states at each
   variable level, and hence contains at most $4 \cdot |\mathrm{var}(P_a) \cup \mathrm{var}(P_b)|
   \le 4(k_a + k_b)$ nonterminal nodes. We prove this linear ROBDD upper bound in
   `Papers.arxiv_2304_04292.robdd_parityConj_nonterminalCount_le` and
   `Papers.arxiv_2304_04292.robdd_parityConj_nonterminalCount_le_sum`, formally refute the
   quadratic lower-bound growth statement for ROBDDs in
   `Papers.arxiv_2304_04292.not_quadratic_robdd_parityConj`, and provide a concrete ROBDD
   non-vacuity witness in `Papers.arxiv_2304_04292.parityConj_robdd_nonvacuous`. Note that the
   subsequent observation at `main.tex:604-605` (repeated unprojected conjunctions of $r$ parity
   constraints grow exponentially as $2^r$, whereas upgrading after each pairwise sum keeps every
   intermediate parity BDD linear) remains completely sound.
2. **Row index in the Section 2.3 worked example (`main.tex:558`)**: In the commentary below
   matrices $M_1$ and $S_1$, the preprint writes *"Notice that $S_1$'s 2nd row now reads $1\,1\,0$,
   i.e. $M_1$'s 1st row can be reconstructed via $P_1 \oplus P_2$."* Here *"1st row"* is a slip for
   *"2nd row"*: row 2 of $M_1$ equals $P_1 \oplus P_2$ (`example_row1_reconstruct`), whereas row 1
   of $M_1$ equals $P_1 \neq P_1 \oplus P_2$ (`example_row0_ne_sum12`).
3. **Uncorrupted constraint count in Section 3.2 (`main.tex:742`)**: Describing an LPN instance with
   $n$ solution variables, $m$ parity constraints, and $k$ corrupted equations, the preprint writes
   *"a subset of $n - k$ of the constraints will be satisfied when the solution variables are set to
   the target solution and with their associated corruption variables $r_i$ set to 0"*. The exact
   number of uncorrupted constraints is $m - k$ (in the experiments $m = 2n$). This exact count is
   proved in `Papers.arxiv_2304_04292.lpn_target_uncorrupted_count`, and the $n - k$ formula is
   disproved for $n = 2, m = 4, k = 1$ (where $m - k = 3 \neq 1 = n - k$) in
   `Papers.arxiv_2304_04292.lpn_uncorrupted_count_ne_n_sub_k` (witnessed by
   `Papers.arxiv_2304_04292.exists_lpn_unsat_atMost_pred_k`).

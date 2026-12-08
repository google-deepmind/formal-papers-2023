# Verification Of Partial Quantifier Elimination (`arXiv:2303.14928`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Eugene Goldberg, *"Verification Of Partial Quantifier
Elimination"* (`arXiv:2303.14928`), proved unconditionally under standard Lean axioms with zero
`sorry`s.

## Source & Attribution

- **Title**: *Verification Of Partial Quantifier Elimination*
- **Author(s)**: Eugene Goldberg
- **Copyright**: Copyright © 2023 Eugene Goldberg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14928 (`arXiv:2303.14928v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Upstream Reuse

Every mathematical definition (Definitions 1–11), Example 1, Propositions 1–3, the `ChkRed` and
`VerPQE` verification algorithms (including shortened plugging clauses `PlugCls` and the exact
`|H| + |G|` SAT-check complexity bound in the removable-only case of Subsection 3.3), and the
Section 5 background theorem on variable boundary points and resolution proofs are formalized
inside `namespace Papers.arxiv_2303_14928` and re-exported by `Papers/arxiv_2303_14928/`.
Section 4 reports empirical Minisat timing tables on HWMCC-13 circuits and random formulas and
contains no additional mathematical theorems beyond the invariance of `Y`-unremovable boundary
points proved in `isUnremovableBoundaryPoint_union_iff`.

The formalization builds directly on canonical `CslibFrontier` propositional logic carriers:

- `Cslib.Logic.PL.Literal`, `Cslib.Logic.PL.Clause`, `Cslib.Logic.PL.CNF`
  (`CslibFrontier.Logics.Propositional.CNF`)
- `Cslib.Logic.PL.ClauseSet`, `Cslib.Logic.PL.ClauseSet.Sat`, `Cslib.Logic.PL.CNF.toClauseSet`,
  `Cslib.Logic.PL.ClauseSet.toCNF` (`CslibFrontier.Logics.Propositional.ClauseSet.Basic`)
- `Cslib.BitString.PartialAssignment`, `.fill`, `.Agrees`, `.Extends`, `.assign`, `.unassign`
  (`CslibFrontier.Foundations.Data.BitString.PartialAssignment`)
- `Cslib.Logic.PL.QBF`, `QBF.exs`, `QBF.ofCNF`, `QBF.eval`, `QBF.freeVars`
  (`CslibFrontier.Logics.Propositional.QBF`)
- `Cslib.Logic.PL.CNF.restrictBy`, `Cslib.Logic.PL.CNF.IsProof`, `Cslib.Logic.PL.Clause.resolvent`
  (`CslibFrontier.Logics.Propositional.Resolution.Proof`)

## Modules

- `Papers/arxiv_2303_14928/Basic.lean`: Definitions 1–9 (CNF clause sets, variable sets, partial
  and full assignments, satisfaction/falsification, cofactors, quantified clauses, formula
  equivalence, clause redundancy, and PQE/QE solutions) plus bridges to `CNF.restrictBy` and `QBF`.
- `Papers/arxiv_2303_14928/BoundaryPoints.lean`: Propositions 1–3, Definitions 10–11, SAT-check
  characterization of implication, blocking clauses and removability/unremovability theorems,
  invariance of `Y`-unremovable boundary points under `F ∧ H`, and the Section 5 resolution
  theorem.
- `Papers/arxiv_2303_14928/VerPQE.lean`: computable branching SAT solver `findModelList` /
  `findModel`, soundness of shortened plugging clauses (`PlugCls`), well-founded `ChkRed` and
  `VerPQE` algorithms with soundness, completeness, and SAT-call bounds (including the exact
  `|H| + |G|` theorem for formulas with no `Y`-unremovable `G`-boundary points).
- `Papers/arxiv_2303_14928/Examples.lean`: Example 1 (`exmp:pqe_exmp`), unconditional
  joint-hypothesis non-vacuity witnesses, removable-only `|H| + |G|` witness, hypothesis-sharpness
  witnesses for Proposition 2, and Section 5 witness.
- `Papers/arxiv_2303_14928/`: root re-export module.

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2303_14928.*`) |
| :--- | :--- |
| Definition 1 (`def:cnf`, L334–343): literals, clauses, CNF as set of clauses | `SetClause`, `Formula` (abbrevs over `Cslib.Logic.PL.Literal`, `Cslib.Logic.PL.ClauseSet`), `Satisfiable`, `Implies` |
| Definition 2 (`def:vars`, L350–354): `Vars(F)` and `Vars(∃ X [F]) = Vars(F) \ X` | `clauseVars`, `formulaVars`, `PEFormula.freeVars`, `PEFormula.freeVars_ex` |
| Definition 3 (L360–368): partial/full assignment, `Vars(q)`, `q ⊆ r` | `IsAssignmentOn`, `IsFullAssignmentOn`, `assignedVars`, `restrictAssignment`, `extends_iff_assignedVars` |
| Definition 4 (L373–377): satisfied/falsified literals, clauses, formulas | `LiteralSat`, `LiteralFalsified`, `ClauseSat`, `ClauseFalsified`, `FormulaSat`, `FormulaFalsified` |
| Definition 5 (`def:cofactor`, L383–393): clause and formula cofactors | `clauseCofactor`, `formulaCofactor`, `PEFormula.cofactor`, `sat_formulaCofactor_iff`, `toClauseSet_restrictBy_eq_formulaCofactor` |
| Definition 6 (`def:Xcls`, L400–404): quantified clause | `IsQuantifiedClause`, `isQuantifiedClause_iff` |
| Definition 7 (`def:formula-equiv`, L411–419): equivalence `G ≡ H` | `PEFormula.Equiv`, `PEFormula.equiv_iff_eval`, `PEFormula.eval_toQBF_eq_true_iff` |
| Definition 8 (`def:red_cls`, L425–430): redundant clauses in `∃ X [F]` | `IsRedundant`, `IsRedundantWith`, `isRedundantWith_iff_isRedundant_union` |
| Definition 9 (`def:pqe_prob`, L437–445): PQE and QE solutions | `IsPQESolution`, `IsQESolution`, `isQESolution_iff` |
| Remark 1 (L449–452): every clause of `G` is quantified | `disjoint_of_forall_isQuantifiedClause`, `notMem_of_isQuantifiedClause` |
| Example 1 (`exmp:pqe_exmp`, L456–467): `H = y₁` solves PQE on 4-clause `F` | `ex1F`, `ex1G`, `ex1X`, `ex1Y`, `ex1H`, `ex1_isPQESolution`, `ex1_has_removable_boundaryPoint`, `ex1_has_unremovable_boundaryPoint`, `ex1_joint_nonvacuity` |
| Proposition 1 (`prop:sol_impl`, L472–477, proof L829–845): `F ⇒ H` | `implies_of_isPQESolution`, `and_ex_equiv_ex_of_isPQESolution` |
| Proposition 2 (`prop:main`, L491–500, proof L849–896): PQE iff `F ⇒ H` and redundancy | `isPQESolution_iff`, `implies_iff_forall_not_satisfiable_union_negClause`, `prop2_sharpness_quantified_H` |
| Definition 10 (`def:bnd_pnt`, L512–518): `G`-boundary point | `IsBoundaryPointOn`, `IsBoundaryPoint`, `isBoundaryPointOn_singleton_iff` |
| Definition 11 (`def:two_kinds_bp`, L530–538): `Y`-removable / `Y`-unremovable | `IsYRemovable`, `IsYUnremovable`, `isYUnremovable_iff_exSat` |
| Removability remarks (L543–555): eliminating removable vs. unremovable points | `blockingClause`, `exists_clause_eliminating_removable_boundaryPoint`, `not_implies_of_unremovable_boundaryPoint` |
| Proposition 3 (`prop:form_red`, L560–565, proof L900–931): redundancy iff all boundary points unremovable | `isRedundant_iff_forall_boundaryPointOn_unremovable`, `isRedundant_iff_forall_boundaryPoint_unremovable`, `isRedundantWith_iff_forall_boundaryPointOn_unremovable` |
| Section 3.1 (`VerPQE`, L580–602): two-part PQE verifier | `checkImpliesList`, `checkRedListWith`, `verPQEWith`, `verPQE`, `isRedundant_insert_iff`, `verPQEWith_fst_eq_true_iff`, `verPQE_eq_true_iff` |
| Section 3.2 (`ChkRed` & `PlugCls`, L606–648): plugging-clause redundancy loop | `findModelList`, `findModel`, `IsValidPlugSubassignment`, `plugClause_sound`, `remainingSubspaces`, `chkRedLoopWith`, `chkRedWith`, `chkRed`, `chkRedWith_fst_eq_true_iff`, `chkRed_eq_true_iff`, `chkRedSatCalls_le` |
| Section 3.3 (`ssec:perf`, L670–678, L721–724): invariance of unremovable points & `|H| + |G|` SAT checks | `isUnremovableBoundaryPoint_union_iff`, `verPQESatCalls`, `verPQESatCalls_eq_card_add_card`, `remOnly_satCalls_eq_three` |
| Section 5 (`sec:bkgr`, L779–785): variable boundary points force resolution on `x` | `IsVarBoundaryPoint`, `IsProofWithout`, `not_empty_mem_of_isProofWithout_of_isVarBoundaryPoint`, `sec5_varBoundaryPoint_witness` |

## Formalization Notes

- **Typographical note in Proposition 3 (`main.tex:562, 902`)**: Both statements of Proposition 3
  in `arXiv:2303.14928` read *"Let `G` be a non-empty subset of clauses of `G`."* The intended
  assumption is `G ⊆ F` (as in Definitions 8 and 10 and the Appendix proof of Proposition 3),
  which is used in `isRedundant_iff_forall_boundaryPointOn_unremovable` and
  `isRedundant_iff_forall_boundaryPoint_unremovable`. Note also that non-emptiness of `G` is not
  needed by the proofs of Propositions 1–3, so those theorems hold without requiring `G.Nonempty`
  (strictly generalizing the paper's statements).
- **Clarified variable-disjointness hypothesis in Proposition 2 (`main.tex:491–500`)**: The paper
  writes `H(Y)` for a candidate solution over unquantified variables `Y` disjoint from `X`. In
  Lean this is made explicit as `hH : Disjoint (formulaVars H) X` in `isPQESolution_iff`. This
  condition is sharp for the "if" direction: `prop2_sharpness_quantified_H` exhibits an instance
  with `H` mentioning a quantified variable where both `Implies F H` and `IsRedundantWith X F G H`
  hold while `IsPQESolution X F G H` fails.
- **Uncompiled figure macros (`main.tex:483, 525`)**: The source file comments out
  `%\input{v2er_alg.fig}` and `%\input{c1heck_red.fig}`, and the figure files are not included in
  the source bundle; `VerPQE` and `ChkRed` are formalized directly from the complete step-by-step
  pseudocode descriptions in Subsections 3.1 and 3.2 (`main.tex:580–648`).

# EduSAT: A Pedagogical Tool for Theory and Applications of Boolean Satisfiability (`arXiv:2308.07890`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical foundations, SAT/SMT solving algorithms, complexity
reductions, N-Queens SMT encoding, and ROBDD variable-ordering case study in `arXiv:2308.07890`.
All declarations live in `namespace Papers.arxiv_2308_07890` and are proved unconditionally
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on canonical `Mathlib`
and `CslibFrontier` carriers.

## Source & Attribution

- **Title**: *EduSAT: A Pedagogical Tool for Theory and Applications of Boolean Satisfiability*
- **Author(s)**: Yiqi Zhao, Ziyan An, Meiyi Ma, Taylor Johnson
- **Copyright**: Copyright © 2023 Yiqi Zhao, Ziyan An, Meiyi Ma, Taylor Johnson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07890 (`arXiv:2308.07890v1`); arXiv:2308.07890
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Formalized Results

The source preprint (`main.tex`) is a pedagogical tool paper
without numbered theorem environments; its prose states complexity-theoretic facts, SAT/ROBDD/SMT
solver algorithms and correctness properties, an N-Queens SMT reduction, and a Section 4 ROBDD
case study. Every mathematical claim and algorithmic property in the compiled source is formalized
in six modules re-exported by `Papers/arxiv_2308_07890/`:

| Source Section (`main.tex`) | Module | Key Formalized Declarations |
| :--- | :--- | :--- |
| §1 Introduction (`main.tex:58`) | `Complexity.lean` | `sat_npComplete`, `sat_npHard`, `np_polyTimeReducible_sat`, `kColoring_polyTimeReducible_sat`, `threeColoring_polyTimeReducible_sat`, `kColoring_npComplete`, `threeColoring_npComplete` |
| §2, §2.1, §3.1.1 SAT & DPLL (`main.tex:74, 77, 93-97`) | `DPLL.lean` | `BoolExpr`, `BoolExpr.eval_toNNF`, `BoolExpr.eval_toCNF`, `dpllSolve`, `isSat_dpllSolve_iff`, `earlyTermination_sat`, `earlyTermination_unsat`, `unitClause_satisfiable_iff`, `unitClause_eval_iff`, `IsPureLiteral`, `satisfiable_restrict_of_isPureLiteral`, `pureLiteral_may_drop_model`, `edusatDPLL_sound`, `edusatDPLL_isSome_iff`, `edusatDPLL_toCNF_isSome_iff`, `edusatDPLL_isSome_iff_cslibDPLL`, `dpllAllModels_complete`, `naiveBacktrackAll_complete`, `dpllAllModels_equiv_naiveBacktrackAll` |
| §2.1, §3.1.2 ROBDD Solver (`main.tex:79, 125-162`) | `ROBDD.lean` | `ROBDDGraph`, `ROBDDGraph.toBranchingProgram`, `IsOrderedBDD`, `SatisfiesEliminationRule`, `SatisfiesIsomorphicRule`, `robdd_canonical_equiv`, `robdd_card_eq`, `robdd_sat_iff_start_ne_false`, `robdd_tautology_iff_start_eq_true`, `robdd_eval_eq_true_iff_exists_acceptingPath`, `exists_shortest_acceptingPath`, `BDT.toROBDD`, `eval_robddOfFun` |
| §4 ROBDD Case Study (`main.tex:165-184`) | `ROBDDCaseStudy.lean` | `pairOrFormula`, `edusatCaseStudyFormula`, `orderForward`, `orderReverse`, `orderInterleaved`, `pairOrFormula_robdd_card_forward` (`2k + 2`), `pairOrFormula_robdd_card_reverse` (`2k + 2`), `pairOrFormula_robdd_card_interleaved` (`2^(k + 1)`), `edusatCaseStudy_robdd_sizes` (`10`, `10`, `32` vs `256` truth-table rows) |
| §2, §2.2 Integer SMT & CSP (`main.tex:74, 82`) | `SMT.lean` | `ArithExpr`, `ArithRel`, `ArithAtom`, `SMTFormula`, `SMTFormula.toSkeletonCNF`, `SMTFormula.inducedCSP`, `SMTFormula.eval?_eq_some_true_iff_exists_boolModel_csp`, `cspBacktrack_isSome_iff`, `smtSolveBacktrack_isSome_iff`, `conflictCount_update_le_iff_varConflictCount`, `minConflicts_sound`, `minConflictsStep_conflictCount_le`, `minConflicts_none_of_lt_hamming`, `minConflicts_trapped_in_strict_local_minimum` |
| §2.2 N-Queens SMT Reduction (`main.tex:84`) | `NQueens.lean` | `QueensAttack`, `IsValidNQueensBoard`, `isValidNQueensBoard_iff_exists_rowFn`, `nQueensSMT`, `nQueensSMT_eval?_eq_some_true_iff`, `nQueensSMT_satisfiableIn_iff_exists_board`, `smtSolveBacktrack_nQueens_isSome_iff`, `nQueens_not_sat_two`, `nQueens_not_sat_three`, `nQueens_sat_four`, `nQueens_sat_eight` |

Empirical runtime benchmarks in Section 3 (Tables 1 and 2, `main.tex:100-157`), Python package
engineering details, and interactive Jupyter/natural-language UI descriptions carry no theorem
obligations and are outside the scope of mathematical formalization.

## Upstream Declarations Used

- `CslibFrontier.Computability.Complexity.CookLevin.Completeness`: `Cslib.Complexity.CookLevin.SAT_npComplete`, `Cslib.Complexity.CookLevin.SAT_npHard`
- `CslibFrontier.Computability.Complexity.Problems.Coloring`: `Cslib.Complexity.KColoring`, `Cslib.Complexity.ThreeColoring`, `Cslib.Complexity.KColoring.mem_NP`, `Cslib.Complexity.KColoring_npComplete`, `Cslib.Complexity.ThreeColoring_npComplete`
- `CslibFrontier.Algorithms.Lean.DPLL`: `Cslib.Algorithms.Lean.DPLL.solve`, `solve_sat`, `solve_unsat`, `isSat_solve_iff`
- `CslibFrontier.Logics.Propositional.CNF`, `CNF.Restrict`, `CNF.UnitPropagation`: `Cslib.Logic.PL.CNF`, `Clause`, `Literal`, `CNF.eval`, `CNF.Satisfiable`, `CNF.restrict`, `CNF.findUnit?`, `CNF.satisfiable_restrict_of_mem_singleton`, `CNF.eval_restrict_of_mem_singleton`
- `CslibFrontier.Computability.BranchingProgram.Basic`: `Cslib.BranchingPrograms.BranchingProgram`, `BranchingProgram.Graph`, `BranchingProgram.Step`
- `CslibFrontier.Logics.Propositional.CSP`: `Cslib.Logic.PL.CSP`, `Constraint`, `CSP.eval`, `CSP.Satisfiable`

## Formalization Notes

1. **Missing figure files in staged TeX**: The compiled TeX references three image files
   (`new-Edusat-Architecture.drawio.png`, `img/order_0_7.png`, `img/order_7.png`,
   `main.tex:66, 174, 180`) that are not bundled in `arXiv:2308.07890`. In
   particular, Figure 1 lists the names of all five NP-complete problem abstractions, while the
   prose in Section 2.2 (`main.tex:84`) explicitly specifies the N-Queens SMT encoding (and
   Section 1, `main.tex:58`, mentions graph coloring); both are formalized directly from the
   compiled text. For Figures 2 and 3 (`main.tex:167-184`), the formula
   `f(x₀, …, x₇) = (x₀ ∧ x₁) ∨ (x₂ ∧ x₃) ∨ (x₄ ∧ x₅) ∨ (x₆ ∧ x₇)` and both variable orders
   `x₀, …, x₇` and `x₇, …, x₀` are stated explicitly in the text and captions; both yield exact
   canonical ROBDD size `10`, and we additionally prove the exact exponential size `2^(k + 1)`
   (`32` for `k = 4`) under the interleaved variable ordering `x₀, x₂, x₄, x₆, x₁, x₃, x₅, x₇`.
2. **Pure literals for single vs. multiple solutions (`main.tex:77, 95`)**: Assigning a pure
   literal preserves satisfiability (`satisfiable_restrict_of_isPureLiteral`), so `edusatDPLL`
   uses all three heuristics (early termination, unit clauses, pure literals) for single-model
   SAT solving. As witnessed by `pureLiteral_may_drop_model`, committing a pure literal without
   backtracking can omit additional satisfying models, so the all-solutions enumerator
   `dpllAllModels` uses early termination and unit propagation (both of which preserve the exact
   model set) to establish exact agreement with naive backtracking
   (`dpllAllModels_equiv_naiveBacktrackAll`).
3. **Integer floor division `//` (`main.tex:74`)**: EduSAT's integer division operator `//` is
   modeled via `Int.fdiv` inside a strict `Option ℤ` / `Option Bool` evaluator (`ArithExpr.eval?`,
   `SMTFormula.eval?`) that returns `none` whenever a divisor evaluates to `0`, avoiding
   division-by-zero totalization artifacts.

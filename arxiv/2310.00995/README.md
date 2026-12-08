# FMplex: A Novel Method for Solving Linear Real Arithmetic Problems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Jasper Nalbach, Valentin Promies, Erika Ábrahám, and Paul
Kobialka, *"FMplex: A Novel Method for Solving Linear Real Arithmetic Problems"* (`arXiv:2310.00995`,
GandALF 2023, DOI `10.4204/EPTCS.390.2`).

All compiled definitions, lemmas, theorems, algorithms, and examples in
`main.tex` (with `\extendedfalse`, where Sections 1–7 are compiled
and the uncompiled appendix is excluded) are formalized unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *FMplex: A Novel Method for Solving Linear Real Arithmetic Problems*
- **Author(s)**: Jasper Nalbach, Valentin Promies, Erika Ábrahám, Paul Kobialka
- **Copyright**: Copyright © 2023 Jasper Nalbach, Valentin Promies, Erika Ábrahám, Paul Kobialka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00995 (`arXiv:2310.00995v1`); DOI: https://doi.org/10.4204/EPTCS.390.2
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Libraries Used

- **Mathlib**: matrices, linear independence, submodules/span, finite sets and sorting, linear
  arithmetic over `ℚ` and `ℝ`.
- **CslibFrontier**: `CslibFrontier.Foundations.LinearAlgebra.Matrix.Farkas`
  (`Matrix.exists_mulVec_le_iff`), directly used to prove Farkas' Lemma (`farkas_lemma`,
  `farkas_lemma_unsat`).

## Module Structure

All declarations live in `namespace Papers.arxiv_2310_00995` and are exported via
`Papers/arxiv_2310_00995/`:

| Module | Contents |
| --- | --- |
| `Defs.lean` | Linear systems (`LinSys`), real/rational satisfaction, bound partitions (`lowerBounds`, `upperBounds`, `noBounds`), Fourier–Motzkin matrices (`fmMatrix`), FMplex restricted projections (`projMatrix`, `projMatrixUnbounded`, `restrictedProj`, `restrictedProjUnbounded`), and elimination steps (`fmpElimNeg`, `fmpElimPos`). |
| `Preliminaries.lean` | Rational satisfiability equivalence (`satisfiable_iff_rat`), Theorem 1 (Farkas' Lemma), Theorem 2 (Fundamental Theorem of Linear Programming), Fourier–Motzkin correctness, and Lemma 1 (redundancy by construction). |
| `VarElim.lean` | Lemma 2 (restricted projection union characterization), Theorem 3 (FMplex variable elimination correctness), Theorem 4 (single-exponential row-count complexity), Theorem 5 (absence of redundancy by construction), and Examples 1–2. |
| `Algorithm.lean` | Definitions 5–6 (`branchChoices`, `branchChoicesWithIgnore`), conflicts and minimal unsatisfiable subsets (`IsMinimalUnsat`), strategy-parameterized Algorithms 1a and 1b (`fmplex1a`, `fmplex1b`), `ValidState`, and Theorem 7 (`basis_nonbasis_correspondence`). |
| `Redundancies.lean` | Public counterexamples to the literal statement of Theorem 8 (`main.tex:728`), sharp repairs (`redundancies_projected`, `redundancies_with_pivot`), non-basis pruning (`redundancies_nonbasis_pruning`), and Example 3 (`example3_nonbasis_15_unsat`). |
| `Soundness.lean` | Projection row decomposition and Farkas multiplier lifting (`liftCoeff`, `liftCoeffUnbounded`), soundness and satisfiability completeness of Algorithms 1a and 1b, and Theorem 6 (`fmplex1a_global_conflict_iff_unsat`). |
| `Termination.lean` | Recursion tree of Algorithm 1b (`CallState1b`, `Subtree1b`, `UnboundedSubtree1b`, `InTree1b`), Theorem 9 (`fmplex1b_unique_nonbasis`), and Theorem 10 (`fmplex1b_global_conflict_iff_unsat`). |
| `Backtracking.lean` | Literal vs. repaired backtracking-level updates (`btLvlLiteral`, `btLvlNext`, `btLvlUnbounded`), public counterexample to Theorem 11 under the literal recurrence (`backtracking_literal_btLvl_counterexample`), Algorithm 1c (`fmplex1c`), Theorem 11 (`backtracking_local_conflict_unsat`), and soundness/completeness of Algorithm 1c (`fmplex1c_sat_iff`, `fmplex1c_unsat_iff`). |
| `Examples.lean` | Global-conflict trace instrumentation (`fmplex1cRecTrace`, `fmplex1cFoundGlobalConflict`), Example 4 (`example4_unsat_without_global_conflict`), and joint non-vacuity witnesses (`nonvacuity_unsat_algorithms`, `nonvacuity_sat_algorithms`). |

## Mapping to Paper Claims

Every compiled mathematical definition, lemma, theorem, algorithm, and example in
`main.tex` maps 1-to-1 to Lean declarations in
`Papers.arxiv_2310_00995`:

| Paper item (`main.tex`) | Lean declaration(s) |
| --- | --- |
| Rational satisfiability (`main.tex:288`) | `satisfiable_iff_rat` |
| Theorem 1 (`thm:farkas`, `main.tex:294-297`) | `farkas_lemma`, `farkas_lemma_unsat` |
| Theorem 2 (`thm:linearprogramming`, `main.tex:300-303`) | `fundamental_theorem_linear_programming` |
| Fourier–Motzkin elimination (`main.tex:307,320-339`) | `fmMatrix`, `fmElim_correct` |
| Lemma 1 (`def:redundancyconstruction`, `main.tex:354-358`) | `redundancy_by_construction` |
| Definitions 1–2 (`main.tex:443-447`) | `lowerBounds`, `upperBounds`, `noBounds`, `boundVal` |
| Definition 3 (`main.tex:449-462`) | `projMatrix`, `projMatrixUnbounded`, `restrictedProj`, `restrictedProjUnbounded` |
| Lemma 2 (`lma:restricted-projection`, `main.tex:464-482`) | `restricted_projection_union_lower`, `restricted_projection_union_upper`, `restricted_projection_unbounded` |
| Definition 4 (`main.tex:486-495`) | `fmpElimNeg`, `fmpElimPos` |
| Theorem 3 (`thm:correctness-elim`, `main.tex:497-501`) | `fmplex_elim_correct` |
| Examples 1–2 (`main.tex:380-442,506-518`) | `example1_case_c1_iff`, `example1_case_c2_iff`, `example1_satisfiable` |
| Theorem 4 (`main.tex:522-531`) | `fmplex_complexity_new_rows`, `fmplex_complexity_total_rows` |
| Theorem 5 (`main.tex:539-549`) | `fmplex_projection_product_linearIndependent`, `fmplex_no_redundancy_by_construction` |
| Definition 5 (`main.tex:586-593`) | `branchChoices` |
| Conflicts & MUS (`main.tex:605-610`) | `IsConflict`, `IsGlobalConflict`, `IsLocalConflict`, `IsMinimalUnsat`, `globalConflict_is_minimalUnsat` |
| Theorem 6 (`thm:global-conflict`, `main.tex:617-620`) | `fmplex1a_global_conflict_iff_unsat`, `fmplex1a_sat_iff` |
| Algorithms 1a & 1b (`main.tex:622-680`) | `fmplex1a`, `fmplex1b` |
| Theorem 7 (`thm:basis-nonbasis-correspondence`, `main.tex:700-720`) | `basis_nonbasis_correspondence` |
| Theorem 8 (`thm:redundancies`, `main.tex:726-736`, repaired; see Notes) | `redundancies_literal_counterexample`, `redundancies_example3_counterexample`, `redundancies_projected`, `redundancies_with_pivot`, `redundancies_nonbasis_pruning` |
| Example 3 (`main.tex:738-747`) | `example3_nonbasis_15_unsat` |
| Definition 6 (`main.tex:751-758`) | `branchChoicesWithIgnore` |
| Theorem 9 (`main.tex:762-765`) | `fmplex1b_unique_nonbasis`, `UnboundedSubtree1b.exists_row_embedding` |
| Theorem 10 (`thm:unique-base-termination`, `main.tex:775-778`) | `fmplex1b_global_conflict_iff_unsat`, `fmplex1b_sat_iff` |
| Algorithm 1c & `bt_lvl'` (`main.tex:622-680,795-798`, repaired; see Notes) | `btLvlLiteral`, `btLvlNext`, `btLvlUnbounded`, `fmplex1c`, `fmplex1c_sat_iff`, `fmplex1c_unsat_iff` |
| Theorem 11 (`main.tex:802-809`, repaired; see Notes) | `backtracking_literal_btLvl_counterexample`, `backtracking_local_conflict_unsat` |
| Example 4 (`main.tex:815-848`) | `example4_unsat_without_global_conflict` |

## Formalization Notes

During formalization of `main.tex` (`arXiv:2310.00995`), two minor
statement/formula discrepancies were identified in which the literal LaTeX expressions do not hold
as written, while the intended mathematical statements and all downstream results hold cleanly
under sharp repairs:

1. **Theorem 8 (`thm:redundancies`, `main.tex:726-729`)**:
   The literal claim states that if `P_{j,i}(A x ≤ b)` is unsatisfiable (with `a_{i,j} ≠ 0` and
   `a_{i',j} ≠ 0`), then `P_{j,i'}(A x ≤ b) ∧ (a_i x = b_i)` is unsatisfiable.
   Because `P_{j,i'}(A x ≤ b)` has eliminated variable `x_j` (its `j`-th column is identically
   zero) whereas `a_i x = b_i` still has a nonzero coefficient `a_{i,j} ≠ 0`, any solution `α` of
   `P_{j,i'}(A x ≤ b)` can be updated at coordinate `x_j` to satisfy `a_i x = b_i` without
   affecting `P_{j,i'}(A x ≤ b)`. This is witnessed under all standing hypotheses — even with
   distinct lower bounds `i ≠ i'` on `x_j` — on a minimal 3×1 system
   (`Papers.arxiv_2310_00995.redundancies_literal_counterexample`) as well as on the paper's own
   Example 3 (`Papers.arxiv_2310_00995.redundancies_example3_counterexample`).
   Two equivalent sharp repairs match the paper's proof sketch (`main.tex:731-732`) and Example 3
   (`main.tex:745`): setting the projected row corresponding to `i` inside `P_{j,i'}(A x ≤ b)` to
   equality (`Papers.arxiv_2310_00995.redundancies_projected`), or equivalently conjoining the
   pivot equality `a_{i'} x = b_{i'}` (`Papers.arxiv_2310_00995.redundancies_with_pivot`). Both
   yield the intended non-basis pruning corollary (`Papers.arxiv_2310_00995.redundancies_nonbasis_pruning`)
   used by Algorithm 1b.

2. **Backtracking-level update (`main.tex:795-798`) and Theorem 11 (`main.tex:802-805`)**:
   The displayed recurrence at `main.tex:795-798` assigns `bt_lvl'(i'') := lvl` in the `otherwise`
   (subtraction) branch and does not explicitly separate retained rows (`a_{i',j} = 0`). At the
   root call (`lvl = 0`), subtracting two lower bounds produces a child at depth `1` whose literal
   `bt_lvl'` is `0 = lvl`, so a local conflict in that child would force the satisfiable level-`0`
   root system to be unsatisfiable under Theorem 11 (`main.tex:802-805`), witnessed publicly by
   `Papers.arxiv_2310_00995.backtracking_literal_btLvl_counterexample`. The paper's own prose
   (`main.tex:789`) and Example 4 (`main.tex:840-844`) assign backtrack level `1` (`lvl + 1`) to
   the subtraction performed at the root (`lvl = 0`) and preserve `0` on retained zero-coefficient
   rows. Under the sharp repair `Papers.arxiv_2310_00995.btLvlNext` (preserving `bt r` on
   retained rows `A r j = 0`, taking `max (bt i) (bt r)` on positive additions, and assigning child
   depth `lvl + 1` on subtractions), **Theorem 11**
   (`Papers.arxiv_2310_00995.backtracking_local_conflict_unsat`), full soundness and completeness
   of **Algorithm 1c** (`Papers.arxiv_2310_00995.fmplex1c_sat_iff`,
   `Papers.arxiv_2310_00995.fmplex1c_unsat_iff`), and **Example 4**
   (`Papers.arxiv_2310_00995.example4_unsat_without_global_conflict`) all hold unconditionally.

# A Version of the Simplex Method for Solving Linear Systems of Inequalities and Linear Programming Problems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jaan Übi and Evald Übi, *A version of the simplex method for solving linear systems of inequalities and linear programming problems* (`arXiv:2305.03730v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A version of the simplex method for solving linear systems of inequalities and linear programming problems*
- **Author(s)**: Jaan Übi, Evald Übi
- **Copyright**: Copyright © 2023 Jaan Übi, Evald Übi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03730 (`arXiv:2305.03730v1`); arXiv math.OC (2023), submitted 2023-04-24
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

The following discrepancies in `main.tex` (`arXiv:2305.03730v1`) are addressed directly in the formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Single-step solvability claim in Remark 3.1 (`main.tex:185-186`, `arXiv:2305.03730v1`)**:
   - *Source text*: Remark 3.1 states that multiplying the second inequality by $3$ solves problem 3.2 in one step.
   - *Formalization note & sharp repair*: Multiplying the second inequality of Example 3.2 by $3$ preserves the feasible region and optimal solution $x^* = (0, 2, 0, 2)^\top$ (`isIneqPrimalFeasible_ex32Scaled_iff`, `isIneqPrimalOptimal_ex32Scaled_iff` in `Papers.arxiv_2305_03730.NumericalExamples`), but every feasible point $x \ge 0$ of Example 3.2 has at least two nonzero coordinates (`ex32Scaled_support_two_le`), whereas a single pivot from `initialTableau ex32ScaledA ex32b` alters at most one $s$-column entry of `wRow` (`not_isIneqPrimalFeasible_one_pivot_ex32Scaled`). Because Remark 3.1 immediately follows Example 3.1, "problem 3.2" is a typographical reference to Example 3.1: multiplying the second inequality $x_2 \ge 1$ of Example 3.1 by $3$ preserves feasibility (`isIneqPrimalFeasible_ex31Scaled_iff`) and solves Example 3.1 in one pivot step on constraint row $2$ (0-indexed row `1`), column $2$ (0-indexed `.inl 1`) (`ex31Scaled_one_pivot_isBasicTableau`, `ex31Scaled_one_pivot_wRow_nonpos`, `ex31Scaled_one_pivot_extractedPrimal`, `isIneqPrimalFeasible_ex31Sol_of_one_pivot`).

2. **Table 4 entry in Example 4.1 (`main.tex:357`, `arXiv:2305.03730v1`)**:
   - *Source text*: In Section 4, Example 4.1, Table 4, constraint row 1 (0-indexed row `0`), column 7 ($y_4$, 0-indexed `.inl 6`), the table prints `0,5`.
   - *Formalization note*: In Table 3 (`main.tex:339-341`), constraint row 1 (`main.tex:339`, 0-indexed row `0`) and the pivot row, constraint row 3 (`main.tex:341`, 0-indexed row `2`), both have `0` in column 7, so pivoting on `(constraint row 3, col 5)` (0-indexed `(2, .inl 4)`) produces `0 - 0.5 · 0 = 0` in `(constraint row 1, col 7)` (0-indexed `(0, .inl 6)`) (`kmTable3_pivot_row0_col6` in `Papers.arxiv_2305_03730.KleeMinty`), matching the entry `0` used subsequently in Table 5 (`main.tex:375`). `kmTable4` uses the exact rational entry `0`.

## Scope

All results are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), building on `PaperLib.Optimization.LinearProgramming.StrongDuality` and `PaperLib.Optimization.IntegerProgramming.Basic`. The formalization covers all mathematical statements, algorithms, tableaux, and numerical examples in `main.tex`:

1. **Auxiliary Dual Formulation & Simplex Tableaux (Section 2, equations `(1)`–`(3)`, Section 4 single-column update & unboundedness)**:
   - Equivalence between infeasibility of the primal system $A x \ge b, x \ge 0$ (`(1)`) and unboundedness above of the auxiliary dual LP $\max \{ b \cdot y \mid A^\top y + s = 0, y \ge 0, s \ge 0 \}$ (`(3)`), and zero optimal objective value $z_{\min} = w_{\max} = 0$ when `(1)` is feasible.
   - Simplex tableau initialization, pivot invariance (`IsBasicTableau`), primal solution extraction from the negated slack columns of the $w$-row when all reduced costs are non-positive, dual unboundedness ray construction from a positive $w$-row entry with a non-positive constraint column, lexicographically minimal leaving-row selection (`IsLexMinPivotRow`), single-column objective/right-hand side update invariance (`SimplexTableau.updateWRowInl`, `IsBasicTableau.updateWRowInl_pivotStep`), and the LP unboundedness-below equivalence (`lp_unboundedBelow_iff_forall_target`).
2. **Numerical Examples (Section 3, Examples 3.1–3.2, Remark 3.1, Tables 1–8)**:
   - Exact rational verification of the tableau trajectories, lexicographic leaving-row choices (`ex31Table1_lexMinPivot`–`ex31Table3_lexMinPivot`, `ex32Table5_lexMinPivot`–`ex32Table7_lexMinPivot`), intermediate candidates, and final solutions for Example 3.1 ($x = (0, 1, 0)^\top$) and Example 3.2 ($x^* = (0, 2, 0, 2)^\top$, optimal value $18$, plus non-uniqueness witness `(0, 4, 6, 2)ᵀ` in `exists_other_isIneqPrimalOptimal_ex32`), replacing the rounded two- and three-decimal displays in Tables 5–8 (`0,33`, `0,67`, `0,037`, `0,148`, `0,11`, `0,111`, `-0,074`) with exact rationals ($1/3$, $2/3$, $1/27$, $4/27$, $1/9$, $-2/27$).
   - Analysis and repair of Remark 3.1 (`ex32Scaled_support_two_le`, `not_isIneqPrimalFeasible_one_pivot_ex32Scaled`, `ex31ScaledA`, `ex31Scaledb`, `isIneqPrimalFeasible_ex31Sol_of_one_pivot`; see Formalization Notes above).
3. **Klee–Minty Example & Primal–Dual Inequality Reduction (Section 4, Example 4.1, Tables 1–9, equations `(4)`–`(9)`)**:
   - Optimality and uniqueness of $x = (0, 0, 0, 625)^\top$ (with $z_{\min} = -625$) for the four-variable Klee–Minty problem, exact verification of the nine multi-target simplex tableaux (`-z ≥ 500`, `-z ≥ 600`, `-z ≥ 700`), chained target-update invariance along Tables 5–9 (`isBasicTableau_km600Table6`–`isBasicTableau_km600Table8`, `isBasicTableau_km700Table9`), explicit Table 4 entry verification (`kmTable3_pivot_row0_col6`), infeasibility certificate at target $700$ from Table 9 column 8, and the general feasibility threshold `target ≤ 625`.
   - Equivalence between solving the combined primal–dual inequality system `(6)`–`(9)` and simultaneous primal `(4)` and dual `(5)` LP optimality, verified on Example 3.2 both directly and via the exact three-step simplex tableau trajectory (`pdEx32Tableau0`–`pdEx32Tableau3`, `pdEx32_isCombinedPrimalDualIneq_of_three_pivots`) yielding $x^* = (0, 2, 0, 2)^\top$ and $y^* = (0, 0, 1)$.

## Module Map

- [`Papers/arxiv_2305_03730/`](Papers/arxiv_2305_03730/): Root umbrella importing all four modules.
- [`DualFeasibility.lean`](Papers/arxiv_2305_03730/DualFeasibility.lean): Section 2 equations `(1)`–`(3)`, dual unboundedness dichotomy, and simplex tableau framework.
- [`NumericalExamples.lean`](Papers/arxiv_2305_03730/NumericalExamples.lean): Section 3 Examples 3.1 and 3.2 (Tables 1–8) and Remark 3.1.
- [`KleeMinty.lean`](Papers/arxiv_2305_03730/KleeMinty.lean): Section 4 Example 4.1 four-variable Klee–Minty problem, Tables 1–9, and target threshold characterization.
- [`PrimalDualReduction.lean`](Papers/arxiv_2305_03730/PrimalDualReduction.lean): Section 4 equations `(4)`–`(9)` primal–dual inequality equivalence and Example 3.2 three-step simplex certificate.

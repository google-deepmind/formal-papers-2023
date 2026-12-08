# Formalization of *A note on Fermat's Last Theorem for $n=4$* (`arXiv:2302.02378v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None. All recurrence relations, initial table values ($n = 0, 1, 2, 3$), algebraic closed forms, Laurent expansions, five coefficient identities, and the Diophantine identity $x_n^4 + y_n^4 - 8 = z_n^2$ in *A note on Fermat's Last Theorem for $n=4$* (`arXiv:2302.02378v1`) hold as stated.

### Indexing Note

- **`main.tex` (lines 69 and 85)**: The initial table lists $(x_n, y_n, z_n)$ starting at $n = 0$ ($(22, 23, 717)$), whereas the prose on line 85 writes $(x_n, y_n, z_n)_{n=1}^\infty$. Both $n = 0$ and all $n \ge 1$ satisfy $x_n^4 + y_n^4 - 8 = z_n^2$ ($22^4 + 23^4 - 8 = 514089 = 717^2$); the formalization states all sequence theorems for all $n \in \mathbb{N}$ ($n \ge 0$), covering both conventions simultaneously.

## Source & Attribution

- **Title**: *A note on Fermat's Last Theorem for $n=4$*
- **Author(s)**: Matan Eliashar, Nati Linial
- **Copyright**: Copyright © 2023 Matan Eliashar, Nati Linial (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02378 (`arXiv:2302.02378v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, explicit numerical table entries, algebraic closed forms, Laurent expansions, coefficient identities, and main Diophantine results of `arXiv:2302.02378v1` in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

While Fermat's descent argument proves that $x^4 + y^4 = z^2$ has no solutions in positive integers $x, y, z$ with $z > x^2, y^2$, Eliashar and Linial exhibit an explicit infinite sequence of positive integer triples $(x_n, y_n, z_n)_{n \ge 0}$ with $z_n > x_n^2, y_n^2$ satisfying the near-miss Diophantine equation

$$x_n^4 + y_n^4 - 8 = z_n^2.$$

## Module Map

- [`Papers/arxiv_2302_02378/`](Papers/arxiv_2302_02378/): top-level entry point re-exporting all formalization modules.
- [`Papers/arxiv_2302_02378/Sequences.lean`](Papers/arxiv_2302_02378/Sequences.lean):
  - `no_pos_solution_fourth_pow_add_eq_sq`, `fermat_last_theorem_four`: Fermat's impossibility theorem for $x^4 + y^4 = z^2$ and $x^4 + y^4 = z^4$ (`main.tex`, lines 62–63).
  - `seqX`, `seqY`, `seqZ`, `seqX_rec`, `seqY_rec`, `seqZ_rec`: recurrence sequences $x_n = 48 x_{n-1} + x_{n-2}$, $y_n = 48 y_{n-1} + y_{n-2}$, and $z_n = 2306 z_{n-1} - z_{n-2} + (-1)^n \cdot 192$.
  - `table_entry_two`, `table_entry_three` (plus `@[simp]` evaluation lemmas at $n = 0, 1$): verification of the initial table for $n \in \{0, 1, 2, 3\}$ (`main.tex`, lines 67–77).
  - `seqX_pos`, `seqY_pos`, `seqZ_pos`, `seqX_strictMono`, `seqY_strictMono`, `seqZ_strictMono`: positivity and strict monotonicity (`main.tex`, lines 94–95).
  - `isSolution_orderTwo_seqX_real`, `isSolution_orderTwo_seqY_real`, `isSolution_orderTwo_seqZ_shifted_real`: characterization via `LinearRecurrence.orderTwo`.
- [`Papers/arxiv_2302_02378/ClosedForm.lean`](Papers/arxiv_2302_02378/ClosedForm.lean):
  - `lambda1`, `lambda2`, `mu1`, `mu2`, `coeffA`–`coeffG` and root identities `lambda1_sq`, `lambda2_sq`, `lambda1_mul_lambda2`, `mu1_sq`, `mu2_sq`, `mu1_mul_mu2`, `mu1_eq_lambda1_sq`, `mu2_eq_lambda2_sq`, `mu2_eq_lambda1_inv_sq` (`main.tex`, lines 101–120).
  - `seqX_closed_form`, `seqY_closed_form`, `seqZ_closed_form`: explicit Binet-type closed forms.
  - `seqX_pow_four_expansion`, `seqY_pow_four_expansion`, `seqX_pow_four_add_seqY_pow_four_sub_eight`, `seqZ_sq_expansion`: Laurent-polynomial expansions in $\lambda_1^n$ (`main.tex`, lines 106–122).
  - `coeff_eq_one` through `coeff_eq_five`: verification of all five matching coefficient identities (`main.tex`, lines 124–137).
  - `seq_satisfies_diophantine`, `seqX_sq_lt_seqZ`, `seqY_sq_lt_seqZ`, `exists_infinite_near_flt4_solutions`: main Diophantine theorem $x_n^4 + y_n^4 - 8 = z_n^2$ and strict near-miss bounds $z_n > x_n^2, y_n^2$.

# Kleene Algebra With Tests for Weighted Programs (`arXiv:2303.00322`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Igor Sedlár, *Kleene Algebra With Tests for Weighted Programs*
(`arXiv:2303.00322`).

## Source & Attribution

- **Title**: *Kleene Algebra With Tests for Weighted Programs*
- **Author(s)**: Igor Sedlár
- **Copyright**: Copyright © 2023 Igor Sedlár (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00322 (`arXiv:2303.00322v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2303_00322` and are re-exported by
`Papers/arxiv_2303_00322/`:

| Module | Contents |
| :--- | :--- |
| `Syntax.lean` | Definition 1 (`BoolExpr`, `WeightExpr`, `WeightedProg`, while-program macros, `pow`, `sumPow`) and Example 1 (`skiProgram`, `skiProgramStar`, `skiProgramPlus`). |
| `Semiring.lean` | Definition 2 (`CompleteSemiring`, `CompleteIdemSemiring`), Definition 5 (`StarContinuousKleeneAlgebra`), Example 2 (`TropicalENat`, `LukasiewiczUnit`, `BoolSemiring`), Definitions 6–7 (`TestSubalgebra`, `KleeneAlgebraWithTests`, `StarContinuousKAT`, `KAWT`, `StarContinuousKAWT`, `KATEquiv`, `KAWTEquiv`, `Valuation`, `ProgEquiv`). |
| `PartialSemigroup.lean` | Definition 8 (`PartialSemigroupWithId`), Lemma 3 (`id_D_self`, `id_mul_self`, `id_mul_id`, `eq_of_id_D`), Example 6 (`cartPartialSemigroup`, `guardedPartialSemigroup`, `strPartialSemigroup`), Definition 9 & **Theorem 1** (`PartialSemigroupFun` is a `*`-continuous KAWT with `weightsEquiv : KAWT.weights ≃+* S`). |
| `RelationalModels.lean` | Definition 3 (`TransitionSystem`), Definition 4 & **Lemma 1** (`RelWeightedKA`, `CompleteMatrix`, `lemma_lifting_matrix_semiring`, `lemma_lifting_matrix_idemSemiring`), Remark `main.tex:353` (`tests_strict_subset_le_one`), and **Lemma 2** (`lemma_constant_literal_counterexample`, `lemma_constant_diag_matrix_equiv`, `lemma_constant_diag_complete_equiv`). |
| `StandardExamples.lean` | Examples 3–5 and Remark `main.tex:455`: `RelKA` ≅ `Bo^{Cart_X}` (`relKA_equiv_boolCart`), `RegLang`, `GuardedLang` ≅ `Bo^{Gu_{A,T}}` (`guardedLang_equiv_boolGuarded`), `TropicalGuarded`, `TropicalRel`, and crisp subalgebra isomorphism `TropicalGuardedCrisp` ≅ `GuardedLang` (`tropicalGuarded_crisp_proper`, `tropicalGuarded_crisp_equiv_guardedLang`). |
| `GuardedTropical.lean` | Weighted guarded strings (`WeightedGS`), unambiguity/crispness/uniformity/universality, Definition 10 (`GT`), **Theorem 2** (`tg_equiv_gt : KAWTEquiv (TropicalGuarded A T) (GT A T)`), `S^{GT}` witnesses, and Definition 11 (`IsCanonicalValuation`, `canonicalValuation`). |
| `SkiRental.lean` | Section 6 (`kstar_add_eq`), **Example 7** (`example7_skiProgram_eq_skiProgramStar`, `example7_skiProgramStar_eq_skiProgramPlus`, `example7_skiProgram_eq_skiProgramPlus`), joint non-vacuity and relational optimal weight `min n y` (`skiRentalTS`, `skiRental_example7_nonvacuous`, `skiRental_relational_optimal_weight`), and **Example 8** (`example8_skiPlus_gt_mem_iff`, `optimalWeight`, `example8_optimalWeight_neg`, `example8_optimalWeight_pos_zero`, `example8_optimalWeight_pos_succ`, `example8_optimalWeight_literal_counterexample`, `example8_exactCounter_optimalWeight`). |

## Coverage Map (`main.tex`)

| Paper Item | Source Location | Lean Declaration (`Papers.arxiv_2303_00322.*`) |
| :--- | :--- | :--- |
| Definition 1 (`WRP_Σ`) | `main.tex:143-160` | `BoolExpr`, `WeightExpr`, `WeightedProg`, `skip`, `abort`, `seq`, `ite`, `whileLoop` |
| Example 1 (Ski rental) | `main.tex:166-184` | `SkiProgVar`, `SkiBoolVar`, `SkiWeightVar`, `skiProgram`, `skiProgram_eq_explicit` |
| Definition 2 (Semirings) | `main.tex:193-208` | `naturalLE`, `CompleteSemiring`, `CompleteIdemSemiring` |
| Example 2 (`T`, `Ł`, `Bo`) | `main.tex:212-226` | `TropicalENat` (`equivMinTropical`), `LukasiewiczUnit`, `BoolSemiring` |
| Definition 3 (`S^Σ`-TS) | `main.tex:229-247` | `TransitionSystem`, `TransitionSystem.toValuation`, `TransitionSystem.evalProg` |
| Definition 4 (`S(X)`) | `main.tex:248-267` | `RelWeightedKA`, `CompleteMatrix` |
| Definition 5 (`*`-cont. KA) | `main.tex:275-287` | `StarContinuousKleeneAlgebra`, `kleeneAlgebraOfStarContinuous`, `starContinuousKleeneAlgebraOfComplete` |
| Example 3 (`Rel_X`, `Reg_Δ`) | `main.tex:289-305` | `RelKA`, `RegLang` |
| Definition 6 (KAT) | `main.tex:307-315` | `TestSubalgebra`, `KleeneAlgebraWithTests`, `StarContinuousKAT` |
| Example 4 (Trivial, `Rel_X`, `G`) | `main.tex:319-341` | `TestSubalgebra.trivial`, `RelKA.instStarContinuousKAT`, `GuardedLang` |
| Lemma 1 (`lem:lifting`) | `main.tex:343-351` | `lemma_lifting_matrix_semiring`, `lemma_lifting_matrix_idemSemiring`, `CompleteMatrix.instCompleteSemiring`, `RelWeightedKA.mul_apply_eq` |
| Remark (`B ⊊ {λ ≤ 1}`) | `main.tex:353` | `tests_strict_subset_le_one` |
| Lemma 2 (`lem:constant`) | `main.tex:355-357` | `lemma_constant_diag_matrix_equiv`, `lemma_constant_diag_complete_equiv` (+ counterexample) |
| Definition 7 (KAWT) | `main.tex:363-375` | `KAWT`, `StarContinuousKAWT`, `kawtOfKAT`, `Valuation`, `ProgEquiv` |
| Example 5 (`T^G`, `T^{Cart_X}`) | `main.tex:377-409` | `TropicalGuarded`, `TropicalRel`, `TropicalGuardedCrisp`, `tropicalGuarded_crisp_proper`, `tropicalGuarded_crisp_equiv_guardedLang` |
| Definition 8 (Partial sg.) | `main.tex:419-445` | `PartialSemigroupWithId`, `MulEq`, `mulEq_assoc_iff` |
| Lemma 3 (`lem:psi`) | `main.tex:437, 711-736` | `id_D_self`, `id_mul_self_eq`, `id_mul_self`, `id_mul_id`, `eq_of_id_D` |
| Example 6 (`Cart`, `Gu`, `Str`) | `main.tex:447-455` | `cartPartialSemigroup`, `guardedPartialSemigroup`, `strPartialSemigroup`, `relKA_equiv_boolCart`, `guardedLang_equiv_boolGuarded` |
| Definition 9 (`S^P`) | `main.tex:459-492` | `PartialSemigroupFun` |
| **Theorem 1** (`thm:Partial_to_KAWT`) | `main.tex:494-496, 740-828` | `PartialSemigroupFun.instStarContinuousKAWT`, `PartialSemigroupFun.weightsEquiv` |
| Definition 10 (`GT`) | `main.tex:502-534` | `WeightedGS`, `unambClosure`, `unambUnion`, `unambBigUnion`, `wgsProd`, `GT` |
| **Theorem 2** (`T^G ≅ GT`) | `main.tex:536-538, 832-882` | `tg_equiv_gt` |
| Definition 11 (Canonical val.) | `main.tex:540-546` | `IsCanonicalValuation`, `canonicalValuation` |
| Example 7 (Ski rental KAWT) | `main.tex:552-591, 886-920` | `kstar_add_eq`, `example7_skiProgram_eq_skiProgramStar`, `example7_skiProgramStar_eq_skiProgramPlus`, `example7_skiProgram_eq_skiProgramPlus`, `skiRental_example7_nonvacuous`, `skiRental_relational_optimal_weight` |
| Example 8 (`GT` traces & `ϑ`) | `main.tex:594-619` | `skiGTValuation`, `example8_skiPlus_gt_mem_iff`, `optimalWeight`, `example8_optimalWeight_neg`, `example8_optimalWeight_pos_zero`, `example8_optimalWeight_pos_succ`, `example8_exactCounter_optimalWeight` (+ counterexample) |

## Upstream Libraries Reused

The formalization builds directly on canonical Mathlib carriers and instances rather than
duplicating standard structures:

- `Mathlib.Algebra.Order.Kleene`: `IdemSemiring`, `KStar`, `KleeneAlgebra` and their equational
  and order lemmas (`one_le_kstar`, `kstar_mono`, `kstar_mul_kstar`, `kstar_idem`, `pow_le_kstar`,
  `kstar_le_of_mul_le_left`, `kstar_le_of_mul_le_right`).
- `Mathlib.Algebra.Order.Quantale`: `IsQuantale`.
- `Mathlib.Algebra.Ring.Subsemiring.Defs` and `Mathlib.Order.BooleanAlgebra.Defs`: `Subsemiring`,
  `BooleanAlgebra`.
- `Mathlib.Data.ENat.Lattice` and `Mathlib.Algebra.Tropical.Basic`: `ENat` (`ENat.add_iInf`,
  `ENat.iInf_add`, `ENat.exists_eq_iInf`) and `MinTropical` (`TropicalENat.equivMinTropical`).
- `Mathlib.Topology.UnitInterval`: `unitInterval` (for `LukasiewiczUnit`).
- `Mathlib.Basic.Rel`: `SetRel` (for `RelKA`).
- `Mathlib.Computability.RegularExpressions`: `Language` and `RegularExpression` (for `RegLang`).
- `Mathlib.Data.Matrix.Mul`: `Matrix` (for finite-state Lemma 1 and Lemma 2).

## Formalization Notes

During formalization of `arXiv:2303.00322`, six local discrepancies in the literal wording of
`main.tex` were identified, witnessed by compiling counterexamples
under standard Lean axioms, and repaired in full agreement with the paper's intended mathematics:

1. **Right Kleene induction axiom (`main.tex:281`, Definition 5).**
   The displayed right-induction implication reads $y + zx \le y \to yx^* \le z$, with $y$ in place
   of $z$ on the right-hand side of the premise. In any nontrivial idempotent semiring with
   $1 \le x^*$, this forces $1 = 0$ (proved in `kleeneRightIndTypo_trivial`). The formalization
   uses the standard Kozen right-induction axiom $y + zx \le z \to yx^* \le z$ via Mathlib's
   `KleeneAlgebra`.
2. **Infinite sums in Definition 4 / Lemma 1 (`main.tex:254, 343-351`).**
   The relational composition formula $(\lambda \cdot \lambda')(s, t) = \sum_{u \in X} \lambda(s,u)
   \cdot \lambda'(u,t)$ requires either finite $X$ (for an arbitrary semiring $S$) or a complete
   semiring $S$ (for arbitrary $X$). We formalize both: `Matrix X X S` for finite `X`
   (`lemma_lifting_matrix_semiring`, `lemma_lifting_matrix_idemSemiring`), `CompleteMatrix X S` for
   arbitrary `X` and `CompleteSemiring S`, and `RelWeightedKA X S` for arbitrary nonempty `X` and
   `CompleteIdemSemiring S`.
3. **Constant vs. diagonal-constant functions in Lemma 2 (`main.tex:355-357`).**
   For $|X| \ge 2$ and nontrivial $S$, the set of literally constant functions $X \times X \to S$
   does not contain the multiplicative identity $\mathrm{id}_X$, and on non-idempotent semirings
   the constant map fails to preserve multiplication (witnessed on `Fin 2` and `ℕ` by
   `lemma_constant_literal_counterexample`). The intended subsemiring—matching `W` in Definition 9
   (`main.tex:477`)—consists of functions constant on the diagonal $\mathrm{id}_X$ and $0$ off the
   diagonal, for which the isomorphism with $S$ is proved in `lemma_constant_diag_matrix_equiv`
   (finite nonempty `X`, any semiring `S`) and `lemma_constant_diag_complete_equiv` (arbitrary
   nonempty `X`, any `CompleteIdemSemiring S`).
4. **Test complementation outside `I` in Definition 9 and Example 5(1) (`main.tex:404, 485`).**
   Writing $\bar{\lambda}(x) = 1 \iff \lambda(x) \ne 1$ without restricting to $x \in I$ sends
   $0 \in B$ outside $B$ whenever $I \ne G$ and $S$ is nontrivial (witnessed by
   `PartialSemigroupFun.compl_unrestricted_not_mem_tests`). Restricting complementation to
   $x \in I$ (matching Definition 4 at `main.tex:255-260` and the Appendix proof at `main.tex:798`)
   makes `B` a Boolean test subalgebra.
5. **Weight subsemiring `S^{GT}` in Definition 10 and Appendix Theorem 2(ii) (`main.tex:528, 845`).**
   Defining $S^{\mathbf{GT}}$ literally as "uniform universal sets of weighted atoms"
   (`main.tex:528`) excludes $0^{\mathbf{GT}} = \emptyset$ because $1_{\mathsf{A}}$ is always
   nonempty (`gt_literal_universal_weights_not_mem_zero`). Conversely, dropping "universal" as in
   the Appendix proof (`main.tex:845`) admits singleton weighted-atom sets when $\mathsf{A}$ is
   nonempty, which are not images of functions constant on $1_{\mathsf{A}}$
   (`gt_literal_uniform_weights_too_large`). Defining $S^{\mathbf{GT}}$ as sets of weighted atoms
   that are either empty or both uniform and universal closes $S^{\mathbf{GT}}$ as a subsemiring
   and yields the exact KAWT isomorphism `tg_equiv_gt` ($\mathbf{T^G} \cong \mathbf{GT}$).
6. **Optimal-weight formula in Example 8 (`main.tex:616`).**
   The trace enumeration `X = v(skiProgramPlus n)` of `main.tex:597-605` holds verbatim under the
   canonical valuation in `GT` (`example8_skiPlus_gt_mem_iff`), and the halting branch
   $\vartheta_X(\{\neg\texttt{neq0}\}) = \{\{\neg\texttt{neq0}\}(0)\}$ (`main.tex:614`) holds
   (`example8_optimalWeight_neg`). However, because the canonical interpretation of `sub1` allows
   transitioning from `neq0` to `¬neq0` in a single step, `X` contains the 1-step rent trace
   $\{\texttt{neq0}\}\,\texttt{sub1}\,\{\neg\texttt{neq0}\}(1)$ (`main.tex:599`) for every
   $n \ge 1$. Consequently, $\vartheta_X(\{\texttt{neq0}\})$ evaluates to
   $\{\{\neg\texttt{neq0}\}(y)\}$ for $n = 0$ (`example8_optimalWeight_pos_zero`) and
   $\{\{\neg\texttt{neq0}\}(\min(1, y))\}$ for $n \ge 1$ (`example8_optimalWeight_pos_succ`),
   rather than $\{\{\neg\texttt{neq0}\}(\min(n, y))\}$ when $n, y \ge 2$ (witnessed for
   $n = 2, y = 2$ by `example8_optimalWeight_literal_counterexample`). The intended optimal weight
   $\min(n, y)$ holds both in the relational model `TropicalRel (Fin (n + 1))`
   (`skiRental_relational_optimal_weight`, which also witnesses joint non-vacuity of Example 7) and
   in `GT` upon restricting `X` to counter-consistent traces that do not exit before $n$ decrements
   (`example8_exactCounter_optimalWeight`). In addition, Example 7 (`main.tex:578, 886`) is proved
   for arbitrary KAWTs without needing `*`-continuity (`example7_skiProgramStar_eq_skiProgramPlus`).

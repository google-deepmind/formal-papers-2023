# Formalization of *Explicit Hilbert's Nullstellensatz over the Division Ring of Quaternions*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Explicit Hilbert's Nullstellensatz over the division ring of quaternions*
- **Author(s)**: Masood Aryapoor
- **Copyright**: Copyright © 2024 Masood Aryapoor (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10799 (`arXiv:2312.10799v1`); DOI: https://doi.org/10.1016/j.jalgebra.2024.04.030; Journal of Algebra
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, theorems, corollaries, examples, and proofs of Masood Aryapoor's paper (`StrongNullestellensatzOverH.tex`, titled *Hilbert's Nullstellensatz over quaternions* in the LaTeX source), completely proved in Lean 4 (`v4.36.0`) with zero `sorry`s.

In particular, the Alon–Paran (2021) weak and strong central quaternionic Nullstellensatz prerequisites, the evaluation and remainder theory for central-variable polynomials over division rings, and the Hilbert basis / Ore localization foundations for the Goldie division ring of fractions $\mathbb{H}(x_1, \dots, x_n)$ are all proved under standard Lean axioms in `PaperLib/`.

## Formalization Notes

1. **Equation `(2.1)` twisted product formula (`\label{equ: product formula}`, `StrongNullestellensatzOverH.tex:88-94`, `arXiv:2312.10799v1`)**: In Subsection 2.1, the $G(p) \neq 0$ branch of the displayed product formula is printed as $F(G(p)\,p\,G(p)^{-1})$ without the trailing right multiplication factor $G(p)$. Under standard Lean axioms in `Papers.arxiv_2312_10799.Evaluation`, the printed formula is refuted by `Papers.arxiv_2312_10799.not_product_formula_printed` and `Papers.arxiv_2312_10799.not_product_formula_printed_quaternion`, witnessed in $\mathbb{H}[x_1]$ by both `Papers.arxiv_2312_10799.product_formula_printed_counterexample_const` ($p = (0) \in \mathbb{H}^1_c$, $F = 1$, $G = 2$, where $(FG)(p) = 2 \neq 1 = F(G(p)pG(p)^{-1})$) and `Papers.arxiv_2312_10799.product_formula_printed_counterexample_linear` ($p = (i) \in \mathbb{H}^1_c$, $F = x_1$, $G = i$, where $(FG)(p) = -1 \neq i = F(G(p)pG(p)^{-1})$). The sharp repaired identity $(FG)(p) = F(G(p)\,p\,G(p)^{-1})\,G(p)$ (and $0$ when $G(p) = 0$) is proved in `Papers.arxiv_2312_10799.commEval_mul_cases` and `Papers.arxiv_2312_10799.commEval_mul_product_formula`, and all downstream proofs in Subsections 2.2–2.4 hold unchanged using it.
2. **Subsection 2.1 notation and Corollary 2.3 generality**: In `StrongNullestellensatzOverH.tex:85`, the remainder display prints $\mathbb{H}[x_1,\dots,x_n]$ instead of $K[x_1,\dots,x_n]$; `Papers.arxiv_2312_10799.pointLeftIdeal` and `Papers.arxiv_2312_10799.existsUnique_eval_sub_mem_pointLeftIdeal` are stated for any division ring $K$ as specified by the surrounding prose. In Corollary 2.3 (`StrongNullestellensatzOverH.tex:178-183`), the proper-ideal assumption is omitted in `Papers.arxiv_2312_10799.mem_leftRadical_iff_forall_rightPowerSum` and `Papers.arxiv_2312_10799.leftRadical_eq_setOf_forall_rightPowerSum` because $(\top : \mathrm{Ideal}\_).\mathrm{leftRadical} = \top$ and $(a \cdot F)^1 \in \mathrm{rightPowerSum}\ \top\ (a \cdot F)\ 1$, strictly generalizing the statement to all left ideals $I$.

## Module Structure

### Paper-Independent Foundations (`PaperLib`)

- `PaperLib.RingTheory.Ideal.CompletelyPrime` — completely prime left ideals (`Ideal.IsCompletelyPrimeLeft`), left radical (`Ideal.leftRadical`), and maximal/two-sided comparisons.
- `PaperLib.RingTheory.OreLocalization.CentralPolynomial` — central-variable polynomial ring `AddMonoidAlgebra R (σ →₀ ℕ)`, commuting evaluation `commEval`, remainder ideal `spanCentralXSubSingleZero`, twisted product formula `commEval_mul`, zero locus `commZeroLocus`, vanishing ideal `commVanishingIdeal`, noncommutative Hilbert basis theorem, and Goldie Ore set `oreSetNonZeroDivisors`.
- `PaperLib.RingTheory.Nullstellensatz.Quaternionic.MatrixEval` — complex biquaternion isomorphism `ℍ[ℂ] ≃ₐ[ℂ] M₂(ℂ)`, left ideals in `M₂(K)`, $\mathrm{SU}(2)$ point extraction (`exists_commPointSet_commEval_eq_zero_iff_mulVec_eq_zero`), and quaternion algebra left-ideal dimension bounds.
- `PaperLib.RingTheory.Nullstellensatz.Quaternionic.AlonParan` — weak (`commZeroLocus_eq_empty_iff_eq_top_quaternion`) and strong (`leftRadical_eq_commVanishingIdeal`) quaternionic Nullstellensatz of Alon and Paran (2021).

### Paper Formalization (`Papers.arxiv_2312_10799`)

- [Evaluation.lean](Papers/arxiv_2312_10799/Evaluation.lean) — Section 1 (Complex Hilbert's Nullstellensatz), `rightPowerSum`, Subsection 2.1 (division-ring evaluation, unique remainder characterization, conjugation invariance, Equation `(2.1)` repair and counterexamples), and Subsection 2.2 (zero locus, left-ideal property of vanishing ideals, weak Nullstellensatz over $\mathbb{H}$).
- [Rabinowitsch.lean](Papers/arxiv_2312_10799/Rabinowitsch.lean) — Subsection 2.3 & Theorem 1.2: Rabinowitsch ideal `rabinowitschLeftIdeal` in $\mathbb{H}[x_1,\dots,x_n,y]$, weak Nullstellensatz step, Goldie division-ring evaluation at $F^{-1}$, denominator clearing, inverse-scalar converse, full quaternionic Nullstellensatz `hilbert_nullstellensatz_quaternions`, and sharpness witness `exists_unshifted_rightPowerSum_not_vanishing` ($a = 1$ insufficiency).
- [Comments.lean](Papers/arxiv_2312_10799/Comments.lean) — Subsection 2.4: pure-unit centralizing multipliers (`exists_sq_eq_neg_one_commute_mul`), weakened $b^2 = -1$ Nullstellensatz `hilbert_nullstellensatz_quaternions_sq_neg_one`, Example 2.1 (`exampleXSubIIdeal`, `example_x_sub_i_decomposition`, `example_sharpness_x_sub_i`), strong Nullstellensatz bridge `strong_nullstellensatz_quaternions`, Corollary 2.3 left-radical characterizations `mem_leftRadical_iff_forall_rightPowerSum` and `leftRadical_eq_setOf_forall_rightPowerSum`, and noncommutative separating witness `separating_x_sub_i_mul_x_sub_j`.
- [Papers/arxiv_2312_10799/](Papers/arxiv_2312_10799/) — root export module for `Papers.arxiv_2312_10799`.

## Source-to-Lean Correspondence

| Paper Reference (`StrongNullestellensatzOverH.tex`) | Lean Declaration(s) (`Papers.arxiv_2312_10799.*`) | Notes |
| :--- | :--- | :--- |
| Sec. 1, unlabelled Complex Nullstellensatz (`:52-54`) | `hilbert_nullstellensatz_complex`, `mem_vanishingIdeal_zeroLocus_complex_iff` | On `MvPolynomial (Fin n) ℂ` |
| Sec. 1, Theorem 1.2 & Eq. `(1.1)` (`:56-61`) | `rightPowerSum`, `hilbert_nullstellensatz_quaternions`, `hilbert_nullstellensatz_quaternions_finite`, `mem_commVanishingIdeal_iff_forall_rightPowerSum` | Proved via Sec. 2.3 Rabinowitsch trick |
| Subsec. 2.1, evaluation & unique remainder (`:83-86`) | `pointLeftIdeal`, `pointLeftIdeal_eq_spanCentralXSubSingleZero`, `commEval_sub_mem_pointLeftIdeal`, `existsUnique_eval_sub_mem_pointLeftIdeal` | Arbitrary division ring `K` |
| Subsec. 2.1, Eq. `(2.1)` & conjugation (`:88-99`) | `commConj_mem_commPointSet_of_ne_zero`, `commEval_mul_cases`, `commEval_mul_product_formula`, `product_formula_printed_counterexample_const`, `product_formula_printed_counterexample_linear`, `not_product_formula_printed_quaternion`, `not_product_formula_printed` | Repaired with trailing `G(p)`; see `## Formalization Notes` |
| Subsec. 2.2, `ℐ(A)` left-ideal property & Thm. 2.1 (`:107-114`) | `commEval_mul_eq_zero_of_vanishes_on`, `mem_commVanishingIdeal_of_subset`, `weak_nullstellensatz_quaternions`, `weak_nullstellensatz_quaternions_finite` | Via `AlonParan` |
| Subsec. 2.3, Rabinowitsch proof (`:125-153`) | `rabinowitschPolyIdeal`, `rabinowitschLeftIdeal`, `rabinowitschPolyIdeal_eq_top_of_vanishes`, `exists_rabinowitsch_poly_identity`, `exists_goldie_inv_pow_sum_eq_one`, `pow_mem_rightPowerSum_of_goldie_inv_pow_sum`, `forall_smul_pow_mem_rightPowerSum_of_vanishes`, `vanishes_of_forall_smul_pow_mem_rightPowerSum` | Uses `GoldieQuotient` Ore fractions |
| Subsec. 2.4, first corollary (`:159-167`) | `sq_eq_neg_one_iff_isPureRootNegOne`, `exists_isPureRootNegOne_commute_mul`, `exists_sq_eq_neg_one_commute_mul`, `vanishes_of_forall_sq_eq_neg_one_rightPowerSum`, `hilbert_nullstellensatz_quaternions_sq_neg_one` | Quantified over `b ^ 2 = -1` |
| Subsec. 2.4, Example 2.1 (`:169-175`) | `exampleXSubIIdeal`, `commZeroLocus_exampleXSubIIdeal`, `one_not_vanishes_exampleXSubIIdeal`, `example_x_sub_i_decomposition`, `not_pow_mem_rightPowerSum_exampleXSubIIdeal`, `example_sharpness_x_sub_i` | `I = ⟨x₁ - i⟩`, `F = 1`, `b ≠ ±i` |
| Subsec. 2.4, left radical & second corollary (`:176-183`) | `strong_nullstellensatz_quaternions`, `mem_leftRadical_iff_forall_rightPowerSum`, `leftRadical_eq_setOf_forall_rightPowerSum`, `leftRadical_eq_setOf_forall_sq_eq_neg_one_rightPowerSum` | Generalized to all left ideals `I` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2312_10799'
```

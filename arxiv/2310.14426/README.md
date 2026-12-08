# The Third Positive Element in the Greedy $B_h$-Set (`arXiv:2310.14426v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Melvyn B. Nathanson's paper *The third positive element in the greedy $B_h$-set* (`arXiv:2310.14426v3`). All paper declarations are scoped inside `namespace Papers.arxiv_2310_14426`.

## Formalization Notes

None.

All formalizable definitions, worked examples, lemmas, corollaries, and theorem statements in the compiled LaTeX source of Melvyn B. Nathanson, *The third positive element in the greedy $B_h$-set* (`arXiv:2310.14426v3`, `main.tex`, lines 1–523 up to `\end{document}`, submitted to arXiv `2023-11-18` with manuscript header date November 19, 2023) hold mathematically as stated and are proved under standard Lean axioms.

## Source & Attribution

- **Title**: *The third positive element in the greedy $B_h$-set*
- **Author**: Melvyn B. Nathanson (Department of Mathematics, Lehman College (CUNY))
- **Copyright**: Copyright © 2023 Melvyn B. Nathanson (retained under the Creative Commons Attribution 4.0 International license; no separate copyright line appears in `main.tex`)
- **Source**: [https://arxiv.org/abs/2310.14426v3](https://arxiv.org/abs/2310.14426v3) (`arXiv:2310.14426v3`; submitted to arXiv `2023-11-18`, manuscript LaTeX header dated November 19, 2023; compiled `main.tex`, lines 1–523 up to `\end{document}`; published in *Palestine Journal of Mathematics* 14 (2025), 213–216, arXiv metadata updated `2025-03-03`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Both the source preprint and this adapted formalization are provided without warranties of any kind (see Section 5 of CC BY 4.0, [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_14426/` and `Papers/arxiv_2310_14426/*.lean`), and `README.md` are an AI-generated Lean 4 formalization adapted from the source preprint, translating its mathematical definitions, worked examples, lemmas, corollaries, and theorem statements and proofs into machine-checked Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- **Coverage**: Every mathematical definition, characterization, worked example, lemma, corollary, and theorem in the compiled TeX source (`main.tex` lines 138–523 up to `\end{document}`) is formalized faithfully.
- **Context outside proved claims**: The concluding prose remarks (`main.tex` lines 452–462) citing Nathanson–O'Bryant for the quasi-polynomial formula for $a_4(h)$ and noting that explicit formulas for $a_k(h)$ ($k \ge 5$) remain open are external bibliographic context rather than proved claims of this paper, while the paper's upper bound $a_4(h) \le h^3 + h^2 + h + 1$ (`main.tex` line 451) is proved in `ThirdElement.lean` (together with explicit evaluations $a_4(2) = 12$ and $a_4(3) = 32$).

## Section-to-Module Mapping

All declarations below are scoped inside `namespace Papers.arxiv_2310_14426`.

| Source Section / Label | Line Range | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Section 1: Sumsets, $B_h$-sets, $r_{A,h}(n)$, cardinality & invariance | `174–238` | `Papers/arxiv_2310_14426/BhSets.lean` | `Papers.arxiv_2310_14426.Set.semigroupSumset`, `Papers.arxiv_2310_14426.Set.IsSemigroupBhSet`, `Papers.arxiv_2310_14426.Set.semigroupRepCount`, `Papers.arxiv_2310_14426.Finset.semigroupSumset`, `Papers.arxiv_2310_14426.Finset.card_semigroupSumset_eq_choose_iff_isSemigroupBhSet`, `Papers.arxiv_2310_14426.Set.isSemigroupBhSet_iff_isAddSidonOfOrder`, `Papers.arxiv_2310_14426.Set.unorderedAddRepCount`, `Papers.arxiv_2310_14426.Set.monotoneAddRepCount`, `Papers.arxiv_2310_14426.Set.monotoneAddRepCount_eq_unorderedAddRepCount`, `Papers.arxiv_2310_14426.Finset.card_nsmul_eq_choose_iff_isAddSidonOfOrder`, `Papers.arxiv_2310_14426.Set.isAddSidonOfOrder_one_iff_monotone`, `Papers.arxiv_2310_14426.Finset.isAddSidonOfOrder_one_iff_coeff`, `Papers.arxiv_2310_14426.Set.isAddSidonOfOrder_vadd_set`, `Papers.arxiv_2310_14426.Set.isAddSidonOfOrder_sub_left`, `Papers.arxiv_2310_14426.Int.exists_vadd_subset_nonneg_min_zero_isAddSidonOfOrder` |
| Section 1: Worked examples $\{0,1,3,7\}$ and $\{0\}\cup\{3^i\}$ | `180–191`, `228–232` | `Papers/arxiv_2310_14426/Examples.lean` | `Papers.arxiv_2310_14426.Finset.two_nsmul_example0137`, `Papers.arxiv_2310_14426.Finset.three_nsmul_example0137`, `Papers.arxiv_2310_14426.Finset.isAddSidon_example0137`, `Papers.arxiv_2310_14426.Finset.unorderedAddRepCount_three_nine_example0137`, `Papers.arxiv_2310_14426.Finset.not_isAddSidonOfOrder_three_example0137`, `Papers.arxiv_2310_14426.Set.isAddSidon_powThreeZero`, `Papers.arxiv_2310_14426.Set.not_isAddSidonOfOrder_three_powThreeZero` |
| Section 1: Greedy $B_h$-set & initial values $a_k(1) = k$, $a_1(h) = 1$, $a_2(h) = h + 1$ | `241–254` | `Papers/arxiv_2310_14426/GreedyBh.lean` | `Papers.arxiv_2310_14426.Nat.IsBhExt`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq`, `Papers.arxiv_2310_14426.Nat.greedyBhPrefix`, `Papers.arxiv_2310_14426.Nat.greedyBhSet`, `Papers.arxiv_2310_14426.Nat.isAddSidonOfOrder_greedyBhSet`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_one_eq`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_one_value`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_two_value` |
| Section 2, Lemma 1 (`Bh-third:lemma:k+1`) | `275–322` | `Papers/arxiv_2310_14426/GreedyBh.lean` | `Papers.arxiv_2310_14426.Finset.isAddSidonOfOrder_insert_mul_max_add_one`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_succ_le_mul_add_one` |
| Section 2, Corollary 1 (unlabelled) | `324–335` | `Papers/arxiv_2310_14426/GreedyBh.lean` | `Papers.arxiv_2310_14426.Nat.geomPartialSumFinset`, `Papers.arxiv_2310_14426.Nat.geomPartialSumSet`, `Papers.arxiv_2310_14426.Nat.isAddSidonOfOrder_geomPartialSumSet`, `Papers.arxiv_2310_14426.Nat.infinite_geomPartialSumSet` |
| Section 2, Corollary 2 (`Bh-third:lemma:ak`) | `337–358` | `Papers/arxiv_2310_14426/GreedyBh.lean` | `Papers.arxiv_2310_14426.Nat.greedyBhSeq_le_sum_range_pow`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_lt_zpow_rat`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_lt_zpow_real`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_lt_pow_nat` |
| Section 2, Theorem 1 (`Bh-third:theorem`) & $a_4(h)$ bound | `362–451` | `Papers/arxiv_2310_14426/ThirdElement.lean` | `Papers.arxiv_2310_14426.Nat.not_isAddSidonOfOrder_insert_greedyBhPrefix_two_of_coeff`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_three_ne_sq_add`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_three_ne_of_lt_sq_add`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_three`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_initial_chain`, `Papers.arxiv_2310_14426.Nat.greedyBhSeq_four_le`, `Papers.arxiv_2310_14426.Nat.exists_infinite_B3_greedy_witness` |
| Umbrella export | `138–523` | `Papers/arxiv_2310_14426/` | Exports `BhSets`, `Examples`, `GreedyBh`, and `ThirdElement` |

## Reusable Infrastructure Used

- `PaperLib.Combinatorics.Additive.HigherSidon`: `Set.IsAddSidonOfOrder`, `Set.isAddSidonOfOrder_two_one_iff_isAddSidon`, `Set.IsAddSidonOfOrder.mono`, `Set.isAddSidonOfOrder_one`, `Set.isAddSidonOfOrder_zero`, `Set.Subsingleton.isAddSidonOfOrder`.
- `PaperLib.Combinatorics.Additive.Sidon`: `Set.IsAddSidon`, `Set.isAddSidon_iff`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib Papers
lake exe axioms --module Papers.arxiv_2310_14426
```

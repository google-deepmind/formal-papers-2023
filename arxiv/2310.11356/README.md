# Formalization of `arXiv:2310.11356v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization of Thomas Karam, *The interplay between bounded ranks of tensors arising from partitions* (`arXiv:2310.11356v1`, DOI `10.1112/mtk.12277`, *Mathematika*, 2024). All definitions, propositions, theorems, corollaries, and illustrative examples are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2310_11356` on Mathlib's canonical `Finpartition` and `PaperLib`'s canonical `Combinatorics.partitionRank`, `Combinatorics.sliceRank`, and `TensorRank.tensorRank` carriers.

## Source & Attribution

- **Title**: *The interplay between bounded ranks of tensors arising from partitions*
- **Author(s)**: Thomas Karam
- **Copyright**: Copyright © 2024 Thomas Karam (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.11356 (`arXiv:2310.11356v1`); DOI: https://doi.org/10.1112/mtk.12277; Mathematika (Rank #218)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2310_11356/Defs.lean`: Core definitions — tensors on finite coordinate subsets, restriction, gluing, slicing, contraction, `R`-rank, standard rank families (`R_tr`, `R_pr`, `R_sr`, `R_flat`), family refinement (`FamilyRefines`), least common refinement (`familyInf`, `familyInfFin`), auxiliary fragmentation families (`R_plus`, `R_minus`, `R_comp`, `R_new`, `R_prime`), cardinality-first total subset order (`subsetKey`, `jMax`, `jMaxIndex`), diagonal tensors (`deltaSet`, `deltaPart`, `deltaId`), and the exponent `cExp d = 3^(-2^(d+1))`.
- `Papers/arxiv_2310_11356/DualAndNaslund.lean`: Linear-algebra support lemmas for dual families and annihilators (`exists_full_support_in_subspace`, `exists_dual_family_supported`, `exists_annihilator_supported`) and a direct proof of Naslund's Lemma 11 (`partitionRank_deltaId`, `rRank_deltaId_ge`).
- `Papers/arxiv_2310_11356/RankBasics.lean`: Rank API (finiteness, subadditivity, scaling, order-1 behavior), Proposition 1.5 (`refinements_do_not_decrease_rank`), family-refinement and `jMax`/`jMaxIndex` monotonicity properties, and the linearly independent split decomposition (Section 2, eq. (2)).
- `Papers/arxiv_2310_11356/Fragmentation.lean`: Slice partition-rank lemmas, Proposition 2.5 (`fragmentation_span`, `hasRRankLe_R_prime_of_fragmentation`, `fragmentation_rank_bound`), Section 1.2 order-4 linear lower bound (`naslund_order4_linear_lower_bound`), and Section 2.1 Examples 2.1–2.4.
- `Papers/arxiv_2310_11356/OnePartitionBoundedness.lean`: Proposition 4.1 (`one_partition_boundedness_le`, `one_partition_boundedness`) and Example 2.2 (`example2_flattening_ranks_bound_tensorRank`).
- `Papers/arxiv_2310_11356/DiagonalBound.lean`: Section 3.1 Examples 3.2–3.4, Theorem 1.4 (`diagonal_bound_subset`, `diagonal_bound_theorem`), and Corollary 1.6 (`diagonal_bound_corollary`).
- `Papers/arxiv_2310_11356/Boundedness.lean`: Inner dependency-elimination induction (`inner_induction_reduction`) and Theorem 1.9 (`boundedness_for_two_ranks_subset`, `boundedness_for_two_ranks`), uniform across all fields and finite coordinate dimensions.
- `Papers/arxiv_2310_11356/MainTheorems.lean`: Theorem 1.10 (`main_theorem_part1`, `main_theorem_part2`, `main_theorem`), Corollary 1.11 (`bounded_tensor_rank_corollary`), and the concrete order-4 non-vacuity witnesses (`nonvacuity_order4_naslund`, `nonvacuity_main_theorem_order4`).
- `Papers/arxiv_2310_11356/CanonicalBridge.lean`: Equivalence bridge (`rRank_univ_eq_combinatorics_partitionRank`, `tensorRank_univ_eq_tensorRank`, `sliceRank_univ_eq_combinatorics_sliceRank`, `partitionRank_univ_eq_combinatorics_partitionRank`, `partitionRank_univ_eq_function_partitionRank`, `partitionRank_univ_eq_function_partitionRank_general`, `flatteningRank_univ_eq_modeFlatteningRank`) and canonical-carrier statements (`partitionRank_le_rRank_of_top_notMem_canonical`, `rRank_eq_one_of_top_mem_canonical`, `rRank_deltaPart_eq_one_of_le_canonical`, `rRank_deltaId_ge_canonical`, `diagonal_bound_theorem_canonical`, `refinements_do_not_decrease_rank_canonical`, `diagonal_bound_corollary_canonical`, `boundedness_for_two_ranks_canonical`, `main_theorem_canonical`, `bounded_tensor_rank_corollary_canonical`, `one_partition_boundedness_canonical`, `partitionRank_deltaId_canonical`, `naslund_order4_linear_lower_bound_canonical`, `example1_fragmentation_order3_canonical`, `example2_flattening_ranks_bound_tensorRank_canonical`, `example3_fragmentation_order4_canonical`, `example4_fragmentation_counterexample_canonical`, `example2_single_partition_lower_bound_canonical`, `example3_not_contained_part_lower_bound_canonical`, `nonvacuity_main_theorem_canonical`) directly on `PaperLib`'s `Combinatorics.partitionRank`, `Combinatorics.sliceRank`, `Function.partitionRank`, `Function.modeFlatteningRank`, and `TensorRank.tensorRank`.
- `Papers/arxiv_2310_11356/`: Umbrella export.

## Statement Correspondence

| Paper Result | Source (`main.tex`) | Lean Declaration (`Papers.arxiv_2310_11356`) |
|---|---|---|
| Definition 1.1 ($R$-rank & $d=1$ remark) | `main.tex:127, 133` | `HasPartRankOne`, `HasRRankOne`, `HasRRankLe`, `rRank`, `rRank_of_card_eq_one`, `rRank_univ_eq_combinatorics_partitionRank`, `tensorRank_univ_eq_tensorRank`, `sliceRank_univ_eq_combinatorics_sliceRank`, `flatteningRank_univ_eq_modeFlatteningRank` |
| Section 1.2 (Order-4 linear bound, Question 1.2) | `main.tex:167-169` | `naslund_order4_linear_lower_bound`, `naslund_order4_linear_lower_bound_canonical` |
| Section 1.2 ($\Delta_P$ rank $1$ & trivial partition rank) | `main.tex:189-191` | `rRank_deltaPart_eq_one_of_le`, `rRank_deltaPart_eq_one_of_le_canonical`, `rRank_eq_one_of_top_mem`, `rRank_eq_one_of_top_mem_canonical`, `partitionRank_le_rRank_of_top_notMem`, `partitionRank_le_rRank_of_top_notMem_canonical` |
| Naslund Lemma 11 ($\pr \Delta_d = n$) | `main.tex:191` | `partitionRank_deltaId`, `partitionRank_deltaId_canonical`, `rRank_deltaId_ge`, `rRank_deltaId_ge_canonical` |
| Theorem 1.4 (Diagonal bound) | `main.tex:199` | `diagonal_bound_theorem`, `diagonal_bound_theorem_canonical`, `diagonal_bound_subset` |
| Section 1.3 ($\prec$ preorder & extreme families) | `main.tex:205-207` | `FamilyRefines`, `familyRefines_refl`, `familyRefines_trans`, `familyRefines_of_subset`, `familyRefines_R_tr`, `familyRefines_top`, `familyRefines_R_pr` |
| Proposition 1.5 (Refinement monotonicity) | `main.tex:213` | `refinements_do_not_decrease_rank`, `refinements_do_not_decrease_rank_canonical` |
| Corollary 1.6 (Separation corollary) | `main.tex:217` | `diagonal_bound_corollary`, `diagonal_bound_corollary_canonical` |
| Definition 1.8 (Least common refinement) | `main.tex:229` | `familyInf`, `familyInfFin` |
| Theorem 1.9 (Boundedness for two ranks) | `main.tex:237` | `boundedness_for_two_ranks`, `boundedness_for_two_ranks_canonical`, `boundedness_for_two_ranks_subset` |
| Theorem 1.10 (Main dichotomy; Question 1.7) | `main.tex:225, 242` | `main_theorem`, `main_theorem_canonical`, `main_theorem_part1`, `main_theorem_part1_canonical`, `main_theorem_part2`, `main_theorem_part2_canonical` |
| Corollary 1.11 (Bounded tensor rank) | `main.tex:267` | `bounded_tensor_rank_corollary`, `bounded_tensor_rank_corollary_canonical` |
| Examples 2.1–2.4 (Fragmentation examples) | `main.tex:314-332` | `example1_fragmentation_order3`, `example1_fragmentation_order3_canonical`, `example2_flattening_ranks_bound_tensorRank`, `example2_flattening_ranks_bound_tensorRank_canonical`, `example3_fragmentation_order4`, `example3_fragmentation_order4_canonical`, `example4_fragmentation_counterexample`, `example4_fragmentation_counterexample_canonical` |
| Proposition 2.5 (Fragmentation) | `main.tex:343` | `fragmentation_span`, `fragmentation_rank_bound` |
| Examples 3.1–3.4 (Diagonal examples) | `main.tex:377-387` | `rRank_deltaId_ge`, `rRank_deltaId_ge_canonical`, `example2_single_partition_lower_bound`, `example2_single_partition_lower_bound_canonical`, `example3_not_contained_part_lower_bound`, `example3_not_contained_part_lower_bound_canonical`, `example4_common_part_reduction` |
| Proposition 4.1 (One-partition case) | `main.tex:445` | `one_partition_boundedness`, `one_partition_boundedness_canonical`, `one_partition_boundedness_le` |

## Formalization Notes

None.

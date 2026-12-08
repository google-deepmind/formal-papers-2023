# Optimization Perspectives on Shellsort (`arXiv:2301.00316`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, Shellsort correctness and
`h`-sortedness preservation theorems, Frobenius inversion-span bounds, Pratt-23 worst-case
complexity analysis, parameterized template-function properties, grid-search combinatorics, and
compiled table checks from *Optimization Perspectives on Shellsort* (`arXiv:2301.00316`).

All theorems in this formalization are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s. Because `arXiv:2301.00316` is primarily
an empirical optimization study, its Monte Carlo operation averages and Python wall-clock
timing tables (Tables 3–6 and Figure 1, measured over 1000 Fisher–Yates shuffles on an Intel
Xeon W-3225) are experimental measurements outside the scope of formal proof.

## Source & Attribution

- **Title**: *Optimization Perspectives on Shellsort*
- **Author(s)**: Oscar Skean, Richard Ehrenborg, Jerzy W. Jaromczyk
- **Copyright**: Copyright © 2023 Oscar Skean, Richard Ehrenborg, Jerzy W. Jaromczyk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00316 (`arXiv:2301.00316v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2301_00316/`](Papers/arxiv_2301_00316/) — Re-export umbrella module.
- [`Papers/arxiv_2301_00316/Defs.lean`](Papers/arxiv_2301_00316/Defs.lean) — Core definitions: valid gap sequences
  (`IsValidGapSequence`), `k`-inversions (`IsKInversion`), `k`-sortedness (`IsKSorted`),
  residue subarrays (`kSubarray`), gapped insertion-sort passes (`gapPass`), Shellsort
  (`shellsort`), comparison-query Shellsort (`shellsortQ` in
  `Cslib.FreeM (Cslib.Query.LEQuery α)`), exchange/comparison counters, baseline sequences
  (Ciura, Tokuda, Pratt-23/25/34, `2.25` geometric extension), parameterized templates
  `Ours-A` (`templateA`) and `Ours-B` (`templateB`), Table 2 instantiations, and discrete
  parameter grid spaces (`GridASpace`, `GridBSpace`).
- [`Papers/arxiv_2301_00316/Shellsort.lean`](Papers/arxiv_2301_00316/Shellsort.lean) — Algorithmic correctness:
  permutation preservation (`gapPass_perm`, `shellsort_perm`), elimination of `k`-inversions
  (`isKSorted_gapPass`), Knuth–Pratt `h`-sortedness preservation
  (`isKSorted_gapPass_of_isKSorted`), full Shellsort sortedness (`shellsort_monotone`,
  `shellsortQ_isSort`), equivalence of the `1`-pass with `List.insertionSort`
  (`gapPass_one_eq_insertionSort`), exact identity between `Cslib.AdjacentSortTrace.compute`
  swap lengths and `listInversionCount`, and exact two-sided comparison/exchange bounds
  (`shellsortComparisons_bounds`).
- [`Papers/arxiv_2301_00316/FrobeniusPratt.lean`](Papers/arxiv_2301_00316/FrobeniusPratt.lean) — Theoretical background
  from Section 2: additive closure of `k`-sortedness
  (`isKSorted_of_mem_addSubmonoid_closure`), Frobenius inversion-span upper bound
  (`inversion_span_le_frobeniusNumber`) and sharpness witness
  (`exists_inversion_span_eq_frobeniusNumber`), the `N / 2` inversion bound for `2`- and
  `3`-sorted arrays (`inversions_le_half_of_two_three_sorted`), smooth-number equivalence for
  `Pratt-23` (`mem_smoothNumbers_four_iff_pratt23Set`), and Pratt's `O(N log² N)` worst-case
  exchange and comparison bounds (`pratt23_exchanges_le`, `pratt23_comparisons_le`).
- [`Papers/arxiv_2301_00316/Templates.lean`](Papers/arxiv_2301_00316/Templates.lean) — Template and baseline analysis
  from Sections 2–4: `(a, b) ↔ (c, d)` swap symmetry (`templateA_swap`,
  `evalGridA_swapGridA`), monotonicity and growth (`templateA_monotone`, `templateB_monotone`,
  `templateB_unbounded`), exact grid cardinalities (`card_gridASpace`, `card_gridBSpace`,
  `card_gridASymmCanon`), exponential direct gap-sequence search space `2 ^ (N - 2)`
  (`card_validGapSubsets`, `card_gridASpace_lt_validGapSubsets`,
  `card_gridBSpace_lt_validGapSubsets`), Tokuda initial terms and strict monotonicity
  (`tokuda_initial_terms`, `tokuda_strictMono`), Ciura validity and `2.25` geometric extension
  (`extendGeometric225_valid`), compiled-table discrepancy witnesses, and unconditional
  non-degenerate joint witnesses (`shellsort_pratt23_joint_witness`,
  `frobenius_three_five_joint_witness`).

## Upstream Libraries Reused

- `Mathlib.Data.List.Sort` (`List.insertionSort`, `List.orderedInsert`, `List.perm_insertionSort`,
  `List.pairwise_insertionSort`)
- `Mathlib.NumberTheory.FrobeniusNumber` (`FrobeniusNumber`, `frobeniusNumber_iff`,
  `frobeniusNumber_pair`)
- `Mathlib.NumberTheory.SmoothNumbers` (`Nat.smoothNumbers`, `Nat.smoothNumbersUpTo`,
  `Nat.equivProdNatSmoothNumbers`)
- `Cslib.Algorithms.Lean.Query.Sort.Insertion.{Defs,Lemmas}`,
  `Cslib.Algorithms.Lean.Query.Sort.{IsSort,LEQuery}`, `Cslib.Algorithms.Lean.Query.FreeM`
  (`Cslib.Query.insertionSort`, `Cslib.Query.IsSort`, `Cslib.FreeM.countQueries`,
  `Cslib.FreeM.eval`)
- `CslibFrontier.Algorithms.Lean.Sort.AdjacentTrace` (`Cslib.AdjacentSortTrace.compute`,
  `Cslib.AdjacentSortTrace.components_compute`)

## Source-to-Lean Correspondence

| Paper Reference (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2301_00316.*`) |
| :--- | :--- |
| §1 (`main.tex:84`): gap sequences, `k`-inversions, `k`-sortedness | `IsValidGapSequence`, `IsKInversion`, `IsKSorted`, `isKSorted_iff_not_isKInversion`, `isKSorted_one_iff_monotone` |
| §1 (`main.tex:84`): `k`-pass, final `1`-pass, Shellsort correctness | `gapPass`, `shellsort`, `gapPass_perm`, `isKSorted_gapPass`, `gapPass_one_eq_insertionSort`, `shellsort_perm`, `shellsort_monotone`, `shellsortQ_isSort` |
| §2 (`main.tex:108`): comparisons & exchanges | `listInversionCount_eq_card`, `adjacentSortTrace_requests_length_eq_listInversionCount`, `insertionSort_countQueries_bounds`, `gapPassQ_countQueries_bounds`, `shellsortComparisons_bounds` |
| §2 (`main.tex:101–102`): Frobenius inversion bound & tightness | `isKSorted_of_mem_addSubmonoid_closure`, `inversion_span_le_frobeniusNumber`, `exists_inversion_span_eq_frobeniusNumber`, `frobeniusNumber_two_three`, `inversions_le_half_of_two_three_sorted` |
| §2 (`main.tex:99`, Table 1 `main.tex:130`): Pratt-23 `O(N log² N)` | `mem_smoothNumbers_four_iff_pratt23Set`, `pratt23Gaps_valid`, `pratt23Gaps_ten`, `pratt23Gaps_length_le`, `pratt23_exchanges_le`, `pratt23_comparisons_le` |
| §2 Table 1 (`main.tex:118–122`, §4 `main.tex:181`): Ciura & Tokuda | `ciura128_valid`, `ciura1000_valid`, `ciuraLarge_valid`, `extendGeometric225_valid`, `tokuda_initial_terms`, `tokuda_strictMono` |
| §3 (`eq:formatA`, `eq:formatB`, `main.tex:166–168`) & §4.1 (`main.tex:188`) | `templateA`, `templateB`, `templateA_swap`, `evalGridA_swapGridA`, `templateA_monotone`, `templateB_monotone`, `templateB_eq_of_floor_eq`, `templateB_unbounded` |
| §4 (`main.tex:175–188`): grid sizes, symmetry reduction & direct search | `card_gridASpace`, `card_gridBSpace`, `exists_isGridACanon_evalGridA_eq`, `card_gridASymmCanon`, `card_validGapSubsets`, `card_gridASpace_lt_validGapSubsets`, `card_gridBSpace_lt_validGapSubsets` |
| Joint non-degenerate witnesses | `shellsort_pratt23_joint_witness`, `frobenius_three_five_joint_witness` |

## Formalization Notes

During verification against the compiled source `main.tex`
(`arXiv:2301.00316`), four arithmetic table/text discrepancies were identified and recorded
with formal witnesses proved under standard Lean axioms:

1. **Pratt-25 initial terms (`table:masterlist`, `main.tex:132`)**: Table 1 lists
   `1 2 4 5 8 10 15 16 ...` for `Ordered 2^p · 5^q`, whereas `15 = 3 · 5` is divisible by `3`
   and therefore does not belong to `{2^p · 5^q | p, q ∈ ℕ}`. Verified by
   `Papers.arxiv_2301_00316.fifteen_not_mem_pratt25Set`.
2. **Pratt-34 initial terms (`table:masterlist`, `main.tex:134`)**: Table 1 lists
   `1 3 4 9 12 16 24 ...` for `Ordered 3^p · 4^q`, whereas `24 = 3 · 2^3` has odd `2`-adic
   valuation and therefore does not belong to `{3^p · 4^q | p, q ∈ ℕ}`. Verified by
   `Papers.arxiv_2301_00316.twentyFour_not_mem_pratt34Set`.
3. **Ours-B10000-Comp formula vs. printed initial terms (`table:masterlist`, `main.tex:128`;
   `table:params`, `main.tex:151`)**: Evaluating `eq:formatB`,
   `k_B(i) = ⌊a · b^⌊i / c⌋ + d⌋`, at the printed parameters
   `(a, b, c, d) = (4.0816, 8.5714, 2.2449, 0)` yields `[4, 4, 4, 34, 34, 299, 299, ...]`
   (`oursB10000Comp_initial_values`) and never takes the value `10` printed in Table 1
   (`1 4 10 27 72 187 488 ...`, which aligns with omitting the floor on `i / c`). Verified by
   `Papers.arxiv_2301_00316.oursB10000Comp_ne_ten`.
4. **Ours-B grid cardinality (`main.tex:177` vs. `main.tex:188`)**: Section 4 (`main.tex:177`)
   specifies `50` linearly spaced values each for `a, b, c` and `11` integer values for
   `d ∈ {0, ..., 10}`, giving `50^3 · 11 = 1,375,000` parameter sets (`card_gridBSpace`),
   strictly below the prose remark "over 1.5 million sets of parameters" at `main.tex:188`.
   Verified by `Papers.arxiv_2301_00316.card_gridBSpace_lt_1500000`.

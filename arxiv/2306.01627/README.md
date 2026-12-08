# Distinct Eigenvalues of the Transposition Graph (`arXiv:2306.01627v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

`sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of:

- **Title**: *Distinct eigenvalues of the Transposition graph*
- **Authors**: Elena V. Konstantinova, Artem Kravchuk
- **Journal**: *Linear Algebra and its Applications* (2024), DOI `10.1016/j.laa.2024.03.011`
- **arXiv**: [2306.01627v1](https://arxiv.org/abs/2306.01627) (`arXiv:2306.01627v1`)
- **Read-only source**: `main.tex`,
  `table.tex`
- **Umbrella target**: `'Papers.arxiv_2306_01627'` ([`Papers/arxiv_2306_01627/`](Papers/arxiv_2306_01627/))

## Source & Attribution

- **Title**: *Distinct eigenvalues of the Transposition graph*
- **Author(s)**: Elena V. Konstantinova, Artem Kravchuk
- **Copyright**: Copyright © 2023 Elena V. Konstantinova, Artem Kravchuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.01627 (`arXiv:2306.01627v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Carriers

Every declaration in `Papers/arxiv-2306.01627/` lives strictly inside
`namespace Papers.arxiv_2306_01627` and uses canonical carriers from `Mathlib`, `TauCeti`, and
`PaperLib`:

- **Transposition graph $T_n$**: `SimpleGraph.transpositionGraph n` on `Equiv.Perm (Fin n)` from
  `PaperLib.Combinatorics.SpectralGraph.CayleySpectrum`, proved connected, bipartite
  ($2$-colorable), $\binom{n}{2}$-regular, of order $n!$, edge-transitive, and of diameter $n - 1$.
- **Small-$n$ canonical models**: `⊤ : SimpleGraph (Fin 2)` ($K_2$) and
  `completeBipartiteGraph (Fin 3) (Fin 3)` ($K_{3,3}$) from `Mathlib`, together with canonical
  metric predicates `SimpleGraph.IsDistanceRegular`, `SimpleGraph.IsDistanceTransitive`, and
  `SimpleGraph.IntersectionArray` from `PaperLib.Combinatorics.SimpleGraph.DistanceRegular`.
- **Normal Cayley eigenvalues & Specht characters**: Zieschang's block-diagonalization of the
  adjacency operator on $\mathbb{C}^G$ (`SimpleGraph.charpoly_adjMatrix_rightCayley`,
  `SimpleGraph.normalCayleyCharVal`) paired with `TauCeti`'s integral/rational/complex Specht
  modules (`TauCeti.spechtModule`, `TauCeti.spechtModuleℂ`, `Nat.Partition.totalContent`) to
  establish Frobenius's formula and the partition row-sum eigenvalue characterization.

## Module Overview

1. [`Papers/arxiv-2306.01627/DistanceRegularity.lean`](Papers/arxiv_2306_01627/DistanceRegularity.lean):
   - Section 1 structural invariants (`transpositionGraph_structure`,
     `transpositionGraph_structure_of_two_le`, `isBipartite_transpositionGraph`).
   - Complete distance-regularity and distance-transitivity classification: explicit graph
     isomorphisms $T_2 \cong K_2$ (`transpositionGraphTwoIsoTop`) and $T_3 \cong K_{3,3}$
     (`transpositionGraphThreeIsoCompleteBipartiteThree`), distance-regularity and
     distance-transitivity at $n = 2, 3$, refutations of the unqualified $n \ge 2$ and $n \ge 3$
     claims, and sharp proofs for all $n \ge 4$ (`not_isDistanceRegular_transpositionGraph`,
     `not_isDistanceTransitive_transpositionGraph`).
2. [`Papers/arxiv-2306.01627/TranspositionGraph.lean`](Papers/arxiv_2306_01627/TranspositionGraph.lean):
   - Spectral integrality (`exists_int_eq_of_mem_spectrumMultiset_transpositionGraph`) and
     bipartite spectral symmetry with multiplicities
     (`neg_mem_spectrumMultiset_transpositionGraph_iff`,
     `eigenvalueMultiplicity_transpositionGraph_neg`, `map_neg_spectrumMultiset_transpositionGraph`).
   - Zieschang's normal Cayley eigenvalue theorem (Theorem 1, eq. (1):
     `normalCayleyCharVal_re_eq_sum_div`, `mem_spectrumMultiset_rightCayley_iff_eq_sum_div`,
     `mem_spectrumMultiset_rightCayley_iff_exists_isIrreducible_sum_div`,
     `zieschang_normalCayley_eigenvalues`).
   - Row-sum total content formulas, Frobenius's transposition character ratio
     (eq. (2): `spechtChar_swap_div_finrank_eq_row_sum`,
     `character_spechtModuleℂ_swap_div_one_eq_row_sum`,
     `character_spechtModuleℂ_div_one_eq_row_sum_of_isSwap`), and the partition row-sum spectral
     equivalence (eq. (3): `sum_isSwap_character_spechtModuleℂ_div_one`,
     `row_sum_mem_spectrumMultiset_transpositionGraph`,
     `mem_spectrumMultiset_transpositionGraph_iff_row_sum`).
3. [`Papers/arxiv-2306.01627/PartitionFamilies.lean`](Papers/arxiv_2306_01627/PartitionFamilies.lean):
   - `listContent2` and `partitionOfList` closed bridge to `Nat.Partition.totalContent`.
   - Sorted-parts and `totalContent` proofs for the first 7 explicit partition families in
     Table 1 and Section 3 (`zeroOddPartition`, `zeroEvenPartition`, `kk22Lemma5Partition`,
     `oneEvenPartition`, `evenQuarterPartition`, `oddUpperPartition`, `evenUpperPartition`).
4. [`Papers/arxiv-2306.01627/TechnicalLemmas.lean`](Papers/arxiv_2306_01627/TechnicalLemmas.lean):
   - Sorted-parts and `totalContent` proofs for the 4 residue-modulo-$4$ partition families
     (`evenModZeroPartition`, `oddModOnePartition`, `evenModTwoPartition`, `oddModThreePartition`).
   - All Table 1 and Section 3 spectral membership lemmas (Lemma 1 `kk_22_l5`,
     Lemma 2 `eigens_01`, Lemma 3 `replace2_3`, `evenQuarterPartition_eq_replace2_3`,
     Lemma 4 `even_0_n_4_4`, Lemma 5 `odd_n2`, Lemma 6 `even_n2`, Lemma 7 `even_mod0`,
     Lemma 8 `odd_mod1`, Lemma 9 `even_mod2`, Lemma 10 `odd_mod3`, and
     `floor_sub_three_div_four_add_one_mem_spectrumMultiset` for $n \ge 19$).
5. [`Papers/arxiv-2306.01627/MainTheorem.lean`](Papers/arxiv_2306_01627/MainTheorem.lean):
   - $0 \in \mathrm{Spec}(T_n)$ for $n \ge 4$ (`zero_mem_spectrumMultiset_transpositionGraph`).
   - Theorem 2 (`[KK22, Theorem 2]`): `kk22_theorem2_explicit`, `kk22_theorem2`, and
     `mem_spectrumMultiset_transpositionGraph_of_abs_le_tenth`.
   - Section 2 interval covering (`sec2_odd_covering`, `sec2_even_covering`) and
     counterexamples for the even upper-subsegment bound (`even_upper_misprint_interval_empty`,
     `sec2_even_upper_segment_counterexample`).
   - Main Theorem (Theorem 3): `segment_0_n2_theorem` showing every integer
     $m \in [-\frac{n-4}{2}, \frac{n-4}{2}]$ lies in `(transpositionGraph n).spectrumMultiset` for
     all $n \ge 19$, plus the exact real characterization
     `mem_spectrumMultiset_transpositionGraph_iff_exists_int_of_abs_le` and concrete intended-domain
     witnesses on $T_{14}$, $T_{19}$, $T_{20}$, and $T_{22}$.

## Formalization Notes

Two repairable statement issues in `arXiv:2306.01627v1` were
resolved with formal counterexamples and sharp repaired theorems, and minor non-statement display
typos in intermediate Section 3 calculations are noted below:

1. **Section 1 distance-regularity and distance-transitivity (`main.tex:96`, `arXiv:2306.01627v1`)**:
   The source states that for $n \ge 2$, $T_n$ is not distance-regular and hence not
   distance-transitive. In fact, $T_2 \cong K_2$ (`Papers.arxiv_2306_01627.transpositionGraphTwoIsoTop`)
   and $T_3 \cong K_{3,3}$
   (`Papers.arxiv_2306_01627.transpositionGraphThreeIsoCompleteBipartiteThree`) are both
   distance-transitive and distance-regular
   (`Papers.arxiv_2306_01627.isDistanceRegular_transpositionGraph_two`,
   `Papers.arxiv_2306_01627.isDistanceTransitive_transpositionGraph_two`,
   `Papers.arxiv_2306_01627.isDistanceRegular_transpositionGraph_three`,
   `Papers.arxiv_2306_01627.isDistanceTransitive_transpositionGraph_three`), refuting the
   unqualified $n \ge 2$ and $n \ge 3$ claims
   (`Papers.arxiv_2306_01627.not_forall_two_le_not_isDistanceRegular_transpositionGraph`,
   `Papers.arxiv_2306_01627.not_forall_two_le_not_isDistanceTransitive_transpositionGraph`,
   `Papers.arxiv_2306_01627.not_forall_three_le_not_isDistanceRegular_transpositionGraph`,
   `Papers.arxiv_2306_01627.not_forall_three_le_not_isDistanceTransitive_transpositionGraph`).
   For every $n \ge 4$, $(0\; 1\; 2)$ and $(0\; 1)(2\; 3)$ lie at distance $2$ from $1$ with $3$
   and $2$ common neighbors with $1$ respectively, so non-distance-regularity and
   non-distance-transitivity hold sharply for all $n \ge 4$
   (`Papers.arxiv_2306_01627.not_isDistanceRegular_transpositionGraph`,
   `Papers.arxiv_2306_01627.not_isDistanceTransitive_transpositionGraph`).
2. **Section 2 and Table 1 even upper-subsegment lower bound (`main.tex:151` and `table.tex:24`, `arXiv:2306.01627v1`)**:
   Both the inline table in Section 2 and the corresponding row in Table 1
   print the second even-$n$ subsegment as $[\frac{n+2}{2}, \frac{n-4}{2}]$,
   which is empty for every $n \in \mathbb{N}$
   (`Papers.arxiv_2306_01627.even_upper_misprint_interval_empty`) and misses integers in
   $[0, \frac{n-4}{2}]$ such as $\lambda = 6$ at $n = 20$
   (`Papers.arxiv_2306_01627.sec2_even_upper_segment_counterexample`). Lemma 6
   itself (`main.tex:224,248`) assumes and proves the sharp lower bound
   $\frac{n+2}{4} \le \lambda \le \frac{n-4}{2}$, which completes the even-$n$ covering in
   `Papers.arxiv_2306_01627.sec2_even_covering` and yields `Papers.arxiv_2306_01627.segment_0_n2_theorem`
   for all $n \ge 19$.
3. **Non-statement display typos in Section 3 and Table 1**:
   - `main.tex:193` (proof of Lemma 4): stray `[` before the reference to Lemma 3 (`Lemma [3`).
   - `main.tex:224` and `table.tex:23-24`: missing closing parenthesis `)` after `1 × (...)` in
     the tuple displays.
   - `main.tex:266-267` (proof of Lemma 7): intermediate sum `(5)` prints
     `j=4` to `3+(n-20)/4` with `2*(2-j+1)` instead of `j=5` to `4+(n-20)/4` with `2*(2-2j+1)`,
     and term `(6)` omits the factor `2` before `5+(n-20)/4`; the simplified terms `(1)-(6)` and
     total `n/4` are exact.
   - `main.tex:298-299` (proof of Lemma 8): term `(3)` omits the factor `4` and
     sum `(4)` prints upper limit `j + (n-13)/4` instead of `3 + (n-13)/4`; the simplified terms
     `(1)-(5)` and total `(n-1)/4` are exact.
   - `main.tex:319-320` (proof of Lemma 9): term `(4)` prints `4)` for `(4)` and
     sum `(5)` prints upper limit `j + (n-22)/4` instead of `4 + (n-22)/4`; the simplified terms
     `(1)-(7)` and total `(n-2)/4` are exact.

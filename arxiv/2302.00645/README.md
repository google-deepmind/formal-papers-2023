# Formalization of Hunter Waldron, *A Combinatorial Proof of a Partition Perimeter Inequality* (`arXiv:2302.00645`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A combinatorial proof of a partition perimeter inequality*
- **Author(s)**: Hunter Waldron
- **Copyright**: Copyright © 2023 Hunter Waldron (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00645 (`arXiv:2302.00645v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This directory contains a formalization in Lean 4 (`v4.36.0`, `module` system) of every compiled theorem, proposition, lemma, algorithmic bijection/injection, figure witness, and closing remark in Hunter Waldron's *A Combinatorial Proof of a Partition Perimeter Inequality* (`arXiv:2302.00645`, `draft.tex`). All declarations live in `namespace Papers.arxiv_2302_00645` and are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external `megatheorem` axioms.

Three statement discrepancies in the compiled source text are documented in [Formalization Notes](#formalization-notes): for each discrepancy, the formalization proves explicit counterexample/refutation theorems for the literal phrasing alongside the sharp repaired statements matching the paper's combinatorial proofs.

## Module Map

- [Papers/arxiv_2302_00645/](Papers/arxiv_2302_00645/): root re-export module for the formalization.
- [Defs.lean](Papers/arxiv_2302_00645/Defs.lean): fixed-perimeter partition families (`perimRestrictedParts` = $h_m(n)$, `perimCountRestricted` = $g_m(n)$, `perimOddParts`, `perimDistinctParts`, `perimModEqOne`), adjacent-gap predicates (`HasMinGap`, `HasMaxGap`, `HasMaxGapAndSmallestLt`, `perimMinGap`, `perimMaxGapAndSmallestLt`), conjugation multiplicity duality (`count_conjugate_parts_eq_rowLen_sub`, `countRestricted_conjugate_iff`, `mem_perimCountRestricted_conjugate_iff`), `m`-modular diagrams (`modularDiagramRow`, `modularDiagram`), `m`-regularity condition `(*)` (`IsMRegular`, `isMRegular_iff_toPartition_not_dvd`, `isMRegular_iff_toSigmaPartition_not_dvd`), size-based background theorems (`euler_partition_theorem`, `glaisher_partition_theorem`), and Figures 2–3 witnesses (`modularDiagram_figure2_witness`, `conjugate_figure3_witness`).
- [CongruenceLemma.lean](Papers/arxiv_2302_00645/CongruenceLemma.lean): modular-diagram bijection: `compModSet`, `compPartsInLastIn`, `collapseModBlocks`, `congruenceEquiv`, `congruence_lemma`, Figure 5 witness `congruence_figure5_witness`, and `n = 0` sharpness `congruence_lemma_sharpness_zero`.
- [ExampleProposition.lean](Papers/arxiv_2302_00645/ExampleProposition.lean): perimeter-conjugation composition proposition: `hasMaxGapAndSmallestLt_toSigmaPartition_iff`, `compLeLastLt`, `compLenNoConsecOnes`, `examplePropositionEquiv`, `example_proposition`, and `example_proposition_truncation_sharpness`.
- [FibonacciRemarks.lean](Papers/arxiv_2302_00645/FibonacciRemarks.lean): Closing Remarks Fibonacci composition bijections: `compOddParts`, `compOneTwoLastOne`, `compGtOne`, `compOddOneTwoEquiv`, `compOneTwoGtOneEquiv`, `card_compGtOne_succ`, `card_compOneTwoLastOne`, `card_compOddParts`, and `fibonacci_witnesses`.
- [FuTangPerimeter.lean](Papers/arxiv_2302_00645/FuTangPerimeter.lean): Munagi's and Huang's composition theorems (`munagi_composition_theorem`, `huang_composition_theorem`), last-block shifting and `Composition.perimeterEquiv` subtype equivalences (`shiftLastComp`, `shiftLastEquiv`, `perimFinsetEquiv`, `shiftLastSubtypeEquiv`), and the Fu–Tang and Straub perimeter theorems (`fu_tang_perimeter_theorem`, `straub_perimeter_theorem`).
- [FuTangRefinement.lean](Papers/arxiv_2302_00645/FuTangRefinement.lean): repaired Fu–Tang refinement: `congruenceRuns`, `runEndIndices`, `fuTangFamily1Repaired`, `fuTangFamily1Literal`, `fuTangFamily2`, `fuTangFamily1RepairedEquiv`, `fuTangFamily2Equiv`, and `fu_tang_generalization_repaired`.
- [FuTangDisproofs.lean](Papers/arxiv_2302_00645/FuTangDisproofs.lean): literal Family 1 gap disproofs (`fu_tang_generalization_literal_false_3_1_1`, `fu_tang_generalization_literal_false_5_1_1`, `fu_tang_generalization_literal_false_7_1_2`, `fu_tang_generalization_literal_false_8_1_2`, `fu_tang_generalization_literal_false`) and the `(7, 1, 1)` Figure 1 non-vacuity witness (`fu_tang_generalization_repaired_witness_7_1_1`).
- [PhiInjection.lean](Papers/arxiv_2302_00645/PhiInjection.lean): fixed-perimeter partition count (`card_partitions_perimeter`), Section 3's six-family bijection chain (`compMRegular`, `compNotDvd`, `compPartsLeLastLt`, `perimRestrictedPartsEquivMRegular`, `compNotDvdEquivPartsLeLastLt`, `compPartsLeLastLtEquivMaxGap`, `perimMaxGapEquivCountRestricted`, `compNotDvdEquivCountRestricted`), algorithmic injection `φ` (`phiStep`, `phiAux`, `SuffixRegular`, `phi`), explicit right-to-left left inverse (`phiInvStep`, `phiInvAux`, `phi_injective`), and Figure 6 witness `phi_figure6_witness`.
- [MainResult.lean](Papers/arxiv_2302_00645/MainResult.lean): repaired main inequality and literal disproof: `main_result_repaired`, `main_result_sub_nonneg`, `main_result_literal_false_3_4`, and `main_result_literal_false`, plus Closing Remarks refinements: strict inequality for $n > m > 2$ (`nonImageComp`, `nonImageComp_not_mem_range_phi`, `main_result_strict_of_gt`), equality for $n \le m$ (`perimRestrictedParts_eq_perimCountRestricted_of_lt`, `card_perimRestrictedParts_diag`, `card_perimCountRestricted_diag`, `main_result_eq_of_le`, `perimRestrictedParts_ne_perimCountRestricted_diag`), and $\varphi = \mathrm{id}$ at $m = 2$ (`compMRegular_two_eq_compNotDvd`, `phi_two_eq_id`, `straub_perimeter_theorem_via_phi`).

## Shared Upstream Foundations

This formalization builds directly on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers and theorems:

- `Mathlib`: `YoungDiagram`, `Nat.Partition`, `Composition`, `Nat.fib`.
- `TauCeti`: `TauCeti.shapePartition`, `TauCeti.Nat.Partition.ones`, `YoungDiagram.ofPartition_conjugate`.
- `PaperLib`:
  - `PaperLib.Combinatorics.Enumerative.GlaisherBijection`: `Nat.Partition.card_odds_eq_card_distincts_bijective`, `Nat.Partition.card_restricted_eq_card_countRestricted_bijective`.
  - `PaperLib.Combinatorics.Enumerative.PartitionStats`: `Nat.Partition.largestPart`, `Nat.Partition.smallestPart`, `Nat.Partition.card_conjugate_parts`.
  - `PaperLib.Combinatorics.Enumerative.PartitionPerimeter.Basic`: `YoungDiagram.perimeter`, `Nat.Partition.perimeter`, `Nat.Partition.perimeter_conjugate`, `Nat.Partition.le_perimeter_sq`.
  - `PaperLib.Combinatorics.Enumerative.PartitionPerimeter.Bijection`: `Composition.toPartition`, `Composition.toSigmaPartition`, `Nat.Partition.toComposition`, `Composition.perimeterEquiv`.
  - `PaperLib.Combinatorics.Enumerative.PartitionPerimeter.Enumeration`: `Composition.toYoungDiagram`, `YoungDiagram.toComposition`, `Composition.youngPerimeterEquiv`, `Nat.Partition.perimeterFinset`, `YoungDiagram.perimeterFinset`, Figure 4 witness (`Composition.partitionPerimeter_witnesses`).
  - `PaperLib.Combinatorics.Enumerative.RestrictedComposition.Basic`: `Composition.huangLeft`, `Composition.huangRight`, `Composition.generatingSeries`.
  - `PaperLib.Combinatorics.Enumerative.RestrictedComposition.GeneratingSeries`: rational generating-series equations for `HuangLeftList` and `HuangRightList`.
  - `PaperLib.Combinatorics.Enumerative.RestrictedComposition.HuangIdentity`: `Composition.card_huangLeft_eq_card_huangRight`, `Composition.card_modEq_one_eq_card_ge`.

## Formalization Notes

All citations refer to `draft.tex` (`arXiv:2302.00645`, Hunter Waldron, *A Combinatorial Proof of a Partition Perimeter Inequality*). Every discrepancy below is formalized with both a public counterexample/disproof theorem under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and the sharp repaired statement aligned with the paper's combinatorial constructions.

1. **Direction of the main partition perimeter inequality (`draft.tex:34-36, 94-97`, )**
   - **Compiled source statement**: Writes $h_m(n) - g_m(n) \ge 0$ for all $m \ge 2$ and $n \ge 1$ (citing Theorem 7.6 in Amdeberhan, Andrews, and Ballantine).
   - **Discrepancy and counterexample**: At $(m, n) = (3, 4)$, the five partitions in $h_3(4)$ are $(4), (2,1,1), (2,2,1), (2,2,2), (1,1,1,1)$ (corresponding via $\pi^{-1}$ to the five $3$-regular compositions $(4), (2,1,1), (1,2,1), (1,1,2), (1,1,1,1)$), so $h_3(4) = 5$. By contrast, the six partitions in $g_3(4)$ are $(4), (3,1), (3,2), (3,3), (2,1,1), (2,2,1)$ (corresponding via Section 3's bijection `(3) ↔ (6)` to the six compositions with parts $\not\equiv 0 \pmod 3$: $(4), (2,2), (2,1,1), (1,2,1), (1,1,2), (1,1,1,1)$), so $g_3(4) = 6$ and $h_3(4) - g_3(4) = -1 < 0$.
   - **Formalization**: `Papers.arxiv_2302_00645.main_result_literal_false_3_4` and `Papers.arxiv_2302_00645.main_result_literal_false` refute the literal inequality $h_m(n) - g_m(n) \ge 0$. Section 3's explicit injection $\varphi$ proves the reversed inequality $h_m(n) \le g_m(n)$ (`Papers.arxiv_2302_00645.main_result_repaired`) and $0 \le g_m(n) - h_m(n)$ (`Papers.arxiv_2302_00645.main_result_sub_nonneg`), matching the Closing Remarks strict inequality $h_m(n) < g_m(n)$ for $n > m > 2$ (`main_result_strict_of_gt`).

2. **Boundary gap indexing in the Fu–Tang refinement (`draft.tex:115-135`, )**
   - **Compiled source statement**: In Family 1 (`draft.tex:120-128`), the text writes that neighboring congruence runs have gaps $\lambda_{t_i} - \lambda_{t_{i+1}} > m$ for $1 \le i < k$, rather than comparing the last element $\lambda_{t_i}$ of run $i$ to the first element $\lambda_{t_i + 1}$ of run $i + 1$ across all $r - 1$ run boundaries ($1 \le i < r$, where $r = k + 1$ if $\lambda_{\ell(\lambda)} \equiv 1 \pmod{m+1}$ and $r = k$ otherwise).
   - **Discrepancy and counterexamples**: Under the literal subscript $\lambda_{t_i} - \lambda_{t_{i+1}} > m$ and upper bound $1 \le i < k$:
     - When $k = 1$, $1 \le i < 1$ is vacuous, so extra partitions appear even when $\lambda_{\ell(\lambda)} \equiv 1 \pmod{m+1}$ (two runs, $r = 2$) or when gaps fail: at $(n, m, k) = (3, 1, 1)$ (`fu_tang_generalization_literal_false_3_1_1`), literal Family 1 has cardinality $1$ (partition $(2, 1)$) while Family 2 has cardinality $0$; at $(n, m, k) = (5, 1, 1)$ (`fu_tang_generalization_literal_false_5_1_1`), literal Family 1 has cardinality $6$ while Family 2 has cardinality $2$.
     - Even when $k = 2$ (where $1 \le i < k$ is non-vacuous), the literal subscript compares run ends $\lambda_{t_1} - \lambda_{t_2}$ instead of adjacent boundary parts $\lambda_{t_i} - \lambda_{t_i+1}$ and omits the $(r - 1)$-th boundary when $r = k + 1$: at $(n, m, k) = (7, 1, 2)$ (`fu_tang_generalization_literal_false_7_1_2`), literal Family 1 has cardinality $1$ (partition $(5, 2, 1)$) while Family 2 has cardinality $0$; at $(n, m, k) = (8, 1, 2)$ (`fu_tang_generalization_literal_false_8_1_2`), literal Family 1 has cardinality $5$ while Family 2 has cardinality $1$ (partition $(4, 3, 3, 1, 1)$, matching the unique repaired Family 1 partition $(7, 4)$).
   - **Formalization**: The repaired condition $\lambda_{t_i} - \lambda_{t_i + 1} > m$ for $1 \le i < r$ (`IsFuTangFamily1Repaired`, `fuTangFamily1Repaired`) agrees bijectively with `Composition.huangLeft n (m + 1) k` (`fuTangFamily1RepairedEquiv`), yielding `Papers.arxiv_2302_00645.fu_tang_generalization_repaired` for all $n, m \ge 1$ and $k \ge 0$, verified at Figure 1's example $(7, 1, 1)$ in `fu_tang_generalization_repaired_witness_7_1_1` (`card = 8`).

3. **Equality case $n \le m$ in Closing Remarks (`draft.tex:646-647`)**
   - **Compiled source statement**: Writes that for $n \le m$ "both families of partitions coincide giving an equality."
   - **Discrepancy**: As sets (`Finset`), $h_m(n)$ and $g_m(n)$ coincide for $n < m$ (`perimRestrictedParts_eq_perimCountRestricted_of_lt`) and for $n = m = 0$, whereas at $n = m \ge 2$ they have equal cardinality $2^{m-1} - 1$ (`card_perimRestrictedParts_diag`, `card_perimCountRestricted_diag`, `main_result_eq_of_le`) while differing as sets: the one-part partition $\langle m, \mathrm{indiscrete}\;m \rangle$ belongs to $g_m(m) \setminus h_m(m)$ (`perimRestrictedParts_ne_perimCountRestricted_diag`), and the all-ones partition $\langle m, 1^m \rangle$ belongs to $h_m(m) \setminus g_m(m)$.

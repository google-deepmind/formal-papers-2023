# Weighted File Placements on Singleton Boards (`arXiv:2312.10855v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kenneth Barrese, *Weighted File Placements on Singleton Boards*
(`arXiv:2312.10855v1`), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Source & Attribution

- **Title**: *Weighted File Placements on Singleton Boards*
- **Author(s)**: Kenneth Barrese
- **Copyright**: Copyright © 2023 Kenneth Barrese (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10855 (`arXiv:2312.10855v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, lemmas, theorems, corollaries, and concrete figure benchmarks in
Sections 2, 3, and 4 of `arXiv:2312.10855v1` are formalized inside
`namespace Papers.arxiv_2312_10855` and proved unconditionally under standard Lean axioms (no
external `megatheorem` axioms or open-conjecture hypotheses are used; Section 1 is historical
motivation and Section 5 poses informal open questions):

1. **Rook placements, Ferrers boards, $m$-level rook polynomials, and singleton boards (Section 2)**:
   - Classical rook placements and rook numbers $r_k(B)$, Ferrers boards $B = (b_1, \dots, b_n)$
     with monotone column heights, falling factorials $x\downarrow_k$ and $m$-falling factorials
     $x\downarrow_{k, m}$, and the Goldman–Joichi–White factorization
     $$p(B, x) = \prod_{i=1}^n (x + b_i - (i - 1))$$
     together with the characterization of rook equivalence for $n$-column Ferrers boards.
   - $m$-level rook placements and numbers $r_{k, m}(B)$, $m$-floors $\lfloor b \rfloor_m$,
     singleton boards and their partial-level characterization, the Briggs–Remmel singleton board
     factorization
     $$p_m(B, x) = \prod_{i=1}^n (x + b_i - m(i - 1)),$$
     and both Barrese–Loehr–Remmel–Sagan factorizations of $p_m(B, x)$ for arbitrary Ferrers boards
     (via column zones and remainders $\rho_z$, and via level numbers $l_j$ for boards inside
     $Sq_{n, m}$, together with equality of their multisets of linear factors).

2. **Weighted file placements and cancellation on singleton boards (Section 3)**:
   - File placements $F \subseteq B$, row multiplicities $f_r(F)$, $m$-weights
     $\mathrm{wt}_m(F) = \prod_r 1\downarrow_{f_r(F), m}$, weighted file placement numbers
     $f_{k, m}(B) = \sum_{F \in \mathcal{F}_k} \mathrm{wt}_m(F)$, and the factorization
     $$\sum_{k=0}^n f_{k, m}(B) x\downarrow_{n-k, m} = \prod_{i=1}^n (x + b_i - (i - 1)m)$$
     for arbitrary Ferrers boards.
   - Equality of the weighted file placement polynomial and $p_m(B, x)$ on singleton boards,
     coefficient agreement $f_{k, m}(B) = r_{k, m}(B)$, unit weight $\mathrm{wt}_m(F) = 1$ on
     $m$-level rook placements, and vanishing $\sum_{F \in \mathcal{F}'_k} \mathrm{wt}_m(F) = 0$
     over file placements that are not $m$-level rook placements.

3. **Constructive partitions of non-$m$-level file placements (Section 4)**:
   - Canonical selection of the lowest level $l$ attaining the minimum rook multiplicity $\ge 2$,
     and partition of $\mathcal{F}'(B, m)$ (and each $\mathcal{F}'_k(B, m)$) into equivalence
     classes $\mathcal{P}(F_0)$ fixing all rooks outside level $l$, fixing the leftmost rook in
     level $l$, and varying all remaining rooks in level $l$ within their columns.
   - Exact block cardinality $|\mathcal{P}(F_0)| = m^{c - 1}$ on singleton boards when level $l$
     contains $c$ rooks, concrete verification of the four-element partition and single-rook
     non-cancellation examples on $B = (1, 3, 4, 4, 4, 4, 4)$ at $m = 2$, the two-rook base case,
     the rightmost-rook inductive reduction multiplying the block sum by $m(2 - c)$, vanishing
     $$\sum_{F \in \mathcal{P}(F_0)} \mathrm{wt}_m(F) = 0$$
     on every partition class, and a direct constructive partition proof that
     $\sum_{F \in \mathcal{F}'_k} \mathrm{wt}_m(F) = 0$ and $f_{k, m}(B) = r_{k, m}(B)$ on singleton
     boards.

## Section-to-Module Mapping

| Source section | Lean module | Main declarations |
|:--- |:--- |:--- |
| Sections 2.1–2.2, 3.1–3.2 (definitions & figure benchmarks) | `Papers/arxiv-2312.10855/Defs.lean` | `FerrersBoard`, `rookNumber`, `rookPolyGJW`, `IsMLevelRookPlacement`, `mLevelRookNumber`, `mLevelRookPoly`, `FerrersBoard.IsSingletonBoard`, `FerrersBoard.IsZone`, `FerrersBoard.levelNumber`, `IsFilePlacement`, `mWeight`, `weightedFileNumber`, `weightedFilePoly`, `nonMLevelFilePlacements` |
| Sections 2.1–2.2, 3.1–3.2 (factorizations & algebraic corollary) | `Papers/arxiv-2312.10855/Factorization.lean` | `rookPolyGJW_eq_prod`, `rookEquiv_iff_multiset_eq`, `mLevelRookPoly_eq_prod_of_isSingletonBoard`, `mLevelRookPoly_eq_zone_prod`, `mLevelRookPoly_eq_level_prod`, `multiset_zone_shifts_eq_level_shifts`, `weightedFilePoly_eq_prod`, `weightedFilePoly_eq_mLevelRookPoly_of_isSingletonBoard`, `sum_mWeight_nonMLevelKFilePlacements_eq_zero` |
| Section 4 (constructive partition & inductive cancellation) | `Papers/arxiv-2312.10855/Partitions.lean` | `chosenLevel`, `levelMovementClass`, `partitionClass`, `pairwiseDisjoint_partitionClasses`, `card_partitionClass`, `sum_mWeight_partitionClass_of_levelCount_eq_two`, `sum_mWeight_partitionClass_eq_mul_erase_rightmost`, `sum_mWeight_partitionClass_eq_zero`, `sum_mWeight_nonMLevelKFilePlacements_eq_zero_via_partition` |
| Paper umbrella | `Papers/arxiv_2312_10855/` | Re-exports `Defs`, `Factorization`, and `Partitions` |

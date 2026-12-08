# Formalization of `arXiv:2301.10830`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Counting Parking Sequences and Parking Assortments Through Permutations*
(`arXiv:2301.10830v1`).

## Source & Attribution

- **Title**: *Counting Parking Sequences and Parking Assortments Through Permutations*
- **Author(s)**: Spencer J. Franks, Pamela E. Harris, Kimberly Harry, Jan Kretschmann, Megan Vance
- **Copyright**: Copyright © 2023 Spencer J. Franks, Pamela E. Harris, Kimberly Harry, Jan Kretschmann, Megan Vance (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10830v1 (`arXiv:2301.10830v1`); arXiv math.CO (2023-01-25)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, theorem, corollary, figure witness, worked example, table entry, and
application in `main.tex` is formalized and proved in Lean 4 under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no
external axiom pillars.

- **Index convention**: The source paper indexes cars, spots, and permutations 1-based (`[n] =
  {1, ..., n}`), whereas the formalization uses zero-indexed `Fin n` and `Fin (∑ k, y k)`.
  Results stated for `n ∈ {1, 2, ...}` hold in Lean for all `n : ℕ` (including `n = 0`).
- **Cited background**: The Ehrenborg–Happ product formula (`main.tex` Eq. (1), cited from
  Theorem 1.3 of *Parking Cars of Different Sizes*) is cited as background motivation in Section 1;
  this formalization proves the paper's alternative sum-over-permutations enumeration in
  `Papers.arxiv_2301_10830.card_parkingSequences_eq_sum_prod` (Corollary 1) and
  `Papers.arxiv_2301_10830.card_parkingAssortments_eq_sum_prod` (Corollary 2).
- **Editorial cross-reference notes**: Because `main.tex` declares separate `thm` and `theorem`
  LaTeX counters, the compiled PDF numbers the parking-sequence fiber theorem in Section 1 as
  Theorem 1, the single-car parking-assortment preference theorem in Section 3 as Theorem 1, and
  the parking-assortment fiber theorem in Section 3 as Theorem 2. In `main.tex:211`, Corollary 1
  cites Theorem 2 (the parking-assortment fiber theorem) rather than Section 1 Theorem 1 (the
  parking-sequence fiber theorem) for the definition of `L(y, σ_i)`. In `main.tex:615`, Example 4
  cites Section 3 Theorem 1 (case 2) for `i = 4` even though `T(σ_4) = 4 1 2` falls under case 3
  (`m(4) = 1`), where `y_3 + y_1 + y_2 = 1 + 1 + 2 = 4` gives the same value. The one mathematical
  formula discrepancy (0-based vs. 1-based indexing and length `n + 1` vs. `n` in Application 3)
  is counterexampled and sharply repaired; see [Formalization Notes](#formalization-notes).

## Module Map

### Supporting `PaperLib` Modules

- `PaperLib/Combinatorics/ParkingFunction/ParkingSequence.lean` — Contiguous spot blocks
  `Combinatorics.carSpots`, disjoint-block spatial permutation `Combinatorics.disjointBlocksPerm`,
  Ehrenborg–Happ parking sequences `Combinatorics.IsParkingSequence`,
  `Combinatorics.parkingSequences`, spatial order permutation `Combinatorics.parkingSeqOrderPerm`,
  unit-length bridge to `Combinatorics.IsParkingFunction` and `Combinatorics.parkingOutcomePerm`,
  and `Fin 3` witnesses.
- `PaperLib/Combinatorics/ParkingFunction/ParkingAssortment.lean` — Single-step fitting rule
  `Combinatorics.firstFittingSpot`, parking assortments `Combinatorics.IsParkingAssortment`,
  `Combinatorics.parkingAssortments`, spatial order permutation
  `Combinatorics.parkingAssortOrderPerm`, containment `PS ⊆ PA`, unit-length bridge, and `Fin 3`
  strict-containment witness.

### Paper Modules (`Papers.arxiv_2301_10830`)

- `Papers/arxiv_2301_10830/` — Root umbrella exporting all four paper modules.
- `Papers/arxiv_2301_10830/Basic.lean` — Partial spot sums `partialSpotSum`, outcome maps
  `outcomePS` / `outcomePA`, outcome fibers `fiberPS` / `fiberPA`, single-car preference sets
  `prefSetPS` / `prefSetPA` (Definitions 1 and 3), Cartesian product decomposition
  `card_fiberPS_eq_prod_card_prefSetPS` / `card_fiberPA_eq_prod_card_prefSetPA`, and preference
  upper bounds `le_partialSpotFin_of_mem_prefSetPA` / `card_prefSetPA_le` (closing Remark).
- `Papers/arxiv_2301_10830/ParkingSequences.lean` — Contiguous left-run car set `seqLeftCars`
  (Definition 2), preference interval and cardinality formula `prefSetPS_eq_Icc` and
  `lemma_prefSetPS_card` (Lemma 1), fiber enumeration `card_fiberPS` (Section 1, Theorem 1), Spiro
  unit-length specialization `card_fiberPS_constOne_eq_spiro`, total enumeration
  `card_parkingSequences_eq_sum_prod` (Corollary 1), Figure 1 (`isParkingSequence_fig1`,
  `not_isParkingSequence_fig1`), and Examples 1–2 (`card_fiberPS_ex1`).
- `Papers/arxiv_2301_10830/ParkingAssortments.lean` — Two-car equivalence
  `parkingSequences_eq_parkingAssortments_fin2` (Lemma 2), right-to-left alternating run partition
  `prefixAltRuns` / `alphaBlock` / `betaBlock` (Definition 4), preference set characterizations and
  cardinality `card_prefSetPA` (Section 3, Theorem 1), fiber and total enumeration `card_fiberPA`
  (Theorem 2) and `card_parkingAssortments_eq_sum_prod` (Corollary 2), Figure 2, Examples 3–4, and
  all 24 entries of Table 1 (`table1_fiberPA_cards`, `table1_card_parkingAssortments`).
- `Papers/arxiv_2301_10830/Applications.lean` — Identity-permutation specialization
  `fiberPS_one_eq_fiberPA_one` and `card_fiberPA_one`, Lazy Caterer's sequence
  `card_fiberPA_one_succ` / `card_fiberPA_one_succ_vals` (A000124 / A128814), Fibonacci product
  `card_fiberPA_one_fib` / `card_fiberPA_one_fib_vals` (A003266), Catalan differences
  `card_fiberPA_one_catalanDiff` / `card_fiberPA_one_catalanDiff_vals` (A071724 / A003046), and
  indexing counterexample `catalan_literal_one_indexed_counterexample`.

## Formalization Notes

Source: Spencer J. Franks, Pamela E. Harris, Kimberly Harry, Jan Kretschmann, and Megan Vance,
*Counting Parking Sequences and Parking Assortments Through Permutations* (`arXiv:2301.10830v1`,
`main.tex`).

### Statement Discrepancies

### 1. Indexing and Length Shift in Catalan-Difference Application (`main.tex:289–290`)

- **Compiled claim (`main.tex:289–290`, `arXiv:2301.10830v1`)**:
  > If $\mathbf{y} = (1, 3, 9, 28, 90, \ldots)$, consists of the first $n+1$ terms of the sequence
  > enumerating standard tableaux of shape $(n+1, n-1)$ (starting at index 2, OEIS A071724),
  > namely $y_i = \frac{3}{i+3}\binom{2(i+1)}{i}$ for $i \in [n+1]$, then the cardinality of
  > $\mathcal{O}_{\mathsf{PA}_n}^{-1}(123\cdots n)$ as $n$ increases is
  > $1, 2, 10, 140, 5880, 776160, \ldots$.

- **Discrepancy**:
  1. Throughout the paper (`main.tex:114`), $[n] = \{1, 2, \ldots, n\}$ and a car-length tuple
     $\mathbf{y} \in \mathbb{N}^n$ for $\mathcal{O}_{\mathsf{PA}_n}^{-1}(123\cdots n)$ has $n$
     entries rather than $n + 1$ entries.
  2. Under 1-based indexing $i \in [n]$ (`i = k + 1` for $k \in \{0, \ldots, n-1\}$), the literal
     expression $\frac{3}{i+3}\binom{2(i+1)}{i}$ evaluates to $(3, 9, 28, 90, 297, \ldots)$ rather
     than $(1, 3, 9, 28, 90, \ldots)$. For $n = 2$, taking $\mathbf{y} = (3, 9)$ yields
     $|\mathcal{O}_{\mathsf{PA}_2}^{-1}(12)| = 1 \cdot (1 + 3) = 4 \neq 2 = C_0 C_1 C_2$.

- **Verified counterexample**:
  `Papers.arxiv_2301_10830.catalan_literal_one_indexed_counterexample` (proved under standard Lean
  axioms) establishes that the 1-indexed literal expression produces `[3, 9, 28, 90, 297]` on the
  first five indices and gives fiber cardinality `4 ≠ 2` for `n = 2`.

- **Sharp repair**:
  Taking the $n$ terms $y_k = \frac{3}{k+3}\binom{2(k+1)}{k} = C_{k+2} - C_{k+1}$ with $0$-based
  index $k \in \{0, \ldots, n-1\}$ (equivalently $y_i = \frac{3}{i+2}\binom{2i}{i-1} = C_{i+1} -
  C_i$ for 1-based $i \in [n]$) yields $\mathbf{y} = (1, 3, 9, 28, 90, \ldots)$ and recovers
  $|\mathcal{O}_{\mathsf{PA}_n}^{-1}(123\cdots n)| = \prod_{j=0}^n C_j$ (`1, 2, 10, 140, 5880,
  776160` for $n = 1, \ldots, 6$), formalized in
  `Papers.arxiv_2301_10830.card_fiberPA_one_catalanDiff`,
  `Papers.arxiv_2301_10830.card_fiberPS_one_catalanDiff`, and
  `Papers.arxiv_2301_10830.card_fiberPA_one_catalanDiff_vals`.

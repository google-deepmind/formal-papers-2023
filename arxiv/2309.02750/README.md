# Approximate State Reduction of Fuzzy Finite Automata (`arXiv:2309.02750`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Approximate State Reduction of Fuzzy Finite Automata*
- **Author(s)**: Miroslav Ćirić, Ivana Micić, Stefan Stanimirović, Linh Anh Nguyen
- **Copyright**: Copyright © 2023 Miroslav Ćirić, Ivana Micić, Stefan Stanimirović, Linh Anh Nguyen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02750 (`arXiv:2309.02750v1`); DOI: https://doi.org/10.4204/EPTCS.386.6
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes Miroslav Ćirić, Ivana Micić, Stefan Stanimirović, and Linh Anh Nguyen,
*Approximate State Reduction of Fuzzy Finite Automata* (`arXiv:2309.02750`, AFL 2023, EPTCS 386),
in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
with zero `sorry`s.

All declarations live in `namespace Papers.arxiv_2309_02750` and build directly on Mathlib's
quantale hierarchy (`Mathlib.Algebra.Order.Quantale`, `TauCeti.Algebra.Order.Quantale`).

## Modules

- `Papers/arxiv_2309_02750/FuzzyMatrix.lean`: equivalence between complete residuated lattices
  `(R1)`–`(R3)` and commutative unital quantales (`[CommMonoid L] [CompleteLattice L]
  [IsQuantale L]`), fuzzy matrix/vector products, matrix and vector residuals `(1)`–`(6)`, fuzzy
  quasi-order matrices, canonical row/column factorization `Q = Q_c · Q_r`, Schein's rank `ϱ(Q)`,
  and concrete lattices `GodelLattice` and `FuzzyBool`.
- `Papers/arxiv_2309_02750/Automaton.lean`: fuzzy finite automata `𝒜 = (A, σ, δ, τ)`, word
  vectors `τ_u`, `σ_u`, path-supremum and matrix-vector behavior formulas `(7)`–`(10)`, reverse
  automata, equivalence and `k`-equivalence `(11)`–`(12)`, factor automata `𝒜_{L|R}`, row
  (afterset) automata `𝒜_Q` `(13)`–`(14)`, and right/left/weakly right/weakly left invariance
  with greatest weakly invariant matrices `(15)`–`(16)`.
- `Papers/arxiv_2309_02750/KReduction.lean`: all four `k`-reduction theorems (Theorems 4.1–4.4),
  stabilization and greatest-invariant characterizations, comparative state-count inequalities
  (`d(Q̂_k) ≤ d(Q_k)`, `d(P̂_k) ≤ d(P_k)`, monotonicity in `k`), and the Section 5 bounded-length
  word-tree cardinality bound.
- `Papers/arxiv_2309_02750/Examples.lean`: complete verification of Example 4.5 (`ex:ex1`),
  reverse-automaton incomparability between right and left reductions, a sharpness witness
  showing `0`-equivalence does not imply `1`-equivalence, and a non-Boolean, non-idempotent
  Łukasiewicz lattice (`Luk3`) witness.
- `Papers/arxiv_2309_02750/`: root export module.

## Main Results

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2309_02750` |
| :--- | :--- |
| `(R1)`–`(R3)` residuation bridge (L108–117) | `isQuantale_of_residuation`, `residuum_eq_leftMulResiduation`, `leftMulResiduation_eq_rightMulResiduation` |
| Matrix & vector residuation `(1)`–`(6)` (L164–187) | `fuzzyMatMul_le_iff_le_rightRes`, `fuzzyMatMul_le_iff_le_leftRes`, `fuzzyVecMatMul_le_iff_le_vecRightRes`, `fuzzyMatVecMul_le_iff_le_vecLeftRes` |
| Canonical factorization `Q = Q_c · Q_r` & Schein's rank (L191, L236–248) | `distinctRowReps_eq_distinctColReps`, `distinctRowCount_eq_distinctColCount`, `fuzzyMatMul_colSubmatrix_rowSubmatrix`, `scheinRank_le_distinctRowCount`, `scheinRank_eq_distinctRowCount_of_joinPrime_one` |
| Automaton behavior `(7)`–`(10)` & `(13)`–`(14)` (L205–255) | `FuzzyAutomaton.behavior_eq_iSup_paths`, `FuzzyAutomaton.behavior_eq_wordMat`, `FuzzyAutomaton.factorAutomaton_behavior`, `FuzzyAutomaton.rowAutomaton_behavior`, `FuzzyAutomaton.factorAutomaton_equivalent_rowAutomaton` |
| Invariance & greatest weakly invariant matrices (L259–289) | `FuzzyAutomaton.le_greatestWeaklyRightInvariant_iff`, `FuzzyAutomaton.le_greatestWeaklyLeftInvariant_iff`, `FuzzyAutomaton.rowAutomaton_equivalent_of_isWeaklyRightInvariant`, `FuzzyAutomaton.rowAutomaton_equivalent_of_isWeaklyLeftInvariant` |
| **Theorem 4.1** (L318–332) | `FuzzyAutomaton.rightInvSeq_isFuzzyQuasiOrder` (a), `FuzzyAutomaton.rowAutomaton_rightInvSeq_kEquivalent` (b), `FuzzyAutomaton.factorAutomaton_rightInvSeq_kEquivalent` (c), `FuzzyAutomaton.rightInvSeq_eq_of_stabilizes` / `rowAutomaton_rightInvSeq_equivalent_of_stabilizes` / `factorAutomaton_rightInvSeq_equivalent_of_stabilizes` (d) |
| **Theorem 4.2** (L397–411) | `FuzzyAutomaton.leftInvSeq_isFuzzyQuasiOrder` (a), `FuzzyAutomaton.rowAutomaton_leftInvSeq_kEquivalent` (b), `FuzzyAutomaton.factorAutomaton_leftInvSeq_kEquivalent` (c), `FuzzyAutomaton.leftInvSeq_eq_of_stabilizes` / `rowAutomaton_leftInvSeq_equivalent_of_stabilizes` / `factorAutomaton_leftInvSeq_equivalent_of_stabilizes` (d) |
| **Theorem 4.3** (L417–430) | `FuzzyAutomaton.weakRightInvSeq_isFuzzyQuasiOrder` & `rightInvSeq_le_weakRightInvSeq` (a), `FuzzyAutomaton.rowAutomaton_weakRightInvSeq_kEquivalent` (b), `FuzzyAutomaton.factorAutomaton_weakRightInvSeq_kEquivalent` (c) |
| **Theorem 4.4** (L473–491) | `FuzzyAutomaton.weakLeftInvSeq_isFuzzyQuasiOrder` & `leftInvSeq_le_weakLeftInvSeq` (a), `FuzzyAutomaton.rowAutomaton_weakLeftInvSeq_kEquivalent` (b), `FuzzyAutomaton.factorAutomaton_weakLeftInvSeq_kEquivalent` (c) |
| Reduction comparisons (L495–499) | `FuzzyAutomaton.distinctRowCount_weakRightInvSeq_le_rightInvSeq`, `FuzzyAutomaton.distinctRowCount_weakLeftInvSeq_le_leftInvSeq`, `FuzzyAutomaton.distinctRowCount_rightInvSeq_mono`, `ex1_incomparability_right_left` |
| **Example 4.5** (L505–643) | `ex1_rightInvSeq_0`..`4`, `ex1_distinctRowCount_Q0`..`Q3`, `ex1_rightInvSeq_3_isGreatest`, `ex1_weakRightInvSeq_0`..`1`, `ex1_weakRightInvSeq_1_eq_greatest`, `ex1_leftInvSeq_0`..`3`, `ex1_distinctRowCount_P0`..`P2`, `ex1_leftInvSeq_2_isGreatest`, `ex1_weakLeftInvSeq_0`..`3`, `ex1_weakLeftInvSeq_2_eq_greatest`, `ex1_distinctRowCount_hatP0`..`hatP2` |
| Word-tree size bound (Section 5, L658) | `FuzzyAutomaton.card_words_length_le`, `FuzzyAutomaton.card_words_length_le_le` |

## Formalization Notes

- **Generality of scalar lattices**: The paper's standing complete residuated lattices satisfy
  integrality (`1 = ⊤`) together with `(R1)`–`(R3)`. Modeling the truth-value structure via
  Mathlib's `[CommMonoid L] [CompleteLattice L] [IsQuantale L]` strictly generalizes this
  setting (integrality is not required for Theorems 4.1–4.4 or the canonical factorization
  `Q = Q_c · Q_r`), while `isQuantale_of_residuation` and `residuum_eq_leftMulResiduation`
  verify that every complete residuated lattice in the paper's sense instantiates this
  interface. Integrality and join-primality of `1` are explicitly supplied where needed in the
  Schein-rank equality `scheinRank_eq_distinctRowCount_of_joinPrime_one` (Section 2, citing
  `[SCB.18]`).
- **Factorization size in parts (c) of Theorems 4.1–4.4**: The source statements remark
  "for some `r ≤ d(Q_k)`" to indicate state reduction. The equivalence `⟦𝒜_{M|N}⟧ = ⟦𝒜_Q⟧`
  holds for every factorization `Q = M · N` over any intermediate state type `B` without using
  `r ≤ d(Q)`, so `factorAutomaton_*_kEquivalent` and `factorAutomaton_*_equivalent_of_stabilizes`
  are stated in this strictly stronger form while `scheinRank_le_distinctRowCount` and
  `distinctRowCount_le_card` record the reduction bounds.
- **Section 5 (Complexity issues)**: Section 5 presents an informal asymptotic operation-count
  discussion without numbered theorems. We formalize the exact bounded-length word-tree
  cardinality (`card_words_length_le`) and its `2 * m^k` bound for `m ≥ 2`
  (`card_words_length_le_le`), noting that the `O(m^k)` bound requires `m ≥ 2` (for `m = 1`,
  there are `k + 1` words of length at most `k`).

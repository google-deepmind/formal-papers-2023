# Formalization of *A weighted extension of Fibonacci numbers*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A weighted extension of Fibonacci numbers*
- **Author(s)**: Gaurav Bhatnagar, Archna Kumari, Michael J. Schlosser
- **Copyright**: Copyright © 2023 Gaurav Bhatnagar, Archna Kumari, Michael J. Schlosser (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08016 (`arXiv:2301.08016v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Canonical Carriers

This formalization covers all compiled definitions, examples, propositions, theorems, and self-contained mathematical remarks from Sections 1–5 of `main.tex` (`arXiv:2301.08016v1`; commented-out draft blocks inside `\begin{comment}...\end{comment}` are excluded, and Section 2 Remark 2 comparing `f_n` to external notation `S_n` from [SY2018] is an external bibliographic cross-reference not defined in the paper).

- **Canonical carriers**: Built on `Nat.fib` (Mathlib), `TauCeti.qTheta` (`TauCeti.Analysis.SpecialFunctions.QPochhammer`), `TauCeti.qThetaProd` (`PaperLib.NumberTheory.QSeries.ThetaIdentities`), `EllipticHypergeometric.thetaRatio` / `thetaRatioExp` (`PaperLib.Analysis.EllipticHypergeometric.EllipticFunctionFactorization`), `EllipticHypergeometric.ellipticWeight` / `ellipticNumber` / `abqWeight` / `aqWeight` / `bqWeight` (`PaperLib.Analysis.EllipticHypergeometric.EllipticNumber`), `Finpartition.boardTilings` / `Finpartition.boardWords` (`PaperLib.Combinatorics.BoardTiling.Basic`, `Counting`), `Finpartition.dominoTilings` / `dominoStripEquivBoardTiling` (`PaperLib.Combinatorics.BoardTiling.DominoStrip`), and `QAnalogue.qBinom` / `QAnalogue.qPochhammer` (`PaperLib.RingTheory.HabiroRing.QAnalogue`).
- **Scope note on noncommutativity and denominators**: Field identities requiring division include the explicit nonvanishing hypotheses on their denominator factors (verified jointly satisfiable on elliptic weights, `(a; q)`-weights, and positive real `q`-weights). For the fault-splitting identity (Theorem 3), the `m = 2, n = 2` expansion compares `w 3 * w 1` against `w 1 * w 3`, so commutativity (`[CommSemiring R]`) is used rather than general noncommutative semirings.

## Module Overview

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2301_08016/](Papers/arxiv_2301_08016/) | Public barrel re-exporting all formalization modules |
| [Defs.lean](Papers/arxiv_2301_08016/Defs.lean) | Recurrence & combinatorial weighted/shifted Fibonacci numbers, tiling weights, `HasFaultAt`, `weightedBinom` |
| [ThetaIdentities.lean](Papers/arxiv_2301_08016/ThetaIdentities.lean) | Section 2 Jacobi theta identities (Eqs. (2.2a)–(2.2b)), doubly periodic balanced theta ratios |
| [EllipticWeights.lean](Papers/arxiv_2301_08016/EllipticWeights.lean) | Section 2 elliptic Fibonacci weights, 3-variable periodicity & meromorphy, Schlosser–Yoo elliptic numbers, `q`-limits |
| [TilingCombinatorics.lean](Papers/arxiv_2301_08016/TilingCombinatorics.lean) | Section 3 word-weight bridge, Definitions 1, 3, and 4 (recurrence ≡ combinatorial), Examples 1–2 |
| [FaultAndBinomial.lean](Papers/arxiv_2301_08016/FaultAndBinomial.lean) | Section 3 fault-splitting characterizations, Proposition 1 (Eqs. (3.1a)–(3.1c)), Remarks 1–3 (Eq. (3.2)) |
| [WeightedIdentities.lean](Papers/arxiv_2301_08016/WeightedIdentities.lean) | Section 4 Theorems 2–4 (last-domino sum, fault-splitting addition, weighted Vajda), Section 1 Vajda/Cassini/Catalan, `q`-specializations |
| [WeightedSumsAndStrip.lean](Papers/arxiv_2301_08016/WeightedSumsAndStrip.lean) | Section 4 Theorems 5–9 (even/odd sums, squared-Fibonacci sum, weighted binomial convolutions), `DominoStrip` weighted bijection |
| [AQBinomial.lean](Papers/arxiv_2301_08016/AQBinomial.lean) | Section 3 Remark 4 (Eq. (3.3)) $(a; q)$-binomial factorization and witness |
| [Telescoping.lean](Papers/arxiv_2301_08016/Telescoping.lean) | Section 5 telescoping lemma (Eq. (5.1)), Theorems 10–11 (Eqs. (5.2a)–(5.2b), (5.3)), and joint non-vacuity checks |

## Section-to-Declaration Correspondence

- **Section 1 (Introduction)**:
  - Classical Vajda (Eq. (1.1)), Catalan, and Cassini identities: `fib_vajda`, `fib_catalan`, `fib_cassini` (`WeightedIdentities.lean`).
- **Section 2 (Weighted Fibonacci numbers: definitions)**:
  - Recurrence definitions (Definitions 1 and 3, Eqs. (2.1) and (2.7)): `weightedFib`, `shiftedWeightedFib` (`Defs.lean`).
  - Modified Jacobi theta function properties (`p = 0`, Eqs. (2.2a)–(2.2b)): `qTheta_zero_nome`, `qTheta_eq_neg_mul_inv`, `qTheta_div_self`, `qTheta_gr_11_2_42`, `qTheta_riemann_addition`, `qThetaProd_riemann_addition` (`ThetaIdentities.lean`).
  - Balanced elliptic ratio & double periodicity: `ellipticRatio`, `ellipticRatioExp`, `ellipticRatioExp_periodic`, `ellipticRatioExp_meromorphicAt`, `exists_ellipticRatioExp_of_doubly_periodic`, `exists_ellipticRatioExp_nonzero_denom` (`ThetaIdentities.lean`).
  - Elliptic Fibonacci weights (Definition 2, Eq. (2.3)) & Remark 1 double periodicity: `ellipticFibWeight`, `ellipticFib`, `shiftedEllipticFib`, `ellipticFibWeightRatio`, `ellipticFibWeightExp`, `ellipticFibWeightExp_periodic_{first,second,third}`, `ellipticFibWeightExp_meromorphicAt_{first,second,third}` (`EllipticWeights.lean`).
  - Remark 3 Schlosser–Yoo elliptic weights & elliptic numbers (Eqs. (2.5)–(2.6)): `ellipticSYWeight`, `ellipticNumber`, `ellipticFibWeight_eq_ellipticSYWeight_neg`, `ellipticNumber_add_mul_ellipticSYWeight`, `ellipticNumber_add_mul_ellipticSYWeight_int` (`EllipticWeights.lean`).
  - Special cases (1)–(4) (including Eq. (2.8)): `qWeight`, `aqWeight`, `bqWeight`, `qFibWeight`, `ellipticFibWeight_zero_nome`, `qWeight_eq_abqWeight`, `aqWeight_eq_bqWeight`, `bqWeight_eq_aqWeight`, `tendsto_qWeight_*`, `tendsto_bqWeight_zero`, `tendsto_aqWeight_atTop`, `tendsto_qWeight_joint_zero`, `exists_nondegenerate_elliptic_witness` (`EllipticWeights.lean`).
- **Section 3 (Fibonacci numbers from weighted counting)**:
  - Combinatorial weights and board tilings (Definition 4, `HasFaultAt`): `tileWeight`, `tilingWeight`, `combWeightedFib`, `shiftedBoardTilings`, `combShiftedWeightedFib`, `HasFaultAt`, `dominoCount`, `weightedBinom`, `weightedBinomInt` (`Defs.lean`).
  - Word-weight bridge and equivalence of Definitions 1 and 4: `wordWeight`, `tilingWeight_boardTilingOfWord`, `tilingWeight_boardTilingOfWord_append`, `combWeightedFib_eq_weightedFib`, `combShiftedWeightedFib_eq_shiftedWeightedFib`, `combWeightedFib_const_one_eq_dominoTilings` (`TilingCombinatorics.lean`).
  - Examples 1 & 2: `example1_mem_boardTilings`, `example1_tilingWeight`, `example2_mem_shiftedBoardTilings`, `example2_tilingWeight`, `example2_combShiftedWeightedFib` (`TilingCombinatorics.lean`).
  - Fault-splitting characterizations and sum factorizations: `not_hasFaultAt_boardTilingOfWord_iff`, `hasFaultAt_boardTilingOfWord_iff`, `sum_boardTilings_filter_hasFaultAt`, `sum_boardTilings_filter_not_hasFaultAt` (`FaultAndBinomial.lean`).
  - Proposition 1 (Eqs. (3.1a)–(3.1c)) and Remarks 1–3 (Eq. (3.2)): `weightedBinom_eq_sum_boardWords`, `weightedBinom_zero_right`, `weightedBinom_eq_zero_of_lt`, `weightedBinomInt_of_lt`, `weightedBinom_succ_succ`, `weightedBinomInt_rec`, `weightedBinom_unique`, `weightedBinom_one_right`, `weightedBinom_self`, `weightedBinom_pow_q`, `weightedQBinom`, `weightedQBinom_succ_succ`, `weightedQBinom_pow_q`, `exists_weightedBinom_witness` (`FaultAndBinomial.lean`).
  - Remark 4 (Eq. (3.3)): `weightedQBinom_aqWeight`, `exists_qbin_aq_witness` (`AQBinomial.lean`).
- **Section 4 (Proofs that really weigh)**:
  - Theorem 2 (sum of `w_k f_k`): `sum_mul_weightedFib_add_one`, `sum_mul_weightedFib`, `sum_boardTilings_erase_bot_eq`, `combWeightedFib_succ_filter_last_domino`, `sum_pow_mul_weightedFib_q_add_one`, `sum_pow_mul_weightedFib_q` (`WeightedIdentities.lean`).
  - Theorem 3 (fault-splitting addition formula): `combWeightedFib_add_add_one`, `weightedFib_add_add_one`, `weightedFib_add_add_one_q` (`WeightedIdentities.lean`).
  - Theorem 4 (weighted Vajda identity & Cigler specialization): `weightedFib_vajda`, `weightedFib_vajda_zero_left`, `weightedFib_vajda_q`, `weightedFib_cigler_q` (`WeightedIdentities.lean`).
  - Theorems 5 & 6 (even and odd weighted Fibonacci sums): `sum_prod_odd_mul_combWeightedFib_even`, `sum_div_odd_prod_mul_weightedFib_even`, `sum_prod_even_mul_combWeightedFib_odd`, `sum_div_even_prod_mul_weightedFib_odd` (`WeightedSumsAndStrip.lean`).
  - Theorem 7 (weighted sum of squared Fibonacci numbers): `combWeightedFib_mul_succ_eq_last_common_fault`, `sum_prod_mul_weightedFib_sq`, `sum_div_prod_mul_weightedFib_sq` (`WeightedSumsAndStrip.lean`).
  - Theorems 8 & 9 (weighted binomial convolutions for `f_{2n}` and `f_{2n+1}`): `sum_weightedBinom_mul_combShiftedWeightedFib_even`, `sum_weightedBinom_mul_shiftedWeightedFib_even`, `sum_weightedBinom_mul_combShiftedWeightedFib_odd`, `sum_weightedBinom_mul_shiftedWeightedFib_odd` (`WeightedSumsAndStrip.lean`).
  - `2 × n` planar strip weight bridge: `dominoStripWeight`, `dominoStripWeight_eq_prod_parts`, `dominoStripWeight_eq_prod_horizDomino`, `dominoStripWeight_boardTilingToDominoStrip`, `dominoStripWeight_const_one`, `sum_dominoTilings_stripBoard_eq_weightedFib` (`WeightedSumsAndStrip.lean`).
- **Section 5 (Fibonacci identities from telescoping)**:
  - Telescoping lemma (Eq. (5.1)): `telescoping_lemma2` (`Telescoping.lean`).
  - Theorem 10 (Eqs. (5.2a)–(5.2b)): `weightedFib_alternating_div_sum`, `weightedFib_alternating_div_sum_via_telescoping`, `weightedFib_one_add_prod_inv_sum`, `weightedFib_one_add_prod_inv_sum_via_telescoping`, `weightedFib_alternating_div_sum_q`, `weightedFib_one_add_prod_inv_sum_q` (`Telescoping.lean`).
  - Theorem 11 (Eq. (5.3)): `shiftedWeightedFib_telescoping_identity`, `shiftedWeightedFib_telescoping_identity_via_telescoping`, `shiftedWeightedFib_telescoping_identity_q` (`Telescoping.lean`).
  - Joint non-vacuity checks: `positive_weights_satisfy_theorems`, `half_pow_weights_satisfy_theorems`, `exists_elliptic_telescoping_witness` (`Telescoping.lean`).

## Formalization Notes

None.

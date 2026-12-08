# Formalization of *Unlocking Your Bike the Easy Way* (`arXiv:2308.10321v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Mathias Sonnleitner, *Unlocking Your Bike the Easy Way* (`arXiv:2308.10321v1`, DOI `10.1080/00029890.2024.2346070`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Overview & Scope

A combination lock with $n$ dials each displaying digits in $\{0, \dots, N - 1\}$ is modeled as a configuration $f \colon \mathrm{Fin}\ n \to \mathrm{Fin}\ N$. A single rotation turns any contiguous interval $[a, b]$ of dials simultaneously by $+1$ or $-1$ modulo $N$. The paper determines the minimum number of rotations needed to transform an initial configuration $f_{\mathrm{lock}}$ into a target configuration $f_{\mathrm{unlock}}$ in closed form, establishes equivalence with a continuous relaxation, constructs an explicit optimal sequence of rotations via backtracking, and relates the interval-representation cost $C(g)$ to one-dimensional total variation $V(g^{\mathrm{ext}})$ and Harman's variation $V^*(g^{\mathrm{ext}})$.

All definitions, intermediate lemmas, propositions, main theorems, remarks, constructive witnesses, and worked examples in the compiled paper are formalized unconditionally under standard Lean axioms.

## Module Structure

- [`Papers/arxiv_2308_10321/`](Papers/arxiv_2308_10321/): Top-level barrel module importing all formalization components.
- [`Defs.lean`](Papers/arxiv_2308_10321/Defs.lean): Lock combinations `Combination n N`, single-step rotations `Rotation n`, sequential application `applyRotations` / `IsRotationSeq`, aggregated integer and real interval moves (`IntervalMove`, `RealIntervalMove`, `IsFeasibleP1`, `IsFeasibleRealP1`), modular difference `diffComb`, boundary-zero extension `extZero`, forward difference `fwdDiff`, jump sets `posJumps`/`negJumps`/`zeroJumps`/`nonnegJumps`, nonincreasing jump sortings `sortedPosJumps`/`sortedNegJumps`, pairwise gain `pairGain`, disjoint pair sets `IsDisjointPairSet`, closed-form optimal count `optimalFormula`, and interval-representation cost `intCost`.
- [`CostVariation.lean`](Papers/arxiv_2308_10321/CostVariation.lean): Maximal contiguous interval decomposition `maximalIntervals`, discrete Harman superlevel counting (`moveSeqCost_unitSuperlevelMoves`, Eq. (6)), canonical superlevel representation `canonicalIntervalMoves` (Eq. (16)), interlacing lower bound on real and integer representations (`sum_intPosPart_fwdDiff_le_realCost`, Eq. (8)), Propositions 4 and 5 (`intCost_eq_sum_intPosPart`, `intCost_eq_sum_intNegPart`, `intCost_cast_real_eq_half_sum_abs`), and the Section 3 total variation identities (`eVariationOn_rescaledExt_eq`, `eVariationOn_rescaledExt_eq_two_mul_intCost`, Eq. (17)–(18)).
- [`Optimization.lean`](Papers/arxiv_2308_10321/Optimization.lean): Equivalence between sequential single rotations and aggregated interval moves (`isRotationSeq_movesToRotations_of_isFeasibleP1`, `isFeasibleP1_rotationsToMoves_of_isRotationSeq`), problem reformulations `(P1)`–`(P4)` (`isFeasibleP1_iff_exists_intComb`, `p2Objective_eq_p3Objective`, `fwdDiff_cumulPrefix_of_sum_eq_zero`, `sum_natAbs_add_pairsToK'_eq`), Lemma 6 (`abs_le_one_of_minimizes_p3`), Lemma 7 (`pairGain_neg_of_not_pos_neg`, `pairGain_eq_two_mul_of_pos_neg`), greedy pairing optimality (`sum_pairGain_le_optimal_greedy`), backtracking construction of an optimal move/rotation sequence (`optimalPairs`, `optimalK'`, `optimalK`, `optimalTargetG`, `optimalIntervalMoves`, `optimalRotations`), Theorem 1 (`sInf_feasibleP1_eq_optimalFormula`, `sInf_rotationSeq_eq_optimalFormula`, `sInf_feasibleP1_cast_real_eq`), and Remark 8 (`optimalFormula_le_realMoveSeqCost`).
- [`ExamplesAndVariation.lean`](Papers/arxiv_2308_10321/ExamplesAndVariation.lean): Machine-checked verifications of Figure 1 (`fig1TwoStepRotations_spec`, `fig1OptimalRotations_spec`), Example 2 (`ex1_optimal_eq_three`), Example 3 (`ex2_optimal_eq_nine`), and Figure 3 (`fig3_optimal_eq_fourteen`).

## Paper-to-Lean Correspondence

| Paper Reference | Description | Lean Declaration(s) |
| --- | --- | --- |
| Eq. (1), (P1) | Lock configurations, rotations, aggregated formulation `(P1)` | `Combination`, `Rotation`, `IsRotationSeq`, `IntervalMove`, `IsFeasibleP1` |
| Theorem 1, Eq. (2) | Exact minimum number of rotations | `optimalFormula`, `sInf_feasibleP1_eq_optimalFormula`, `sInf_rotationSeq_eq_optimalFormula`, `sInf_feasibleP1_cast_real_eq` |
| Example 2 | `n = 5, N = 10`, target `(9, 0, 9, 0, 9)`, minimum `3` | `ex1Unlock`, `ex1ThreeStepRotations`, `ex1_optimal_eq_three` |
| Example 3 | `n = 9, N = 10`, target `(9, 8, …, 1)`, minimum `9` | `ex2Unlock`, `ex2_optimal_eq_nine` |
| Eq. (3) | Integer interval-representation cost `C(f)` | `RepresentsInt`, `intCost` |
| Proposition 4, Eq. (4) | `C(f) = (1/2) ∑_{i=0}^n |Δf(i)|` | `intCost_cast_real_eq_half_sum_abs` |
| Proposition 5 | `C(f) = ∑_{i=0}^n (Δf(i))_+ = ∑_{i=0}^n (Δf(i))_-` | `intCost_eq_sum_intPosPart`, `intCost_eq_sum_intNegPart` |
| (P2)–(P4), Eq. (11)–(12) | Problem reductions `(P2)`–`(P4)` and gain function `G` | `p2Objective`, `p3Objective`, `cumulPrefix`, `pairGain`, `IsDisjointPairSet`, `sum_natAbs_add_pairsToK'_eq` |
| Lemma 6 | Any optimal `k'` for `(P3)` satisfies `|k'(i)| ≤ 1` | `abs_le_one_of_minimizes_p3` |
| Lemma 7, Eq. (13) | Sign of `G(i^+, i^-)` and formula `2(|Δf(i^+)| + |Δf(i^-)| - N)` | `pairGain_neg_of_not_pos_neg`, `pairGain_eq_two_mul_of_pos_neg` |
| Remark 8 | Real-weighted relaxation `c_j ∈ ℝ` gives the same optimum | `RealIntervalMove`, `IsFeasibleRealP1`, `optimalFormula_le_realMoveSeqCost` |
| Eq. (16) | Backtracking construction of an optimal rotation sequence | `optimalPairs`, `optimalK'`, `optimalK`, `optimalIntervalMoves`, `optimalRotations` |
| Figure 3 | `n = 15, N = 7` example with cost `21 - 7 = 14` and variation `42` | `fig3DiffComb`, `fig3_optimal_eq_fourteen` |
| Section 3, Eq. (17)–(18) | Rescaled extension `g^{\mathrm{ext}}` and total variation `V(g^{\mathrm{ext}}) = 2 C(g)` | `rescaledExt`, `eVariationOn_rescaledExt_eq`, `eVariationOn_rescaledExt_eq_two_mul_intCost` |

## Source & Attribution

- **Title**: *Unlocking Your Bike the Easy Way*
- **Author(s)**: Mathias Sonnleitner
- **Copyright**: Copyright © 2023 Mathias Sonnleitner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10321 (`arXiv:2308.10321v1`); DOI: https://doi.org/10.1080/00029890.2024.2346070; arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

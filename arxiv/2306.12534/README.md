# Memory-Query Tradeoffs for Randomized Convex Optimization (`arXiv:2306.12534`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Xi Chen and Binghui Peng, *Memory-Query Tradeoffs for Randomized Convex Optimization* (`arXiv:2306.12534`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Memory-Query Tradeoffs for Randomized Convex Optimization*
- **Author(s)**: Xi Chen, Binghui Peng
- **Copyright**: Copyright © 2023 Xi Chen, Binghui Peng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12534v1 (`arXiv:2306.12534v1`, submitted 2023-06-21)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Three two-sided concentration inequalities in Appendix A of `arXiv:2306.12534` omit the standard prefactor `2` on the right-hand side of their literal display equations. Each discrepancy is minor and affects no downstream theorem (all applications in Sections 4 and 5 absorb constant factors into super-polynomially small failure probabilities). For each statement, we prove a public counterexample under standard Lean axioms showing that the literal form without the prefactor `2` fails for every choice of universal constants, together with the repaired bound used throughout the paper:

1. **Khintchine's inequality (Lemma A.1, `lem:khintchine`, `main.tex:1595-1601` in `arXiv:2306.12534`)**:
   - The displayed tail bound states $\Pr[|\sum_i \sigma_i x_i| \ge c_1 t \|x\|_2] \le \exp(-c_2 t^2)$ without a factor of `2`. For `n = 1`, `x = (1)`, and `t = 1 / (2 c_1)`, the event holds with probability `1 > \exp(-c_2 t^2)` for all `c_1, c_2 > 0`, as verified in `Papers.arxiv_2306_12534.khintchine_literal_counterexample`.
   - The repaired bound `Papers.arxiv_2306_12534.khintchine_inequality` proves $\Pr[|\langle \sigma, x \rangle| \ge t \|x\|_2] \le 2 \exp(-t^2 / 2)$ for all $x \ne 0$ and $t \ge 0$.
2. **Projection of sub-Gaussian random vectors (Lemma A.2, `main.tex:1609-1614` in `arXiv:2306.12534`)**:
   - The displayed two-sided Hanson–Wright projection bound omits the prefactor `2`. For `d = 2`, `r = 1`, `U = [1/\sqrt{2}, 1/\sqrt{2}]^\top`, `K = 2`, `s = 1`, and i.i.d. Rademacher coordinates, the deviation event $|\|U^\top x\|_2^2 - r s^2| \ge 1$ holds with probability `1 > \exp(-c \min(1/16, 1/4))` for every `c > 0`, as verified in `Papers.arxiv_2306_12534.subgaussian_projection_literal_counterexample`.
   - The repaired bound `Papers.arxiv_2306_12534.subgaussian_projection_concentration` proves the two-sided inequality with prefactor `2` using `TauCeti.Probability.Moments.HansonWright`.
3. **Projection of uniform hypercube vectors (Lemma A.3, `lem:projection-prob`, `main.tex:1618-1624` in `arXiv:2306.12534`)**:
   - Similarly, the displayed two-sided bound on $|\|U^\top v\|_2^2 - r / d|$ for $v \sim \frac{1}{\sqrt{d}}\{-1, 1\}^d$ omits the prefactor `2`. On the same `d = 2, r = 1` witness with `t = 1 / 2`, the event holds with probability `1`, as verified in `Papers.arxiv_2306_12534.rademacher_projection_literal_counterexample`.
   - The repaired bound `Papers.arxiv_2306_12534.rademacher_projection_concentration` establishes the bound with prefactor `2` and explicit constant `c = 1 / 3200`.

## Architecture & Module Map

All declarations live inside `namespace Papers.arxiv_2306_12534` under [Papers/arxiv_2306_12534/](Papers/arxiv_2306_12534/):

- [Defs.lean](Papers/arxiv_2306_12534/Defs.lean): Finite uniform probability helpers, Euclidean unit ball/sphere, subdifferentials on the ball via `TauCeti.subdifferential`, deterministic and randomized memory-constrained convex optimization algorithms, Yao's minimax averaging principle, sign matrices, scaled Rademacher sphere vectors (`rademacherSphereVec`), deterministic `(k, n)`-COVG protocols, answer tables, `α`-covers, `γ`-RLI sequences, and 3-way row partitions.
- [Concentration.lean](Papers/arxiv_2306_12534/Concentration.lean): Appendix A concentration inequalities (Lemmas A.1, A.2, A.3), Rademacher inner-product and vector-sum tails, Orlicz sub-Gaussian norm bridge to `HasSubgaussianMGF`, and counterexample witnesses for the omitted factor of `2`.
- [RLI.lean](Papers/arxiv_2306_12534/RLI.lean): Footnote 3 RLI projection bridge (`rli_to_projection_bound`) and Lemma A.4 (`rli_orthonormal_subspace`) via ordered singular value decomposition.
- [HardInstance.lean](Papers/arxiv_2306_12534/HardInstance.lean): Section 4 hard convex function $F_{\mathbf{A}, V}$ and first-order subgradient oracle, convexity/Lipschitzness verification, oracle-tag reconstruction, correlation times (`corrTime`, Definition 4.2), and Claim 4.4 (`no_subgradient_before_corrTime`).
- [HardInstanceBounds.lean](Papers/arxiv_2306_12534/HardInstanceBounds.lean): Probabilistic analysis of the Section 4 hard instance: Lemma 4.3 (`corrTime_monotone_high_prob`), Lemma 4.5 (`hardObj_inf_le_high_prob`), Lemma 4.6 (`corrTime_last_le_high_prob`), and Lemma 4.7 (`exists_index_small_corrTime_gap`).
- [Reduction.lean](Papers/arxiv_2306_12534/Reduction.lean): Bit-packing of memory states and correlation times, Bob's oracle simulation, and Lemma 4.1 (`reduction_to_covg`).
- [SuccinctTable.lean](Papers/arxiv_2306_12534/SuccinctTable.lean): Section 5.1 unit-norm protocol normalization (Lemma 5.2, `exists_unit_norm_protocol`), reverse Markov bound (`card_succMatrices_ge`), Lemma 5.5 (`spread_output_prob_ge`), Lemma 5.7 (`prob_large_cover_ge`), and Lemma 5.8 (`exists_succinct_vector_set`).
- [Encoding.lean](Papers/arxiv_2306_12534/Encoding.lean): Section 5.2–5.3 Algorithm 1 (`algo:encode`: `orthSubmatrices`, `validSubmatrices`, `encodedBlock`, `encodedLevelSet`, `encodedSet`), Lemma 5.11 (`card_encodedSet_le`), Lemma 5.13 (`card_encodedLevelSet_le`), Lemma 5.14 (`exists_delete_rows_large_cover`), and Lemma 5.15 (`exists_rli_in_separated_set`).
- [EncodingLowerBound.lean](Papers/arxiv_2306_12534/EncodingLowerBound.lean): Perturbed orthogonal submatrices (`ballOrthSubmatrices`), Lemma 5.17 (`card_ballOrthSubmatrices_le`), Lemma 5.16 (`card_validSubmatrices_le`), Lemma 5.12 (`niceMatrices_subset_encodedSet`), and the non-asymptotic COVG contradiction (`covg_no_protocol_of_schedule`).
- [COVGTheorem.lean](Papers/arxiv_2306_12534/COVGTheorem.lean): Asymptotic schedule instantiation proving Theorem 5.1 (`covg_lower_bound_of_le`, `covg_lower_bound`) plus the Remark 2.2 sharpness and non-vacuity witness (`exists_nontrivial_detCOVGProtocol_fullRows`).
- [MainTheorem.lean](Papers/arxiv_2306_12534/MainTheorem.lean): Theorem 1.1 (`memory_query_tradeoff`, `memory_query_tradeoff_o1`) and joint non-vacuity witnesses (`exists_nontrivial_randConvexOptAlg`, `exists_nontrivial_hardInstance`).

## Upstream Library Reuse

- `TauCeti.Analysis.Convex.Subdifferential` (`TauCeti.subdifferential`, `mem_subdifferential_ite_iff`, `mem_subdifferential_coe_iff`)
- `TauCeti.Probability.Moments.HansonWright` (`ProbabilityTheory.iIndepFun.measureReal_abs_dotProduct_mulVec_sub_integral_gt_le`, `integral_dotProduct_mulVec_eq_sum_diag`)
- `PaperLib.Statistics.HighDimensional.SubgaussianProcess` (`rademacherProductMeasure`, `rademacherEuclideanVec`, `isSubgaussianVec_rademacherEuclideanVec`, `HasSubgaussianMGF.measure_abs_ge_le`)
- `PaperLib.LinearAlgebra.Matrix.OrderedSVD.Basic` (`Matrix.OrderedSVD.exists_svd_factorization`, `singVal`, `rectDiag`)

## Complete Paper-to-Lean Correspondence

| Paper item (`main.tex` line) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Theorem 1.1 (`theo:main`, L269–272) | `memory_query_tradeoff`, `memory_query_tradeoff_o1` | `MainTheorem.lean` |
| Definition 2.1: $(s, \xi)$-COVG (L328–342) | `SignMatrix`, `DetCOVGProtocol`, `DetCOVGProtocol.Succeeds` | `Defs.lean` |
| Remark 2.2: Sharpness (L421–425) | `exists_nontrivial_detCOVGProtocol_fullRows` | `COVGTheorem.lean` |
| Definition 3.1: Memory-constrained optimization (L532–563) | `ValidFirstOrderInstance`, `DetConvexOptAlg`, `RandConvexOptAlg`, `RandConvexOptAlg.Succeeds` | `Defs.lean` |
| Lemma 4.1 (`lem:reduction`, L614–625) | `reduction_to_covg` | `Reduction.lean` |
| Definition 4.2 (`def:corrtime`, L636–644) | `IsCorrRound`, `corrTime` | `HardInstance.lean` |
| Lemma 4.3 (`lem:first-time`, L650–659) | `corrTime_monotone_high_prob` | `HardInstanceBounds.lean` |
| Claim 4.4 (`claim:hehe`, L679–683) | `no_subgradient_before_corrTime` | `HardInstance.lean` |
| Lemma 4.5 (`lem:obj-value`, L807–813) | `hardObj_inf_le_high_prob` | `HardInstanceBounds.lean` |
| Lemma 4.6 (`lem:success`, L867–870) | `corrTime_last_le_high_prob` | `HardInstanceBounds.lean` |
| Lemma 4.7 (`lem:gap`, L898–906) | `exists_index_small_corrTime_gap` | `HardInstanceBounds.lean` |
| Theorem 5.1 (L1013–1018) | `covg_lower_bound`, `covg_lower_bound_of_le` | `COVGTheorem.lean` |
| Lemma 5.2: Unit norm (L1034–1036) | `exists_unit_norm_protocol` | `SuccinctTable.lean` |
| Definition 5.3 (`def:table`, L1051–1058) | `ValidRowTuple`, `answerTable`, `card_answerTable_le` | `Defs.lean` |
| Definition 5.4: Orthogonal entry (L1061–1066) | `orthEntries` | `Defs.lean` |
| Lemma 5.5 (`lem:spread`, L1085–1093) | `spread_output_prob_ge` | `SuccinctTable.lean` |
| Definition 5.6: $\alpha$-cover (L1119–1122) | `IsAlphaSeparated`, `alphaCover` | `Defs.lean` |
| Lemma 5.7 (`lem:probabilistic-v`, L1128–1135) | `prob_large_cover_ge` | `SuccinctTable.lean` |
| Lemma 5.8 (`lem:exist-v`, L1160–1167) | `niceMatrices`, `exists_succinct_vector_set` | `SuccinctTable.lean` |
| Definition 5.9 (`def:robust-linear-independent`, L1182–1189) | `prefixSpan`, `IsRLI` | `Defs.lean` |
| Definition 5.10: Partition (L1226–1239) | `RowPartition` | `Defs.lean` |
| Algorithm 1 (`algo:encode`, L1263–1285) | `orthSubmatrices`, `validSubmatrices`, `encodedBlock`, `encodedLevelSet`, `encodedSet` | `Encoding.lean` |
| Lemma 5.11 (`lem:upper-size`, L1312–1315) | `card_encodedSet_le` | `Encoding.lean` |
| Lemma 5.12 (`lem:lower-size`, L1318–1321) | `niceMatrices_subset_encodedSet` | `EncodingLowerBound.lean` |
| Lemma 5.13 (L1325–1327) | `card_encodedLevelSet_le` | `Encoding.lean` |
| Lemma 5.14 (`lem:delete`, L1366–1376) | `exists_delete_rows_large_cover` | `Encoding.lean` |
| Lemma 5.15 (`lem:exist`, L1420–1423) | `exists_rli_in_separated_set` | `Encoding.lean` |
| Lemma 5.16 (`lem:size-s`, L1462–1466) | `card_validSubmatrices_le` | `EncodingLowerBound.lean` |
| Lemma 5.17 (`lem:num-row`, L1486–1497) | `ballOrthSubmatrices`, `card_ballOrthSubmatrices_le` | `EncodingLowerBound.lean` |
| Lemma A.1 (`lem:khintchine`, L1595–1601) | `khintchine_inequality`, `khintchine_literal_counterexample` | `Concentration.lean` |
| Lemma A.2 (L1609–1614) | `subGaussianNorm`, `subgaussian_projection_concentration`, `subgaussian_projection_literal_counterexample` | `Concentration.lean` |
| Lemma A.3 (`lem:projection-prob`, L1618–1624) | `rademacher_projection_concentration`, `rademacher_projection_literal_counterexample` | `Concentration.lean` |
| Lemma A.4 (`lem:rli`, L1627–1638) | `rli_to_projection_bound`, `rli_orthonormal_subspace` | `RLI.lean` |

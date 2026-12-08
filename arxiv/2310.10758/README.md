# Statistical Barriers to Affine-equivariant Estimation (`arXiv:2310.10758v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Statistical Barriers to Affine-equivariant Estimation*
- **Author(s)**: Zihao Chen, Yeshwanth Cherapanamjeri
- **Copyright**: Copyright © 2023 Zihao Chen, Yeshwanth Cherapanamjeri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10758 (`arXiv:2310.10758v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This formalization covers all definitions, constructions, intermediate lemmas, algorithms,
counterexample analyses, and main theorems of Zihao Chen and Yeshwanth Cherapanamjeri,
*Statistical Barriers to Affine-equivariant Estimation* (`arXiv:2310.10758v1`), under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms or
megatheorems.

All declarations live in `namespace Papers.arxiv_2310_10758`, building directly on canonical
shared abstractions from `Mathlib`, `TauCeti` (`TauCeti.covMatrix`, `MeasureTheory.Measure.quantile`),
and `PaperLib` (`ProbabilityTheory.mahalanobisForm`, `ProbabilityTheory.mahalanobisDist`,
`Matrix.PosDef.inv_le_inv`, `Convex.barycenter`, `ProbabilityTheory.centralSampleMedian`,
`ProbabilityTheory.halfspaceDepth`, `ProbabilityTheory.contaminationNeighborhood`,
`InformationTheory.binaryKLDiv`, `Real.stirling_robbins_lt_factorial`,
`Real.factorial_lt_stirling_robbins`, and Bousquet concentration).

Minor source discrepancies in `lem:conc_afeq`, `thm:ub_afeq`, and proof-level parameters of
`thm:gen_tuk_existence`, `thm:lb_ht_afeq`, and `thm:lb_rob_quant_afeq` are resolved cleanly via
explicit counterexamples and sharp repairs documented in [Formalization Notes](#formalization-notes). In addition, the
tacit domain bounds `0 < d, n` (in `ubAfeq_repaired`), `2 ≤ d` (in `lb_ht_afeq`, ensuring
`log d > 0` in the rate denominator), and `0 ≤ η` (in `lb_rob_quant_afeq`, as a contamination
fraction) are made explicit.

## Module Structure

| Module | Paper Coverage | Key Declarations |
|---|---|---|
| [`Papers/arxiv_2310_10758/`](Papers/arxiv_2310_10758/) | Root export | Re-exports all 9 paper submodules |
| [`BousquetAux.lean`](Papers/arxiv_2310_10758/BousquetAux.lean) | Appendix `thm:bousequet_thm` | `bousquet_mgf_and_tail_le`, `bousquet_tail_le_of_iid` |
| [`ContractionAux.lean`](Papers/arxiv_2310_10758/ContractionAux.lean) | Appendix `thm:ledtal`, `cor:ledtal` | `ledoux_talagrand_convex_one_sided`, `ledoux_talagrand_convex_abs_half`, `ledoux_talagrand_abs_expect` |
| [`IntrinsicBarycenter.lean`](Papers/arxiv_2310_10758/IntrinsicBarycenter.lean) | Intrinsic centroid for `alg:gentuk` | `affineBarycenter`, `affineBarycenter_mem`, `affineBarycenter_affineEquiv` |
| [`Algorithm.lean`](Papers/arxiv_2310_10758/Algorithm.lean) | Sections 2 & 4 (`alg:gentuk`, `thm:gen_tuk_existence`) | `tukeyDepth`, `stahelDonohoOutlyingness`, `highDimMedian`, `trimmedMedianSet_nonempty`, `highDimMedian_affineEquiv`, `minTrimmedOutlyingness_highDimMedian_le_two` |
| [`Auxiliary.lean`](Papers/arxiv_2310_10758/Auxiliary.lean) | Appendix `sec:aux` (`thm:helly`, `lem:one_d_proj`, `lem:psd_maha`, `lem:mult_cond_counts`) & `lower_bound.tex:95` | `helly_compact`, `div_sqrt_inner_le_mahalanobisDist`, `mahalanobisDist_antitone_of_posDef_le`, `multinomial_cond_count`, `binomial_ge_ash_lower_bound` |
| [`OverviewExamples.lean`](Papers/arxiv_2310_10758/OverviewExamples.lean) | Section 3 (`sec:overview`) | `overviewDist`, `halfspaceDepth_overviewDist_unique_max`, `mahalanobisDist_overviewDist_e0_ge`, `quantile_overviewDist_proj_basis`, `quantile_overviewDist_proj_ones`, `distSDOutlyingness_overviewDist_eq_top` |
| [`UpperBound.lean`](Papers/arxiv_2310_10758/UpperBound.lean) | Section 5 & `thm:ub_afeq` (`alg:est_afeq`, `lem:conc_afeq`) | `truncThresh`, `estAfeq`, `estAfeq_affineEquiv`, `concAfeq_literal_counterexample`, `concAfeq_repaired`, `ubAfeq_literal_counterexample`, `ubAfeq_repaired` |
| [`LowerBoundHeavyTailed.lean`](Papers/arxiv_2310_10758/LowerBoundHeavyTailed.lean) | Section 6.1 & `thm:lb_ht_afeq` | `lbHt_threshold_four_counterexample`, `htLowerDist`, `htLowerDist2`, `lb_ht_afeq` |
| [`LowerBoundAdversarial.lean`](Papers/arxiv_2310_10758/LowerBoundAdversarial.lean) | Section 6.2 & `thm:lb_rob_breakdown_afeq`, `thm:lb_rob_quant_afeq` | `breakdownDist`, `lb_rob_breakdown_afeq`, `paper_rob_quant_huber_counterexample`, `quantRobDist`, `lb_rob_quant_afeq` |
| [Formalization Notes](#formalization-notes) | Compiled TeX errata & repairs | Detailed counterexamples and repairs for all 4 source discrepancies |

## Formalization Notes

This document records minor statement and proof discrepancies identified while formalizing Zihao
Chen and Yeshwanth Cherapanamjeri, *Statistical Barriers to Affine-equivariant Estimation*
(`arXiv:2310.10758v1`), together with explicit counterexamples and sharp repairs proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Sample-Complexity Constant in `lem:conc_afeq` and `thm:ub_afeq`

- **Compiled source**: `content/upper_bound.tex:26-33` (`lem:conc_afeq`), `content/intro.tex:30-37`
  (`thm:ub_afeq`), `arXiv:2310.10758v1`.
- **Observation**: The literal sample-complexity inequalities `k ≥ C d log (1 / δ)` in
  `lem:conc_afeq` and `n ≥ C₂ d log (1 / δ)` in `thm:ub_afeq` allow `log (1 / δ) → 0` as
  `δ → 1⁻`, permitting `k = 1` or `n = 1` for arbitrarily large constants `C, C₂`. At `k = 1` and
  `d = 5` under `D = Unif({±1}⁵)`, `max_{‖v‖ = 1} |ψ_τ(⟪v, Y⟫)| = √5 > 2` identically; at
  `d = 1, n = 1, η = 0` under `D = Unif({±1})`, any affine-equivariant estimator satisfies
  `μ̂(x) = x`, incurring constant Mahalanobis error `1` while `C₁ √(log(1 / δ)) < 1`. (Note that
  the paper's own `\sampcomp` macro in `content/glossary_arxiv.tex:5` expands to `C d log (2 / δ)`.)
- **Formal disproofs**:
  - `Papers.arxiv_2310_10758.concAfeq_literal_counterexample` (`UpperBound.lean`)
  - `Papers.arxiv_2310_10758.ubAfeq_literal_counterexample` (`UpperBound.lean`)
- **Sharp repairs**: Replacing `log (1 / δ)` by `log (2 / δ)` in the sample-complexity conditions
  yields `Papers.arxiv_2310_10758.concAfeq_repaired` (`300 * d * log (2 / δ) ≤ k`) and
  `Papers.arxiv_2310_10758.ubAfeq_repaired` (`C₁ = 525`, `C₂ = 300`, `300 * d * log (2 / δ) ≤ n`).

### 2. Intersection Size Lower Bound and Lower-Dimensional Support in `thm:gen_tuk_existence`

- **Compiled source**: `content/algorithm.tex:46, 51-69` (`alg:gentuk`, `thm:gen_tuk_existence`),
  `arXiv:2310.10758v1`.
- **Observation**: At `content/algorithm.tex:60`, the proof estimates
  `|R| ≥ (1 - (d + 1) ν) k ≥ k / 2` with `ν = 1 / (3 d)`. For `d = 1` and `k = 3`,
  `ν = 1 / 3` allows two subsets `S₀, S₁ ∈ trimmedValidSets 1 3` of size `2` to intersect in only
  `1 < 3 / 2` elements (`(1 - (d + 1) ν) k = k / 3 < k / 2`). In addition, when the feasible
  compact convex intersection `T` has affine dimension strictly below `d` (e.g., a singleton or
  lower-dimensional convex polytope), taking the uniform barycenter inside the intrinsic affine
  hull `affineSpan ℝ T` preserves `μ(T) ∈ T` and affine equivariance.
- **Formal counterexample**:
  - `Papers.arxiv_2310_10758.genTuk_intersection_dim_one_counterexample` (`Algorithm.lean`),
    exhibiting `S₀ = {0, 1}` and `S₁ = {1, 2}` in `trimmedValidSets 1 3` with `|S₀ ∩ S₁| = 1 < 3 / 2`.
- **Sharp repair**: Instead of `|R| ≥ k / 2`, `Papers.arxiv_2310_10758.trimmedMedianSet_nonempty`
  bounds the complement difference relative to each selected set `S` via
  `|R| ≥ |S| - d ν k = |S| - k / 3 ≥ |S| / 2`, giving `|S| / |R| ≤ 2` for all `d ≥ 1` and
  `k ≥ 1`. Pairing this with `Papers.arxiv_2310_10758.affineBarycenter`
  (`IntrinsicBarycenter.lean`) establishes `Papers.arxiv_2310_10758.highDimMedian_mem_trimmedMedianSet`
  and `Papers.arxiv_2310_10758.highDimMedian_affineEquiv` in full generality.

### 3. Count Threshold Inclusion `C ⊆ B` and `d = 2` Case in `thm:lb_ht_afeq`

- **Compiled source**: `content/lower_bound.tex:6-105` (especially lines `45-60, 81-90`),
  `content/intro.tex:40-46` (`thm:lb_ht_afeq`), `arXiv:2310.10758v1`.
- **Observation**: At `content/lower_bound.tex:86`, the proof defines
  `C = {m₀ ≥ (1 - 2 ε²) n}` and `B = {∑_{j ≠ i} 1{m_j < 4 ε² n / d} ≥ d / 2}` and asserts
  `C ⊆ B`. When `d = 4`, `ε = 1 / 4`, `n = 16`, and `i = 0`, placing two points at `e₁, e₂` and
  fourteen points at `0` satisfies `m₀ = 14 = (1 - 2 ε²) n`, while `m₁ = m₂ = 1 = 4 ε² n / d` leaves
  only one coordinate `j ≠ 0` with `m_j < 4 ε² n / d`, so `|{j ≠ 0 | m_j < 4 ε² n / d}| = 1 < 4 / 2`.
  Furthermore, at `d = 2`, the factor `(d / 2 - 1)` at `content/lower_bound.tex:58` vanishes and
  `log 2 < 1`.
- **Formal counterexample**:
  - `Papers.arxiv_2310_10758.lbHt_threshold_four_counterexample` (`LowerBoundHeavyTailed.lean`)
- **Sharp repair**: Raising the coordinate-count threshold in the proof from `4 ε² n / d` to
  `8 ε² n / d` ensures at most `d / 4` off-diagonal coordinates reach the threshold under `C`,
  leaving at least `d / 2` coordinates below for every `d ≥ 3`; for `d = 2`, the explicit
  two-distribution Bernoulli×Rademacher family `Papers.arxiv_2310_10758.htLowerDist2` yields the
  same rate. Both cases combine in `Papers.arxiv_2310_10758.lb_ht_afeq` for all `2 ≤ d`
  (`C₁ = 64`, `C₂ = 100`, `c = 1 / 60`).

### 4. Huber Contamination Weights in `thm:lb_rob_quant_afeq`

- **Compiled source**: `content/lower_bound.tex:153-201`, `content/intro.tex:60-70`
  (`thm:lb_rob_quant_afeq`), `arXiv:2310.10758v1`.
- **Observation**: At `content/lower_bound.tex:154-160`, the auxiliary family `\widetilde{D}_i`
  places weight `\frac{d}{d - 1} η` on each `e_j` (`j ≠ i`) and `1 - d η` on `1 / d`, while
  `content/lower_bound.tex:178` asserts `D_0 = (1 - η) D_i + η δ_{e_i + σ Z}` (matching the
  Huber contamination model in `thm:lb_rob_quant_afeq`). For `3 < d` and `0 < η < 1 / (d + 1)`,
  however, `(1 - η) \frac{d}{d - 1} η > η`, so `D_0` puts strictly less mass near `e_j` (`j ≠ i`)
  than `(1 - η) D_i` and therefore does not lie in `contaminationNeighborhood η D_i`. (These weights
  instead correspond to a TV-ball bound `d_{TV}(D_0, D_i) ≤ η`, as in the commented draft.)
- **Formal counterexample**:
  - `Papers.arxiv_2310_10758.paper_rob_quant_huber_counterexample` (`LowerBoundAdversarial.lean`),
    showing `paperRobQuantDist d η none ∉ contaminationNeighborhood η (paperRobQuantDist d η (some i))`
    for all `3 < d`, `0 < η < 1 / (d + 1)`, and `i : Fin d`.
- **Sharp repair**: Defining `Papers.arxiv_2310_10758.quantRobBaseDist` /
  `Papers.arxiv_2310_10758.quantRobDist` (`LowerBoundAdversarial.lean`) with weights
  `η / (1 - η)` on `e_j` (`j ≠ i`) and `(1 - d η) / (1 - η)` on `1 / d` yields the exact Huber
  decomposition `D_0 = (1 - η) D_i + η ((e_i)_* ⊕ Unif({±σ}^d))`, and using Rademacher noise
  scale `σ = η / (16 r)` preserves the lower bound `Papers.arxiv_2310_10758.lb_rob_quant_afeq`
  for all `3 < d` and `0 ≤ η < 1 / (d + 1)`.

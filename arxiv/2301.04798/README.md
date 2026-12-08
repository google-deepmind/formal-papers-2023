# Coloured and Dependent Planar Matchings of Random Bipartite Graphs (`arXiv:2301.04798v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Ghurumuruhan Ganesan, *"Coloured and Dependent Planar Matchings of Random Bipartite Graphs"*, `arXiv:2301.04798v1` (11 January 2023, `icrtam_234_fin.tex`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Coloured and Dependent Planar Matchings of Random Bipartite Graphs*
- **Author(s)**: Ghurumuruhan Ganesan
- **Copyright**: Copyright © 2023 Ghurumuruhan Ganesan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04798 (`arXiv:2301.04798v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint inside `namespace Papers.arxiv_2301_04798`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Formalized Results

Every compiled definition, lemma, theorem, and proof in `icrtam_234_fin.tex` is formalized faithfully under standard Lean axioms:

1. **Planar and Rainbow Planar Matchings (Section 2)**:
   - Planar bipartite matchings on `SimpleGraph.completeBipartiteGraph`, exact enumeration $\binom{n}{l}\binom{k}{l}$, the five-edge planar matching illustration of Figure 1 (`planar_matching2.eps` is not bundled in the arXiv source tarball, and `icrtam_234_fin.tex:156` lists five explicit edges while writing "six edges" in prose), and an explicit crossing matching counterexample.
   - Rainbow planar matchings on edge-colored $K_{n,n}$ (`SimpleGraph.EdgeLabeling (Fin r)`), the $2$-Lipschitz edge-recoloring property, and the Efron--Stein variance bound $\mathrm{Var}(R_n) \le 2 \mathbb{E} R_n$.
   - Theorem 2.2: expectation and deviation concentration of the maximum rainbow planar matching size $R_n$ for $\alpha > \alpha_0$ (where $2 H(\alpha_0) = \alpha_0 / 2$), together with exact-divisibility and floor-segmentation formulations, a counterexample at $(n, r) = (1, 1)$ documenting the asymptotic threshold $n \ge N_0$, and the sublinear-regime remark ($r = o(n) \implies R_n / r \to 1$ in probability, `icrtam_234_fin.tex:185`).

2. **Dependent Planar Matchings and Enlarged Permutations (Section 3 & Appendix)**:
   - Bottom $1$-regular subgraphs $\mathcal{G}_{k,n}$ of $K_{k,n}$ and their canonical bijection with injections `Fin n ↪ Fin k`.
   - Appendix Lemma 4.1: Hoeffding / Bernoulli deviation bound (Eq. (A.1)).
   - Appendix Lemma 4.2: segment-miss probability bounds (Eq. (A.2)) and pairwise positive-correlation bound (Eq. (A.3)) for uniform random injections.
   - Lemma 3.1: unconditional mean and variance bounds for the $t$-segmented planar matching count $X_t$ (Eqs. (3.5)--(3.6), with the sharp $(32 t^2 / n) e^{-t^2 / n}$ upper-bound error term, without requiring $(s + t) / k \le 1 / 8$), together with a concrete counterexample to the literal $(32 n / k^2) e^{-t^2 / n}$ error term and positive non-vacuity witnesses.
   - Theorem 3.1: asymptotic expectation bounds (Eq. (3.1)), exponential upper tail and Paley--Zygmund / Chebyshev lower deviation bounds (Eq. (3.2)), general lower-tail concentration (Eq. (3.3)) for $2 < b \le n / (32^2 \log n)$, stated on `Fin n ↪ Fin k`, $\mathcal{G}_{k,n}$, and (for $k = n$) `Equiv.Perm (Fin n)` via `Equiv.Perm.lis` (`PaperLib.Probability.IncreasingSubsequence.Basic`), together with the high-probability $\Theta(\sqrt{n})$ corollaries when $n / k \to 0$.

## Formalization Notes

The following two minor statement discrepancies in `icrtam_234_fin.tex` (`arXiv:2301.04798v1`) were identified during formalization, verified via explicit counterexamples under standard Lean axioms, and resolved with sharp repaired theorems from which all downstream results follow:

1. **Asymptotic threshold in Theorem 2.2 (`icrtam_234_fin.tex:179-184`, `arXiv:2301.04798v1`)**:
   - The stated display Eq. (2.1) asserts $\mathbb{P}(\beta_1 r \le R_n \le \beta_2 r) \ge 1 - e^{-\beta_3 n}$ and $\beta_1 r \le \mathbb{E} R_n \le \beta_2 r$ for $r = \alpha n$ ($\alpha > \alpha_0$) without writing an explicit large-$n$ threshold $n \ge N_0$, whereas the proof (`icrtam_234_fin.tex:200,216-223`) absorbs polynomial factors into $e^{-\delta n}$ for large $n$.
   - At $\alpha = 1 > \alpha_0$ and $(n, r) = (1, 1)$, $K_{1,1}$ has a single edge so $R_1 = 1 = r$ deterministically, and no $\beta_2 < 1$, $\beta_3 > 0$ satisfy either inequality in Eq. (2.1): proved in `Papers.arxiv_2301_04798.not_unconditional_all_n_rainbowPlanarMatchingRV_upper`.
   - Restoring the explicit threshold $N_0 \ge 1$ yields the sharp statement proved in `Papers.arxiv_2301_04798.exists_threshold_rainbowPlanarMatchingRV_concentration` (and its exact/floor specializations), while $\mathrm{Var}(R_n) \le 2 \mathbb{E} R_n$ holds unconditionally for all $n, r$.

2. **Upper-bound error term in Lemma 3.1 (`icrtam_234_fin.tex:305,337-339`, `arXiv:2301.04798v1`)**:
   - At `icrtam_234_fin.tex:337`, substituting $s = k t / n$ into $\frac{(s + t)^2 t}{k^2}$ gives $\frac{(k + n)^2 t^3}{k^2 n^2} \le \frac{4 t^3}{n^2}$ for $k \ge n$, whereas lines 337--339 drop the factor $t^2$ and reverse the inequality direction to write $\frac{(k + n)^2 t}{k^2 n^2} \ge \frac{4 t}{k^2}$, yielding $\mu_t + \frac{32 n}{k^2} e^{-t^2 / n}$ in Eq. (3.5) instead of $\mu_t + \frac{32 t^2}{n} e^{-t^2 / n}$.
   - At $(k, n, t, s) = (1000, 10, 1, 100)$, $s = k t / n$ and $\frac{s + t}{k} = \frac{101}{1000} \le \frac{1}{8}$ both hold and $\mathbb{E} X_1 = 1$, whereas $\mu_1 + \frac{32 n}{k^2} e^{-1/10} < 1$: proved in `Papers.arxiv_2301_04798.not_unconditional_32n_div_k_sq_segmentedHitCountRV_upper`.
   - With the corrected error term $\frac{32 t^2}{n} e^{-t^2 / n}$, both Eq. (3.5) (`Papers.arxiv_2301_04798.segmentedHitCountRV_mean_bounds_exact`) and Eq. (3.6) (`Papers.arxiv_2301_04798.variance_segmentedHitCountRV_le`, `Papers.arxiv_2301_04798.exists_variance_segmentedHitCountRV_le`) hold unconditionally for all $1 \le t \le n \le k$ with $s = k t / n$, and all downstream conclusions of Theorem 3.1 hold verbatim.

## Section-to-Module Mapping

| Source Section / Result | Lean Module | Key Declarations |
|---|---|---|
| Section 2, Figure 1, Rainbow Lipschitz | [`PlanarMatching.lean`](Papers/arxiv_2301_04798/PlanarMatching.lean) | `IsPlanarBipartiteMatching`, `natCard_planarBipartiteMatching_fin`, `figureOnePlanarMatching`, `IsRainbowPlanarMatching`, `maxRainbowPlanarMatchingSize`, `sum_sub_maxRainbowPlanarMatchingSizeWithout_le` |
| Section 2, Theorem 2.2 (Eq. (2.1)), $r = o(n)$ remark | [`RainbowConcentration.lean`](Papers/arxiv_2301_04798/RainbowConcentration.lean) | `uniformEdgeColoringMeasure`, `rainbowPlanarMatchingRV`, `variance_rainbowPlanarMatchingRV_le_two_mul_integral`, `tendsto_rainbowPlanarMatchingRV_div_colors_in_prob`, `criticalRainbowAlpha`, `exists_threshold_rainbowPlanarMatchingRV_concentration`, `not_unconditional_all_n_rainbowPlanarMatchingRV_upper` |
| Section 3, Appendix Lemmas 4.1 & 4.2 | [`SamplingBounds.lean`](Papers/arxiv_2301_04798/SamplingBounds.lean) | `measureReal_abs_sum_sub_integral_ge_le_two_mul_exp`, `uniformInjectionMeasure`, `segmentMissEvent`, `exp_le_and_le_exp_segmentMissEvent_zero`, `uniformInjectionMeasure_real_segmentMissEvent_zero_inter_one_le` |
| Section 3, Lemma 3.1 (Eqs. (3.5)--(3.6)), Paley--Zygmund & Chebyshev | [`SegmentedPlanarMatching.lean`](Papers/arxiv_2301_04798/SegmentedPlanarMatching.lean) | `paley_zygmund_measureReal`, `chebyshev_lower_tail_measureReal`, `segmentedHitCountRV`, `segmentedHitCountRV_mean_bounds_exact`, `variance_segmentedHitCountRV_le`, `exists_variance_segmentedHitCountRV_le`, `not_unconditional_32n_div_k_sq_segmentedHitCountRV_upper`, `exists_nontrivial_segmentedHitCountRV_witness` |
| Section 3, Theorem 3.1(a) (Eqs. (3.1)--(3.2)) | [`DependentConcentration.lean`](Papers/arxiv_2301_04798/DependentConcentration.lean) | `dependentPlanarMatchingRV`, `uniformInjectionMeasure_real_le_dependentPlanarMatchingRV`, `integral_dependentPlanarMatchingRV_le_upper`, `integral_dependentPlanarMatchingRV_ge_lower_exact_square`, `integral_segmentedHitCountRV_nine_eighths_ge` |
| Section 3, Theorem 3.1(b) (Eq. (3.3)) & Theorem 3.1 | [`DependentLowerTail.lean`](Papers/arxiv_2301_04798/DependentLowerTail.lean) | `uniformInjectionMeasure_real_dependentPlanarMatchingRV_le`, `dependentPlanarMatchingRV_general_lower_tail`, `dependentPlanarMatchingRV_asymptotic_and_general_bounds`, `bottomOneRegular_planarMatching_asymptotic_and_general_bounds`, `maxPlanarMatchingSize_subgraphOfEmbedding_perm`, `perm_lis_asymptotic_and_general_bounds`, `tendsto_dependentPlanarMatchingRV_whp_of_div_tendsto_zero`, `tendsto_dependentPlanarMatchingRV_const_sqrt_whp_of_div_tendsto_zero`, `exists_nontrivial_dependentPlanarMatchingRV_witness` |
| Umbrella export | [`Papers/arxiv_2301_04798/`](Papers/arxiv_2301_04798/) | Re-exports all six modules in `Papers.arxiv_2301_04798` |

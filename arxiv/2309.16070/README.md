# Negative Type and Bi-Lipschitz Embeddings into Hilbert Space

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gavin Robertson, *Negative type and bi-lipschitz embeddings into Hilbert space* (`arXiv:2309.16070`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2309_16070`.

## Formalization Notes

### 1. Lower Bound $\max\{1, \cdot\}$ in the Euclidean Distortion Ratio Formula

- **Source location**: `main.tex`, Theorem 1.6 (lines 117–121) and Corollary 2.5 (lines 203–207) in `arXiv:2309.16070`.
- **Note**: For a finite semimetric space $(X, d_X) = (\{x_1, \dots, x_n\}, d_X)$ and $0 < p < \infty$, Theorem 1.6 (for $p = 2$) and Corollary 2.5 state:
  $$c_2(X, d_X^{p/2})^2 = \max\left\{\frac{\sum_{q_{ij} > 0} d_X(x_i, x_j)^p q_{ij}}{-\sum_{q_{ij} < 0} d_X(x_i, x_j)^p q_{ij}} : Q \in \mathcal{O}_n(\mathbb{R}),\, Q \neq 0\right\}.$$
  By Definition 1.3, every map $f : (X, d_X^{p/2}) \to \ell^2$ satisfies $\mathrm{dist}(f) \ge 1$ whenever $|X| \ge 2$, so $c_2(X, d_X^{p/2})^2 \ge 1$. However, whenever $(X, d_X)$ has strict $p$-negative type (equivalently, $p < \wp_X$), every nonzero $Q \in \mathcal{O}_n(\mathbb{R})$ satisfies $\sum_{i,j=1}^n d_X(x_i, x_j)^p q_{ij} < 0$, so the ratio inside the supremum is strictly less than $1$ on the compact set $\{Q \in \mathcal{O}_n(\mathbb{R}) : \mathrm{pos}(Q) = 1\}$, and the supremum itself is strictly less than $1$. In particular, on every two-point metric space ($n = 2$), every nonzero $Q \in \mathcal{O}_2(\mathbb{R})$ is a positive scalar multiple of $\begin{pmatrix} 1 & -1 \\ -1 & 1 \end{pmatrix}$, whose only positive entries lie on the diagonal where $d_X(x_i, x_i) = 0$; consequently the ratio equals $0$ for every nonzero $Q \in \mathcal{O}_2(\mathbb{R})$, whereas $c_2(X, d_X^{p/2})^2 = 1$.
- **Compiling Lean counterexample**: `Papers.arxiv_2309_16070.theorem_1_6_counterexample` in `Papers/arxiv_2309_16070/BipartiteEmbedding.lean` proves that for every metric space structure `m : MetricSpace (Fin 2)`, we have `2 ≤ Fintype.card (Fin 2)` and `Metric.IsSemimetric (dist : Fin 2 → Fin 2 → ℝ)`, while `(euclideanDistortion dist).toReal ^ 2 = 1` and `sSup (Matrix.llrRatio dist '' {Q : Matrix (Fin 2) (Fin 2) ℝ | Q.IsCenteredPosSemidef ∧ Q ≠ 0}) = 0`.
- **Amended Lean theorems**: In `Papers/arxiv_2309_16070/DistortedNegativeType.lean`, both the sharp general formula with $\max\{1, \cdot\}$ (`euclideanDistortion_sq_eq_max_one_sSup` and `euclideanDistortion_distPow_sq_eq_max_one_sSup`) and the unadjusted supremum formula under the explicit regime $\neg \mathrm{StrictNegativeType}$ (`euclideanDistortion_sq_eq_sSup_of_not_strictTwoNeg` and `euclideanDistortion_distPow_sq_eq_sSup_of_not_strict`) are proved for every finite semimetric space with $|X| \ge 2$.

## Source & Attribution

- **Title**: *Negative type and bi-lipschitz embeddings into Hilbert space*
- **Author(s)**: Gavin Robertson
- **Copyright**: Copyright © 2023 Gavin Robertson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.16070 (`arXiv:2309.16070v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

This formalization covers all definitions, lemmas, propositions, theorems, and corollaries in Sections 1–4 of `arXiv:2309.16070` (`main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Semimetric generality**: Following Footnote 1 of the preprint, all definitions and results are formalized on general semimetric spaces (`Metric.IsSemimetric d`, without assuming the triangle inequality).
- **Euclidean distortion max-ratio formula (Theorem 1.6 and Corollary 2.5)**: When $(X, d)$ has strict $2$-negative type (respectively strict $p$-negative type), in particular on any two-point space $|X| = 2$, the unadjusted supremum of Linial–London–Rabinovich ratios over nonzero $Q \in \mathcal{O}_X(\mathbb{R})$ is strictly less than $1$ (and equals $0$ when $|X| = 2$), whereas $c_2(X, d) = 1$ (respectively $c_2(X, d^{p/2}) = 1$). Both the exact formula with $\max\{1, \cdot\}$ (`euclideanDistortion_sq_eq_max_one_sSup`, `euclideanDistortion_distPow_sq_eq_max_one_sSup`) and the unadjusted formula under the regime $\neg \mathrm{StrictNegativeType}$ (`euclideanDistortion_sq_eq_sSup_of_not_strictTwoNeg`, `euclideanDistortion_distPow_sq_eq_sSup_of_not_strict`) are formalized, alongside an explicit two-point counterexample (`theorem_1_6_counterexample`). See `## Formalization Notes` for details.

## Module & Section Correspondence

- `Papers/arxiv_2309_16070/`: Root export module importing all four formalization files below.
- `Papers/arxiv_2309_16070/DistortedNegativeType.lean` — **Sections 1 & 2, and Definition 3.1**:
  - Definition 1.1 (`HasPNegativeType`, `HasStrictPNegativeType`, `supremalPNegativeType`)
  - Theorem 1.2 (`basic_negative_type_hilbert_iff`, `basic_negative_type_strict_of_lt`) and supremal attainment (`hasPNegativeType_supremal`)
  - Definition 1.3 (`HasDistortionAtMost`, `mapDistortion`, `infDistortion`, `euclideanDistortion`)
  - Remark 1.4 (`IsScaledIsometry`, `mapDistortion_eq_one_iff_isScaledIsometry`, `HasPNegativeType.of_isScaledIsometry`, `HasStrictPNegativeType.of_isScaledIsometry`)
  - Theorem 1.5 (`linial_london_rabinovich_finite`)
  - Theorem 1.6 (`euclideanDistortion_sq_eq_max_one_sSup`, `euclideanDistortion_sq_eq_sSup_of_not_strictTwoNeg`)
  - Definition 1.7 (`HasDistortedPNegativeType`, `HasStrictDistortedPNegativeType`)
  - Proposition 2.1 (`hasDistortedPNegativeType_one_iff`, `hasStrictDistortedPNegativeType_one_iff`)
  - Proposition 2.2 (`exists_hilbert_distortion_iff_forall_finset`)
  - Theorem 2.3 (`hasDistortedPNegativeType_iff_exists_hilbert_embedding`)
  - Theorem 2.4 (`finite_distorted_embedding_tfae`)
  - Corollary 2.5 (`euclideanDistortion_distPow_sq_eq_max_one_sSup`, `euclideanDistortion_distPow_sq_eq_sSup_of_not_strict`)
  - Proposition 2.6 (`HasDistortedPNegativeType.strict_of_lt_distortion`)
  - Theorem 2.7 (`HasDistortedPNegativeType.strict_of_lt_exponent`)
  - Definition 3.1 (`IsDistortedPolygonalEquality`, `IsNonTrivialDistortedPolygonalEquality`, `polygonalEqualityRank`)
- `Papers/arxiv_2309_16070/PolygonalEqualities.lean` — **Section 3**:
  - Rank-one outer-product characterization (`rank_le_one_centeredPosSemidef_iff`)
  - Strictness via absence of non-trivial polygonal equalities (`hasStrictDistortedPNegativeType_iff_and_not_exists_polygonalEquality`)
  - Definition 3.2 (`distortedGap`, `exists_distortedGap_attained`)
  - Non-strict gap characterization (`hasDistortedPNegativeType_iff_distortedGap_nonneg`)
  - Proposition 3.3 (`continuous_iInf_of_isCompact`)
  - Corollary 3.4 (`continuous_distortedGap`)
  - Theorem 3.5 (`hasStrictDistortedPNegativeType_iff_distortedGap_pos`)
  - Corollary 3.6 (`exists_pos_strict_extension`)
  - Corollary 3.7 (`exists_nonTrivial_distortedPolygonalEquality_of_supremalPNegativeType_le`)
  - Corollary 3.8 (`hasStrictDistortedPNegativeType_iff_lt_supremal_or_gt_euclideanDistortion`)
- `Papers/arxiv_2309_16070/BipartiteEmbedding.lean` — **Section 4 (Definition 4.1 & Subsection 4.1)**:
  - Definition 4.1 (`contraction`, `expansion`, `semimetricDistortion_eq_contraction_mul_expansion`)
  - Standard regular simplex isometric embedding of $K_r$ into $\mathbb{R}^{r-1}$ (`completeGraphDist`, `standardSimplexEmbedding`, `dist_standardSimplexEmbedding`, `norm_sq_standardSimplexEmbedding`)
  - Complete bipartite graph $K_{m,n}$ (`KmnVertex`, `kmnDist`, `kmnDist_isSemimetric`)
  - Lemma 4.2 (`kmnWitnessVec`, `kmnWitnessMatrix`, `kmnWitnessMatrix_isCenteredPosSemidef`)
  - Theorem 4.3 (`kmnSupremalExponent`, `kmnEmbedding`, `kmn_optimal_embedding`)
  - Corollary 4.4 (`kmn_hasDistortedPNegativeType_iff`)
  - Corollary 4.5 (`kmn_hasStrictDistortedPNegativeType_iff`)
  - Two-point boundary verification for Theorem 1.6 (`theorem_1_6_counterexample`)
- `Papers/arxiv_2309_16070/HammingCubeEmbedding.lean` — **Subsection 4.2**:
  - Hamming cube $H_n = \{0, 1\}^n$ (`HammingVertex`, `hammingDist`, `hammingDist_isSemimetric`)
  - Lemma 4.6 (`hammingWitnessMatrix`, `hammingWitnessMatrix_isCenteredPosSemidef`, `hammingWitnessMatrix_ne_zero`)
  - Theorem 4.7 (`hammingCubeEmbedding`, `dist_hammingCubeEmbedding_sq`, `hammingCube_hasPNegativeType_one`, `hammingCube_supremalSemimetricPNegativeType`, `hammingCube_euclideanDistortion_toReal_of_le_one`, `hammingCube_euclideanDistortion_toReal_of_one_le`, `hammingCubeEmbedding_semimetricDistortion`, `hammingCube_optimal_embedding`)
  - Corollary 4.8 (`hammingCube_hasDistortedPNegativeType_iff`)
  - Corollary 4.9 (`hammingCube_hasStrictDistortedPNegativeType_iff`)

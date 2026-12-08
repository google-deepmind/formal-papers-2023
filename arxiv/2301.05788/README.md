# Exposedness of Elementary Positive Maps Between Matrix Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Seung-Hyeok Kye, *Exposedness of elementary positive maps between
matrix algebras* (`arXiv:2301.05788v1`).

## Formalization Notes

See `## Formalization Notes` (none).

Paper: Seung-Hyeok Kye, *Exposedness of elementary positive maps between matrix algebras*, `arXiv:2301.05788v1`.

## Source & Attribution

- **Title**: *Exposedness of elementary positive maps between matrix algebras*
- **Author(s)**: Seung-Hyeok Kye
- **Copyright**: Copyright © 2023 Seung-Hyeok Kye (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05788 (`arXiv:2301.05788v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, lemmas, corollaries, and theorems from `main.tex` (`arXiv:2301.05788v1`), including both alternative proofs of Marciniak's theorem (via Choi matrices in Section 3 and via Woronowicz's method in Section 4) and the direct Woronowicz analyses of the block embedding $S$ and compression $T$, are formalized completely inside `namespace Papers.arxiv_2301_05788` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- `Papers/arxiv_2301_05788/` — Top-level umbrella re-exporting all seven modules.
- `Papers/arxiv-2301.05788/Defs.lean` — Matrix bilinear pairings (`matrixPairing`, `tensorMapPairing`, `mapPairing`), Choi matrix correspondence (using `Matrix.choiMatrix`), elementary maps `adMap` ($\mathrm{Ad}_s$), `transposeMap` ($\mathbf{t}$), `adjointMap` ($\phi^*$), cones `positiveMapCone` ($\mathbb{P}_1$) and `superpositiveMapCone` ($\mathbb{SP}_1$), `IsBlockPositive`, `IsSeparableMatrix`, `dualFace` ($\phi'$), `bidualFace` ($\phi''$), `IsExposedPositiveMap`, block maps `embedMap` ($S$) and `compressMap` ($T$), and Woronowicz's `woronowiczHat` ($\hat\phi$) and `woronowiczSubspace` ($N_\phi$).
- `Papers/arxiv-2301.05788/BlockPos.lean` — Jamiołkowski block-positivity equivalence (`isPositiveMap_iff_choiMatrix_isBlockPositive`), Hermiticity preservation, rank-one characterization of superpositive maps (`mem_superpositiveMapCone_iff_sum_rank_one`), and the first half of cone duality (`mem_positiveMapCone_iff_forall_superpositive_nonneg`).
- `Papers/arxiv-2301.05788/Duality.lean` — Closedness of separable matrices and $\mathbb{SP}_1$ via Carathéodory compactness (`isClosed_superpositiveMapCone`), bipolar cone duality (`mem_superpositiveMapCone_iff_forall_positive_nonneg`), exposed-ray characterization via bi-dual faces (`isExposedPositiveMap_iff_bidualFace_eq_ray`), and bi-dual criteria eqs. (5)–(6) (`mem_bidualFace_iff_rankOne_adMap`, `mem_bidualFace_iff_posSemidef_vec`).
- `Papers/arxiv-2301.05788/Reduction.lean` — Congruence, adjoint, and transpose invariances (`isExposedPositiveMap_adMap_comp_iff`, `isExposedPositiveMap_adjointMap_iff`, `isExposedPositiveMap_comp_transposeMap_iff`), **Proposition 2.1** (`prop_dual_exposed`), rank normal form $s = u \sigma_r v^*$ (`exists_rank_normal_form`), and reduction from $\mathrm{id}_r$ to $\mathrm{Ad}_s$ and $\mathrm{Ad}_s \circ \mathbf{t}$ (`isExposedPositiveMap_adMap_of_id_exposed`, `isExposedPositiveMap_adMap_comp_transpose_of_id_exposed`).
- `Papers/arxiv-2301.05788/ChoiProof.lean` — Section 3 Choi-matrix proof: **Lemma 3.1** (`lemma_2x2_block_pos`), **Corollary 3.2** (`cor_lem_exp_1`), **Proposition 3.3** (`prop_lem_exp_2`), coordinate embeddings `lambdaMap` ($\lambda_{i,j}$), exposedness of $\mathrm{id}_r$ (`isExposedPositiveMap_id_via_choi`), and **Theorem 3.4** (`theorem_ad_exposed`, `theorem_ad_comp_transpose_exposed`).
- `Papers/arxiv-2301.05788/Woronowicz.lean` — Section 4 Woronowicz framework: equivalence $\psi \in \phi'' \iff N_\phi \le N_\psi$ (`mem_bidualFace_iff_woronowiczSubspace_le`), **Theorem 4.1** (`theorem_woronowicz`), linear independence of monomials in $\alpha_k, \bar\alpha_k$ (`complex_monomial_linearIndependent`), subspaces $V_i$ and $V_i^\perp$, $\ker \widehat{\mathrm{id}_r} = N_{\mathrm{id}_r}$ (`ker_woronowiczHat_id_eq_subspace`), exposedness of $\mathrm{id}_r$ (`isExposedPositiveMap_id_via_woronowicz`), and alternative Section 4 proofs of **Theorem 3.4** (`theorem_ad_exposed_via_woronowicz`, `theorem_ad_comp_transpose_exposed_via_woronowicz`).
- `Papers/arxiv-2301.05788/WoronowiczST.lean` — Direct Section 4 Woronowicz proofs for $S$ and $T$ without Proposition 2.1: failure of Theorem 4.1 hypotheses (`not_isUnitalMap_embedMap`, `not_isIrreducibleMap_embedMap`, `woronowiczSubspace_compressMap_lt_ker`), $\ker \hat S = N_S$ (`ker_woronowiczHat_embedMap_eq_subspace`), direct exposedness of $S$ (`isExposedPositiveMap_embedMap_via_woronowicz`), dimension formulas $\dim N_T = m^2 r - m$ (`2 ≤ r ≤ m`) and $\dim \ker \hat T = m^2 r - r$, membership of $|\zeta_k\rangle$ in $\ker \hat T \cap N_T^\perp$ and $\ker \hat\psi$, and direct exposedness of $T$ (`isExposedPositiveMap_compressMap_via_woronowicz`).

## Main Statement Index

| Paper Item | Source Reference | Lean Declaration (`Papers.arxiv_2301_05788.*`) |
| --- | --- | --- |
| Proposition 2.1 | `main.tex:295` (`prop-dual-exposed`) | `prop_dual_exposed` |
| Lemma 3.1 | `main.tex:417` (`2x2_block_pos`) | `lemma_2x2_block_pos` |
| Corollary 3.2 | `main.tex:442` (`lem-exp_1`) | `cor_lem_exp_1` |
| Proposition 3.3 | `main.tex:452` (`lem-exp_2`) | `prop_lem_exp_2` |
| Theorem 3.4 | `main.tex:558` (`ad-exposed`) | `theorem_ad_exposed`, `theorem_ad_comp_transpose_exposed` (and `theorem_ad_exposed_via_woronowicz`, `theorem_ad_comp_transpose_exposed_via_woronowicz`) |
| Theorem 4.1 | `main.tex:618` (`woro-th`) | `theorem_woronowicz` |

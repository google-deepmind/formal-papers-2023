# Northcott Numbers for Generalized Weighted Weil Heights (`arxiv-2308.03981`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Masao Okazaki and Kaoru Sano,
*Northcott numbers for generalized weighted Weil heights* (`arXiv:2308.03981v2`,
DOI: `10.4064/aa230919-9-7`, Acta Arithmetica).

## Formalization Notes

Paper: Masao Okazaki and Kaoru Sano, *Northcott numbers for generalized weighted Weil heights*,
`arXiv:2308.03981v2` (DOI: `10.4064/aa230919-9-7`, Acta Arithmetica).
Compiled source: `main.tex`.

1. **Section 4.1, Lemma 4.1(2) (`main.tex`, lines 770–785)**
   - **Original statement**: For any prime number $d$ and the affine group
     $G = \mathbb{Z}/d\mathbb{Z} \rtimes (\mathbb{Z}/d\mathbb{Z})^\times$, part (2) asserts that
     $G$ has $d$ subgroups of order $d - 1$.
   - **Mathematical issue**: When $d = 2$, we have $|G| = 2$ and $d - 1 = 1$, so $G$ has only $1$
     subgroup of order $d - 1 = 1$ (the trivial subgroup), not $2$. In the proof, the cyclic
     generator $b_0$ of $(\mathbb{Z}/2\mathbb{Z})^\times$ equals $1$, so $b_0 - 1 = 0$ and the
     subgroups $H_a = \langle (a, b_0) \rangle$ collapse to the single trivial subgroup.
   - **Counterexample in Lean**: `Papers.arxiv_2308_03981.card_subgroups_order_sub_one_two_eq_one`
     and `Papers.arxiv_2308_03981.card_subgroups_order_sub_one_two_ne_two` in
     `Papers/arxiv_2308_03981/GroupAndField.lean`.
   - **Formalization**: The count of $d$ subgroups of order $d - 1$ holds for every odd prime $d \neq 2$
     (`Papers.arxiv_2308_03981.card_subgroups_order_sub_one_eq_prime`). The characterization of
     subgroups of order $d - 1$ as point stabilizers (`subgroup_card_eq_sub_one_iff`) and all
     downstream field-theoretic results in Section 4.2 (Proposition 4.2, Lemma 4.3, Lemma 4.4)
     remain valid for every prime $d$, including $d = 2$.

2. **Section 5, displayed definition of $h_2$ (`main.tex`, lines 1378–1381)**
   - **Original statement**: For $\bm{a} = (a_0, \ldots, a_n) \in K^{n+1} \setminus \{\bm{0}\}$,
     the displayed formula writes the $\max_i |a_i|_v$ norm over archimedean places and the
     Euclidean $\ell^2$-norm $\sqrt{\sum_{i=0}^n |a_i|_v^2}$ over non-archimedean places.
   - **Mathematical issue**: The archimedean and non-archimedean summations are swapped relative to
     Talamanca's Euclidean height. At $\bm{a} = (1, 1) \in \mathbb{Q}^2$, every finite prime $p$
     has $|1|_p = 1$, so the non-archimedean summand equals $\log\sqrt{2} > 0$ at infinitely many
     places and the sum diverges.
   - **Counterexample in Lean**: `Papers.arxiv_2308_03981.not_summable_swapped_h2_one_one` in
     `Papers/arxiv_2308_03981/MatrixHeight.lean`.
   - **Formalization**: Using the standard Euclidean (Arakelov) height $h_2$ with the $\ell^2$-norm at
     archimedean places and the $\max$-norm at non-archimedean places (as in Talamanca 2000),
     formalized as `Papers.arxiv_2308_03981.euclideanLogHeight` in
     `Papers/arxiv_2308_03981/Defs.lean`, all results in Sections 1, 5, and 6 hold as stated.

## Source & Attribution

- **Title**: *Northcott numbers for generalized weighted Weil heights*
- **Author(s)**: Masao Okazaki, Kaoru Sano
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2308.03981v2 (`arXiv:2308.03981v2`); DOI: https://doi.org/10.4064/aa230919-9-7; Acta Arithmetica
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, lemma, proposition, theorem, corollary, example, and key remark in
  `main.tex` is formalized in Lean 4 inside
  `namespace Papers.arxiv_2308_03981` and exported via `Papers/arxiv_2308_03981/`.
- Every theorem is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
  with zero `sorry`s and zero external axiomatized theorems.
- Two minor formalization notes (the `d = 2` boundary case in Lemma 4.1(2) and the swapped
  archimedean/non-archimedean summations in the displayed formula for `h_2` in Section 5)
  are documented with formal counterexamples and repairs in `## Formalization Notes`.

## Module Map

### Paper Modules (`Papers/arxiv_2308_03981/`)

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2308_03981/` | Public umbrella exporting all paper modules |
| `Papers/arxiv_2308_03981/Defs.lean` | Core definitions (`deg`, weights, `h^w`, `h_γ`, `h_2`, `h_op`, `h_s`, `ConjMat`, `ProjMat`, `ℚ^tr`) and Section 2 Weil-height preliminaries |
| `Papers/arxiv_2308_03981/Weights.lean` | Section 3 weight boundary proposition (Proposition 3.1), existence theorem (Theorem 3.4), and infinite-extension corollary (Corollary 3.5) |
| `Papers/arxiv_2308_03981/GroupAndField.lean` | Sections 4.1–4.2 affine group subgroup structure (Lemma 4.1, with `d = 2` counterexample and odd-prime repair), `Gal(M̃/K) ≃ G`, and radical field-theory results (Proposition 4.2, Lemma 4.3, Lemma 4.4) |
| `Papers/arxiv_2308_03981/KummerTower.lean` | Kummer radical tower `K_i = ℚ(α_1, …, α_i)`, degrees, real embeddings, and prime discriminant divisibility |
| `Papers/arxiv_2308_03981/KummerCyclotomic.lean` | Cyclotomic degree `[K_{i-1}(ζ_{d_i}) : K_{i-1}] = d_i - 1`, relative discriminant bounds, prime-sequence construction (Remark 4.6), and shell Silverman bounds |
| `Papers/arxiv_2308_03981/MainConstruction.lean` | Section 4.3 explicit/existential Northcott realization theorems (Theorem 4.5, Theorem 1.4, Remark 1.6), simultaneous bounded-degree theorem (Theorem 4.10), Theorem 1.2 (Remark 1.3), and Examples 4.11–4.12 |
| `Papers/arxiv_2308_03981/MatrixHeight.lean` | Operator and spectral heights, diagonal operator height lemma (Lemma 6.3), Talamanca's spectral height theorem (Theorem 1.7), and swapped-`h_2` divergence counterexample |
| `Papers/arxiv_2308_03981/TotallyRealSpectral.lean` | Schinzel's lower bound on `ℚ^tr` (Remark 1.9), Okazaki's totally real matrix family, and Proposition 1.8 |
| `Papers/arxiv_2308_03981/SpectralDeg.lean` | Section 5 matrix/eigenvalue degree comparison (Lemma 5.1), similarity-class finiteness, and spectral Northcott lower bound |
| `Papers/arxiv_2308_03981/SpectralNorthcott.lean` | Section 5 companion-matrix upper bound and full weighted spectral height comparison (Proposition 5.2) |
| `Papers/arxiv_2308_03981/OperatorNorthcott.lean` | Appendix (Section 6) weighted operator height Northcott bounds (Proposition 6.1, Lemma 6.4, Lemma 6.5) |

### Reusable Library Prerequisites (`PaperLib/`)

| Module | Contents |
| --- | --- |
| `PaperLib/NumberTheory/Height/NorthcottNumber.lean` | Northcott numbers, Northcott/Bogomolov properties, ascending-chain `liminf` formula, and bounded-degree Northcott finiteness |
| `PaperLib/NumberTheory/Height/RelativeSilverman.lean` | Relative discriminant tower formula and Silverman's relative height lower bound |

## Statement Correspondence

| Paper Item | Lean Declaration (`Papers.arxiv_2308_03981.*`) |
| --- | --- |
| Theorem 1.2 (and Remark 1.3, `γ = 0`) | `exists_field_northcottNumber_gammaWeightedHeight_eq`, `exists_field_northcottNumber_absLogHeight₁_eq` |
| Theorem 1.4 | `exists_field_northcottNumber_boundedDegree_eq` |
| Remark 1.6 (removing condition (2)) | `exists_field_northcottNumber_eq_of_no_cond2_one`, `exists_field_northcottNumber_eq_of_no_cond2_tendsto_pos` |
| Theorem 1.7 | `spectralHeight_eq_projLogHeight_eigenvalues` |
| Proposition 1.8 and Remark 1.9 | `northcottNumber_totallyReal_gt_spectral`, `northcottNumber_conjMatSet_totallyRealField`, `schinzel_lower_bound` |
| Lemma 2.1(1)–(3) | `absLogHeight₁_root_eq_div`, `absLogHeight₁_intCast_div_of_isCoprime`, `absLogHeight₁_mul_le_qbar` |
| Theorem 2.2 and Remark 2.3 | `hasNorthcottSetProperty_proj_qbar`, `hasNorthcottSetProperty_boundedDegreeSet_qbar`, `hasNorthcottSetProperty_weightedHeight_of_finiteDimensional` |
| Theorem 2.4 | `heightZeroSet_absLogHeight₁_eq_rootsOfUnityZeroSet`, `absLogHeight₁_eq_zero_iff_mem_rootsOfUnityZeroSet` |
| Proposition 3.1 and Remark 3.3 | `hasNorthcottSetProperty_weightedHeight_diff_rootsOfUnity_of_bogomolov`, `hasNorthcottSetProperty_weightedHeight_diff_rootsOfUnity_of_isWeight` |
| Theorem 3.4 | `exists_weight_northcottNumber_pos_lt_top_iff` |
| Corollary 3.5 | `exists_weight_northcottNumber_diff_rootsOfUnity_pos_lt_top` |
| Lemma 4.1(1)–(4) | `unique_subgroup_card_eq_prime`, `card_subgroups_order_sub_one_eq_prime` (plus `d = 2` counterexample `card_subgroups_order_sub_one_two_ne_two`), `affineTranslationSubgroup_le_of_dvd_card`, `exists_subgroup_card_sub_one_ge_of_not_dvd_card` |
| Proposition 4.2 | `exists_zeta_pow_mul_adjoin_le` |
| Lemma 4.3(1)–(4) | `unique_intermediateField_finrank_sub_one`, `intermediateField_finrank_eq_prime_iff`, `le_adjoin_zeta_of_not_dvd_finrank`, `exists_adjoin_zeta_pow_mul_le_of_dvd_finrank` |
| Lemma 4.4(1)–(2) | `dvd_finrank_adjoin_of_lt`, `dvd_finrank_inf_adjoin_of_lt` |
| Theorem 4.5 and Remark 4.6 | `northcottNumber_kummerLimit_boundedDegree_eq`, `exists_explicit_prime_sequences` |
| Lemma 4.7, Lemma 4.8, Lemma 4.9 | `relDiscr_tower`, `natAbs_discr_tower`, `silverman_height_lower_bound`, `northcottNumber_iUnion_weightedHeight` |
| Theorem 4.10 | `northcottNumber_kummerLimit_boundedDegree_eq_mul_limit`, `exists_field_northcottNumber_boundedDegree_eq_mul_limit` |
| Examples 4.11–4.12 | `example_gammaWeight`, `example_gammaDivLogWeight`, `example_gammaMulLogWeight`, `example_superExpDecayWeight` |
| Lemma 5.1 and Section 5 conjugacy-degree remark | `projDeg_eigenvalues_le_factorial_mul_conjDeg`, `conjRel_deg_example` |
| Proposition 5.2 and equation (1.2) | `northcottNumber_spectral_bounds`, `exists_field_northcottNumber_spectral_bounds` |
| Proposition 6.1 | `northcottNumber_operatorHeight_bounds` |
| Lemma 6.3 | `weightedOperatorHeight_diagonal` |
| Lemma 6.4 | `weightedEuclideanHeight_col_le_weightedOperatorHeight` |
| Lemma 6.5 | `northcottNumber_le_northcottNumber_projSpace_euclidean` |

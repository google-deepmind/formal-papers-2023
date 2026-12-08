# Geometry of Saccades and Saccadic Cycles (`arXiv:2306.15074v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of D. V. Alekseevsky and I. M. Shirokov, *Geometry of saccades and saccadic cycles* (`arXiv:2306.15074v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Geometry of saccades and saccadic cycles*
- **Author(s)**: D. V. Alekseevsky, I. M. Shirokov
- **Copyright**: Copyright © 2023 D. V. Alekseevsky, I. M. Shirokov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15074 (`arXiv:2306.15074v1`); arXiv q-bio.NC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Carriers

- **Verified Version**: `arXiv:2306.15074v1` (`samplepaper.tex`).
- **Canonical Carriers**: Unit quaternions `S³ ⊂ ℍ` (`Quaternion ℝ`), the Euclidean gaze space `E³ = Im ℍ` with 3-vector coordinates `Fin 3 → ℝ`, the two-fold covering `Ad : S³ → SO(3)` (`Matrix.specialOrthogonalGroup (Fin 3) ℝ` via `PaperLib.Geometry.Euclidean.Rodrigues`), and unoriented Euclidean angles (`InnerProductGeometry.angle`).

## Formalization Notes

- **Necessity in Theorems 1 and 2 (`samplepaper.tex:446-459, 508-516`, `arXiv:2306.15074v1`)**: Theorems 1 and 2 state that a system of `n ≥ 3` unit vectors `(Ω₁, ..., Ω_n)` in `E³` forms the axes of rotation of a saccadic `n`-cycle if and only if all consecutive triples `(Ω_k, Ω_{k+1}, i)` and `(Ω_k, Ω_{k+1}, Ω_{k+2})` are linearly independent (`CycleAxesCondition n Ω`). While sufficiency, existence, uniqueness, and the `span(Ω_n, Ω₁) = span(j, k)` specialization hold unconditionally from `CycleAxesCondition n Ω` (`Papers.arxiv_2306_15074.theorem_1_saccadicCycle_primaryFrame`, `theorem_1_gazeSaccadicCycle_primaryFrame`, `theorem_2_saccadicCycle_movingFrame`), the necessity direction requires consecutive rotation axes to be distinct (`∀ k, LinearIndependent ℝ ![Ω k, Ω (k + 1)]`). Without that assumption, three distinct points on a single geodesic in `S⁺_L` (`a₀ = 1`, `a₁ = 4/5 + (3/5) k`, `a₂ = 3/5 + (4/5) k`, and its conjugate `b_k = star a_k`) yield valid saccadic 3-cycles whose axes satisfy `[Ω₀] = [Ω₁] = [Ω₂] = ℝ k` while violating `CycleAxesCondition 3 Ω`, as proved under standard Lean axioms in `Papers.arxiv_2306_15074.theorem_1_necessity_counterexample` and `Papers.arxiv_2306_15074.theorem_2_necessity_counterexample`. Under distinct consecutive axes, the full biconditional is proved in `Papers.arxiv_2306_15074.theorem_1_iff_of_consecutive_axes_linIndep` and `Papers.arxiv_2306_15074.theorem_2_iff_of_consecutive_axes_linIndep`.
- **Parametrization shift in Proposition 2(ii) (`samplepaper.tex:341`, `arXiv:2306.15074v1`)**: Under the canonical parametrization `γ_{p,m}(t) = cos t · p + sin t · m` (`samplepaper.tex:339`), setting `m = 1` gives `γ_{p,1}(t) = cos t · p + sin t · 1 = exp((π/2 - t) p)`, which traces the 1-parameter subgroup `s ↦ exp(s p)` up to the parameter shift `s = π/2 - t` (`Papers.arxiv_2306_15074.listingGeodesic_top_one`).
- **Indexing and cross-reference notes**: In the proof of Theorem 2 (`samplepaper.tex:520-526`), `Π_k` corresponds to `span(Ω_{k-1}, Ω_k)` at vertex `a_k`; and Corollary 1 (`samplepaper.tex:532`) refers to "Theorem 4", meaning Theorem 2 (`Papers.arxiv_2306_15074.corollary_1_movingAxis_coordinates`).

## Module Overview

- [`Papers/arxiv_2306_15074/`](Papers/arxiv_2306_15074/): Root umbrella module exporting all declarations in `namespace Papers.arxiv_2306_15074`.
- [`Basic.lean`](Papers/arxiv_2306_15074/Basic.lean): Quaternion basis `(1, i, j, k)`, unit quaternion group `S³`, gaze sphere `S²_E`, punctured gaze sphere `S̃²_E = S²_E \ {-i}`, two-fold covering `Ad : S³ → SO(3)`, Hopf bundle `χ : S³ → S²_E` (Definition 1), Listing's sphere `S²_L`, Listing's hemisphere `S⁺_L`, Listing's circle `S¹_L`, Listing's section `σ : S̃²_E → S⁺_L`, and admissible moving frames `f^a` (Definition 2).
- [`HopfListing.lean`](Papers/arxiv_2306_15074/HopfListing.lean): Orbit image `χ(S³) = S²_E`, homeomorphism and `C^∞` diffeomorphism `χ : S⁺_L ≃ S̃²_E` with `χ(S¹_L) = {-i}` (Proposition 1), canonical geodesics `γ_{p,m}(t) = cos t · p + sin t · m = e^{t v} p` on Listing's sphere, the 1-parameter subgroup case `m = 1`, and gaze circles `S¹_{a,b} = S²_E ∩ Π(A, B, -i)` (Proposition 2).
- [`Saccades.lean`](Papers/arxiv_2306_15074/Saccades.lean): `A`-Listing's normal `N_A = (i + A)/|i + A|` and Listing plane `L_A = N_A⊥` (Definition 3), the three characterizations of a saccade `Sac(A, B)` (geodesic in `S⁺_L`, gaze curve in `S̃²_E`, and one-parameter rotation curve `R^{t φ}_Ω` in `SO(3)` transporting `f(A)` to `f(B)`), the Law of Half Angle `φ = 2 ∠(N_A, N_B)`, and the span/dual-basis reconstruction of `L_{A₁}` and `N_{A₁}` from consecutive saccade axes (Proposition 3).
- [`SaccadicCycles.lean`](Papers/arxiv_2306_15074/SaccadicCycles.lean): Saccadic `n`-cycles in Listing's hemisphere, the gaze sphere, and `SO(3)`; explicit gaze-direction formula, existence, uniqueness, and axis characterization in the primary frame `f¹` (Theorem 1 and `theorem_1_necessity_counterexample`); primary-to-moving coordinate transition for `N_A` (Lemma 1); moving axis vectors `Ω^a = Ad_a Ω` (Definition 4); unique moving-frame Listing plane alignment (Proposition 4); and existence, uniqueness, necessity counterexample, and coordinate sign-flip law for saccadic `n`-cycles in the moving frame `f^{a_m}` (Theorem 2 and Corollary 1).

## Theorem Inventory

| Source (`samplepaper.tex`, `arXiv:2306.15074v1`) | Lean Declaration (`Papers.arxiv_2306_15074`) | Summary |
| :--- | :--- | :--- |
| Section 2, Definition 1 | `hopfMap`, `hopfMap_equivariant`, `hopfMap_unitQuatSphere_image` | `S³`-equivariant Hopf bundle `χ(a) = Ad_a i = a i a⁻¹` with orbit `χ(S³) = S²_E`. |
| Section 2, Proposition 1 | `hopfMap_listingCircle_image`, `listingEquiv`, `listingHomeomorph`, `contDiff_hopfMap`, `contDiffOn_listingSection`, `contDiffOn_listingSection_puncturedEyeSphere` | `χ` maps `S¹_L` onto `{-i}` and restricts to a homeomorphism and `C^∞` diffeomorphism `S⁺_L ≃ S̃²_E`. |
| Section 2, Definition 2 | `listingSection`, `standardFrame`, `admissibleFrame` | Listing's section `σ = χ⁻¹ : S̃²_E → S⁺_L` and admissible frames `f^a = Ad_a (i, j, k)`. |
| Section 2, Proposition 2 | `listingGeodesic`, `listingGeodesic_eq_exp_mul`, `listingGeodesic_top_one`, `quatAdSO3_exp_listingCircle`, `hopfMap_listingGeodesic_mem_gazePlane`, `existsUnique_listingGeodesic`, `exists_listingGeodesic_range_eq_gazeCircle` | Canonical geodesics `γ_{p,m}(t) = e^{t v} p` on `S²_L`, uniqueness on `S⁺_L` (`a ≠ b`), 1-parameter subgroup `γ_{p,1}(t) = e^{t p}`, and gaze circles `S²_E ∩ Π(A, B, -i)`. |
| Section 4, Definition 3 | `listingNormal`, `listingPlane`, `listingNormal_hopfMap` | `A`-Listing's normal `N_A = (i + A)/|i + A|` (with `N_{χ(a)} = a i` for `a ∈ S⁺_L`) and plane `L_A = N_A⊥`. |
| Section 4, Proposition 3(i)–(iii) | `proposition_3_i_axis_mem_listingPlane`, `mem_listingPlane_inter_iff_mem_span_saccadeAxis`, `exp_saccadeHalfAngle_mul_eq`, `exp_saccadeHalfAngle_eyePositionFrame`, `proposition_3_ii_law_of_half_angle`, `proposition_3_iii_listingPlane_eq_span`, `proposition_3_iii_listingNormal_eq_dual`, `linearIndependent_quatI_of_mem_listingPlane` | Saccade rotation axis `[Ω] = L_A ∩ L_B`, Law of Half Angle `φ = 2 ∠(N_A, N_B)` transporting `f(A)` to `f(B)`, and `L_{A₁} = span(Ω₁, Ω₂)`, `N_{A₁} = i*/|i*|`. |
| Section 5.1, Theorem 1 | `gazeDirection_explicit_formula`, `theorem_1_saccadicCycle_primaryFrame`, `theorem_1_gazeSaccadicCycle_primaryFrame`, `theorem_1_iff_of_consecutive_axes_linIndep`, `theorem_1_necessity_counterexample` | Explicit gaze formula, existence/uniqueness of a saccadic `n`-cycle with primary-frame axes `[Ω₁], ..., [Ω_n]`, `span(Ω_n, Ω₁) = span(j, k) → A₁ = i`, equivalence under distinct consecutive axes, and counterexample when consecutive axes coincide. |
| Section 5.2, Lemma 1 | `lemma_1_listingNormal_primary_vs_moving` | Primary vs. moving frame coordinates `N_A = N₁ i + N₂ j + N₃ k = N₁ i^a - N₂ j^a - N₃ k^a`. |
| Section 5.3, Definition 4 | `movingVector`, `movingVector_coords_admissibleFrame`, `listingPlane_quatI_eq_span` | Moving vector `Ω^a = Ad_a Ω` whose coordinates in `f^a` agree with those of `Ω` in `f¹`. |
| Section 5.3, Proposition 4 | `proposition_4_unique_movingFrame_listingPlane`, `linearIndependent_triple_quatI_iff` | Unique `a ∈ S⁺_L` with `span(Ω₁^a, Ω₂^a) = L_{χ(a)}` when `i ∉ span(Ω₁, Ω₂)`. |
| Section 5.3, Theorem 2 | `theorem_2_saccadicCycle_movingFrame`, `theorem_2_iff_of_consecutive_axes_linIndep`, `theorem_2_necessity_counterexample` | Existence/uniqueness of a saccadic `n`-cycle with moving-frame axes `[Ω₁^{a₁}], ..., [Ω_n^{a_n}]`, `span(Ω_n, Ω₁) = span(j, k) → a₁ = 1`, equivalence under distinct consecutive axes, and counterexample when consecutive axes coincide. |
| Section 5.3, Corollary 1 | `corollary_1_movingAxis_coordinates` | Sign-flip relation `(Ω₁, Ω₂, Ω₃)` vs. `(-Ω₁, Ω₂, Ω₃)` between moving-frame and primary-frame coordinates of `Ω_m^{a_m}`. |

# Classification of Frobenius Algebra Structures on Two-Dimensional Vector Spaces over Any Base Field (`arXiv:2308.05246v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of D. Asrorov, U. Bekbaev, and I. Rakhimov, *Classification of Frobenius algebra structures on two-dimensional vector space over any base field* (`arXiv:2308.05246v2`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Source & Attribution

- **Title**: *Classification of Frobenius algebra structures on two-dimensional vector space over any base field*
- **Author(s)**: D. Asrorov, U. Bekbaev, I. Rakhimov
- **Copyright**: Copyright © 2023 D. Asrorov, U. Bekbaev, I. Rakhimov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05246 (`arXiv:2308.05246v2`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, lemma, and theorem of `main.tex` is formalized inside `namespace Papers.arxiv_2308_05246` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`LinearMap.BilinForm`, `NonUnitalAlgEquiv`, `AlgEquiv`, `LinearMap.IsFrobeniusFunctional`, `TwoDimAlgebra.StructMatrix`, `Ring.leftAnnihilator`, `Ring.rightAnnihilator`, `GL (Fin 2) F`, `Subgroup`, `Quotient`, `AdjoinRoot`).
- Several compiled statements in Theorem 6, Theorem 7, the `G_{6,0}` congruence list, Lemmas 3.1–3.3, and Theorem 8 (Section 4) exhibit mathematical discrepancies over characteristic `2`, characteristic `3`, or `ℚ`; see `## Formalization Notes` below for the complete list of compiling counterexamples and sharp repaired theorems.

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2308_05246/` | Umbrella export for all 14 leaf modules. |
| `Papers/arxiv_2308_05246/Defs.lean` | `IsFrobeniusPair`, `FrobeniusPairEquiv` (`σ ≃ₚ[F] τ`), `mat2`, `bilinOfMatrix`, `form2Cond`, `congMat`, `BilinOrbitEquiv`, `gl2Neg`, `gl2_eq_mk_entries`, `AlgPairCong`, `AlgPairOrbit`, `IsAssocStruct`, `IsUnitalAlg`, `autSubgroup`, `AlgAut`. |
| `Papers/arxiv_2308_05246/CanonicalModels.lean` | Canonical structure-constants matrices (`algA3_100`–`algA13_3`), characteristic helpers, subgroup predicates `G₁`–`G₈`, `isInAutA4_2`, `isInAutA11_2`, orbit-representative types, and `GF4`. |
| `Papers/arxiv_2308_05246/FrobeniusTFAE.lean` | Equivalence of the four characterizations of finite-dimensional unital Frobenius algebras (`frobenius_tfae`), `IsFrobeniusPair` invariance under `≃ₚ[F]`, and the non-unital annihilator remark (`algA3_100_nonunital_fails_annihilator_duality`). |
| `Papers/arxiv_2308_05246/MatrixForms.lean` | General `n`-dimensional Kronecker criterion (`isFrobeniusPair_iff_kronecker`), 2D polynomial expansion and `form2Cond` equivalence, `GL (Fin 2) F` covariance (`pairEquiv_structMatrix_iff`, `exists_pairEquiv_structMatrix`), and non-vacuity / non-associative witnesses. |
| `Papers/arxiv_2308_05246/AssocProperties.lean` | Associativity and unitality criteria, canonical model properties, parameter equivalences (`algEquiv_algA3_half_a4_half_iff`, `algEquiv_algA4_2_iff`, `algEquiv_algA11_2_iff`), and pairwise disjointness across all characteristics. |
| `Papers/arxiv_2308_05246/AssocClassification.lean` | Complete classification of nontrivial 2D associative algebras (`exists_algEquiv_charNe2`, `exists_algEquiv_char2`, `exists_algEquiv_char3`), `StructMatrix` orbit versions, and unique-class quotient theorems (`existsUnique_algClass_*`). |
| `Papers/arxiv_2308_05246/AssocAut.lean` | Exact automorphism subgroups for every canonical 2D associative algebra across all characteristics, plus 9 compiling counterexamples to source Theorem 6 and Theorem 7 claims. |
| `Papers/arxiv_2308_05246/BilinearOrbits.lean` | Congruence orbit existence and exact orbit equivalences for `G₁`–`G₈`, `G_{6,0}`, and `Aut(A_{4,2})`, plus `g6_zero_erratum_zmod2`. |
| `Papers/arxiv_2308_05246/PairOrbits.lean` | Fixed-algebra pair-congruence orbit classifications for every canonical associative algebra and 8 compiling counterexamples for Lemmas 3.1–3.3. |
| `Papers/arxiv_2308_05246/PairClassification.lean` | Arbitrary-algebra pair-classification theorems for Lemmas 3.1–3.3 (`pair_classification_*`), cross-parameter `FrobeniusPairEquiv` criteria, cross-parameter `L1`/`L2` witnesses (`l1_item15_cross_param_rat`, `l2_cross_param_gf4`), zero-multiplication boundary characterization, and 2D unital Frobenius existence. |
| `Papers/arxiv_2308_05246/FrobeniusSolve.lean` | Exact `form2Cond` characterizations, singularity proofs for non-Frobenius algebras, positive `IsFrobeniusPair` constructions, normal-form reductions, within-family `AlgPairCong` criteria, and cross-family disjointness. |
| `Papers/arxiv_2308_05246/FrobeniusClassification.lean` | Main Section 4 (Theorem 8) classification theorems (`frobenius_classification_charNe2`, `frobenius_classification_char2`, `frobenius_classification_char3`, `frobenius_classification_any_field`), `FrobeniusPairEquiv` criteria and disjointness, zero-multiplication boundary remark, and 7 compiling Section 4 counterexamples. |
| `Papers/arxiv_2308_05246/UnitalFrobenius.lean` | Unital algebra bridges (`FrobeniusPairEquiv.equivAlgEquiv`, Frobenius functional correspondence), bidirectional (`↔`) and unital classifications (`unital_frobenius_classification_any_field`), full-list Section 4 counterexamples (`frob_char2_a12_2_missed_all_zmod2`, `frob_char3_a3_3_2a42_missed_all_zmod3`), and concrete non-vacuity witnesses over `ℚ`. |
| `Papers/arxiv_2308_05246/FrobeniusQuotients.lean` | Canonical isomorphism-class quotients and unique-class (`∃!`) classification theorems for nontrivial 2D associative Frobenius pairs (`existsUnique_frobClass_*`) and 2D unital Frobenius algebras (`existsUnique_unitalFrobClass_*`). |

## Source-to-Lean Correspondence

| Paper Item | Source Location | Lean Declaration(s) | Status |
|---|---|---|---|
| Theorem 1 (TFAE of Frobenius algebras) | `main.tex:140-152` | `frobenius_tfae`, `exists_isFrobeniusPair_iff_frobenius`, `ex_tfae_matrix_fin2_rat` | Exact (unital finite-dim algebras; non-unital remark proved in `algA3_100_nonunital_fails_annihilator_duality`) |
| Definition 1 (Frobenius pair isomorphism) | `main.tex:153-155` | `IsFrobeniusPair`, `FrobeniusPairEquiv` (`σ ≃ₚ[F] τ`), `FrobeniusPairEquiv.equivAlgEquiv` | Exact |
| Lemma 2.1 & Eqs. (2.2)–(2.3) | `main.tex:167-169`, `439-466` | `isFrobeniusPair_iff_kronecker`, `kronecker_iff_form2`, `isFrobeniusPair_structMatrix_iff` | Exact |
| Theorem 2, Theorem 3, Theorem 4 | `main.tex:253-355` | `exists_algEquiv_charNe2`, `exists_algEquiv_char2`, `exists_algEquiv_char3`, `existsUnique_algClass_*`, `pairwise_disjoint_*` | Exact |
| Theorem 5 | `main.tex:357-375` | `mem_autSubgroup_algA3_100_iff`, `mem_autSubgroup_algA3_101_iff`, `mem_autSubgroup_algA3_half00_iff`, `mem_autSubgroup_algA3_half_0_half_iff`, `mem_autSubgroup_algA3_half_a4_half_iff`, `mem_autSubgroup_algA13_iff` | Exact |
| Theorem 6 | `main.tex:377-386` | `mem_autSubgroup_algA4_2_iff`, `mem_autSubgroup_algA6_2_iff`, `mem_autSubgroup_algA11_2_iff`, plus `erratum_aut_*` | Repaired (see `## Formalization Notes`) |
| Theorem 7 | `main.tex:390-397` | `mem_autSubgroup_algA3_3_200_iff`, `mem_autSubgroup_algA3_3_2_0_2_iff`, `mem_autSubgroup_algA3_3_2a42_iff`, `mem_autSubgroup_algA13_iff`, plus `erratum_aut_*` | Repaired (see `## Formalization Notes`) |
| `G₁`–`G₈` congruence orbits | `main.tex:468-679` | `exists_bilinOrbitEquiv_g1`–`exists_bilinOrbitEquiv_g8`, `bilinOrbitEquiv_g1_iff`–`bilinOrbitEquiv_g8_iff`, `exists_bilinOrbitEquiv_g6_zero`, `g6_zero_erratum_zmod2` | Repaired at `β₁ = 0` (see `## Formalization Notes`) |
| Lemma 3.1, Lemma 3.2, Lemma 3.3 | `main.tex:682-922` | `pair_classification_*`, `exists_algPairOrbit_*`, `algPairOrbit_*_iff`, `pairEquiv_*_general_iff`, plus `l1_*`, `l2_*`, `l3_*` counterexamples | Repaired (see `## Formalization Notes`) |
| Theorem 8 (2D Frobenius classification) | `main.tex:928-1249` | `frobenius_classification_*`, `isFrobeniusPair_2d_*_iff`, `unital_frobenius_classification_*`, `existsUnique_frobClass_*`, `existsUnique_unitalFrobClass_*`, `pairEquiv_*_iff`, `pairwise_disjoint_pairEquiv_*`, plus `frob_*` counterexamples | Repaired across `Char = 2`, `Char = 3`, and cross-parameter `α₄` (see `## Formalization Notes`) |

## Formalization Notes

All items below document compiled statements in `main.tex` (`arXiv:2308.05246v2`) that require refinement under the paper's standing hypotheses. Each divergence is accompanied by a compiling counterexample on canonical carriers and a proved sharp repair inside `namespace Papers.arxiv_2308_05246`.

### 1. Section 2, Theorem 6 (`main.tex:377-386`, `arXiv:2308.05246v2`)

1. **`Aut(A_{4,2}(1, 0, 0))` and `Aut(A_{4,2}(1, β₁, 0))` (`main.tex:380-381`)**:
   - The source lists `Aut(A_{4,2}(1, 0, 0)) = { [[p, 0], [s, 1]] : p ≠ 0, s ∈ F }` and, for `β₁ ≠ 0`, `Aut(A_{4,2}(1, β₁, 0)) = { [[1, 0], [s, 1]] : s ∈ F }`.
   - In fact, for every `β₁ ∈ F` (both `β₁ = 0` and `β₁ ≠ 0`), `g ∈ Aut(A_{4,2}(1, β₁, 0))` iff `g 0 0 = 1`, `g 0 1 = 0`, `g 1 1 = 1`, and `(g 1 0)^2 = g 1 0` (so `g 1 0 ∈ {0, 1}`, a group of order `2`).
   - Counterexamples over `GF(4)`: `Papers.arxiv_2308_05246.erratum_aut_algA4_2_zero_gf4`, `Papers.arxiv_2308_05246.erratum_aut_algA4_2_zero_gf4_shear`, and `Papers.arxiv_2308_05246.erratum_aut_algA4_2_nonzero_gf4`.
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA4_2_iff`.

2. **`Aut(A_{6,2}(1, 0))` (`main.tex:382`)**:
   - The source lists `Aut(A_{6,2}(1, 0)) = { I }`.
   - In fact, `Aut(A_{6,2}(1, 0)) = G₂ = { [[1, 0], [s, t]] : t ≠ 0 }`.
   - Counterexample over `ZMod 2`: `Papers.arxiv_2308_05246.erratum_aut_algA6_2_zmod2` (`[[1, 0], [1, 1]] ∈ Aut(A_{6,2}(1, 0))`).
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA6_2_iff`.

3. **`Aut(A_{11,2}(β₁))` (`main.tex:383`)**:
   - The source lists `Aut(A_{11,2}(β₁)) = G_{6, β₁} = { [[p, 0], [β₁(p - 1), 1]] : p ≠ 0 }`.
   - In fact, `g ∈ Aut(A_{11,2}(β₁))` iff `g 0 1 = 0`, `g 1 1 = 1`, and `(g 1 0)^2 = β₁ * (g 0 0 - 1)^2` (when `β₁ = γ^2`, this equals `G_{6, γ}` with square root `γ` rather than `β₁`; when `β₁` is non-square in `F`, the group is trivial `{ I }`).
   - Counterexample over `GF(4)`: `Papers.arxiv_2308_05246.erratum_aut_algA11_2_gf4` (`[[t, 0], [t(t - 1), 1]] ∈ G_{6, t} \ Aut(A_{11,2}(t))` while `[[t, 0], [t, 1]] ∈ Aut(A_{11,2}(t)) \ G_{6, t}`).
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA11_2_iff`.

### 2. Section 2, Theorem 7 (`main.tex:390-397`, `arXiv:2308.05246v2`)

1. **`Aut(A_{3,3}(2, 0, 0))` (`main.tex:393`)**:
   - The source lists `Aut(A_{3,3}(2, 0, 0)) = G₇ = { [[1, 0], [1 + 2t, t]] : t ≠ 0 }`.
   - Since `2 = 2⁻¹` in characteristic `3`, `A_{3,3}(2, 0, 0) = A_3(1/2, 0, 0)` and its automorphism group is `G₂ = { [[1, 0], [s, t]] : t ≠ 0 }`.
   - Counterexample over `ZMod 3`: `Papers.arxiv_2308_05246.erratum_aut_algA3_3_200_zmod3` (`[[1, 0], [1, 1]] ∈ Aut(A_{3,3}(2, 0, 0)) \ G₇`).
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA3_3_200_iff`.

2. **`Aut(A_{3,3}(2, 0, 2))` (`main.tex:394`)**:
   - The source lists `Aut(A_{3,3}(2, 0, 2)) = { I }`.
   - In fact, `Aut(A_{3,3}(2, 0, 2)) = G₁ = { [[1, 0], [0, t]] : t ≠ 0 }`.
   - Counterexample over `ZMod 3`: `Papers.arxiv_2308_05246.erratum_aut_algA3_3_2_0_2_zmod3` (`[[1, 0], [0, 2]] ∈ Aut(A_{3,3}(2, 0, 2))`).
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA3_3_2_0_2_iff`.

3. **`Aut(A_{3,3}(2, α₄, 2))` for `α₄ ≠ 0` (`main.tex:395`)**:
   - The source lists `Aut(A_{3,3}(2, α₄, 2)) = G₃ = { [[1, 0], [s, 1]] : s ∈ F }`.
   - In fact, `Aut(A_{3,3}(2, α₄, 2)) = G₈ = { [[1, 0], [0, ±1]] }`.
   - Counterexample over `ZMod 3`: `Papers.arxiv_2308_05246.erratum_aut_algA3_3_2a42_zmod3` (`[[1, 0], [1, 1]] ∈ G₃ \ Aut` while `[[1, 0], [0, 2]] ∈ Aut \ G₃`).
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA3_3_2a42_iff`.

4. **`Aut(A_{13,3})` (`main.tex:396`)**:
   - The source lists `Aut(A_{13,3}) = G₅ = { [[p, 0], [s, 2p^2]] : p ≠ 0 }`, which omits `I` since `2 ≠ 1` in characteristic `3`.
   - In fact, `Aut(A_{13,3}) = G₄ = { [[p, 0], [s, p^2]] : p ≠ 0 }`.
   - Counterexample over `ZMod 3`: `Papers.arxiv_2308_05246.erratum_aut_algA13_3_zmod3`.
   - Sharp repair: `Papers.arxiv_2308_05246.mem_autSubgroup_algA13_iff`.

### 3. Section 3 (`main.tex:616-637`, `arXiv:2308.05246v2`) — `G_{6,0}` congruence orbits when `β₁ = 0`

- The `G_{6, β₁}` canonical-form list (`main.tex:622-637`) implicitly assumes `β₁ ≠ 0`. When `β₁ = 0`, `G_{6,0} = { [[p, 0], [0, 1]] : p ≠ 0 }`, so the first two families overlap at `[[a, 0], [0, d]]` and invertible matrices with `b ≠ 0, d ≠ 0` (such as `[[0, 1], [1, 1]]`) are omitted from all four families.
- Counterexample over `ZMod 2`: `Papers.arxiv_2308_05246.g6_zero_erratum_zmod2`.
- Sharp repair: `Papers.arxiv_2308_05246.exists_bilinOrbitEquiv_g6_zero` and `Papers.arxiv_2308_05246.bilinOrbitEquiv_g6_zero_iff` for `β₁ = 0`, alongside `Papers.arxiv_2308_05246.exists_bilinOrbitEquiv_g6` and `Papers.arxiv_2308_05246.bilinOrbitEquiv_g6_iff` for `β₁ ≠ 0`.

### 4. Section 3, Lemmas 3.1, 3.2, and 3.3 (`main.tex:682-922`, `arXiv:2308.05246v2`)

1. **Lemma 3.1 item 17 (`main.tex:744-748`) and Lemma 3.2 item 2 (`main.tex:766-770`)**:
   - Both omit the condition `b + c ≠ 0` (present in the `G₄` derivation at `main.tex:582` and in Lemma 3.3 item 2 at `main.tex:859`), causing the off-diagonal family `[[0, b], [c, 0]]` (`bc ≠ 0`) to overlap the skew family `[[a, b], [-b, 0]]` (`b^2 ≠ 0`) whenever `a = 0, c = -b`.
   - Counterexamples: `Papers.arxiv_2308_05246.l1_item17_overlap_rat` (over `ℚ`) and `Papers.arxiv_2308_05246.l2_a12_overlap_zmod2` (over `ZMod 2`).
   - Sharp repair: `Papers.arxiv_2308_05246.exists_algPairOrbit_algA13` and `Papers.arxiv_2308_05246.algPairOrbit_algA13_iff` (requiring `b + c ≠ 0` on `G4Form.type2`).

2. **Cross-parameter pair equivalences in Lemmas 3.1–3.3 (`main.tex:734-738`, `776-815`, `909-917`)**:
   - For families carrying a continuous algebra parameter (`A_3(1/2, α₄, 1/2)` and `A_{3,3}(2, α₄, 2)` with `α₄ ↦ r^2 α₄`, `A_{4,2}(1, β₁, 0)` with `β₁ ↦ β₁ + r + r^2`, and `A_{11,2}(β₁)` with `β₁ ↦ q^2 β₁ + r^2`), pair isomorphism `≃ₚ[F]` acts across parameters rather than fixing `α₄` or `β₁`.
   - Counterexamples: `Papers.arxiv_2308_05246.l1_item15_cross_param_rat` (over `ℚ`) and `Papers.arxiv_2308_05246.l2_cross_param_gf4` (over `GF(4)`).
   - Sharp criteria: `Papers.arxiv_2308_05246.pairEquiv_algA3_half_a4_half_general_iff`, `Papers.arxiv_2308_05246.pairEquiv_algA3_3_2a42_general_iff`, `Papers.arxiv_2308_05246.pairEquiv_algA4_2_general_iff`, and `Papers.arxiv_2308_05246.pairEquiv_algA11_2_general_iff`.

3. **Lemma 3.2 (`main.tex:759-845`)**:
   - Propagating the Theorem 6 discrepancies produces: (a) duplicate orbits on `A_{6,2}(1, 0)` (item 8, `main.tex:790-792`), where `Aut = G₂` rather than `{ I }`; (b) missed orbits and invalid equivalences on `A_{4,2}(1, 0, 0)` and `A_{4,2}(1, β₁, 0)` (items 9–15, `main.tex:793-815`; note also the print typo `ca` for `c` in item 14 at `main.tex:811`), where `Aut` has order `2`; (c) missed orbits and invalid equivalences on `A_{11,2}(β₁)` (items 4–7, `main.tex:776-789`), where `Aut` depends on `√β₁` (`G_{6, γ}` when `β₁ = γ^2`, trivial when `β₁` is non-square).
   - Counterexamples: `Papers.arxiv_2308_05246.l2_a6_overlap_zmod2`, `Papers.arxiv_2308_05246.l2_a4_missed_gf4`, and `Papers.arxiv_2308_05246.l2_a11_erratum_gf4`.
   - Sharp repairs: `Papers.arxiv_2308_05246.pair_classification_char2` together with `exists_algPairOrbit_algA6_2`, `algPairOrbit_algA6_2_iff`, `exists_algPairOrbit_algA4_2`, `algPairOrbit_algA4_2_iff`, `exists_algPairOrbit_algA11_2_zero`, `algPairOrbit_algA11_2_zero_iff`, `exists_algPairOrbit_algA11_2_sq`, `algPairOrbit_algA11_2_sq_iff`, and `algPairOrbit_algA11_2_nonsquare_iff`.

4. **Lemma 3.3 (`main.tex:848-922`)**:
   - Propagating the Theorem 7 discrepancies produces: (a) duplicate orbits on `A_{3,3}(2, 0, 0)` (items 11–14, `main.tex:890-905`, using `G₇` instead of `G₂`); (b) duplicate orbits on `A_{3,3}(2, 0, 2)` (item 15, `main.tex:906-908`, using `{ I }` instead of `G₁`); (c) both missed orbits (all matrices with `b ≠ 0, d ≠ 0`) and duplicate orbits (`±b`) on `A_{3,3}(2, α₄, 2)` for `α₄ ≠ 0` (items 16–18, `main.tex:909-918`, using `G₃` instead of `G₈`).
   - Counterexamples: `Papers.arxiv_2308_05246.l3_a3_200_overlap_zmod3`, `Papers.arxiv_2308_05246.l3_a3_202_overlap_zmod3`, and `Papers.arxiv_2308_05246.l3_a3_2a42_erratum_zmod3`.
   - Sharp repairs: `Papers.arxiv_2308_05246.pair_classification_char3` together with `exists_algPairOrbit_algA3_3_200`, `algPairOrbit_algA3_3_200_iff`, `exists_algPairOrbit_algA3_3_2_0_2`, `algPairOrbit_algA3_3_2_0_2_iff`, `exists_algPairOrbit_algA3_3_2a42_ne_zero`, and `algPairOrbit_algA3_3_2a42_ne_zero_iff`.

### 5. Section 4, Theorem 8 (Main Theorem, `main.tex:928-1249`, `arXiv:2308.05246v2`)

1. **`Char(F) ≠ 2, 3`, `A_3(1/2, α₄, 1/2)` (`main.tex:941-945`)**:
   - For fixed `α₄ ≠ 0`, the source relation `b ↦ -b` is exact (`Papers.arxiv_2308_05246.algPairOrbit_algA3_half_a4_half_frob_iff`), whereas across raw `α₄ ∈ F×` the full pair-isomorphism relation is `(α₄, a, b) ~ (r^2 α₄, a, r b)` for `r ≠ 0`.
   - Witness over `ℚ`: `Papers.arxiv_2308_05246.frob_charNe2_cross_param_rat`.
   - Sharp statement: `Papers.arxiv_2308_05246.pairEquiv_algA3_half_a4_half_iff` and `Papers.arxiv_2308_05246.existsUnique_frobClass_charNe2`.

2. **`Char(F) = 2`, `A_{4,2}(1, β₁, 0)` (items 2–4, `main.tex:959-967`)**:
   - Item 2 fixes `b = 1` on `A_{4,2}(1, 0, 0)` while item 4 varies `β₁ ≠ 0, b ≠ 0` with no equivalence relation. Over `GF(4)`: item 2 `(A_{4,2}(1, 0, 0), [[1, 1], [1, 0]])` is pair-isomorphic to item 4 `(A_{4,2}(1, 1, 0), [[1, 1], [1, 0]])`; distinct item-4 pairs `(A_{4,2}(1, t, 0), [[1, 1], [1, 0]])` and `(A_{4,2}(1, t + 1, 0), [[1, 1], [1, 0]])` are pair-isomorphic; and `(A_{4,2}(1, 0, 0), [[t, t], [t, 0]])` does not lie in the fixed-`A_{4,2}(1, 0, 0)` orbit of `[[1, 1], [1, 0]]`.
   - Counterexample over `GF(4)`: `Papers.arxiv_2308_05246.frob_char2_a42_erratum_gf4`.
   - Sharp repair: diagonal `(A_{4,2}(1, β₁, 0), [[β₁ d, 0], [0, d]])` (`β₁ d ≠ 0`, unique `(β₁, d)`) and antidiagonal `(A_{4,2}(1, β₁, 0), [[b, b], [b, 0]])` (`b ≠ 0`, modulo `β'₁ = β₁ + r + r^2`) via `Papers.arxiv_2308_05246.frobenius_classification_char2`, `Papers.arxiv_2308_05246.pairEquiv_algA4_2_diag_iff`, `Papers.arxiv_2308_05246.pairEquiv_algA4_2_antidiag_iff`, and `Papers.arxiv_2308_05246.existsUnique_frobClass_char2`.

3. **`Char(F) = 2`, `A_{11,2}(β₁)` (items 5–7, `main.tex:968-978`)**:
   - In item 6 (`main.tex:971-975`), the claimed isomorphic RHS `[[β₁ d p^2 - β₁^2 d (p - 1)^2, -β₁ d], [-β₁ d, d]]` fails `form2Cond` (for `β₁ = t, d = 1, p = t` over `GF(4)`, its `(0, 0)` entry is `0 ≠ t = β₁ d`), and the LHS is actually pair-isomorphic to item-5 diagonal pair `(A_{11,2}(1), [[1, 0], [0, 1]])`.
   - In item 5, pairs with `β'₁ = q^2 β₁` (`q ≠ 0`) and `d' = d` are pair-isomorphic (e.g. `β₁ = 1` and `β'₁ = t^2` over `GF(4)`).
   - In item 7, pairs with `β'₁ = β₁ + r^2` are pair-isomorphic (e.g. `β₁ = 0` and `β'₁ = 1` over `ZMod 2`).
   - Counterexamples: `Papers.arxiv_2308_05246.frob_char2_a11_2_item6_erratum_gf4` (over `GF(4)`) and `Papers.arxiv_2308_05246.frob_char2_a11_2_item7_overlap_zmod2` (over `ZMod 2`).
   - Sharp repair: only two `A_{11,2}` families — diagonal `(A_{11,2}(β₁), [[β₁ d, 0], [0, d]])` (`β₁, d ≠ 0`, modulo `β'₁ = q^2 β₁`) and antidiagonal `(A_{11,2}(β₁), [[0, 1], [1, 0]])` (modulo `β'₁ = β₁ + r^2`) via `Papers.arxiv_2308_05246.frobenius_classification_char2`, `Papers.arxiv_2308_05246.pairEquiv_algA11_2_diag_iff`, and `Papers.arxiv_2308_05246.pairEquiv_algA11_2_antidiag_iff`.

4. **`Char(F) = 2`, `A_{12,2}` (item 8, `main.tex:979-983`)**:
   - In Section 4 (`main.tex:1092-1102`, proof of Theorem 8), the proof checks `(2.3)` only on Lemma 3.2 item 2 (`[[0, b], [c, 0]]`) while overlooking item 3 (`[[a, b], [-b, 0]]`, where `-b = b` in `Char(F) = 2`), omitting every Frobenius pair `(A_{12,2}, [[a, b], [b, 0]])` with `a ≠ 0` (the `(0, 0)` entry `a` transforms as `p^2 a` under `G₄` and cannot be eliminated).
   - Counterexamples over `ZMod 2`: `Papers.arxiv_2308_05246.frob_char2_a12_2_missed_zmod2` and `Papers.arxiv_2308_05246.frob_char2_a12_2_missed_all_zmod2` (`(A_{12,2}, [[1, 1], [1, 0]])` is a Frobenius pair non-isomorphic to any of the eight characteristic-2 pairs listed in Section 4).
   - Sharp repair: `(A_{12,2}, [[a, b], [b, 0]])` (`b ≠ 0`, arbitrary `a ∈ F`) modulo `(a', b') = (p^2 a, p^3 b)` (`p ≠ 0`) via `Papers.arxiv_2308_05246.frobenius_classification_char2` and `Papers.arxiv_2308_05246.pairEquiv_algA12_2_iff`.

5. **`Char(F) = 3`, `A_{3,3}(2, 0, 2)` and `A_{3,3}(2, α₄, 2)` (items 2–4, `main.tex:992-1000`)**:
   - In item 2 (`A_{3,3}(2, 0, 2)`), `b ≠ 0` is redundant and reduces to `b = 1` via `G₁` (`[[0, 1], [1, 0]] ≃ [[0, 2], [2, 0]]` over `ZMod 3`).
   - In items 3–4 (`A_{3,3}(2, α₄, 2)`, `α₄ ≠ 0`), restricting to `b = 0` or `a = 0` omits all Frobenius pairs with `a ≠ 0` and `b ≠ 0` (such as `(A_{3,3}(2, 1, 2), [[1, 1], [1, 2]])` over `ZMod 3`, which is non-isomorphic to every characteristic-3 pair listed in Section 4), while item 4 omits the equivalence `b ~ -b` (`[[0, 1], [1, 0]] ≃ [[0, 2], [2, 0]]` over `ZMod 3`).
   - Counterexamples over `ZMod 3`: `Papers.arxiv_2308_05246.frob_char3_a3_3_202_overlap_zmod3`, `Papers.arxiv_2308_05246.frob_char3_a3_3_2a42_erratum_zmod3`, and `Papers.arxiv_2308_05246.frob_char3_a3_3_2a42_missed_all_zmod3`.
   - Sharp repair: the characteristic-3 classification matches `Char(F) ≠ 2`, with `(A_{3,3}(2, 0, 2), [[a, 1], [1, 0]])` and `(A_{3,3}(2, α₄, 2), [[a, b], [b, 2 α₄ a]])` (`α₄ ≠ 0`, `2 α₄ a^2 - b^2 ≠ 0`, modulo `α'₄ = r^2 α₄, b' = r b`) via `Papers.arxiv_2308_05246.frobenius_classification_char3`, `Papers.arxiv_2308_05246.pairEquiv_algA3_3_2a42_iff`, and `Papers.arxiv_2308_05246.existsUnique_frobClass_char3`.

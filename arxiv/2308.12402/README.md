# Formalization of `arXiv:2308.12402v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title**: *Skew-convex function rings and evaluation of skew rational functions*
**Author**: Masood Aryapoor
**Source**: `SkewConvexFunctionRings.tex`
**Umbrella module**: `Papers.arxiv_2308_12402` (`Papers/arxiv_2308_12402/`)

## Source & Attribution

- **Title**: *Skew-convex function rings and evaluation of skew rational functions*
- **Author(s)**: Masood Aryapoor
- **Copyright**: Copyright © 2023 Masood Aryapoor (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12402v1 (`arXiv:2308.12402v1`); DOI: https://doi.org/10.1080/00927872.2024.2324307; Comm. Algebra 52 (2024), no. 8, 3554--3565
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization Code License**: Apache-2.0
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

### Layer 3 (`PaperLib`)

- `PaperLib.Algebra.OreExtension.Conjugacy` (`PaperLib/Algebra/OreExtension/Conjugacy.lean`, paired with the Ore-conjugacy section in `PaperLib/Algebra/OreExtension`):
  reusable general theory of `(σ, δ)`-conjugacy (`skewConj`, `SkewConjAct`, `skewConjClass`, `IsSkewConj`), the Lam–Leroy product evaluation formula (`skewEval_mul`), centralizer division subrings (`centralizerSubfield`), Leroy's representation (`skewModEnd`, `existsUnique_skewModEnd`) with kernel dimension and Gordon–Motzkin root-class bounds, similarity invariance of units and right roots (`IsSimilar.isUnit_skewModEnd_iff`, `IsSimilar.exists_root_in_skewConjClass_iff`), algebraic conjugacy classes (`IsAlgebraicConjClass`), Wedderburn polynomials (`IsWedderburn`, `isWedderburn_X_sub_C_mul_X_sub_C_iff`), and semi-invariant skew polynomials (`IsSemiInvariant`).

### Layer 4 (`Papers/arxiv_2308_12402/`)

All paper-specific declarations live in `namespace Papers.arxiv_2308_12402.SkewConvex`:

1. `SkewConvexRing.lean` (Section 2.1):
   - Left and right skew products `leftSkewProd`, `rightSkewProd` on `X → K` for a division ring `K` acting via `MulAction Kˣ X` (Definition of left and right skew products, Equations (2.1)–(2.2)).
   - Unitality, right distributivity, and associativity (Lemma 2.1, `SkewFuncMonoid`).
   - Skew-convexity `IsSkewConvex`, orbit-constant functions (Proposition 2.1), full left-distributivity characterization (Lemma 2.2), and the ring `SkewConvexRing K X` (Theorem 2.1), dropping Section 2.1's standing nonemptiness hypothesis (`SkewConvexFunctionRings.tex` line 76: `Let $K$ be a skew field and $X$ be a (nonempty) set`) everywhere except `constRingHom_injective` and `instNontrivial` (sharpness proved in `constRingHom_injective_iff` and `not_injective_constRingHom_of_isEmpty`).
   - Trivial-action isomorphism `skewConvexRingEquivPiOfTrivial` and left-regular-action isomorphism `skewConvexRingUnitsEquivAddEnd : SkewConvexRing K Kˣ ≃+* AddMonoid.End K` (Example 2.3).
2. `SkewInvertible.lean` (Sections 2.2 & 2.3):
   - Equivariant pullback ring homomorphisms and equivalences `pullbackRingHom`, `pullbackRingEquiv` (Proposition 2.2).
   - Direct-product decomposition across orbits `orbitProdRingEquiv` (Proposition 2.3).
   - Transitive quotient actions `Kˣ ⧸ G` and endomorphism-ring isomorphisms `skewConvexRingQuotientEquivEnd : SkewConvexRing K (Kˣ ⧸ G) ≃+* RightGLinearEndSubring K G`, `skewConvexRingOrbitEquivEnd`, and `skewConvexRingEquivEndOfIsPretransitive` (Proposition 2.4).
   - Skew-invertibility `IsSkewInvertible`, skew inverse `skewInv`, closure of `SkewConvexRing` under inversion (Lemma 2.3), left-invertibility and bijection criteria (Lemma 2.4), and the skew-convex right-inverse characterization (Proposition 2.5).
3. `SkewRatFunc.lean` (Example 2.2, Remark 2.1, and Section 3.1):
   - Universal ring homomorphism `toSkewMapRing : OreExtension σ δ →+* SkewMapRing σ δ` (`existsUnique_ringHom_toSkewMapRing`) and orbit restriction `polyToOrbitRingHom`.
   - Orbit endomorphism isomorphism `skewConvexRingOrbitEquivSkewModEnd` intertwining `polyToOrbitRingHom a` with `skewModEnd a`.
   - Skew rational function division ring `SkewRatFunc σ δ = OreLocalization (OreExtension σ δ)⁰ (OreExtension σ δ)`, unique minimal monic left-quotient representations `IsMinimalRep` (`existsUnique_isMinimalRep`, `minDenom`, `minNum`), definedness `IsDefinedAt`, evaluation `skewRatEval`, domain `skewRatDom`, `(σ, δ)`-conjugacy invariance, and operator-bijectivity formulas via `skewModEnd`.
   - Semi-invariant denominator theorem (Proposition 3.1), involutive `(X ^ 2 + C b)⁻¹` example, and empty-domain phenomenon when all irreducibles have degree `1` and there is a single conjugacy class.
4. `DivisionAlgebras.lean` (Division-algebra infrastructure for Sections 3.2–3.4):
   - Central finiteness and algebraic `(id, 0)`-conjugacy classes (`finiteDimensional_centralizerSubfield_id_zero_of_center`, `isAlgebraicConjClass_id_zero_of_finiteDimensional_center`).
   - Complex conjugation `ℂ[T; conj, 0]`: circle conjugacy classes, linear metro solution, classification of monic irreducibles (`monic_isIrreducible_complexConj_iff`), and quadratic `skewModEnd` inverse.
   - Real quaternions `ℍ[T]` (`Quaternion ℝ`): central finiteness, trace-norm conjugacy criterion, singleton-or-`2`-sphere homeomorphism (`skewConjClassQuatHomeomorphSphere`, `skewConjClass_quat_singleton_or_sphere`), Cauchy–Fueter linear metro solution, and Niven's theorem (`natDegree_eq_one_of_isIrreducible_quat`, `exists_list_X_sub_C_of_monic_quat`).
5. `LinearEval.lean` (Sections 3.2 & 3.3):
   - Metro-equation criterion and unique solution for `invLinear σ δ b` (Proposition 3.2), Wedderburn and algebraic-class corollaries, and simultaneous `(σ, δ)`-conjugacy transport (Proposition 3.3).
   - Endomorphism-type `X⁻¹` (`δ = 0`) domain/evaluation and non-surjective sharpness witness `not_isDefinedAt_inv_X_zero_one_ratFuncSqTwist` on `FractionRing (Polynomial ℚ)`.
   - Domain and explicit evaluation of `(X - C b)⁻¹` over `ℂ[T; conj, 0]` (Example 3.3), commutative fields with nontrivial involutions, and `ℍ[T]` (Example 3.4).
   - Finite-codimension / algebraic conjugacy class root-avoidance criteria (Proposition 3.4, Remark 3.4), everywhere-defined higher-degree irreducible inverses, centrally finite division rings, factored minimal denominators over `ℍ[T]`, finite conjugacy-class complements of `skewRatDom f`, and everywhere-defined irreducible quadratic inverses in `ℂ[T; conj, 0]`.
6. `ProductFormula.lean` (Section 3.4):
   - `skewRatDefSet` (`Def(a)`), `skewRatOrbitEval` (`ev_a`), left Ore subsets `IsLeftOreSubset` closed under arbitrary unions, `HasDefinedFactors`, unique maximal left Ore subset `maxOreSet σ δ a` (`S(a)`), and regular left Ore submonoid `maxOreSubmonoid σ δ a` proved in full generality via `ore_unique_factorization`.
   - Ore localization subring `skewRatDefOre σ δ a` (`Def_o(a)`), isomorphism `oreLocalizationMaxOreEquiv : OreLocalization (maxOreSubmonoid σ δ a) (OreExtension σ δ) ≃+* skewRatDefOre σ δ a`, inclusion `skewRatDefOre_le_skewRatDefSet`, unital ring homomorphism `skewRatDefOreEvalRingHom`, and the rational product evaluation formula `skewRatEval_mul_of_mem_skewRatDefOre`.
   - Linear membership `X_sub_C_mem_maxOreSet_iff`, algebraic conjugacy class characterization `mem_maxOreSet_iff_of_isAlgebraicConjClass` and `skewRatDefOre_eq_skewRatDefSet_of_isAlgebraicConjClass`, and quaternionic `Def(q₀)` characterization `mem_skewRatDefSet_quat_iff`.

## Intended-Domain Non-Vacuity Witnesses

- **Non-commutative quaternionic product formula (`quat_product_formula_nontrivial_witness`)**: in `ℍ(T)` at `a = i`, `f = (T - 2i)⁻¹`, `g = (T - 2j)⁻¹`, proves jointly that `f, g ∈ skewRatDefOre quatIdAlgHom 0 a`, `skewRatEval g a ≠ 0`, and `skewRatEval (f * g) a ≠ skewRatEval f a * skewRatEval g a` (`-1/3 + (2/9)k ≠ -1/3 + (2/3)k`), demonstrating that the skew-conjugation twist is strictly nontrivial on genuine non-commutative skew rational functions.
- **Non-surjective endomorphism sharpness (`not_isDefinedAt_inv_X_zero_one_ratFuncSqTwist`)**: in `ℚ(t)[T; t ↦ t², 0]`, proves `1 ≠ 0` and `1 ∈ Set.range ratFuncSqTwist`, yet `X⁻¹` is not defined at `1` because `t ∈ skewConjClass ratFuncSqTwist 0 1` lies outside `Set.range ratFuncSqTwist`.
- **Non-abelian twisted polynomial ring (`semiInvariant_witnesses_ratFuncSqTwist`, `skewConjClassQuatHomeomorphSphere`, `skewRatEval_inv_complexConj_quad`)**: explicit evaluations and topological sphere homeomorphisms on `ℍ[T]` and `ℂ[T; conj, 0]`.

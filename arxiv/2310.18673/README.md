# Internalizations of Decorated Bicategories via $\pi_2$-Indexings

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Juan Orendain and Ruben Maldonado, *Internalizations of decorated bicategories via $\pi_2$-indexings* (`arXiv:2310.18673`, published in *Applied Categorical Structures*, DOI `10.1007/s10485-024-09774-z`).

## Source & Attribution

- **Title**: *Internalizations of decorated bicategories via $\pi_2$-indexings*
- **Author(s)**: Juan Orendain, Ruben Maldonado
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2310.18673 (`arXiv:2310.18673v2`); DOI: https://doi.org/10.1007/s10485-024-09774-z; Applied Categorical Structures (Rank #202)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All Lean modules in `Papers.arxiv_2310_18673` compile with zero `sorry`s strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, no megatheorems, and no open-conjecture hypotheses.

Every compiled mathematical definition, construction, lemma, and theorem of the source paper (`main.tex`) is formalized, including the main internalization theorem, the canonical decomposition criterion, and all examples of Sections 3.1 and 5. In four auxiliary examples and notational observations (`\label{ex:tensorcats}`, and `\label{obs:bracket}`), the compiled text contains over-general claims or omitted action subscripts that are refuted by explicit counterexamples in Lean and replaced with their sharp mathematical formulations; a fifth formalization note clarifies the bottom-cap legs and pullback-choice strictness dependence in `\label{ex:spansdoublecats}`. None of these discrepancies affect `\label{lem:canonicalform}`, or `\label{ex:notcrossedprod}`. Section 6 consists solely of open future-work discussions (coherence for weak bicategories/pseudofunctors, functoriality/comparison, and frameability) with no theorem claims.

## Refuted Source Claims and Sharp Repairs

Full mathematical explanations, source locations, and counterexamples are documented in [Formalization Notes](#formalization-notes):

1. **Monoidal/tensor category $\pi_2$-indexings (`\label{ex:tensorcats}`, `main.tex:1001-1004`)**:
   - *Discrepancy*: Identifies $\pi_2$-indexings on $(\Omega G, \Omega\mathcal{C})$ with group characters $G \to \mathbb{K}^\times$ rather than homomorphisms $G \to \mathrm{Aut}_{\mathbf{commMon}}(\mathrm{End}(\mathbf{1})) \cong \mathrm{MulAut}(\mathbb{K})$.
   - *Refutation & repair*: `Papers.arxiv_2310_18673.not_equiv_char_zmod3` (for $G = \mathbb{Z}/2\mathbb{Z}$, $\mathbb{K} = \mathbb{Z}/3\mathbb{Z}$) and `Papers.arxiv_2310_18673.rat_mul_two_not_monoidHom`; sharp equivalences `Papers.arxiv_2310_18673.tensorCatPiTwoIndexingEquiv` and `Papers.arxiv_2310_18673.tensorCatPiTwoOpindexingEquiv`.
2. **Bordisms $\pi_2$ (`\label{ex:bordismsindexings}`, `main.tex:1029-1031`)**:
   - *Discrepancy*: Claims $\pi_2(n\mathbf{Cob}, X)$ is trivial for every closed oriented $n$-manifold $X$.
   - *Refutation & 0-dim case*: `Papers.arxiv_2310_18673.cylinderDehnTwist_refutation` (wrapping `Papers.arxiv_2310_18673.Manifold.cylinderDehnTwist`, `cylinderDehnTwist_ne_id`, `not_homotopicRelBoundary_cylinderDehnTwist`) refutes $n = 1$, $X = S^1$ via a smooth boundary-collar-fixing Dehn twist on $S^1 \times [0,1]$; the $n = 0$ case holds via `Papers.arxiv_2310_18673.interval_homotopicRel_id_of_eq_boundary`.
3. **Squares in $\Omega G \rtimes_\Phi \Omega C$ and scalar action label (`\label{ex:tensorcatsdoublecats}`, `main.tex:3136-3315`)**:
   - *Discrepancy*: Claims all squares in $\Omega G \rtimes_\Phi \Omega C$ have rank-1 bra-ket form $|\varphi_\downarrow\rangle g \langle\varphi_\uparrow|$ factoring through $\mathbb{K}$, and prints the vertical-composition scalar without the $\Phi(h)$ subscript.
   - *Refutation & repair*: `Papers.arxiv_2310_18673.not_exists_ketBra_vId_matCat_two` disproves universal bra-ket factorization for the rank-2 identity matrix in `MatCat ℚ`; `Papers.arxiv_2310_18673.tensorCatKetBra_vComp` and `Papers.arxiv_2310_18673.matCatKetBra_vComp` give the exact $\Phi(h)$ / $\chi_0(h)$ action formulas.
4. **Un-indexed vertical bra-ket composition (`\label{obs:bracket}`, `main.tex:3316-3363`)**:
   - *Discrepancy*: Symbolic vertical composition at line 3362 omits the action of $\Phi$ (or $\Psi$) on the inner pairing $\varphi_\downarrow \gg \psi_\uparrow$.
   - *Refutation & repair*: `Papers.arxiv_2310_18673.obs_bracket_unindexed_counterexample` refutes both naive un-indexed placements for $G = \mathbb{Z}/2\mathbb{Z}$, $A = \mathbb{Z}$; exact indexed formulas are proved in `Papers.arxiv_2310_18673.CrossedProduct.ketBra_vComp` and `Papers.arxiv_2310_18673.OpCrossedProduct.opKetBra_vComp`.

## Module Map

All declarations live inside `namespace Papers.arxiv_2310_18673` under [`Papers/arxiv_2310_18673/`](Papers/arxiv_2310_18673/).

### Preliminaries and Canonical Decompositions (Sections 2 and 3.2)
- [`GlobularFiltration.lean`](Papers/arxiv_2310_18673/GlobularFiltration.lean): Vertically trivial double category $\mathbb{H}B$ (`VertTrivial`), decorated internalizations (`IsInternalization`), total squares (`TotalSq`), globularly generated piece $\gamma D$ (`GlobGenPiece`, `inGlobGen_minimal`), vertical filtration (`InV`, `InH`, `verticalLength`), and canonical decomposition criterion `\label{lem:canonicalform}` (`HasCanonicalDecomp`, `HasCanonicalDecomp.hComp`, `verticalLength_eq_one_of_forall_canonicalDecomp`, `verticalLength_vertTrivial`).
- [`PiTwo.lean`](Papers/arxiv_2310_18673/PiTwo.lean): Second homotopy commutative monoids (`PiTwo`, `DoublePiTwo`, Eckmann–Hilton coincidence `DoublePiTwo.hMul_eq_mul`, `doublePiTwoEquivHorPiTwo`), `π₂`-indexings (`PiTwoIndexing`, `piTwoIndexingEquivFunctor`, `PiTwoIndexing.ofIsoFunctor`), and `π₂`-opindexings (`PiTwoOpindexing`).

### Examples and Counterexamples of `π₂`-Indexings (Section 3.1)
- [`BimoduleBicategory.lean`](Papers/arxiv_2310_18673/BimoduleBicategory.lean): Bicategory of unital rings and bimodules (`RingBimod`, `Bimod`, `instBicategoryRingBimod`), center identification `bimodEndIdEquivCenter`, and noncommutative `[Nontrivial]` witness `matTwoIntRingBimod`.
- [`CylinderDehnTwist.lean`](Papers/arxiv_2310_18673/CylinderDehnTwist.lean): Smooth cylinder manifold `Circle × Set.Icc (0 : ℝ) 1` and boundary-collar-fixing Dehn twist `Manifold.cylinderDehnTwist`, proving `Manifold.cylinderDehnTwist_ne_id` and `Manifold.not_homotopicRelBoundary_cylinderDehnTwist`.
- [`IndexingExamples.lean`](Papers/arxiv_2310_18673/IndexingExamples.lean):
  - Deloopings of abelian groups `\label{ex:abeliangroups}` (`TwoSingleObj`, `abelianGroupPiTwoIndexingEquiv`, `abelianGroupPiTwoOpindexingEquiv`).
  - Monoidal/tensor categories `\label{ex:tensorcats}` (`monoidalSingleObjPiTwoEquiv`, `tensorCatPiTwoIndexingEquiv`, `tensorCatPiTwoOpindexingEquiv`, `not_equiv_char_zmod3`, `rat_mul_two_not_monoidHom`).
  - Bimodules, center-preserving and surjective ring maps (`ringBimodPiTwoEquivCenter`, `RingCenter`, `RingSurj`, `ringCenterPiTwoIndexing`, `ringSurjPiTwoIndexing`).
  - Spans and cospans `\label{ex:spanscospansindexing}` (`subsingleton_piTwo_spanBicat`, `unique_piTwoIndexing_spanBicat`, `unique_piTwoOpindexing_spanBicat`, and cospan duals).
  - Bordisms refutation and 0-dim interval homotopy `\label{ex:bordismsindexings}` (`cylinderDehnTwist_refutation`, `interval_homotopicRel_id_of_eq_boundary`).
  - Nonexistence on distinct `π₂` fibers `\label{ex:noindexing}` (`WalkingIso`, `TwoObjDistinctPiTwo`, `isEmpty_piTwoIndexing_walkingIso`, `isEmpty_piTwoOpindexing_walkingIso`).

### Main Internalization Theorem (Section 4)
- [`PushoutGrothendieck.lean`](Papers/arxiv_2310_18673/PushoutGrothendieck.lean): Delooping functor `singleObjFunctor`, Grothendieck categories `PiTwoGrothendieck` and `PiTwoOpGrothendieck` with sliding laws (`piTwoGrothendieck_slide_down`, `piTwoOpGrothendieck_slide_up`), pushout categories `CrossedSquareCat` and `OpCrossedSquareCat`, and pushout universal properties.
- [`PushoutNormal.lean`](Papers/arxiv_2310_18673/PushoutNormal.lean): Generic normal-form quotient `CrossedNormalBase`, specializations `CrossedNormalCat` and `OpCrossedNormalCat`, explicit isomorphisms with the pushout categories, frame extractors, and canonical morphism decompositions.
- [`CrossedProductBase.lean`](Papers/arxiv_2310_18673/CrossedProductBase.lean): Carrier `CrossedProduct V B e Φ` ($B \rtimes_\Phi B^*$), square fiber `SqCell`, canonical normal-form horizontal composition, and horizontal square composition `hCompCell`.
- [`CrossedProduct.lean`](Papers/arxiv_2310_18673/CrossedProduct.lean): `StrictDoubleCategory` instance for `CrossedProduct`, strict 2-category isomorphism `HorBicat (CrossedProduct V B e Φ) ≅ B`, `CrossedProduct.isInternalization`, `CrossedProduct.isGlobularlyGenerated`, and `CrossedProduct.verticalLength_eq_one`.
- [`OpCrossedProductBase.lean`](Papers/arxiv_2310_18673/OpCrossedProductBase.lean): Dual carrier `OpCrossedProduct V B e Ψ` ($B \rtimes_\Psi B^*$), frame extractors, `SqCell`, and canonical decomposition extraction.
- [`OpCrossedHComp.lean`](Papers/arxiv_2310_18673/OpCrossedHComp.lean): Normal-form whiskering and horizontal square composition `OpCrossedProduct.hCompCell`.
- [`OpCrossedDoubleAssoc.lean`](Papers/arxiv_2310_18673/OpCrossedDoubleAssoc.lean): Horizontal unit and associativity laws for `OpCrossedProduct`.
- [`OpCrossedDouble.lean`](Papers/arxiv_2310_18673/OpCrossedDouble.lean): Middle-four interchange law and `StrictDoubleCategory` instance for `OpCrossedProduct`.
- [`OpCrossedProduct.lean`](Papers/arxiv_2310_18673/OpCrossedProduct.lean): Horizontal 2-category isomorphism, `OpCrossedProduct.isInternalization`, `OpCrossedProduct.isGlobularlyGenerated`, `OpCrossedProduct.verticalLength_eq_one`, and unified Theorem 1.1 `piTwo_internalization_summary`.

### Double-Category Examples and Counterexamples (Section 5)
- [`GroupsCrossedDouble.lean`](Papers/arxiv_2310_18673/GroupsCrossedDouble.lean): Category of morphisms `DoubleMorObj` ($D_1$) and forward group crossed product `\label{ex:groupsdoublecat}` (`crossedGroupSqEquiv`, `crossedGroupSq_hComp`, `crossedGroupSq_vComp`, `crossedGroupMorCatIsoSemidirect` with `SingleObj (A ⋊[φ] G)`).
- [`OpGroupsCrossedDouble.lean`](Papers/arxiv_2310_18673/OpGroupsCrossedDouble.lean): Contravariant group crossed product (`opCrossedGroupSqEquiv`, `opCrossedGroupMorCatIsoSemidirect`, `opCrossedGroupMorCatIsoSemidirectOp`) and dual non-crossed-product theorem `isEmpty_strictDoubleIso_opCrossedProduct`.
- [`MatCatStrictMonoidal.lean`](Papers/arxiv_2310_18673/MatCatStrictMonoidal.lean): Strict monoidal category `MatCat K` of matrices over a commutative ring via `Matrix.kroneckerReindex`, `MatCat.instStrictMonoidalSingleObj`, and `matCatEndUnitEquiv`.
- [`TensorBracketDouble.lean`](Papers/arxiv_2310_18673/TensorBracketDouble.lean): Bra-ket calculus `CrossedProduct.ketBra` and `OpCrossedProduct.opKetBra` (`ketBra_eq_vComp`, `ketBra_hComp`, `ketBra_vComp`, `opKetBra_vComp`), matrix specialization (`tensorCatKetBra_vComp`, `matCatKetBra_vComp`), and refutations `not_exists_ketBra_vId_matCat_two` and `obs_bracket_unindexed_counterexample`.
- [`SpanDoubleExamples.lean`](Papers/arxiv_2310_18673/SpanDoubleExamples.lean): Span crossed-product square classification `\label{ex:spansdoublecats}` (`spanCrossedProduct_sq_cases`, `spanCrossedProduct_isInternalization`, `spanCrossedProduct_verticalLength_eq_one`), top/bottom 2-cell caps (`spanBottomCap_l_eq_r_of_epi`, split-mono counterexample `splitMonoSpan_l_ne_r`), and pullback-choice strictness analysis (`ChosenSpanBicat`, `isEmpty_strict_chosenSpanBicat_constTrue`, `strict_chosenSpanBicat_xor`).
- [`FreeDoubleModel.lean`](Papers/arxiv_2310_18673/FreeDoubleModel.lean): Decorated 2-category `(ThinFin3, ThreeObjZMod2)` and explicit free globularly generated strict double category `FreeDouble` ($Q_{(B^*, B)}$) for `\label{ex:notcrossedprod}`.
- [`FreeDoubleCounterexample.lean`](Papers/arxiv_2310_18673/FreeDoubleCounterexample.lean): Bit-pair invariant `totalSqBitPair`, proofs of `FreeDouble.isGlobularlyGenerated` and `FreeDouble.verticalLength_eq_one`, 4-layer counterexample `counterexampleSq` (`not_vComp_lt_four`, `not_hasCanonicalDecomp`), and `isEmpty_strictDoubleIso_crossedProduct`.

## Formalization Notes

This document records mathematical discrepancies and diagrammatic precisions identified while formalizing Juan Orendain and Ruben Maldonado, *Internalizations of decorated bicategories via $\pi_2$-indexings* (`arXiv:2310.18673`, published in *Applied Categorical Structures*, DOI `10.1007/s10485-024-09774-z`), against the compiled LaTeX source `main.tex`. None of the items below affect Lemma `\label{lem:canonicalform}` (`main.tex:1250-1252`), Theorem `\label{thm:main}` (`main.tex:218-220`, Section 4), Example `\label{ex:groupsdoublecat}`, or Example `\label{ex:notcrossedprod}`.

### 1. Tensor-category $\pi_2$-indexings take values in `MulAut (End (1))`, not `Kˣ`

- **Compiled location**: Example `\label{ex:tensorcats}`, `main.tex:1001-1004` (`arXiv:2310.18673`).
- **Source statement**: For a tensor category $\mathcal{C}$ over a field $\mathbb{K}$ with $\mathrm{End}(\mathbf{1}) \cong \mathbb{K}$ and a group $G$, the text states that for $g \in G$ the image $\Phi(g)$ is an automorphism of $\mathbb{K}$ and concludes: "Thus, $\Phi$ is precisely the data of a morphism $G \to \mathbb{K}^\times$, i.e. $\Phi$ is a character of $G$ on $\mathbb{K}$" (and analogously $G^{\mathrm{op}} \to \mathbb{K}^\times$ for $\pi_2$-opindexings).
- **Discrepancy**: In Definition `\label{def:opindexing}`, $\Phi$ is a functor $\Omega G \to \mathbf{commMon}$ into the category of commutative monoids and multiplicative monoid homomorphisms. Consequently $\Phi(g)$ lies in $\mathrm{Aut}_{\mathbf{commMon}}(\mathrm{End}(\mathbf{1})) \cong \mathrm{MulAut}(\mathbb{K})$ rather than $\mathbb{K}^\times$. In general $\mathrm{MulAut}(\mathbb{K})$ is not isomorphic to $\mathbb{K}^\times$, and scalar multiplication by a non-identity unit $k \in \mathbb{K}^\times \setminus \{1\}$ is not a monoid homomorphism (it sends $1 \mapsto k \neq 1$).
- **Formalized counterexamples and sharp classification** (`Papers/arxiv_2310_18673/IndexingExamples.lean`):
  - `Papers.arxiv_2310_18673.not_equiv_char_zmod3` (combining `subsingleton_piTwoIndexing_zmod2_zmod3` and `one_ne_signChar`): for $G = \mathbb{Z}/2\mathbb{Z}$ and $\mathcal{C} = \mathbf{Mod}_{\mathbb{Z}/3\mathbb{Z}}$, every monoid automorphism of $\mathbb{Z}/3\mathbb{Z}$ is the identity so `PiTwoIndexing` is a subsingleton, whereas $G \to (\mathbb{Z}/3\mathbb{Z})^\times$ has at least two distinct homomorphisms (`1` and `signChar`), so no bijection can exist.
  - `Papers.arxiv_2310_18673.rat_mul_two_not_monoidHom`: multiplication by $2 \in \mathbb{Q}^\times$ is not a multiplicative monoid homomorphism $\mathbb{Q} \to^* \mathbb{Q}$.
  - `Papers.arxiv_2310_18673.tensorCatPiTwoIndexingEquiv` and `Papers.arxiv_2310_18673.tensorCatPiTwoOpindexingEquiv`: establish the exact equivalences with `G →* MulAut (End (𝟙_ C))` and `Gᵐᵒᵖ →* MulAut (End (𝟙_ C))`.

### 2. Triviality of $\pi_2(n\mathbf{Cob}, X)$ fails for $n = 1, X = S^1$

- **Compiled location**: Example `\label{ex:bordismsindexings}`, `main.tex:1029-1031` (`arXiv:2310.18673`).
- **Source statement**: Claims that if $X$ is a closed oriented $n$-manifold, "then the identity of the cylinder $X \times [0,1]$ is the only element in $\pi_2(n\mathbf{Cob}, X)$" (where 2-cells in $n\mathbf{Cob}$ are diffeomorphisms / isotopy classes fixing tubular neighborhoods of the boundary).
- **Discrepancy**: While the claim holds for $n = 0$ on $[0, 1]$ via straight-line convex interpolation (`Papers.arxiv_2310_18673.interval_homotopicRel_id_of_eq_boundary`), it fails already for $n = 1$ and $X = S^1$: the cylinder $S^1 \times [0,1]$ supports a full smooth Dehn twist $(z, t) \mapsto (\exp(2\pi i \, \rho(t)) z, t)$ that fixes collar neighborhoods of both boundary circles $S^1 \times \{0\}$ and $S^1 \times \{1\}$, yet has winding number $1 \neq 0$ and is neither the identity diffeomorphism nor continuously homotopic to the identity relative to the boundary $S^1 \times \{0, 1\}$.
- **Formalized counterexample** (`Papers/arxiv_2310_18673/CylinderDehnTwist.lean`, `Papers/arxiv_2310_18673/IndexingExamples.lean`):
  - `Papers.arxiv_2310_18673.Manifold.cylinderDehnTwist` with collar-fixation proofs `Manifold.cylinderDehnTwist_eq_left` ($t \le 1/4$), `Manifold.cylinderDehnTwist_eq_right` ($3/4 \le t$), `Manifold.cylinderDehnTwist_eq_on_boundary`, non-identity `Manifold.cylinderDehnTwist_ne_id`, and non-isotopy `Manifold.not_homotopicRelBoundary_cylinderDehnTwist` / `Manifold.not_homotopicRel_manifoldBoundary_cylinderDehnTwist`, bundled in `Papers.arxiv_2310_18673.cylinderDehnTwist_refutation`.

### 3. Bra-ket factorization and vertical-composition scalar label in $\Omega G \rtimes_\Phi \Omega C$

- **Compiled location**: Example `\label{ex:tensorcatsdoublecats}`, `main.tex:3136-3315` (`arXiv:2310.18673`).
- **Source statements**:
  1. Lines 3137–3186 state that squares in $\Omega G \rtimes_\Phi \Omega C$ are of bra-ket form $|\varphi_\downarrow\rangle U_g \langle\varphi_\uparrow|$ factoring through the monoidal unit $\mathbb{K}$ via a costate $\varphi_\uparrow : a \to \mathbb{K}$ and state $\varphi_\downarrow : \mathbb{K} \to b$.
  2. Lines 3308–3315 label the scalar multiplier in the vertical composite over $g$ and $h$ simply as $\Phi(\varphi_\downarrow \boxminus \psi_\uparrow)$ without subscripting by $h$, and rely on the character identification of Example `\label{ex:tensorcats}`.
- **Discrepancies**:
  1. Not every square in $\Omega G \rtimes_\Phi \Omega C$ factors through the monoidal unit $\mathbb{K}$: whenever an object $a$ in $\mathcal{C}$ of rank $> 1$ has vertical-identity morphisms (such as $\mathrm{id}_a$) of rank $> 1$, its vertical identity square `vIdCell` cannot be realized as any `ketBra φUp g φDown`.
  2. By the Grothendieck sliding law (Observation `\label{obs:slidingdowntheorem}`), sliding the inner pairing $\varphi_\downarrow \gg \psi_\uparrow \in \mathrm{End}(\mathbf{1})$ downward across the lower vertical arrow $h$ applies $\Phi(h)$ (for $\Phi$ corresponding to $\chi : G \to^* \mathrm{MulAut}(\mathrm{End}(\mathbf{1}))$).
- **Formalized counterexample and sharp laws** (`Papers/arxiv_2310_18673/TensorBracketDouble.lean`, `Papers/arxiv_2310_18673/MatCatStrictMonoidal.lean`):
  - `Papers.arxiv_2310_18673.not_exists_ketBra_vId_matCat_two` (with non-vacuity `matCat_piTwoIndexing_nonempty` and `matCat_piTwoIndexing_nontrivial`): over `MatCat ℚ`, the vertical identity square `vIdCell` on the rank-2 object `⟨2⟩` cannot match any `ketBra φUp g φDown` because a factorization $\varphi_\uparrow \cdot \varphi_\downarrow = I_2$ through dimension $1$ forces $0 = \det(\varphi_\uparrow \cdot \varphi_\downarrow) = \det I_2 = 1$.
  - `Papers.arxiv_2310_18673.tensorCatKetBra_vComp` and `Papers.arxiv_2310_18673.matCatKetBra_vComp`: prove the exact vertical composition formulas with scalar action `χ h (End.of (φDown ≫ ψUp))` and `χ₀ h ((φDown * ψUp) 0 0)`.

### 4. Omitted indexing action in symbolic bra-ket vertical composition

- **Compiled location**: Observation `\label{obs:bracket}`, `main.tex:3316-3363` (`arXiv:2310.18673`).
- **Source statement**: Line 3362 writes the vertical composite of $|\varphi_\downarrow\rangle f \langle\varphi_\uparrow|$ and $|\psi_\downarrow\rangle g \langle\psi_\uparrow|$ in $B \rtimes_\Phi B^*$ symbolically as $\langle\psi_\uparrow|\varphi_\downarrow\rangle|\psi_\downarrow\rangle gf \langle\varphi_\uparrow|$, omitting the action of $\Phi$ across $g$ (or $\Psi$ across $f$ in $B \rtimes_\Psi B^*$).
- **Discrepancy and sharp laws**: Sliding the scalar endomorphism $\varphi_\downarrow \gg \psi_\uparrow \in \pi_2(B, a')$ past the lower vertical arrow $g : a' \to a''$ transforms it by $\Phi(g)$ in `CrossedProduct` (`Papers.arxiv_2310_18673.CrossedProduct.ketBra_vComp`), and sliding it upward past $f : a \to a'$ in `OpCrossedProduct` transforms it by $\Psi^{\mathrm{op}}(f)$ (`Papers.arxiv_2310_18673.OpCrossedProduct.opKetBra_vComp`). Without this action, placing the un-transformed scalar $\varphi_\downarrow \gg \psi_\uparrow$ either at the top or at the bottom fails for nontrivial indexings.
- **Formalized counterexample** (`Papers/arxiv_2310_18673/TensorBracketDouble.lean`):
  - `Papers.arxiv_2310_18673.obs_bracket_unindexed_counterexample`: for $G = \mathbb{Z}/2\mathbb{Z}$ acting on $A = \mathbb{Z}$ by inversion (`zmod2SignAut`), the vertical composite of `ketBra 1 g θ` and `ketBra 1 g 1` (with $g = 1 \in \mathbb{Z}/2\mathbb{Z}$, $\theta = 1 \in \mathbb{Z}$) is unequal to both un-indexed placements `ketBra (1 * (θ * 1)) (g ≫ g) 1` and `ketBra 1 (g ≫ g) ((θ * 1) * 1)`.

### 5. Formalization note on bottom-cap legs and strictness in $\mathbf{Span}(C)$

- **Compiled location**: Example `\label{ex:spansdoublecats}`, `main.tex:3365-3490` (`arXiv:2310.18673`).
- **Notes** (`Papers/arxiv_2310_18673/SpanDoubleExamples.lean`):
  1. The bottom-cap diagrams at lines 3434–3445 and 3486–3488 depict both outer legs of the bottom span $S' = (c \xleftarrow{l} d \xrightarrow{r} c)$ as equal to the same morphism $h$. In general, a 2-cell $s : \mathrm{id}_c \Rightarrow S'$ in $\mathbf{Span}(C)$ only enforces $s \gg S'.l = \mathrm{id}_c$ and $s \gg S'.r = \mathrm{id}_c$ (`spanBottomCap_legs`, `spanBottomCapEquiv`). Equality $S'.l = S'.r$ holds whenever $s$ is epimorphic (`Papers.arxiv_2310_18673.spanBottomCap_l_eq_r_of_epi`), and need not hold when $s$ is merely a split monomorphism, witnessed on `Fin 3` / `Bool` by `splitMonoCap_isSplitMono`, `splitMonoCap_not_epi`, and `splitMonoSpan_l_ne_r`.
  2. Making $\mathbf{Span}(C)$ into a strict 2-category (`[Bicategory.Strict]`) depends on the explicit choice of pullback cones (`ChosenPullbacks`, `ChosenSpanBicat`), not merely existential pullback existence (`Limits.HasPullbacks`): on `WalkingIso`, `constTruePullbacks` produces a provably non-strict bicategory (`isEmpty_strict_chosenSpanBicat_constTrue`) whereas `xorPullbacks` yields a strict one (`strict_chosenSpanBicat_xor`).

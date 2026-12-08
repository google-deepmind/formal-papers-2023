# Topologized Standard Construction and Locally Quasinormal Subgroups

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Zeynal Pashaei, Necat Gorentas, and Roghayeh Abdi**, *"Topologized standard construction and locally quasinormal subgroups"*, `arXiv:2302.13746v1` (`arXiv:2302.13746`, submitted February 27, 2023).

## Formalization Notes

The notes below record two statement discrepancies in the compiled LaTeX source (`main.tex`, `arXiv:2302.13746v1`, submitted February 27, 2023) where standard local-regularity hypotheses are omitted from theorem or definition statements, together with the corresponding Lean counterexamples and amended statements.

---

### 1. Definition 2.5 (`main.tex` lines 281–286, `arXiv:2302.13746v1`): Peano hypothesis on test spaces `(Z, z)`

- **Source statement**: Definition 2.5 defines a map `p : (X̃, x̃) → (X, x)` to be a generalized covering map if (1) `X̃` is a Peano space and (2) for every pointed map `g : (Z, z) → (X, x)` with `g_# π₁(Z, z) ⊆ p_# π₁(X̃, x̃)`, there exists a unique continuous pointed lift `g̃ : (Z, z) → (X̃, x̃)` satisfying `p ∘ g̃ = g`.
- **Note**: Item 2 omits the requirement from Brazas (*Generalized covering space theories*, Theory Appl. Categ. 30 (2015), Definition 5.1) that the test space `Z` be a Peano space (connected and locally path-connected). Without connectedness of `Z`, uniqueness of lifts fails on components not containing `z`; without local path connectedness of `Z`, existence of continuous lifts fails even for universal covers of `S¹`. Consequently, Proposition 2.10 item 2 (`main.tex` line 324: `p_H` is a generalized covering map whenever `X` is homotopically path-Hausdorff relative to `H`) does not hold without restricting `(Z, z)` to pointed Peano spaces.
- **Lean counterexamples** (`Papers/arxiv_2302_13746/BackgroundTheorems.lean`):
  - `Papers.arxiv_2302_13746.not_unrepairedIsGeneralizedCoveringMap_circle_of_bool`: on the Peano space `(Circle, 1)` with `H = ⊥`, `whiskerProj (1 : Circle) ⊥` fails the unrestricted lifting uniqueness condition over `Z = Bool`.
  - `Papers.arxiv_2302_13746.warsawCircle_quotient_no_lift_to_whiskerSpace`: over the connected, compact, non-locally-path-connected planar space `TauCeti.WarsawCircle`, the quotient map to `Circle` induces the trivial subgroup `⊥` on fundamental groups yet admits no continuous lift to `WhiskerSpace (1 : Circle) ⊥`.
- **Amended formalization**: `Papers.arxiv_2302_13746.IsGeneralizedCoveringMap` (`Papers/arxiv_2302_13746/Defs.lean`) quantifies over pointed Peano spaces `[ConnectedSpace Z] [LocallyPathConnectedSpace Z]`, under which `isGeneralizedCoveringMap_whiskerProj_circle_bot`, `isGeneralizedCoveringMap_whiskerProj_iff_hasUniquePathLifting`, and Proposition 2.10 (`isHomotopicallyHausdorffRel_of_isGeneralizedCoveringMap_whiskerProj` and `isGeneralizedCoveringMap_whiskerProj_of_isHomotopicallyPathHausdorffRel`) hold in full generality.

---

### 2. Theorem 3.10 (`→`), Corollary 3.11, Proposition 3.12, and Corollary 3.13 (`main.tex` lines 426–466, `arXiv:2302.13746v1`): local path connectedness of `X`

- **Source statements**: Under the standing assumption (`main.tex` line 239) that `(X, x₀)` is a pointed path-connected space and `H ≤ π₁(X, x₀)` is locally quasinormal:
  - Theorem 3.10 (lines 426–428): `X` is a strong `H`-SLT space if and only if `X̃^l_{H_α} = X̃^{wh}_{H_α}` for every `α ∈ P(X, x₀)`.
  - Corollary 3.11 (lines 440–442): if `X` is strong `H`-SLT, then `(p_{H_α}⁻¹(x))^{wh} = (p_{H_α}⁻¹(x))^l`.
  - Proposition 3.12 (lines 453–455): if `H ≤ π₁^s(X, x₀)` is locally quasinormal and `X` is strong `H`-SLT at `x₀`, then `π₁^s(X, x₀) = π₁^{sp}(X, x₀)`.
  - Corollary 3.13 (lines 461–463): if `X` is strong SLT at `x₀`, then `π₁^s(X, x₀) = π₁^{sp}(X, x₀)`.
- **Note**: By Definition 2.12 (`main.tex` line 337), strong `H`-SLT at `x` assigns to each `y ∈ X` and open neighborhood `V` of `x` an open neighborhood `W` of `y` such that for every path `δ` from `x` to `y`, `i_# π₁(W, y)_{δ̄} ⊆ H_α i_# π₁(V, x)`. In the proofs of Theorem 3.10 (`→`, `main.tex` line 431) and Proposition 3.12 (`main.tex` line 458), the collection `𝒲` of all such `W` forms an open cover of `X`, and a generator `[α_i * β_i * ᾱ_i]` of `π(𝒲, x)` has `β_i` a loop in some `W ∈ 𝒲` based at `z' = α_i(1) ∈ W`. When `X` is not locally path-connected, `z'` can lie in a different path component of `W` from the point `y` for which `W` was chosen, so `β_i` cannot be conjugated inside `W` to a loop based at `y`.
- **Lean counterexamples** (`Papers/arxiv_2302_13746/StrongSLTCounterexamples.lean`):
  On the single pointed Hausdorff path-connected space `(SineCylinderSpace, sineCylinderBasepoint)` with `H = ⊥` (constructed from the cylinder `warsawClosedPart × Circle` together with `warsawArc × {1}` by collapsing `{(0, 0)} × Circle` to a point), every point admits an open neighborhood whose path component at that point has trivial fundamental group (`isStrongSLT_sineCylinderSpace`, `smallLoopGroup_sineCylinderSpace_eq_bot`), whereas every open neighborhood of the collapsed fiber contains full circle fibers `{x_k} × Circle` at `x_k = 1 / (k + 1)`, placing the nontrivial meridian class inside `spanierGroup`:
  - `Papers.arxiv_2302_13746.unrepaired_thm310_counterexample`
  - `Papers.arxiv_2302_13746.unrepaired_cor311_counterexample` and `unrepaired_cor311_groupTopology_counterexample`
  - `Papers.arxiv_2302_13746.unrepaired_prop312_counterexample`
  - `Papers.arxiv_2302_13746.unrepaired_cor313_counterexample`
- **Repaired formalization** (`Papers/arxiv_2302_13746/LocallyQuasinormal.lean`):
  - The reverse implication of Theorem 3.10 (`Papers.arxiv_2302_13746.isStrongHSLT_of_lassoTopology_eq_whiskerTopology`) holds unconditionally for all topological spaces.
  - Adding `[LocallyPathConnectedSpace X]` allows replacing each `W` by `pathComponentIn W y`, yielding the sharp amended theorems `isStrongHSLT_iff_lassoTopology_eq_whiskerTopology`, `induced_fiber_whiskerTopology_eq_lassoTopology`, `whiskerGroupTopology_eq_lassoGroupTopology_of_isStrongSLT`, `smallLoopGroup_eq_spanierGroup_of_isStrongHSLTAt`, and `smallLoopGroup_eq_spanierGroup_of_isStrongSLTAt`.

## Source & Attribution

- **Title**: *Topologized standard construction and locally quasinormal subgroups*
- **Author(s)**: Zeynal Pashaei, Necat Gorentas, Roghayeh Abdi
- **Copyright**: Copyright © 2023 Zeynal Pashaei, Necat Gorentas, Roghayeh Abdi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13746 (`arXiv:2302.13746`, formalized version `arXiv:2302.13746v1`); arXiv math.AT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every definition, lemma, proposition, theorem, corollary, remark, and example in Sections 2 and 3 of `arXiv:2302.13746v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external axiom pillars and zero open-conjecture assumptions. Two implicit regularity hypotheses in the source statements (Peano test domains in Definition 2.5, and local path connectedness of the base space in the forward direction of Theorem 3.10, Corollary 3.11, Proposition 3.12, and Corollary 3.13) are made explicit and accompanied by counterexamples on path-connected Hausdorff spaces; see `## Formalization Notes`.

### Multiplication-Order Convention

Mathlib defines `FundamentalGroup X x₀` as `CategoryTheory.End (FundamentalGroupoid.mk x₀)`, whose group multiplication reverses path concatenation:
$$\mathrm{fromPath}\,\llbracket u \ast v \rrbracket = \mathrm{fromPath}\,\llbracket v \rrbracket \cdot \mathrm{fromPath}\,\llbracket u \rrbracket.$$
Accordingly, left path-concatenation cosets and set products from the preprint correspond to right-reversed products in `FundamentalGroup X x₀`:
- `[α] ∈ H[β]` corresponds to `FundamentalGroup.fromPath ⟦α.trans β.symm⟧ ∈ H` (matching the orbit relation on `TauCeti.UniversalCover.SubgroupQuotient x₀ H`),
- `H g` in Definition 2.6 corresponds to `g • (H : Set (FundamentalGroup X x₀))`,
- `H i_# π₁(U, x₀)` in Definitions 2.11 and 2.12 corresponds to `(openLoopSubgroup U hx₀ : Set _) * (H : Set _)`,
- `H_α = [ᾱ H α]` corresponds directly to `FundamentalGroup.basepointChangeSubgroup α H`, and
- subgroup permutability `H π(α, V) = π(α, V) H` in Definition 3.1 is symmetric.

## Section-to-Module Mapping

All declarations reside in `namespace Papers.arxiv_2302_13746` under `Papers/arxiv_2302_13746/`:

| Source item (`main.tex`, `arXiv:2302.13746v1`) | Module | Primary Lean declaration(s) |
|:--- |:--- |:--- |
| Section 2 subgroup preliminaries (ll. 239, 273, 451) | `SubgroupDefs.lean` | `openLoopSubgroup`, `pathLoopSubgroup`, `spanierSubgroup`, `pathSpanierSubgroup`, `spanierGroup`, `smallLoopGroup`, `smallLoopGroup_le_spanierGroup` |
| Standard construction `X̃_H`, Definitions 2.2 & 2.3 (ll. 249–270) | `SubgroupDefs.lean`, `WhiskerSpace.lean` | `mkQuotient`, `whiskerTopology`, `lassoTopology`, `whiskerTopology_le_lassoTopology`, `WhiskerSpace`, `whiskerProj`, `standardPathLift` |
| Topologized fundamental groups `π₁^{qtop}`, `π₁^{wh}`, `π₁^l` (l. 271) | `WhiskerSpace.lean` | `loopToStandard`, `qtopTopology`, `whiskerGroupTopology`, `lassoGroupTopology`, `isClosed_whiskerGroupTopology_iff` |
| Theorem 2.1 (ll. 244–246) | `BackgroundTheorems.lean` | `isCoveringSubgroup_iff_exists_spanierSubgroup_le` |
| Theorem 2.4 (ll. 275–277) | `BackgroundTheorems.lean` | `isSemicoveringSubgroup_iff_exists_pathSpanierSubgroup_le` |
| Definition 2.5 (ll. 281–286) | `Defs.lean`, `BackgroundTheorems.lean` | `IsGeneralizedCoveringMap`, `not_unrepairedIsGeneralizedCoveringMap_circle_of_bool`, `warsawCircle_quotient_no_lift_to_whiskerSpace` |
| Definitions 2.6 & 2.7 (ll. 293–305, 350) | `Defs.lean` | `IsHomotopicallyHausdorffRel`, `IsHomotopicallyPathHausdorffRel`, `IsHomotopicallyPathHausdorffRel.isHomotopicallyHausdorffRel` |
| Theorem 2.8 (ll. 309–311) | `BackgroundTheorems.lean` | `hasUniquePathLifting_whiskerProj_of_isClosed_qtop` |
| Theorem 2.9 (ll. 313–315) | `BackgroundTheorems.lean` | `isHomotopicallyPathHausdorffRel_of_isClosed_qtop`, `isClosed_qtop_of_isHomotopicallyPathHausdorffRel`, `isClosed_qtop_iff_isHomotopicallyPathHausdorffRel` |
| Proposition 2.10 (ll. 319–326) | `BackgroundTheorems.lean` | `isHomotopicallyHausdorffRel_of_isGeneralizedCoveringMap_whiskerProj`, `isGeneralizedCoveringMap_whiskerProj_of_isHomotopicallyPathHausdorffRel`, `isGeneralizedCoveringMap_whiskerProj_iff_hasUniquePathLifting` |
| Definitions 2.11 & 2.12 (ll. 331–338) | `Defs.lean` | `IsHSLTAt`, `IsHSLT`, `IsSLTAt`, `IsSLT`, `IsStrongHSLTAt`, `IsStrongHSLT`, `IsStrongSLTAt`, `IsStrongSLT` |
| Definition 3.1, Lemma 3.2, Remark 3.3 (ll. 352–366) | `Defs.lean` | `IsLocallyQuasinormal`, `IsLocallyQuasinormal.basepointChange`, `IsLocallyQuasinormal.exists_openLoopSubgroup_mul_comm` |
| Theorem 3.4, Corollary 3.5, Remark 3.6 (ll. 368–385) | `LocallyQuasinormal.lean` | `isHomotopicallyPathHausdorffRel_of_isHomotopicallyHausdorffRel`, `isHomotopicallyPathHausdorffRel_basepointChange`, `isHomotopicallyPathHausdorffRel_basepointChange_iff`, `isHomotopicallyPathHausdorffRel_iff_of_isSLT` |
| Theorem 3.7 (ll. 388–396) | `LocallyQuasinormal.lean` | `isHomotopicallyHausdorffRel_basepointChange_iff_isClosed_whisker`, `isHomotopicallyHausdorffRel_iff_isClosed_whisker` |
| Corollaries 3.8 & 3.9 (ll. 400–419) | `QuotientComparison.lean` | `isClosed_qtop_basepointChange_iff_isClosed_whisker`, `isClosed_qtop_basepointChange_iff_hasUniquePathLifting` |
| Theorem 3.10 & Corollary 3.11 (ll. 426–445) | `LocallyQuasinormal.lean`, `StrongSLTCounterexamples.lean` | `isStrongHSLT_iff_lassoTopology_eq_whiskerTopology`, `isStrongHSLT_of_lassoTopology_eq_whiskerTopology`, `induced_fiber_whiskerTopology_eq_lassoTopology`, `unrepaired_thm310_counterexample`, `unrepaired_cor311_counterexample` |
| Proposition 3.12 & Corollary 3.13 (ll. 453–466) | `LocallyQuasinormal.lean`, `StrongSLTCounterexamples.lean` | `smallLoopGroup_eq_spanierGroup_of_isStrongHSLTAt`, `smallLoopGroup_eq_spanierGroup_of_isStrongSLTAt`, `unrepaired_prop312_counterexample`, `unrepaired_cor313_counterexample` |
| Example 3.14 (ll. 470–472) & non-vacuity witnesses | `QuotientComparison.lean` | `isLocallyQuasinormal_pathSpanierSubgroup`, `figureEightLocallyQuasinormalSubgroup`, `not_normal_figureEightLocallyQuasinormalSubgroup`, `figureEight_joint_main_hypotheses_and_conclusions`, `infiniteTorus_joint_peano_strongSLT_witness` |

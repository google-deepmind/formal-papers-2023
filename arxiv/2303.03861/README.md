# Semigroups of (Linear) Transformations Whose Restrictions Belong to a Given Semigroup (`arXiv:2303.03861v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

`sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) of `arXiv:2303.03861v1`. No external megatheorems or
open-conjecture hypotheses are used, and every compiled definition, lemma, proposition, and theorem
of the source preprint is proved under standard Lean axioms inside
`namespace Papers.arxiv_2303_03861`.

## Source & Attribution

- **Title**: *Semigroups of (linear) transformations whose restrictions belong to a given semigroup*
- **Authors**: Mosarof Sarkar and Shubh N. Singh (Department of Mathematics, Central University of South Bihar, Gaya, Bihar, India)
- **Source**: [https://arxiv.org/abs/2303.03861](https://arxiv.org/abs/2303.03861) (`arXiv:2303.03861v1`, 2023-03-07;)
- **Copyright**: Copyright © 2023 Mosarof Sarkar and Shubh N. Singh, retained under the Creative Commons Attribution 4.0 International license.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical summary [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) and full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The original paper is provided "as-is" without warranties of any kind, as set forth in Section 5 of `CC BY 4.0` ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2303_03861/` and `Papers/arxiv_2303_03861/*.lean`, together with this `README.md`, are an AI-generated formalization adapted from the source preprint by translating its mathematical definitions, theorem statements, and proofs into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Representation

The paper composes functions and linear maps from left to right: $(f g)(x) = g(f(x))$. Accordingly,
the full transformation semigroup $T(X)$ on an arbitrary type $X$ is modeled by the opposite
endomorphism monoid `(Function.End X)ᵐᵒᵖ`, and the full linear transformation semigroup $L(V)$ on a
vector space $V$ over an arbitrary field $K$ (`[Field K] [AddCommGroup V] [Module K V]`) is modeled
by `(Module.End K V)ᵐᵒᵖ` with no finite-dimensionality restrictions. Set cardinalities $|A|$ are
represented by `Cardinal.mk` and vector-space dimensions $\dim(U)$ and
$\mathrm{codim}(U) = \dim(V / U)$ by `Module.rank K U` and `Module.rank K (V ⧸ U)` (with finite
codimension represented by `FiniteDimensional K (V ⧸ W)`). Because `Subsemigroup` in `Mathlib`
permits the empty carrier `⊥` whereas classical semigroup theory takes semigroups to be nonempty,
global characterizations whose converse uses an element of $\mathbb{S}(Y)$ or $\mathbb{S}(W)$ make
`(S : Set _).Nonempty` explicit.

Reusable semigroup-theoretic foundations in `PaperLib.GroupTheory.Semigroup.UnitRegular` and
`PaperLib.GroupTheory.Semigroup.LinearUnitRegular` provide equivalence-relation transversals
(`Setoid.IsTransversal`), homomorphic-image closure for regular semigroups (`Semigroup.IsRegular`),
inverse semigroups (`Semigroup.HasUniqueInverses`), completely regular semigroups
(`Semigroup.IsUnionOfGroups`), and unit-regular monoids (`Monoid.IsUnitRegular`), characterization
of nonempty regular subsemigroups of groups as subgroups, Clifford–Preston's subgroup criterion for
transformations, and Ehrlich's rank-nullity-corank criterion and finite-dimensionality theorem for
unit-regular linear endomorphisms.

## Module Structure & Section Mapping

All declarations in `Papers/arxiv_2303_03861/` reside in `namespace Papers.arxiv_2303_03861`:

- [`Papers/arxiv_2303_03861/`](Papers/arxiv_2303_03861/): top-level umbrella module re-exporting all seven paper modules.
- [`Papers/arxiv_2303_03861/TransformationRegularity.lean`](Papers/arxiv_2303_03861/TransformationRegularity.lean) — **Section 1 (transformation overview) & Section 3, Part 1 ($T_{\mathbb{S}(Y)}(X)$ regularity and inverse semigroups, lines 206–417)**:
  - `restrictEndOp`, `restrictTransSubsemigroup`, `restrictTransHom`, `surjective_restrictTransHom`, `restrictTransSubsemigroup_empty`, `restrictTransUnivMulEquiv`, and `isVonNeumannRegularElem_restrictTransSubsemigroup_iff` (Konieczny's Proposition 2.1 and Theorem 2.2(1)).
  - **Proposition 3.1**: `isRegular_restrictTransSubsemigroup_of_isPermSubgroup`.
  - **Lemma 3.2**: `isSubgroup_iff_isRegular`, `isPermSubgroup_iff_isRegular_of_forall_bijective`, and `isPermSubgroup_iff_isRegular_of_forall_surjective` (building on `Semigroup.isRegularSubsemigroup_iff_exists_subgroup` in `PaperLib.GroupTheory.Semigroup.LinearUnitRegular`).
  - **Theorem 3.3**: `isRegular_restrictTransSubsemigroup_iff`.
  - **Theorem 3.4** (lines 346–352): `hasUniqueInverses_restrictTransSubsemigroup_iff`.
- [`Papers/arxiv_2303_03861/TransformationUnitRegularity.lean`](Papers/arxiv_2303_03861/TransformationUnitRegularity.lean) — **Section 3, Part 2 ($T_{\mathbb{S}(Y)}(X)$ transversals, unit-regularity, and witnesses, lines 423–553)**:
  - **Lemma 3.5**: `exists_isTransversal_ker_and_preimage` and `exists_isTransversal_restrictTrans`.
  - `submonoidOfOneMem`, `restrictTransSubmonoid`, `restrictTransMonoidHom`, `restrictTransUnivMonoidEquiv`, `isUnit_restrictTransSubmonoid_iff`.
  - **Theorem 3.6**: `isUnitRegularElem_restrictTransSubmonoid_iff`.
  - **Proposition 3.7**: `isUnitRegular_restrictTransSubmonoid_of_isPermSubgroup`.
  - **Theorem 3.8** (lines 520–526): `isUnitRegular_restrictTransSubmonoid_iff`.
- [`Papers/arxiv_2303_03861/LinearDefs.lean`](Papers/arxiv_2303_03861/LinearDefs.lean) — **Section 1 (linear overview) & Section 4 foundations ($L_{\mathbb{S}(W)}(V)$, restriction epimorphism, and automorphism subgroups, lines 592–612)**:
  - `restrictModuleEndOp`, `restrictLinearSubsemigroup`, `restrictLinearSubsemigroup_bot`, `restrictLinearTopMulEquiv`, `mem_restrictLinearSubsemigroup_top_iff`, `IsAutSubgroup`, `linearSubmonoidOfOneMem`, `restrictLinearSubmonoid`, `autSubsemigroup`, `fin3Plane`.
  - **Proposition 4.1**: `restrictLinearHom_surjective` and `restrictLinearHom_one`.
- [`Papers/arxiv_2303_03861/LinearRegularity.lean`](Papers/arxiv_2303_03861/LinearRegularity.lean) — **Section 4, Part 1 ($L_{\mathbb{S}(W)}(V)$ von Neumann regularity, lines 641–720)**:
  - **Theorem 4.2**: `isVonNeumannRegularElem_restrictLinearSubsemigroup_iff`.
  - **Proposition 4.3**: `isRegular_restrictLinearSubsemigroup_of_isAutSubgroup`.
  - **Theorem 4.4**: `isRegular_restrictLinearSubsemigroup_iff`.
- [`Papers/arxiv_2303_03861/LinearUnitRegularity.lean`](Papers/arxiv_2303_03861/LinearUnitRegularity.lean) — **Section 4, Part 2 ($L_{\mathbb{S}(W)}(V)$ subspace transversals, unit-regularity, and witnesses, lines 744–898)**:
  - **Lemma 4.5**: `exists_submodule_isTransversal_ker_and_comap` and `exists_submodule_isCompl_ker_and_comap`.
  - **Theorem 4.6**: `isUnitRegularElem_restrictLinearSubmonoid_iff`.
  - **Proposition 4.7**: `isUnitRegular_restrictLinearSubmonoid_of_isAutSubgroup_of_finiteDimensional`.
  - **Theorem 4.8** (lines 864–871): `isUnitRegular_restrictLinearSubmonoid_iff`.
- [`Papers/arxiv_2303_03861/LinearInverse.lean`](Papers/arxiv_2303_03861/LinearInverse.lean) — **Section 4, Part 3 ($L_{\mathbb{S}(W)}(V)$ and $L(V)$ inverse semigroups, lines 925–1089)**:
  - **Theorem 4.9**: `hasUniqueInverses_restrictLinearSubsemigroup_iff`.
  - **Proposition 4.10** (lines 1078–1080): `hasUniqueInverses_moduleEndOp_iff`.
- [`Papers/arxiv_2303_03861/LinearCompletelyRegular.lean`](Papers/arxiv_2303_03861/LinearCompletelyRegular.lean) — **Section 4, Part 4 ($L_{\mathbb{S}(W)}(V)$ and $L(V)$ completely regular semigroups and witnesses, lines 1096–1180)**:
  - **Theorem 4.11**: `isUnionOfGroups_restrictLinearSubsemigroup_iff`.
  - **Proposition 4.12** (lines 1170–1172): `isUnionOfGroups_moduleEndOp_iff`.

module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Yang Mo, "The structure of simply colored
   coalgebras", arXiv:2301.08462, https://arxiv.org/abs/2301.08462. Original paper copyright (c)
   2023 the author(s), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
   provided without warranties (see https://creativecommons.org/licenses/by/4.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import PaperLib.Algebra.Coalgebra.Coradical
public import PaperLib.Algebra.Coalgebra.CoradicalFiltration
public import PaperLib.Algebra.Coalgebra.Limits
public import PaperLib.Algebra.Coalgebra.Pointed
public import PaperLib.Algebra.Coalgebra.PointedCategory
public import PaperLib.Algebra.Coalgebra.Wedge
public import PaperLib.Combinatorics.Quiver.Coalgebra.Admissible
public import PaperLib.Combinatorics.Quiver.Coalgebra.Pointed
public import Mathlib.CategoryTheory.Filtered.Basic
public import Mathlib.RingTheory.Coalgebra.Equiv
public import Papers.arxiv_2301_08462.PointedEquivalence

import PaperLib.Algebra.Bialgebra.Quotient
import PaperLib.Algebra.Coalgebra.Basic
import PaperLib.Combinatorics.Quiver.Coalgebra.Basic
import Mathlib.LinearAlgebra.Projection
import Mathlib.RingTheory.SimpleRing.Congr
import TauCeti.Combinatorics.Quiver.Line

/-!
# Section 1: Preliminaries on Pointed Coalgebras and Their Splittings

Formalization of Section 1 (Preliminaries) of Yang Mo, *The structure of simply colored
coalgebras* (`arXiv:2301.08462`), under standard Lean axioms. All results are stated on canonical
`Mathlib`, `TauCeti`, and `PaperLib` carriers.

## Main declarations

- **Cosimple coalgebras, coradicals, and matrix coalgebras**: `cosimple_iff`,
  `coradical_eq_sSup_cosimple`, `cosemisimple_iff`, `cosimple_finiteDimensional`,
  `cosimple_dual_isSimpleRing`, `coradical_directSum_simpleSubcoalgebras`,
  `matrixCoalgebra_isCosimple`, `matrixCoalgebra_isPointed_iff`,
  `matrixCoalgebra_isPointed_iff_le_one`.
- **Wedge product and coradical filtration**: `wedge_eq_ker_comul`, `wedge_assoc`,
  `ker_tensorProduct_map`, `wedge_eq_comap_comul`, `coradicalFiltration_exhaustive`.
- **Pointed coalgebras, examples, and quiver embedding**:
  `isPointed_iff_coradical_eq_groupLikeSpan`, `linearIndependent_groupLike`,
  `example_oneDim_setLike_isPointed`, `example_sSup_pointedSubcoalgebras_isPointed`,
  `example_cocomm_isAlgClosed_isPointed`, `example_graded_isPointed`,
  `example_pathCoalgebra_isPointed_and_coradicallyGraded`,
  `prop15_admissible_pathCoalgebra_iso`.
- **Pointed coalgebras with a splitting** (on `CoradicalSplitting` from `PointedEquivalence`):
  `CoradicalSplitting.retract_comp`, `CoradicalSplitting.δ_surjective`,
  `CoradicalSplitting.ofDirectSumCoideal`, `CoradicalSplitting.equivCoidealCompl`,
  `exists_pointedCoalgebraWithSplitting`, `remark_splitting_not_unique_rat`.
- **Surjective homomorphisms, limits/colimits, and coreflectivity**:
  `lemma_isCoideal_map`, `lemma_surjective_pointed_and_coradical_map`,
  `lemma_coalgCat_bicomplete`, `subcoalgebra_isPointed`,
  `pointed_sSup_finiteDimensional_eq_top`, `FinDimPointedSubcoalgebra`,
  `isFiltered_finDimPointedSubcoalgebra`, `finDimPointedDiagram`, `finDimPointedCocone`,
  `theoremPointedIsColimitFinDimPointed`, `theoremForgetToCoalgCatAdjunction`,
  `theorem_pointedCoalgCat_bicomplete`.

## Source correspondence

- `main.tex` (Section 1, `arXiv:2301.08462`):
  - Definition (L118–124) & prose (L126): `cosimple_iff`, `coradical_eq_sSup_cosimple`,
    `cosemisimple_iff`, `cosimple_finiteDimensional`, `cosimple_dual_isSimpleRing`,
    `coradical_directSum_simpleSubcoalgebras`.
  - Example (L128–133): `matrixCoalgebra_isCosimple`, `matrixCoalgebra_isPointed_iff`.
  - Definition (L134–142), Proposition (L145–150), Lemma (L168–177), prose (L178):
    `wedge_eq_ker_comul`, `wedge_assoc`, `ker_tensorProduct_map`, `wedge_eq_comap_comul`,
    `coradicalFiltration_exhaustive`.
  - Definition (L179–181), prose (L183), Example (L185–193):
    `isPointed_iff_coradical_eq_groupLikeSpan`, `linearIndependent_groupLike`,
    `example_oneDim_setLike_isPointed`, `example_sSup_pointedSubcoalgebras_isPointed`,
    `example_cocomm_isAlgClosed_isPointed`, `example_graded_isPointed`,
    `example_pathCoalgebra_isPointed_and_coradicallyGraded`.
  - Proposition `\label{15}` (L197–199): `prop15_admissible_pathCoalgebra_iso`.
  - Existence of splitting (L201), Definition (L203–205), Remark (L207–209), coideal
    correspondence (L212): `CoradicalSplitting`, `exists_pointedCoalgebraWithSplitting`,
    `remark_splitting_not_unique_rat`, `CoradicalSplitting.equivCoidealCompl`.
  - Lemma (L216–229): `lemma_isCoideal_map`,
    `lemma_surjective_pointed_and_coradical_map`, `lemma_coalgCat_bicomplete`.
  - Theorem (L231–251): `subcoalgebra_isPointed`, `pointed_sSup_finiteDimensional_eq_top`,
    `isFiltered_finDimPointedSubcoalgebra`, `theoremPointedIsColimitFinDimPointed`,
    `theoremForgetToCoalgCatAdjunction`, `theorem_pointedCoalgCat_bicomplete`.

## Formalization Notes

None.
-/

public section

namespace Papers.arxiv_2301_08462

open scoped DirectSum TensorProduct
open CategoryTheory CategoryTheory.Limits

universe u v w z

/-! ### 1.1 Cosimple coalgebras, coradicals, cosemisimple coalgebras, and matrix coalgebras -/

section CosimpleAndCoradical

variable {K : Type u} [Field K]
variable {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]

/-- A coalgebra is cosimple if and only if it is nontrivial and its only subcoalgebras are `⊥`
and `⊤` (Section 1, Definition (1)). -/
theorem cosimple_iff :
    Coalgebra.IsCosimple K C ↔
      Nontrivial C ∧ ∀ D : TauCeti.Subcoalgebra K C, D = ⊥ ∨ D = ⊤ :=
  Coalgebra.isCosimple_def K C

/-- The coradical of a coalgebra is the supremum (sum) of all its cosimple subcoalgebras
(Section 1, Definition (2)). -/
theorem coradical_eq_sSup_cosimple :
    Coalgebra.coradical K C =
      sSup {S : TauCeti.Subcoalgebra K C | Coalgebra.IsCosimple K S} := by
  rw [Coalgebra.coradical_def]
  congr 1
  ext S
  exact (Coalgebra.isCosimple_subcoalgebra_iff_isAtom S).symm

/-- A coalgebra is cosemisimple if and only if it equals its own coradical
(Section 1, Definition (3)). -/
theorem cosemisimple_iff :
    Coalgebra.IsCosemisimple K C ↔ Coalgebra.coradical K C = ⊤ :=
  Coalgebra.isCosemisimple_def K C

/-- Every cosimple coalgebra over a field is finite-dimensional (Section 1, prose following
Definition 1). -/
theorem cosimple_finiteDimensional (hC : Coalgebra.IsCosimple K C) :
    FiniteDimensional K C :=
  hC.finiteDimensional

/-- The convolution dual algebra of a cosimple coalgebra over a field is a simple ring
(Section 1, prose following Definition 1). -/
theorem cosimple_dual_isSimpleRing (hC : Coalgebra.IsCosimple K C) :
    IsSimpleRing (TauCeti.ConvolutionDual K C) := by
  let S : Coalgebra.SimpleSubcoalgebra K C := ⟨⊤, (Coalgebra.isCosimple_iff K C).mp hC⟩
  have hS : IsSimpleRing (TauCeti.ConvolutionDual K S.1) :=
    Coalgebra.SimpleSubcoalgebra.instIsSimpleRingConvDual S
  let eC : S.1 ≃ₗc[K] C :=
    CoalgEquiv.ofBijective (f := PaperLib.Subcoalgebra.subtypeCoalgHom S.1)
      ⟨PaperLib.Subcoalgebra.subtypeCoalgHom_injective S.1, fun c ↦
        ⟨⟨c, TauCeti.Subcoalgebra.mem_top c⟩,
          PaperLib.Subcoalgebra.subtypeCoalgHom_apply _ _⟩⟩
  let eDual : TauCeti.ConvolutionDual K C ≃ₐ[K] TauCeti.ConvolutionDual K S.1 :=
    { toFun := fun f ↦ WithConv.toConv (f.ofConv ∘ₗ (eC : S.1 →ₗ[K] C))
      invFun := fun g ↦ WithConv.toConv (g.ofConv ∘ₗ (eC.symm : C →ₗ[K] S.1))
      left_inv := fun f ↦ by
        apply WithConv.ofConv_injective; ext c
        change f.ofConv (eC (eC.symm c)) = f.ofConv c
        simp
      right_inv := fun g ↦ by
        apply WithConv.ofConv_injective; ext x
        change g.ofConv (eC.symm (eC x)) = g.ofConv x
        simp
      map_mul' := fun f g ↦ by
        apply WithConv.ofConv_injective; ext x
        change ((f * g).ofConv) (eC x) = _
        have hcomp :
            Coalgebra.comul (R := K) (eC x) =
              TensorProduct.map (eC : S.1 →ₗ[K] C) (eC : S.1 →ₗ[K] C)
                (Coalgebra.comul (R := K) x) :=
          (CoalgHomClass.map_comp_comul_apply eC x).symm
        change (LinearMap.mul' K K ∘ₗ TensorProduct.map f.ofConv g.ofConv)
            (Coalgebra.comul (R := K) (eC x)) =
          (LinearMap.mul' K K ∘ₗ
            TensorProduct.map (f.ofConv ∘ₗ (eC : S.1 →ₗ[K] C))
              (g.ofConv ∘ₗ (eC : S.1 →ₗ[K] C)))
            (Coalgebra.comul (R := K) x)
        rw [hcomp, ← LinearMap.comp_apply, LinearMap.comp_assoc, ← TensorProduct.map_comp]
      map_add' := fun f g ↦ by
        apply WithConv.ofConv_injective; ext x; rfl
      commutes' := fun r ↦ by
        apply WithConv.ofConv_injective; ext x
        change r * Coalgebra.counit (R := K) (eC x) = r * Coalgebra.counit (R := K) x
        rw [CoalgHomClass.counit_comp_apply] }
  exact IsSimpleRing.of_ringEquiv eDual.toRingEquiv.symm hS

/-- The sum of all cosimple subcoalgebras of `C` is a direct sum equal to the coradical
(Section 1, prose following Definition 1). -/
theorem coradical_directSum_simpleSubcoalgebras :
    iSupIndep (fun S : Coalgebra.SimpleSubcoalgebra K C ↦ S.1.toSubmodule) ∧
      Nonempty
        ((⨁ S : Coalgebra.SimpleSubcoalgebra K C, S.1) ≃ₗ[K] Coalgebra.coradical K C) :=
  ⟨Coalgebra.iSupIndep_simpleSubcoalgebra (K := K) (C := C),
    ⟨Coalgebra.directSumSimpleSubcoalgebraLinearEquivCoradical K C⟩⟩

/-- The matrix coalgebra `M^c_n(K)` is cosimple for every nonempty finite index type `n`
(Section 1, Example on matrix coalgebras). -/
theorem matrixCoalgebra_isCosimple (n : Type*) [Fintype n] [Nonempty n] [DecidableEq n] :
    Coalgebra.IsCosimple K (Coalgebra.MatrixCoalgebra n K) :=
  Coalgebra.isCosimple_matrixCoalgebra K n

/-- The matrix coalgebra `M^c_n(K)` (with `n` nonempty finite) is pointed if and only if
`|n| = 1` (Section 1, Example on matrix coalgebras). -/
theorem matrixCoalgebra_isPointed_iff (n : Type*) [Fintype n] [Nonempty n] [DecidableEq n] :
    Coalgebra.IsPointed K (Coalgebra.MatrixCoalgebra n K) ↔ Fintype.card n = 1 :=
  Coalgebra.isPointed_matrixCoalgebra_iff_card_eq_one K n

/-- Without the nonemptiness assumption on `n`, `M^c_n(K)` is pointed if and only if `|n| ≤ 1`. -/
theorem matrixCoalgebra_isPointed_iff_le_one (n : Type*) [Fintype n] [DecidableEq n] :
    Coalgebra.IsPointed K (Coalgebra.MatrixCoalgebra n K) ↔ Fintype.card n ≤ 1 :=
  Coalgebra.isPointed_matrixCoalgebra_iff K n

end CosimpleAndCoradical

/-! ### 1.2 Wedge product, tensor kernel lemma, and coradical filtration -/

section WedgeAndFiltration

variable {K : Type u} [Field K]
variable {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]

/-- Definition of the wedge product `X ∧ Y` as `ker ((π_X ⊗ π_Y) ∘ Δ)`
(Section 1, Definition of wedge product). -/
theorem wedge_eq_ker_comul (X Y : Submodule K C) :
    Coalgebra.wedge X Y =
      LinearMap.ker (TensorProduct.map X.mkQ Y.mkQ ∘ₗ Coalgebra.comul (R := K)) :=
  Coalgebra.wedge_def X Y

/-- Associativity of the wedge product: `(X ∧ Y) ∧ Z = X ∧ (Y ∧ Z)`
(Section 1, Proposition on wedge product, part 1). -/
theorem wedge_assoc (X Y Z : Submodule K C) :
    Coalgebra.wedge (Coalgebra.wedge X Y) Z = Coalgebra.wedge X (Coalgebra.wedge Y Z) :=
  Coalgebra.wedge_assoc X Y Z

/-- Kernel of a tensor product of linear maps between vector spaces over a field:
`ker(f ⊗ g) = ker(f) ⊗ V₂ + V₁ ⊗ ker(g)` (Section 1, Lemma). -/
theorem ker_tensorProduct_map
    {V₁ V₂ W₁ W₂ : Type*}
    [AddCommGroup V₁] [Module K V₁] [AddCommGroup V₂] [Module K V₂]
    [AddCommGroup W₁] [Module K W₁] [AddCommGroup W₂] [Module K W₂]
    (f : V₁ →ₗ[K] W₁) (g : V₂ →ₗ[K] W₂) :
    LinearMap.ker (TensorProduct.map f g) =
      LinearMap.range ((LinearMap.ker f).subtype.rTensor V₂) ⊔
        LinearMap.range ((LinearMap.ker g).subtype.lTensor V₁) :=
  Coalgebra.ker_tensorProduct_map f g

/-- Characterization of the wedge product via preimage under comultiplication:
`X ∧ Y = Δ⁻¹(X ⊗ C + C ⊗ Y)` (Section 1, Proposition on wedge product, part 2). -/
theorem wedge_eq_comap_comul (X Y : Submodule K C) :
    Coalgebra.wedge X Y =
      (LinearMap.range (X.subtype.rTensor C) ⊔
        LinearMap.range (Y.subtype.lTensor C)).comap (Coalgebra.comul (R := K)) :=
  Coalgebra.wedge_eq_comap_comul X Y

/-- The coradical filtration `C₀ = coradical K C`, `C_{n+1} = C_n ∧ C₀` is an exhaustive
coalgebra filtration of `C` (Section 1, prose following the tensor-kernel Lemma). -/
theorem coradicalFiltration_exhaustive :
    Coalgebra.coradicalFiltration K C 0 = Coalgebra.coradical K C ∧
      (∀ n : ℕ, Coalgebra.coradicalFiltration K C (n + 1) =
        (Coalgebra.coradicalFiltration K C n).wedge (Coalgebra.coradical K C)) ∧
      ⨆ n : ℕ, Coalgebra.coradicalFiltration K C n = ⊤ :=
  ⟨Coalgebra.coradicalFiltration_zero K C,
    Coalgebra.coradicalFiltration_succ K C,
    Coalgebra.iSup_coradicalFiltration_eq_top K C⟩

end WedgeAndFiltration

/-! ### 1.3 Pointed coalgebras, examples, and Proposition `\label{15}` -/

section PointedExamplesAndProp15

variable {K : Type u} [Field K]
variable {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]

/-- A coalgebra is pointed if and only if its coradical equals the span of its set-like
(group-like) elements (Section 1, Definition of pointed coalgebra and following remark). -/
theorem isPointed_iff_coradical_eq_groupLikeSpan :
    Coalgebra.IsPointed K C ↔
      Coalgebra.coradical K C =
        TauCeti.Subcoalgebra.groupLikeSetSpan (Set.univ : Set (GroupLike K C)) :=
  Coalgebra.isPointed_iff_coradical_eq_groupLikeSetSpan K C

/-- The set of set-like (group-like) elements of a coalgebra over a field `K` is `K`-linearly
independent (Section 1, prose following the Definition of pointed coalgebra). -/
theorem linearIndependent_groupLike :
    LinearIndependent K (GroupLike.val : GroupLike K C → C) := by
  rw [linearIndependent_iff]
  intro f hf
  apply Coalgebra.evalGroupLikeCoalgHom_injective_of_field K C
  rw [map_zero, Coalgebra.evalGroupLikeCoalgHom_apply]
  simpa [Finsupp.linearCombination_apply] using hf

/-- Example (1), part (a): the one-dimensional set-like coalgebra `K g` (realized canonically as
`PUnit.{1} →₀ K`) is pointed, cosimple, and one-dimensional (Section 1, Example (1)). -/
theorem example_oneDim_setLike_isPointed :
    Coalgebra.IsPointed K (PUnit.{1} →₀ K) ∧
      Coalgebra.IsCosimple K (PUnit.{1} →₀ K) ∧
      Module.finrank K (PUnit.{1} →₀ K) = 1 := by
  have hdim : Module.finrank K (PUnit.{1} →₀ K) = 1 := by
    rw [Module.finrank_finsupp_self, Fintype.card_punit]
  refine ⟨Coalgebra.isPointed_finsupp K PUnit.{1}, ?_, hdim⟩
  rw [Coalgebra.isCosimple_def]
  refine ⟨⟨Finsupp.single PUnit.unit 1, 0, Finsupp.single_ne_zero.mpr one_ne_zero⟩, fun D ↦ ?_⟩
  have hle : Module.finrank K D.toSubmodule ≤ 1 := by
    calc Module.finrank K D.toSubmodule
      _ ≤ Module.finrank K (PUnit.{1} →₀ K) := Submodule.finrank_le D.toSubmodule
      _ = 1 := hdim
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hle with h0 | h1
  · left
    apply TauCeti.Subcoalgebra.ext
    intro x
    rw [TauCeti.Subcoalgebra.mem_bot, ← TauCeti.Subcoalgebra.mem_toSubmodule]
    have hbot : D.toSubmodule = ⊥ := Submodule.finrank_eq_zero.mp h0
    rw [hbot, Submodule.mem_bot]
  · right
    apply TauCeti.Subcoalgebra.ext
    intro x
    rw [← TauCeti.Subcoalgebra.mem_toSubmodule]
    have htop : D.toSubmodule = ⊤ :=
      Submodule.eq_top_of_finrank_eq (h1.trans hdim.symm)
    rw [htop]
    exact ⟨fun _ ↦ TauCeti.Subcoalgebra.mem_top x, fun _ ↦ Submodule.mem_top⟩

/-- Example (1), part (b): the sum (`sSup`) of any family of pointed subcoalgebras (in particular,
any sum of one-dimensional cosimple subcoalgebras) is pointed (Section 1, Example (1)). -/
theorem example_sSup_pointedSubcoalgebras_isPointed
    (S : Set (TauCeti.Subcoalgebra K C))
    (hS : ∀ D ∈ S, Coalgebra.IsPointed K D) :
    Coalgebra.IsPointed K (sSup S : TauCeti.Subcoalgebra K C) := by
  rw [← Coalgebra.le_pointedPart_iff]
  exact sSup_le fun D hD ↦ Coalgebra.le_pointedPart_iff.mpr (hS D hD)

variable (K C) in
/-- Example (2): every cocommutative coalgebra over an algebraically closed field is pointed
(Section 1, Example (2)). -/
theorem example_cocomm_isAlgClosed_isPointed
    [IsAlgClosed K] [Coalgebra.IsCocomm K C] :
    Coalgebra.IsPointed K C :=
  Coalgebra.IsPointed.of_isCocomm_isAlgClosed K C

/-- Example (3): every non-negatively graded coalgebra whose degree-`0` component is spanned by
set-like elements is pointed (Section 1, Example (3)). -/
theorem example_graded_isPointed (G : ℕ → Submodule K C)
    (hGtop : ⨆ n : ℕ, G n = ⊤)
    (hG0 : G 0 ≤
      (TauCeti.Subcoalgebra.groupLikeSetSpan (Set.univ : Set (GroupLike K C))).toSubmodule)
    (hGcomul : ∀ (n : ℕ) {c : C}, c ∈ G n →
      Coalgebra.comul (R := K) c ∈
        ∑ ij ∈ Finset.antidiagonal n,
          LinearMap.range (TensorProduct.mapIncl (G ij.1) (G ij.2))) :
    Coalgebra.IsPointed K C :=
  Coalgebra.IsPointed.of_graded G hGtop hG0 hGcomul

/-- Example (4): every path coalgebra of a quiver is pointed and coradically graded
(Section 1, Example (4)). -/
theorem example_pathCoalgebra_isPointed_and_coradicallyGraded
    (V : Type w) [Quiver.{z} V] :
    Coalgebra.IsPointed K (Quiver.PathCoalgebra K V) ∧
      ∀ n : ℕ,
        (Coalgebra.coradicalFiltration K (Quiver.PathCoalgebra K V) n).toSubmodule =
          Quiver.PathCoalgebra.lengthFiltration K V n :=
  ⟨Quiver.PathCoalgebra.isPointed K V,
    Quiver.PathCoalgebra.coradicalFiltration_eq_lengthFiltration K V⟩

/-- Proposition `\label{15}` (Chin–Montgomery embedding): every pointed coalgebra over a field `K`
is isomorphic to an admissible subcoalgebra of the path coalgebra of some quiver
(Section 1, Proposition `\label{15}`). -/
theorem prop15_admissible_pathCoalgebra_iso (hC : Coalgebra.IsPointed K C) :
    ∃ (Q : Quiver.{v} (GroupLike K C))
      (D : @TauCeti.Subcoalgebra K (@Quiver.PathCoalgebra K _ _ Q) _ _ _ _),
      @Quiver.PathCoalgebra.IsAdmissibleSubcoalgebra K (GroupLike K C) _ Q D ∧
        Nonempty (C ≃ₗc[K] D) := by
  obtain ⟨Q, F, hFinj, hFadm⟩ :=
    Quiver.PathCoalgebra.exists_admissible_pathCoalgebra_embedding (K := K) (C := C) hC
  let _ : Quiver.{v} (GroupLike K C) := Q
  let D : TauCeti.Subcoalgebra K (Quiver.PathCoalgebra K (GroupLike K C)) :=
    (⊤ : TauCeti.Subcoalgebra K C).map F
  let f : C →ₗc[K] D :=
    PaperLib.CoalgHom.codRestrict F D fun c ↦
      TauCeti.Subcoalgebra.mem_map_of_mem F (TauCeti.Subcoalgebra.mem_top c)
  have hf_bij : Function.Bijective f := by
    refine ⟨fun x y hxy ↦ hFinj ?_, fun ⟨y, hy⟩ ↦ ?_⟩
    · have hval := congrArg Subtype.val hxy
      simpa [f] using hval
    · obtain ⟨c, _, rfl⟩ := TauCeti.Subcoalgebra.mem_map.mp hy
      exact ⟨c, Subtype.ext (PaperLib.CoalgHom.coe_codRestrict_apply F D _ c)⟩
  exact ⟨Q, D, hFadm, ⟨CoalgEquiv.ofBijective (f := f) hf_bij⟩⟩

end PointedExamplesAndProp15

/-! ### 1.4 Pointed coalgebras with a splitting -/

section PointedWithSplitting

namespace CoradicalSplitting

variable {K : Type u} [Field K]
variable {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]

/-- The retraction equation in `CoalgHom` form: `δ ∘ ι_{C₀} = id_{C₀}`. -/
@[simp]
theorem retract_comp (s : CoradicalSplitting K C) :
    s.δ.comp (PaperLib.Subcoalgebra.subtypeCoalgHom (Coalgebra.coradical K C)) =
      CoalgHom.id K (Coalgebra.coradical K C) := by
  apply CoalgHom.ext
  intro x
  rw [CoalgHom.comp_apply, PaperLib.Subcoalgebra.subtypeCoalgHom_apply, CoalgHom.id_apply]
  exact s.δ_coe x

/-- Every splitting `δ : C →ₗc[K] C₀` is surjective onto the coradical `C₀`. -/
theorem δ_surjective (s : CoradicalSplitting K C) : Function.Surjective s.δ :=
  fun x ↦ ⟨(x : C), s.δ_coe x⟩

/-- Construct a `CoradicalSplitting` from a direct-sum coideal complement
`C = C₀ ⊕ I` via the canonical projection `π_{C₀} : C → C₀` (Section 1, L212). -/
noncomputable def ofDirectSumCoideal (hC : Coalgebra.IsPointed K C)
    (I : Submodule K C) [I.IsCoideal]
    (hI : IsCompl (Coalgebra.coradical K C).toSubmodule I) :
    CoradicalSplitting K C := by
  let C₀ := Coalgebra.coradical K C
  let πsub : C →ₗ[K] C₀.toSubmodule := Submodule.projectionOnto C₀.toSubmodule I hI
  let π : C →ₗ[K] C₀ := (PaperLib.Subcoalgebra.toSubmoduleLinearEquiv C₀).toLinearMap ∘ₗ πsub
  have hπ_left : ∀ x : C₀, π (x : C) = x := fun x ↦ by
    apply Subtype.ext
    change (PaperLib.Subcoalgebra.toSubmoduleLinearEquiv C₀
      (πsub (⟨x.1, x.2⟩ : C₀.toSubmodule)) : C) = x.1
    rw [PaperLib.Subcoalgebra.toSubmoduleLinearEquiv_def,
      Submodule.projectionOnto_apply_left hI ⟨x.1, x.2⟩]
  have hπ_right : ∀ {i : C}, i ∈ I → π i = 0 := fun {i} hi ↦ by
    change PaperLib.Subcoalgebra.toSubmoduleLinearEquiv C₀ (πsub (⟨i, hi⟩ : I)) = 0
    rw [Submodule.projectionOnto_apply_right hI ⟨i, hi⟩, map_zero]
  have hI_le_ker : I ≤ LinearMap.ker π := fun i hi ↦ hπ_right hi
  let qmap : (C ⧸ I) →ₗ[K] C₀ := I.liftQ π hI_le_ker
  have hπ_fac : π = qmap ∘ₗ I.mkQ := (I.liftQ_mkQ π hI_le_ker).symm
  have hdecomp : ∀ c : C, ∃ (x : C₀) (i : C), i ∈ I ∧ c = (x : C) + i := fun c ↦ by
    have hmem : c ∈ C₀.toSubmodule ⊔ I := by
      rw [hI.codisjoint.eq_top]; exact Submodule.mem_top
    obtain ⟨c₀, hc₀, i, hi, rfl⟩ := Submodule.mem_sup.mp hmem
    exact ⟨⟨c₀, hc₀⟩, i, hi, rfl⟩
  refine
    { isPointed := hC
      δ :=
        { toLinearMap := π
          counit_comp := by
            ext c
            obtain ⟨x, i, hi, rfl⟩ := hdecomp c
            simp only [LinearMap.comp_apply, map_add, hπ_left, hπ_right hi, map_zero, add_zero]
            have hi0 : Coalgebra.counit (R := K) i = 0 :=
              Submodule.IsCoideal.counit_eq_zero hi
            rw [hi0, add_zero]
            have hc := CoalgHomClass.counit_comp_apply
              (PaperLib.Subcoalgebra.subtypeCoalgHom C₀) x
            rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply] at hc
            exact hc.symm
          map_comp_comul := by
            ext c
            obtain ⟨x, i, hi, rfl⟩ := hdecomp c
            simp only [LinearMap.comp_apply, map_add, hπ_left, hπ_right hi, map_zero, add_zero]
            have hleft :
                TensorProduct.map π π (Coalgebra.comul (R := K) (x : C)) =
                  Coalgebra.comul (R := K) x := by
              have hsub := CoalgHomClass.map_comp_comul_apply
                (PaperLib.Subcoalgebra.subtypeCoalgHom C₀) x
              rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply] at hsub
              rw [← hsub, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
              have hid : π ∘ₗ (PaperLib.Subcoalgebra.subtypeCoalgHom C₀ : C₀ →ₗ[K] C) =
                  LinearMap.id := by
                apply LinearMap.ext; intro y
                rw [LinearMap.comp_apply, LinearMap.id_apply]
                change π (PaperLib.Subcoalgebra.subtypeCoalgHom C₀ y) = y
                rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply]
                exact hπ_left y
              rw [hid, TensorProduct.map_id, LinearMap.id_apply]
            have hright :
                TensorProduct.map π π (Coalgebra.comul (R := K) i) = 0 := by
              rw [hπ_fac, TensorProduct.map_comp, LinearMap.comp_apply,
                Submodule.IsCoideal.map_mkQ_comul_eq_zero hi, map_zero]
            rw [hleft, hright, add_zero] }
      δ_coe := hπ_left }

/-- Evaluating `(ofDirectSumCoideal hC I hI).δ` at a vector `x ∈ C₀` returns `x`. -/
@[simp]
theorem ofDirectSumCoideal_δ_apply_coradical (hC : Coalgebra.IsPointed K C)
    (I : Submodule K C) [I.IsCoideal]
    (hI : IsCompl (Coalgebra.coradical K C).toSubmodule I)
    (x : Coalgebra.coradical K C) :
    (ofDirectSumCoideal hC I hI).δ (x : C) = x :=
  (ofDirectSumCoideal hC I hI).δ_coe x

/-- Evaluating `(ofDirectSumCoideal hC I hI).δ` at a vector `i ∈ I` returns `0`. -/
@[simp]
theorem ofDirectSumCoideal_δ_apply_coideal (hC : Coalgebra.IsPointed K C)
    (I : Submodule K C) [I.IsCoideal]
    (hI : IsCompl (Coalgebra.coradical K C).toSubmodule I)
    {i : C} (hi : i ∈ I) :
    (ofDirectSumCoideal hC I hI).δ i = 0 := by
  change PaperLib.Subcoalgebra.toSubmoduleLinearEquiv (Coalgebra.coradical K C)
    (Submodule.projectionOnto (Coalgebra.coradical K C).toSubmodule I hI (⟨i, hi⟩ : I)) = 0
  rw [Submodule.projectionOnto_apply_right hI ⟨i, hi⟩, map_zero]

/-- Round-trip: the kernel coideal of `ofDirectSumCoideal hC I hI` recovers `I`. -/
@[simp]
theorem coideal_ofDirectSumCoideal (hC : Coalgebra.IsPointed K C)
    (I : Submodule K C) [I.IsCoideal]
    (hI : IsCompl (Coalgebra.coradical K C).toSubmodule I) :
    (ofDirectSumCoideal hC I hI).coideal = I := by
  ext c
  rw [mem_coideal_iff]
  constructor
  · intro hc0
    have hmem : c ∈ (Coalgebra.coradical K C).toSubmodule ⊔ I := by
      rw [hI.codisjoint.eq_top]; exact Submodule.mem_top
    obtain ⟨c₀, hc₀, i, hi, rfl⟩ := Submodule.mem_sup.mp hmem
    let x : Coalgebra.coradical K C := ⟨c₀, hc₀⟩
    have hsum : (ofDirectSumCoideal hC I hI).δ ((x : C) + i) = x := by
      rw [map_add, ofDirectSumCoideal_δ_apply_coradical,
        ofDirectSumCoideal_δ_apply_coideal _ _ _ hi, add_zero]
    have hx0 : x = 0 := hsum.symm.trans hc0
    have hc₀0 : c₀ = 0 := congrArg Subtype.val hx0
    simpa [hc₀0] using hi
  · intro hi
    exact ofDirectSumCoideal_δ_apply_coideal hC I hI hi

/-- Round-trip: rebuilding a splitting from its kernel coideal `s.coideal` recovers `s`. -/
@[simp]
theorem ofDirectSumCoideal_coideal (s : CoradicalSplitting K C) :
    ofDirectSumCoideal s.isPointed s.coideal s.isCompl_coradical_coideal = s := by
  apply CoradicalSplitting.ext
  apply CoalgHom.ext
  intro c
  have hmem : c ∈ (Coalgebra.coradical K C).toSubmodule ⊔ s.coideal := by
    rw [s.isCompl_coradical_coideal.codisjoint.eq_top]; exact Submodule.mem_top
  obtain ⟨c₀, hc₀, i, hi, rfl⟩ := Submodule.mem_sup.mp hmem
  let x : Coalgebra.coradical K C := ⟨c₀, hc₀⟩
  change (ofDirectSumCoideal s.isPointed s.coideal s.isCompl_coradical_coideal).δ ((x : C) + i) =
    s.δ ((x : C) + i)
  rw [map_add, map_add, ofDirectSumCoideal_δ_apply_coradical,
    ofDirectSumCoideal_δ_apply_coideal _ _ _ hi, s.δ_coe x, s.mem_coideal_iff.mp hi]

/-- Bijection between splittings `δ : C →ₗc[K] C₀` of a pointed coalgebra `C` and coideal
complements `I` satisfying `C = C₀ ⊕ I` (Section 1, L212). -/
noncomputable def equivCoidealCompl (hC : Coalgebra.IsPointed K C) :
    CoradicalSplitting K C ≃
      { I : Submodule K C //
          I.IsCoideal ∧ IsCompl (Coalgebra.coradical K C).toSubmodule I } where
  toFun s := ⟨s.coideal, s.isCoideal_coideal, s.isCompl_coradical_coideal⟩
  invFun I :=
    let _ := I.2.1
    ofDirectSumCoideal hC I.1 I.2.2
  left_inv s := by
    dsimp only
    exact ofDirectSumCoideal_coideal s
  right_inv I := by
    dsimp only
    apply Subtype.ext
    let _ := I.2.1
    exact coideal_ofDirectSumCoideal hC I.1 I.2.2

@[simp]
theorem equivCoidealCompl_apply (hC : Coalgebra.IsPointed K C)
    (s : CoradicalSplitting K C) :
    (equivCoidealCompl hC s).1 = s.coideal := (rfl)

@[simp]
theorem equivCoidealCompl_symm_apply (hC : Coalgebra.IsPointed K C)
    (I : { I : Submodule K C //
      I.IsCoideal ∧ IsCompl (Coalgebra.coradical K C).toSubmodule I }) :
    let _ := I.2.1
    (equivCoidealCompl hC).symm I = ofDirectSumCoideal hC I.1 I.2.2 := (rfl)

end CoradicalSplitting

/-- Existence of a coradical splitting: every pointed coalgebra over a field `K` admits a
`CoradicalSplitting` (Section 1, L201). -/
theorem exists_pointedCoalgebraWithSplitting {K : Type u} [Field K]
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    (hC : Coalgebra.IsPointed K C) :
    Nonempty (CoradicalSplitting K C) := by
  obtain ⟨δ, hδ⟩ := hC.exists_coradical_retraction
  refine ⟨⟨hC, δ, fun x ↦ ?_⟩⟩
  have hx := DFunLike.congr_fun hδ x
  simpa [CoalgHom.comp_apply, PaperLib.Subcoalgebra.subtypeCoalgHom_apply] using hx

private def lineZero : TauCeti.LineQuiver 2 :=
  TauCeti.DoubledQuiver.OrientedQuiver.vertexEquiv (SimpleGraph.pathGraph 2)
    (TauCeti.DoubledQuiver.Orientation.ofLinearOrder _) 0

private def lineOne : TauCeti.LineQuiver 2 :=
  TauCeti.DoubledQuiver.OrientedQuiver.vertexEquiv (SimpleGraph.pathGraph 2)
    (TauCeti.DoubledQuiver.Orientation.ofLinearOrder _) 1

private theorem lineZero_ne_lineOne : lineZero ≠ lineOne := by
  intro h
  have h' := congrArg
    (TauCeti.DoubledQuiver.OrientedQuiver.vertexEquiv (SimpleGraph.pathGraph 2)
      (TauCeti.DoubledQuiver.Orientation.ofLinearOrder _)).symm h
  simp [lineZero, lineOne] at h'

private theorem nonempty_hom_lineZero_lineOne : Nonempty (lineZero ⟶ lineOne) := by
  rw [TauCeti.LineQuiver.nonempty_hom_iff]
  simp [lineZero, lineOne]

private theorem lineQuiver_two_path_length_le_one {a b : TauCeti.LineQuiver 2}
    (p : Quiver.Path a b) : p.length ≤ 1 := by
  cases p with
  | nil => simp
  | @cons c _ q e =>
    cases q with
    | nil => simp
    | @cons d _ r e₁ =>
      have h1 := TauCeti.LineQuiver.index_add_one_eq e₁
      have h2 := TauCeti.LineQuiver.index_add_one_eq e
      have hlt : ((TauCeti.DoubledQuiver.OrientedQuiver.vertexEquiv
          (SimpleGraph.pathGraph 2)
          (TauCeti.DoubledQuiver.Orientation.ofLinearOrder _)).symm b : Fin 2).val < 2 :=
        ((TauCeti.DoubledQuiver.OrientedQuiver.vertexEquiv
          (SimpleGraph.pathGraph 2)
          (TauCeti.DoubledQuiver.Orientation.ofLinearOrder _)).symm b).isLt
      omega

/-- Helper coalgebra isomorphism between equal subcoalgebras. -/
private noncomputable def subcoalgebraCoalgEquivOfEq {K : Type u} [Field K]
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    {D₁ D₂ : TauCeti.Subcoalgebra K C} (h : D₁ = D₂) : D₁ ≃ₗc[K] D₂ := by
  subst h
  exact CoalgEquiv.refl K D₁

private theorem coe_subcoalgebraCoalgEquivOfEq {K : Type u} [Field K]
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    {D₁ D₂ : TauCeti.Subcoalgebra K C} (h : D₁ = D₂) (x : D₁) :
    (subcoalgebraCoalgEquivOfEq h x : C) = (x : C) := by
  subst h
  rfl

/-- Remark (Section 1, L207–209): the coradical splitting is extra structure, not a property of
a pointed coalgebra. Concretely, `Quiver.PathCoalgebra ℚ (TauCeti.LineQuiver 2)` admits two
distinct coradical splittings `s₁.δ ≠ s₂.δ` (with distinct kernel coideals `s₁.coideal ≠
s₂.coideal`). -/
theorem remark_splitting_not_unique_rat :
    ∃ (s₁ s₂ :
        CoradicalSplitting ℚ (Quiver.PathCoalgebra ℚ (TauCeti.LineQuiver 2))),
      s₁.δ ≠ s₂.δ ∧ s₁.coideal ≠ s₂.coideal := by
  let V := TauCeti.LineQuiver 2
  let C := Quiver.PathCoalgebra ℚ V
  have hpt : Coalgebra.IsPointed ℚ C := Quiver.PathCoalgebra.isPointed ℚ V
  have hcor : Coalgebra.coradical ℚ C = Quiver.PathCoalgebra.vertexSubcoalgebra ℚ V :=
    Quiver.PathCoalgebra.coradical_eq_vertexSubcoalgebra ℚ V
  let eCor : (V →₀ ℚ) ≃ₗc[ℚ] Coalgebra.coradical ℚ C :=
    (Quiver.PathCoalgebra.vertexEquiv ℚ V).trans (subcoalgebraCoalgEquivOfEq hcor.symm)
  have heCor_coe : ∀ f : V →₀ ℚ,
      (eCor f : C) = Quiver.PathCoalgebra.vertexIncl ℚ V f := fun f ↦ by
    change (subcoalgebraCoalgEquivOfEq hcor.symm (Quiver.PathCoalgebra.vertexEquiv ℚ V f) : C) =
      Quiver.PathCoalgebra.vertexIncl ℚ V f
    rw [coe_subcoalgebraCoalgEquivOfEq, Quiver.PathCoalgebra.coe_vertexEquiv_apply]
  have heCor_single : ∀ v : V,
      (eCor (Finsupp.single v 1) : C) = Quiver.PathCoalgebra.ofVertex ℚ v := fun v ↦ by
    rw [heCor_coe, Quiver.PathCoalgebra.vertexIncl_single, one_smul]
  -- First splitting: canonical projection killing arrows.
  let δ₁ : C →ₗc[ℚ] Coalgebra.coradical ℚ C :=
    eCor.toCoalgHom.comp (Quiver.PathCoalgebra.vertexRetraction ℚ V)
  have hδ₁_ret : ∀ x : Coalgebra.coradical ℚ C, δ₁ (x : C) = x := fun x ↦ by
    apply Subtype.ext
    rw [CoalgHom.comp_apply]
    change (eCor (Quiver.PathCoalgebra.vertexRetraction ℚ V (x : C)) : C) = (x : C)
    have hxV : (x : C) ∈ Quiver.PathCoalgebra.vertexSubcoalgebra ℚ V := by
      rw [← hcor]; exact x.2
    let y : Quiver.PathCoalgebra.vertexSubcoalgebra ℚ V := ⟨(x : C), hxV⟩
    have hy : (Quiver.PathCoalgebra.vertexEquiv ℚ V).symm y =
        Quiver.PathCoalgebra.vertexRetraction ℚ V (x : C) :=
      Quiver.PathCoalgebra.vertexEquiv_symm_apply ℚ V y
    rw [← hy, heCor_coe, ← Quiver.PathCoalgebra.coe_vertexEquiv_apply,
      CoalgEquiv.apply_symm_apply]
  -- Second splitting: sends the arrow `a ⟶ b` to `ofVertex a - ofVertex b`.
  let f₂ : C →ₗ[ℚ] (V →₀ ℚ) :=
    (Quiver.PathCoalgebra.basis ℚ V).constr ℚ fun x ↦
      if x.2.2.length = 0 then Finsupp.single x.1 (1 : ℚ)
      else Finsupp.single x.1 (1 : ℚ) - Finsupp.single x.2.1 (1 : ℚ)
  have hf₂_path : ∀ x : TauCeti.Quiver.TotalPath V,
      f₂ (Quiver.PathCoalgebra.ofPath ℚ x) =
        if x.2.2.length = 0 then Finsupp.single x.1 (1 : ℚ)
        else Finsupp.single x.1 (1 : ℚ) - Finsupp.single x.2.1 (1 : ℚ) := fun x ↦ by
    rw [← Quiver.PathCoalgebra.basis_apply, Module.Basis.constr_basis]
  have hf₂_vertex : ∀ v : V,
      f₂ (Quiver.PathCoalgebra.ofVertex ℚ v) = Finsupp.single v (1 : ℚ) := fun v ↦ by
    rw [Quiver.PathCoalgebra.ofVertex_def, hf₂_path]
    simp
  have hf₂_arrow : ∀ {a b : V} (e : a ⟶ b),
      f₂ (Quiver.PathCoalgebra.ofArrow ℚ e) =
        Finsupp.single a (1 : ℚ) - Finsupp.single b (1 : ℚ) := fun {a b} e ↦ by
    rw [Quiver.PathCoalgebra.ofArrow_def, hf₂_path]
    simp
  let r₂ : C →ₗc[ℚ] (V →₀ ℚ) :=
    { toLinearMap := f₂
      counit_comp := by
        apply (Quiver.PathCoalgebra.basis ℚ V).ext
        intro x
        rw [LinearMap.comp_apply, Quiver.PathCoalgebra.basis_apply, hf₂_path,
          Quiver.PathCoalgebra.counit_ofPath]
        split_ifs with h0
        · exact (Finsupp.isGroupLikeElem_single_one ℚ x.1).1
        · rw [map_sub, (Finsupp.isGroupLikeElem_single_one ℚ x.1).1,
            (Finsupp.isGroupLikeElem_single_one ℚ x.2.1).1, sub_self]
      map_comp_comul := by
        apply (Quiver.PathCoalgebra.basis ℚ V).ext
        rintro ⟨a, b, p⟩
        rw [LinearMap.comp_apply, LinearMap.comp_apply, Quiver.PathCoalgebra.basis_apply]
        cases p with
        | nil =>
          change TensorProduct.map f₂ f₂ (Coalgebra.comul (R := ℚ)
              (Quiver.PathCoalgebra.ofVertex ℚ a)) =
            Coalgebra.comul (R := ℚ) (f₂ (Quiver.PathCoalgebra.ofVertex ℚ a))
          rw [Quiver.PathCoalgebra.comul_ofVertex, TensorProduct.map_tmul, hf₂_vertex,
            (Finsupp.isGroupLikeElem_single_one ℚ a).2]
        | @cons c _ q e =>
          cases q with
          | nil =>
            change TensorProduct.map f₂ f₂ (Coalgebra.comul (R := ℚ)
                (Quiver.PathCoalgebra.ofArrow ℚ e)) =
              Coalgebra.comul (R := ℚ) (f₂ (Quiver.PathCoalgebra.ofArrow ℚ e))
            rw [Quiver.PathCoalgebra.comul_ofArrow, map_add, TensorProduct.map_tmul,
              TensorProduct.map_tmul, hf₂_vertex, hf₂_vertex, hf₂_arrow, map_sub,
              (Finsupp.isGroupLikeElem_single_one ℚ a).2,
              (Finsupp.isGroupLikeElem_single_one ℚ b).2,
              TensorProduct.tmul_sub, TensorProduct.sub_tmul]
            abel
          | @cons d _ r e₁ =>
            exfalso
            have hle := lineQuiver_two_path_length_le_one ((r.cons e₁).cons e)
            simp at hle }
  let δ₂ : C →ₗc[ℚ] Coalgebra.coradical ℚ C := eCor.toCoalgHom.comp r₂
  have hδ₂_ret : ∀ x : Coalgebra.coradical ℚ C, δ₂ (x : C) = x := fun x ↦ by
    have hxV : (x : C) ∈ Quiver.PathCoalgebra.vertexSubcoalgebra ℚ V := by
      rw [← hcor]; exact x.2
    let y : Quiver.PathCoalgebra.vertexSubcoalgebra ℚ V := ⟨(x : C), hxV⟩
    let g : V →₀ ℚ := (Quiver.PathCoalgebra.vertexEquiv ℚ V).symm y
    have hgx : (x : C) = Quiver.PathCoalgebra.vertexIncl ℚ V g := by
      have h1 := Quiver.PathCoalgebra.coe_vertexEquiv_apply ℚ V g
      have h2 : Quiver.PathCoalgebra.vertexEquiv ℚ V g = y :=
        CoalgEquiv.apply_symm_apply _ y
      rw [h2] at h1
      exact h1
    have hr₂_incl : r₂.comp (Quiver.PathCoalgebra.vertexIncl ℚ V) = CoalgHom.id ℚ (V →₀ ℚ) := by
      apply Finsupp.coalgHom_ext_single
      intro v
      rw [CoalgHom.comp_apply, Quiver.PathCoalgebra.vertexIncl_single, one_smul, CoalgHom.id_apply]
      exact hf₂_vertex v
    apply Subtype.ext
    rw [CoalgHom.comp_apply, hgx]
    have hrg : r₂ (Quiver.PathCoalgebra.vertexIncl ℚ V g) = g :=
      DFunLike.congr_fun hr₂_incl g
    rw [hrg]
    change (eCor g : C) = Quiver.PathCoalgebra.vertexIncl ℚ V g
    exact heCor_coe g
  let s₁ : CoradicalSplitting ℚ C := ⟨hpt, δ₁, hδ₁_ret⟩
  let s₂ : CoradicalSplitting ℚ C := ⟨hpt, δ₂, hδ₂_ret⟩
  obtain ⟨e⟩ := nonempty_hom_lineZero_lineOne
  have hδ₁_e : (s₁.δ (Quiver.PathCoalgebra.ofArrow ℚ e) : C) = 0 := by
    change (eCor (Quiver.PathCoalgebra.vertexRetraction ℚ V
      (Quiver.PathCoalgebra.ofArrow ℚ e)) : C) = 0
    rw [Quiver.PathCoalgebra.vertexRetraction_ofArrow, map_zero]
    rfl
  have hδ₂_e : (s₂.δ (Quiver.PathCoalgebra.ofArrow ℚ e) : C) =
      Quiver.PathCoalgebra.ofVertex ℚ lineZero - Quiver.PathCoalgebra.ofVertex ℚ lineOne := by
    change (eCor (r₂ (Quiver.PathCoalgebra.ofArrow ℚ e)) : C) = _
    have hr : r₂ (Quiver.PathCoalgebra.ofArrow ℚ e) =
        Finsupp.single lineZero 1 - Finsupp.single lineOne 1 := hf₂_arrow e
    rw [hr, map_sub, AddSubgroupClass.coe_sub, heCor_single, heCor_single]
  have hne_val : Quiver.PathCoalgebra.ofVertex ℚ lineZero -
      Quiver.PathCoalgebra.ofVertex ℚ lineOne ≠ (0 : C) := by
    intro h0
    have heq : Quiver.PathCoalgebra.ofVertex ℚ lineZero =
        Quiver.PathCoalgebra.ofVertex ℚ lineOne := sub_eq_zero.mp h0
    rw [Quiver.PathCoalgebra.ofVertex_def, Quiver.PathCoalgebra.ofVertex_def] at heq
    have hinj := Quiver.PathCoalgebra.ofPath_injective (R := ℚ) (V := V) heq
    exact lineZero_ne_lineOne (congrArg Sigma.fst hinj)
  have hδ_ne : s₁.δ ≠ s₂.δ := by
    intro hEq
    have hval := congrArg (fun f : C →ₗc[ℚ] Coalgebra.coradical ℚ C ↦
      (f (Quiver.PathCoalgebra.ofArrow ℚ e) : C)) hEq
    rw [hδ₁_e, hδ₂_e] at hval
    exact hne_val hval.symm
  have hcoideal_ne : s₁.coideal ≠ s₂.coideal := by
    intro hEq
    have hmem₁ : Quiver.PathCoalgebra.ofArrow ℚ e ∈ s₁.coideal := by
      rw [CoradicalSplitting.mem_coideal_iff]
      exact Subtype.ext hδ₁_e
    rw [hEq, CoradicalSplitting.mem_coideal_iff] at hmem₁
    have hval := congrArg Subtype.val hmem₁
    rw [hδ₂_e] at hval
    exact hne_val hval
  exact ⟨s₁, s₂, hδ_ne, hcoideal_ne⟩

end PointedWithSplitting

/-! ### 1.5 Surjective homomorphisms, limits/colimits, and the category `PointedCoalgCat K` -/

section SurjectiveAndLattice

variable {K : Type u} [Field K]

/-- Lemma (Section 1, L218), part 1: the image of a coideal under any coalgebra homomorphism
(in particular, any surjective coalgebra homomorphism) is a coideal. -/
theorem lemma_isCoideal_map
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    {D : Type w} [AddCommGroup D] [Module K D] [Coalgebra K D]
    (f : C →ₗc[K] D) (I : Submodule K C) [I.IsCoideal] :
    (I.map f.toLinearMap).IsCoideal :=
  CoalgHom.isCoideal_map f I

/-- Lemma (Section 1, L219), part 2: if `f : C →ₗc[K] D` is a surjective coalgebra homomorphism
and `C` is pointed, then `D` is pointed and `f(C₀) = D₀`. -/
theorem lemma_surjective_pointed_and_coradical_map
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    {D : Type w} [AddCommGroup D] [Module K D] [Coalgebra K D]
    (hC : Coalgebra.IsPointed K C) {f : C →ₗc[K] D} (hf : Function.Surjective f) :
    Coalgebra.IsPointed K D ∧ (Coalgebra.coradical K C).map f = Coalgebra.coradical K D :=
  ⟨hC.of_surjective hf, (Coalgebra.coradical_eq_map_of_surjective_of_isPointed hC hf).symm⟩

/-- Every subcoalgebra of a pointed coalgebra is pointed (used in Theorem (1), Section 1, L240). -/
theorem subcoalgebra_isPointed
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    (hC : Coalgebra.IsPointed K C) (E : TauCeti.Subcoalgebra K C) :
    Coalgebra.IsPointed K E :=
  hC.subcoalgebra E

/-- Theorem (Section 1, L233), part 1 (lattice form): every pointed coalgebra is the directed
supremum of its finite-dimensional pointed subcoalgebras. -/
theorem pointed_sSup_finiteDimensional_eq_top
    {C : Type v} [AddCommGroup C] [Module K C] [Coalgebra K C]
    (hC : Coalgebra.IsPointed K C) :
    sSup {E : TauCeti.Subcoalgebra K C |
        FiniteDimensional K E.toSubmodule ∧ Coalgebra.IsPointed K E} = ⊤ ∧
      DirectedOn (· ≤ ·)
        {E : TauCeti.Subcoalgebra K C |
          FiniteDimensional K E.toSubmodule ∧ Coalgebra.IsPointed K E} :=
  ⟨Coalgebra.sSup_finiteDimensional_pointedSubcoalgebras_eq_top hC,
    Coalgebra.directedOn_finiteDimensional_pointedSubcoalgebras hC⟩

/-- Inclusion coalgebra homomorphism `E₁ →ₗc[K] E₂` induced by `E₁ ≤ E₂`. -/
private noncomputable def subcoalgebraIncl {C : Type v}
    [AddCommGroup C] [Module K C] [Coalgebra K C]
    {E₁ E₂ : TauCeti.Subcoalgebra K C} (h : E₁ ≤ E₂) : E₁ →ₗc[K] E₂ :=
  PaperLib.CoalgHom.codRestrict (PaperLib.Subcoalgebra.subtypeCoalgHom E₁) E₂ fun x ↦ by
    rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply]
    exact h x.2

private theorem coe_subcoalgebraIncl {C : Type v}
    [AddCommGroup C] [Module K C] [Coalgebra K C]
    {E₁ E₂ : TauCeti.Subcoalgebra K C} (h : E₁ ≤ E₂) (x : E₁) :
    (subcoalgebraIncl h x : C) = (x : C) :=
  (PaperLib.CoalgHom.coe_codRestrict_apply
    (PaperLib.Subcoalgebra.subtypeCoalgHom E₁) E₂ _ x).trans
    (PaperLib.Subcoalgebra.subtypeCoalgHom_apply E₁ x)

end SurjectiveAndLattice

section CategoricalLimits

variable (K : Type u) [Field K]

/-- Lemma (Section 1, L220), part 3: the category `CoalgCat.{v, u} K` of coalgebras over a field `K`
is complete and cocomplete (has all small limits and small colimits). -/
theorem lemma_coalgCat_bicomplete :
    Nonempty (HasLimits (CoalgCat.{v, u} K)) ∧ Nonempty (HasColimits (CoalgCat.{v, u} K)) := by
  open scoped CoalgCat in
  exact ⟨⟨inferInstance⟩, ⟨inferInstance⟩⟩

/-- Index poset of finite-dimensional pointed subcoalgebras of a pointed coalgebra `X`. -/
abbrev FinDimPointedSubcoalgebra (X : Coalgebra.PointedCoalgCat.{u, v} K) : Type v :=
  { E : TauCeti.Subcoalgebra K X //
      FiniteDimensional K E.toSubmodule ∧ Coalgebra.IsPointed K E }

/-- Every element of a pointed coalgebra `X` lies in some finite-dimensional pointed
subcoalgebra of `X`. -/
theorem exists_mem_finDimPointedSubcoalgebra
    (X : Coalgebra.PointedCoalgCat.{u, v} K) (x : X) :
    ∃ E : FinDimPointedSubcoalgebra K X, x ∈ E.1 := by
  obtain ⟨E, hEfin, hxE⟩ :=
    TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem (k := K) (C := (X : Type v)) x
  exact ⟨⟨E, hEfin, X.isPointed.subcoalgebra E⟩, hxE⟩

/-- The poset of finite-dimensional pointed subcoalgebras of `X` is a filtered category. -/
theorem isFiltered_finDimPointedSubcoalgebra (X : Coalgebra.PointedCoalgCat.{u, v} K) :
    IsFiltered (FinDimPointedSubcoalgebra K X) := by
  have hdir := Coalgebra.directedOn_finiteDimensional_pointedSubcoalgebras X.isPointed
  have _ : IsFilteredOrEmpty (FinDimPointedSubcoalgebra K X) :=
    { cocone_objs := fun E₁ E₂ ↦ by
        obtain ⟨E₃, hE₃, h1, h2⟩ := hdir E₁.1 E₁.2 E₂.1 E₂.2
        exact ⟨⟨E₃, hE₃⟩, homOfLE h1, homOfLE h2, trivial⟩
      cocone_maps := fun _ E₂ _ _ ↦ ⟨E₂, 𝟙 E₂, Subsingleton.elim _ _⟩ }
  obtain ⟨E₀, _⟩ := exists_mem_finDimPointedSubcoalgebra K X (0 : X)
  have _ : Nonempty (FinDimPointedSubcoalgebra K X) := ⟨E₀⟩
  exact IsFiltered.mk

/-- The filtered diagram of finite-dimensional pointed subcoalgebras of `X` in
`Coalgebra.PointedCoalgCat.{u, v} K`. -/
noncomputable def finDimPointedDiagram (X : Coalgebra.PointedCoalgCat.{u, v} K) :
    FinDimPointedSubcoalgebra K X ⥤ Coalgebra.PointedCoalgCat.{u, v} K where
  obj E := Coalgebra.PointedCoalgCat.of K E.1 E.2.2
  map {E₁ E₂} h := Coalgebra.PointedCoalgCat.ofHom K (subcoalgebraIncl (leOfHom h))
  map_id E := by
    apply Coalgebra.PointedCoalgCat.hom_ext
    apply CoalgCat.hom_ext
    apply CoalgHom.ext
    intro (x : E.1)
    apply Subtype.ext
    change (subcoalgebraIncl (le_refl E.1) x : X) = (x : X)
    exact coe_subcoalgebraIncl (le_refl E.1) x
  map_comp {E₁ E₂ E₃} f g := by
    apply Coalgebra.PointedCoalgCat.hom_ext
    apply CoalgCat.hom_ext
    apply CoalgHom.ext
    intro (x : E₁.1)
    apply Subtype.ext
    change (subcoalgebraIncl (leOfHom (f ≫ g)) x : X) =
      (subcoalgebraIncl (leOfHom g) (subcoalgebraIncl (leOfHom f) x) : X)
    rw [coe_subcoalgebraIncl, coe_subcoalgebraIncl, coe_subcoalgebraIncl]

/-- The canonical cocone with vertex `X` over `finDimPointedDiagram K X`. -/
noncomputable def finDimPointedCocone (X : Coalgebra.PointedCoalgCat.{u, v} K) :
    Cocone (finDimPointedDiagram K X) where
  pt := X
  ι :=
    { app := fun E ↦ Coalgebra.PointedCoalgCat.ofHom K (PaperLib.Subcoalgebra.subtypeCoalgHom E.1)
      naturality := fun {E₁ E₂} h ↦ by
        apply Coalgebra.PointedCoalgCat.hom_ext
        apply CoalgCat.hom_ext
        apply CoalgHom.ext
        intro (x : E₁.1)
        change PaperLib.Subcoalgebra.subtypeCoalgHom E₂.1 (subcoalgebraIncl (leOfHom h) x) =
          PaperLib.Subcoalgebra.subtypeCoalgHom E₁.1 x
        rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply,
          PaperLib.Subcoalgebra.subtypeCoalgHom_apply]
        exact coe_subcoalgebraIncl (leOfHom h) x }

/-- Underlying `CoalgHom` of the `E`-component of a cocone `s` over `finDimPointedDiagram K X`. -/
private noncomputable def coconeHom {X : Coalgebra.PointedCoalgCat.{u, v} K}
    (s : Cocone (finDimPointedDiagram K X)) (E : FinDimPointedSubcoalgebra K X) :
    (E.1 : Type v) →ₗc[K] (s.pt : Type v) :=
  (s.ι.app E).toCoalgCatHom.toCoalgHom

private theorem coconeHom_le {X : Coalgebra.PointedCoalgCat.{u, v} K}
    (s : Cocone (finDimPointedDiagram K X))
    {E₁ E₂ : FinDimPointedSubcoalgebra K X} (hle : E₁ ≤ E₂)
    (x : X) (hx : x ∈ E₁.1) :
    coconeHom K s E₁ ⟨x, hx⟩ = coconeHom K s E₂ ⟨x, hle hx⟩ := by
  have hw := s.w (homOfLE hle)
  have happ : coconeHom K s E₂ (subcoalgebraIncl hle ⟨x, hx⟩) = coconeHom K s E₁ ⟨x, hx⟩ :=
    congrArg (fun f : (finDimPointedDiagram K X).obj E₁ ⟶ s.pt ↦
      f.toCoalgCatHom.toCoalgHom ⟨x, hx⟩) hw
  have hsub : subcoalgebraIncl hle ⟨x, hx⟩ = ⟨x, hle hx⟩ := by
    apply Subtype.ext
    exact coe_subcoalgebraIncl hle ⟨x, hx⟩
  exact happ.symm.trans (congrArg (coconeHom K s E₂) hsub)

/-- Theorem (Section 1, L233), part 1 (categorical form): every pointed coalgebra `X` is the
filtered colimit in `PointedCoalgCat.{u, v} K` of its finite-dimensional pointed subcoalgebras. -/
noncomputable def theoremPointedIsColimitFinDimPointed
    (X : Coalgebra.PointedCoalgCat.{u, v} K) :
    IsColimit (finDimPointedCocone K X) := by
  have hdir := Coalgebra.directedOn_finiteDimensional_pointedSubcoalgebras X.isPointed
  have hcompat : ∀ (s : Cocone (finDimPointedDiagram K X))
      (E₁ E₂ : FinDimPointedSubcoalgebra K X) (x : X) (h₁ : x ∈ E₁.1) (h₂ : x ∈ E₂.1),
      coconeHom K s E₁ ⟨x, h₁⟩ = coconeHom K s E₂ ⟨x, h₂⟩ := fun s E₁ E₂ x h₁ h₂ ↦ by
    obtain ⟨E₃, hE₃, hle₁, hle₂⟩ := hdir E₁.1 E₁.2 E₂.1 E₂.2
    let E₃' : FinDimPointedSubcoalgebra K X := ⟨E₃, hE₃⟩
    exact (coconeHom_le K s (E₂ := E₃') hle₁ x h₁).trans
      (coconeHom_le K s (E₂ := E₃') hle₂ x h₂).symm
  let descFun (s : Cocone (finDimPointedDiagram K X)) (x : X) : s.pt :=
    let E := (exists_mem_finDimPointedSubcoalgebra K X x).choose
    let hx := (exists_mem_finDimPointedSubcoalgebra K X x).choose_spec
    coconeHom K s E ⟨x, hx⟩
  have hdesc_eq : ∀ (s : Cocone (finDimPointedDiagram K X))
      (E : FinDimPointedSubcoalgebra K X) (x : X) (hx : x ∈ E.1),
      descFun s x = coconeHom K s E ⟨x, hx⟩ := fun s E x hx ↦
    hcompat s _ E x _ hx
  let descLin (s : Cocone (finDimPointedDiagram K X)) : (X : Type v) →ₗ[K] (s.pt : Type v) :=
    { toFun := descFun s
      map_add' := fun x y ↦ by
        obtain ⟨E₁, hx₁⟩ := exists_mem_finDimPointedSubcoalgebra K X x
        obtain ⟨E₂, hy₂⟩ := exists_mem_finDimPointedSubcoalgebra K X y
        obtain ⟨E₃, hE₃, hle₁, hle₂⟩ := hdir E₁.1 E₁.2 E₂.1 E₂.2
        let E₃' : FinDimPointedSubcoalgebra K X := ⟨E₃, hE₃⟩
        have hx₃ : x ∈ E₃'.1 := hle₁ hx₁
        have hy₃ : y ∈ E₃'.1 := hle₂ hy₂
        rw [hdesc_eq s E₃' (x + y) (add_mem hx₃ hy₃),
          hdesc_eq s E₃' x hx₃, hdesc_eq s E₃' y hy₃]
        exact map_add (coconeHom K s E₃') ⟨x, hx₃⟩ ⟨y, hy₃⟩
      map_smul' := fun r x ↦ by
        obtain ⟨E, hx⟩ := exists_mem_finDimPointedSubcoalgebra K X x
        rw [hdesc_eq s E (r • x) (SMulMemClass.smul_mem r hx), hdesc_eq s E x hx]
        exact map_smul (coconeHom K s E) r ⟨x, hx⟩ }
  let descHom (s : Cocone (finDimPointedDiagram K X)) : (X : Type v) →ₗc[K] (s.pt : Type v) :=
    { toLinearMap := descLin s
      counit_comp := by
        ext x
        obtain ⟨E, hx⟩ := exists_mem_finDimPointedSubcoalgebra K X x
        change Coalgebra.counit (R := K) (descFun s x) = Coalgebra.counit (R := K) x
        rw [hdesc_eq s E x hx, CoalgHomClass.counit_comp_apply (coconeHom K s E) ⟨x, hx⟩]
        have hc := CoalgHomClass.counit_comp_apply
          (PaperLib.Subcoalgebra.subtypeCoalgHom E.1) ⟨x, hx⟩
        rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply] at hc
        exact hc.symm
      map_comp_comul := by
        ext x
        obtain ⟨E, hx⟩ := exists_mem_finDimPointedSubcoalgebra K X x
        have hfE : descLin s ∘ₗ (PaperLib.Subcoalgebra.subtypeCoalgHom E.1 : E.1 →ₗ[K] X) =
            (coconeHom K s E : E.1 →ₗ[K] s.pt) := by
          apply LinearMap.ext; intro ⟨y, hy⟩
          rw [LinearMap.comp_apply]
          change descFun s (PaperLib.Subcoalgebra.subtypeCoalgHom E.1 ⟨y, hy⟩) =
            coconeHom K s E ⟨y, hy⟩
          rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply]
          exact hdesc_eq s E y hy
        change TensorProduct.map (descLin s) (descLin s) (Coalgebra.comul (R := K) x) =
          Coalgebra.comul (R := K) (descFun s x)
        have hsub := (CoalgHomClass.map_comp_comul_apply
          (PaperLib.Subcoalgebra.subtypeCoalgHom E.1) ⟨x, hx⟩).symm
        rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply] at hsub
        rw [hsub, ← LinearMap.comp_apply, ← TensorProduct.map_comp, hfE, hdesc_eq s E x hx]
        exact CoalgHomClass.map_comp_comul_apply (coconeHom K s E) ⟨x, hx⟩ }
  refine
    { desc := fun s ↦ Coalgebra.PointedCoalgCat.ofHom K (descHom s)
      fac := fun s E ↦ by
        apply Coalgebra.PointedCoalgCat.hom_ext
        apply CoalgCat.hom_ext
        apply CoalgHom.ext
        intro ⟨x, hx⟩
        change descFun s (PaperLib.Subcoalgebra.subtypeCoalgHom E.1 ⟨x, hx⟩) =
          coconeHom K s E ⟨x, hx⟩
        rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply]
        exact hdesc_eq s E x hx
      uniq := fun s m hm ↦ by
        apply Coalgebra.PointedCoalgCat.hom_ext
        apply CoalgCat.hom_ext
        apply CoalgHom.ext
        intro x
        obtain ⟨E, hx⟩ := exists_mem_finDimPointedSubcoalgebra K X x
        have hE : m.toCoalgCatHom.toCoalgHom
            (PaperLib.Subcoalgebra.subtypeCoalgHom E.1 ⟨x, hx⟩) =
            coconeHom K s E ⟨x, hx⟩ :=
          congrArg (fun f : (finDimPointedDiagram K X).obj E ⟶ s.pt ↦
            f.toCoalgCatHom.toCoalgHom ⟨x, hx⟩) (hm E)
        rw [PaperLib.Subcoalgebra.subtypeCoalgHom_apply] at hE
        exact hE.trans (hdesc_eq s E x hx).symm }

/-- Theorem (Section 1, L234), part 2: the full embedding `PointedCoalgCat.{u, v} K ⥤
CoalgCat.{v, u} K` admits the coreflector `coreflector K` as a right adjoint. -/
noncomputable def theoremForgetToCoalgCatAdjunction :
    Coalgebra.PointedCoalgCat.forgetToCoalgCat.{u, v} K ⊣
      Coalgebra.PointedCoalgCat.coreflector.{u, v} K :=
  Coalgebra.PointedCoalgCat.adjunction.{u, v} K

/-- Theorem (Section 1, L235), part 3: the category `PointedCoalgCat.{u, v} K` of pointed
coalgebras over a field `K` is bicomplete (has all small limits and small colimits). -/
theorem theorem_pointedCoalgCat_bicomplete :
    Nonempty (HasLimits (Coalgebra.PointedCoalgCat.{u, v} K)) ∧
      Nonempty (HasColimits (Coalgebra.PointedCoalgCat.{u, v} K)) :=
  ⟨⟨inferInstance⟩, ⟨inferInstance⟩⟩

end CategoricalLimits

end Papers.arxiv_2301_08462

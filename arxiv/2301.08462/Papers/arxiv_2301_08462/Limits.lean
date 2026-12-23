module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Yang Mo, "The structure of simply colored
   coalgebras", arXiv:2301.08462, https://arxiv.org/abs/2301.08462. Original paper copyright (c)
   2023 the author(s), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
   provided without warranties (see https://creativecommons.org/licenses/by/4.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import Mathlib.CategoryTheory.Limits.HasLimits
public import Mathlib.CategoryTheory.Limits.Shapes.Products
public import Papers.arxiv_2301_08462.Categories
public import Papers.arxiv_2301_08462.Cofree
public import Papers.arxiv_2301_08462.Colimits

import Mathlib.CategoryTheory.Adjunction.Limits
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Small Products and Bicompleteness of Colored and Pointed Split Coalgebras

Formalization of the remaining results of Section 3.3 ("Limits and colimits",
`main.tex` L845–847 and L880–888) of Yang Mo, *The structure of
simply colored coalgebras* (`arXiv:2301.08462`), under standard Lean axioms.

## Main declarations

- `ReducedColoredCoalgCat.IsGradedReducedSubcoalgebra`: homogeneous submodules of a reduced
  colored coalgebra closed under the reduced comultiplication, closed under arbitrary suprema
  (`isGradedReducedSubcoalgebra_sSup`) and morphism ranges (`isGradedReducedSubcoalgebra_range`),
  and carrying a canonical induced `ReducedColoredCoalgebra` structure (`subStruct`).
- `ReducedColoredCoalgCat.productColoredObj`, `ReducedColoredCoalgCat.productCofreeObj`,
  `ReducedColoredCoalgCat.productBaseProj`, `ReducedColoredCoalgCat.productLocus`,
  `ReducedColoredCoalgCat.productSubmodule`, `ReducedColoredCoalgCat.productObj`,
  `ReducedColoredCoalgCat.productIncl`, `ReducedColoredCoalgCat.productProj`,
  `ReducedColoredCoalgCat.productFan`, `ReducedColoredCoalgCat.productLift`,
  `ReducedColoredCoalgCat.isLimitProductFan`, `ReducedColoredCoalgCat.instHasProducts`:
  small products in `ReducedColoredCoalgCat K` constructed inside the reduced cofree colored
  coalgebra over the graded product `⨁_{(g', g)} ∏_j {}^{g'_j} C̄_j^{g_j}`.
- `ReducedColoredCoalgCat.instHasLimits`, `SimplyColoredCoalgCat.instHasProducts`,
  `SimplyColoredCoalgCat.instHasLimits`, `PointedSplitCoalgCat.instHasProducts`,
  `PointedSplitCoalgCat.instHasLimits`: completeness of all three equivalent categories.
- `theorem_reducedColoredCoalgCat_hasCoequalizers_and_products` (`main.tex` L845–847) and
  `corollary_bicomplete` (`main.tex` L886–888): full summary theorems.
- `nontrivial_product_primRat`: non-vacuity witness over `ℚ` exhibiting two linearly independent
  elements in the categorical product of two primitive reduced colored coalgebras.

## Source correspondence

- `main.tex` (Section 3.3, L845–847, L880–888):
  - Theorem (L845–847, products part L881–883): `ReducedColoredCoalgCat.productObj`,
    `ReducedColoredCoalgCat.isLimitProductFan`, `ReducedColoredCoalgCat.instHasProducts`,
    `theorem_reducedColoredCoalgCat_hasCoequalizers_and_products`.
  - Corollary (L886–888): `PointedSplitCoalgCat.instHasLimits`,
    `SimplyColoredCoalgCat.instHasLimits`, `ReducedColoredCoalgCat.instHasLimits`,
    `corollary_bicomplete`.

## Formalization Notes

None.
-/

public section

namespace Papers.arxiv_2301_08462

open CategoryTheory CategoryTheory.Limits
open scoped TensorProduct DirectSum

universe u v

/-! ### 1. Linear-algebraic tensor injectivity and bigrading helpers over a field -/

section TensorHelpers

variable {K : Type u} [Field K]

private lemma assoc_comp_map_map_lim {M₁ M₂ M₃ N₁ N₂ N₃ : Type*}
    [AddCommGroup M₁] [AddCommGroup M₂] [AddCommGroup M₃] [AddCommGroup N₁] [AddCommGroup N₂]
    [AddCommGroup N₃] [Module K M₁] [Module K M₂] [Module K M₃] [Module K N₁] [Module K N₂]
    [Module K N₃] (f : M₁ →ₗ[K] N₁) (g : M₂ →ₗ[K] N₂) (h : M₃ →ₗ[K] N₃) :
    (TensorProduct.assoc K N₁ N₂ N₃).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map f g) h =
      TensorProduct.map f (TensorProduct.map g h) ∘ₗ
        (TensorProduct.assoc K M₁ M₂ M₃).toLinearMap := by
  apply TensorProduct.ext'; intro u c
  induction u using TensorProduct.inductionOn with
  | tmul a b => simp
  | add a b ha hb =>
      simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap] at ha hb ⊢
      rw [TensorProduct.add_tmul, map_add, map_add, map_add, map_add, ha, hb]

private lemma rTensor_comp_map_lim {M₁ M₂ N₁ N₂ P₁ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₁] [Module K M₁] [Module K M₂] [Module K N₁] [Module K N₂] [Module K P₁]
    (f : N₁ →ₗ[K] P₁) (g₁ : M₁ →ₗ[K] N₁) (g₂ : M₂ →ₗ[K] N₂) :
    f.rTensor N₂ ∘ₗ TensorProduct.map g₁ g₂ = TensorProduct.map (f ∘ₗ g₁) g₂ :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma lTensor_comp_map_lim {M₁ M₂ N₁ N₂ P₂ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₂] [Module K M₁] [Module K M₂] [Module K N₁] [Module K N₂] [Module K P₂]
    (f : N₂ →ₗ[K] P₂) (g₁ : M₁ →ₗ[K] N₁) (g₂ : M₂ →ₗ[K] N₂) :
    f.lTensor N₁ ∘ₗ TensorProduct.map g₁ g₂ = TensorProduct.map g₁ (f ∘ₗ g₂) :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma map_comp_rTensor_lim {M₁ M₂ N₁ N₂ P₁ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₁] [Module K M₁] [Module K M₂] [Module K N₁] [Module K N₂] [Module K P₁]
    (g₁ : N₁ →ₗ[K] P₁) (g₂ : M₂ →ₗ[K] N₂) (f : M₁ →ₗ[K] N₁) :
    TensorProduct.map g₁ g₂ ∘ₗ f.rTensor M₂ = TensorProduct.map (g₁ ∘ₗ f) g₂ :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma map_comp_lTensor_lim {M₁ M₂ N₁ N₂ P₂ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₂] [Module K M₁] [Module K M₂] [Module K N₁] [Module K N₂] [Module K P₂]
    (g₁ : M₁ →ₗ[K] N₁) (g₂ : N₂ →ₗ[K] P₂) (f : M₂ →ₗ[K] N₂) :
    TensorProduct.map g₁ g₂ ∘ₗ f.lTensor M₁ = TensorProduct.map g₁ (g₂ ∘ₗ f) :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma tensorProduct_map_injective {M₁ M₂ N₁ N₂ : Type*}
    [AddCommGroup M₁] [Module K M₁] [AddCommGroup M₂] [Module K M₂]
    [AddCommGroup N₁] [Module K N₁] [AddCommGroup N₂] [Module K N₂]
    {f₁ : M₁ →ₗ[K] N₁} {f₂ : M₂ →ₗ[K] N₂}
    (hf₁ : Function.Injective f₁) (hf₂ : Function.Injective f₂) :
    Function.Injective (TensorProduct.map f₁ f₂) := by
  obtain ⟨g₁, hg₁⟩ := f₁.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hf₁)
  obtain ⟨g₂, hg₂⟩ := f₂.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hf₂)
  refine Function.LeftInverse.injective (g := TensorProduct.map g₁ g₂) fun x ↦ ?_
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, hg₁, hg₂, TensorProduct.map_id,
    LinearMap.id_apply]

private lemma iterTensorMap_injective {M N : Type*}
    [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {f : M →ₗ[K] N} (hf : Function.Injective f) (n : ℕ) :
    Function.Injective (iterTensorMap f n) := by
  obtain ⟨g, hg⟩ := f.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hf)
  refine Function.LeftInverse.injective (g := iterTensorMap g n) fun x ↦ ?_
  rw [← LinearMap.comp_apply, ← iterTensorMap_comp, hg, iterTensorMap_id, LinearMap.id_apply]

private lemma tensorProduct_map_sum_left {ι M₁ M₂ N₁ N₂ : Type*}
    [AddCommGroup M₁] [Module K M₁] [AddCommGroup M₂] [Module K M₂]
    [AddCommGroup N₁] [Module K N₁] [AddCommGroup N₂] [Module K N₂]
    (s : Finset ι) (f : ι → M₁ →ₗ[K] N₁) (g : M₂ →ₗ[K] N₂) :
    TensorProduct.map (∑ i ∈ s, f i) g = ∑ i ∈ s, TensorProduct.map (f i) g := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [TensorProduct.map_zero_left]
  | insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, TensorProduct.map_add_left, ih]

private lemma tensorProduct_map_sum_right {ι M₁ M₂ N₁ N₂ : Type*}
    [AddCommGroup M₁] [Module K M₁] [AddCommGroup M₂] [Module K M₂]
    [AddCommGroup N₁] [Module K N₁] [AddCommGroup N₂] [Module K N₂]
    (s : Finset ι) (f : M₁ →ₗ[K] N₁) (g : ι → M₂ →ₗ[K] N₂) :
    TensorProduct.map f (∑ i ∈ s, g i) = ∑ i ∈ s, TensorProduct.map f (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [TensorProduct.map_zero_right]
  | insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, TensorProduct.map_add_right, ih]

end TensorHelpers

/-! ### 2. Graded reduced subcoalgebras and their induced structure -/

namespace ReducedColoredCoalgCat

section Subcoalgebras

variable {K : Type u} [Field K]

/-- A `K`-submodule `E ≤ F.carrier` is a **graded reduced subcoalgebra** of `F` if it is
homogeneous with respect to the bigrading `F.struct.grade` and closed under `F.struct.rcomul`. -/
structure IsGradedReducedSubcoalgebra (F : ReducedColoredCoalgCat.{u, v} K)
    (E : Submodule K F.carrier) : Prop where
  /-- Homogeneity: `E = ⨆_{(g', g)} (E ⊓ {}^{g'} F^g)`. -/
  graded : E = ⨆ p : F.Color × F.Color, E ⊓ F.struct.grade p.1 p.2
  /-- Closure under reduced comultiplication: `Δ̄(E) ⊆ E ⊗ E`. -/
  comul_mem : ∀ x ∈ E,
    F.struct.rcomul x ∈ LinearMap.range (TensorProduct.map E.subtype E.subtype)

/-- Any supremum (sum) of graded reduced subcoalgebras of `F` is again a graded reduced
subcoalgebra of `F`. -/
theorem isGradedReducedSubcoalgebra_sSup (F : ReducedColoredCoalgCat.{u, v} K)
    (S : Set (Submodule K F.carrier))
    (hS : ∀ E ∈ S, IsGradedReducedSubcoalgebra F E) :
    IsGradedReducedSubcoalgebra F (sSup S) where
  graded := by
    refine le_antisymm ?_ (iSup_le fun _ ↦ inf_le_left)
    refine sSup_le fun E hE ↦ ?_
    rw [(hS E hE).graded]
    refine iSup_le fun p ↦ ?_
    exact (inf_le_inf_right _ (le_sSup hE)).trans
      (le_iSup (fun q : F.Color × F.Color ↦ sSup S ⊓ F.struct.grade q.1 q.2) p)
  comul_mem := by
    have hle : sSup S ≤
        (LinearMap.range (TensorProduct.map (sSup S).subtype (sSup S).subtype)).comap
          F.struct.rcomul := by
      refine sSup_le fun E hE x hx ↦ ?_
      obtain ⟨t, ht⟩ := (hS E hE).comul_mem x hx
      let ι : E →ₗ[K] (sSup S : Submodule K F.carrier) := Submodule.inclusion (le_sSup hE)
      refine ⟨TensorProduct.map ι ι t, ?_⟩
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
      exact ht
    exact fun x hx ↦ hle hx

/-- The image of any morphism `Φ : W ⟶ F` in `ReducedColoredCoalgCat K` is a graded reduced
subcoalgebra of `F`. -/
theorem isGradedReducedSubcoalgebra_range {W F : ReducedColoredCoalgCat.{u, v} K} (Φ : W ⟶ F) :
    IsGradedReducedSubcoalgebra F (LinearMap.range Φ.toLinearMap) where
  graded := by
    refine le_antisymm ?_ (iSup_le fun _ ↦ inf_le_left)
    rintro y ⟨w, rfl⟩
    refine W.struct.grade_induction
      (motive := fun z ↦ Φ.toLinearMap z ∈
        ⨆ p : F.Color × F.Color, LinearMap.range Φ.toLinearMap ⊓ F.struct.grade p.1 p.2)
      (fun a b z hz ↦ ?_) (by simp)
      (fun z₁ z₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂) w
    exact Submodule.mem_iSup_of_mem (Φ.colorMap a, Φ.colorMap b)
      ⟨⟨z, rfl⟩, Φ.map_grade a b z hz⟩
  comul_mem := by
    rintro y ⟨w, rfl⟩
    let φ : W.carrier →ₗ[K] LinearMap.range Φ.toLinearMap := Φ.toLinearMap.rangeRestrict
    refine ⟨TensorProduct.map φ φ (W.struct.rcomul w), ?_⟩
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
    have hcomp : (LinearMap.range Φ.toLinearMap).subtype ∘ₗ φ = Φ.toLinearMap :=
      LinearMap.subtype_comp_rangeRestrict Φ.toLinearMap
    rw [hcomp]
    exact LinearMap.congr_fun Φ.map_rcomul w

/-- The `(g', g)`-bigraded piece of a submodule `D ≤ F.carrier`. -/
def subGrade (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (g' g : F.Color) : Submodule K D :=
  (F.struct.grade g' g).comap D.subtype

theorem subGrade_def (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (g' g : F.Color) :
    subGrade F D g' g = (F.struct.grade g' g).comap D.subtype := (rfl)

@[simp] theorem mem_subGrade (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (g' g : F.Color) (x : D) :
    x ∈ subGrade F D g' g ↔ (x : F.carrier) ∈ F.struct.grade g' g := Iff.rfl

private lemma iSup_subGrade (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (hD : IsGradedReducedSubcoalgebra F D) :
    (⨆ p : F.Color × F.Color, subGrade F D p.1 p.2) = ⊤ := by
  apply Submodule.map_injective_of_injective D.subtype_injective
  rw [Submodule.map_iSup, Submodule.map_top, Submodule.range_subtype]
  have hpiece : ∀ p : F.Color × F.Color,
      (subGrade F D p.1 p.2).map D.subtype = D ⊓ F.struct.grade p.1 p.2 := fun p ↦ by
    rw [subGrade_def, Submodule.map_comap_subtype, inf_comm]
  simp_rw [hpiece]
  exact hD.graded.symm

private lemma iSupIndep_subGrade (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier) :
    iSupIndep (fun p : F.Color × F.Color ↦ subGrade F D p.1 p.2) := by
  rw [iSupIndep_def]
  intro p
  rw [Submodule.disjoint_def]
  intro x hxp hxne
  have h1 : (x : F.carrier) ∈ F.struct.grade p.1 p.2 := hxp
  have h2 : (x : F.carrier) ∈ ⨆ (q : F.Color × F.Color) (_ : q ≠ p), F.struct.grade q.1 q.2 := by
    have hmap : (x : F.carrier) ∈
        (⨆ (q : F.Color × F.Color) (_ : q ≠ p), subGrade F D q.1 q.2).map D.subtype :=
      Submodule.mem_map_of_mem hxne
    rw [Submodule.map_iSup] at hmap
    have hsub :
        (⨆ q : F.Color × F.Color, (⨆ (_ : q ≠ p), subGrade F D q.1 q.2).map D.subtype) ≤
          ⨆ (q : F.Color × F.Color) (_ : q ≠ p), F.struct.grade q.1 q.2 := by
      refine iSup_le fun q ↦ ?_
      rw [Submodule.map_iSup]
      refine iSup_le fun hqp ↦ ?_
      have hle : (subGrade F D q.1 q.2).map D.subtype ≤ F.struct.grade q.1 q.2 := by
        rintro _ ⟨y, hy, rfl⟩
        exact (mem_subGrade F D q.1 q.2 y).mp hy
      exact hle.trans (le_iSup_of_le q (le_iSup_of_le hqp le_rfl))
    exact hsub hmap
  have hx0 : (x : F.carrier) = 0 :=
    (Submodule.disjoint_def.mp (iSupIndep_def.mp F.struct.iSupIndep_grade p)) _ h1 h2
  exact Subtype.ext hx0

/-- Restricted reduced comultiplication `Δ̄_D : D →ₗ[K] D ⊗[K] D` on a graded reduced subcoalgebra
`D ≤ F.carrier`. -/
noncomputable def subRcomul (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (hD : IsGradedReducedSubcoalgebra F D) : D →ₗ[K] D ⊗[K] D :=
  let ι := TensorProduct.map D.subtype D.subtype
  let e : (D ⊗[K] D) ≃ₗ[K] LinearMap.range ι :=
    LinearEquiv.ofInjective ι (tensorProduct_map_injective D.subtype_injective D.subtype_injective)
  e.symm.toLinearMap ∘ₗ
    (F.struct.rcomul ∘ₗ D.subtype).codRestrict (LinearMap.range ι) (fun x ↦ hD.comul_mem x.1 x.2)

/-- The restricted comultiplication `subRcomul F D hD` commutes with `D.subtype`. -/
theorem map_subtype_comp_subRcomul (F : ReducedColoredCoalgCat.{u, v} K)
    (D : Submodule K F.carrier) (hD : IsGradedReducedSubcoalgebra F D) :
    TensorProduct.map D.subtype D.subtype ∘ₗ subRcomul F D hD = F.struct.rcomul ∘ₗ D.subtype := by
  let ι := TensorProduct.map D.subtype D.subtype
  let e : (D ⊗[K] D) ≃ₗ[K] LinearMap.range ι :=
    LinearEquiv.ofInjective ι (tensorProduct_map_injective D.subtype_injective D.subtype_injective)
  apply LinearMap.ext; intro x
  have h1 : ι (e.symm ⟨F.struct.rcomul x.1, hD.comul_mem x.1 x.2⟩) =
      (e (e.symm ⟨F.struct.rcomul x.1, hD.comul_mem x.1 x.2⟩)).1 := rfl
  rw [LinearEquiv.apply_symm_apply] at h1
  exact h1

private lemma iterTensorMap_subtype_comp_iterMap_subRcomul (F : ReducedColoredCoalgCat.{u, v} K)
    (D : Submodule K F.carrier) (hD : IsGradedReducedSubcoalgebra F D) :
    ∀ n : ℕ,
      iterTensorMap D.subtype n ∘ₗ iterMap (subRcomul F D hD) n =
        iterMap F.struct.rcomul n ∘ₗ D.subtype
  | 0 => by simp
  | n + 1 => by
      rw [iterMap_succ, iterMap_succ, iterTensorMap_succ, ← LinearMap.comp_assoc,
        map_comp_lTensor_lim, iterTensorMap_subtype_comp_iterMap_subRcomul F D hD n,
        ← lTensor_comp_map_lim, LinearMap.comp_assoc, map_subtype_comp_subRcomul F D hD,
        ← LinearMap.comp_assoc]

private lemma subRcomul_grade (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (hD : IsGradedReducedSubcoalgebra F D) (g' g : F.Color) (x : D)
    (hx : x ∈ subGrade F D g' g) :
    subRcomul F D hD x ∈
      ⨆ s : F.Color,
        LinearMap.range (TensorProduct.map (subGrade F D g' s).subtype
          (subGrade F D s g).subtype) := by
  classical
  have hIntD : DirectSum.IsInternal (fun p : F.Color × F.Color ↦ subGrade F D p.1 p.2) :=
    (DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top _).mpr
      ⟨iSupIndep_subGrade F D, iSup_subGrade F D hD⟩
  let eD : (⨁ p : F.Color × F.Color, subGrade F D p.1 p.2) ≃ₗ[K] D :=
    LinearEquiv.ofBijective
      (DirectSum.coeLinearMap fun p : F.Color × F.Color ↦ subGrade F D p.1 p.2) hIntD
  let projD : ∀ p : F.Color × F.Color, D →ₗ[K] subGrade F D p.1 p.2 :=
    fun p ↦ DirectSum.component K (F.Color × F.Color) (fun q ↦ subGrade F D q.1 q.2) p ∘ₗ
      eD.symm.toLinearMap
  let inclProjD : (F.Color × F.Color) → D →ₗ[K] D :=
    fun p ↦ (subGrade F D p.1 p.2).subtype ∘ₗ projD p
  let eF : (⨁ p : F.Color × F.Color, F.struct.grade p.1 p.2) ≃ₗ[K] F.carrier :=
    LinearEquiv.ofBijective
      (DirectSum.coeLinearMap fun p : F.Color × F.Color ↦ F.struct.grade p.1 p.2)
      F.struct.isInternal_grade
  let projF : ∀ p : F.Color × F.Color, F.carrier →ₗ[K] F.struct.grade p.1 p.2 :=
    fun p ↦ DirectSum.component K (F.Color × F.Color) (fun q ↦ F.struct.grade q.1 q.2) p ∘ₗ
      eF.symm.toLinearMap
  let inclProjF : (F.Color × F.Color) → F.carrier →ₗ[K] F.carrier :=
    fun p ↦ (F.struct.grade p.1 p.2).subtype ∘ₗ projF p
  have heD_of : ∀ (p : F.Color × F.Color) (y : subGrade F D p.1 p.2),
      eD.symm (y : D) = DirectSum.of (fun q : F.Color × F.Color ↦ subGrade F D q.1 q.2) p y := by
    intro p y
    apply eD.injective
    rw [eD.apply_symm_apply]
    change (y : D) = DirectSum.coeLinearMap (fun q : F.Color × F.Color ↦ subGrade F D q.1 q.2)
      (DirectSum.of (fun q : F.Color × F.Color ↦ subGrade F D q.1 q.2) p y)
    simp
  have heF_of : ∀ (p : F.Color × F.Color) (z : F.struct.grade p.1 p.2),
      eF.symm (z : F.carrier) =
        DirectSum.of (fun q : F.Color × F.Color ↦ F.struct.grade q.1 q.2) p z := by
    intro p z
    apply eF.injective
    rw [eF.apply_symm_apply]
    change (z : F.carrier) =
      DirectSum.coeLinearMap (fun q : F.Color × F.Color ↦ F.struct.grade q.1 q.2)
        (DirectSum.of (fun q : F.Color × F.Color ↦ F.struct.grade q.1 q.2) p z)
    simp
  have hinclProjD_eq : ∀ (p q : F.Color × F.Color) (y : D) (hy : y ∈ subGrade F D q.1 q.2),
      inclProjD p y = if p = q then y else 0 := by
    intro p q y hy
    change (DirectSum.component K (F.Color × F.Color) (fun r ↦ subGrade F D r.1 r.2) p
      (eD.symm (⟨y, hy⟩ : subGrade F D q.1 q.2)) : D) = _
    rw [heD_of q ⟨y, hy⟩]
    by_cases h : p = q
    · subst h
      rw [← DirectSum.lof_eq_of K, DirectSum.component.of]
      simp only [↓reduceDIte, ↓reduceIte]
    · have hne : q ≠ p := fun h' ↦ h h'.symm
      rw [← DirectSum.lof_eq_of K, DirectSum.component.of]
      simp only [hne, ↓reduceDIte, h, ↓reduceIte, ZeroMemClass.coe_zero]
  have hinclProjF_eq :
      ∀ (p q : F.Color × F.Color) (z : F.carrier) (hz : z ∈ F.struct.grade q.1 q.2),
        inclProjF p z = if p = q then z else 0 := by
    intro p q z hz
    change (DirectSum.component K (F.Color × F.Color) (fun r ↦ F.struct.grade r.1 r.2) p
      (eF.symm (⟨z, hz⟩ : F.struct.grade q.1 q.2)) : F.carrier) = _
    rw [heF_of q ⟨z, hz⟩]
    by_cases h : p = q
    · subst h
      rw [← DirectSum.lof_eq_of K, DirectSum.component.of]
      simp only [↓reduceDIte, ↓reduceIte]
    · have hne : q ≠ p := fun h' ↦ h h'.symm
      rw [← DirectSum.lof_eq_of K, DirectSum.component.of]
      simp only [hne, ↓reduceDIte, h, ↓reduceIte, ZeroMemClass.coe_zero]
  have hD_ind : ∀ {motive : D → Prop},
      (∀ q : F.Color × F.Color, ∀ y ∈ subGrade F D q.1 q.2, motive y) →
      motive 0 → (∀ y₁ y₂, motive y₁ → motive y₂ → motive (y₁ + y₂)) → ∀ y : D, motive y := by
    intro motive hmem h0 hadd y
    have hy : y ∈ ⨆ q : F.Color × F.Color, subGrade F D q.1 q.2 := by
      rw [iSup_subGrade F D hD]; trivial
    exact Submodule.iSup_induction (motive := motive)
      (fun q : F.Color × F.Color ↦ subGrade F D q.1 q.2) hy hmem h0 hadd
  have hcomm : ∀ p : F.Color × F.Color, D.subtype ∘ₗ inclProjD p = inclProjF p ∘ₗ D.subtype := by
    intro p
    apply LinearMap.ext; intro y
    refine hD_ind (motive := fun z ↦ (D.subtype ∘ₗ inclProjD p) z = (inclProjF p ∘ₗ D.subtype) z)
      (fun q z hz ↦ ?_) (by simp)
      (fun z₁ z₂ h₁ h₂ ↦ by simp only [map_add, h₁, h₂]) y
    simp only [LinearMap.comp_apply, Submodule.coe_subtype]
    rw [hinclProjD_eq p q z hz, hinclProjF_eq p q z.1 hz]
    split_ifs <;> rfl
  have hsum_D : ∀ y : D, ∃ S : Finset (F.Color × F.Color),
      ∀ T : Finset (F.Color × F.Color), S ⊆ T → (∑ p ∈ T, inclProjD p) y = y := by
    intro y
    refine hD_ind (motive := fun z ↦ ∃ S : Finset (F.Color × F.Color),
        ∀ T : Finset (F.Color × F.Color), S ⊆ T → (∑ p ∈ T, inclProjD p) z = z)
      (fun q z hz ↦ ⟨{q}, fun T hT ↦ ?_⟩)
      ⟨∅, fun _ _ ↦ by simp⟩
      (fun z₁ z₂ ⟨S₁, h₁⟩ ⟨S₂, h₂⟩ ↦ ⟨S₁ ∪ S₂, fun T hT ↦ by
        rw [map_add, h₁ T (Finset.subset_union_left.trans hT),
          h₂ T (Finset.subset_union_right.trans hT)]⟩) y
    rw [LinearMap.coe_sum, Finset.sum_apply, Finset.sum_eq_single q]
    · rw [hinclProjD_eq q q z hz]; simp
    · intro p _ hpq; rw [hinclProjD_eq p q z hz]; simp only [hpq, ↓reduceIte]
    · intro hq; exact absurd (hT (Finset.mem_singleton_self q)) hq
  have hsum_T : ∀ t : D ⊗[K] D, ∃ S : Finset (F.Color × F.Color),
      ∀ T : Finset (F.Color × F.Color), S ⊆ T →
        TensorProduct.map (∑ p ∈ T, inclProjD p) (∑ q ∈ T, inclProjD q) t = t := by
    intro t
    induction t using TensorProduct.inductionOn with
    | tmul a b =>
        obtain ⟨S₁, h₁⟩ := hsum_D a
        obtain ⟨S₂, h₂⟩ := hsum_D b
        refine ⟨S₁ ∪ S₂, fun T hT ↦ ?_⟩
        rw [TensorProduct.map_tmul, h₁ T (Finset.subset_union_left.trans hT),
          h₂ T (Finset.subset_union_right.trans hT)]
    | add t₁ t₂ h₁ h₂ =>
        obtain ⟨S₁, hS₁⟩ := h₁
        obtain ⟨S₂, hS₂⟩ := h₂
        refine ⟨S₁ ∪ S₂, fun T hT ↦ ?_⟩
        rw [map_add, hS₁ T (Finset.subset_union_left.trans hT),
          hS₂ T (Finset.subset_union_right.trans hT)]
  let t : D ⊗[K] D := subRcomul F D hD x
  obtain ⟨S, hS⟩ := hsum_T t
  have ht_eq : t = ∑ p ∈ S, ∑ q ∈ S, TensorProduct.map (inclProjD p) (inclProjD q) t := by
    have h1 := (hS S Finset.Subset.rfl).symm
    rw [tensorProduct_map_sum_left] at h1
    simp_rw [tensorProduct_map_sum_right] at h1
    rw [LinearMap.coe_sum, Finset.sum_apply] at h1
    simpa only [LinearMap.coe_sum, Finset.sum_apply] using h1
  let target : Submodule K (D ⊗[K] D) :=
    ⨆ s : F.Color,
      LinearMap.range (TensorProduct.map (subGrade F D g' s).subtype (subGrade F D s g).subtype)
  change t ∈ target
  rw [ht_eq]
  refine Submodule.sum_mem target fun p _ ↦ Submodule.sum_mem target fun q _ ↦ ?_
  by_cases hmatch : p.1 = g' ∧ p.2 = q.1 ∧ q.2 = g
  · rcases p with ⟨p₁, p₂⟩
    rcases q with ⟨q₁, q₂⟩
    rcases hmatch with ⟨rfl, rfl, rfl⟩
    refine Submodule.mem_iSup_of_mem p₂ ?_
    refine ⟨TensorProduct.map (projD (p₁, p₂)) (projD (p₂, q₂)) t, ?_⟩
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
  · have hzero : TensorProduct.map (inclProjD p) (inclProjD q) t = 0 := by
      apply tensorProduct_map_injective D.subtype_injective D.subtype_injective
      rw [map_zero, ← LinearMap.comp_apply, ← TensorProduct.map_comp, hcomm p, hcomm q,
        TensorProduct.map_comp, LinearMap.comp_apply]
      have hstep : TensorProduct.map D.subtype D.subtype t = F.struct.rcomul x.1 :=
        LinearMap.congr_fun (map_subtype_comp_subRcomul F D hD) x
      rw [hstep]
      have hrf : F.struct.rcomul x.1 ∈
          ⨆ s : F.Color,
            LinearMap.range (TensorProduct.map (F.struct.grade g' s).subtype
              (F.struct.grade s g).subtype) := F.struct.rcomul_grade g' g x.1 hx
      refine Submodule.iSup_induction
        (motive := fun w ↦ TensorProduct.map (inclProjF p) (inclProjF q) w = 0)
        (fun s : F.Color ↦ LinearMap.range (TensorProduct.map (F.struct.grade g' s).subtype
          (F.struct.grade s g).subtype)) hrf ?_ (by simp)
        (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add, h₁, h₂, add_zero])
      intro s w hw
      obtain ⟨w₀, rfl⟩ := hw
      rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]
      by_cases hp : p = (g', s)
      · have hq : q ≠ (s, g) := fun hq ↦ by
          apply hmatch
          have h1 := congrArg Prod.fst hp
          have h2 := congrArg Prod.snd hp
          have h3 := congrArg Prod.fst hq
          have h4 := congrArg Prod.snd hq
          exact ⟨h1, h2.trans h3.symm, h4⟩
        have hq0 : inclProjF q ∘ₗ (F.struct.grade s g).subtype = 0 := by
          apply LinearMap.ext; intro z
          rw [LinearMap.comp_apply, Submodule.coe_subtype, LinearMap.zero_apply,
            hinclProjF_eq q (s, g) z.1 z.2]
          simp only [hq, ↓reduceIte]
        rw [hq0, TensorProduct.map_zero_right, LinearMap.zero_apply]
      · have hp0 : inclProjF p ∘ₗ (F.struct.grade g' s).subtype = 0 := by
          apply LinearMap.ext; intro z
          rw [LinearMap.comp_apply, Submodule.coe_subtype, LinearMap.zero_apply,
            hinclProjF_eq p (g', s) z.1 z.2]
          simp only [hp, ↓reduceIte]
        rw [hp0, TensorProduct.map_zero_left, LinearMap.zero_apply]
    rw [hzero]
    exact target.zero_mem

/-- Canonical `ReducedColoredCoalgebra` structure on any graded reduced subcoalgebra `D` of `F`
over a field `K`. -/
noncomputable def subStruct (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (hD : IsGradedReducedSubcoalgebra F D) : ReducedColoredCoalgebra K D F.Color where
  grade := subGrade F D
  iSup_grade := iSup_subGrade F D hD
  iSupIndep_grade := iSupIndep_subGrade F D
  rcomul := subRcomul F D hD
  coassoc := by
    let ι := D.subtype
    let ΔD := subRcomul F D hD
    apply LinearMap.ext; intro x
    apply tensorProduct_map_injective D.subtype_injective
      (tensorProduct_map_injective D.subtype_injective D.subtype_injective)
    have hL :
        TensorProduct.map ι (TensorProduct.map ι ι) ∘ₗ
            (TensorProduct.assoc K D D D).toLinearMap ∘ₗ ΔD.rTensor D ∘ₗ ΔD =
          ((TensorProduct.assoc K F.carrier F.carrier F.carrier).toLinearMap ∘ₗ
              F.struct.rcomul.rTensor F.carrier ∘ₗ F.struct.rcomul) ∘ₗ ι := by
      have h1 : TensorProduct.map (TensorProduct.map ι ι) ι ∘ₗ ΔD.rTensor D ∘ₗ ΔD =
          F.struct.rcomul.rTensor F.carrier ∘ₗ F.struct.rcomul ∘ₗ ι := by
        rw [← LinearMap.comp_assoc, map_comp_rTensor_lim, map_subtype_comp_subRcomul F D hD,
          ← rTensor_comp_map_lim, LinearMap.comp_assoc, map_subtype_comp_subRcomul F D hD]
      rw [← LinearMap.comp_assoc, ← assoc_comp_map_map_lim, LinearMap.comp_assoc, h1,
        LinearMap.comp_assoc, LinearMap.comp_assoc]
    have hR :
        TensorProduct.map ι (TensorProduct.map ι ι) ∘ₗ ΔD.lTensor D ∘ₗ ΔD =
          (F.struct.rcomul.lTensor F.carrier ∘ₗ F.struct.rcomul) ∘ₗ ι := by
      rw [← LinearMap.comp_assoc, map_comp_lTensor_lim, map_subtype_comp_subRcomul F D hD,
        ← lTensor_comp_map_lim, LinearMap.comp_assoc, map_subtype_comp_subRcomul F D hD,
        LinearMap.comp_assoc]
    have heq :
        (TensorProduct.map ι (TensorProduct.map ι ι) ∘ₗ
            (TensorProduct.assoc K D D D).toLinearMap ∘ₗ ΔD.rTensor D ∘ₗ ΔD) x =
          (TensorProduct.map ι (TensorProduct.map ι ι) ∘ₗ ΔD.lTensor D ∘ₗ ΔD) x := by
      rw [hL, hR, F.struct.coassoc]
    simpa only [LinearMap.comp_apply] using heq
  conilpotent := fun x ↦ by
    obtain ⟨n, hn⟩ := F.struct.conilpotent x.1
    refine ⟨n, iterTensorMap_injective D.subtype_injective n ?_⟩
    rw [map_zero, ← LinearMap.comp_apply,
      iterTensorMap_subtype_comp_iterMap_subRcomul F D hD n, LinearMap.comp_apply,
      Submodule.coe_subtype, hn]
  rcomul_grade := subRcomul_grade F D hD

@[simp] theorem subStruct_grade (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (hD : IsGradedReducedSubcoalgebra F D) (g' g : F.Color) :
    (subStruct F D hD).grade g' g = subGrade F D g' g := (rfl)

@[simp] theorem subStruct_rcomul (F : ReducedColoredCoalgCat.{u, v} K) (D : Submodule K F.carrier)
    (hD : IsGradedReducedSubcoalgebra F D) :
    (subStruct F D hD).rcomul = subRcomul F D hD := (rfl)

end Subcoalgebras

/-! ### 3. Small products in `ReducedColoredCoalgCat K` (`main.tex` L845–847, L881–883) -/

section Products

variable {K : Type u} [Field K]

/-- The graded product of the underlying colored vector spaces of a small family `X` of reduced
colored coalgebras. -/
noncomputable abbrev productColoredObj {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) : ColoredModCat.{u, v} K :=
  ColoredModCat.gradedProdObj (fun j ↦ (forgetReducedToColored.{u, v} K).obj (X j))

/-- The reduced cofree colored coalgebra `C̄(𝔾(∏_j C̄_j), ∏_j G_j)` over the graded product of
the underlying colored vector spaces. -/
noncomputable abbrev productCofreeObj {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) : ReducedColoredCoalgCat.{u, v} K :=
  (reducedCofreeFunctor.{u, v} K).obj (productColoredObj X)

/-- The `j`-th colored module projection `q_j = π_j ∘ counit` from `productCofreeObj X` to
`X j`. -/
noncomputable def productBaseProj {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (j : J) :
    (forgetReducedToColored.{u, v} K).obj (productCofreeObj X) ⟶
      (forgetReducedToColored.{u, v} K).obj (X j) :=
  reducedCofreeCounit (productColoredObj X) ≫
    ColoredModCat.gradedProdProj (fun i ↦ (forgetReducedToColored.{u, v} K).obj (X i)) j

theorem productBaseProj_def {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K)
    (j : J) :
    productBaseProj X j =
      reducedCofreeCounit (productColoredObj X) ≫
        ColoredModCat.gradedProdProj (fun i ↦ (forgetReducedToColored.{u, v} K).obj (X i)) j :=
  (rfl)

/-- The compatibility locus in `productCofreeObj X`: elements on which every `productBaseProj X j`
commutes with the reduced comultiplications. -/
noncomputable def productLocus {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K) :
    Submodule K (productCofreeObj X).carrier :=
  ⨅ j : J,
    let p : (productCofreeObj X).carrier →ₗ[K] (X j).carrier := (productBaseProj X j).toLinearMap
    LinearMap.ker
      (TensorProduct.map p p ∘ₗ (productCofreeObj X).struct.rcomul - (X j).struct.rcomul ∘ₗ p)

theorem mem_productLocus_iff {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K)
    {x : (productCofreeObj X).carrier} :
    x ∈ productLocus X ↔
      ∀ j : J,
        TensorProduct.map (productBaseProj X j).toLinearMap (productBaseProj X j).toLinearMap
            ((productCofreeObj X).struct.rcomul x) =
          (X j).struct.rcomul ((productBaseProj X j).toLinearMap x) := by
  simp only [productLocus, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.comp_apply, sub_eq_zero]
  rfl

/-- The largest graded reduced subcoalgebra `D` of `productCofreeObj X` contained in
`productLocus X` (`main.tex` L881). -/
noncomputable def productSubmodule {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) : Submodule K (productCofreeObj X).carrier :=
  sSup {E : Submodule K (productCofreeObj X).carrier |
    IsGradedReducedSubcoalgebra (productCofreeObj X) E ∧ E ≤ productLocus X}

theorem productSubmodule_def {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K) :
    productSubmodule X =
      sSup {E : Submodule K (productCofreeObj X).carrier |
        IsGradedReducedSubcoalgebra (productCofreeObj X) E ∧ E ≤ productLocus X} :=
  (rfl)

/-- `productSubmodule X` is a graded reduced subcoalgebra of `productCofreeObj X`. -/
theorem isGradedReducedSubcoalgebra_productSubmodule {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) :
    IsGradedReducedSubcoalgebra (productCofreeObj X) (productSubmodule X) :=
  isGradedReducedSubcoalgebra_sSup (productCofreeObj X) _ fun _ hE ↦ hE.1

/-- `productSubmodule X` is contained in `productLocus X`. -/
theorem productSubmodule_le_productLocus {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) :
    productSubmodule X ≤ productLocus X :=
  sSup_le fun _ hE ↦ hE.2

/-- A graded reduced subcoalgebra `E` of `productCofreeObj X` lies in `productSubmodule X` iff
it lies in `productLocus X`. -/
theorem le_productSubmodule_iff {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K)
    {E : Submodule K (productCofreeObj X).carrier}
    (hE : IsGradedReducedSubcoalgebra (productCofreeObj X) E) :
    E ≤ productSubmodule X ↔ E ≤ productLocus X :=
  ⟨fun h ↦ h.trans (productSubmodule_le_productLocus X), fun h ↦ le_sSup ⟨hE, h⟩⟩

/-- The categorical product object `(D, ∏_j G_j)` in `ReducedColoredCoalgCat K`. -/
noncomputable abbrev productObj {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) : ReducedColoredCoalgCat.{u, v} K :=
  of (productSubmodule X) (productCofreeObj X).Color
    (subStruct (productCofreeObj X) (productSubmodule X)
      (isGradedReducedSubcoalgebra_productSubmodule X))

/-- Canonical inclusion `productObj X ⟶ productCofreeObj X` in `ReducedColoredCoalgCat K`. -/
noncomputable def productIncl {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K) :
    productObj X ⟶ productCofreeObj X where
  toLinearMap := (productSubmodule X).subtype
  colorMap := _root_.id
  map_grade g' g x hx := by
    rw [subStruct_grade, mem_subGrade] at hx
    exact hx
  map_rcomul := by
    rw [subStruct_rcomul]
    exact map_subtype_comp_subRcomul (productCofreeObj X) (productSubmodule X)
      (isGradedReducedSubcoalgebra_productSubmodule X)

@[simp] theorem productIncl_toLinearMap {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) :
    (productIncl X).toLinearMap = (productSubmodule X).subtype := (rfl)

@[simp] theorem productIncl_colorMap {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) :
    (productIncl X).colorMap = _root_.id := (rfl)

/-- The `j`-th projection morphism `productObj X ⟶ X j` in `ReducedColoredCoalgCat K`. -/
noncomputable def productProj {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K)
    (j : J) : productObj X ⟶ X j where
  toLinearMap := (productBaseProj X j).toLinearMap ∘ₗ (productSubmodule X).subtype
  colorMap := (productBaseProj X j).colorMap
  map_grade g' g x hx := by
    rw [subStruct_grade, mem_subGrade] at hx
    exact (productBaseProj X j).map_grade g' g x.1 hx
  map_rcomul := by
    let p : (productCofreeObj X).carrier →ₗ[K] (X j).carrier := (productBaseProj X j).toLinearMap
    apply LinearMap.ext; intro x
    simp only [LinearMap.comp_apply]
    change TensorProduct.map (p ∘ₗ (productSubmodule X).subtype)
        (p ∘ₗ (productSubmodule X).subtype) ((productObj X).struct.rcomul x) =
      (X j).struct.rcomul (p x.1)
    rw [TensorProduct.map_comp, LinearMap.comp_apply]
    have hsub :
        TensorProduct.map (productSubmodule X).subtype (productSubmodule X).subtype
            ((productObj X).struct.rcomul x) =
          (productCofreeObj X).struct.rcomul x.1 := by
      rw [subStruct_rcomul]
      exact LinearMap.congr_fun
        (map_subtype_comp_subRcomul (productCofreeObj X) (productSubmodule X)
          (isGradedReducedSubcoalgebra_productSubmodule X)) x
    rw [hsub]
    exact (mem_productLocus_iff X).mp (productSubmodule_le_productLocus X x.2) j

@[simp] theorem productProj_toLinearMap {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (j : J) :
    (productProj X j).toLinearMap =
      (productBaseProj X j).toLinearMap ∘ₗ (productSubmodule X).subtype := (rfl)

@[simp] theorem productProj_colorMap {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (j : J) :
    (productProj X j).colorMap = (productBaseProj X j).colorMap := (rfl)

private lemma forget_map_productProj {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K)
    (j : J) :
    (forgetReducedToColored.{u, v} K).map (productProj X j) =
      (forgetReducedToColored.{u, v} K).map (productIncl X) ≫ productBaseProj X j := by
  apply ColoredModCat.Hom.ext
  · rw [ColoredModCat.comp_toLinearMap]; rfl
  · rw [ColoredModCat.comp_colorMap]; rfl

/-- The product fan for a small family `X` in `ReducedColoredCoalgCat K`. -/
noncomputable def productFan {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K) :
    Fan X :=
  Fan.mk (productObj X) (productProj X)

/-- The canonical factorization `s.pt ⟶ productCofreeObj X` induced by the cofree adjunction
for a fan `s` over `X` in `ReducedColoredCoalgCat K`. -/
noncomputable def productCofreeFactor {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (s : Fan X) :
    s.pt ⟶ productCofreeObj X :=
  reducedCofreeLift
    (ColoredModCat.gradedProdLift (fun j ↦ (forgetReducedToColored.{u, v} K).obj (X j))
      (fun j ↦ (forgetReducedToColored.{u, v} K).map (s.proj j)))

private lemma productCofreeFactor_comp_baseProj {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (s : Fan X) (j : J) :
    (forgetReducedToColored.{u, v} K).map (productCofreeFactor X s) ≫ productBaseProj X j =
      (forgetReducedToColored.{u, v} K).map (s.proj j) := by
  rw [productBaseProj_def, ← Category.assoc, productCofreeFactor, reducedCofreeLift_comp_counit]
  exact ColoredModCat.gradedProdLift_comp_gradedProdProj
    (fun i ↦ (forgetReducedToColored.{u, v} K).obj (X i))
    (fun i ↦ (forgetReducedToColored.{u, v} K).map (s.proj i)) j

private lemma range_productCofreeFactor_le_productSubmodule {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (s : Fan X) :
    LinearMap.range (productCofreeFactor X s).toLinearMap ≤ productSubmodule X := by
  rw [le_productSubmodule_iff X (isGradedReducedSubcoalgebra_range (productCofreeFactor X s))]
  rintro y ⟨w, rfl⟩
  rw [mem_productLocus_iff]
  intro j
  let p : (productCofreeObj X).carrier →ₗ[K] (X j).carrier := (productBaseProj X j).toLinearMap
  have hcomp : p ∘ₗ (productCofreeFactor X s).toLinearMap = (s.proj j).toLinearMap :=
    congrArg ColoredModCat.Hom.toLinearMap (productCofreeFactor_comp_baseProj X s j)
  have hΦ := LinearMap.congr_fun (productCofreeFactor X s).map_rcomul w
  have hsj := LinearMap.congr_fun (s.proj j).map_rcomul w
  simp only [LinearMap.comp_apply] at hΦ hsj
  change TensorProduct.map p p ((productCofreeObj X).struct.rcomul
      ((productCofreeFactor X s).toLinearMap w)) =
    (X j).struct.rcomul (p ((productCofreeFactor X s).toLinearMap w))
  rw [← hΦ, ← LinearMap.comp_apply (f := TensorProduct.map p p), ← TensorProduct.map_comp,
    hcomp, hsj]
  have hw := LinearMap.congr_fun hcomp w
  simp only [LinearMap.comp_apply] at hw
  rw [hw]

/-- Universal lift `s.pt ⟶ productObj X` for a fan `s` over `X` in `ReducedColoredCoalgCat K`. -/
noncomputable def productLift {J : Type (max u v)} (X : J → ReducedColoredCoalgCat.{u, v} K)
    (s : Fan X) : s.pt ⟶ productObj X where
  toLinearMap :=
    (productCofreeFactor X s).toLinearMap.codRestrict (productSubmodule X)
      (fun w ↦ range_productCofreeFactor_le_productSubmodule X s ⟨w, rfl⟩)
  colorMap := (productCofreeFactor X s).colorMap
  map_grade g' g w hw := by
    rw [subStruct_grade, mem_subGrade]
    exact (productCofreeFactor X s).map_grade g' g w hw
  map_rcomul := by
    let Φ := productCofreeFactor X s
    let ℓ : s.pt.carrier →ₗ[K] productSubmodule X :=
      Φ.toLinearMap.codRestrict (productSubmodule X)
        (fun w ↦ range_productCofreeFactor_le_productSubmodule X s ⟨w, rfl⟩)
    have hιℓ : (productSubmodule X).subtype ∘ₗ ℓ = Φ.toLinearMap :=
      LinearMap.subtype_comp_codRestrict _ _ _
    apply LinearMap.ext; intro w
    apply tensorProduct_map_injective (productSubmodule X).subtype_injective
      (productSubmodule X).subtype_injective
    have hL :
        (TensorProduct.map (productSubmodule X).subtype (productSubmodule X).subtype ∘ₗ
            TensorProduct.map ℓ ℓ ∘ₗ s.pt.struct.rcomul) w =
          (productCofreeObj X).struct.rcomul (Φ.toLinearMap w) := by
      rw [← LinearMap.comp_assoc, ← TensorProduct.map_comp, hιℓ, Φ.map_rcomul,
        LinearMap.comp_apply]
    have hR :
        (TensorProduct.map (productSubmodule X).subtype (productSubmodule X).subtype ∘ₗ
            (productObj X).struct.rcomul ∘ₗ ℓ) w =
          (productCofreeObj X).struct.rcomul (Φ.toLinearMap w) := by
      rw [← LinearMap.comp_assoc, subStruct_rcomul,
        map_subtype_comp_subRcomul (productCofreeObj X) (productSubmodule X)
          (isGradedReducedSubcoalgebra_productSubmodule X),
        LinearMap.comp_assoc, hιℓ, LinearMap.comp_apply]
    simpa only [LinearMap.comp_apply] using hL.trans hR.symm

@[simp] theorem productLift_comp_productIncl {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) (s : Fan X) :
    productLift X s ≫ productIncl X = productCofreeFactor X s :=
  Hom.ext (LinearMap.subtype_comp_codRestrict _ _ _) rfl

/-- Universal property of the product fan in `ReducedColoredCoalgCat K` (`main.tex` L881–883). -/
noncomputable def isLimitProductFan {J : Type (max u v)}
    (X : J → ReducedColoredCoalgCat.{u, v} K) : IsLimit (productFan X) :=
  Fan.IsLimit.mk (productFan X)
    (fun s ↦ productLift X s)
    (fun s j ↦ by
      have hcol :
          (forgetReducedToColored.{u, v} K).map (productLift X s ≫ productProj X j) =
            (forgetReducedToColored.{u, v} K).map (s.proj j) := by
        rw [CategoryTheory.Functor.map_comp, forget_map_productProj, ← Category.assoc,
          ← CategoryTheory.Functor.map_comp, productLift_comp_productIncl,
          productCofreeFactor_comp_baseProj]
      exact Hom.ext (congrArg ColoredModCat.Hom.toLinearMap hcol)
        (congrArg ColoredModCat.Hom.colorMap hcol))
    (fun s m hm ↦ by
      let m' : s.pt ⟶ productObj X := m
      let Y : J → ColoredModCat.{u, v} K := fun i ↦ (forgetReducedToColored.{u, v} K).obj (X i)
      have hcol_eq :
          (forgetReducedToColored.{u, v} K).map (m' ≫ productIncl X) ≫
              reducedCofreeCounit (productColoredObj X) =
            ColoredModCat.gradedProdLift Y
              (fun i ↦ (forgetReducedToColored.{u, v} K).map (s.proj i)) := by
        refine ColoredModCat.gradedProdLift_unique Y _ _ fun j ↦ ?_
        rw [Category.assoc, ← productBaseProj_def, CategoryTheory.Functor.map_comp,
          Category.assoc, ← forget_map_productProj, ← CategoryTheory.Functor.map_comp]
        exact congrArg (forgetReducedToColored.{u, v} K).map (hm j)
      have hΦ : m' ≫ productIncl X = productCofreeFactor X s :=
        reducedCofreeLift_unique _ (m' ≫ productIncl X) hcol_eq
      have hΦ' : m' ≫ productIncl X = productLift X s ≫ productIncl X :=
        hΦ.trans (productLift_comp_productIncl X s).symm
      apply Hom.ext
      · apply LinearMap.ext; intro w
        apply (productSubmodule X).subtype_injective
        have hw := LinearMap.congr_fun (congrArg Hom.toLinearMap hΦ') w
        rw [comp_toLinearMap, comp_toLinearMap, LinearMap.comp_apply, LinearMap.comp_apply,
          productIncl_toLinearMap] at hw
        exact hw
      · have hc := congrArg Hom.colorMap hΦ'
        rw [comp_colorMap, comp_colorMap, productIncl_colorMap] at hc
        exact hc)

/-- `ReducedColoredCoalgCat K` has all small products over any field `K` (`main.tex` L845–847). -/
noncomputable instance instHasProducts :
    HasProducts.{max u v} (ReducedColoredCoalgCat.{u, v} K) :=
  hasProducts_of_limit_fans
    (fun {_} X ↦ productFan X)
    (fun {_} X ↦ isLimitProductFan X)

/-- `ReducedColoredCoalgCat K` is complete (has all small limits) over any field `K`. -/
noncomputable instance instHasLimits : HasLimits (ReducedColoredCoalgCat.{u, v} K) :=
  has_limits_of_hasEqualizers_and_products

end Products

end ReducedColoredCoalgCat

/-! ### 4. Completeness and bicompleteness of all three categories (`main.tex` L886–888) -/

/-- `SimplyColoredCoalgCat K` has all small products over any field `K`. -/
noncomputable instance SimplyColoredCoalgCat.instHasProducts (K : Type u) [Field K] :
    HasProducts.{max u v} (SimplyColoredCoalgCat.{u, v} K) := fun _ ↦
  Adjunction.hasLimitsOfShape_of_equivalence (simplyColoredEquivReducedField.{u, v} K).functor

/-- `SimplyColoredCoalgCat K` is complete (has all small limits) over any field `K`. -/
noncomputable instance SimplyColoredCoalgCat.instHasLimits (K : Type u) [Field K] :
    HasLimits (SimplyColoredCoalgCat.{u, v} K) :=
  has_limits_of_hasEqualizers_and_products

/-- `PointedSplitCoalgCat K` has all small products over any field `K`. -/
noncomputable instance PointedSplitCoalgCat.instHasProducts (K : Type u) [Field K] :
    HasProducts.{max u v} (PointedSplitCoalgCat.{u, v} K) := fun _ ↦
  Adjunction.hasLimitsOfShape_of_equivalence (pointedSplitEquivSimplyColored.{u, v} K).functor

/-- `PointedSplitCoalgCat K` is complete (has all small limits) over any field `K`. -/
noncomputable instance PointedSplitCoalgCat.instHasLimits (K : Type u) [Field K] :
    HasLimits (PointedSplitCoalgCat.{u, v} K) :=
  has_limits_of_hasEqualizers_and_products

/-- Full statement of the Section 3.3 theorem: the category of reduced colored coalgebras over a
field `K` has all small coequalizers and all small products. -/
theorem theorem_reducedColoredCoalgCat_hasCoequalizers_and_products (K : Type u) [Field K] :
    HasCoequalizers (ReducedColoredCoalgCat.{u, v} K) ∧
      HasProducts.{max u v} (ReducedColoredCoalgCat.{u, v} K) :=
  ⟨inferInstance, inferInstance⟩

/-- Bicompleteness corollary: over any field `K`, the categories of pointed coalgebras with a
splitting, simply colored coalgebras, and reduced colored coalgebras all have all small limits and
all small colimits. -/
theorem corollary_bicomplete (K : Type u) [Field K] :
    (HasLimits (PointedSplitCoalgCat.{u, v} K) ∧ HasColimits (PointedSplitCoalgCat.{u, v} K)) ∧
      (HasLimits (SimplyColoredCoalgCat.{u, v} K) ∧
        HasColimits (SimplyColoredCoalgCat.{u, v} K)) ∧
      (HasLimits (ReducedColoredCoalgCat.{u, v} K) ∧
        HasColimits (ReducedColoredCoalgCat.{u, v} K)) :=
  ⟨⟨inferInstance, inferInstance⟩, ⟨inferInstance, inferInstance⟩,
    ⟨inferInstance, inferInstance⟩⟩

/-! ### 5. Non-vacuity witness over `ℚ` -/

section Witness

/-- A 1-dimensional primitive reduced colored coalgebra structure on `ℚ` with a single color. -/
noncomputable def primRatStruct : ReducedColoredCoalgebra ℚ ℚ PUnit.{1} where
  grade _ _ := ⊤
  iSup_grade := by rw [iSup_const]
  iSupIndep_grade := by
    rw [iSupIndep_def]
    intro p
    rw [Submodule.disjoint_def]
    intro x _ hx
    have hbot : (⨆ (q : PUnit × PUnit) (_ : q ≠ p), (⊤ : Submodule ℚ ℚ)) = ⊥ :=
      iSup_eq_bot.mpr fun q ↦ iSup_eq_bot.mpr fun hne ↦ absurd (Subsingleton.elim q p) hne
    rwa [hbot, Submodule.mem_bot] at hx
  rcomul := 0
  coassoc := by apply LinearMap.ext; intro x; simp
  conilpotent := fun x ↦ ⟨1, by simp⟩
  rcomul_grade := fun _ _ _ _ ↦ Submodule.zero_mem _

/-- The 1-dimensional primitive reduced colored coalgebra over `ℚ` as an object of
`ReducedColoredCoalgCat ℚ`. -/
noncomputable abbrev primRatObj : ReducedColoredCoalgCat.{0, 0} ℚ :=
  ReducedColoredCoalgCat.of ℚ PUnit.{1} primRatStruct

private noncomputable def primRatZeroHom : primRatObj ⟶ primRatObj where
  toLinearMap := 0
  colorMap := _root_.id
  map_grade _ _ _ _ := by
    change (0 : ℚ) ∈ primRatStruct.grade PUnit.unit PUnit.unit
    exact Submodule.zero_mem _
  map_rcomul := by
    apply LinearMap.ext; intro x
    change (TensorProduct.map (0 : ℚ →ₗ[ℚ] ℚ) (0 : ℚ →ₗ[ℚ] ℚ)) (primRatStruct.rcomul x) =
      primRatStruct.rcomul 0
    simp

/-- Non-vacuity witness over `ℚ`: the categorical product of two nontrivial primitive reduced
colored coalgebras over `ℚ` is nontrivial and contains two elements separated by the two
projections (in particular of dimension at least `2`). -/
theorem nontrivial_product_primRat :
    let X : Fin 2 → ReducedColoredCoalgCat.{0, 0} ℚ := fun _ ↦ primRatObj
    Nontrivial (ReducedColoredCoalgCat.productObj X).carrier ∧
      ∃ u v : (ReducedColoredCoalgCat.productObj X).carrier,
        u ≠ 0 ∧ v ≠ 0 ∧ u ≠ v ∧
          (ReducedColoredCoalgCat.productProj X 0).toLinearMap u = (1 : ℚ) ∧
          (ReducedColoredCoalgCat.productProj X 1).toLinearMap u = (0 : ℚ) ∧
          (ReducedColoredCoalgCat.productProj X 0).toLinearMap v = (0 : ℚ) ∧
          (ReducedColoredCoalgCat.productProj X 1).toLinearMap v = (1 : ℚ) := by
  let X : Fin 2 → ReducedColoredCoalgCat.{0, 0} ℚ := fun _ ↦ primRatObj
  let f₀ : ∀ j : Fin 2, primRatObj ⟶ X j := fun j ↦
    if j = 0 then 𝟙 primRatObj else primRatZeroHom
  let f₁ : ∀ j : Fin 2, primRatObj ⟶ X j := fun j ↦
    if j = 1 then 𝟙 primRatObj else primRatZeroHom
  let ℓ₀ : primRatObj ⟶ ReducedColoredCoalgCat.productObj X :=
    ReducedColoredCoalgCat.productLift X (Fan.mk primRatObj f₀)
  let ℓ₁ : primRatObj ⟶ ReducedColoredCoalgCat.productObj X :=
    ReducedColoredCoalgCat.productLift X (Fan.mk primRatObj f₁)
  let u : (ReducedColoredCoalgCat.productObj X).carrier := ℓ₀.toLinearMap (1 : ℚ)
  let v : (ReducedColoredCoalgCat.productObj X).carrier := ℓ₁.toLinearMap (1 : ℚ)
  have hfac₀ : ∀ j : Fin 2, ℓ₀ ≫ ReducedColoredCoalgCat.productProj X j = f₀ j := fun j ↦
    (ReducedColoredCoalgCat.isLimitProductFan X).fac (Fan.mk primRatObj f₀) ⟨j⟩
  have hfac₁ : ∀ j : Fin 2, ℓ₁ ≫ ReducedColoredCoalgCat.productProj X j = f₁ j := fun j ↦
    (ReducedColoredCoalgCat.isLimitProductFan X).fac (Fan.mk primRatObj f₁) ⟨j⟩
  have hu0 : (ReducedColoredCoalgCat.productProj X 0).toLinearMap u = (1 : ℚ) := by
    have h := LinearMap.congr_fun
      (congrArg ReducedColoredCoalgCat.Hom.toLinearMap (hfac₀ 0)) (1 : ℚ)
    simpa only [ReducedColoredCoalgCat.comp_toLinearMap, LinearMap.comp_apply, u, f₀,
      ↓reduceIte, ReducedColoredCoalgCat.id_toLinearMap, LinearMap.id_apply] using h
  have hu1 : (ReducedColoredCoalgCat.productProj X 1).toLinearMap u = (0 : ℚ) := by
    have h := LinearMap.congr_fun
      (congrArg ReducedColoredCoalgCat.Hom.toLinearMap (hfac₀ 1)) (1 : ℚ)
    simpa only [ReducedColoredCoalgCat.comp_toLinearMap, LinearMap.comp_apply, u, f₀,
      Fin.one_eq_zero_iff, OfNat.ofNat_ne_one, ↓reduceIte, primRatZeroHom,
      LinearMap.zero_apply] using h
  have hv0 : (ReducedColoredCoalgCat.productProj X 0).toLinearMap v = (0 : ℚ) := by
    have h := LinearMap.congr_fun
      (congrArg ReducedColoredCoalgCat.Hom.toLinearMap (hfac₁ 0)) (1 : ℚ)
    simpa only [ReducedColoredCoalgCat.comp_toLinearMap, LinearMap.comp_apply, v, f₁,
      Fin.zero_eq_one_iff, OfNat.ofNat_ne_one, ↓reduceIte, primRatZeroHom,
      LinearMap.zero_apply] using h
  have hv1 : (ReducedColoredCoalgCat.productProj X 1).toLinearMap v = (1 : ℚ) := by
    have h := LinearMap.congr_fun
      (congrArg ReducedColoredCoalgCat.Hom.toLinearMap (hfac₁ 1)) (1 : ℚ)
    simpa only [ReducedColoredCoalgCat.comp_toLinearMap, LinearMap.comp_apply, v, f₁,
      ↓reduceIte, ReducedColoredCoalgCat.id_toLinearMap, LinearMap.id_apply] using h
  have hu_ne : u ≠ 0 := fun h ↦ by
    rw [h, map_zero] at hu0
    exact (zero_ne_one (α := ℚ)) hu0
  have hv_ne : v ≠ 0 := fun h ↦ by
    rw [h, map_zero] at hv1
    exact (zero_ne_one (α := ℚ)) hv1
  have huv_ne : u ≠ v := fun h ↦ by
    rw [h, hv0] at hu0
    exact (zero_ne_one (α := ℚ)) hu0
  exact ⟨⟨⟨u, 0, hu_ne⟩⟩, u, v, hu_ne, hv_ne, huv_ne, hu0, hu1, hv0, hv1⟩

end Witness

end Papers.arxiv_2301_08462

module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Yang Mo, "The structure of simply colored
   coalgebras", arXiv:2301.08462, https://arxiv.org/abs/2301.08462. Original paper copyright (c)
   2023 the author(s), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
   provided without warranties (see https://creativecommons.org/licenses/by/4.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import Mathlib.CategoryTheory.Equivalence
public import Papers.arxiv_2301_08462.RetractionColoring

import TauCeti.RingTheory.Idempotents.Connected.Spectrum

/-!
# Categories of Simply Colored Coalgebras, Reduced Colored Coalgebras, and Colored Modules

Section 3.1 (`main.tex` L674–766) of Yang Mo, *The structure of
simply colored coalgebras* (`arXiv:2301.08462`), formalized over an arbitrary commutative ring `R`
under standard Lean axioms.

## Main declarations

- `ColoredModCat`, `ColoredModCat.ofBigraded`, `ColoredModCat.bicomodule_of_color` (L708–L714).
- `ReducedColoredCoalgebra`, `ReducedColoredCoalgCat`, `forgetReducedToColored` (L689–L707).
- `SimplyColoredCoalgCat`, `SimplyColoredCoalgCat.Hom.map_coideal`,
  `remark_ker_char_counterexample_int`, `retract_comm_iff_map_coideal_of_surj_color`,
  `retract_comm_iff_map_coideal_of_field`, `retract_comm_iff_map_coideal_of_domain_flat` (L676–685).
- `ReducedColoredCoalgebra.ExtCarrier`, `extCoalgebra`, `toSimplyColored` (Prop `\label{6}`,
  L718–L742).
- `reducedToSimplyFunctor`, `prop7_forward_counterexample_zmod6`,
  `SimplyColoredCoalgebra.toReduced`, `simplyToReducedFunctor`, `simplyColoredEquivReduced`,
  `simplyColoredEquivReducedOfIsDomain`, `simplyColoredEquivReducedField` (Prop `\label{7}` and
  Corollary, L746–L762).

## Formalization Notes

- Remark (L683–L685): `f(ker δ) ⊆ ker μ` fails to characterize morphisms over `R = ℤ` with
  torsion (`remark_ker_char_counterexample_int`); sharp repair requires
  `Function.Surjective Y.struct.color`.
- Prop `\label{7}` & Corollary (L746–L762): the forward functor fails over `R = ZMod 6`
  (`prop7_forward_counterexample_zmod6`); sharp repair holds whenever
  `ConnectedSpace (PrimeSpectrum R)` (e.g. any integral domain or field).
-/

public section

namespace Papers.arxiv_2301_08462

open CategoryTheory
open scoped TensorProduct DirectSum

universe u v w

private lemma assoc_comp_map_map {R : Type u} [CommRing R] {M₁ M₂ M₃ N₁ N₂ N₃ : Type*}
    [AddCommGroup M₁] [AddCommGroup M₂] [AddCommGroup M₃] [AddCommGroup N₁] [AddCommGroup N₂]
    [AddCommGroup N₃] [Module R M₁] [Module R M₂] [Module R M₃] [Module R N₁] [Module R N₂]
    [Module R N₃] (f : M₁ →ₗ[R] N₁) (g : M₂ →ₗ[R] N₂) (h : M₃ →ₗ[R] N₃) :
    (TensorProduct.assoc R N₁ N₂ N₃).toLinearMap ∘ₗ
        TensorProduct.map (TensorProduct.map f g) h =
      TensorProduct.map f (TensorProduct.map g h) ∘ₗ
        (TensorProduct.assoc R M₁ M₂ M₃).toLinearMap := by
  apply TensorProduct.ext'; intro u c
  induction u using TensorProduct.inductionOn with
  | tmul a b => simp
  | add a b ha hb =>
      simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap] at ha hb ⊢
      rw [TensorProduct.add_tmul, map_add, map_add, map_add, map_add, ha, hb]

private lemma map_map_apply {R : Type u} [CommRing R] {M₁ M₂ N₁ N₂ P₁ P₂ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₁] [AddCommMonoid P₂] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂]
    [Module R P₁] [Module R P₂] (f₁ : N₁ →ₗ[R] P₁) (g₁ : N₂ →ₗ[R] P₂)
    (f₂ : M₁ →ₗ[R] N₁) (g₂ : M₂ →ₗ[R] N₂) (t : M₁ ⊗[R] M₂) :
    TensorProduct.map f₁ g₁ (TensorProduct.map f₂ g₂ t) =
      TensorProduct.map (f₁ ∘ₗ f₂) (g₁ ∘ₗ g₂) t := by
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp]

private lemma rTensor_comp_map {R : Type u} [CommRing R] {M₁ M₂ N₁ N₂ P₁ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₁] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂] [Module R P₁]
    (f : N₁ →ₗ[R] P₁) (g₁ : M₁ →ₗ[R] N₁) (g₂ : M₂ →ₗ[R] N₂) :
    f.rTensor N₂ ∘ₗ TensorProduct.map g₁ g₂ = TensorProduct.map (f ∘ₗ g₁) g₂ :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma lTensor_comp_map {R : Type u} [CommRing R] {M₁ M₂ N₁ N₂ P₂ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₂] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂] [Module R P₂]
    (f : N₂ →ₗ[R] P₂) (g₁ : M₁ →ₗ[R] N₁) (g₂ : M₂ →ₗ[R] N₂) :
    f.lTensor N₁ ∘ₗ TensorProduct.map g₁ g₂ = TensorProduct.map g₁ (f ∘ₗ g₂) :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma rTensor_eq_map_id {R : Type u} [CommRing R] {M N P : Type*} [AddCommMonoid M]
    [AddCommMonoid N] [AddCommMonoid P] [Module R M] [Module R N] [Module R P] (f : M →ₗ[R] P) :
    f.rTensor N = TensorProduct.map f (LinearMap.id : N →ₗ[R] N) := TensorProduct.ext' fun _ _ ↦ rfl

private lemma lTensor_eq_map_id {R : Type u} [CommRing R] {M N P : Type*} [AddCommMonoid M]
    [AddCommMonoid N] [AddCommMonoid P] [Module R M] [Module R N] [Module R P] (f : N →ₗ[R] P) :
    f.lTensor M = TensorProduct.map (LinearMap.id : M →ₗ[R] M) f := TensorProduct.ext' fun _ _ ↦ rfl

private lemma prod_split {A B : Type*} [AddZeroClass A] [AddZeroClass B] (a : A) (b : B) :
    (a, b) = (a, (0 : B)) + ((0 : A), b) := by ext <;> simp

private lemma zero_prod_add {A B : Type*} [AddZeroClass A] [Add B] (b₁ b₂ : B) :
    ((0 : A), b₁ + b₂) = ((0 : A), b₁) + ((0 : A), b₂) := by ext <;> simp

private lemma connectedSpace_primeSpectrum_of_isDomain (R : Type u) [CommRing R] [IsDomain R] :
    ConnectedSpace (PrimeSpectrum R) :=
  (TauCeti.connectedSpace_primeSpectrum_iff_idempotent_eq_zero_or_one (R := R)).mpr fun e he ↦ by
    have hmul : e * (e - 1) = 0 := by rw [mul_sub, mul_one, he.eq, sub_self]
    exact (mul_eq_zero.mp hmul).elim Or.inl fun h ↦ Or.inr (sub_eq_zero.mp h)

private lemma ofSetLike_idem (R : Type u) [CommRing R] (G : Type w) :
    (SimplyColoredCoalgebra.ofSetLike R G).toRetraction.idem = CoalgHom.id R (G →₀ R) := by
  apply CoalgHom.ext; intro c
  have hmem : ((SimplyColoredCoalgebra.ofSetLike R G).toRetraction.coidealProj c : G →₀ R) ∈
      (SimplyColoredCoalgebra.ofSetLike R G).coideal := by
    rw [(SimplyColoredCoalgebra.ofSetLike R G).mem_coideal_iff,
      ← SimplyColoredCoalgebra.toRetraction_δ]
    exact (SimplyColoredCoalgebra.ofSetLike R G).toRetraction.mem_coideal_iff.mp
      ((SimplyColoredCoalgebra.ofSetLike R G).toRetraction.coidealProj c).2
  rw [SimplyColoredCoalgebra.ofSetLike_coideal, Submodule.mem_bot] at hmem
  have hsplit := (SimplyColoredCoalgebra.ofSetLike R G).toRetraction.eq_ι_δ_add_coidealProj c
  rw [hmem, add_zero] at hsplit; rw [CoalgebraRetraction.idem_apply, CoalgHom.id_apply]
  exact hsplit.symm

/-! ### 1. The Category of Colored Modules (`main.tex` L708–L714) -/

/-- The category of colored `R`-modules: pairs `(V, G)` where `V` is an internally
`G × G`-bigraded `R`-module `V = ⨁_{g', g ∈ G} ^{g'} V^g` (`main.tex` L708–L714). -/
structure ColoredModCat (R : Type u) [CommRing R] : Type (max u v + 1) where
  /-- The underlying `R`-module carrier. -/
  carrier : Type (max u v)
  /-- Additive group structure on the carrier. -/
  [addCommGroup : AddCommGroup carrier]
  /-- `R`-module structure on the carrier. -/
  [module : Module R carrier]
  /-- The set of colors `G`. -/
  Color : Type (max u v)
  /-- The `(g', g)`-bigraded component `^{g'} V^g`. -/
  grade : Color → Color → Submodule R carrier
  /-- The bigraded components span the carrier. -/
  iSup_grade : (⨆ p : Color × Color, grade p.1 p.2) = ⊤
  /-- The bigraded components are independent. -/
  iSupIndep_grade : iSupIndep (fun p : Color × Color ↦ grade p.1 p.2)

namespace ColoredModCat
section Basic
variable {R : Type u} [CommRing R]

instance instAddCommGroup (X : ColoredModCat.{u, v} R) : AddCommGroup X.carrier := X.addCommGroup
instance instModule (X : ColoredModCat.{u, v} R) : Module R X.carrier := X.module

/-- Constructor for `ColoredModCat R` from a `G × G`-bigraded `R`-module. -/
abbrev ofBigraded (V : Type (max u v)) [AddCommGroup V] [Module R V] (G : Type (max u v))
    (grade : G → G → Submodule R V) (hSup : (⨆ p : G × G, grade p.1 p.2) = ⊤)
    (hIndep : iSupIndep (fun p : G × G ↦ grade p.1 p.2)) : ColoredModCat.{u, v} R :=
  ⟨V, G, grade, hSup, hIndep⟩

/-- The bigrading of any object of `ColoredModCat R` is an internal direct sum. -/
theorem isInternal_grade (X : ColoredModCat.{u, v} R) [DecidableEq X.Color] :
    DirectSum.IsInternal (fun p : X.Color × X.Color ↦ X.grade p.1 p.2) :=
  (DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top _).mpr
    ⟨X.iSupIndep_grade, X.iSup_grade⟩

/-- Every object of `ColoredModCat R` carries a canonical `C[G]`-bicomodule structure whose
homogeneous pieces recover `X.grade`. -/
theorem bicomodule_of_color (X : ColoredModCat.{u, v} R) [DecidableEq X.Color] :
    let _ := leftComoduleOfBigraded R X.grade X.isInternal_grade
    let _ := rightComoduleOfBigraded R X.grade X.isInternal_grade
    Coalgebra.Bicomodule R (X.Color →₀ R) (X.Color →₀ R) X.carrier :=
  bicomoduleOfBigraded R X.grade X.isInternal_grade

/-- A morphism in `ColoredModCat R`: a pair `(f, i)` with `f(^{g'} V^g) ⊆ ^{i(g')} W^{i(g)}`
(`main.tex` L712). -/
structure Hom (X Y : ColoredModCat.{u, v} R) : Type (max u v) where
  /-- The underlying `R`-linear map. -/
  toLinearMap : X.carrier →ₗ[R] Y.carrier
  /-- The map on color sets `i : G → S`. -/
  colorMap : X.Color → Y.Color
  /-- Compatibility with the bigrading: `f(^{g'} V^g) ⊆ ^{i(g')} W^{i(g)}`. -/
  map_grade : ∀ g' g : X.Color, ∀ x ∈ X.grade g' g,
    toLinearMap x ∈ Y.grade (colorMap g') (colorMap g)

@[ext] theorem Hom.ext {X Y : ColoredModCat.{u, v} R} {f g : Hom X Y}
    (hl : f.toLinearMap = g.toLinearMap) (hc : f.colorMap = g.colorMap) : f = g := by
  cases f; cases g; cases hl; cases hc; rfl

/-- Identity morphism in `ColoredModCat R`. -/
@[expose] def Hom.id (X : ColoredModCat.{u, v} R) : Hom X X :=
  ⟨LinearMap.id, _root_.id, fun _ _ _ hx ↦ hx⟩

/-- Composition of morphisms in `ColoredModCat R`. -/
@[expose] def Hom.comp {X Y Z : ColoredModCat.{u, v} R} (g : Hom Y Z) (f : Hom X Y) : Hom X Z :=
  ⟨g.toLinearMap ∘ₗ f.toLinearMap, g.colorMap ∘ f.colorMap,
    fun g' g₀ x hx ↦ g.map_grade (f.colorMap g') (f.colorMap g₀) _ (f.map_grade g' g₀ x hx)⟩

instance instCategory : Category.{max u v} (ColoredModCat.{u, v} R) where
  Hom := Hom; id := Hom.id; comp f g := Hom.comp g f
  id_comp _ := Hom.ext (LinearMap.comp_id _) rfl
  comp_id _ := Hom.ext (LinearMap.id_comp _) rfl
  assoc _ _ _ := Hom.ext (LinearMap.comp_assoc _ _ _) rfl
@[simp] theorem id_toLinearMap (X : ColoredModCat.{u, v} R) :
    (𝟙 X : X ⟶ X).toLinearMap = LinearMap.id := (rfl)
@[simp] theorem id_colorMap (X : ColoredModCat.{u, v} R) : (𝟙 X : X ⟶ X).colorMap = _root_.id :=
  (rfl)
@[simp] theorem comp_toLinearMap {X Y Z : ColoredModCat.{u, v} R} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).toLinearMap = g.toLinearMap ∘ₗ f.toLinearMap := (rfl)
@[simp] theorem comp_colorMap {X Y Z : ColoredModCat.{u, v} R} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).colorMap = g.colorMap ∘ f.colorMap := (rfl)
end Basic
end ColoredModCat

/-! ### 2. Reduced Colored Coalgebras and Their Category (`main.tex` L689–L707) -/

/-- A **reduced (simply) colored coalgebra** `(V, G)` over a commutative ring `R`
(`main.tex` L689–L697): an internally `G × G`-bigraded `R`-module equipped with a coassociative,
conilpotent, bigraded non-counital comultiplication `rcomul : V →ₗ[R] V ⊗[R] V`. -/
structure ReducedColoredCoalgebra (R : Type u) (V : Type v) (G : Type w) [CommRing R]
    [AddCommGroup V] [Module R V] where
  /-- The `(g', g)`-bigraded component `^{g'} V^g`. -/
  grade : G → G → Submodule R V
  /-- The bigraded components span `V`. -/
  iSup_grade : (⨆ p : G × G, grade p.1 p.2) = ⊤
  /-- The bigraded components are independent. -/
  iSupIndep_grade : iSupIndep (fun p : G × G ↦ grade p.1 p.2)
  /-- The non-counital reduced comultiplication `Δ̄ : V →ₗ[R] V ⊗[R] V`. -/
  rcomul : V →ₗ[R] V ⊗[R] V
  /-- Coassociativity of `rcomul`. -/
  coassoc :
    (TensorProduct.assoc R V V V).toLinearMap ∘ₗ rcomul.rTensor V ∘ₗ rcomul =
      rcomul.lTensor V ∘ₗ rcomul
  /-- Conilpotency: every element is annihilated by a finite iterate of `rcomul`. -/
  conilpotent : ∀ x : V, ∃ n : ℕ, iterMap rcomul n x = 0
  /-- Bigrading compatibility: `Δ̄(^{g'} V^g) ⊆ ∑_{s ∈ G} ^{g'} V^s ⊗ ^s V^g`. -/
  rcomul_grade : ∀ g' g : G, ∀ x ∈ grade g' g,
    rcomul x ∈ ⨆ s : G,
      LinearMap.range (TensorProduct.map (grade g' s).subtype (grade s g).subtype)

namespace ReducedColoredCoalgebra
section Helpers
variable {R : Type u} {V : Type v} {G : Type w} [CommRing R] [AddCommGroup V] [Module R V]

/-- Induction principle for elements of `V` along the bigrading `rc.grade`. -/
theorem grade_induction (rc : ReducedColoredCoalgebra R V G) {motive : V → Prop}
    (hmem : ∀ g' g : G, ∀ x ∈ rc.grade g' g, motive x) (hzero : motive 0)
    (hadd : ∀ x y, motive x → motive y → motive (x + y)) (x : V) : motive x := by
  have hx : x ∈ ⨆ p : G × G, rc.grade p.1 p.2 := by rw [rc.iSup_grade]; trivial
  exact Submodule.iSup_induction (motive := motive) (fun p : G × G ↦ rc.grade p.1 p.2) hx
    (fun p y hy ↦ hmem p.1 p.2 y hy) hzero hadd

/-- The canonical internal direct-sum witness for `rc.grade`. -/
theorem isInternal_grade (rc : ReducedColoredCoalgebra R V G) [DecidableEq G] :
    DirectSum.IsInternal (fun p : G × G ↦ rc.grade p.1 p.2) :=
  (DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top _).mpr
    ⟨rc.iSupIndep_grade, rc.iSup_grade⟩

/-- Canonical left `C[G]`-coaction on `V` sending `x ∈ ^{g'} V^g` to `single g' 1 ⊗ x`. -/
noncomputable def leftCoact (rc : ReducedColoredCoalgebra R V G) : V →ₗ[R] (G →₀ R) ⊗[R] V := by
  classical
  exact @Coalgebra.LeftComodule.lcoact R (G →₀ R) V _ _ _ _ _ _
    (leftComoduleOfBigraded R rc.grade rc.isInternal_grade)

/-- Canonical right `C[G]`-coaction on `V` sending `x ∈ ^{g'} V^g` to `x ⊗ single g 1`. -/
noncomputable def rightCoact (rc : ReducedColoredCoalgebra R V G) : V →ₗ[R] V ⊗[R] (G →₀ R) := by
  classical
  exact @TauCeti.Comodule.coact R (G →₀ R) V _ _ _ _ _ _
    (rightComoduleOfBigraded R rc.grade rc.isInternal_grade)
theorem leftCoact_of_mem (rc : ReducedColoredCoalgebra R V G) {g' g : G} {x : V}
    (hx : x ∈ rc.grade g' g) : rc.leftCoact x = Finsupp.single g' (1 : R) ⊗ₜ[R] x := by
  classical exact lcoact_ofBigraded_of_mem R rc.grade rc.isInternal_grade hx
theorem rightCoact_of_mem (rc : ReducedColoredCoalgebra R V G) {g' g : G} {x : V}
    (hx : x ∈ rc.grade g' g) : rc.rightCoact x = x ⊗ₜ[R] Finsupp.single g (1 : R) := by
  classical exact coact_ofBigraded_of_mem R rc.grade rc.isInternal_grade hx
theorem mem_grade_of_coacts (rc : ReducedColoredCoalgebra R V G) {g' g : G} {x : V}
    (hl : rc.leftCoact x = Finsupp.single g' (1 : R) ⊗ₜ[R] x)
    (hr : rc.rightCoact x = x ⊗ₜ[R] Finsupp.single g (1 : R)) : x ∈ rc.grade g' g := by
  classical
  let _ := leftComoduleOfBigraded R rc.grade rc.isInternal_grade
  let _ := rightComoduleOfBigraded R rc.grade rc.isInternal_grade
  rw [← bicomodulePiece_ofBigraded R rc.grade rc.isInternal_grade g' g]
  exact (mem_bicomodulePiece_iff R).mpr ⟨hl, hr⟩
end Helpers
end ReducedColoredCoalgebra

/-- The category of reduced colored coalgebras over `R` (`main.tex` L699–L705). -/
structure ReducedColoredCoalgCat (R : Type u) [CommRing R] : Type (max u v + 1) where
  /-- The underlying `R`-module carrier. -/
  carrier : Type (max u v)
  /-- Additive group structure on the carrier. -/
  [addCommGroup : AddCommGroup carrier]
  /-- `R`-module structure on the carrier. -/
  [module : Module R carrier]
  /-- The set of colors `G`. -/
  Color : Type (max u v)
  /-- The reduced colored coalgebra structure. -/
  struct : ReducedColoredCoalgebra R carrier Color

namespace ReducedColoredCoalgCat
section Basic
variable {R : Type u} [CommRing R]

instance instAddCommGroup (X : ReducedColoredCoalgCat.{u, v} R) :
    AddCommGroup X.carrier := X.addCommGroup
instance instModule (X : ReducedColoredCoalgCat.{u, v} R) : Module R X.carrier := X.module

/-- Constructor for `ReducedColoredCoalgCat R`. -/
abbrev of (V : Type (max u v)) [AddCommGroup V] [Module R V] (G : Type (max u v))
    (rc : ReducedColoredCoalgebra R V G) : ReducedColoredCoalgCat.{u, v} R := ⟨V, G, rc⟩

/-- A morphism in `ReducedColoredCoalgCat R`: a colored module morphism preserving the reduced
comultiplication (`main.tex` L703). -/
structure Hom (X Y : ReducedColoredCoalgCat.{u, v} R) : Type (max u v) where
  /-- The underlying `R`-linear map. -/
  toLinearMap : X.carrier →ₗ[R] Y.carrier
  /-- The map on color sets `i : G → S`. -/
  colorMap : X.Color → Y.Color
  /-- Compatibility with the bigrading. -/
  map_grade : ∀ g' g : X.Color, ∀ x ∈ X.struct.grade g' g,
    toLinearMap x ∈ Y.struct.grade (colorMap g') (colorMap g)
  /-- Compatibility with the reduced comultiplication. -/
  map_rcomul :
    TensorProduct.map toLinearMap toLinearMap ∘ₗ X.struct.rcomul = Y.struct.rcomul ∘ₗ toLinearMap

@[ext] theorem Hom.ext {X Y : ReducedColoredCoalgCat.{u, v} R} {f g : Hom X Y}
    (hl : f.toLinearMap = g.toLinearMap) (hc : f.colorMap = g.colorMap) : f = g := by
  cases f; cases g; cases hl; cases hc; rfl

/-- Identity morphism in `ReducedColoredCoalgCat R`. -/
@[expose] def Hom.id (X : ReducedColoredCoalgCat.{u, v} R) : Hom X X :=
  ⟨LinearMap.id, _root_.id, fun _ _ _ hx ↦ hx, by simp [TensorProduct.map_id]⟩

/-- Composition of morphisms in `ReducedColoredCoalgCat R`. -/
@[expose] def Hom.comp {X Y Z : ReducedColoredCoalgCat.{u, v} R} (g : Hom Y Z) (f : Hom X Y) :
    Hom X Z :=
  ⟨g.toLinearMap ∘ₗ f.toLinearMap, g.colorMap ∘ f.colorMap,
    fun g' g₀ x hx ↦ g.map_grade (f.colorMap g') (f.colorMap g₀) _ (f.map_grade g' g₀ x hx), by
      rw [TensorProduct.map_comp, LinearMap.comp_assoc, f.map_rcomul, ← LinearMap.comp_assoc,
        g.map_rcomul, LinearMap.comp_assoc]⟩

instance instCategory : Category.{max u v} (ReducedColoredCoalgCat.{u, v} R) where
  Hom := Hom; id := Hom.id; comp f g := Hom.comp g f
  id_comp _ := Hom.ext (LinearMap.comp_id _) rfl
  comp_id _ := Hom.ext (LinearMap.id_comp _) rfl
  assoc _ _ _ := Hom.ext (LinearMap.comp_assoc _ _ _) rfl
@[simp] theorem id_toLinearMap (X : ReducedColoredCoalgCat.{u, v} R) :
    (𝟙 X : X ⟶ X).toLinearMap = LinearMap.id := (rfl)
@[simp] theorem id_colorMap (X : ReducedColoredCoalgCat.{u, v} R) :
    (𝟙 X : X ⟶ X).colorMap = _root_.id := (rfl)
@[simp] theorem comp_toLinearMap {X Y Z : ReducedColoredCoalgCat.{u, v} R}
    (f : X ⟶ Y) (g : Y ⟶ Z) : (f ≫ g).toLinearMap = g.toLinearMap ∘ₗ f.toLinearMap := (rfl)
@[simp] theorem comp_colorMap {X Y Z : ReducedColoredCoalgCat.{u, v} R}
    (f : X ⟶ Y) (g : Y ⟶ Z) : (f ≫ g).colorMap = g.colorMap ∘ f.colorMap := (rfl)
end Basic
end ReducedColoredCoalgCat

/-- The forgetful functor from reduced colored coalgebras to colored modules (`main.tex` L707). -/
@[expose] def forgetReducedToColored (R : Type u) [CommRing R] :
    ReducedColoredCoalgCat.{u, v} R ⥤ ColoredModCat.{u, v} R where
  obj X := ⟨X.carrier, X.Color, X.struct.grade, X.struct.iSup_grade, X.struct.iSupIndep_grade⟩
  map f := ⟨f.toLinearMap, f.colorMap, f.map_grade⟩
  map_id _ := ColoredModCat.Hom.ext rfl rfl
  map_comp _ _ := ColoredModCat.Hom.ext rfl rfl

/-! ### 3. The Category of Simply Colored Coalgebras and Remark (`main.tex` L676–L685) -/

/-- The category of simply colored coalgebras over `R` (`main.tex` L676–L682). -/
structure SimplyColoredCoalgCat (R : Type u) [CommRing R] : Type (max u v + 1) where
  /-- The underlying coalgebra carrier. -/
  carrier : Type (max u v)
  /-- Additive group structure on the carrier. -/
  [addCommGroup : AddCommGroup carrier]
  /-- `R`-module structure on the carrier. -/
  [module : Module R carrier]
  /-- `R`-coalgebra structure on the carrier. -/
  [coalgebra : Coalgebra R carrier]
  /-- The set of colors `G`. -/
  Color : Type (max u v)
  /-- The simply colored coalgebra structure. -/
  struct : SimplyColoredCoalgebra R carrier Color

namespace SimplyColoredCoalgCat

/-- Set-like coalgebra `G →₀ R` as an object of `SimplyColoredCoalgCat R`. -/
noncomputable abbrev ofSetLike (R : Type u) [CommRing R] (G : Type (max u v)) :
    SimplyColoredCoalgCat.{u, v} R := ⟨G →₀ R, G, SimplyColoredCoalgebra.ofSetLike R G⟩

section Basic
variable {R : Type u} [CommRing R]

instance instAddCommGroup (X : SimplyColoredCoalgCat.{u, v} R) :
    AddCommGroup X.carrier := X.addCommGroup
instance instModule (X : SimplyColoredCoalgCat.{u, v} R) : Module R X.carrier := X.module
instance instCoalgebra (X : SimplyColoredCoalgCat.{u, v} R) : Coalgebra R X.carrier := X.coalgebra

/-- Constructor for `SimplyColoredCoalgCat R`. -/
abbrev of (C : Type (max u v)) [AddCommGroup C] [Module R C] [Coalgebra R C]
    (G : Type (max u v)) (sc : SimplyColoredCoalgebra R C G) :
    SimplyColoredCoalgCat.{u, v} R := ⟨C, G, sc⟩

/-- A morphism in `SimplyColoredCoalgCat R`: a coalgebra homomorphism `f : C →ₗc[R] D` commuting
with the retraction idempotents (`μ ∘ f = f|_{C[G]} ∘ δ`, `main.tex` L680). -/
structure Hom (X Y : SimplyColoredCoalgCat.{u, v} R) : Type (max u v) where
  /-- The underlying coalgebra homomorphism. -/
  toCoalgHom : X.carrier →ₗc[R] Y.carrier
  /-- Compatibility with the coalgebra retractions: `Y.idem ∘ f = f ∘ X.idem`. -/
  retract_comm :
    Y.struct.toRetraction.idem.comp toCoalgHom = toCoalgHom.comp X.struct.toRetraction.idem

@[ext] theorem Hom.ext {X Y : SimplyColoredCoalgCat.{u, v} R} {f g : Hom X Y}
    (h : f.toCoalgHom = g.toCoalgHom) : f = g := by cases f; cases g; cases h; rfl

/-- Identity morphism in `SimplyColoredCoalgCat R`. -/
@[expose] def Hom.id (X : SimplyColoredCoalgCat.{u, v} R) : Hom X X :=
  ⟨CoalgHom.id R X.carrier, by ext c; rfl⟩

/-- Composition of morphisms in `SimplyColoredCoalgCat R`. -/
@[expose] def Hom.comp {X Y Z : SimplyColoredCoalgCat.{u, v} R} (g : Hom Y Z) (f : Hom X Y) :
    Hom X Z :=
  ⟨g.toCoalgHom.comp f.toCoalgHom, CoalgHom.ext fun c ↦ by
    have hg := DFunLike.congr_fun g.retract_comm (f.toCoalgHom c)
    have hf := congrArg g.toCoalgHom (DFunLike.congr_fun f.retract_comm c)
    simpa [CoalgHom.comp_apply] using hg.trans hf⟩

instance instCategory : Category.{max u v} (SimplyColoredCoalgCat.{u, v} R) where
  Hom := Hom; id := Hom.id; comp f g := Hom.comp g f
  id_comp _ := Hom.ext (CoalgHom.ext fun _ ↦ rfl)
  comp_id _ := Hom.ext (CoalgHom.ext fun _ ↦ rfl)
  assoc _ _ _ := Hom.ext (CoalgHom.ext fun _ ↦ rfl)
@[simp] theorem id_toCoalgHom (X : SimplyColoredCoalgCat.{u, v} R) :
    (𝟙 X : X ⟶ X).toCoalgHom = CoalgHom.id R X.carrier := (rfl)
@[simp] theorem comp_toCoalgHom {X Y Z : SimplyColoredCoalgCat.{u, v} R}
    (f : X ⟶ Y) (g : Y ⟶ Z) : (f ≫ g).toCoalgHom = g.toCoalgHom.comp f.toCoalgHom := (rfl)

/-- Every morphism in `SimplyColoredCoalgCat R` maps the coideal `ker δ` into `ker μ`
(`main.tex` L684, forward direction, valid over any commutative ring `R`). -/
theorem Hom.map_coideal {X Y : SimplyColoredCoalgCat.{u, v} R} (f : X ⟶ Y)
    {x : X.carrier} (hx : x ∈ X.struct.coideal) : f.toCoalgHom x ∈ Y.struct.coideal := by
  rw [X.struct.mem_coideal_iff] at hx; rw [Y.struct.mem_coideal_iff]
  apply Y.struct.toRetraction.ι_injective
  have hc := DFunLike.congr_fun f.retract_comm x
  simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
    SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] at hc
  rw [SimplyColoredCoalgebra.toRetraction_ι, hc, hx, map_zero, map_zero, map_zero]

/-- The induced linear map on coideals `X.coideal →ₗ[R] Y.coideal`. -/
noncomputable def Hom.coidealMap {X Y : SimplyColoredCoalgCat.{u, v} R} (f : X ⟶ Y) :
    X.struct.toRetraction.coideal →ₗ[R] Y.struct.toRetraction.coideal :=
  (f.toCoalgHom.toLinearMap ∘ₗ X.struct.toRetraction.coideal.subtype).codRestrict _ fun x ↦ by
    have hx : (x : X.carrier) ∈ X.struct.coideal := by
      rw [X.struct.mem_coideal_iff, ← SimplyColoredCoalgebra.toRetraction_δ]
      exact X.struct.toRetraction.mem_coideal_iff.mp x.2
    rw [Y.struct.toRetraction.mem_coideal_iff, SimplyColoredCoalgebra.toRetraction_δ]
    exact Y.struct.mem_coideal_iff.mp (f.map_coideal hx)
@[simp] theorem Hom.coe_coidealMap_apply {X Y : SimplyColoredCoalgCat.{u, v} R}
    (f : X ⟶ Y) (x : X.struct.toRetraction.coideal) :
    (f.coidealMap x : Y.carrier) = f.toCoalgHom (x : X.carrier) := (rfl)
theorem Hom.coidealMap_comp_coidealProj {X Y : SimplyColoredCoalgCat.{u, v} R} (f : X ⟶ Y) :
    f.coidealMap ∘ₗ X.struct.toRetraction.coidealProj =
      Y.struct.toRetraction.coidealProj ∘ₗ f.toCoalgHom.toLinearMap := LinearMap.ext fun c ↦ by
  apply Subtype.ext; have hc := DFunLike.congr_fun f.retract_comm c
  simp only [LinearMap.comp_apply, Hom.coe_coidealMap_apply,
    CoalgebraRetraction.coe_coidealProj_apply, CoalgHom.toLinearMap_eq_ofClass,
    CoalgHom.coe_linearMapOfClass, map_sub, SimplyColoredCoalgebra.toRetraction_ι,
    SimplyColoredCoalgebra.toRetraction_δ]
  simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
    SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] at hc
  rw [hc]
end Basic
end SimplyColoredCoalgCat

/-- **Counterexample to Remark (`main.tex` L683–L685) over `R = ℤ`**:
there exists a coalgebra homomorphism `f : (PUnit →₀ ℤ) →ₗc[ℤ] TorsionIntCarrier` such that
`f(ker δ) ⊆ ker μ` holds trivially, yet `f` does not commute with the retraction idempotents
(`μ ∘ f ≠ f|_{C[G]} ∘ δ`). -/
theorem remark_ker_char_counterexample_int :
    let _ := torsionIntCoalg
    let scX := SimplyColoredCoalgebra.ofSetLike ℤ PUnit
    let scY := torsionIntSimplyColored
    ∃ f : (PUnit →₀ ℤ) →ₗc[ℤ] TorsionIntCarrier,
      (∀ x ∈ scX.coideal, f x ∈ scY.coideal) ∧
      scY.toRetraction.idem.comp f ≠ f.comp scX.toRetraction.idem := by
  let _ := torsionIntCoalg
  obtain ⟨t, ht, hne⟩ := cor14_part1_counterexample_torsionInt
  let f : (PUnit →₀ ℤ) →ₗc[ℤ] TorsionIntCarrier :=
    Finsupp.liftGroupLikeCoalgHom fun _ : PUnit ↦ ⟨t, ht⟩
  refine ⟨f, fun x hx ↦ ?_, fun hcomm ↦ ?_⟩
  · rw [SimplyColoredCoalgebra.ofSetLike_coideal, Submodule.mem_bot] at hx
    rw [hx, map_zero]; exact Submodule.zero_mem _
  · have hc := DFunLike.congr_fun hcomm (Finsupp.single PUnit.unit (1 : ℤ))
    have hX := DFunLike.congr_fun (ofSetLike_idem ℤ PUnit) (Finsupp.single PUnit.unit (1 : ℤ))
    simp only [CoalgHom.comp_apply, CoalgHom.id_apply] at hc hX
    rw [hX] at hc
    simp only [f, Finsupp.liftGroupLikeCoalgHom_single, one_smul] at hc
    have _ : ConnectedSpace (PrimeSpectrum ℤ) := connectedSpace_primeSpectrum_of_isDomain ℤ
    obtain ⟨i, hi, -⟩ :=
      Finsupp.isGroupLikeElem_iff_existsUnique_single_one.mp (ht.map torsionIntSimplyColored.δ)
    rw [CoalgebraRetraction.idem_apply, SimplyColoredCoalgebra.toRetraction_δ,
      SimplyColoredCoalgebra.toRetraction_ι, hi, SimplyColoredCoalgebra.ι_single_one] at hc
    exact hne i hc.symm

/-- **Sharp repair of Remark (`main.tex` L683–L685)**: whenever every group-like element of `Y`
is a color of `Y` (`Function.Surjective Y.struct.color`), a coalgebra homomorphism `f : X →ₗc[R] Y`
commutes with the retraction idempotents if and only if `f(ker δ) ⊆ ker μ`. -/
theorem retract_comm_iff_map_coideal_of_surj_color {R : Type u} [CommRing R]
    {X Y : SimplyColoredCoalgCat.{u, v} R} (hsurj : Function.Surjective Y.struct.color)
    (f : X.carrier →ₗc[R] Y.carrier) :
    Y.struct.toRetraction.idem.comp f = f.comp X.struct.toRetraction.idem ↔
      ∀ x ∈ X.struct.coideal, f x ∈ Y.struct.coideal := by
  constructor
  · intro hcomm x hx; exact (⟨f, hcomm⟩ : X ⟶ Y).map_coideal hx
  · intro hco
    have hι : Y.struct.toRetraction.idem.comp (f.comp X.struct.ι) = f.comp X.struct.ι := by
      apply Finsupp.coalgHom_ext_single; intro g
      obtain ⟨h, hh⟩ := hsurj ⟨f (X.struct.color g : X.carrier),
        (X.struct.color g).isGroupLikeElem_val.map f⟩
      have hval : f (X.struct.color g : X.carrier) = (Y.struct.color h : Y.carrier) :=
        (congrArg GroupLike.val hh).symm
      simp only [CoalgHom.comp_apply, SimplyColoredCoalgebra.ι_single_one, hval,
        CoalgebraRetraction.idem_apply, SimplyColoredCoalgebra.toRetraction_δ,
        SimplyColoredCoalgebra.toRetraction_ι, Y.struct.δ_color]
    ext c
    have hmem : (X.struct.toRetraction.coidealProj c : X.carrier) ∈ X.struct.coideal := by
      rw [X.struct.mem_coideal_iff, ← SimplyColoredCoalgebra.toRetraction_δ]
      exact X.struct.toRetraction.mem_coideal_iff.mp (X.struct.toRetraction.coidealProj c).2
    have hproj0 : Y.struct.toRetraction.idem
        (f (X.struct.toRetraction.coidealProj c : X.carrier)) = 0 := by
      rw [CoalgebraRetraction.idem_apply, SimplyColoredCoalgebra.toRetraction_δ,
        Y.struct.mem_coideal_iff.mp (hco _ hmem), map_zero]
    have hsplit := X.struct.toRetraction.eq_ι_δ_add_coidealProj c
    conv_lhs => rw [CoalgHom.comp_apply, hsplit, map_add, map_add, hproj0, add_zero]
    simpa [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply] using
      DFunLike.congr_fun hι (X.struct.δ c)

/-- Specialization of the sharp Remark (`main.tex` L683–L685) over any field `K`. -/
theorem retract_comm_iff_map_coideal_of_field {K : Type u} [Field K]
    {X Y : SimplyColoredCoalgCat.{u, v} K} (f : X.carrier →ₗc[K] Y.carrier) :
    Y.struct.toRetraction.idem.comp f = f.comp X.struct.toRetraction.idem ↔
      ∀ x ∈ X.struct.coideal, f x ∈ Y.struct.coideal :=
  retract_comm_iff_map_coideal_of_surj_color (fun g ↦ by
    obtain ⟨h, hh, -⟩ := cor14_part1_field Y.struct g.isGroupLikeElem_val
    exact ⟨h, GroupLike.ext hh.symm⟩) f

/-- Specialization of the sharp Remark (`main.tex` L683–L685) over an integral domain `R` with
flat codomain coideal. -/
theorem retract_comm_iff_map_coideal_of_domain_flat {R : Type u} [CommRing R] [IsDomain R]
    {X Y : SimplyColoredCoalgCat.{u, v} R} [Module.Flat R Y.struct.coideal]
    (f : X.carrier →ₗc[R] Y.carrier) :
    Y.struct.toRetraction.idem.comp f = f.comp X.struct.toRetraction.idem ↔
      ∀ x ∈ X.struct.coideal, f x ∈ Y.struct.coideal :=
  retract_comm_iff_map_coideal_of_surj_color (fun g ↦ by
    obtain ⟨h, hh, -⟩ := cor14_part1_domain_flat Y.struct g.isGroupLikeElem_val
    exact ⟨h, GroupLike.ext hh.symm⟩) f

/-! ### 4. Proposition `\label{6}` (`main.tex` L718–L742): Reconstruction `C[G] ⊕ V` -/

namespace ReducedColoredCoalgebra

section Reconstruction

variable {R : Type u} {V : Type v} {G : Type w} [CommRing R] [AddCommGroup V] [Module R V]

/-- The underlying `R`-module `C[G] ⊕ V = (G →₀ R) × V` for Proposition `\label{6}`
(`main.tex` L719). -/
abbrev ExtCarrier (_rc : ReducedColoredCoalgebra R V G) : Type (max u v w) := (G →₀ R) × V

/-- The counit on `C[G] ⊕ V`: `ε(a, x) = ε_{C[G]}(a)` (`main.tex` L720). -/
noncomputable def extCounit (rc : ReducedColoredCoalgebra R V G) : rc.ExtCarrier →ₗ[R] R :=
  Coalgebra.counit (R := R) (A := G →₀ R) ∘ₗ LinearMap.fst R (G →₀ R) V
@[simp] theorem extCounit_apply (rc : ReducedColoredCoalgebra R V G) (p : rc.ExtCarrier) :
    rc.extCounit p = Coalgebra.counit (R := R) p.1 := (rfl)

/-- The comultiplication on `C[G] ⊕ V` (`main.tex` L721): on `(a, 0)` it agrees with
`Δ_{C[G]}(a)`, and on `(0, x)` it equals `ρ_l(x) + Δ̄(x) + ρ_r(x)`. -/
noncomputable def extComul (rc : ReducedColoredCoalgebra R V G) :
    rc.ExtCarrier →ₗ[R] rc.ExtCarrier ⊗[R] rc.ExtCarrier :=
  let inl := LinearMap.inl R (G →₀ R) V
  let inr := LinearMap.inr R (G →₀ R) V
  (TensorProduct.map inl inl ∘ₗ Coalgebra.comul (R := R) (A := G →₀ R)).coprod
    (TensorProduct.map inl inr ∘ₗ rc.leftCoact + TensorProduct.map inr inr ∘ₗ rc.rcomul +
      TensorProduct.map inr inl ∘ₗ rc.rightCoact)

theorem extComul_inl (rc : ReducedColoredCoalgebra R V G) (a : G →₀ R) :
    rc.extComul (a, (0 : V)) =
      TensorProduct.map (LinearMap.inl R (G →₀ R) V) (LinearMap.inl R (G →₀ R) V)
        (Coalgebra.comul (R := R) a) := by simp [extComul]

theorem extComul_inr (rc : ReducedColoredCoalgebra R V G) (x : V) :
    rc.extComul ((0 : G →₀ R), x) =
      TensorProduct.map (LinearMap.inl R (G →₀ R) V) (LinearMap.inr R (G →₀ R) V)
          (rc.leftCoact x) +
        TensorProduct.map (LinearMap.inr R (G →₀ R) V) (LinearMap.inr R (G →₀ R) V)
          (rc.rcomul x) +
        TensorProduct.map (LinearMap.inr R (G →₀ R) V) (LinearMap.inl R (G →₀ R) V)
          (rc.rightCoact x) := by simp [extComul]

theorem extComul_inr_of_mem (rc : ReducedColoredCoalgebra R V G) {g' g : G} {x : V}
    (hx : x ∈ rc.grade g' g) :
    rc.extComul ((0 : G →₀ R), x) =
      (Finsupp.single g' (1 : R), (0 : V)) ⊗ₜ[R] ((0 : G →₀ R), x) +
        TensorProduct.map (LinearMap.inr R (G →₀ R) V) (LinearMap.inr R (G →₀ R) V)
          (rc.rcomul x) +
        ((0 : G →₀ R), x) ⊗ₜ[R] (Finsupp.single g (1 : R), (0 : V)) := by
  rw [rc.extComul_inr, rc.leftCoact_of_mem hx, rc.rightCoact_of_mem hx]
  simp [LinearMap.inl_apply, LinearMap.inr_apply]

theorem extComul_single_zero (rc : ReducedColoredCoalgebra R V G) (g : G) :
    rc.extComul (Finsupp.single g (1 : R), (0 : V)) =
      (Finsupp.single g (1 : R), (0 : V)) ⊗ₜ[R] (Finsupp.single g (1 : R), (0 : V)) := by
  rw [rc.extComul_inl, (Finsupp.isGroupLikeElem_single_one R g).comul_eq_tmul_self]
  simp [LinearMap.inl_apply]

private lemma extComul_coassoc_on_graded_tensor (rc : ReducedColoredCoalgebra R V G)
    {g' g : G} {t : V ⊗[R] V}
    (ht : t ∈ ⨆ s : G,
      LinearMap.range (TensorProduct.map (rc.grade g' s).subtype (rc.grade s g).subtype)) :
    let i := LinearMap.inr R (G →₀ R) V
    let e (s : G) : rc.ExtCarrier := (Finsupp.single s (1 : R), 0)
    let A := TensorProduct.assoc R rc.ExtCarrier rc.ExtCarrier rc.ExtCarrier
    A (rc.extComul.rTensor rc.ExtCarrier (TensorProduct.map i i t)) -
      rc.extComul.lTensor rc.ExtCarrier (TensorProduct.map i i t) =
      e g' ⊗ₜ[R] TensorProduct.map i i t - A (TensorProduct.map i i t ⊗ₜ[R] e g) +
        TensorProduct.map i (TensorProduct.map i i)
          ((TensorProduct.assoc R V V V) (rc.rcomul.rTensor V t) - rc.rcomul.lTensor V t) := by
  intro i e A
  let P (t : V ⊗[R] V) : Prop :=
    A (rc.extComul.rTensor rc.ExtCarrier (TensorProduct.map i i t)) -
      rc.extComul.lTensor rc.ExtCarrier (TensorProduct.map i i t) =
      e g' ⊗ₜ[R] TensorProduct.map i i t - A (TensorProduct.map i i t ⊗ₜ[R] e g) +
        TensorProduct.map i (TensorProduct.map i i)
          ((TensorProduct.assoc R V V V) (rc.rcomul.rTensor V t) - rc.rcomul.lTensor V t)
  have hadd : ∀ a b, P a → P b → P (a + b) := fun a b ha hb ↦ by
    have h1 : A (rc.extComul.rTensor rc.ExtCarrier (TensorProduct.map i i (a + b))) -
          rc.extComul.lTensor rc.ExtCarrier (TensorProduct.map i i (a + b)) =
        (A (rc.extComul.rTensor rc.ExtCarrier (TensorProduct.map i i a)) -
          rc.extComul.lTensor rc.ExtCarrier (TensorProduct.map i i a)) +
        (A (rc.extComul.rTensor rc.ExtCarrier (TensorProduct.map i i b)) -
          rc.extComul.lTensor rc.ExtCarrier (TensorProduct.map i i b)) := by
      simp only [map_add]; abel
    change P (a + b); dsimp only [P] at ha hb ⊢; rw [h1, ha, hb]
    simp only [map_add, map_sub, TensorProduct.tmul_add, TensorProduct.add_tmul]; abel
  refine Submodule.iSup_induction (motive := P) _ ht ?_ (by simp [P]) hadd
  rintro s _ ⟨w, rfl⟩
  induction w using TensorProduct.inductionOn with
  | tmul u v =>
      dsimp only [P]
      simp only [TensorProduct.map_tmul, Submodule.coe_subtype, LinearMap.rTensor_tmul,
        LinearMap.lTensor_tmul]
      change A (rc.extComul ((0 : G →₀ R), u.1) ⊗ₜ[R] ((0 : G →₀ R), v.1)) -
          ((0 : G →₀ R), u.1) ⊗ₜ[R] rc.extComul ((0 : G →₀ R), v.1) = _
      rw [rc.extComul_inr_of_mem u.2, rc.extComul_inr_of_mem v.2]
      have hL : A (TensorProduct.map i i (rc.rcomul u.1) ⊗ₜ[R] i v.1) =
          TensorProduct.map i (TensorProduct.map i i)
            ((TensorProduct.assoc R V V V) (rc.rcomul u.1 ⊗ₜ[R] v.1)) := by
        simpa [A] using LinearMap.congr_fun (assoc_comp_map_map i i i) (rc.rcomul u.1 ⊗ₜ[R] v.1)
      have hR : i u.1 ⊗ₜ[R] TensorProduct.map i i (rc.rcomul v.1) =
          TensorProduct.map i (TensorProduct.map i i) (u.1 ⊗ₜ[R] rc.rcomul v.1) := by
        rw [TensorProduct.map_tmul]
      simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, map_sub]
      change (A ((e g' ⊗ₜ[R] i u.1) ⊗ₜ[R] i v.1) +
          A (TensorProduct.map i i (rc.rcomul u.1) ⊗ₜ[R] i v.1) +
          A ((i u.1 ⊗ₜ[R] e s) ⊗ₜ[R] i v.1)) -
        (i u.1 ⊗ₜ[R] (e s ⊗ₜ[R] i v.1) + i u.1 ⊗ₜ[R] TensorProduct.map i i (rc.rcomul v.1) +
          i u.1 ⊗ₜ[R] (i v.1 ⊗ₜ[R] e g)) =
        e g' ⊗ₜ[R] (i u.1 ⊗ₜ[R] i v.1) - A ((i u.1 ⊗ₜ[R] i v.1) ⊗ₜ[R] e g) +
          (TensorProduct.map i (TensorProduct.map i i)
            (TensorProduct.assoc R V V V (rc.rcomul u.1 ⊗ₜ[R] v.1)) -
          TensorProduct.map i (TensorProduct.map i i) (u.1 ⊗ₜ[R] rc.rcomul v.1))
      simp only [A, TensorProduct.assoc_tmul] at hL ⊢; rw [hL, hR]; abel
  | add a b ha hb => rw [map_add]; exact hadd _ _ ha hb

/-- **Proposition `\label{6}` (coalgebra axioms, `main.tex` L724–L742)**:
`C[G] ⊕ V` with `extComul` and `extCounit` is an `R`-coalgebra over any commutative ring `R`. -/
@[instance_reducible] noncomputable def extCoalgebra (rc : ReducedColoredCoalgebra R V G) :
    Coalgebra R rc.ExtCarrier where
  comul := rc.extComul
  counit := rc.extCounit
  coassoc := by
    let inl := LinearMap.inl R (G →₀ R) V; let inr := LinearMap.inr R (G →₀ R) V
    let A := TensorProduct.assoc R rc.ExtCarrier rc.ExtCarrier rc.ExtCarrier
    have h0 : ((0 : G →₀ R), (0 : V)) = 0 := rfl
    apply LinearMap.ext; intro ⟨a, x⟩; rw [prod_split a x, map_add, map_add]; congr 1
    · have h1 : rc.extComul ∘ₗ inl =
          TensorProduct.map inl inl ∘ₗ Coalgebra.comul (R := R) (A := G →₀ R) :=
        LinearMap.ext fun b ↦ rc.extComul_inl b
      have hL : A.toLinearMap ∘ₗ rc.extComul.rTensor rc.ExtCarrier ∘ₗ rc.extComul ∘ₗ inl =
          TensorProduct.map inl (TensorProduct.map inl inl) ∘ₗ
            ((TensorProduct.assoc R (G →₀ R) (G →₀ R) (G →₀ R)).toLinearMap ∘ₗ
              (Coalgebra.comul (R := R) (A := G →₀ R)).rTensor (G →₀ R) ∘ₗ
              Coalgebra.comul (R := R) (A := G →₀ R)) := by
        rw [h1, ← LinearMap.comp_assoc (h := rc.extComul.rTensor _), rTensor_comp_map, h1,
          ← LinearMap.comp_id inl, TensorProduct.map_comp,
          ← LinearMap.comp_assoc (h := A.toLinearMap),
          ← LinearMap.comp_assoc (h := A.toLinearMap), assoc_comp_map_map]
        simp only [LinearMap.comp_assoc, rTensor_eq_map_id, LinearMap.comp_id]
      have hR : rc.extComul.lTensor rc.ExtCarrier ∘ₗ rc.extComul ∘ₗ inl =
          TensorProduct.map inl (TensorProduct.map inl inl) ∘ₗ
            ((Coalgebra.comul (R := R) (A := G →₀ R)).lTensor (G →₀ R) ∘ₗ
              Coalgebra.comul (R := R) (A := G →₀ R)) := by
        rw [h1, ← LinearMap.comp_assoc (h := rc.extComul.lTensor _), lTensor_comp_map, h1,
          ← LinearMap.comp_id inl, TensorProduct.map_comp]
        simp only [LinearMap.comp_assoc, lTensor_eq_map_id, LinearMap.comp_id]
      have heq : A.toLinearMap ∘ₗ rc.extComul.rTensor rc.ExtCarrier ∘ₗ rc.extComul ∘ₗ inl =
          rc.extComul.lTensor rc.ExtCarrier ∘ₗ rc.extComul ∘ₗ inl := by
        rw [hL, hR, Coalgebra.coassoc]
      exact LinearMap.congr_fun heq a
    · refine rc.grade_induction
        (motive := fun y ↦
          (A.toLinearMap ∘ₗ rc.extComul.rTensor rc.ExtCarrier ∘ₗ rc.extComul) ((0 : G →₀ R), y) =
            (rc.extComul.lTensor rc.ExtCarrier ∘ₗ rc.extComul) ((0 : G →₀ R), y))
        (fun g' g y hy ↦ ?_) (by rw [h0]; simp)
        (fun y₁ y₂ h₁ h₂ ↦ by rw [zero_prod_add, map_add, map_add, h₁, h₂]) x
      apply sub_eq_zero.mp; simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap]
      rw [rc.extComul_inr_of_mem hy]
      simp only [map_add, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, rc.extComul_single_zero,
        rc.extComul_inr_of_mem hy, TensorProduct.add_tmul, TensorProduct.tmul_add]
      have hmid := rc.extComul_coassoc_on_graded_tensor (rc.rcomul_grade g' g y hy)
      have hco := LinearMap.congr_fun rc.coassoc y
      simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap] at hco
      dsimp only at hmid; rw [sub_eq_zero.mpr hco, map_zero, add_zero] at hmid
      let e (s : G) : rc.ExtCarrier := (Finsupp.single s (1 : R), 0)
      let T : rc.ExtCarrier ⊗[R] rc.ExtCarrier := TensorProduct.map inr inr (rc.rcomul y)
      change (A ((e g' ⊗ₜ[R] e g') ⊗ₜ[R] inr y) + A (rc.extComul.rTensor rc.ExtCarrier T) +
            (A ((e g' ⊗ₜ[R] inr y) ⊗ₜ[R] e g) + A (T ⊗ₜ[R] e g) +
              A ((inr y ⊗ₜ[R] e g) ⊗ₜ[R] e g))) -
          ((e g' ⊗ₜ[R] (e g' ⊗ₜ[R] inr y) + e g' ⊗ₜ[R] T + e g' ⊗ₜ[R] (inr y ⊗ₜ[R] e g)) +
            rc.extComul.lTensor rc.ExtCarrier T + inr y ⊗ₜ[R] (e g ⊗ₜ[R] e g)) = 0
      simp only [A, TensorProduct.assoc_tmul] at hmid ⊢
      have heq : (e g' ⊗ₜ[R] (e g' ⊗ₜ[R] inr y) + A (rc.extComul.rTensor rc.ExtCarrier T) +
            (e g' ⊗ₜ[R] (inr y ⊗ₜ[R] e g) + A (T ⊗ₜ[R] e g) + inr y ⊗ₜ[R] (e g ⊗ₜ[R] e g))) -
          ((e g' ⊗ₜ[R] (e g' ⊗ₜ[R] inr y) + e g' ⊗ₜ[R] T + e g' ⊗ₜ[R] (inr y ⊗ₜ[R] e g)) +
            rc.extComul.lTensor rc.ExtCarrier T + inr y ⊗ₜ[R] (e g ⊗ₜ[R] e g)) =
          (A (rc.extComul.rTensor rc.ExtCarrier T) - rc.extComul.lTensor rc.ExtCarrier T) -
            (e g' ⊗ₜ[R] T - A (T ⊗ₜ[R] e g)) := by abel
      exact heq.trans (sub_eq_zero.mpr hmid)
  rTensor_counit_comp_comul := by
    let inl := LinearMap.inl R (G →₀ R) V; let inr := LinearMap.inr R (G →₀ R) V
    have h0 : ((0 : G →₀ R), (0 : V)) = 0 := rfl
    apply LinearMap.ext; intro ⟨a, x⟩; rw [prod_split a x, map_add, map_add]; congr 1
    · change rc.extCounit.rTensor rc.ExtCarrier (rc.extComul (a, (0 : V))) = (1 : R) ⊗ₜ[R] (a, 0)
      rw [rc.extComul_inl, ← LinearMap.comp_apply, rTensor_comp_map]
      have h : TensorProduct.map (rc.extCounit ∘ₗ inl) inl =
          inl.lTensor R ∘ₗ (Coalgebra.counit (R := R) (A := G →₀ R)).rTensor (G →₀ R) :=
        TensorProduct.ext' fun _ _ ↦ rfl
      have hc := LinearMap.congr_fun (Coalgebra.rTensor_counit_comp_comul (R := R) (A := G →₀ R)) a
      simp only [LinearMap.comp_apply, TensorProduct.mk_apply] at hc
      rw [h, LinearMap.comp_apply, hc]; rfl
    · refine rc.grade_induction
        (motive := fun y ↦ (rc.extCounit.rTensor rc.ExtCarrier ∘ₗ rc.extComul) ((0 : G →₀ R), y) =
          (1 : R) ⊗ₜ[R] ((0 : G →₀ R), y))
        (fun g' g y hy ↦ ?_) (by rw [h0]; simp)
        (fun y₁ y₂ h₁ h₂ ↦ by rw [zero_prod_add, map_add, TensorProduct.tmul_add, h₁, h₂]) x
      have hcr : rc.extCounit ∘ₗ inr = 0 := LinearMap.ext fun _ ↦ by simp [inr]
      rw [LinearMap.comp_apply, rc.extComul_inr_of_mem hy, map_add, map_add, ← LinearMap.comp_apply,
        rTensor_comp_map, hcr, TensorProduct.map_zero_left, LinearMap.zero_apply, add_zero,
        LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, extCounit_apply, extCounit_apply]
      simp [(Finsupp.isGroupLikeElem_single_one R g').counit_eq_one]
  lTensor_counit_comp_comul := by
    let inl := LinearMap.inl R (G →₀ R) V; let inr := LinearMap.inr R (G →₀ R) V
    have h0 : ((0 : G →₀ R), (0 : V)) = 0 := rfl
    apply LinearMap.ext; intro ⟨a, x⟩; rw [prod_split a x, map_add, map_add]; congr 1
    · change rc.extCounit.lTensor rc.ExtCarrier (rc.extComul (a, (0 : V))) = (a, 0) ⊗ₜ[R] (1 : R)
      rw [rc.extComul_inl, ← LinearMap.comp_apply, lTensor_comp_map]
      have h : TensorProduct.map inl (rc.extCounit ∘ₗ inl) =
          inl.rTensor R ∘ₗ (Coalgebra.counit (R := R) (A := G →₀ R)).lTensor (G →₀ R) :=
        TensorProduct.ext' fun _ _ ↦ rfl
      have hc := LinearMap.congr_fun (Coalgebra.lTensor_counit_comp_comul (R := R) (A := G →₀ R)) a
      simp only [LinearMap.comp_apply, LinearMap.flip_apply, TensorProduct.mk_apply] at hc
      rw [h, LinearMap.comp_apply, hc]; rfl
    · refine rc.grade_induction
        (motive := fun y ↦ (rc.extCounit.lTensor rc.ExtCarrier ∘ₗ rc.extComul) ((0 : G →₀ R), y) =
          ((0 : G →₀ R), y) ⊗ₜ[R] (1 : R))
        (fun g' g y hy ↦ ?_) (by rw [h0]; simp)
        (fun y₁ y₂ h₁ h₂ ↦ by rw [zero_prod_add, map_add, TensorProduct.add_tmul, h₁, h₂]) x
      have hcr : rc.extCounit ∘ₗ inr = 0 := LinearMap.ext fun _ ↦ by simp [inr]
      rw [LinearMap.comp_apply, rc.extComul_inr_of_mem hy, map_add, map_add, ← LinearMap.comp_apply,
        lTensor_comp_map, hcr, TensorProduct.map_zero_right, LinearMap.zero_apply, add_zero,
        LinearMap.lTensor_tmul, LinearMap.lTensor_tmul, extCounit_apply, extCounit_apply]
      simp [(Finsupp.isGroupLikeElem_single_one R g).counit_eq_one]

/-- The projection `δ : C[G] ⊕ V →ₗc[R] C[G]`, `(a, x) ↦ a`, as a coalgebra homomorphism. -/
noncomputable def extRetract (rc : ReducedColoredCoalgebra R V G) :
    let _ := rc.extCoalgebra
    rc.ExtCarrier →ₗc[R] (G →₀ R) :=
  let _ := rc.extCoalgebra; let fst := LinearMap.fst R (G →₀ R) V
  { toLinearMap := fst, counit_comp := rfl
    map_comp_comul := LinearMap.ext fun ⟨a, x⟩ ↦ by
      rw [prod_split a x, map_add, map_add]; congr 1
      · change TensorProduct.map fst fst (rc.extComul (a, (0 : V))) = Coalgebra.comul (R := R) a
        rw [rc.extComul_inl, map_map_apply]
        have hfi : fst ∘ₗ LinearMap.inl R (G →₀ R) V = LinearMap.id := rfl
        rw [hfi, TensorProduct.map_id, LinearMap.id_apply]
      · change TensorProduct.map fst fst (rc.extComul ((0 : G →₀ R), x)) =
          Coalgebra.comul (R := R) (0 : G →₀ R)
        rw [map_zero, rc.extComul_inr, map_add, map_add, map_map_apply, map_map_apply,
          map_map_apply]
        have hfr : fst ∘ₗ LinearMap.inr R (G →₀ R) V = 0 := rfl; simp [hfr] }

/-- **Proposition `\label{6}` (`main.tex` L724–L742)**:
`C[G] ⊕ V` with colors `(single g 1, 0)` and retraction `(a, x) ↦ a` is a simply colored coalgebra
over any commutative ring `R`. -/
noncomputable def toSimplyColored (rc : ReducedColoredCoalgebra R V G) :
    let _ := rc.extCoalgebra
    SimplyColoredCoalgebra R rc.ExtCarrier G := by
  let _ := rc.extCoalgebra
  let inr := LinearMap.inr R (G →₀ R) V; let snd := LinearMap.snd R (G →₀ R) V
  let color : G → GroupLike R rc.ExtCarrier := fun g ↦
    ⟨(Finsupp.single g (1 : R), (0 : V)),
      { counit_eq_one := (Finsupp.isGroupLikeElem_single_one R g).counit_eq_one
        comul_eq_tmul_self := rc.extComul_single_zero g }⟩
  have hδcolor : ∀ g : G, rc.extRetract (color g : rc.ExtCarrier) = Finsupp.single g 1 :=
    fun _ ↦ rfl
  let r : CoalgebraRetraction R rc.ExtCarrier (G →₀ R) :=
    { ι := Finsupp.liftGroupLikeCoalgHom color, δ := rc.extRetract
      retract := Finsupp.coalgHom_ext_single fun g ↦ by
        simp [CoalgHom.comp_apply, Finsupp.liftGroupLikeCoalgHom_single, hδcolor] }
  have hrι : r.ι.toLinearMap = LinearMap.inl R (G →₀ R) V := by
    apply Finsupp.lhom_ext'; intro g; apply LinearMap.ext_ring
    change r.ι (Finsupp.single g (1 : R)) = (Finsupp.single g (1 : R), (0 : V)); simp [r, color]
  have hproj : r.coidealProjEnd = inr ∘ₗ snd := LinearMap.ext fun ⟨a, x⟩ ↦ by
    have hιa : r.ι a = (a, (0 : V)) := LinearMap.congr_fun hrι a
    rw [r.coidealProjEnd_apply]; change (a, x) - r.ι a = (0, x); rw [hιa]; ext <;> simp
  have hrcomul : r.reducedComul ∘ₗ inr = TensorProduct.map inr inr ∘ₗ rc.rcomul :=
    LinearMap.ext fun x ↦ by
      have hx : ((0 : G →₀ R), x) ∈ r.coideal := r.mem_coideal_iff.mpr rfl
      rw [LinearMap.comp_apply, LinearMap.inr_apply, r.reducedComul_eq_map_coidealProjEnd hx, hproj]
      change TensorProduct.map (inr ∘ₗ snd) (inr ∘ₗ snd) (rc.extComul ((0 : G →₀ R), x)) = _
      rw [rc.extComul_inr, map_add, map_add, map_map_apply, map_map_apply, map_map_apply]
      have hsl : snd ∘ₗ LinearMap.inl R (G →₀ R) V = 0 := rfl
      have hsr : snd ∘ₗ LinearMap.inr R (G →₀ R) V = LinearMap.id := rfl
      simp only [LinearMap.comp_assoc, hsl, hsr, LinearMap.comp_zero, LinearMap.comp_id,
        TensorProduct.map_zero_left, TensorProduct.map_zero_right, LinearMap.zero_apply, zero_add,
        add_zero]; rfl
  have hiter : ∀ n : ℕ,
      r.iterReducedComul n ∘ₗ inr = iterTensorMap inr n ∘ₗ iterMap rc.rcomul n := by
    intro n; induction n with
    | zero => simp [r.iterReducedComul_zero]
    | succ n ih =>
        rw [r.iterReducedComul_succ, iterMap_succ, LinearMap.comp_assoc, hrcomul,
          ← LinearMap.comp_assoc, lTensor_comp_map, ih]
        have hstep2 : TensorProduct.map inr (iterTensorMap inr n ∘ₗ iterMap rc.rcomul n) =
            iterTensorMap inr (n + 1) ∘ₗ (iterMap rc.rcomul n).lTensor V :=
          TensorProduct.ext' fun a b ↦ by
            rw [LinearMap.comp_apply, LinearMap.lTensor_tmul, iterTensorMap_succ,
              TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.comp_apply]
        rw [hstep2, LinearMap.comp_assoc]
  exact
    { color := color, δ := rc.extRetract, δ_color := hδcolor
      conilpotent := by
        rw [CoalgebraRetraction.isConilpotent_def]; intro ⟨a, x⟩ hx
        have ha : a = 0 := r.mem_coideal_iff.mp hx; subst ha
        obtain ⟨n, hn⟩ := rc.conilpotent x; refine ⟨n, ?_⟩
        have h := LinearMap.congr_fun (hiter n) x
        rw [LinearMap.comp_apply, LinearMap.inr_apply, LinearMap.comp_apply, hn, map_zero] at h
        exact h }

@[simp] theorem toSimplyColored_color (rc : ReducedColoredCoalgebra R V G) (g : G) :
    let _ := rc.extCoalgebra
    (rc.toSimplyColored.color g : rc.ExtCarrier) = (Finsupp.single g (1 : R), (0 : V)) := (rfl)

@[simp] theorem toSimplyColored_δ_apply (rc : ReducedColoredCoalgebra R V G) (p : rc.ExtCarrier) :
    let _ := rc.extCoalgebra
    rc.toSimplyColored.δ p = p.1 := (rfl)

theorem toSimplyColored_ι_apply (rc : ReducedColoredCoalgebra R V G) (a : G →₀ R) :
    let _ := rc.extCoalgebra
    rc.toSimplyColored.ι a = (a, (0 : V)) := by
  let _ := rc.extCoalgebra
  have h : rc.toSimplyColored.ι.toLinearMap = LinearMap.inl R (G →₀ R) V := by
    apply Finsupp.lhom_ext'; intro g; apply LinearMap.ext_ring
    change rc.toSimplyColored.ι (Finsupp.single g (1 : R)) = (Finsupp.single g (1 : R), (0 : V))
    simp
  exact LinearMap.congr_fun h a

theorem toSimplyColored_coidealProj_apply (rc : ReducedColoredCoalgebra R V G)
    (p : rc.ExtCarrier) :
    let _ := rc.extCoalgebra
    (rc.toSimplyColored.toRetraction.coidealProj p : rc.ExtCarrier) = ((0 : G →₀ R), p.2) := by
  let _ := rc.extCoalgebra
  rw [CoalgebraRetraction.coe_coidealProj_apply, SimplyColoredCoalgebra.toRetraction_ι,
    SimplyColoredCoalgebra.toRetraction_δ, rc.toSimplyColored_δ_apply, rc.toSimplyColored_ι_apply]
  ext <;> simp

theorem inr_mem_toSimplyColored_piece_iff (rc : ReducedColoredCoalgebra R V G)
    {g' g : G} {x : V} :
    let _ := rc.extCoalgebra
    ((0 : G →₀ R), x) ∈ rc.toSimplyColored.piece g' g ↔ x ∈ rc.grade g' g := by
  let _ := rc.extCoalgebra
  let fst := LinearMap.fst R (G →₀ R) V; let snd := LinearMap.snd R (G →₀ R) V
  let inl := LinearMap.inl R (G →₀ R) V; let inr := LinearMap.inr R (G →₀ R) V
  have hfl : fst ∘ₗ inl = LinearMap.id := rfl
  have hfr : fst ∘ₗ inr = 0 := rfl; have hsi : snd ∘ₗ inr = LinearMap.id := rfl
  have hl : rc.toSimplyColored.toRetraction.leftCoact ((0 : G →₀ R), x) =
      inr.lTensor (G →₀ R) (rc.leftCoact x) := by
    rw [CoalgebraRetraction.leftCoact_def, LinearMap.comp_apply,
      SimplyColoredCoalgebra.toRetraction_δ]
    change fst.rTensor rc.ExtCarrier (rc.extComul ((0 : G →₀ R), x)) = _
    rw [rc.extComul_inr, map_add, map_add,
      ← LinearMap.comp_apply (f := fst.rTensor rc.ExtCarrier),
      ← LinearMap.comp_apply (f := fst.rTensor rc.ExtCarrier),
      ← LinearMap.comp_apply (f := fst.rTensor rc.ExtCarrier),
      rTensor_comp_map, rTensor_comp_map, rTensor_comp_map, hfl, hfr]
    simp [lTensor_eq_map_id]; rfl
  have hr : rc.toSimplyColored.toRetraction.rightCoact ((0 : G →₀ R), x) =
      inr.rTensor (G →₀ R) (rc.rightCoact x) := by
    rw [CoalgebraRetraction.rightCoact_def, LinearMap.comp_apply,
      SimplyColoredCoalgebra.toRetraction_δ]
    change fst.lTensor rc.ExtCarrier (rc.extComul ((0 : G →₀ R), x)) = _
    rw [rc.extComul_inr, map_add, map_add,
      ← LinearMap.comp_apply (f := fst.lTensor rc.ExtCarrier),
      ← LinearMap.comp_apply (f := fst.lTensor rc.ExtCarrier),
      ← LinearMap.comp_apply (f := fst.lTensor rc.ExtCarrier),
      lTensor_comp_map, lTensor_comp_map, lTensor_comp_map, hfl, hfr]
    simp [rTensor_eq_map_id]; rfl
  rw [SimplyColoredCoalgebra.piece_def, CoalgebraRetraction.mem_piece_iff, hl, hr]
  refine ⟨fun ⟨hlx, hrx⟩ ↦ rc.mem_grade_of_coacts ?_ ?_, fun hx ↦ ?_⟩
  · have := congrArg (snd.lTensor (G →₀ R)) hlx
    rw [← LinearMap.comp_apply, ← LinearMap.lTensor_comp] at this; simpa [hsi, snd] using this
  · have := congrArg (snd.rTensor (G →₀ R)) hrx
    rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp] at this; simpa [hsi, snd] using this
  · rw [rc.leftCoact_of_mem hx, rc.rightCoact_of_mem hx]; simp [inr, LinearMap.inr_apply]

end Reconstruction
end ReducedColoredCoalgebra

/-! ### 5. Proposition `\label{7}` & Corollary (`main.tex` L746–L762) -/

private lemma sc_δ_ι {R : Type u} {C : Type v} {G : Type w} [CommRing R] [AddCommGroup C]
    [Module R C] [Coalgebra R C] (sc : SimplyColoredCoalgebra R C G) (a : G →₀ R) :
    sc.δ (sc.ι a) = a := by
  simpa only [SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] using
    sc.toRetraction.δ_ι a

/-- **Proposition `\label{7}` (backward direction, `main.tex` L747–L754)**:
over any commutative ring `R`, the reconstruction `C[G] ⊕ V` extends to a functor
`ReducedColoredCoalgCat R ⥤ SimplyColoredCoalgCat R` sending `(f̄, i)` to
`Finsupp.mapDomain i × f̄`. -/
@[expose] noncomputable def reducedToSimplyFunctor (R : Type u) [CommRing R] :
    ReducedColoredCoalgCat.{u, v} R ⥤ SimplyColoredCoalgCat.{u, v} R where
  obj X := let _ := X.struct.extCoalgebra
    SimplyColoredCoalgCat.of X.struct.ExtCarrier X.Color X.struct.toSimplyColored
  map {X Y} f :=
    let _ := X.struct.extCoalgebra; let _ := Y.struct.extCoalgebra
    let lin : X.struct.ExtCarrier →ₗ[R] Y.struct.ExtCarrier :=
      LinearMap.prodMap (Finsupp.lmapDomain R R f.colorMap) f.toLinearMap
    let coalgHom : X.struct.ExtCarrier →ₗc[R] Y.struct.ExtCarrier :=
      { toLinearMap := lin
        counit_comp := LinearMap.ext fun ⟨a, _⟩ ↦ by
          change Coalgebra.counit (R := R) (Finsupp.mapDomain f.colorMap a) =
            Coalgebra.counit (R := R) a
          simpa [Finsupp.mapDomainCoalgHom_apply] using
            CoalgHomClass.counit_comp_apply (Finsupp.mapDomainCoalgHom R f.colorMap) a
        map_comp_comul := LinearMap.ext fun ⟨a, x⟩ ↦ by
          have h0X : ((0 : X.Color →₀ R), (0 : X.carrier)) = 0 := rfl
          have h0Y : ((0 : Y.Color →₀ R), (0 : Y.carrier)) = 0 := rfl
          rw [prod_split a x, map_add, map_add]; congr 1
          · simp only [LinearMap.comp_apply]
            have hlin_a : lin (a, (0 : X.carrier)) = (Finsupp.mapDomain f.colorMap a, 0) := by
              ext <;> simp [lin]
            change TensorProduct.map lin lin (X.struct.extComul (a, (0 : X.carrier))) =
              Y.struct.extComul (lin (a, (0 : X.carrier)))
            rw [hlin_a, X.struct.extComul_inl, Y.struct.extComul_inl, map_map_apply]
            have hlin : lin ∘ₗ LinearMap.inl R (X.Color →₀ R) X.carrier =
                LinearMap.inl R (Y.Color →₀ R) Y.carrier ∘ₗ
                  (Finsupp.mapDomainCoalgHom R f.colorMap).toLinearMap :=
              LinearMap.ext fun _ ↦ by ext <;> simp [lin]
            have hm := LinearMap.congr_fun
              (Finsupp.mapDomainCoalgHom R f.colorMap).map_comp_comul a
            simp only [LinearMap.comp_apply, CoalgHom.toLinearMap_eq_ofClass,
              CoalgHom.coe_linearMapOfClass, Finsupp.mapDomainCoalgHom_apply] at hm
            rw [hlin, TensorProduct.map_comp, LinearMap.comp_apply]
            exact congrArg (TensorProduct.map (LinearMap.inl R (Y.Color →₀ R) Y.carrier)
              (LinearMap.inl R (Y.Color →₀ R) Y.carrier)) hm
          · simp only [LinearMap.comp_apply]
            change TensorProduct.map lin lin (X.struct.extComul ((0 : X.Color →₀ R), x)) =
              Y.struct.extComul (lin ((0 : X.Color →₀ R), x))
            have hlin_x : ∀ y,
                lin ((0 : X.Color →₀ R), y) = ((0 : Y.Color →₀ R), f.toLinearMap y) :=
              fun _ ↦ by ext <;> simp [lin]
            rw [hlin_x]
            refine X.struct.grade_induction
              (motive := fun y ↦
                TensorProduct.map lin lin (X.struct.extComul ((0 : X.Color →₀ R), y)) =
                  Y.struct.extComul ((0 : Y.Color →₀ R), f.toLinearMap y))
              (fun g' g y hy ↦ ?_) (by rw [map_zero, h0X, map_zero, map_zero, h0Y, map_zero])
              (fun y₁ y₂ h₁ h₂ ↦ by
                rw [zero_prod_add, map_add, map_add, map_add, zero_prod_add, map_add, h₁, h₂]) x
            rw [X.struct.extComul_inr_of_mem hy,
              Y.struct.extComul_inr_of_mem (f.map_grade g' g y hy),
              map_add, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul, map_map_apply]
            have hlinr : lin ∘ₗ LinearMap.inr R (X.Color →₀ R) X.carrier =
                LinearMap.inr R (Y.Color →₀ R) Y.carrier ∘ₗ f.toLinearMap :=
              LinearMap.ext fun _ ↦ by ext <;> simp [lin]
            have hrc := LinearMap.congr_fun f.map_rcomul y
            simp only [LinearMap.comp_apply] at hrc
            rw [hlinr, TensorProduct.map_comp, LinearMap.comp_apply, hrc, hlin_x y]
            have h1 : ∀ s : X.Color, lin (Finsupp.single s (1 : R), (0 : X.carrier)) =
                (Finsupp.single (f.colorMap s) (1 : R), (0 : Y.carrier)) :=
              fun _ ↦ by ext <;> simp [lin]
            rw [h1 g', h1 g] }
    { toCoalgHom := coalgHom
      retract_comm := CoalgHom.ext fun ⟨a, _⟩ ↦ by
        simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
          SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι]
        rw [Y.struct.toSimplyColored_δ_apply, Y.struct.toSimplyColored_ι_apply,
          X.struct.toSimplyColored_δ_apply, X.struct.toSimplyColored_ι_apply]
        change (Finsupp.mapDomain f.colorMap a, (0 : Y.carrier)) =
          (Finsupp.mapDomain f.colorMap a, f.toLinearMap 0); simp }
  map_id X := by
    let _ := X.struct.extCoalgebra
    exact SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun ⟨a, x⟩ ↦ by
      change (Finsupp.mapDomain _root_.id a, x) = (a, x); simp)
  map_comp {X Y Z} f g := by
    let _ := X.struct.extCoalgebra; let _ := Z.struct.extCoalgebra
    exact SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun ⟨a, x⟩ ↦ by
      change (Finsupp.mapDomain (g.colorMap ∘ f.colorMap) a, g.toLinearMap (f.toLinearMap x)) =
        (Finsupp.mapDomain g.colorMap (Finsupp.mapDomain f.colorMap a),
          g.toLinearMap (f.toLinearMap x)); rw [Finsupp.mapDomain_comp])

/-- **Counterexample to Proposition `\label{7}` (forward direction) over a disconnected ring
(`R = ZMod 6`, `main.tex` L746–L762)**:
there exists a morphism `f : ofSetLike (ZMod 6) PUnit ⟶ ofSetLike (ZMod 6) (Fin 2)` in
`SimplyColoredCoalgCat (ZMod 6)` sending `single () 1 ↦ 3 • single 0 1 + 4 • single 1 1`
that is not induced by any map of sets `i : PUnit → Fin 2`. -/
theorem prop7_forward_counterexample_zmod6 :
    ∃ f : SimplyColoredCoalgCat.ofSetLike.{0, 0} (ZMod 6) PUnit ⟶
        SimplyColoredCoalgCat.ofSetLike.{0, 0} (ZMod 6) (Fin 2),
      f.toCoalgHom (Finsupp.single PUnit.unit (1 : ZMod 6)) =
        (3 : ZMod 6) • Finsupp.single (0 : Fin 2) (1 : ZMod 6) +
          (4 : ZMod 6) • Finsupp.single (1 : Fin 2) (1 : ZMod 6) ∧
      ∀ i : PUnit → Fin 2, f.toCoalgHom ≠ Finsupp.mapDomainCoalgHom (ZMod 6) i := by
  let t : Fin 2 →₀ ZMod 6 :=
    (3 : ZMod 6) • Finsupp.single (0 : Fin 2) 1 + (4 : ZMod 6) • Finsupp.single (1 : Fin 2) 1
  have ht_eq : t = Finsupp.single (0 : Fin 2) (3 : ZMod 6) + Finsupp.single 1 4 := by
    simp [t, Finsupp.smul_single]
  have ht : IsGroupLikeElem (ZMod 6) t := by
    refine ⟨?_, ?_⟩
    · change Coalgebra.counit (R := ZMod 6) t = 1
      rw [ht_eq]; simp only [map_add, Finsupp.counit_single, CommSemiring.counit_apply]; decide
    · have hs : ∀ (i j : Fin 2) (a b : ZMod 6),
          Finsupp.single i a ⊗ₜ[ZMod 6] Finsupp.single j b =
            (a * b) • (Finsupp.single i (1 : ZMod 6) ⊗ₜ[ZMod 6] Finsupp.single j 1) := by
        intro i j a b
        have ha : Finsupp.single i a = a • Finsupp.single i (1 : ZMod 6) := by simp
        have hb : Finsupp.single j b = b • Finsupp.single j (1 : ZMod 6) := by simp
        rw [ha, hb, TensorProduct.tmul_smul, TensorProduct.smul_tmul', smul_smul, mul_comm b a,
          TensorProduct.smul_tmul']
      change Coalgebra.comul (R := ZMod 6) t = t ⊗ₜ[ZMod 6] t; rw [ht_eq]
      simp only [map_add, Finsupp.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul,
        Finsupp.lsingle_apply, TensorProduct.add_tmul, TensorProduct.tmul_add]
      rw [hs 0 0 1 3, hs 1 1 1 4, hs 0 0 3 3, hs 0 1 3 4, hs 1 0 4 3, hs 1 1 4 4,
        one_mul, one_mul, (by decide : (3 : ZMod 6) * 3 = 3), (by decide : (3 : ZMod 6) * 4 = 0),
        (by decide : (4 : ZMod 6) * 3 = 0), (by decide : (4 : ZMod 6) * 4 = 4),
        zero_smul, zero_smul, add_zero, zero_add]
  let fHom : (PUnit →₀ ZMod 6) →ₗc[ZMod 6] (Fin 2 →₀ ZMod 6) :=
    Finsupp.liftGroupLikeCoalgHom fun _ : PUnit ↦ ⟨t, ht⟩
  refine ⟨⟨fHom, ?_⟩, by simp [fHom, ht_eq], fun i hi ↦ ?_⟩
  · change (SimplyColoredCoalgebra.ofSetLike (ZMod 6) (Fin 2)).toRetraction.idem.comp fHom =
      fHom.comp (SimplyColoredCoalgebra.ofSetLike (ZMod 6) PUnit).toRetraction.idem
    rw [ofSetLike_idem (ZMod 6) (Fin 2), ofSetLike_idem (ZMod 6) PUnit]; ext _; rfl
  · have hval := DFunLike.congr_fun hi (Finsupp.single PUnit.unit (1 : ZMod 6))
    simp only [fHom, Finsupp.liftGroupLikeCoalgHom_single, one_smul,
      Finsupp.mapDomainCoalgHom_single] at hval; rw [ht_eq] at hval
    match h0 : i PUnit.unit with
    | ⟨0, _⟩ => rw [h0] at hval; exact absurd (by
        simpa using congrArg (fun u : Fin 2 →₀ ZMod 6 ↦ u 1) hval : (4 : ZMod 6) = 0) (by decide)
    | ⟨1, _⟩ => rw [h0] at hval; exact absurd (by
        simpa using congrArg (fun u : Fin 2 →₀ ZMod 6 ↦ u 0) hval : (3 : ZMod 6) = 0) (by decide)

/-! #### Associated reduced colored coalgebra and splitting equivalence -/

section ToReduced
variable {R : Type u} [CommRing R]

/-- The reduced colored coalgebra `(I, G)` associated to any simply colored coalgebra `(C, G, δ)`
over an arbitrary commutative ring `R` (`main.tex` L687–L697, L761). -/
noncomputable def SimplyColoredCoalgebra.toReduced {C : Type v} {G : Type w}
    [AddCommGroup C] [Module R C] [Coalgebra R C] (sc : SimplyColoredCoalgebra R C G) :
    ReducedColoredCoalgebra R sc.toRetraction.coideal G := by
  let r := sc.toRetraction; let I := r.coideal; let π := r.coidealProj
  let rcomul : I →ₗ[R] I ⊗[R] I :=
    TensorProduct.map π π ∘ₗ Coalgebra.comul (R := R) (A := C) ∘ₗ I.subtype
  have hkill : TensorProduct.map π π ∘ₗ Coalgebra.comul (R := R) (A := C) ∘ₗ
      r.idem.toLinearMap = 0 := by
    have h0 : π ∘ₗ r.idem.toLinearMap = 0 := LinearMap.ext fun c ↦ r.coidealProj_idem c
    rw [r.idem.map_comp_comul.symm, ← LinearMap.comp_assoc, ← TensorProduct.map_comp, h0,
      TensorProduct.map_zero_left, LinearMap.zero_comp]
  have hrπ : rcomul ∘ₗ π = TensorProduct.map π π ∘ₗ Coalgebra.comul (R := R) (A := C) := by
    change (TensorProduct.map π π ∘ₗ Coalgebra.comul (R := R) (A := C) ∘ₗ I.subtype) ∘ₗ π = _
    rw [LinearMap.comp_assoc, LinearMap.comp_assoc, r.subtype_comp_coidealProj,
      r.coidealProjEnd_def, LinearMap.comp_sub, LinearMap.comp_sub, LinearMap.comp_id, hkill]
    exact LinearMap.ext fun _ ↦ by simp
  have hiter : ∀ n : ℕ, iterMap rcomul n ∘ₗ π = iterTensorMap π n ∘ₗ iterComul R n := by
    intro n; induction n with
    | zero => simp
    | succ n ih =>
        rw [iterMap_succ, iterComul_succ, LinearMap.comp_assoc, hrπ, ← LinearMap.comp_assoc,
          lTensor_comp_map, ih]
        have h2 : TensorProduct.map π (iterTensorMap π n ∘ₗ iterComul R (C := C) n) =
            iterTensorMap π (n + 1) ∘ₗ (iterComul R (C := C) n).lTensor C :=
          TensorProduct.ext' fun a b ↦ by
            rw [LinearMap.comp_apply, LinearMap.lTensor_tmul, iterTensorMap_succ,
              TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.comp_apply]
        rw [h2, LinearMap.comp_assoc]
  refine
    { grade := fun g' g ↦ (r.piece g' g).comap I.subtype
      iSup_grade := by
        classical exact DirectSum.IsInternal.submodule_iSup_eq_top r.isInternal_coideal_piece
      iSupIndep_grade := by
        classical exact DirectSum.IsInternal.submodule_iSupIndep r.isInternal_coideal_piece
      rcomul := rcomul, coassoc := ?_
      conilpotent := fun x ↦ by
        obtain ⟨n, hn⟩ := r.isConilpotent_iff_forall_iterComul.mp sc.toRetraction_isConilpotent
          (x : C)
        refine ⟨n, ?_⟩
        have h := LinearMap.congr_fun (hiter n) (x : C)
        have hπx : π (x : C) = x := LinearMap.congr_fun r.coidealProj_comp_subtype x
        rw [LinearMap.comp_apply, LinearMap.comp_apply, hπx, hn] at h; exact h
      rcomul_grade := fun g' g x hx ↦ r.coidealReducedComul_mem_iSup_piece hx }
  have hL : rcomul.rTensor I ∘ₗ TensorProduct.map π π =
      TensorProduct.map (TensorProduct.map π π) π ∘ₗ
        (Coalgebra.comul (R := R) (A := C)).rTensor C := by
    rw [rTensor_comp_map, hrπ, ← LinearMap.comp_id π, TensorProduct.map_comp, rTensor_eq_map_id]
    simp only [LinearMap.comp_id]
  have hR : rcomul.lTensor I ∘ₗ TensorProduct.map π π =
      TensorProduct.map π (TensorProduct.map π π) ∘ₗ
        (Coalgebra.comul (R := R) (A := C)).lTensor C := by
    rw [lTensor_comp_map, hrπ, ← LinearMap.comp_id π, TensorProduct.map_comp, lTensor_eq_map_id]
    simp only [LinearMap.comp_id]
  have hLHS : (TensorProduct.assoc R I I I).toLinearMap ∘ₗ rcomul.rTensor I ∘ₗ rcomul =
      TensorProduct.map π (TensorProduct.map π π) ∘ₗ
        ((TensorProduct.assoc R C C C).toLinearMap ∘ₗ
          (Coalgebra.comul (R := R) (A := C)).rTensor C ∘ₗ
          Coalgebra.comul (R := R) (A := C)) ∘ₗ I.subtype := by
    change (TensorProduct.assoc R I I I).toLinearMap ∘ₗ rcomul.rTensor I ∘ₗ
        (TensorProduct.map π π ∘ₗ Coalgebra.comul (R := R) (A := C) ∘ₗ I.subtype) = _
    rw [← LinearMap.comp_assoc (h := rcomul.rTensor I), hL,
      ← LinearMap.comp_assoc (h := (TensorProduct.assoc R I I I).toLinearMap),
      ← LinearMap.comp_assoc (h := (TensorProduct.assoc R I I I).toLinearMap),
      assoc_comp_map_map]; simp only [LinearMap.comp_assoc]
  have hRHS : rcomul.lTensor I ∘ₗ rcomul =
      TensorProduct.map π (TensorProduct.map π π) ∘ₗ
        ((Coalgebra.comul (R := R) (A := C)).lTensor C ∘ₗ
          Coalgebra.comul (R := R) (A := C)) ∘ₗ I.subtype := by
    change rcomul.lTensor I ∘ₗ
        (TensorProduct.map π π ∘ₗ Coalgebra.comul (R := R) (A := C) ∘ₗ I.subtype) = _
    rw [← LinearMap.comp_assoc (h := rcomul.lTensor I), hR]; simp only [LinearMap.comp_assoc]
  rw [hLHS, hRHS, Coalgebra.coassoc]

@[simp] theorem SimplyColoredCoalgebra.toReduced_grade {C : Type v} {G : Type w}
    [AddCommGroup C] [Module R C] [Coalgebra R C] (sc : SimplyColoredCoalgebra R C G) (g' g : G) :
    sc.toReduced.grade g' g = (sc.piece g' g).comap sc.toRetraction.coideal.subtype := by
  rw [sc.piece_def]; rfl

@[simp] theorem SimplyColoredCoalgebra.toReduced_rcomul {C : Type v} {G : Type w}
    [AddCommGroup C] [Module R C] [Coalgebra R C] (sc : SimplyColoredCoalgebra R C G) :
    sc.toReduced.rcomul =
      TensorProduct.map sc.toRetraction.coidealProj sc.toRetraction.coidealProj ∘ₗ
        Coalgebra.comul (R := R) (A := C) ∘ₗ sc.toRetraction.coideal.subtype := (rfl)

/-- Unit coalgebra equivalence `C[G] ⊕ I ≃ₗc[R] C` from `splitEquiv.symm`. -/
private noncomputable def unitSplitCoalgEquiv (X : SimplyColoredCoalgCat.{u, v} R) :
    let _ := X.struct.toReduced.extCoalgebra
    X.struct.toReduced.ExtCarrier ≃ₗc[R] X.carrier :=
  let sc := X.struct; let r := sc.toRetraction; let rc := sc.toReduced; let _ := rc.extCoalgebra
  { r.splitEquiv.symm with
    counit_comp := LinearMap.ext fun ⟨a, x⟩ ↦ by
      simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
        CoalgebraRetraction.splitEquiv_symm_apply]
      change Coalgebra.counit (R := R) (r.ι a + (x : X.carrier)) = Coalgebra.counit (R := R) a
      rw [map_add, CoalgHomClass.counit_comp_apply r.ι a]
      have hx0 : Coalgebra.counit (R := R) (x : X.carrier) = 0 := by
        rw [← CoalgHomClass.counit_comp_apply r.δ (x : X.carrier),
          r.mem_coideal_iff.mp x.2, map_zero]
      rw [hx0, add_zero]
    map_comp_comul := LinearMap.ext fun ⟨a, x⟩ ↦ by
      have h0 : ((0 : X.Color →₀ R), (0 : r.coideal)) = 0 := rfl
      rw [prod_split a x, map_add, map_add]; congr 1
      · simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
          CoalgebraRetraction.splitEquiv_symm_apply, ZeroMemClass.coe_zero, add_zero]
        change TensorProduct.map r.splitEquiv.symm.toLinearMap r.splitEquiv.symm.toLinearMap
            (rc.extComul (a, (0 : r.coideal))) = Coalgebra.comul (R := R) (r.ι a)
        rw [rc.extComul_inl, map_map_apply]
        have h1 : r.splitEquiv.symm.toLinearMap ∘ₗ LinearMap.inl R (X.Color →₀ R) r.coideal =
            r.ι.toLinearMap := LinearMap.ext fun _ ↦ by simp
        rw [h1]; exact LinearMap.congr_fun r.ι.map_comp_comul a
      · simp only [LinearMap.comp_apply, LinearEquiv.coe_toLinearMap]
        refine rc.grade_induction
          (motive := fun y ↦
            TensorProduct.map r.splitEquiv.symm.toLinearMap r.splitEquiv.symm.toLinearMap
                (rc.extComul ((0 : X.Color →₀ R), y)) =
              Coalgebra.comul (R := R) (r.splitEquiv.symm ((0 : X.Color →₀ R), y)))
          (fun g' g y hy ↦ ?_) (by rw [h0]; simp)
          (fun y₁ y₂ h₁ h₂ ↦ by rw [zero_prod_add, map_add, map_add, map_add, map_add, h₁, h₂]) x
        rw [rc.extComul_inr_of_mem hy, map_add, map_add, TensorProduct.map_tmul,
          TensorProduct.map_tmul, map_map_apply]
        have h2 : r.splitEquiv.symm.toLinearMap ∘ₗ LinearMap.inr R (X.Color →₀ R) r.coideal =
            r.coideal.subtype := LinearMap.ext fun _ ↦ by simp
        rw [h2]
        have hred : TensorProduct.map r.coideal.subtype r.coideal.subtype (rc.rcomul y) =
            r.reducedComul (y : X.carrier) := by
          simp only [rc, SimplyColoredCoalgebra.toReduced_rcomul, LinearMap.comp_apply,
            Submodule.coe_subtype]
          rw [map_map_apply, r.subtype_comp_coidealProj]
          exact (r.reducedComul_eq_map_coidealProjEnd y.2).symm
        have hform := sc.reducedComul_of_mem_piece
          (by rw [SimplyColoredCoalgebra.toReduced_grade] at hy; exact hy :
            (y : X.carrier) ∈ sc.piece g' g)
        simp only [LinearEquiv.coe_toLinearMap, CoalgebraRetraction.splitEquiv_symm_apply,
          map_zero, zero_add, ZeroMemClass.coe_zero, add_zero, hred, hform, r,
          SimplyColoredCoalgebra.toRetraction_ι, SimplyColoredCoalgebra.ι_single_one]
        abel }

private lemma unitSplitCoalgEquiv_apply (X : SimplyColoredCoalgCat.{u, v} R)
    (p : X.struct.toReduced.ExtCarrier) :
    let _ := X.struct.toReduced.extCoalgebra
    unitSplitCoalgEquiv X p = X.struct.ι p.1 + (p.2 : X.carrier) := by
  let _ := X.struct.toReduced.extCoalgebra; change X.struct.toRetraction.splitEquiv.symm p = _
  simpa only [SimplyColoredCoalgebra.toRetraction_ι] using
    X.struct.toRetraction.splitEquiv_symm_apply p

private lemma unitSplitCoalgEquiv_symm_apply (X : SimplyColoredCoalgCat.{u, v} R)
    (c : X.carrier) :
    let _ := X.struct.toReduced.extCoalgebra
    (unitSplitCoalgEquiv X).symm c =
      (X.struct.δ c, X.struct.toRetraction.coidealProj c) := by
  let _ := X.struct.toReduced.extCoalgebra; change X.struct.toRetraction.splitEquiv c = _
  simpa only [SimplyColoredCoalgebra.toRetraction_δ] using X.struct.toRetraction.splitEquiv_apply c

end ToReduced

/-! #### Forward functor and categorical equivalence over connected-spectrum rings -/

section ColorMap
variable {R : Type u} [CommRing R] [ConnectedSpace (PrimeSpectrum R)]

/-- The induced color map `X.Color → Y.Color` of a morphism in `SimplyColoredCoalgCat R` over a
ring with connected prime spectrum (`main.tex` L750). -/
noncomputable def SimplyColoredCoalgCat.Hom.colorMap {X Y : SimplyColoredCoalgCat.{u, v} R}
    (f : X ⟶ Y) : X.Color → Y.Color :=
  (Finsupp.mapDomainCoalgHomEquiv R X.Color Y.Color).symm
    (Y.struct.δ.comp (f.toCoalgHom.comp X.struct.ι))

theorem SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap
    {X Y : SimplyColoredCoalgCat.{u, v} R} (f : X ⟶ Y) :
    Finsupp.mapDomainCoalgHom R f.colorMap = Y.struct.δ.comp (f.toCoalgHom.comp X.struct.ι) := by
  rw [← Finsupp.mapDomainCoalgHomEquiv_apply R X.Color Y.Color]
  exact (Finsupp.mapDomainCoalgHomEquiv R X.Color Y.Color).apply_symm_apply _

theorem SimplyColoredCoalgCat.Hom.δ_comp_eq_mapDomain_comp_δ
    {X Y : SimplyColoredCoalgCat.{u, v} R} (f : X ⟶ Y) :
    Y.struct.δ.comp f.toCoalgHom = (Finsupp.mapDomainCoalgHom R f.colorMap).comp X.struct.δ := by
  apply CoalgHom.ext; intro c; apply Y.struct.toRetraction.ι_injective
  have hc := DFunLike.congr_fun f.retract_comm c
  have hc2 := DFunLike.congr_fun f.retract_comm (X.struct.ι (X.struct.δ c))
  simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
    SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] at hc hc2
  rw [sc_δ_ι] at hc2
  have hmd := DFunLike.congr_fun f.mapDomainCoalgHom_colorMap (X.struct.δ c)
  simp only [CoalgHom.comp_apply] at hmd ⊢
  rw [SimplyColoredCoalgebra.toRetraction_ι, hmd, hc2, hc]

end ColorMap

/-- **Sharp repair of Proposition `\label{7}` (forward direction, `main.tex` L746–L750)**:
over any commutative ring `R` with connected prime spectrum, there is a functor
`SimplyColoredCoalgCat R ⥤ ReducedColoredCoalgCat R` sending `(C, G, δ)` to `(ker δ, G)`. -/
@[expose] noncomputable def simplyToReducedFunctor (R : Type u) [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] :
    SimplyColoredCoalgCat.{u, v} R ⥤ ReducedColoredCoalgCat.{u, v} R where
  obj X := ReducedColoredCoalgCat.of X.struct.toRetraction.coideal X.Color X.struct.toReduced
  map {X Y} f :=
    { toLinearMap := f.coidealMap, colorMap := f.colorMap
      map_grade := fun g' g x hx ↦ by
        rw [SimplyColoredCoalgebra.toReduced_grade, Submodule.mem_comap, Submodule.coe_subtype,
          SimplyColoredCoalgCat.Hom.coe_coidealMap_apply, SimplyColoredCoalgebra.piece_def,
          CoalgebraRetraction.mem_piece_iff]
        have hx' : (x : X.carrier) ∈ X.struct.toRetraction.piece g' g := hx
        rw [CoalgebraRetraction.mem_piece_iff, CoalgebraRetraction.leftCoact_def,
          CoalgebraRetraction.rightCoact_def, LinearMap.comp_apply, LinearMap.comp_apply] at hx'
        have hδf : Y.struct.δ.toLinearMap ∘ₗ f.toCoalgHom.toLinearMap =
            (Finsupp.mapDomainCoalgHom R f.colorMap).toLinearMap ∘ₗ X.struct.δ.toLinearMap :=
          congrArg CoalgHom.toLinearMap f.δ_comp_eq_mapDomain_comp_δ
        have hcom : Coalgebra.comul (R := R) (f.toCoalgHom (x : X.carrier)) =
            TensorProduct.map f.toCoalgHom.toLinearMap f.toCoalgHom.toLinearMap
              (Coalgebra.comul (R := R) (x : X.carrier)) :=
          (LinearMap.congr_fun f.toCoalgHom.map_comp_comul (x : X.carrier)).symm
        refine ⟨?_, ?_⟩
        · rw [CoalgebraRetraction.leftCoact_def, LinearMap.comp_apply, hcom, ← LinearMap.comp_apply,
            rTensor_comp_map, SimplyColoredCoalgebra.toRetraction_δ, hδf,
            ← LinearMap.comp_id f.toCoalgHom.toLinearMap, TensorProduct.map_comp,
            LinearMap.comp_apply, ← rTensor_eq_map_id, ← SimplyColoredCoalgebra.toRetraction_δ,
            hx'.1, TensorProduct.map_tmul]; simp
        · rw [CoalgebraRetraction.rightCoact_def, LinearMap.comp_apply, hcom,
            ← LinearMap.comp_apply, lTensor_comp_map, SimplyColoredCoalgebra.toRetraction_δ, hδf,
            ← LinearMap.comp_id f.toCoalgHom.toLinearMap, TensorProduct.map_comp,
            LinearMap.comp_apply, ← lTensor_eq_map_id, ← SimplyColoredCoalgebra.toRetraction_δ,
            hx'.2, TensorProduct.map_tmul]; simp
      map_rcomul := LinearMap.ext fun x ↦ by
        simp only [SimplyColoredCoalgebra.toReduced_rcomul, LinearMap.comp_apply,
          Submodule.coe_subtype, SimplyColoredCoalgCat.Hom.coe_coidealMap_apply]
        rw [map_map_apply, f.coidealMap_comp_coidealProj, TensorProduct.map_comp,
          LinearMap.comp_apply]
        have hcom := LinearMap.congr_fun f.toCoalgHom.map_comp_comul (x : X.carrier)
        simp only [LinearMap.comp_apply] at hcom
        exact congrArg (TensorProduct.map Y.struct.toRetraction.coidealProj
          Y.struct.toRetraction.coidealProj) hcom }
  map_id X := by
    apply ReducedColoredCoalgCat.Hom.ext; · exact LinearMap.ext fun _ ↦ rfl
    change SimplyColoredCoalgCat.Hom.colorMap (𝟙 X) = _root_.id
    apply (Finsupp.mapDomainCoalgHomEquiv R X.Color X.Color).injective
    rw [Finsupp.mapDomainCoalgHomEquiv_apply, Finsupp.mapDomainCoalgHomEquiv_apply,
      SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap, Finsupp.mapDomainCoalgHom_id]
    exact Finsupp.coalgHom_ext_single fun g ↦ by simp [CoalgHom.comp_apply, X.struct.δ_color]
  map_comp {X Y Z} f g := by
    apply ReducedColoredCoalgCat.Hom.ext; · exact LinearMap.ext fun _ ↦ rfl
    change SimplyColoredCoalgCat.Hom.colorMap (f ≫ g) = g.colorMap ∘ f.colorMap
    apply (Finsupp.mapDomainCoalgHomEquiv R X.Color Z.Color).injective
    rw [Finsupp.mapDomainCoalgHomEquiv_apply, Finsupp.mapDomainCoalgHomEquiv_apply,
      SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap, Finsupp.mapDomainCoalgHom_comp,
      SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap,
      SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap]
    exact CoalgHom.ext fun a ↦ by
      have hc := DFunLike.congr_fun f.retract_comm (X.struct.ι a)
      simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
        SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] at hc
      rw [sc_δ_ι] at hc; simp only [SimplyColoredCoalgCat.comp_toCoalgHom, CoalgHom.comp_apply, hc]

section IsoApps
variable {R : Type u} [CommRing R] [ConnectedSpace (PrimeSpectrum R)]

/-- Unit component `X ≅ (simplyToReduced ⋙ reducedToSimply) X` induced by `splitEquiv`. -/
private noncomputable def unitIsoApp (X : SimplyColoredCoalgCat.{u, v} R) :
    X ≅ (simplyToReducedFunctor R ⋙ reducedToSimplyFunctor R).obj X := by
  dsimp only [Functor.comp_obj, simplyToReducedFunctor, reducedToSimplyFunctor]
  let _ := X.struct.toReduced.extCoalgebra; let eqv := unitSplitCoalgEquiv X
  refine
    { hom :=
        { toCoalgHom := eqv.symm.toCoalgHom
          retract_comm := CoalgHom.ext fun c ↦ by
            simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
              SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι]
            rw [X.struct.toReduced.toSimplyColored_δ_apply,
              X.struct.toReduced.toSimplyColored_ι_apply]
            change (((unitSplitCoalgEquiv X).symm c).1, 0) =
              (unitSplitCoalgEquiv X).symm (X.struct.ι (X.struct.δ c))
            rw [unitSplitCoalgEquiv_symm_apply, unitSplitCoalgEquiv_symm_apply]
            have hp : X.struct.toRetraction.coidealProj (X.struct.ι (X.struct.δ c)) = 0 := by
              simpa only [SimplyColoredCoalgebra.toRetraction_ι] using
                X.struct.toRetraction.coidealProj_ι (X.struct.δ c)
            exact Prod.ext (sc_δ_ι X.struct _).symm hp.symm }
      inv :=
        { toCoalgHom := eqv.toCoalgHom
          retract_comm := CoalgHom.ext fun ⟨a, x⟩ ↦ by
            simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
              SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι]
            rw [X.struct.toReduced.toSimplyColored_δ_apply,
              X.struct.toReduced.toSimplyColored_ι_apply]
            change X.struct.ι (X.struct.δ (unitSplitCoalgEquiv X (a, x))) =
              unitSplitCoalgEquiv X (a, 0)
            rw [unitSplitCoalgEquiv_apply, unitSplitCoalgEquiv_apply]
            have hx : X.struct.δ (x : X.carrier) = 0 := by
              simpa only [SimplyColoredCoalgebra.toRetraction_δ] using
                X.struct.toRetraction.mem_coideal_iff.mp x.2
            simp [map_add, sc_δ_ι, hx] }
      hom_inv_id := SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun c ↦ eqv.apply_symm_apply c)
      inv_hom_id := SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun p ↦ eqv.symm_apply_apply p) }

/-- Counit component `(reducedToSimply ⋙ simplyToReduced) X ≅ X` induced by `Prod.snd`. -/
private noncomputable def counitIsoApp (X : ReducedColoredCoalgCat.{u, v} R) :
    (reducedToSimplyFunctor R ⋙ simplyToReducedFunctor R).obj X ≅ X := by
  let _ := X.struct.extCoalgebra; let r := X.struct.toSimplyColored.toRetraction
  let homLin : r.coideal →ₗ[R] X.carrier :=
    LinearMap.snd R (X.Color →₀ R) X.carrier ∘ₗ r.coideal.subtype
  let invLin : X.carrier →ₗ[R] r.coideal :=
    (LinearMap.inr R (X.Color →₀ R) X.carrier).codRestrict r.coideal
      (fun _ ↦ r.mem_coideal_iff.mpr (by rw [SimplyColoredCoalgebra.toRetraction_δ]; rfl))
  have ha_zero : ∀ p : r.coideal, p.1.1 = 0 := fun p ↦ by
    have h := r.mem_coideal_iff.mp p.2; rw [SimplyColoredCoalgebra.toRetraction_δ] at h; exact h
  have hcomp1 : homLin ∘ₗ invLin = LinearMap.id := LinearMap.ext fun _ ↦ rfl
  have hcomp2 : invLin ∘ₗ homLin = LinearMap.id := LinearMap.ext fun ⟨⟨a, x⟩, ha⟩ ↦ by
    have ha0 : a = 0 := ha_zero ⟨(a, x), ha⟩; subst ha0; exact Subtype.ext rfl
  have hhom_proj : homLin ∘ₗ r.coidealProj = LinearMap.snd R (X.Color →₀ R) X.carrier :=
    LinearMap.ext fun p ↦ by simp [homLin, r, X.struct.toSimplyColored_coidealProj_apply]
  have hhom_rcomul : TensorProduct.map homLin homLin ∘ₗ X.struct.toSimplyColored.toReduced.rcomul =
      X.struct.rcomul ∘ₗ homLin := LinearMap.ext fun ⟨⟨a, x⟩, ha⟩ ↦ by
    have ha0 : a = 0 := ha_zero ⟨(a, x), ha⟩; subst ha0
    simp only [SimplyColoredCoalgebra.toReduced_rcomul, LinearMap.comp_apply, Submodule.coe_subtype]
    change TensorProduct.map homLin homLin
        (TensorProduct.map r.coidealProj r.coidealProj
          (X.struct.extComul ((0 : X.Color →₀ R), x))) = X.struct.rcomul x
    rw [map_map_apply, hhom_proj, X.struct.extComul_inr, map_add, map_add, map_map_apply,
      map_map_apply, map_map_apply]
    have hsl : LinearMap.snd R (X.Color →₀ R) X.carrier ∘ₗ
        LinearMap.inl R (X.Color →₀ R) X.carrier = 0 := rfl
    have hsr : LinearMap.snd R (X.Color →₀ R) X.carrier ∘ₗ
        LinearMap.inr R (X.Color →₀ R) X.carrier = LinearMap.id := rfl
    simp [hsl, hsr, TensorProduct.map_id]
  have hinv_rcomul : TensorProduct.map invLin invLin ∘ₗ X.struct.rcomul =
      X.struct.toSimplyColored.toReduced.rcomul ∘ₗ invLin := by
    have hinv_eq : X.struct.toSimplyColored.toReduced.rcomul ∘ₗ invLin =
        TensorProduct.map invLin invLin ∘ₗ
          (TensorProduct.map homLin homLin ∘ₗ
            X.struct.toSimplyColored.toReduced.rcomul ∘ₗ invLin) := by
      rw [← LinearMap.comp_assoc, ← TensorProduct.map_comp, hcomp2, TensorProduct.map_id,
        LinearMap.id_comp]
    rw [hinv_eq, ← LinearMap.comp_assoc (h := TensorProduct.map homLin homLin), hhom_rcomul,
      LinearMap.comp_assoc, hcomp1, LinearMap.comp_id]
  dsimp only [Functor.comp_obj, reducedToSimplyFunctor, simplyToReducedFunctor]
  exact
    { hom :=
        { toLinearMap := homLin, colorMap := _root_.id
          map_grade := fun g' g ⟨⟨a, x⟩, ha⟩ hmem ↦ by
            have ha0 : a = 0 := ha_zero ⟨(a, x), ha⟩; subst ha0
            rw [SimplyColoredCoalgebra.toReduced_grade, Submodule.mem_comap] at hmem
            exact X.struct.inr_mem_toSimplyColored_piece_iff.mp hmem
          map_rcomul := hhom_rcomul }
      inv :=
        { toLinearMap := invLin, colorMap := _root_.id
          map_grade := fun g' g x hx ↦ by
            rw [SimplyColoredCoalgebra.toReduced_grade, Submodule.mem_comap]
            exact X.struct.inr_mem_toSimplyColored_piece_iff.mpr hx
          map_rcomul := hinv_rcomul }
      hom_inv_id := ReducedColoredCoalgCat.Hom.ext hcomp2 rfl
      inv_hom_id := ReducedColoredCoalgCat.Hom.ext hcomp1 rfl }

end IsoApps

/-- **Sharp repair of Corollary (`main.tex` L757–L762)**:
over any commutative ring `R` with connected prime spectrum, the categories
`SimplyColoredCoalgCat R` and `ReducedColoredCoalgCat R` are equivalent. -/
noncomputable def simplyColoredEquivReduced (R : Type u) [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] :
    SimplyColoredCoalgCat.{u, v} R ≌ ReducedColoredCoalgCat.{u, v} R :=
  CategoryTheory.Equivalence.mk (simplyToReducedFunctor R) (reducedToSimplyFunctor R)
    (NatIso.ofComponents unitIsoApp fun {X Y} f ↦ by
      let _ := X.struct.toReduced.extCoalgebra; let _ := Y.struct.toReduced.extCoalgebra
      apply SimplyColoredCoalgCat.Hom.ext; apply CoalgHom.ext; intro c
      change (unitSplitCoalgEquiv Y).symm (f.toCoalgHom c) =
        (Finsupp.mapDomain f.colorMap ((unitSplitCoalgEquiv X).symm c).1,
          f.coidealMap ((unitSplitCoalgEquiv X).symm c).2)
      rw [unitSplitCoalgEquiv_symm_apply, unitSplitCoalgEquiv_symm_apply]
      apply Prod.ext
      · have hδ := DFunLike.congr_fun f.δ_comp_eq_mapDomain_comp_δ c
        simpa [CoalgHom.comp_apply, Finsupp.mapDomainCoalgHom_apply] using hδ
      · exact (LinearMap.congr_fun f.coidealMap_comp_coidealProj c).symm)
    (NatIso.ofComponents counitIsoApp fun {X Y} f ↦ by
      apply ReducedColoredCoalgCat.Hom.ext; · exact LinearMap.ext fun _ ↦ rfl
      let X' := (reducedToSimplyFunctor R).obj X; let Y' := (reducedToSimplyFunctor R).obj Y
      let ψ : X'.Color → Y'.Color := f.colorMap
      have h' : Finsupp.mapDomainCoalgHom R ((reducedToSimplyFunctor R).map f).colorMap =
          Finsupp.mapDomainCoalgHom R ψ :=
        ((reducedToSimplyFunctor R).map f).mapDomainCoalgHom_colorMap.trans
          (Finsupp.coalgHom_ext_single fun g ↦ by
            simp only [CoalgHom.comp_apply, SimplyColoredCoalgebra.ι_single_one,
              Finsupp.mapDomainCoalgHom_single]
            exact Finsupp.mapDomain_single)
      have hcol : ((reducedToSimplyFunctor R).map f).colorMap = ψ :=
        (Finsupp.mapDomainCoalgHomEquiv R X'.Color Y'.Color).injective (by
          rw [Finsupp.mapDomainCoalgHomEquiv_apply, Finsupp.mapDomainCoalgHomEquiv_apply]; exact h')
      exact hcol)

/-- Specialization of `simplyColoredEquivReduced` to any integral domain `R`. -/
noncomputable def simplyColoredEquivReducedOfIsDomain (R : Type u) [CommRing R] [IsDomain R] :
    SimplyColoredCoalgCat.{u, v} R ≌ ReducedColoredCoalgCat.{u, v} R :=
  have _ : ConnectedSpace (PrimeSpectrum R) := connectedSpace_primeSpectrum_of_isDomain R
  simplyColoredEquivReduced R

/-- Specialization of `simplyColoredEquivReduced` to any field `K` (`main.tex` L757–L762). -/
noncomputable def simplyColoredEquivReducedField (K : Type u) [Field K] :
    SimplyColoredCoalgCat.{u, v} K ≌ ReducedColoredCoalgCat.{u, v} K :=
  simplyColoredEquivReducedOfIsDomain K

@[simp] theorem simplyColoredEquivReduced_functor (R : Type u) [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] :
    (simplyColoredEquivReduced.{u, v} R).functor = simplyToReducedFunctor.{u, v} R := by rfl
@[simp] theorem simplyColoredEquivReduced_inverse (R : Type u) [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] :
    (simplyColoredEquivReduced.{u, v} R).inverse = reducedToSimplyFunctor.{u, v} R := by rfl
@[simp] theorem simplyColoredEquivReduced_field_functor (K : Type u) [Field K]
    [ConnectedSpace (PrimeSpectrum K)] :
    (simplyColoredEquivReducedField.{u, v} K).functor = simplyToReducedFunctor.{u, v} K := by rfl
@[simp] theorem simplyColoredEquivReduced_field_inverse (K : Type u) [Field K] :
    (simplyColoredEquivReducedField.{u, v} K).inverse = reducedToSimplyFunctor.{u, v} K := by rfl
end Papers.arxiv_2301_08462

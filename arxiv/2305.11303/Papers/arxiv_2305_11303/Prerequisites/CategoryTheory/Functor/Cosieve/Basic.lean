/-
Copyright (c) 2026 The PaperLib contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The PaperLib contributors
-/
module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization; shared prerequisite from arXiv:2608.09305
   imported by arxiv:2305.11303) from: Arnaud Mayeux, "Dilatations of categories, via their
   lean formalization", arXiv:2608.09305, https://arxiv.org/abs/2608.09305v1.
   Original paper copyright (c) 2026 the author(s), licensed under CC BY 4.0
   (https://creativecommons.org/licenses/by/4.0/), provided without warranties.
   Modifications: mathematical statements and proofs formalized in Lean 4; no endorsement by
   the original authors is implied. See README.md.
-/

public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
public import Mathlib.CategoryTheory.Sites.Sieves.Functoriality

/-!
# Copresieves, Cosieves, Functoriality, and Opposite Duality

This module develops the dual theory of copresieves and cosieves on objects of a category `C`,
their functorial transport, opposite-category duality with Mathlib's `Presieve` and `Sieve`, and
concrete examples on finite categories:

1. **Copresieves (`PaperLib.CategoryTheory.Copresieve`)**: predicates on morphisms with fixed
   domain `X`, complete lattice structure (`CompleteLattice`, `Inhabited`), singleton and
   indexed-family copresieves (`Copresieve.singleton`, `Copresieve.ofArrows`), morphism pullback
   and pushforward, functorial pullback and pushforward (`Copresieve.functorPullback`,
   `Copresieve.functorPushforward`), and opposite-category duality with `Presieve`.
2. **Cosieves (`PaperLib.CategoryTheory.Cosieve`)**: postcomposition-closed copresieves with
   `CoeFun`, extensionality (`Cosieve.ext`), complete lattice structure (`CompleteLattice`,
   `Inhabited`, `Nontrivial`), generated cosieves (`Cosieve.generate`, `Cosieve.giGenerate`),
   split-monomorphism generation (`Cosieve.generate_of_contains_isSplitMono`), family and object
   cosieves (`Cosieve.ofArrows`, `Cosieve.ofTwoArrows`, `Cosieve.ofObjects`), and morphism pullback
   and pushforward (`Cosieve.pullback`, `Cosieve.pushforward`, `Cosieve.galoisConnection`).
3. **Functoriality (`Cosieve.functorPullback`, `Cosieve.functorPushforward`)**: adjoint Galois
   connection (`Cosieve.functor_galoisConnection`), identity and composition laws
   (`Cosieve.functorPushforward_id`, `Cosieve.functorPushforward_comp`), lattice compatibility
   (`Cosieve.functorPushforward_union`), image membership (`Cosieve.image_mem_functorPushforward`),
   Galois insertions and coinsertions for essentially surjective full and fully faithful functors,
   and equivalence characterizations.
4. **Opposite-category duality (`Cosieve.toSieveOp`, `Sieve.toCosieveUnop`,
   `Cosieve.equivSieveOp`)**: order isomorphism `Cosieve X ≃o Sieve (Opposite.op X)` (together
   with the dual `Sieve X ≃o Cosieve (Opposite.op X)`) intertwining generation
   (`Cosieve.generate_toSieveOp`), singletons (`Cosieve.singleton_toSieveOp`), families
   (`Cosieve.ofArrows_toSieveOp`), morphism pullbacks and pushforwards, and functorial pullbacks
   and pushforwards (`Cosieve.functorPullback_toSieveOp`, `Cosieve.functorPushforward_toSieveOp`).
5. **Finite-category examples (`Bool` and `WalkingParallelPair`)**: proper intermediate cosieves
   `⊥ < V < ⊤` on `Bool` (`false < true`) and `WalkingParallelPair.zero`, distinct principal
   cosieves for the parallel arrows indexed by `WalkingPair`, functorial pushforward transport, and
   opposite duality transport.

## Main declarations (in `namespace PaperLib.CategoryTheory`)

- `Copresieve`, `Copresieve.singleton`, `Copresieve.ofArrows`, `Copresieve.pullback`,
  `Copresieve.pushforward`, `Copresieve.functorPullback`, `Copresieve.functorPushforward`,
  `Copresieve.equivPresieveOp`
- `Cosieve`, `Cosieve.instCompleteLattice`, `Cosieve.generate`, `Cosieve.giGenerate`,
  `Cosieve.id_mem_iff_eq_top`, `Cosieve.generate_of_contains_isSplitMono`, `Cosieve.ofArrows`,
  `Cosieve.ofObjects`, `Cosieve.pullback`, `Cosieve.pushforward`, `Cosieve.galoisConnection`
- `Cosieve.functorPullback`, `Cosieve.functorPushforward`, `Cosieve.functor_galoisConnection`,
  `Cosieve.functorPushforward_id`, `Cosieve.functorPushforward_comp`,
  `Cosieve.functorPushforward_union`, `Cosieve.image_mem_functorPushforward`,
  `Cosieve.essSurjFullFunctorGaloisInsertion`, `Cosieve.fullyFaithfulFunctorGaloisCoinsertion`,
  `Cosieve.functorPushforward_functor`
- `Cosieve.toSieveOp`, `Sieve.toCosieveUnop`, `Cosieve.equivSieveOp`,
  `Cosieve.generate_toSieveOp`, `Cosieve.singleton_toSieveOp`,
  `Cosieve.functorPushforward_toSieveOp`, `Cosieve.functorPullback_toSieveOp`,
  `Sieve.equivCosieveOp`
- `Cosieve.boolProperCosieve`, `Cosieve.boolProperCosieve_strict_between`,
  `Cosieve.walkingPairCosieve`, `Cosieve.walkingPairCosieve_strict_between`,
  `Cosieve.walkingPairCosieve_ne`, `Cosieve.boolProperCosieve_functorPushforward`
-/

public section

universe v₁ v₂ v₃ u₁ u₂ u₃

open CategoryTheory CategoryTheory.Category CategoryTheory.Limits Opposite

namespace PaperLib.CategoryTheory

/-! ### 1. Copresieves -/

section Copresieves

variable {C : Type u₁} [Category.{v₁} C]

/-- A predicate on arrows with domain `X`. -/
@[expose, implicit_reducible]
def Copresieve (X : C) :=
  ∀ ⦃Y : C⦄, (X ⟶ Y) → Prop
deriving CompleteLattice, Inhabited

namespace Copresieve

variable {X Y Z : C}

@[simp]
lemma top_apply (f : X ⟶ Y) : (⊤ : Copresieve X) f :=
  trivial

@[simp]
lemma bot_apply (f : X ⟶ Y) : (⊥ : Copresieve X) f ↔ False :=
  .rfl

@[simp]
lemma sup_apply (R S : Copresieve X) (f : X ⟶ Y) : (R ⊔ S) f ↔ R f ∨ S f :=
  Iff.rfl

@[simp]
lemma inf_apply (R S : Copresieve X) (f : X ⟶ Y) : (R ⊓ S) f ↔ R f ∧ S f :=
  Iff.rfl

@[simp]
lemma sSup_apply (ℛ : Set (Copresieve X)) (f : X ⟶ Y) :
    sSup ℛ f ↔ ∃ R ∈ ℛ, R f := by
  refine ⟨fun hf ↦ ?_, fun ⟨R, hR, hf⟩ ↦ le_sSup hR _ _ hf⟩
  have hle : sSup ℛ ≤ (fun _ g ↦ ∃ R ∈ ℛ, R g : Copresieve X) :=
    sSup_le fun R hR _ _ hRf ↦ ⟨R, hR, hRf⟩
  exact hle _ _ hf

@[simp]
lemma sInf_apply (ℛ : Set (Copresieve X)) (f : X ⟶ Y) :
    sInf ℛ f ↔ ∀ R ∈ ℛ, R f := by
  refine ⟨fun hf R hR ↦ sInf_le hR _ _ hf, fun hf ↦ ?_⟩
  have hle : (fun _ g ↦ ∀ R ∈ ℛ, R g : Copresieve X) ≤ sInf ℛ :=
    le_sInf fun R hR _ _ hRf ↦ hRf R hR
  exact hle _ _ hf

/-- The singleton copresieve on `X` containing only `f : X ⟶ Y`. -/
inductive singleton (f : X ⟶ Y) : Copresieve X
  | mk : singleton f f

@[simp]
theorem singleton_eq_iff_codomain (f g : X ⟶ Y) : singleton f g ↔ f = g := by
  constructor
  · rintro ⟨a, rfl⟩
    rfl
  · rintro rfl
    exact singleton.mk

theorem singleton_self (f : X ⟶ Y) : singleton f f :=
  singleton.mk

@[simp]
lemma singleton_le_iff (f : X ⟶ Y) {R : Copresieve X} :
    singleton f ≤ R ↔ R f :=
  ⟨fun hf ↦ hf _ _ ⟨⟩, by rintro hf _ _ ⟨⟩; exact hf⟩

/-- Construct the copresieve on `X` given by the family of arrows `f i : X ⟶ Y i` indexed by
`ι`. -/
inductive ofArrows {ι : Type*} (Y : ι → C) (f : ∀ i, X ⟶ Y i) : Copresieve X
  | mk (i : ι) : ofArrows Y f (f i)

lemma ofArrows_le_iff {ι : Type*} (Y : ι → C) (f : ∀ i, X ⟶ Y i) {R : Copresieve X} :
    ofArrows Y f ≤ R ↔ ∀ i, R (f i) :=
  ⟨fun h i ↦ h _ _ (.mk i), by rintro h _ _ ⟨i⟩; exact h i⟩

theorem ofArrows_surj {ι : Type*} {Y : ι → C} (f : ∀ i, X ⟶ Y i)
    (g : X ⟶ Z) (hg : ofArrows Y f g) :
    ∃ (i : ι) (h : Y i = Z), g = f i ≫ eqToHom h := by
  obtain ⟨i⟩ := hg
  exact ⟨i, rfl, by simp only [eqToHom_refl, Category.comp_id]⟩

lemma ofArrows_of_unique {ι : Type*} [Unique ι] (Y : ι → C) (f : ∀ i, X ⟶ Y i) :
    ofArrows Y f = singleton (f default) := by
  refine le_antisymm ?_ fun _ _ ⟨⟩ ↦ ⟨default⟩
  rw [ofArrows_le_iff]
  intro i
  obtain rfl : i = default := Subsingleton.elim _ _
  exact singleton_self _

theorem ofArrows_pUnit (f : X ⟶ Y) :
    (ofArrows (fun _ : PUnit ↦ Y) fun _ ↦ f) = singleton f :=
  ofArrows_of_unique _ _

@[grind =]
lemma ofArrows_of_isEmpty {ι : Type*} [IsEmpty ι] (Y : ι → C) (f : ∀ i, X ⟶ Y i) :
    ofArrows Y f = ⊥ := by
  rw [eq_bot_iff, ofArrows_le_iff]
  intro i
  exact IsEmpty.elim ‹IsEmpty ι› i

/-- Pull back a copresieve `R` on `X` along `f : X ⟶ Y` by precomposing with `f`. -/
@[expose]
def pullback (f : X ⟶ Y) (R : Copresieve X) : Copresieve Y :=
  fun _ g ↦ R (f ≫ g)

@[simp, grind =]
lemma pullback_apply (f : X ⟶ Y) (R : Copresieve X) (g : Y ⟶ Z) :
    R.pullback f g ↔ R (f ≫ g) :=
  .rfl

@[simp]
lemma pullback_id (R : Copresieve X) : R.pullback (𝟙 X) = R := by
  funext Z g
  exact propext (by simp only [pullback_apply, Category.id_comp])

lemma pullback_comp {f : X ⟶ Y} {g : Y ⟶ Z} (R : Copresieve X) :
    R.pullback (f ≫ g) = (R.pullback f).pullback g := by
  funext W h
  exact propext (by simp only [pullback_apply, Category.assoc])

/-- Push forward a copresieve `R` on `Y` along `f : X ⟶ Y` by left composition with `f`:
`h : X ⟶ Z` lies in `R.pushforward f` iff `h = f ≫ g` for some `g : Y ⟶ Z` in `R`.

This is the opposite-category dual of Mathlib's `CategoryTheory.Presieve.pushforward`
(see `Copresieve.pushforward_toPresieveOp`). -/
@[expose]
def pushforward (f : X ⟶ Y) (R : Copresieve Y) : Copresieve X :=
  fun Z fg ↦ ∃ (g : Y ⟶ Z), f ≫ g = fg ∧ R g

@[simp, grind =]
lemma pushforward_apply (f : X ⟶ Y) (R : Copresieve Y) (h : X ⟶ Z) :
    R.pushforward f h ↔ ∃ (g : Y ⟶ Z), f ≫ g = h ∧ R g :=
  .rfl

lemma pushforward_apply_comp (f : X ⟶ Y) {R : Copresieve Y} {g : Y ⟶ Z} (hg : R g) :
    R.pushforward f (f ≫ g) :=
  ⟨g, rfl, hg⟩

@[simp]
lemma pushforward_id (R : Copresieve X) : R.pushforward (𝟙 X) = R := by
  funext Z h
  refine propext ⟨?_, fun hR ↦ ⟨h, Category.id_comp h, hR⟩⟩
  rintro ⟨g, rfl, hR⟩
  simpa only [Category.id_comp] using hR

lemma pushforward_comp {f : X ⟶ Y} {g : Y ⟶ Z} (R : Copresieve Z) :
    R.pushforward (f ≫ g) = (R.pushforward g).pushforward f := by
  funext W h
  exact propext ⟨fun ⟨k, hk, hR⟩ ↦ ⟨g ≫ k, by rw [← Category.assoc, hk], k, rfl, hR⟩,
    fun ⟨_, hk, k, hgk, hR⟩ ↦ ⟨k, by rw [Category.assoc, hgk, hk], hR⟩⟩

lemma galoisConnection_pushforward_pullback (f : X ⟶ Y) :
    GaloisConnection (Copresieve.pushforward f) (Copresieve.pullback f) := by
  refine fun _ _ ↦ ⟨fun hle _ _ hg ↦ hle _ _ (pushforward_apply_comp f hg), ?_⟩
  rintro hle Z _ ⟨g, rfl, hg⟩
  exact hle _ _ hg

section Functoriality

variable {D : Type u₂} [Category.{v₂} D] (F : C ⥤ D)
variable {E : Type u₃} [Category.{v₃} E] (G : D ⥤ E)

/-- Given a copresieve on `F.obj X`, define a copresieve on `X` by taking preimage under `F`. -/
@[expose]
def functorPullback (R : Copresieve (F.obj X)) : Copresieve X :=
  fun _ f ↦ R (F.map f)

@[simp]
theorem functorPullback_apply (R : Copresieve (F.obj X)) (f : X ⟶ Y) :
    R.functorPullback F f ↔ R (F.map f) :=
  Iff.rfl

@[simp]
theorem functorPullback_id (R : Copresieve X) : R.functorPullback (𝟭 _) = R :=
  rfl

theorem functorPullback_comp (R : Copresieve ((F ⋙ G).obj X)) :
    R.functorPullback (F ⋙ G) = (R.functorPullback G).functorPullback F :=
  rfl

/-- Given a copresieve on `X`, define a copresieve on `F.obj X` by closing the image of `F`
under postcomposition. -/
@[expose]
def functorPushforward (S : Copresieve X) : Copresieve (F.obj X) :=
  fun Y f ↦ ∃ (Z : C) (g : X ⟶ Z) (h : F.obj Z ⟶ Y), S g ∧ f = F.map g ≫ h

@[simp]
theorem functorPushforward_apply (S : Copresieve X) {Y : D} (f : F.obj X ⟶ Y) :
    S.functorPushforward F f ↔
      ∃ (Z : C) (g : X ⟶ Z) (h : F.obj Z ⟶ Y), S g ∧ f = F.map g ≫ h :=
  Iff.rfl

lemma functorPushforward_monotone :
    Monotone (Copresieve.functorPushforward (X := X) F) :=
  fun _ _ hle _ _ ⟨Z, g, u, hg, hf⟩ ↦ ⟨Z, g, u, hle _ _ hg, hf⟩

theorem functorPushforward_comp (R : Copresieve X) :
    R.functorPushforward (F ⋙ G) = (R.functorPushforward F).functorPushforward G := by
  funext Y
  ext f
  constructor
  · rintro ⟨Z, g, h, hg, rfl⟩
    exact ⟨F.obj Z, F.map g, h, ⟨Z, g, 𝟙 _, hg, by simp⟩, rfl⟩
  · rintro ⟨Z, g, h, ⟨Z', g', h', hg', rfl⟩, rfl⟩
    exact ⟨Z', g', G.map h' ≫ h, hg', by simp⟩

theorem image_mem_functorPushforward (R : Copresieve X) {f : X ⟶ Y} (h : R f) :
    R.functorPushforward F (F.map f) :=
  ⟨Y, f, 𝟙 _, h, by simp⟩

/-- The image copresieve on `F.obj X` consisting strictly of `F.map u` for `u` in `s`. -/
inductive map (s : Copresieve X) : Copresieve (F.obj X)
  | of {Y : C} {u : X ⟶ Y} (h : s u) : map s (F.map u)

@[grind ←]
lemma map_map {F : C ⥤ D} {f : X ⟶ Y} {R : Copresieve X} (hf : R f) :
    R.map F (F.map f) :=
  ⟨hf⟩

lemma map_le_iff_le_functorPullback {F : C ⥤ D} {R : Copresieve X}
    {S : Copresieve (F.obj X)} :
    R.map F ≤ S ↔ R ≤ S.functorPullback F :=
  ⟨fun h _ _ hf ↦ h _ _ (.of hf), fun h _ _ ⟨hu⟩ ↦ h _ _ hu⟩

lemma galoisConnection_map_functorPullback :
    GaloisConnection (Copresieve.map F (X := X)) (Copresieve.functorPullback F) :=
  fun _ _ ↦ Copresieve.map_le_iff_le_functorPullback

@[simp]
lemma map_id (R : Copresieve X) : R.map (𝟭 C) = R :=
  le_antisymm (fun _ _ ⟨hg⟩ ↦ hg) fun _ _ hg ↦ ⟨hg⟩

@[simp]
lemma map_bot : map F (⊥ : Copresieve X) = ⊥ :=
  (galoisConnection_map_functorPullback F).l_bot

@[simp]
lemma map_ofArrows {ι : Type*} (Y : ι → C) (f : ∀ i, X ⟶ Y i) :
    (ofArrows Y f).map F = ofArrows (fun i ↦ F.obj (Y i)) (fun i ↦ F.map (f i)) := by
  refine le_antisymm ?_ fun _ _ ⟨i⟩ ↦ map_map ⟨i⟩
  rintro _ _ ⟨⟨i⟩⟩
  exact ⟨i⟩

@[simp]
lemma map_singleton {F : C ⥤ D} (f : X ⟶ Y) :
    (singleton f).map F = singleton (F.map f) := by
  refine le_antisymm ?_ ?_
  · rintro _ _ ⟨⟨⟩⟩
    exact singleton.mk
  · rintro _ _ ⟨⟩
    exact map_map singleton.mk

end Functoriality

/-- Convert a copresieve on `X` in `C` to a presieve on `Opposite.op X` in `Cᵒᵖ`. -/
@[expose]
def toPresieveOp (R : Copresieve X) : _root_.CategoryTheory.Presieve (Opposite.op X) :=
  fun _ f ↦ R f.unop

@[simp]
lemma toPresieveOp_apply (R : Copresieve X) {Y : Cᵒᵖ} (f : Y ⟶ Opposite.op X) :
    R.toPresieveOp f ↔ R f.unop :=
  Iff.rfl

end Copresieve

namespace Presieve

variable {X Y : C}

/-- Convert a presieve on `Opposite.op X` in `Cᵒᵖ` to a copresieve on `X` in `C`. -/
@[expose]
def toCopresieveUnop (R : _root_.CategoryTheory.Presieve (Opposite.op X)) : Copresieve X :=
  fun _ f ↦ R f.op

@[simp]
lemma toCopresieveUnop_apply (R : _root_.CategoryTheory.Presieve (Opposite.op X)) (f : X ⟶ Y) :
    toCopresieveUnop R f ↔ R f.op :=
  Iff.rfl

end Presieve

namespace Copresieve

variable {X Y Z : C}

/-- Order isomorphism between copresieves on `X` and presieves on `Opposite.op X`. -/
@[expose]
def equivPresieveOp (X : C) : Copresieve X ≃o _root_.CategoryTheory.Presieve (Opposite.op X) where
  toFun := toPresieveOp
  invFun := Presieve.toCopresieveUnop
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' :=
    ⟨fun h _ f hf ↦ h _ f.op hf, fun h _ f hf ↦ h _ f.unop hf⟩

@[simp]
lemma equivPresieveOp_apply (X : C) (R : Copresieve X) :
    equivPresieveOp X R = R.toPresieveOp :=
  rfl

@[simp]
lemma equivPresieveOp_symm_apply (X : C) (R : _root_.CategoryTheory.Presieve (Opposite.op X)) :
    (equivPresieveOp X).symm R = Presieve.toCopresieveUnop R :=
  rfl

lemma singleton_toPresieveOp (f : X ⟶ Y) :
    (singleton f).toPresieveOp = _root_.CategoryTheory.Presieve.singleton f.op := by
  refine le_antisymm ?_ ?_
  · rintro Z g ⟨⟩
    exact _root_.CategoryTheory.Presieve.singleton.mk
  · rintro Z g ⟨⟩
    exact singleton.mk

lemma ofArrows_toPresieveOp {ι : Type*} (Y : ι → C) (f : ∀ i, X ⟶ Y i) :
    (ofArrows Y f).toPresieveOp =
      _root_.CategoryTheory.Presieve.ofArrows (fun i ↦ Opposite.op (Y i)) (fun i ↦ (f i).op) := by
  refine le_antisymm ?_ ?_
  · rintro Z g hg
    obtain ⟨i, hY, hcomp⟩ := ofArrows_surj f g.unop hg
    have hg' : g = eqToHom (congrArg Opposite.op hY.symm) ≫ (f i).op := by
      apply Quiver.Hom.unop_inj
      simp [hcomp]
    exact _root_.CategoryTheory.Presieve.ofArrows.mk' i (congrArg Opposite.op hY.symm) hg'
  · rw [_root_.CategoryTheory.Presieve.ofArrows_le_iff]
    intro i
    exact ⟨i⟩

lemma pullback_toPresieveOp (f : X ⟶ Y) (R : Copresieve X) :
    (R.pullback f).toPresieveOp = R.toPresieveOp.pullback f.op :=
  rfl

lemma pushforward_toPresieveOp (f : X ⟶ Y) (R : Copresieve Y) :
    (R.pushforward f).toPresieveOp = R.toPresieveOp.pushforward f.op := by
  funext Z h
  refine propext ⟨?_, ?_⟩
  · rintro ⟨g, hcomp, hg⟩
    exact ⟨g.op, Quiver.Hom.unop_inj (by simpa using hcomp), hg⟩
  · rintro ⟨g, rfl, hg⟩
    exact ⟨g.unop, rfl, hg⟩

end Copresieve

end Copresieves

/-! ### 2. Cosieves, Complete Lattice Structure, and Generation -/

/-- For an object `X` of a category `C`, a `Cosieve X` is a predicate on morphisms out of `X`
which is closed under postcomposition (right-composition). -/
structure Cosieve {C : Type u₁} [Category.{v₁} C] (X : C) where
  /-- The underlying copresieve. -/
  arrows : Copresieve X
  /-- Stability by postcomposition. -/
  upward_closed : ∀ {Y Z f} (_ : arrows f) (g : Y ⟶ Z), arrows (f ≫ g)

namespace Cosieve

section Basic

variable {C : Type u₁} [Category.{v₁} C] {X Y Z : C}

instance : CoeFun (Cosieve X) fun _ ↦ Copresieve X :=
  ⟨Cosieve.arrows⟩

initialize_simps_projections Cosieve (arrows → apply)

attribute [simp] upward_closed

theorem arrows_ext : ∀ {R S : Cosieve X}, R.arrows = S.arrows → R = S := by
  rintro ⟨_, _⟩ ⟨_, _⟩ rfl
  rfl

@[ext]
protected theorem ext {R S : Cosieve X} (h : ∀ ⦃Y⦄ (f : X ⟶ Y), R f ↔ S f) : R = S :=
  arrows_ext <| funext fun _ ↦ funext fun f ↦ propext <| h f

/-- The supremum of a collection of cosieves: their union. -/
@[expose]
protected def sup (𝒱 : Set (Cosieve X)) : Cosieve X where
  arrows _ f := ∃ V ∈ 𝒱, Cosieve.arrows V f
  upward_closed {_ _ f} hf _ := by
    obtain ⟨V, hV, hf⟩ := hf
    exact ⟨V, hV, V.upward_closed hf _⟩

/-- The infimum of a collection of cosieves: their intersection. -/
@[expose]
protected def inf (𝒱 : Set (Cosieve X)) : Cosieve X where
  arrows _ f := ∀ V ∈ 𝒱, Cosieve.arrows V f
  upward_closed {_ _ _} hf g V hV := V.upward_closed (hf V hV) g

/-- The union of two cosieves is a cosieve. -/
@[expose]
protected def union (V W : Cosieve X) : Cosieve X where
  arrows _ f := V f ∨ W f
  upward_closed := by rintro _ _ _ (h | h) g <;> simp [h]

/-- The intersection of two cosieves is a cosieve. -/
@[expose]
protected def inter (V W : Cosieve X) : Cosieve X where
  arrows _ f := V f ∧ W f
  upward_closed := by
    rintro _ _ _ ⟨h₁, h₂⟩ g
    simp [h₁, h₂]

/-- Cosieves on an object `X` form a complete lattice. -/
instance : CompleteLattice (Cosieve X) where
  le V W := ∀ ⦃Y⦄ (f : X ⟶ Y), V f → W f
  le_refl _ _ _ := id
  le_trans _ _ _ V₁₂ V₂₃ _ _ h := V₂₃ _ (V₁₂ _ h)
  le_antisymm _ _ p q := Cosieve.ext fun _ _ ↦ ⟨p _, q _⟩
  top :=
    { arrows := ⊤
      upward_closed := fun _ _ ↦ ⟨⟩ }
  bot :=
    { arrows := ⊥
      upward_closed := False.elim }
  sup := Cosieve.union
  inf := Cosieve.inter
  sSup := Cosieve.sup
  sInf := Cosieve.inf
  isLUB_sSup _ := ⟨fun V hV _ _ hf ↦ ⟨V, hV, hf⟩, fun _ ha _ _ ⟨b, hb, hf⟩ ↦ ha hb _ hf⟩
  isGLB_sInf _ := ⟨fun V hV _ _ h ↦ h _ hV, fun _ hV _ _ hf _ hW ↦ hV hW _ hf⟩
  le_sup_left _ _ _ _ := Or.inl
  le_sup_right _ _ _ _ := Or.inr
  sup_le _ _ _ h₁ h₂ _ f := by
    rintro (hf | hf)
    · exact h₁ _ hf
    · exact h₂ _ hf
  inf_le_left _ _ _ _ := And.left
  inf_le_right _ _ _ _ := And.right
  le_inf _ _ _ p q _ _ z := ⟨p _ z, q _ z⟩
  le_top _ _ _ _ := trivial
  bot_le _ _ _ := False.elim

/-- The maximal cosieve always exists. -/
instance cosieveInhabited : Inhabited (Cosieve X) :=
  ⟨⊤⟩

@[simp]
theorem sInf_apply {Vs : Set (Cosieve X)} (f : X ⟶ Y) :
    sInf Vs f ↔ ∀ (V : Cosieve X) (_ : V ∈ Vs), V f :=
  Iff.rfl

@[simp]
theorem sSup_apply {Vs : Set (Cosieve X)} (f : X ⟶ Y) :
    sSup Vs f ↔ ∃ (V : Cosieve X) (_ : V ∈ Vs), V f := by
  simp [sSup, Cosieve.sup]

@[simp]
theorem inf_apply {V W : Cosieve X} (f : X ⟶ Y) : (V ⊓ W) f ↔ V f ∧ W f :=
  Iff.rfl

@[simp]
theorem sup_apply {V W : Cosieve X} (f : X ⟶ Y) : (V ⊔ W) f ↔ V f ∨ W f :=
  Iff.rfl

@[simp]
theorem top_apply (f : X ⟶ Y) : (⊤ : Cosieve X) f :=
  trivial

@[simp]
theorem bot_apply (f : X ⟶ Y) : (⊥ : Cosieve X) f ↔ False :=
  .rfl

lemma arrows_top : (⊤ : Cosieve X).arrows = ⊤ := rfl

lemma arrows_eq_top_iff {V : Cosieve X} : V.arrows = ⊤ ↔ V = ⊤ :=
  ⟨fun h ↦ arrows_ext (h ▸ arrows_top), fun h ↦ h ▸ arrows_top⟩

lemma arrows_bot : (⊥ : Cosieve X).arrows = ⊥ := rfl

lemma arrows_eq_bot_iff {V : Cosieve X} : V.arrows = ⊥ ↔ V = ⊥ :=
  ⟨fun h ↦ arrows_ext (h ▸ arrows_bot), fun h ↦ h ▸ arrows_bot⟩

instance : Nontrivial (Cosieve X) where
  exists_pair_ne := ⟨⊤, ⊥, fun h ↦ by simp [← bot_apply (𝟙 X), ← h]⟩

/-- Generate the smallest cosieve containing the given copresieve. -/
@[expose, simps]
def generate (R : Copresieve X) : Cosieve X where
  arrows Z f := ∃ (Y : C) (g : X ⟶ Y) (h : Y ⟶ Z), R g ∧ g ≫ h = f
  upward_closed := by
    rintro Y Z _ ⟨W, g, f, hg, rfl⟩ h
    exact ⟨_, g, f ≫ h, hg, by simp⟩

theorem generate_le_iff (R : Copresieve X) (V : Cosieve X) : generate R ≤ V ↔ R ≤ V :=
  ⟨fun H _ _ hg ↦ H _ ⟨_, _, 𝟙 _, hg, comp_id _⟩, fun ss Y f ↦ by
    rintro ⟨Z, g, h, hg, rfl⟩
    exact V.upward_closed (ss _ _ hg) h⟩

/-- Galois insertion between `Cosieve.generate` and the underlying copresieve coercion. -/
@[expose]
def giGenerate : GaloisInsertion (generate : Copresieve X → Cosieve X) arrows where
  gc := generate_le_iff
  choice 𝒢 _ := generate 𝒢
  choice_eq _ _ := rfl
  le_l_u _ _ _ hf := ⟨_, _, 𝟙 _, hf, comp_id _⟩

theorem le_generate (R : Copresieve X) : R ≤ generate R :=
  giGenerate.gc.le_u_l R

@[simp]
theorem generate_cosieve (V : Cosieve X) : generate V = V :=
  giGenerate.l_u_eq V

@[gcongr]
theorem generate_mono : Monotone (generate : Copresieve X → Cosieve X) :=
  giGenerate.gc.monotone_l

@[gcongr]
theorem arrows_mono : Monotone (arrows : Cosieve X → Copresieve X) :=
  giGenerate.gc.monotone_u

/-- If the identity arrow is in a cosieve, the cosieve is maximal. -/
theorem id_mem_iff_eq_top {V : Cosieve X} : V (𝟙 X) ↔ V = ⊤ :=
  ⟨fun h ↦ top_unique fun Y f _ ↦ by simpa using upward_closed _ h f,
    fun h ↦ h.symm ▸ trivial⟩

/-- If a copresieve contains a split monomorphism, it generates the maximal cosieve. -/
theorem generate_of_contains_isSplitMono {R : Copresieve X} (f : X ⟶ Y) [IsSplitMono f]
    (hf : R f) : generate R = ⊤ := by
  rw [← id_mem_iff_eq_top]
  exact ⟨_, f, retraction f, hf, by simp⟩

@[simp]
theorem generate_of_singleton_isSplitMono (f : X ⟶ Y) [IsSplitMono f] :
    generate (Copresieve.singleton f) = ⊤ :=
  generate_of_contains_isSplitMono f (Copresieve.singleton_self _)

@[simp]
theorem generate_top : generate (⊤ : Copresieve X) = ⊤ :=
  generate_of_contains_isSplitMono (𝟙 _) ⟨⟩

@[simp]
lemma generate_bot : generate (⊥ : Copresieve X) = ⊥ := by
  simp only [eq_bot_iff, generate_le_iff, bot_le]

@[simp]
lemma generate_eq_bot_iff (R : Copresieve X) : generate R = ⊥ ↔ R = ⊥ := by
  simp [giGenerate.gc.l_eq_bot, arrows_bot]

@[simp]
lemma comp_mem_iff (f : X ⟶ Y) (i : Y ⟶ Z) [IsIso i] (V : Cosieve X) :
    V (f ≫ i) ↔ V f := by
  refine ⟨fun H ↦ ?_, fun H ↦ V.upward_closed H _⟩
  convert V.upward_closed H (inv i)
  simp

section Families

variable {I : Type*} (Y : I → C) (f : ∀ i, X ⟶ Y i)

/-- The cosieve on `X` generated by a family of morphisms `f i : X ⟶ Y i`. -/
abbrev ofArrows : Cosieve X := generate (Copresieve.ofArrows Y f)

lemma ofArrows_mk (i : I) : ofArrows Y f (f i) :=
  ⟨_, _, 𝟙 _, ⟨i⟩, by simp⟩

lemma mem_ofArrows_iff {W : C} (g : X ⟶ W) :
    ofArrows Y f g ↔ ∃ (i : I) (a : Y i ⟶ W), g = f i ≫ a := by
  constructor
  · rintro ⟨T, b, a, ⟨i⟩, rfl⟩
    exact ⟨i, a, rfl⟩
  · rintro ⟨i, a, rfl⟩
    exact upward_closed _ (ofArrows_mk Y f i) a

end Families

/-- The cosieve generated by two morphisms out of `X`. -/
abbrev ofTwoArrows {U V X : C} (i : X ⟶ U) (j : X ⟶ V) : Cosieve X :=
  Cosieve.ofArrows (Y := pairFunction U V) (fun k ↦ WalkingPair.casesOn k i j)

/-- The cosieve on `X : C` generated by a family of objects `Y : I → C`:
it consists of morphisms `p : X ⟶ Z` such that there exists a morphism `Y i ⟶ Z` for some `i`. -/
@[expose]
def ofObjects {I : Type*} (Y : I → C) (X : C) : Cosieve X where
  arrows Z _ := ∃ (i : I), Nonempty (Y i ⟶ Z)
  upward_closed := by
    rintro Z₁ Z₂ p ⟨i, ⟨f⟩⟩ g
    exact ⟨i, ⟨f ≫ g⟩⟩

lemma mem_ofObjects_iff {I : Type*} (Y : I → C) {Z X : C} (g : X ⟶ Z) :
    ofObjects Y X g ↔ ∃ (i : I), Nonempty (Y i ⟶ Z) :=
  Iff.rfl

lemma ofArrows_le_ofObjects {I : Type*} (Y : I → C) {X : C} (f : ∀ i, X ⟶ Y i) :
    Cosieve.ofArrows Y f ≤ Cosieve.ofObjects Y X := by
  intro W g hg
  rw [mem_ofArrows_iff] at hg
  obtain ⟨i, a, rfl⟩ := hg
  exact ⟨i, ⟨a⟩⟩

lemma ofArrows_eq_ofObjects {X : C} (hX : IsInitial X) {I : Type*} (Y : I → C)
    (f : ∀ i, X ⟶ Y i) :
    ofArrows Y f = ofObjects Y X := by
  refine le_antisymm (ofArrows_le_ofObjects Y f) (fun W g ↦ ?_)
  rw [mem_ofArrows_iff, mem_ofObjects_iff]
  rintro ⟨i, ⟨h⟩⟩
  exact ⟨i, h, hX.hom_ext _ _⟩

/-- Given a morphism `f : X ⟶ Y`, pull back a cosieve `V` on `X` to a cosieve on `Y` by
precomposition with `f`. -/
@[expose, simps]
def pullback (f : X ⟶ Y) (V : Cosieve X) : Cosieve Y where
  arrows _ k := V (f ≫ k)
  upward_closed hk g := by
    rw [← Category.assoc]
    exact V.upward_closed hk g

theorem pullback_arrows (f : X ⟶ Y) (V : Cosieve X) :
    (V.pullback f).arrows = V.arrows.pullback f :=
  rfl

@[simp]
theorem pullback_id (V : Cosieve X) : V.pullback (𝟙 _) = V := by
  simp [Cosieve.ext_iff]

@[simp]
theorem pullback_top {f : X ⟶ Y} : (⊤ : Cosieve X).pullback f = ⊤ :=
  top_unique fun _ _ ↦ id

theorem pullback_comp {f : X ⟶ Y} {g : Y ⟶ Z} (V : Cosieve X) :
    V.pullback (f ≫ g) = (V.pullback f).pullback g := by
  simp [Cosieve.ext_iff]

@[simp]
theorem pullback_inter {f : X ⟶ Y} (V W : Cosieve X) :
    (V ⊓ W).pullback f = V.pullback f ⊓ W.pullback f := by
  simp [Cosieve.ext_iff]

theorem mem_iff_pullback_eq_top (V : Cosieve X) (f : X ⟶ Y) : V f ↔ V.pullback f = ⊤ := by
  rw [← id_mem_iff_eq_top, pullback_apply, comp_id]

theorem pullback_eq_top_of_mem (V : Cosieve X) {f : X ⟶ Y} : V f → V.pullback f = ⊤ :=
  (mem_iff_pullback_eq_top V f).1

/-- Push forward a cosieve `W` on `Y` along `f : X ⟶ Y`: `fg : X ⟶ Z` belongs to
`W.pushforward f` iff it factors as `f ≫ g` for some `g : Y ⟶ Z` in `W`. -/
@[expose, simps]
def pushforward (f : X ⟶ Y) (W : Cosieve Y) : Cosieve X where
  arrows Z fg := ∃ (g : Y ⟶ Z), f ≫ g = fg ∧ W g
  upward_closed := by
    rintro Z Z' fg ⟨j, rfl, z⟩ h
    exact ⟨j ≫ h, (Category.assoc f j h).symm, W.upward_closed z h⟩

theorem pushforward_arrows (f : X ⟶ Y) (W : Cosieve Y) :
    (W.pushforward f).arrows = W.arrows.pushforward f :=
  rfl

theorem pushforward_apply_comp {W : Cosieve Y} {g : Y ⟶ Z} (hg : W g) (f : X ⟶ Y) :
    W.pushforward f (f ≫ g) :=
  ⟨g, rfl, hg⟩

theorem pushforward_comp {f : X ⟶ Y} {g : Y ⟶ Z} (W : Cosieve Z) :
    W.pushforward (f ≫ g) = (W.pushforward g).pushforward f :=
  Cosieve.ext fun _ _ ↦
    ⟨fun ⟨f₁, hq, hf₁⟩ ↦ ⟨g ≫ f₁, by rw [← Category.assoc, hq], f₁, rfl, hf₁⟩,
      fun ⟨_, hy, z, hW, hz⟩ ↦ ⟨z, by rw [Category.assoc, hW, hy], hz⟩⟩

theorem galoisConnection (f : X ⟶ Y) :
    GaloisConnection (Cosieve.pushforward f) (Cosieve.pullback f) := by
  refine fun _ _ ↦ ⟨fun hW _ g hg ↦ hW _ ⟨g, rfl, hg⟩, ?_⟩
  rintro hV Z _ ⟨g, rfl, hh⟩
  exact hV _ hh

theorem pullback_monotone (f : X ⟶ Y) : Monotone (Cosieve.pullback f) :=
  (galoisConnection f).monotone_u

theorem pushforward_monotone (f : X ⟶ Y) : Monotone (Cosieve.pushforward f) :=
  (galoisConnection f).monotone_l

end Basic

/-! ### 3. Functoriality of Cosieves -/

section Functoriality

variable {C : Type u₁} [Category.{v₁} C] {D : Type u₂} [Category.{v₂} D] (F : C ⥤ D)
variable {E : Type u₃} [Category.{v₃} E] (G : D ⥤ E)
variable {X Y Z : C}

theorem arrows_generate_map_eq_functorPushforward {s : Copresieve X} :
    (generate (s.map F)).arrows = s.functorPushforward F := by
  refine funext fun Z ↦ funext fun u ↦ propext ⟨?_, ?_⟩
  · rintro ⟨_, _, _, ⟨hu⟩, rfl⟩
    exact ⟨_, _, _, hu, rfl⟩
  · rintro ⟨_, _, _, hu, rfl⟩
    exact ⟨_, _, _, ⟨hu⟩, rfl⟩

/-- If `W` is a cosieve on `F.obj X`, then `W.functorPullback F` is a cosieve on `X` whose
morphisms are those `f : X ⟶ Y` with `W (F.map f)`. -/
@[expose, simps]
def functorPullback (W : Cosieve (F.obj X)) : Cosieve X where
  arrows _ f := W (F.map f)
  upward_closed := by
    intro _ _ f hf g
    rw [F.map_comp]
    exact W.upward_closed hf (F.map g)

@[simp]
theorem functorPullback_arrows (W : Cosieve (F.obj X)) :
    (W.functorPullback F).arrows = W.arrows.functorPullback F :=
  rfl

@[simp]
theorem functorPullback_id (V : Cosieve X) : V.functorPullback (𝟭 _) = V := by
  ext
  rfl

theorem functorPullback_comp (W : Cosieve ((F ⋙ G).obj X)) :
    W.functorPullback (F ⋙ G) = (W.functorPullback G).functorPullback F := by
  ext
  rfl

lemma functorPullback_pullback (f : X ⟶ Y) (W : Cosieve (F.obj X)) :
    functorPullback F (pullback (F.map f) W) = pullback f (functorPullback F W) := by
  ext
  simp

/-- The cosieve on `F.obj X` generated by the image of `V : Cosieve X` under `F`. -/
@[expose, simps]
def functorPushforward (V : Cosieve X) : Cosieve (F.obj X) where
  arrows Y f := ∃ (Z : C) (g : X ⟶ Z) (h : F.obj Z ⟶ Y), V g ∧ f = F.map g ≫ h
  upward_closed := by
    intro _ _ f h k
    obtain ⟨Z, α, β, hα, rfl⟩ := h
    exact ⟨Z, α, β ≫ k, hα, by simp⟩

@[simp]
theorem functorPushforward_arrows (V : Cosieve X) :
    (V.functorPushforward F).arrows = V.arrows.functorPushforward F :=
  rfl

theorem generate_map_eq_functorPushforward {s : Copresieve X} :
    generate (s.map F) = (generate s).functorPushforward F := by
  ext Y f
  constructor
  · rintro ⟨Z, g, h, hg, rfl⟩
    induction hg with
    | @of W u hu => exact ⟨W, u, h, ⟨W, u, 𝟙 _, hu, by simp⟩, rfl⟩
  · rintro ⟨Z, g, h, ⟨W, g', h', hg', rfl⟩, rfl⟩
    exact ⟨F.obj W, F.map g', F.map h' ≫ h, ⟨hg'⟩, by simp⟩

lemma functorPushforward_ofArrows {ι : Type*} (Y : ι → C) (f : ∀ i, X ⟶ Y i) :
    functorPushforward F (ofArrows Y f) =
      ofArrows (fun i ↦ F.obj (Y i)) fun i ↦ F.map (f i) := by
  rw [← generate_map_eq_functorPushforward, Copresieve.map_ofArrows]

@[simp]
theorem functorPushforward_id (V : Cosieve X) : V.functorPushforward (𝟭 _) = V := by
  ext Y f
  constructor
  · intro hf
    obtain ⟨Z, g, h, hg, rfl⟩ := hf
    exact V.upward_closed hg h
  · intro hf
    exact ⟨Y, f, 𝟙 _, hf, by simp⟩

theorem functorPushforward_comp (V : Cosieve X) :
    V.functorPushforward (F ⋙ G) = (V.functorPushforward F).functorPushforward G := by
  ext Y f
  constructor
  · rintro ⟨Z, g, h, hg, rfl⟩
    exact ⟨F.obj Z, F.map g, h, ⟨Z, g, 𝟙 _, hg, by simp⟩, rfl⟩
  · rintro ⟨Z, g, h, ⟨Z', g', h', hg', rfl⟩, rfl⟩
    exact ⟨Z', g', G.map h' ≫ h, hg', by simp⟩

theorem functor_galoisConnection (X : C) :
    GaloisConnection (Cosieve.functorPushforward F : Cosieve X → Cosieve (F.obj X))
      (Cosieve.functorPullback F) := by
  intro V W
  constructor
  · intro hle Y f hf
    apply hle
    exact ⟨Y, f, 𝟙 _, hf, by rw [comp_id]⟩
  · rintro hle Y f ⟨Z, g, h, hg, rfl⟩
    exact W.upward_closed (hle g hg) h

lemma functorPushforward_le_iff_le_functorPullback (V : Cosieve X) (W : Cosieve (F.obj X)) :
    V.functorPushforward F ≤ W ↔ V ≤ W.functorPullback F :=
  (Cosieve.functor_galoisConnection F X).le_iff_le

theorem functorPullback_monotone (X : C) :
    Monotone (Cosieve.functorPullback F : Cosieve (F.obj X) → Cosieve X) :=
  (functor_galoisConnection F X).monotone_u

theorem functorPushforward_monotone (X : C) :
    Monotone (Cosieve.functorPushforward F : Cosieve X → Cosieve (F.obj X)) :=
  (functor_galoisConnection F X).monotone_l

theorem le_functorPushforward_pullback (V : Cosieve X) :
    V ≤ (V.functorPushforward F).functorPullback F :=
  (functor_galoisConnection F X).le_u_l _

theorem functorPullback_pushforward_le (W : Cosieve (F.obj X)) :
    (W.functorPullback F).functorPushforward F ≤ W :=
  (functor_galoisConnection F X).l_u_le _

theorem functorPushforward_union (V W : Cosieve X) :
    (V ⊔ W).functorPushforward F = V.functorPushforward F ⊔ W.functorPushforward F :=
  (functor_galoisConnection F X).l_sup

theorem functorPullback_union (V W : Cosieve (F.obj X)) :
    (V ⊔ W).functorPullback F = V.functorPullback F ⊔ W.functorPullback F :=
  rfl

theorem functorPullback_inter (V W : Cosieve (F.obj X)) :
    (V ⊓ W).functorPullback F = V.functorPullback F ⊓ W.functorPullback F :=
  rfl

@[simp]
theorem functorPushforward_bot (X : C) : (⊥ : Cosieve X).functorPushforward F = ⊥ :=
  (functor_galoisConnection F X).l_bot

@[simp]
theorem functorPushforward_top (X : C) : (⊤ : Cosieve X).functorPushforward F = ⊤ := by
  refine (generate_cosieve _).symm.trans ?_
  apply generate_of_contains_isSplitMono (𝟙 (F.obj X))
  exact ⟨X, 𝟙 _, 𝟙 _, trivial, by simp⟩

@[simp]
theorem functorPullback_bot (X : C) : (⊥ : Cosieve (F.obj X)).functorPullback F = ⊥ :=
  rfl

@[simp]
theorem functorPullback_top (X : C) : (⊤ : Cosieve (F.obj X)).functorPullback F = ⊤ :=
  rfl

theorem image_mem_functorPushforward (V : Cosieve X) {f : X ⟶ Y} (h : V f) :
    V.functorPushforward F (F.map f) :=
  ⟨Y, f, 𝟙 _, h, by simp⟩

lemma functorPushforward_pullback_le (f : X ⟶ Y) (V : Cosieve X) :
    (V.pullback f).functorPushforward F ≤ (V.functorPushforward F).pullback (F.map f) := by
  rw [Cosieve.functorPushforward_le_iff_le_functorPullback, Cosieve.functorPullback_pullback]
  exact Cosieve.pullback_monotone f (Cosieve.le_functorPushforward_pullback F V)

/-- When `F` is essentially surjective and full, `(functorPushforward F, functorPullback F)`
is a Galois insertion. -/
def essSurjFullFunctorGaloisInsertion [F.EssSurj] [F.Full] (X : C) :
    GaloisInsertion (Cosieve.functorPushforward F : Cosieve X → Cosieve (F.obj X))
      (Cosieve.functorPullback F) := by
  apply (functor_galoisConnection F X).toGaloisInsertion
  intro W Y f hf
  refine ⟨_, F.preimage (f ≫ (F.objObjPreimageIso Y).inv), (F.objObjPreimageIso Y).hom, ?_, ?_⟩
  · simpa using W.upward_closed hf (F.objObjPreimageIso Y).inv
  · simp

/-- When `F` is fully faithful, `(functorPushforward F, functorPullback F)`
is a Galois coinsertion. -/
def fullyFaithfulFunctorGaloisCoinsertion [F.Full] [F.Faithful] (X : C) :
    GaloisCoinsertion (Cosieve.functorPushforward F : Cosieve X → Cosieve (F.obj X))
      (Cosieve.functorPullback F) := by
  apply (functor_galoisConnection F X).toGaloisCoinsertion
  rintro V Y f ⟨Z, g, h, h₁, h₂⟩
  rw [← F.map_preimage h, ← F.map_comp] at h₂
  rw [F.map_injective h₂]
  exact V.upward_closed h₁ _

lemma functorPullback_functorPushforward_eq {V : Cosieve X} [F.Full] [F.Faithful] :
    Cosieve.functorPullback F (Cosieve.functorPushforward F V) = V :=
  (Cosieve.fullyFaithfulFunctorGaloisCoinsertion F X).u_l_eq _

lemma functorPushforward_functor (V : Cosieve X) (e : C ≌ D) :
    V.functorPushforward e.functor = (V.pullback (e.unit.app X)).functorPullback e.inverse := by
  ext Y f
  constructor
  · rintro ⟨Z, g, h, hg, rfl⟩
    simpa using V.upward_closed hg (e.unit.app Z ≫ e.inverse.map h)
  · intro H
    exact ⟨_, e.unit.app X ≫ e.inverse.map f, e.counit.app Y, by simpa using H, by simp⟩

lemma mem_functorPushforward_functor {Y : D} {V : Cosieve X} {e : C ≌ D}
    {f : e.functor.obj X ⟶ Y} :
    V.functorPushforward e.functor f ↔ V (e.unit.app X ≫ e.inverse.map f) := by
  rw [V.functorPushforward_functor e, functorPullback_apply, pullback_apply]

lemma functorPushforward_inverse {X : D} (V : Cosieve X) (e : C ≌ D) :
    V.functorPushforward e.inverse =
      (V.pullback (e.counitInv.app X)).functorPullback e.functor :=
  Cosieve.functorPushforward_functor V e.symm

lemma mem_functorPushforward_inverse {X : D} {Y : C} {V : Cosieve X} {e : C ≌ D}
    {f : e.inverse.obj X ⟶ Y} :
    V.functorPushforward e.inverse f ↔ V (e.counitInv.app X ≫ e.functor.map f) := by
  rw [V.functorPushforward_inverse e, functorPullback_apply, pullback_apply]

lemma mem_functorPushforward_iff_of_full [F.Full] (V : Cosieve X) (f : F.obj X ⟶ F.obj Y) :
    (V.arrows.functorPushforward F) f ↔ ∃ (g : X ⟶ Y), F.map g = f ∧ V g := by
  refine ⟨fun ⟨Z, g, h, hg, hcomp⟩ ↦ ?_, fun ⟨g, hcomp, hg⟩ ↦ ?_⟩
  · obtain ⟨h', hh'⟩ := F.map_surjective h
    use g ≫ h'
    simp only [Functor.map_comp, hh', hcomp, true_and]
    exact V.upward_closed hg _
  · use Y, g, 𝟙 _, hg
    simp [hcomp]

lemma mem_functorPushforward_iff_of_full_of_faithful [F.Full] [F.Faithful]
    (V : Cosieve X) (f : X ⟶ Y) :
    (V.arrows.functorPushforward F) (F.map f) ↔ V f := by
  rw [Cosieve.mem_functorPushforward_iff_of_full]
  refine ⟨fun ⟨g, hcomp, hg⟩ ↦ ?_, fun hf ↦ ⟨f, rfl, hf⟩⟩
  rwa [← F.map_injective hcomp]

end Functoriality

/-! ### 4. Opposite-Category Duality with `Sieve` -/

section OppositeDuality

variable {C : Type u₁} [Category.{v₁} C] {X Y : C}

/-- Convert a cosieve `V` on `X` in `C` into a sieve on `Opposite.op X` in `Cᵒᵖ`. -/
@[expose, simps]
def toSieveOp (V : Cosieve X) : _root_.CategoryTheory.Sieve (Opposite.op X) where
  arrows _ f := V f.unop
  downward_closed hf g := by
    rw [unop_comp]
    exact V.upward_closed hf g.unop

end OppositeDuality

end Cosieve

namespace Sieve

variable {C : Type u₁} [Category.{v₁} C] {X Y : C}

/-- Convert a sieve `S` on `Opposite.op X` in `Cᵒᵖ` into a cosieve on `X` in `C`. -/
@[expose, simps]
def toCosieveUnop (S : _root_.CategoryTheory.Sieve (Opposite.op X)) : Cosieve X where
  arrows _ f := S f.op
  upward_closed hf g := by
    rw [op_comp]
    exact S.downward_closed hf g.op

@[simp]
theorem toSieveOp_toCosieveUnop (S : _root_.CategoryTheory.Sieve (Opposite.op X)) :
    (toCosieveUnop S).toSieveOp = S :=
  rfl

end Sieve

namespace Cosieve

section OppositeDuality

variable {C : Type u₁} [Category.{v₁} C] {X Y : C}

@[simp]
theorem toCosieveUnop_toSieveOp (V : Cosieve X) : Sieve.toCosieveUnop V.toSieveOp = V :=
  rfl

/-- Opposite-category duality gives an order isomorphism between cosieves on `X` in `C` and
sieves on `Opposite.op X` in `Cᵒᵖ`. -/
@[expose]
def equivSieveOp (X : C) : Cosieve X ≃o _root_.CategoryTheory.Sieve (Opposite.op X) where
  toFun := toSieveOp
  invFun := Sieve.toCosieveUnop
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' :=
    ⟨fun h _ f hf ↦ h f.op hf, fun h _ f hf ↦ h f.unop hf⟩

@[simp]
theorem equivSieveOp_apply (X : C) (V : Cosieve X) :
    equivSieveOp X V = V.toSieveOp :=
  rfl

@[simp]
theorem equivSieveOp_symm_apply (X : C) (S : _root_.CategoryTheory.Sieve (Opposite.op X)) :
    (equivSieveOp X).symm S = Sieve.toCosieveUnop S :=
  rfl

theorem toSieveOp_top (X : C) : (⊤ : Cosieve X).toSieveOp = ⊤ :=
  (equivSieveOp X).map_top

theorem toSieveOp_bot (X : C) : (⊥ : Cosieve X).toSieveOp = ⊥ :=
  (equivSieveOp X).map_bot

theorem toSieveOp_sup (V W : Cosieve X) :
    (V ⊔ W).toSieveOp = V.toSieveOp ⊔ W.toSieveOp :=
  (equivSieveOp X).map_sup V W

theorem toSieveOp_inf (V W : Cosieve X) :
    (V ⊓ W).toSieveOp = V.toSieveOp ⊓ W.toSieveOp :=
  (equivSieveOp X).map_inf V W

theorem toSieveOp_sSup (𝒱 : Set (Cosieve X)) :
    (sSup 𝒱).toSieveOp = sSup (toSieveOp '' 𝒱) := by
  rw [sSup_image]
  exact (equivSieveOp X).map_sSup 𝒱

theorem toSieveOp_sInf (𝒱 : Set (Cosieve X)) :
    (sInf 𝒱).toSieveOp = sInf (toSieveOp '' 𝒱) := by
  rw [sInf_image]
  exact (equivSieveOp X).map_sInf 𝒱

theorem toSieveOp_strictMono (X : C) : StrictMono (toSieveOp (X := X)) :=
  (equivSieveOp X).strictMono

theorem toSieveOp_injective (X : C) : Function.Injective (toSieveOp (X := X)) :=
  (equivSieveOp X).injective

theorem generate_toSieveOp (R : Copresieve X) :
    (generate R).toSieveOp = _root_.CategoryTheory.Sieve.generate R.toPresieveOp := by
  ext Y f
  simp only [toSieveOp_apply, generate_apply, _root_.CategoryTheory.Sieve.generate_apply,
    Copresieve.toPresieveOp_apply]
  constructor
  · rintro ⟨Z, g, h, hg, hcomp⟩
    refine ⟨Opposite.op Z, h.op, g.op, hg, ?_⟩
    exact Quiver.Hom.unop_inj (by simpa using hcomp)
  · rintro ⟨Z, h, g, hg, rfl⟩
    exact ⟨Z.unop, g.unop, h.unop, hg, rfl⟩

theorem singleton_toSieveOp (f : X ⟶ Y) :
    (generate (Copresieve.singleton f)).toSieveOp =
      _root_.CategoryTheory.Sieve.generate (_root_.CategoryTheory.Presieve.singleton f.op) := by
  rw [generate_toSieveOp, Copresieve.singleton_toPresieveOp]

theorem ofArrows_toSieveOp {ι : Type*} (Y : ι → C) (f : ∀ i, X ⟶ Y i) :
    (ofArrows Y f).toSieveOp =
      _root_.CategoryTheory.Sieve.ofArrows (fun i ↦ Opposite.op (Y i)) (fun i ↦ (f i).op) := by
  rw [ofArrows, generate_toSieveOp, Copresieve.ofArrows_toPresieveOp]

theorem pullback_toSieveOp (f : X ⟶ Y) (V : Cosieve X) :
    (V.pullback f).toSieveOp = V.toSieveOp.pullback f.op := by
  ext Z k
  rfl

theorem pushforward_toSieveOp (f : X ⟶ Y) (W : Cosieve Y) :
    (W.pushforward f).toSieveOp = W.toSieveOp.pushforward f.op := by
  ext Z h
  simp only [toSieveOp_apply, pushforward_apply, _root_.CategoryTheory.Sieve.pushforward_apply]
  constructor
  · rintro ⟨g, hcomp, hg⟩
    exact ⟨g.op, Quiver.Hom.unop_inj (by simpa using hcomp), hg⟩
  · rintro ⟨g, rfl, hg⟩
    exact ⟨g.unop, rfl, hg⟩

theorem functorPullback_toSieveOp {D : Type u₂} [Category.{v₂} D]
    (F : C ⥤ D) (W : Cosieve (F.obj X)) :
    (W.functorPullback F).toSieveOp = W.toSieveOp.functorPullback F.op := by
  ext Z k
  rfl

theorem functorPushforward_toSieveOp {D : Type u₂} [Category.{v₂} D]
    (F : C ⥤ D) (V : Cosieve X) :
    (V.functorPushforward F).toSieveOp = V.toSieveOp.functorPushforward F.op := by
  ext Y f
  simp only [toSieveOp_apply, functorPushforward_apply,
    _root_.CategoryTheory.Sieve.functorPushforward_apply]
  constructor
  · rintro ⟨Z, g, h, hg, hcomp⟩
    refine ⟨Opposite.op Z, g.op, h.op, hg, ?_⟩
    exact Quiver.Hom.unop_inj (by simpa using hcomp)
  · rintro ⟨Z, g, h, hg, rfl⟩
    exact ⟨Z.unop, g.unop, h.unop, hg, rfl⟩

/-- Convert a cosieve `V` on `Opposite.op X` in `Cᵒᵖ` into a sieve on `X` in `C`. -/
@[expose, simps]
def toSieveUnop (V : Cosieve (Opposite.op X)) : _root_.CategoryTheory.Sieve X where
  arrows _ f := V f.op
  downward_closed hf g := by
    rw [op_comp]
    exact V.upward_closed hf g.op

end OppositeDuality

end Cosieve

namespace Sieve

variable {C : Type u₁} [Category.{v₁} C] {X Y : C}

/-- Convert a sieve `S` on `X` in `C` into a cosieve on `Opposite.op X` in `Cᵒᵖ`. -/
@[expose, simps]
def toCosieveOp (S : _root_.CategoryTheory.Sieve X) : Cosieve (Opposite.op X) where
  arrows _ f := S f.unop
  upward_closed hf g := by
    rw [unop_comp]
    exact S.downward_closed hf g.unop

/-- Opposite-category duality gives an order isomorphism between sieves on `X` in `C` and
cosieves on `Opposite.op X` in `Cᵒᵖ`. -/
@[expose]
def equivCosieveOp (X : C) :
    _root_.CategoryTheory.Sieve X ≃o Cosieve (Opposite.op X) where
  toFun := toCosieveOp
  invFun := Cosieve.toSieveUnop
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' :=
    ⟨fun h _ f hf ↦ h f.op hf, fun h _ f hf ↦ h f.unop hf⟩

@[simp]
theorem equivCosieveOp_apply (X : C) (S : _root_.CategoryTheory.Sieve X) :
    equivCosieveOp X S = toCosieveOp S :=
  rfl

@[simp]
theorem equivCosieveOp_symm_apply (X : C) (V : Cosieve (Opposite.op X)) :
    (equivCosieveOp X).symm V = V.toSieveUnop :=
  rfl

end Sieve

namespace Cosieve

/-! ### 5. Finite-Category Examples -/

section FiniteWitnesses

/-- The unique non-identity morphism `false ⟶ true` in the preorder category `Bool`. -/
def boolFalseToTrue : (false : Bool) ⟶ true :=
  homOfLE (by decide : false ≤ true)

/-- The proper intermediate cosieve on `false : Bool` consisting of morphisms `false ⟶ Y` that
factor through `false ⟶ true` (equivalently `Y = true`). -/
def boolProperCosieve : Cosieve (false : Bool) :=
  generate (Copresieve.singleton boolFalseToTrue)

lemma boolProperCosieve_apply {Y : Bool} (f : (false : Bool) ⟶ Y) :
    boolProperCosieve f ↔ Y = true := by
  constructor
  · rintro ⟨Z, g, h, ⟨⟩, rfl⟩
    exact Bool.eq_true_of_true_le (leOfHom h)
  · rintro rfl
    exact ⟨true, boolFalseToTrue, 𝟙 true, Copresieve.singleton_self _, Subsingleton.elim _ _⟩

/-- `boolProperCosieve` strictly exceeds `⊥` in `Cosieve false`. -/
theorem bot_lt_boolProperCosieve : (⊥ : Cosieve (false : Bool)) < boolProperCosieve := by
  rw [bot_lt_iff_ne_bot]
  intro h
  have hmem : boolProperCosieve boolFalseToTrue :=
    (boolProperCosieve_apply boolFalseToTrue).2 rfl
  rw [h, bot_apply] at hmem
  exact hmem

/-- `boolProperCosieve` is strictly below `⊤` in `Cosieve false`. -/
theorem boolProperCosieve_lt_top : boolProperCosieve < (⊤ : Cosieve (false : Bool)) := by
  rw [lt_top_iff_ne_top]
  intro h
  have hid : boolProperCosieve (𝟙 (false : Bool)) := by rw [h]; trivial
  have htf : (false : Bool) = true := (boolProperCosieve_apply (𝟙 (false : Bool))).1 hid
  exact Bool.false_ne_true htf

/-- On `Bool`, `boolProperCosieve` satisfies `⊥ < boolProperCosieve < ⊤`. -/
theorem boolProperCosieve_strict_between :
    (⊥ : Cosieve (false : Bool)) < boolProperCosieve ∧
      boolProperCosieve < (⊤ : Cosieve (false : Bool)) :=
  ⟨bot_lt_boolProperCosieve, boolProperCosieve_lt_top⟩

/-- Opposite duality transports `boolProperCosieve` to a proper intermediate sieve
`⊥ < boolProperCosieve.toSieveOp < ⊤` on `Opposite.op false`. -/
theorem boolProperCosieve_toSieveOp_strict_between :
    (⊥ : _root_.CategoryTheory.Sieve (Opposite.op (false : Bool))) <
        boolProperCosieve.toSieveOp ∧
      boolProperCosieve.toSieveOp <
        (⊤ : _root_.CategoryTheory.Sieve (Opposite.op (false : Bool))) := by
  rw [← toSieveOp_bot, ← toSieveOp_top]
  exact ⟨toSieveOp_strictMono _ bot_lt_boolProperCosieve,
    toSieveOp_strictMono _ boolProperCosieve_lt_top⟩

/-- The two parallel arrows `WalkingParallelPair.zero ⟶ WalkingParallelPair.one` indexed by
`WalkingPair`. -/
def walkingPairArrow :
    WalkingPair → (WalkingParallelPair.zero ⟶ WalkingParallelPair.one)
  | WalkingPair.left => WalkingParallelPairHom.left
  | WalkingPair.right => WalkingParallelPairHom.right

/-- The principal cosieve on `WalkingParallelPair.zero` generated by the `p`-branch arrow
(`WalkingPair.left` or `WalkingPair.right`). -/
def walkingPairCosieve (p : WalkingPair) : Cosieve WalkingParallelPair.zero :=
  generate (Copresieve.singleton (walkingPairArrow p))

lemma walkingPairCosieve_apply (p : WalkingPair) {Y : WalkingParallelPair}
    (f : WalkingParallelPair.zero ⟶ Y) :
    walkingPairCosieve p f ↔
      ∃ (h : WalkingParallelPair.one ⟶ Y), walkingPairArrow p ≫ h = f := by
  constructor
  · rintro ⟨Z, g, h, ⟨⟩, rfl⟩
    exact ⟨h, rfl⟩
  · rintro ⟨h, rfl⟩
    exact ⟨WalkingParallelPair.one, walkingPairArrow p, h, Copresieve.singleton_self _, rfl⟩

/-- Each branch cosieve `walkingPairCosieve p` on `WalkingParallelPair.zero` satisfies
`⊥ < walkingPairCosieve p < ⊤`. -/
theorem walkingPairCosieve_strict_between (p : WalkingPair) :
    (⊥ : Cosieve WalkingParallelPair.zero) < walkingPairCosieve p ∧
      walkingPairCosieve p < (⊤ : Cosieve WalkingParallelPair.zero) := by
  refine ⟨bot_lt_iff_ne_bot.2 fun h ↦ ?_, lt_top_iff_ne_top.2 fun h ↦ ?_⟩
  · have hmem : walkingPairCosieve p (walkingPairArrow p) :=
      (walkingPairCosieve_apply p _).2 ⟨𝟙 _, comp_id _⟩
    rw [h, bot_apply] at hmem
    exact hmem
  · have hid : walkingPairCosieve p (𝟙 WalkingParallelPair.zero) := by rw [h]; trivial
    obtain ⟨h', _⟩ := (walkingPairCosieve_apply p _).1 hid
    cases h'

/-- On `WalkingParallelPair`, the two parallel arrows generate distinct proper cosieves
`walkingPairCosieve WalkingPair.left ≠ walkingPairCosieve WalkingPair.right`, whose meet is `⊥`
and whose join is strictly below `⊤`. -/
theorem walkingPairCosieve_ne :
    walkingPairCosieve WalkingPair.left ≠ walkingPairCosieve WalkingPair.right := by
  intro h
  have hmem : walkingPairCosieve WalkingPair.right WalkingParallelPairHom.left := by
    rw [← h]
    exact (walkingPairCosieve_apply WalkingPair.left _).2 ⟨𝟙 _, comp_id _⟩
  obtain ⟨h', hh'⟩ := (walkingPairCosieve_apply WalkingPair.right _).1 hmem
  cases h'
  cases hh'

theorem walkingPairCosieve_inf_eq_bot :
    walkingPairCosieve WalkingPair.left ⊓ walkingPairCosieve WalkingPair.right = ⊥ := by
  ext Y f
  simp only [inf_apply, bot_apply, iff_false, not_and]
  intro hL hR
  obtain ⟨h₁, hh₁⟩ := (walkingPairCosieve_apply WalkingPair.left f).1 hL
  obtain ⟨h₂, hh₂⟩ := (walkingPairCosieve_apply WalkingPair.right f).1 hR
  subst hh₁
  cases h₁
  cases h₂
  change WalkingParallelPairHom.right = WalkingParallelPairHom.left at hh₂
  cases hh₂

theorem walkingPairCosieve_sup_lt_top :
    walkingPairCosieve WalkingPair.left ⊔ walkingPairCosieve WalkingPair.right <
      (⊤ : Cosieve WalkingParallelPair.zero) := by
  rw [lt_top_iff_ne_top]
  intro h
  have hid : (walkingPairCosieve WalkingPair.left ⊔ walkingPairCosieve WalkingPair.right)
      (𝟙 WalkingParallelPair.zero) := by rw [h]; trivial
  rcases (sup_apply (𝟙 WalkingParallelPair.zero)).1 hid with hL | hR
  · obtain ⟨h', _⟩ := (walkingPairCosieve_apply WalkingPair.left _).1 hL
    cases h'
  · obtain ⟨h', _⟩ := (walkingPairCosieve_apply WalkingPair.right _).1 hR
    cases h'

/-- Duality transport separates the opposite sieves of the two parallel-arrow cosieves. -/
theorem walkingPairCosieve_toSieveOp_ne :
    (walkingPairCosieve WalkingPair.left).toSieveOp ≠
      (walkingPairCosieve WalkingPair.right).toSieveOp :=
  fun h ↦ walkingPairCosieve_ne (toSieveOp_injective _ h)

/-- Functor from `Bool` (`false < true`) into `WalkingParallelPair` sending the unique
non-identity arrow `false ⟶ true` to `WalkingParallelPairHom.left`. -/
@[expose, simps]
def boolToWalkingParallelPair : Bool ⥤ WalkingParallelPair where
  obj b := Bool.casesOn b WalkingParallelPair.zero WalkingParallelPair.one
  map {a b} f := by
    cases a <;> cases b
    · exact 𝟙 WalkingParallelPair.zero
    · exact WalkingParallelPairHom.left
    · exact False.elim (absurd (leOfHom f) (by decide))
    · exact 𝟙 WalkingParallelPair.one
  map_id a := by cases a <;> rfl
  map_comp {a b c} f g := by
    cases a <;> cases b <;> cases c <;> simp only [id_comp, comp_id]
    all_goals exact False.elim (by first
      | exact absurd (leOfHom f) (by decide)
      | exact absurd (leOfHom g) (by decide))

/-- Functorial pushforward transports `boolProperCosieve` along `boolToWalkingParallelPair`
to `walkingPairCosieve WalkingPair.left`, and commutes with `toSieveOp`. -/
theorem boolProperCosieve_functorPushforward :
    boolProperCosieve.functorPushforward boolToWalkingParallelPair =
      walkingPairCosieve WalkingPair.left ∧
      (boolProperCosieve.functorPushforward boolToWalkingParallelPair).toSieveOp =
        boolProperCosieve.toSieveOp.functorPushforward boolToWalkingParallelPair.op := by
  refine ⟨le_antisymm ?_ ?_, functorPushforward_toSieveOp _ _⟩
  · intro Y f hf
    obtain ⟨Z, g, h, hg, rfl⟩ := hf
    obtain rfl : Z = true := (boolProperCosieve_apply g).1 hg
    exact (walkingPairCosieve_apply WalkingPair.left _).2 ⟨h, rfl⟩
  · intro Y f hf
    obtain ⟨h, rfl⟩ := (walkingPairCosieve_apply WalkingPair.left f).1 hf
    exact ⟨true, boolFalseToTrue, h, (boolProperCosieve_apply _).2 rfl, rfl⟩

end FiniteWitnesses

end Cosieve

end PaperLib.CategoryTheory

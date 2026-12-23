module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Yang Mo, "The structure of simply colored
   coalgebras", arXiv:2301.08462, https://arxiv.org/abs/2301.08462. Original paper copyright (c)
   2023 the author(s), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
   provided without warranties (see https://creativecommons.org/licenses/by/4.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import PaperLib.Algebra.Coalgebra.Limits
public import Mathlib.CategoryTheory.Limits.HasLimits
public import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
public import Mathlib.CategoryTheory.Limits.Shapes.Products
public import Papers.arxiv_2301_08462.Categories
public import Papers.arxiv_2301_08462.PointedEquivalence

import Mathlib.CategoryTheory.Adjunction.Limits
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers

/-!
# Limits and Colimits of Simply Colored and Reduced Colored Coalgebras

Section 3.3 (`main.tex` L810–879) of Yang Mo, *The structure of
simply colored coalgebras* (`arXiv:2301.08462`), formalized under standard Lean axioms.

## Main declarations

- `PointedSplitCoalgCat`, `pointedSplitToSimplyFunctor`, `simplyToPointedSplitFunctor`,
  `pointedSplitEquivSimplyColored`: the category of pointed `K`-coalgebras with a coradical
  splitting and its categorical equivalence with `SimplyColoredCoalgCat K`.
- `SimplyColoredCoalgCat.coprodObj`, `SimplyColoredCoalgCat.coprodCofan`,
  `SimplyColoredCoalgCat.isColimitCoprodCofan`, `SimplyColoredCoalgCat.instHasCoproducts`,
  `PointedSplitCoalgCat.instHasCoproducts`, `ReducedColoredCoalgCat.instHasCoproducts`:
  small coproducts via direct sums of coalgebras (`main.tex` L813–818).
- `SimplyColoredCoalgCat.equalizerObj`, `SimplyColoredCoalgCat.equalizerFork`,
  `SimplyColoredCoalgCat.isLimitEqualizerFork`, `SimplyColoredCoalgCat.instHasEqualizers`,
  `PointedSplitCoalgCat.instHasEqualizers`, `ReducedColoredCoalgCat.instHasEqualizers`:
  equalizers via the equalizer subcoalgebra with restricted splitting (`main.tex` L813–818).
- `ColoredModCat.ProdColor`, `ColoredModCat.ProdPiece`, `ColoredModCat.GradedProd`,
  `ColoredModCat.gradedProdObj`, `ColoredModCat.gradedProdFan`,
  `ColoredModCat.isLimitGradedProdFan`, `ColoredModCat.instHasProducts`:
  small products of colored modules via the graded product `⨁_{(g', g)} ∏_j {}^{g'_j} V_j^{g_j}`,
  following Lemma `\label{9}` and the accompanying Remark (`main.tex` L822–844).
- `ReducedColoredCoalgCat.CoeqColor`, `ReducedColoredCoalgCat.coeqRegrade`,
  `ReducedColoredCoalgCat.coeqCoideal`, `ReducedColoredCoalgCat.coeqObj`,
  `ReducedColoredCoalgCat.coeqCofork`, `ReducedColoredCoalgCat.isColimitCoeqCofork`,
  `ReducedColoredCoalgCat.instHasCoequalizers`, `SimplyColoredCoalgCat.instHasCoequalizers`,
  `PointedSplitCoalgCat.instHasCoequalizers`:
  coequalizers via the quotient color set and homogeneous quotient coideal (`main.tex` L845–878).
- `ReducedColoredCoalgCat.instHasColimits`, `SimplyColoredCoalgCat.instHasColimits`,
  `PointedSplitCoalgCat.instHasColimits`: all small colimits from coproducts and coequalizers.

## Source correspondence

- `main.tex` (Section 3.3, L810–879):
  - Theorem (L813–818): `SimplyColoredCoalgCat.instHasCoproducts`,
    `PointedSplitCoalgCat.instHasCoproducts`, `SimplyColoredCoalgCat.instHasEqualizers`,
    `PointedSplitCoalgCat.instHasEqualizers`.
  - Lemma `\label{9}` & Remark (L822–844): `ColoredModCat.gradedProdObj`,
    `ColoredModCat.isLimitGradedProdFan`, `ColoredModCat.instHasProducts`.
  - Theorem (L845–878, coequalizers part): `ReducedColoredCoalgCat.coeqObj`,
    `ReducedColoredCoalgCat.isColimitCoeqCofork`, `ReducedColoredCoalgCat.instHasCoequalizers`,
    `SimplyColoredCoalgCat.instHasCoequalizers`, `PointedSplitCoalgCat.instHasCoequalizers`.

## Formalization Notes

None (the graded product construction uses `⨁_{(g', g)} ∏_j {}^{g'_j} V_j^{g_j}` as clarified in
the Remark immediately following Lemma `\label{9}`).
-/

public section

namespace Papers.arxiv_2301_08462

open CategoryTheory CategoryTheory.Limits
open scoped TensorProduct DirectSum

universe u v w

/-! ### 1. Category of pointed coalgebras with a splitting and equivalence -/

private lemma toCoradicalSplitting_idem {K : Type u} {C : Type v} {G : Type w} [Field K]
    [AddCommGroup C] [Module K C] [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) :
    sc.toCoradicalSplitting.toRetraction.idem = sc.toRetraction.idem := by
  ext c
  rw [CoradicalSplitting.toRetraction_idem_apply, SimplyColoredCoalgebra.toCoradicalSplitting_δ,
    sc.coe_coradicalRetraction_apply, CoalgebraRetraction.idem_apply,
    SimplyColoredCoalgebra.toRetraction_ι, SimplyColoredCoalgebra.toRetraction_δ]

private lemma toSimplyColored_idem {K : Type u} {C : Type v} [Field K] [AddCommGroup C]
    [Module K C] [Coalgebra K C] (sp : CoradicalSplitting K C) :
    sp.toSimplyColored.toRetraction.idem = sp.toRetraction.idem := by
  have h := toCoradicalSplitting_idem sp.toSimplyColored
  rw [sp.toSimplyColored_toCoradicalSplitting] at h
  exact h.symm

/-- The category of pointed `K`-coalgebras equipped with a coradical splitting. -/
structure PointedSplitCoalgCat (K : Type u) [Field K] : Type (max u v + 1) where
  /-- The underlying coalgebra carrier. -/
  carrier : Type (max u v)
  /-- Additive group structure on the carrier. -/
  [addCommGroup : AddCommGroup carrier]
  /-- `K`-module structure on the carrier. -/
  [module : Module K carrier]
  /-- `K`-coalgebra structure on the carrier. -/
  [coalgebra : Coalgebra K carrier]
  /-- The pointed coradical splitting structure. -/
  splitting : CoradicalSplitting K carrier

namespace PointedSplitCoalgCat

section Basic

variable {K : Type u} [Field K]

instance instAddCommGroup (X : PointedSplitCoalgCat.{u, v} K) : AddCommGroup X.carrier :=
  X.addCommGroup

instance instModule (X : PointedSplitCoalgCat.{u, v} K) : Module K X.carrier :=
  X.module

instance instCoalgebra (X : PointedSplitCoalgCat.{u, v} K) : Coalgebra K X.carrier :=
  X.coalgebra

/-- Constructor for objects of `PointedSplitCoalgCat K`. -/
abbrev of (C : Type (max u v)) [AddCommGroup C] [Module K C] [Coalgebra K C]
    (sp : CoradicalSplitting K C) : PointedSplitCoalgCat.{u, v} K :=
  ⟨C, sp⟩

/-- A morphism of pointed coalgebras with a splitting: a coalgebra homomorphism commuting with
the coradical retraction idempotents (equivalently preserving the splitting coideal). -/
structure Hom (X Y : PointedSplitCoalgCat.{u, v} K) : Type (max u v) where
  /-- The underlying coalgebra homomorphism. -/
  toCoalgHom : X.carrier →ₗc[K] Y.carrier
  /-- Compatibility with the coradical retraction idempotents. -/
  retract_comm :
    Y.splitting.toRetraction.idem.comp toCoalgHom =
      toCoalgHom.comp X.splitting.toRetraction.idem

@[ext]
theorem Hom.ext {X Y : PointedSplitCoalgCat.{u, v} K} {f g : Hom X Y}
    (h : f.toCoalgHom = g.toCoalgHom) : f = g := by
  cases f; cases g; cases h; rfl

/-- Identity morphism in `PointedSplitCoalgCat K`. -/
@[expose] def Hom.id (X : PointedSplitCoalgCat.{u, v} K) : Hom X X :=
  ⟨CoalgHom.id K X.carrier, by ext c; rfl⟩

/-- Composition of morphisms in `PointedSplitCoalgCat K`. -/
@[expose] def Hom.comp {X Y Z : PointedSplitCoalgCat.{u, v} K} (g : Hom Y Z) (f : Hom X Y) :
    Hom X Z :=
  ⟨g.toCoalgHom.comp f.toCoalgHom, CoalgHom.ext fun c ↦ by
    have hg := DFunLike.congr_fun g.retract_comm (f.toCoalgHom c)
    have hf := congrArg g.toCoalgHom (DFunLike.congr_fun f.retract_comm c)
    simpa [CoalgHom.comp_apply] using hg.trans hf⟩

instance instCategory : Category.{max u v} (PointedSplitCoalgCat.{u, v} K) where
  Hom := Hom
  id := Hom.id
  comp f g := Hom.comp g f
  id_comp _ := Hom.ext (CoalgHom.ext fun _ ↦ rfl)
  comp_id _ := Hom.ext (CoalgHom.ext fun _ ↦ rfl)
  assoc _ _ _ := Hom.ext (CoalgHom.ext fun _ ↦ rfl)

@[simp] theorem id_toCoalgHom (X : PointedSplitCoalgCat.{u, v} K) :
    (𝟙 X : X ⟶ X).toCoalgHom = CoalgHom.id K X.carrier := (rfl)

@[simp] theorem comp_toCoalgHom {X Y Z : PointedSplitCoalgCat.{u, v} K}
    (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).toCoalgHom = g.toCoalgHom.comp f.toCoalgHom := (rfl)

/-- Over a field `K`, a coalgebra homomorphism between pointed coalgebras with splittings
commutes with the coradical idempotents if and only if it maps `ker δ_X` into `ker δ_Y`. -/
theorem retract_comm_iff_map_coideal {X Y : PointedSplitCoalgCat.{u, v} K}
    (f : X.carrier →ₗc[K] Y.carrier) :
    Y.splitting.toRetraction.idem.comp f = f.comp X.splitting.toRetraction.idem ↔
      ∀ x ∈ X.splitting.coideal, f x ∈ Y.splitting.coideal := by
  let X' : SimplyColoredCoalgCat.{u, v} K :=
    SimplyColoredCoalgCat.of X.carrier (GroupLike K X.carrier) X.splitting.toSimplyColored
  let Y' : SimplyColoredCoalgCat.{u, v} K :=
    SimplyColoredCoalgCat.of Y.carrier (GroupLike K Y.carrier) Y.splitting.toSimplyColored
  have h := retract_comm_iff_map_coideal_of_field (X := X') (Y := Y') f
  simpa only [X', Y', toSimplyColored_idem, CoradicalSplitting.toSimplyColored_coideal] using h

end Basic

end PointedSplitCoalgCat

/-- Functor sending a pointed coalgebra with a splitting to its canonical simply colored
coalgebra indexed by its group-like elements. -/
noncomputable def pointedSplitToSimplyFunctor (K : Type u) [Field K] :
    PointedSplitCoalgCat.{u, v} K ⥤ SimplyColoredCoalgCat.{u, v} K where
  obj X := SimplyColoredCoalgCat.of X.carrier (GroupLike K X.carrier) X.splitting.toSimplyColored
  map {X Y} f :=
    { toCoalgHom := f.toCoalgHom
      retract_comm := by
        rw [toSimplyColored_idem, toSimplyColored_idem]
        exact f.retract_comm }
  map_id _ := SimplyColoredCoalgCat.Hom.ext rfl
  map_comp _ _ := SimplyColoredCoalgCat.Hom.ext rfl

/-- Functor sending a simply colored coalgebra over a field `K` to its canonical pointed
coalgebra with a coradical splitting. -/
noncomputable def simplyToPointedSplitFunctor (K : Type u) [Field K] :
    SimplyColoredCoalgCat.{u, v} K ⥤ PointedSplitCoalgCat.{u, v} K where
  obj X := PointedSplitCoalgCat.of X.carrier X.struct.toCoradicalSplitting
  map {X Y} f :=
    { toCoalgHom := f.toCoalgHom
      retract_comm := by
        rw [toCoradicalSplitting_idem, toCoradicalSplitting_idem]
        exact f.retract_comm }
  map_id _ := PointedSplitCoalgCat.Hom.ext rfl
  map_comp _ _ := PointedSplitCoalgCat.Hom.ext rfl

/-- Categorical equivalence between pointed coalgebras with a splitting and simply colored
coalgebras over a field `K`. -/
noncomputable def pointedSplitEquivSimplyColored (K : Type u) [Field K] :
    PointedSplitCoalgCat.{u, v} K ≌ SimplyColoredCoalgCat.{u, v} K :=
  CategoryTheory.Equivalence.mk
    (pointedSplitToSimplyFunctor K)
    (simplyToPointedSplitFunctor K)
    (NatIso.ofComponents
      (fun X ↦
        { hom :=
            { toCoalgHom := CoalgHom.id K X.carrier
              retract_comm := by
                change X.splitting.toSimplyColored.toCoradicalSplitting.toRetraction.idem.comp _ =
                  _
                rw [CoradicalSplitting.toSimplyColored_toCoradicalSplitting]
                ext c; rfl }
          inv :=
            { toCoalgHom := CoalgHom.id K X.carrier
              retract_comm := by
                change _ = (CoalgHom.id K X.carrier).comp
                  X.splitting.toSimplyColored.toCoradicalSplitting.toRetraction.idem
                rw [CoradicalSplitting.toSimplyColored_toCoradicalSplitting]
                ext c; rfl }
          hom_inv_id := PointedSplitCoalgCat.Hom.ext (CoalgHom.ext fun _ ↦ rfl)
          inv_hom_id := PointedSplitCoalgCat.Hom.ext (CoalgHom.ext fun _ ↦ rfl) })
      (fun _ ↦ PointedSplitCoalgCat.Hom.ext (CoalgHom.ext fun _ ↦ rfl)))
    (NatIso.ofComponents
      (fun X ↦
        { hom :=
            { toCoalgHom := CoalgHom.id K X.carrier
              retract_comm := by
                change X.struct.toRetraction.idem.comp _ = (CoalgHom.id K X.carrier).comp
                  X.struct.toCoradicalSplitting.toSimplyColored.toRetraction.idem
                rw [toSimplyColored_idem, toCoradicalSplitting_idem]
                ext c; rfl }
          inv :=
            { toCoalgHom := CoalgHom.id K X.carrier
              retract_comm := by
                change X.struct.toCoradicalSplitting.toSimplyColored.toRetraction.idem.comp _ = _
                rw [toSimplyColored_idem, toCoradicalSplitting_idem]
                ext c; rfl }
          hom_inv_id := SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun _ ↦ rfl)
          inv_hom_id := SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun _ ↦ rfl) })
      (fun _ ↦ SimplyColoredCoalgCat.Hom.ext (CoalgHom.ext fun _ ↦ rfl)))

/-! ### 2. Small coproducts and equalizers of simply colored coalgebras -/

namespace SimplyColoredCoalgCat

section Coproducts

variable {R : Type u} [CommRing R]

/-- The direct sum `⨁ j, (X j).carrier` carries a canonical simply colored coalgebra structure
indexed by `Σ j, (X j).Color`, with retraction induced by the summand retractions. -/
noncomputable def coprodSimplyColored {J : Type (max u v)} [DecidableEq J]
    (X : J → SimplyColoredCoalgCat.{u, v} R) :
    let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun j ↦ (X j).carrier)
    SimplyColoredCoalgebra R (⨁ j : J, (X j).carrier) (Σ j : J, (X j).Color) :=
  let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun j ↦ (X j).carrier)
  let δSum : (⨁ j : J, (X j).carrier) →ₗc[R] ((Σ j : J, (X j).Color) →₀ R) :=
    Coalgebra.coproductDesc fun j ↦
      (Finsupp.mapDomainCoalgHom R
        (fun g : (X j).Color ↦ (⟨j, g⟩ : Σ i : J, (X i).Color))).comp (X j).struct.δ
  { color := fun p ↦
      ⟨Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) p.1
          ((X p.1).struct.color p.2 : (X p.1).carrier),
        ((X p.1).struct.color p.2).2.map
          (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) p.1)⟩
    δ := δSum
    δ_color := fun ⟨j, g⟩ ↦ by
      simp only [δSum, Coalgebra.coproductDesc_coproductIncl_apply, CoalgHom.comp_apply,
        (X j).struct.δ_color, Finsupp.mapDomainCoalgHom_single]
    conilpotent := by
      let r : CoalgebraRetraction R (⨁ j : J, (X j).carrier) ((Σ j : J, (X j).Color) →₀ R) :=
        { ι := Finsupp.liftGroupLikeCoalgHom fun p : Σ j : J, (X j).Color ↦
            ⟨Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) p.1
                ((X p.1).struct.color p.2 : (X p.1).carrier),
              ((X p.1).struct.color p.2).2.map
                (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) p.1)⟩
          δ := δSum
          retract := by
            apply Finsupp.coalgHom_ext_single; intro ⟨j, g⟩
            simp [δSum, CoalgHom.comp_apply, Finsupp.liftGroupLikeCoalgHom_single,
              (X j).struct.δ_color] }
      change r.IsConilpotent; rw [r.isConilpotent_iff_forall_iterComul]; intro z
      induction z using DirectSum.induction_on with
      | zero => exact ⟨0, by simp⟩
      | add x y hx hy =>
          obtain ⟨n₁, hn₁⟩ := hx; obtain ⟨n₂, hn₂⟩ := hy; refine ⟨max n₁ n₂, ?_⟩
          rw [map_add, map_add,
            r.iterTensorMap_coidealProj_iterComul_eq_zero_of_le (le_max_left n₁ n₂) hn₁,
            r.iterTensorMap_coidealProj_iterComul_eq_zero_of_le (le_max_right n₁ n₂) hn₂, add_zero]
      | of j c =>
          obtain ⟨n, hn⟩ :=
            (X j).struct.toRetraction.isConilpotent_iff_forall_iterComul.mp
              (X j).struct.toRetraction_isConilpotent c
          refine ⟨n, ?_⟩
          have hIncl : DirectSum.of (fun i ↦ (X i).carrier) j c =
              Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j c := by
            rw [Coalgebra.coproductIncl_apply]; rfl
          rw [hIncl, iterComul_map_coalgHom
              (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j) n c,
            ← LinearMap.comp_apply, ← iterTensorMap_comp]
          have hι : ∀ y : (X j).carrier,
              r.ι (r.δ (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j y)) =
                Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j
                  ((X j).struct.toRetraction.idem y) := by
            intro y
            have hδy : r.δ (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j y) =
                Finsupp.mapDomain (fun g : (X j).Color ↦ (⟨j, g⟩ : Σ i : J, (X i).Color))
                  ((X j).struct.δ y) := by
              simp [r, δSum, Finsupp.mapDomainCoalgHom_apply]
            rw [hδy, CoalgebraRetraction.idem_apply, SimplyColoredCoalgebra.toRetraction_δ,
              SimplyColoredCoalgebra.toRetraction_ι]
            induction (X j).struct.δ y using Finsupp.induction_linear with
            | zero => simp
            | add a b ha hb => rw [Finsupp.mapDomain_add, map_add, map_add, map_add, ha, hb]
            | single g a =>
                simp only [r, Finsupp.mapDomain_single, Finsupp.liftGroupLikeCoalgHom_single,
                  SimplyColoredCoalgebra.ι_single, map_smul]
          have hproj : r.coidealProj ∘ₗ
              (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j).toLinearMap =
              (r.coidealProj ∘ₗ
                (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j).toLinearMap ∘ₗ
                (X j).struct.toRetraction.coideal.subtype) ∘ₗ
                (X j).struct.toRetraction.coidealProj := by
            apply LinearMap.ext; intro x; apply Subtype.ext
            simp only [LinearMap.comp_apply, CoalgebraRetraction.coe_coidealProj_apply,
              Submodule.coe_subtype, CoalgHom.toLinearMap_eq_ofClass, CoalgHom.coe_linearMapOfClass,
              map_sub, Submodule.coe_sub]
            have hι2 : r.ι (r.δ (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j
                ((X j).struct.toRetraction.ι ((X j).struct.toRetraction.δ x)))) =
                Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j
                  ((X j).struct.toRetraction.idem x) := by
              have h := hι ((X j).struct.toRetraction.idem x)
              rw [CoalgebraRetraction.idem_idem] at h
              rwa [← CoalgebraRetraction.idem_apply (r := (X j).struct.toRetraction)]
            rw [hι x, hι2, CoalgebraRetraction.idem_apply, sub_self, sub_zero]
          rw [hproj, iterTensorMap_comp, LinearMap.comp_apply, hn, map_zero] }

theorem coprodSimplyColored_idem_coproductIncl {J : Type (max u v)} [DecidableEq J]
    (X : J → SimplyColoredCoalgCat.{u, v} R) (j : J) (y : (X j).carrier) :
    let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun i ↦ (X i).carrier)
    (coprodSimplyColored X).toRetraction.idem
        (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j y) =
      Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j
        ((X j).struct.toRetraction.idem y) := by
  let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun i ↦ (X i).carrier)
  rw [CoalgebraRetraction.idem_apply, CoalgebraRetraction.idem_apply,
    SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι,
    SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι]
  have hδ : (coprodSimplyColored X).δ
      (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j y) =
      Finsupp.mapDomain (fun g : (X j).Color ↦ (⟨j, g⟩ : Σ i : J, (X i).Color))
        ((X j).struct.δ y) := by
    change Coalgebra.coproductDesc _
      (Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j y) = _
    rw [Coalgebra.coproductDesc_coproductIncl_apply, CoalgHom.comp_apply,
      Finsupp.mapDomainCoalgHom_apply]
  rw [hδ]
  induction (X j).struct.δ y using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [Finsupp.mapDomain_add, map_add, map_add, map_add, ha, hb]
  | single g a =>
      rw [Finsupp.mapDomain_single, SimplyColoredCoalgebra.ι_single,
        SimplyColoredCoalgebra.ι_single, map_smul]
      rfl

/-- Coproduct object of a small family in `SimplyColoredCoalgCat R`. -/
noncomputable abbrev coprodObj {J : Type (max u v)} [DecidableEq J]
    (X : J → SimplyColoredCoalgCat.{u, v} R) : SimplyColoredCoalgCat.{u, v} R :=
  let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun j ↦ (X j).carrier)
  of (⨁ j : J, (X j).carrier) (Σ j : J, (X j).Color) (coprodSimplyColored X)

/-- Canonical summand inclusion `X j ⟶ coprodObj X` in `SimplyColoredCoalgCat R`. -/
noncomputable def coprodInl {J : Type (max u v)} [DecidableEq J]
    (X : J → SimplyColoredCoalgCat.{u, v} R) (j : J) : X j ⟶ coprodObj X :=
  let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun i ↦ (X i).carrier)
  { toCoalgHom := Coalgebra.coproductIncl (R := R) (C := fun i ↦ (X i).carrier) j
    retract_comm := CoalgHom.ext fun y ↦ coprodSimplyColored_idem_coproductIncl X j y }

/-- Cofan witnessing the direct sum as a coproduct in `SimplyColoredCoalgCat R`. -/
noncomputable def coprodCofan {J : Type (max u v)} [DecidableEq J]
    (X : J → SimplyColoredCoalgCat.{u, v} R) : Cofan X :=
  Cofan.mk (coprodObj X) (coprodInl X)

/-- Universal property of the coproduct cofan in `SimplyColoredCoalgCat R`. -/
noncomputable def isColimitCoprodCofan {J : Type (max u v)} [DecidableEq J]
    (X : J → SimplyColoredCoalgCat.{u, v} R) : IsColimit (coprodCofan X) :=
  let _ := Coalgebra.instCoalgebraDirectSum (R := R) (ι := J) (C := fun i ↦ (X i).carrier)
  Cofan.IsColimit.mk (coprodCofan X)
    (fun s ↦
      let desc : (⨁ j : J, (X j).carrier) →ₗc[R] s.pt.carrier :=
        Coalgebra.coproductDesc fun j ↦ (s.inj j).toCoalgHom
      { toCoalgHom := desc
        retract_comm := by
          have h1 : s.pt.struct.toRetraction.idem.comp desc =
              Coalgebra.coproductDesc fun j ↦
                s.pt.struct.toRetraction.idem.comp (s.inj j).toCoalgHom :=
            Coalgebra.coproductDesc_unique _ _ fun j ↦ by
              rw [CoalgHom.comp_assoc, Coalgebra.coproductDesc_comp_coproductIncl]
          have h2 : desc.comp (coprodSimplyColored X).toRetraction.idem =
              Coalgebra.coproductDesc fun j ↦
                s.pt.struct.toRetraction.idem.comp (s.inj j).toCoalgHom :=
            Coalgebra.coproductDesc_unique _ _ fun j ↦ CoalgHom.ext fun y ↦ by
              simp only [CoalgHom.comp_apply, coprodSimplyColored_idem_coproductIncl, desc,
                Coalgebra.coproductDesc_coproductIncl_apply]
              exact (DFunLike.congr_fun (s.inj j).retract_comm y).symm
          exact h1.trans h2.symm })
    (fun s j ↦ Hom.ext (Coalgebra.coproductDesc_comp_coproductIncl _ j))
    (fun s m hm ↦ Hom.ext
      (Coalgebra.coproductDesc_unique _ m.toCoalgHom fun j ↦
        congrArg Hom.toCoalgHom (hm j)))

/-- `SimplyColoredCoalgCat R` has all small coproducts over any commutative ring `R`. -/
noncomputable instance instHasCoproducts :
    HasCoproducts.{max u v} (SimplyColoredCoalgCat.{u, v} R) := by
  classical
  exact hasCoproducts_of_colimit_cofans
    (fun {_} X ↦ coprodCofan X)
    (fun {_} X ↦ isColimitCoprodCofan X)

end Coproducts

section Equalizers

variable {K : Type u} [Field K]

/-- Equalizer object of two parallel morphisms in `SimplyColoredCoalgCat K`, constructed from
the coalgebra equalizer subcoalgebra with its inherited simply colored structure. -/
noncomputable abbrev equalizerObj {X Y : SimplyColoredCoalgCat.{u, v} K} (f g : X ⟶ Y) :
    SimplyColoredCoalgCat.{u, v} K :=
  of (Coalgebra.equalizerSubcoalgebra f.toCoalgHom g.toCoalgHom)
    {c : X.Color // (X.struct.color c : X.carrier) ∈
      Coalgebra.equalizerSubcoalgebra f.toCoalgHom g.toCoalgHom}
    (X.struct.subcoalgebra (Coalgebra.equalizerSubcoalgebra f.toCoalgHom g.toCoalgHom))

/-- Canonical inclusion from the equalizer object into `X` in `SimplyColoredCoalgCat K`. -/
noncomputable def equalizerIncl {X Y : SimplyColoredCoalgCat.{u, v} K} (f g : X ⟶ Y) :
    equalizerObj f g ⟶ X :=
  { toCoalgHom := Coalgebra.equalizerIncl f.toCoalgHom g.toCoalgHom
    retract_comm := (retract_comm_iff_map_coideal_of_field (X := equalizerObj f g) (Y := X)
      (Coalgebra.equalizerIncl f.toCoalgHom g.toCoalgHom)).mpr fun x hx ↦ by
        have hco := X.struct.subcoalgebra_coideal
          (Coalgebra.equalizerSubcoalgebra f.toCoalgHom g.toCoalgHom)
        dsimp only [equalizerObj, of] at hx
        rw [hco, Submodule.mem_comap] at hx
        simpa only [Coalgebra.equalizerIncl_def, CoalgHom.toLinearMap_eq_ofClass,
          CoalgHom.coe_linearMapOfClass] using hx }

/-- Equalizer fork of two parallel morphisms in `SimplyColoredCoalgCat K`. -/
noncomputable def equalizerFork {X Y : SimplyColoredCoalgCat.{u, v} K} (f g : X ⟶ Y) :
    Fork f g :=
  Fork.ofι (equalizerIncl f g) (Hom.ext (Coalgebra.equalizer_condition f.toCoalgHom g.toCoalgHom))

/-- Universal property of the equalizer fork in `SimplyColoredCoalgCat K`. -/
noncomputable def isLimitEqualizerFork {X Y : SimplyColoredCoalgCat.{u, v} K} (f g : X ⟶ Y) :
    IsLimit (equalizerFork f g) :=
  Fork.IsLimit.mk (equalizerFork f g)
    (fun s ↦
      let hh : f.toCoalgHom.comp s.ι.toCoalgHom = g.toCoalgHom.comp s.ι.toCoalgHom := by
        simpa only [comp_toCoalgHom] using congrArg Hom.toCoalgHom s.condition
      let liftHom := Coalgebra.equalizerLift f.toCoalgHom g.toCoalgHom s.ι.toCoalgHom hh
      { toCoalgHom := liftHom
        retract_comm := (retract_comm_iff_map_coideal_of_field (X := s.pt)
          (Y := equalizerObj f g) liftHom).mpr fun z hz ↦ by
            have hco := X.struct.subcoalgebra_coideal
              (Coalgebra.equalizerSubcoalgebra f.toCoalgHom g.toCoalgHom)
            dsimp only [equalizerObj, of]
            rw [hco, Submodule.mem_comap, CoalgHom.toLinearMap_eq_ofClass,
              CoalgHom.coe_linearMapOfClass, PaperLib.Subcoalgebra.subtypeCoalgHom_apply]
            have hval : (liftHom z : X.carrier) = s.ι.toCoalgHom z :=
              Coalgebra.coe_equalizerLift_apply f.toCoalgHom g.toCoalgHom s.ι.toCoalgHom hh z
            rw [hval]
            exact s.ι.map_coideal hz })
    (fun s ↦ Hom.ext (Coalgebra.equalizerIncl_comp_equalizerLift _ _ _
      (by simpa only [comp_toCoalgHom] using congrArg Hom.toCoalgHom s.condition)))
    (fun s m hm ↦ Hom.ext (Coalgebra.equalizerLift_unique _ _ _
      (by simpa only [comp_toCoalgHom] using congrArg Hom.toCoalgHom s.condition)
      m.toCoalgHom (congrArg Hom.toCoalgHom hm)))

/-- `SimplyColoredCoalgCat K` has all equalizers over any field `K`. -/
noncomputable instance instHasEqualizers : HasEqualizers (SimplyColoredCoalgCat.{u, v} K) :=
  @hasEqualizers_of_hasLimit_parallelPair (SimplyColoredCoalgCat.{u, v} K) _ fun {_ _} f g ↦
    HasLimit.mk
      { cone := equalizerFork f g
        isLimit := isLimitEqualizerFork f g }

end Equalizers

end SimplyColoredCoalgCat

/-- The category of pointed `K`-coalgebras with a splitting has all small coproducts. -/
noncomputable instance PointedSplitCoalgCat.instHasCoproducts (K : Type u) [Field K] :
    HasCoproducts.{max u v} (PointedSplitCoalgCat.{u, v} K) := fun _ ↦
  Adjunction.hasColimitsOfShape_of_equivalence (pointedSplitEquivSimplyColored K).functor

/-- The category of pointed `K`-coalgebras with a splitting has all equalizers. -/
noncomputable instance PointedSplitCoalgCat.instHasEqualizers (K : Type u) [Field K] :
    HasEqualizers (PointedSplitCoalgCat.{u, v} K) :=
  Adjunction.hasLimitsOfShape_of_equivalence (pointedSplitEquivSimplyColored K).functor

/-- `ReducedColoredCoalgCat R` has all small coproducts over any ring with connected prime
spectrum (in particular over any field `K`). -/
noncomputable instance ReducedColoredCoalgCat.instHasCoproducts (R : Type u) [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] :
    HasCoproducts.{max u v} (ReducedColoredCoalgCat.{u, v} R) := fun _ ↦
  Adjunction.hasColimitsOfShape_of_equivalence (simplyColoredEquivReduced R).inverse

/-- `ReducedColoredCoalgCat K` has all small coproducts over any field `K`. -/
noncomputable instance ReducedColoredCoalgCat.instHasCoproducts_field (K : Type u) [Field K] :
    HasCoproducts.{max u v} (ReducedColoredCoalgCat.{u, v} K) := fun _ ↦
  Adjunction.hasColimitsOfShape_of_equivalence (simplyColoredEquivReducedField K).inverse

/-- `ReducedColoredCoalgCat K` has all equalizers over any field `K`. -/
noncomputable instance ReducedColoredCoalgCat.instHasEqualizers (K : Type u) [Field K] :
    HasEqualizers (ReducedColoredCoalgCat.{u, v} K) :=
  Adjunction.hasLimitsOfShape_of_equivalence (simplyColoredEquivReducedField K).inverse

/-! ### 3. Small products in the category of colored modules -/

namespace ColoredModCat

section Products

variable {R : Type u} [CommRing R]

/-- The product color set `∏ j, (X j).Color` for a family of colored `R`-modules. -/
abbrev ProdColor {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) : Type (max u v) :=
  ∀ j : J, (X j).Color

/-- The `(g', g)`-graded component `∏ j, {}^{g'_j} (X j)^{g_j}` of the graded product. -/
abbrev ProdPiece {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    (p : ProdColor X × ProdColor X) : Type (max u v) :=
  ∀ j : J, (X j).grade (p.1 j) (p.2 j)

/-- The graded product carrier `⨁_{(g', g)} ∏_j {}^{g'_j} (X j)^{g_j}` of a small family of
colored `R`-modules. -/
abbrev GradedProd {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) : Type (max u v) :=
  ⨁ p : ProdColor X × ProdColor X, ProdPiece X p

/-- The `(g', g)`-bigraded submodule of `GradedProd X`, consisting of elements supported on
`(g', g)`. -/
def gradedProdGrade {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    (g' g : ProdColor X) : Submodule R (GradedProd X) where
  carrier := {v : GradedProd X | ∀ q : ProdColor X × ProdColor X, q ≠ (g', g) → v q = 0}
  zero_mem' _ _ := rfl
  add_mem' {u v} hu hv q hq := by
    change u q + v q = 0
    rw [hu q hq, hv q hq, add_zero]
  smul_mem' r {v} hv q hq := by
    change r • v q = 0
    rw [hv q hq, smul_zero]

@[simp] theorem mem_gradedProdGrade {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    (g' g : ProdColor X) (v : GradedProd X) :
    v ∈ gradedProdGrade X g' g ↔ ∀ q : ProdColor X × ProdColor X, q ≠ (g', g) → v q = 0 :=
  Iff.rfl

private lemma of_mem_gradedProdGrade {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    [DecidableEq (ProdColor X × ProdColor X)] (p : ProdColor X × ProdColor X) (w : ProdPiece X p) :
    DirectSum.of (ProdPiece X) p w ∈ gradedProdGrade X p.1 p.2 := fun q hq ↦
  DirectSum.of_eq_of_ne p q w hq

private lemma eq_of_of_mem_gradedProdGrade {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    [DecidableEq (ProdColor X × ProdColor X)] {p : ProdColor X × ProdColor X} {v : GradedProd X}
    (hv : v ∈ gradedProdGrade X p.1 p.2) :
    v = DirectSum.of (ProdPiece X) p (v p) := by
  apply DFinsupp.ext
  intro q
  by_cases h : q = p
  · subst h; rw [DirectSum.of_eq_same]
  · rw [DirectSum.of_eq_of_ne p q (v p) h, hv q h]

theorem iSup_gradedProdGrade {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) :
    (⨆ p : ProdColor X × ProdColor X, gradedProdGrade X p.1 p.2) = ⊤ := by
  classical
  have hall : ∀ v : GradedProd X,
      v ∈ ⨆ p : ProdColor X × ProdColor X, gradedProdGrade X p.1 p.2 := fun v ↦ by
    induction v using DirectSum.induction_on with
    | zero => exact Submodule.zero_mem _
    | of p w => exact Submodule.mem_iSup_of_mem p (of_mem_gradedProdGrade X p w)
    | add x y hx hy => exact add_mem hx hy
  exact eq_top_iff.mpr fun v _ ↦ hall v

theorem iSupIndep_gradedProdGrade {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) :
    iSupIndep (fun p : ProdColor X × ProdColor X ↦ gradedProdGrade X p.1 p.2) := by
  rw [iSupIndep_def]
  intro p
  rw [Submodule.disjoint_def]
  intro v hvp hvne
  have hv0 : v p = 0 := by
    refine Submodule.iSup_induction (motive := fun x ↦ x p = 0)
      (fun q ↦ ⨆ (_ : q ≠ p), gradedProdGrade X q.1 q.2) hvne ?_ rfl
      (fun x y hx hy ↦ by change x p + y p = 0; rw [hx, hy, add_zero])
    intro q x hx
    refine Submodule.iSup_induction (motive := fun z ↦ z p = 0)
      (fun (_ : q ≠ p) ↦ gradedProdGrade X q.1 q.2) hx ?_ rfl
      (fun a b ha hb ↦ by change a p + b p = 0; rw [ha, hb, add_zero])
    intro hqp z hz
    exact hz p hqp.symm
  apply DFinsupp.ext
  intro q
  by_cases h : q = p
  · subst h; exact hv0
  · exact hvp q h

/-- The graded product object in `ColoredModCat R`. -/
abbrev gradedProdObj {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) :
    ColoredModCat.{u, v} R :=
  ofBigraded (GradedProd X) (ProdColor X) (gradedProdGrade X)
    (iSup_gradedProdGrade X) (iSupIndep_gradedProdGrade X)

/-- The `j`-th projection linear map `GradedProd X →ₗ[R] (X j).carrier`. -/
noncomputable def gradedProdProjLin {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) (j : J) :
    GradedProd X →ₗ[R] (X j).carrier :=
  let _ : DecidableEq (ProdColor X × ProdColor X) := Classical.decEq _
  DirectSum.toModule R (ProdColor X × ProdColor X) (X j).carrier fun p ↦
    ((X j).grade (p.1 j) (p.2 j)).subtype ∘ₗ LinearMap.proj j

@[simp] theorem gradedProdProjLin_of {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    [d : DecidableEq (ProdColor X × ProdColor X)] (j : J) (p : ProdColor X × ProdColor X)
    (w : ProdPiece X p) :
    gradedProdProjLin X j (DirectSum.of (ProdPiece X) p w) = (w j : (X j).carrier) := by
  have hd : d = Classical.decEq (ProdColor X × ProdColor X) := Subsingleton.elim _ _
  subst hd
  let _ : DecidableEq (ProdColor X × ProdColor X) := Classical.decEq _
  rw [gradedProdProjLin, ← DirectSum.lof_eq_of R]
  exact DirectSum.toModule_lof R (i := p) (x := w)

/-- The `j`-th projection morphism `gradedProdObj X ⟶ X j` in `ColoredModCat R`. -/
noncomputable def gradedProdProj {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) (j : J) :
    gradedProdObj X ⟶ X j where
  toLinearMap := gradedProdProjLin X j
  colorMap g := g j
  map_grade g' g v hv := by
    classical
    rw [eq_of_of_mem_gradedProdGrade X (p := (g', g)) hv, gradedProdProjLin_of]
    exact (v (g', g) j).2

/-- The product fan for a small family in `ColoredModCat R`. -/
noncomputable def gradedProdFan {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) : Fan X :=
  Fan.mk (gradedProdObj X) (gradedProdProj X)

private noncomputable def gradedProdLiftLin {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    {D : ColoredModCat.{u, v} R} (f : ∀ j : J, D ⟶ X j) : D.carrier →ₗ[R] GradedProd X :=
  let _ : DecidableEq (ProdColor X × ProdColor X) := Classical.decEq _
  let _ : DecidableEq D.Color := Classical.decEq _
  let ξ : D.Color → ProdColor X := fun d j ↦ (f j).colorMap d
  let eD : (⨁ p : D.Color × D.Color, D.grade p.1 p.2) ≃ₗ[R] D.carrier :=
    LinearEquiv.ofBijective (DirectSum.coeLinearMap fun p : D.Color × D.Color ↦ D.grade p.1 p.2)
      D.isInternal_grade
  let φ : ∀ p : D.Color × D.Color, D.grade p.1 p.2 →ₗ[R] GradedProd X := fun p ↦
    DirectSum.lof R (ProdColor X × ProdColor X) (ProdPiece X) (ξ p.1, ξ p.2) ∘ₗ
      LinearMap.pi fun j ↦
        ((f j).toLinearMap ∘ₗ (D.grade p.1 p.2).subtype).codRestrict
          ((X j).grade (ξ p.1 j) (ξ p.2 j)) fun x ↦ (f j).map_grade p.1 p.2 x.1 x.2
  DirectSum.toModule R (D.Color × D.Color) (GradedProd X) φ ∘ₗ eD.symm.toLinearMap

private lemma gradedProdLiftLin_apply_of_mem {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    [d : DecidableEq (ProdColor X × ProdColor X)] {D : ColoredModCat.{u, v} R}
    (f : ∀ j : J, D ⟶ X j) {a b : D.Color} {x : D.carrier} (hx : x ∈ D.grade a b) :
    gradedProdLiftLin X f x =
      DirectSum.of (ProdPiece X) (fun j ↦ (f j).colorMap a, fun j ↦ (f j).colorMap b)
        (fun j ↦ ⟨(f j).toLinearMap x, (f j).map_grade a b x hx⟩) := by
  have hd : d = Classical.decEq (ProdColor X × ProdColor X) := Subsingleton.elim _ _
  subst hd
  let _ : DecidableEq D.Color := Classical.decEq _
  let eD : (⨁ p : D.Color × D.Color, D.grade p.1 p.2) ≃ₗ[R] D.carrier :=
    LinearEquiv.ofBijective (DirectSum.coeLinearMap fun p : D.Color × D.Color ↦ D.grade p.1 p.2)
      D.isInternal_grade
  have hsymm : eD.symm x = DirectSum.lof R (D.Color × D.Color)
      (fun p : D.Color × D.Color ↦ D.grade p.1 p.2) (a, b) ⟨x, hx⟩ := by
    apply eD.injective
    rw [eD.apply_symm_apply, DirectSum.lof_eq_of]
    change x = DirectSum.coeLinearMap (fun p : D.Color × D.Color ↦ D.grade p.1 p.2)
      (DirectSum.of _ (a, b) ⟨x, hx⟩)
    simp
  change DirectSum.toModule R (D.Color × D.Color) (GradedProd X) _ (eD.symm x) = _
  rw [hsymm, DirectSum.toModule_lof]
  simp only [LinearMap.comp_apply, DirectSum.lof_eq_of]
  rfl

/-- Universal lift into `gradedProdObj X` from a compatible family of morphisms in
`ColoredModCat R`. -/
noncomputable def gradedProdLift {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    {D : ColoredModCat.{u, v} R} (f : ∀ j : J, D ⟶ X j) : D ⟶ gradedProdObj X where
  toLinearMap := gradedProdLiftLin X f
  colorMap d j := (f j).colorMap d
  map_grade a b x hx := by
    classical
    rw [gradedProdLiftLin_apply_of_mem X f hx]
    exact of_mem_gradedProdGrade X (fun j ↦ (f j).colorMap a, fun j ↦ (f j).colorMap b) _

private lemma grade_induction {D : ColoredModCat.{u, v} R} {motive : D.carrier → Prop}
    (hmem : ∀ a b : D.Color, ∀ x ∈ D.grade a b, motive x) (hzero : motive 0)
    (hadd : ∀ x y, motive x → motive y → motive (x + y)) (x : D.carrier) : motive x := by
  have hx : x ∈ ⨆ p : D.Color × D.Color, D.grade p.1 p.2 := by rw [D.iSup_grade]; trivial
  exact Submodule.iSup_induction (motive := motive) (fun p : D.Color × D.Color ↦ D.grade p.1 p.2)
    hx (fun p y hy ↦ hmem p.1 p.2 y hy) hzero hadd

/-- Universal property of the graded product fan in `ColoredModCat R`. -/
noncomputable def isLimitGradedProdFan {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R) :
    IsLimit (gradedProdFan X) :=
  Fan.IsLimit.mk (gradedProdFan X)
    (fun s ↦ gradedProdLift X s.proj)
    (fun s j ↦ by
      classical
      apply Hom.ext
      · apply LinearMap.ext; intro x
        refine grade_induction (D := s.pt)
          (motive := fun y ↦ (gradedProdLift X s.proj ≫ gradedProdProj X j).toLinearMap y =
            (s.proj j).toLinearMap y)
          (fun a b y hy ↦ ?_) (by simp)
          (fun y₁ y₂ h₁ h₂ ↦ by simp only [map_add, h₁, h₂]) x
        change gradedProdProjLin X j (gradedProdLiftLin X s.proj y) = (s.proj j).toLinearMap y
        rw [gradedProdLiftLin_apply_of_mem X s.proj hy, gradedProdProjLin_of]
      · rfl)
    (fun s m hm ↦ by
      classical
      have hcol : m.colorMap = (gradedProdLift X s.proj).colorMap := by
        funext d; funext j
        exact congrFun (congrArg Hom.colorMap (hm j)) d
      apply Hom.ext _ hcol
      apply LinearMap.ext; intro x
      refine grade_induction (D := s.pt)
        (motive := fun y ↦ m.toLinearMap y = (gradedProdLift X s.proj).toLinearMap y)
        (fun a b y hy ↦ ?_) (by simp; rfl)
        (fun y₁ y₂ h₁ h₂ ↦ by rw [map_add, map_add, h₁, h₂]; rfl) x
      let p : ProdColor X × ProdColor X :=
        (fun j ↦ (s.proj j).colorMap a, fun j ↦ (s.proj j).colorMap b)
      let v : GradedProd X := m.toLinearMap y
      have hmem : v ∈ gradedProdGrade X p.1 p.2 := by
        have h1 := m.map_grade a b y hy
        rw [hcol] at h1
        exact h1
      change v = gradedProdLiftLin X s.proj y
      rw [eq_of_of_mem_gradedProdGrade X (p := p) hmem, gradedProdLiftLin_apply_of_mem X s.proj hy]
      congr 1; funext j; apply Subtype.ext
      have hmj : gradedProdProjLin X j v = (s.proj j).toLinearMap y :=
        LinearMap.congr_fun (congrArg Hom.toLinearMap (hm j)) y
      have hproj : gradedProdProjLin X j v = ((v p j) : (X j).carrier) := by
        conv_lhs => rw [eq_of_of_mem_gradedProdGrade X (p := p) hmem]
        rw [gradedProdProjLin_of]
      exact hproj.symm.trans hmj)

@[simp] theorem gradedProdLift_comp_gradedProdProj {J : Type (max u v)}
    (X : J → ColoredModCat.{u, v} R) {D : ColoredModCat.{u, v} R}
    (f : ∀ j : J, D ⟶ X j) (j : J) :
    gradedProdLift X f ≫ gradedProdProj X j = f j :=
  (isLimitGradedProdFan X).fac (Fan.mk D f) ⟨j⟩

theorem gradedProdLift_unique {J : Type (max u v)} (X : J → ColoredModCat.{u, v} R)
    {D : ColoredModCat.{u, v} R} (f : ∀ j : J, D ⟶ X j) (m : D ⟶ gradedProdObj X)
    (hm : ∀ j : J, m ≫ gradedProdProj X j = f j) :
    m = gradedProdLift X f :=
  (isLimitGradedProdFan X).uniq (Fan.mk D f) m fun ⟨j⟩ ↦ hm j

/-- `ColoredModCat R` has all small products over any commutative ring `R` (and in particular
over any field `K`). -/
noncomputable instance instHasProducts :
    HasProducts.{max u v} (ColoredModCat.{u, v} R) :=
  hasProducts_of_limit_fans
    (fun {_} X ↦ gradedProdFan X)
    (fun {_} X ↦ isLimitGradedProdFan X)

end Products

end ColoredModCat

/-! ### 4. Coequalizers in `ReducedColoredCoalgCat` and small colimits -/

namespace ReducedColoredCoalgCat

section Coequalizers

variable {R : Type u} [CommRing R]

private lemma assoc_comp_map_map_coeq {M₁ M₂ M₃ N₁ N₂ N₃ : Type*}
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

private lemma rTensor_comp_map_coeq {M₁ M₂ N₁ N₂ P₁ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₁] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂] [Module R P₁]
    (f : N₁ →ₗ[R] P₁) (g₁ : M₁ →ₗ[R] N₁) (g₂ : M₂ →ₗ[R] N₂) :
    f.rTensor N₂ ∘ₗ TensorProduct.map g₁ g₂ = TensorProduct.map (f ∘ₗ g₁) g₂ :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma lTensor_comp_map_coeq {M₁ M₂ N₁ N₂ P₂ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₂] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂] [Module R P₂]
    (f : N₂ →ₗ[R] P₂) (g₁ : M₁ →ₗ[R] N₁) (g₂ : M₂ →ₗ[R] N₂) :
    f.lTensor N₁ ∘ₗ TensorProduct.map g₁ g₂ = TensorProduct.map g₁ (f ∘ₗ g₂) :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma map_comp_rTensor_coeq {M₁ M₂ N₁ N₂ P₁ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₁] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂] [Module R P₁]
    (g₁ : N₁ →ₗ[R] P₁) (g₂ : M₂ →ₗ[R] N₂) (f : M₁ →ₗ[R] N₁) :
    TensorProduct.map g₁ g₂ ∘ₗ f.rTensor M₂ = TensorProduct.map (g₁ ∘ₗ f) g₂ :=
  TensorProduct.ext' fun _ _ ↦ rfl

private lemma map_comp_lTensor_coeq {M₁ M₂ N₁ N₂ P₂ : Type*}
    [AddCommMonoid M₁] [AddCommMonoid M₂] [AddCommMonoid N₁] [AddCommMonoid N₂]
    [AddCommMonoid P₂] [Module R M₁] [Module R M₂] [Module R N₁] [Module R N₂] [Module R P₂]
    (g₁ : M₁ →ₗ[R] N₁) (g₂ : N₂ →ₗ[R] P₂) (f : M₂ →ₗ[R] N₂) :
    TensorProduct.map g₁ g₂ ∘ₗ f.lTensor M₁ = TensorProduct.map g₁ (g₂ ∘ₗ f) :=
  TensorProduct.ext' fun _ _ ↦ rfl

/-- Generating relation on `Y.Color` for the coequalizer color quotient. -/
def CoeqRel {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) (s₁ s₂ : Y.Color) : Prop :=
  ∃ x : X.Color, f.colorMap x = s₁ ∧ g.colorMap x = s₂

/-- The quotient color set `Y.Color / ∼` for the coequalizer of `f, g : X ⟶ Y`. -/
def CoeqColor {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) : Type (max u v) :=
  Quot (CoeqRel f g)

/-- Quotient projection `Y.Color → CoeqColor f g`. -/
def coeqColorMk {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    Y.Color → CoeqColor f g :=
  Quot.mk (CoeqRel f g)

theorem coeqColorMk_comp_eq {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y)
    (x : X.Color) : coeqColorMk f g (f.colorMap x) = coeqColorMk f g (g.colorMap x) :=
  Quot.sound ⟨x, rfl, rfl⟩

/-- Re-grading of `Y.carrier` by `CoeqColor f g`:
`^{[a]} Y^{[b]} = ⨆_{p(s) = a, p(t) = b} {}^s Y^t`. -/
def coeqRegrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y)
    (a b : CoeqColor f g) : Submodule R Y.carrier :=
  ⨆ (s : Y.Color) (_ : coeqColorMk f g s = a) (t : Y.Color) (_ : coeqColorMk f g t = b),
    Y.struct.grade s t

theorem grade_le_coeqRegrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y)
    (s t : Y.Color) :
    Y.struct.grade s t ≤ coeqRegrade f g (coeqColorMk f g s) (coeqColorMk f g t) :=
  le_iSup_of_le s (le_iSup_of_le rfl (le_iSup_of_le t (le_iSup_of_le rfl le_rfl)))

theorem iSup_coeqRegrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    (⨆ q : CoeqColor f g × CoeqColor f g, coeqRegrade f g q.1 q.2) = ⊤ := by
  rw [eq_top_iff, ← Y.struct.iSup_grade]
  refine iSup_le fun ⟨s, t⟩ ↦ ?_
  exact (grade_le_coeqRegrade f g s t).trans
    (le_iSup (fun q : CoeqColor f g × CoeqColor f g ↦ coeqRegrade f g q.1 q.2)
      (coeqColorMk f g s, coeqColorMk f g t))

theorem iSupIndep_coeqRegrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    iSupIndep (fun q : CoeqColor f g × CoeqColor f g ↦ coeqRegrade f g q.1 q.2) := by
  let φ : Y.Color × Y.Color → CoeqColor f g × CoeqColor f g :=
    fun st ↦ (coeqColorMk f g st.1, coeqColorMk f g st.2)
  have hEq : ∀ q : CoeqColor f g × CoeqColor f g,
      coeqRegrade f g q.1 q.2 = ⨆ st ∈ φ ⁻¹' {q}, Y.struct.grade st.1 st.2 := fun ⟨a, b⟩ ↦ by
    refine le_antisymm ?_ ?_
    · refine iSup_le fun s ↦ iSup_le fun hs ↦ iSup_le fun t ↦ iSup_le fun ht ↦ ?_
      refine le_iSup_of_le (s, t) (le_iSup_of_le ?_ le_rfl)
      exact Prod.ext hs ht
    · refine iSup_le fun ⟨s, t⟩ ↦ iSup_le fun hst ↦ ?_
      have hs : coeqColorMk f g s = a := congrArg Prod.fst hst
      have ht : coeqColorMk f g t = b := congrArg Prod.snd hst
      exact le_iSup_of_le s (le_iSup_of_le hs (le_iSup_of_le t (le_iSup_of_le ht le_rfl)))
  rw [iSupIndep_def]
  intro q
  rw [hEq q]
  have hle : (⨆ (q' : CoeqColor f g × CoeqColor f g) (_ : q' ≠ q), coeqRegrade f g q'.1 q'.2) ≤
      ⨆ st ∈ (φ ⁻¹' {q})ᶜ, Y.struct.grade st.1 st.2 := by
    refine iSup_le fun q' ↦ iSup_le fun hq' ↦ ?_
    rw [hEq q']
    refine iSup_le fun st ↦ iSup_le fun hst ↦ ?_
    refine le_iSup_of_le st (le_iSup_of_le ?_ le_rfl)
    intro hmem
    have h1 : φ st = q' := hst
    have h2 : φ st = q := hmem
    exact hq' (h1.symm.trans h2)
  exact (Y.struct.iSupIndep_grade.disjoint_biSup_biSup disjoint_compl_right).mono_right hle

/-- The reduced coideal `im (f - g)` of the coequalizer of `f, g : X ⟶ Y`. -/
def coeqCoideal {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    Submodule R Y.carrier :=
  LinearMap.range (f.toLinearMap - g.toLinearMap)

theorem coeqCoideal_def {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    coeqCoideal f g = LinearMap.range (f.toLinearMap - g.toLinearMap) := (rfl)

theorem mem_coeqCoideal {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) {y : Y.carrier} :
    y ∈ coeqCoideal f g ↔ ∃ x : X.carrier, f.toLinearMap x - g.toLinearMap x = y :=
  Iff.rfl

/-- `im (f - g)` is homogeneous with respect to `coeqRegrade`:
`im (f - g) = ⨆_{a, b} (^{[a]} Y^{[b]} ∩ im (f - g))`. -/
theorem coeqCoideal_eq_iSup_inf {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    coeqCoideal f g =
      ⨆ q : CoeqColor f g × CoeqColor f g, coeqRegrade f g q.1 q.2 ⊓ coeqCoideal f g := by
  refine le_antisymm ?_ (iSup_le fun _ ↦ inf_le_right)
  rintro y ⟨x, rfl⟩
  refine X.struct.grade_induction
    (motive := fun z ↦ (f.toLinearMap - g.toLinearMap) z ∈
      ⨆ q : CoeqColor f g × CoeqColor f g, coeqRegrade f g q.1 q.2 ⊓ coeqCoideal f g)
    (fun m n z hz ↦ ?_) (by simp)
    (fun z₁ z₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂) x
  have hfz : f.toLinearMap z ∈
      coeqRegrade f g (coeqColorMk f g (f.colorMap m)) (coeqColorMk f g (f.colorMap n)) :=
    grade_le_coeqRegrade f g (f.colorMap m) (f.colorMap n) (f.map_grade m n z hz)
  have hgz : g.toLinearMap z ∈
      coeqRegrade f g (coeqColorMk f g (f.colorMap m)) (coeqColorMk f g (f.colorMap n)) := by
    rw [coeqColorMk_comp_eq f g m, coeqColorMk_comp_eq f g n]
    exact grade_le_coeqRegrade f g (g.colorMap m) (g.colorMap n) (g.map_grade m n z hz)
  refine Submodule.mem_iSup_of_mem (coeqColorMk f g (f.colorMap m), coeqColorMk f g (f.colorMap n))
    ⟨sub_mem hfz hgz, ⟨z, rfl⟩⟩

/-- Bigrading on the quotient module `Y.carrier ⧸ coeqCoideal f g`. -/
def coeqGrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y)
    (a b : CoeqColor f g) : Submodule R (Y.carrier ⧸ coeqCoideal f g) :=
  (coeqRegrade f g a b).map (coeqCoideal f g).mkQ

theorem iSup_coeqGrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    (⨆ q : CoeqColor f g × CoeqColor f g, coeqGrade f g q.1 q.2) = ⊤ := by
  simp only [coeqGrade, ← Submodule.map_iSup, iSup_coeqRegrade f g, Submodule.map_top]
  exact LinearMap.range_eq_top.mpr (Submodule.mkQ_surjective (coeqCoideal f g))

theorem iSupIndep_coeqGrade {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    iSupIndep (fun q : CoeqColor f g × CoeqColor f g ↦ coeqGrade f g q.1 q.2) := by
  let J := coeqCoideal f g
  let M : CoeqColor f g × CoeqColor f g → Submodule R Y.carrier :=
    fun q ↦ coeqRegrade f g q.1 q.2
  rw [iSupIndep_def]
  intro q
  rw [Submodule.disjoint_def]
  intro y hyq hyne
  obtain ⟨x, hxM, rfl⟩ := Submodule.mem_map.mp hyq
  have hyne' : J.mkQ x ∈ (⨆ (q' : CoeqColor f g × CoeqColor f g) (_ : q' ≠ q), M q').map J.mkQ := by
    simpa only [coeqGrade, Submodule.map_iSup] using hyne
  obtain ⟨z, hzM, hzx⟩ := Submodule.mem_map.mp hyne'
  have hxzJ : x - z ∈ J := by
    rw [← Submodule.ker_mkQ J, LinearMap.mem_ker, map_sub, hzx, sub_self]
  have hJsplit : J = (M q ⊓ J) ⊔ ⨆ (k : CoeqColor f g × CoeqColor f g) (_ : k ≠ q), M k ⊓ J := by
    have hbase : J = ⨆ k : CoeqColor f g × CoeqColor f g, M k ⊓ J := coeqCoideal_eq_iSup_inf f g
    conv_lhs => rw [hbase]
    refine le_antisymm ?_ (sup_le (le_iSup (fun k ↦ M k ⊓ J) q)
      (iSup_le fun k ↦ iSup_le fun _ ↦ le_iSup (fun k ↦ M k ⊓ J) k))
    refine iSup_le fun k ↦ ?_
    by_cases hkq : k = q
    · subst hkq; exact le_sup_left
    · exact (le_iSup₂_of_le k hkq (le_rfl : M k ⊓ J ≤ M k ⊓ J)).trans le_sup_right
  rw [hJsplit, Submodule.mem_sup] at hxzJ
  obtain ⟨u, ⟨huM, huJ⟩, v, hv, huv⟩ := hxzJ
  have hsub : (⨆ (k : CoeqColor f g × CoeqColor f g) (_ : k ≠ q), M k ⊓ J) ≤
      ⨆ (k : CoeqColor f g × CoeqColor f g) (_ : k ≠ q), M k :=
    iSup_le fun k ↦ iSup_le fun hk ↦
      inf_le_left.trans (le_iSup_of_le k (le_iSup_of_le hk le_rfl))
  have hvM : v ∈ ⨆ (k : CoeqColor f g × CoeqColor f g) (_ : k ≠ q), M k := hsub hv
  have heq : x - u = z + v := by
    have h1 : x - z - u = v := by rw [← huv, add_sub_cancel_left]
    rw [← h1]; abel
  have hxu : x - u ∈ M q := sub_mem hxM huM
  have hzv : z + v ∈ ⨆ (k : CoeqColor f g × CoeqColor f g) (_ : k ≠ q), M k := add_mem hzM hvM
  have hdisj := (iSupIndep_def.mp (iSupIndep_coeqRegrade f g) q)
  have hzero : x - u = 0 := Submodule.disjoint_def.mp hdisj (x - u) hxu (heq ▸ hzv)
  have hxJ : x ∈ J := by
    have : x = u := sub_eq_zero.mp hzero
    rw [this]; exact huJ
  exact (Submodule.Quotient.mk_eq_zero J).mpr hxJ

private lemma mkQ_comp_eq {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    (coeqCoideal f g).mkQ ∘ₗ f.toLinearMap = (coeqCoideal f g).mkQ ∘ₗ g.toLinearMap := by
  apply LinearMap.ext; intro x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, ← sub_eq_zero, ← map_sub]
  exact (Submodule.Quotient.mk_eq_zero _).mpr ⟨x, rfl⟩

/-- The descended reduced comultiplication on `Y.carrier ⧸ coeqCoideal f g`. -/
noncomputable def coeqRcomul {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    (Y.carrier ⧸ coeqCoideal f g) →ₗ[R]
      (Y.carrier ⧸ coeqCoideal f g) ⊗[R] (Y.carrier ⧸ coeqCoideal f g) :=
  (coeqCoideal f g).liftQ
    (TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ ∘ₗ Y.struct.rcomul) <| by
      rintro y ⟨x, rfl⟩
      rw [LinearMap.mem_ker, LinearMap.comp_apply, LinearMap.sub_apply, map_sub, map_sub]
      have hf := LinearMap.congr_fun f.map_rcomul x
      have hg := LinearMap.congr_fun g.map_rcomul x
      simp only [LinearMap.comp_apply] at hf hg
      have h1 : TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ
          (Y.struct.rcomul (f.toLinearMap x)) =
          TensorProduct.map ((coeqCoideal f g).mkQ ∘ₗ f.toLinearMap)
            ((coeqCoideal f g).mkQ ∘ₗ f.toLinearMap) (X.struct.rcomul x) := by
        rw [← hf, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
      have h2 : TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ
          (Y.struct.rcomul (g.toLinearMap x)) =
          TensorProduct.map ((coeqCoideal f g).mkQ ∘ₗ g.toLinearMap)
            ((coeqCoideal f g).mkQ ∘ₗ g.toLinearMap) (X.struct.rcomul x) := by
        rw [← hg, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
      rw [h1, h2, mkQ_comp_eq f g, sub_self]

theorem coeqRcomul_comp_mkQ {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    coeqRcomul f g ∘ₗ (coeqCoideal f g).mkQ =
      TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ ∘ₗ Y.struct.rcomul :=
  Submodule.liftQ_mkQ (coeqCoideal f g)
    (TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ ∘ₗ Y.struct.rcomul) _

private lemma iterMap_coeqRcomul_comp_mkQ {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    ∀ n : ℕ,
      iterMap (coeqRcomul f g) n ∘ₗ (coeqCoideal f g).mkQ =
        iterTensorMap (coeqCoideal f g).mkQ n ∘ₗ iterMap Y.struct.rcomul n
  | 0 => by simp
  | n + 1 => by
      rw [iterMap_succ, iterMap_succ, iterTensorMap_succ, LinearMap.comp_assoc,
        coeqRcomul_comp_mkQ f g, ← LinearMap.comp_assoc, lTensor_comp_map_coeq,
        iterMap_coeqRcomul_comp_mkQ f g n, ← map_comp_lTensor_coeq, LinearMap.comp_assoc]

/-- The reduced colored coalgebra structure on `Y.carrier ⧸ coeqCoideal f g`. -/
noncomputable def coeqStruct {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    ReducedColoredCoalgebra R (Y.carrier ⧸ coeqCoideal f g) (CoeqColor f g) where
  grade := coeqGrade f g
  iSup_grade := iSup_coeqGrade f g
  iSupIndep_grade := iSupIndep_coeqGrade f g
  rcomul := coeqRcomul f g
  coassoc := by
    let π := (coeqCoideal f g).mkQ
    apply LinearMap.ext; intro q
    obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective (coeqCoideal f g) q
    change ((TensorProduct.assoc R _ _ _).toLinearMap ∘ₗ
        (coeqRcomul f g).rTensor _ ∘ₗ coeqRcomul f g ∘ₗ π) y =
      ((coeqRcomul f g).lTensor _ ∘ₗ coeqRcomul f g ∘ₗ π) y
    have hL : (TensorProduct.assoc R _ _ _).toLinearMap ∘ₗ
        (coeqRcomul f g).rTensor _ ∘ₗ coeqRcomul f g ∘ₗ π =
        TensorProduct.map π (TensorProduct.map π π) ∘ₗ
          (TensorProduct.assoc R _ _ _).toLinearMap ∘ₗ
          Y.struct.rcomul.rTensor Y.carrier ∘ₗ Y.struct.rcomul := by
      have h1 : (coeqRcomul f g).rTensor (Y.carrier ⧸ coeqCoideal f g) ∘ₗ
          coeqRcomul f g ∘ₗ π =
          TensorProduct.map (TensorProduct.map π π) π ∘ₗ
            Y.struct.rcomul.rTensor Y.carrier ∘ₗ Y.struct.rcomul := by
        rw [coeqRcomul_comp_mkQ f g, ← LinearMap.comp_assoc, rTensor_comp_map_coeq,
          coeqRcomul_comp_mkQ f g, ← map_comp_rTensor_coeq, LinearMap.comp_assoc]
      rw [h1, ← LinearMap.comp_assoc, assoc_comp_map_map_coeq, LinearMap.comp_assoc]
    have hR : (coeqRcomul f g).lTensor _ ∘ₗ coeqRcomul f g ∘ₗ π =
        TensorProduct.map π (TensorProduct.map π π) ∘ₗ
          Y.struct.rcomul.lTensor Y.carrier ∘ₗ Y.struct.rcomul := by
      rw [coeqRcomul_comp_mkQ f g, ← LinearMap.comp_assoc, lTensor_comp_map_coeq,
        coeqRcomul_comp_mkQ f g, ← map_comp_lTensor_coeq, LinearMap.comp_assoc]
    rw [hL, hR, Y.struct.coassoc]
  conilpotent := fun q ↦ by
    obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective (coeqCoideal f g) q
    obtain ⟨n, hn⟩ := Y.struct.conilpotent y
    refine ⟨n, ?_⟩
    have h := LinearMap.congr_fun (iterMap_coeqRcomul_comp_mkQ f g n) y
    simp only [LinearMap.comp_apply] at h
    rw [h, hn, map_zero]
  rcomul_grade := fun a b q hq ↦ by
    obtain ⟨y, hy, rfl⟩ := Submodule.mem_map.mp hq
    change coeqRcomul f g ((coeqCoideal f g).mkQ y) ∈ _
    have hstep : coeqRcomul f g ((coeqCoideal f g).mkQ y) =
        TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ (Y.struct.rcomul y) :=
      LinearMap.congr_fun (coeqRcomul_comp_mkQ f g) y
    rw [hstep]
    let target : Submodule R ((Y.carrier ⧸ coeqCoideal f g) ⊗[R] (Y.carrier ⧸ coeqCoideal f g)) :=
      ⨆ c : CoeqColor f g,
        LinearMap.range (TensorProduct.map (coeqGrade f g a c).subtype (coeqGrade f g c b).subtype)
    refine Submodule.iSup_induction
      (motive := fun z ↦
        TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ (Y.struct.rcomul z) ∈ target)
      (fun s : Y.Color ↦ ⨆ (_ : coeqColorMk f g s = a) (t : Y.Color) (_ : coeqColorMk f g t = b),
        Y.struct.grade s t) hy ?_ (by simp)
      (fun z₁ z₂ h₁ h₂ ↦ by rw [map_add, map_add]; exact add_mem h₁ h₂)
    intro s z₁ hz₁
    refine Submodule.iSup_induction
      (motive := fun z ↦
        TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ (Y.struct.rcomul z) ∈ target)
      (fun (_ : coeqColorMk f g s = a) ↦
        ⨆ (t : Y.Color) (_ : coeqColorMk f g t = b), Y.struct.grade s t) hz₁ ?_ (by simp)
      (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add, map_add]; exact add_mem h₁ h₂)
    intro hs z₂ hz₂
    refine Submodule.iSup_induction
      (motive := fun z ↦
        TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ (Y.struct.rcomul z) ∈ target)
      (fun t : Y.Color ↦ ⨆ (_ : coeqColorMk f g t = b), Y.struct.grade s t) hz₂ ?_ (by simp)
      (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add, map_add]; exact add_mem h₁ h₂)
    intro t z₃ hz₃
    refine Submodule.iSup_induction
      (motive := fun z ↦
        TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ (Y.struct.rcomul z) ∈ target)
      (fun (_ : coeqColorMk f g t = b) ↦ Y.struct.grade s t) hz₃ ?_ (by simp)
      (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add, map_add]; exact add_mem h₁ h₂)
    intro ht z hz
    have hrz := Y.struct.rcomul_grade s t z hz
    refine Submodule.iSup_induction
      (motive := fun w ↦
        TensorProduct.map (coeqCoideal f g).mkQ (coeqCoideal f g).mkQ w ∈ target)
      (fun u : Y.Color ↦
        LinearMap.range (TensorProduct.map (Y.struct.grade s u).subtype
          (Y.struct.grade u t).subtype)) hrz ?_ (by simp)
      (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂)
    intro u w hw
    obtain ⟨w₀, rfl⟩ := hw
    refine Submodule.mem_iSup_of_mem (coeqColorMk f g u) ?_
    let l₁ : Y.struct.grade s u →ₗ[R] coeqGrade f g a (coeqColorMk f g u) :=
      ((coeqCoideal f g).mkQ ∘ₗ (Y.struct.grade s u).subtype).codRestrict _ fun v ↦
        Submodule.mem_map.mpr ⟨v.1, by rw [← hs]; exact grade_le_coeqRegrade f g s u v.2, rfl⟩
    let l₂ : Y.struct.grade u t →ₗ[R] coeqGrade f g (coeqColorMk f g u) b :=
      ((coeqCoideal f g).mkQ ∘ₗ (Y.struct.grade u t).subtype).codRestrict _ fun v ↦
        Submodule.mem_map.mpr ⟨v.1, by rw [← ht]; exact grade_le_coeqRegrade f g u t v.2, rfl⟩
    refine ⟨TensorProduct.map l₁ l₂ w₀, ?_⟩
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, ← LinearMap.comp_apply,
      ← TensorProduct.map_comp]
    rfl

/-- The coequalizer object of `f, g : X ⟶ Y` in `ReducedColoredCoalgCat R`. -/
noncomputable abbrev coeqObj {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    ReducedColoredCoalgCat.{u, v} R :=
  of (Y.carrier ⧸ coeqCoideal f g) (CoeqColor f g) (coeqStruct f g)

/-- The canonical coequalizer projection `Y ⟶ coeqObj f g` in `ReducedColoredCoalgCat R`. -/
noncomputable def coeqPi {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    Y ⟶ coeqObj f g where
  toLinearMap := (coeqCoideal f g).mkQ
  colorMap := coeqColorMk f g
  map_grade s t y hy :=
    Submodule.mem_map.mpr ⟨y, grade_le_coeqRegrade f g s t hy, rfl⟩
  map_rcomul := (coeqRcomul_comp_mkQ f g).symm

/-- Coequalizer cofork of `f, g : X ⟶ Y` in `ReducedColoredCoalgCat R`. -/
noncomputable def coeqCofork {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    Cofork f g :=
  Cofork.ofπ (coeqPi f g) <|
    Hom.ext (mkQ_comp_eq f g) (funext fun x ↦ coeqColorMk_comp_eq f g x)

private noncomputable def coeqDesc {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y)
    (s : Cofork f g) : coeqObj f g ⟶ s.pt :=
  have hlin : s.π.toLinearMap ∘ₗ f.toLinearMap = s.π.toLinearMap ∘ₗ g.toLinearMap :=
    congrArg Hom.toLinearMap s.condition
  have hcol : s.π.colorMap ∘ f.colorMap = s.π.colorMap ∘ g.colorMap :=
    congrArg Hom.colorMap s.condition
  let c' : CoeqColor f g → s.pt.Color :=
    Quot.lift s.π.colorMap fun s₁ s₂ ⟨x, h₁, h₂⟩ ↦ by
      subst h₁; subst h₂; exact congrFun hcol x
  let hker : coeqCoideal f g ≤ LinearMap.ker s.π.toLinearMap := by
    rintro y ⟨x, rfl⟩
    rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub]
    have hx := LinearMap.congr_fun hlin x
    simp only [LinearMap.comp_apply] at hx
    rw [hx, sub_self]
  let h' : (Y.carrier ⧸ coeqCoideal f g) →ₗ[R] s.pt.carrier :=
    (coeqCoideal f g).liftQ s.π.toLinearMap hker
  have hh'π : h' ∘ₗ (coeqCoideal f g).mkQ = s.π.toLinearMap :=
    Submodule.liftQ_mkQ (coeqCoideal f g) s.π.toLinearMap hker
  { toLinearMap := h'
    colorMap := c'
    map_grade := fun a b q hq ↦ by
      obtain ⟨y, hy, rfl⟩ := Submodule.mem_map.mp hq
      change h' ((coeqCoideal f g).mkQ y) ∈ s.pt.struct.grade (c' a) (c' b)
      rw [← LinearMap.comp_apply, hh'π]
      refine Submodule.iSup_induction
        (motive := fun z ↦ s.π.toLinearMap z ∈ s.pt.struct.grade (c' a) (c' b))
        (fun u : Y.Color ↦
          ⨆ (_ : coeqColorMk f g u = a) (t : Y.Color) (_ : coeqColorMk f g t = b),
            Y.struct.grade u t) hy ?_ (by simp)
        (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂)
      intro u z₁ hz₁
      refine Submodule.iSup_induction
        (motive := fun z ↦ s.π.toLinearMap z ∈ s.pt.struct.grade (c' a) (c' b))
        (fun (_ : coeqColorMk f g u = a) ↦
          ⨆ (t : Y.Color) (_ : coeqColorMk f g t = b), Y.struct.grade u t) hz₁ ?_ (by simp)
        (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂)
      intro hu z₂ hz₂
      refine Submodule.iSup_induction
        (motive := fun z ↦ s.π.toLinearMap z ∈ s.pt.struct.grade (c' a) (c' b))
        (fun t : Y.Color ↦ ⨆ (_ : coeqColorMk f g t = b), Y.struct.grade u t) hz₂ ?_ (by simp)
        (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂)
      intro t z₃ hz₃
      refine Submodule.iSup_induction
        (motive := fun z ↦ s.π.toLinearMap z ∈ s.pt.struct.grade (c' a) (c' b))
        (fun (_ : coeqColorMk f g t = b) ↦ Y.struct.grade u t) hz₃ ?_ (by simp)
        (fun w₁ w₂ h₁ h₂ ↦ by rw [map_add]; exact add_mem h₁ h₂)
      intro ht z hz
      have ha : c' a = s.π.colorMap u := by rw [← hu]; rfl
      have hb : c' b = s.π.colorMap t := by rw [← ht]; rfl
      rw [ha, hb]
      exact s.π.map_grade u t z hz
    map_rcomul := by
      apply LinearMap.ext; intro q
      obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective (coeqCoideal f g) q
      change (TensorProduct.map h' h' ∘ₗ coeqRcomul f g ∘ₗ (coeqCoideal f g).mkQ) y =
        (s.pt.struct.rcomul ∘ₗ h' ∘ₗ (coeqCoideal f g).mkQ) y
      have h1 : TensorProduct.map h' h' ∘ₗ coeqRcomul f g ∘ₗ (coeqCoideal f g).mkQ =
          s.pt.struct.rcomul ∘ₗ s.π.toLinearMap := by
        rw [coeqRcomul_comp_mkQ f g, ← LinearMap.comp_assoc, ← TensorProduct.map_comp,
          hh'π, s.π.map_rcomul]
      rw [h1, hh'π] }

private lemma coeqDesc_comp_mkQ {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y)
    (s : Cofork f g) :
    (coeqDesc f g s).toLinearMap ∘ₗ (coeqCoideal f g).mkQ = s.π.toLinearMap :=
  Submodule.liftQ_mkQ (coeqCoideal f g) s.π.toLinearMap _

/-- Universal property of the coequalizer cofork in `ReducedColoredCoalgCat R`. -/
noncomputable def isColimitCoeqCofork {X Y : ReducedColoredCoalgCat.{u, v} R} (f g : X ⟶ Y) :
    IsColimit (coeqCofork f g) :=
  Cofork.IsColimit.mk (coeqCofork f g)
    (fun s ↦ coeqDesc f g s)
    (fun s ↦ Hom.ext (coeqDesc_comp_mkQ f g s) rfl)
    (fun s m hm ↦ by
      have hml : m.toLinearMap ∘ₗ (coeqCoideal f g).mkQ = s.π.toLinearMap :=
        congrArg Hom.toLinearMap hm
      have hmc : m.colorMap ∘ coeqColorMk f g = s.π.colorMap :=
        congrArg Hom.colorMap hm
      apply Hom.ext
      · apply LinearMap.ext; intro q
        obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective (coeqCoideal f g) q
        have h1 : m.toLinearMap ((coeqCoideal f g).mkQ y) = s.π.toLinearMap y :=
          LinearMap.congr_fun hml y
        have h2 : (coeqDesc f g s).toLinearMap ((coeqCoideal f g).mkQ y) = s.π.toLinearMap y :=
          LinearMap.congr_fun (coeqDesc_comp_mkQ f g s) y
        exact h1.trans h2.symm
      · funext a
        induction a using Quot.ind with
        | _ y => exact congrFun hmc y)

/-- `ReducedColoredCoalgCat R` has all coequalizers over any commutative ring `R` (and in
particular over any field `K`). -/
noncomputable instance instHasCoequalizers :
    HasCoequalizers (ReducedColoredCoalgCat.{u, v} R) :=
  @hasCoequalizers_of_hasColimit_parallelPair (ReducedColoredCoalgCat.{u, v} R) _ fun {_ _} f g ↦
    HasColimit.mk
      { cocone := coeqCofork f g
        isColimit := isColimitCoeqCofork f g }

end Coequalizers

end ReducedColoredCoalgCat

/-- `SimplyColoredCoalgCat R` has all coequalizers over any ring with connected prime spectrum. -/
noncomputable instance SimplyColoredCoalgCat.instHasCoequalizers (R : Type u) [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] :
    HasCoequalizers (SimplyColoredCoalgCat.{u, v} R) :=
  Adjunction.hasColimitsOfShape_of_equivalence (simplyColoredEquivReduced R).functor

/-- `SimplyColoredCoalgCat K` has all coequalizers over any field `K`. -/
noncomputable instance SimplyColoredCoalgCat.instHasCoequalizers_field (K : Type u) [Field K] :
    HasCoequalizers (SimplyColoredCoalgCat.{u, v} K) :=
  Adjunction.hasColimitsOfShape_of_equivalence (simplyColoredEquivReducedField K).functor

/-- The category of pointed `K`-coalgebras with a splitting has all coequalizers. -/
noncomputable instance PointedSplitCoalgCat.instHasCoequalizers (K : Type u) [Field K] :
    HasCoequalizers (PointedSplitCoalgCat.{u, v} K) :=
  Adjunction.hasColimitsOfShape_of_equivalence (pointedSplitEquivSimplyColored K).functor

/-- `ReducedColoredCoalgCat K` is cocomplete (has all small colimits) over any field `K`. -/
noncomputable instance ReducedColoredCoalgCat.instHasColimits (K : Type u) [Field K] :
    HasColimits (ReducedColoredCoalgCat.{u, v} K) :=
  has_colimits_of_hasCoequalizers_and_coproducts

/-- `SimplyColoredCoalgCat K` is cocomplete (has all small colimits) over any field `K`. -/
noncomputable instance SimplyColoredCoalgCat.instHasColimits (K : Type u) [Field K] :
    HasColimits (SimplyColoredCoalgCat.{u, v} K) :=
  has_colimits_of_hasCoequalizers_and_coproducts

/-- `PointedSplitCoalgCat K` is cocomplete (has all small colimits) over any field `K`. -/
noncomputable instance PointedSplitCoalgCat.instHasColimits (K : Type u) [Field K] :
    HasColimits (PointedSplitCoalgCat.{u, v} K) :=
  has_colimits_of_hasCoequalizers_and_coproducts

end Papers.arxiv_2301_08462

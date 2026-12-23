module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Yang Mo, "The structure of simply colored
   coalgebras", arXiv:2301.08462, https://arxiv.org/abs/2301.08462. Original paper copyright (c)
   2023 the author(s), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
   provided without warranties (see https://creativecommons.org/licenses/by/4.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import PaperLib.Algebra.Coalgebra.Cotensor.Cofree
public import Mathlib.CategoryTheory.Adjunction.Basic
public import Papers.arxiv_2301_08462.Categories
public import Papers.arxiv_2301_08462.PointedEquivalence

import TauCeti.RingTheory.Idempotents.Connected.Spectrum

/-!
# Interlude: Cofree Simply Colored and Reduced Colored Coalgebras

Section 3.2 (`main.tex` L768–809) of Yang Mo, *The structure of
simply colored coalgebras* (`arXiv:2301.08462`), formalized over an arbitrary field `K` under
standard Lean axioms.

## Main declarations

- `ColoredModCat.instLeftComodule`, `ColoredModCat.instRightComodule`,
  `ColoredModCat.instBicomodule`, `cofreeSimplyColoredCarrier`, `cofreeSimplyColoredStruct`,
  `cotensorProjOne_mem_grade_of_mem_piece`, `cofreeSimplyColoredObj`,
  `cofreeSimplyColored_isPointed`, `cofreeSimplyColoredSplitting`,
  `cofreeSimplyColored_splitting_inclZero`, `cofreeSimplyColored_splitting_incl_succ`: cofree
  simply colored coalgebra `C(S, V) = CoT_{k[S]}(V)` (`main.tex` L784–798).
- `retract_comp_eq_mapDomain_iff_map_piece`, `radfordLift`, `radfordLift_unique`,
  `radford_universal_property`, `radford_universal_property_piece`, `radfordLiftHom`,
  `radford_simplyColoredCoalgCat_universal`: Radford's universal property (`main.tex` L786–796).
- `cofreeSimplyColoredFunctor`, `forgetSimplyToColoredAdjunction`,
  `forgetSimplyToColoredAdjunctionField`, `reducedCofreeFunctor`, `reducedCofreeCounit`,
  `reducedCofreeLift`, `reducedCofreeLift_comp_counit`, `reducedCofreeLift_unique`,
  `reducedCofree_universal_property`, `forgetReducedToColoredAdjunction`: reduced cofree colored
  coalgebra functor and right-adjointness to the forgetful functor (`main.tex` L798–806).
- `singletonColoredMod`, `cofreeSimplyColoredCoaugmented`,
  `cofreeSimplyColored_isCoaugmentedConilpotent`, `cofreeSimplyColored_coaugmented_universal`,
  `cofreeSimplyColored_punit_universal`: singleton color set recovers the cofree coaugmented
  conilpotent (tensor) coalgebra (`main.tex` L807–809).

## Formalization Notes

- `main.tex` L769 refers to the cofree construction as a "left adjoint" to the forgetful functor;
  as confirmed by the universal diagrams (`main.tex` L790–804, mapping `C̄ → V` to `C̄ → C̄(S, V)`),
  the cofree functor is the **right adjoint** to the forgetful functor
  (`forgetReducedToColored K ⊣ reducedCofreeFunctor K`).
- `main.tex` L787–795 writes `C(G, V)` in three places for the codomain `C(S, V)` introduced in the
  same theorem statement.
-/

public section

namespace Papers.arxiv_2301_08462

open CategoryTheory
open scoped TensorProduct DirectSum

universe u v w

/-- Every field has a connected prime spectrum (in fact a unique prime ideal `⊥`). -/
theorem connectedSpace_primeSpectrum_of_field (K : Type u) [Field K] :
    ConnectedSpace (PrimeSpectrum K) :=
  (TauCeti.connectedSpace_primeSpectrum_iff_idempotent_eq_zero_or_one (R := K)).mpr fun e he ↦ by
    have hmul : e * (e - 1) = 0 := by rw [mul_sub, mul_one, he.eq, sub_self]
    exact (mul_eq_zero.mp hmul).elim Or.inl fun h ↦ Or.inr (sub_eq_zero.mp h)

private lemma simplyColored_coideal_eq_toRetraction {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) :
    sc.coideal = sc.toRetraction.coideal := by
  rw [sc.coideal_def, sc.toRetraction.coideal_def, SimplyColoredCoalgebra.toRetraction_δ]

private noncomputable def simplyColoredCoidealProj {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) : C →ₗ[R] sc.coideal :=
  (LinearEquiv.ofEq sc.toRetraction.coideal sc.coideal
    (simplyColored_coideal_eq_toRetraction sc).symm).toLinearMap ∘ₗ sc.toRetraction.coidealProj

private lemma coe_simplyColoredCoidealProj_apply {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) (c : C) :
    (simplyColoredCoidealProj sc c : C) = (sc.toRetraction.coidealProj c : C) := rfl

private lemma simplyColoredCoidealProj_ι {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) (s : G →₀ R) :
    simplyColoredCoidealProj sc (sc.ι s) = 0 := by
  apply Subtype.ext
  rw [coe_simplyColoredCoidealProj_apply, ZeroMemClass.coe_zero,
    ← SimplyColoredCoalgebra.toRetraction_ι, sc.toRetraction.coidealProj_ι, ZeroMemClass.coe_zero]

private lemma simplyColoredCoidealProj_comp_subtype {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) :
    simplyColoredCoidealProj sc ∘ₗ sc.coideal.subtype = LinearMap.id := by
  ext ⟨x, hx⟩
  rw [LinearMap.comp_apply, Submodule.coe_subtype, LinearMap.id_apply,
    coe_simplyColoredCoidealProj_apply, CoalgebraRetraction.coe_coidealProj_apply,
    SimplyColoredCoalgebra.toRetraction_δ, sc.mem_coideal_iff.mp hx, map_zero, sub_zero]

private lemma simplyColored_hom_colorMap_comp {R : Type u} [CommRing R]
    [ConnectedSpace (PrimeSpectrum R)] {X Y Z : SimplyColoredCoalgCat.{u, v} R}
    (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).colorMap = g.colorMap ∘ f.colorMap := by
  apply (Finsupp.mapDomainCoalgHomEquiv R X.Color Z.Color).injective
  rw [Finsupp.mapDomainCoalgHomEquiv_apply, Finsupp.mapDomainCoalgHomEquiv_apply,
    SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap, Finsupp.mapDomainCoalgHom_comp,
    SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap,
    SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap]
  refine CoalgHom.ext fun a ↦ ?_
  have hc := DFunLike.congr_fun f.retract_comm (X.struct.ι a)
  simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
    SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] at hc
  have hδι : X.struct.δ (X.struct.ι a) = a := by
    simpa [SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι] using
      X.struct.toRetraction.δ_ι a
  rw [hδι] at hc
  simp only [SimplyColoredCoalgCat.comp_toCoalgHom, CoalgHom.comp_apply, hc]

/-! ### 1. Cofree Simply Colored Coalgebra `C(S, V) = CoT_{k[S]}(V)` -/

section CofreeObject

variable {K : Type u} [Field K]

/-- Canonical left `(X.Color →₀ K)`-comodule structure on the carrier of `X : ColoredModCat K`. -/
noncomputable instance ColoredModCat.instLeftComodule (X : ColoredModCat.{u, v} K) :
    Coalgebra.LeftComodule K (X.Color →₀ K) X.carrier :=
  let _ := Classical.decEq X.Color
  leftComoduleOfBigraded K X.grade X.isInternal_grade

/-- Canonical right `(X.Color →₀ K)`-comodule structure on the carrier of `X : ColoredModCat K`. -/
noncomputable instance ColoredModCat.instRightComodule (X : ColoredModCat.{u, v} K) :
    TauCeti.Comodule K (X.Color →₀ K) X.carrier :=
  let _ := Classical.decEq X.Color
  rightComoduleOfBigraded K X.grade X.isInternal_grade

/-- Canonical `(X.Color →₀ K)`-bicomodule structure on the carrier of `X : ColoredModCat K`. -/
noncomputable instance ColoredModCat.instBicomodule (X : ColoredModCat.{u, v} K) :
    Coalgebra.Bicomodule K (X.Color →₀ K) (X.Color →₀ K) X.carrier :=
  let _ := Classical.decEq X.Color
  bicomoduleOfBigraded K X.grade X.isInternal_grade

theorem ColoredModCat.lcoact_of_mem (X : ColoredModCat.{u, v} K) {s' s : X.Color}
    {x : X.carrier} (hx : x ∈ X.grade s' s) :
    Coalgebra.LeftComodule.lcoact (R := K) (C := X.Color →₀ K) x =
      Finsupp.single s' (1 : K) ⊗ₜ[K] x := by
  let _ := Classical.decEq X.Color
  exact lcoact_ofBigraded_of_mem K X.grade X.isInternal_grade hx

theorem ColoredModCat.coact_of_mem (X : ColoredModCat.{u, v} K) {s' s : X.Color}
    {x : X.carrier} (hx : x ∈ X.grade s' s) :
    TauCeti.Comodule.coact (R := K) (C := X.Color →₀ K) x =
      x ⊗ₜ[K] Finsupp.single s (1 : K) := by
  let _ := Classical.decEq X.Color
  exact coact_ofBigraded_of_mem K X.grade X.isInternal_grade hx

theorem ColoredModCat.mem_grade_of_coacts (X : ColoredModCat.{u, v} K) {s' s : X.Color}
    {x : X.carrier}
    (hl : Coalgebra.LeftComodule.lcoact (R := K) (C := X.Color →₀ K) x =
      Finsupp.single s' (1 : K) ⊗ₜ[K] x)
    (hr : TauCeti.Comodule.coact (R := K) (C := X.Color →₀ K) x =
      x ⊗ₜ[K] Finsupp.single s (1 : K)) :
    x ∈ X.grade s' s := by
  let _ := Classical.decEq X.Color
  rw [← bicomodulePiece_ofBigraded K X.grade X.isInternal_grade s' s]
  exact (mem_bicomodulePiece_iff K).mpr ⟨hl, hr⟩

/-- Underlying coalgebra carrier `CoT_{k[S]}(V)` of the cofree simply colored coalgebra over a
colored vector space `X = (V, S)`. -/
abbrev cofreeSimplyColoredCarrier (X : ColoredModCat.{u, v} K) : Type (max u v) :=
  Coalgebra.CotensorCoalgebra K (X.Color →₀ K) X.carrier

private lemma liftGroupLike_cotensorInclZero (X : ColoredModCat.{u, v} K) :
    Finsupp.liftGroupLikeCoalgHom (fun s : X.Color ↦
      (⟨Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier (Finsupp.single s 1),
        (Finsupp.isGroupLikeElem_single_one K s).map
          (Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier)⟩ :
        GroupLike K (cofreeSimplyColoredCarrier X))) =
      Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier := by
  apply Finsupp.coalgHom_ext_single; intro s
  simp [Finsupp.liftGroupLikeCoalgHom_single]

private lemma cotensor_retraction_isConilpotent (X : ColoredModCat.{u, v} K)
    (r : CoalgebraRetraction K (cofreeSimplyColoredCarrier X) (X.Color →₀ K))
    (hι : r.ι = Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier) :
    r.IsConilpotent := by
  have hgrade : ∀ (n : ℕ) {x : cofreeSimplyColoredCarrier X},
      x ∈ Coalgebra.cotensorGrade K (X.Color →₀ K) X.carrier n →
      iterTensorMap r.coidealProj n (iterComul K n x) = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      cases n with
      | zero =>
        intro x hx
        rw [Coalgebra.cotensorGrade_zero, ← hι] at hx
        obtain ⟨s, rfl⟩ := hx
        simp [r.coidealProj_ι]
      | succ n =>
        intro x hx
        have hcomp :
            iterTensorMap r.coidealProj (n + 1) (iterComul K (n + 1) x) =
              TensorProduct.map r.coidealProj
                (iterTensorMap r.coidealProj n ∘ₗ iterComul K n)
                (Coalgebra.comul (R := K) x) := by
          rw [iterTensorMap_succ, iterComul_succ, LinearMap.comp_apply]
          have h : TensorProduct.map r.coidealProj (iterTensorMap r.coidealProj n) ∘ₗ
                (iterComul K (C := cofreeSimplyColoredCarrier X) n).lTensor _ =
              TensorProduct.map r.coidealProj
                (iterTensorMap r.coidealProj n ∘ₗ iterComul K n) :=
            TensorProduct.ext' fun _ _ ↦ rfl
          exact LinearMap.congr_fun h (Coalgebra.comul (R := K) x)
        rw [hcomp]
        have hmem := Coalgebra.comul_mem_cotensorGrade hx
        have hle : ∑ ij ∈ Finset.antidiagonal (n + 1),
            LinearMap.range (TensorProduct.mapIncl
              (Coalgebra.cotensorGrade K (X.Color →₀ K) X.carrier ij.1)
              (Coalgebra.cotensorGrade K (X.Color →₀ K) X.carrier ij.2)) ≤
            LinearMap.ker (TensorProduct.map r.coidealProj
              (iterTensorMap r.coidealProj n ∘ₗ iterComul K n)) := by
          refine Finset.sum_induction _ (· ≤ _)
            (fun a b ha hb ↦ by rw [Submodule.add_eq_sup]; exact sup_le ha hb) bot_le
            fun ij hij ↦ ?_
          rintro _ ⟨t, rfl⟩
          have hij_sum : ij.1 + ij.2 = n + 1 := Finset.mem_antidiagonal.mp hij
          induction t using TensorProduct.inductionOn with
          | tmul a b =>
            rw [LinearMap.mem_ker, TensorProduct.mapIncl, TensorProduct.map_tmul,
              TensorProduct.map_tmul, Submodule.coe_subtype, Submodule.coe_subtype]
            by_cases hi : ij.1 = 0
            · have ha : (a : cofreeSimplyColoredCarrier X) ∈ LinearMap.range r.ι.toLinearMap := by
                rw [hι, ← Coalgebra.cotensorGrade_zero, ← hi]; exact a.2
              obtain ⟨s, hs⟩ := ha
              rw [← hs]
              change r.coidealProj (r.ι s) ⊗ₜ[K] _ = 0
              rw [r.coidealProj_ι, TensorProduct.zero_tmul]
            · have hle' : ij.2 ≤ n := by omega
              have hlt' : ij.2 < n + 1 := by omega
              have hb : iterTensorMap r.coidealProj n
                  (iterComul K n (b : cofreeSimplyColoredCarrier X)) = 0 :=
                r.iterTensorMap_coidealProj_iterComul_eq_zero_of_le hle' (ih ij.2 hlt' b.2)
              rw [LinearMap.comp_apply, hb, TensorProduct.tmul_zero]
          | add t₁ t₂ h₁ h₂ =>
            rw [map_add]
            exact (LinearMap.ker _).add_mem h₁ h₂
        exact LinearMap.mem_ker.mp (hle hmem)
  rw [CoalgebraRetraction.isConilpotent_iff_forall_iterComul]
  intro c
  obtain ⟨N, hN⟩ := Coalgebra.cotensorProj_support_finite c
  refine ⟨N, ?_⟩
  rw [Coalgebra.cotensorCoalgebra_eq_sum_cotensorIncl c hN, map_sum, map_sum]
  refine Finset.sum_eq_zero fun m hm ↦ ?_
  have hle : m ≤ N := Nat.le_of_lt (Finset.mem_range.mp hm)
  exact r.iterTensorMap_coidealProj_iterComul_eq_zero_of_le hle
    (hgrade m (Coalgebra.cotensorIncl_mem_cotensorGrade m _))

/-- The simply colored coalgebra structure on `C(S, V) = CoT_{k[S]}(V)` with group-like colors
`cotensorInclZero (single s 1)` and retraction `cotensorRetract`. -/
noncomputable def cofreeSimplyColoredStruct (X : ColoredModCat.{u, v} K) :
    SimplyColoredCoalgebra K (cofreeSimplyColoredCarrier X) X.Color where
  color s :=
    ⟨Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier (Finsupp.single s 1),
      (Finsupp.isGroupLikeElem_single_one K s).map
        (Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier)⟩
  δ := Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier
  δ_color s := Coalgebra.cotensorRetract_cotensorInclZero (Finsupp.single s (1 : K))
  conilpotent := cotensor_retraction_isConilpotent X _ (liftGroupLike_cotensorInclZero X)

@[simp] theorem cofreeSimplyColoredStruct_color_val (X : ColoredModCat.{u, v} K) (s : X.Color) :
    ((cofreeSimplyColoredStruct X).color s : cofreeSimplyColoredCarrier X) =
      Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier (Finsupp.single s 1) := (rfl)

@[simp] theorem cofreeSimplyColoredStruct_δ (X : ColoredModCat.{u, v} K) :
    (cofreeSimplyColoredStruct X).δ = Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier :=
  (rfl)

@[simp] theorem cofreeSimplyColoredStruct_ι (X : ColoredModCat.{u, v} K) :
    (cofreeSimplyColoredStruct X).ι = Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier :=
  Finsupp.coalgHom_ext_single fun s ↦ by
    simp [SimplyColoredCoalgebra.ι_single]

theorem cofreeSimplyColoredStruct_leftCoact (X : ColoredModCat.{u, v} K) :
    (cofreeSimplyColoredStruct X).toRetraction.leftCoact =
      Coalgebra.cotensorLeftCoact K (X.Color →₀ K) X.carrier := by
  rw [CoalgebraRetraction.leftCoact_def, Coalgebra.cotensorLeftCoact_def,
    SimplyColoredCoalgebra.toRetraction_δ, cofreeSimplyColoredStruct_δ]

theorem cofreeSimplyColoredStruct_rightCoact (X : ColoredModCat.{u, v} K) :
    (cofreeSimplyColoredStruct X).toRetraction.rightCoact =
      Coalgebra.cotensorRightCoact K (X.Color →₀ K) X.carrier := by
  rw [CoalgebraRetraction.rightCoact_def, Coalgebra.cotensorRightCoact_def,
    SimplyColoredCoalgebra.toRetraction_δ, cofreeSimplyColoredStruct_δ]

/-- Degree-`1` projection `cotensorProjOne` maps the `(s', s)`-piece of `C(S, V)` into
`X.grade s' s`. -/
theorem cotensorProjOne_mem_grade_of_mem_piece (X : ColoredModCat.{u, v} K)
    {s' s : X.Color} {x : cofreeSimplyColoredCarrier X}
    (hx : x ∈ (cofreeSimplyColoredStruct X).piece s' s) :
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier x ∈ X.grade s' s := by
  rw [SimplyColoredCoalgebra.piece_def, CoalgebraRetraction.mem_piece_iff,
    cofreeSimplyColoredStruct_leftCoact, cofreeSimplyColoredStruct_rightCoact] at hx
  apply X.mem_grade_of_coacts
  · rw [Coalgebra.cotensorProjOne_apply, ← Coalgebra.cotensorPowerOneEquiv_lcoact,
      ← Coalgebra.cotensorProj_lcoact]
    change (Coalgebra.cotensorPowerOneEquiv K (X.Color →₀ K) X.carrier).toLinearMap.lTensor _
        ((Coalgebra.cotensorProj K (X.Color →₀ K) X.carrier 1).lTensor _
          (Coalgebra.cotensorLeftCoact K (X.Color →₀ K) X.carrier x)) = _
    rw [hx.1, LinearMap.lTensor_tmul, LinearMap.lTensor_tmul, LinearEquiv.coe_coe]
  · rw [Coalgebra.cotensorProjOne_apply, ← Coalgebra.cotensorPowerOneEquiv_coact,
      ← Coalgebra.cotensorProj_coact]
    change (Coalgebra.cotensorPowerOneEquiv K (X.Color →₀ K) X.carrier).toLinearMap.rTensor _
        ((Coalgebra.cotensorProj K (X.Color →₀ K) X.carrier 1).rTensor _
          (Coalgebra.cotensorRightCoact K (X.Color →₀ K) X.carrier x)) = _
    rw [hx.2, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, LinearEquiv.coe_coe]

/-- The cofree simply colored coalgebra object `C(S, V)` in `SimplyColoredCoalgCat K`. -/
noncomputable abbrev cofreeSimplyColoredObj (X : ColoredModCat.{u, v} K) :
    SimplyColoredCoalgCat.{u, v} K :=
  SimplyColoredCoalgCat.of (cofreeSimplyColoredCarrier X) X.Color (cofreeSimplyColoredStruct X)

/-- `C(S, V) = CoT_{k[S]}(V)` is a pointed coalgebra. -/
theorem cofreeSimplyColored_isPointed (X : ColoredModCat.{u, v} K) :
    Coalgebra.IsPointed K (cofreeSimplyColoredCarrier X) :=
  Coalgebra.isPointed_cotensorCoalgebra_finsupp X.Color X.carrier

/-- Canonical coradical splitting on the pointed coalgebra `C(S, V) = CoT_{k[S]}(V)`. -/
noncomputable def cofreeSimplyColoredSplitting (X : ColoredModCat.{u, v} K) :
    CoradicalSplitting K (cofreeSimplyColoredCarrier X) :=
  (cofreeSimplyColoredStruct X).toCoradicalSplitting

/-- The splitting retraction on `C(S, V)` restricts to the identity on the degree-`0` copy of
`k[S]`. -/
theorem cofreeSimplyColored_splitting_inclZero (X : ColoredModCat.{u, v} K)
    (a : X.Color →₀ K) :
    ((cofreeSimplyColoredSplitting X).δ
        (Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier a) :
        cofreeSimplyColoredCarrier X) =
      Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier a := by
  rw [cofreeSimplyColoredSplitting, SimplyColoredCoalgebra.toCoradicalSplitting_δ,
    SimplyColoredCoalgebra.coe_coradicalRetraction_apply, cofreeSimplyColoredStruct_δ,
    cofreeSimplyColoredStruct_ι, Coalgebra.cotensorRetract_cotensorInclZero]

/-- The splitting retraction on `C(S, V)` vanishes on every positive cotensor power `V^{□ (n+1)}`.
-/
theorem cofreeSimplyColored_splitting_incl_succ (X : ColoredModCat.{u, v} K) (n : ℕ)
    (y : Coalgebra.cotensorPower K (X.Color →₀ K) X.carrier (n + 1)) :
    (cofreeSimplyColoredSplitting X).δ
        (Coalgebra.cotensorIncl K (X.Color →₀ K) X.carrier (n + 1) y) = 0 := by
  apply Subtype.ext
  rw [ZeroMemClass.coe_zero, cofreeSimplyColoredSplitting,
    SimplyColoredCoalgebra.toCoradicalSplitting_δ,
    SimplyColoredCoalgebra.coe_coradicalRetraction_apply, cofreeSimplyColoredStruct_δ,
    cofreeSimplyColoredStruct_ι, Coalgebra.cotensorRetract_apply,
    Coalgebra.cotensorProj_cotensorIncl_of_ne (Nat.succ_ne_zero n), map_zero, map_zero]

end CofreeObject

/-! ### 3. Radford's Universal Property -/

section Radford

variable {K : Type u} [Field K]

/-- Equivalence between retraction compatibility `cotensorRetract ∘ F = mapDomain φ ∘ sc.δ` and
color-piece preservation `F(^{g'} C^g) ⊆ ^{φ g'} C(S, V)^{φ g}` for any coalgebra homomorphism
`F : C →ₗc[K] cofreeSimplyColoredCarrier X`. -/
theorem retract_comp_eq_mapDomain_iff_map_piece {C : Type w} {G : Type*} [AddCommGroup C]
    [Module K C] [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G)
    (X : ColoredModCat.{u, v} K) (F : C →ₗc[K] cofreeSimplyColoredCarrier X)
    (φ : G → X.Color) :
    (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp F =
        (Finsupp.mapDomainCoalgHom K φ).comp sc.δ ↔
      ∀ g' g : G, ∀ x ∈ sc.piece g' g,
        F x ∈ (cofreeSimplyColoredStruct X).piece (φ g') (φ g) := by
  constructor
  · intro hret g' g x hx
    rw [SimplyColoredCoalgebra.piece_def, CoalgebraRetraction.mem_piece_iff] at hx ⊢
    have hδf : (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).toLinearMap ∘ₗ
        F.toLinearMap =
        (Finsupp.mapDomainCoalgHom K φ).toLinearMap ∘ₗ sc.δ.toLinearMap :=
      congrArg CoalgHom.toLinearMap hret
    have hcom : Coalgebra.comul (R := K) (F x) =
        TensorProduct.map F.toLinearMap F.toLinearMap (Coalgebra.comul (R := K) x) :=
      (LinearMap.congr_fun F.map_comp_comul x).symm
    refine ⟨?_, ?_⟩
    · rw [CoalgebraRetraction.leftCoact_def, LinearMap.comp_apply,
        SimplyColoredCoalgebra.toRetraction_δ, cofreeSimplyColoredStruct_δ, hcom,
        ← LinearMap.comp_apply, LinearMap.rTensor_comp_map, hδf]
      have hfac : TensorProduct.map ((Finsupp.mapDomainCoalgHom K φ).toLinearMap ∘ₗ
            sc.δ.toLinearMap) F.toLinearMap =
          TensorProduct.map (Finsupp.mapDomainCoalgHom K φ).toLinearMap F.toLinearMap ∘ₗ
            sc.toRetraction.δ.toLinearMap.rTensor C := by
        rw [SimplyColoredCoalgebra.toRetraction_δ]
        exact TensorProduct.ext' fun _ _ ↦ rfl
      rw [hfac, LinearMap.comp_apply,
        ← LinearMap.comp_apply (f := sc.toRetraction.δ.toLinearMap.rTensor C),
        ← CoalgebraRetraction.leftCoact_def, hx.1, TensorProduct.map_tmul]
      simp
    · rw [CoalgebraRetraction.rightCoact_def, LinearMap.comp_apply,
        SimplyColoredCoalgebra.toRetraction_δ, cofreeSimplyColoredStruct_δ, hcom,
        ← LinearMap.comp_apply, LinearMap.lTensor_comp_map, hδf]
      have hfac : TensorProduct.map F.toLinearMap ((Finsupp.mapDomainCoalgHom K φ).toLinearMap ∘ₗ
            sc.δ.toLinearMap) =
          TensorProduct.map F.toLinearMap (Finsupp.mapDomainCoalgHom K φ).toLinearMap ∘ₗ
            sc.toRetraction.δ.toLinearMap.lTensor C := by
        rw [SimplyColoredCoalgebra.toRetraction_δ]
        exact TensorProduct.ext' fun _ _ ↦ rfl
      rw [hfac, LinearMap.comp_apply,
        ← LinearMap.comp_apply (f := sc.toRetraction.δ.toLinearMap.lTensor C),
        ← CoalgebraRetraction.rightCoact_def, hx.2, TensorProduct.map_tmul]
      simp
  · intro hpiece
    apply CoalgHom.ext; intro c
    classical
    have hmem : c ∈ ⨆ p : G × G, sc.toRetraction.piece p.1 p.2 := by
      rw [DirectSum.IsInternal.submodule_iSup_eq_top sc.toRetraction.isInternal_piece]; trivial
    refine Submodule.iSup_induction
      (motive := fun y ↦
        Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier (F y) =
          Finsupp.mapDomainCoalgHom K φ (sc.δ y))
      (fun p : G × G ↦ sc.toRetraction.piece p.1 p.2) hmem (fun p y hy ↦ ?_) (by simp)
      (fun a b ha hb ↦ by simp [map_add, ha, hb])
    have hy' : y ∈ sc.piece p.1 p.2 := by rw [sc.piece_def]; exact hy
    have hFy : F y ∈ (cofreeSimplyColoredStruct X).toRetraction.piece (φ p.1) (φ p.2) := by
      rw [← SimplyColoredCoalgebra.piece_def]; exact hpiece p.1 p.2 y hy'
    have hL_single : Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier (F y) =
        Finsupp.single (φ p.1) (Coalgebra.counit (R := K) y) := by
      have hsupp : Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier (F y) =
          Finsupp.single (φ p.1)
            (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier (F y) (φ p.1)) := by
        ext s; by_cases hs : s = φ p.1
        · subst hs; simp
        · rw [Finsupp.single_eq_of_ne hs]
          simpa [SimplyColoredCoalgebra.toRetraction_δ] using
            (cofreeSimplyColoredStruct X).toRetraction.δ_apply_eq_zero_of_mem_piece_left hFy hs
      have hε : Coalgebra.counit (R := K)
            (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier (F y)) =
          Coalgebra.counit (R := K) y := by
        rw [CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply]
      rw [hsupp, Finsupp.counit_single, CommSemiring.counit_apply] at hε
      rw [hsupp, hε]
    have hR_single : sc.δ y = Finsupp.single p.1 (Coalgebra.counit (R := K) y) := by
      have hsupp : sc.δ y = Finsupp.single p.1 (sc.δ y p.1) := by
        ext t; by_cases ht : t = p.1
        · subst ht; simp
        · rw [Finsupp.single_eq_of_ne ht]
          simpa [SimplyColoredCoalgebra.toRetraction_δ] using
            sc.toRetraction.δ_apply_eq_zero_of_mem_piece_left hy ht
      have hε := CoalgHomClass.counit_comp_apply sc.δ y
      rw [hsupp, Finsupp.counit_single, CommSemiring.counit_apply] at hε
      rw [hsupp, hε]
    rw [hL_single, hR_single, Finsupp.mapDomainCoalgHom_single]

private lemma radford_lcoact_compat {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    Coalgebra.LeftComodule.lcoact (R := K) (C := X.Color →₀ K) ∘ₗ
        (f ∘ₗ simplyColoredCoidealProj sc) =
      TensorProduct.map (Finsupp.mapDomainCoalgHom K φ).toLinearMap
          (f ∘ₗ simplyColoredCoidealProj sc) ∘ₗ
        sc.toRetraction.leftCoact := by
  ext c
  classical
  have hmem : c ∈ ⨆ p : G × G, sc.toRetraction.piece p.1 p.2 := by
    rw [DirectSum.IsInternal.submodule_iSup_eq_top sc.toRetraction.isInternal_piece]; trivial
  refine Submodule.iSup_induction
    (motive := fun y ↦
      Coalgebra.LeftComodule.lcoact (R := K) (C := X.Color →₀ K)
          (f (simplyColoredCoidealProj sc y)) =
        TensorProduct.map (Finsupp.mapDomainCoalgHom K φ).toLinearMap
            (f ∘ₗ simplyColoredCoidealProj sc)
          (sc.toRetraction.leftCoact y))
    (fun p : G × G ↦ sc.toRetraction.piece p.1 p.2) hmem (fun p y hy ↦ ?_) (by simp)
    (fun a b ha hb ↦ by simp only [map_add, ha, hb])
  have hproj_mem : (simplyColoredCoidealProj sc y : C) ∈ sc.piece p.1 p.2 := by
    rw [SimplyColoredCoalgebra.piece_def, coe_simplyColoredCoidealProj_apply,
      CoalgebraRetraction.coe_coidealProj_apply, ← CoalgebraRetraction.coidealProjEnd_apply]
    exact (sc.toRetraction.mem_coidealPiece_iff.mp
      (sc.toRetraction.coidealProjEnd_mem_coidealPiece hy)).1
  rw [X.lcoact_of_mem (hf p.1 p.2 (simplyColoredCoidealProj sc y) hproj_mem),
    (sc.toRetraction.mem_piece_iff.mp hy).1, TensorProduct.map_tmul]
  simp

private lemma radford_coact_compat {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    TauCeti.Comodule.coact (R := K) (C := X.Color →₀ K) ∘ₗ
        (f ∘ₗ simplyColoredCoidealProj sc) =
      TensorProduct.map (f ∘ₗ simplyColoredCoidealProj sc)
          (Finsupp.mapDomainCoalgHom K φ).toLinearMap ∘ₗ
        sc.toRetraction.rightCoact := by
  ext c
  classical
  have hmem : c ∈ ⨆ p : G × G, sc.toRetraction.piece p.1 p.2 := by
    rw [DirectSum.IsInternal.submodule_iSup_eq_top sc.toRetraction.isInternal_piece]; trivial
  refine Submodule.iSup_induction
    (motive := fun y ↦
      TauCeti.Comodule.coact (R := K) (C := X.Color →₀ K)
          (f (simplyColoredCoidealProj sc y)) =
        TensorProduct.map (f ∘ₗ simplyColoredCoidealProj sc)
            (Finsupp.mapDomainCoalgHom K φ).toLinearMap
          (sc.toRetraction.rightCoact y))
    (fun p : G × G ↦ sc.toRetraction.piece p.1 p.2) hmem (fun p y hy ↦ ?_) (by simp)
    (fun a b ha hb ↦ by simp only [map_add, ha, hb])
  have hproj_mem : (simplyColoredCoidealProj sc y : C) ∈ sc.piece p.1 p.2 := by
    rw [SimplyColoredCoalgebra.piece_def, coe_simplyColoredCoidealProj_apply,
      CoalgebraRetraction.coe_coidealProj_apply, ← CoalgebraRetraction.coidealProjEnd_apply]
    exact (sc.toRetraction.mem_coidealPiece_iff.mp
      (sc.toRetraction.coidealProjEnd_mem_coidealPiece hy)).1
  rw [X.coact_of_mem (hf p.1 p.2 (simplyColoredCoidealProj sc y) hproj_mem),
    (sc.toRetraction.mem_piece_iff.mp hy).2, TensorProduct.map_tmul]
  simp

/-- Radford's lifted coalgebra homomorphism `C →ₗc[K] C(S, V)` associated to a color map
`φ : G → X.Color` and a bigrading-compatible linear map `f : sc.coideal →ₗ[K] X.carrier`. -/
noncomputable def radfordLift {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    C →ₗc[K] cofreeSimplyColoredCarrier X :=
  Coalgebra.cotensorLift
    sc.toRetraction
    sc.toRetraction_isConilpotent
    (Finsupp.mapDomainCoalgHom K φ)
    (f ∘ₗ simplyColoredCoidealProj sc)
    (fun s ↦ by
      rw [LinearMap.comp_apply, SimplyColoredCoalgebra.toRetraction_ι, simplyColoredCoidealProj_ι,
        map_zero])
    (radford_lcoact_compat sc X φ f hf)
    (radford_coact_compat sc X φ f hf)

theorem radfordLift_retract {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp (radfordLift sc X φ f hf) =
      (Finsupp.mapDomainCoalgHom K φ).comp sc.δ := by
  simp [radfordLift, SimplyColoredCoalgebra.toRetraction_δ]

theorem radfordLift_comp_ι {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    (radfordLift sc X φ f hf).comp sc.ι =
      (Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier).comp
        (Finsupp.mapDomainCoalgHom K φ) := by
  simpa [radfordLift, SimplyColoredCoalgebra.toRetraction_ι] using
    Coalgebra.cotensorLift_comp_inclZero sc.toRetraction
      sc.toRetraction_isConilpotent
      (Finsupp.mapDomainCoalgHom K φ) (f ∘ₗ simplyColoredCoidealProj sc) _
      (radford_lcoact_compat sc X φ f hf) (radford_coact_compat sc X φ f hf)

private lemma radfordLift_projOne {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
        (radfordLift sc X φ f hf).toLinearMap =
      f ∘ₗ simplyColoredCoidealProj sc :=
  Coalgebra.cotensorLift_projOne _ _ _ _ _ _ _

theorem radfordLift_projOne_coideal {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
        (radfordLift sc X φ f hf).toLinearMap ∘ₗ sc.coideal.subtype = f := by
  rw [← LinearMap.comp_assoc, radfordLift_projOne, LinearMap.comp_assoc,
    simplyColoredCoidealProj_comp_subtype, LinearMap.comp_id]

theorem radfordLift_map_piece {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g))
    (g' g : G) {x : C} (hx : x ∈ sc.piece g' g) :
    radfordLift sc X φ f hf x ∈ (cofreeSimplyColoredStruct X).piece (φ g') (φ g) :=
  (retract_comp_eq_mapDomain_iff_map_piece sc X (radfordLift sc X φ f hf) φ).mp
    (radfordLift_retract sc X φ f hf) g' g x hx

private lemma cotensorProjOne_apply_groupLike_eq_zero (X : ColoredModCat.{u, v} K)
    {z : cofreeSimplyColoredCarrier X} (hz : IsGroupLikeElem K z) :
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier z = 0 := by
  obtain ⟨t, ht, -⟩ := cor14_part1_field (cofreeSimplyColoredStruct X) hz
  rw [ht, cofreeSimplyColoredStruct_color_val, Coalgebra.cotensorProjOne_cotensorInclZero]

/-- Uniqueness in Radford's universal property. -/
theorem radfordLift_unique {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g))
    (F : C →ₗc[K] cofreeSimplyColoredCarrier X)
    (hret : (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp F =
      (Finsupp.mapDomainCoalgHom K φ).comp sc.δ)
    (hproj : Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
      F.toLinearMap ∘ₗ sc.coideal.subtype = f) :
    F = radfordLift sc X φ f hf := by
  have hproj_all :
      Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ F.toLinearMap =
        f ∘ₗ simplyColoredCoidealProj sc := by
    have hι0 : ∀ s : G →₀ K,
        Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier (F (sc.ι s)) = 0 := fun s ↦ by
      refine Finsupp.induction_linear s (by simp)
        (fun a b ha hb ↦ by simp [map_add, ha, hb]) fun g r ↦ ?_
      rw [sc.ι_single, map_smul, map_smul,
        cotensorProjOne_apply_groupLike_eq_zero X ((sc.color g).2.map F), smul_zero]
    ext c
    have hsplit : c = sc.ι (sc.δ c) + (simplyColoredCoidealProj sc c : C) := by
      rw [coe_simplyColoredCoidealProj_apply, ← SimplyColoredCoalgebra.toRetraction_ι,
        ← SimplyColoredCoalgebra.toRetraction_δ]
      exact sc.toRetraction.eq_ι_δ_add_coidealProj c
    conv_lhs => rw [LinearMap.comp_apply, CoalgHom.toLinearMap_eq_ofClass,
      CoalgHom.coe_linearMapOfClass, hsplit, map_add, map_add, hι0, zero_add]
    exact LinearMap.congr_fun hproj (simplyColoredCoidealProj sc c)
  have hret' : (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp F =
      (Finsupp.mapDomainCoalgHom K φ).comp sc.toRetraction.δ := by
    simpa [SimplyColoredCoalgebra.toRetraction_δ] using hret
  exact Coalgebra.cotensorLift_unique _ _ _ _ _ _ _ F hret' hproj_all

/-- **Radford's universal property** (retraction form): given a simply colored coalgebra
`(C, G, δ)`, a colored vector space `X = (V, S)`, a color map `φ : G → S`, and a bigrading-
compatible linear map `f : ker δ →ₗ[K] V`, there is a unique coalgebra homomorphism
`F : C →ₗc[K] C(S, V)` satisfying `cotensorRetract ∘ F = mapDomain φ ∘ δ` and
`cotensorProjOne ∘ F|_{ker δ} = f`. -/
theorem radford_universal_property {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    ∃! F : C →ₗc[K] cofreeSimplyColoredCarrier X,
      (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp F =
          (Finsupp.mapDomainCoalgHom K φ).comp sc.δ ∧
        Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
          F.toLinearMap ∘ₗ sc.coideal.subtype = f :=
  ⟨radfordLift sc X φ f hf,
    ⟨radfordLift_retract sc X φ f hf, radfordLift_projOne_coideal sc X φ f hf⟩,
    fun F ⟨hret, hproj⟩ ↦ radfordLift_unique sc X φ f hf F hret hproj⟩

/-- **Radford's universal property** (color-piece form): equivalent formulation requiring
`F(^{g'} C^g) ⊆ ^{φ g'} C(S, V)^{φ g}` and `cotensorProjOne ∘ F|_{ker δ} = f`. -/
theorem radford_universal_property_piece {C : Type w} {G : Type*} [AddCommGroup C] [Module K C]
    [Coalgebra K C] (sc : SimplyColoredCoalgebra K C G) (X : ColoredModCat.{u, v} K)
    (φ : G → X.Color) (f : sc.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : G, ∀ x : sc.coideal, (x : C) ∈ sc.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    ∃! F : C →ₗc[K] cofreeSimplyColoredCarrier X,
      (∀ g' g : G, ∀ x ∈ sc.piece g' g,
          F x ∈ (cofreeSimplyColoredStruct X).piece (φ g') (φ g)) ∧
        Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
          F.toLinearMap ∘ₗ sc.coideal.subtype = f :=
  ⟨radfordLift sc X φ f hf,
    ⟨fun g' g _ hx ↦ radfordLift_map_piece sc X φ f hf g' g hx,
      radfordLift_projOne_coideal sc X φ f hf⟩,
    fun F ⟨hpiece, hproj⟩ ↦
      radfordLift_unique sc X φ f hf F
        ((retract_comp_eq_mapDomain_iff_map_piece sc X F φ).mpr hpiece) hproj⟩

/-- Categorical morphism lift in `SimplyColoredCoalgCat K` induced by Radford's theorem. -/
noncomputable def radfordLiftHom {C : SimplyColoredCoalgCat.{u, v} K}
    {X : ColoredModCat.{u, v} K}
    (φ : C.Color → X.Color) (f : C.struct.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : C.Color, ∀ x : C.struct.coideal, (x : C.carrier) ∈ C.struct.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    C ⟶ cofreeSimplyColoredObj X where
  toCoalgHom := radfordLift C.struct X φ f hf
  retract_comm := by
    apply CoalgHom.ext; intro c
    simp only [CoalgHom.comp_apply, CoalgebraRetraction.idem_apply,
      SimplyColoredCoalgebra.toRetraction_δ, SimplyColoredCoalgebra.toRetraction_ι,
      cofreeSimplyColoredStruct_δ, cofreeSimplyColoredStruct_ι]
    have hret := DFunLike.congr_fun (radfordLift_retract C.struct X φ f hf) c
    have hι := DFunLike.congr_fun (radfordLift_comp_ι C.struct X φ f hf) (C.struct.δ c)
    simp only [CoalgHom.comp_apply] at hret hι
    rw [hret, hι]

@[simp] theorem radfordLiftHom_toCoalgHom {C : SimplyColoredCoalgCat.{u, v} K}
    {X : ColoredModCat.{u, v} K}
    (φ : C.Color → X.Color) (f : C.struct.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : C.Color, ∀ x : C.struct.coideal, (x : C.carrier) ∈ C.struct.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    (radfordLiftHom φ f hf).toCoalgHom = radfordLift C.struct X φ f hf := (rfl)

theorem radfordLiftHom_colorMap [ConnectedSpace (PrimeSpectrum K)]
    {C : SimplyColoredCoalgCat.{u, v} K} {X : ColoredModCat.{u, v} K}
    (φ : C.Color → X.Color) (f : C.struct.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : C.Color, ∀ x : C.struct.coideal, (x : C.carrier) ∈ C.struct.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    (radfordLiftHom φ f hf).colorMap = φ := by
  apply (Finsupp.mapDomainCoalgHomEquiv K C.Color X.Color).injective
  rw [Finsupp.mapDomainCoalgHomEquiv_apply, Finsupp.mapDomainCoalgHomEquiv_apply,
    SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap, radfordLiftHom_toCoalgHom]
  apply Finsupp.coalgHom_ext_single; intro g
  have hret := DFunLike.congr_fun (radfordLift_retract C.struct X φ f hf)
    (C.struct.ι (Finsupp.single g 1))
  simp only [CoalgHom.comp_apply, cofreeSimplyColoredStruct_δ] at hret ⊢
  rw [hret, C.struct.ι_single_one, C.struct.δ_color]

theorem radfordLiftHom_projOne {C : SimplyColoredCoalgCat.{u, v} K}
    {X : ColoredModCat.{u, v} K}
    (φ : C.Color → X.Color) (f : C.struct.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : C.Color, ∀ x : C.struct.coideal, (x : C.carrier) ∈ C.struct.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
        (radfordLiftHom φ f hf).toCoalgHom.toLinearMap ∘ₗ C.struct.coideal.subtype = f :=
  radfordLift_projOne_coideal C.struct X φ f hf

/-- Uniqueness of `radfordLiftHom` in `SimplyColoredCoalgCat K`. -/
theorem radfordLiftHom_unique [ConnectedSpace (PrimeSpectrum K)]
    {C : SimplyColoredCoalgCat.{u, v} K} {X : ColoredModCat.{u, v} K}
    (φ : C.Color → X.Color) (f : C.struct.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : C.Color, ∀ x : C.struct.coideal, (x : C.carrier) ∈ C.struct.piece g' g →
      f x ∈ X.grade (φ g') (φ g))
    (F : C ⟶ cofreeSimplyColoredObj X)
    (hcol : F.colorMap = φ)
    (hproj : Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
      F.toCoalgHom.toLinearMap ∘ₗ C.struct.coideal.subtype = f) :
    F = radfordLiftHom φ f hf := by
  apply SimplyColoredCoalgCat.Hom.ext
  have hret : (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp F.toCoalgHom =
      (Finsupp.mapDomainCoalgHom K φ).comp C.struct.δ := by
    rw [← hcol]
    exact F.δ_comp_eq_mapDomain_comp_δ
  exact radfordLift_unique C.struct X φ f hf F.toCoalgHom hret hproj

/-- **Radford's universal property in `SimplyColoredCoalgCat K`**: morphisms
`C ⟶ cofreeSimplyColoredObj X` with prescribed color map `φ` and degree-`1` restriction `f`
exist and are unique. -/
theorem radford_simplyColoredCoalgCat_universal [ConnectedSpace (PrimeSpectrum K)]
    (C : SimplyColoredCoalgCat.{u, v} K) (X : ColoredModCat.{u, v} K)
    (φ : C.Color → X.Color) (f : C.struct.coideal →ₗ[K] X.carrier)
    (hf : ∀ g' g : C.Color, ∀ x : C.struct.coideal, (x : C.carrier) ∈ C.struct.piece g' g →
      f x ∈ X.grade (φ g') (φ g)) :
    ∃! F : C ⟶ cofreeSimplyColoredObj X,
      F.colorMap = φ ∧
        Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
          F.toCoalgHom.toLinearMap ∘ₗ C.struct.coideal.subtype = f :=
  ⟨radfordLiftHom φ f hf,
    ⟨radfordLiftHom_colorMap φ f hf, radfordLiftHom_projOne φ f hf⟩,
    fun F ⟨hcol, hproj⟩ ↦ radfordLiftHom_unique φ f hf F hcol hproj⟩

end Radford

/-! ### 4. Cofree Simply Colored Functor -/

section CofreeFunctor

/-- Degree-`1` projection restricted to the coideal `ker(cotensorRetract)` of `C(S, V)`. -/
noncomputable def cofreeProjOneMap {K : Type u} [Field K] (X : ColoredModCat.{u, v} K) :
    (cofreeSimplyColoredStruct X).coideal →ₗ[K] X.carrier :=
  Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
    (cofreeSimplyColoredStruct X).coideal.subtype

@[simp] theorem cofreeProjOneMap_apply {K : Type u} [Field K] (X : ColoredModCat.{u, v} K)
    (x : (cofreeSimplyColoredStruct X).coideal) :
    cofreeProjOneMap X x =
      Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier (x : cofreeSimplyColoredCarrier X) :=
  (rfl)

/-- Composition of a colored-module morphism with `cofreeProjOneMap` preserves the bigrading. -/
theorem cofreeProjOneMap_comp_map_grade {K : Type u} [Field K]
    {X Y : ColoredModCat.{u, v} K} (g : X ⟶ Y) (s' s : X.Color)
    (x : (cofreeSimplyColoredStruct X).coideal)
    (hx : (x : cofreeSimplyColoredCarrier X) ∈ (cofreeSimplyColoredStruct X).piece s' s) :
    (g.toLinearMap ∘ₗ cofreeProjOneMap X) x ∈ Y.grade (g.colorMap s') (g.colorMap s) := by
  rw [LinearMap.comp_apply, cofreeProjOneMap_apply]
  exact g.map_grade s' s _ (cotensorProjOne_mem_grade_of_mem_piece X hx)

variable (K : Type u) [Field K]

/-- The cofree simply colored coalgebra functor `ColoredModCat K ⥤ SimplyColoredCoalgCat K`
sending `X = (V, S)` to `C(S, V) = CoT_{k[S]}(V)`. -/
@[expose] noncomputable def cofreeSimplyColoredFunctor :
    ColoredModCat.{u, v} K ⥤ SimplyColoredCoalgCat.{u, v} K where
  obj X := cofreeSimplyColoredObj X
  map {X Y} g :=
    radfordLiftHom g.colorMap (g.toLinearMap ∘ₗ cofreeProjOneMap X)
      (cofreeProjOneMap_comp_map_grade g)
  map_id X := by
    have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
    symm
    apply radfordLiftHom_unique
    · apply (Finsupp.mapDomainCoalgHomEquiv K X.Color X.Color).injective
      rw [Finsupp.mapDomainCoalgHomEquiv_apply, Finsupp.mapDomainCoalgHomEquiv_apply,
        SimplyColoredCoalgCat.Hom.mapDomainCoalgHom_colorMap, ColoredModCat.id_colorMap,
        Finsupp.mapDomainCoalgHom_id]
      exact Finsupp.coalgHom_ext_single fun s ↦ by simp
    · ext x; rfl
  map_comp {X Y Z} g h := by
    have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
    symm
    let G : cofreeSimplyColoredObj X ⟶ cofreeSimplyColoredObj Y :=
      radfordLiftHom g.colorMap (g.toLinearMap ∘ₗ cofreeProjOneMap X)
        (cofreeProjOneMap_comp_map_grade g)
    let H : cofreeSimplyColoredObj Y ⟶ cofreeSimplyColoredObj Z :=
      radfordLiftHom h.colorMap (h.toLinearMap ∘ₗ cofreeProjOneMap Y)
        (cofreeProjOneMap_comp_map_grade h)
    apply radfordLiftHom_unique (F := G ≫ H)
    · rw [simplyColored_hom_colorMap_comp G H, radfordLiftHom_colorMap, radfordLiftHom_colorMap]
      rfl
    · ext x
      have hxY : G.toCoalgHom (x : cofreeSimplyColoredCarrier X) ∈
          (cofreeSimplyColoredStruct Y).coideal := G.map_coideal x.2
      have hH_app := LinearMap.congr_fun (radfordLiftHom_projOne h.colorMap
        (h.toLinearMap ∘ₗ cofreeProjOneMap Y) (cofreeProjOneMap_comp_map_grade h))
        ⟨G.toCoalgHom (x : cofreeSimplyColoredCarrier X), hxY⟩
      have hG_app := LinearMap.congr_fun (radfordLiftHom_projOne g.colorMap
        (g.toLinearMap ∘ₗ cofreeProjOneMap X) (cofreeProjOneMap_comp_map_grade g)) x
      simp only [LinearMap.comp_apply, Submodule.coe_subtype, CoalgHom.toLinearMap_eq_ofClass,
        CoalgHom.coe_linearMapOfClass, cofreeProjOneMap_apply] at hH_app hG_app ⊢
      change Coalgebra.cotensorProjOne K (Z.Color →₀ K) Z.carrier
          (H.toCoalgHom (G.toCoalgHom (x : cofreeSimplyColoredCarrier X))) =
        h.toLinearMap (g.toLinearMap
          (Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier (x : cofreeSimplyColoredCarrier X)))
      rw [hH_app, hG_app]

@[simp] theorem cofreeSimplyColoredFunctor_obj (X : ColoredModCat.{u, v} K) :
    (cofreeSimplyColoredFunctor.{u, v} K).obj X = cofreeSimplyColoredObj X := (rfl)

private noncomputable def coidealEquivToRetraction {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) : sc.coideal ≃ₗ[R] sc.toRetraction.coideal :=
  LinearEquiv.ofEq sc.coideal sc.toRetraction.coideal (simplyColored_coideal_eq_toRetraction sc)

private lemma mem_toReduced_grade_of_mem_piece {R : Type u} {C : Type v} {G : Type w}
    [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
    (sc : SimplyColoredCoalgebra R C G) {g' g : G} {x : sc.coideal}
    (hx : (x : C) ∈ sc.piece g' g) :
    coidealEquivToRetraction sc x ∈ sc.toReduced.grade g' g := by
  rw [SimplyColoredCoalgebra.toReduced_grade, Submodule.mem_comap, Submodule.coe_subtype]
  exact hx

/-- Adjunction between the composite forgetful functor
`simplyToReducedFunctor K ⋙ forgetReducedToColored K` and `cofreeSimplyColoredFunctor K`. -/
noncomputable def forgetSimplyToColoredAdjunction [ConnectedSpace (PrimeSpectrum K)] :
    (simplyToReducedFunctor.{u, v} K ⋙ forgetReducedToColored.{u, v} K) ⊣
      cofreeSimplyColoredFunctor.{u, v} K :=
  Adjunction.mkOfHomEquiv
    { homEquiv := fun C X ↦
        { toFun := fun f ↦
            radfordLiftHom f.colorMap
              (f.toLinearMap ∘ₗ (coidealEquivToRetraction C.struct).toLinearMap)
              fun g' g x hx ↦ f.map_grade g' g _ (mem_toReduced_grade_of_mem_piece C.struct hx)
          invFun := fun F ↦
            { toLinearMap :=
                Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
                  F.toCoalgHom.toLinearMap ∘ₗ C.struct.toRetraction.coideal.subtype
              colorMap := F.colorMap
              map_grade := fun g' g x hx ↦ by
                let g₁ : C.Color := g'; let g₂ : C.Color := g
                let x' : C.struct.toRetraction.coideal := x
                have hx' : x' ∈ C.struct.toReduced.grade g₁ g₂ := hx
                rw [SimplyColoredCoalgebra.toReduced_grade, Submodule.mem_comap,
                  Submodule.coe_subtype] at hx'
                exact cotensorProjOne_mem_grade_of_mem_piece X
                  ((retract_comp_eq_mapDomain_iff_map_piece C.struct X F.toCoalgHom F.colorMap).mp
                    F.δ_comp_eq_mapDomain_comp_δ g₁ g₂ x' hx') }
          left_inv := fun f ↦ ColoredModCat.Hom.ext (LinearMap.ext fun x ↦ by
              have hproj := LinearMap.congr_fun (radfordLiftHom_projOne f.colorMap
                (f.toLinearMap ∘ₗ (coidealEquivToRetraction C.struct).toLinearMap)
                (fun g' g y hy ↦ f.map_grade g' g _ (mem_toReduced_grade_of_mem_piece C.struct hy)))
                ((coidealEquivToRetraction C.struct).symm x)
              simp only [LinearMap.comp_apply, Submodule.coe_subtype,
                CoalgHom.toLinearMap_eq_ofClass, CoalgHom.coe_linearMapOfClass] at hproj ⊢
              exact hproj)
            (radfordLiftHom_colorMap _ _ _)
          right_inv := fun F ↦
            (radfordLiftHom_unique _ _ _ F rfl (LinearMap.ext fun _ ↦ rfl)).symm }
      homEquiv_naturality_left_symm := fun {C' C X} u F ↦
        ColoredModCat.Hom.ext (LinearMap.ext fun x ↦ by
          let x' : C'.struct.toRetraction.coideal := x
          change Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier
              (F.toCoalgHom (u.toCoalgHom (x' : C'.carrier))) =
            Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier
              (F.toCoalgHom (u.coidealMap x' : C.carrier))
          rw [SimplyColoredCoalgCat.Hom.coe_coidealMap_apply])
          (simplyColored_hom_colorMap_comp u F)
      homEquiv_naturality_right := fun {C X Y} f g ↦ by
        symm
        let F : C ⟶ cofreeSimplyColoredObj X :=
          radfordLiftHom f.colorMap
            (f.toLinearMap ∘ₗ (coidealEquivToRetraction C.struct).toLinearMap)
            (fun g' g₀ x hx ↦ f.map_grade g' g₀ _ (mem_toReduced_grade_of_mem_piece C.struct hx))
        let G : cofreeSimplyColoredObj X ⟶ cofreeSimplyColoredObj Y :=
          radfordLiftHom g.colorMap (g.toLinearMap ∘ₗ cofreeProjOneMap X)
            (cofreeProjOneMap_comp_map_grade g)
        apply radfordLiftHom_unique (F := F ≫ G)
        · rw [simplyColored_hom_colorMap_comp F G]
          exact congrArg₂ (· ∘ ·) (radfordLiftHom_colorMap _ _ _) (radfordLiftHom_colorMap _ _ _)
        · ext x
          have hxX : F.toCoalgHom (x : C.carrier) ∈ (cofreeSimplyColoredStruct X).coideal :=
            F.map_coideal x.2
          have hG := LinearMap.congr_fun (radfordLiftHom_projOne g.colorMap
            (g.toLinearMap ∘ₗ cofreeProjOneMap X) (cofreeProjOneMap_comp_map_grade g))
            ⟨F.toCoalgHom (x : C.carrier), hxX⟩
          have hF := LinearMap.congr_fun (radfordLiftHom_projOne f.colorMap
            (f.toLinearMap ∘ₗ (coidealEquivToRetraction C.struct).toLinearMap)
            (fun g' g₀ y hy ↦ f.map_grade g' g₀ _ (mem_toReduced_grade_of_mem_piece C.struct hy))) x
          simp only [LinearMap.comp_apply, Submodule.coe_subtype, CoalgHom.toLinearMap_eq_ofClass,
            CoalgHom.coe_linearMapOfClass, cofreeProjOneMap_apply] at hG hF ⊢
          change Coalgebra.cotensorProjOne K (Y.Color →₀ K) Y.carrier
              (G.toCoalgHom (F.toCoalgHom (x : C.carrier))) =
            g.toLinearMap (f.toLinearMap (coidealEquivToRetraction C.struct x))
          rw [hG, hF]; rfl }

/-- Field specialization of `forgetSimplyToColoredAdjunction` using
`(simplyColoredEquivReducedField K).functor ⋙ forgetReducedToColored K`. -/
noncomputable def forgetSimplyToColoredAdjunctionField :
    ((simplyColoredEquivReducedField.{u, v} K).functor ⋙ forgetReducedToColored.{u, v} K) ⊣
      cofreeSimplyColoredFunctor.{u, v} K :=
  have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
  (forgetSimplyToColoredAdjunction.{u, v} K).ofNatIsoLeft
    (eqToIso (congrArg (· ⋙ forgetReducedToColored.{u, v} K)
      (simplyColoredEquivReduced_field_functor.{u, v} K).symm))

private noncomputable abbrev simplyEquivReducedExplicit [ConnectedSpace (PrimeSpectrum K)] :
    SimplyColoredCoalgCat.{u, v} K ≌ ReducedColoredCoalgCat.{u, v} K :=
  CategoryTheory.Equivalence.mk (simplyToReducedFunctor.{u, v} K) (reducedToSimplyFunctor.{u, v} K)
    ((simplyColoredEquivReducedField.{u, v} K).unitIso ≪≫
      eqToIso (congrArg₂ (· ⋙ ·) (simplyColoredEquivReduced_field_functor.{u, v} K)
        (simplyColoredEquivReduced_field_inverse.{u, v} K)))
    (eqToIso (congrArg₂ (· ⋙ ·) (simplyColoredEquivReduced_field_inverse.{u, v} K).symm
        (simplyColoredEquivReduced_field_functor.{u, v} K).symm) ≪≫
      (simplyColoredEquivReducedField.{u, v} K).counitIso)

/-- The **reduced cofree colored coalgebra** functor
`ColoredModCat K ⥤ ReducedColoredCoalgCat K`, sending `X = (V, S)` to the coideal
`ker(cotensorRetract) ≅ ⨁_{n > 0} V^{□ n}` of `C(S, V)`. -/
@[expose] noncomputable def reducedCofreeFunctor :
    ColoredModCat.{u, v} K ⥤ ReducedColoredCoalgCat.{u, v} K :=
  have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
  cofreeSimplyColoredFunctor.{u, v} K ⋙ simplyToReducedFunctor.{u, v} K

theorem reducedCofreeFunctor_obj [ConnectedSpace (PrimeSpectrum K)] (X : ColoredModCat.{u, v} K) :
    (reducedCofreeFunctor.{u, v} K).obj X =
      (simplyToReducedFunctor.{u, v} K).obj (cofreeSimplyColoredObj X) := rfl

end CofreeFunctor

section ReducedAdjunction

variable {K : Type u} [Field K]

/-- Counit morphism `π_V : (forgetReducedToColored K).obj ((reducedCofreeFunctor K).obj X) ⟶ X`
given by `cotensorProjOne` restricted to `ker(cotensorRetract)` and `id` on colors. -/
noncomputable def reducedCofreeCounit (X : ColoredModCat.{u, v} K) :
    (forgetReducedToColored.{u, v} K).obj ((reducedCofreeFunctor.{u, v} K).obj X) ⟶ X where
  toLinearMap :=
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ
      (cofreeSimplyColoredStruct X).toRetraction.coideal.subtype
  colorMap := _root_.id
  map_grade s' s x hx := by
    let s₁ : X.Color := s'; let s₂ : X.Color := s
    let x' : (cofreeSimplyColoredStruct X).toRetraction.coideal := x
    have hx' : x' ∈ (cofreeSimplyColoredStruct X).toReduced.grade s₁ s₂ := hx
    rw [SimplyColoredCoalgebra.toReduced_grade, Submodule.mem_comap, Submodule.coe_subtype] at hx'
    exact cotensorProjOne_mem_grade_of_mem_piece X hx'

@[simp] theorem reducedCofreeCounit_toLinearMap_apply (X : ColoredModCat.{u, v} K)
    (x : ((forgetReducedToColored.{u, v} K).obj ((reducedCofreeFunctor.{u, v} K).obj X)).carrier) :
    (reducedCofreeCounit X).toLinearMap x =
      Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier
        (x : (cofreeSimplyColoredStruct X).toRetraction.coideal).1 := (rfl)

@[simp] theorem reducedCofreeCounit_colorMap (X : ColoredModCat.{u, v} K) :
    (reducedCofreeCounit X).colorMap = _root_.id := (rfl)

private lemma forget_map_simplyToReduced_comp_counit [ConnectedSpace (PrimeSpectrum K)]
    {C : SimplyColoredCoalgCat.{u, v} K} {X : ColoredModCat.{u, v} K}
    (F : C ⟶ cofreeSimplyColoredObj X) :
    (forgetReducedToColored.{u, v} K).map ((simplyToReducedFunctor.{u, v} K).map F) ≫
        reducedCofreeCounit X =
      ((forgetSimplyToColoredAdjunction.{u, v} K).homEquiv C X).symm F := by
  rw [forgetSimplyToColoredAdjunction, Adjunction.mkOfHomEquiv_homEquiv]
  refine ColoredModCat.Hom.ext (LinearMap.ext fun x ↦ ?_) rfl
  let x' : C.struct.toRetraction.coideal := x
  change Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier
      (F.coidealMap x' : cofreeSimplyColoredCarrier X) =
    Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier (F.toCoalgHom (x' : C.carrier))
  rw [SimplyColoredCoalgCat.Hom.coe_coidealMap_apply]

/-- Explicit universal lift `A ⟶ (reducedCofreeFunctor K).obj X` associated to a colored module
morphism `f : (forgetReducedToColored K).obj A ⟶ X`. -/
noncomputable def reducedCofreeLift {A : ReducedColoredCoalgCat.{u, v} K}
    {X : ColoredModCat.{u, v} K} (f : (forgetReducedToColored.{u, v} K).obj A ⟶ X) :
    A ⟶ (reducedCofreeFunctor.{u, v} K).obj X :=
  have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
  let e := simplyEquivReducedExplicit.{u, v} K
  let f' : (forgetReducedToColored.{u, v} K).obj
      ((simplyToReducedFunctor.{u, v} K).obj ((reducedToSimplyFunctor.{u, v} K).obj A)) ⟶ X :=
    (forgetReducedToColored.{u, v} K).map (e.counitIso.hom.app A) ≫ f
  e.counitIso.inv.app A ≫
    (simplyToReducedFunctor.{u, v} K).map
      ((forgetSimplyToColoredAdjunction.{u, v} K).homEquiv
        ((reducedToSimplyFunctor.{u, v} K).obj A) X f')

/-- The universal lift `reducedCofreeLift f` satisfies `π_V ∘ F̄ = f`. -/
@[simp] theorem reducedCofreeLift_comp_counit {A : ReducedColoredCoalgCat.{u, v} K}
    {X : ColoredModCat.{u, v} K} (f : (forgetReducedToColored.{u, v} K).obj A ⟶ X) :
    (forgetReducedToColored.{u, v} K).map (reducedCofreeLift f) ≫ reducedCofreeCounit X = f := by
  have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
  let e := simplyEquivReducedExplicit.{u, v} K
  let cHom : (simplyToReducedFunctor.{u, v} K).obj ((reducedToSimplyFunctor.{u, v} K).obj A) ⟶ A :=
    e.counitIso.hom.app A
  let cInv : A ⟶ (simplyToReducedFunctor.{u, v} K).obj ((reducedToSimplyFunctor.{u, v} K).obj A) :=
    e.counitIso.inv.app A
  let π : (forgetReducedToColored.{u, v} K).obj
      ((simplyToReducedFunctor.{u, v} K).obj (cofreeSimplyColoredObj X)) ⟶ X :=
    reducedCofreeCounit X
  let f' := (forgetReducedToColored.{u, v} K).map cHom ≫ f
  let F : (reducedToSimplyFunctor.{u, v} K).obj A ⟶ cofreeSimplyColoredObj X :=
    (forgetSimplyToColoredAdjunction.{u, v} K).homEquiv ((reducedToSimplyFunctor.{u, v} K).obj A) X
      f'
  have hF : (forgetReducedToColored.{u, v} K).map ((simplyToReducedFunctor.{u, v} K).map F) ≫
      π = f' := by
    rw [forget_map_simplyToReduced_comp_counit]
    exact ((forgetSimplyToColoredAdjunction.{u, v} K).homEquiv _ _).left_inv f'
  have hinv : cInv ≫ cHom = 𝟙 A := e.counitIso.inv_hom_id_app A
  change (forgetReducedToColored.{u, v} K).map
      (cInv ≫ (simplyToReducedFunctor.{u, v} K).map F) ≫ π = f
  rw [CategoryTheory.Functor.map_comp, Category.assoc, hF]
  dsimp only [f']
  rw [← Category.assoc, ← CategoryTheory.Functor.map_comp, hinv,
    CategoryTheory.Functor.map_id, Category.id_comp]

/-- Uniqueness of the universal lift `reducedCofreeLift f` in `ReducedColoredCoalgCat K`. -/
theorem reducedCofreeLift_unique {A : ReducedColoredCoalgCat.{u, v} K}
    {X : ColoredModCat.{u, v} K} (f : (forgetReducedToColored.{u, v} K).obj A ⟶ X)
    (g : A ⟶ (reducedCofreeFunctor.{u, v} K).obj X)
    (hg : (forgetReducedToColored.{u, v} K).map g ≫ reducedCofreeCounit X = f) :
    g = reducedCofreeLift f := by
  have _ : ConnectedSpace (PrimeSpectrum K) := connectedSpace_primeSpectrum_of_field K
  let e := simplyEquivReducedExplicit.{u, v} K
  let cHom : (simplyToReducedFunctor.{u, v} K).obj ((reducedToSimplyFunctor.{u, v} K).obj A) ⟶ A :=
    e.counitIso.hom.app A
  let cInv : A ⟶ (simplyToReducedFunctor.{u, v} K).obj ((reducedToSimplyFunctor.{u, v} K).obj A) :=
    e.counitIso.inv.app A
  let π : (forgetReducedToColored.{u, v} K).obj
      ((simplyToReducedFunctor.{u, v} K).obj (cofreeSimplyColoredObj X)) ⟶ X :=
    reducedCofreeCounit X
  let g' : A ⟶ (simplyToReducedFunctor.{u, v} K).obj (cofreeSimplyColoredObj X) := g
  have hg' : (forgetReducedToColored.{u, v} K).map g' ≫ π = f := hg
  let f' := (forgetReducedToColored.{u, v} K).map cHom ≫ f
  let F : (reducedToSimplyFunctor.{u, v} K).obj A ⟶ cofreeSimplyColoredObj X :=
    e.fullyFaithfulFunctor.preimage (cHom ≫ g')
  have hmapF : (simplyToReducedFunctor.{u, v} K).map F = cHom ≫ g' :=
    e.fullyFaithfulFunctor.map_preimage _
  have hcomp :
      (forgetReducedToColored.{u, v} K).map ((simplyToReducedFunctor.{u, v} K).map F) ≫ π = f' := by
    rw [hmapF, CategoryTheory.Functor.map_comp, Category.assoc, hg']
  rw [forget_map_simplyToReduced_comp_counit] at hcomp
  have hFeq : F = (forgetSimplyToColoredAdjunction.{u, v} K).homEquiv
      ((reducedToSimplyFunctor.{u, v} K).obj A) X f' :=
    ((forgetSimplyToColoredAdjunction.{u, v} K).homEquiv _ _).symm.injective
      (hcomp.trans (((forgetSimplyToColoredAdjunction.{u, v} K).homEquiv _ _).left_inv f').symm)
  have hinv : cInv ≫ cHom = 𝟙 A := e.counitIso.inv_hom_id_app A
  have hcancel : g' = cInv ≫ (cHom ≫ g') := by rw [← Category.assoc, hinv, Category.id_comp]
  change g' = cInv ≫ (simplyToReducedFunctor.{u, v} K).map _
  rw [hcancel, ← hmapF, hFeq]

/-- Universal property of the reduced cofree colored coalgebra `(reducedCofreeFunctor K).obj X`. -/
theorem reducedCofree_universal_property (A : ReducedColoredCoalgCat.{u, v} K)
    (X : ColoredModCat.{u, v} K) (f : (forgetReducedToColored.{u, v} K).obj A ⟶ X) :
    ∃! g : A ⟶ (reducedCofreeFunctor.{u, v} K).obj X,
      (forgetReducedToColored.{u, v} K).map g ≫ reducedCofreeCounit X = f :=
  ⟨reducedCofreeLift f, reducedCofreeLift_comp_counit f, reducedCofreeLift_unique f⟩

end ReducedAdjunction

/-- The **forgetful–cofree adjunction** `forgetReducedToColored K ⊣ reducedCofreeFunctor K`
between reduced colored coalgebras and colored vector spaces over a field `K`. -/
noncomputable def forgetReducedToColoredAdjunction (K : Type u) [Field K] :
    forgetReducedToColored.{u, v} K ⊣ reducedCofreeFunctor.{u, v} K :=
  Adjunction.mkOfHomEquiv
    { homEquiv := fun A X ↦
        { toFun := reducedCofreeLift
          invFun := fun g ↦ (forgetReducedToColored.{u, v} K).map g ≫ reducedCofreeCounit X
          left_inv := reducedCofreeLift_comp_counit
          right_inv := fun g ↦ (reducedCofreeLift_unique _ g rfl).symm }
      homEquiv_naturality_left_symm := fun {A' A X} u g ↦ by
        change (forgetReducedToColored.{u, v} K).map (u ≫ g) ≫ reducedCofreeCounit X =
          (forgetReducedToColored.{u, v} K).map u ≫
            ((forgetReducedToColored.{u, v} K).map g ≫ reducedCofreeCounit X)
        rw [CategoryTheory.Functor.map_comp, Category.assoc]
      homEquiv_naturality_right := fun {A X Y} f h ↦ by
        symm
        apply reducedCofreeLift_unique
        have hcounit :
            (forgetReducedToColored.{u, v} K).map ((reducedCofreeFunctor.{u, v} K).map h) ≫
                reducedCofreeCounit Y =
              reducedCofreeCounit X ≫ h := by
          apply ColoredModCat.Hom.ext
          · ext x
            let x' : (cofreeSimplyColoredStruct X).toRetraction.coideal := x
            let H : cofreeSimplyColoredObj X ⟶ cofreeSimplyColoredObj Y :=
              (cofreeSimplyColoredFunctor.{u, v} K).map h
            change Coalgebra.cotensorProjOne K (Y.Color →₀ K) Y.carrier
                (H.coidealMap x' : cofreeSimplyColoredCarrier Y) =
              h.toLinearMap (Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier
                (x' : cofreeSimplyColoredCarrier X))
            rw [SimplyColoredCoalgCat.Hom.coe_coidealMap_apply]
            have hproj := LinearMap.congr_fun
              (radfordLiftHom_projOne (C := cofreeSimplyColoredObj X) h.colorMap
                (h.toLinearMap ∘ₗ cofreeProjOneMap X) (cofreeProjOneMap_comp_map_grade h))
              ((coidealEquivToRetraction (cofreeSimplyColoredStruct X)).symm x')
            simp only [LinearMap.comp_apply, Submodule.coe_subtype, CoalgHom.toLinearMap_eq_ofClass,
              CoalgHom.coe_linearMapOfClass, cofreeProjOneMap_apply] at hproj ⊢
            exact hproj
          · exact radfordLiftHom_colorMap _ _ _
        change (forgetReducedToColored.{u, v} K).map
            (reducedCofreeLift f ≫ (reducedCofreeFunctor.{u, v} K).map h) ≫
            reducedCofreeCounit Y = f ≫ h
        rw [CategoryTheory.Functor.map_comp, Category.assoc, hcounit, ← Category.assoc,
          reducedCofreeLift_comp_counit] }

@[simp] theorem forgetReducedToColoredAdjunction_homEquiv_apply {K : Type u} [Field K]
    {A : ReducedColoredCoalgCat.{u, v} K} {X : ColoredModCat.{u, v} K}
    (f : (forgetReducedToColored.{u, v} K).obj A ⟶ X) :
    (forgetReducedToColoredAdjunction.{u, v} K).homEquiv A X f = reducedCofreeLift f := by
  rw [forgetReducedToColoredAdjunction, Adjunction.mkOfHomEquiv_homEquiv]
  rfl

@[simp] theorem forgetReducedToColoredAdjunction_counit_app {K : Type u} [Field K]
    (X : ColoredModCat.{u, v} K) :
    (forgetReducedToColoredAdjunction.{u, v} K).counit.app X = reducedCofreeCounit X := by
  rw [forgetReducedToColoredAdjunction, Adjunction.mkOfHomEquiv_counit_app]
  change (forgetReducedToColored.{u, v} K).map (𝟙 ((reducedCofreeFunctor.{u, v} K).obj X)) ≫
      reducedCofreeCounit X = reducedCofreeCounit X
  rw [CategoryTheory.Functor.map_id, Category.id_comp]

/-! ### 5. Singleton Color Set Recovers the Cofree Coaugmented Conilpotent Coalgebra -/

section SingletonExample

/-- Any `K`-vector space `V` viewed as a colored vector space with singleton color set
`PUnit.{max u v + 1}` and trivial bigrading `grade _ _ = ⊤`. -/
@[expose] noncomputable def singletonColoredMod (K : Type u) [Field K] (V : Type (max u v))
    [AddCommGroup V] [Module K V] : ColoredModCat.{u, v} K :=
  ColoredModCat.ofBigraded V PUnit.{max u v + 1} (fun _ _ ↦ ⊤)
    (by rw [iSup_const])
    (by
      intro p
      rw [Submodule.disjoint_def]
      intro x _ hx
      have hbot : (⨆ (q : PUnit × PUnit) (_ : q ≠ p), (⊤ : Submodule K V)) = ⊥ :=
        iSup_eq_bot.mpr fun q ↦ iSup_eq_bot.mpr fun hne ↦ absurd (Subsingleton.elim q p) hne
      rwa [hbot, Submodule.mem_bot] at hx)

/-- Linear equivalence identifying the carrier of `singletonColoredMod K V` with `V`. -/
noncomputable def singletonColoredModCarrierEquiv (K : Type u) [Field K] (V : Type (max u v))
    [AddCommGroup V] [Module K V] : (singletonColoredMod.{u, v} K V).carrier ≃ₗ[K] V :=
  LinearEquiv.refl K V

/-- Equivalence identifying the color set of `singletonColoredMod K V` with `PUnit`. -/
def singletonColoredModColorEquiv (K : Type u) [Field K] (V : Type (max u v))
    [AddCommGroup V] [Module K V] : (singletonColoredMod.{u, v} K V).Color ≃ PUnit.{max u v + 1} :=
  Equiv.refl _

/-- Unique instance on the color set of `singletonColoredMod K V`. -/
instance instUniqueSingletonColoredModColor (K : Type u) [Field K] (V : Type (max u v))
    [AddCommGroup V] [Module K V] : Unique (singletonColoredMod.{u, v} K V).Color :=
  (singletonColoredModColorEquiv K V).unique

variable {K : Type u} [Field K]

/-- Canonical coaugmentation on `cofreeSimplyColoredCarrier X` when `X.Color` is a singleton. -/
@[instance_reducible] noncomputable def cofreeSimplyColoredCoaugmented
    (X : ColoredModCat.{u, v} K) [Unique X.Color] :
    Coalgebra.Coaugmented K (cofreeSimplyColoredCarrier X) :=
  ⟨((cofreeSimplyColoredStruct X).color default).toCoalgHom⟩

theorem cofreeSimplyColoredCoaugmented_unit (X : ColoredModCat.{u, v} K) [Unique X.Color] :
    let _ := cofreeSimplyColoredCoaugmented X
    Coalgebra.coaugUnit K (cofreeSimplyColoredCarrier X) =
      Coalgebra.cotensorInclZero K (X.Color →₀ K) X.carrier (Finsupp.single default 1) := by
  dsimp only
  let _ := cofreeSimplyColoredCoaugmented X
  rw [Coalgebra.coaugUnit_def]
  change ((cofreeSimplyColoredStruct X).color default).toCoalgHom 1 = _
  simp [GroupLike.toCoalgHom_apply]

/-- When `X.Color` is a singleton (`Unique X.Color`), `C(S, V) = CoT_{k[S]}(V)` is coaugmented
conilpotent. -/
theorem cofreeSimplyColored_isCoaugmentedConilpotent (X : ColoredModCat.{u, v} K)
    [Unique X.Color] :
    let _ := cofreeSimplyColoredCoaugmented X
    IsCoaugmentedConilpotent K (cofreeSimplyColoredCarrier X) := by
  let _ := cofreeSimplyColoredCoaugmented X
  rw [isCoaugmentedConilpotent_iff_coradicalSplitting_subsingleton]
  exact ⟨⟨cofreeSimplyColoredSplitting X⟩,
    (cofreeSimplyColoredStruct X).colorEquiv.symm.injective.subsingleton⟩

private noncomputable def coaugmentedUnitSimplyColored {C : Type w} [AddCommGroup C] [Module K C]
    [Coalgebra K C] [Coalgebra.Coaugmented K C] (hC : IsCoaugmentedConilpotent K C) :
    SimplyColoredCoalgebra K C Unit where
  color _ := Coalgebra.coaugGroupLike K C
  δ := (ringCoalgEquivUnitFinsupp K).toCoalgHom.comp (Coalgebra.counitCoalgHom K C)
  δ_color u := by
    cases u
    simp [CoalgHom.comp_apply, Coalgebra.counitCoalgHom_apply, Coalgebra.val_coaugGroupLike,
      Coalgebra.counit_coaugUnit]
  conilpotent := by
    let r : CoalgebraRetraction K C (Unit →₀ K) :=
      { ι := Finsupp.liftGroupLikeCoalgHom fun _ : Unit ↦ Coalgebra.coaugGroupLike K C
        δ := (ringCoalgEquivUnitFinsupp K).toCoalgHom.comp (Coalgebra.counitCoalgHom K C)
        retract := by
          apply Finsupp.coalgHom_ext_single; intro u; cases u
          simp [CoalgHom.comp_apply, Finsupp.liftGroupLikeCoalgHom_single,
            Coalgebra.counitCoalgHom_apply, Coalgebra.val_coaugGroupLike,
            Coalgebra.counit_coaugUnit] }
    have hidem : r.idem.toLinearMap =
        LinearMap.toSpanSingleton K C (Coalgebra.coaugUnit K C) ∘ₗ
          Coalgebra.counit (R := K) (A := C) := by
      ext y
      simp [r, CoalgHom.comp_apply, Coalgebra.counitCoalgHom_apply,
        Finsupp.liftGroupLikeCoalgHom_single, Coalgebra.val_coaugGroupLike]
    have hred : r.reducedComul = Coalgebra.reducedComul K C := by
      ext c
      rw [CoalgebraRetraction.reducedComul_apply, Coalgebra.reducedComul_apply, hidem,
        LinearMap.lTensor_comp, LinearMap.rTensor_comp, LinearMap.comp_apply, LinearMap.comp_apply,
        Coalgebra.lTensor_counit_comul, Coalgebra.rTensor_counit_comul]
      simp [LinearMap.lTensor_tmul, LinearMap.rTensor_tmul]; abel
    change r.IsConilpotent
    rw [CoalgebraRetraction.isConilpotent_def]
    intro x hx
    have hε : Coalgebra.counit (R := K) x = 0 := by
      have h0 : Finsupp.single () (Coalgebra.counit (R := K) x) = 0 := by
        simpa [r, CoalgebraRetraction.mem_coideal_iff, CoalgHom.comp_apply,
          Coalgebra.counitCoalgHom_apply] using hx
      simpa using congrArg (fun g : Unit →₀ K ↦ g ()) h0
    obtain ⟨n, hn⟩ := (isCoaugmentedConilpotent_def K C).mp hC x hε
    exact ⟨n, by rw [CoalgebraRetraction.iterReducedComul_def, hred]; exact hn⟩

private lemma coaugmentedUnitSimplyColored_δ_apply {C : Type w} [AddCommGroup C] [Module K C]
    [Coalgebra K C] [Coalgebra.Coaugmented K C] (hC : IsCoaugmentedConilpotent K C) (c : C) :
    (coaugmentedUnitSimplyColored hC).δ c = Finsupp.single () (Coalgebra.counit (R := K) c) := by
  change ringCoalgEquivUnitFinsupp K (Coalgebra.counitCoalgHom K C c) = _
  simp [Coalgebra.counitCoalgHom_apply]

/-- Specialization of Radford's theorem to a singleton color set (`Unique X.Color`): for any
coaugmented conilpotent coalgebra `C` and any `K`-linear map `f : ker ε →ₗ[K] X.carrier`, there
exists a unique coaugmented coalgebra homomorphism `F : C →ₗc[K] cofreeSimplyColoredCarrier X`
lifting `f` through `cotensorProjOne`. -/
theorem cofreeSimplyColored_coaugmented_universal (X : ColoredModCat.{u, v} K) [Unique X.Color]
    {C : Type w} [AddCommGroup C] [Module K C] [Coalgebra K C] [Coalgebra.Coaugmented K C]
    (hC : IsCoaugmentedConilpotent K C)
    (f : LinearMap.ker (Coalgebra.counit (R := K) (A := C)) →ₗ[K] X.carrier) :
    let _ := cofreeSimplyColoredCoaugmented X
    ∃! F : C →ₗc[K] cofreeSimplyColoredCarrier X,
      F.comp (Coalgebra.Coaugmented.coaug (R := K) (C := C)) =
          Coalgebra.Coaugmented.coaug (R := K) (C := cofreeSimplyColoredCarrier X) ∧
        Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ F.toLinearMap ∘ₗ
            (LinearMap.ker (Coalgebra.counit (R := K) (A := C))).subtype = f := by
  let _ := cofreeSimplyColoredCoaugmented X
  let sc : SimplyColoredCoalgebra K C Unit := coaugmentedUnitSimplyColored hC
  have hcoideal : sc.coideal = LinearMap.ker (Coalgebra.counit (R := K) (A := C)) := by
    ext x
    rw [sc.mem_coideal_iff, LinearMap.mem_ker, coaugmentedUnitSimplyColored_δ_apply]
    exact ⟨fun h ↦ by simpa using congrArg (fun g : Unit →₀ K ↦ g ()) h,
      fun h ↦ by simp [h]⟩
  let eker : sc.coideal ≃ₗ[K] LinearMap.ker (Coalgebra.counit (R := K) (A := C)) :=
    LinearEquiv.ofEq _ _ hcoideal
  let φ : Unit → X.Color := fun _ ↦ default
  have hgrade_top : X.grade default default = ⊤ := by
    have hsup := X.iSup_grade
    have hconst : (⨆ p : X.Color × X.Color, X.grade p.1 p.2) = X.grade default default := by
      refine le_antisymm (iSup_le fun p ↦ ?_) (le_iSup (fun p : X.Color × X.Color ↦ X.grade p.1 p.2)
        (default, default))
      rw [Subsingleton.elim p.1 default, Subsingleton.elim p.2 default]
    exact hconst.symm.trans hsup
  have hret_auto : ∀ F : C →ₗc[K] cofreeSimplyColoredCarrier X,
      (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier).comp F =
        (Finsupp.mapDomainCoalgHom K φ).comp sc.δ := fun F ↦ by
    apply CoalgHom.ext; intro c
    have hsingle : ∀ a : X.Color →₀ K, a = Finsupp.single default (Coalgebra.counit (R := K) a) :=
      fun a ↦ by
        have h1 : a = Finsupp.single default (a default) := by
          refine Finsupp.ext fun s ↦ ?_
          rw [Subsingleton.elim s default, Finsupp.single_eq_same]
        have h2 : Coalgebra.counit (R := K) a = a default := by
          conv_lhs => rw [h1]
          simp [Finsupp.counit_single, CommSemiring.counit_apply]
        rw [h2]; exact h1
    simp only [CoalgHom.comp_apply]
    rw [hsingle (Coalgebra.cotensorRetract K (X.Color →₀ K) X.carrier (F c)),
      CoalgHomClass.counit_comp_apply, CoalgHomClass.counit_comp_apply,
      coaugmentedUnitSimplyColored_δ_apply, Finsupp.mapDomainCoalgHom_single]
  have hcoaug_auto : ∀ F : C →ₗc[K] cofreeSimplyColoredCarrier X,
      F.comp (Coalgebra.Coaugmented.coaug (R := K) (C := C)) =
        Coalgebra.Coaugmented.coaug (R := K) (C := cofreeSimplyColoredCarrier X) := fun F ↦ by
    apply CoalgHom.ext; intro r
    have hsub : Subsingleton (GroupLike K (cofreeSimplyColoredCarrier X)) :=
      (cofreeSimplyColoredStruct X).colorEquiv.symm.injective.subsingleton
    have hunit : F (Coalgebra.coaugUnit K C) =
        Coalgebra.coaugUnit K (cofreeSimplyColoredCarrier X) := by
      have hgl : (⟨F (Coalgebra.coaugUnit K C),
          (Coalgebra.isGroupLikeElem_coaugUnit K C).map F⟩ :
          GroupLike K (cofreeSimplyColoredCarrier X)) =
          Coalgebra.coaugGroupLike K (cofreeSimplyColoredCarrier X) := Subsingleton.elim _ _
      simpa [Coalgebra.val_coaugGroupLike] using congrArg GroupLike.val hgl
    simp only [CoalgHom.comp_apply, Coalgebra.coaug_apply, map_smul, hunit]
  obtain ⟨F, ⟨_, hproj⟩, huniq⟩ := radford_universal_property sc X φ (f ∘ₗ eker.toLinearMap)
    (fun _ _ _ _ ↦ by rw [hgrade_top]; trivial)
  refine ⟨F, ⟨hcoaug_auto F, ?_⟩, fun F' ⟨_, hproj'⟩ ↦ ?_⟩
  · ext x
    have hx := LinearMap.congr_fun hproj (eker.symm x)
    simp only [LinearMap.comp_apply, Submodule.coe_subtype, LinearEquiv.coe_coe,
      LinearEquiv.apply_symm_apply] at hx ⊢
    exact hx
  · refine huniq F' ⟨hret_auto F', ?_⟩
    ext x
    have hx := LinearMap.congr_fun hproj' (eker x)
    simp only [LinearMap.comp_apply, Submodule.coe_subtype, LinearEquiv.coe_coe] at hx ⊢
    exact hx

/-- Concrete `PUnit` specialization: for any `K`-vector space `V`, the cofree simply colored
coalgebra over `singletonColoredMod K V` is coaugmented conilpotent and cofree among coaugmented
conilpotent coalgebras. -/
theorem cofreeSimplyColored_punit_universal (V : Type (max u v)) [AddCommGroup V] [Module K V]
    {C : Type w} [AddCommGroup C] [Module K C] [Coalgebra K C] [Coalgebra.Coaugmented K C]
    (hC : IsCoaugmentedConilpotent K C)
    (f : LinearMap.ker (Coalgebra.counit (R := K) (A := C)) →ₗ[K] V) :
    let X := singletonColoredMod.{u, v} K V
    let _ := cofreeSimplyColoredCoaugmented X
    IsCoaugmentedConilpotent K (cofreeSimplyColoredCarrier X) ∧
      ∃! F : C →ₗc[K] cofreeSimplyColoredCarrier X,
        F.comp (Coalgebra.Coaugmented.coaug (R := K) (C := C)) =
            Coalgebra.Coaugmented.coaug (R := K) (C := cofreeSimplyColoredCarrier X) ∧
          (singletonColoredModCarrierEquiv K V).toLinearMap ∘ₗ
              Coalgebra.cotensorProjOne K (X.Color →₀ K) X.carrier ∘ₗ F.toLinearMap ∘ₗ
              (LinearMap.ker (Coalgebra.counit (R := K) (A := C))).subtype = f := by
  let X := singletonColoredMod.{u, v} K V
  let _ := cofreeSimplyColoredCoaugmented X
  refine ⟨cofreeSimplyColored_isCoaugmentedConilpotent X, ?_⟩
  obtain ⟨F, ⟨hcoaug, hproj⟩, huniq⟩ := cofreeSimplyColored_coaugmented_universal X hC
    ((singletonColoredModCarrierEquiv K V).symm.toLinearMap ∘ₗ f)
  refine ⟨F, ⟨hcoaug, ?_⟩, fun F' ⟨hcoaug', hproj'⟩ ↦ ?_⟩
  · ext x
    have hx := LinearMap.congr_fun hproj x
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at hx ⊢
    rw [hx, LinearEquiv.apply_symm_apply]
  · refine huniq F' ⟨hcoaug', ?_⟩
    ext x
    have hx := LinearMap.congr_fun hproj' x
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at hx ⊢
    rw [← hx, LinearEquiv.symm_apply_apply]

end SingletonExample

end Papers.arxiv_2301_08462

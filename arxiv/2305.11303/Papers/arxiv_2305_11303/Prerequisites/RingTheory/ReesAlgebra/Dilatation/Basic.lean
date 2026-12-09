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

public import Mathlib.Algebra.Algebra.Basic
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
public import Mathlib.Algebra.Polynomial.Basic
public import Mathlib.RingTheory.Ideal.Maps

import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Ring.NonZeroDivisors
import Mathlib.Tactic.Ring

/-!
# Multi-Centered Dilatations of Commutative Rings

Given a commutative semiring `A` and a multicenter `M = {(M_i, a_i)}_{i ∈ I}` consisting of an
index type `I`, a family of ideals `M_i ≤ A`, and a family of elements `a_i ∈ A`, the
multi-centered dilatation `A[M]` is the universal `A`-algebra in which each `a_i` becomes a
non-zero-divisor and each extended ideal `M_i A[M]` becomes contained in `a_i A[M]`.

Explicitly, setting `L_i := M_i + (a_i)`, `L^ν := ∏ i, L_i^(ν i)`, and `a^ν := ∏ i, a_i^(ν i)`
for finitely supported multi-exponents `ν : I →₀ ℕ`, elements of `A[M]` are equivalence classes of
pairs `(ν, x)` with `x ∈ L^ν` modulo `(ν, x) ~ (μ, y)` whenever `a^(κ + μ) * x = a^(κ + ν) * y`
for some `κ : I →₀ ℕ`.

## Main declarations

* `PaperLib.RingTheory.Multicenter`: bundled multicenter `(index, ideal, elem)` over a commutative
  semiring `A`.
* `PaperLib.RingTheory.Multicenter.largeIdeal`, `PaperLib.RingTheory.Multicenter.familyPow`,
  `PaperLib.RingTheory.Multicenter.prodLargeIdealPower`: enlarged ideals `M_i + (a_i)`, denominator
  multi-powers `a^ν`, and ideal products `L^ν`, with `@[simp]` evaluation lemmas and additive and
  multiplicative closure lemmas.
* `PaperLib.RingTheory.Multicenter.PreDil`, `PaperLib.RingTheory.Multicenter.dilRel`,
  `PaperLib.RingTheory.Multicenter.dilSetoid`, `PaperLib.RingTheory.Multicenter.Dilatation`:
  pre-dilatation representatives, equivalence relation, setoid, and quotient dilatation `A[M]`.
* `PaperLib.RingTheory.Multicenter.instCommSemiringDilatation`,
  `PaperLib.RingTheory.Multicenter.instCommRingDilatation`,
  `PaperLib.RingTheory.Multicenter.instAlgebraDilatation`: commutative semiring, commutative ring,
  and `A`-algebra structures on `M.Dilatation`.
* `PaperLib.RingTheory.Multicenter.Dilatation.frac`,
  `PaperLib.RingTheory.Multicenter.Dilatation.fracSingle`,
  `PaperLib.RingTheory.Multicenter.Dilatation.induction_on`: fraction constructors and induction
  principle.
* `PaperLib.RingTheory.Multicenter.Dilatation.algebraMap_familyPow_mul_frac`,
  `PaperLib.RingTheory.Multicenter.Dilatation.algebraMap_elem_pow_mul_frac`,
  `PaperLib.RingTheory.Multicenter.Dilatation.algebraMap_elem_mul_fracSingle`,
  `PaperLib.RingTheory.Multicenter.Dilatation.map_ideal_le_span_elem`,
  `PaperLib.RingTheory.Multicenter.Dilatation.nonZeroDivisor_algebraMap_elem`,
  `PaperLib.RingTheory.Multicenter.Dilatation.nonZeroDivisor_algebraMap_familyPow`,
  `PaperLib.RingTheory.Multicenter.Dilatation.algebraMap_mem_nonZeroDivisors_of_mem_nonZeroDivisors`
  — fundamental fraction identities, ideal divisibility, and non-zero-divisor properties.
* `PaperLib.RingTheory.intPolynomialTwoXMulticenter`,
  `PaperLib.RingTheory.intPolynomialTwoXGenerator`: concrete non-vacuity and proper-overring
  non-localization witnesses on `ℤ[X]` with `M = (X)` and `a = 2`.
-/

public section

universe u v w

namespace PaperLib.RingTheory

/-- A multicenter in a commutative semiring `A`, consisting of an index type `index`, a family
of center ideals `ideal`, and a family of denominator elements `elem`. -/
structure Multicenter.{u', w'} (A : Type u') [CommSemiring A] where
  /-- Index type of the multicenter. -/
  index : Type w'
  /-- Family of center ideals `M_i ≤ A`. -/
  ideal : index → Ideal A
  /-- Family of denominator elements `a_i ∈ A`. -/
  elem : index → A

namespace Multicenter

section CommSemiring

variable {A : Type u} [CommSemiring A] (M : Multicenter.{u, w} A)

/-- For each index `i`, the enlarged center ideal `L_i := M_i + (a_i)`. -/
@[expose]
def largeIdeal (i : M.index) : Ideal A :=
  M.ideal i + Ideal.span {M.elem i}

@[grind =]
theorem largeIdeal_def (i : M.index) :
    M.largeIdeal i = M.ideal i + Ideal.span {M.elem i} :=
  rfl

theorem ideal_le_largeIdeal (i : M.index) : M.ideal i ≤ M.largeIdeal i :=
  le_sup_left

theorem span_elem_le_largeIdeal (i : M.index) : Ideal.span {M.elem i} ≤ M.largeIdeal i :=
  le_sup_right

theorem elem_mem_largeIdeal (i : M.index) : M.elem i ∈ M.largeIdeal i :=
  M.span_elem_le_largeIdeal i (Ideal.subset_span (Set.mem_singleton _))

theorem mem_largeIdeal_of_mem_ideal {i : M.index} {x : A} (hx : x ∈ M.ideal i) :
    x ∈ M.largeIdeal i :=
  M.ideal_le_largeIdeal i hx

/-- Multi-index denominator power `a^ν := ∏ i, (M.elem i) ^ (ν i)`. -/
@[expose]
noncomputable def familyPow (ν : M.index →₀ ℕ) : A :=
  ν.prod fun i n ↦ M.elem i ^ n

theorem familyPow_def (ν : M.index →₀ ℕ) :
    M.familyPow ν = ν.prod fun i n ↦ M.elem i ^ n :=
  rfl

@[simp, grind =]
theorem familyPow_zero : M.familyPow 0 = 1 :=
  Finsupp.prod_zero_index

@[simp, grind =]
theorem familyPow_single (i : M.index) (n : ℕ) :
    M.familyPow (Finsupp.single i n) = M.elem i ^ n :=
  Finsupp.prod_single_index (pow_zero _)

theorem familyPow_add (ν₁ ν₂ : M.index →₀ ℕ) :
    M.familyPow (ν₁ + ν₂) = M.familyPow ν₁ * M.familyPow ν₂ :=
  Finsupp.prod_add_index' (fun _ ↦ pow_zero _) (fun _ _ _ ↦ pow_add _ _ _)

/-- Multi-index enlarged ideal product `L^ν := ∏ i, (M_i + (a_i)) ^ (ν i)`. -/
@[expose]
noncomputable def prodLargeIdealPower (ν : M.index →₀ ℕ) : Ideal A :=
  ν.prod fun i n ↦ M.largeIdeal i ^ n

theorem prodLargeIdealPower_def (ν : M.index →₀ ℕ) :
    M.prodLargeIdealPower ν = ν.prod fun i n ↦ M.largeIdeal i ^ n :=
  rfl

@[simp, grind =]
theorem prodLargeIdealPower_zero : M.prodLargeIdealPower 0 = ⊤ := by
  simp [prodLargeIdealPower]

@[simp, grind =]
theorem prodLargeIdealPower_single (i : M.index) (n : ℕ) :
    M.prodLargeIdealPower (Finsupp.single i n) = M.largeIdeal i ^ n :=
  Finsupp.prod_single_index (pow_zero _)

theorem prodLargeIdealPower_add (ν₁ ν₂ : M.index →₀ ℕ) :
    M.prodLargeIdealPower (ν₁ + ν₂) =
      M.prodLargeIdealPower ν₁ * M.prodLargeIdealPower ν₂ :=
  Finsupp.prod_add_index' (fun _ ↦ pow_zero _) (fun _ _ _ ↦ pow_add _ _ _)

theorem familyPow_mem_prodLargeIdealPower (ν : M.index →₀ ℕ) :
    M.familyPow ν ∈ M.prodLargeIdealPower ν := by
  rw [familyPow, prodLargeIdealPower, Finsupp.prod, Finsupp.prod]
  exact Ideal.prod_mem_prod fun i _ ↦ Ideal.pow_mem_pow (M.elem_mem_largeIdeal i) (ν i)

theorem mul_mem_prodLargeIdealPower_add {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂) :
    x₁ * x₂ ∈ M.prodLargeIdealPower (ν₁ + ν₂) := by
  rw [M.prodLargeIdealPower_add]
  exact Ideal.mul_mem_mul hx₁ hx₂

theorem add_mem_prodLargeIdealPower_add {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂) :
    M.familyPow ν₂ * x₁ + M.familyPow ν₁ * x₂ ∈ M.prodLargeIdealPower (ν₁ + ν₂) := by
  refine Ideal.add_mem _ ?_ ?_
  · rw [add_comm]
    exact M.mul_mem_prodLargeIdealPower_add (M.familyPow_mem_prodLargeIdealPower ν₂) hx₁
  · exact M.mul_mem_prodLargeIdealPower_add (M.familyPow_mem_prodLargeIdealPower ν₁) hx₂

/-- Pre-dilatation representatives `(exp, num)` with `num ∈ L^exp`. -/
structure PreDil where
  /-- Multi-exponent `ν : M.index →₀ ℕ`. -/
  exp : M.index →₀ ℕ
  /-- Numerator `x ∈ L^ν`. -/
  num : A
  /-- Membership proof `num ∈ M.prodLargeIdealPower exp`. -/
  mem : num ∈ M.prodLargeIdealPower exp

theorem PreDil.ext {p q : M.PreDil} (h₁ : p.exp = q.exp) (h₂ : p.num = q.num) : p = q := by
  rcases p with ⟨e₁, n₁, m₁⟩
  rcases q with ⟨e₂, n₂, m₂⟩
  dsimp at h₁ h₂
  subst h₁ h₂
  rfl

/-- Equivalence relation on `M.PreDil`: `(ν, x) ~ (μ, y)` iff there exists `κ : M.index →₀ ℕ`
such that `a^(κ + μ) * x = a^(κ + ν) * y`. -/
@[expose]
def dilRel (p q : M.PreDil) : Prop :=
  ∃ κ : M.index →₀ ℕ, M.familyPow (κ + q.exp) * p.num = M.familyPow (κ + p.exp) * q.num

theorem dilRel_def (p q : M.PreDil) :
    M.dilRel p q ↔
      ∃ κ : M.index →₀ ℕ, M.familyPow (κ + q.exp) * p.num = M.familyPow (κ + p.exp) * q.num :=
  Iff.rfl

theorem dilRel_refl (p : M.PreDil) : M.dilRel p p :=
  ⟨0, rfl⟩

theorem dilRel_symm {p q : M.PreDil} (h : M.dilRel p q) : M.dilRel q p :=
  h.imp fun _ hκ ↦ hκ.symm

theorem dilRel_trans {p q r : M.PreDil} (h₁ : M.dilRel p q) (h₂ : M.dilRel q r) :
    M.dilRel p r := by
  rcases h₁ with ⟨κ₁, h₁⟩
  rcases h₂ with ⟨κ₂, h₂⟩
  refine ⟨κ₁ + κ₂ + q.exp, ?_⟩
  simp only [M.familyPow_add] at h₁ h₂ ⊢
  calc
    M.familyPow κ₁ * M.familyPow κ₂ * M.familyPow q.exp * M.familyPow r.exp * p.num
        = M.familyPow κ₂ * M.familyPow r.exp *
            (M.familyPow κ₁ * M.familyPow q.exp * p.num) := by ring
    _ = M.familyPow κ₂ * M.familyPow r.exp *
          (M.familyPow κ₁ * M.familyPow p.exp * q.num) := by rw [h₁]
    _ = M.familyPow κ₁ * M.familyPow p.exp *
          (M.familyPow κ₂ * M.familyPow r.exp * q.num) := by ring
    _ = M.familyPow κ₁ * M.familyPow p.exp *
          (M.familyPow κ₂ * M.familyPow q.exp * r.num) := by rw [h₂]
    _ = M.familyPow κ₁ * M.familyPow κ₂ * M.familyPow q.exp * M.familyPow p.exp * r.num := by ring

theorem dilRel_equivalence : Equivalence M.dilRel where
  refl := M.dilRel_refl
  symm := M.dilRel_symm
  trans := M.dilRel_trans

/-- Setoid on `M.PreDil` defining the multi-centered dilatation `A[M]`. -/
@[expose]
def dilSetoid : Setoid M.PreDil where
  r := M.dilRel
  iseqv := M.dilRel_equivalence

/-- The multi-centered dilatation `A[M]` of a commutative semiring `A` along a multicenter `M`. -/
@[expose]
def Dilatation : Type (max u w) :=
  Quotient M.dilSetoid

noncomputable instance instCommSemiringDilatation : CommSemiring M.Dilatation where
  zero := Quotient.mk M.dilSetoid ⟨0, 0, (M.prodLargeIdealPower 0).zero_mem⟩
  one := Quotient.mk M.dilSetoid
    ⟨0, 1, by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top⟩
  add := Quotient.lift₂
    (fun p q ↦ Quotient.mk M.dilSetoid
      ⟨p.exp + q.exp, M.familyPow q.exp * p.num + M.familyPow p.exp * q.num,
        M.add_mem_prodLargeIdealPower_add p.mem q.mem⟩)
    (fun p₁ q₁ p₂ q₂ ⟨κ₁, hp⟩ ⟨κ₂, hq⟩ ↦ Quotient.sound ⟨κ₁ + κ₂, by
      dsimp only
      simp only [M.familyPow_add] at hp hq ⊢
      calc
        M.familyPow κ₁ * M.familyPow κ₂ * (M.familyPow p₂.exp * M.familyPow q₂.exp) *
            (M.familyPow q₁.exp * p₁.num + M.familyPow p₁.exp * q₁.num)
            = M.familyPow κ₂ * M.familyPow q₂.exp * M.familyPow q₁.exp *
                (M.familyPow κ₁ * M.familyPow p₂.exp * p₁.num) +
              M.familyPow κ₁ * M.familyPow p₂.exp * M.familyPow p₁.exp *
                (M.familyPow κ₂ * M.familyPow q₂.exp * q₁.num) := by ring
        _ = M.familyPow κ₂ * M.familyPow q₂.exp * M.familyPow q₁.exp *
                (M.familyPow κ₁ * M.familyPow p₁.exp * p₂.num) +
              M.familyPow κ₁ * M.familyPow p₂.exp * M.familyPow p₁.exp *
                (M.familyPow κ₂ * M.familyPow q₁.exp * q₂.num) := by rw [hp, hq]
        _ = M.familyPow κ₁ * M.familyPow κ₂ * (M.familyPow p₁.exp * M.familyPow q₁.exp) *
              (M.familyPow q₂.exp * p₂.num + M.familyPow p₂.exp * q₂.num) := by ring⟩)
  mul := Quotient.lift₂
    (fun p q ↦ Quotient.mk M.dilSetoid
      ⟨p.exp + q.exp, p.num * q.num, M.mul_mem_prodLargeIdealPower_add p.mem q.mem⟩)
    (fun p₁ q₁ p₂ q₂ ⟨κ₁, hp⟩ ⟨κ₂, hq⟩ ↦ Quotient.sound ⟨κ₁ + κ₂, by
      dsimp only
      simp only [M.familyPow_add] at hp hq ⊢
      calc
        M.familyPow κ₁ * M.familyPow κ₂ * (M.familyPow p₂.exp * M.familyPow q₂.exp) *
            (p₁.num * q₁.num)
            = (M.familyPow κ₁ * M.familyPow p₂.exp * p₁.num) *
                (M.familyPow κ₂ * M.familyPow q₂.exp * q₁.num) := by ring
        _ = (M.familyPow κ₁ * M.familyPow p₁.exp * p₂.num) *
              (M.familyPow κ₂ * M.familyPow q₁.exp * q₂.num) := by rw [hp, hq]
        _ = M.familyPow κ₁ * M.familyPow κ₂ * (M.familyPow p₁.exp * M.familyPow q₁.exp) *
              (p₂.num * q₂.num) := by ring⟩)
  nsmul n := Quotient.lift
    (fun p ↦ Quotient.mk M.dilSetoid
      ⟨p.exp, (n : A) * p.num, (M.prodLargeIdealPower p.exp).mul_mem_left (n : A) p.mem⟩)
    (fun p q ⟨κ, hκ⟩ ↦ Quotient.sound ⟨κ, by
      dsimp only
      calc
        M.familyPow (κ + q.exp) * ((n : A) * p.num)
            = (n : A) * (M.familyPow (κ + q.exp) * p.num) := by ring
        _ = (n : A) * (M.familyPow (κ + p.exp) * q.num) := by rw [hκ]
        _ = M.familyPow (κ + p.exp) * ((n : A) * q.num) := by ring⟩)
  natCast n := Quotient.mk M.dilSetoid
    ⟨0, n, by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top⟩
  add_assoc x y z := by
    refine Quotient.inductionOn₃ x y z fun p q r ↦ Quotient.sound ⟨0, ?_⟩
    simp only [zero_add, M.familyPow_add]
    ring
  zero_add x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  add_zero x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  nsmul_zero x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  nsmul_succ n x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp only [zero_add, M.familyPow_add, Nat.cast_succ]
    ring
  add_comm x y := by
    refine Quotient.inductionOn₂ x y fun p q ↦ Quotient.sound ⟨0, ?_⟩
    dsimp only
    rw [add_comm p.exp q.exp, add_comm (M.familyPow q.exp * p.num)]
  left_distrib x y z := by
    refine Quotient.inductionOn₃ x y z fun p q r ↦ Quotient.sound ⟨0, ?_⟩
    simp only [zero_add, M.familyPow_add]
    ring
  right_distrib x y z := by
    refine Quotient.inductionOn₃ x y z fun p q r ↦ Quotient.sound ⟨0, ?_⟩
    simp only [zero_add, M.familyPow_add]
    ring
  zero_mul x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  mul_zero x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  mul_assoc x y z := by
    refine Quotient.inductionOn₃ x y z fun p q r ↦ Quotient.sound ⟨0, ?_⟩
    dsimp only
    rw [add_assoc p.exp q.exp r.exp, mul_assoc p.num q.num r.num]
  one_mul x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  mul_one x := by
    refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp
  mul_comm x y := by
    refine Quotient.inductionOn₂ x y fun p q ↦ Quotient.sound ⟨0, ?_⟩
    dsimp only
    rw [add_comm p.exp q.exp, mul_comm p.num q.num]
  natCast_zero := Quotient.sound ⟨0, by simp⟩
  natCast_succ n := by
    refine Quotient.sound ⟨0, ?_⟩
    simp

noncomputable instance instAlgebraDilatation : Algebra A M.Dilatation where
  smul r := Quotient.lift
    (fun p ↦ Quotient.mk M.dilSetoid
      ⟨p.exp, r * p.num, (M.prodLargeIdealPower p.exp).mul_mem_left r p.mem⟩)
    (fun p q ⟨κ, hκ⟩ ↦ Quotient.sound ⟨κ, by
      dsimp only
      calc
        M.familyPow (κ + q.exp) * (r * p.num)
            = r * (M.familyPow (κ + q.exp) * p.num) := by ring
        _ = r * (M.familyPow (κ + p.exp) * q.num) := by rw [hκ]
        _ = M.familyPow (κ + p.exp) * (r * q.num) := by ring⟩)
  algebraMap :=
    { toFun r := Quotient.mk M.dilSetoid
        ⟨0, r, by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top⟩
      map_one' := Quotient.sound ⟨0, by simp⟩
      map_mul' _ _ := Quotient.sound ⟨0, by simp⟩
      map_zero' := Quotient.sound ⟨0, by simp⟩
      map_add' _ _ := Quotient.sound ⟨0, by simp⟩ }
  commutes' _ z := mul_comm _ z
  smul_def' _ z := by
    refine Quotient.inductionOn z fun p ↦ Quotient.sound ⟨0, ?_⟩
    simp

namespace Dilatation

variable {M}

/-- Canonical fraction `[x / a^ν]` in `M.Dilatation` for `ν : M.index →₀ ℕ` and `x ∈ L^ν`. -/
@[expose]
def frac (M : Multicenter.{u, w} A) (ν : M.index →₀ ℕ) (x : A)
    (hx : x ∈ M.prodLargeIdealPower ν) :
    M.Dilatation :=
  Quotient.mk M.dilSetoid ⟨ν, x, hx⟩

/-- Single-center fraction `[x / a_i]` in `M.Dilatation` for `i : M.index` and `x ∈ M_i + (a_i)`. -/
@[expose]
noncomputable def fracSingle (M : Multicenter.{u, w} A) (i : M.index) (x : A)
    (hx : x ∈ M.largeIdeal i) :
    M.Dilatation :=
  frac M (Finsupp.single i 1) x (by simpa only [prodLargeIdealPower_single, pow_one] using hx)

theorem fracSingle_def (M : Multicenter.{u, w} A) (i : M.index) (x : A)
    (hx : x ∈ M.largeIdeal i) :
    fracSingle M i x hx = frac M (Finsupp.single i 1) x
      (by simpa only [prodLargeIdealPower_single, pow_one] using hx) :=
  rfl

/-- Induction principle for `M.Dilatation`: every element has the form `frac M ν x hx`. -/
protected theorem induction_on {M : Multicenter.{u, w} A} {motive : M.Dilatation → Prop}
    (z : M.Dilatation)
    (h : ∀ (ν : M.index →₀ ℕ) (x : A) (hx : x ∈ M.prodLargeIdealPower ν),
      motive (frac M ν x hx)) :
    motive z :=
  Quotient.inductionOn z fun p ↦ h p.exp p.num p.mem

/-- Binary induction principle for `M.Dilatation`. -/
protected theorem induction_on₂ {M : Multicenter.{u, w} A}
    {motive : M.Dilatation → M.Dilatation → Prop} (z₁ z₂ : M.Dilatation)
    (h : ∀ (ν₁ : M.index →₀ ℕ) (x₁ : A) (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁)
      (ν₂ : M.index →₀ ℕ) (x₂ : A) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂),
      motive (frac M ν₁ x₁ hx₁) (frac M ν₂ x₂ hx₂)) :
    motive z₁ z₂ :=
  Quotient.inductionOn₂ z₁ z₂ fun p q ↦ h p.exp p.num p.mem q.exp q.num q.mem

/-- Descend a fraction-level operation respecting `dilRel` to a function out of `M.Dilatation`. -/
@[expose]
def liftOn {M : Multicenter.{u, w} A} {β : Sort*} (z : M.Dilatation)
    (f : ∀ (ν : M.index →₀ ℕ) (x : A), x ∈ M.prodLargeIdealPower ν → β)
    (hf : ∀ {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
      (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂)
      (κ : M.index →₀ ℕ),
      M.familyPow (κ + ν₂) * x₁ = M.familyPow (κ + ν₁) * x₂ →
      f ν₁ x₁ hx₁ = f ν₂ x₂ hx₂) :
    β :=
  Quotient.liftOn z (fun p ↦ f p.exp p.num p.mem)
    (fun _ _ ⟨κ, hκ⟩ ↦ hf _ _ κ hκ)

@[simp]
theorem liftOn_frac {M : Multicenter.{u, w} A} {β : Sort*}
    (f : ∀ (ν : M.index →₀ ℕ) (x : A), x ∈ M.prodLargeIdealPower ν → β)
    (hf : ∀ {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
      (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂)
      (κ : M.index →₀ ℕ),
      M.familyPow (κ + ν₂) * x₁ = M.familyPow (κ + ν₁) * x₂ →
      f ν₁ x₁ hx₁ = f ν₂ x₂ hx₂)
    (ν : M.index →₀ ℕ) (x : A) (hx : x ∈ M.prodLargeIdealPower ν) :
    liftOn (frac M ν x hx) f hf = f ν x hx :=
  rfl

theorem frac_eq_iff {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂) :
    frac M ν₁ x₁ hx₁ = frac M ν₂ x₂ hx₂ ↔
      ∃ κ : M.index →₀ ℕ, M.familyPow (κ + ν₂) * x₁ = M.familyPow (κ + ν₁) * x₂ :=
  Quotient.eq (r := M.dilSetoid)

theorem frac_sound {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂)
    (κ : M.index →₀ ℕ) (h : M.familyPow (κ + ν₂) * x₁ = M.familyPow (κ + ν₁) * x₂) :
    frac M ν₁ x₁ hx₁ = frac M ν₂ x₂ hx₂ :=
  Quotient.sound ⟨κ, h⟩

@[simp]
theorem frac_zero : frac M 0 0 (M.prodLargeIdealPower 0).zero_mem = 0 :=
  rfl

@[simp]
theorem frac_one :
    frac M 0 1 (by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top) = 1 :=
  rfl

theorem frac_add {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂) :
    frac M ν₁ x₁ hx₁ + frac M ν₂ x₂ hx₂ =
      frac M (ν₁ + ν₂) (M.familyPow ν₂ * x₁ + M.familyPow ν₁ * x₂)
        (M.add_mem_prodLargeIdealPower_add hx₁ hx₂) :=
  rfl

theorem frac_mul {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂) :
    frac M ν₁ x₁ hx₁ * frac M ν₂ x₂ hx₂ =
      frac M (ν₁ + ν₂) (x₁ * x₂) (M.mul_mem_prodLargeIdealPower_add hx₁ hx₂) :=
  rfl

theorem algebraMap_eq_frac (r : A) :
    algebraMap A M.Dilatation r =
      frac M 0 r (by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top) :=
  rfl

theorem smul_frac (r : A) {ν : M.index →₀ ℕ} {x : A} (hx : x ∈ M.prodLargeIdealPower ν) :
    r • frac M ν x hx = frac M ν (r * x) ((M.prodLargeIdealPower ν).mul_mem_left r hx) :=
  rfl

@[simp]
theorem algebraMap_familyPow_mul_frac (M : Multicenter.{u, w} A) (ν : M.index →₀ ℕ) (x : A)
    (hx : x ∈ M.prodLargeIdealPower ν) :
    algebraMap A M.Dilatation (M.familyPow ν) * frac M ν x hx = algebraMap A M.Dilatation x := by
  rw [algebraMap_eq_frac, frac_mul, algebraMap_eq_frac]
  exact frac_sound _ _ 0 (by simp)

@[simp]
theorem algebraMap_elem_pow_mul_frac (M : Multicenter.{u, w} A) (i : M.index) (n : ℕ) (x : A)
    (hx : x ∈ M.prodLargeIdealPower (Finsupp.single i n)) :
    algebraMap A M.Dilatation (M.elem i) ^ n * frac M (Finsupp.single i n) x hx =
      algebraMap A M.Dilatation x := by
  rw [← map_pow, ← M.familyPow_single i n]
  exact algebraMap_familyPow_mul_frac M (Finsupp.single i n) x hx

@[simp]
theorem algebraMap_elem_mul_fracSingle (M : Multicenter.{u, w} A) (i : M.index) (x : A)
    (hx : x ∈ M.largeIdeal i) :
    algebraMap A M.Dilatation (M.elem i) * fracSingle M i x hx =
      algebraMap A M.Dilatation x := by
  have hx' : x ∈ M.prodLargeIdealPower (Finsupp.single i 1) := by
    simpa only [prodLargeIdealPower_single, pow_one] using hx
  simpa only [fracSingle, pow_one] using algebraMap_elem_pow_mul_frac M i 1 x hx'

theorem map_ideal_le_span_elem (M : Multicenter.{u, w} A) (i : M.index) :
    Ideal.map (algebraMap A M.Dilatation) (M.ideal i) ≤
      Ideal.span {algebraMap A M.Dilatation (M.elem i)} := by
  rw [Ideal.map_le_iff_le_comap]
  intro x hx
  rw [Ideal.mem_comap, Ideal.mem_span_singleton]
  refine ⟨fracSingle M i x (M.mem_largeIdeal_of_mem_ideal hx), ?_⟩
  exact (algebraMap_elem_mul_fracSingle M i x (M.mem_largeIdeal_of_mem_ideal hx)).symm

theorem map_largeIdeal_le_span_elem (M : Multicenter.{u, w} A) (i : M.index) :
    Ideal.map (algebraMap A M.Dilatation) (M.largeIdeal i) ≤
      Ideal.span {algebraMap A M.Dilatation (M.elem i)} := by
  rw [Ideal.map_le_iff_le_comap]
  intro x hx
  rw [Ideal.mem_comap, Ideal.mem_span_singleton]
  refine ⟨fracSingle M i x hx, ?_⟩
  exact (algebraMap_elem_mul_fracSingle M i x hx).symm

theorem nonZeroDivisor_algebraMap_elem (M : Multicenter.{u, w} A) (i : M.index) :
    algebraMap A M.Dilatation (M.elem i) ∈ nonZeroDivisors M.Dilatation := by
  rw [mem_nonZeroDivisors_iff_left]
  intro z hz
  induction z using Dilatation.induction_on with
  | h ν x hx =>
    rw [algebraMap_eq_frac, frac_mul, ← frac_zero, frac_eq_iff] at hz
    rcases hz with ⟨κ, hκ⟩
    rw [← frac_zero, frac_eq_iff]
    refine ⟨κ + Finsupp.single i 1, ?_⟩
    simp only [add_zero, mul_zero] at hκ ⊢
    rw [M.familyPow_add, M.familyPow_single, pow_one]
    calc
      M.familyPow κ * M.elem i * x = M.familyPow κ * (M.elem i * x) := by ring
      _ = 0 := hκ

theorem nonZeroDivisor_algebraMap_familyPow (M : Multicenter.{u, w} A) (ν : M.index →₀ ℕ) :
    algebraMap A M.Dilatation (M.familyPow ν) ∈ nonZeroDivisors M.Dilatation := by
  simp only [familyPow, Finsupp.prod, map_prod, map_pow]
  exact prod_mem fun i _ ↦ pow_mem (nonZeroDivisor_algebraMap_elem M i) (ν i)

theorem algebraMap_mem_nonZeroDivisors_of_mem_nonZeroDivisors (M : Multicenter.{u, w} A)
    {r : A} (hr : r ∈ nonZeroDivisors A) :
    algebraMap A M.Dilatation r ∈ nonZeroDivisors M.Dilatation := by
  rw [mem_nonZeroDivisors_iff_left]
  intro z hz
  induction z using Dilatation.induction_on with
  | h ν x hx =>
    rw [algebraMap_eq_frac, frac_mul, ← frac_zero, frac_eq_iff] at hz
    rcases hz with ⟨κ, hκ⟩
    rw [← frac_zero, frac_eq_iff]
    refine ⟨κ, ?_⟩
    simp only [add_zero, mul_zero] at hκ ⊢
    rw [mem_nonZeroDivisors_iff_left] at hr
    exact hr (M.familyPow κ * x) (by calc
      r * (M.familyPow κ * x) = M.familyPow κ * (r * x) := by ring
      _ = 0 := hκ)

theorem algebraMap_injective_of_isLeftRegular (M : Multicenter.{u, w} A)
    (hM : ∀ i, IsLeftRegular (M.elem i)) :
    Function.Injective (algebraMap A M.Dilatation) := by
  intro r₁ r₂ h
  rw [algebraMap_eq_frac, algebraMap_eq_frac, frac_eq_iff] at h
  rcases h with ⟨κ, hκ⟩
  simp only [add_zero] at hκ
  have hκreg : IsLeftRegular (M.familyPow κ) := by
    simp only [familyPow, Finsupp.prod]
    exact Finset.prod_induction _ _ (fun _ _ ha hb ↦ ha.mul hb)
      (fun x y (h : 1 * x = 1 * y) ↦ by simpa using h) fun i _ ↦ (hM i).pow (κ i)
  exact hκreg hκ

end Dilatation

end CommSemiring

section CommRing

variable {A : Type u} [CommRing A] (M : Multicenter.{u, w} A)

noncomputable instance instCommRingDilatation : CommRing M.Dilatation :=
  { M.instCommSemiringDilatation with
    one := Quotient.mk M.dilSetoid
      ⟨0, 1, by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top⟩
    neg := Quotient.lift
      (fun p ↦ Quotient.mk M.dilSetoid
        ⟨p.exp, -p.num, (M.prodLargeIdealPower p.exp).neg_mem p.mem⟩)
      (fun p q ⟨κ, hκ⟩ ↦ Quotient.sound ⟨κ, by
        dsimp only
        calc
          M.familyPow (κ + q.exp) * -p.num = -(M.familyPow (κ + q.exp) * p.num) := by ring
          _ = -(M.familyPow (κ + p.exp) * q.num) := by rw [hκ]
          _ = M.familyPow (κ + p.exp) * -q.num := by ring⟩)
    zsmul := fun n ↦ Quotient.lift
      (fun p ↦ Quotient.mk M.dilSetoid
        ⟨p.exp, (n : A) * p.num, (M.prodLargeIdealPower p.exp).mul_mem_left (n : A) p.mem⟩)
      (fun p q ⟨κ, hκ⟩ ↦ Quotient.sound ⟨κ, by
        dsimp only
        calc
          M.familyPow (κ + q.exp) * ((n : A) * p.num)
              = (n : A) * (M.familyPow (κ + q.exp) * p.num) := by ring
          _ = (n : A) * (M.familyPow (κ + p.exp) * q.num) := by rw [hκ]
          _ = M.familyPow (κ + p.exp) * ((n : A) * q.num) := by ring⟩)
    intCast := fun n ↦ Quotient.mk M.dilSetoid
      ⟨0, n, by rw [M.prodLargeIdealPower_zero]; exact Submodule.mem_top⟩
    neg_add_cancel := fun x ↦ by
      refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
      simp
    zsmul_zero' := fun x ↦ by
      refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
      simp
    zsmul_succ' := fun n x ↦ by
      refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
      simp only [zero_add, M.familyPow_add, Nat.cast_succ, Int.cast_add, Int.cast_natCast,
        Int.cast_one]
      ring
    zsmul_neg' := fun n x ↦ by
      refine Quotient.inductionOn x fun p ↦ Quotient.sound ⟨0, ?_⟩
      simp only [zero_add]
      push_cast
      ring
    intCast_ofNat := fun _ ↦ Quotient.sound ⟨0, by simp⟩
    intCast_negSucc := fun _ ↦ Quotient.sound ⟨0, by simp⟩ }

namespace Dilatation

variable {M}

theorem neg_frac (M : Multicenter.{u, w} A) (ν : M.index →₀ ℕ) (x : A)
    (hx : x ∈ M.prodLargeIdealPower ν) :
    -frac M ν x hx = frac M ν (-x) ((M.prodLargeIdealPower ν).neg_mem hx) :=
  rfl

theorem sub_frac (M : Multicenter.{u, w} A) {ν₁ ν₂ : M.index →₀ ℕ} {x₁ x₂ : A}
    (hx₁ : x₁ ∈ M.prodLargeIdealPower ν₁) (hx₂ : x₂ ∈ M.prodLargeIdealPower ν₂) :
    frac M ν₁ x₁ hx₁ - frac M ν₂ x₂ hx₂ =
      frac M (ν₁ + ν₂) (M.familyPow ν₂ * x₁ - M.familyPow ν₁ * x₂)
        (by
          rw [sub_eq_add_neg, ← mul_neg]
          exact M.add_mem_prodLargeIdealPower_add hx₁
            ((M.prodLargeIdealPower ν₂).neg_mem hx₂)) := by
  have hx₂' : -x₂ ∈ M.prodLargeIdealPower ν₂ := (M.prodLargeIdealPower ν₂).neg_mem hx₂
  rw [sub_eq_add_neg, neg_frac, frac_add hx₁ hx₂']
  congr 1
  ring

theorem algebraMap_injective_of_mem_nonZeroDivisors (M : Multicenter.{u, w} A)
    (hM : ∀ i, M.elem i ∈ nonZeroDivisors A) :
    Function.Injective (algebraMap A M.Dilatation) :=
  algebraMap_injective_of_isLeftRegular M fun i ↦
    isLeftRegular_iff_mem_nonZeroDivisorsLeft.mpr (hM i).1

theorem nontrivial_of_nontrivial_of_mem_nonZeroDivisors [Nontrivial A] (M : Multicenter.{u, w} A)
    (hM : ∀ i, M.elem i ∈ nonZeroDivisors A) :
    Nontrivial M.Dilatation :=
  (algebraMap_injective_of_mem_nonZeroDivisors M hM).nontrivial

end Dilatation

end CommRing

end Multicenter

/-! ### Non-vacuity and proper-overring witnesses on `ℤ[X]` -/

/-- Benchmark single-centered multicenter on `ℤ[X]` with center ideal `(X)` and denominator `2`,
modeling the dilatation `ℤ[X, X/2] ⊊ ℚ[X]`. -/
@[expose, reducible]
noncomputable def intPolynomialTwoXMulticenter : Multicenter (Polynomial ℤ) where
  index := Unit
  ideal _ := Ideal.span {Polynomial.X}
  elem _ := 2

theorem algebraMap_intPolynomialTwoX_injective :
    Function.Injective (algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation) := by
  refine Multicenter.Dilatation.algebraMap_injective_of_mem_nonZeroDivisors _ fun _ ↦ ?_
  rw [mem_nonZeroDivisors_iff_ne_zero]
  norm_num

instance instNontrivialIntPolynomialTwoXDilatation :
    Nontrivial intPolynomialTwoXMulticenter.Dilatation :=
  algebraMap_intPolynomialTwoX_injective.nontrivial

/-- The adjoined fraction `X / 2` in `intPolynomialTwoXMulticenter.Dilatation`. -/
noncomputable def intPolynomialTwoXGenerator : intPolynomialTwoXMulticenter.Dilatation :=
  Multicenter.Dilatation.fracSingle intPolynomialTwoXMulticenter () Polynomial.X
    (Multicenter.mem_largeIdeal_of_mem_ideal _ (Ideal.subset_span (Set.mem_singleton _)))

theorem two_mul_intPolynomialTwoXGenerator :
    algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation 2 *
      intPolynomialTwoXGenerator =
      algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation Polynomial.X := by
  simpa [intPolynomialTwoXGenerator] using
    Multicenter.Dilatation.algebraMap_elem_mul_fracSingle intPolynomialTwoXMulticenter ()
      Polynomial.X
      (Multicenter.mem_largeIdeal_of_mem_ideal _ (Ideal.subset_span (Set.mem_singleton _)))

theorem intPolynomialTwoXGenerator_notMem_range_algebraMap :
    intPolynomialTwoXGenerator ∉
      Set.range (algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation) := by
  rintro ⟨p, hp⟩
  have hmul := congrArg
    (algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation 2 * ·) hp
  rw [two_mul_intPolynomialTwoXGenerator, ← map_mul] at hmul
  have hpoly : (2 : Polynomial ℤ) * p = Polynomial.X :=
    algebraMap_intPolynomialTwoX_injective hmul
  have hcoeff := congrArg (fun q : Polynomial ℤ ↦ q.coeff 1) hpoly
  simp only [Polynomial.coeff_ofNat_mul, Polynomial.coeff_X_one] at hcoeff
  omega

private theorem two_pow_dvd_coeff_zero_of_mem_largeIdeal_pow :
    ∀ (n : ℕ) (q : Polynomial ℤ),
      q ∈ (intPolynomialTwoXMulticenter.largeIdeal () ^ n) → (2 : ℤ) ^ n ∣ q.coeff 0
  | 0, q, _ => by simp
  | n + 1, q, hq => by
    rw [pow_succ] at hq
    refine Submodule.mul_induction_on hq ?_ ?_
    · intro a ha b hb
      have ha' : (2 : ℤ) ^ n ∣ a.coeff 0 :=
        two_pow_dvd_coeff_zero_of_mem_largeIdeal_pow n a ha
      rw [Multicenter.largeIdeal_def, Ideal.add_eq_sup, Submodule.mem_sup] at hb
      rcases hb with ⟨u, hu, v, hv, rfl⟩
      rw [Ideal.mem_span_singleton] at hu hv
      rcases hu with ⟨r, rfl⟩
      rcases hv with ⟨s, rfl⟩
      have hb' : (2 : ℤ) ∣ (Polynomial.X * r + (2 : Polynomial ℤ) * s).coeff 0 := by
        simp [Polynomial.mul_coeff_zero]
      rw [Polynomial.mul_coeff_zero, pow_succ]
      exact mul_dvd_mul ha' hb'
    · intro x y hx hy
      rw [Polynomial.coeff_add]
      exact dvd_add hx hy

theorem not_isUnit_two_intPolynomialTwoX :
    ¬ IsUnit (algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation 2) := by
  rintro ⟨u, hu⟩
  have hu1 : algebraMap (Polynomial ℤ) intPolynomialTwoXMulticenter.Dilatation 2 * (u⁻¹ : _) = 1 :=
    hu ▸ u.mul_inv
  have hinv : ∃ (ν : Unit →₀ ℕ) (p : Polynomial ℤ)
      (hp : p ∈ intPolynomialTwoXMulticenter.prodLargeIdealPower ν),
      Multicenter.Dilatation.frac intPolynomialTwoXMulticenter ν p hp =
        (↑u⁻¹ : intPolynomialTwoXMulticenter.Dilatation) := by
    induction (↑u⁻¹ : intPolynomialTwoXMulticenter.Dilatation) using
        Multicenter.Dilatation.induction_on with
    | h ν p hp => exact ⟨ν, p, hp, rfl⟩
  rcases hinv with ⟨ν, p, hp, hinv⟩
  rw [← hinv, Multicenter.Dilatation.algebraMap_eq_frac, Multicenter.Dilatation.frac_mul,
    ← Multicenter.Dilatation.frac_one, Multicenter.Dilatation.frac_eq_iff] at hu1
  rcases hu1 with ⟨κ, hκ⟩
  simp only [add_zero, zero_add, mul_one] at hκ
  have hν : ν = Finsupp.single () (ν ()) := Finsupp.unique_single ν
  have hκ' : κ = Finsupp.single () (κ ()) := Finsupp.unique_single κ
  rw [hν, hκ', ← Finsupp.single_add, Multicenter.familyPow_single,
    Multicenter.familyPow_single] at hκ
  have h2p : (2 : Polynomial ℤ) * p = (2 : Polynomial ℤ) ^ ν () := by
    have hpow : (2 : Polynomial ℤ) ^ (κ () + ν ()) =
        (2 : Polynomial ℤ) ^ κ () * (2 : Polynomial ℤ) ^ ν () := pow_add 2 (κ ()) (ν ())
    change (2 : Polynomial ℤ) ^ κ () * ((2 : Polynomial ℤ) * p) =
      (2 : Polynomial ℤ) ^ (κ () + ν ()) at hκ
    rw [hpow] at hκ
    exact mul_left_cancel₀ (pow_ne_zero (κ ()) (by norm_num)) hκ
  rw [hν, Multicenter.prodLargeIdealPower_single] at hp
  have hdvd : (2 : ℤ) ^ ν () ∣ p.coeff 0 :=
    two_pow_dvd_coeff_zero_of_mem_largeIdeal_pow (ν ()) p hp
  rcases hdvd with ⟨c, hc⟩
  have hcoeff := congrArg (fun q : Polynomial ℤ ↦ q.coeff 0) h2p
  have hpow0 : ((2 : Polynomial ℤ) ^ ν ()).coeff 0 = (2 : ℤ) ^ ν () := by
    induction ν () with
    | zero => simp
    | succ m ih => rw [pow_succ, Polynomial.mul_coeff_zero, ih, pow_succ]; simp
  rw [Polynomial.coeff_ofNat_mul, hc, hpow0] at hcoeff
  have h2c : (2 : ℤ) * c = 1 := by
    have hpow : (2 : ℤ) ^ ν () ≠ 0 := pow_ne_zero (ν ()) (by norm_num)
    exact mul_left_cancel₀ hpow (by
      rw [← mul_assoc, mul_comm (2 : ℤ) ((2 : ℤ) ^ ν ()), mul_assoc,
        ← mul_one ((2 : ℤ) ^ ν ())] at hcoeff
      simpa only [mul_one] using hcoeff)
  omega

end PaperLib.RingTheory

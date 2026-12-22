/-
Copyright (c) 2026 Jiyuan Tan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jiyuan Tan

Derived from Causalean (https://github.com/Jiyuan-Tan/CausalSmith, commit
176974158fbbdd62b709ba138d9bdcd3140acad3), Copyright 2026 Jiyuan Tan, licensed under the
Apache License, Version 2.0. Modified by Jeffrey Arnold, 2026: moved into
`Papers.arxiv_2310_14983`, pruned to the declarations this formalization uses, and adapted
to the formal-papers source policy.
-/

module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Davide Viviano, Lihua Lei, Guido Imbens,
   Brian Karrer, Okke Schrijvers, Liang Shi, "Causal clustering: design of cluster experiments
   under network interference", arXiv:2310.14983 (v4), https://arxiv.org/abs/2310.14983. Public
   domain dedication under CC0 1.0 (https://creativecommons.org/publicdomain/zero/1.0/), provided
   without warranties (see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-!
# Finite probability distributions and moments

`FiniteDesign` is a probability distribution on a finite sample space. This file defines its
expectation, variance, covariance and event probability as finite sums, with their elementary
algebra, so no integrability assumptions are needed.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

namespace Causalean
namespace Experimentation
namespace DesignBased

/-- A probability distribution on a finite type: a probability mass function `p` on a finite
type `Ω` whose values are nonnegative and sum to one.

Design-based causal inference reads `Ω` as an assignment space and `p` as the experimenter's
randomization weights; nothing in this file depends on that reading. -/
structure FiniteDesign (Ω : Type*) [Fintype Ω] where
  /-- Probability mass at the outcome `z`. -/
  p : Ω → ℝ
  /-- Design probabilities are nonnegative. -/
  p_nonneg : ∀ z, 0 ≤ p z
  /-- Design probabilities sum to one. -/
  p_sum : ∑ z, p z = 1

namespace FiniteDesign

variable {Ω : Type*} [Fintype Ω] (D : FiniteDesign Ω)

/-- For a finite probability distribution and a real-valued
statistic of the realized outcome, the expectation is the
probability-weighted sum of that statistic over all assignments. -/
def E (X : Ω → ℝ) : ℝ := ∑ z, D.p z * X z

/-- For a finite probability distribution and a real-valued
statistic of the realized outcome, the variance is the design
expectation of the statistic's squared deviation from its expectation. -/
def Var (X : Ω → ℝ) : ℝ := D.E (fun z => (X z - D.E X) ^ 2)

/-- For a finite probability distribution and two real-valued
statistics of the realized outcome, the covariance is the design
expectation of the product of their deviations from their respective expectations. -/
def Cov (X Y : Ω → ℝ) : ℝ := D.E (fun z => (X z - D.E X) * (Y z - D.E Y))

/-- For an event with decidable membership, its indicator
statistic assigns one to assignments in the event and zero to all other assignments. -/
def ind (A : Ω → Prop) [DecidablePred A] : Ω → ℝ := fun z => if A z then 1 else 0

/-- For a finite probability distribution and an event with
decidable membership, the design probability of the event is the design
expectation of its indicator statistic. -/
def Pr (A : Ω → Prop) [DecidablePred A] : ℝ := D.E (ind A)

/-! ### Linearity of expectation -/

/-- The expectation of a constant random variable is that constant. -/
@[simp] lemma E_const (c : ℝ) : D.E (fun _ => c) = c := by
  simp only [E, ← Finset.sum_mul, D.p_sum, one_mul]

/-- The expectation of a sum is the sum of expectations. -/
lemma E_add (X Y : Ω → ℝ) : D.E (fun z => X z + Y z) = D.E X + D.E Y := by
  simp only [E, mul_add, Finset.sum_add_distrib]

/-- The expectation of a difference is the difference of expectations. -/
lemma E_sub (X Y : Ω → ℝ) : D.E (fun z => X z - Y z) = D.E X - D.E Y := by
  simp only [E, mul_sub, Finset.sum_sub_distrib]

/-- Multiplying a random variable by a constant on the left multiplies its expectation by that
constant. -/
lemma E_const_mul (c : ℝ) (X : Ω → ℝ) : D.E (fun z => c * X z) = c * D.E X := by
  simp only [E, Finset.mul_sum]; congr 1; funext z; ring

/-- Multiplying a random variable by a constant on the right multiplies its expectation by that
constant. -/
lemma E_mul_const (X : Ω → ℝ) (c : ℝ) : D.E (fun z => X z * c) = D.E X * c := by
  simp only [E, Finset.sum_mul]; congr 1; funext z; ring

/-- The expectation of a negated random variable is the negated expectation. -/
lemma E_neg (X : Ω → ℝ) : D.E (fun z => -X z) = -D.E X := by
  simp only [E, mul_neg, Finset.sum_neg_distrib]

/-- **Linearity of expectation over a finite sum.** For a finite index set `s` over
an index type `ι` and a family of random variables `f`, the design
expectation of the finite sum `∑ᵢ∈s fᵢ` equals the finite sum of the expectations
`∑ᵢ∈s E[fᵢ]`. -/
lemma E_sum {ι : Type*} (s : Finset ι) (f : ι → Ω → ℝ) :
    D.E (fun z => ∑ i ∈ s, f i z) = ∑ i ∈ s, D.E (f i) := by
  simp only [E, Finset.mul_sum]
  rw [Finset.sum_comm]

/-- Congruence: pointwise-equal random variables have equal expectation. -/
lemma E_congr {X Y : Ω → ℝ} (h : ∀ z, X z = Y z) : D.E X = D.E Y := by
  unfold E; exact Finset.sum_congr rfl (fun z _ => by rw [h z])

/-- Congruence: pointwise-equal random variables have equal variance. -/
lemma Var_congr {X Y : Ω → ℝ} (h : ∀ z, X z = Y z) : D.Var X = D.Var Y := by
  have hE : D.E X = D.E Y := D.E_congr h
  unfold Var; rw [hE]; exact D.E_congr (fun z => by rw [h z])

/-- Congruence: pointwise-equal random variables have equal covariance. -/
lemma Cov_congr {X Y X' Y' : Ω → ℝ} (hX : ∀ z, X z = X' z) (hY : ∀ z, Y z = Y' z) :
    D.Cov X Y = D.Cov X' Y' := by
  have hEX : D.E X = D.E X' := D.E_congr hX
  have hEY : D.E Y = D.E Y' := D.E_congr hY
  unfold Cov; rw [hEX, hEY]; exact D.E_congr (fun z => by rw [hX z, hY z])

/-! ### Variance and covariance identities -/

/-- **Variance identity.** For any statistic `X`, its variance equals the
expectation of `X²` minus the square of its expectation. -/
lemma Var_eq (X : Ω → ℝ) : D.Var X = D.E (fun z => (X z) ^ 2) - (D.E X) ^ 2 := by
  have h : (fun z => (X z - D.E X) ^ 2)
      = (fun z => (X z) ^ 2 + ((-(2 * D.E X)) * X z + (D.E X) ^ 2)) := by
    funext z; ring
  rw [Var, h, E_add, E_add, E_const_mul, E_const]; ring

/-- **Covariance identity.** For any two statistics `X` and `Y` under the design,
their covariance equals the expectation of `X·Y` minus the product of their
expectations. -/
lemma Cov_eq (X Y : Ω → ℝ) :
    D.Cov X Y = D.E (fun z => X z * Y z) - D.E X * D.E Y := by
  have h : (fun z => (X z - D.E X) * (Y z - D.E Y))
      = (fun z => X z * Y z + ((-(D.E Y)) * X z + ((-(D.E X)) * Y z + D.E X * D.E Y))) := by
    funext z; ring
  rw [Cov, h, E_add, E_add, E_add, E_const_mul, E_const_mul, E_const]; ring

/-- The covariance of a random variable with itself is its variance. -/
lemma Cov_self (X : Ω → ℝ) : D.Cov X X = D.Var X := by
  unfold Cov Var; exact D.E_congr (fun z => by ring)

/-- Covariance is symmetric in its two arguments. -/
lemma Cov_comm (X Y : Ω → ℝ) : D.Cov X Y = D.Cov Y X := by
  unfold Cov; exact D.E_congr (fun z => by ring)

/-! ### Bilinearity of covariance -/

/-- Multiplying the left random variable by a constant multiplies covariance by that constant. -/
lemma Cov_const_mul_left (c : ℝ) (X Y : Ω → ℝ) :
    D.Cov (fun z => c * X z) Y = c * D.Cov X Y := by
  rw [Cov_eq, Cov_eq, E_const_mul]
  have : D.E (fun z => c * X z * Y z) = c * D.E (fun z => X z * Y z) := by
    rw [← E_const_mul]; exact D.E_congr (fun z => by ring)
  rw [this]; ring

/-- Covariance with a finite sum in the left argument is the finite sum of covariances. -/
lemma Cov_sum_left {ι : Type*} (s : Finset ι) (f : ι → Ω → ℝ) (Y : Ω → ℝ) :
    D.Cov (fun z => ∑ i ∈ s, f i z) Y = ∑ i ∈ s, D.Cov (f i) Y := by
  have hEY : D.E (fun z => (∑ i ∈ s, f i z) * Y z)
      = ∑ i ∈ s, D.E (fun z => f i z * Y z) := by
    rw [← E_sum]; exact D.E_congr (fun z => by rw [Finset.sum_mul])
  simp only [Cov_eq]
  rw [hEY, E_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]

/-- Covariance with a finite sum in the right argument is the finite sum of covariances. -/
lemma Cov_sum_right {ι : Type*} (s : Finset ι) (X : Ω → ℝ) (g : ι → Ω → ℝ) :
    D.Cov X (fun z => ∑ i ∈ s, g i z) = ∑ i ∈ s, D.Cov X (g i) := by
  rw [Cov_comm, Cov_sum_left]
  exact Finset.sum_congr rfl (fun i _ => D.Cov_comm _ _)

/-- Multiplying the right random variable by a constant multiplies covariance by that constant. -/
lemma Cov_const_mul_right (c : ℝ) (X Y : Ω → ℝ) :
    D.Cov X (fun z => c * Y z) = c * D.Cov X Y := by
  rw [Cov_comm, Cov_const_mul_left, Cov_comm]

/-- Covariance is linear over differences in its left argument. -/
lemma Cov_sub_left (X Y Z : Ω → ℝ) :
    D.Cov (fun z => X z - Y z) Z = D.Cov X Z - D.Cov Y Z := by
  have h1 : D.E (fun z => (X z - Y z) * Z z)
      = D.E (fun z => X z * Z z) - D.E (fun z => Y z * Z z) := by
    rw [← E_sub]; exact D.E_congr (fun z => by ring)
  rw [Cov_eq, Cov_eq, Cov_eq, E_sub, h1]; ring

/-- Covariance is linear over differences in its right argument. -/
lemma Cov_sub_right (X Y Z : Ω → ℝ) :
    D.Cov X (fun z => Y z - Z z) = D.Cov X Y - D.Cov X Z := by
  rw [Cov_comm, Cov_sub_left, D.Cov_comm Y X, D.Cov_comm Z X]

/-- Variance scales by the square of a constant: `Var(c·X) = c²·Var X`. -/
lemma Var_const_mul (c : ℝ) (X : Ω → ℝ) :
    D.Var (fun z => c * X z) = c ^ 2 * D.Var X := by
  rw [← Cov_self, Cov_const_mul_left, Cov_const_mul_right, Cov_self]; ring

/-- **Bilinear expansion of covariance for linear combinations.** For finite weighted sums
`∑ᵢ∈s cᵢXᵢ` and `∑ⱼ∈t eⱼYⱼ`, built from index sets `s ⊆ ι`, `t ⊆ κ`, weights `c`, `e`, and
random-variable families `X`, `Y`, their covariance equals
the double sum over `s×t` of the weighted covariances `cᵢeⱼ·Cov(Xᵢ,Yⱼ)`. -/
lemma Cov_linear_comb {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (c : ι → ℝ) (e : κ → ℝ) (X : ι → Ω → ℝ) (Y : κ → Ω → ℝ) :
    D.Cov (fun z => ∑ i ∈ s, c i * X i z) (fun z => ∑ j ∈ t, e j * Y j z)
      = ∑ i ∈ s, ∑ j ∈ t, c i * e j * D.Cov (X i) (Y j) := by
  rw [Cov_sum_left]
  apply Finset.sum_congr rfl; intro i _
  rw [Cov_const_mul_left, Cov_sum_right, Finset.mul_sum]
  apply Finset.sum_congr rfl; intro j _
  rw [Cov_const_mul_right]; ring

/-- **Variance of a finite linear combination.** For a finite weighted sum `∑ᵢ∈s cᵢXᵢ`, built
from an index set `s ⊆ ι`, weights `c`, and a random-variable family `X`, its
variance equals the double sum of weighted covariances
`∑ᵢ∈s∑ⱼ∈s cᵢcⱼ·Cov(Xᵢ,Xⱼ)`. -/
lemma Var_linear_comb {ι : Type*} (s : Finset ι) (c : ι → ℝ) (X : ι → Ω → ℝ) :
    D.Var (fun z => ∑ i ∈ s, c i * X i z)
      = ∑ i ∈ s, ∑ j ∈ s, c i * c j * D.Cov (X i) (X j) := by
  rw [← Cov_self]; exact D.Cov_linear_comb s s c c X X

/-! ### Elementary bounds -/

/-- Expectation of a nonnegative random variable is nonnegative. -/
lemma E_nonneg {X : Ω → ℝ} (h : ∀ z, 0 ≤ X z) : 0 ≤ D.E X :=
  Finset.sum_nonneg (fun z _ => mul_nonneg (D.p_nonneg z) (h z))

/-- Probability respects pointwise-equivalent events. -/
lemma Pr_congr (A B : Ω → Prop) [DecidablePred A] [DecidablePred B] (h : ∀ z, A z ↔ B z) :
    D.Pr A = D.Pr B := by
  unfold Pr; exact D.E_congr (fun z => by unfold ind; simp only [h z])

/-- Monotonicity of probability: a smaller event has smaller probability. -/
lemma Pr_mono (A B : Ω → Prop) [DecidablePred A] [DecidablePred B] (h : ∀ z, A z → B z) :
    D.Pr A ≤ D.Pr B := by
  unfold Pr E ind
  apply Finset.sum_le_sum
  intro z _
  apply mul_le_mul_of_nonneg_left _ (D.p_nonneg z)
  by_cases hA : A z
  · simp [hA, h z hA]
  · by_cases hB : B z <;> simp [hA, hB]

end FiniteDesign

end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

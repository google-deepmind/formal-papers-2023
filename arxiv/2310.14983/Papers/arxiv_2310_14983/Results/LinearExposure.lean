/-
Copyright (c) 2026 Jeffrey Arnold. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeffrey Arnold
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

public import Papers.arxiv_2310_14983.Core.Estimator

/-!
# Bias under the linear exposure model

The exact bias of the Horvitz–Thompson estimator under the linear exposure model (the paper's
Example 1), for any common treatment probability `p`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- For a graph, a unit and a unit-level assignment, the
treated share of the unit's neighbors, with the clamped degree as denominator
(zero for units without neighbors). -/
noncomputable def treatedShare (G : Graph U) (i : U) (d : U → Bool) : ℝ :=
  (∑ k ∈ G.N i, (if d k then (1 : ℝ) else 0)) / G.degC i

/-- The linear exposure model: a unit baseline, a direct
effect, and separate spillover coefficients for treated and
control units, each multiplying the treated share of neighbors. -/
noncomputable def linearOutcome (G : Graph U) (α : U → ℝ) (τd φ₁ φ₀ : ℝ) :
    U → (U → Bool) → ℝ := fun i d =>
  let D : ℝ := if d i then 1 else 0
  α i + τd * D + φ₁ * D * treatedShare G i d + φ₀ * (1 - D) * treatedShare G i d

section Proofs

variable (G : Graph U) (clus : U → C)

omit [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C] in
lemma unitTreatInd_cases (i : U) (z : C → Bool) :
    unitTreatInd clus i z = 0 ∨ unitTreatInd clus i z = 1 := by
  unfold unitTreatInd treatInd
  split_ifs <;> simp

omit [Fintype U] [Fintype C] in
/-- Splitting a neighbor sum by whether the neighbor shares the unit's cluster. -/
lemma sum_same_cluster (i : U) (f g : ℝ) :
    ∑ k ∈ G.N i, (if clus k = clus i then f else g)
      = f * (((G.N i).card : ℝ) - G.cut clus i) + g * G.cut clus i := by
  rw [Finset.sum_ite, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
  have h := Finset.card_filter_add_card_filter_not (s := G.N i) (p := fun k => clus k = clus i)
  have hcut : ((G.N i).filter (fun k => ¬ clus k = clus i)).card = G.cut clus i := rfl
  rw [hcut] at h ⊢
  have h' : (((G.N i).filter (fun k => clus k = clus i)).card : ℝ)
      = (G.N i).card - G.cut clus i := by
    rw [← h]; push_cast; ring
  rw [h']
  ring

omit [Fintype U] [DecidableEq U] in
lemma E_unitTreatInd_design (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (j : U) :
    (design (C := C) p hp0.le hp1.le).E (unitTreatInd clus j) = p :=
  clusterDesign_E_unitTreatInd (fun _ => p) (fun _ => hp0.le) (fun _ => hp1.le) clus j

omit [Fintype U] [DecidableEq U] in
lemma E_pair_design (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (i k : U) :
    (design (C := C) p hp0.le hp1.le).E
        (fun z => unitTreatInd clus i z * unitTreatInd clus k z)
      = if clus k = clus i then p else p * p := by
  split_ifs with hk
  · exact clusterDesign_E_unitTreatInd_pair_same (fun _ => p) (fun _ => hp0.le)
      (fun _ => hp1.le) clus hk.symm
  · exact clusterDesign_E_unitTreatInd_pair_diff (fun _ => p) (fun _ => hp0.le)
      (fun _ => hp1.le) clus (Ne.symm hk)

omit [Fintype U] [DecidableEq U] in
/-- `E[D_k (1 − D_i)]`: zero within a cluster, `p(1 − p)` across clusters. -/
lemma E_cross_design (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (i k : U) :
    (design (C := C) p hp0.le hp1.le).E
        (fun z => unitTreatInd clus k z - unitTreatInd clus i z * unitTreatInd clus k z)
      = if clus k = clus i then 0 else p * (1 - p) := by
  rw [FiniteDesign.E_sub, E_unitTreatInd_design clus p hp0 hp1, E_pair_design clus p hp0 hp1]
  split_ifs <;> ring

omit [Fintype U] [DecidableEq U] in
/-- `E[D_i (1 − D_k)]`: zero within a cluster, `p(1 − p)` across clusters. -/
lemma E_own_cross_design (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (i k : U) :
    (design (C := C) p hp0.le hp1.le).E
        (fun z => unitTreatInd clus i z - unitTreatInd clus i z * unitTreatInd clus k z)
      = if clus k = clus i then 0 else p * (1 - p) := by
  rw [FiniteDesign.E_sub, E_unitTreatInd_design clus p hp0 hp1, E_pair_design clus p hp0 hp1]
  split_ifs <;> ring

omit [Fintype U] [Fintype C] [DecidableEq C] in
/-- Pointwise, the Horvitz–Thompson term of a unit under the linear model is linear in
the unit's own indicator and in products of indicators with its neighbors'. -/
lemma integrand_eq (α : U → ℝ) (τd φ₁ φ₀ p : ℝ) (hp0 : 0 < p) (hp1 : p < 1)
    (i : U) (z : C → Bool) :
    (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
        linearOutcome G α τd φ₁ φ₀ i (lift clus z)
      = -(α i / (1 - p))
        + (α i / p + α i / (1 - p) + τd / p) * unitTreatInd clus i z
        + φ₁ / (p * G.degC i) *
            ∑ k ∈ G.N i, unitTreatInd clus i z * unitTreatInd clus k z
        - φ₀ / ((1 - p) * G.degC i) *
            ∑ k ∈ G.N i, (unitTreatInd clus k z
              - unitTreatInd clus i z * unitTreatInd clus k z) := by
  have hdeg := (G.degC_pos i).ne'
  have hp : p ≠ 0 := hp0.ne'
  have h1p : 1 - p ≠ 0 := by linarith
  have hlift : ∀ k, (if lift clus z k then (1 : ℝ) else 0) = unitTreatInd clus k z :=
    fun _ => rfl
  simp only [linearOutcome, treatedShare, hlift]
  rcases unitTreatInd_cases clus i z with h | h <;>
    simp only [h, zero_mul, one_mul, sub_zero, Finset.sum_const_zero, sub_self] <;>
    field_simp <;> ring

omit [Fintype U] in
/-- Expectation of one unit's Horvitz–Thompson term under the linear model. -/
lemma E_integrand (α : U → ℝ) (τd φ₁ φ₀ p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (i : U) :
    (design (C := C) p hp0.le hp1.le).E
        (fun z => (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
          linearOutcome G α τd φ₁ φ₀ i (lift clus z))
      = τd + φ₁ * (((G.N i).card : ℝ) - (1 - p) * G.cut clus i) / G.degC i
        - φ₀ * p * G.cut clus i / G.degC i := by
  have hdeg := (G.degC_pos i).ne'
  have hp : p ≠ 0 := hp0.ne'
  have h1p : 1 - p ≠ 0 := by linarith
  have hE1 := E_unitTreatInd_design (C := C) clus p hp0 hp1
  have hE2 := E_pair_design (C := C) clus p hp0 hp1 i
  have hE3 := E_cross_design (C := C) clus p hp0 hp1 i
  rw [(design (C := C) p hp0.le hp1.le).E_congr (integrand_eq G clus α τd φ₁ φ₀ p hp0 hp1 i)]
  simp only [FiniteDesign.E_add, FiniteDesign.E_sub, FiniteDesign.E_const_mul,
    FiniteDesign.E_sum, FiniteDesign.E_const, hE1, hE2, hE3]
  rw [sum_same_cluster G clus i, sum_same_cluster G clus i]
  field_simp
  ring

end Proofs

/-- **Exact bias under linear exposure.** For a common treatment probability strictly
between zero and one, the Horvitz–Thompson estimator's expectation
minus the GATE is `−(φ₁(1 − p) + φ₀ p) · b_n`. At `p = 1/2` the coefficient is the
average spillover `(φ₀ + φ₁)/2`. -/
theorem bias_linearOutcome (G : Graph U) (clus : U → C) (α : U → ℝ) (τd φ₁ φ₀ p : ℝ)
    (hp0 : 0 < p) (hp1 : p < 1) :
    (design (C := C) p hp0.le hp1.le).E (tauHat p clus (linearOutcome G α τd φ₁ φ₀))
      - gate (linearOutcome G α τd φ₁ φ₀)
      = -(φ₁ * (1 - p) + φ₀ * p) * G.bn clus := by
  have hE : (design (C := C) p hp0.le hp1.le).E (tauHat p clus (linearOutcome G α τd φ₁ φ₀))
      = (1 / (Fintype.card U : ℝ)) * ∑ i, (τd
          + φ₁ * (((G.N i).card : ℝ) - (1 - p) * G.cut clus i) / G.degC i
          - φ₀ * p * G.cut clus i / G.degC i) := by
    unfold tauHat
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
    simp only [E_integrand G clus α τd φ₁ φ₀ p hp0 hp1]
  have hgate : gate (linearOutcome G α τd φ₁ φ₀)
      = (1 / (Fintype.card U : ℝ)) * ∑ i, (τd + φ₁ * ((G.N i).card : ℝ) / G.degC i) := by
    unfold gate
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [linearOutcome, treatedShare]
    ring
  rw [hE, hgate, Graph.bn, ← mul_sub, ← Finset.sum_sub_distrib]
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hdeg := (G.degC_pos i).ne'
  field_simp
  ring

/-- With equal spillovers `φ₀ = φ₁ = φ`, the bias is `−φ · b_n` for every `p`. This is
the closed form of the bias. -/
theorem bias_linearOutcome_equal (G : Graph U) (clus : U → C) (α : U → ℝ) (τd φ p : ℝ)
    (hp0 : 0 < p) (hp1 : p < 1) :
    (design (C := C) p hp0.le hp1.le).E (tauHat p clus (linearOutcome G α τd φ φ))
      - gate (linearOutcome G α τd φ φ)
      = -φ * G.bn clus := by
  rw [bias_linearOutcome G clus α τd φ φ p hp0 hp1]
  ring

end Papers.arxiv_2310_14983

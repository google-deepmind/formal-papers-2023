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

public import Papers.arxiv_2310_14983.Results.LinearExposure

/-!
Lemma 3.1 of Viviano et al. (worst-case bias `φ̄ · b_n`), generalized from
`p = 1/2` to any common treatment probability.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- The paper's class of potential outcomes (Assumptions 1 and 2) for a
graph, outcome bounds and a spillover bound: outcomes
depend only on the unit's own and its neighbors' treatments, lie in `[ψL, ψR]`, and move
away from the all-control (resp. all-treated) outcome by at most `φ` times the treated
(resp. untreated) share of neighbors. -/
structure InClass (G : Graph U) (ψL ψR φ : ℝ) (μ : U → (U → Bool) → ℝ) : Prop where
  local_dep : ∀ i d d', (∀ j, (j = i ∨ j ∈ G.N i) → d j = d' j) → μ i d = μ i d'
  bounded : ∀ i d, ψL ≤ μ i d ∧ μ i d ≤ ψR
  control_side : ∀ i d, d i = false →
    |μ i d - μ i (fun _ => false)| ≤
      φ / G.degC i * ∑ k ∈ G.N i, (if d k then (1 : ℝ) else 0)
  treated_side : ∀ i d, d i = true →
    |μ i d - μ i (fun _ => true)| ≤
      φ / G.degC i * ∑ k ∈ G.N i, (if d k then (0 : ℝ) else 1)

section Proofs

variable (G : Graph U) (clus : U → C)

omit [Fintype U] [DecidableEq C] in
lemma sum_untreated (i : U) (d : U → Bool) :
    ∑ k ∈ G.N i, (if d k then (0 : ℝ) else 1)
      = ((G.N i).card : ℝ) - ∑ k ∈ G.N i, (if d k then (1 : ℝ) else 0) := by
  rw [eq_sub_iff_add_eq, ← Finset.sum_add_distrib]
  simp only [apply_ite₂ (· + ·) , zero_add, add_zero]
  simp [ite_self]

omit [Fintype U] in
/-- One unit's contribution to the bias is bounded by `φ · cut / degC`. -/
lemma abs_E_unit_sub_le (ψL ψR φ p : ℝ) (hp0 : 0 < p) (hp1 : p < 1)
    (μ : U → (U → Bool) → ℝ) (hμ : InClass G ψL ψR φ μ) (i : U) :
    |(design (C := C) p hp0.le hp1.le).E
        (fun z => (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
          μ i (lift clus z))
      - (μ i (fun _ => true) - μ i (fun _ => false))|
      ≤ φ * G.cut clus i / G.degC i := by
  have hdeg := G.degC_pos i
  have hp : p ≠ 0 := hp0.ne'
  have h1p : 1 - p ≠ 0 := by linarith
  have h1p' : 0 < 1 - p := by linarith
  set m1 := μ i (fun _ => true)
  set m0 := μ i (fun _ => false)
  set Dsg := design (C := C) p hp0.le hp1.le
  -- centered error: treated-side and control-side deviations
  set Y : (C → Bool) → ℝ := fun z =>
    p⁻¹ * (unitTreatInd clus i z * (μ i (lift clus z) - m1))
      - (1 - p)⁻¹ * ((1 - unitTreatInd clus i z) * (μ i (lift clus z) - m0)) with hY
  set B : (C → Bool) → ℝ := fun z =>
    p⁻¹ * (φ / G.degC i) *
        ∑ k ∈ G.N i, (unitTreatInd clus i z - unitTreatInd clus i z * unitTreatInd clus k z)
      + (1 - p)⁻¹ * (φ / G.degC i) *
        ∑ k ∈ G.N i, (unitTreatInd clus k z - unitTreatInd clus i z * unitTreatInd clus k z)
    with hB
  have hE1 : Dsg.E (unitTreatInd clus i) = p := E_unitTreatInd_design (C := C) clus p hp0 hp1 i
  have hEown : ∀ k, Dsg.E (fun z => unitTreatInd clus i z
      - unitTreatInd clus i z * unitTreatInd clus k z)
      = if clus k = clus i then 0 else p * (1 - p) :=
    E_own_cross_design (C := C) clus p hp0 hp1 i
  have hEcross : ∀ k, Dsg.E (fun z => unitTreatInd clus k z
      - unitTreatInd clus i z * unitTreatInd clus k z)
      = if clus k = clus i then 0 else p * (1 - p) :=
    E_cross_design (C := C) clus p hp0 hp1 i
  -- the estimator's error equals E[Y]: the remaining terms have mean zero
  have hkey : Dsg.E
        (fun z => (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
          μ i (lift clus z)) - (m1 - m0) = Dsg.E Y := by
    have hpt : ∀ z, (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
          μ i (lift clus z)
        = Y z + (p⁻¹ * unitTreatInd clus i z) * m1
          - ((1 - p)⁻¹ * (1 - unitTreatInd clus i z)) * m0 := by
      intro z; simp only [hY]; field_simp; ring
    rw [Dsg.E_congr hpt]
    simp only [FiniteDesign.E_add, FiniteDesign.E_sub, FiniteDesign.E_mul_const,
      FiniteDesign.E_const_mul, FiniteDesign.E_const, hE1]
    field_simp
    ring
  -- pointwise, |Y| ≤ B, using the class's spillover bounds
  have hYB : ∀ z, |Y z| ≤ B z := by
    intro z
    have hind : ∀ k, (if lift clus z k then (1 : ℝ) else 0) = unitTreatInd clus k z :=
      fun _ => rfl
    by_cases hz : z (clus i) = true
    · have hu : unitTreatInd clus i z = 1 := by simp [unitTreatInd, treatInd, hz]
      have hb := hμ.treated_side i (lift clus z) hz
      rw [sum_untreated, Finset.sum_congr rfl fun k _ => hind k] at hb
      have hsum : ∑ k ∈ G.N i, (1 - unitTreatInd clus k z)
          = ((G.N i).card : ℝ) - ∑ k ∈ G.N i, unitTreatInd clus k z := by
        rw [Finset.sum_sub_distrib]; simp
      simp only [hY, hB, hu, one_mul, sub_self, zero_mul, mul_zero, sub_zero,
        Finset.sum_const_zero, add_zero]
      rw [hsum, abs_mul, abs_of_pos (inv_pos.mpr hp0)]
      calc p⁻¹ * |μ i (lift clus z) - m1|
          ≤ p⁻¹ * (φ / G.degC i * (((G.N i).card : ℝ)
              - ∑ k ∈ G.N i, unitTreatInd clus k z)) :=
            mul_le_mul_of_nonneg_left hb (inv_pos.mpr hp0).le
        _ = _ := by ring
    · have hz' : z (clus i) = false := by simpa using hz
      have hu : unitTreatInd clus i z = 0 := by simp [unitTreatInd, treatInd, hz']
      have hb := hμ.control_side i (lift clus z) hz'
      rw [Finset.sum_congr rfl fun k _ => hind k] at hb
      simp only [hY, hB, hu, zero_mul, sub_zero, one_mul, mul_zero, Finset.sum_const_zero,
        zero_add, sub_self, zero_sub]
      rw [abs_neg, abs_mul, abs_of_pos (inv_pos.mpr h1p')]
      calc (1 - p)⁻¹ * |μ i (lift clus z) - m0|
          ≤ (1 - p)⁻¹ * (φ / G.degC i * ∑ k ∈ G.N i, unitTreatInd clus k z) :=
            mul_le_mul_of_nonneg_left hb (inv_pos.mpr h1p').le
        _ = _ := by ring
  -- |E Y| ≤ E B
  have habs : |Dsg.E Y| ≤ Dsg.E B := by
    rw [abs_le]
    constructor
    · have := Dsg.E_nonneg (X := fun z => B z + Y z) fun z => by
        have := hYB z; have := neg_abs_le (Y z); linarith
      rw [FiniteDesign.E_add] at this; linarith
    · have := Dsg.E_nonneg (X := fun z => B z - Y z) fun z => by
        have := hYB z; have := le_abs_self (Y z); linarith
      rw [FiniteDesign.E_sub] at this; linarith
  -- E B = φ · cut / degC
  have hEB : Dsg.E B = φ * G.cut clus i / G.degC i := by
    simp only [hB, FiniteDesign.E_add, FiniteDesign.E_const_mul, FiniteDesign.E_sum,
      hEown, hEcross]
    rw [sum_same_cluster G clus i]
    field_simp
    ring
  rw [hkey, ← hEB]
  exact habs

/-- The paper's worst-case outcome: `ψR` minus `φ` times the untreated share of
neighbors. It is the linear exposure model with no direct effect and `φ₀ = φ₁ = φ`. -/
noncomputable def worstOutcome (ψR φ : ℝ) : U → (U → Bool) → ℝ :=
  linearOutcome G (fun i => ψR - φ * (G.N i).card / G.degC i) 0 φ φ

omit [Fintype U] in
lemma worstOutcome_apply (ψR φ : ℝ) (i : U) (d : U → Bool) :
    worstOutcome G ψR φ i d = ψR - φ * (G.N i).card / G.degC i + φ * treatedShare G i d := by
  simp only [worstOutcome, linearOutcome]
  ring

omit [Fintype U] in
lemma treatedShare_nonneg (i : U) (d : U → Bool) : 0 ≤ treatedShare G i d :=
  div_nonneg (Finset.sum_nonneg fun k _ => by split_ifs <;> norm_num) (G.degC_pos i).le

omit [Fintype U] in
lemma sum_ind_le_card (i : U) (d : U → Bool) :
    ∑ k ∈ G.N i, (if d k then (1 : ℝ) else 0) ≤ (G.N i).card := by
  calc ∑ k ∈ G.N i, (if d k then (1 : ℝ) else 0) ≤ ∑ _k ∈ G.N i, (1 : ℝ) :=
        Finset.sum_le_sum fun k _ => by split_ifs <;> norm_num
    _ = (G.N i).card := by simp

omit [Fintype U] in
lemma card_div_degC_le_one (i : U) : ((G.N i).card : ℝ) / G.degC i ≤ 1 := by
  rw [div_le_one (G.degC_pos i)]
  exact le_max_right _ _

omit [Fintype U] in
lemma worstOutcome_inClass (ψL ψR φ : ℝ) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) :
    InClass G ψL ψR φ (worstOutcome G ψR φ) := by
  have hshare_all_true : ∀ i, treatedShare G i (fun _ => true) = (G.N i).card / G.degC i := by
    intro i; simp [treatedShare]
  have hshare_all_false : ∀ i, treatedShare G i (fun _ => false) = 0 := by
    intro i; simp [treatedShare]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i d d' h
    rw [worstOutcome_apply, worstOutcome_apply]
    congr 2
    unfold treatedShare
    congr 1
    exact Finset.sum_congr rfl fun k hk => by rw [h k (Or.inr hk)]
  · intro i d
    rw [worstOutcome_apply]
    have hs0 := treatedShare_nonneg G i d
    have hs1 : treatedShare G i d ≤ (G.N i).card / G.degC i :=
      div_le_div_of_nonneg_right (sum_ind_le_card G i d) (G.degC_pos i).le
    have hc := card_div_degC_le_one G i
    constructor
    · have : φ * ((G.N i).card / G.degC i) ≤ φ := by
        simpa using mul_le_mul_of_nonneg_left hc hφ0
      have h' : φ * (G.N i).card / G.degC i = φ * ((G.N i).card / G.degC i) := by ring
      nlinarith [mul_nonneg hφ0 hs0]
    · have : φ * treatedShare G i d ≤ φ * ((G.N i).card / G.degC i) :=
        mul_le_mul_of_nonneg_left hs1 hφ0
      have h' : φ * (G.N i).card / G.degC i = φ * ((G.N i).card / G.degC i) := by ring
      linarith
  · intro i d _
    rw [worstOutcome_apply, worstOutcome_apply, hshare_all_false]
    have hs0 := treatedShare_nonneg G i d
    rw [show ψR - φ * (G.N i).card / G.degC i + φ * treatedShare G i d
        - (ψR - φ * (G.N i).card / G.degC i + φ * 0) = φ * treatedShare G i d by ring,
      abs_of_nonneg (mul_nonneg hφ0 hs0), treatedShare]
    ring_nf
    rfl
  · intro i d _
    rw [worstOutcome_apply, worstOutcome_apply, hshare_all_true, sum_untreated]
    have hle : treatedShare G i d ≤ (G.N i).card / G.degC i :=
      div_le_div_of_nonneg_right (sum_ind_le_card G i d) (G.degC_pos i).le
    rw [show ψR - φ * (G.N i).card / G.degC i + φ * treatedShare G i d
        - (ψR - φ * (G.N i).card / G.degC i + φ * ((G.N i).card / G.degC i))
        = -(φ * ((G.N i).card / G.degC i - treatedShare G i d)) by ring,
      abs_neg, abs_of_nonneg (mul_nonneg hφ0 (by linarith)), treatedShare]
    field_simp
    exact le_rfl

end Proofs

/-- **Lemma 3.1, upper bound.** Every outcome in the class has bias at most `φ · b_n`,
for any common treatment probability strictly between zero and one. -/
theorem abs_bias_le (G : Graph U) (clus : U → C) (ψL ψR φ p : ℝ)
    (hp0 : 0 < p) (hp1 : p < 1) (μ : U → (U → Bool) → ℝ) (hμ : InClass G ψL ψR φ μ) :
    |(design (C := C) p hp0.le hp1.le).E (tauHat p clus μ) - gate μ| ≤ φ * G.bn clus := by
  have hn : 0 ≤ 1 / (Fintype.card U : ℝ) := by positivity
  have hE : (design (C := C) p hp0.le hp1.le).E (tauHat p clus μ)
      = (1 / (Fintype.card U : ℝ)) * ∑ i, (design (C := C) p hp0.le hp1.le).E
          (fun z => (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
            μ i (lift clus z)) := by
    unfold tauHat
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
  rw [hE, gate, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul, abs_of_nonneg hn]
  calc 1 / (Fintype.card U : ℝ) * |∑ i, ((design (C := C) p hp0.le hp1.le).E
          (fun z => (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
            μ i (lift clus z)) - (μ i (fun _ => true) - μ i (fun _ => false)))|
      ≤ 1 / (Fintype.card U : ℝ) * ∑ i, |(design (C := C) p hp0.le hp1.le).E
          (fun z => (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
            μ i (lift clus z)) - (μ i (fun _ => true) - μ i (fun _ => false))| :=
        mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hn
    _ ≤ 1 / (Fintype.card U : ℝ) * ∑ i, φ * G.cut clus i / G.degC i :=
        mul_le_mul_of_nonneg_left
          (Finset.sum_le_sum fun i _ => abs_E_unit_sub_le G clus ψL ψR φ p hp0 hp1 μ hμ i) hn
    _ = φ * G.bn clus := by
        rw [Graph.bn]
        simp only [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        ring

/-- **Lemma 3.1, attainment.** When the spillover bound fits within the outcome
range, some outcome in the class has bias exactly `φ · b_n`. -/
theorem exists_abs_bias_eq (G : Graph U) (clus : U → C) (ψL ψR φ p : ℝ)
    (hp0 : 0 < p) (hp1 : p < 1) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) :
    ∃ μ, InClass G ψL ψR φ μ ∧
      |(design (C := C) p hp0.le hp1.le).E (tauHat p clus μ) - gate μ| = φ * G.bn clus := by
  refine ⟨worstOutcome G ψR φ, worstOutcome_inClass G ψL ψR φ hφ0 hφ, ?_⟩
  unfold worstOutcome
  rw [bias_linearOutcome_equal G clus _ 0 φ p hp0 hp1, abs_mul, abs_neg,
    abs_of_nonneg hφ0, abs_of_nonneg (G.bn_mem_Icc clus).1]

end Papers.arxiv_2310_14983

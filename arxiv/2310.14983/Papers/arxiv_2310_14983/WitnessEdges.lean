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

public import Papers.arxiv_2310_14983.CILength
public import Papers.arxiv_2310_14983.Coverage
public import Papers.arxiv_2310_14983.SDPCertificate

/-!
Non-vacuity witnesses for Viviano et al. on a model with spillovers that matter: `n + 1` disjoint
edges, each unit its own cluster, outcome range `[0, 1]`.

Unlike the edgeless model of `WitnessAsymptotic` and `WitnessCI`, every edge is cut, so `b_n = 1`
(`bn_edge`), each unit is dependent on its partner (a non-diagonal dependent
pair), and `N_max = 1`. With `φ̄ > 0` the error `κ = 17 φ̄ min(n, N_max²)/Ψ = 17 φ̄` is positive and
the bias argument `φ̄ b_n` of `χ` is positive.

* `kolmogorov_tauHat_witness`: Rinott's bound applied (one edge, `φ̄ = 1/100`, `k = 2`).
* `ciLength_tauHat_witness`: Theorem 5.2 at finite `n` (one edge, `φ̄ = 1/100`, `κ = 17/100`),
  which goes through `ciLength_bounds`.
* `ciLength_tauHat_asymptotic_witness`: Theorem 5.2 along the edge sequence, `φ̄ₙ = 1/(n + 1)`.
* `memberGram_trace_bounds_witness`: the SDP trace constraints hold with `γ̄ = 1`.
* `sdp_certificate_min_witness`: Theorem 4.2 with the minimum over `K` applies.
* `coverage_liminf_witness`: Theorem 5.1 along the edge sequence with the paper's attaining
  outcome, `b̄ₙ = φ̄ₙ = 1/(n + 1) > 0` and `σ̄ₙ² = ψ̄ S (1 + 17 φ̄ₙ)`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Filter Topology Finset ProbabilityTheory
open scoped Matrix

namespace Viviano.WitnessEdges

/-- The units of the edge model: `n + 1` edges `{(k, false), (k, true)}`. -/
abbrev EU (n : ℕ) := Fin (n + 1) × Bool

/-- The other endpoint of a unit's edge. -/
def partner {n : ℕ} (i : EU n) : EU n := (i.1, !i.2)

lemma partner_ne {n : ℕ} (i : EU n) : partner i ≠ i := by
  rcases i with ⟨k, b⟩; cases b <;> simp [partner]

lemma partner_partner {n : ℕ} (i : EU n) : partner (partner i) = i := by
  rcases i with ⟨k, b⟩; simp [partner]

/-- The graph of `n + 1` disjoint edges on `2(n + 1)` units. -/
def edgeGraph (n : ℕ) : Graph (EU n) where
  N i := {partner i}
  symm i j := by
    simp only [Finset.mem_singleton]
    constructor
    · rintro rfl; exact (partner_partner i).symm
    · rintro rfl; exact (partner_partner j).symm
  irrefl i h := partner_ne i (Finset.mem_singleton.mp h).symm

lemma degC_edge (n : ℕ) (i : EU n) : (edgeGraph n).degC i = 1 := by
  simp [Graph.degC, edgeGraph]

lemma nMax_edge (n : ℕ) : nMax (edgeGraph n) = 1 :=
  le_antisymm (max_le le_rfl (Finset.sup_le fun i _ => by simp [edgeGraph])) (le_max_left _ _)

lemma card_EU (n : ℕ) : (Fintype.card (EU n) : ℝ) = ((n : ℝ) + 1) * 2 := by
  simp [Fintype.card_prod]

lemma card_EU_pos (n : ℕ) : 0 < Fintype.card (EU n) := Fintype.card_pos

lemma clusterSize_id (n : ℕ) (c : EU n) : clusterSize (id : EU n → EU n) c = 1 := by
  simp [clusterSize, Finset.filter_eq']

lemma sizeShare_id (n : ℕ) :
    sizeShare (id : EU n → EU n) = 1 / (((n : ℝ) + 1) * 2) := by
  unfold sizeShare
  simp only [clusterSize_id, Nat.cast_one, one_pow, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, mul_one, card_EU]
  field_simp

lemma cut_id (n : ℕ) (i : EU n) : (edgeGraph n).cut id i = 1 := by
  simp [Graph.cut, edgeGraph, Finset.filter_singleton, partner_ne]

/-- Every edge is cut: `b_n = 1`. -/
lemma bn_edge (n : ℕ) : (edgeGraph n).bn id = 1 := by
  unfold Graph.bn
  simp only [cut_id, degC_edge, Nat.cast_one, div_one, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, mul_one]
  have : (Fintype.card (EU n) : ℝ) ≠ 0 := by rw [card_EU]; positivity
  field_simp

lemma locRate_edge (n : ℕ) (φ : ℝ) : locRate (edgeGraph n) φ = φ := by
  unfold locRate
  rw [nMax_edge, card_EU]
  push_cast
  rw [one_pow, min_eq_right (by have : (0 : ℝ) ≤ n := n.cast_nonneg; linarith), mul_one]

lemma psiMax_01 : psiMax 0 1 = 1 := by norm_num [psiMax]

lemma psiBar_01 : psiBar 0 1 = 4 := by norm_num [psiBar, psiMax]

/-! ### Finite `n`: one edge, `φ̄ = 1/100` -/

/-- **`kolmogorov_tauHat` applies with spillovers.** On one edge with singleton clusters and
`φ̄ = 1/100`, some outcome in the class has positive `sd(τ̂)`, and Rinott's bound holds for it
with `k = 2` (each unit is dependent on itself and its partner). -/
theorem kolmogorov_tauHat_witness :
    ∃ μ, InClass (edgeGraph 0) 0 1 (1 / 100) μ ∧
      0 < Real.sqrt ((design (C := EU 0) (1 / 2) (by norm_num) (by norm_num)).Var
        (tauHat (1 / 2) (id : EU 0 → EU 0) μ)) ∧
      ∀ s, |(design (C := EU 0) (1 / 2) (by norm_num) (by norm_num)).Pr (fun z =>
        (tauHat (1 / 2) (id : EU 0 → EU 0) μ z
          - (design (C := EU 0) (1 / 2) (by norm_num) (by norm_num)).E
            (tauHat (1 / 2) (id : EU 0 → EU 0) μ))
          / Real.sqrt ((design (C := EU 0) (1 / 2) (by norm_num) (by norm_num)).Var
            (tauHat (1 / 2) (id : EU 0 → EU 0) μ)) ≤ s) - stdNormalCDF s|
        ≤ Probability.rinottErr 2 (Fintype.card (EU 0))
          (4 * psiMax 0 1 / (Fintype.card (EU 0) * Real.sqrt
            ((design (C := EU 0) (1 / 2) (by norm_num) (by norm_num)).Var
              (tauHat (1 / 2) (id : EU 0 → EU 0) μ)))) := by
  obtain ⟨μ, hμ, -, hv⟩ := (worstVar_bounds (edgeGraph 0) (id : EU 0 → EU 0) (ψL := 0) (ψR := 1)
    (φ := 1 / 100) (by norm_num) (by norm_num) (by norm_num) (card_EU_pos 0)).2
  rw [psiBar_01, sizeShare_id, locRate_edge, psiMax_01] at hv
  have hν : 0 < Real.sqrt ((design (C := EU 0) (1 / 2) (by norm_num) (by norm_num)).Var
      (tauHat (1 / 2) (id : EU 0 → EU 0) μ)) :=
    Real.sqrt_pos.mpr (lt_of_lt_of_le (by norm_num) hv)
  exact ⟨μ, hμ, hν, fun s => kolmogorov_tauHat (edgeGraph 0) id hμ hν
    (fun _ => (Finset.card_le_univ _).trans (by simp)) s⟩

/-- **`ciLength_tauHat` (Theorem 5.2, finite `n`) with `κ > 0`.** One edge, singleton clusters,
`φ̄ = 1/100`: here `κ = 17/100` and the bias argument of `χ` is `φ̄ b_n = 1/100`. -/
theorem ciLength_tauHat_witness :
    (∀ μ, InClass (edgeGraph 0) 0 1 (1 / 100) μ →
      2 * chi (1 / 4) |biasHalf (id : EU 0 → EU 0) μ|
          (Real.sqrt (varHalf (id : EU 0 → EU 0) μ))
        ≤ Real.sqrt (1 + 17 * locRate (edgeGraph 0) (1 / 100) / psiMax 0 1)
          * (2 * chi (1 / 4) (1 / 100 * (edgeGraph 0).bn id)
            (Real.sqrt (psiBar 0 1 * sizeShare (id : EU 0 → EU 0))))) ∧
    ∃ μ, InClass (edgeGraph 0) 0 1 (1 / 100) μ ∧
      Real.sqrt (1 - 17 * locRate (edgeGraph 0) (1 / 100) / psiMax 0 1)
          * (2 * chi (1 / 4) (1 / 100 * (edgeGraph 0).bn id)
            (Real.sqrt (psiBar 0 1 * sizeShare (id : EU 0 → EU 0))))
        ≤ 2 * chi (1 / 4) |biasHalf (id : EU 0 → EU 0) μ|
          (Real.sqrt (varHalf (id : EU 0 → EU 0) μ)) :=
  ciLength_tauHat (edgeGraph 0) id (by norm_num) (by norm_num) (by norm_num) (card_EU_pos 0)
    (by norm_num) (by norm_num)

/-! ### The edge sequence, `φ̄ₙ = 1/(n + 1)` -/

lemma phi_nonneg (n : ℕ) : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity

lemma phi_le (n : ℕ) : 1 / ((n : ℝ) + 1) ≤ 1 - 0 := by
  rw [div_le_iff₀ (by positivity)]; have : (0 : ℝ) ≤ n := n.cast_nonneg; linarith

/-- Assumption 3 holds on the edge sequence with `ε = 0`. -/
lemma edge_loc :
    ∀ η > 0, ∀ᶠ n in atTop, locRate (edgeGraph n) (1 / ((n : ℝ) + 1)) ≤ 0 + η := by
  intro η hη
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hη)]
    with n hn
  rw [locRate_edge]; linarith

/-- **`ciLength_tauHat_asymptotic` (Theorem 5.2) on the edge sequence**, where `b_n = 1` and the
bias argument `φ̄ₙ b_n = 1/(n + 1)` is positive. -/
theorem ciLength_tauHat_asymptotic_witness :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (edgeGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ →
        2 * chi (1 / 4) |biasHalf (id : EU n → EU n) μ|
            (Real.sqrt (varHalf (id : EU n → EU n) μ))
          ≤ Real.sqrt (1 + 17 / psiMax 0 1 * (0 + η))
            * (2 * chi (1 / 4) (1 / ((n : ℝ) + 1) * (edgeGraph n).bn id)
              (Real.sqrt (psiBar 0 1 * sizeShare (id : EU n → EU n))))) ∧
      ∃ μ, InClass (edgeGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ ∧
        Real.sqrt (1 - 17 / psiMax 0 1 * (0 + η))
            * (2 * chi (1 / 4) (1 / ((n : ℝ) + 1) * (edgeGraph n).bn id)
              (Real.sqrt (psiBar 0 1 * sizeShare (id : EU n → EU n))))
          ≤ 2 * chi (1 / 4) |biasHalf (id : EU n → EU n) μ|
            (Real.sqrt (varHalf (id : EU n → EU n) μ)) :=
  ciLength_tauHat_asymptotic (U := EU) (C := EU) edgeGraph (fun _ => id)
    (fun n => 1 / ((n : ℝ) + 1)) (by norm_num) phi_nonneg phi_le card_EU_pos edge_loc
    (by norm_num) (by norm_num)

/-- The comparison standard deviation `σ̄ₙ = √(ψ̄ S (1 + 17 φ̄ₙ))`, Lemma 3.2's upper bound. -/
noncomputable def sigmaBar (n : ℕ) : ℝ :=
  Real.sqrt (4 * (1 / (((n : ℝ) + 1) * 2)) * (1 + 17 * (1 / ((n : ℝ) + 1))))

/-- **`coverage_liminf` (Theorem 5.1) on the edge sequence.** The outcome is the paper's
attaining `μ*` with `φ̄ₙ = 1/(n + 1)`, so the bias is `φ̄ₙ b_n = 1/(n + 1) ≠ 0`; every hypothesis
holds with `γ̄ = 1`, `K_n = 2(n + 1)`, `N_max = 1`, `b̄ₙ = 1/(n + 1)`,
`σ̄ₙ² = ψ̄ S (1 + 17 φ̄ₙ)`, `η = 4` and `α = 1/4`. -/
theorem coverage_liminf_witness :
    ∀ δ > 0, ∀ᶠ n in atTop, 1 - 1 / 4 - δ ≤ (design (C := EU n) (1 / 2) (by norm_num)
      (by norm_num)).Pr (fun z => |tauHat (1 / 2) (id : EU n → EU n)
        (worstOutcome (edgeGraph n) 1 (1 / ((n : ℝ) + 1))) z
          - gate (worstOutcome (edgeGraph n) 1 (1 / ((n : ℝ) + 1)))|
        ≤ chi (1 / 4) (1 / ((n : ℝ) + 1)) (sigmaBar n)) := by
  have hμ : ∀ n, InClass (edgeGraph n) 0 1 (1 / ((n : ℝ) + 1))
      (worstOutcome (edgeGraph n) 1 (1 / ((n : ℝ) + 1))) := fun n =>
    worstOutcome_inClass _ 0 1 _ (phi_nonneg n) (phi_le n)
  have hKt : Tendsto (fun n => (Fintype.card (EU n) : ℝ)) atTop atTop := by
    refine tendsto_atTop_mono (fun n => ?_) tendsto_natCast_atTop_atTop
    rw [card_EU]; linarith
  refine coverage_liminf (U := EU) (C := EU) edgeGraph (fun _ => id)
    (fun n => 1 / ((n : ℝ) + 1)) (fun n => worstOutcome (edgeGraph n) 1 (1 / ((n : ℝ) + 1))) hμ
    (γ := 1) zero_le_one (fun n c => ?_) ?_ (fun n => 1 / ((n : ℝ) + 1)) sigmaBar
    (fun n => ?_) (fun n => ?_) (η := 4) (by norm_num) (Eventually.of_forall fun n => ?_)
    (by norm_num) (by norm_num)
  · rw [clusterSize_id, one_mul, div_self (by rw [card_EU]; positivity)]; norm_num
  · simp only [nMax_edge, Nat.cast_one, one_pow, one_div]
    exact tendsto_inv_atTop_zero.comp hKt
  · have h := abs_bias_le (edgeGraph n) (id : EU n → EU n) 0 1 (1 / ((n : ℝ) + 1)) (1 / 2)
      (by norm_num) (by norm_num) _ (hμ n)
    rwa [bn_edge, mul_one] at h
  · have h := (worstVar_bounds (edgeGraph n) (id : EU n → EU n) (ψL := 0) (ψR := 1)
      (by norm_num) (phi_nonneg n) (phi_le n) (card_EU_pos n)).1 _ (hμ n)
    rw [psiBar_01, sizeShare_id, locRate_edge, psiMax_01, div_one] at h
    exact Real.sqrt_le_sqrt h
  · simp only [sigmaBar, card_EU]
    rw [Real.sq_sqrt (by positivity)]
    have : (0 : ℝ) ≤ 17 * (1 / ((n : ℝ) + 1)) := by positivity
    have h4 : 4 / (((n : ℝ) + 1) * 2) = 4 * (1 / (((n : ℝ) + 1) * 2)) * 1 := by ring
    rw [h4]
    exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)

/-- **`memberGram_trace_bounds` is not vacuous**: singleton clusters on the edge model meet the
trace constraints with `γ̄ = 1` (both bounds are `n²/K = n`). -/
theorem memberGram_trace_bounds_witness (n : ℕ) :
    (Fintype.card (EU n) : ℝ) ^ 2 / Fintype.card (EU n)
        ≤ Matrix.trace (onesMat (EU n) * (memberMat (id : EU n → EU n)
          * (memberMat (id : EU n → EU n))ᵀ)) ∧
      Matrix.trace (onesMat (EU n) * (memberMat (id : EU n → EU n)
          * (memberMat (id : EU n → EU n))ᵀ))
        ≤ 1 * (Fintype.card (EU n) : ℝ) ^ 2 / Fintype.card (EU n) :=
  memberGram_trace_bounds (id : EU n → EU n) (card_EU_pos n) fun c => by
    rw [clusterSize_id, one_mul, div_self (by rw [card_EU]; positivity), Nat.cast_one]

/-- **`sdp_certificate_min` is not vacuous.** On the edge model with singleton clusters, `ψ̄ = λφ̄²
= γ̄ = 1` and `𝒦 = {2(n + 1)}`, the trace constraint alone gives the positive lower bound `v K =
1/K` on the relaxation, and the certificate applies to the one-cluster design as `C★`. -/
theorem sdp_certificate_min_witness (n : ℕ) :
    sdpR (edgeGraph n) (fun _ : EU n => ()) (1 / 1) / sdpR (edgeGraph n) (id : EU n → EU n) (1 / 1)
        ≤ sdpR (edgeGraph n) (fun _ : EU n => ()) (1 / 1)
          / ({Fintype.card (EU n)} : Finset ℕ).inf' (Finset.singleton_nonempty _)
            (fun K => 1 / (K : ℝ)) ∧
      worstMSE (edgeGraph n) (fun _ : EU n => ()) 1 1
          / worstMSE (edgeGraph n) (id : EU n → EU n) 1 1
        ≤ sdpR (edgeGraph n) (fun _ : EU n => ()) (1 / 1)
          / ({Fintype.card (EU n)} : Finset ℕ).inf' (Finset.singleton_nonempty _)
            (fun K => 1 / (K : ℝ)) := by
  have hn : (0 : ℝ) < Fintype.card (EU n) := by exact_mod_cast card_EU_pos n
  refine sdp_certificate_min (edgeGraph n) (id : EU n → EU n) 1 1 1 zero_le_one one_pos _ _ _
    (fun K hK X z t hf _ hlo _ => ?_) (fun K hK => ?_) _ (Finset.mem_singleton_self _)
    (card_EU_pos n) (fun c => ?_)
  · obtain rfl := Finset.mem_singleton.mp hK
    have ht : 0 ≤ t := (sq_nonneg z).trans ((posSemidef_two_iff _ _).mp hf.2.2.2)
    have h := mul_le_mul_of_nonneg_left hlo
      (by positivity : (0 : ℝ) ≤ 1 / 1 / (Fintype.card (EU n) : ℝ) ^ 2)
    have e : 1 / 1 / (Fintype.card (EU n) : ℝ) ^ 2
        * ((Fintype.card (EU n) : ℝ) ^ 2 / Fintype.card (EU n)) = 1 / Fintype.card (EU n) := by
      field_simp
    rw [e] at h
    unfold sdpObj
    linarith
  · obtain rfl := Finset.mem_singleton.mp hK
    exact div_pos one_pos hn
  · rw [clusterSize_id, one_mul, div_self hn.ne', Nat.cast_one]

end Viviano.WitnessEdges

end Papers.arxiv_2310_14983

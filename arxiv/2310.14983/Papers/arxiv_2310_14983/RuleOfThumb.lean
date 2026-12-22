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

public import Papers.arxiv_2310_14983.Results.Variance

/-!
Viviano et al.'s Theorem 3.4 (rule of thumb), and its exact "if and only if" version.

The approximate worst-case MSE of eq. (8) is `B*(C) = ψ̄ ∑_k n_k²/n² + λφ̄² b_n(C)²`. For the
Bernoulli design (every unit its own cluster) with every unit having a neighbor it is
`ψ̄/n + λφ̄²`. So the Bernoulli design is at least as bad as the cluster design **iff**
`(λφ̄²/ψ̄)(1 − b_n²) ≥ ∑_k n_k²/n² − 1/n`. The paper states the condition
`(λφ̄²/ψ̄)⁻¹ ≤ K(1 − b_n²)/γ`, i.e. `(λφ̄²/ψ̄)(1 − b_n²) ≥ ∑_k n_k²/n²`: it drops the `−1/n`,
which makes it sufficient but not necessary.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- The approximate worst-case MSE `B*` of eq. (8), for a graph, a
clustering, the variance constant ψ̄ and the bias weight
`λφ̄²`. -/
noncomputable def worstMSE (G : Graph U) (clus : U → C) (ψ L : ℝ) : ℝ :=
  ψ * (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2 + L * G.bn clus ^ 2

/-- The paper's size dispersion `γ = (1/K) ∑_k γ_k²` with `γ_k = n_k K/n`, for a
clustering with `K = |C|` clusters. -/
noncomputable def gammaUnder (clus : U → C) : ℝ :=
  (1 / (Fintype.card C : ℝ)) *
    ∑ c, ((clusterSize clus c : ℝ) * Fintype.card C / Fintype.card U) ^ 2

section Proofs

variable (G : Graph U) (clus : U → C)

omit [DecidableEq U] in
/-- `γ/K = ∑_k n_k²/n²`. -/
lemma gammaUnder_div (hC : 0 < Fintype.card C) (hU : 0 < Fintype.card U) :
    gammaUnder clus / Fintype.card C
      = (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2 := by
  have hK : (Fintype.card C : ℝ) ≠ 0 := by exact_mod_cast hC.ne'
  have hn : (Fintype.card U : ℝ) ≠ 0 := by exact_mod_cast hU.ne'
  unfold gammaUnder
  rw [Finset.sum_div, Finset.mul_sum, Finset.sum_div]
  refine Finset.sum_congr rfl fun c _ => ?_
  field_simp

omit [Fintype C] [DecidableEq C] in
/-- Every unit in its own cluster: `∑_k n_k² = n`. -/
lemma sum_sq_clusterSize_id : ∑ c : U, (clusterSize (id : U → U) c : ℝ) ^ 2 = Fintype.card U := by
  have h : ∀ c : U, clusterSize (id : U → U) c = 1 := by
    intro c
    unfold clusterSize
    rw [Finset.card_eq_one]
    exact ⟨c, by ext i; simp⟩
  simp [h]

/-- With every unit having a neighbor, the Bernoulli design cuts every edge: `b_n = 1`. -/
lemma bn_id (hN : ∀ i, (G.N i).Nonempty) (hU : 0 < Fintype.card U) :
    G.bn (id : U → U) = 1 := by
  have hn : (Fintype.card U : ℝ) ≠ 0 := by exact_mod_cast hU.ne'
  rw [G.bn_injective id Function.injective_id, Finset.filter_true_of_mem fun i _ => hN i,
    Finset.card_univ, div_self hn]

/-- The Bernoulli design's worst-case MSE is `ψ̄/n + λφ̄²`. -/
lemma worstMSE_id (ψ L : ℝ) (hN : ∀ i, (G.N i).Nonempty) (hU : 0 < Fintype.card U) :
    worstMSE G (id : U → U) ψ L = ψ / Fintype.card U + L := by
  have hn : (Fintype.card U : ℝ) ≠ 0 := by exact_mod_cast hU.ne'
  unfold worstMSE
  rw [sum_sq_clusterSize_id, bn_id G hN hU]
  field_simp

/-- **Rule of thumb, exact.** If every unit has a neighbor, the population is
nonempty and ψ̄ > 0, the Bernoulli design's worst-case MSE is at least the
cluster design's **iff** `(λφ̄²/ψ̄)(1 − b_n²) ≥ ∑_k n_k²/n² − 1/n`. -/
theorem rule_of_thumb_iff (ψ L : ℝ) (hψ : 0 < ψ) (hN : ∀ i, (G.N i).Nonempty)
    (hU : 0 < Fintype.card U) :
    worstMSE G clus ψ L ≤ worstMSE G (id : U → U) ψ L
      ↔ (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2
            - 1 / Fintype.card U ≤ L / ψ * (1 - G.bn clus ^ 2) := by
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  rw [worstMSE_id G ψ L hN hU]
  unfold worstMSE
  rw [← sub_nonneg, ← sub_nonneg (a := L / ψ * _)]
  have key : ψ / Fintype.card U + L
        - (ψ * (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2
          + L * G.bn clus ^ 2)
      = ψ * (L / ψ * (1 - G.bn clus ^ 2)
          - ((∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2
            - 1 / Fintype.card U)) := by
    field_simp
    ring
  rw [key]
  constructor
  · intro h; exact nonneg_of_mul_nonneg_right (by linarith) hψ
  · intro h; exact mul_nonneg hψ.le h

/-- **Rule of thumb, as stated by Viviano et al. (Theorem 3.4).** With ψ̄ > 0,
λφ̄² > 0, every unit having a neighbor and `K = |C|` ≥ 1, if
`(λφ̄²/ψ̄)⁻¹ ≤ K(1 − b_n²)/γ` then the Bernoulli design is at least as bad as the cluster
design. -/
theorem rule_of_thumb_paper (ψ L : ℝ) (hψ : 0 < ψ) (hL : 0 < L)
    (hN : ∀ i, (G.N i).Nonempty) (hU : 0 < Fintype.card U) (hC : 0 < Fintype.card C)
    (hcond : (L / ψ)⁻¹ ≤ Fintype.card C * (1 - G.bn clus ^ 2) / gammaUnder clus) :
    worstMSE G clus ψ L ≤ worstMSE G (id : U → U) ψ L := by
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hK : (0 : ℝ) < Fintype.card C := by exact_mod_cast hC
  have hγK := gammaUnder_div clus hC hU
  -- `γ > 0` because some cluster is nonempty
  have hγ : 0 < gammaUnder clus := by
    have hsum : 0 < ∑ c, (clusterSize clus c : ℝ) ^ 2 := by
      obtain ⟨i⟩ : Nonempty U := Fintype.card_pos_iff.mp hU
      have hpos : 0 < (clusterSize clus (clus i) : ℝ) := by
        unfold clusterSize
        exact_mod_cast Finset.card_pos.mpr ⟨i, by simp⟩
      exact lt_of_lt_of_le (by positivity)
        (Finset.single_le_sum (f := fun c => (clusterSize clus c : ℝ) ^ 2)
          (fun c _ => sq_nonneg _) (Finset.mem_univ (clus i)))
    have : 0 < gammaUnder clus / Fintype.card C := by rw [hγK]; positivity
    exact (div_pos_iff_of_pos_right hK).mp this
  rw [rule_of_thumb_iff G clus ψ L hψ hN hU]
  rw [inv_div, div_le_div_iff₀ hL hγ] at hcond
  have hsq : (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2
      ≤ L / ψ * (1 - G.bn clus ^ 2) := by
    rw [← hγK, div_le_iff₀ hK, div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ hψ]
    linarith
  have : (0 : ℝ) ≤ 1 / Fintype.card U := by positivity
  linarith

/-- **The paper's condition, restated.** With ψ̄, λφ̄² > 0, a nonempty
population and `K ≥ 1`, `(λφ̄²/ψ̄)⁻¹ ≤ K(1 − b_n²)/γ` iff
`∑_k n_k²/n² ≤ (λφ̄²/ψ̄)(1 − b_n²)`: `rule_of_thumb_iff` without the `−1/n`. -/
theorem rule_of_thumb_paper_iff (ψ L : ℝ) (hψ : 0 < ψ) (hL : 0 < L)
    (hU : 0 < Fintype.card U) (hC : 0 < Fintype.card C) :
    (L / ψ)⁻¹ ≤ Fintype.card C * (1 - G.bn clus ^ 2) / gammaUnder clus
      ↔ (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2
          ≤ L / ψ * (1 - G.bn clus ^ 2) := by
  have hK : (0 : ℝ) < Fintype.card C := by exact_mod_cast hC
  have hγK := gammaUnder_div clus hC hU
  have hγ : 0 < gammaUnder clus := by
    have hsum : 0 < ∑ c, (clusterSize clus c : ℝ) ^ 2 := by
      obtain ⟨i⟩ : Nonempty U := Fintype.card_pos_iff.mp hU
      have hpos : 0 < (clusterSize clus (clus i) : ℝ) := by
        unfold clusterSize
        exact_mod_cast Finset.card_pos.mpr ⟨i, by simp⟩
      exact lt_of_lt_of_le (by positivity)
        (Finset.single_le_sum (f := fun c => (clusterSize clus c : ℝ) ^ 2)
          (fun c _ => sq_nonneg _) (Finset.mem_univ (clus i)))
    have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
    have : 0 < gammaUnder clus / Fintype.card C := by rw [hγK]; positivity
    exact (div_pos_iff_of_pos_right hK).mp this
  rw [← hγK, inv_div, div_le_div_iff₀ hL hγ, div_le_iff₀ hK, div_mul_eq_mul_div,
    div_mul_eq_mul_div, le_div_iff₀ hψ]
  constructor <;> intro h <;> linarith

/-- **The `−1/n` band.** For any clustering with ψ̄, λφ̄² > 0,
every unit having a neighbor, a nonempty population and `K ≥ 1`:
if `∑_k n_k²/n² − 1/n ≤ (λφ̄²/ψ̄)(1 − b_n²) < ∑_k n_k²/n²` then the Bernoulli design is at
least as bad as the cluster design, yet the paper's condition fails. -/
theorem rule_of_thumb_band (ψ L : ℝ) (hψ : 0 < ψ) (hL : 0 < L)
    (hN : ∀ i, (G.N i).Nonempty) (hU : 0 < Fintype.card U) (hC : 0 < Fintype.card C)
    (hlo : (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2 - 1 / Fintype.card U
      ≤ L / ψ * (1 - G.bn clus ^ 2))
    (hhi : L / ψ * (1 - G.bn clus ^ 2)
      < (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2) :
    worstMSE G clus ψ L ≤ worstMSE G (id : U → U) ψ L
      ∧ ¬ (L / ψ)⁻¹ ≤ Fintype.card C * (1 - G.bn clus ^ 2) / gammaUnder clus := by
  refine ⟨(rule_of_thumb_iff G clus ψ L hψ hN hU).mpr hlo, fun h => ?_⟩
  have := (rule_of_thumb_paper_iff G clus ψ L hψ hL hU hC).mp h
  linarith

end Proofs

end Papers.arxiv_2310_14983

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

public import Papers.arxiv_2310_14983.WorstCaseVariance
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
Non-vacuity witnesses for the asymptotic forms of Viviano et al.'s Lemma 3.2 and Theorem 3.3
(`worstVar_asymptotic`, `worstMSE_asymptotic`).

The model: `n + 1` units with no edges, each its own cluster, outcome range `[0, 1]`,
spillover bound `φ̄ₙ = 1/(n + 1) > 0` and `ε = 0`. Then `N_max = 1`, so Assumption 3's rate is
`φ̄ₙ min(n + 1, 1) = 1/(n + 1) → 0`, and every hypothesis holds, including the limsup form of
Assumption 3.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Filter Topology

namespace Witness.ViviAsymptotic

open Viviano

/-- The edgeless graph on `n + 1` units. -/
def isoGraph (n : ℕ) : Graph (Fin (n + 1)) := ⟨fun _ => ∅, by simp, by simp⟩

lemma nMax_isoGraph (n : ℕ) : nMax (isoGraph n) = 1 :=
  le_antisymm (max_le le_rfl (Finset.sup_le fun i _ => by simp [isoGraph])) (le_max_left _ _)

lemma locRate_isoGraph (n : ℕ) :
    locRate (isoGraph n) (1 / ((n : ℝ) + 1)) = 1 / ((n : ℝ) + 1) := by
  have h : min ((Fintype.card (Fin (n + 1)) : ℕ) : ℝ) (((nMax (isoGraph n) : ℕ) : ℝ) ^ 2) = 1 := by
    rw [nMax_isoGraph, Fintype.card_fin]
    push_cast
    rw [one_pow]
    exact min_eq_right (by have : (0 : ℝ) ≤ n := n.cast_nonneg; linarith)
  unfold locRate
  rw [h, mul_one]

/-- Assumption 3 holds with `ε = 0`. -/
lemma isoGraph_loc :
    ∀ η > 0, ∀ᶠ n in atTop, locRate (isoGraph n) (1 / ((n : ℝ) + 1)) ≤ 0 + η := by
  intro η hη
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hη)]
    with n hn
  rw [locRate_isoGraph]; linarith

lemma phi_nonneg (n : ℕ) : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity

lemma phi_le (n : ℕ) : 1 / ((n : ℝ) + 1) ≤ 1 - 0 := by
  rw [div_le_iff₀ (by positivity)]; have : (0 : ℝ) ≤ n := n.cast_nonneg; linarith

/-- **`worstVar_asymptotic` (Lemma 3.2) is not vacuous.** -/
theorem worstVar_asymptotic_witness :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (isoGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ →
        varHalf (id : Fin (n + 1) → Fin (n + 1)) μ
          ≤ psiBar 0 1 * sizeShare (id : Fin (n + 1) → Fin (n + 1))
            * (1 + 17 / psiMax 0 1 * (0 + η))) ∧
      ∃ μ, InClass (isoGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ ∧
        |biasHalf (id : Fin (n + 1) → Fin (n + 1)) μ|
          = 1 / ((n : ℝ) + 1) * (isoGraph n).bn id ∧
        psiBar 0 1 * sizeShare (id : Fin (n + 1) → Fin (n + 1)) * (1 - 17 / psiMax 0 1 * (0 + η))
          ≤ varHalf (id : Fin (n + 1) → Fin (n + 1)) μ :=
  worstVar_asymptotic (U := fun n => Fin (n + 1)) (C := fun n => Fin (n + 1)) isoGraph
    (fun _ => id) (fun n => 1 / ((n : ℝ) + 1)) (by norm_num) phi_nonneg phi_le
    (fun n => by rw [Fintype.card_fin]; exact Nat.succ_pos n) isoGraph_loc

/-- **`worstMSE_asymptotic` (Theorem 3.3) is not vacuous** (`λ = 1`). -/
theorem worstMSE_asymptotic_witness :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (isoGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ →
        varHalf (id : Fin (n + 1) → Fin (n + 1)) μ
            + 1 * biasHalf (id : Fin (n + 1) → Fin (n + 1)) μ ^ 2
          ≤ worstMSE (isoGraph n) id (psiBar 0 1) (1 * (1 / ((n : ℝ) + 1)) ^ 2)
            * (1 + 17 / psiMax 0 1 * (0 + η))) ∧
      ∃ μ, InClass (isoGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ ∧
        |biasHalf (id : Fin (n + 1) → Fin (n + 1)) μ|
          = 1 / ((n : ℝ) + 1) * (isoGraph n).bn id ∧
        worstMSE (isoGraph n) id (psiBar 0 1) (1 * (1 / ((n : ℝ) + 1)) ^ 2)
            * (1 - 17 / psiMax 0 1 * (0 + η))
          ≤ varHalf (id : Fin (n + 1) → Fin (n + 1)) μ
            + 1 * biasHalf (id : Fin (n + 1) → Fin (n + 1)) μ ^ 2 :=
  worstMSE_asymptotic (U := fun n => Fin (n + 1)) (C := fun n => Fin (n + 1)) isoGraph
    (fun _ => id) (fun n => 1 / ((n : ℝ) + 1)) (by norm_num) phi_nonneg phi_le
    (fun n => by rw [Fintype.card_fin]; exact Nat.succ_pos n) (by norm_num) isoGraph_loc

end Witness.ViviAsymptotic

end Papers.arxiv_2310_14983

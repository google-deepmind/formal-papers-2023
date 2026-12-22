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

public import Papers.arxiv_2310_14983.Heterogeneous
public import Papers.arxiv_2310_14983.WitnessEdges

/-!
Witnesses for `Heterogeneous.lean` (Theorem `thm:worst_case_heterogeneous`): the hypotheses hold
with genuinely heterogeneous ranges and weights, and the bounds are informative.

The model is `WitnessEdges.edgeGraph n`: `n + 1` disjoint edges `(k, false) — (k, true)`, each unit
its own cluster. Unit `(k, true)` has range `[−1, 2]` and weight `α = 1`; unit `(k, false)` has
range `[0, 1]` and weight `α = 1/2`. Both satisfy `|ψ_L| ≤ |ψ_R|`, `ψ̄ᵢ` is `4` and `2`, so
`L = 5/(n + 1)`, `b_{n,α} = 3/4` and the average `ψ̄ᵢ` is `3`.

* `het_witness`: at `n = 0` and `φ̄ = 1/100`, `hetVar_bounds` with `M = 2` gives `|bias| ≤ 3/400`
  and `Var τ̂ ≤ 5 + 3/10` for every outcome, and `|bias| = 3/400` and `Var τ̂ ≥ 5 − 3/10` for the
  paper's construction.
* `het_asymptotic_witness`: with `φ̄ₙ = 1/(n + 1)` (Assumption 3 with `ε = 0`), `γ̄ = 1`, `ψ̲ = 3`
  and `λ = 1`, the asymptotic statement holds with `κ = 40η/3`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Filter Finset

namespace Viviano.WitnessHet

open WitnessEdges

/-- Lower ends: `−1` for `(k, true)`, `0` for `(k, false)`. -/
noncomputable def ψLw {n : ℕ} (i : EU n) : ℝ := if i.2 then -1 else 0
/-- Upper ends: `2` for `(k, true)`, `1` for `(k, false)`. -/
noncomputable def ψRw {n : ℕ} (i : EU n) : ℝ := if i.2 then 2 else 1
/-- Spillover weights: `1` for `(k, true)`, `1/2` for `(k, false)`. -/
noncomputable def αw {n : ℕ} (i : EU n) : ℝ := if i.2 then 1 else 1 / 2

lemma psiBarI_w {n : ℕ} (i : EU n) : psiBarI ψLw ψRw i = if i.2 then 4 else 2 := by
  unfold psiBarI psiMax ψLw ψRw
  cases i.2 <;> norm_num

lemma sum_bool {n : ℕ} (f : Bool → ℝ) : ∑ i : EU n, f i.2 = ((n : ℝ) + 1) * (f true + f false) := by
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_bool, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast; ring

lemma clusterTotal_id {n : ℕ} (s : EU n → ℝ) (c : EU n) : clusterTotal (id : EU n → EU n) s c
    = s c := by
  simp [clusterTotal, Finset.filter_eq']

/-- `L = 5/(n + 1)`. -/
lemma hetLead_w (n : ℕ) : hetLead (id : EU n → EU n) ψLw ψRw = 5 / ((n : ℝ) + 1) := by
  unfold hetLead
  simp only [clusterTotal_id, psiBarI_w, card_EU]
  have h := sum_bool (n := n) (fun b => (if b then (4 : ℝ) else 2) ^ 2)
  simp only at h
  rw [h]
  have : (n : ℝ) + 1 ≠ 0 := by positivity
  field_simp
  norm_num

/-- `b_{n,α} = 3/4`. -/
lemma bnAlpha_w (n : ℕ) : bnAlpha (edgeGraph n) (id : EU n → EU n) αw = 3 / 4 := by
  unfold bnAlpha
  simp only [cut_id, degC_edge, Nat.cast_one, mul_one, div_one, card_EU, αw]
  have h := sum_bool (n := n) (fun b => if b then (1 : ℝ) else 1 / 2)
  simp only at h
  rw [h]
  have : (n : ℝ) + 1 ≠ 0 := by positivity
  field_simp
  norm_num

/-- The average `ψ̄ᵢ` is `3`. -/
lemma avg_psiBar_w (n : ℕ) :
    (1 / (Fintype.card (EU n) : ℝ)) * ∑ i, psiBarI (ψLw : EU n → ℝ) ψRw i = 3 := by
  simp only [psiBarI_w, card_EU]
  have h := sum_bool (n := n) (fun b => if b then (4 : ℝ) else 2)
  simp only at h
  rw [h]
  have : (n : ℝ) + 1 ≠ 0 := by positivity
  field_simp
  norm_num

lemma w_ranges {n : ℕ} (φ : ℝ) (hφ : φ ≤ 1) :
    (∀ i : EU n, ψLw i < ψRw i) ∧ (∀ i : EU n, |ψLw i| ≤ |ψRw i|) ∧
      (∀ i : EU n, φ ≤ ψRw i - ψLw i) ∧ (∀ i : EU n, 0 ≤ αw i ∧ αw i ≤ 1) := by
  refine ⟨fun ⟨k, b⟩ => ?_, fun ⟨k, b⟩ => ?_, fun ⟨k, b⟩ => ?_, fun ⟨k, b⟩ => ?_⟩ <;> cases b <;>
  simp only [ψLw, ψRw, αw] <;> norm_num <;> linarith

/-- **Finite witness.** One edge, `φ̄ = 1/100`: every outcome in the class has `|bias| ≤ 3/400`
and `Var τ̂ ≤ 5 + 3/10`; the paper's construction has `|bias| = 3/400` and
`Var τ̂ ≥ 5 − 3/10`. Ranges and weights differ across the two units. -/
theorem het_witness :
    (∀ μ, InClassHet (edgeGraph 0) ψLw ψRw (1 / 100) αw μ →
      |biasHalf (id : EU 0 → EU 0) μ| ≤ 3 / 400 ∧ varHalf (id : EU 0 → EU 0) μ ≤ 5 + 3 / 10) ∧
    ∃ μ, InClassHet (edgeGraph 0) ψLw ψRw (1 / 100) αw μ ∧
      |biasHalf (id : EU 0 → EU 0) μ| = 3 / 400 ∧ 5 - 3 / 10 ≤ varHalf (id : EU 0 → EU 0) μ := by
  obtain ⟨hψ, hsign, hφ, hα⟩ := w_ranges (n := 0) (1 / 100) (by norm_num)
  obtain ⟨hup, μ, hμ, hb, hlo⟩ := hetVar_bounds (edgeGraph 0) (id : EU 0 → EU 0) (M := 2) hψ
    (Or.inl hsign) (by norm_num) hφ hα (card_EU_pos 0)
    (fun i => by exact_mod_cast (Finset.card_le_univ _).trans (by simp))
  have hL := hetLead_w 0
  have hB := bnAlpha_w 0
  have hN := card_EU 0
  have hS := avg_psiBar_w 0
  simp only [Nat.cast_zero, zero_add, one_mul, div_one] at hL hN
  rw [hN] at hS
  have hS' : ∑ i, psiBarI (ψLw : EU 0 → ℝ) ψRw i = 6 := by linarith
  rw [hL, hS', hN] at hup hlo
  rw [hB] at hup hb
  refine ⟨fun ν hν => ?_, μ, hμ, ?_, ?_⟩
  · obtain ⟨h1, h2⟩ := hup ν hν
    exact ⟨by linarith, by linarith⟩
  · rw [hb]; norm_num
  · linarith

/-- The spillover bounds of the asymptotic witness, `φ̄ₙ = 1/(n + 1)`. -/
noncomputable def phiW (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- **Asymptotic witness.** With `φ̄ₙ = 1/(n + 1)`, `γ̄ = 1`, `ψ̲ = 3`, `ε = 0` and `λ = 1`, for
every `η > 0`, eventually, with `κ = 40η/3`: every outcome has `|bias| ≤ φ̄ₙ·3/4`, `Var τ̂ ≤ L(1 +
κ)` and `MSE ≤ B*_α (1 + κ)`, and one outcome has `|bias| = φ̄ₙ·3/4`, `Var τ̂ ≥ L(1 − κ)` and
`MSE ≥ B*_α (1 − κ)`, with `L = 5/(n + 1)` (`hetLead_w`) and
`B*_α = 5/(n + 1) + (3/(4(n + 1)))²`. -/
theorem het_asymptotic_witness :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClassHet (edgeGraph n) ψLw ψRw (phiW n) αw μ →
        |biasHalf (id : EU n → EU n) μ| ≤ phiW n * bnAlpha (edgeGraph n) id αw ∧
        varHalf (id : EU n → EU n) μ
          ≤ hetLead (id : EU n → EU n) ψLw ψRw * (1 + 40 * 1 * (0 + η) / 3) ∧
        varHalf (id : EU n → EU n) μ + 1 * biasHalf (id : EU n → EU n) μ ^ 2
          ≤ hetMSE (edgeGraph n) id ψLw ψRw αw (1 * phiW n ^ 2)
            * (1 + 40 * 1 * (0 + η) / 3)) ∧
      ∃ μ, InClassHet (edgeGraph n) ψLw ψRw (phiW n) αw μ ∧
        |biasHalf (id : EU n → EU n) μ| = phiW n * bnAlpha (edgeGraph n) id αw ∧
        hetLead (id : EU n → EU n) ψLw ψRw * (1 - 40 * 1 * (0 + η) / 3)
          ≤ varHalf (id : EU n → EU n) μ ∧
        hetMSE (edgeGraph n) id ψLw ψRw αw (1 * phiW n ^ 2)
            * (1 - 40 * 1 * (0 + η) / 3)
          ≤ varHalf (id : EU n → EU n) μ + 1 * biasHalf (id : EU n → EU n) μ ^ 2 := by
  have hφ1 : ∀ n : ℕ, phiW n ≤ 1 := fun n => by
    unfold phiW; rw [div_le_one (by positivity)]; have := n.cast_nonneg (α := ℝ); linarith
  refine het_asymptotic (U := fun n => EU n) (C := fun n => EU n) (fun n => edgeGraph n)
    (fun n => id) (fun _ => ψLw) (fun _ => ψRw) (fun _ => αw) phiW
    (fun n => (w_ranges (n := n) _ (hφ1 n)).1) (fun n => Or.inl (w_ranges (n := n) _ (hφ1 n)).2.1)
    (fun n => by unfold phiW; positivity) (fun n => (w_ranges (n := n) _ (hφ1 n)).2.2.1)
    (fun n => (w_ranges (n := n) _ (hφ1 n)).2.2.2) (fun n => card_EU_pos n) (by norm_num)
    (fun n => card_EU_pos n) (fun n c => ?_) (by norm_num) (fun n => (avg_psiBar_w n).ge) ?_
  · rw [clusterSize_id]
    have : (0 : ℝ) < Fintype.card (EU n) := by exact_mod_cast card_EU_pos n
    rw [one_mul, div_self this.ne']; norm_num
  · intro η hη
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / η)
    filter_upwards [eventually_ge_atTop N] with n hn
    rw [locRate_edge, zero_add]
    unfold phiW
    rw [div_le_iff₀ (by positivity)]
    have h1 : (N : ℝ) ≤ n := by exact_mod_cast hn
    rw [div_lt_iff₀ hη] at hN
    nlinarith

end Viviano.WitnessHet

end Papers.arxiv_2310_14983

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

public import Papers.arxiv_2310_14983.RandomOutcomes
public import Papers.arxiv_2310_14983.WitnessEdges

/-!
Witnesses for `RandomOutcomes.lean` (Theorem `thm:random`): Bernoulli outcomes.

On `WitnessEdges.edgeGraph n` (`n + 1` disjoint edges, singleton clusters), each unit `i` has two
private coins, `aᵢ` with probability `1/2` and `bᵢ` with probability `1 − 2φ̄ₙ`, and

  `Yᵢ(d) = aᵢ · (1 if i's partner is treated, else bᵢ)`,

with `φ̄ₙ = 1/(100(n + 1))`. So `Yᵢ(d) ∈ {0, 1}`, `E[Yᵢ(d)] = 1/2` if the partner is treated and
`1/2 − φ̄ₙ` otherwise, which is exactly the paper's worst case `μ*` on `[0, 1/2]`; `g = id`
(`E[Y²] = E[Y]`), `L_g = 1`, and different units use disjoint coins, so `δ = 0`.

* `bern_randomClass`: the model satisfies every hypothesis, with means `μ*`.
* `random_witness`: at `n = 0` (`φ̄ = 1/100`), `T = 1`, `κ = 2/5`, `|bias| = 1/100`, and the
  MSE lies in `[(1 + 10⁻⁴)(3/5), (1 + 10⁻⁴)(7/5)]`.
* `random_asymptotic_witness`: the asymptotic statement applies along `n`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Filter Finset
open Causalean.Experimentation.DesignBased

namespace Viviano.WitnessRandom

open WitnessEdges

/-- The spillover bound `φ̄ₙ = 1/(100(n + 1))`. -/
noncomputable def phiN (n : ℕ) : ℝ := 1 / (100 * ((n : ℝ) + 1))

lemma phiN_nonneg (n : ℕ) : 0 ≤ phiN n := by unfold phiN; positivity

lemma phiN_le (n : ℕ) : phiN n ≤ 1 / 100 := by
  unfold phiN
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  have := n.cast_nonneg (α := ℝ); nlinarith

/-- Coin probabilities: `bᵢ` (second component `true`) has `1 − 2φ̄ₙ`, `aᵢ` has `1/2`. -/
noncomputable def coinP (n : ℕ) (k : EU n × Bool) : ℝ := if k.2 then 1 - 2 * phiN n else 1 / 2

lemma coinP_nonneg (n : ℕ) (k : EU n × Bool) : 0 ≤ coinP n k := by
  unfold coinP; have := phiN_le n; split_ifs <;> linarith

lemma coinP_le (n : ℕ) (k : EU n × Bool) : coinP n k ≤ 1 := by
  unfold coinP; have := phiN_nonneg n; split_ifs <;> linarith

/-- The noise law: independent coins. -/
noncomputable def noise (n : ℕ) : FiniteDesign (EU n × Bool → Bool) :=
  bernoulliDesign (coinP n) (coinP_nonneg n) (coinP_le n)

/-- The Bernoulli outcomes `Yᵢ(d) = aᵢ · (1 if the partner is treated, else bᵢ)`. -/
noncomputable def bernY (n : ℕ) : EU n → (EU n → Bool) → (EU n × Bool → Bool) → ℝ :=
  fun i d ω => (if ω (i, false) then 1 else 0) *
    (if d (partner i) then 1 else if ω (i, true) then 1 else 0)

lemma bernY_sq (n : ℕ) (i : EU n) (d : EU n → Bool) (ω : EU n × Bool → Bool) :
    bernY n i d ω ^ 2 = bernY n i d ω := by
  unfold bernY; split_ifs <;> norm_num

lemma treatedShare_edge (n : ℕ) (i : EU n) (d : EU n → Bool) :
    treatedShare (edgeGraph n) i d = if d (partner i) then 1 else 0 := by
  rw [treatedShare, degC_edge]
  simp only [edgeGraph, Finset.sum_singleton, div_one]

/-- The means are the paper's `μ*` on `[0, 1/2]` with `φ̄ₙ`. -/
lemma meanOut_bern (n : ℕ) :
    meanOut (noise n) (bernY n) = worstOutcome (edgeGraph n) (1 / 2) (phiN n) := by
  funext i d
  rw [worstOutcome_apply, treatedShare_edge, degC_edge]
  simp only [edgeGraph, Finset.card_singleton, Nat.cast_one, div_one]
  unfold meanOut bernY noise
  cases hd : d (partner i)
  · simp only [Bool.false_eq_true, ite_false, mul_zero, add_zero]
    have h := FiniteDesign.E_prod_apply₂ (fun k => coinDesign (coinP n k) (coinP_nonneg n k)
      (coinP_le n k)) (i := (i, false)) (j := (i, true)) (by simp)
      (fun b => if b then (1 : ℝ) else 0) (fun b => if b then (1 : ℝ) else 0)
    simp only [coinDesign_E, ite_true, Bool.false_eq_true, ite_false, mul_one, mul_zero,
      add_zero, coinP] at h
    exact h.trans (by ring)
  · simp only [ite_true, mul_one]
    rw [bernoulliDesign_E_treat]
    simp [coinP]

/-- The Bernoulli model satisfies the theorem's assumptions on `[0, 1/2]` with `φ̄ₙ`,
`δ = 0` and `g = id`. -/
lemma bern_randomClass (n : ℕ) :
    RandomClass (edgeGraph n) 0 (1 / 2) (phiN n) 0 id (noise n) (bernY n) where
  mean_mem := by
    rw [meanOut_bern]
    exact worstOutcome_inClass _ 0 (1 / 2) _ (phiN_nonneg n) (by have := phiN_le n; linarith)
  second i d := by
    rw [(noise n).E_congr (bernY_sq n i d)]; rfl
  weak d x := by
    have hcov : ∀ i j, j ≠ i → (noise n).Cov (bernY n i d) (bernY n j d) = 0 := by
      intro i j hji
      unfold noise bernoulliDesign
      refine FiniteDesign.Cov_prod_disjoint_zero _ {(i, false), (i, true)} {(j, false), (j, true)}
        ?_ _ _ ?_ ?_
      · refine Finset.disjoint_left.mpr fun a ha hb => hji ?_
        have h1 : a.1 = i := by
          simp only [Finset.mem_insert, Finset.mem_singleton] at ha
          rcases ha with rfl | rfl <;> rfl
        have h2 : a.1 = j := by
          simp only [Finset.mem_insert, Finset.mem_singleton] at hb
          rcases hb with rfl | rfl <;> rfl
        exact h2.symm.trans h1
      · intro w w' h
        unfold bernY
        rw [h (i, false) (by simp), h (i, true) (by simp)]
      · intro w w' h
        unfold bernY
        rw [h (j, false) (by simp), h (j, true) (by simp)]
    have : ∑ i, ∑ j ∈ univ.erase i, x i * x j * (noise n).Cov (bernY n i d) (bernY n j d) = 0 :=
      Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j hj => by
        rw [hcov i j (Finset.ne_of_mem_erase hj), mul_zero]
    rw [this, abs_zero, zero_mul]

lemma bern_hyps :
    (0 : ℝ) < 1 / 2 ∧ |(0 : ℝ)| ≤ 1 / 2 ∧ (∀ x : ℝ, 0 ≤ x → x ≤ 1 / 2 → id x ≤ id (1 / 2)) ∧
      (1 / 2 : ℝ) ^ 2 ≤ id (1 / 2) ∧
      (∀ x : ℝ, 0 ≤ x → x ≤ 1 / 2 → id (1 / 2 : ℝ) - id x ≤ 1 * (1 / 2 - x)) := by
  refine ⟨by norm_num, by norm_num, fun x _ h => h, by norm_num, fun x _ _ => by simp⟩

/-- **Finite witness.** One edge with Bernoulli outcomes, `φ̄ = 1/100`: the target is `T = 1`,
`κ = 2/5`, the bias is `1/100` in absolute value, and the MSE lies in
`[(1 + 10⁻⁴)(3/5), (1 + 10⁻⁴)(7/5)]`. -/
theorem random_witness :
    randTarget (id : EU 0 → EU 0) 0 (1 / 2) id = 1 ∧
    randKappa (edgeGraph 0) 0 (1 / 2) (phiN 0) 0 1 id = 2 / 5 ∧
    |(jointDesign (EU 0) (noise 0)).E (tauRand id (bernY 0))
        - gate (meanOut (noise 0) (bernY 0))| = 1 / 100 ∧
    (1 + (1 / 100) ^ 2) * (3 / 5)
      ≤ (jointDesign (EU 0) (noise 0)).Var (tauRand id (bernY 0))
        + 1 * ((jointDesign (EU 0) (noise 0)).E (tauRand id (bernY 0))
          - gate (meanOut (noise 0) (bernY 0))) ^ 2 ∧
    (jointDesign (EU 0) (noise 0)).Var (tauRand id (bernY 0))
        + 1 * ((jointDesign (EU 0) (noise 0)).E (tauRand id (bernY 0))
          - gate (meanOut (noise 0) (bernY 0))) ^ 2
      ≤ (1 + (1 / 100) ^ 2) * (7 / 5) := by
  obtain ⟨hψ, hsign, hgmax, hgR, hLip⟩ := bern_hyps
  have hφ0 : phiN 0 = 1 / 100 := by norm_num [phiN]
  obtain ⟨hup, hlo⟩ := randMSE_bounds (edgeGraph 0) (id : EU 0 → EU 0) (E := EU 0 × Bool → Bool)
    (lam := 1) hψ hsign (phiN_nonneg 0) (by have := phiN_le 0; linarith) le_rfl hgmax hgR hLip
    (by norm_num) (card_EU_pos 0) (by norm_num)
  have hT : randTarget (id : EU 0 → EU 0) 0 (1 / 2) id = 1 := by
    unfold randTarget
    rw [sizeShare_id, card_EU]
    norm_num [psiBar, psiMax]
  have hk : randKappa (edgeGraph 0) 0 (1 / 2) (phiN 0) 0 1 id = 2 / 5 := by
    unfold randKappa
    rw [locRate_edge, hφ0]
    norm_num [psiMax]
  have hbn := bn_edge 0
  obtain ⟨hb, hl⟩ := hlo _ _ (bern_randomClass 0) (meanOut_bern 0)
  have hu := hup _ _ (bern_randomClass 0)
  rw [hT, hk, hbn, hφ0] at hu hl
  rw [hbn, hφ0] at hb
  refine ⟨hT, hk, by rw [hb]; norm_num, ?_, ?_⟩
  · convert hl using 1; norm_num
  · convert hu using 1; norm_num

/-- **Asymptotic witness.** Along `n`, with `φ̄ₙ = 1/(100(n + 1))` and `δ = 0`: for every
`η > 0`, eventually the Bernoulli model has `MSE ≤ Bₙ(1 + 42η)` and `MSE ≥ Bₙ(1 − 42η)`, with
`|bias| = φ̄ₙ`, where `Bₙ = T + φ̄ₙ² b_n²` with `b_n = 1`, and the constant is
`(18Ψ + L_g + g(ψ_R))/Ψ² = (9 + 1 + 1/2)/(1/4) = 42`. -/
theorem random_asymptotic_witness :
    ∀ η > 0, ∀ᶠ n in atTop,
      (jointDesign (EU n) (noise n)).Var (tauRand id (bernY n))
          + 1 * ((jointDesign (EU n) (noise n)).E (tauRand id (bernY n))
            - gate (meanOut (noise n) (bernY n))) ^ 2
        ≤ (randTarget (id : EU n → EU n) 0 (1 / 2) id + 1 * phiN n ^ 2 * (edgeGraph n).bn id ^ 2)
          * (1 + (18 * psiMax 0 (1 / 2) + 1 + id (1 / 2 : ℝ)) / psiMax 0 (1 / 2) ^ 2 * η) ∧
      |(jointDesign (EU n) (noise n)).E (tauRand id (bernY n))
          - gate (meanOut (noise n) (bernY n))| = phiN n * (edgeGraph n).bn id ∧
      (randTarget (id : EU n → EU n) 0 (1 / 2) id + 1 * phiN n ^ 2 * (edgeGraph n).bn id ^ 2)
          * (1 - (18 * psiMax 0 (1 / 2) + 1 + id (1 / 2 : ℝ)) / psiMax 0 (1 / 2) ^ 2 * η)
        ≤ (jointDesign (EU n) (noise n)).Var (tauRand id (bernY n))
          + 1 * ((jointDesign (EU n) (noise n)).E (tauRand id (bernY n))
            - gate (meanOut (noise n) (bernY n))) ^ 2 := by
  obtain ⟨hψ, hsign, hgmax, hgR, hLip⟩ := bern_hyps
  intro η hη
  have h := randMSE_asymptotic (U := fun n => EU n) (C := fun n => EU n)
    (E := fun n => EU n × Bool → Bool) (fun n => edgeGraph n) (fun n => id) phiN (fun _ => 0)
    (lam := 1) hψ hsign phiN_nonneg (fun n => by have := phiN_le n; linarith) (fun _ => le_rfl)
    hgmax hgR hLip (by norm_num) card_EU_pos (by norm_num) ?_ (fun η hη => by
      filter_upwards with n; exact hη.le) η hη
  · filter_upwards [h] with n ⟨hup, hlo⟩
    obtain ⟨hb, hl⟩ := hlo (noise n) (bernY n) (bern_randomClass n) (meanOut_bern n)
    exact ⟨hup (noise n) (bernY n) (bern_randomClass n), hb, hl⟩
  · intro η hη
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / η)
    filter_upwards [eventually_ge_atTop N] with n hn
    rw [locRate_edge]
    unfold phiN
    have h1 : (N : ℝ) ≤ n := by exact_mod_cast hn
    have := n.cast_nonneg (α := ℝ)
    rw [div_lt_iff₀ hη] at hN
    rw [div_le_iff₀ (by positivity)]
    nlinarith

end Viviano.WitnessRandom

end Papers.arxiv_2310_14983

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
public import Papers.arxiv_2310_14983.WitnessAsymptotic

/-!
Non-vacuity witnesses for Viviano et al.'s bias-aware CI results: Theorem 5.2 (`ciLength_bounds`,
`ciLength_tauHat`, `ciLength_tauHat_asymptotic`) and Theorem 5.1
(`coverage_liminf`, with its finite pieces `kolmogorov_tauHat` and `miss_le_max`).

The model for the Horvitz–Thompson results: `n + 1` units with no edges, each its own cluster,
outcome range `[0, 1]`. For Theorem 5.2 the spillover bound is `φ̄ₙ = 1/(n + 1)` (as in
`WitnessAsymptotic`). For Theorem 5.1 the outcomes are `Yᵢ = Dᵢ` (no spillovers, `φ = 0`), so
`τ̂` is unbiased with variance at most `4/(n + 1)`; then `b̄ₙ = 0`, `σ̄ₙ² = 4/(n + 1)`, `γ̄ = 1`,
`K_n = n + 1 → ∞`, `N_max = 1` and `N_max⁸/K_n → 0`, so every hypothesis holds with a
non-degenerate estimator and the paper's scale `σ̄ₙ² ≍ 1/K_n`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Filter Topology

namespace Viviano.WitnessCI

open Witness.ViviAsymptotic

/-! ### The abstract Theorem 5.2 -/

/-- **`ciLength_bounds` is not vacuous**: one design with zero bias, unit standard deviation
and `κ = 0`. -/
theorem ciLength_bounds_witness :
    (∀ m : Unit, 2 * chi (1 / 4) |(fun _ : Unit => (0 : ℝ)) m| ((fun _ : Unit => (1 : ℝ)) m)
        ≤ Real.sqrt (1 + 0) * (2 * chi (1 / 4) 0 1)) ∧
      Real.sqrt (1 - 0) * (2 * chi (1 / 4) 0 1)
        ≤ 2 * chi (1 / 4) |(fun _ : Unit => (0 : ℝ)) ()| ((fun _ : Unit => (1 : ℝ)) ()) :=
  ciLength_bounds (by norm_num) (by norm_num) (fun _ => 0) (fun _ => 1) (fun _ => zero_le_one)
    le_rfl one_pos le_rfl (fun _ => by simp) (fun _ => by simp) () (by simp) (by simp)

/-! ### Theorem 5.2 for the Horvitz–Thompson estimator -/

/-- **`ciLength_tauHat` is not vacuous**: one unit, no edges, `φ = 0`, so `κ = 0`. -/
theorem ciLength_tauHat_witness :
    (∀ μ, InClass (isoGraph 0) 0 1 0 μ →
      2 * chi (1 / 4) |biasHalf (id : Fin 1 → Fin 1) μ|
          (Real.sqrt (varHalf (id : Fin 1 → Fin 1) μ))
        ≤ Real.sqrt (1 + 17 * locRate (isoGraph 0) 0 / psiMax 0 1)
          * (2 * chi (1 / 4) (0 * (isoGraph 0).bn id)
            (Real.sqrt (psiBar 0 1 * sizeShare (id : Fin 1 → Fin 1))))) ∧
    ∃ μ, InClass (isoGraph 0) 0 1 0 μ ∧
      Real.sqrt (1 - 17 * locRate (isoGraph 0) 0 / psiMax 0 1)
          * (2 * chi (1 / 4) (0 * (isoGraph 0).bn id)
            (Real.sqrt (psiBar 0 1 * sizeShare (id : Fin 1 → Fin 1))))
        ≤ 2 * chi (1 / 4) |biasHalf (id : Fin 1 → Fin 1) μ|
          (Real.sqrt (varHalf (id : Fin 1 → Fin 1) μ)) :=
  ciLength_tauHat (isoGraph 0) id (by norm_num) le_rfl (by norm_num) (by simp) (by norm_num)
    (by norm_num)

/-- **`ciLength_tauHat_asymptotic` is not vacuous**: the edgeless sequence with
`φ̄ₙ = 1/(n + 1)` and `ε = 0` (any `η < 1/17` meets `κ < 1`, since `Ψ = 1`). -/
theorem ciLength_tauHat_asymptotic_witness :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (isoGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ →
        2 * chi (1 / 4) |biasHalf (id : Fin (n + 1) → Fin (n + 1)) μ|
            (Real.sqrt (varHalf (id : Fin (n + 1) → Fin (n + 1)) μ))
          ≤ Real.sqrt (1 + 17 / psiMax 0 1 * (0 + η))
            * (2 * chi (1 / 4) (1 / ((n : ℝ) + 1) * (isoGraph n).bn id)
              (Real.sqrt (psiBar 0 1 * sizeShare (id : Fin (n + 1) → Fin (n + 1)))))) ∧
      ∃ μ, InClass (isoGraph n) 0 1 (1 / ((n : ℝ) + 1)) μ ∧
        Real.sqrt (1 - 17 / psiMax 0 1 * (0 + η))
            * (2 * chi (1 / 4) (1 / ((n : ℝ) + 1) * (isoGraph n).bn id)
              (Real.sqrt (psiBar 0 1 * sizeShare (id : Fin (n + 1) → Fin (n + 1)))))
          ≤ 2 * chi (1 / 4) |biasHalf (id : Fin (n + 1) → Fin (n + 1)) μ|
            (Real.sqrt (varHalf (id : Fin (n + 1) → Fin (n + 1)) μ)) :=
  ciLength_tauHat_asymptotic (U := fun n => Fin (n + 1)) (C := fun n => Fin (n + 1)) isoGraph
    (fun _ => id) (fun n => 1 / ((n : ℝ) + 1)) (by norm_num) phi_nonneg phi_le
    (fun n => by rw [Fintype.card_fin]; exact Nat.succ_pos n) isoGraph_loc (by norm_num)
    (by norm_num)

/-! ### Theorem 5.1 -/

/-- The direct-effect-only outcomes `Yᵢ = Dᵢ` on `n + 1` units. -/
def directOutcome (n : ℕ) : Fin (n + 1) → (Fin (n + 1) → Bool) → ℝ :=
  fun i d => if d i then 1 else 0

lemma directOutcome_inClass (n : ℕ) : InClass (isoGraph n) 0 1 0 (directOutcome n) where
  local_dep i d d' h := by simp [directOutcome, h i (Or.inl rfl)]
  bounded i d := by unfold directOutcome; split_ifs <;> norm_num
  control_side i d h := by simp [directOutcome, h]
  treated_side i d h := by simp [directOutcome, h]

lemma clusterSize_id (n : ℕ) (c : Fin (n + 1)) : clusterSize (id : Fin (n + 1) → Fin (n + 1)) c
    = 1 := by
  simp [clusterSize, Finset.filter_eq']

lemma sizeShare_id (n : ℕ) : sizeShare (id : Fin (n + 1) → Fin (n + 1)) = 1 / ((n : ℝ) + 1) := by
  unfold sizeShare
  simp only [clusterSize_id, Nat.cast_one, one_pow, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, mul_one]
  push_cast
  field_simp

/-- The comparison standard deviation `σ̄ₙ = √(4/(n + 1))`. -/
noncomputable def sigmaBar (n : ℕ) : ℝ := Real.sqrt (4 * (1 / ((n : ℝ) + 1)))

lemma sd_le_sigmaBar (n : ℕ) :
    Real.sqrt ((design (C := Fin (n + 1)) (1 / 2) (by norm_num) (by norm_num)).Var
      (tauHat (1 / 2) (id : Fin (n + 1) → Fin (n + 1)) (directOutcome n))) ≤ sigmaBar n := by
  have h := (worstVar_bounds (isoGraph n) (id : Fin (n + 1) → Fin (n + 1)) (ψL := 0) (ψR := 1)
    (by norm_num) le_rfl (by norm_num) (by simp)).1 _ (directOutcome_inClass n)
  have hp : psiBar 0 1 = 4 := by norm_num [psiBar, psiMax]
  rw [hp, sizeShare_id, show locRate (isoGraph n) 0 = 0 by simp [locRate]] at h
  simp only [mul_zero, zero_div, add_zero, mul_one] at h
  exact Real.sqrt_le_sqrt h

lemma bias_directOutcome (n : ℕ) :
    |(design (C := Fin (n + 1)) (1 / 2) (by norm_num) (by norm_num)).E
      (tauHat (1 / 2) (id : Fin (n + 1) → Fin (n + 1)) (directOutcome n))
        - gate (directOutcome n)| ≤ 0 := by
  have h := abs_bias_le (isoGraph n) (id : Fin (n + 1) → Fin (n + 1)) 0 1 0 (1 / 2)
    (by norm_num) (by norm_num) _ (directOutcome_inClass n)
  rwa [zero_mul] at h

/-- **`coverage_liminf` (Theorem 5.1) is not vacuous.** On the edgeless sequence with singleton
clusters and `Yᵢ = Dᵢ`, every hypothesis holds with `γ̄ = 1`, `b̄ₙ = 0`, `σ̄ₙ² = 4/(n + 1)`,
`η = 4` and `α = 1/4`. -/
theorem coverage_liminf_witness :
    ∀ δ > 0, ∀ᶠ n in atTop, 1 - 1 / 4 - δ ≤ (design (C := Fin (n + 1)) (1 / 2) (by norm_num)
      (by norm_num)).Pr (fun z => |tauHat (1 / 2) (id : Fin (n + 1) → Fin (n + 1))
        (directOutcome n) z - gate (directOutcome n)| ≤ chi (1 / 4) 0 (sigmaBar n)) := by
  have hcard : ∀ n, (Fintype.card (Fin (n + 1)) : ℝ) = (n : ℝ) + 1 := fun n => by
    rw [Fintype.card_fin]; push_cast; ring
  refine coverage_liminf (U := fun n => Fin (n + 1)) (C := fun n => Fin (n + 1)) isoGraph
    (fun _ => id) (fun _ => 0) directOutcome directOutcome_inClass (γ := 1) zero_le_one
    (fun n c => ?_) ?_ (fun _ => 0) sigmaBar bias_directOutcome sd_le_sigmaBar
    (η := 4) (by norm_num) (Eventually.of_forall fun n => ?_) (by norm_num) (by norm_num)
  · rw [clusterSize_id, hcard]; field_simp; norm_num
  · simp only [hcard, nMax_isoGraph, Nat.cast_one, one_pow]
    exact tendsto_one_div_add_atTop_nhds_zero_nat
  · simp only [hcard, sigmaBar]
    rw [Real.sq_sqrt (by positivity)]
    apply le_of_eq; ring

/-- **`kolmogorov_tauHat` is not vacuous**: on the one-unit model with `Yᵢ = Dᵢ`, the worst-case
outcome model of `worstVar_bounds` has positive variance, so Rinott's bound applies to it with
`k = 1`. -/
theorem kolmogorov_tauHat_witness :
    ∃ μ, InClass (isoGraph 0) 0 1 0 μ ∧
      0 < Real.sqrt ((design (C := Fin 1) (1 / 2) (by norm_num) (by norm_num)).Var
        (tauHat (1 / 2) (id : Fin 1 → Fin 1) μ)) := by
  obtain ⟨μ, hμ, -, hv⟩ := (worstVar_bounds (isoGraph 0) (id : Fin 1 → Fin 1) (ψL := 0) (ψR := 1)
    (by norm_num) le_rfl (by norm_num) (by simp)).2
  refine ⟨μ, hμ, Real.sqrt_pos.mpr (lt_of_lt_of_le ?_ hv)⟩
  have hp : psiBar 0 1 = 4 := by norm_num [psiBar, psiMax]
  rw [hp, sizeShare_id, show locRate (isoGraph 0) 0 = 0 by simp [locRate]]
  norm_num

end Viviano.WitnessCI

end Papers.arxiv_2310_14983

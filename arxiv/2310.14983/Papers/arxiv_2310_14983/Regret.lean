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

public import Papers.arxiv_2310_14983.RuleOfThumb
public import Papers.arxiv_2310_14983.SDPIdentities
public import Mathlib.Order.Filter.AtTopBot.Field
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Algebra.Order.LiminfLimsup

/-!
Viviano et al., Theorem 5.3 (regret endpoints, §5.2, proof in Appendix "Proof of Theorem
5.3"), with the corrected calibration `ξ = (λφ̄²/ψ̄)⁻¹`.

The design objective is `R_n(C; ξ) = ξ ∑_k n_k²/n² + b_n(C)²` (eq. 9, `sdpR`), affine in `ξ`.
For a finite feasible class of clusterings, the regret of `C` at `ξ` is the ratio
`R_n(C; ξ) / R*(ξ)` with `R*(ξ)` the infimum over the class. The theorem says the worst regret
over `ξ ∈ [ξ_lo, ξ_hi]` is attained at an endpoint, because an affine function over a concave
one is quasi-convex.

* The abstract statement (`affObj`, `oracleObj`, `regretRatio`): any finite family of affine
  functions positive at both endpoints. `regretRatio_le_max` is the quasi-convexity bound,
  `worstRegret_eq` the endpoint formula and `regret_argmin_iff` the argmin claim. No sign
  condition on the slopes or intercepts is needed, only positivity at the endpoints.
* `ξ̄ = ∞` (allowed by the paper; with the corrected `ξ` it is `φ̄ = 0`): over `[ξ_lo, ∞)` the
  worst regret is `max(ratio at ξ_lo, a_C / min_j a_j)`, the second term being the limit of
  the ratio as `ξ → ∞` (`regretRatio_tendsto_atTop`, `worstRegret_Ici_eq`).
* The calibration. `worstMSE_eq_mul_sdpR`: `B*(C) = λφ̄² R_n(C; ψ̄/(λφ̄²))` when `λφ̄² > 0`, so
  `ξ = ψ̄/(λφ̄²)`, not the `λφ̄²/ψ̄` printed at line 1082; the step at line 731 divides by
  `λφ̄² > 0` (it does not multiply by `ψ̄`). At `φ̄ = 0`, `B* = ψ̄ ∑ n_k²/n²`,
  which is the `ξ → ∞` slope term. Under the literal reading the interval
  `[x_lo, x_hi]` of `x = λφ̄²/ψ̄` is `[1/x_hi, 1/x_lo]` in `ξ`, so its endpoints swap
  (`regretRatio_le_max_literal`); the endpoint theorem itself survives.
* `sdpR_regret_argmin_iff`: the instance with `R_n(C; ξ)` over a finite family of clusterings.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset Filter Topology

namespace Viviano

section Abstract

variable {ι : Type*} [Fintype ι] [Nonempty ι]

/-- The affine objective `ξ ↦ ξ·a_C + c_C` of member `i` of a finite class with
slopes `a` and intercepts `c`, at the weight `ξ`. -/
def affObj (a c : ι → ℝ) (i : ι) (ξ : ℝ) : ℝ := ξ * a i + c i

/-- The oracle objective `R*(ξ) = min_j (ξ a_j + c_j)` over the class, for slopes
`a`, intercepts `c` and the weight `ξ`. -/
noncomputable def oracleObj (a c : ι → ℝ) (ξ : ℝ) : ℝ :=
  univ.inf' univ_nonempty (fun j => affObj a c j ξ)

/-- The regret ratio `A_ξ(C) = R(C; ξ)/R*(ξ)` of member `i` at the weight
`ξ`, for slopes `a` and intercepts `c`. -/
noncomputable def regretRatio (a c : ι → ℝ) (i : ι) (ξ : ℝ) : ℝ :=
  affObj a c i ξ / oracleObj a c ξ

/-- The worst regret `sup_{ξ ∈ [ξ_lo, ξ_hi]} A_ξ(C)` of member `i` over the
interval, for slopes `a` and intercepts `c`. -/
noncomputable def worstRegret (a c : ι → ℝ) (i : ι) (lo hi : ℝ) : ℝ :=
  sSup (regretRatio a c i '' Set.Icc lo hi)

section Proofs

variable (a c : ι → ℝ)

omit [Fintype ι] [Nonempty ι] in
lemma affObj_interp (i : ι) (lo hi ξ : ℝ) :
    (hi - lo) * affObj a c i ξ = (hi - ξ) * affObj a c i lo + (ξ - lo) * affObj a c i hi := by
  unfold affObj; ring

lemma oracleObj_le (i : ι) (ξ : ℝ) : oracleObj a c ξ ≤ affObj a c i ξ :=
  Finset.inf'_le _ (Finset.mem_univ i)

lemma exists_oracleObj_eq (ξ : ℝ) : ∃ j, oracleObj a c ξ = affObj a c j ξ := by
  obtain ⟨j, -, hj⟩ := Finset.exists_mem_eq_inf' univ_nonempty (fun j => affObj a c j ξ)
  exact ⟨j, hj⟩

lemma oracleObj_pos {ξ : ℝ} (h : ∀ j, 0 < affObj a c j ξ) : 0 < oracleObj a c ξ := by
  obtain ⟨j, hj⟩ := exists_oracleObj_eq a c ξ
  rw [hj]; exact h j

/-- The oracle is concave: it lies above the chord between the endpoints. -/
lemma oracleObj_interp {lo hi ξ : ℝ} (h1 : lo ≤ ξ) (h2 : ξ ≤ hi) :
    (hi - ξ) * oracleObj a c lo + (ξ - lo) * oracleObj a c hi
      ≤ (hi - lo) * oracleObj a c ξ := by
  obtain ⟨j, hj⟩ := exists_oracleObj_eq a c ξ
  rw [hj, affObj_interp]
  have := oracleObj_le a c j lo
  have := oracleObj_le a c j hi
  have := sub_nonneg.mpr h1
  have := sub_nonneg.mpr h2
  nlinarith

/-- **Quasi-convexity.** If every member's objective is positive at both
endpoints, then at every `ξ` in `[ξ_lo, ξ_hi]` the regret ratio of
member `i` is at most its larger endpoint value. -/
theorem regretRatio_le_max {lo hi ξ : ℝ} (hpos : ∀ j, 0 < affObj a c j lo ∧ 0 < affObj a c j hi)
    (hξ : ξ ∈ Set.Icc lo hi) (i : ι) :
    regretRatio a c i ξ ≤ max (regretRatio a c i lo) (regretRatio a c i hi) := by
  obtain ⟨h1, h2⟩ := hξ
  rcases eq_or_lt_of_le (h1.trans h2) with heq | hlt
  · have : ξ = lo := le_antisymm (heq ▸ h2) h1
    rw [this]; exact le_max_left _ _
  set M := max (regretRatio a c i lo) (regretRatio a c i hi)
  have hRlo := oracleObj_pos a c fun j => (hpos j).1
  have hRhi := oracleObj_pos a c fun j => (hpos j).2
  have hlo : affObj a c i lo ≤ M * oracleObj a c lo := by
    rw [← div_le_iff₀ hRlo]; exact le_max_left _ _
  have hhi : affObj a c i hi ≤ M * oracleObj a c hi := by
    rw [← div_le_iff₀ hRhi]; exact le_max_right _ _
  have hM : 0 ≤ M := (div_nonneg (hpos i).1.le hRlo.le).trans (le_max_left _ _)
  have hconc := oracleObj_interp a c h1 h2
  have hd : 0 < hi - lo := sub_pos.mpr hlt
  have hposξ : 0 < oracleObj a c ξ := by
    have : 0 < (hi - ξ) * oracleObj a c lo + (ξ - lo) * oracleObj a c hi := by
      rcases eq_or_lt_of_le h2 with h | h
      · rw [h, sub_self, zero_mul, zero_add]; exact mul_pos (by linarith) hRhi
      · exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr h) hRlo)
          (mul_nonneg (sub_nonneg.mpr h1) hRhi.le)
    exact pos_of_mul_pos_right (this.trans_le hconc) hd.le
  unfold regretRatio
  rw [div_le_iff₀ hposξ]
  have key : (hi - lo) * affObj a c i ξ ≤ (hi - lo) * (M * oracleObj a c ξ) := by
    rw [affObj_interp]
    calc (hi - ξ) * affObj a c i lo + (ξ - lo) * affObj a c i hi
        ≤ (hi - ξ) * (M * oracleObj a c lo) + (ξ - lo) * (M * oracleObj a c hi) :=
          add_le_add (mul_le_mul_of_nonneg_left hlo (sub_nonneg.mpr h2))
            (mul_le_mul_of_nonneg_left hhi (sub_nonneg.mpr h1))
      _ = M * ((hi - ξ) * oracleObj a c lo + (ξ - lo) * oracleObj a c hi) := by ring
      _ ≤ M * ((hi - lo) * oracleObj a c ξ) := mul_le_mul_of_nonneg_left hconc hM
      _ = (hi - lo) * (M * oracleObj a c ξ) := by ring
  exact le_of_mul_le_mul_left key hd

/-- **Theorem 5.3, endpoint formula.** For `ξ_lo ≤ ξ_hi` with every member's
objective positive at both endpoints, the worst regret of member `i` over
`[ξ_lo, ξ_hi]` is the larger of its two endpoint regrets. -/
theorem worstRegret_eq {lo hi : ℝ} (hle : lo ≤ hi)
    (hpos : ∀ j, 0 < affObj a c j lo ∧ 0 < affObj a c j hi) (i : ι) :
    worstRegret a c i lo hi = max (regretRatio a c i lo) (regretRatio a c i hi) := by
  refine IsGreatest.csSup_eq ⟨?_, ?_⟩
  · rcases le_total (regretRatio a c i lo) (regretRatio a c i hi) with h | h
    · rw [max_eq_right h]; exact ⟨hi, ⟨hle, le_rfl⟩, rfl⟩
    · rw [max_eq_left h]; exact ⟨lo, ⟨le_rfl, hle⟩, rfl⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    exact regretRatio_le_max a c hpos hξ i

/-- **Theorem 5.3 (argmin claim).** Under the hypotheses of `worstRegret_eq`, a member
minimizes the worst regret over `[ξ_lo, ξ_hi]` iff it minimizes the larger of its two endpoint
regrets. -/
theorem regret_argmin_iff {lo hi : ℝ} (hle : lo ≤ hi)
    (hpos : ∀ j, 0 < affObj a c j lo ∧ 0 < affObj a c j hi) (iStar : ι) :
    (∀ j, worstRegret a c iStar lo hi ≤ worstRegret a c j lo hi)
      ↔ ∀ j, max (regretRatio a c iStar lo) (regretRatio a c iStar hi)
          ≤ max (regretRatio a c j lo) (regretRatio a c j hi) := by
  simp only [worstRegret_eq a c hle hpos]

/-- **The literal `ξ` swaps the endpoints.** If the interval is given in the literal parameter
`x = λφ̄²/ψ̄` (line 1082), as `[x_lo, x_hi]` with `x_lo > 0`, the corrected
`ξ = 1/x` ranges over `[1/x_hi, 1/x_lo]`. With every objective positive there,
the regret at `ξ = 1/x` is at most the larger endpoint regret, the literal lower endpoint
`x_lo` giving the corrected upper endpoint `1/x_lo`. -/
theorem regretRatio_le_max_literal {xlo xhi x : ℝ} (hlo : 0 < xlo) (hx : x ∈ Set.Icc xlo xhi)
    (hpos : ∀ j, 0 < affObj a c j (1 / xhi) ∧ 0 < affObj a c j (1 / xlo)) (i : ι) :
    regretRatio a c i (1 / x)
      ≤ max (regretRatio a c i (1 / xhi)) (regretRatio a c i (1 / xlo)) := by
  have hx0 : 0 < x := hlo.trans_le hx.1
  refine regretRatio_le_max a c hpos ⟨?_, ?_⟩ i
  · exact one_div_le_one_div_of_le hx0 hx.2
  · exact one_div_le_one_div_of_le hlo hx.1

/-! ### The infinite endpoint `ξ̄ = ∞` -/

/-- The smallest slope `min_j a_j`. -/
noncomputable def minSlope : ℝ := univ.inf' univ_nonempty a

lemma exists_minSlope_eq : ∃ j, minSlope a = a j := by
  obtain ⟨j, -, hj⟩ := Finset.exists_mem_eq_inf' univ_nonempty a
  exact ⟨j, hj⟩

lemma minSlope_le (j : ι) : minSlope a ≤ a j := Finset.inf'_le _ (Finset.mem_univ j)

/-- **The ratio's limit at `ξ = ∞`.** With positive slopes and nonnegative
intercepts, the regret ratio of member `i` tends to `a_i / min_j a_j` as
`ξ → ∞`. -/
theorem regretRatio_tendsto_atTop (ha : ∀ j, 0 < a j) (hc : ∀ j, 0 ≤ c j) (i : ι) :
    Tendsto (regretRatio a c i) atTop (𝓝 (a i / minSlope a)) := by
  obtain ⟨j0, hj0⟩ := exists_minSlope_eq a
  have hmin : 0 < minSlope a := hj0 ▸ ha j0
  -- `R*(ξ)/ξ → min_j a_j` by squeezing
  have hden : Tendsto (fun ξ => oracleObj a c ξ / ξ) atTop (𝓝 (minSlope a)) := by
    have h0 : Tendsto (fun ξ : ℝ => c j0 / ξ) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_id
    have hup : Tendsto (fun ξ : ℝ => minSlope a + c j0 / ξ) atTop (𝓝 (minSlope a)) := by
      simpa using (tendsto_const_nhds (x := minSlope a)).add h0
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
    · filter_upwards [eventually_gt_atTop 0] with ξ hξ
      rw [le_div_iff₀ hξ]
      obtain ⟨j, hj⟩ := exists_oracleObj_eq a c ξ
      rw [hj, affObj]
      nlinarith [minSlope_le a j, hc j]
    · filter_upwards [eventually_gt_atTop 0] with ξ hξ
      rw [div_le_iff₀ hξ]
      have := oracleObj_le a c j0 ξ
      rw [affObj, ← hj0] at this
      rw [add_mul, div_mul_cancel₀ _ hξ.ne']
      linarith
  have h0' : Tendsto (fun ξ : ℝ => c i / ξ) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  have hnum : Tendsto (fun ξ : ℝ => a i + c i / ξ) atTop (𝓝 (a i)) := by
    simpa using (tendsto_const_nhds (x := a i)).add h0'
  refine (hnum.div hden hmin.ne').congr' ?_
  filter_upwards [eventually_gt_atTop 0] with ξ hξ
  simp only [Pi.div_apply]
  unfold regretRatio affObj
  rw [show a i + c i / ξ = (ξ * a i + c i) / ξ by field_simp,
    div_div_div_cancel_right₀ hξ.ne']

/-- **Worst regret with `ξ̄ = ∞`.** For `ξ_lo > 0`, positive slopes and
nonnegative intercepts, the regret ratio of member `i` at every `ξ ≥ ξ_lo` is at most
`max(A_{ξ_lo}(C), a_C / min_j a_j)`. -/
theorem regretRatio_le_max_Ici {lo ξ : ℝ} (hlo : 0 < lo) (ha : ∀ j, 0 < a j)
    (hc : ∀ j, 0 ≤ c j) (hξ : lo ≤ ξ) (i : ι) :
    regretRatio a c i ξ ≤ max (regretRatio a c i lo) (a i / minSlope a) := by
  obtain ⟨j0, hj0⟩ := exists_minSlope_eq a
  have hmin : 0 < minSlope a := hj0 ▸ ha j0
  have hposx : ∀ x, 0 < x → ∀ j, 0 < affObj a c j x := fun x hx j => by
    unfold affObj; nlinarith [ha j, hc j]
  set M := max (regretRatio a c i lo) (a i / minSlope a)
  have hRlo := oracleObj_pos a c (hposx lo hlo)
  have hRξ := oracleObj_pos a c (hposx ξ (hlo.trans_le hξ))
  have hlo' : affObj a c i lo ≤ M * oracleObj a c lo := by
    rw [← div_le_iff₀ hRlo]; exact le_max_left _ _
  have hai : a i ≤ M * minSlope a := by
    rw [← div_le_iff₀ hmin]; exact le_max_right _ _
  have hM : 0 ≤ M := (div_nonneg (ha i).le hmin.le).trans (le_max_right _ _)
  unfold regretRatio
  rw [div_le_iff₀ hRξ]
  obtain ⟨j, hj⟩ := exists_oracleObj_eq a c ξ
  rw [hj]
  have h1 : affObj a c i lo ≤ M * affObj a c j lo :=
    hlo'.trans (mul_le_mul_of_nonneg_left (oracleObj_le a c j lo) hM)
  have h2 : a i ≤ M * a j := hai.trans (mul_le_mul_of_nonneg_left (minSlope_le a j) hM)
  have hd : 0 ≤ ξ - lo := sub_nonneg.mpr hξ
  have : affObj a c i ξ = affObj a c i lo + (ξ - lo) * a i := by unfold affObj; ring
  have h' : affObj a c j ξ = affObj a c j lo + (ξ - lo) * a j := by unfold affObj; ring
  rw [this, h']
  nlinarith [mul_le_mul_of_nonneg_left h2 hd]

/-- **Theorem 5.3 with `ξ̄ = ∞`.** For `ξ_lo > 0`, positive slopes and
nonnegative intercepts, [the worst regret of member `i` over `ξ_lo, ∞)` is
`max(A_{ξ_lo}(C), a_C / min_j a_j)`; the second term is the limit of the ratio at
`ξ = ∞` (`φ̄ = 0`), not a value attained at a finite `ξ`. -/
theorem worstRegret_Ici_eq {lo : ℝ} (hlo : 0 < lo) (ha : ∀ j, 0 < a j) (hc : ∀ j, 0 ≤ c j)
    (i : ι) :
    sSup (regretRatio a c i '' Set.Ici lo) = max (regretRatio a c i lo) (a i / minSlope a) := by
  refine IsLUB.sSup_eq ⟨?_, fun u hu => ?_⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    exact regretRatio_le_max_Ici a c hlo ha hc hξ i
  · refine max_le (hu ⟨lo, le_rfl, rfl⟩) ?_
    refine le_of_tendsto (regretRatio_tendsto_atTop a c ha hc i) ?_
    filter_upwards [eventually_ge_atTop lo] with ξ hξ
    exact hu ⟨ξ, hξ, rfl⟩

end Proofs

end Abstract

/-! ### The calibration `ξ = (λφ̄²/ψ̄)⁻¹` and the paper's objective -/

section Design

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- `R_n(C; ξ)` is affine in `ξ`: slope `∑ n_k²/n²`, intercept `b_n²`. -/
lemma sdpR_eq_affine (G : Graph U) (clus : U → C) (ξ : ℝ) :
    sdpR G clus ξ
      = ξ * ((∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2)
        + G.bn clus ^ 2 := by
  unfold sdpR; ring

/-- **The corrected calibration** (lines 731 and 1082). For `λφ̄² > 0`, the
surrogate MSE `B* = ψ̄ ∑ n_k²/n² + λφ̄² b_n²` equals `λφ̄²·R_n(C; ξ)` with
`ξ = ψ̄/(λφ̄²) = (λφ̄²/ψ̄)⁻¹`: the minimizers agree after dividing by `λφ̄²`. -/
theorem worstMSE_eq_mul_sdpR (G : Graph U) (clus : U → C) (ψ L : ℝ) (hL : 0 < L) :
    worstMSE G clus ψ L = L * sdpR G clus (ψ / L) := by
  unfold worstMSE sdpR
  field_simp

omit [DecidableEq U] in
lemma sum_sq_clusterSize_pos (clus : U → C) (hU : 0 < Fintype.card U) :
    0 < ∑ c, (clusterSize clus c : ℝ) ^ 2 := by
  obtain ⟨i⟩ : Nonempty U := Fintype.card_pos_iff.mp hU
  classical
  have hpos : 0 < (clusterSize clus (clus i) : ℝ) := by
    unfold clusterSize
    exact_mod_cast Finset.card_pos.mpr ⟨i, by simp⟩
  exact lt_of_lt_of_le (by positivity)
    (Finset.single_le_sum (f := fun c => (clusterSize clus c : ℝ) ^ 2)
      (fun c _ => sq_nonneg _) (Finset.mem_univ (clus i)))

/-- The variance slope `∑_k n_k²/n²` of a clustering: the coefficient of `ξ`
in `R_n(C; ξ)`. -/
noncomputable def sizeSlope (clus : U → C) : ℝ :=
  (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2

/-- **Theorem 5.3 for the design objective.** For a graph, a finite nonempty family
of clusterings of a nonempty population and `0 < ξ_lo ≤ ξ_hi`,
with `R_n(C; ξ) = ξ ∑ n_k²/n² + b_n(C)²` (slope `sizeSlope`, intercept `b_n²`) and the oracle
`R*(ξ)` the minimum over the family, `R_n` is this affine objective, and a clustering
minimizes the worst regret `sup_{ξ ∈ [ξ_lo, ξ_hi]} R_n(C; ξ)/R*(ξ)` iff it minimizes
`max{R_n(C; ξ_lo)/R*(ξ_lo), R_n(C; ξ_hi)/R*(ξ_hi)}`.

This covers a finite upper endpoint `ξ̄` only. For `ξ̄ = ∞` (the case `φ̄ = 0`),
`worstRegret_Ici_eq` gives the worst regret over `[ξ_lo, ∞)`, but there is no argmin-iff
statement for it. -/
theorem sdpR_regret_argmin_iff {ι : Type*} [Fintype ι] [Nonempty ι] (G : Graph U) (cl : ι → U → C)
    (hU : 0 < Fintype.card U) {lo hi : ℝ} (hlo : 0 < lo) (hle : lo ≤ hi) (iStar : ι) :
    (∀ j ξ, affObj (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) j ξ
        = sdpR G (cl j) ξ) ∧
    ((∀ j, worstRegret (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) iStar lo hi
          ≤ worstRegret (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) j lo hi)
      ↔ ∀ j, max (regretRatio (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) iStar lo)
              (regretRatio (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) iStar hi)
          ≤ max (regretRatio (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) j lo)
              (regretRatio (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) j hi)) := by
  have hn : (0 : ℝ) < (Fintype.card U : ℝ) ^ 2 := by
    have : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
    positivity
  have ha : ∀ j, 0 < sizeSlope (cl j) := fun j => div_pos (sum_sq_clusterSize_pos (cl j) hU) hn
  have hpos : ∀ x, 0 < x → ∀ j,
      0 < affObj (fun j => sizeSlope (cl j)) (fun j => G.bn (cl j) ^ 2) j x := fun x hx j => by
    unfold affObj; have := ha j; have : 0 ≤ G.bn (cl j) ^ 2 := sq_nonneg _; positivity
  refine ⟨fun j ξ => (sdpR_eq_affine G (cl j) ξ).symm, ?_⟩
  exact regret_argmin_iff _ _ hle (fun j => ⟨hpos lo hlo j, hpos hi (hlo.trans_le hle) j⟩) iStar

end Design

end Viviano

end Papers.arxiv_2310_14983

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

public import Papers.arxiv_2310_14983.SDPCertificate
public import Papers.arxiv_2310_14983.Witness

/-!
Non-vacuity witnesses for `Regret.lean` (Theorem 5.3) and `SDPCertificate.lean` (the
approximation certificate), plus a counterexample to the literal calibration of line 1082.

* Abstract regret: the class `{ξ + 1, 2ξ}` on `[1, 2]` (`a = (1, 2)`, `c = (1, 0)`) satisfies the
  hypotheses of `worstRegret_eq`, `regret_argmin_iff`, `regretRatio_le_max_literal`,
  `regretRatio_tendsto_atTop` and `worstRegret_Ici_eq`.
* `sdpR_regret_argmin_iff` on the single edge `pairGraph` with the two clusterings "one cluster"
  and "each unit alone".
* The certificate on `pairGraph` at `ξ = 1`: every SDP-feasible point has objective at least
  `15/16` (`sdp_lower_pair`; the objective is `(2 + u)/4 + t ≥ (2 + u)/4 + (1 − u/2)²` with
  `u = X₀₁ + X₁₀`, and `(2 + u)/4 + (1 − u/2)² − 15/16 = (u/2 − 3/4)²`), so `v = 15/16` is a valid
  lower bound and `sdp_certificate`, `sdp_certificate_worstMSE` apply.
* `literal_xi_misranks`: with `ψ̄ = 1`, `λφ̄² = 4`, the surrogate `B*` prefers one cluster
  (`1 < 9/2`), but the objective with the literal weight `ξ = λφ̄²/ψ̄ = 4` prefers each unit alone
  (`3 < 4`). So the printed `ξ` is not a change of variables of `B*`; the corrected
  `ξ = ψ̄/(λφ̄²)` is (`worstMSE_eq_mul_sdpR`).
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators Matrix
open Finset Filter Topology Matrix

namespace Witness.Viviano

open _root_.Papers.arxiv_2310_14983.Viviano

/-- Slopes of the witness class. -/
def wa : Fin 2 → ℝ := ![1, 2]

/-- Intercepts of the witness class. -/
def wc : Fin 2 → ℝ := ![1, 0]

lemma wpos (x : ℝ) (hx : 0 < x) : ∀ j, 0 < affObj wa wc j x := by
  intro j; fin_cases j <;> simp [affObj, wa, wc] <;> linarith

/-- **`worstRegret_eq` is not vacuous** (`[ξ_lo, ξ_hi] = [1, 2]`). -/
theorem worstRegret_eq_witness (i : Fin 2) :
    worstRegret wa wc i 1 2 = max (regretRatio wa wc i 1) (regretRatio wa wc i 2) :=
  worstRegret_eq wa wc (by norm_num)
    (fun j => ⟨wpos 1 one_pos j, wpos 2 two_pos j⟩) i

/-- **`regret_argmin_iff` is not vacuous.** -/
theorem regret_argmin_iff_witness :
    (∀ j, worstRegret wa wc 0 1 2 ≤ worstRegret wa wc j 1 2)
      ↔ ∀ j, max (regretRatio wa wc 0 1) (regretRatio wa wc 0 2)
          ≤ max (regretRatio wa wc j 1) (regretRatio wa wc j 2) :=
  regret_argmin_iff wa wc (by norm_num) (fun j => ⟨wpos 1 one_pos j, wpos 2 two_pos j⟩) 0

/-- **`regretRatio_le_max_literal` is not vacuous** (literal `x ∈ [1/2, 1]`, corrected
`ξ ∈ [1, 2]`). -/
theorem regretRatio_le_max_literal_witness (i : Fin 2) :
    regretRatio wa wc i (1 / (3 / 4))
      ≤ max (regretRatio wa wc i (1 / 1)) (regretRatio wa wc i (1 / (1 / 2))) :=
  regretRatio_le_max_literal wa wc (by norm_num) (by norm_num)
    (fun j => ⟨wpos _ (by norm_num) j, wpos _ (by norm_num) j⟩) i

/-- **`regretRatio_tendsto_atTop` is not vacuous.** -/
theorem regretRatio_tendsto_atTop_witness (i : Fin 2) :
    Tendsto (regretRatio wa wc i) atTop (𝓝 (wa i / minSlope wa)) :=
  regretRatio_tendsto_atTop wa wc (fun j => by fin_cases j <;> simp [wa])
    (fun j => by fin_cases j <;> simp [wc]) i

/-- **`worstRegret_Ici_eq` is not vacuous** (`ξ̄ = ∞`). -/
theorem worstRegret_Ici_eq_witness (i : Fin 2) :
    sSup (regretRatio wa wc i '' Set.Ici 1) = max (regretRatio wa wc i 1) (wa i / minSlope wa) :=
  worstRegret_Ici_eq wa wc one_pos (fun j => by fin_cases j <;> simp [wa])
    (fun j => by fin_cases j <;> simp [wc]) i

/-- The two clusterings of the single edge: one cluster, and each unit alone. -/
def pairFamily : Fin 2 → Fin 2 → Fin 2 := ![fun _ => 0, id]

/-- **`sdpR_regret_argmin_iff` is not vacuous** (single edge, `[ξ_lo, ξ_hi] = [1, 2]`). -/
theorem sdpR_regret_argmin_iff_witness :
    (∀ j, worstRegret (fun j => sizeSlope (pairFamily j)) (fun j => pairGraph.bn (pairFamily j) ^ 2)
          0 1 2
        ≤ worstRegret (fun j => sizeSlope (pairFamily j))
          (fun j => pairGraph.bn (pairFamily j) ^ 2) j 1 2)
      ↔ ∀ j, max (regretRatio (fun j => sizeSlope (pairFamily j))
              (fun j => pairGraph.bn (pairFamily j) ^ 2) 0 1)
            (regretRatio (fun j => sizeSlope (pairFamily j))
              (fun j => pairGraph.bn (pairFamily j) ^ 2) 0 2)
          ≤ max (regretRatio (fun j => sizeSlope (pairFamily j))
              (fun j => pairGraph.bn (pairFamily j) ^ 2) j 1)
            (regretRatio (fun j => sizeSlope (pairFamily j))
              (fun j => pairGraph.bn (pairFamily j) ^ 2) j 2) :=
  (sdpR_regret_argmin_iff pairGraph pairFamily (by decide) one_pos (by norm_num) 0).2

/-- **Every SDP-feasible point on the single edge has objective at least `15/16` at `ξ = 1`.** -/
theorem sdp_lower_pair (X : Matrix (Fin 2) (Fin 2) ℝ) (z t : ℝ)
    (h : sdpFeasible pairGraph X z t) : (15 / 16 : ℝ) ≤ sdpObj 1 X t := by
  obtain ⟨-, hdiag, hz, hpsd⟩ := h
  rw [posSemidef_two_iff] at hpsd
  rw [trace_transpose_mul_eq] at hz
  have h00 := hdiag 0
  have h11 := hdiag 1
  have hN : ∀ i j : Fin 2, (j ∈ pairGraph.N i) ↔ i ≠ j := by decide
  simp only [Fintype.card_fin, Nat.cast_ofNat, one_div, normAdj, hN, ne_eq, pairGraph_degC,
    one_ne_zero, not_false_eq_true, div_self, ite_not, Matrix.of_apply, onesMat, Matrix.sub_apply,
    ite_mul, zero_mul, one_mul, Fin.sum_univ_two, Fin.isValue, ↓reduceIte, zero_ne_one, zero_add,
    add_zero] at hz
  simp only [sdpObj, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Fin.sum_univ_two,
    onesMat, Matrix.of_apply, one_mul, h00, h11, Fintype.card_fin]
  subst hz
  norm_num at hpsd ⊢
  nlinarith [sq_nonneg (X 0 1 + X 1 0 - 3 / 2)]

/-- **`sdp_certificate` is not vacuous**: on the single edge at `ξ = 1`, with `v = 15/16` and no
optional constraints, the Bernoulli design's objective is within `Γ` of the one-cluster design's. -/
theorem sdp_certificate_witness :
    sdpR pairGraph (id : Fin 2 → Fin 2) 1 / sdpR pairGraph oneClus 1
      ≤ sdpR pairGraph (id : Fin 2 → Fin 2) 1 / (15 / 16) :=
  sdp_certificate pairGraph oneClus 1 (15 / 16) zero_le_one (fun _ => True)
    (fun X z t h _ => sdp_lower_pair X z t h) (by norm_num) id trivial

/-- **`sdp_certificate_worstMSE` is not vacuous** (`ψ̄ = λφ̄² = 1`). -/
theorem sdp_certificate_worstMSE_witness :
    worstMSE pairGraph (id : Fin 2 → Fin 2) 1 1 / worstMSE pairGraph oneClus 1 1
      ≤ sdpR pairGraph (id : Fin 2 → Fin 2) (1 / 1) / (15 / 16) :=
  sdp_certificate_worstMSE pairGraph oneClus 1 1 (15 / 16) zero_le_one one_pos (fun _ => True)
    (fun X z t h _ => by rw [div_one]; exact sdp_lower_pair X z t h) (by norm_num) id trivial

/-- **What the typo at line 1082 would do if read literally.** Line 1082 inverts `ξ` (lines 735
and 1086 have it right). On the single edge with `ψ̄ = 1` and `λφ̄² = 4`, the surrogate `B*`
prefers one cluster to each unit alone, but the design objective `R_n` at the inverted weight
`ξ = λφ̄²/ψ̄ = 4` prefers each unit alone. -/
theorem literal_xi_misranks :
    worstMSE pairGraph oneClus 1 4 < worstMSE pairGraph (id : Fin 2 → Fin 2) 1 4
      ∧ sdpR pairGraph (id : Fin 2 → Fin 2) (4 / 1) < sdpR pairGraph oneClus (4 / 1) := by
  have hU : 0 < Fintype.card (Fin 2) := by decide
  have hid_sum := sum_sq_clusterSize_id (U := Fin 2)
  have hid_bn := bn_id pairGraph hN_pair hU
  refine ⟨?_, ?_⟩
  · rw [worstMSE_id pairGraph 1 4 hN_pair hU]
    unfold worstMSE
    rw [sum_sq_oneClus, bn_oneClus]
    norm_num
  · unfold sdpR
    rw [sum_sq_oneClus, bn_oneClus, hid_sum, hid_bn]
    norm_num

end Witness.Viviano

end Papers.arxiv_2310_14983

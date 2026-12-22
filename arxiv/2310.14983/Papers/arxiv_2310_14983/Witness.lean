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

public import Papers.arxiv_2310_14983.CrossCluster
public import Papers.arxiv_2310_14983.RuleOfThumb
public import Papers.arxiv_2310_14983.WorstCaseVariance

/-!
Non-vacuity witnesses: the hypotheses of Viviano et al.'s Lemma 3.1 (`abs_bias_le`), of the
rule-of-thumb theorems (`rule_of_thumb_iff`, `rule_of_thumb_paper`, `rule_of_thumb_band`) and of
Lemmas B.1, B.2 and 3.2 have a model.

The model is the single edge `pairGraph` on two units, so every unit has a neighbor (`hN`).
* `abs_bias_le_witness`: the outcomes `pairOutcome` are in the paper's class with
  `ψ_L = −1`, `ψ_R = 1`, `φ̄ = 2` (`pairOutcome_inClass`).
* The rule-of-thumb witnesses put both units in one cluster (`oneClus`, `K = 1`), so
  `∑ n_k²/n² = 1`, `b_n = 0` and `γ = 1`. At `ψ̄ = λφ̄² = 1` the paper's condition holds
  (`rule_of_thumb_paper_witness`). At `ψ̄ = 2`, `λφ̄² = 1` the value `(λφ̄²/ψ̄)(1 − b_n²) = 1/2`
  lies on the band `[1 − 1/2, 1)`, so `rule_of_thumb_band`'s hypotheses hold
  (`rule_of_thumb_band_witness`).
* Lemma B.1 (`cov_summand_eq_zero_witness`): two units with no edge, each its own cluster, have
  disjoint cluster sets.
* Lemma B.2 and Lemma 3.2 / Theorem 3.3 in finite-sample form (`abs_cov_summand_sub_le_witness`,
  `worstVar_bounds_witness`, `worstMSE_bounds_witness`): the outcomes `pairOutcome` on the single
  edge are in the class with `ψ_L = −1`, `ψ_R = 1`, `φ̄ = 2 = ψ_R − ψ_L`. The asymptotic forms are
  instantiated in `WitnessAsymptotic.lean`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

namespace Witness.Viviano

/-- **`abs_bias_le` is not vacuous**: M14's outcomes on the single edge are in the paper's
class, for any clustering. -/
theorem abs_bias_le_witness {C : Type*} [Fintype C] [DecidableEq C] (clus : Fin 2 → C) :
    |(design (C := C) (1 / 2) (by norm_num) (by norm_num)).E (tauHat (1 / 2) clus pairOutcome)
        - gate pairOutcome| ≤ 2 * pairGraph.bn clus :=
  abs_bias_le pairGraph clus (-1) 1 2 (1 / 2) (by norm_num) (by norm_num) pairOutcome
    pairOutcome_inClass

/-- Every unit of the single edge has a neighbor. -/
lemma hN_pair : ∀ i, (pairGraph.N i).Nonempty := by decide

/-- The clustering with both units in one cluster. -/
def oneClus : Fin 2 → Fin 1 := fun _ => 0

lemma sum_sq_oneClus : ∑ c, (clusterSize oneClus c : ℝ) ^ 2 = 4 := by
  have h : clusterSize oneClus 0 = 2 := by decide
  simp [h]; norm_num

lemma bn_oneClus : pairGraph.bn oneClus = 0 := pairGraph.bn_const 0

lemma gammaUnder_oneClus : gammaUnder oneClus = 1 := by
  have h : clusterSize oneClus 0 = 2 := by decide
  simp [gammaUnder, h]

/-- **`rule_of_thumb_iff` is not vacuous** (single edge, one cluster, `ψ̄ = 2`, `λφ̄² = 1`). -/
theorem rule_of_thumb_iff_witness :
    worstMSE pairGraph oneClus 2 1 ≤ worstMSE pairGraph (id : Fin 2 → Fin 2) 2 1
      ↔ (∑ c, (clusterSize oneClus c : ℝ) ^ 2) / (Fintype.card (Fin 2) : ℝ) ^ 2
            - 1 / Fintype.card (Fin 2) ≤ 1 / 2 * (1 - pairGraph.bn oneClus ^ 2) :=
  rule_of_thumb_iff pairGraph oneClus 2 1 (by norm_num) hN_pair (by decide)

/-- **`rule_of_thumb_paper` is not vacuous**: its condition `(λφ̄²/ψ̄)⁻¹ ≤ K(1 − b_n²)/γ` holds
with equality on the single edge with one cluster at `ψ̄ = λφ̄² = 1`. -/
theorem rule_of_thumb_paper_witness :
    worstMSE pairGraph oneClus 1 1 ≤ worstMSE pairGraph (id : Fin 2 → Fin 2) 1 1 :=
  rule_of_thumb_paper pairGraph oneClus 1 1 (by norm_num) (by norm_num) hN_pair (by decide)
    (by decide) (by rw [bn_oneClus, gammaUnder_oneClus]; norm_num)

/-- **`rule_of_thumb_band` is not vacuous**: on the single edge with one cluster at `ψ̄ = 2`,
`λφ̄² = 1`, the value `(λφ̄²/ψ̄)(1 − b_n²) = 1/2` lies in `[∑ n_k²/n² − 1/n, ∑ n_k²/n²) =
[1/2, 1)`. -/
theorem rule_of_thumb_band_witness :
    worstMSE pairGraph oneClus 2 1 ≤ worstMSE pairGraph (id : Fin 2 → Fin 2) 2 1
      ∧ ¬ ((1 : ℝ) / 2)⁻¹ ≤ Fintype.card (Fin 1) * (1 - pairGraph.bn oneClus ^ 2)
          / gammaUnder oneClus :=
  rule_of_thumb_band pairGraph oneClus 2 1 (by norm_num) (by norm_num) hN_pair (by decide)
    (by decide) (by rw [sum_sq_oneClus, bn_oneClus]; norm_num)
    (by rw [sum_sq_oneClus, bn_oneClus]; norm_num)

/-- The graph on two units with no edge. -/
def isoPair : Graph (Fin 2) := ⟨fun _ => ∅, by simp, by simp⟩

/-- **`cov_summand_eq_zero` (Lemma B.1) is not vacuous**: two units with no edge, each its own
cluster, have disjoint cluster sets, and constant outcomes are local. -/
theorem cov_summand_eq_zero_witness :
    (design (C := Fin 2) (1 / 2) (by norm_num) (by norm_num)).Cov
      (Viviano.summand (id : Fin 2 → Fin 2) (fun _ _ => (1 : ℝ)) 0)
      (Viviano.summand (id : Fin 2 → Fin 2) (fun _ _ => (1 : ℝ)) 1) = 0 :=
  Viviano.cov_summand_eq_zero isoPair id (fun _ _ _ _ => rfl) 0 1
    (by decide)

/-- **`abs_cov_summand_sub_le` (Lemma B.2) is not vacuous** on the single edge. -/
theorem abs_cov_summand_sub_le_witness :
    |(design (C := Fin 2) (1 / 2) (by norm_num) (by norm_num)).Cov
        (Viviano.summand (id : Fin 2 → Fin 2) pairOutcome 0)
        (Viviano.summand (id : Fin 2 → Fin 2) pairOutcome 1)
      - (if (id : Fin 2 → Fin 2) 0 = id 1 then
          1 / 4 * (pairOutcome 0 (fun _ => true) + pairOutcome 0 (fun _ => false))
            * (pairOutcome 1 (fun _ => true) + pairOutcome 1 (fun _ => false)) else 0)|
      ≤ 2 * Viviano.psiMax (-1) 1 * 2 + 2 ^ 2 :=
  Viviano.abs_cov_summand_sub_le pairGraph id (by norm_num)
    pairOutcome_inClass 0 1

/-- **`worstVar_bounds` (Lemma 3.2, finite sample) is not vacuous**: single edge, singleton
clusters, `ψ_L = −1`, `ψ_R = 1`, `φ̄ = 2`. -/
theorem worstVar_bounds_witness :
    (∀ μ, InClass pairGraph (-1) 1 2 μ →
      Viviano.varHalf (id : Fin 2 → Fin 2) μ
        ≤ Viviano.psiBar (-1) 1
          * Viviano.sizeShare (id : Fin 2 → Fin 2)
          * (1 + 17 * Viviano.locRate pairGraph 2
              / Viviano.psiMax (-1) 1)) ∧
    ∃ μ, InClass pairGraph (-1) 1 2 μ ∧
      |Viviano.biasHalf (id : Fin 2 → Fin 2) μ| = 2 * pairGraph.bn id ∧
      Viviano.psiBar (-1) 1
          * Viviano.sizeShare (id : Fin 2 → Fin 2)
          * (1 - 17 * Viviano.locRate pairGraph 2
              / Viviano.psiMax (-1) 1)
        ≤ Viviano.varHalf (id : Fin 2 → Fin 2) μ :=
  Viviano.worstVar_bounds pairGraph id (by norm_num) (by norm_num)
    (by norm_num) (by decide)

/-- **`worstMSE_bounds` (Theorem 3.3, finite sample) is not vacuous**: as above with `λ = 1`. -/
theorem worstMSE_bounds_witness :
    (∀ μ, InClass pairGraph (-1) 1 2 μ →
      Viviano.varHalf (id : Fin 2 → Fin 2) μ
          + 1 * Viviano.biasHalf (id : Fin 2 → Fin 2) μ ^ 2
        ≤ worstMSE pairGraph id (Viviano.psiBar (-1) 1) (1 * 2 ^ 2)
          * (1 + 17 * Viviano.locRate pairGraph 2
              / Viviano.psiMax (-1) 1)) ∧
    ∃ μ, InClass pairGraph (-1) 1 2 μ ∧
      |Viviano.biasHalf (id : Fin 2 → Fin 2) μ| = 2 * pairGraph.bn id ∧
      worstMSE pairGraph id (Viviano.psiBar (-1) 1) (1 * 2 ^ 2)
          * (1 - 17 * Viviano.locRate pairGraph 2
              / Viviano.psiMax (-1) 1)
        ≤ Viviano.varHalf (id : Fin 2 → Fin 2) μ
          + 1 * Viviano.biasHalf (id : Fin 2 → Fin 2) μ ^ 2 :=
  Viviano.worstMSE_bounds pairGraph id (by norm_num) (by norm_num)
    (by norm_num) (by decide) (by norm_num)

end Witness.Viviano

end Papers.arxiv_2310_14983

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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.ProductBlock
public import Papers.arxiv_2310_14983.Results.LinearExposure
public import Papers.arxiv_2310_14983.Results.Variance

/-!
# Same-cluster pairs in a set of units

The number of ordered same-cluster pairs in a set of units is `∑_g n_g²`, where `n_g` is the number
of its units in cluster `g`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

section Proofs

variable (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) (G : Graph U) (clus : U → C)

section RandomEffects

variable {Ω : Type*} [Fintype Ω]

omit [DecidableEq U] [Fintype U] in
/-- The number of ordered same-cluster pairs in a set of units is `∑_g n_g²`. -/
lemma sum_sum_same_cluster (R : Finset U) :
    ∑ i ∈ R, ∑ j ∈ R, (if clus i = clus j then (1 : ℝ) else 0)
      = ∑ g, (((R.filter (fun i => clus i = g)).card : ℕ) : ℝ) ^ 2 := by
  rw [← Finset.sum_fiberwise R clus]
  refine Finset.sum_congr rfl fun g _ => ?_
  have hin : ∀ i ∈ R.filter (fun i => clus i = g),
      ∑ j ∈ R, (if clus i = clus j then (1 : ℝ) else 0)
        = ((R.filter (fun j => clus j = g)).card : ℝ) := by
    intro i hi
    rw [(Finset.mem_filter.mp hi).2, Finset.sum_boole]
    congr 2
    exact Finset.filter_congr fun j _ => eq_comm
  rw [Finset.sum_congr rfl hin, Finset.sum_const, nsmul_eq_mul]
  ring

end RandomEffects

end Proofs

end Papers.arxiv_2310_14983

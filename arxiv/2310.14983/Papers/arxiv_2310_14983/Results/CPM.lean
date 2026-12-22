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

public import Papers.arxiv_2310_14983.Results.SnipeVariance

/-!
# Cluster sizes as a pair sum

`∑_k n_k² = #{(i, j) : c(i) = c(j)}`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

section PairSums

variable (G : Graph U) (clus : U → C)

omit [DecidableEq U] in
/-- **`∑_k n_k²` as a pair sum (ordered pairs):** `∑_k n_k² = #{(i, j) : c(i) = c(j)}`. -/
theorem sum_sq_clusterSize_eq_pairs :
    ∑ c, (clusterSize clus c : ℝ) ^ 2 = ∑ i, ∑ j, (if clus i = clus j then (1 : ℝ) else 0) := by
  rw [sum_sum_same_cluster clus univ]
  rfl

end PairSums

end Papers.arxiv_2310_14983

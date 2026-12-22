/-
Copyright (c) 2026 Jiyuan Tan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jiyuan Tan

Derived from Causalean (https://github.com/Jiyuan-Tan/CausalSmith, commit
176974158fbbdd62b709ba138d9bdcd3140acad3), Copyright 2026 Jiyuan Tan, licensed under the
Apache License, Version 2.0. Modified by Jeffrey Arnold, 2026: moved into
`Papers.arxiv_2310_14983`, pruned to the declarations this formalization uses, and adapted
to the formal-papers source policy.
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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.Designs.Bernoulli

/-! # Cluster randomization designs

Cluster randomization treats all units in a cluster according to one cluster-level coin flip.

This file packages cluster-level Bernoulli assignment and proves the resulting unit-level
inclusion probabilities for same-cluster and cross-cluster pairs.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators

namespace Causalean
namespace Experimentation
namespace DesignBased

variable {U C : Type*} [Fintype C] [DecidableEq C]

/-- For a finite population of clusters, cluster-specific treatment
probabilities that are each between zero and one, the cluster-randomization
design independently assigns each cluster to treatment with its specified probability.

A unit is treated if and only if its cluster is treated. -/
noncomputable def clusterDesign (p : C → ℝ) (hp0 : ∀ c, 0 ≤ p c) (hp1 : ∀ c, p c ≤ 1) :
    FiniteDesign (C → Bool) :=
  bernoulliDesign p hp0 hp1

/-- For a finite population of units, a finite population of clusters, a map
assigning every unit to a cluster, a unit, and a treatment assignment for the
clusters, the unit-level treatment indicator equals one if that unit's cluster is
treated and zero otherwise. -/
def unitTreatInd (clus : U → C) (i : U) (z : C → Bool) : ℝ := treatInd (clus i) z

/-- **First-order inclusion probability.** A unit `i` is treated with probability `p (clus i)`, the
treatment rate of its own cluster. -/
lemma clusterDesign_E_unitTreatInd (p : C → ℝ) (hp0 : ∀ c, 0 ≤ p c) (hp1 : ∀ c, p c ≤ 1)
    (clus : U → C) (i : U) :
    (clusterDesign p hp0 hp1).E (unitTreatInd clus i) = p (clus i) := by
  simp only [clusterDesign]
  have h := bernoulliDesign_E_treatInd p hp0 hp1 (clus i) (fun b => if b then (1 : ℝ) else 0)
  simp only [ite_true, mul_one, Bool.false_eq_true, ite_false, mul_zero, add_zero] at h
  exact h

/-- **Same-cluster joint treatment.** For a cluster-randomization design in which each cluster's
treatment probability `p c` lies in `[0,1]`, if two units `i` and `j` belong to the
same cluster, then they are jointly treated with probability exactly their shared
cluster's rate `p (clus i)` — because being in the same cluster makes their treatment indicators
identical. -/
lemma clusterDesign_E_unitTreatInd_pair_same (p : C → ℝ) (hp0 : ∀ c, 0 ≤ p c) (hp1 : ∀ c, p c ≤ 1)
    (clus : U → C) {i j : U} (h : clus i = clus j) :
    (clusterDesign p hp0 hp1).E (fun z => unitTreatInd clus i z * unitTreatInd clus j z)
      = p (clus i) := by
  simp only [clusterDesign, unitTreatInd]
  rw [← h]
  rw [show (fun z => treatInd (clus i) z * treatInd (clus i) z) =
      (fun z => treatInd (clus i) z) by
    funext z
    by_cases hz : z (clus i) <;> simp [treatInd, hz]]
  simpa [treatInd] using
    (bernoulliDesign_E_treatInd p hp0 hp1 (clus i) (fun b => if b then (1 : ℝ) else 0))

/-- **Different-cluster joint treatment.** Two units in distinct clusters are jointly treated with
the product of their cluster rates — distinct clusters are randomized independently. -/
lemma clusterDesign_E_unitTreatInd_pair_diff (p : C → ℝ) (hp0 : ∀ c, 0 ≤ p c) (hp1 : ∀ c, p c ≤ 1)
    (clus : U → C) {i j : U} (h : clus i ≠ clus j) :
    (clusterDesign p hp0 hp1).E (fun z => unitTreatInd clus i z * unitTreatInd clus j z)
      = p (clus i) * p (clus j) := by
  simp only [clusterDesign, unitTreatInd]
  exact bernoulliDesign_E_treatInd_pair p hp0 hp1 h

end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

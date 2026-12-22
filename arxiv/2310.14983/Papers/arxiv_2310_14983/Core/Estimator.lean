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

public import Papers.arxiv_2310_14983.Core.Graph

/-!
# The Horvitz–Thompson estimator under cluster randomization

Potential outcomes, the estimator, and the global average treatment effect (GATE).
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- For a clustering and a cluster assignment, the unit-level
assignment: each unit takes its cluster's treatment. -/
def lift (clus : U → C) (z : C → Bool) : U → Bool := fun i => z (clus i)

/-- The cluster-randomization design with a common treatment probability
`p` in `[0, 1]`. -/
noncomputable def design (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : FiniteDesign (C → Bool) :=
  clusterDesign (fun _ => p) (fun _ => hp0) (fun _ => hp1)

/-- For potential outcomes indexed by the full unit-level assignment, the
global average treatment effect: treating everyone versus no one. -/
noncomputable def gate (μ : U → (U → Bool) → ℝ) : ℝ :=
  (1 / (Fintype.card U : ℝ)) * ∑ i, (μ i (fun _ => true) - μ i (fun _ => false))

/-- For a treatment probability, a clustering, potential
outcomes and a cluster assignment, the Horvitz–Thompson
estimate `(1/n) ∑ᵢ (Dᵢ/p − (1−Dᵢ)/(1−p)) Yᵢ`. At `p = 1/2` this is the paper's
`(2/n) ∑ᵢ (2Dᵢ − 1) Yᵢ` (eq. `eqn:estimatormain`). -/
noncomputable def tauHat (p : ℝ) (clus : U → C) (μ : U → (U → Bool) → ℝ)
    (z : C → Bool) : ℝ :=
  (1 / (Fintype.card U : ℝ)) *
    ∑ i, (unitTreatInd clus i z / p - (1 - unitTreatInd clus i z) / (1 - p)) *
      μ i (lift clus z)

end Papers.arxiv_2310_14983

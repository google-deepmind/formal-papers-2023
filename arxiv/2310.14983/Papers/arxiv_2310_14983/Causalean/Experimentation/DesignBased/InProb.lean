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

public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.Chebyshev
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.DesignCore
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.FiniteDesignMeasure
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.MeasureTheory.Function.ConvergenceInDistribution
public import Mathlib.Topology.MetricSpace.Pseudo.Defs

/-!
# Union bound for finite designs

`FiniteDesign.Pr_or_le`: `Pr(P ∨ Q) ≤ Pr P + Pr Q`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators Topology
open Filter

namespace Causalean
namespace Experimentation
namespace DesignBased
namespace FiniteDesign

variable {Ω : ℕ → Type*} [∀ m, Fintype (Ω m)]

/-- Union bound for two events: `Pr(P ∨ Q) ≤ Pr P + Pr Q`. -/
lemma Pr_or_le {Ω' : Type*} [Fintype Ω'] (D : FiniteDesign Ω') (P Q : Ω' → Prop)
    [DecidablePred P] [DecidablePred Q] :
    D.Pr (fun z => P z ∨ Q z) ≤ D.Pr P + D.Pr Q := by
  unfold FiniteDesign.Pr FiniteDesign.E FiniteDesign.ind
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro z _
  rw [← mul_add]
  apply mul_le_mul_of_nonneg_left _ (D.p_nonneg z)
  by_cases hP : P z <;> by_cases hQ : Q z <;> simp [hP, hQ]

end FiniteDesign
end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

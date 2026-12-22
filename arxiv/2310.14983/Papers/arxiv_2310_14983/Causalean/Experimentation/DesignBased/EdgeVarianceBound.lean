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

public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.DesignCore
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-!
# Pointwise bounds for the design expectation

`FiniteDesign.abs_E_le`: a statistic bounded by `M` has expectation bounded by `M`.
`FiniteDesign.E_mono`: a pointwise inequality between statistics passes to expectations.
-/

public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

namespace Causalean
namespace Experimentation
namespace DesignBased
namespace FiniteDesign

variable {Ω : Type*} [Fintype Ω] (D : FiniteDesign Ω)

/-! ### Pointwise expectation/covariance bounds -/

/-- The expectation of a random variable whose absolute value is bounded by `M`
pointwise is itself bounded by `M` in absolute value. -/
lemma abs_E_le {X : Ω → ℝ} {M : ℝ} (h : ∀ z, |X z| ≤ M) : |D.E X| ≤ M := by
  apply abs_le.mpr
  constructor
  · -- -M ≤ D.E X
    have hptw : ∀ z, 0 ≤ X z + M := by
      intro z; have := abs_le.mp (h z); linarith
    have hpos : 0 ≤ D.E (fun z => X z + M) := D.E_nonneg hptw
    have heq : D.E (fun z => X z + M) = D.E X + M := by
      rw [D.E_add]; simp [D.E_const]
    rw [heq] at hpos; linarith
  · -- D.E X ≤ M
    have hptw : ∀ z, 0 ≤ M - X z := by
      intro z; have := abs_le.mp (h z); linarith
    have hpos : 0 ≤ D.E (fun z => M - X z) := D.E_nonneg hptw
    have heq : D.E (fun z => M - X z) = M - D.E X := by
      rw [D.E_sub]; simp [D.E_const]
    rw [heq] at hpos; linarith

/-- If one statistic is pointwise no larger than another, then its design expectation is
no larger. -/
lemma E_mono {X Y : Ω → ℝ} (h : ∀ z, X z ≤ Y z) : D.E X ≤ D.E Y :=
  Finset.sum_le_sum (fun z _ => mul_le_mul_of_nonneg_left (h z) (D.p_nonneg z))

end FiniteDesign
end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

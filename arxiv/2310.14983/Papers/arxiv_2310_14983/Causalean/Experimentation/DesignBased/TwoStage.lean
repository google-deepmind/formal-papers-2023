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

public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.Product

/-!
# Two-stage designs

`compoundCore`: the joint design of a first-stage draw and a second-stage draw whose law may depend
on the first.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

namespace Causalean
namespace Experimentation
namespace DesignBased

variable {Ω₁ : Type*} [Fintype Ω₁]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {α : ι → Type*} [∀ i, Fintype (α i)]

/-- For a finite space of first-stage outcomes, a finite space of second-stage
outcomes, a probability design for the first stage, and a rule assigning a
probability design for the second stage after each first-stage outcome, the compound
two-stage design assigns a pair of outcomes the product of its first-stage probability and
its conditional second-stage probability. -/
def compoundCore {Ω₂ : Type*} [Fintype Ω₂]
    (D₁ : FiniteDesign Ω₁) (D₂ : Ω₁ → FiniteDesign Ω₂) : FiniteDesign (Ω₁ × Ω₂) where
  p sw := D₁.p sw.1 * (D₂ sw.1).p sw.2
  p_nonneg sw :=
    mul_nonneg (D₁.p_nonneg sw.1) ((D₂ sw.1).p_nonneg sw.2)
  p_sum := by
    rw [Fintype.sum_prod_type]
    have hs : ∀ s, (∑ w : Ω₂, D₁.p s * (D₂ s).p w) = D₁.p s := by
      intro s
      rw [← Finset.mul_sum, (D₂ s).p_sum, mul_one]
    rw [Finset.sum_congr rfl (fun s _ => hs s), D₁.p_sum]

end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

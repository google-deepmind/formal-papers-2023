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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.ProductBlock

/-!
# Two coordinates of a product design

`FiniteDesign.E_prod_apply₂`: under a product design, the expectation of a product of functions of
two distinct coordinates is the product of the marginal expectations.
-/

public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

namespace Causalean
namespace Experimentation
namespace DesignBased

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {α : ι → Type*} [∀ i, Fintype (α i)]

namespace FiniteDesign

/-- Two-coordinate factorization: under the product design, the expectation of a product
of a function of one coordinate and a function of a distinct coordinate factors into the
product of the two marginal expectations. -/
lemma E_prod_apply₂ (D : ∀ i, FiniteDesign (α i)) {i j : ι} (h : i ≠ j)
    (g : α i → ℝ) (hfun : α j → ℝ) :
    (prodDesign D).E (fun w => g (w i) * hfun (w j))
      = (D i).E g * (D j).E hfun := by
  rw [E_prod_block_mul D {i} (fun w => g (w i)) (fun w => hfun (w j))]
  · rw [E_prod_apply D i g, E_prod_apply D j hfun]
  · intro w w' hw
    exact congrArg g (hw i (by simp))
  · intro w w' hw
    exact congrArg hfun (hw j (by simpa using h.symm))

end FiniteDesign

end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

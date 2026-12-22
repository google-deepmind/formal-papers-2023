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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.Designs.Bernoulli
public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.ProductBlock

/-!
# Statistics that read only some coordinates of a product design

`ReadsOnly R F`: the statistic `F` of a product assignment agrees on any two assignments that agree
on the block set `R`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Causalean.Experimentation.DesignBased

namespace Statistics.DesignBased

variable {K : Type*} [Fintype K] [DecidableEq K] {α : K → Type*} [∀ k, Fintype (α k)]

/-- A function of a block assignment reads only the blocks in `R`: it agrees on any two
assignments that agree on those blocks. -/
def ReadsOnly {β : Type*} (R : Finset K) (F : (∀ k, α k) → β) : Prop :=
  ∀ ω ω' : ∀ k, α k, (∀ k ∈ R, ω k = ω' k) → F ω = F ω'

end Statistics.DesignBased

end Papers.arxiv_2310_14983

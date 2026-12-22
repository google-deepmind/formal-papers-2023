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

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Basic.Real.Basic

/-!
# Sums of a dependent family

`depSum X = ∑ᵢ Xᵢ`, the sum whose law the dependency-graph bound controls.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

namespace Causalean.Mathlib.Probability.SteinMethod

variable {Ω : Type*} {ι : Type*}

/-- For any sample space, any finite index set, and family of real-valued
random variables indexed by that set, the aggregate random-variable function
assigns to each sample point the sum of the family’s values at that point. -/
noncomputable def depSum [Fintype ι] (X : ι → Ω → ℝ) : Ω → ℝ := fun ω => ∑ i, X i ω

end Causalean.Mathlib.Probability.SteinMethod

end Papers.arxiv_2310_14983

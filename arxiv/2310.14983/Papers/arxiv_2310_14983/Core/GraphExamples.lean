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
# A small example graph

`pairGraph`: two units joined by one edge, used by counterexamples and witnesses.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

/-- The graph on two units joined by one edge. -/
def pairGraph : Graph (Fin 2) where
  N i := if i = 0 then {1} else {0}
  symm := by decide
  irrefl := by decide

end Papers.arxiv_2310_14983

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
public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.ProductVariance
public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.TwoStage
public import Papers.arxiv_2310_14983.Core.Estimator

/-!
# Mixture designs

A *mixture design* first draws `θ` from a design `M` and then an assignment from a design `D θ`.
It is Causalean's two-stage `compoundCore`. Here the second stage is the noise law of the
random-outcomes theorem.

* `E_mixDesign`: the expectation averages the conditional expectations over `θ`.
* `var_mixDesign`: the law of total variance.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

/-! ### Mixture designs -/

variable {Θ Ω : Type*} [Fintype Θ] [Fintype Ω]

/-- The mixture design: draw `θ` from the first-stage design, then an assignment
from the design `D θ`. This is Causalean's two-stage `compoundCore`. -/
noncomputable def mixDesign (M : FiniteDesign Θ) (D : Θ → FiniteDesign Ω) :
    FiniteDesign (Θ × Ω) :=
  compoundCore M D

/-- Under a mixture design, the expectation of `X` is the `M`-average of the
conditional expectations. -/
lemma E_mixDesign (M : FiniteDesign Θ) (D : Θ → FiniteDesign Ω) (X : Θ × Ω → ℝ) :
    (mixDesign M D).E X = M.E (fun θ => (D θ).E (fun ω => X (θ, ω))) := by
  unfold FiniteDesign.E mixDesign compoundCore
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun θ _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun ω _ => by ring

variable {U : Type*} [Fintype U]

/-- **Law of total variance** for a mixture design: `Var X = E_θ Var(X | θ) +
Var_θ E(X | θ)`. -/
theorem var_mixDesign (M : FiniteDesign Θ) (D : Θ → FiniteDesign Ω) (X : Θ × Ω → ℝ) :
    (mixDesign M D).Var X
      = M.E (fun θ => (D θ).Var (fun ω => X (θ, ω)))
        + M.Var (fun θ => (D θ).E (fun ω => X (θ, ω))) := by
  rw [FiniteDesign.Var_eq, FiniteDesign.Var_eq, E_mixDesign, E_mixDesign]
  simp only [FiniteDesign.Var_eq]
  rw [FiniteDesign.E_sub]
  ring

end Papers.arxiv_2310_14983

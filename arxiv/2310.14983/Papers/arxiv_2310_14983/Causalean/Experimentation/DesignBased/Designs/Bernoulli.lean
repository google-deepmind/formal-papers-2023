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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.Designs.Coin
public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.ProductVariance

/-!
# Bernoulli randomization designs

The product Bernoulli design, which treats each unit independently with a unit-specific
probability, built from the single-coin design, and its first- and
second-order inclusion probabilities.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

namespace Causalean
namespace Experimentation
namespace DesignBased

variable {U : Type*} [Fintype U] [DecidableEq U]

/-- The treatment indicator of a single coin, `1(true)`, has expectation `p`. -/
lemma coinDesign_E_treat (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) :
    (coinDesign p hp0 hp1).E (fun b => if b then (1 : ℝ) else 0) = p := by
  rw [coinDesign_E]; simp

/-- For a finite population of units, unit-specific treatment probabilities
that are each between zero and one, the Bernoulli randomization design
independently assigns every unit to treatment with its own specified probability.

Built as the product of the per-unit coin designs. -/
noncomputable def bernoulliDesign (p : U → ℝ) (hp0 : ∀ i, 0 ≤ p i) (hp1 : ∀ i, p i ≤ 1) :
    FiniteDesign (U → Bool) :=
  prodDesign (fun i => coinDesign (p i) (hp0 i) (hp1 i))

/-- Under the Bernoulli design with unit-specific probabilities between zero and
one, the expectation of a function of one unit's assignment equals its expectation
under that unit's coin design. -/
lemma bernoulliDesign_E_eval (p : U → ℝ) (hp0 : ∀ i, 0 ≤ p i) (hp1 : ∀ i, p i ≤ 1)
    (i : U) (g : Bool → ℝ) :
    (bernoulliDesign p hp0 hp1).E (fun z => g (z i)) =
      (coinDesign (p i) (hp0 i) (hp1 i)).E g :=
  FiniteDesign.E_prod_apply (fun i => coinDesign (p i) (hp0 i) (hp1 i)) i g

/-- For a finite population of units, a unit, and a treatment assignment for
that population, the treatment indicator for that unit equals one when the unit is
assigned treatment and zero otherwise. -/
def treatInd (i : U) (z : U → Bool) : ℝ := if z i then 1 else 0

/-- A quantity depending only on unit `i`'s treatment coin has expectation equal to its value under
treatment weighted by `p i` plus its value under control weighted by `1 - p i`. -/
lemma bernoulliDesign_E_treatInd (p : U → ℝ) (hp0 : ∀ i, 0 ≤ p i) (hp1 : ∀ i, p i ≤ 1)
    (i : U) (g : Bool → ℝ) :
    (bernoulliDesign p hp0 hp1).E (fun z => g (z i)) = p i * g true + (1 - p i) * g false := by
  rw [bernoulliDesign_E_eval, coinDesign_E]

/-- Under the Bernoulli design with unit-specific probabilities between zero and
one, the expected treatment indicator of unit `i` is `p i`. -/
lemma bernoulliDesign_E_treat (p : U → ℝ) (hp0 : ∀ i, 0 ≤ p i) (hp1 : ∀ i, p i ≤ 1) (i : U) :
    (bernoulliDesign p hp0 hp1).E (fun z => if z i then (1 : ℝ) else 0) = p i := by
  simpa using
    (bernoulliDesign_E_treatInd p hp0 hp1 i (fun b => if b then (1 : ℝ) else 0))

/-- **Second-order inclusion probability.** Under the Bernoulli randomization design with
per-unit treatment probabilities `p i` lying between `0` and `1`, for
two distinct units `i ≠ j`, the joint expectation of their treatment indicators
factors as `p i · p j` — the units are independently assigned. -/
lemma bernoulliDesign_E_treatInd_pair (p : U → ℝ) (hp0 : ∀ i, 0 ≤ p i) (hp1 : ∀ i, p i ≤ 1)
    {i j : U} (h : i ≠ j) :
    (bernoulliDesign p hp0 hp1).E (fun z => treatInd i z * treatInd j z) = p i * p j := by
  change (prodDesign (fun k => coinDesign (p k) (hp0 k) (hp1 k))).E
      (fun z =>
        (fun b => if b then (1 : ℝ) else 0) (z i) *
          (fun b => if b then (1 : ℝ) else 0) (z j)) = p i * p j
  rw [FiniteDesign.E_prod_apply₂ (fun k => coinDesign (p k) (hp0 k) (hp1 k)) h
        (fun b => if b then (1 : ℝ) else 0) (fun b => if b then (1 : ℝ) else 0),
      coinDesign_E_treat, coinDesign_E_treat]

end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

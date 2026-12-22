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

public import Papers.arxiv_2310_14983.Core.GraphExamples
public import Papers.arxiv_2310_14983.Results.Variance
public import Papers.arxiv_2310_14983.WorstCaseBias

/-!
# An outcome model on a single edge

Two adjacent units, each its own cluster, with outcomes inside the paper's class (Assumption 2 with
`φ̄ = ψ_R − ψ_L`, the largest value it allows). The witnesses use this model.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

/-- Outcomes for the two-unit counterexample: unit 0 gets `+1` when its
treatment matches its neighbor's and `−1` otherwise, i.e. `(2d₀ − 1)(2d₁ − 1)`;
unit 1 is constant at `1`. -/
def pairOutcome : Fin 2 → (Fin 2 → Bool) → ℝ := fun i d =>
  if i = 0 then (if d 0 = d 1 then 1 else -1) else 1

lemma pairGraph_degC (i : Fin 2) : pairGraph.degC i = 1 := by
  fin_cases i <;> simp [Graph.degC, pairGraph]

/-- The outcomes lie in the paper's class with `ψ_L = −1`, `ψ_R = 1`, `φ̄ = 2`. -/
theorem pairOutcome_inClass : InClass pairGraph (-1) 1 2 pairOutcome := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i d d' h
    have h0 := h 0
    have h1 := h 1
    fin_cases i <;> simp_all [pairOutcome, pairGraph]
  · intro i d
    fin_cases i <;> simp only [pairOutcome] <;> split_ifs <;> norm_num
  · rw [Fin.forall_fin_two]
    refine ⟨fun d hi => ?_, fun d _ => ?_⟩ <;> rw [pairGraph_degC]
    · rcases Bool.eq_false_or_eq_true (d 1) with h1 | h1 <;>
        norm_num [pairGraph, pairOutcome, Finset.filter_singleton, hi, h1]
    · simp [pairGraph, pairOutcome]
  · rw [Fin.forall_fin_two]
    refine ⟨fun d hi => ?_, fun d _ => ?_⟩ <;> rw [pairGraph_degC]
    · rcases Bool.eq_false_or_eq_true (d 1) with h1 | h1 <;>
        norm_num [pairGraph, pairOutcome, Finset.filter_singleton, hi, h1]
    · rcases Bool.eq_false_or_eq_true (d 0) with h0 | h0 <;>
        simp [pairGraph, pairOutcome, h0]

end Papers.arxiv_2310_14983

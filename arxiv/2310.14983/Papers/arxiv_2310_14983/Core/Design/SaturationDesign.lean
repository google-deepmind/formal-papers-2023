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
public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.EdgeVarianceBound
public import Papers.arxiv_2310_14983.Causalean.Mathlib.Probability.SteinMethod.DepGraphCLT
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.DesignCore
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.MeasureBridge
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.ProductMeasure
public import Papers.arxiv_2310_14983.Core.Design.MixtureDesign
public import Papers.arxiv_2310_14983.Statistics.DesignBased.Locality
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Nat.Choose.Basic
public import PaperLib.Probability.Distributions.StdNormal.Basic

/-!
# The block graph of a product design

`blockGraph`, `isStrongDependencyGraph_blockGraph`: when each member of a family reads only a set of
blocks of a product design, "the block sets meet" is a strong dependency graph for the family.
Independence is joint over sets of members that are not adjacent, not only pairwise.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased
open Statistics.DesignBased (ReadsOnly)

namespace Saturation

/-! ### Statistics that read a set of blocks -/

section Blocks

variable {K : Type*} [Fintype K] [DecidableEq K] {α : K → Type*} [∀ k, Fintype (α k)]

/-- The block graph of a family of block sets: distinct members are adjacent when their block sets
meet. -/
def blockGraph {ι : Type*} (R : ι → Finset K) : SimpleGraph ι where
  Adj i j := i ≠ j ∧ ¬ Disjoint (R i) (R j)
  symm := ⟨fun _ _ h => ⟨h.1.symm, fun hd => h.2 hd.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

open MeasureTheory ProbabilityTheory in
/-- Under a product design, if each member of a family reads only the blocks `R i`, then the block
graph is a strong dependency graph for the family: disjoint sets of members with no edge between
them are independent. -/
theorem isStrongDependencyGraph_blockGraph [∀ k, MeasurableSpace (α k)]
    [∀ k, MeasurableSingletonClass (α k)] {ι : Type*}
    (D : ∀ k, FiniteDesign (α k)) (R : ι → Finset K) (X : ι → (∀ k, α k) → ℝ)
    (hX : ∀ i, ReadsOnly (R i) (X i)) :
    IsStrongDependencyGraph (blockGraph R) X (prodDesign D).toMeasure := by
  classical
  refine isStrongDependencyGraph_iff.mpr ⟨fun i => measurable_of_countable _,
    fun A B hAB hsep => ?_⟩
  have hdisj : Disjoint (A.biUnion R) (B.biUnion R) := by
    rw [Finset.disjoint_biUnion_left]
    intro a ha
    rw [Finset.disjoint_biUnion_right]
    intro b hb
    by_contra hd
    exact hsep a ha b hb ⟨fun h => Finset.disjoint_left.mp hAB ha (h ▸ hb), hd⟩
  exact indepFun_prodDesign_of_depends_on_disjoint_blocks _ hdisj _ _
    (fun w w' h => funext fun k => hX k w w' fun c hc =>
      h c (Finset.mem_biUnion.mpr ⟨k, k.property, hc⟩))
    (fun w w' h => funext fun k => hX k w w' fun c hc =>
      h c (Finset.mem_biUnion.mpr ⟨k, k.property, hc⟩))

end Blocks

end Saturation

end Papers.arxiv_2310_14983

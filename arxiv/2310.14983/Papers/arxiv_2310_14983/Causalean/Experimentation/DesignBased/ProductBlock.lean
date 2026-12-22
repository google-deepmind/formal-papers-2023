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
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.ProductMeasure
public import Mathlib.Logic.Equiv.Fin.Basic
public import Mathlib.Probability.Independence.Integration

/-! # Disjoint-block independence for product designs

Functions of disjoint coordinate blocks factor under a finite product design.

The theorem `FiniteDesign.E_prod_block_mul` factors the expectation of `f * g` when `f` depends
only on coordinates in a block `A` and `g` depends only on the complement.  The covariance
corollaries `FiniteDesign.Cov_prod_block_zero` and `FiniteDesign.Cov_prod_disjoint_zero` package
that independence for complement blocks and for arbitrary disjoint blocks.
-/

public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open MeasureTheory ProbabilityTheory

open Causalean.Experimentation.DesignBased.FiniteDesign

namespace Causalean
namespace Experimentation
namespace DesignBased

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {α : ι → Type*} [∀ i, Fintype (α i)]

namespace FiniteDesign

omit [Fintype ι] [DecidableEq ι] in
/-- Every coordinate type carrying a finite design is nonempty. -/
theorem nonempty_of_design (D : ∀ i, FiniteDesign (α i)) : ∀ i, Nonempty (α i) := by
  intro i
  by_contra h
  rw [not_nonempty_iff] at h
  have := (D i).p_sum
  rw [Finset.univ_eq_empty, Finset.sum_empty] at this
  exact one_ne_zero this.symm

/-- **Disjoint-block factorization of expectation.** For a family of independent coordinate
designs `D` and real-valued functions `f` and `g` on the joint assignment
space, suppose `f` is invariant under any change to the coordinates outside a block `A` — it
depends only on the coordinates in `A`, and `g` depends only on the coordinates outside
`A`. Then under the product design, the expectation of the product `f·g` factors as
`E[f·g] = E[f]·E[g]`. The general (block-level) form of `E_prod_apply₂`. -/
theorem E_prod_block_mul (D : ∀ i, FiniteDesign (α i)) (A : Finset ι)
    (f g : (∀ i, α i) → ℝ)
    (hf : ∀ w w' : ∀ i, α i, (∀ i ∈ A, w i = w' i) → f w = f w')
    (hg : ∀ w w' : ∀ i, α i, (∀ i ∉ A, w i = w' i) → g w = g w') :
    (prodDesign D).E (fun w => f w * g w)
      = (prodDesign D).E f * (prodDesign D).E g := by
  classical
  let : (i : ι) → MeasurableSpace (α i) := fun _ => ⊤
  have : (i : ι) → MeasurableSingletonClass (α i) := fun _ => inferInstance
  have hne := nonempty_of_design D
  -- A global reference point used to fill in the coordinates we drop.
  let x₀ : ∀ i, α i := fun i => (hne i).some
  -- Factor `f` through the `A`-block restriction and `g` through the `Aᶜ`-block restriction.
  let F : (∀ k : (A : Finset ι), α k) → ℝ :=
    fun a => f (fun i => if h : i ∈ A then a ⟨i, h⟩ else x₀ i)
  let G : (∀ k : ((Aᶜ : Finset ι) : Finset ι), α k) → ℝ :=
    fun b => g (fun i => if h : i ∈ (Aᶜ : Finset ι) then b ⟨i, h⟩ else x₀ i)
  have hfF : ∀ w, f w = F (fun k : (A : Finset ι) => w k) := by
    intro w
    refine hf _ _ (fun i hi => ?_)
    simp [hi]
  have hgG : ∀ w, g w = G (fun k : ((Aᶜ : Finset ι) : Finset ι) => w k) := by
    intro w
    refine hg _ _ (fun i hi => ?_)
    have hi' : i ∈ (Aᶜ : Finset ι) := by simpa using hi
    simp [hi']
  -- Independence of the two disjoint coordinate blocks `A` and `Aᶜ`.
  have hindep :
      IndepFun (fun w : ∀ k, α k => f w) (fun w => g w) (prodDesign D).toMeasure := by
    have hdisj : Disjoint A (Aᶜ : Finset ι) := disjoint_compl_right
    have hblk := (indepFun_prodDesign_blocks D hdisj).comp
      (φ := F) (ψ := G) (measurable_of_finite F) (measurable_of_finite G)
    refine hblk.congr ?_ ?_
    · filter_upwards with w using (hfF w).symm
    · filter_upwards with w using (hgG w).symm
  -- Convert the design expectations to integrals and apply independence.
  rw [← integral_toMeasure, ← integral_toMeasure, ← integral_toMeasure]
  exact ProbabilityTheory.IndepFun.integral_fun_mul_eq_mul_integral hindep
    (measurable_of_finite f).aestronglyMeasurable
    (measurable_of_finite g).aestronglyMeasurable

/-- **Disjoint-block covariance vanishing (complement form).** For a family of independent
coordinate designs `D` and real-valued functions `f` and `g`, suppose `f`
depends only on the coordinates in a block `A` and `g` depends only on the coordinates
outside `A`. Then their covariance under the product design is zero. -/
theorem Cov_prod_block_zero (D : ∀ i, FiniteDesign (α i)) (A : Finset ι)
    (f g : (∀ i, α i) → ℝ)
    (hf : ∀ w w' : ∀ i, α i, (∀ i ∈ A, w i = w' i) → f w = f w')
    (hg : ∀ w w' : ∀ i, α i, (∀ i ∉ A, w i = w' i) → g w = g w') :
    (prodDesign D).Cov f g = 0 := by
  rw [Cov_eq, E_prod_block_mul D A f g hf hg, sub_self]

/-- **Disjoint-block covariance vanishing (two-block form).** For a family of independent
coordinate designs `D` and real-valued functions `f` and `g`, suppose the
index sets `S` and `T` are disjoint, `f` depends only on the coordinates in
`S`, and `g` depends only on the coordinates in `T`. Then their covariance
under the product design is zero. -/
theorem Cov_prod_disjoint_zero (D : ∀ i, FiniteDesign (α i)) (S T : Finset ι)
    (hST : Disjoint S T) (f g : (∀ i, α i) → ℝ)
    (hf : ∀ w w' : ∀ i, α i, (∀ i ∈ S, w i = w' i) → f w = f w')
    (hg : ∀ w w' : ∀ i, α i, (∀ i ∈ T, w i = w' i) → g w = g w') :
    (prodDesign D).Cov f g = 0 := by
  -- `g` depends only on `T ⊆ Sᶜ`, hence only on the coordinates outside `S`.
  refine Cov_prod_block_zero D S f g hf (fun w w' h => hg w w' (fun i hiT => ?_))
  exact h i (fun hiS => (Finset.disjoint_left.mp hST hiS) hiT)

end FiniteDesign

end DesignBased
end Experimentation
end Causalean

end Papers.arxiv_2310_14983

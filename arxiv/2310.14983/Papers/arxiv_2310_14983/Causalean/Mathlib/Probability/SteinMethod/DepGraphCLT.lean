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

public import Papers.arxiv_2310_14983.Causalean.Mathlib.Probability.SteinMethod.DependencyCLT
public import Papers.arxiv_2310_14983.Probability.Rinott
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Probability.CDF
public import Mathlib.Probability.Moments.Variance
public import PaperLib.Probability.SteinMethod.LocalDependence

/-!
# Rinott's bound for a sum with a dependency graph

* `abs_map_depSum_Iic_sub_le`: the Kolmogorov bound for a standardized sum `depSum X` whose summands
  have a strong dependency graph in PaperLib's sense, from Rinott's theorem
  (`Probability/Rinott.lean`).
* `tendsto_zero_of_pow_tendsto_zero`: a nonnegative sequence whose `p`-th power tends to zero tends
  to zero.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open MeasureTheory ProbabilityTheory Filter
open scoped Real Topology BigOperators

namespace Causalean.Mathlib.Probability.SteinMethod

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {ι : Type*} [Fintype ι]

/-- **Rinott's bound for a dependency graph.** For a strong dependency graph (PaperLib's
`IsStrongDependencyGraph`) in which every unit has fewer than `k` neighbors, with summands bounded
by `B`, mean zero, and a sum with unit second moment, the CDF of the sum at any
`s` is within `(2π)^{-1/2}·k·B + 16·√N·k^{3/2}·B² + 10·N·k²·B³` of the standard-normal CDF at
`s`, where `N` is the number of indices. -/
theorem abs_map_depSum_Iic_sub_le {X : ι → Ω → ℝ} {G : SimpleGraph ι}
    (hG : IsStrongDependencyGraph G X μ) {k : ℕ} (hdeg : ∀ i, (G.neighborSet i).ncard < k) {B : ℝ}
    (hbound : ∀ i ω, |X i ω| ≤ B) (hmean : ∀ i, ∫ ω, X i ω ∂μ = 0)
    (hvar : ∫ ω, (depSum X ω) ^ 2 ∂μ = 1) (s : ℝ) :
    |(μ.map (depSum X)).real (Set.Iic s) - (gaussianReal 0 1).real (Set.Iic s)| ≤
      (√(2 * π))⁻¹ * (k : ℝ) * B +
        16 * √(Fintype.card ι : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 +
        10 * (Fintype.card ι : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
  have hmeas : ∀ i, Measurable (X i) := (isStrongDependencyGraph_iff.mp hG).1
  have hL2 : ∀ i, MemLp (X i) 2 μ := fun i =>
    MemLp.of_bound (hmeas i).aestronglyMeasurable B
      (ae_of_all _ fun ω => by rw [Real.norm_eq_abs]; exact hbound i ω)
  have hsum_meas : Measurable (depSum X) := Finset.measurable_sum _ fun i _ => hmeas i
  have hmean' : ∫ ω, (∑ i, X i ω) ∂μ = 0 := by
    rw [integral_finsetSum _ fun i _ => (hL2 i).integrable one_le_two]
    simp [hmean]
  have hvar' : variance (fun ω ↦ ∑ i, X i ω) μ = 1 := by
    rw [variance_of_integral_eq_zero (X := fun ω ↦ ∑ i, X i ω) hsum_meas.aemeasurable hmean']
    exact hvar
  have hB : ∀ i, ∀ᵐ ω ∂μ, |X i ω - ∫ ω', X i ω' ∂μ| ≤ B := fun i =>
    ae_of_all _ fun ω => by rw [hmean i, sub_zero]; exact hbound i ω
  have h := rinott_abs_measureReal_sum_sub_cdf_gaussianReal_le hG hdeg hB hmean' hvar' s
  rw [cdf_eq_real] at h
  rw [map_measureReal_apply hsum_meas measurableSet_Iic]
  exact h

/-- For nonnegative reals `f n` whose `p`-th powers tend to zero, with
`p ≠ 0`, `f n` itself tends to zero. -/
theorem tendsto_zero_of_pow_tendsto_zero {f : ℕ → ℝ} {p : ℕ} (hp : p ≠ 0) (hf : ∀ n, 0 ≤ f n)
    (h : Tendsto (fun n => f n ^ p) atTop (𝓝 0)) : Tendsto f atTop (𝓝 0) :=
  (h.rpow_const_nhds_zero (p := (p : ℝ)⁻¹) (by positivity)).congr fun n =>
    Real.pow_rpow_inv_natCast (hf n) hp

end Causalean.Mathlib.Probability.SteinMethod

end Papers.arxiv_2310_14983

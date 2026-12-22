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

public import PaperLib.Probability.Distributions.StdNormal.Basic

/-!
# The coverage function `cover`

For a critical value `z > 0`, `cover z r = Φ(z − r) − Φ(−z − r)` is the probability that a standard
normal shifted by `r` stays within `z`. `cover_strictAntiOn`: it is strictly decreasing for `r ≥ 0`,
by comparing the Gaussian density on two intervals of equal length.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open MeasureTheory ProbabilityTheory Filter Topology

/-- The coverage of the nominal CI `Φ(z − r) − Φ(−z − r)` for a critical
value at bias over standard error. -/
noncomputable def cover (z r : ℝ) : ℝ := stdNormalCDF (z - r) - stdNormalCDF (-z - r)

/-- The standard normal density is larger closer to the origin: `φ(y) < φ(x)` iff `x² < y²`. -/
lemma gaussianPDFReal_lt_iff (x y : ℝ) :
    gaussianPDFReal 0 1 y < gaussianPDFReal 0 1 x ↔ x ^ 2 < y ^ 2 := by
  simp only [gaussianPDFReal, sub_zero, NNReal.coe_one, mul_one]
  have hc : 0 < (√(2 * Real.pi))⁻¹ := by positivity
  rw [mul_lt_mul_iff_right₀ hc, Real.exp_lt_exp]
  constructor <;> intro h <;> linarith

section Proofs

variable (z : ℝ)

/-- **Coverage falls as bias grows.** For a positive critical value, `cover` is
strictly decreasing on `r ≥ 0`. -/
theorem cover_strictAntiOn (hz : 0 < z) : StrictAntiOn (cover z) (Set.Ici 0) := by
  intro r hr r' hr' hlt
  simp only [Set.mem_Ici] at hr hr'
  have hcont0 : Continuous (gaussianPDFReal 0 1) := by
    unfold gaussianPDFReal; fun_prop
  set f : ℝ → ℝ := gaussianPDFReal 0 1
  have hcont : Continuous f := hcont0
  have hint2 : IntervalIntegrable (fun x => f (x - 2 * z)) volume (z - r') (z - r) :=
    (hcont.comp (continuous_sub_right _)).intervalIntegrable _ _
  -- the two pieces as integrals over intervals of length `r' − r`
  have hpdf : stdNormalPDF = f := funext stdNormalPDF_def
  have hA : stdNormalCDF (z - r) - stdNormalCDF (z - r') = ∫ x in (z - r')..(z - r), f x := by
    rw [← intervalIntegral_stdNormalPDF, hpdf]
  have hB : stdNormalCDF (-z - r) - stdNormalCDF (-z - r')
      = ∫ x in (z - r')..(z - r), f (x - 2 * z) := by
    rw [← intervalIntegral_stdNormalPDF, hpdf, intervalIntegral.integral_comp_sub_right]
    ring_nf
  have hpos : 0 < ∫ x in (z - r')..(z - r), (f x - f (x - 2 * z)) := by
    apply intervalIntegral.intervalIntegral_pos_of_pos_on
    · exact (hcont.intervalIntegrable _ _).sub hint2
    · intro x hx
      rw [sub_pos, gaussianPDFReal_lt_iff]
      have : x < z := by linarith [hx.2]
      nlinarith
    · linarith
  rw [intervalIntegral.integral_sub (hcont.intervalIntegrable _ _) hint2, ← hA, ← hB] at hpos
  unfold cover
  linarith

end Proofs

end Papers.arxiv_2310_14983

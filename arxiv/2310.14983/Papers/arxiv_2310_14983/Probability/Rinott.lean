/-
Released under Apache 2.0 license as described in the file LICENSE.

The definitions and theorems in this file are copied from PaperLib
(https://github.com/google-deepmind/formal-papers),
`PaperLib/Probability/SteinMethod/DependencyGraph/Rinott.lean`, as of its v4.36.0 release (commit
73c76b4ba5589d4214cc55baeacc7d3984d29c86), because PaperLib v4.37.0 no longer has the module.
Modified by Jeffrey Arnold, 2026: ported to Lean v4.37, moved into this package's namespace (the
two public theorems are renamed with the prefix `rinott_`), and without the `degree` form of the
theorem and the non-vacuity witness, which this package does not use.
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

public import Mathlib.Probability.CDF
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.Moments.Variance
public import PaperLib.Probability.Independence.DependencyGraph
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Probability.Independence.Integration
import PaperLib.Probability.CentralLimitTheorem.PolyaSlutsky
import PaperLib.Probability.SteinMethod.NormalEquation.Basic
import PaperLib.Probability.SteinMethod.NormalEquation.Regularity

/-!
# Rinott's Normal Approximation Theorem for Strong Dependency Graphs

This module proves Rinott's (1994, Theorem 2.2) quantitative normal approximation theorem for
bounded sums `W = ∑ i : V, X i` of random variables admitting a strong dependency graph `G`
(`ProbabilityTheory.IsStrongDependencyGraph`) with maximal closed neighborhood size at most `k`
(`∀ i, (G.neighborSet i).ncard < k`). Under `|X i - 𝔼[X i]| ≤ B` a.s., `𝔼[W] = 0`, and
`Var[W] = 1`, we prove the uniform Kolmogorov bound
`P.real {ω | W ω ≤ z} - cdf (gaussianReal 0 1) z` bounded by
`(2 * π)⁻¹/² * k * B + 16 * √n * k^{3/2} * B² + 10 * n * k² * B³`
under standard Lean axioms via Stein's method (`ProbabilityTheory.normalSteinSol`) and
piecewise-linear ramp smoothing.

## Main declarations

* `rinott_sSup_abs_measureReal_sum_sub_cdf_gaussianReal_le`:
  uniform Kolmogorov distance bound for `W = ∑ i : V, X i` against `gaussianReal 0 1`.
* `rinott_abs_measureReal_sum_sub_cdf_gaussianReal_le`:
  pointwise CDF error bound `|P.real {ω | ∑ i : V, X i ω ≤ z} - cdf (gaussianReal 0 1) z|`.
-/

public section

namespace Papers.arxiv_2310_14983

noncomputable section

open Filter MeasureTheory Real Set
open scoped ENNReal NNReal ProbabilityTheory Topology

open ProbabilityTheory

section RinottNormalApprox

private def steinRamp (z α w : ℝ) : ℝ :=
  max 0 (min 1 (1 - (w - z) / α))

private lemma steinRamp_mem_Icc (z α w : ℝ) : 0 ≤ steinRamp z α w ∧ steinRamp z α w ≤ 1 := by
  dsimp only [steinRamp]
  exact ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private lemma steinRamp_eq_one_of_le {z α w : ℝ} (hα : 0 < α) (hw : w ≤ z) :
    steinRamp z α w = 1 := by
  have h1 : 1 ≤ 1 - (w - z) / α := by
    have : (w - z) / α ≤ 0 := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hw) hα.le
    linarith
  simp [steinRamp, min_eq_left h1]

private lemma steinRamp_eq_zero_of_le {z α w : ℝ} (hα : 0 < α) (hw : z + α ≤ w) :
    steinRamp z α w = 0 := by
  have h0 : 1 - (w - z) / α ≤ 0 := by
    have : 1 ≤ (w - z) / α := (one_le_div hα).mpr (by linarith)
    linarith
  have hle : min (1 : ℝ) (1 - (w - z) / α) ≤ 0 := (min_le_right _ _).trans h0
  simp [steinRamp, max_eq_left hle]

private lemma indicator_Iic_le_steinRamp {z α w : ℝ} (hα : 0 < α) :
    (Set.Iic z).indicator (1 : ℝ → ℝ) w ≤ steinRamp z α w := by
  by_cases hw : w ≤ z
  · simp [hw, steinRamp_eq_one_of_le hα hw]
  · simp [hw, (steinRamp_mem_Icc z α w).1]

private lemma steinRamp_le_indicator_Iic {z α w : ℝ} (hα : 0 < α) :
    steinRamp z α w ≤ (Set.Iic (z + α)).indicator (1 : ℝ → ℝ) w := by
  by_cases hw : w ≤ z + α
  · simp [hw, (steinRamp_mem_Icc z α w).2]
  · push Not at hw
    simp [hw.not_ge, steinRamp_eq_zero_of_le hα hw.le]

private lemma lipschitzWith_steinRamp (z : ℝ) {α : ℝ} (hα : 0 < α) :
    LipschitzWith (NNReal.mk α⁻¹ (inv_nonneg.mpr hα.le)) (steinRamp z α) := by
  refine LipschitzWith.of_dist_le_mul fun u v ↦ ?_
  rw [Real.dist_eq, Real.dist_eq, NNReal.coe_mk]
  dsimp only [steinRamp]
  have h1 : |max (0 : ℝ) (min 1 (1 - (u - z) / α)) -
      max (0 : ℝ) (min 1 (1 - (v - z) / α))| ≤
      |min (1 : ℝ) (1 - (u - z) / α) - min (1 : ℝ) (1 - (v - z) / α)| := by
    simpa only [Real.dist_eq, NNReal.coe_one, one_mul, id_eq] using
      (LipschitzWith.id.const_max 0).dist_le_mul
        (min 1 (1 - (u - z) / α)) (min 1 (1 - (v - z) / α))
  have h2 : |min (1 : ℝ) (1 - (u - z) / α) - min (1 : ℝ) (1 - (v - z) / α)| ≤
      |(1 - (u - z) / α) - (1 - (v - z) / α)| := by
    simpa only [Real.dist_eq, NNReal.coe_one, one_mul, id_eq] using
      (LipschitzWith.id.const_min 1).dist_le_mul
        (1 - (u - z) / α) (1 - (v - z) / α)
  have h3 : |(1 - (u - z) / α) - (1 - (v - z) / α)| = α⁻¹ * |u - v| := by
    rw [show (1 - (u - z) / α) - (1 - (v - z) / α) = -α⁻¹ * (u - v) by ring,
      abs_mul, abs_neg, abs_of_nonneg (inv_nonneg.mpr hα.le)]
  exact h1.trans (h2.trans_eq h3)

private lemma intervalIntegral_sub_eq_of_continuous {F : ℝ → ℝ} (hF : Continuous F) (a s : ℝ) :
    ∫ t in (0 : ℝ)..s, (F (a + s) - F (a + t)) =
      s * F (a + s) - ((∫ u in (0 : ℝ)..(a + s), F u) - ∫ u in (0 : ℝ)..a, F u) := by
  have hint1 : IntervalIntegrable (fun _ : ℝ ↦ F (a + s)) volume 0 s :=
    intervalIntegrable_const
  have hint2 : IntervalIntegrable (fun t : ℝ ↦ F (a + t)) volume 0 s :=
    (hF.comp (continuous_const.add continuous_id)).intervalIntegrable 0 s
  rw [intervalIntegral.integral_sub hint1 hint2, intervalIntegral.integral_const, sub_zero,
    smul_eq_mul]
  congr 1
  have hshift : (∫ t in (0 : ℝ)..s, F (a + t)) = ∫ u in a..(a + s), F u := by simp
  rw [hshift]
  have ha1 : IntervalIntegrable F volume 0 a := hF.intervalIntegrable 0 a
  have ha2 : IntervalIntegrable F volume a (a + s) := hF.intervalIntegrable a (a + s)
  linarith [intervalIntegral.integral_add_adjacent_intervals ha1 ha2]

private lemma intervalIntegral_deriv_eq {f : ℝ → ℝ} (hf : ContDiff ℝ 1 f) (a s : ℝ) :
    ∫ t in (0 : ℝ)..s, (deriv f (a + s) - deriv f (a + t)) =
      s * deriv f (a + s) - (f (a + s) - f a) := by
  have hd_cont : Continuous (deriv f) := hf.continuous_deriv le_rfl
  have hint1 : IntervalIntegrable (fun _ : ℝ ↦ deriv f (a + s)) volume 0 s :=
    intervalIntegrable_const
  have hint2 : IntervalIntegrable (fun t : ℝ ↦ deriv f (a + t)) volume 0 s :=
    (hd_cont.comp (continuous_const.add continuous_id)).intervalIntegrable 0 s
  have hftc : ∫ t in (0 : ℝ)..s, deriv f (a + t) = f (a + s) - f a := by
    have hderiv : ∀ t ∈ Set.uIcc (0 : ℝ) s,
        HasDerivAt (fun x ↦ f (a + x)) (deriv f (a + t)) t := fun t _ ↦ by
      simpa [Function.comp_def] using
        (hf.differentiable_one (a + t)).hasDerivAt.comp t ((hasDerivAt_id t).const_add a)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint2, add_zero]
  rw [intervalIntegral.integral_sub hint1 hint2, intervalIntegral.integral_const, sub_zero,
    smul_eq_mul, hftc]

private lemma abs_intervalIntegral_abs_sub_le (s : ℝ) :
    |∫ t in (0 : ℝ)..s, (|s - t|)| = s ^ 2 / 2 := by
  have hcomp : (∫ t in (0 : ℝ)..s, (|s - t|)) = ∫ u in (0 : ℝ)..s, (|u|) := by
    simpa only [sub_zero, sub_self] using
      intervalIntegral.integral_comp_sub_left (fun u : ℝ ↦ |u|) s (a := 0) (b := s)
  rw [hcomp]
  rcases le_total 0 s with hs | hs
  · have hint : ∫ u in (0 : ℝ)..s, (|u|) = ∫ u in (0 : ℝ)..s, u :=
      intervalIntegral.integral_congr fun u hu ↦ by
        rw [Set.uIcc_of_le hs] at hu
        exact abs_of_nonneg hu.1
    rw [hint, integral_id, zero_pow two_ne_zero, sub_zero, abs_of_nonneg (by positivity)]
  · have hswap : (∫ u in (0 : ℝ)..s, (|u|)) = -∫ u in s..0, (|u|) :=
      intervalIntegral.integral_symm s 0
    have hint : ∫ u in s..0, (|u|) = ∫ u in s..0, (-u) :=
      intervalIntegral.integral_congr fun u hu ↦ by
        rw [Set.uIcc_of_le hs] at hu
        exact abs_of_nonpos hu.2
    rw [hswap, hint, intervalIntegral.integral_neg, integral_id, zero_pow two_ne_zero, zero_sub,
      neg_neg, neg_div, abs_neg, abs_of_nonneg (by positivity)]

private lemma abs_intervalIntegral_le_mul_sq_half {F : ℝ → ℝ} (hF_cont : Continuous F)
    {s C : ℝ} (hC : 0 ≤ C) (hF : ∀ t ∈ Set.uIcc (0 : ℝ) s, |F t| ≤ C * |s - t|) :
    |∫ t in (0 : ℝ)..s, F t| ≤ C * (s ^ 2 / 2) := by
  have hnorm := intervalIntegral.norm_integral_le_abs_integral_norm
    (μ := volume) (f := F) (a := (0 : ℝ)) (b := s)
  rw [Real.norm_eq_abs] at hnorm
  have h_abs_int : |∫ t in (0 : ℝ)..s, ‖F t‖| ≤ |∫ t in (0 : ℝ)..s, C * (|s - t|)| := by
    have hC_cont : Continuous fun t : ℝ ↦ C * |s - t| :=
      continuous_const.mul (continuous_abs.comp (continuous_const.sub continuous_id))
    rcases le_total 0 s with hs0 | hs0
    · have h1 : 0 ≤ ∫ t in (0 : ℝ)..s, ‖F t‖ :=
        intervalIntegral.integral_nonneg hs0 fun _ _ ↦ norm_nonneg _
      have h2 : 0 ≤ ∫ t in (0 : ℝ)..s, C * |s - t| :=
        intervalIntegral.integral_nonneg hs0 fun _ _ ↦ mul_nonneg hC (abs_nonneg _)
      rw [abs_of_nonneg h1, abs_of_nonneg h2]
      exact intervalIntegral.integral_mono_on hs0
        (hF_cont.norm.intervalIntegrable 0 s) (hC_cont.intervalIntegrable 0 s)
        fun t ht ↦ by rw [Real.norm_eq_abs]; exact hF t (Set.uIcc_of_le hs0 ▸ ht)
    · rw [intervalIntegral.integral_symm s 0,
        intervalIntegral.integral_symm s 0 (f := fun t ↦ C * |s - t|), abs_neg, abs_neg]
      have h1 : 0 ≤ ∫ t in s..0, ‖F t‖ :=
        intervalIntegral.integral_nonneg hs0 fun _ _ ↦ norm_nonneg _
      have h2 : 0 ≤ ∫ t in s..0, C * |s - t| :=
        intervalIntegral.integral_nonneg hs0 fun _ _ ↦ mul_nonneg hC (abs_nonneg _)
      rw [abs_of_nonneg h1, abs_of_nonneg h2]
      exact intervalIntegral.integral_mono_on hs0
        (hF_cont.norm.intervalIntegrable s 0) (hC_cont.intervalIntegrable s 0)
        fun t ht ↦ by rw [Real.norm_eq_abs]; exact hF t (Set.uIcc_of_ge hs0 ▸ ht)
  have hfactor : |∫ t in (0 : ℝ)..s, C * (|s - t|)| = C * (s ^ 2 / 2) := by
    rw [intervalIntegral.integral_const_mul, abs_mul, abs_of_nonneg hC,
      abs_intervalIntegral_abs_sub_le]
  exact hnorm.trans (h_abs_int.trans_eq hfactor)

private lemma closedNeighborFinset_card_le {V : Type*} [Fintype V]
    {G : SimpleGraph V} {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k) (i : V) :
    let _ := Classical.propDecidable
    (insert i (G.neighborFinset i)).card ≤ k := by
  intro _
  have hi_not : i ∉ G.neighborFinset i := by simp
  have hnc : (G.neighborFinset i).card < k := by
    have heq : (G.neighborFinset i : Set V) = G.neighborSet i := by ext j; simp
    rw [← Set.ncard_coe_finset, heq]
    exact hdeg i
  rw [Finset.card_insert_of_notMem hi_not]
  exact Nat.succ_le_of_lt hnc

private lemma abs_integral_mul_le_sqrt_mul {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B : Ω → ℝ} (hA : MemLp A 2 P) (hB : MemLp B 2 P) :
    (∫ ω, A ω * B ω ∂P) ^ 2 ≤ (∫ ω, A ω ^ 2 ∂P) * (∫ ω, B ω ^ 2 ∂P) := by
  set a : ℝ := ∫ ω, A ω ^ 2 ∂P
  set b : ℝ := ∫ ω, A ω * B ω ∂P
  set c : ℝ := ∫ ω, B ω ^ 2 ∂P
  have ha_nn : 0 ≤ a := integral_nonneg fun _ ↦ sq_nonneg _
  have hc_nn : 0 ≤ c := integral_nonneg fun _ ↦ sq_nonneg _
  have hA2 : Integrable (fun ω ↦ A ω ^ 2) P := hA.integrable_sq
  have hB2 : Integrable (fun ω ↦ B ω ^ 2) P := hB.integrable_sq
  have hAB : Integrable (fun ω ↦ A ω * B ω) P := hA.integrable_mul hB
  rcases eq_or_lt_of_le ha_nn with ha0 | ha_pos
  · have hae0 : ∀ᵐ ω ∂P, A ω ^ 2 = 0 := (integral_eq_zero_iff_of_nonneg
      (fun _ ↦ sq_nonneg _) hA2).mp ha0.symm
    have hAB0 : b = 0 := integral_eq_zero_of_ae (hae0.mono fun ω hω ↦ by
      change A ω * B ω = 0; rw [sq_eq_zero_iff.mp hω, zero_mul])
    simp [hAB0, ← ha0]
  · have hquad : 0 ≤ ∫ ω, (a * B ω - b * A ω) ^ 2 ∂P := integral_nonneg fun _ ↦ sq_nonneg _
    have hexp : ∫ ω, (a * B ω - b * A ω) ^ 2 ∂P =
        a ^ 2 * c - 2 * a * b * b + b ^ 2 * a := by
      have hid : (fun ω ↦ (a * B ω - b * A ω) ^ 2) =
          fun ω ↦ a ^ 2 * B ω ^ 2 - (2 * a * b) * (A ω * B ω) + b ^ 2 * A ω ^ 2 := by
        ext ω; ring
      rw [hid,
        integral_add (f := fun ω ↦ a ^ 2 * B ω ^ 2 - (2 * a * b) * (A ω * B ω))
          (g := fun ω ↦ b ^ 2 * A ω ^ 2) ((hB2.const_mul _).sub (hAB.const_mul _))
          (hA2.const_mul _),
        integral_sub (f := fun ω ↦ a ^ 2 * B ω ^ 2) (g := fun ω ↦ (2 * a * b) * (A ω * B ω))
          (hB2.const_mul _) (hAB.const_mul _),
        integral_const_mul, integral_const_mul, integral_const_mul]
    rw [hexp] at hquad
    have hfac : a * (a * c - b ^ 2) ≥ 0 := by linarith
    exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hfac ha_pos)

private lemma abs_covariance_le_mul_of_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {A B : Ω → ℝ} {M : ℝ}
    (hAm : Measurable A) (hBm : Measurable B)
    (hAb : ∀ᵐ ω ∂P, |A ω| ≤ M) (hBb : ∀ᵐ ω ∂P, |B ω| ≤ M) :
    |cov[A, B; P]| ≤ M ^ 2 := by
  have hM0 : 0 ≤ M := by
    have he : ∀ᵐ ω ∂P, 0 ≤ M := hAb.mono fun _ h ↦ (abs_nonneg _).trans h
    by_contra hneg
    have hu : {ω | ¬ 0 ≤ M} = Set.univ := Set.ext (α := Ω) fun _ ↦ by simp [hneg]
    have h0 := ae_iff.mp he
    rw [hu, measure_univ] at h0
    exact one_ne_zero h0
  have hLp : ∀ {F : Ω → ℝ}, Measurable F → (∀ᵐ ω ∂P, |F ω| ≤ M) → MemLp F 2 P :=
    fun {F} hFm hFb ↦ MemLp.of_bound hFm.aestronglyMeasurable M
      (hFb.mono fun ω hω ↦ by simpa [Real.norm_eq_abs] using hω)
  have hvar_le : ∀ {F : Ω → ℝ}, Measurable F → (∀ᵐ ω ∂P, |F ω| ≤ M) →
      ∫ ω, (F ω - ∫ ω', F ω' ∂P) ^ 2 ∂P ≤ M ^ 2 := fun {F} hFm hFb ↦ by
    rw [← variance_eq_integral hFm.aemeasurable]
    refine (variance_le_expectation_sq hFm.aestronglyMeasurable).trans ?_
    have h1 : ∫ ω, F ω ^ 2 ∂P ≤ ∫ _ : Ω, M ^ 2 ∂P :=
      integral_mono_ae (hLp hFm hFb).integrable_sq (integrable_const _)
        (hFb.mono fun ω hω ↦ by
          dsimp only; rw [← sq_abs (F ω)]
          exact sq_le_sq' (by linarith [abs_nonneg (F ω)]) hω)
    simpa using h1
  have hA0 : MemLp (fun ω ↦ A ω - ∫ ω', A ω' ∂P) 2 P := (hLp hAm hAb).sub (memLp_const _)
  have hB0 : MemLp (fun ω ↦ B ω - ∫ ω', B ω' ∂P) 2 P := (hLp hBm hBb).sub (memLp_const _)
  have hcov_eq : cov[A, B; P] = ∫ ω, (A ω - ∫ ω', A ω' ∂P) * (B ω - ∫ ω', B ω' ∂P) ∂P := by
    have hAi : Integrable A P := (hLp hAm hAb).integrable (by norm_num)
    have hBi : Integrable B P := (hLp hBm hBb).integrable (by norm_num)
    rw [← covariance_sub_const_left hAi (∫ ω', A ω' ∂P),
      ← covariance_sub_const_right hBi (∫ ω', B ω' ∂P),
      covariance_eq_sub hA0 hB0,
      integral_sub hAi (integrable_const _),
      integral_sub hBi (integrable_const _)]
    simp [integral_const]
  have hprod : (∫ ω, (A ω - ∫ ω', A ω' ∂P) ^ 2 ∂P) *
      (∫ ω, (B ω - ∫ ω', B ω' ∂P) ^ 2 ∂P) ≤ (M ^ 2) ^ 2 :=
    (mul_le_mul (hvar_le hAm hAb) (hvar_le hBm hBb)
      (integral_nonneg fun _ ↦ sq_nonneg _) (sq_nonneg M)).trans_eq (pow_two (M ^ 2)).symm
  rw [hcov_eq]
  exact abs_le_of_sq_le_sq ((abs_integral_mul_le_sqrt_mul hA0 hB0).trans hprod) (sq_nonneg M)

private lemma rinott_pos_params
    {V Ω : Type*} [Fintype V] [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : SimpleGraph V} {X : V → Ω → ℝ}
    (hG : IsStrongDependencyGraph G X P)
    {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k)
    {B : ℝ} (hB : ∀ i : V, ∀ᵐ ω ∂P, |X i ω - ∫ ω', X i ω' ∂P| ≤ B)
    (hmean : ∫ ω, (∑ i : V, X i ω) ∂P = 0)
    (hvar : variance (fun ω ↦ ∑ i : V, X i ω) P = 1) :
    1 ≤ Fintype.card V ∧ 1 ≤ k ∧ 0 < B := by
  have hV_ne : Nonempty V := by
    by_contra hEmpty
    have : IsEmpty V := not_nonempty_iff.mp hEmpty
    simp only [Finset.univ_eq_empty, Finset.sum_empty] at hvar
    change variance (0 : Ω → ℝ) P = 1 at hvar
    rw [variance_zero] at hvar
    exact zero_ne_one hvar
  have hn : 1 ≤ Fintype.card V := Fintype.card_pos
  obtain ⟨i₀⟩ := hV_ne
  have hk : 1 ≤ k := Nat.succ_le_of_lt (Nat.zero_le _ |>.trans_lt (hdeg i₀))
  have hB0 : 0 ≤ B := by
    have hae : ∀ᵐ ω ∂P, 0 ≤ B := (hB i₀).mono fun _ h ↦ (abs_nonneg _).trans h
    by_contra hneg
    have hu : {ω | ¬ 0 ≤ B} = Set.univ := Set.ext (α := Ω) fun _ ↦ by simp [hneg]
    have h0 := ae_iff.mp hae
    rw [hu, measure_univ] at h0
    exact one_ne_zero h0
  have hBpos : 0 < B := by
    rcases eq_or_lt_of_le hB0 with rfl | hpos
    · have hzero : ∀ i : V, (fun ω ↦ X i ω - ∫ ω', X i ω' ∂P) =ᵐ[P] 0 := fun i ↦
        (hB i).mono fun ω hω ↦ by simpa using hω
      have hX_int : ∀ i : V, Integrable (X i) P := fun i ↦ by
        refine Integrable.of_bound (hG.measurable i).aestronglyMeasurable
          |∫ ω', X i ω' ∂P| ?_
        filter_upwards [hzero i] with ω hω
        rw [Real.norm_eq_abs, sub_eq_zero.mp hω]
      have hsum_int : (∑ i : V, ∫ ω', X i ω' ∂P) = 0 := by
        rw [← integral_finsetSum _ fun i _ ↦ hX_int i]
        simpa using hmean
      have hsum_ae : (fun ω ↦ ∑ i : V, X i ω) =ᵐ[P] 0 := by
        have hae_all : ∀ᵐ ω ∂P, ∀ i : V, X i ω - ∫ ω', X i ω' ∂P = 0 :=
          ae_all_iff.mpr hzero
        filter_upwards [hae_all] with ω hω
        change ∑ i : V, X i ω = 0
        calc ∑ i : V, X i ω
            = ∑ i : V, ((X i ω - ∫ ω', X i ω' ∂P) + ∫ ω', X i ω' ∂P) :=
              Finset.sum_congr rfl fun i _ ↦ by ring
          _ = (∑ i : V, (X i ω - ∫ ω', X i ω' ∂P)) + ∑ i : V, ∫ ω', X i ω' ∂P :=
              Finset.sum_add_distrib
          _ = 0 := by simp [hω, hsum_int]
      have hv0 : variance (fun ω ↦ ∑ i : V, X i ω) P = 0 := by
        rw [variance_congr hsum_ae]
        simp
      linarith
    · exact hpos
  exact ⟨hn, hk, hBpos⟩

private lemma rinott_nkB2_ge_one
    {V Ω : Type*} [Fintype V] [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : SimpleGraph V} {X : V → Ω → ℝ}
    (hG : IsStrongDependencyGraph G X P)
    {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k)
    {B : ℝ} (hB : ∀ i : V, ∀ᵐ ω ∂P, |X i ω - ∫ ω', X i ω' ∂P| ≤ B)
    (hmean : ∫ ω, (∑ i : V, X i ω) ∂P = 0)
    (hvar : variance (fun ω ↦ ∑ i : V, X i ω) P = 1) :
    1 ≤ (Fintype.card V : ℝ) * (k : ℝ) * B ^ 2 := by
  classical
  have ⟨_, _, hB_pos⟩ := rinott_pos_params hG hdeg hB hmean hvar
  let Xtilde : V → Ω → ℝ := fun i ω ↦ X i ω - ∫ ω', X i ω' ∂P
  have hXtilde_meas : ∀ i, Measurable (Xtilde i) := fun i ↦ (hG.measurable i).sub_const _
  have hXtilde_Lp : ∀ i, MemLp (Xtilde i) 2 P := fun i ↦
    MemLp.of_bound (hXtilde_meas i).aestronglyMeasurable B
      ((hB i).mono fun ω hω ↦ by simpa [Real.norm_eq_abs] using hω)
  have hXtilde_int : ∀ i, Integrable (Xtilde i) P := fun i ↦
    (hXtilde_Lp i).integrable (by norm_num)
  have hX_int : ∀ i, Integrable (X i) P := fun i ↦ by
    have : X i = fun ω ↦ Xtilde i ω + ∫ ω', X i ω' ∂P := funext fun ω ↦ by simp [Xtilde]
    rw [this]
    exact (hXtilde_int i).add (integrable_const _)
  have hsum_mean : ∑ i : V, ∫ ω', X i ω' ∂P = 0 := by
    rw [← integral_finsetSum _ fun i _ ↦ hX_int i]
    simpa using hmean
  have hW_eq : (fun ω ↦ ∑ i : V, Xtilde i ω) = fun ω ↦ ∑ i : V, X i ω := by
    ext ω
    simp [Xtilde, Finset.sum_sub_distrib, hsum_mean]
  have hXtilde_mean : ∀ i, ∫ ω, Xtilde i ω ∂P = 0 := fun i ↦ by
    simp [Xtilde, integral_sub (hX_int i) (integrable_const _)]
  have hG_tilde : IsStrongDependencyGraph G Xtilde P :=
    hG.comp (φ := fun i x ↦ x - ∫ ω', X i ω' ∂P) (fun i ↦ measurable_id.sub_const _)
  let N : V → Finset V := fun i ↦ insert i (G.neighborFinset i)
  have hN_card : ∀ i, (N i).card ≤ k := fun i ↦ closedNeighborFinset_card_le hdeg i
  let S : V → Ω → ℝ := fun i ω ↦ ∑ j ∈ N i, Xtilde j ω
  let Wi : V → Ω → ℝ := fun i ω ↦ ∑ m ∈ (Finset.univ \ N i), Xtilde m ω
  have hsplit : ∀ i ω, (∑ j : V, Xtilde j ω) = S i ω + Wi i ω := fun i ω ↦ by
    simp only [S, Wi]
    exact (Finset.sum_sdiff (Finset.subset_univ (N i))).symm.trans (add_comm _ _)
  have hW_meas : Measurable (fun ω ↦ ∑ i : V, X i ω) :=
    Finset.measurable_sum Finset.univ fun i _ ↦ hG.measurable i
  have hW_sq : ∫ ω, (∑ i : V, Xtilde i ω) ^ 2 ∂P = 1 := by
    have hW_pt : ∀ ω, (∑ i : V, Xtilde i ω) = ∑ i : V, X i ω := congr_fun hW_eq
    simp_rw [hW_pt]
    have hv := variance_eq_integral (μ := P) hW_meas.aemeasurable
    simp only [hmean, sub_zero] at hv
    linarith [hvar]
  have hind_Wi : ∀ i, IndepFun (Xtilde i) (Wi i) P := fun i ↦ by
    let A : Finset V := {i}
    let Bset : Finset V := Finset.univ \ N i
    have hAB : Disjoint A Bset := Finset.disjoint_singleton_left.mpr (by simp [Bset, N])
    have hadj : ∀ a ∈ A, ∀ b ∈ Bset, ¬ G.Adj a b := fun a ha b hb h ↦ by
      rw [Finset.mem_singleton] at ha; subst ha
      exact (Finset.mem_sdiff.mp hb).2 (Finset.mem_insert_of_mem (by simpa using h))
    have hφ : Measurable (fun g : A → ℝ ↦ g ⟨i, Finset.mem_singleton_self i⟩) :=
      measurable_pi_apply _
    have hcomp := (hG_tilde.indepFun_finset hAB hadj).comp
      (φ := fun g : A → ℝ ↦ g ⟨i, Finset.mem_singleton_self i⟩)
      (ψ := fun g : Bset → ℝ ↦ ∑ b : Bset, g b)
      hφ
      (Finset.measurable_sum Finset.univ fun b _ ↦ measurable_pi_apply b)
    have hWi_eq : (fun ω ↦ ∑ b : Bset, Xtilde b.val ω) = Wi i := funext fun ω ↦ by
      simpa [Wi, Bset] using Finset.sum_attach (Finset.univ \ N i) fun b ↦ Xtilde b ω
    exact hWi_eq ▸ hcomp
  have h_eprod_Wi : ∀ i, ∫ ω, Xtilde i ω * Wi i ω ∂P = 0 := fun i ↦ by
    have hWi_int : Integrable (Wi i) P := integrable_finsetSum _ fun m _ ↦ hXtilde_int m
    rw [IndepFun.integral_fun_mul_eq_mul_integral (hind_Wi i)
      (hXtilde_meas i).aestronglyMeasurable hWi_int.aestronglyMeasurable, hXtilde_mean i, zero_mul]
  have hsum_eprod : 1 = ∑ i : V, ∫ ω, Xtilde i ω * S i ω ∂P := by
    rw [← hW_sq]
    have hW_Lp : MemLp (fun ω ↦ ∑ i : V, Xtilde i ω) 2 P :=
      memLp_finsetSum _ fun i _ ↦ hXtilde_Lp i
    have hid : (fun ω ↦ (∑ i : V, Xtilde i ω) ^ 2) =
        fun ω ↦ ∑ i : V, Xtilde i ω * (∑ j : V, Xtilde j ω) := by
      ext ω; rw [sq, Finset.sum_mul]
    rw [hid, integral_finsetSum (f := fun i ω ↦ Xtilde i ω * ∑ j : V, Xtilde j ω) Finset.univ
      fun i _ ↦ (hXtilde_Lp i).integrable_mul hW_Lp]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have hSi_Lp : MemLp (S i) 2 P := memLp_finsetSum _ fun j _ ↦ hXtilde_Lp j
    have hWi_Lp : MemLp (Wi i) 2 P := memLp_finsetSum _ fun m _ ↦ hXtilde_Lp m
    have h_eq : ∫ ω, Xtilde i ω * ∑ j : V, Xtilde j ω ∂P =
        ∫ ω, Xtilde i ω * S i ω + Xtilde i ω * Wi i ω ∂P :=
      congr_arg (integral P) (funext fun ω ↦ by rw [hsplit i ω, mul_add])
    rw [h_eq, integral_add (f := fun ω ↦ Xtilde i ω * S i ω)
      (g := fun ω ↦ Xtilde i ω * Wi i ω) ((hXtilde_Lp i).integrable_mul hSi_Lp)
      ((hXtilde_Lp i).integrable_mul hWi_Lp), h_eprod_Wi i, add_zero]
  have hS_bound : ∀ i, ∀ᵐ ω ∂P, Xtilde i ω * S i ω ≤ (k : ℝ) * B ^ 2 := fun i ↦ by
    have hae : ∀ᵐ ω ∂P, ∀ j : V, |Xtilde j ω| ≤ B := ae_all_iff.mpr hB
    filter_upwards [hae] with ω hω
    have h1 : |Xtilde i ω| ≤ B := hω i
    have h2 : |S i ω| ≤ (k : ℝ) * B := by
      calc |S i ω|
          ≤ ∑ j ∈ N i, |Xtilde j ω| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ _j ∈ N i, B := Finset.sum_le_sum fun j _ ↦ hω j
        _ = ((N i).card : ℝ) * B := by simp
        _ ≤ (k : ℝ) * B := mul_le_mul_of_nonneg_right (by exact_mod_cast hN_card i) hB_pos.le
    calc Xtilde i ω * S i ω
        ≤ |Xtilde i ω * S i ω| := le_abs_self _
      _ = |Xtilde i ω| * |S i ω| := abs_mul _ _
      _ ≤ B * ((k : ℝ) * B) := mul_le_mul h1 h2 (abs_nonneg _) hB_pos.le
      _ = (k : ℝ) * B ^ 2 := by ring
  have hbound : ∑ i : V, ∫ ω, Xtilde i ω * S i ω ∂P ≤ (Fintype.card V : ℝ) * (k : ℝ) * B ^ 2 := by
    calc ∑ i : V, ∫ ω, Xtilde i ω * S i ω ∂P
        ≤ ∑ _i : V, (k : ℝ) * B ^ 2 := by
          refine Finset.sum_le_sum fun i _ ↦ ?_
          have hSi_Lp : MemLp (S i) 2 P := memLp_finsetSum _ fun j _ ↦ hXtilde_Lp j
          simpa using integral_mono_ae ((hXtilde_Lp i).integrable_mul hSi_Lp) (integrable_const _)
            (hS_bound i)
      _ = (Fintype.card V : ℝ) * (k : ℝ) * B ^ 2 := by simp [mul_assoc]
  linarith

private lemma rinott_var_sum_mul_le
    {V Ω : Type*} [Fintype V] [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : SimpleGraph V} {X : V → Ω → ℝ}
    (hG : IsStrongDependencyGraph G X P)
    {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k)
    {B : ℝ} (hB_pos : 0 < B) (hB : ∀ i : V, ∀ᵐ ω ∂P, |X i ω - ∫ ω', X i ω' ∂P| ≤ B) :
    let _ := Classical.propDecidable
    let Xtilde : V → Ω → ℝ := fun i ω ↦ X i ω - ∫ ω', X i ω' ∂P
    let N : V → Finset V := fun i ↦ insert i (G.neighborFinset i)
    let S : V → Ω → ℝ := fun i ω ↦ ∑ j ∈ N i, Xtilde j ω
    variance (fun ω ↦ ∑ i : V, Xtilde i ω * S i ω) P ≤
      4 * (Fintype.card V : ℝ) * (k : ℝ) ^ 3 * B ^ 4 := by
  classical
  intro _ Xtilde N S
  have hXtilde_meas : ∀ i, Measurable (Xtilde i) := fun i ↦ (hG.measurable i).sub_const _
  have hG_tilde : IsStrongDependencyGraph G Xtilde P :=
    hG.comp (φ := fun i x ↦ x - ∫ ω', X i ω' ∂P) (fun i ↦ measurable_id.sub_const _)
  have hN_card : ∀ i, (N i).card ≤ k := fun i ↦ closedNeighborFinset_card_le hdeg i
  have hN_symm : ∀ {a b : V}, b ∈ N a ↔ a ∈ N b := fun {a b} ↦ by
    simp only [N, Finset.mem_insert, SimpleGraph.mem_neighborFinset]
    exact ⟨fun h ↦ h.elim (fun heq ↦ Or.inl heq.symm) fun hadj ↦ Or.inr hadj.symm,
      fun h ↦ h.elim (fun heq ↦ Or.inl heq.symm) fun hadj ↦ Or.inr hadj.symm⟩
  let E : Finset (Σ _ : V, V) := Finset.univ.sigma N
  let Z : (Σ _ : V, V) → Ω → ℝ := fun p ω ↦ Xtilde p.1 ω * Xtilde p.2 ω
  have hsum_eq : (fun ω ↦ ∑ i : V, Xtilde i ω * S i ω) = fun ω ↦ ∑ p ∈ E, Z p ω := by
    ext ω; simp only [E, Z, S, Finset.sum_sigma', Finset.mul_sum]
  have hZ_meas : ∀ p, Measurable (Z p) := fun p ↦ (hXtilde_meas p.1).mul (hXtilde_meas p.2)
  have hZ_bound : ∀ p, ∀ᵐ ω ∂P, |Z p ω| ≤ B ^ 2 := fun p ↦ by
    filter_upwards [hB p.1, hB p.2] with ω h1 h2
    rw [abs_mul, sq]
    exact mul_le_mul h1 h2 (abs_nonneg _) hB_pos.le
  have hZ_Lp : ∀ p, MemLp (Z p) 2 P := fun p ↦
    MemLp.of_bound (hZ_meas p).aestronglyMeasurable (B ^ 2)
      ((hZ_bound p).mono fun ω hω ↦ by simpa [Real.norm_eq_abs] using hω)
  have hvar_expand : variance (fun ω ↦ ∑ p ∈ E, Z p ω) P =
      ∑ p ∈ E, ∑ q ∈ E, cov[Z p, Z q; P] :=
    variance_fun_sum' fun p _ ↦ hZ_Lp p
  rw [hsum_eq, hvar_expand]
  have hcov_zero : ∀ p q : Σ _ : V, V,
      q.1 ∉ N p.1 ∪ N p.2 → q.2 ∉ N p.1 ∪ N p.2 → cov[Z p, Z q; P] = 0 := by
    intro p q hq1 hq2
    let A : Finset V := {p.1, p.2}
    let Bset : Finset V := {q.1, q.2}
    have hAB : Disjoint A Bset := by
      rw [Finset.disjoint_left]
      intro a ha hb
      have ha' : a = p.1 ∨ a = p.2 := by simpa [A] using ha
      have hb' : a = q.1 ∨ a = q.2 := by simpa [Bset] using hb
      rcases ha' with rfl | rfl <;> rcases hb' with h | h
      · exact hq1 (h ▸ Finset.mem_union_left _ (by simp [N]))
      · exact hq2 (h ▸ Finset.mem_union_left _ (by simp [N]))
      · exact hq1 (h ▸ Finset.mem_union_right _ (by simp [N]))
      · exact hq2 (h ▸ Finset.mem_union_right _ (by simp [N]))
    have hadj : ∀ a ∈ A, ∀ b ∈ Bset, ¬ G.Adj a b := fun a ha b hb hadj ↦ by
      have ha' : a = p.1 ∨ a = p.2 := by simpa [A] using ha
      have hb' : b = q.1 ∨ b = q.2 := by simpa [Bset] using hb
      have hbN : b ∈ N a := Finset.mem_insert_of_mem (by simpa using hadj)
      rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl
      · exact hq1 (Finset.mem_union_left _ hbN)
      · exact hq2 (Finset.mem_union_left _ hbN)
      · exact hq1 (Finset.mem_union_right _ hbN)
      · exact hq2 (Finset.mem_union_right _ hbN)
    have hind : IndepFun (Z p) (Z q) P :=
      (hG_tilde.indepFun_finset hAB hadj).comp
        (φ := fun g : A → ℝ ↦ g ⟨p.1, by simp [A]⟩ * g ⟨p.2, by simp [A]⟩)
        (ψ := fun g : Bset → ℝ ↦ g ⟨q.1, by simp [Bset]⟩ * g ⟨q.2, by simp [Bset]⟩)
        ((measurable_pi_apply (⟨p.1, by simp [A]⟩ : A)).mul
          (measurable_pi_apply (⟨p.2, by simp [A]⟩ : A)))
        ((measurable_pi_apply (⟨q.1, by simp [Bset]⟩ : Bset)).mul
          (measurable_pi_apply (⟨q.2, by simp [Bset]⟩ : Bset)))
    exact hind.covariance_eq_zero (hZ_Lp p) (hZ_Lp q)
  have hrow_le : ∀ p ∈ E, ∑ q ∈ E, cov[Z p, Z q; P] ≤ 4 * (k : ℝ) ^ 2 * B ^ 4 := by
    intro p _
    let U : Finset V := N p.1 ∪ N p.2
    let Q₁ : Finset (Σ _ : V, V) := U.sigma N
    let Q₂ : Finset (Σ _ : V, V) := U.biUnion fun j' ↦ (N j').image fun i' ↦ ⟨i', j'⟩
    let Qbad : Finset (Σ _ : V, V) := Q₁ ∪ Q₂
    have hzero_out : ∀ q ∈ E, q ∉ Qbad → cov[Z p, Z q; P] = 0 := fun q hqE hqnot ↦ by
      refine hcov_zero p q ?_ ?_
      · intro hq1
        exact hqnot (Finset.mem_union_left _ (Finset.mem_sigma.mpr
          ⟨hq1, (Finset.mem_sigma.mp hqE).2⟩))
      · intro hq2
        have hj' : q.1 ∈ N q.2 := hN_symm.mp (Finset.mem_sigma.mp hqE).2
        exact hqnot (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
          ⟨q.2, hq2, Finset.mem_image.mpr ⟨q.1, hj', rfl⟩⟩))
    have hsplit_row : ∑ q ∈ E, cov[Z p, Z q; P] =
        ∑ q ∈ E ∩ Qbad, cov[Z p, Z q; P] := by
      have hsub : E ∩ Qbad ⊆ E := Finset.inter_subset_left
      have hsdiff : E \ (E ∩ Qbad) = E \ Qbad := by ext q; simp
      rw [← Finset.sum_sdiff hsub, hsdiff]
      have h0 : ∑ q ∈ E \ Qbad, cov[Z p, Z q; P] = 0 :=
        Finset.sum_eq_zero fun q hq ↦
          hzero_out q (Finset.mem_sdiff.mp hq).1 (Finset.mem_sdiff.mp hq).2
      linarith
    have hU_card : U.card ≤ 2 * k :=
      (Finset.card_union_le _ _).trans (by linarith [hN_card p.1, hN_card p.2])
    have hQ₁_card : Q₁.card ≤ 2 * k ^ 2 := by
      rw [Finset.card_sigma]
      calc ∑ i' ∈ U, (N i').card
          ≤ ∑ _i' ∈ U, k := Finset.sum_le_sum fun i' _ ↦ hN_card i'
        _ = U.card * k := by simp
        _ ≤ (2 * k) * k := Nat.mul_le_mul_right k hU_card
        _ = 2 * k ^ 2 := by ring
    have hQ₂_card : Q₂.card ≤ 2 * k ^ 2 := by
      refine (Finset.card_biUnion_le).trans ?_
      calc ∑ j' ∈ U, ((N j').image fun i' : V ↦ (⟨i', j'⟩ : Σ _ : V, V)).card
          ≤ ∑ j' ∈ U, (N j').card := Finset.sum_le_sum fun j' _ ↦ Finset.card_image_le
        _ ≤ ∑ _j' ∈ U, k := Finset.sum_le_sum fun j' _ ↦ hN_card j'
        _ = U.card * k := by simp
        _ ≤ (2 * k) * k := Nat.mul_le_mul_right k hU_card
        _ = 2 * k ^ 2 := by ring
    have hQbad_card : (E ∩ Qbad).card ≤ 4 * k ^ 2 :=
      (Finset.card_le_card Finset.inter_subset_right).trans
        ((Finset.card_union_le _ _).trans (by linarith [hQ₁_card, hQ₂_card]))
    rw [hsplit_row]
    calc ∑ q ∈ E ∩ Qbad, cov[Z p, Z q; P]
        ≤ ∑ _q ∈ E ∩ Qbad, (B ^ 2) ^ 2 := by
          refine Finset.sum_le_sum fun q _ ↦ (le_abs_self _).trans ?_
          exact abs_covariance_le_mul_of_bound (hZ_meas p) (hZ_meas q) (hZ_bound p) (hZ_bound q)
      _ = ((E ∩ Qbad).card : ℝ) * B ^ 4 := by simp [show (B ^ 2) ^ 2 = B ^ 4 by ring]
      _ ≤ (4 * (k : ℝ) ^ 2) * B ^ 4 := mul_le_mul_of_nonneg_right (by exact_mod_cast hQbad_card)
          (by positivity)
      _ = 4 * (k : ℝ) ^ 2 * B ^ 4 := by ring
  have hE_card : E.card ≤ Fintype.card V * k := by
    rw [Finset.card_sigma]
    calc ∑ i : V, (N i).card
        ≤ ∑ _i : V, k := Finset.sum_le_sum fun i _ ↦ hN_card i
      _ = Fintype.card V * k := by simp
  calc ∑ p ∈ E, ∑ q ∈ E, cov[Z p, Z q; P]
      ≤ ∑ _p ∈ E, (4 * (k : ℝ) ^ 2 * B ^ 4) := Finset.sum_le_sum hrow_le
    _ = (E.card : ℝ) * (4 * (k : ℝ) ^ 2 * B ^ 4) := by simp
    _ ≤ ((Fintype.card V : ℝ) * (k : ℝ)) * (4 * (k : ℝ) ^ 2 * B ^ 4) :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast hE_card) (by positivity)
    _ = 4 * (Fintype.card V : ℝ) * (k : ℝ) ^ 3 * B ^ 4 := by ring

private lemma rinott_ramp_error_bound
    {V Ω : Type*} [Fintype V] [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : SimpleGraph V} {X : V → Ω → ℝ}
    (hG : IsStrongDependencyGraph G X P)
    {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k)
    {B : ℝ} (hB : ∀ i : V, ∀ᵐ ω ∂P, |X i ω - ∫ ω', X i ω' ∂P| ≤ B)
    (hmean : ∫ ω, (∑ i : V, X i ω) ∂P = 0)
    (hvar : variance (fun ω ↦ ∑ i : V, X i ω) P = 1)
    (hkB_lt : (k : ℝ) * B < 1 / 10)
    (z α : ℝ) (hα : 0 < α) :
    let W : Ω → ℝ := fun ω ↦ ∑ i : V, X i ω
    let h := steinRamp z α
    let Δ := sSup (Set.range fun t : ℝ ↦ |P.real {ω | W ω ≤ t} - cdf (gaussianReal 0 1) t|)
    |∫ ω, h (W ω) ∂P - ∫ u, h u ∂gaussianReal 0 1| ≤
      4 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 +
        1.73 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 +
        ((Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 / (2 * α)) *
          ((α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) + 2 * Δ) := by
  classical
  have ⟨hn_pos, hk_pos, hB_pos⟩ := rinott_pos_params hG hdeg hB hmean hvar
  intro W h Δ
  let Xtilde : V → Ω → ℝ := fun i ω ↦ X i ω - ∫ ω', X i ω' ∂P
  have hXtilde_meas : ∀ i, Measurable (Xtilde i) := fun i ↦ (hG.measurable i).sub_const _
  have hXtilde_Lp : ∀ i, MemLp (Xtilde i) 2 P := fun i ↦
    MemLp.of_bound (hXtilde_meas i).aestronglyMeasurable B
      ((hB i).mono fun ω hω ↦ by simpa [Real.norm_eq_abs] using hω)
  have hXtilde_int : ∀ i, Integrable (Xtilde i) P := fun i ↦
    (hXtilde_Lp i).integrable (by norm_num)
  have hX_int : ∀ i, Integrable (X i) P := fun i ↦ by
    have : X i = fun ω ↦ Xtilde i ω + ∫ ω', X i ω' ∂P := funext fun ω ↦ by simp [Xtilde]
    rw [this]; exact (hXtilde_int i).add (integrable_const _)
  have hsum_mean : ∑ i : V, ∫ ω', X i ω' ∂P = 0 := by
    rw [← integral_finsetSum _ fun i _ ↦ hX_int i]; simpa using hmean
  have hW_eq : (fun ω ↦ ∑ i : V, Xtilde i ω) = W := by
    ext ω; simp [W, Xtilde, Finset.sum_sub_distrib, hsum_mean]
  have hW_meas : Measurable W := Finset.measurable_sum Finset.univ fun i _ ↦ hG.measurable i
  have hW_Lp : MemLp W 2 P := hW_eq ▸ memLp_finsetSum _ fun i _ ↦ hXtilde_Lp i
  have hW_int : Integrable W P := hW_Lp.integrable (by norm_num)
  have hEW_abs : ∫ ω, |W ω| ∂P ≤ 1 := by
    have hW2 : ∫ ω, W ω ^ 2 ∂P = 1 := by
      have hv := variance_eq_integral (μ := P) hW_meas.aemeasurable
      simp only [W, hmean, sub_zero] at hv
      linarith [hvar]
    have hcs := abs_integral_mul_le_sqrt_mul (memLp_const (1 : ℝ)) hW_Lp.norm
    have hsq1 : (∫ ω, |W ω| ∂P) ^ 2 ≤ 1 := by simpa [hW2] using hcs
    nlinarith [integral_nonneg (μ := P) fun ω ↦ abs_nonneg (W ω)]
  have hXtilde_mean : ∀ i, ∫ ω, Xtilde i ω ∂P = 0 := fun i ↦ by
    simp [Xtilde, integral_sub (hX_int i) (integrable_const _)]
  have hG_tilde : IsStrongDependencyGraph G Xtilde P :=
    hG.comp (φ := fun i x ↦ x - ∫ ω', X i ω' ∂P) (fun i ↦ measurable_id.sub_const _)
  let N : V → Finset V := fun i ↦ insert i (G.neighborFinset i)
  have hN_card : ∀ i, (N i).card ≤ k := fun i ↦ closedNeighborFinset_card_le hdeg i
  let S : V → Ω → ℝ := fun i ω ↦ ∑ j ∈ N i, Xtilde j ω
  let Wi : V → Ω → ℝ := fun i ω ↦ ∑ m ∈ (Finset.univ \ N i), Xtilde m ω
  have hsplit : ∀ i ω, W ω = Wi i ω + S i ω := fun i ω ↦ by
    rw [← hW_eq]; exact (Finset.sum_sdiff (Finset.subset_univ (N i))).symm
  have hS_meas : ∀ i, Measurable (S i) := fun i ↦
    Finset.measurable_sum _ fun j _ ↦ hXtilde_meas j
  have hWi_meas : ∀ i, Measurable (Wi i) := fun i ↦
    Finset.measurable_sum _ fun m _ ↦ hXtilde_meas m
  have hS_Lp : ∀ i, MemLp (S i) 2 P := fun i ↦ memLp_finsetSum _ fun j _ ↦ hXtilde_Lp j
  have hind_Wi : ∀ i, IndepFun (Xtilde i) (Wi i) P := fun i ↦ by
    let A : Finset V := {i}
    let Bset : Finset V := Finset.univ \ N i
    have hAB : Disjoint A Bset := Finset.disjoint_singleton_left.mpr (by simp [Bset, N])
    have hadj : ∀ a ∈ A, ∀ b ∈ Bset, ¬ G.Adj a b := fun a ha b hb h_adj ↦ by
      rw [Finset.mem_singleton] at ha; subst ha
      exact (Finset.mem_sdiff.mp hb).2 (Finset.mem_insert_of_mem (by simpa using h_adj))
    have hφ : Measurable (fun g : A → ℝ ↦ g ⟨i, Finset.mem_singleton_self i⟩) :=
      measurable_pi_apply _
    have hcomp := (hG_tilde.indepFun_finset hAB hadj).comp
      (φ := fun g : A → ℝ ↦ g ⟨i, Finset.mem_singleton_self i⟩)
      (ψ := fun g : Bset → ℝ ↦ ∑ b : Bset, g b)
      hφ
      (Finset.measurable_sum Finset.univ fun b _ ↦ measurable_pi_apply b)
    have hWi_eq : (fun ω ↦ ∑ b : Bset, Xtilde b.val ω) = Wi i := funext fun ω ↦ by
      simpa [Wi, Bset] using Finset.sum_attach (Finset.univ \ N i) fun b ↦ Xtilde b ω
    exact hWi_eq ▸ hcomp
  let f : ℝ → ℝ := normalSteinSol h
  have hf_lip : LipschitzWith (NNReal.mk α⁻¹ (inv_nonneg.mpr hα.le)) h :=
    lipschitzWith_steinRamp z hα
  have hf_c1 : ContDiff ℝ 1 f := contDiff_one_normalSteinSol_of_lipschitzWith hf_lip
  have hf_cont : Continuous f := hf_c1.continuous
  have hfd_cont : Continuous (deriv f) := hf_c1.continuous_deriv le_rfl
  have hf_ode : ∀ x, deriv f x - x * f x = h x - ∫ u, h u ∂gaussianReal 0 1 := fun x ↦ by
    simpa only [normalSteinOp_apply] using normalSteinOp_normalSteinSol_of_lipschitzWith hf_lip x
  have hf_bdd : ∀ x, |f x| ≤ Real.sqrt (Real.pi / 2) := fun x ↦ by
    simpa only [sub_zero, mul_one] using
      abs_normalSteinSol_le_of_mem_Icc hf_lip.continuous (steinRamp_mem_Icc z α) x
  have hfd_bdd : ∀ x, |deriv f x| ≤ 2 := fun x ↦ by
    simpa only [sub_zero, mul_one] using
      abs_deriv_normalSteinSol_le_of_mem_Icc hf_lip.continuous (steinRamp_mem_Icc z α) x
  have hfh_int : Integrable (fun ω ↦ h (W ω)) P :=
    Integrable.of_bound (hf_lip.continuous.measurable.comp hW_meas).aestronglyMeasurable 1
      (ae_of_all _ fun ω ↦ by
        rw [Real.norm_eq_abs, abs_of_nonneg (steinRamp_mem_Icc z α _).1]
        exact (steinRamp_mem_Icc z α _).2)
  have hfdW_int : Integrable (fun ω ↦ deriv f (W ω)) P :=
    Integrable.of_bound (hfd_cont.measurable.comp hW_meas).aestronglyMeasurable 2
      (ae_of_all _ fun ω ↦ by rw [Real.norm_eq_abs]; exact hfd_bdd (W ω))
  have hWfW_int : Integrable (fun ω ↦ W ω * f (W ω)) P :=
    (hW_int.norm.const_mul (Real.sqrt (Real.pi / 2))).mono'
      ((hW_meas.mul (hf_cont.measurable.comp hW_meas)).aestronglyMeasurable)
      (ae_of_all _ fun ω ↦ by
        rw [Real.norm_eq_abs, abs_mul, mul_comm]
        exact mul_le_mul_of_nonneg_right (hf_bdd (W ω)) (abs_nonneg _))
  have h_stein_eq : ∫ ω, h (W ω) ∂P - ∫ u, h u ∂gaussianReal 0 1 =
      ∫ ω, deriv f (W ω) ∂P - ∫ ω, W ω * f (W ω) ∂P := by
    have h1 : ∫ ω, (h (W ω) - ∫ u, h u ∂gaussianReal 0 1) ∂P =
        ∫ ω, h (W ω) ∂P - ∫ u, h u ∂gaussianReal 0 1 := by
      rw [integral_sub hfh_int (integrable_const _), integral_const, probReal_univ, one_smul]
    rw [← h1, ← integral_sub hfdW_int hWfW_int]
    exact integral_congr_ae (ae_of_all _ fun ω ↦ (hf_ode (W ω)).symm)
  have hf_Wi_int : ∀ i, Integrable (fun ω ↦ Xtilde i ω * f (Wi i ω)) P := fun i ↦
    ((hXtilde_int i).norm.const_mul (Real.sqrt (Real.pi / 2))).mono'
      (((hXtilde_meas i).mul (hf_cont.measurable.comp (hWi_meas i))).aestronglyMeasurable)
      (ae_of_all _ fun ω ↦ by
        rw [Real.norm_eq_abs, abs_mul, mul_comm]
        exact mul_le_mul_of_nonneg_right (hf_bdd _) (abs_nonneg _))
  have hf_W_int : ∀ i, Integrable (fun ω ↦ Xtilde i ω * f (W ω)) P := fun i ↦
    ((hXtilde_int i).norm.const_mul (Real.sqrt (Real.pi / 2))).mono'
      (((hXtilde_meas i).mul (hf_cont.measurable.comp hW_meas)).aestronglyMeasurable)
      (ae_of_all _ fun ω ↦ by
        rw [Real.norm_eq_abs, abs_mul, mul_comm]
        exact mul_le_mul_of_nonneg_right (hf_bdd _) (abs_nonneg _))
  have hf_diff_int : ∀ i, Integrable (fun ω ↦ Xtilde i ω * (f (W ω) - f (Wi i ω))) P := fun i ↦
    ((hf_W_int i).sub (hf_Wi_int i)).congr (ae_of_all _ fun ω ↦ by
      dsimp only [Pi.sub_apply]; ring)
  have hWi_zero : ∀ i, ∫ ω, Xtilde i ω * f (Wi i ω) ∂P = 0 := fun i ↦ by
    have hind : IndepFun (Xtilde i) (fun ω ↦ f (Wi i ω)) P :=
      (hind_Wi i).comp measurable_id hf_cont.measurable
    have hfi : Integrable (fun ω ↦ f (Wi i ω)) P :=
      Integrable.of_bound (hf_cont.measurable.comp (hWi_meas i)).aestronglyMeasurable
        (Real.sqrt (Real.pi / 2))
        (ae_of_all _ fun ω ↦ by rw [Real.norm_eq_abs]; exact hf_bdd _)
    rw [IndepFun.integral_fun_mul_eq_mul_integral hind (hXtilde_meas i).aestronglyMeasurable
      hfi.aestronglyMeasurable, hXtilde_mean i, zero_mul]
  have hWfW_expand : ∫ ω, W ω * f (W ω) ∂P =
      ∑ i : V, ∫ ω, Xtilde i ω * (f (W ω) - f (Wi i ω)) ∂P := by
    have hpt : (fun ω ↦ W ω * f (W ω)) = fun ω ↦ ∑ i : V, Xtilde i ω * f (W ω) := by
      ext ω; rw [← hW_eq, Finset.sum_mul]
    rw [hpt, integral_finsetSum Finset.univ fun i _ ↦ hf_W_int i]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have hsub : (fun ω ↦ Xtilde i ω * (f (W ω) - f (Wi i ω))) =
        fun ω ↦ Xtilde i ω * f (W ω) - Xtilde i ω * f (Wi i ω) := by ext ω; ring
    rw [hsub, integral_sub (hf_W_int i) (hf_Wi_int i), hWi_zero i, sub_zero]
  let remF : V → Ω → ℝ := fun i ω ↦
    Xtilde i ω * ∫ t in (0 : ℝ)..S i ω, (deriv f (W ω) - deriv f (Wi i ω + t))
  have hremF_eq : ∀ i ω, remF i ω =
      Xtilde i ω * S i ω * deriv f (W ω) - Xtilde i ω * (f (W ω) - f (Wi i ω)) := fun i ω ↦ by
    dsimp only [remF]
    have h := intervalIntegral_deriv_eq hf_c1 (Wi i ω) (S i ω)
    rw [← hsplit i ω] at h
    rw [h]; ring
  have hXfdW_int : ∀ i, Integrable (fun ω ↦ Xtilde i ω * S i ω * deriv f (W ω)) P := fun i ↦
    (((hXtilde_Lp i).integrable_mul (hS_Lp i)).norm.const_mul 2).mono'
      ((((hXtilde_meas i).mul (hS_meas i)).mul
        (hfd_cont.measurable.comp hW_meas)).aestronglyMeasurable)
      (ae_of_all _ fun ω ↦ by
        rw [Real.norm_eq_abs, abs_mul, mul_comm]
        exact mul_le_mul_of_nonneg_right (hfd_bdd _) (abs_nonneg _))
  have h_decomp : ∫ ω, deriv f (W ω) ∂P - ∫ ω, W ω * f (W ω) ∂P =
      ∫ ω, (1 - ∑ i : V, Xtilde i ω * S i ω) * deriv f (W ω) ∂P +
        ∑ i : V, ∫ ω, remF i ω ∂P := by
    have h1 : (fun ω ↦ (1 - ∑ i : V, Xtilde i ω * S i ω) * deriv f (W ω)) =
        fun ω ↦ deriv f (W ω) - ∑ i : V, Xtilde i ω * S i ω * deriv f (W ω) := by
      ext ω; rw [sub_mul, one_mul, Finset.sum_mul]
    rw [h1, integral_sub hfdW_int (integrable_finsetSum _ fun i _ ↦ hXfdW_int i),
      integral_finsetSum Finset.univ (fun i _ ↦ hXfdW_int i), hWfW_expand]
    have h2 : ∑ i : V, ∫ ω, remF i ω ∂P =
        ∑ i : V, ((∫ ω, Xtilde i ω * S i ω * deriv f (W ω) ∂P) -
          ∫ ω, Xtilde i ω * (f (W ω) - f (Wi i ω)) ∂P) := by
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [funext (hremF_eq i), integral_sub (hXfdW_int i) (hf_diff_int i)]
    rw [h2, Finset.sum_sub_distrib]
    ring
  have h_var_term : |∫ ω, (1 - ∑ i : V, Xtilde i ω * S i ω) * deriv f (W ω) ∂P| ≤
      4 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 := by
    let Ysum : Ω → ℝ := fun ω ↦ ∑ i : V, Xtilde i ω * S i ω
    have hY_meas : Measurable Ysum :=
      Finset.measurable_sum _ fun i _ ↦ (hXtilde_meas i).mul (hS_meas i)
    have hY_Lp : MemLp Ysum 2 P :=
      memLp_finsetSum _ fun i _ ↦
        MemLp.of_bound ((hXtilde_meas i).mul (hS_meas i)).aestronglyMeasurable ((k : ℝ) * B ^ 2)
          (by
            have hae : ∀ᵐ ω ∂P, ∀ j : V, |Xtilde j ω| ≤ B := ae_all_iff.mpr hB
            filter_upwards [hae] with ω hω
            rw [Real.norm_eq_abs, abs_mul]
            have hS : |S i ω| ≤ (k : ℝ) * B :=
              (Finset.abs_sum_le_sum_abs _ _).trans
                ((Finset.sum_le_sum fun j _ ↦ hω j).trans (by
                  simp only [Finset.sum_const, nsmul_eq_mul]
                  exact mul_le_mul_of_nonneg_right (by exact_mod_cast hN_card i) hB_pos.le))
            calc |Xtilde i ω| * |S i ω|
                ≤ B * ((k : ℝ) * B) := mul_le_mul (hω i) hS (abs_nonneg _) hB_pos.le
              _ = (k : ℝ) * B ^ 2 := by ring)
    have hY_mean : ∫ ω, Ysum ω ∂P = 1 := by
      have h_eprod_Wi : ∀ i, ∫ ω, Xtilde i ω * Wi i ω ∂P = 0 := fun i ↦ by
        have hWi_int : Integrable (Wi i) P := integrable_finsetSum _ fun m _ ↦ hXtilde_int m
        rw [IndepFun.integral_fun_mul_eq_mul_integral (hind_Wi i)
          (hXtilde_meas i).aestronglyMeasurable hWi_int.aestronglyMeasurable,
          hXtilde_mean i, zero_mul]
      have hW_sq : ∫ ω, W ω ^ 2 ∂P = 1 := by
        have hv := variance_eq_integral (μ := P) hW_meas.aemeasurable
        simp only [W, hmean, sub_zero] at hv
        linarith [hvar]
      have hid : (fun ω ↦ W ω ^ 2) = fun ω ↦ ∑ i : V, Xtilde i ω * (S i ω + Wi i ω) := by
        ext ω; rw [sq, ← hW_eq, Finset.sum_mul]
        exact Finset.sum_congr rfl fun i _ ↦ by rw [hW_eq, hsplit i ω, add_comm]
      have hid2 : ∀ i ω, Xtilde i ω * (S i ω + Wi i ω) =
          Xtilde i ω * S i ω + Xtilde i ω * Wi i ω := fun i ω ↦ mul_add _ _ _
      have h_int_Si : ∀ i, Integrable (fun ω ↦ Xtilde i ω * S i ω) P := fun i ↦
        (hXtilde_Lp i).integrable_mul (hS_Lp i)
      have h_int_Wi : ∀ i, Integrable (fun ω ↦ Xtilde i ω * Wi i ω) P := fun i ↦
        (hXtilde_Lp i).integrable_mul (memLp_finsetSum _ fun m _ ↦ hXtilde_Lp m)
      have h_int_sum : ∀ i, Integrable (fun ω ↦ Xtilde i ω * (S i ω + Wi i ω)) P := fun i ↦
        ((h_int_Si i).add (h_int_Wi i)).congr (ae_of_all _ fun ω ↦ (hid2 i ω).symm)
      have hrhs : ∑ i : V, ∫ ω, Xtilde i ω * (S i ω + Wi i ω) ∂P =
          ∑ i : V, ∫ ω, Xtilde i ω * S i ω ∂P := by
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        simp_rw [hid2 i]
        rw [integral_add (f := fun ω ↦ Xtilde i ω * S i ω) (g := fun ω ↦ Xtilde i ω * Wi i ω)
          (h_int_Si i) (h_int_Wi i), h_eprod_Wi i, add_zero]
      rw [← hW_sq, hid, integral_finsetSum Finset.univ (fun i _ ↦ h_int_sum i), hrhs]
      exact integral_finsetSum Finset.univ fun i _ ↦ h_int_Si i
    have hY_int : Integrable Ysum P := hY_Lp.integrable (by norm_num)
    have h1Y_int : Integrable (fun ω ↦ (1 - Ysum ω) * deriv f (W ω)) P :=
      ((integrable_const 1).sub hY_int).norm.const_mul 2 |>.mono'
        ((((measurable_const.sub hY_meas).mul
          (hfd_cont.measurable.comp hW_meas))).aestronglyMeasurable)
        (ae_of_all _ fun ω ↦ by
          rw [Real.norm_eq_abs, abs_mul, mul_comm]
          exact mul_le_mul_of_nonneg_right (hfd_bdd _) (abs_nonneg _))
    have h_abs_int : |∫ ω, (1 - Ysum ω) * deriv f (W ω) ∂P| ≤
        2 * ∫ ω, |1 - Ysum ω| ∂P := by
      calc |∫ ω, (1 - Ysum ω) * deriv f (W ω) ∂P|
          ≤ ∫ ω, |(1 - Ysum ω) * deriv f (W ω)| ∂P := by
            simpa [Real.norm_eq_abs] using
              norm_integral_le_integral_norm (fun ω ↦ (1 - Ysum ω) * deriv f (W ω))
        _ ≤ ∫ ω, 2 * |1 - Ysum ω| ∂P := by
            refine integral_mono h1Y_int.norm (((integrable_const 1).sub hY_int).norm.const_mul 2)
              fun ω ↦ ?_
            rw [abs_mul, mul_comm]
            exact mul_le_mul_of_nonneg_right (hfd_bdd _) (abs_nonneg _)
        _ = 2 * ∫ ω, |1 - Ysum ω| ∂P := integral_const_mul _ _
    have h_l2 : (∫ ω, |1 - Ysum ω| ∂P) ^ 2 ≤ variance Ysum P := by
      have hsub_lp : MemLp (fun ω ↦ |1 - Ysum ω|) 2 P := ((memLp_const 1).sub hY_Lp).norm
      have hcs := abs_integral_mul_le_sqrt_mul (memLp_const (1 : ℝ)) hsub_lp
      have hvar_eq : ∫ ω, |1 - Ysum ω| ^ 2 ∂P = variance Ysum P := by
        rw [variance_eq_integral hY_meas.aemeasurable, hY_mean]
        refine integral_congr_ae (ae_of_all _ fun ω ↦ ?_)
        dsimp only; rw [sq_abs, show (1 - Ysum ω) ^ 2 = (Ysum ω - 1) ^ 2 by ring]
      simpa only [one_mul, one_pow, integral_const, probReal_univ, smul_eq_mul, hvar_eq] using hcs
    have hvar_bound := rinott_var_sum_mul_le hG hdeg hB_pos hB
    change variance Ysum P ≤ 4 * (Fintype.card V : ℝ) * (k : ℝ) ^ 3 * B ^ 4 at hvar_bound
    have h_rhs_sq : (2 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2) ^ 2 =
        4 * (Fintype.card V : ℝ) * (k : ℝ) ^ 3 * B ^ 4 := by
      have hk3 : ((k : ℝ) ^ ((3 : ℝ) / 2)) ^ 2 = (k : ℝ) ^ 3 := by
        rw [← Real.rpow_natCast ((k : ℝ) ^ ((3 : ℝ) / 2)) 2, ← Real.rpow_mul (Nat.cast_nonneg k)]
        norm_num
      calc (2 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2) ^ 2
          = 4 * (Real.sqrt (Fintype.card V : ℝ)) ^ 2 * ((k : ℝ) ^ ((3 : ℝ) / 2)) ^ 2 * B ^ 4 := by
            ring
        _ = 4 * (Fintype.card V : ℝ) * (k : ℝ) ^ 3 * B ^ 4 := by
            rw [Real.sq_sqrt (Nat.cast_nonneg _), hk3]
    have h_l1 : ∫ ω, |1 - Ysum ω| ∂P ≤
        2 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 :=
      le_of_sq_le_sq (h_l2.trans (hvar_bound.trans_eq h_rhs_sq.symm)) (by positivity)
    linarith
  let g : ℝ → ℝ := fun u ↦ u * f u
  have hg_cont : Continuous g := continuous_id.mul hf_cont
  have hgp_bound : ∀ u, |f u + u * deriv f u| ≤ Real.sqrt (Real.pi / 2) + 2 * |u| := fun u ↦ by
    have hu : |u * deriv f u| ≤ 2 * |u| := by
      rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right (hfd_bdd u) (abs_nonneg u)
    linarith [abs_add_le (f u) (u * deriv f u), hf_bdd u, hu]
  have hg_lip_loc : ∀ w s u : ℝ, u ∈ Set.uIcc 0 s → |s| ≤ (k : ℝ) * B →
      |g (w + s) - g (w + u)| ≤ (Real.sqrt (Real.pi / 2) + 2 * |w + s| + 2 * (k : ℝ) * B) *
        |s - u| := by
    intro w s u hu hs_le
    have hdiff : ∀ x, HasDerivAt g (f x + x * deriv f x) x := fun x ↦ by
      have h1 : HasDerivAt g (1 * f x + id x * deriv f x) x :=
        (hasDerivAt_id x).mul (hf_c1.differentiable_one x).hasDerivAt
      exact (show 1 * f x + id x * deriv f x = f x + x * deriv f x by simp) ▸ h1
    have hmv : ∃ c ∈ Set.uIcc (w + u) (w + s),
        |g (w + s) - g (w + u)| = |f c + c * deriv f c| * |(w + s) - (w + u)| := by
      rcases lt_trichotomy (w + u) (w + s) with hlt | heq | hgt
      · obtain ⟨c, hc, hceq⟩ := exists_hasDerivAt_eq_slope g (fun x ↦ f x + x * deriv f x) hlt
          hg_cont.continuousOn (fun x _ ↦ hdiff x)
        have heq_mul : g (w + s) - g (w + u) = (f c + c * deriv f c) * ((w + s) - (w + u)) := by
          rw [eq_div_iff (sub_ne_zero.mpr hlt.ne')] at hceq; linarith
        exact ⟨c, Set.Ioo_subset_Icc_self hc |> fun hsub ↦ Set.uIcc_of_le hlt.le ▸ hsub, by
          rw [heq_mul, abs_mul]⟩
      · rw [heq]
        exact ⟨w + s, Set.left_mem_uIcc, by simp⟩
      · obtain ⟨c, hc, hceq⟩ := exists_hasDerivAt_eq_slope g (fun x ↦ f x + x * deriv f x) hgt
          hg_cont.continuousOn (fun x _ ↦ hdiff x)
        have heq_mul : g (w + u) - g (w + s) = (f c + c * deriv f c) * ((w + u) - (w + s)) := by
          rw [eq_div_iff (sub_ne_zero.mpr hgt.ne')] at hceq; linarith
        refine ⟨c, ?_, ?_⟩
        · rw [Set.uIcc_comm]; exact Set.uIcc_of_le hgt.le ▸ Set.Ioo_subset_Icc_self hc
        · rw [abs_sub_comm (g (w + s)), abs_sub_comm (w + s), heq_mul, abs_mul]
    obtain ⟨c, hc, hc_eq⟩ := hmv
    have hsu_le : |s - u| ≤ |s| := by
      rcases le_total 0 s with hs0 | hs0
      · rw [Set.uIcc_of_le hs0] at hu
        rw [abs_of_nonneg (sub_nonneg.mpr hu.2), abs_of_nonneg hs0]; linarith [hu.1]
      · rw [Set.uIcc_of_ge hs0] at hu
        rw [abs_of_nonpos (sub_nonpos.mpr hu.1), abs_of_nonpos hs0]; linarith [hu.2]
    have hc_dist : |(w + s) - c| ≤ (k : ℝ) * B := by
      have hc1 : |(w + s) - c| ≤ |(w + s) - (w + u)| := by
        rcases le_total (w + u) (w + s) with hle | hle
        · rw [Set.uIcc_of_le hle] at hc
          rw [abs_of_nonneg (sub_nonneg.mpr hc.2), abs_of_nonneg (sub_nonneg.mpr hle)]
          linarith [hc.1]
        · rw [Set.uIcc_comm, Set.uIcc_of_le hle] at hc
          rw [abs_of_nonpos (sub_nonpos.mpr hc.1), abs_of_nonpos (sub_nonpos.mpr hle)]
          linarith [hc.2]
      have hws : |(w + s) - (w + u)| = |s - u| := by congr 1; ring
      exact hc1.trans (hws.symm ▸ (hsu_le.trans hs_le))
    have hc_abs : |c| ≤ |w + s| + (k : ℝ) * B := by
      calc |c| = |(w + s) - ((w + s) - c)| := by ring_nf
        _ ≤ |w + s| + |(w + s) - c| := abs_sub _ _
        _ ≤ |w + s| + (k : ℝ) * B := by linarith [hc_dist]
    rw [hc_eq, show |(w + s) - (w + u)| = |s - u| by congr 1; ring]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    have h1 : |f c + c * deriv f c| ≤ Real.sqrt (Real.pi / 2) + 2 * |c| := hgp_bound c
    linarith [hc_abs]
  let remG : V → Ω → ℝ := fun i ω ↦
    Xtilde i ω * (S i ω * g (W ω) - ((∫ u in (0 : ℝ)..W ω, g u) - ∫ u in (0 : ℝ)..Wi i ω, g u))
  let remH : V → Ω → ℝ := fun i ω ↦
    Xtilde i ω * (S i ω * h (W ω) - ((∫ u in (0 : ℝ)..W ω, h u) - ∫ u in (0 : ℝ)..Wi i ω, h u))
  let μh : ℝ := ∫ u, h u ∂gaussianReal 0 1
  have hrem_split : ∀ i ω, remF i ω = remG i ω + remH i ω := fun i ω ↦ by
    have hf_eq : ∀ u, deriv f u = g u + (h u - μh) := fun u ↦ by
      have := hf_ode u; dsimp only [g, μh]; linarith
    have hG_int := intervalIntegral_sub_eq_of_continuous hg_cont (Wi i ω) (S i ω)
    have hH_int := intervalIntegral_sub_eq_of_continuous hf_lip.continuous (Wi i ω) (S i ω)
    rw [← hsplit i ω] at hG_int hH_int
    have hint1 :
        IntervalIntegrable (fun t : ℝ ↦ g (W ω) - g (Wi i ω + t)) volume 0 (S i ω) :=
      intervalIntegrable_const.sub
        ((hg_cont.comp (continuous_const.add continuous_id)).intervalIntegrable 0 _)
    have hint2 : IntervalIntegrable (fun t : ℝ ↦ h (W ω) - h (Wi i ω + t)) volume 0 (S i ω) :=
      intervalIntegrable_const.sub
        ((hf_lip.continuous.comp (continuous_const.add continuous_id)).intervalIntegrable 0 _)
    have hfun : (fun t : ℝ ↦ deriv f (W ω) - deriv f (Wi i ω + t)) =
        fun t ↦ (g (W ω) - g (Wi i ω + t)) + (h (W ω) - h (Wi i ω + t)) := by
      ext t; rw [hf_eq, hf_eq]; ring
    dsimp only [remF, remG, remH]
    rw [hfun, intervalIntegral.integral_add hint1 hint2, hG_int, hH_int, mul_add]
  have hremG_meas : ∀ i, Measurable (remG i) := fun i ↦ by
    have hint_g : Continuous fun x : ℝ ↦ ∫ u in (0 : ℝ)..x, g u :=
      intervalIntegral.continuous_primitive (fun a b ↦ hg_cont.intervalIntegrable a b) 0
    exact (hXtilde_meas i).mul (((hS_meas i).mul (hg_cont.measurable.comp hW_meas)).sub
      ((hint_g.measurable.comp hW_meas).sub (hint_g.measurable.comp (hWi_meas i))))
  have hremH_meas : ∀ i, Measurable (remH i) := fun i ↦ by
    have hint_h : Continuous fun x : ℝ ↦ ∫ u in (0 : ℝ)..x, h u :=
      intervalIntegral.continuous_primitive (fun a b ↦ hf_lip.continuous.intervalIntegrable a b) 0
    exact (hXtilde_meas i).mul (((hS_meas i).mul (hf_lip.continuous.measurable.comp hW_meas)).sub
      ((hint_h.measurable.comp hW_meas).sub (hint_h.measurable.comp (hWi_meas i))))
  have hae_all : ∀ᵐ ω ∂P, ∀ j : V, |Xtilde j ω| ≤ B := ae_all_iff.mpr hB
  have hremG_bound : ∀ i, ∀ᵐ ω ∂P, |remG i ω| ≤
      (k : ℝ) ^ 2 * B ^ 3 / 2 * (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B) := by
    intro i
    filter_upwards [hae_all] with ω hω
    have hSi_le : |S i ω| ≤ (k : ℝ) * B :=
      (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun j _ ↦ hω j).trans (by
        simp only [Finset.sum_const, nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hN_card i) hB_pos.le))
    have hG_eq := intervalIntegral_sub_eq_of_continuous hg_cont (Wi i ω) (S i ω)
    rw [← hsplit i ω] at hG_eq
    dsimp only [remG]
    rw [← hG_eq, abs_mul]
    have hCg_nn : 0 ≤ Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B := by positivity
    have hint_le : |∫ t in (0 : ℝ)..S i ω, (g (W ω) - g (Wi i ω + t))| ≤
        (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B) * (S i ω ^ 2 / 2) := by
      refine abs_intervalIntegral_le_mul_sq_half
        (continuous_const.sub (hg_cont.comp (continuous_const.add continuous_id)))
        hCg_nn fun t ht ↦ ?_
      change |g (W ω) - g (Wi i ω + t)| ≤ _
      rw [hsplit i ω]
      exact hg_lip_loc (Wi i ω) (S i ω) t ht hSi_le
    have hS2_le : S i ω ^ 2 / 2 ≤ ((k : ℝ) * B) ^ 2 / 2 := by
      have h1 : S i ω ^ 2 ≤ ((k : ℝ) * B) ^ 2 := by
        rw [← sq_abs (S i ω)]; exact sq_le_sq' (by linarith [abs_nonneg (S i ω)]) hSi_le
      linarith
    calc |Xtilde i ω| * |∫ t in (0 : ℝ)..S i ω, (g (W ω) - g (Wi i ω + t))|
        ≤ B * ((Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B) *
            (((k : ℝ) * B) ^ 2 / 2)) :=
          mul_le_mul (hω i) (hint_le.trans (mul_le_mul_of_nonneg_left hS2_le hCg_nn))
            (abs_nonneg _) hB_pos.le
      _ = (k : ℝ) ^ 2 * B ^ 3 / 2 * (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B) := by
          ring
  have hremG_int : ∀ i, Integrable (remG i) P := fun i ↦ by
    have hdom : Integrable (fun ω ↦
        (k : ℝ) ^ 2 * B ^ 3 / 2 * (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B)) P :=
      ((integrable_const _).add (hW_int.norm.const_mul 2) |>.add (integrable_const _)).const_mul _
    exact hdom.mono' (hremG_meas i).aestronglyMeasurable
      ((hremG_bound i).mono fun ω hω ↦ by rw [Real.norm_eq_abs]; exact hω)
  have hsqrt_pi_le : Real.sqrt (Real.pi / 2) < 1.26 := by
    rw [Real.sqrt_lt' (by norm_num)]; linarith [Real.pi_lt_d4]
  have hremG_sum : ∑ i : V, |∫ ω, remG i ω ∂P| ≤
      1.73 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
    have hterm : ∀ i : V, |∫ ω, remG i ω ∂P| ≤
        1.73 * (k : ℝ) ^ 2 * B ^ 3 := fun i ↦ by
      have hdom1 : Integrable (fun ω ↦ Real.sqrt (Real.pi / 2) + 2 * |W ω|) P :=
        (integrable_const _).add (hW_int.abs.const_mul 2)
      have hdom : Integrable (fun ω ↦
          (k : ℝ) ^ 2 * B ^ 3 / 2 * (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B)) P :=
        (hdom1.add (integrable_const _)).const_mul _
      have h1 : |∫ ω, remG i ω ∂P| ≤ ∫ ω, |remG i ω| ∂P := by
        simpa [Real.norm_eq_abs] using norm_integral_le_integral_norm (remG i)
      have h2 : ∫ ω, |remG i ω| ∂P ≤ ∫ ω,
          (k : ℝ) ^ 2 * B ^ 3 / 2 * (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B) ∂P :=
        integral_mono_ae (hremG_int i).norm hdom (hremG_bound i)
      have h3 : ∫ ω, (k : ℝ) ^ 2 * B ^ 3 / 2 *
          (Real.sqrt (Real.pi / 2) + 2 * |W ω| + 2 * (k : ℝ) * B) ∂P =
          (k : ℝ) ^ 2 * B ^ 3 / 2 *
            (Real.sqrt (Real.pi / 2) + 2 * ∫ ω, |W ω| ∂P + 2 * (k : ℝ) * B) := by
        rw [integral_const_mul, integral_add hdom1 (integrable_const _),
          integral_add (integrable_const _) (hW_int.abs.const_mul 2),
          integral_const, integral_const, probReal_univ, one_smul, integral_const_mul]
        simp only [one_smul]
      have h4 : Real.sqrt (Real.pi / 2) + 2 * ∫ ω, |W ω| ∂P + 2 * (k : ℝ) * B ≤ 3.46 := by
        linarith [hsqrt_pi_le, hEW_abs, hkB_lt]
      have h5 : (k : ℝ) ^ 2 * B ^ 3 / 2 * 3.46 = 1.73 * (k : ℝ) ^ 2 * B ^ 3 := by ring
      calc |∫ ω, remG i ω ∂P|
          ≤ (k : ℝ) ^ 2 * B ^ 3 / 2 *
              (Real.sqrt (Real.pi / 2) + 2 * ∫ ω, |W ω| ∂P + 2 * (k : ℝ) * B) :=
            h1.trans (h2.trans_eq h3)
        _ ≤ (k : ℝ) ^ 2 * B ^ 3 / 2 * 3.46 := mul_le_mul_of_nonneg_left h4 (by positivity)
        _ = 1.73 * (k : ℝ) ^ 2 * B ^ 3 := h5
    calc ∑ i : V, |∫ ω, remG i ω ∂P|
        ≤ ∑ _i : V, (1.73 * (k : ℝ) ^ 2 * B ^ 3) := Finset.sum_le_sum fun i _ ↦ hterm i
      _ = 1.73 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by simp; ring
  let evSet : Set ℝ := Set.Ioo (z - 2 * (k : ℝ) * B) (z + α + 2 * (k : ℝ) * B)
  have hevSet_meas : MeasurableSet evSet := measurableSet_Ioo
  have hremH_bound : ∀ i, ∀ᵐ ω ∂P, |remH i ω| ≤
      ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * evSet.indicator (1 : ℝ → ℝ) (W ω) := by
    intro i
    filter_upwards [hae_all] with ω hω
    have hSi_le : |S i ω| ≤ (k : ℝ) * B :=
      (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun j _ ↦ hω j).trans (by
        simp only [Finset.sum_const, nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hN_card i) hB_pos.le))
    have hH_eq := intervalIntegral_sub_eq_of_continuous hf_lip.continuous (Wi i ω) (S i ω)
    rw [← hsplit i ω] at hH_eq
    dsimp only [remH]
    rw [← hH_eq]
    by_cases hmem : W ω ∈ evSet
    · rw [Set.indicator_of_mem hmem, Pi.one_apply, mul_one, abs_mul]
      have hint_le : |∫ t in (0 : ℝ)..S i ω, (h (W ω) - h (Wi i ω + t))| ≤
          α⁻¹ * (S i ω ^ 2 / 2) := by
        refine abs_intervalIntegral_le_mul_sq_half
          (continuous_const.sub (hf_lip.continuous.comp (continuous_const.add continuous_id)))
          (inv_nonneg.mpr hα.le) fun t _ ↦ ?_
        change |h (W ω) - h (Wi i ω + t)| ≤ α⁻¹ * |S i ω - t|
        rw [hsplit i ω]
        simpa [Real.dist_eq, show (Wi i ω + S i ω) - (Wi i ω + t) = S i ω - t by ring] using
          hf_lip.dist_le_mul (Wi i ω + S i ω) (Wi i ω + t)
      have hS2_le : S i ω ^ 2 / 2 ≤ ((k : ℝ) * B) ^ 2 / 2 := by
        have h1 : S i ω ^ 2 ≤ ((k : ℝ) * B) ^ 2 := by
          rw [← sq_abs (S i ω)]
          exact sq_le_sq' (by linarith [abs_nonneg (S i ω)]) hSi_le
        linarith
      calc |Xtilde i ω| * |∫ t in (0 : ℝ)..S i ω, (h (W ω) - h (Wi i ω + t))|
          ≤ B * (α⁻¹ * (((k : ℝ) * B) ^ 2 / 2)) :=
            mul_le_mul (hω i)
              (hint_le.trans (mul_le_mul_of_nonneg_left hS2_le (inv_nonneg.mpr hα.le)))
              (abs_nonneg _) hB_pos.le
        _ = (k : ℝ) ^ 2 * B ^ 3 / (2 * α) := by ring
    · rw [Set.indicator_of_notMem hmem, mul_zero]
      have h_zero : ∫ t in (0 : ℝ)..S i ω, (h (W ω) - h (Wi i ω + t)) = 0 := by
        have hnot : W ω ≤ z - 2 * (k : ℝ) * B ∨ z + α + 2 * (k : ℝ) * B ≤ W ω := by
          simp only [evSet, Set.mem_Ioo, not_and, not_lt] at hmem
          exact (le_or_gt (W ω) (z - 2 * (k : ℝ) * B)).imp_right hmem
        have hpt_zero :
            ∀ t ∈ Set.uIcc (0 : ℝ) (S i ω), h (W ω) - h (Wi i ω + t) = 0 := fun t ht ↦ by
          have ht_le : |t| ≤ (k : ℝ) * B := by
            have habs : |t| ≤ |S i ω| := by
              rcases le_total 0 (S i ω) with hs0 | hs0
              · rw [Set.uIcc_of_le hs0] at ht
                rw [abs_of_nonneg ht.1, abs_of_nonneg hs0]
                exact ht.2
              · rw [Set.uIcc_comm, Set.uIcc_of_le hs0] at ht
                rw [abs_of_nonpos ht.2, abs_of_nonpos hs0]
                linarith [ht.1]
            exact habs.trans hSi_le
          have hWi_dist : |Wi i ω - W ω| ≤ (k : ℝ) * B := by
            rw [hsplit i ω, show Wi i ω - (Wi i ω + S i ω) = -S i ω by ring, abs_neg]
            exact hSi_le
          dsimp only [h]
          rcases hnot with hlo | hhi
          · have hW_le : W ω ≤ z := by linarith [show 0 ≤ 2 * (k : ℝ) * B by positivity]
            have hWit_le : Wi i ω + t ≤ z := by
              linarith [(abs_sub_le_iff.mp hWi_dist).1, (abs_le.mp ht_le).2]
            rw [steinRamp_eq_one_of_le hα hW_le, steinRamp_eq_one_of_le hα hWit_le, sub_self]
          · have hW_ge : z + α ≤ W ω := by linarith [show 0 ≤ 2 * (k : ℝ) * B by positivity]
            have hWit_ge : z + α ≤ Wi i ω + t := by
              linarith [(abs_sub_le_iff.mp hWi_dist).2, (abs_le.mp ht_le).1]
            rw [steinRamp_eq_zero_of_le hα hW_ge, steinRamp_eq_zero_of_le hα hWit_ge, sub_self]
        rw [intervalIntegral.integral_congr (fun t ht ↦ hpt_zero t ht),
          intervalIntegral.integral_zero]
      simp [h_zero]
  have hremH_int : ∀ i, Integrable (remH i) P := fun i ↦ by
    have hind_int : Integrable (fun ω ↦
        ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * evSet.indicator (1 : ℝ → ℝ) (W ω)) P :=
      ((integrable_const (1 : ℝ)).indicator (hW_meas hevSet_meas) |>.congr
        (ae_of_all _ fun ω ↦ by by_cases hω : W ω ∈ evSet <;> simp [hω])).const_mul _
    exact hind_int.mono' (hremH_meas i).aestronglyMeasurable
      ((hremH_bound i).mono fun ω hω ↦ by rw [Real.norm_eq_abs]; exact hω)
  have h_prob_evSet : P.real {ω | W ω ∈ evSet} ≤
      (α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) + 2 * Δ := by
    let a := z - 2 * (k : ℝ) * B
    let b := z + α + 2 * (k : ℝ) * B
    have hab : a ≤ b := by
      dsimp only [a, b]
      linarith [mul_nonneg (Nat.cast_nonneg k) hB_pos.le, hα]
    have hsub : {ω | W ω ∈ evSet} ⊆ {ω | W ω ≤ b} \ {ω | W ω ≤ a} := fun ω hω ↦
      ⟨hω.2.le, not_le_of_gt hω.1⟩
    have hm1 : MeasurableSet {ω | W ω ≤ a} := hW_meas measurableSet_Iic
    have hsub2 : {ω | W ω ≤ a} ⊆ {ω | W ω ≤ b} := fun _ h ↦ h.trans hab
    have hmeas_le : P.real {ω | W ω ∈ evSet} ≤ P.real {ω | W ω ≤ b} - P.real {ω | W ω ≤ a} := by
      refine (measureReal_mono hsub).trans_eq ?_
      exact measureReal_sdiff hsub2 hm1 (measure_ne_top _ _)
    have hbdd := bddAbove_range_abs_measureReal_le_sub P (gaussianReal 0 1) W id
    have hΔ_eq : Δ = sSup (Set.range fun t : ℝ ↦
        |P.real {ω | W ω ≤ t} - (gaussianReal 0 1).real {y | id y ≤ t}|) :=
      congr_arg sSup (congr_arg Set.range (funext fun t ↦ by rw [cdf_eq_real]; rfl))
    have hb_le : P.real {ω | W ω ≤ b} - cdf (gaussianReal 0 1) b ≤ Δ := by
      refine (le_abs_self _).trans ?_
      rw [hΔ_eq, cdf_eq_real]
      exact le_csSup hbdd ⟨b, rfl⟩
    have ha_le : cdf (gaussianReal 0 1) a - P.real {ω | W ω ≤ a} ≤ Δ := by
      refine (le_abs_self _).trans ?_
      rw [abs_sub_comm, hΔ_eq, cdf_eq_real]
      exact le_csSup hbdd ⟨a, rfl⟩
    have hphi : cdf (gaussianReal 0 1) b - cdf (gaussianReal 0 1) a ≤
        (α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) := by
      have h1 := abs_cdf_gaussianReal_sub_le 0 one_ne_zero b a
      have hba : |b - a| = α + 4 * (k : ℝ) * B := by
        rw [show b - a = α + 4 * (k : ℝ) * B by dsimp only [a, b]; ring,
          abs_of_nonneg (by positivity)]
      rw [hba] at h1
      simp only [NNReal.coe_one, mul_one] at h1
      calc cdf (gaussianReal 0 1) b - cdf (gaussianReal 0 1) a
          ≤ |cdf (gaussianReal 0 1) b - cdf (gaussianReal 0 1) a| := le_abs_self _
        _ ≤ (Real.sqrt (2 * Real.pi))⁻¹ * (α + 4 * (k : ℝ) * B) := h1
        _ = (α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) := by ring
    linarith
  have hremH_sum : ∑ i : V, |∫ ω, remH i ω ∂P| ≤
      ((Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 / (2 * α)) *
        ((α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) + 2 * Δ) := by
    have hterm : ∀ i : V, |∫ ω, remH i ω ∂P| ≤
        ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * P.real {ω | W ω ∈ evSet} := fun i ↦ by
      have hind_int : Integrable (fun ω ↦
          ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * evSet.indicator (1 : ℝ → ℝ) (W ω)) P :=
        ((integrable_const (1 : ℝ)).indicator (hW_meas hevSet_meas) |>.congr
          (ae_of_all _ fun ω ↦ by by_cases hω : W ω ∈ evSet <;> simp [hω])).const_mul _
      have h1 : |∫ ω, remH i ω ∂P| ≤ ∫ ω, |remH i ω| ∂P := by
        simpa [Real.norm_eq_abs] using norm_integral_le_integral_norm (remH i)
      have h2 : ∫ ω, |remH i ω| ∂P ≤ ∫ ω,
          ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * evSet.indicator (1 : ℝ → ℝ) (W ω) ∂P :=
        integral_mono_ae (hremH_int i).norm hind_int (hremH_bound i)
      have h3 : ∫ ω, ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * evSet.indicator (1 : ℝ → ℝ) (W ω) ∂P =
          ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * P.real {ω | W ω ∈ evSet} := by
        rw [integral_const_mul]
        congr 1
        have hpre : (fun ω ↦ evSet.indicator (1 : ℝ → ℝ) (W ω)) =
            (W ⁻¹' evSet).indicator (1 : Ω → ℝ) := by
          ext ω; by_cases hω : W ω ∈ evSet <;> simp [hω]
        rw [hpre, integral_indicator_one (hW_meas hevSet_meas)]
        rfl
      exact h1.trans (h2.trans_eq h3)
    calc ∑ i : V, |∫ ω, remH i ω ∂P|
        ≤ ∑ _i : V, ((k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * P.real {ω | W ω ∈ evSet} :=
          Finset.sum_le_sum fun i _ ↦ hterm i
      _ = ((Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 / (2 * α)) * P.real {ω | W ω ∈ evSet} := by
          simp; ring
      _ ≤ ((Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 / (2 * α)) *
            ((α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) + 2 * Δ) :=
          mul_le_mul_of_nonneg_left h_prob_evSet (by positivity)
  have hremF_sum : |∑ i : V, ∫ ω, remF i ω ∂P| ≤
      1.73 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 +
        ((Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 / (2 * α)) *
          ((α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) + 2 * Δ) := by
    have hsplit_int : ∀ i : V, ∫ ω, remF i ω ∂P = ∫ ω, remG i ω ∂P + ∫ ω, remH i ω ∂P := fun i ↦ by
      rw [funext (hrem_split i), integral_add (hremG_int i) (hremH_int i)]
    calc |∑ i : V, ∫ ω, remF i ω ∂P|
        ≤ ∑ i : V, |∫ ω, remF i ω ∂P| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i : V, (|∫ ω, remG i ω ∂P| + |∫ ω, remH i ω ∂P|) :=
          Finset.sum_le_sum fun i _ ↦ (hsplit_int i) ▸ abs_add_le _ _
      _ = (∑ i : V, |∫ ω, remG i ω ∂P|) + (∑ i : V, |∫ ω, remH i ω ∂P|) := Finset.sum_add_distrib
      _ ≤ _ := add_le_add hremG_sum hremH_sum
  rw [h_stein_eq, h_decomp]
  exact (abs_add_le _ _).trans ((add_le_add h_var_term hremF_sum).trans_eq (add_assoc _ _ _).symm)

/-- **Rinott's Normal Approximation Theorem**, uniform Kolmogorov bound:
if `X : V → Ω → ℝ` has strong dependency graph `G` under probability measure `P` with maximal
degree strictly less than `k`, `|X i - 𝔼[X i]| ≤ B` a.s., `𝔼[∑ X i] = 0`, and `Var[∑ X i] = 1`,
then `sSup |P(∑ X i ≤ z) - Φ(z)| ≤ (2π)⁻¹/² k B + 16 √n k^{3/2} B² + 10 n k² B³`. -/
theorem rinott_sSup_abs_measureReal_sum_sub_cdf_gaussianReal_le
    {V Ω : Type*} [Fintype V] [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : SimpleGraph V} {X : V → Ω → ℝ}
    (hG : IsStrongDependencyGraph G X P)
    {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k)
    {B : ℝ} (hB : ∀ i : V, ∀ᵐ ω ∂P, |X i ω - ∫ ω', X i ω' ∂P| ≤ B)
    (hmean : ∫ ω, (∑ i : V, X i ω) ∂P = 0)
    (hvar : variance (fun ω ↦ ∑ i : V, X i ω) P = 1) :
    sSup (Set.range fun z : ℝ ↦
        |P.real {ω | ∑ i : V, X i ω ≤ z} - cdf (gaussianReal 0 1) z|) ≤
      (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B +
        16 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 +
        10 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
  have ⟨hn_pos, hk_pos, hB_pos⟩ := rinott_pos_params hG hdeg hB hmean hvar
  let W : Ω → ℝ := fun ω ↦ ∑ i : V, X i ω
  let R : ℝ := (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B +
    16 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 +
    10 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3
  let Δ : ℝ := sSup (Set.range fun z : ℝ ↦ |P.real {ω | W ω ≤ z} - cdf (gaussianReal 0 1) z|)
  change Δ ≤ R
  rcases le_or_gt 1 R with hR1 | hRlt1
  · refine csSup_le (Set.range_nonempty _) ?_
    rintro _ ⟨z, rfl⟩
    have hp0 : 0 ≤ P.real {ω | W ω ≤ z} := measureReal_nonneg
    have hp1 : P.real {ω | W ω ≤ z} ≤ 1 := measureReal_le_one
    have hc0 : 0 ≤ cdf (gaussianReal 0 1) z := cdf_nonneg _ z
    have hc1 : cdf (gaussianReal 0 1) z ≤ 1 := cdf_le_one _ z
    exact (abs_le.mpr ⟨by linarith, by linarith⟩).trans hR1
  · have h10_lt : 10 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 < 1 := by
      have t1 : 0 ≤ (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B := by positivity
      have t2 : 0 ≤ 16 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 := by
        positivity
      dsimp only [R] at hRlt1
      linarith
    have hnkB2 : 1 ≤ (Fintype.card V : ℝ) * (k : ℝ) * B ^ 2 :=
      rinott_nkB2_ge_one hG hdeg hB hmean hvar
    have hkB_lt : (k : ℝ) * B < 1 / 10 := by
      have hkB_pos : 0 < (k : ℝ) * B := by positivity
      have hmul : (k : ℝ) * B ≤ (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
        calc (k : ℝ) * B = 1 * ((k : ℝ) * B) := (one_mul _).symm
          _ ≤ ((Fintype.card V : ℝ) * (k : ℝ) * B ^ 2) * ((k : ℝ) * B) :=
              mul_le_mul_of_nonneg_right hnkB2 hkB_pos.le
          _ = (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by ring
      linarith
    let α : ℝ := 14 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3
    have hα : 0 < α := by positivity
    have hW_meas : Measurable W := Finset.measurable_sum Finset.univ fun i _ ↦ hG.measurable i
    have halg1 : ((Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 / (2 * α)) *
        ((α + 4 * (k : ℝ) * B) / Real.sqrt (2 * Real.pi) + 2 * Δ) =
        (1 / 14 : ℝ) * Δ + (1 / 7) * (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B +
          0.5 * (Real.sqrt (2 * Real.pi))⁻¹ * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
      dsimp only [α]
      have hn0 : (Fintype.card V : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      have hk0 : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      field_simp [hn0, hk0, hB_pos.ne']
      ring
    have halg2 : (Real.sqrt (2 * Real.pi))⁻¹ * α =
        14 * (Real.sqrt (2 * Real.pi))⁻¹ * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
      dsimp only [α]; ring
    have hramp_int : ∀ z' : ℝ, Integrable (fun ω ↦ steinRamp z' α (W ω)) P := fun z' ↦
      Integrable.of_bound
        ((lipschitzWith_steinRamp z' hα).continuous.measurable.comp hW_meas).aestronglyMeasurable
        1 (ae_of_all _ fun ω ↦ by
          rw [Real.norm_eq_abs, abs_of_nonneg (steinRamp_mem_Icc z' α _).1]
          exact (steinRamp_mem_Icc z' α _).2)
    have hramp_g : ∀ z' : ℝ, Integrable (steinRamp z' α) (gaussianReal 0 1) := fun z' ↦
      Integrable.of_bound (lipschitzWith_steinRamp z' hα).continuous.aestronglyMeasurable 1
        (ae_of_all _ fun u ↦ by
          rw [Real.norm_eq_abs, abs_of_nonneg (steinRamp_mem_Icc z' α u).1]
          exact (steinRamp_mem_Icc z' α u).2)
    let C3 := (1.73 + 14.5 * (Real.sqrt (2 * Real.pi))⁻¹) *
      (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3
    let bound := (1 / 14 : ℝ) * Δ + (1 / 7) * (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B +
      4 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 + C3
    have hstep_z : ∀ z : ℝ, |P.real {ω | W ω ≤ z} - cdf (gaussianReal 0 1) z| ≤ bound := by
      intro z
      have hind_z : Integrable (fun ω ↦ (W ⁻¹' Set.Iic z).indicator (1 : Ω → ℝ) ω) P :=
        (integrable_const (1 : ℝ)).indicator (hW_meas measurableSet_Iic)
      have h_upper : P.real {ω | W ω ≤ z} - cdf (gaussianReal 0 1) z ≤ bound := by
        have hP_le : P.real {ω | W ω ≤ z} ≤ ∫ ω, steinRamp z α (W ω) ∂P := by
          change P.real (W ⁻¹' Set.Iic z) ≤ _
          rw [← integral_indicator_one (hW_meas measurableSet_Iic)]
          refine integral_mono hind_z (hramp_int z) fun ω ↦ ?_
          by_cases hω : W ω ≤ z
          · rw [Set.indicator_of_mem hω, Pi.one_apply, steinRamp_eq_one_of_le hα hω]
          · rw [Set.indicator_of_notMem hω]
            exact (steinRamp_mem_Icc z α (W ω)).1
        have hG_ge : ∫ u, steinRamp z α u ∂gaussianReal 0 1 ≤ cdf (gaussianReal 0 1) (z + α) := by
          have hind_g : Integrable (fun u ↦ (Set.Iic (z + α)).indicator (1 : ℝ → ℝ) u)
              (gaussianReal 0 1) := (integrable_const (1 : ℝ)).indicator measurableSet_Iic
          rw [cdf_eq_real, ← integral_indicator_one (μ := gaussianReal 0 1) measurableSet_Iic]
          exact integral_mono (hramp_g z) hind_g fun u ↦ steinRamp_le_indicator_Iic hα
        have hsmooth : cdf (gaussianReal 0 1) (z + α) - cdf (gaussianReal 0 1) z ≤
            (Real.sqrt (2 * Real.pi))⁻¹ * α := by
          have h1 := abs_cdf_gaussianReal_sub_le 0 one_ne_zero (z + α) z
          rw [show z + α - z = α by ring, abs_of_pos hα] at h1
          simp only [NNReal.coe_one, mul_one] at h1
          exact (le_abs_self _).trans h1
        have hmain := rinott_ramp_error_bound hG hdeg hB hmean hvar hkB_lt z α hα
        have hdiff : ∫ ω, steinRamp z α (W ω) ∂P - ∫ u, steinRamp z α u ∂gaussianReal 0 1 ≤
            |∫ ω, steinRamp z α (W ω) ∂P - ∫ u, steinRamp z α u ∂gaussianReal 0 1| :=
          le_abs_self _
        dsimp only [bound, C3] at *
        linarith
      have h_lower : cdf (gaussianReal 0 1) z - P.real {ω | W ω ≤ z} ≤ bound := by
        have hP_ge : ∫ ω, steinRamp (z - α) α (W ω) ∂P ≤ P.real {ω | W ω ≤ z} := by
          change _ ≤ P.real (W ⁻¹' Set.Iic z)
          rw [← integral_indicator_one (hW_meas measurableSet_Iic)]
          refine integral_mono (hramp_int (z - α)) hind_z fun ω ↦ ?_
          have hle := steinRamp_le_indicator_Iic hα (z := z - α) (w := W ω)
          rw [sub_add_cancel] at hle
          by_cases hω : W ω ≤ z <;> simpa [hω] using hle
        have hG_le : cdf (gaussianReal 0 1) (z - α) ≤
            ∫ u, steinRamp (z - α) α u ∂gaussianReal 0 1 := by
          have hind_g : Integrable (fun u ↦ (Set.Iic (z - α)).indicator (1 : ℝ → ℝ) u)
              (gaussianReal 0 1) := (integrable_const (1 : ℝ)).indicator measurableSet_Iic
          rw [cdf_eq_real, ← integral_indicator_one (μ := gaussianReal 0 1) measurableSet_Iic]
          exact integral_mono hind_g (hramp_g (z - α)) fun u ↦ indicator_Iic_le_steinRamp hα
        have hsmooth : cdf (gaussianReal 0 1) z - cdf (gaussianReal 0 1) (z - α) ≤
            (Real.sqrt (2 * Real.pi))⁻¹ * α := by
          have h1 := abs_cdf_gaussianReal_sub_le 0 one_ne_zero z (z - α)
          rw [show z - (z - α) = α by ring, abs_of_pos hα] at h1
          simp only [NNReal.coe_one, mul_one] at h1
          exact (le_abs_self _).trans h1
        have hmain := rinott_ramp_error_bound hG hdeg hB hmean hvar hkB_lt (z - α) α hα
        have hdiff : ∫ u, steinRamp (z - α) α u ∂gaussianReal 0 1 -
            ∫ ω, steinRamp (z - α) α (W ω) ∂P ≤
            |∫ ω, steinRamp (z - α) α (W ω) ∂P -
              ∫ u, steinRamp (z - α) α u ∂gaussianReal 0 1| := by
          rw [abs_sub_comm]; exact le_abs_self _
        dsimp only [bound, C3] at *
        linarith
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    have hDelta_le : Δ ≤ bound :=
      csSup_le (Set.range_nonempty _) (by rintro _ ⟨z, rfl⟩; exact hstep_z z)
    have hinv_sqrt_lt : (Real.sqrt (2 * Real.pi))⁻¹ < 0.4 := by
      have hsq : (2.5 : ℝ) < Real.sqrt (2 * Real.pi) := by
        rw [Real.lt_sqrt (by norm_num)]
        linarith [Real.pi_gt_d2]
      rw [inv_lt_iff_one_lt_mul₀ (Real.sqrt_pos.mpr (by positivity))]
      nlinarith [Real.pi_gt_d2]
    have hcoeff1 : (14 / 13 : ℝ) * (1 / 7) * (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B ≤
        (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B := by
      have h0 : 0 ≤ (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B := by positivity
      nlinarith
    have hcoeff2 : (14 / 13 : ℝ) * 4 * Real.sqrt (Fintype.card V : ℝ) *
        (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 ≤
        16 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 := by
      have h0 : 0 ≤ Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 := by
        positivity
      nlinarith
    have hcoeff3 : (14 / 13 : ℝ) * (1.73 + 14.5 * (Real.sqrt (2 * Real.pi))⁻¹) *
        (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 ≤
        10 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
      have h0 : 0 ≤ (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by positivity
      have hc : (14 / 13 : ℝ) * (1.73 + 14.5 * (Real.sqrt (2 * Real.pi))⁻¹) ≤ 10 := by
        linarith [hinv_sqrt_lt]
      nlinarith
    have hDelta_solved : Δ ≤ (14 / 13 : ℝ) *
        ((1 / 7) * (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B +
          4 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 + C3) := by
      dsimp only [bound] at hDelta_le
      linarith
    dsimp only [C3] at hDelta_solved
    linarith

/-- Pointwise CDF approximation bound from Rinott's normal approximation theorem. -/
theorem rinott_abs_measureReal_sum_sub_cdf_gaussianReal_le
    {V Ω : Type*} [Fintype V] [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {G : SimpleGraph V} {X : V → Ω → ℝ}
    (hG : IsStrongDependencyGraph G X P)
    {k : ℕ} (hdeg : ∀ i : V, (G.neighborSet i).ncard < k)
    {B : ℝ} (hB : ∀ i : V, ∀ᵐ ω ∂P, |X i ω - ∫ ω', X i ω' ∂P| ≤ B)
    (hmean : ∫ ω, (∑ i : V, X i ω) ∂P = 0)
    (hvar : variance (fun ω ↦ ∑ i : V, X i ω) P = 1)
    (z : ℝ) :
    |P.real {ω | ∑ i : V, X i ω ≤ z} - cdf (gaussianReal 0 1) z| ≤
      (Real.sqrt (2 * Real.pi))⁻¹ * (k : ℝ) * B +
        16 * Real.sqrt (Fintype.card V : ℝ) * (k : ℝ) ^ ((3 : ℝ) / 2) * B ^ 2 +
        10 * (Fintype.card V : ℝ) * (k : ℝ) ^ 2 * B ^ 3 := by
  have hbdd := MeasureTheory.bddAbove_range_abs_measureReal_le_sub P (gaussianReal 0 1)
    (fun ω ↦ ∑ i : V, X i ω) id
  have hle : |P.real {ω | ∑ i : V, X i ω ≤ z} - cdf (gaussianReal 0 1) z| ≤
      sSup (Set.range fun t : ℝ ↦
        |P.real {ω | ∑ i : V, X i ω ≤ t} - cdf (gaussianReal 0 1) t|) := by
    have heq : ∀ t, |P.real {ω | ∑ i : V, X i ω ≤ t} - cdf (gaussianReal 0 1) t| =
        |P.real {ω | ∑ i : V, X i ω ≤ t} - (gaussianReal 0 1).real {y | id y ≤ t}| := fun t ↦ by
      rw [cdf_eq_real]
      rfl
    simp_rw [heq]
    exact le_csSup hbdd ⟨z, rfl⟩
  exact hle.trans (rinott_sSup_abs_measureReal_sum_sub_cdf_gaussianReal_le hG hdeg hB hmean hvar)

end RinottNormalApprox

end

end Papers.arxiv_2310_14983

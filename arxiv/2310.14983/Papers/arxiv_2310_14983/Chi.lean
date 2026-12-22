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

public import Papers.arxiv_2310_14983.Results.BiasAwarePower

/-!
Viviano et al., §5.1 and Appendix B (`eq:chi`, `eq:chi_def`): the bias-aware critical value
`χ(b, ν)`, the `(1 − α)`-quantile of `|b + νZ|` with `Z ~ N(0, 1)`.

* `chiCover b ν t = Φ((t − b)/ν) − Φ((−t − b)/ν)` is `P(|b + νZ| ≤ t)` for `ν > 0`
  (`chiCover_eq_cover` relates it to `cover` of `Results/BiasAwarePower.lean`).
* `chi α b ν` is the least `t ≥ 0` with `chiCover b ν t ≥ 1 − α`. It solves the defining
  equation `chiCover b ν (chi α b ν) = 1 − α` (`chiCover_chi`, paper eq. `eq:chi_def`).
* Positive homogeneity `χ(cb, cν) = c·χ(b, ν)` (`chi_smul`) repairs the step at lines 2269 and 2274
  in the proof of Theorem 5.2.
* `χ` is monotone in `b ≥ 0` (`chi_mono_bias`) and in `ν` (`chi_mono_scale`): the paper's
  Lemma `lem:monotonicity`, proved here by comparing coverage sets instead of differentiating.
  Both are strict (`chi_strictMono_bias`, `chi_strictMono_scale`).
* `b + q_{1−α}ν ≤ χ(b, ν) ≤ b + q_{1−α/2}ν` (`chi_mem_Icc`), Lemma `lem:upper_lower_bound`.

The paper assumes `α ≤ 0.5` in Lemma `lem:upper_lower_bound` only. Monotonicity in `ν` needs it too
(`chi_not_mono_scale`); monotonicity in `b` does not.

**Zero standard deviation.** `χ(b, 0)` is the quantile of the constant `|b|`, i.e. `|b|`, and `chi`
is defined to be `|b|` there (`chi_zero`). `chiCover` and `chiSet` are used only for `ν > 0`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open MeasureTheory ProbabilityTheory Filter Topology
open scoped Pointwise

namespace Viviano

/-- The coverage of `[−t, t]` by `b + νZ`, `Φ((t − b)/ν) − Φ((−t − b)/ν)`, for a
bias, a standard deviation and a half-length. -/
noncomputable def chiCover (b ν t : ℝ) : ℝ :=
  stdNormalCDF ((t - b) / ν) - stdNormalCDF ((-t - b) / ν)

/-- The half-lengths that reach coverage `1 − α` for a level, a bias
and a standard deviation. -/
def chiSet (α b ν : ℝ) : Set ℝ := {t | 0 ≤ t ∧ 1 - α ≤ chiCover b ν t}

/-- The paper's bias-aware critical value `χ(b, ν)` (eq. `eq:chi`): the
`(1 − α)`-quantile of `|b + νZ|`, `Z ~ N(0, 1)`, for a level, a bias and a
standard deviation. At `ν = 0` it is `|b|`, the quantile of the constant `|b|`. -/
noncomputable def chi (α b ν : ℝ) : ℝ := if ν = 0 then |b| else sInf (chiSet α b ν)

section Proofs

/-- At a zero standard deviation the critical value is `|b|`. -/
lemma chi_zero (α b : ℝ) : chi α b 0 = |b| := ite_eq_left rfl

lemma chi_of_ne (α b : ℝ) {ν : ℝ} (hν : ν ≠ 0) : chi α b ν = sInf (chiSet α b ν) :=
  ite_eq_right hν

lemma chiCover_eq_cover (b ν t : ℝ) : chiCover b ν t = cover (t / ν) (b / ν) := by
  unfold chiCover cover
  congr 2 <;> ring

lemma chiCover_le_cdf (b ν t : ℝ) : chiCover b ν t ≤ stdNormalCDF ((t - b) / ν) := by
  unfold chiCover; linarith [stdNormalCDF_nonneg ((-t - b) / ν)]

lemma chiCover_lt_cdf (b ν t : ℝ) : chiCover b ν t < stdNormalCDF ((t - b) / ν) := by
  unfold chiCover; linarith [stdNormalCDF_pos ((-t - b) / ν)]

/-- Coverage is even in the bias. -/
lemma chiCover_neg (b ν t : ℝ) : chiCover (-b) ν t = chiCover b ν t := by
  unfold chiCover
  have h1 : stdNormalCDF ((t - -b) / ν) = 1 - stdNormalCDF ((-t - b) / ν) := by
    rw [← stdNormalCDF_neg]; ring_nf
  have h2 : stdNormalCDF ((-t - -b) / ν) = 1 - stdNormalCDF ((t - b) / ν) := by
    rw [← stdNormalCDF_neg]; ring_nf
  rw [h1, h2]; ring

lemma chiCover_abs (b ν t : ℝ) : chiCover |b| ν t = chiCover b ν t := by
  rcases abs_choice b with h | h <;> rw [h]
  exact chiCover_neg b ν t

/-- Coverage grows with the half-length. -/
lemma chiCover_mono {b ν : ℝ} (hν : 0 < ν) {t t' : ℝ} (h : t ≤ t') :
    chiCover b ν t ≤ chiCover b ν t' := by
  unfold chiCover
  have h1 := monotone_stdNormalCDF (div_le_div_of_nonneg_right (by linarith : t - b ≤ t' - b)
    hν.le)
  have h2 := monotone_stdNormalCDF (div_le_div_of_nonneg_right (by linarith : -t' - b ≤ -t - b)
    hν.le)
  linarith

/-- Coverage falls as the bias grows (on `b ≥ 0`, `t ≥ 0`). -/
lemma chiCover_anti_bias {ν : ℝ} (hν : 0 < ν) {b b' t : ℝ} (hb : 0 ≤ b) (hbb : b ≤ b')
    (ht : 0 ≤ t) : chiCover b' ν t ≤ chiCover b ν t := by
  rcases ht.lt_or_eq with ht | ht
  · rw [chiCover_eq_cover, chiCover_eq_cover]
    exact (cover_strictAntiOn _ (div_pos ht hν)).antitoneOn (Set.mem_Ici.mpr (by positivity))
      (Set.mem_Ici.mpr (div_nonneg (hb.trans hbb) hν.le))
      (div_le_div_of_nonneg_right hbb hν.le)
  · subst ht; unfold chiCover; simp

/-- Coverage falls as the standard deviation grows, once the half-length is at least the bias. -/
lemma chiCover_anti_scale {b ν ν' t : ℝ} (hb : 0 ≤ b) (hν : 0 < ν) (hνν : ν ≤ ν')
    (ht : b ≤ t) : chiCover b ν' t ≤ chiCover b ν t := by
  unfold chiCover
  have hν' : 0 < ν' := hν.trans_le hνν
  have h1 : (t - b) / ν' ≤ (t - b) / ν :=
    div_le_div_of_nonneg_left (by linarith) hν hνν
  have h2 : (-t - b) / ν ≤ (-t - b) / ν' := by
    rw [div_le_div_iff₀ hν hν']
    nlinarith
  linarith [monotone_stdNormalCDF h1, monotone_stdNormalCDF h2]

lemma continuous_chiCover (b ν : ℝ) : Continuous (chiCover b ν) := by
  unfold chiCover
  exact (continuous_stdNormalCDF.comp (by fun_prop)).sub
    (continuous_stdNormalCDF.comp (by fun_prop))

lemma tendsto_chiCover (b : ℝ) {ν : ℝ} (hν : 0 < ν) :
    Tendsto (chiCover b ν) atTop (𝓝 1) := by
  have h1 : Tendsto (fun t => (t - b) / ν) atTop atTop :=
    (tendsto_atTop_add_const_right _ (-b) tendsto_id |>.congr fun t => by
    simp only [id]; ring).atTop_div_const hν
  have h2 : Tendsto (fun t => (-t - b) / ν) atTop atBot :=
    (tendsto_atBot_add_const_right _ (-b) tendsto_neg_atTop_atBot |>.congr fun t => by
      ring).atBot_div_const hν
  have h := (tendsto_stdNormalCDF_atTop.comp h1).sub (tendsto_stdNormalCDF_atBot.comp h2)
  rw [sub_zero] at h
  exact h

variable {α : ℝ}

lemma chiSet_nonempty (hα0 : 0 < α) (b : ℝ) {ν : ℝ} (hν : 0 < ν) :
    (chiSet α b ν).Nonempty := by
  have hlt : 1 - α < 1 := by linarith
  obtain ⟨t, ht1, ht2⟩ := (((tendsto_chiCover b hν).eventually (lt_mem_nhds hlt)).and
    (eventually_ge_atTop 0)).exists
  exact ⟨t, ht2, ht1.le⟩

lemma isClosed_chiSet (α b ν : ℝ) : IsClosed (chiSet α b ν) :=
  isClosed_Ici.inter (isClosed_le continuous_const (continuous_chiCover b ν))

lemma bddBelow_chiSet (α b ν : ℝ) : BddBelow (chiSet α b ν) := ⟨0, fun _ h => h.1⟩

lemma chi_mem (hα0 : 0 < α) (b : ℝ) {ν : ℝ} (hν : 0 < ν) : chi α b ν ∈ chiSet α b ν := by
  rw [chi_of_ne α b hν.ne']
  exact (isClosed_chiSet α b ν).csInf_mem (chiSet_nonempty hα0 b hν) (bddBelow_chiSet α b ν)

lemma chi_le_of_mem {b ν t : ℝ} (hν : 0 < ν) (ht : t ∈ chiSet α b ν) : chi α b ν ≤ t := by
  rw [chi_of_ne α b hν.ne']
  exact csInf_le (bddBelow_chiSet α b ν) ht

lemma chi_nonneg (α b ν : ℝ) : 0 ≤ chi α b ν := by
  rcases eq_or_ne ν 0 with rfl | hν
  · rw [chi_zero]; exact abs_nonneg b
  rw [chi_of_ne α b hν]
  rcases (chiSet α b ν).eq_empty_or_nonempty with h | h
  · rw [h, Real.sInf_empty]
  · exact le_csInf h fun _ ht => ht.1

/-- **Coverage at `χ`:** `P(|b + νZ| ≤ χ(b, ν)) ≥ 1 − α`. -/
lemma one_sub_le_chiCover_chi (hα0 : 0 < α) (b : ℝ) {ν : ℝ} (hν : 0 < ν) :
    1 - α ≤ chiCover b ν (chi α b ν) := (chi_mem hα0 b hν).2

/-- Any half-length at least `χ` covers with probability at least `1 − α`. -/
lemma one_sub_le_chiCover (hα0 : 0 < α) (b : ℝ) {ν t : ℝ} (hν : 0 < ν) (ht : chi α b ν ≤ t) :
    1 - α ≤ chiCover b ν t :=
  (one_sub_le_chiCover_chi hα0 b hν).trans (chiCover_mono hν ht)

/-- Every member of the coverage set is at least the bias (`α ≤ 1/2`). -/
lemma le_of_mem_chiSet (hα : α ≤ 1 / 2) {b ν t : ℝ} (hν : 0 < ν) (ht : t ∈ chiSet α b ν) :
    b ≤ t := by
  by_contra hlt
  push Not at hlt
  have h1 := chiCover_lt_cdf b ν t
  have h2 : stdNormalCDF ((t - b) / ν) < 1 / 2 := by
    rw [← stdNormalCDF_zero]
    exact strictMono_stdNormalCDF (div_neg_of_neg_of_pos (by linarith) hν)
  linarith [ht.2]

/-- **`χ(b, ν) ≥ b`** (`α ≤ 1/2`). -/
lemma le_chi (hα0 : 0 < α) (hα : α ≤ 1 / 2) (b : ℝ) {ν : ℝ} (hν : 0 < ν) : b ≤ chi α b ν :=
  le_of_mem_chiSet hα hν (chi_mem hα0 b hν)

/-- **The lower half of Lemma `lem:upper_lower_bound`:** `1 − α ≤ Φ((χ − b)/ν)`, i.e.
`χ(b, ν) ≥ b + q_{1−α}ν`. -/
theorem one_sub_le_cdf_chi (hα0 : 0 < α) (b : ℝ) {ν : ℝ} (hν : 0 < ν) :
    1 - α ≤ stdNormalCDF ((chi α b ν - b) / ν) :=
  (one_sub_le_chiCover_chi hα0 b hν).trans (chiCover_le_cdf _ _ _)

/-- `χ(b, ν)` is positive: a zero half-length has zero coverage. -/
lemma chi_pos (hα0 : 0 < α) (hα1 : α < 1) (b : ℝ) {ν : ℝ} (hν : 0 < ν) : 0 < chi α b ν := by
  rcases (chi_nonneg α b ν).lt_or_eq with h | h
  · exact h
  · have hm := one_sub_le_chiCover_chi hα0 b hν
    rw [← h] at hm
    unfold chiCover at hm
    rw [show -(0 : ℝ) - b = 0 - b by ring, sub_self] at hm
    linarith

/-- **The defining equation** (paper eq. `eq:chi_def`): `P(|b + νZ| ≤ χ(b, ν)) = 1 − α`. -/
theorem chiCover_chi (hα0 : 0 < α) (hα1 : α < 1) (b : ℝ) {ν : ℝ} (hν : 0 < ν) :
    chiCover b ν (chi α b ν) = 1 - α := by
  refine le_antisymm ?_ (one_sub_le_chiCover_chi hα0 b hν)
  by_contra hgt
  push Not at hgt
  have hpos := chi_pos hα0 hα1 b hν
  have hev : ∀ᶠ t in 𝓝 (chi α b ν), 1 - α < chiCover b ν t ∧ 0 < t :=
    ((continuous_chiCover b ν).continuousAt.eventually (lt_mem_nhds hgt)).and
      (lt_mem_nhds hpos)
  obtain ⟨t, htlt, ht1, ht0⟩ := hev.exists_lt
  exact absurd (chi_le_of_mem hν ⟨ht0.le, ht1.le⟩) (not_le.mpr htlt)

/-- **Lemma `lem:upper_lower_bound`.** For `0 < α ≤ 1/2`, `b ≥ 0` and
`ν > 0`, `b + q_{1−α}ν ≤ χ(b, ν) ≤ b + q_{1−α/2}ν`, where `q_β` is the
`β`-quantile of `N(0, 1)`. -/
theorem chi_mem_Icc (hα0 : 0 < α) (hα : α ≤ 1 / 2) {b ν : ℝ} (hb : 0 ≤ b) (hν : 0 < ν) :
    chi α b ν ∈ Set.Icc (b + stdNormalQuantile (1 - α) * ν)
      (b + stdNormalQuantile (1 - α / 2) * ν) := by
  constructor
  · have h := (stdNormalQuantile_le_iff (by linarith) (by linarith)).mpr
      (one_sub_le_cdf_chi hα0 b hν)
    rw [le_div_iff₀ hν] at h
    linarith
  · have heq := chiCover_chi hα0 (by linarith) b hν
    unfold chiCover at heq
    set t := chi α b ν
    have h1 : stdNormalCDF ((-t - b) / ν) ≤ 1 - stdNormalCDF ((t - b) / ν) := by
      rw [← stdNormalCDF_neg]
      refine monotone_stdNormalCDF ?_
      rw [← neg_div]
      exact div_le_div_of_nonneg_right (by linarith) hν.le
    have h2 : (t - b) / ν ≤ stdNormalQuantile (1 - α / 2) := by
      by_contra hlt
      push Not at hlt
      have h3 := (stdNormalQuantile_le_iff (p := 1 - α / 2) (by linarith) (by linarith)).mp le_rfl
      have h4 := strictMono_stdNormalCDF hlt
      linarith
    rw [div_le_iff₀ hν] at h2
    linarith

/-- **Positive homogeneity** `χ(cb, cν) = c·χ(b, ν)` for a positive scale. -/
theorem chi_smul (α b ν : ℝ) {c : ℝ} (hc : 0 < c) : chi α (c * b) (c * ν) = c * chi α b ν := by
  rcases eq_or_ne ν 0 with rfl | hν
  · rw [mul_zero, chi_zero, chi_zero, abs_mul, abs_of_pos hc]
  have hset : chiSet α (c * b) (c * ν) = c • chiSet α b ν := by
    ext t
    rw [Set.mem_smul_set_iff_inv_smul_mem₀ hc.ne']
    simp only [chiSet, Set.mem_ofPred_eq, smul_eq_mul]
    have hcov : chiCover (c * b) (c * ν) t = chiCover b ν (c⁻¹ * t) := by
      unfold chiCover
      congr 2 <;> field_simp
    rw [hcov]
    constructor
    · rintro ⟨h0, h1⟩; exact ⟨mul_nonneg (inv_nonneg.mpr hc.le) h0, h1⟩
    · rintro ⟨h0, h1⟩
      refine ⟨?_, h1⟩
      have := mul_nonneg hc.le h0
      rwa [← mul_assoc, mul_inv_cancel₀ hc.ne', one_mul] at this
  rw [chi_of_ne α _ (mul_ne_zero hc.ne' hν), chi_of_ne α b hν]
  rw [hset, Real.sInf_smul_of_nonneg hc.le, smul_eq_mul]

/-- **`χ` is monotone in the bias** (on `b ≥ 0`), part of Lemma `lem:monotonicity`. -/
theorem chi_mono_bias (hα0 : 0 < α) {ν : ℝ} (hν : 0 < ν) {b b' : ℝ} (hb : 0 ≤ b)
    (hbb : b ≤ b') : chi α b ν ≤ chi α b' ν := by
  rw [chi_of_ne α b' hν.ne']
  refine le_csInf (chiSet_nonempty hα0 b' hν) fun t ht => chi_le_of_mem hν ⟨ht.1, ?_⟩
  exact ht.2.trans (chiCover_anti_bias hν hb hbb ht.1)

/-- **`χ` is monotone in the standard deviation** (`b ≥ 0`, `α ≤ 1/2`), the other part of
Lemma `lem:monotonicity`, including the zero standard deviation, where `χ(b, 0) = |b|`. -/
theorem chi_mono_scale (hα0 : 0 < α) (hα : α ≤ 1 / 2) {b : ℝ} (hb : 0 ≤ b) {ν ν' : ℝ}
    (hν : 0 ≤ ν) (hνν : ν ≤ ν') : chi α b ν ≤ chi α b ν' := by
  rcases hν.lt_or_eq with hν | hν
  · have hν' := hν.trans_le hνν
    rw [chi_of_ne α b hν'.ne']
    refine le_csInf (chiSet_nonempty hα0 b hν') fun t ht => chi_le_of_mem hν ⟨ht.1, ?_⟩
    exact ht.2.trans (chiCover_anti_scale hb hν hνν (le_of_mem_chiSet hα hν' ht))
  · subst hν
    rcases hνν.lt_or_eq with hν' | hν'
    · rw [chi_zero, abs_of_nonneg hb]
      exact le_chi hα0 hα b hν'
    · rw [← hν']

/-- **Lemma `lem:monotonicity`, bias.** For `0 < α < 1`, `ν > 0` and `0 ≤
b < b'`, `χ(b, ν) < χ(b', ν)`. -/
theorem chi_strictMono_bias (hα0 : 0 < α) (hα1 : α < 1) {ν : ℝ} (hν : 0 < ν) {b b' : ℝ}
    (hb : 0 ≤ b) (hbb : b < b') : chi α b ν < chi α b' ν := by
  refine lt_of_le_of_ne (chi_mono_bias hα0 hν hb hbb.le) fun heq => ?_
  have h1 := chiCover_chi hα0 hα1 b hν
  have h2 := chiCover_chi hα0 hα1 b' hν
  rw [heq, chiCover_eq_cover] at h1
  rw [chiCover_eq_cover] at h2
  have h3 := cover_strictAntiOn _ (div_pos (chi_pos hα0 hα1 b' hν) hν)
    (Set.mem_Ici.mpr (div_nonneg hb hν.le)) (Set.mem_Ici.mpr (div_nonneg (hb.trans hbb.le) hν.le))
    (div_lt_div_of_pos_right hbb hν)
  linarith

/-- **Lemma `lem:monotonicity`, standard deviation.** For `0 < α ≤ 1/2`,
`b ≥ 0` and `0 < ν < ν'`, `χ(b, ν) < χ(b, ν')`. The paper states no
range for `α`; for `α > 1/2` the claim is false (`chi_not_mono_scale`). -/
theorem chi_strictMono_scale (hα0 : 0 < α) (hα : α ≤ 1 / 2) {b : ℝ} (hb : 0 ≤ b) {ν ν' : ℝ}
    (hν : 0 < ν) (hνν : ν < ν') : chi α b ν < chi α b ν' := by
  have hν' := hν.trans hνν
  have hα1 : α < 1 := by linarith
  refine lt_of_le_of_ne (chi_mono_scale hα0 hα hb hν.le hνν.le) fun heq => ?_
  have h1 := chiCover_chi hα0 hα1 b hν
  have h2 := chiCover_chi hα0 hα1 b hν'
  have hpos := chi_pos hα0 hα1 b hν'
  have hle := le_chi hα0 hα b hν'
  rw [heq] at h1
  unfold chiCover at h1 h2
  set t := chi α b ν'
  have h3 : (t - b) / ν' ≤ (t - b) / ν := div_le_div_of_nonneg_left (by linarith) hν hνν.le
  have h4 : (-t - b) / ν < (-t - b) / ν' := by
    rw [div_lt_div_iff₀ hν hν']
    nlinarith
  linarith [monotone_stdNormalCDF h3, strictMono_stdNormalCDF h4]

/-- For a gap `d > 0`, a tolerance `δ > 0` and a cap `ν₀ > 0`, some
`0 < ν < ν₀` has `Φ(−d/ν) < δ`. -/
lemma exists_scale_cdf_lt {d δ ν₀ : ℝ} (hd : 0 < d) (hδ : 0 < δ) (hν₀ : 0 < ν₀) :
    ∃ ν : ℝ, 0 < ν ∧ ν < ν₀ ∧ stdNormalCDF (-d / ν) < δ := by
  obtain ⟨x, hx1, hx2⟩ := ((tendsto_stdNormalCDF_atBot.eventually (gt_mem_nhds hδ)).and
    (eventually_lt_atBot (-(d / ν₀)))).exists
  have hx0 : 0 < -x := by have := div_pos hd hν₀; linarith
  refine ⟨d / -x, div_pos hd hx0, ?_, ?_⟩
  · rw [div_lt_iff₀ hx0, ← div_lt_iff₀' hν₀]; linarith
  · rwa [show -d / (d / -x) = x by field_simp]

/-- **`χ` can fall as `ν` rises when `α > 1/2`.** For `1/2 < α < 1` and `b >
0`, there are `0 < ν < ν'` with `χ(b, ν') < χ(b, ν)`, so the restriction `α ≤ 1/2`
in `chi_strictMono_scale` cannot be dropped. -/
theorem chi_not_mono_scale (hα : 1 / 2 < α) (hα1 : α < 1) {b : ℝ} (hb : 0 < b) :
    ∃ ν ν' : ℝ, 0 < ν ∧ ν < ν' ∧ chi α b ν' < chi α b ν := by
  have hα0 : 0 < α := by linarith
  obtain ⟨ν', hν', -, h1⟩ := exists_scale_cdf_lt (d := 2 * b) (δ := α - 1 / 2) (by linarith)
    (by linarith) one_pos
  -- at the half-length `b` the coverage exceeds `1 − α`, so `χ(b, ν') < b`
  have hlt : chi α b ν' < b := by
    by_contra hge
    push Not at hge
    have h2 := chiCover_mono (b := b) hν' hge
    rw [chiCover_chi hα0 hα1 b hν'] at h2
    unfold chiCover at h2
    rw [sub_self, zero_div, stdNormalCDF_zero, show -b - b = -(2 * b) by ring] at h2
    linarith
  -- a small enough `ν` pushes the coverage at `χ(b, ν')` below `1 − α`
  obtain ⟨ν, hν, hνν, h3⟩ := exists_scale_cdf_lt (d := b - chi α b ν') (δ := 1 - α)
    (by linarith) (by linarith) hν'
  refine ⟨ν, ν', hν, hνν, ?_⟩
  by_contra hge
  push Not at hge
  have h4 := one_sub_le_chiCover hα0 b hν hge
  have h5 := chiCover_le_cdf b ν (chi α b ν')
  rw [show chi α b ν' - b = -(b - chi α b ν') by ring] at h5
  linarith

end Proofs

end Viviano

end Papers.arxiv_2310_14983

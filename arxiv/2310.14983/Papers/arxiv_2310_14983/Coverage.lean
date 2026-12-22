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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.InProb
public import Papers.arxiv_2310_14983.Chi
public import Papers.arxiv_2310_14983.Core.Design.SaturationDesign
public import Papers.arxiv_2310_14983.Probability.RinottError
public import Papers.arxiv_2310_14983.Results.Variance
public import Papers.arxiv_2310_14983.WorstCaseVariance

/-!
Viviano et al., Theorem 5.1 (coverage of the bias-aware CI `[τ̂ ± χ(b̄ₙ, σ̄ₙ)]`) and its proof's
Lemma `thm:CBA_CLT` (lines 2094–2184).

Finite-sample pieces, for any finite design:
* `miss_le_chebyshev`: `P(|X − τ| > χ(b̄, σ̄)) ≤ Var X/(q_{1−α}σ̄)²` (the paper's eq.
  `eq:small_nu`).
* `miss_le_normal`: if the standardized statistic is within `R` of `N(0, 1)` in Kolmogorov
  distance, `P(|X − τ| > χ(b̄, σ̄)) ≤ α + 2R` (eq. `eq:large_nu`).

For the Horvitz–Thompson estimator at `p = 1/2`:
* `card_depPair_le` (`WorstCaseVariance.lean`): unit `i` is dependent on at most `(d + 1)²·s`
  units, where `d` bounds the degree and `s` the cluster sizes (the paper's eq. `eq:mi`,
  `mᵢ ≤ 4γ̄N²n/K`).
* `kolmogorov_tauHat`: Rinott's bound for `(τ̂ − Eτ̂)/sd(τ̂)` on the dependency graph
  `Saturation.blockGraph` of the summands `Yᵢ(2Dᵢ − 1)` with block sets `Cᵢ`. **Line 2162.**
  A dependency graph needs each set of summands to be independent of the *whole* set of summands
  not adjacent to it, not only pairwise independence.
  `Saturation.isStrongDependencyGraph_blockGraph` proves that joint statement: summands whose
  cluster sets miss each other read disjoint sets of independent cluster coins.

The asymptotic theorem `coverage_liminf` is Theorem 5.1.
* `K_n → ∞`, which the paper's proof uses without listing it, is derived: with `N_max ≥ 1` the
  stated rate `N_max⁸/K_n → 0` forces it.
* `α < 1/2` is an explicit hypothesis. Theorem 5.1's statement gives no range for `α`; the
  `α ≤ 0.5` comes from Lemma `lem:upper_lower_bound` (line 2204), which the proof invokes. The
  Chebyshev step also divides by `q_{1−α}`, which is `0` at `α = 1/2`. A hand derivation with exact
  computation, not formalized here, indicates that the theorem fails for `1/2 ≤ α < 1`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset MeasureTheory ProbabilityTheory Filter Topology
open Causalean.Experimentation.DesignBased

namespace Viviano

open Probability (rinottErr rinottErr_mono)

section Generic

variable {Ω : Type*} [Fintype Ω] (D : FiniteDesign Ω)

lemma Pr_not (A : Ω → Prop) [DecidablePred A] : D.Pr (fun z => ¬ A z) = 1 - D.Pr A := by
  unfold FiniteDesign.Pr
  rw [D.E_congr (Y := fun z => 1 - FiniteDesign.ind A z) fun z => by
      unfold FiniteDesign.ind; by_cases h : A z <;> simp [h],
    FiniteDesign.E_sub, FiniteDesign.E_const]

variable {α : ℝ}

/-- `0 < q_{1−α}` for `α < 1/2`. -/
lemma quantile_pos (hα0 : 0 < α) (hα : α < 1 / 2) : 0 < stdNormalQuantile (1 - α) :=
  (lt_stdNormalQuantile_iff (by linarith) (by linarith)).mpr (by rw [stdNormalCDF_zero]; linarith)

/-- **The Chebyshev branch** (paper eq. `eq:small_nu`). For a level `0 < α < 1/2`,
a statistic, a target, a bias bound `b̄ ≥ |E X − τ|` and a
positive `σ̄`, `P(|X − τ| > χ(b̄, σ̄)) ≤ Var X/(q_{1−α}σ̄)²`. -/
theorem miss_le_chebyshev (hα0 : 0 < α) (hα : α < 1 / 2) (X : Ω → ℝ) (τ : ℝ) {b σ : ℝ}
    (hb : |D.E X - τ| ≤ b) (hσ : 0 < σ) :
    D.Pr (fun z => chi α b σ < |X z - τ|)
      ≤ D.Var X / (stdNormalQuantile (1 - α) * σ) ^ 2 := by
  set q := stdNormalQuantile (1 - α)
  have hq := quantile_pos hα0 hα
  have hχ : q * σ ≤ chi α b σ - b := by
    have h := (stdNormalQuantile_le_iff (by linarith) (by linarith)).mpr
      (one_sub_le_cdf_chi hα0 b hσ)
    rwa [le_div_iff₀ hσ] at h
  refine le_trans (D.Pr_mono _ (fun z => q * σ ≤ |X z - D.E X|) fun z hz => ?_) ?_
  · have h1 : |X z - τ| ≤ |X z - D.E X| + |D.E X - τ| := by
      have := abs_add_le (X z - D.E X) (D.E X - τ)
      rwa [show X z - D.E X + (D.E X - τ) = X z - τ by ring] at this
    linarith
  · convert D.chebyshev X (mul_pos hq hσ)

/-- **The normal-approximation branch** (paper eq. `eq:large_nu`). For a level
`0 < α ≤ 1/2`, a statistic with positive standard deviation
`ν`, a target, a bias bound `b̄ ≥ |E X − τ|` and `σ̄ ≥ ν`,
if the standardized statistic is within `R` of `N(0, 1)` in Kolmogorov distance, then
`P(|X − τ| > χ(b̄, σ̄)) ≤ α + 2R`. -/
theorem miss_le_normal (hα0 : 0 < α) (hα : α ≤ 1 / 2) (X : Ω → ℝ) (τ : ℝ) {b σ R : ℝ}
    (hν : 0 < Real.sqrt (D.Var X)) (hb : |D.E X - τ| ≤ b) (hσ : Real.sqrt (D.Var X) ≤ σ)
    (hK : ∀ s, |D.Pr (fun z => (X z - D.E X) / Real.sqrt (D.Var X) ≤ s) - stdNormalCDF s| ≤ R) :
    D.Pr (fun z => chi α b σ < |X z - τ|) ≤ α + 2 * R := by
  set ν := Real.sqrt (D.Var X)
  set m := D.E X - τ
  set t := chi α b σ
  have ht : chi α |m| ν ≤ t :=
    (chi_mono_scale hα0 hα (abs_nonneg m) hν.le hσ).trans
      (chi_mono_bias hα0 (hν.trans_le hσ) (abs_nonneg m) hb)
  have hcov : 1 - α ≤ chiCover m ν t := by
    rw [← chiCover_abs]; exact one_sub_le_chiCover hα0 |m| hν ht
  set x1 := (t - m) / ν
  set x2 := (-t - m) / ν
  have hsub : ∀ z, chi α b σ < |X z - τ| →
      (¬ (X z - D.E X) / ν ≤ x1) ∨ (X z - D.E X) / ν ≤ x2 := by
    intro z hz
    rcases lt_abs.mp hz with h | h
    · left
      rw [not_le, div_lt_div_iff_of_pos_right hν]
      simp only [m] at *; linarith
    · right
      rw [div_le_div_iff_of_pos_right hν]
      simp only [m] at *; linarith
  have hmono := D.Pr_mono _ _ hsub
  have hor := D.Pr_or_le (fun z => ¬ (X z - D.E X) / ν ≤ x1)
    (fun z => (X z - D.E X) / ν ≤ x2)
  rw [Pr_not] at hor
  have h1 := (abs_le.mp (hK x1)).1
  have h2 := (abs_le.mp (hK x2)).2
  unfold chiCover at hcov
  linarith

end Generic

section HT

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]
variable (G : Graph U) (clus : U → C)

omit [DecidableEq U] in
/-- With every unit in some cluster, the design variance of a function of an empty population is
zero; so a positive standard deviation forces a nonempty population. -/
lemma card_pos_of_sd_pos (μ : U → (U → Bool) → ℝ)
    (hν : 0 < Real.sqrt ((design (C := C) (1 / 2) (by norm_num) (by norm_num)).Var
      (tauHat (1 / 2) clus μ))) : 0 < Fintype.card U := by
  by_contra h
  have h0 : Fintype.card U = 0 := by omega
  have hz : tauHat (1 / 2) clus μ = fun _ => 0 := by
    funext z; simp [tauHat, h0]
  rw [hz, FiniteDesign.Var_eq] at hν
  simp [FiniteDesign.E_const] at hν

/-- **Rinott's bound for the Horvitz–Thompson estimator.** Under the cluster design with
`p = 1/2`, for outcomes in the paper's class with a positive standard deviation
`ν` of `τ̂`, and a bound `k` on every unit's number of dependent units, the CDF
of `(τ̂ − Eτ̂)/ν` is within `rinottErr k n (4Ψ/(nν))` of `Φ` at every `s`, where
`Ψ = max(|ψ_L|, |ψ_R|)`. The dependency graph is `Saturation.blockGraph` on the summands
`Yᵢ(2Dᵢ − 1)` with block sets `Cᵢ`; its independence is joint over non-adjacent sets
(line 2162). -/
theorem kolmogorov_tauHat {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ)
    (hν : 0 < Real.sqrt ((design (C := C) (1 / 2) (by norm_num) (by norm_num)).Var
      (tauHat (1 / 2) clus μ)))
    {k : ℕ} (hk : ∀ i, (univ.filter fun j => DepPair G clus i j).card ≤ k) (s : ℝ) :
    |(design (C := C) (1 / 2) (by norm_num) (by norm_num)).Pr (fun z =>
        (tauHat (1 / 2) clus μ z - (design (C := C) (1 / 2) (by norm_num) (by norm_num)).E
          (tauHat (1 / 2) clus μ)) / Real.sqrt ((design (C := C) (1 / 2) (by norm_num)
            (by norm_num)).Var (tauHat (1 / 2) clus μ)) ≤ s) - stdNormalCDF s|
      ≤ rinottErr k (Fintype.card U)
          (4 * psiMax ψL ψR / (Fintype.card U * Real.sqrt ((design (C := C) (1 / 2)
            (by norm_num) (by norm_num)).Var (tauHat (1 / 2) clus μ)))) := by
  set Dc : C → FiniteDesign Bool := fun _ => coinDesign (1 / 2) (by norm_num) (by norm_num)
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  have hD : D = prodDesign Dc := rfl
  set T := tauHat (1 / 2) clus μ
  set ν := Real.sqrt (D.Var T)
  set Ψ := psiMax ψL ψR
  have hn := card_pos_of_sd_pos clus μ hν
  set n : ℝ := (Fintype.card U : ℝ)
  have hn' : 0 < n := by simp only [n]; exact_mod_cast hn
  set X' : U → (C → Bool) → ℝ :=
    fun i z => 2 / n * (summand clus μ i z - D.E (summand clus μ i)) / ν
  have hX' : ∀ i, Statistics.DesignBased.ReadsOnly (α := fun _ : C => Bool)
      (closedClusters G clus i) (X' i) :=
    fun i w w' h => by simp only [X']; rw [summand_congr G clus hμ.local_dep i w w' h]
  have hDG := Saturation.isStrongDependencyGraph_blockGraph Dc (closedClusters G clus) X' hX'
  have hdeg : ∀ i, ((Saturation.blockGraph (closedClusters G clus)).neighborSet i).ncard < k := by
    intro i
    have hself : i ∈ univ.filter fun j => DepPair G clus i j :=
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, depPair_of_clus_eq G clus rfl⟩
    have hsub : (Saturation.blockGraph (closedClusters G clus)).neighborSet i ⊆
        ↑((univ.filter fun j => DepPair G clus i j).erase i) := fun j hj =>
      Finset.mem_coe.mpr (Finset.mem_erase.mpr
        ⟨hj.1.symm, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj.2⟩⟩)
    refine (Set.ncard_le_ncard hsub (Finset.finite_toSet _)).trans_lt ?_
    rw [Set.ncard_coe_finset]
    exact (Finset.card_erase_lt_of_mem hself).trans_le (hk i)
  have hbound : ∀ i z, |X' i z| ≤ 4 * Ψ / (n * ν) := by
    intro i z
    have h1 := abs_summand_le G clus hμ i z
    have h2 : |D.E (summand clus μ i)| ≤ Ψ := D.abs_E_le (abs_summand_le G clus hμ i)
    have h3 : |summand clus μ i z - D.E (summand clus μ i)| ≤ 2 * Ψ :=
      (abs_sub _ _).trans (by linarith)
    simp only [X']
    rw [abs_div, abs_mul, abs_of_pos hν, abs_of_pos (by positivity : (0 : ℝ) < 2 / n),
      div_le_div_iff₀ hν (by positivity)]
    calc 2 / n * |summand clus μ i z - D.E (summand clus μ i)| * (n * ν)
        = 2 * |summand clus μ i z - D.E (summand clus μ i)| * ν := by field_simp
      _ ≤ 2 * (2 * Ψ) * ν := by gcongr
      _ = 4 * Ψ * ν := by ring
  have hET : D.E T = 2 / n * ∑ i, D.E (summand clus μ i) := by
    rw [D.E_congr (tauHat_half_eq clus μ), FiniteDesign.E_const_mul, FiniteDesign.E_sum]
  have hsum : ∀ z, Causalean.Mathlib.Probability.SteinMethod.depSum X' z = (T z - D.E T) / ν := by
    intro z
    have hTz : T z = 2 / n * ∑ i, summand clus μ i z := tauHat_half_eq clus μ z
    simp only [Causalean.Mathlib.Probability.SteinMethod.depSum, X']
    rw [hET, hTz, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hmean : ∀ i, ∫ z, X' i z ∂(prodDesign Dc).toMeasure = 0 := fun i => by
    rw [← hD, ← FiniteDesign.E_eq_integral]
    simp only [X', div_eq_mul_inv]
    rw [FiniteDesign.E_mul_const, FiniteDesign.E_const_mul, FiniteDesign.E_sub,
      FiniteDesign.E_const, sub_self, mul_zero, zero_mul]
  have hvar : ∫ z, (Causalean.Mathlib.Probability.SteinMethod.depSum X' z) ^ 2
      ∂(prodDesign Dc).toMeasure = 1 := by
    rw [← hD, ← FiniteDesign.E_eq_integral]
    simp only [hsum]
    rw [show (fun z => ((T z - D.E T) / ν) ^ 2) = fun z => (T z - D.E T) ^ 2 * (1 / ν ^ 2) by
          funext z; field_simp, FiniteDesign.E_mul_const]
    change D.Var T * (1 / ν ^ 2) = 1
    have h2 : ν ^ 2 = D.Var T := Real.sq_sqrt (D.E_nonneg fun _ => sq_nonneg _)
    rw [← h2]
    field_simp
  have h := Causalean.Mathlib.Probability.SteinMethod.abs_map_depSum_Iic_sub_le hDG hdeg
    hbound hmean hvar s
  rw [← stdNormalCDF_eq_measureReal_Iic] at h
  have hconv : ((prodDesign Dc).toMeasure.map
      (Causalean.Mathlib.Probability.SteinMethod.depSum X')).real (Set.Iic s)
      = D.Pr (fun z => (T z - D.E T) / ν ≤ s) := by
    rw [Measure.real, Measure.map_apply (measurable_of_countable _) measurableSet_Iic, hD,
      FiniteDesign.Pr_eq_measureReal, Measure.real]
    congr 2
    ext z
    simp only [Set.mem_preimage, Set.mem_Iic, Set.mem_ofPred_eq, hsum, ← hD]
  rw [hconv] at h
  unfold rinottErr
  exact h

end HT

/-! ### The asymptotic theorem -/

section Asymptotic

/-- Rinott's error vanishes when `k³NB⁴ → 0`, `k²NB³ → 0` and `k ≤ N`. -/
lemma tendsto_rinottErr (k N B : ℕ → ℝ) (hk : ∀ n, 0 ≤ k n) (hB : ∀ n, 0 ≤ B n)
    (hkN : ∀ n, k n ≤ N n)
    (h1 : Tendsto (fun n => k n ^ 3 * N n * B n ^ 4) atTop (𝓝 0))
    (h2 : Tendsto (fun n => k n ^ 2 * N n * B n ^ 3) atTop (𝓝 0)) :
    Tendsto (fun n => rinottErr (k n) (N n) (B n)) atTop (𝓝 0) := by
  have hN : ∀ n, 0 ≤ N n := fun n => (hk n).trans (hkN n)
  have hkB : Tendsto (fun n => k n * B n) atTop (𝓝 0) := by
    refine Causalean.Mathlib.Probability.SteinMethod.tendsto_zero_of_pow_tendsto_zero (p := 3)
      (by norm_num) (fun n => mul_nonneg (hk n) (hB n)) ?_
    refine squeeze_zero (fun n => by have := hk n; have := hB n; positivity) (fun n => ?_) h2
    have := hk n; have := hB n; have := hkN n
    calc (k n * B n) ^ 3 = k n ^ 2 * k n * B n ^ 3 := by ring
      _ ≤ k n ^ 2 * N n * B n ^ 3 := by gcongr
  have hmid : ∀ n, Real.sqrt (N n) * k n ^ ((3 : ℝ) / 2) * B n ^ 2
      = Real.sqrt (k n ^ 3 * N n * B n ^ 4) := by
    intro n
    have hk32 : k n ^ ((3 : ℝ) / 2) = Real.sqrt (k n ^ 3) := by
      rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul (hk n)]; norm_num
    rw [hk32, show B n ^ 4 = (B n ^ 2) ^ 2 by ring,
      Real.sqrt_mul (mul_nonneg (pow_nonneg (hk n) 3) (hN n)),
      Real.sqrt_mul (pow_nonneg (hk n) 3), Real.sqrt_sq (sq_nonneg _)]
    ring
  have hT2 : Tendsto (fun n => Real.sqrt (k n ^ 3 * N n * B n ^ 4)) atTop (𝓝 0) := by
    have := (Real.continuous_sqrt.tendsto 0).comp h1
    rw [Real.sqrt_zero] at this
    exact this
  have := ((hkB.const_mul (Real.sqrt (2 * Real.pi))⁻¹).add (hT2.const_mul 16)).add
    (h2.const_mul 10)
  simp only [mul_zero, add_zero] at this
  refine this.congr fun n => ?_
  unfold rinottErr
  rw [← hmid n]
  ring

section FiniteMiss

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- **The two branches combined** (finite `n`). For outcomes in the class, a
dependency bound `k`, a bias bound, `σ̄ ≥ sd(τ̂)` with
`σ̄ > 0`, a threshold `a > 0` and `0 < α < 1/2`, the miss
probability is at most `max((a/q_{1−α})², α + 2·rinottErr(k, n, 4Ψ/(n a σ̄)))`: Chebyshev if
`sd < aσ̄`, Rinott otherwise. -/
theorem miss_le_max (G : Graph U) (clus : U → C) {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ}
    (hμ : InClass G ψL ψR φ μ) {k : ℕ}
    (hk : ∀ i, (univ.filter fun j => DepPair G clus i j).card ≤ k) {α b σ a : ℝ}
    (hb : |(design (C := C) (1 / 2) (by norm_num) (by norm_num)).E (tauHat (1 / 2) clus μ)
      - gate μ| ≤ b)
    (hσ : Real.sqrt ((design (C := C) (1 / 2) (by norm_num) (by norm_num)).Var
      (tauHat (1 / 2) clus μ)) ≤ σ) (hσ0 : 0 < σ) (ha : 0 < a) (hα0 : 0 < α) (hα : α < 1 / 2) :
    (design (C := C) (1 / 2) (by norm_num) (by norm_num)).Pr
        (fun z => chi α b σ < |tauHat (1 / 2) clus μ z - gate μ|)
      ≤ max ((a / stdNormalQuantile (1 - α)) ^ 2)
          (α + 2 * rinottErr k (Fintype.card U)
            (4 * psiMax ψL ψR / (Fintype.card U * a * σ))) := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set T := tauHat (1 / 2) clus μ
  set ν := Real.sqrt (D.Var T)
  set q := stdNormalQuantile (1 - α)
  have hq := quantile_pos hα0 hα
  by_cases hlt : ν < a * σ
  · refine le_trans ?_ (le_max_left _ _)
    refine (miss_le_chebyshev D hα0 hα T (gate μ) hb hσ0).trans ?_
    have hV : D.Var T = ν ^ 2 := (Real.sq_sqrt (D.E_nonneg fun _ => sq_nonneg _)).symm
    rw [hV, div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
    have hν0 : 0 ≤ ν := Real.sqrt_nonneg _
    have : ν ^ 2 ≤ (a * σ) ^ 2 := pow_le_pow_left₀ hν0 hlt.le 2
    nlinarith [sq_nonneg q, sq_nonneg σ]
  · push Not at hlt
    refine le_trans ?_ (le_max_right _ _)
    have hν : 0 < ν := lt_of_lt_of_le (mul_pos ha hσ0) hlt
    have hn := card_pos_of_sd_pos clus μ hν
    have hn' : (0 : ℝ) < Fintype.card U := by exact_mod_cast hn
    refine (miss_le_normal D hα0 hα.le T (gate μ) hν hb hσ
      (kolmogorov_tauHat G clus hμ hν hk)).trans ?_
    have hΨ := psiMax_nonneg ψL ψR
    have hB : 4 * psiMax ψL ψR / (Fintype.card U * ν)
        ≤ 4 * psiMax ψL ψR / (Fintype.card U * a * σ) := by
      rw [mul_assoc]
      exact div_le_div_of_nonneg_left (by positivity) (by positivity)
        (mul_le_mul_of_nonneg_left hlt hn'.le)
    have := rinottErr_mono (Nat.cast_nonneg k) hn'.le (by positivity) hB
    linarith

end FiniteMiss

section Sequence

variable {U C : ℕ → Type*} [∀ n, Fintype (U n)] [∀ n, DecidableEq (U n)] [∀ n, Fintype (C n)]
  [∀ n, DecidableEq (C n)]

lemma pow_mul_pow_le {r w A B : ℝ} (hr0 : 0 ≤ r) (hr : r ≤ A) (hw0 : 0 ≤ w) (hw : w ≤ B)
    (i j : ℕ) : r ^ i * w ^ j ≤ A ^ i * B ^ j :=
  mul_le_mul (pow_le_pow_left₀ hr0 hr i) (pow_le_pow_left₀ hw0 hw j) (by positivity)
    (pow_nonneg (hr0.trans hr) i)

/-- **Theorem 5.1 (bias-aware CI coverage).** Along a sequence of graphs on nonempty populations,
clusterings and outcomes in the paper's class (Assumptions 1, 2, 4, at
`p = 1/2`), suppose
* cluster sizes are at most `γ̄ n/K_n` with `γ̄ ≥ 0`, `K_n` the number of clusters
  (Assumption 4);
* `N_{n,max} = o(K_n^{1/8})`, written `N_{n,max}⁸/K_n → 0`;
* `b̄ₙ ≥ |τₙ − Eτ̂ₙ|`, `σ̄ₙ ≥ sd(τ̂ₙ)`, and `σ̄ₙ² ≥ η/K_n` eventually for
  some `η > 0` (the paper's `σ̄ₙ² ≥ (η + o(1))/K_n`);
* `0 < α < 1/2` (this proof route needs the strict bound; see the file header).

Then for every `δ > 0`, eventually `P(τₙ ∈ [τ̂ₙ ± χ(b̄ₙ, σ̄ₙ)]) ≥ 1 − α − δ`: the
liminf of the coverage is at least `1 − α`. -/
theorem coverage_liminf [∀ n, Nonempty (U n)] (G : ∀ n, Graph (U n))
    (clus : ∀ n, U n → C n) {ψL ψR : ℝ}
    (φ : ℕ → ℝ) (μ : ∀ n, U n → (U n → Bool) → ℝ) (hμ : ∀ n, InClass (G n) ψL ψR (φ n) (μ n))
    {γ : ℝ} (hγ : 0 ≤ γ) (hsize : ∀ n c, (clusterSize (clus n) c : ℝ)
      ≤ γ * Fintype.card (U n) / Fintype.card (C n))
    (hdeg : Tendsto (fun n => (nMax (G n) : ℝ) ^ 8 / Fintype.card (C n)) atTop (𝓝 0))
    (b σ : ℕ → ℝ)
    (hb : ∀ n, |(design (C := C n) (1 / 2) (by norm_num) (by norm_num)).E
      (tauHat (1 / 2) (clus n) (μ n)) - gate (μ n)| ≤ b n)
    (hσ : ∀ n, Real.sqrt ((design (C := C n) (1 / 2) (by norm_num) (by norm_num)).Var
      (tauHat (1 / 2) (clus n) (μ n))) ≤ σ n)
    {η : ℝ} (hη0 : 0 < η) (hη : ∀ᶠ n in atTop, η / Fintype.card (C n) ≤ σ n ^ 2)
    {α : ℝ} (hα0 : 0 < α) (hα : α < 1 / 2) :
    ∀ δ > 0, ∀ᶠ n in atTop, 1 - α - δ ≤ (design (C := C n) (1 / 2) (by norm_num)
      (by norm_num)).Pr (fun z => |tauHat (1 / 2) (clus n) (μ n) z - gate (μ n)|
        ≤ chi α (b n) (σ n)) := by
  intro δ hδ
  set q := stdNormalQuantile (1 - α)
  have hq := quantile_pos hα0 hα
  set a := q * Real.sqrt δ
  have ha : 0 < a := mul_pos hq (Real.sqrt_pos.mpr hδ)
  have haq : (a / q) ^ 2 = δ := by
    rw [show a / q = Real.sqrt δ from mul_div_cancel_left₀ _ hq.ne', Real.sq_sqrt hδ.le]
  set Ψ := psiMax ψL ψR
  have hΨ := psiMax_nonneg ψL ψR
  set K : ℕ → ℝ := fun n => (Fintype.card (C n) : ℝ)
  set Nn : ℕ → ℝ := fun n => (Fintype.card (U n) : ℝ)
  set Δ : ℕ → ℝ := fun n => (nMax (G n) : ℝ)
  have hΔ1 : ∀ n, 1 ≤ Δ n := fun n => by
    simp only [Δ]; exact_mod_cast le_max_left _ _
  have hK0 : ∀ n, 0 ≤ K n := fun n => Nat.cast_nonneg _
  have hN0 : ∀ n, 0 ≤ Nn n := fun n => Nat.cast_nonneg _
  have hNpos : ∀ n, 0 < Nn n := fun n => by simp only [Nn]; exact_mod_cast Fintype.card_pos
  have hKpos : ∀ n, 0 < K n := fun n => by
    have : Nonempty (C n) := ⟨clus n (Classical.arbitrary (U n))⟩
    simp only [K]; exact_mod_cast Fintype.card_pos
  -- the rate `N_max⁸/K_n → 0` with `N_max ≥ 1` forces `K_n → ∞`
  have hK : Tendsto K atTop atTop := by
    have hinv : Tendsto (fun n => (K n)⁻¹) atTop (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨squeeze_zero (fun n => (inv_pos.mpr (hKpos n)).le)
        (fun n => ?_) hdeg, Eventually.of_forall fun n => inv_pos.mpr (hKpos n)⟩
      rw [inv_eq_one_div]
      exact div_le_div_of_nonneg_right (one_le_pow₀ (hΔ1 n)) (hKpos n).le
    exact hinv.inv_tendsto_nhdsGT_zero.congr fun n => inv_inv _
  -- the neighborhood bound `kₙ = min((d + 1)²·⌊γ̄n/K⌋, n)`
  set sN : ℕ → ℕ := fun n => ⌊γ * Nn n / K n⌋₊
  set kN : ℕ → ℕ := fun n => min ((nMax (G n) + 1) ^ 2 * sN n) (Fintype.card (U n))
  have hkdep : ∀ n i, (univ.filter fun j => DepPair (G n) (clus n) i j).card ≤ kN n := by
    intro n i
    refine le_min (card_depPair_le (G n) (clus n) (fun v => ?_) (fun c => ?_) i)
      (Finset.card_le_univ _)
    · exact (Finset.le_sup (f := fun i => ((G n).N i).card) (Finset.mem_univ v)).trans
        (le_max_right _ _)
    · exact Nat.le_floor (hsize n c)
  set k : ℕ → ℝ := fun n => (kN n : ℝ)
  have hk0 : ∀ n, 0 ≤ k n := fun n => Nat.cast_nonneg _
  have hkN : ∀ n, k n ≤ Nn n := fun n => by simp only [k, Nn]; exact_mod_cast min_le_right _ _
  -- `kₙ K_n ≤ 4γ̄Δ²n`
  have hkle : ∀ n, k n * K n ≤ 4 * γ * Δ n ^ 2 * Nn n := by
    intro n
    have hx : 0 ≤ γ * Nn n / K n := div_nonneg (mul_nonneg hγ (hN0 n)) (hK0 n)
    have hs : (sN n : ℝ) ≤ γ * Nn n / K n := Nat.floor_le hx
    have hk1 : k n ≤ (Δ n + 1) ^ 2 * sN n := by
      simp only [k, Δ]; exact_mod_cast min_le_left _ _
    have h2 : (Δ n + 1) ^ 2 ≤ 4 * Δ n ^ 2 := by nlinarith [hΔ1 n]
    have hKp := hKpos n
    calc k n * K n ≤ (Δ n + 1) ^ 2 * sN n * K n := by gcongr
      _ ≤ 4 * Δ n ^ 2 * (γ * Nn n / K n) * K n := by gcongr
      _ = 4 * γ * Δ n ^ 2 * Nn n := by field_simp
  -- the comparison bound `B̃ₙ = 4Ψ/(n a |σ̄ₙ|)`
  set Bt : ℕ → ℝ := fun n => 4 * Ψ / (Nn n * a * |σ n|)
  have hBt0 : ∀ n, 0 ≤ Bt n := fun n => by have := hN0 n; positivity
  set ρ : ℕ → ℝ := fun n => Δ n ^ 8 / K n
  have hgood : ∀ᶠ n in atTop, 0 < K n ∧ η / K n ≤ σ n ^ 2 :=
    (hK.eventually_gt_atTop 0).and hη
  -- key algebra: with `r = k/n` and `w = 1/σ̄²`
  have hrw : ∀ n, 0 < K n → η / K n ≤ σ n ^ 2 → 0 < Nn n →
      k n / Nn n ≤ 4 * γ * Δ n ^ 2 / K n ∧ 1 / σ n ^ 2 ≤ K n / η ∧ 0 < σ n ^ 2 := by
    intro n hKp hσn hNp
    have hσ2 : 0 < σ n ^ 2 := lt_of_lt_of_le (div_pos hη0 hKp) hσn
    refine ⟨by rw [div_le_div_iff₀ hNp hKp]; linarith [hkle n], ?_, hσ2⟩
    rw [div_le_div_iff₀ hσ2 hη0, one_mul]
    rw [div_le_iff₀ hKp] at hσn
    linarith
  have hT1 : Tendsto (fun n => k n ^ 3 * Nn n * Bt n ^ 4) atTop (𝓝 0) := by
    have hlim : Tendsto (fun n => 256 * Ψ ^ 4 / a ^ 4 * ((4 * γ) ^ 3 / η ^ 2) * ρ n) atTop
        (𝓝 0) := by simpa using hdeg.const_mul (256 * Ψ ^ 4 / a ^ 4 * ((4 * γ) ^ 3 / η ^ 2))
    refine squeeze_zero' (Eventually.of_forall fun n => by
      have := hk0 n; have := hN0 n; have := hBt0 n; positivity) ?_ hlim
    filter_upwards [hgood] with n ⟨hKp, hσn⟩
    have hNp := hNpos n
    obtain ⟨hr, hw, hσ2⟩ := hrw n hKp hσn hNp
    have heq : k n ^ 3 * Nn n * Bt n ^ 4
        = 256 * Ψ ^ 4 / a ^ 4 * ((k n / Nn n) ^ 3 * (1 / σ n ^ 2) ^ 2) := by
      simp only [Bt]
      have hs0 : |σ n| ≠ 0 := abs_ne_zero.mpr (fun h => by simp [h] at hσ2)
      rw [← sq_abs (σ n)]
      field_simp
      ring
    rw [heq, mul_assoc (256 * Ψ ^ 4 / a ^ 4)]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    refine (pow_mul_pow_le (div_nonneg (hk0 n) hNp.le) hr (by positivity) hw 3 2).trans ?_
    have h68 : Δ n ^ 6 ≤ Δ n ^ 8 := pow_le_pow_right₀ (hΔ1 n) (by norm_num)
    simp only [ρ]
    rw [show (4 * γ * Δ n ^ 2 / K n) ^ 3 * (K n / η) ^ 2
        = (4 * γ) ^ 3 / η ^ 2 * (Δ n ^ 6 / K n) by field_simp]
    gcongr
  have hT2sq : Tendsto (fun n => (k n ^ 2 * Nn n * Bt n ^ 3) ^ 2) atTop (𝓝 0) := by
    have hlim : Tendsto (fun n => 4096 * Ψ ^ 6 / a ^ 6 * ((4 * γ) ^ 4 / η ^ 3) * ρ n) atTop
        (𝓝 0) := by simpa using hdeg.const_mul (4096 * Ψ ^ 6 / a ^ 6 * ((4 * γ) ^ 4 / η ^ 3))
    refine squeeze_zero' (Eventually.of_forall fun n => sq_nonneg _) ?_ hlim
    filter_upwards [hgood] with n ⟨hKp, hσn⟩
    have hNp := hNpos n
    obtain ⟨hr, hw, hσ2⟩ := hrw n hKp hσn hNp
    have heq : (k n ^ 2 * Nn n * Bt n ^ 3) ^ 2
        = 4096 * Ψ ^ 6 / a ^ 6 * ((k n / Nn n) ^ 4 * (1 / σ n ^ 2) ^ 3) := by
      simp only [Bt]
      have hs0 : |σ n| ≠ 0 := abs_ne_zero.mpr (fun h => by simp [h] at hσ2)
      rw [← sq_abs (σ n)]
      field_simp
      ring
    rw [heq, mul_assoc (4096 * Ψ ^ 6 / a ^ 6)]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    refine (pow_mul_pow_le (div_nonneg (hk0 n) hNp.le) hr (by positivity) hw 4 3).trans ?_
    simp only [ρ]
    rw [show (4 * γ * Δ n ^ 2 / K n) ^ 4 * (K n / η) ^ 3
        = (4 * γ) ^ 4 / η ^ 3 * (Δ n ^ 8 / K n) by field_simp]
  have hT2 : Tendsto (fun n => k n ^ 2 * Nn n * Bt n ^ 3) atTop (𝓝 0) :=
    Causalean.Mathlib.Probability.SteinMethod.tendsto_zero_of_pow_tendsto_zero (p := 2)
      (by norm_num) (fun n => by have := hk0 n; have := hN0 n; have := hBt0 n; positivity) hT2sq
  have hR := tendsto_rinottErr k Nn Bt hk0 hBt0 hkN hT1 hT2
  filter_upwards [hgood, hR.eventually (gt_mem_nhds (half_pos hδ))] with n ⟨hKp, hσn⟩ hRn
  have hσ2 : 0 < σ n ^ 2 := lt_of_lt_of_le (div_pos hη0 hKp) hσn
  have hσpos : 0 < σ n := by
    rcases lt_or_ge 0 (σ n) with h | h
    · exact h
    · have := (Real.sqrt_nonneg _).trans (hσ n)
      nlinarith
  have hmiss := miss_le_max (G n) (clus n) (hμ n) (hkdep n) (hb n) (hσ n) hσpos ha hα0 hα
  rw [haq] at hmiss
  have hBeq : Bt n = 4 * Ψ / (Fintype.card (U n) * a * σ n) := by
    simp only [Bt, Nn, abs_of_pos hσpos]
  have hmax : max δ (α + 2 * rinottErr (kN n) (Fintype.card (U n))
      (4 * Ψ / (Fintype.card (U n) * a * σ n))) ≤ α + δ := by
    refine max_le (by linarith) ?_
    rw [← hBeq]
    change α + 2 * rinottErr (k n) (Nn n) (Bt n) ≤ α + δ
    linarith
  set D := design (C := C n) (1 / 2) (by norm_num) (by norm_num)
  have hc : D.Pr (fun z => |tauHat (1 / 2) (clus n) (μ n) z - gate (μ n)| ≤ chi α (b n) (σ n))
      = 1 - D.Pr (fun z => chi α (b n) (σ n) < |tauHat (1 / 2) (clus n) (μ n) z - gate (μ n)|) := by
    rw [← Pr_not]
    exact D.Pr_congr _ _ fun z => not_lt.symm
  rw [hc]
  linarith

end Sequence

end Asymptotic

end Viviano

end Papers.arxiv_2310_14983

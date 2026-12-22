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

public import Papers.arxiv_2310_14983.Core.Design.MixtureDesign
public import Papers.arxiv_2310_14983.WorstCaseVariance

/-!
Viviano et al., Theorem `thm:random` (§ "Random outcomes", line 2345; proof in Appendix
`app:proof:thm:random`, lines 2721–2825): random potential outcomes.

**Model.** Outcomes `Yᵢ(d)(ω)` are random through a noise draw `ω` from a finite law `N`
(`FiniteDesign E`), drawn independently of the cluster assignment: the joint law is
`mixDesign (design 1/2) (fun _ => N)` (`jointDesign`). The estimator is the Horvitz–Thompson `τ̂`
on the realized outcomes (`tauRand`). The noise law has finite support, so Gaussian outcomes are
not covered literally; only the first two moments enter.

**Assumptions** (`RandomClass`):
* `ass:first_order_random` + `ass:exposure_restriction` on the means: `μᵢ(d) = E[Yᵢ(d)]` is in the
  class (`mean_mem`).
* `ass:second_moment`: `E[Yᵢ(d)²] = g(E[Yᵢ(d)])` (`second`). The paper asks for `g` non-decreasing
  and Lipschitz; the proof uses only `max_{[ψ_L, ψ_R]} g = g(ψ_R)` (`hgmax`) for the upper bound
  and the Lipschitz bound `g(ψ_R) − g(x) ≤ L_g(ψ_R − x)` on `[ψ_L, ψ_R]` (`hLip`) for the lower
  bound. The paper's Gaussian example `g(μ) = μ² + σ²` is not non-decreasing for `μ < 0`, but it
  satisfies `hgmax` whenever `|ψ_L| ≤ ψ_R`, the case the theorem assumes.
* `ass:weak_correlation`: `‖C(d) − I‖_op ≤ δ` for the correlation matrix `C(d)`, stated as the
  quadratic-form bound `|∑_{i≠j} xᵢxⱼ Cov(Yᵢ(d), Yⱼ(d))| ≤ δ ∑ᵢ xᵢ² Var(Yᵢ(d))` for all `x`
  (`weak`). With `vᵢ = xᵢσᵢ` this is `|vᵀ(C − I)v| ≤ δ‖v‖²`, which for the symmetric `C − I` is
  `‖C − I‖_op ≤ δ` when every `σᵢ > 0`; the covariance form also makes sense when some `σᵢ = 0`.

**Results**, with `T = ψ̄ S + (4g(ψ_R) − ψ̄)/n` and `|ψ_L| ≤ ψ_R`:
* Bias (`bias_tauRand`): exactly the bias of `τ̂` on the means, so Lemma 3.1 applies unchanged.
* Variance, finite sample (`randVar_bounds`): every model in the class has `Var τ̂ ≤ T(1 + κ)`,
  and every model whose means are the paper's `μ*` has `Var τ̂ ≥ T(1 − κ)`, with
  `κ = ((18Ψ + L_g)·locRate + δ g(ψ_R))/Ψ²`.
* MSE (`randMSE_bounds`) with target `T + λφ̄² b_n²` (the paper's `B*(C, 1) + (4g(ψ_R) − ψ̄)/n` at
  `λ = 1`).
* Asymptotic form with `ε = 0` (`randMSE_asymptotic`): if `locRate → 0` (Assumption 3 with
  `ε = 0`) and `δₙ → 0`, then for every `η > 0` eventually the bounds hold with `κ ≤ c η`.

The lower bound is stated for every noise model whose means are `μ*`, not as the existence of one:
whether such a model exists depends on `g`. The witness (`WitnessRandom.lean`) builds one.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset Filter
open Causalean.Experimentation.DesignBased

namespace Viviano

variable {U C E : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C] [Fintype E]

/-- The joint law of the cluster assignment and the outcome noise: the noise
law drawn independently of the assignment at `p = 1/2`. -/
noncomputable def jointDesign (C : Type*) [Fintype C] [DecidableEq C] (N : FiniteDesign E) :
    FiniteDesign ((C → Bool) × E) :=
  mixDesign (design (C := C) (1 / 2) (by norm_num) (by norm_num)) fun _ => N

/-- The Horvitz–Thompson estimator on random outcomes for a clustering and
random potential outcomes. -/
noncomputable def tauRand (clus : U → C) (Y : U → (U → Bool) → E → ℝ) : (C → Bool) × E → ℝ :=
  fun x => tauHat (1 / 2) clus (fun i d => Y i d x.2) x.1

/-- The mean potential outcomes `μᵢ(d) = E[Yᵢ(d)]` under the noise law. -/
noncomputable def meanOut (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ) :
    U → (U → Bool) → ℝ :=
  fun i d => N.E (Y i d)

/-- The paper's assumptions on random outcomes under a noise law: the means
are in the class for a graph, an outcome range and a spillover
bound; the second moment is `g` of the mean; and the correlation matrix is
within `δ` of the identity in quadratic-form sense. -/
structure RandomClass (G : Graph U) (ψL ψR φ δ : ℝ) (g : ℝ → ℝ) (N : FiniteDesign E)
    (Y : U → (U → Bool) → E → ℝ) : Prop where
  mean_mem : InClass G ψL ψR φ (meanOut N Y)
  second : ∀ i d, N.E (fun ω => Y i d ω ^ 2) = g (N.E (Y i d))
  weak : ∀ (d : U → Bool) (x : U → ℝ),
    |∑ i, ∑ j ∈ univ.erase i, x i * x j * N.Cov (Y i d) (Y j d)|
      ≤ δ * ∑ i, x i ^ 2 * N.Var (Y i d)

/-- The paper's variance target `ψ̄ S + (4g(ψ_R) − ψ̄)/n` for a clustering,
the outcome range and the second-moment function. -/
noncomputable def randTarget (clus : U → C) (ψL ψR : ℝ) (g : ℝ → ℝ) : ℝ :=
  psiBar ψL ψR * sizeShare clus + (4 * g ψR - psiBar ψL ψR) / Fintype.card U

/-- The weight of unit `i` in `τ̂` at `p = 1/2`, `(2/n)(2Dᵢ − 1)`, for a
clustering and an assignment. -/
noncomputable def htWeight (clus : U → C) (i : U) (z : C → Bool) : ℝ :=
  (1 / (Fintype.card U : ℝ)) *
    (unitTreatInd clus i z / (1 / 2) - (1 - unitTreatInd clus i z) / (1 - 1 / 2))

section Proofs

variable (G : Graph U) (clus : U → C)

omit [DecidableEq U] [Fintype C] [DecidableEq C] in
lemma tauHat_eq_weights (μ : U → (U → Bool) → ℝ) (z : C → Bool) :
    tauHat (1 / 2) clus μ z = ∑ i, htWeight clus i z * μ i (lift clus z) := by
  unfold tauHat htWeight
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by ring

omit [DecidableEq U] [Fintype C] [DecidableEq C] in
lemma htWeight_sq (i : U) (z : C → Bool) :
    htWeight clus i z ^ 2 = 4 / (Fintype.card U : ℝ) ^ 2 := by
  unfold htWeight
  rcases unitTreatInd_cases clus i z with h | h <;> rw [h] <;> field_simp <;> ring

omit [DecidableEq U] [Fintype C] [DecidableEq C] in
/-- The noise averages out: `E[τ̂ | assignment]` is `τ̂` on the means. -/
lemma E_noise_tauRand (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ) (z : C → Bool) :
    N.E (fun ω => tauRand clus Y (z, ω)) = tauHat (1 / 2) clus (meanOut N Y) z := by
  unfold tauRand
  simp only [tauHat_eq_weights]
  rw [FiniteDesign.E_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [FiniteDesign.E_const_mul]; rfl

omit [DecidableEq U] in
/-- **The bias is unchanged** (line 2728): `E τ̂ − τ` equals the bias of `τ̂` on the
means, for any noise law and random outcomes. -/
theorem bias_tauRand (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ) :
    (jointDesign C N).E (tauRand clus Y) - gate (meanOut N Y) = biasHalf clus (meanOut N Y) := by
  unfold jointDesign biasHalf
  rw [E_mixDesign]
  simp only [E_noise_tauRand clus N Y]

omit [Fintype C] [DecidableEq C] in
/-- The noise variance at a fixed assignment, split into the diagonal and the cross terms. -/
lemma var_noise_tauRand (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ) (z : C → Bool) :
    N.Var (fun ω => tauRand clus Y (z, ω))
      = 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z))
        + ∑ i, ∑ j ∈ univ.erase i, htWeight clus i z * htWeight clus j z
            * N.Cov (Y i (lift clus z)) (Y j (lift clus z)) := by
  unfold tauRand
  simp only [tauHat_eq_weights]
  rw [FiniteDesign.Var_linear_comb, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i), FiniteDesign.Cov_self, ← sq,
    htWeight_sq]

/-- **The law of total variance with noise.** For a model in the class, the variance
of `τ̂` is within `δ·V_noise` of `Var(τ̂ on the means) + V_noise`, where
`V_noise = E_D[(4/n²) ∑ᵢ Var(Yᵢ(D))]`. -/
theorem abs_var_tauRand_sub_le {ψL ψR φ δ : ℝ} {g : ℝ → ℝ} {N : FiniteDesign E}
    {Y : U → (U → Bool) → E → ℝ} (hY : RandomClass G ψL ψR φ δ g N Y) :
    |(jointDesign C N).Var (tauRand clus Y) - varHalf clus (meanOut N Y)
        - (design (C := C) (1 / 2) (by norm_num) (by norm_num)).E
            (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z)))|
      ≤ δ * (design (C := C) (1 / 2) (by norm_num) (by norm_num)).E
            (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z))) := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  have htot : (jointDesign C N).Var (tauRand clus Y)
      = D.E (fun z => N.Var (fun ω => tauRand clus Y (z, ω))) + varHalf clus (meanOut N Y) := by
    unfold jointDesign varHalf
    rw [var_mixDesign]
    simp only [E_noise_tauRand clus N Y]
    rfl
  have hR : ∀ z, |∑ i, ∑ j ∈ univ.erase i, htWeight clus i z * htWeight clus j z
        * N.Cov (Y i (lift clus z)) (Y j (lift clus z))|
      ≤ δ * (4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z))) := by
    intro z
    have h := hY.weak (lift clus z) (fun i => htWeight clus i z)
    simp only [htWeight_sq] at h
    rw [← Finset.mul_sum] at h
    exact h
  rw [htot]
  simp only [var_noise_tauRand clus N Y]
  rw [FiniteDesign.E_add]
  have h1 := D.E_mono fun z => (abs_le.mp (hR z)).1
  have h2 := D.E_mono fun z => (abs_le.mp (hR z)).2
  rw [FiniteDesign.E_neg, FiniteDesign.E_const_mul] at h1
  rw [FiniteDesign.E_const_mul] at h2
  rw [abs_le]
  constructor <;> linarith

/-! ### Pointwise facts about the means -/

omit [Fintype U] in
/-- A mean in the class is within `φ̄` of its value at the corner with the same own treatment. -/
lemma abs_sub_corner_le {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ)
    (hφ : 0 ≤ φ) (i : U) (d : U → Bool) :
    |μ i d - μ i (fun _ => d i)| ≤ φ := by
  have hc := card_div_degC_le_one G i
  have hdeg := G.degC_pos i
  cases hdi : d i
  · refine (hμ.control_side i d hdi).trans ?_
    have hs := sum_ind_le_card G i d
    rw [div_mul_eq_mul_div, div_le_iff₀ hdeg]
    have : ((G.N i).card : ℝ) ≤ G.degC i := le_max_right _ _
    nlinarith
  · refine (hμ.treated_side i d hdi).trans ?_
    have hs : ∑ k ∈ G.N i, (if d k then (0 : ℝ) else 1) ≤ (G.N i).card := by
      rw [sum_untreated]
      have := Finset.sum_nonneg fun k (_ : k ∈ G.N i) =>
        (show (0 : ℝ) ≤ if d k then 1 else 0 by split_ifs <;> norm_num)
      linarith
    rw [div_mul_eq_mul_div, div_le_iff₀ hdeg]
    have : ((G.N i).card : ℝ) ≤ G.degC i := le_max_right _ _
    have h0 : 0 ≤ ∑ k ∈ G.N i, (if d k then (0 : ℝ) else 1) :=
      Finset.sum_nonneg fun k _ => by split_ifs <;> norm_num
    nlinarith

omit [Fintype U] in
/-- `E_D[μᵢ(D)²] ≥ (μᵢ(1)² + μᵢ(0)²)/2 − 2Ψφ̄` for a mean in the class. -/
lemma E_sq_mean_ge {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ)
    (hφ : 0 ≤ φ) (i : U) :
    (μ i (fun _ => true) ^ 2 + μ i (fun _ => false) ^ 2) / 2 - 2 * psiMax ψL ψR * φ
      ≤ (design (C := C) (1 / 2) (by norm_num) (by norm_num)).E
          (fun z => μ i (lift clus z) ^ 2) := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set Ψ := psiMax ψL ψR
  have hb : ∀ d, |μ i d| ≤ Ψ := fun d =>
    abs_le_max_abs_abs (hμ.bounded i d).1 (hμ.bounded i d).2
  have hpt : ∀ z, unitTreatInd clus i z * μ i (fun _ => true) ^ 2
      + (1 - unitTreatInd clus i z) * μ i (fun _ => false) ^ 2 - 2 * Ψ * φ
      ≤ μ i (lift clus z) ^ 2 := by
    intro z
    have hc := abs_sub_corner_le G hμ hφ i (lift clus z)
    have h1 := hb (lift clus z)
    have h2 := hb (fun _ => lift clus z i)
    have key : μ i (fun _ => lift clus z i) ^ 2 - 2 * Ψ * φ ≤ μ i (lift clus z) ^ 2 := by
      have e : μ i (fun _ => lift clus z i) ^ 2 - μ i (lift clus z) ^ 2
          = (μ i (fun _ => lift clus z i) - μ i (lift clus z))
            * (μ i (fun _ => lift clus z i) + μ i (lift clus z)) := by ring
      have := abs_mul (μ i (fun _ => lift clus z i) - μ i (lift clus z))
        (μ i (fun _ => lift clus z i) + μ i (lift clus z))
      have h3 : |μ i (fun _ => lift clus z i) + μ i (lift clus z)| ≤ 2 * Ψ :=
        (abs_add_le _ _).trans (by linarith)
      have h4 : |μ i (fun _ => lift clus z i) - μ i (lift clus z)| ≤ φ := by
        rw [abs_sub_comm]; exact hc
      have h5 := mul_le_mul h4 h3 (abs_nonneg _) hφ
      have h6 := le_abs_self ((μ i (fun _ => lift clus z i) - μ i (lift clus z))
        * (μ i (fun _ => lift clus z i) + μ i (lift clus z)))
      nlinarith
    unfold unitTreatInd treatInd at *
    simp only [lift] at key ⊢
    cases hz : z (clus i) <;> simp only [hz] at key ⊢ <;> norm_num <;> linarith
  have hE := D.E_mono hpt
  rw [FiniteDesign.E_sub, FiniteDesign.E_add, FiniteDesign.E_mul_const, FiniteDesign.E_mul_const,
    FiniteDesign.E_sub, FiniteDesign.E_const, FiniteDesign.E_const,
    E_unitTreatInd_design (C := C) clus (1 / 2) (by norm_num) (by norm_num)] at hE
  linarith

/-! ### Variance bounds -/

/-- `V₀ + (4/n²)∑ᵢ (g(ψ_R) − (μᵢ(1)² + μᵢ(0)²)/2) ≤ ψ̄ S + (4g(ψ_R) − ψ̄)/n` (lines 2797–2815). -/
lemma mainVar_add_noise_le {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ)
    (gR : ℝ) (hU : 0 < Fintype.card U) :
    mainVar clus μ + 4 / (Fintype.card U : ℝ) ^ 2
        * ∑ i, (gR - (μ i (fun _ => true) ^ 2 + μ i (fun _ => false) ^ 2) / 2)
      ≤ psiBar ψL ψR * sizeShare clus + (4 * gR - psiBar ψL ψR) / Fintype.card U := by
  set s : U → ℝ := fun i => μ i (fun _ => true) + μ i (fun _ => false)
  set P := psiBar ψL ψR
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hs : ∀ i, |s i| ≤ 2 * psiMax ψL ψR := by
    intro i
    have h1 := abs_le_max_abs_abs (hμ.bounded i (fun _ => true)).1 (hμ.bounded i _).2
    have h2 := abs_le_max_abs_abs (hμ.bounded i (fun _ => false)).1 (hμ.bounded i _).2
    exact (abs_add_le _ _).trans (by unfold psiMax at *; linarith)
  have hss : ∀ i j, s i * s j ≤ P := by
    intro i j
    have := abs_mul (s i) (s j)
    have h := mul_le_mul (hs i) (hs j) (abs_nonneg _) (by have := psiMax_nonneg ψL ψR; positivity)
    have := le_abs_self (s i * s j)
    simp only [P, psiBar]; nlinarith
  -- the pair sum
  have hpair : ∀ i, ∑ j, (if clus i = clus j then s i * s j else 0)
      ≤ s i ^ 2 + ∑ j, (if clus i = clus j then P else 0) - P := by
    intro i
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),
      ← Finset.add_sum_erase _ (fun j => if clus i = clus j then P else 0) (Finset.mem_univ i)]
    simp only [ite_true]
    have : ∑ j ∈ univ.erase i, (if clus i = clus j then s i * s j else 0)
        ≤ ∑ j ∈ univ.erase i, (if clus i = clus j then P else 0) :=
      Finset.sum_le_sum fun j _ => by split_ifs; exacts [hss i j, le_rfl]
    nlinarith [sq (s i)]
  have hcount : ∑ i, ∑ j, (if clus i = clus j then P else 0)
      = P * ∑ c, (clusterSize clus c : ℝ) ^ 2 := by
    have h := sum_sum_same_cluster clus (fun _ => (1 : ℝ))
    simp only [mul_one] at h
    have hc : ∀ c, clusterTotal clus (fun _ => (1 : ℝ)) c = clusterSize clus c := by
      intro c; simp [clusterTotal, clusterSize]
    simp only [hc] at h
    rw [← h, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by split_ifs <;> simp
  have hmain : mainVar clus μ = 1 / (Fintype.card U : ℝ) ^ 2
      * ∑ i, ∑ j, (if clus i = clus j then s i * s j else 0) := by
    unfold mainVar; rw [sum_sum_same_cluster clus s]
  have hdiag : ∀ i, s i ^ 2 + 4 * (gR - (μ i (fun _ => true) ^ 2 + μ i (fun _ => false) ^ 2) / 2)
      ≤ 4 * gR := by
    intro i; simp only [s]; nlinarith [sq_nonneg (μ i (fun _ => true) - μ i (fun _ => false))]
  have hsum := Finset.sum_le_sum fun i (_ : i ∈ univ) => hpair i
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, hcount] at hsum
  have hd := Finset.sum_le_sum fun i (_ : i ∈ univ) => hdiag i
  rw [Finset.sum_add_distrib, ← Finset.mul_sum] at hd
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hsum hd
  rw [hmain, sizeShare]
  have key : ∑ i, ∑ j, (if clus i = clus j then s i * s j else 0)
      + 4 * ∑ i, (gR - (μ i (fun _ => true) ^ 2 + μ i (fun _ => false) ^ 2) / 2)
      ≤ P * ∑ c, (clusterSize clus c : ℝ) ^ 2 - Fintype.card U * P + Fintype.card U * (4 * gR) := by
    linarith
  have e : 1 / (Fintype.card U : ℝ) ^ 2 * ∑ i, ∑ j, (if clus i = clus j then s i * s j else 0)
      + 4 / (Fintype.card U : ℝ) ^ 2
        * ∑ i, (gR - (μ i (fun _ => true) ^ 2 + μ i (fun _ => false) ^ 2) / 2)
      = (∑ i, ∑ j, (if clus i = clus j then s i * s j else 0)
        + 4 * ∑ i, (gR - (μ i (fun _ => true) ^ 2 + μ i (fun _ => false) ^ 2) / 2))
        / (Fintype.card U : ℝ) ^ 2 := by ring
  rw [e, div_le_iff₀ (by positivity)]
  have e2 : (P * ((∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2)
      + (4 * gR - P) / Fintype.card U) * (Fintype.card U : ℝ) ^ 2
      = P * ∑ c, (clusterSize clus c : ℝ) ^ 2 - Fintype.card U * P
        + Fintype.card U * (4 * gR) := by
    field_simp; ring
  rw [e2]; exact key

/-- **Theorem `thm:random`, variance, upper bound, finite sample.** For a model in the
class with `φ̄ ≥ 0`, `0 ≤ δ`, `g ≤ g(ψ_R)` on `[ψ_L, ψ_R]`
and a nonempty population,
`Var τ̂ ≤ T + 4(2Ψφ̄ + φ̄²)D/n² + (8Ψφ̄ + 4δ g(ψ_R))/n`, with `T = ψ̄ S + (4g(ψ_R) − ψ̄)/n`.
-/
theorem var_tauRand_le {ψL ψR φ δ : ℝ} {g : ℝ → ℝ} {N : FiniteDesign E}
    {Y : U → (U → Bool) → E → ℝ} (hY : RandomClass G ψL ψR φ δ g N Y) (hφ : 0 ≤ φ) (hδ : 0 ≤ δ)
    (hgmax : ∀ x, ψL ≤ x → x ≤ ψR → g x ≤ g ψR) (hU : 0 < Fintype.card U) :
    (jointDesign C N).Var (tauRand clus Y)
      ≤ randTarget clus ψL ψR g
        + 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) * depCount G clus / (Fintype.card U : ℝ) ^ 2
        + (8 * psiMax ψL ψR * φ + 4 * δ * g ψR) / Fintype.card U := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set μ := meanOut N Y
  set Ψ := psiMax ψL ψR
  have hμ := hY.mean_mem
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hvar : ∀ i d, N.Var (Y i d) = g (μ i d) - μ i d ^ 2 := by
    intro i d; rw [FiniteDesign.Var_eq, hY.second]; rfl
  have hvar_le : ∀ i d, N.Var (Y i d) ≤ g ψR - μ i d ^ 2 := by
    intro i d; rw [hvar]; have := hgmax _ (hμ.bounded i d).1 (hμ.bounded i d).2; linarith
  have hvar_le' : ∀ i d, N.Var (Y i d) ≤ g ψR := fun i d => (hvar_le i d).trans
    (by nlinarith [sq_nonneg (μ i d)])
  have h0 := abs_var_tauRand_sub_le G clus hY
  have h1 := abs_var_sub_mainVar_le G clus hφ hμ
  -- the noise term
  have hnoise : D.E (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z)))
      ≤ 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, (g ψR - (μ i (fun _ => true) ^ 2
        + μ i (fun _ => false) ^ 2) / 2 + 2 * Ψ * φ) := by
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
    refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => ?_) (by positivity)
    have h := E_sq_mean_ge G clus hμ hφ i
    calc D.E (fun z => N.Var (Y i (lift clus z)))
        ≤ D.E (fun z => g ψR - μ i (lift clus z) ^ 2) := D.E_mono fun z => hvar_le i _
      _ = g ψR - D.E (fun z => μ i (lift clus z) ^ 2) := by
          rw [FiniteDesign.E_sub, FiniteDesign.E_const]
      _ ≤ _ := by linarith
  have hnoise' : D.E (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z)))
      ≤ 4 * g ψR / Fintype.card U := by
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
    calc 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, D.E (fun z => N.Var (Y i (lift clus z)))
        ≤ 4 / (Fintype.card U : ℝ) ^ 2 * ∑ _i : U, g ψR :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ =>
            (D.E_mono fun z => hvar_le' i _).trans (le_of_eq (FiniteDesign.E_const _ _)))
            (by positivity)
      _ = _ := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; field_simp
  have hC := mainVar_add_noise_le G clus hμ (g ψR) hU
  have hsplit : 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, (g ψR - (μ i (fun _ => true) ^ 2
        + μ i (fun _ => false) ^ 2) / 2 + 2 * Ψ * φ)
      = 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, (g ψR - (μ i (fun _ => true) ^ 2
        + μ i (fun _ => false) ^ 2) / 2) + 8 * Ψ * φ / Fintype.card U := by
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    field_simp; ring
  have hδn : δ * D.E (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z)))
      ≤ δ * (4 * g ψR / Fintype.card U) := mul_le_mul_of_nonneg_left hnoise' hδ
  unfold randTarget
  have e : (8 * Ψ * φ + 4 * δ * g ψR) / (Fintype.card U : ℝ)
      = 8 * Ψ * φ / Fintype.card U + δ * (4 * g ψR / Fintype.card U) := by ring
  rw [e]
  have := (abs_le.mp h0).2
  have := (abs_le.mp h1).2
  linarith

/-- **Theorem `thm:random`, variance, lower bound, finite sample.** For a model whose means are
the paper's `μ*` in the class, with `|ψ_L| ≤ ψ_R`,
`0 ≤ φ̄ ≤ ψ_R − ψ_L`, `0 ≤ δ`, `g ≤ g(ψ_R)` on `[ψ_L, ψ_R]`,
the Lipschitz bound near `ψ_R` and a nonempty population,
`Var τ̂ ≥ T − 4(2Ψφ̄ + φ̄²)D/n² − 4Ψφ̄ S − (4L_gφ̄ + 4δ g(ψ_R))/n`. -/
theorem var_tauRand_ge {ψL ψR φ δ Lg : ℝ} {g : ℝ → ℝ} {N : FiniteDesign E}
    {Y : U → (U → Bool) → E → ℝ} (hY : RandomClass G ψL ψR φ δ g N Y)
    (hmean : meanOut N Y = worstOutcome G ψR φ) (hψ : |ψL| ≤ ψR) (hφ0 : 0 ≤ φ)
    (hφ : φ ≤ ψR - ψL) (hδ : 0 ≤ δ) (hgmax : ∀ x, ψL ≤ x → x ≤ ψR → g x ≤ g ψR)
    (hLip : ∀ x, ψL ≤ x → x ≤ ψR → g ψR - g x ≤ Lg * (ψR - x)) (hLg : 0 ≤ Lg)
    (hU : 0 < Fintype.card U) :
    randTarget clus ψL ψR g
        - 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) * depCount G clus / (Fintype.card U : ℝ) ^ 2
        - 4 * psiMax ψL ψR * φ * sizeShare clus
        - (4 * Lg * φ + 4 * δ * g ψR) / Fintype.card U
      ≤ (jointDesign C N).Var (tauRand clus Y) := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set μ := meanOut N Y
  have hμ := hY.mean_mem
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hR : 0 ≤ ψR := (abs_nonneg _).trans hψ
  have hΨ : psiMax ψL ψR = ψR := by
    unfold psiMax; rw [abs_of_nonneg hR]; exact max_eq_right hψ
  have hP : psiBar ψL ψR = 4 * ψR ^ 2 := by unfold psiBar; rw [hΨ]; ring
  have hvar : ∀ i d, N.Var (Y i d) = g (μ i d) - μ i d ^ 2 := by
    intro i d; rw [FiniteDesign.Var_eq, hY.second]; rfl
  have hvar_le' : ∀ i d, N.Var (Y i d) ≤ g ψR := fun i d => by
    rw [hvar]; have := hgmax _ (hμ.bounded i d).1 (hμ.bounded i d).2
    nlinarith [sq_nonneg (μ i d)]
  -- the attaining means lie in `[ψ_R − φ̄, ψ_R]`
  have hrange : ∀ i d, ψR - φ ≤ μ i d ∧ μ i d ≤ ψR := by
    intro i d
    have hd : μ i d = worstOutcome G ψR φ i d := by rw [hmean]
    rw [hd, worstOutcome_apply]
    have hs0 := treatedShare_nonneg G i d
    have hs1 : treatedShare G i d ≤ (G.N i).card / G.degC i :=
      div_le_div_of_nonneg_right (sum_ind_le_card G i d) (G.degC_pos i).le
    have hc := card_div_degC_le_one G i
    have h' : φ * (G.N i).card / G.degC i = φ * ((G.N i).card / G.degC i) := by ring
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left hs1 hφ0, mul_le_mul_of_nonneg_left hc hφ0,
      mul_nonneg hφ0 hs0]
  have hvar_ge : ∀ i d, g ψR - Lg * φ - ψR ^ 2 ≤ N.Var (Y i d) := by
    intro i d
    rw [hvar]
    obtain ⟨h1, h2⟩ := hrange i d
    have hb := hμ.bounded i d
    have hl := hLip (μ i d) hb.1 hb.2
    have : Lg * (ψR - μ i d) ≤ Lg * φ := mul_le_mul_of_nonneg_left (by linarith) hLg
    have : μ i d ^ 2 ≤ ψR ^ 2 := by
      have : -ψR ≤ μ i d := by have := neg_abs_le ψL; linarith [hb.1]
      nlinarith
    linarith
  have hnoise : 4 * (g ψR - Lg * φ - ψR ^ 2) / Fintype.card U
      ≤ D.E (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z))) := by
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
    calc 4 * (g ψR - Lg * φ - ψR ^ 2) / (Fintype.card U : ℝ)
        = 4 / (Fintype.card U : ℝ) ^ 2 * ∑ _i : U, (g ψR - Lg * φ - ψR ^ 2) := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ =>
            (le_of_eq (FiniteDesign.E_const _ _).symm).trans (D.E_mono fun z => hvar_ge i _))
            (by positivity)
  have hnoise' : D.E (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z)))
      ≤ 4 * g ψR / Fintype.card U := by
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
    calc 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, D.E (fun z => N.Var (Y i (lift clus z)))
        ≤ 4 / (Fintype.card U : ℝ) ^ 2 * ∑ _i : U, g ψR :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ =>
            (D.E_mono fun z => hvar_le' i _).trans (le_of_eq (FiniteDesign.E_const _ _)))
            (by positivity)
      _ = _ := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; field_simp
  have h0 := abs_var_tauRand_sub_le G clus hY
  have h1 := abs_var_sub_mainVar_le G clus hφ0 hμ
  have hm : (2 * ψR - φ) ^ 2 * sizeShare clus ≤ mainVar clus μ := by
    have := mainVar_worstOutcome_ge G clus (ψR := ψR) hφ0
      (by have := neg_abs_le ψL; linarith)
    rwa [hmean]
  have hS := sizeShare_nonneg clus
  have hδn : δ * D.E (fun z => 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, N.Var (Y i (lift clus z)))
      ≤ δ * (4 * g ψR / Fintype.card U) := mul_le_mul_of_nonneg_left hnoise' hδ
  unfold randTarget
  rw [hP, hΨ]
  have e : (4 * Lg * φ + 4 * δ * g ψR) / (Fintype.card U : ℝ)
      = 4 * Lg * φ / Fintype.card U + δ * (4 * g ψR / Fintype.card U) := by ring
  have e2 : (4 * g ψR - 4 * ψR ^ 2) / (Fintype.card U : ℝ)
      = 4 * (g ψR - Lg * φ - ψR ^ 2) / Fintype.card U + 4 * Lg * φ / Fintype.card U := by ring
  rw [e, e2]
  have hsq : 4 * ψR ^ 2 * sizeShare clus - 4 * ψR * φ * sizeShare clus
      ≤ (2 * ψR - φ) ^ 2 * sizeShare clus := by nlinarith [sq_nonneg φ]
  have := (abs_le.mp h0).1
  have := (abs_le.mp h1).1
  rw [hΨ] at this
  linarith

/-- The relative error `κ = ((18Ψ + L_g)·locRate + δ g(ψ_R))/Ψ²` of `thm:random`. -/
noncomputable def randKappa (G : Graph U) (ψL ψR φ δ Lg : ℝ) (g : ℝ → ℝ) : ℝ :=
  ((18 * psiMax ψL ψR + Lg) * locRate G φ + δ * g ψR) / psiMax ψL ψR ^ 2

/-- **Theorem `thm:random`, variance, finite sample, relative form.** For the outcome range
`ψ_L < ψ_R` with `|ψ_L| ≤ ψ_R`, `0 ≤ φ̄ ≤ ψ_R − ψ_L`,
`0 ≤ δ`, `g ≤ g(ψ_R)` on `[ψ_L, ψ_R]` with `g(ψ_R) ≥ ψ_R²`
(the paper's setting implies it by Jensen, because the constant outcome `ψ_R` is in the class; it is
assumed here because the statement fixes one noise law at a time), the
Lipschitz bound near `ψ_R`, and a nonempty population: every model in the
class has `Var τ̂ ≤ T(1 + κ)`, and every model in the class whose means are `μ*` has
`Var τ̂ ≥ T(1 − κ)`, with `T = ψ̄ S + (4g(ψ_R) − ψ̄)/n` and `κ = randKappa`. -/
theorem randVar_bounds {ψL ψR φ δ Lg : ℝ} {g : ℝ → ℝ} (hψ : ψL < ψR) (hsign : |ψL| ≤ ψR)
    (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) (hδ : 0 ≤ δ)
    (hgmax : ∀ x, ψL ≤ x → x ≤ ψR → g x ≤ g ψR) (hgR : ψR ^ 2 ≤ g ψR)
    (hLip : ∀ x, ψL ≤ x → x ≤ ψR → g ψR - g x ≤ Lg * (ψR - x)) (hLg : 0 ≤ Lg)
    (hU : 0 < Fintype.card U) :
    (∀ (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ), RandomClass G ψL ψR φ δ g N Y →
      (jointDesign C N).Var (tauRand clus Y)
        ≤ randTarget clus ψL ψR g * (1 + randKappa G ψL ψR φ δ Lg g)) ∧
    (∀ (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ), RandomClass G ψL ψR φ δ g N Y →
      meanOut N Y = worstOutcome G ψR φ →
      randTarget clus ψL ψR g * (1 - randKappa G ψL ψR φ δ Lg g)
        ≤ (jointDesign C N).Var (tauRand clus Y)) := by
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hR : 0 < ψR := by have := neg_abs_le ψL; linarith
  have hΨ : psiMax ψL ψR = ψR := by
    unfold psiMax; rw [abs_of_pos hR]; exact max_eq_right hsign
  have hP : psiBar ψL ψR = 4 * ψR ^ 2 := by unfold psiBar; rw [hΨ]; ring
  have hS := sizeShare_nonneg clus
  have hS1 : 1 / (Fintype.card U : ℝ) ≤ sizeShare clus := by
    rw [div_le_iff₀ hn]; have := one_le_card_mul_sizeShare clus hU; linarith
  set ρ := locRate G φ
  have hm1 := one_le_min_card_nMax G hU
  have hρφ : φ ≤ ρ := le_mul_of_one_le_right hφ0 hm1
  have hρ0 : 0 ≤ ρ := hφ0.trans hρφ
  have hφΨ : φ ≤ 2 * ψR := by have := neg_abs_le ψL; linarith
  have hg0 : 0 ≤ g ψR := (sq_nonneg _).trans hgR
  -- the dependent-pair error
  have herr : 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) * depCount G clus / (Fintype.card U : ℝ) ^ 2
      ≤ 64 * ψR * ρ * sizeShare clus := by
    rw [hΨ, mul_div_assoc]
    refine (mul_le_mul_of_nonneg_left (depCount_div_le G clus hU) (by positivity)).trans ?_
    have : 2 * ψR * φ + φ ^ 2 ≤ 4 * ψR * φ := by nlinarith
    have hm0 : 0 ≤ min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2) := by linarith
    simp only [ρ, locRate]
    nlinarith [mul_le_mul_of_nonneg_right this (mul_nonneg hm0 hS)]
  have hT : 4 * ψR ^ 2 * sizeShare clus ≤ randTarget clus ψL ψR g := by
    unfold randTarget; rw [hP]
    have : 0 ≤ (4 * g ψR - 4 * ψR ^ 2) / (Fintype.card U : ℝ) :=
      div_nonneg (by linarith) hn.le
    linarith
  have hk : randKappa G ψL ψR φ δ Lg g * (4 * ψR ^ 2 * sizeShare clus)
      = 4 * sizeShare clus * ((18 * ψR + Lg) * ρ + δ * g ψR) := by
    unfold randKappa; rw [hΨ]; simp only [ρ]; field_simp
  have hk0 : 0 ≤ randKappa G ψL ψR φ δ Lg g := by
    unfold randKappa; rw [hΨ]; positivity
  have hkT := mul_le_mul_of_nonneg_left hT hk0
  rw [hk] at hkT
  refine ⟨fun N Y hY => ?_, fun N Y hY hmean => ?_⟩
  · have h := var_tauRand_le G clus hY hφ0 hδ hgmax hU
    rw [hΨ] at h
    have h2 : (8 * ψR * φ + 4 * δ * g ψR) / (Fintype.card U : ℝ)
        ≤ sizeShare clus * (8 * ψR * ρ + 4 * δ * g ψR) := by
      rw [div_eq_mul_one_div, mul_comm]
      exact mul_le_mul hS1 (by nlinarith) (by positivity) hS
    have herr' := herr
    rw [hΨ] at herr'
    have hLρ : 0 ≤ Lg * ρ * sizeShare clus := by positivity
    have e : randTarget clus ψL ψR g * (1 + randKappa G ψL ψR φ δ Lg g)
        = randTarget clus ψL ψR g + randKappa G ψL ψR φ δ Lg g * randTarget clus ψL ψR g := by ring
    rw [e]
    linarith
  · have h := var_tauRand_ge G clus hY hmean hsign hφ0 hφ hδ hgmax hLip hLg hU
    rw [hΨ] at h
    have h2 : (4 * Lg * φ + 4 * δ * g ψR) / (Fintype.card U : ℝ)
        ≤ sizeShare clus * (4 * Lg * ρ + 4 * δ * g ψR) := by
      rw [div_eq_mul_one_div, mul_comm]
      exact mul_le_mul hS1 (by nlinarith) (by positivity) hS
    have h3 : 4 * ψR * φ * sizeShare clus ≤ 4 * ψR * ρ * sizeShare clus := by
      have := mul_le_mul_of_nonneg_left hρφ (by positivity : (0 : ℝ) ≤ 4 * ψR)
      nlinarith
    have herr' := herr
    rw [hΨ] at herr'
    have hψρ : 0 ≤ ψR * ρ * sizeShare clus := by positivity
    have e : randTarget clus ψL ψR g * (1 - randKappa G ψL ψR φ δ Lg g)
        = randTarget clus ψL ψR g - randKappa G ψL ψR φ δ Lg g * randTarget clus ψL ψR g := by ring
    rw [e]
    linarith

/-- **Theorem `thm:random`, MSE, finite sample.** Under the hypotheses of `randVar_bounds` and
a bias weight `λ ≥ 0`: every model in the class has `Var τ̂ + λ bias² ≤
(T + λφ̄² b_n²)(1 + κ)`, and every model in the class whose means are `μ*` has
`|bias| = φ̄ b_n` and `Var τ̂ + λ bias² ≥ (T + λφ̄² b_n²)(1 − κ)`. At `λ = 1` the target is
the paper's `B*(C, 1) + (4g(ψ_R) − ψ̄)/n`. -/
theorem randMSE_bounds {ψL ψR φ δ Lg lam : ℝ} {g : ℝ → ℝ} (hψ : ψL < ψR) (hsign : |ψL| ≤ ψR)
    (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) (hδ : 0 ≤ δ)
    (hgmax : ∀ x, ψL ≤ x → x ≤ ψR → g x ≤ g ψR) (hgR : ψR ^ 2 ≤ g ψR)
    (hLip : ∀ x, ψL ≤ x → x ≤ ψR → g ψR - g x ≤ Lg * (ψR - x)) (hLg : 0 ≤ Lg)
    (hU : 0 < Fintype.card U) (hlam : 0 ≤ lam) :
    (∀ (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ), RandomClass G ψL ψR φ δ g N Y →
      (jointDesign C N).Var (tauRand clus Y)
          + lam * ((jointDesign C N).E (tauRand clus Y) - gate (meanOut N Y)) ^ 2
        ≤ (randTarget clus ψL ψR g + lam * φ ^ 2 * G.bn clus ^ 2)
          * (1 + randKappa G ψL ψR φ δ Lg g)) ∧
    (∀ (N : FiniteDesign E) (Y : U → (U → Bool) → E → ℝ), RandomClass G ψL ψR φ δ g N Y →
      meanOut N Y = worstOutcome G ψR φ →
      |(jointDesign C N).E (tauRand clus Y) - gate (meanOut N Y)| = φ * G.bn clus ∧
      (randTarget clus ψL ψR g + lam * φ ^ 2 * G.bn clus ^ 2)
          * (1 - randKappa G ψL ψR φ δ Lg g)
        ≤ (jointDesign C N).Var (tauRand clus Y)
          + lam * ((jointDesign C N).E (tauRand clus Y) - gate (meanOut N Y)) ^ 2) := by
  obtain ⟨hup, hlo⟩ := randVar_bounds G clus (E := E) hψ hsign hφ0 hφ hδ hgmax hgR hLip hLg hU
  have hR : 0 < ψR := by
    have := neg_abs_le ψL; linarith
  have hk0 : 0 ≤ randKappa G ψL ψR φ δ Lg g := by
    unfold randKappa
    have hΨ : 0 < psiMax ψL ψR := psiMax_pos hψ
    have hg0 : 0 ≤ g ψR := (sq_nonneg _).trans hgR
    have : 0 ≤ locRate G φ := mul_nonneg hφ0 (le_min (Nat.cast_nonneg _) (by positivity))
    positivity
  have hB : 0 ≤ lam * φ ^ 2 * G.bn clus ^ 2 := by positivity
  refine ⟨fun N Y hY => ?_, fun N Y hY hmean => ?_⟩
  · have h := hup N Y hY
    rw [bias_tauRand]
    have hb := abs_bias_le G clus ψL ψR φ (1 / 2) (by norm_num) (by norm_num) _ hY.mean_mem
    have hsq : biasHalf clus (meanOut N Y) ^ 2 ≤ (φ * G.bn clus) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hb 2
    nlinarith [mul_le_mul_of_nonneg_left hsq hlam]
  · have h := hlo N Y hY hmean
    have hb : |(jointDesign C N).E (tauRand clus Y) - gate (meanOut N Y)| = φ * G.bn clus := by
      rw [bias_tauRand, hmean]
      unfold biasHalf worstOutcome
      rw [bias_linearOutcome_equal G clus _ 0 φ (1 / 2) (by norm_num) (by norm_num), abs_mul,
        abs_neg, abs_of_nonneg hφ0, abs_of_nonneg (G.bn_mem_Icc clus).1]
    refine ⟨hb, ?_⟩
    have hsq : ((jointDesign C N).E (tauRand clus Y) - gate (meanOut N Y)) ^ 2
        = (φ * G.bn clus) ^ 2 := by rw [← sq_abs, hb]
    rw [hsq]
    nlinarith

end Proofs

/-! ### The asymptotic form, `ε = 0` -/

section Sequence

variable {U C E : ℕ → Type*} [∀ n, Fintype (U n)] [∀ n, DecidableEq (U n)]
  [∀ n, Fintype (C n)] [∀ n, DecidableEq (C n)] [∀ n, Fintype (E n)]

/-- **Theorem `thm:random`, asymptotic form.** Along a sequence of graphs and
clusterings with a fixed outcome range and second-moment
function, spillover bounds and correlation bounds
`δₙ ≥ 0`, suppose Assumption 3 with `ε = 0` and `δₙ → 0`. Then
for every `η > 0`, eventually every model in the class has `Var τ̂ + λ bias² ≤ Bₙ(1 + cη)`
and every model in the class with means `μ*` has `|bias| = φ̄ₙ b_n` and
`Var τ̂ + λ bias² ≥ Bₙ(1 − cη)`, where `Bₙ = ψ̄ S + (4g(ψ_R) − ψ̄)/n + λφ̄ₙ² b_n²` and
`c = (18Ψ + L_g + g(ψ_R))/Ψ²`: the paper's `(1 + o(1))`. `λ = 0` is the variance statement. -/
theorem randMSE_asymptotic (G : ∀ n, Graph (U n)) (clus : ∀ n, U n → C n) (φ δ : ℕ → ℝ)
    {ψL ψR Lg lam : ℝ} {g : ℝ → ℝ} (hψ : ψL < ψR) (hsign : |ψL| ≤ ψR)
    (hφ0 : ∀ n, 0 ≤ φ n) (hφ : ∀ n, φ n ≤ ψR - ψL) (hδ : ∀ n, 0 ≤ δ n)
    (hgmax : ∀ x, ψL ≤ x → x ≤ ψR → g x ≤ g ψR) (hgR : ψR ^ 2 ≤ g ψR)
    (hLip : ∀ x, ψL ≤ x → x ≤ ψR → g ψR - g x ≤ Lg * (ψR - x)) (hLg : 0 ≤ Lg)
    (hU : ∀ n, 0 < Fintype.card (U n)) (hlam : 0 ≤ lam)
    (hloc : ∀ η > 0, ∀ᶠ n in atTop, locRate (G n) (φ n) ≤ η)
    (hδlim : ∀ η > 0, ∀ᶠ n in atTop, δ n ≤ η) :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ (N : FiniteDesign (E n)) (Y : U n → (U n → Bool) → E n → ℝ),
        RandomClass (G n) ψL ψR (φ n) (δ n) g N Y →
        (jointDesign (C n) N).Var (tauRand (clus n) Y)
            + lam * ((jointDesign (C n) N).E (tauRand (clus n) Y) - gate (meanOut N Y)) ^ 2
          ≤ (randTarget (clus n) ψL ψR g + lam * φ n ^ 2 * (G n).bn (clus n) ^ 2)
            * (1 + (18 * psiMax ψL ψR + Lg + g ψR) / psiMax ψL ψR ^ 2 * η)) ∧
      (∀ (N : FiniteDesign (E n)) (Y : U n → (U n → Bool) → E n → ℝ),
        RandomClass (G n) ψL ψR (φ n) (δ n) g N Y → meanOut N Y = worstOutcome (G n) ψR (φ n) →
        |(jointDesign (C n) N).E (tauRand (clus n) Y) - gate (meanOut N Y)|
            = φ n * (G n).bn (clus n) ∧
        (randTarget (clus n) ψL ψR g + lam * φ n ^ 2 * (G n).bn (clus n) ^ 2)
            * (1 - (18 * psiMax ψL ψR + Lg + g ψR) / psiMax ψL ψR ^ 2 * η)
          ≤ (jointDesign (C n) N).Var (tauRand (clus n) Y)
            + lam * ((jointDesign (C n) N).E (tauRand (clus n) Y) - gate (meanOut N Y)) ^ 2) := by
  intro η hη
  filter_upwards [hloc η hη, hδlim η hη] with n hn hdn
  obtain ⟨hup, hlo⟩ := randMSE_bounds (G n) (clus n) (E := E n) hψ hsign (hφ0 n) (hφ n) (hδ n)
    hgmax hgR hLip hLg (hU n) hlam
  have hΨ : 0 < psiMax ψL ψR := psiMax_pos hψ
  have hg0 : 0 ≤ g ψR := (sq_nonneg _).trans hgR
  have hk : randKappa (G n) ψL ψR (φ n) (δ n) Lg g
      ≤ (18 * psiMax ψL ψR + Lg + g ψR) / psiMax ψL ψR ^ 2 * η := by
    unfold randKappa
    rw [div_mul_eq_mul_div]
    apply div_le_div_of_nonneg_right _ (by positivity)
    have := mul_le_mul_of_nonneg_left hn (by positivity : (0 : ℝ) ≤ 18 * psiMax ψL ψR + Lg)
    have := mul_le_mul_of_nonneg_right hdn hg0
    nlinarith
  have hB : 0 ≤ randTarget (clus n) ψL ψR g + lam * φ n ^ 2 * (G n).bn (clus n) ^ 2 := by
    unfold randTarget
    have hR : 0 < ψR := by
      have := neg_abs_le ψL; linarith
    have hPs : psiBar ψL ψR = 4 * ψR ^ 2 := by
      unfold psiBar psiMax; rw [abs_of_pos hR, max_eq_right hsign]; ring
    have := sizeShare_nonneg (clus n)
    have : 0 ≤ (4 * g ψR - psiBar ψL ψR) / (Fintype.card (U n) : ℝ) :=
      div_nonneg (by rw [hPs]; linarith) (Nat.cast_nonneg _)
    have : 0 ≤ psiBar ψL ψR := by unfold psiBar; positivity
    positivity
  refine ⟨fun N Y hY => (hup N Y hY).trans (mul_le_mul_of_nonneg_left (by linarith) hB),
    fun N Y hY hm => ⟨(hlo N Y hY hm).1, le_trans (mul_le_mul_of_nonneg_left (by linarith) hB)
      (hlo N Y hY hm).2⟩⟩

end Sequence

end Viviano

end Papers.arxiv_2310_14983

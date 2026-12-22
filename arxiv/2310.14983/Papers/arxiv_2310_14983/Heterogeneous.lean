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

public import Papers.arxiv_2310_14983.WorstCaseVariance
public import Mathlib.Algebra.Order.Chebyshev

/-!
Viviano et al., Theorem `thm:worst_case_heterogeneous` (§ "Relaxing the ex-ante symmetry",
line 2394; proof in Appendix `proof:heterogeneity`, lines 2830–2865), under Assumption
`ass:exposure_restriction_heterogeneous` (line 2378): unit-specific ranges `[ψ_{Li}, ψ_{Ri}]` and
spillover weights `αᵢ ∈ [α̲, 1]`, with `φ̄ ≤ minᵢ (ψ_{Ri} − ψ_{Li})`.

Notation: `ψ̄ᵢ = 2 max(|ψ_{Li}|, |ψ_{Ri}|)` (`psiBarI`), the leading term
`L = ∑ₖ (nₖ²/n²)((1/nₖ)∑_{i∈k} ψ̄ᵢ)² = (1/n²) ∑ₖ (∑_{i∈k} ψ̄ᵢ)²` (`hetLead`), and the weighted
cut share `b_{n,α} = (1/n) ∑ᵢ αᵢ cutᵢ/|Nᵢ|` (`bnAlpha`).

* **Bias** (`abs_biasHalf_het_le`, `biasHalf_hetOutcome`): every outcome in the class has
  `|bias| ≤ φ̄ b_{n,α}`, with equality for the paper's construction (eq.
  `eq:worst_case_heterogeneous`, `hetOutcome`).
* **Variance, finite sample** (`hetVar_bounds`): if every unit is dependent on at most `M` units,
  the worst-case variance is `L` up to `10φ̄ M (∑ᵢ ψ̄ᵢ)/n²`. The pair `(i, j)` contributes an error
  of at most `φ̄(ψ̄ᵢ + ψ̄ⱼ)` (`abs_cov_summand_sub_het_le`), so only the sum of the `ψ̄ᵢ` enters.
* **The paper's relative form** (`het_rel`, `het_asymptotic`): with cluster sizes at most `γ̄ n/K`
  and `(1/n)∑ ψ̄ᵢ ≥ ψ̲ > 0`, bias, variance and MSE hold together for one attaining outcome, with
  relative error `κ = 40γ̄·locRate/ψ̲`, which is `O(ε)` under Assumption 3.
* **The sign hypothesis is needed** (`mixed_sign_counterexample`): with `|ψ_{R1}| > |ψ_{L1}|` but
  `|ψ_{L2}| > |ψ_{R2}|` in one cluster, and no spillovers (`φ̄ = 0`, so the `O(ε)` remainder is 0),
  every outcome has `Var τ̂ ≤ 1` while `L = 4`.

The paper's proof cites "the proof of Lemma 3.2" (line 2842) for the covariance error. That proof
uses one bound on all outcomes, while here only the average of the `ψ̄ᵢ` is bounded; the count
above fills the step, so no uniform bound on the ranges is needed. The paper's upper bound on the
average, `maxᵢ αᵢ = 1`, and `α̲ > 0` are not used.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset Filter
open Causalean.Experimentation.DesignBased

namespace Viviano

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- The paper's heterogeneous outcome class (Assumption
`ass:exposure_restriction_heterogeneous`) for a graph, unit ranges,
a spillover bound and spillover weights: outcomes depend only on the unit's
own and its neighbors' treatments, lie in `[ψ_{Li}, ψ_{Ri}]`, and move by at most `φ̄ αᵢ/|Nᵢ|` per
treated (untreated) neighbor away from the all-control (all-treated) value. -/
structure InClassHet (G : Graph U) (ψL ψR : U → ℝ) (φ : ℝ) (α : U → ℝ)
    (μ : U → (U → Bool) → ℝ) : Prop where
  local_dep : ∀ i d d', (∀ j, (j = i ∨ j ∈ G.N i) → d j = d' j) → μ i d = μ i d'
  bounded : ∀ i d, ψL i ≤ μ i d ∧ μ i d ≤ ψR i
  control_side : ∀ i d, d i = false →
    |μ i d - μ i (fun _ => false)| ≤
      φ * α i / G.degC i * ∑ k ∈ G.N i, (if d k then (1 : ℝ) else 0)
  treated_side : ∀ i d, d i = true →
    |μ i d - μ i (fun _ => true)| ≤
      φ * α i / G.degC i * ∑ k ∈ G.N i, (if d k then (0 : ℝ) else 1)

/-- The weighted cut share `b_{n,α} = (1/n) ∑ᵢ αᵢ cutᵢ/|Nᵢ|` for a graph, a
clustering and spillover weights. -/
noncomputable def bnAlpha (G : Graph U) (clus : U → C) (α : U → ℝ) : ℝ :=
  (1 / (Fintype.card U : ℝ)) * ∑ i, α i * (G.cut clus i : ℝ) / G.degC i

/-- The unit scale `ψ̄ᵢ = 2 max(|ψ_{Li}|, |ψ_{Ri}|)` for unit ranges at
a unit. -/
noncomputable def psiBarI (ψL ψR : U → ℝ) (i : U) : ℝ := 2 * psiMax (ψL i) (ψR i)

/-- The leading variance term `(1/n²) ∑ₖ (∑_{i∈k} ψ̄ᵢ)²` of the theorem for a
clustering and unit ranges. -/
noncomputable def hetLead (clus : U → C) (ψL ψR : U → ℝ) : ℝ :=
  (1 / (Fintype.card U : ℝ) ^ 2) * ∑ c, clusterTotal clus (psiBarI ψL ψR) c ^ 2

/-- The paper's attaining outcome (eq. `eq:worst_case_heterogeneous`):
`ψ_{Ri} − φ̄ αᵢ·(untreated share of neighbors)`, for a graph, upper ends,
a spillover bound and weights. -/
noncomputable def hetOutcome (G : Graph U) (ψR : U → ℝ) (φ : ℝ) (α : U → ℝ) :
    U → (U → Bool) → ℝ :=
  fun i d => worstOutcome G (ψR i) (φ * α i) i d

section Proofs

variable (G : Graph U) (clus : U → C)

/-! ### Reductions to the homogeneous class -/

omit [Fintype U] in
/-- An outcome in the heterogeneous class is in the homogeneous class on any range containing
all unit ranges, with spillover bound `φ̄` (since `αᵢ ≤ 1`). -/
lemma InClassHet.toInClass {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ} {μ : U → (U → Bool) → ℝ}
    (h : InClassHet G ψL ψR φ α μ) {lo hi : ℝ} (hlo : ∀ i, lo ≤ ψL i) (hhi : ∀ i, ψR i ≤ hi)
    (hφ : 0 ≤ φ) (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1) : InClass G lo hi φ μ where
  local_dep := h.local_dep
  bounded i d := ⟨(hlo i).trans (h.bounded i d).1, (h.bounded i d).2.trans (hhi i)⟩
  control_side i d hd := by
    refine (h.control_side i d hd).trans (mul_le_mul_of_nonneg_right ?_
      (Finset.sum_nonneg fun k _ => by split_ifs <;> norm_num))
    exact div_le_div_of_nonneg_right (mul_le_of_le_one_right hφ (hα i).2) (G.degC_pos i).le
  treated_side i d hd := by
    refine (h.treated_side i d hd).trans (mul_le_mul_of_nonneg_right ?_
      (Finset.sum_nonneg fun k _ => by split_ifs <;> norm_num))
    exact div_le_div_of_nonneg_right (mul_le_of_le_one_right hφ (hα i).2) (G.degC_pos i).le

omit [Fintype U] in
/-- One unit of a heterogeneous outcome, the others set to `0`, is in the homogeneous class with
spillover bound `φ̄ αᵢ`. -/
lemma InClassHet.unit {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ} {μ : U → (U → Bool) → ℝ}
    (h : InClassHet G ψL ψR φ α μ) (hφα : ∀ i, 0 ≤ φ * α i) (i : U) :
    InClass G (min (ψL i) 0) (max (ψR i) 0) (φ * α i)
      (fun j => if j = i then μ i else fun _ => 0) where
  local_dep j d d' hd := by
    by_cases hj : j = i
    · subst hj; simp only [ite_true]; exact h.local_dep j d d' hd
    · simp [hj]
  bounded j d := by
    by_cases hj : j = i
    · subst hj; simp only [ite_true]
      exact ⟨(min_le_left _ _).trans (h.bounded j d).1, (h.bounded j d).2.trans (le_max_left _ _)⟩
    · simp [hj]
  control_side j d hd := by
    by_cases hj : j = i
    · subst hj; simp only [ite_true]; exact h.control_side j d hd
    · simp only [hj, ite_false, sub_self, abs_zero]
      exact mul_nonneg (div_nonneg (hφα i) (G.degC_pos j).le)
        (Finset.sum_nonneg fun k _ => by split_ifs <;> norm_num)
  treated_side j d hd := by
    by_cases hj : j = i
    · subst hj; simp only [ite_true]; exact h.treated_side j d hd
    · simp only [hj, ite_false, sub_self, abs_zero]
      exact mul_nonneg (div_nonneg (hφα i) (G.degC_pos j).le)
        (Finset.sum_nonneg fun k _ => by split_ifs <;> norm_num)

omit [Fintype U] in
/-- The paper's construction is in the class when `0 ≤ φ̄ ≤ ψ_{Ri} − ψ_{Li}` and
`0 ≤ αᵢ ≤ 1`. -/
lemma hetOutcome_inClassHet {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ} (hφ0 : 0 ≤ φ)
    (hφ : ∀ i, φ ≤ ψR i - ψL i) (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1) :
    InClassHet G ψL ψR φ α (hetOutcome G ψR φ α) := by
  have hi : ∀ i, InClass G (ψL i) (ψR i) (φ * α i) (worstOutcome G (ψR i) (φ * α i)) :=
    fun i => worstOutcome_inClass G (ψL i) (ψR i) (φ * α i) (mul_nonneg hφ0 (hα i).1)
      ((mul_le_of_le_one_right hφ0 (hα i).2).trans (hφ i))
  exact ⟨fun i => (hi i).local_dep i, fun i => (hi i).bounded i, fun i => (hi i).control_side i,
    fun i => (hi i).treated_side i⟩

/-! ### The negated outcome (the case `|ψ_{Li}| ≥ |ψ_{Ri}|`) -/

omit [Fintype U] in
lemma inClassHet_negOutcome {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ} {μ : U → (U → Bool) → ℝ}
    (h : InClassHet G ψL ψR φ α μ) :
    InClassHet G (fun i => -ψR i) (fun i => -ψL i) φ α (negOutcome μ) where
  local_dep i d d' hd := by simp only [negOutcome, h.local_dep i d d' hd]
  bounded i d := by
    simp only [negOutcome]; exact ⟨neg_le_neg (h.bounded i d).2, neg_le_neg (h.bounded i d).1⟩
  control_side i d hd := by
    simp only [negOutcome]
    rw [show -μ i d - -μ i (fun _ => false) = -(μ i d - μ i (fun _ => false)) by ring, abs_neg]
    exact h.control_side i d hd
  treated_side i d hd := by
    simp only [negOutcome]
    rw [show -μ i d - -μ i (fun _ => true) = -(μ i d - μ i (fun _ => true)) by ring, abs_neg]
    exact h.treated_side i d hd

omit [Fintype U] [DecidableEq U] in
lemma psiBarI_neg (ψL ψR : U → ℝ) :
    psiBarI (fun i => -ψR i) (fun i => -ψL i) = psiBarI ψL ψR := by
  funext i; unfold psiBarI psiMax; rw [abs_neg, abs_neg, max_comm]

omit [DecidableEq U] in
lemma hetLead_neg (ψL ψR : U → ℝ) :
    hetLead clus (fun i => -ψR i) (fun i => -ψL i) = hetLead clus ψL ψR := by
  unfold hetLead; rw [psiBarI_neg]

/-! ### Bias -/

/-- **Worst-case bias, upper bound.** For outcomes in the heterogeneous class with
`φ̄ αᵢ ≥ 0`, `|bias| ≤ φ̄ b_{n,α}`. -/
theorem abs_biasHalf_het_le {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ} {μ : U → (U → Bool) → ℝ}
    (hμ : InClassHet G ψL ψR φ α μ) (hφα : ∀ i, 0 ≤ φ * α i) :
    |biasHalf clus μ| ≤ φ * bnAlpha G clus α := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  have hn : 0 ≤ 1 / (Fintype.card U : ℝ) := by positivity
  have hunit : ∀ i, |D.E (fun z => (unitTreatInd clus i z / (1 / 2)
        - (1 - unitTreatInd clus i z) / (1 - 1 / 2)) * μ i (lift clus z))
        - (μ i (fun _ => true) - μ i (fun _ => false))|
      ≤ φ * α i * G.cut clus i / G.degC i := by
    intro i
    have h := abs_E_unit_sub_le G clus _ _ _ (1 / 2) (by norm_num) (by norm_num) _
      (hμ.unit G hφα i) i
    simp only [↓reduceIte] at h
    exact h
  have hE : D.E (tauHat (1 / 2) clus μ) = (1 / (Fintype.card U : ℝ)) * ∑ i, D.E
      (fun z => (unitTreatInd clus i z / (1 / 2) - (1 - unitTreatInd clus i z) / (1 - 1 / 2)) *
        μ i (lift clus z)) := by
    unfold tauHat
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
  unfold biasHalf
  rw [hE, gate, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul, abs_of_nonneg hn]
  refine (mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hn).trans ?_
  refine (mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => hunit i) hn).trans
    (le_of_eq ?_)
  rw [bnAlpha, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-- **Worst-case bias, attainment.** The paper's construction has bias exactly
`−φ̄ b_{n,α}`. -/
theorem biasHalf_hetOutcome (ψR : U → ℝ) (φ : ℝ) (α : U → ℝ) :
    biasHalf clus (hetOutcome G ψR φ α) = -(φ * bnAlpha G clus α) := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  have hunit : ∀ i, D.E (fun z => (unitTreatInd clus i z / (1 / 2)
        - (1 - unitTreatInd clus i z) / (1 - 1 / 2)) * hetOutcome G ψR φ α i (lift clus z))
        - (hetOutcome G ψR φ α i (fun _ => true) - hetOutcome G ψR φ α i (fun _ => false))
      = -(φ * α i * G.cut clus i / G.degC i) := by
    intro i
    have hE := E_integrand G clus (fun j => ψR i - φ * α i * (G.N j).card / G.degC j) 0
      (φ * α i) (φ * α i) (1 / 2) (by norm_num) (by norm_num) i
    have h1 : hetOutcome G ψR φ α i (fun _ => true) - hetOutcome G ψR φ α i (fun _ => false)
        = φ * α i * (G.N i).card / G.degC i := by
      unfold hetOutcome
      rw [worstOutcome_apply, worstOutcome_apply]
      simp only [treatedShare, ite_true, Bool.false_eq_true, ite_false, Finset.sum_const,
        nsmul_eq_mul, mul_one]
      ring
    have hdeg := (G.degC_pos i).ne'
    change D.E (fun z => (unitTreatInd clus i z / (1 / 2)
        - (1 - unitTreatInd clus i z) / (1 - 1 / 2)) *
          linearOutcome G (fun j => ψR i - φ * α i * (G.N j).card / G.degC j) 0
            (φ * α i) (φ * α i) i (lift clus z)) - _ = _
    rw [hE, h1]
    field_simp
    ring
  have hE : D.E (tauHat (1 / 2) clus (hetOutcome G ψR φ α)) = (1 / (Fintype.card U : ℝ)) *
      ∑ i, D.E (fun z => (unitTreatInd clus i z / (1 / 2)
        - (1 - unitTreatInd clus i z) / (1 - 1 / 2)) * hetOutcome G ψR φ α i (lift clus z)) := by
    unfold tauHat
    rw [FiniteDesign.E_const_mul, FiniteDesign.E_sum]
  unfold biasHalf
  rw [hE, gate, ← mul_sub, ← Finset.sum_sub_distrib]
  simp only [hunit]
  rw [bnAlpha]
  simp only [Finset.mul_sum, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-! ### The leading term -/

/-- Every outcome in the class has `V₀ ≤ L` (line 2846). -/
theorem mainVar_le_hetLead {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ} {μ : U → (U → Bool) → ℝ}
    (hμ : InClassHet G ψL ψR φ α μ) : mainVar clus μ ≤ hetLead clus ψL ψR := by
  set s : U → ℝ := fun i => μ i (fun _ => true) + μ i (fun _ => false)
  have hs : ∀ i, |s i| ≤ psiBarI ψL ψR i := by
    intro i
    have h1 := abs_le_max_abs_abs (hμ.bounded i (fun _ => true)).1 (hμ.bounded i _).2
    have h2 := abs_le_max_abs_abs (hμ.bounded i (fun _ => false)).1 (hμ.bounded i _).2
    unfold psiBarI psiMax
    exact (abs_add_le _ _).trans (by linarith)
  have hc : ∀ c, clusterTotal clus s c ^ 2 ≤ clusterTotal clus (psiBarI ψL ψR) c ^ 2 := by
    intro c
    have h : |clusterTotal clus s c| ≤ clusterTotal clus (psiBarI ψL ψR) c := by
      unfold clusterTotal
      exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => hs i)
    rw [← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) h 2
  unfold mainVar hetLead
  exact mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun c _ => hc c) (by positivity)

omit [Fintype U] [DecidableEq U] in
/-- The unit scale is at least the spillover bound: `φ̄ ≤ ψ_{Ri} − ψ_{Li}` gives
`φ̄ ≤ ψ̄ᵢ`. -/
lemma le_psiBarI {ψL ψR : U → ℝ} {φ : ℝ} (hφ : ∀ i, φ ≤ ψR i - ψL i) (i : U) :
    φ ≤ psiBarI ψL ψR i := (hφ i).trans (sub_le_two_psiMax _ _)

omit [Fintype U] [DecidableEq U] in
lemma psiBarI_nonneg (ψL ψR : U → ℝ) (i : U) : 0 ≤ psiBarI ψL ψR i :=
  mul_nonneg (by norm_num) (psiMax_nonneg _ _)

omit [DecidableEq U] in
lemma sum_clusterTotal (s : U → ℝ) : ∑ c, clusterTotal clus s c = ∑ i, s i := by
  unfold clusterTotal
  exact Finset.sum_fiberwise univ clus _

/-- For the paper's construction with `|ψ_{Li}| ≤ ψ_{Ri}` and cluster sizes at most
`M`, `V₀ ≥ L − 2φ̄ M (∑ᵢ ψ̄ᵢ)/n²` (lines 2848 to 2853; the paper's `ᾱ` is 1, and
its `M` is `γ̄ n/K`). -/
theorem mainVar_hetOutcome_ge {ψL ψR : U → ℝ} {φ M : ℝ} {α : U → ℝ}
    (hsign : ∀ i, |ψL i| ≤ ψR i) (hφ0 : 0 ≤ φ) (hφ : ∀ i, φ ≤ ψR i - ψL i)
    (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1) (hM : ∀ c, (clusterSize clus c : ℝ) ≤ M) :
    hetLead clus ψL ψR - 2 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2
      ≤ mainVar clus (hetOutcome G ψR φ α) := by
  set s : U → ℝ := fun i => hetOutcome G ψR φ α i (fun _ => true)
    + hetOutcome G ψR φ α i (fun _ => false)
  set b := psiBarI ψL ψR
  have hb : ∀ i, b i = 2 * ψR i := by
    intro i
    have hR : 0 ≤ ψR i := (abs_nonneg _).trans (hsign i)
    simp only [b, psiBarI, psiMax, abs_of_nonneg hR, max_eq_right (hsign i)]
  have hs : ∀ i, b i - φ ≤ s i := by
    intro i
    have h := worstOutcome_sum G (ψR i) (φ * α i) i
    have hc := card_div_degC_le_one G i
    have hφα : φ * α i ≤ φ := mul_le_of_le_one_right hφ0 (hα i).2
    have hφα0 : 0 ≤ φ * α i := mul_nonneg hφ0 (hα i).1
    have hs' : s i = 2 * ψR i - φ * α i * ((G.N i).card / G.degC i) := by
      simp only [s, hetOutcome]; rw [h]; ring
    rw [hs', hb]
    nlinarith [mul_le_mul_of_nonneg_left hc hφα0]
  have hcl : ∀ c, clusterTotal clus b c ^ 2 - 2 * φ * M * clusterTotal clus b c
      ≤ clusterTotal clus s c ^ 2 := by
    intro c
    set F := univ.filter fun i => clus i = c
    have hsub : clusterTotal clus b c - φ * clusterSize clus c = ∑ i ∈ F, (b i - φ) := by
      unfold clusterTotal clusterSize
      rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, mul_comm]
    have hT : clusterTotal clus b c - φ * clusterSize clus c ≤ clusterTotal clus s c := by
      rw [hsub]; exact Finset.sum_le_sum fun i _ => hs i
    have hT0 : 0 ≤ clusterTotal clus b c - φ * clusterSize clus c := by
      rw [hsub]; exact Finset.sum_nonneg fun i _ => sub_nonneg.mpr (le_psiBarI hφ i)
    have hTb : 0 ≤ clusterTotal clus b c := Finset.sum_nonneg fun i _ => psiBarI_nonneg _ _ i
    have hsq := pow_le_pow_left₀ hT0 hT 2
    have h6 : φ * clusterSize clus c * clusterTotal clus b c ≤ φ * M * clusterTotal clus b c :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hM c) hφ0) hTb
    nlinarith [sq_nonneg (φ * (clusterSize clus c : ℝ))]
  have hsum := Finset.sum_le_sum fun c (_ : c ∈ univ) => hcl c
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, sum_clusterTotal] at hsum
  have hn : (0 : ℝ) ≤ 1 / (Fintype.card U : ℝ) ^ 2 := by positivity
  have := mul_le_mul_of_nonneg_left hsum hn
  unfold mainVar hetLead
  calc _ = 1 / (Fintype.card U : ℝ) ^ 2 *
        (∑ c, clusterTotal clus b c ^ 2 - 2 * φ * M * ∑ i, b i) := by ring
    _ ≤ _ := this

/-! ### Variance, finite sample -/

omit [Fintype U] in
/-- **Lemma B.2 with unit-specific scales.** For outcomes in the heterogeneous class
with `φ̄ ≥ 0` and `0 ≤ αᵢ ≤ 1`, the covariance of two summands is within
`φ̄(ψ̄ᵢ + ψ̄ⱼ)/2 + φ̄²` of its no-spillover value. -/
theorem abs_cov_summand_sub_het_le {ψL ψR : U → ℝ} {φ : ℝ} {α : U → ℝ}
    {μ : U → (U → Bool) → ℝ} (hμ : InClassHet G ψL ψR φ α μ) (hφ0 : 0 ≤ φ)
    (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1) (i j : U) :
    |(design (C := C) (1 / 2) (by norm_num) (by norm_num)).Cov
        (summand clus μ i) (summand clus μ j)
      - (if clus i = clus j then
          1 / 4 * (μ i (fun _ => true) + μ i (fun _ => false))
            * (μ j (fun _ => true) + μ j (fun _ => false)) else 0)|
      ≤ φ * ((psiBarI ψL ψR i + psiBarI ψL ψR j) / 2) + φ ^ 2 := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set b := psiBarI ψL ψR
  have hφα : ∀ k, 0 ≤ φ * α k := fun k => mul_nonneg hφ0 (hα k).1
  have hr : ∀ k z, |remTerm clus μ k z| ≤ φ := by
    intro k z
    have h := abs_remTerm_le G clus (hφα k) (hμ.unit G hφα k) k z
    have e : remTerm clus (fun j => if j = k then μ k else fun _ => 0) k z
        = remTerm clus μ k z := by
      simp [remTerm, baseTerm, summand]
    rw [e] at h
    exact h.trans (mul_le_of_le_one_right hφ0 (hα k).2)
  have hb : ∀ k z, |baseTerm clus μ k z| ≤ b k / 2 := by
    intro k z
    have e : b k / 2 = psiMax (ψL k) (ψR k) := by simp only [b, psiBarI]; ring
    rw [e]
    unfold baseTerm
    split_ifs
    · exact le_psiMax_of_mem (hμ.bounded k _).1 (hμ.bounded k _).2
    · rw [abs_neg]; exact le_psiMax_of_mem (hμ.bounded k _).1 (hμ.bounded k _).2
  have hb0 : ∀ k, 0 ≤ b k / 2 := fun k => div_nonneg (psiBarI_nonneg _ _ k) (by norm_num)
  have hdec : ∀ k z, summand clus μ k z = baseTerm clus μ k z - remTerm clus μ k z := by
    intro k z; simp only [remTerm]; ring
  rw [D.Cov_congr (hdec i) (hdec j), FiniteDesign.Cov_sub_left, FiniteDesign.Cov_sub_right,
    FiniteDesign.Cov_sub_right, cov_baseTerm]
  have hbr : |D.Cov (baseTerm clus μ i) (remTerm clus μ j)| ≤ b i / 2 * φ :=
    abs_cov_le_mul D _ _ (hb0 i) hφ0 (hb i) (hr j)
  have hrb : |D.Cov (remTerm clus μ i) (baseTerm clus μ j)| ≤ φ * (b j / 2) :=
    abs_cov_le_mul D _ _ hφ0 (hb0 j) (hr i) (hb j)
  have hrr : |D.Cov (remTerm clus μ i) (remTerm clus μ j)| ≤ φ * φ :=
    abs_cov_le_mul D _ _ hφ0 hφ0 (hr i) (hr j)
  rw [abs_le] at hbr hrb hrr ⊢
  constructor <;> nlinarith [hbr.1, hbr.2, hrb.1, hrb.2, hrr.1, hrr.2]

/-- **The covariance decomposition with averaged scales.** For outcomes in the heterogeneous
class with `0 ≤ φ̄ ≤ ψ_{Ri} − ψ_{Li}` and `0 ≤ αᵢ ≤ 1`, if every
unit is dependent on at most `M` units, then `|Var τ̂ − V₀| ≤ 8φ̄ M (∑ᵢ ψ̄ᵢ)/n²`.
Only the sum of the `ψ̄ᵢ` enters, not their maximum: the pair `(i, j)` contributes at most
`φ̄(ψ̄ᵢ + ψ̄ⱼ)`, and each `ψ̄ᵢ` is counted at most `2M` times. -/
theorem abs_varHalf_sub_mainVar_het_le {ψL ψR : U → ℝ} {φ M : ℝ} {α : U → ℝ}
    {μ : U → (U → Bool) → ℝ} (hμ : InClassHet G ψL ψR φ α μ) (hφ0 : 0 ≤ φ)
    (hφ : ∀ i, φ ≤ ψR i - ψL i) (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1)
    (hM : ∀ i, ((univ.filter fun j => DepPair G clus i j).card : ℝ) ≤ M) :
    |varHalf clus μ - mainVar clus μ|
      ≤ 8 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2 := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set s : U → ℝ := fun i => μ i (fun _ => true) + μ i (fun _ => false)
  set m : U → U → ℝ := fun i j => if clus i = clus j then 1 / 4 * s i * s j else 0
  set b := psiBarI ψL ψR
  set I : U → U → ℝ := fun i j => if DepPair G clus i j then 1 else 0
  have hn : 0 ≤ 4 / (Fintype.card U : ℝ) ^ 2 := by positivity
  have hmain : mainVar clus μ = 4 / (Fintype.card U : ℝ) ^ 2 * ∑ i, ∑ j, m i j := by
    unfold mainVar
    rw [← sum_sum_same_cluster clus s]
    simp only [m, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    split_ifs <;> ring
  rw [var_tauHat_half_eq, hmain, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul,
    abs_of_nonneg hn]
  have hterm : ∀ i j, |D.Cov (summand clus μ i) (summand clus μ j) - m i j|
      ≤ φ * (b i * I i j) + φ * (b j * I i j) := by
    intro i j
    by_cases hd : DepPair G clus i j
    · have h := abs_cov_summand_sub_het_le G clus hμ hφ0 hα i j
      have h1 := mul_le_mul_of_nonneg_left (le_psiBarI hφ i) hφ0
      have h2 := mul_le_mul_of_nonneg_left (le_psiBarI hφ j) hφ0
      have hI1 : I i j = 1 := by simp only [I, hd, ite_true]
      rw [hI1, mul_one, mul_one]
      refine h.trans ?_
      simp only [b]
      nlinarith
    · have hc : clus i ≠ clus j := fun h => hd (depPair_of_clus_eq G clus h)
      rw [cov_summand_eq_zero G clus hμ.local_dep i j hd]
      simp [m, I, hc, hd]
  have hI : ∀ i j, I i j = I j i := fun i j => by
    simp only [I]
    exact if_congr ⟨depPair_symm G clus, depPair_symm G clus⟩ rfl rfl
  have hrow : ∀ i, ∑ j, b i * I i j ≤ b i * M := by
    intro i
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (psiBarI_nonneg _ _ i)
    simp only [I]
    rw [Finset.sum_boole]
    exact hM i
  have hA : ∑ i, ∑ j, b i * I i j ≤ M * ∑ i, b i := by
    rw [mul_comm, Finset.sum_mul]; exact Finset.sum_le_sum fun i _ => hrow i
  have hB : ∑ i, ∑ j, b j * I i j ≤ M * ∑ i, b i := by
    rw [Finset.sum_comm]
    simp only [fun i j => hI i j]
    refine le_trans (le_of_eq ?_) hA
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [hI i j]
  calc 4 / (Fintype.card U : ℝ) ^ 2 *
        |∑ i, (∑ j, D.Cov (summand clus μ i) (summand clus μ j) - ∑ j, m i j)|
      ≤ 4 / (Fintype.card U : ℝ) ^ 2 *
          ∑ i, ∑ j, (φ * (b i * I i j) + φ * (b j * I i j)) := by
        refine mul_le_mul_of_nonneg_left ?_ hn
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
        rw [← Finset.sum_sub_distrib]
        exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => hterm i j)
    _ = 4 / (Fintype.card U : ℝ) ^ 2 *
          (φ * ∑ i, ∑ j, b i * I i j + φ * ∑ i, ∑ j, b j * I i j) := by
        simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
    _ ≤ 4 / (Fintype.card U : ℝ) ^ 2 * (φ * (M * ∑ i, b i) + φ * (M * ∑ i, b i)) :=
        mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_left hA hφ0)
          (mul_le_mul_of_nonneg_left hB hφ0)) hn
    _ = _ := by ring

omit [Fintype C] in
/-- A bound on the dependent units bounds the cluster sizes: units of one cluster are dependent. -/
lemma clusterSize_le_of_dep {M : ℝ} (hU : 0 < Fintype.card U)
    (hM : ∀ i, ((univ.filter fun j => DepPair G clus i j).card : ℝ) ≤ M) (c : C) :
    (clusterSize clus c : ℝ) ≤ M := by
  obtain ⟨i0⟩ : Nonempty U := Fintype.card_pos_iff.mp hU
  rcases Nat.eq_zero_or_pos (clusterSize clus c) with h | h
  · rw [h, Nat.cast_zero]; exact (Nat.cast_nonneg _).trans (hM i0)
  · obtain ⟨i, hi⟩ := Finset.card_pos.mp h
    refine le_trans ?_ (hM i)
    have hic := (Finset.mem_filter.mp hi).2
    have hsub : (univ.filter fun j => clus j = c) ⊆ univ.filter fun j => DepPair G clus i j :=
      fun j hj => Finset.mem_filter.mpr ⟨Finset.mem_univ _, depPair_of_clus_eq G clus
        (hic.trans (Finset.mem_filter.mp hj).2.symm)⟩
    exact_mod_cast Finset.card_le_card hsub

/-- **Theorem `thm:worst_case_heterogeneous`, bias and variance, finite sample.** For unit
ranges `ψ_{Li} < ψ_{Ri}` satisfying the paper's sign condition (`|ψ_{Ri}| ≥
|ψ_{Li}|` for all `i`, or the reverse for all `i`), `0 ≤ φ̄ ≤ ψ_{Ri} − ψ_{Li}`,
`0 ≤ αᵢ ≤ 1`, a nonempty population and a bound `M` on every unit's number of
dependent units: every outcome in the class has `|bias| ≤ φ̄ b_{n,α}` and
`Var τ̂ ≤ L + 10φ̄ M (∑ᵢ ψ̄ᵢ)/n²`, and one outcome has `|bias| = φ̄ b_{n,α}` and
`Var τ̂ ≥ L − 10φ̄ M (∑ᵢ ψ̄ᵢ)/n²`. -/
theorem hetVar_bounds {ψL ψR : U → ℝ} {φ M : ℝ} {α : U → ℝ} (hψ : ∀ i, ψL i < ψR i)
    (hsign : (∀ i, |ψL i| ≤ |ψR i|) ∨ (∀ i, |ψR i| ≤ |ψL i|)) (hφ0 : 0 ≤ φ)
    (hφ : ∀ i, φ ≤ ψR i - ψL i) (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1) (hU : 0 < Fintype.card U)
    (hM : ∀ i, ((univ.filter fun j => DepPair G clus i j).card : ℝ) ≤ M) :
    (∀ μ, InClassHet G ψL ψR φ α μ →
      |biasHalf clus μ| ≤ φ * bnAlpha G clus α ∧
        varHalf clus μ ≤ hetLead clus ψL ψR
          + 10 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2) ∧
    ∃ μ, InClassHet G ψL ψR φ α μ ∧ |biasHalf clus μ| = φ * bnAlpha G clus α ∧
      hetLead clus ψL ψR - 10 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2
        ≤ varHalf clus μ := by
  obtain ⟨i0⟩ : Nonempty U := Fintype.card_pos_iff.mp hU
  have hM0 : 0 ≤ M := (Nat.cast_nonneg _).trans (hM i0)
  have hφα : ∀ i, 0 ≤ φ * α i := fun i => mul_nonneg hφ0 (hα i).1
  have hbα : 0 ≤ bnAlpha G clus α := by
    unfold bnAlpha
    exact mul_nonneg (by positivity) (Finset.sum_nonneg fun i _ =>
      div_nonneg (mul_nonneg (hα i).1 (Nat.cast_nonneg _)) (G.degC_pos i).le)
  -- the lower bound for the construction, under the sign condition `|ψ_{Li}| ≤ ψ_{Ri}`
  have hlow : ∀ {lo hi : U → ℝ}, (∀ i, |lo i| ≤ hi i) → (∀ i, φ ≤ hi i - lo i) →
      hetLead clus lo hi - 10 * φ * M * (∑ i, psiBarI lo hi i) / (Fintype.card U : ℝ) ^ 2
        ≤ varHalf clus (hetOutcome G hi φ α) := by
    intro lo hi hs hr
    have h1 := (abs_le.mp (abs_varHalf_sub_mainVar_het_le G clus
      (hetOutcome_inClassHet G hφ0 hr hα) hφ0 hr hα hM)).1
    have h2 := mainVar_hetOutcome_ge G clus hs hφ0 hr hα (clusterSize_le_of_dep G clus hU hM)
    have h3 : 10 * φ * M * (∑ i, psiBarI lo hi i) / (Fintype.card U : ℝ) ^ 2
        = 8 * φ * M * (∑ i, psiBarI lo hi i) / (Fintype.card U : ℝ) ^ 2
          + 2 * φ * M * (∑ i, psiBarI lo hi i) / (Fintype.card U : ℝ) ^ 2 := by ring
    linarith
  refine ⟨fun μ hμ => ⟨abs_biasHalf_het_le G clus hμ hφα, ?_⟩, ?_⟩
  · have h1 := (abs_le.mp (abs_varHalf_sub_mainVar_het_le G clus hμ hφ0 hφ hα hM)).2
    have h2 := mainVar_le_hetLead G clus hμ
    have hS : 0 ≤ ∑ i, psiBarI ψL ψR i := Finset.sum_nonneg fun i _ => psiBarI_nonneg _ _ i
    have h3 : 0 ≤ 2 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2 := by positivity
    have h4 : 10 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2
        = 8 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2
          + 2 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2 := by ring
    linarith
  rcases hsign with hR | hL
  · have hsign' : ∀ i, |ψL i| ≤ ψR i := fun i => by
      have h := hR i
      rcases le_or_gt 0 (ψR i) with h0 | h0
      · rwa [abs_of_nonneg h0] at h
      · exfalso
        have h1 : ψL i < 0 := (hψ i).trans h0
        rw [abs_of_neg h0, abs_of_neg h1] at h; linarith [hψ i]
    refine ⟨hetOutcome G ψR φ α, hetOutcome_inClassHet G hφ0 hφ hα, ?_, hlow hsign' hφ⟩
    rw [biasHalf_hetOutcome, abs_neg, abs_of_nonneg (mul_nonneg hφ0 hbα)]
  · have hsign' : ∀ i, |-ψR i| ≤ -ψL i := fun i => by
      have h := hL i
      rw [abs_neg]
      rcases le_or_gt 0 (ψL i) with h0 | h0
      · exfalso
        have h1 : 0 < ψR i := lt_of_le_of_lt h0 (hψ i)
        rw [abs_of_nonneg h0, abs_of_pos h1] at h; linarith [hψ i]
      · rwa [abs_of_neg h0] at h
    have hφ' : ∀ i, φ ≤ -ψL i - -ψR i := fun i => by linarith [hφ i]
    set ν := hetOutcome G (fun i => -ψL i) φ α
    have hν := hetOutcome_inClassHet G (ψL := fun i => -ψR i) hφ0 hφ' hα
    have hneg := inClassHet_negOutcome G hν
    simp only [neg_neg] at hneg
    refine ⟨negOutcome ν, hneg, ?_, ?_⟩
    · rw [biasHalf_negOutcome, abs_neg, biasHalf_hetOutcome, abs_neg,
        abs_of_nonneg (mul_nonneg hφ0 hbα)]
    · rw [varHalf_negOutcome, ← hetLead_neg clus ψL ψR, ← psiBarI_neg ψL ψR]
      exact hlow (lo := fun i => -ψR i) hsign' hφ'

/-- The heterogeneous MSE target `B*_α = L + λφ̄² b_{n,α}²` for a graph, a
clustering, unit ranges, weights and the bias weight
`λφ̄²`. -/
noncomputable def hetMSE (G : Graph U) (clus : U → C) (ψL ψR α : U → ℝ) (L : ℝ) : ℝ :=
  hetLead clus ψL ψR + L * bnAlpha G clus α ^ 2

/-! ### The paper's relative form -/

omit [DecidableEq U] in
/-- `(∑ᵢ ψ̄ᵢ)² ≤ n ∑ₖ (∑_{i∈k} ψ̄ᵢ)²`, i.e. `n L` is at least the squared average of the
`ψ̄ᵢ`. It replaces the paper's Cauchy–Schwarz step over the `K` clusters (line 2861) when `n ≤
N_max²`. -/
theorem hetLead_ge_card (ψL ψR : U → ℝ) :
    (∑ i, psiBarI ψL ψR i) ^ 2 ≤ (Fintype.card U : ℝ) *
      ∑ c, clusterTotal clus (psiBarI ψL ψR) c ^ 2 := by
  have h1 := sq_sum_le_card_mul_sum_sq (s := (univ : Finset U)) (f := psiBarI ψL ψR)
  rw [Finset.card_univ] at h1
  refine h1.trans (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _))
  rw [← Finset.sum_fiberwise univ clus]
  exact Finset.sum_le_sum fun c _ =>
    Finset.sum_sq_le_sq_sum_of_nonneg fun i _ => psiBarI_nonneg _ _ i

/-- **The remainder is `O(ε)` relative to `L`.** With cluster sizes at most `γ̄ n/K`
and `(1/n) ∑ ψ̄ᵢ ≥ ψ̲ > 0`, some bound `M` on the number of dependent units
makes the remainder of `hetVar_bounds` at most `κ L`, with `κ = 40γ̄·locRate/ψ̲`. `M` is `n`
when `n ≤ N_max²`, and `4N_max² γ̄ n/K` otherwise. -/
theorem exists_dep_bound {ψL ψR : U → ℝ} {φ γ low : ℝ} (hφ0 : 0 ≤ φ) (hU : 0 < Fintype.card U)
    (hC : 0 < Fintype.card C)
    (hsize : ∀ c, (clusterSize clus c : ℝ) ≤ γ * Fintype.card U / Fintype.card C)
    (hlow0 : 0 < low) (hlow : low ≤ (1 / (Fintype.card U : ℝ)) * ∑ i, psiBarI ψL ψR i) :
    ∃ M : ℝ, (∀ i, ((univ.filter fun j => DepPair G clus i j).card : ℝ) ≤ M) ∧
      10 * φ * M * (∑ i, psiBarI ψL ψR i) / (Fintype.card U : ℝ) ^ 2
        ≤ 40 * γ * locRate G φ / low * hetLead clus ψL ψR := by
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hK : (0 : ℝ) < Fintype.card C := by exact_mod_cast hC
  set n : ℝ := (Fintype.card U : ℝ)
  set K : ℝ := (Fintype.card C : ℝ)
  set S := ∑ i, psiBarI ψL ψR i
  set T := ∑ c, clusterTotal clus (psiBarI ψL ψR) c ^ 2
  have hLT : hetLead clus ψL ψR = 1 / n ^ 2 * T := rfl
  have hT0 : 0 ≤ T := Finset.sum_nonneg fun c _ => sq_nonneg _
  have hSlow : low * n ≤ S := by
    rw [one_div, inv_mul_eq_div, le_div_iff₀ hn] at hlow; exact hlow
  have hS0 : 0 < S := lt_of_lt_of_le (by positivity) hSlow
  -- any `S² ≤ q T` gives `S ≤ q T/(ψ̲ n)`
  have hkey : ∀ q : ℝ, S ^ 2 ≤ q * T → S * (low * n) ≤ q * T := fun q hq =>
    le_trans (by nlinarith) hq
  have hγ : 1 ≤ γ := by
    have h := Finset.sum_le_sum fun c (_ : c ∈ (univ : Finset C)) => hsize c
    rw [sum_clusterSize, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
      mul_div_cancel₀ _ hK.ne'] at h
    exact le_of_mul_le_mul_right (by rw [one_mul]; exact h) hn
  rcases le_total n ((nMax G : ℝ) ^ 2) with hcase | hcase
  · refine ⟨n, fun i => Nat.cast_le.mpr (Finset.card_le_univ _), ?_⟩
    have h := hkey n (hetLead_ge_card clus ψL ψR)
    have hr : locRate G φ = φ * n := by unfold locRate; rw [min_eq_left hcase]
    rw [hr, hLT]
    have h1 : 10 * φ * n * S / n ^ 2 = 10 * φ / (n ^ 2 * low) * (S * (low * n)) := by
      field_simp
    have h2 : 40 * γ * (φ * n) / low * (1 / n ^ 2 * T)
        = γ * (40 * φ / (n ^ 2 * low) * (n * T)) := by ring
    rw [h1, h2]
    have h3 : 10 * φ / (n ^ 2 * low) * (S * (low * n)) ≤ 10 * φ / (n ^ 2 * low) * (n * T) :=
      mul_le_mul_of_nonneg_left h (by positivity)
    have h4 : 10 * φ / (n ^ 2 * low) * (n * T) ≤ 40 * φ / (n ^ 2 * low) * (n * T) :=
      mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right (by linarith) (by positivity))
        (by positivity)
    exact (h3.trans h4).trans (le_mul_of_one_le_left (by positivity) hγ)
  · refine ⟨4 * (nMax G : ℝ) ^ 2 * (γ * n / K), fun i => ?_, ?_⟩
    · obtain ⟨c0⟩ : Nonempty C := Fintype.card_pos_iff.mp hC
      obtain ⟨c, -, hc⟩ := Finset.exists_mem_eq_sup (univ : Finset C) ⟨c0, Finset.mem_univ _⟩
        fun c => clusterSize clus c
      have h := card_depPair_le G clus (card_N_le_nMax G) (s := clusterSize clus c)
        (fun c' => hc ▸ Finset.le_sup (f := fun c => clusterSize clus c) (Finset.mem_univ c')) i
      have h' : ((univ.filter fun j => DepPair G clus i j).card : ℝ)
          ≤ ((nMax G : ℝ) + 1) ^ 2 * clusterSize clus c := by exact_mod_cast h
      have h1 : (1 : ℝ) ≤ nMax G := by exact_mod_cast one_le_nMax G
      refine h'.trans (mul_le_mul (by nlinarith) (hsize c) (Nat.cast_nonneg _) (by positivity))
    · have hcs := sq_sum_le_card_mul_sum_sq (s := (univ : Finset C))
        (f := fun c => clusterTotal clus (psiBarI ψL ψR) c)
      rw [sum_clusterTotal, Finset.card_univ] at hcs
      have h := hkey K hcs
      have hr : locRate G φ = φ * (nMax G : ℝ) ^ 2 := by unfold locRate; rw [min_eq_right hcase]
      rw [hr, hLT]
      have h1 : 10 * φ * (4 * (nMax G : ℝ) ^ 2 * (γ * n / K)) * S / n ^ 2
          = 40 * γ * φ * (nMax G : ℝ) ^ 2 / (n ^ 2 * low * K) * (S * (low * n)) := by
        field_simp; ring
      have h2 : 40 * γ * (φ * (nMax G : ℝ) ^ 2) / low * (1 / n ^ 2 * T)
          = 40 * γ * φ * (nMax G : ℝ) ^ 2 / (n ^ 2 * low * K) * (K * T) := by
        field_simp
      rw [h1, h2]
      exact mul_le_mul_of_nonneg_left h (by positivity)

/-- **Theorem `thm:worst_case_heterogeneous` in the paper's relative form, finite sample.** For
unit ranges `ψ_{Li} < ψ_{Ri}` satisfying the paper's sign condition,
`0 ≤ φ̄ ≤ ψ_{Ri} − ψ_{Li}`, `0 ≤ αᵢ ≤ 1`, a nonempty population,
a nonempty set of `K` cluster labels, cluster sizes at most `γ̄ n/K`
(Assumption 4), `(1/n) ∑ ψ̄ᵢ ≥ ψ̲ > 0` and `λ ≥ 0`: with
`κ = 40γ̄·locRate/ψ̲`, every outcome has `|bias| ≤ φ̄ b_{n,α}`, `Var τ̂ ≤ L(1 + κ)` and
`Var τ̂ + λ bias² ≤ B*_α (1 + κ)`, and one outcome has `|bias| = φ̄ b_{n,α}`, `Var τ̂ ≥ L(1 − κ)`
and `Var τ̂ + λ bias² ≥ B*_α (1 − κ)`. The paper's MSE is `λ = 1`. No bound on the
individual ranges is assumed. -/
theorem het_rel {ψL ψR : U → ℝ} {φ lam γ low : ℝ} {α : U → ℝ} (hψ : ∀ i, ψL i < ψR i)
    (hsign : (∀ i, |ψL i| ≤ |ψR i|) ∨ (∀ i, |ψR i| ≤ |ψL i|)) (hφ0 : 0 ≤ φ)
    (hφ : ∀ i, φ ≤ ψR i - ψL i) (hα : ∀ i, 0 ≤ α i ∧ α i ≤ 1) (hU : 0 < Fintype.card U)
    (hlam : 0 ≤ lam) (hC : 0 < Fintype.card C)
    (hsize : ∀ c, (clusterSize clus c : ℝ) ≤ γ * Fintype.card U / Fintype.card C)
    (hlow0 : 0 < low) (hlow : low ≤ (1 / (Fintype.card U : ℝ)) * ∑ i, psiBarI ψL ψR i) :
    (∀ μ, InClassHet G ψL ψR φ α μ →
      |biasHalf clus μ| ≤ φ * bnAlpha G clus α ∧
      varHalf clus μ ≤ hetLead clus ψL ψR * (1 + 40 * γ * locRate G φ / low) ∧
      varHalf clus μ + lam * biasHalf clus μ ^ 2
        ≤ hetMSE G clus ψL ψR α (lam * φ ^ 2) * (1 + 40 * γ * locRate G φ / low)) ∧
    ∃ μ, InClassHet G ψL ψR φ α μ ∧ |biasHalf clus μ| = φ * bnAlpha G clus α ∧
      hetLead clus ψL ψR * (1 - 40 * γ * locRate G φ / low) ≤ varHalf clus μ ∧
      hetMSE G clus ψL ψR α (lam * φ ^ 2) * (1 - 40 * γ * locRate G φ / low)
        ≤ varHalf clus μ + lam * biasHalf clus μ ^ 2 := by
  obtain ⟨M, hM, herr⟩ := exists_dep_bound G clus hφ0 hU hC hsize hlow0 hlow
  obtain ⟨hup, μ, hμ, hb, hlo⟩ := hetVar_bounds G clus hψ hsign hφ0 hφ hα hU hM
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hK : (0 : ℝ) < Fintype.card C := by exact_mod_cast hC
  have hγ : 0 ≤ γ := by
    obtain ⟨c0⟩ : Nonempty C := Fintype.card_pos_iff.mp hC
    have h := (Nat.cast_nonneg (α := ℝ) (clusterSize clus c0)).trans (hsize c0)
    by_contra hneg
    push Not at hneg
    exact absurd h (not_le.mpr (div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos hneg hn) hK))
  have hr : 0 ≤ locRate G φ := mul_nonneg hφ0 (le_min (Nat.cast_nonneg _) (by positivity))
  set κ := 40 * γ * locRate G φ / low
  have hκ : 0 ≤ κ := by positivity
  set R := lam * φ ^ 2 * bnAlpha G clus α ^ 2
  have hR : 0 ≤ R := by positivity
  have hB : hetMSE G clus ψL ψR α (lam * φ ^ 2) = hetLead clus ψL ψR + R := rfl
  rw [hB]
  refine ⟨fun ν hν => ?_, μ, hμ, hb, by linarith, ?_⟩
  · obtain ⟨hb', hv'⟩ := hup ν hν
    have hsq : biasHalf clus ν ^ 2 ≤ (φ * bnAlpha G clus α) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hb' 2
    have h1 : lam * biasHalf clus ν ^ 2 ≤ R :=
      (mul_le_mul_of_nonneg_left hsq hlam).trans_eq (by simp only [R]; ring)
    refine ⟨hb', by linarith, ?_⟩
    nlinarith [mul_nonneg hκ hR]
  · have h1 : lam * biasHalf clus μ ^ 2 = R := by
      rw [← sq_abs, hb]; simp only [R]; ring
    rw [h1]
    nlinarith [mul_nonneg hκ hR]

end Proofs

/-! ### The asymptotic form -/

section Sequence

variable {U C : ℕ → Type*} [∀ n, Fintype (U n)] [∀ n, DecidableEq (U n)] [∀ n, Fintype (C n)]
  [∀ n, DecidableEq (C n)]

/-- **Theorem `thm:worst_case_heterogeneous`, asymptotic form.** Along a sequence of graphs and
clusterings with unit ranges, weights and spillover
bounds satisfying the finite hypotheses of `het_rel` at every `n` with constants
`γ̄` and `ψ̲`, suppose Assumption 3, `locRate ≤ ε + η` eventually for every
`η > 0`. Then for every `η > 0`, eventually, with `κ = 40γ̄(ε + η)/ψ̲`: every outcome
has `|bias| ≤ φ̄ b_{n,α}`, `Var τ̂ ≤ L(1 + κ)` and `Var τ̂ + λ bias² ≤ B*_α (1 + κ)`, and one
outcome has `|bias| = φ̄ b_{n,α}`, `Var τ̂ ≥ L(1 − κ)` and `Var τ̂ + λ bias² ≥ B*_α (1 − κ)`:
the paper's `(1 + O(ε))`, with an `o(1)` because Assumption 3 is a limsup. -/
theorem het_asymptotic (G : ∀ n, Graph (U n)) (clus : ∀ n, U n → C n)
    (ψL ψR α : ∀ n, U n → ℝ) (φ : ℕ → ℝ) {lam γ low ε : ℝ}
    (hψ : ∀ n i, ψL n i < ψR n i)
    (hsign : ∀ n, (∀ i, |ψL n i| ≤ |ψR n i|) ∨ (∀ i, |ψR n i| ≤ |ψL n i|))
    (hφ0 : ∀ n, 0 ≤ φ n) (hφ : ∀ n i, φ n ≤ ψR n i - ψL n i)
    (hα : ∀ n i, 0 ≤ α n i ∧ α n i ≤ 1) (hU : ∀ n, 0 < Fintype.card (U n)) (hlam : 0 ≤ lam)
    (hC : ∀ n, 0 < Fintype.card (C n))
    (hsize : ∀ n c, (clusterSize (clus n) c : ℝ) ≤ γ * Fintype.card (U n) / Fintype.card (C n))
    (hlow0 : 0 < low)
    (hlow : ∀ n, low ≤ (1 / (Fintype.card (U n) : ℝ)) * ∑ i, psiBarI (ψL n) (ψR n) i)
    (hloc : ∀ η > 0, ∀ᶠ n in atTop, locRate (G n) (φ n) ≤ ε + η) :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClassHet (G n) (ψL n) (ψR n) (φ n) (α n) μ →
        |biasHalf (clus n) μ| ≤ φ n * bnAlpha (G n) (clus n) (α n) ∧
        varHalf (clus n) μ
          ≤ hetLead (clus n) (ψL n) (ψR n) * (1 + 40 * γ * (ε + η) / low) ∧
        varHalf (clus n) μ + lam * biasHalf (clus n) μ ^ 2
          ≤ hetMSE (G n) (clus n) (ψL n) (ψR n) (α n) (lam * φ n ^ 2)
            * (1 + 40 * γ * (ε + η) / low)) ∧
      ∃ μ, InClassHet (G n) (ψL n) (ψR n) (φ n) (α n) μ ∧
        |biasHalf (clus n) μ| = φ n * bnAlpha (G n) (clus n) (α n) ∧
        hetLead (clus n) (ψL n) (ψR n) * (1 - 40 * γ * (ε + η) / low) ≤ varHalf (clus n) μ ∧
        hetMSE (G n) (clus n) (ψL n) (ψR n) (α n) (lam * φ n ^ 2)
            * (1 - 40 * γ * (ε + η) / low)
          ≤ varHalf (clus n) μ + lam * biasHalf (clus n) μ ^ 2 := by
  intro η hη
  filter_upwards [hloc η hη] with n hn
  obtain ⟨hup, μ, hμ, hb, hlv, hlm⟩ := het_rel (G n) (clus n) (hψ n) (hsign n) (hφ0 n) (hφ n)
    (hα n) (hU n) hlam (hC n) (hsize n) hlow0 (hlow n)
  have hγ : 0 ≤ γ := by
    have hn' : (0 : ℝ) < Fintype.card (U n) := by exact_mod_cast hU n
    have hK : (0 : ℝ) < Fintype.card (C n) := by exact_mod_cast hC n
    obtain ⟨c0⟩ : Nonempty (C n) := Fintype.card_pos_iff.mp (hC n)
    have h := (Nat.cast_nonneg (α := ℝ) (clusterSize (clus n) c0)).trans (hsize n c0)
    by_contra hneg
    push Not at hneg
    exact absurd h (not_le.mpr (div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos hneg hn') hK))
  have hL : 0 ≤ hetLead (clus n) (ψL n) (ψR n) := by unfold hetLead; positivity
  have hB : 0 ≤ hetMSE (G n) (clus n) (ψL n) (ψR n) (α n) (lam * φ n ^ 2) := by
    unfold hetMSE
    have : 0 ≤ lam * φ n ^ 2 * bnAlpha (G n) (clus n) (α n) ^ 2 := by positivity
    linarith
  have hk : 40 * γ * locRate (G n) (φ n) / low ≤ 40 * γ * (ε + η) / low :=
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hn (by positivity)) hlow0.le
  refine ⟨fun ν hν => ?_, μ, hμ, hb, le_trans ?_ hlv, le_trans ?_ hlm⟩
  · obtain ⟨h1, h2, h3⟩ := hup ν hν
    exact ⟨h1, h2.trans (mul_le_mul_of_nonneg_left (by linarith) hL),
      h3.trans (mul_le_mul_of_nonneg_left (by linarith) hB)⟩
  · exact mul_le_mul_of_nonneg_left (by linarith) hL
  · exact mul_le_mul_of_nonneg_left (by linarith) hB

end Sequence

/-! ### The sign hypothesis is needed -/

/-- **Mixed signs break the theorem.** Two units without edges in one cluster, unit 0 with
range `[0, 1]` (`|ψ_R| ≥ |ψ_L|`) and unit 1 with range `[−1, 0]` (`|ψ_L| ≥ |ψ_R|`), `α ≡ 1` and
no spillovers (`φ̄ = 0`, so the theorem's `O(ε)` remainder is 0): every outcome in the class has
`Var τ̂ ≤ 1`, while the theorem's leading term is `L = 4`. The paper's upper bound `V ≤ L`
still holds; the attainment fails because the two units cannot both reach `ψ̄ᵢ/2` with the same
sign. -/
theorem mixed_sign_counterexample :
    let G : Graph (Fin 2) := ⟨fun _ => ∅, by simp, by simp⟩
    let ψL : Fin 2 → ℝ := ![0, -1]
    let ψR : Fin 2 → ℝ := ![1, 0]
    (∀ μ, InClassHet G ψL ψR 0 (fun _ => 1) μ → varHalf (fun _ : Fin 2 => ()) μ ≤ 1) ∧
      hetLead (fun _ : Fin 2 => ()) ψL ψR = 4 := by
  intro G ψL ψR
  refine ⟨fun μ hμ => ?_, ?_⟩
  · have hμ' := hμ.toInClass G (lo := -1) (hi := 1) (fun i => by fin_cases i <;> simp [ψL])
      (fun i => by fin_cases i <;> simp [ψR]) le_rfl (fun _ => by norm_num)
    have h1 := abs_var_sub_mainVar_le G (fun _ : Fin 2 => ()) le_rfl hμ'
    simp only [mul_zero, zero_pow two_ne_zero, add_zero, zero_mul, zero_div] at h1
    have hv : varHalf (fun _ : Fin 2 => ()) μ = mainVar (fun _ : Fin 2 => ()) μ := by
      have := abs_nonpos_iff.mp h1; linarith
    rw [hv]
    have b0 := hμ.bounded 0 (fun _ => true)
    have b0' := hμ.bounded 0 (fun _ => false)
    have b1 := hμ.bounded 1 (fun _ => true)
    have b1' := hμ.bounded 1 (fun _ => false)
    simp only [ψL, ψR, Matrix.cons_val_zero, Matrix.cons_val_one] at b0 b0' b1 b1'
    unfold mainVar clusterTotal
    simp only [Fintype.univ_unit, Finset.sum_singleton, Finset.filter_true_of_mem,
      Finset.mem_univ, forall_const, Fin.sum_univ_two, Fintype.card_fin]
    nlinarith [b0.1, b0.2, b0'.1, b0'.2, b1.1, b1.2, b1'.1, b1'.2]
  · unfold hetLead clusterTotal psiBarI psiMax
    simp [ψL, ψR, Fin.sum_univ_two]
    norm_num

end Viviano

end Papers.arxiv_2310_14983

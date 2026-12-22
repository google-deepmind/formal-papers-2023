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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.EdgeVarianceBound
public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.ProductBlock
public import Papers.arxiv_2310_14983.Causalean.Stat.FiniteDesign.MeasureBridge
public import Papers.arxiv_2310_14983.WorstCaseBias

/-!
Viviano et al., Appendix B.1: the covariance structure of the Horvitz–Thompson summands
(Lemma B.1, "zero covariances", and Lemma B.2, "non-zero covariances"), at the paper's
treatment probability `p = 1/2`.

The paper's summand is `Yᵢ(2Dᵢ − 1)` (`summand`), so `τ̂ = (2/n) ∑ᵢ Yᵢ(2Dᵢ − 1)`
(`tauHat_half_eq`). Unit `i`'s summand reads only the cluster coins of its closed neighborhood,
`Cᵢ = {c(v) : v ∈ {i} ∪ Nᵢ}` (`closedClusters`, `summand_congr`).

* Lemma B.1 (`indepFun_summand`, `cov_summand_eq_zero`): summands whose cluster sets are disjoint
  are independent, hence uncorrelated. The paper states the condition as `j ∉ Bᵢ ∪ Gᵢ`, and its
  footnote shows this is `Bᵢ ∩ Bⱼ = ∅`, i.e. `Cᵢ ∩ Cⱼ = ∅`.
* Lemma B.2 (`abs_cov_summand_sub_le`): the covariance is `¼(μᵢ(1) + μᵢ(0))(μⱼ(1) + μⱼ(0))` for
  units in the same cluster and `0` otherwise, up to `2Ψφ̄ + φ̄²` with `Ψ = max(|ψ_L|, |ψ_R|)`.
  The paper's `O(φ̄ₙ)` is uniform; here the constant is explicit.

The proof splits each summand into its no-spillover part `baseTerm` (a function of its own
cluster's coin, bounded by `Ψ`) and a remainder bounded by `φ̄` (`abs_remTerm_le`).
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset
open Causalean.Experimentation.DesignBased

namespace Viviano

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- The paper's Horvitz–Thompson summand `Yᵢ(2Dᵢ − 1)` for a clustering,
potential outcomes, a unit and a cluster assignment. -/
noncomputable def summand (clus : U → C) (μ : U → (U → Bool) → ℝ) (i : U) (z : C → Bool) : ℝ :=
  (2 * unitTreatInd clus i z - 1) * μ i (lift clus z)

/-- The clusters of a unit's closed neighborhood `Cᵢ = {c(v) : v ∈ {i} ∪ Nᵢ}` for a
graph, a clustering and a unit: the cluster coins its summand reads. -/
def closedClusters (G : Graph U) (clus : U → C) (i : U) : Finset C :=
  (insert i (G.N i)).image clus

/-- Units `i` and `j` are dependent under a graph and a clustering
when their cluster sets `Cᵢ` and `Cⱼ` meet (the paper's `j ∈ Bᵢ ∪ Gᵢ`). -/
def DepPair (G : Graph U) (clus : U → C) (i j : U) : Prop :=
  ¬ Disjoint (closedClusters G clus i) (closedClusters G clus j)

instance (G : Graph U) (clus : U → C) : DecidableRel (DepPair G clus) := fun i j => by
  unfold DepPair; infer_instance

/-- The no-spillover part of a summand: `μᵢ(1)` if unit `i`'s cluster is treated
and `−μᵢ(0)` otherwise, for a clustering and potential outcomes. -/
noncomputable def baseTerm (clus : U → C) (μ : U → (U → Bool) → ℝ) (i : U) (z : C → Bool) : ℝ :=
  if z (clus i) then μ i (fun _ => true) else -μ i (fun _ => false)

/-- The spillover remainder of a summand: its no-spillover part minus the summand, for a
clustering, potential outcomes and a unit. -/
noncomputable def remTerm (clus : U → C) (μ : U → (U → Bool) → ℝ) (i : U) (z : C → Bool) : ℝ :=
  baseTerm clus μ i z - summand clus μ i z

/-- The paper's outcome bound `Ψ = max(|ψ_L|, |ψ_R|)` for the outcome range,
so that `ψ̄ = (2Ψ)²`. -/
noncomputable def psiMax (ψL ψR : ℝ) : ℝ := max |ψL| |ψR|

/-- The paper's worst-case variance constant `ψ̄ = (2 max(|ψ_L|, |ψ_R|))²` (eq.
`eq:psibar`) for the outcome range. -/
noncomputable def psiBar (ψL ψR : ℝ) : ℝ := (2 * psiMax ψL ψR) ^ 2

section Proofs

variable (G : Graph U) (clus : U → C)

omit [Fintype U] [Fintype C] in
lemma mem_closedClusters_self (i : U) : clus i ∈ closedClusters G clus i :=
  Finset.mem_image_of_mem _ (Finset.mem_insert_self _ _)

omit [Fintype C] [Fintype U] in
/-- Two units in the same cluster are dependent. -/
lemma depPair_of_clus_eq {i j : U} (h : clus i = clus j) : DepPair G clus i j := by
  unfold DepPair
  rw [Finset.not_disjoint_iff]
  exact ⟨clus i, mem_closedClusters_self G clus i, h ▸ mem_closedClusters_self G clus j⟩

omit [Fintype U] [Fintype C] in
lemma depPair_symm {i j : U} (h : DepPair G clus i j) : DepPair G clus j i :=
  fun hd => h hd.symm

omit [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C] in
lemma unitTreatInd_eq (i : U) (z : C → Bool) :
    unitTreatInd clus i z = if z (clus i) then 1 else 0 := rfl

omit [Fintype C] [DecidableEq C] [DecidableEq U] in
/-- **The tauHat identity at `p = 1/2`:** `τ̂ = (2/n) ∑ᵢ Yᵢ(2Dᵢ − 1)` (paper eq.
`eqn:estimatormain`). -/
lemma tauHat_half_eq (μ : U → (U → Bool) → ℝ) (z : C → Bool) :
    tauHat (1 / 2) clus μ z
      = (2 / (Fintype.card U : ℝ)) * ∑ i, summand clus μ i z := by
  unfold tauHat summand
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

omit [Fintype U] [Fintype C] in
/-- A summand reads only the coins of its cluster set `Cᵢ` (Assumption 1). -/
lemma summand_congr {μ : U → (U → Bool) → ℝ}
    (hloc : ∀ i d d', (∀ j, (j = i ∨ j ∈ G.N i) → d j = d' j) → μ i d = μ i d')
    (i : U) (z z' : C → Bool) (h : ∀ c ∈ closedClusters G clus i, z c = z' c) :
    summand clus μ i z = summand clus μ i z' := by
  have hown : z (clus i) = z' (clus i) := h _ (mem_closedClusters_self G clus i)
  have hμ : μ i (lift clus z) = μ i (lift clus z') := by
    refine hloc i _ _ fun j hj => h (clus j) (Finset.mem_image_of_mem _ ?_)
    rcases hj with rfl | hj
    · exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem hj
  simp only [summand, unitTreatInd_eq, hown, hμ]

open MeasureTheory ProbabilityTheory in
omit [Fintype U] in
/-- **Lemma B.1 (zero covariances), independence form.** Under the cluster design with
`p = 1/2`, if the potential outcomes satisfy first-order local interference and
the cluster sets of `i` and `j` are disjoint, then the summands `Yᵢ(2Dᵢ − 1)` and
`Yⱼ(2Dⱼ − 1)` are independent. -/
theorem indepFun_summand {μ : U → (U → Bool) → ℝ}
    (hloc : ∀ i d d', (∀ j, (j = i ∨ j ∈ G.N i) → d j = d' j) → μ i d = μ i d')
    (i j : U) (hij : ¬ DepPair G clus i j) :
    IndepFun (summand clus μ i) (summand clus μ j)
      (design (C := C) (1 / 2) (by norm_num) (by norm_num)).toMeasure := by
  unfold DepPair at hij
  rw [not_not] at hij
  simp only [design, clusterDesign, bernoulliDesign]
  exact indepFun_prodDesign_of_depends_on_disjoint_blocks _ hij _ _
    (fun w w' h => summand_congr G clus hloc i w w' h)
    (fun w w' h => summand_congr G clus hloc j w w' h)

omit [Fintype U] in
/-- **Lemma B.1 (zero covariances).** Under the cluster design with `p = 1/2`, if the potential
outcomes satisfy first-order local interference and the cluster sets of `i` and `j`
are disjoint, then the covariance of their summands is zero. -/
theorem cov_summand_eq_zero {μ : U → (U → Bool) → ℝ}
    (hloc : ∀ i d d', (∀ j, (j = i ∨ j ∈ G.N i) → d j = d' j) → μ i d = μ i d')
    (i j : U) (hij : ¬ DepPair G clus i j) :
    (design (C := C) (1 / 2) (by norm_num) (by norm_num)).Cov
      (summand clus μ i) (summand clus μ j) = 0 := by
  unfold DepPair at hij
  rw [not_not] at hij
  simp only [design, clusterDesign, bernoulliDesign]
  exact FiniteDesign.Cov_prod_disjoint_zero _ _ _ hij _ _
    (fun w w' h => summand_congr G clus hloc i w w' h)
    (fun w w' h => summand_congr G clus hloc j w w' h)

/-! ### Bounds on the pieces -/

omit [DecidableEq U] in
lemma le_psiMax_of_mem {ψL ψR x : ℝ} (h0 : ψL ≤ x) (h1 : x ≤ ψR) : |x| ≤ psiMax ψL ψR := by
  unfold psiMax
  rcases le_total 0 x with hx | hx
  · rw [abs_of_nonneg hx]
    exact (h1.trans (le_abs_self ψR)).trans (le_max_right _ _)
  · rw [abs_of_nonpos hx]
    exact (show -x ≤ |ψL| by have := neg_abs_le ψL; linarith).trans (le_max_left _ _)

lemma psiMax_nonneg (ψL ψR : ℝ) : 0 ≤ psiMax ψL ψR := (abs_nonneg _).trans (le_max_left _ _)

omit [DecidableEq U] in
lemma psiMax_pos {ψL ψR : ℝ} (h : ψL < ψR) : 0 < psiMax ψL ψR := by
  unfold psiMax
  by_contra hc
  push Not at hc
  have h1 : |ψL| = 0 := le_antisymm ((le_max_left _ _).trans hc) (abs_nonneg _)
  have h2 : |ψR| = 0 := le_antisymm ((le_max_right _ _).trans hc) (abs_nonneg _)
  rw [abs_eq_zero] at h1 h2
  linarith

/-- The outcome range is at most `2Ψ`: `ψ_R − ψ_L ≤ |ψ_R| + |ψ_L| ≤ 2Ψ`. -/
lemma sub_le_two_psiMax (ψL ψR : ℝ) : ψR - ψL ≤ 2 * psiMax ψL ψR := by
  unfold psiMax
  have := le_abs_self ψR
  have := neg_abs_le ψL
  have := le_max_left |ψL| |ψR|
  have := le_max_right |ψL| |ψR|
  linarith

omit [Fintype U] [DecidableEq U] in
lemma sum_not_ind_le_card (s : Finset U) (d : U → Bool) :
    ∑ k ∈ s, (if d k then (0 : ℝ) else 1) ≤ s.card := by
  calc ∑ k ∈ s, (if d k then (0 : ℝ) else 1) ≤ ∑ _k ∈ s, (1 : ℝ) :=
        Finset.sum_le_sum fun k _ => by split_ifs <;> norm_num
    _ = s.card := by simp

omit [Fintype C] [DecidableEq C] [Fintype U] in
lemma abs_baseTerm_le {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ)
    (i : U) (z : C → Bool) : |baseTerm clus μ i z| ≤ psiMax ψL ψR := by
  unfold baseTerm
  split_ifs
  · exact le_psiMax_of_mem (hμ.bounded i _).1 (hμ.bounded i _).2
  · rw [abs_neg]; exact le_psiMax_of_mem (hμ.bounded i _).1 (hμ.bounded i _).2

omit [Fintype C] [DecidableEq C] [Fintype U] in
lemma abs_summand_le {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ)
    (i : U) (z : C → Bool) : |summand clus μ i z| ≤ psiMax ψL ψR := by
  unfold summand
  rw [unitTreatInd_eq]
  have hb := le_psiMax_of_mem (hμ.bounded i (lift clus z)).1 (hμ.bounded i (lift clus z)).2
  split_ifs <;> norm_num <;> simpa using hb

omit [Fintype C] [DecidableEq C] [Fintype U] in
/-- The spillover remainder is at most `φ̄` (Assumption 2(ii)). -/
lemma abs_remTerm_le {ψL ψR φ : ℝ} (hφ : 0 ≤ φ) {μ : U → (U → Bool) → ℝ}
    (hμ : InClass G ψL ψR φ μ) (i : U) (z : C → Bool) : |remTerm clus μ i z| ≤ φ := by
  have hfrac : φ / G.degC i * ((G.N i).card : ℝ) ≤ φ := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (G.degC_pos i)]
    exact mul_le_mul_of_nonneg_left (le_max_right _ _) hφ
  have hφd : 0 ≤ φ / G.degC i := div_nonneg hφ (G.degC_pos i).le
  unfold remTerm baseTerm summand
  rw [unitTreatInd_eq]
  by_cases hz : z (clus i) = true
  · simp only [hz, ite_true]
    have hb := hμ.treated_side i (lift clus z) hz
    rw [show μ i (fun _ => true) - (2 * 1 - 1) * μ i (lift clus z)
        = -(μ i (lift clus z) - μ i (fun _ => true)) by ring, abs_neg]
    exact hb.trans ((mul_le_mul_of_nonneg_left (sum_not_ind_le_card _ _) hφd).trans hfrac)
  · have hz' : z (clus i) = false := by simpa using hz
    simp only [hz', Bool.false_eq_true, ite_false]
    have hb := hμ.control_side i (lift clus z) hz'
    rw [show -μ i (fun _ => false) - (2 * 0 - 1) * μ i (lift clus z)
        = μ i (lift clus z) - μ i (fun _ => false) by ring]
    exact hb.trans ((mul_le_mul_of_nonneg_left (sum_ind_le_card G i _) hφd).trans hfrac)

/-- Bounded statistics have bounded covariance: `|Cov(X, Y)| ≤ a·b` (Cauchy–Schwarz). -/
lemma abs_cov_le_mul {Ω : Type*} [Fintype Ω] (D : FiniteDesign Ω) (X Y : Ω → ℝ) {a b : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hX : ∀ ω, |X ω| ≤ a) (hY : ∀ ω, |Y ω| ≤ b) :
    |D.Cov X Y| ≤ a * b := by
  let _ : MeasurableSpace Ω := ⊤
  have : MeasurableSingletonClass Ω := ⟨fun _ => MeasurableSpace.measurableSet_top⟩
  have hvar : ∀ (W : Ω → ℝ) (c : ℝ), 0 ≤ c → (∀ ω, |W ω| ≤ c) → D.Var W ≤ c ^ 2 := by
    intro W c hc hW
    rw [FiniteDesign.Var_eq]
    have h1 : D.E (fun z => W z ^ 2) ≤ D.E (fun _ => c ^ 2) :=
      D.E_mono fun ω => by
        rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) (hW ω) 2
    rw [FiniteDesign.E_const] at h1
    nlinarith [sq_nonneg (D.E W)]
  refine (D.abs_Cov_le X Y).trans ?_
  exact mul_le_mul (Real.sqrt_le_iff.mpr ⟨ha, hvar X a ha hX⟩)
    (Real.sqrt_le_iff.mpr ⟨hb, hvar Y b hb hY⟩) (Real.sqrt_nonneg _) ha

omit [Fintype U] [DecidableEq U] in
/-- The no-spillover parts are uncorrelated across clusters and, within a cluster, have
covariance `¼(μᵢ(1) + μᵢ(0))(μⱼ(1) + μⱼ(0))`. -/
lemma cov_baseTerm (μ : U → (U → Bool) → ℝ) (i j : U) :
    (design (C := C) (1 / 2) (by norm_num) (by norm_num)).Cov
        (baseTerm clus μ i) (baseTerm clus μ j)
      = if clus i = clus j then
          1 / 4 * (μ i (fun _ => true) + μ i (fun _ => false))
            * (μ j (fun _ => true) + μ j (fun _ => false)) else 0 := by
  set gi : Bool → ℝ := fun b => if b then μ i (fun _ => true) else -μ i (fun _ => false)
  set gj : Bool → ℝ := fun b => if b then μ j (fun _ => true) else -μ j (fun _ => false)
  have hi : baseTerm clus μ i = fun z => gi (z (clus i)) := rfl
  have hj : baseTerm clus μ j = fun z => gj (z (clus j)) := rfl
  rw [hi, hj]
  split_ifs with h
  · rw [h]
    simp only [design, clusterDesign]
    rw [FiniteDesign.Cov_eq, bernoulliDesign_E_eval, bernoulliDesign_E_eval,
      bernoulliDesign_E_eval (g := fun b => gi b * gj b), coinDesign_E, coinDesign_E,
      coinDesign_E]
    simp only [gi, gj, ite_true, Bool.false_eq_true, ite_false]
    ring
  · simp only [design, clusterDesign, bernoulliDesign]
    refine FiniteDesign.Cov_prod_disjoint_zero _ {clus i} {clus j}
      (Finset.disjoint_singleton.mpr h) _ _ (fun w w' hw => ?_) (fun w w' hw => ?_)
    · rw [hw _ (Finset.mem_singleton_self _)]
    · rw [hw _ (Finset.mem_singleton_self _)]

omit [Fintype U] in
/-- **Lemma B.2 (non-zero covariances).** For outcomes in the paper's class with a
nonnegative spillover bound, under the cluster design with `p = 1/2`, the covariance of
two summands is `¼(μᵢ(1) + μᵢ(0))(μⱼ(1) + μⱼ(0))` if they share a cluster and `0` otherwise, up
to `2Ψφ̄ + φ̄²`, where `Ψ = max(|ψ_L|, |ψ_R|)`. The paper writes the error as a uniform
`O(φ̄ₙ)`. -/
theorem abs_cov_summand_sub_le {ψL ψR φ : ℝ} (hφ : 0 ≤ φ) {μ : U → (U → Bool) → ℝ}
    (hμ : InClass G ψL ψR φ μ) (i j : U) :
    |(design (C := C) (1 / 2) (by norm_num) (by norm_num)).Cov
        (summand clus μ i) (summand clus μ j)
      - (if clus i = clus j then
          1 / 4 * (μ i (fun _ => true) + μ i (fun _ => false))
            * (μ j (fun _ => true) + μ j (fun _ => false)) else 0)|
      ≤ 2 * psiMax ψL ψR * φ + φ ^ 2 := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set Ψ := psiMax ψL ψR
  have hΨ : 0 ≤ Ψ := psiMax_nonneg ψL ψR
  have hdec : ∀ k z, summand clus μ k z = baseTerm clus μ k z - remTerm clus μ k z := by
    intro k z; simp only [remTerm]; ring
  rw [D.Cov_congr (hdec i) (hdec j), FiniteDesign.Cov_sub_left, FiniteDesign.Cov_sub_right,
    FiniteDesign.Cov_sub_right, cov_baseTerm]
  have hbr : |D.Cov (baseTerm clus μ i) (remTerm clus μ j)| ≤ Ψ * φ :=
    abs_cov_le_mul D _ _ hΨ hφ (abs_baseTerm_le G clus hμ i) (abs_remTerm_le G clus hφ hμ j)
  have hrb : |D.Cov (remTerm clus μ i) (baseTerm clus μ j)| ≤ φ * Ψ :=
    abs_cov_le_mul D _ _ hφ hΨ (abs_remTerm_le G clus hφ hμ i) (abs_baseTerm_le G clus hμ j)
  have hrr : |D.Cov (remTerm clus μ i) (remTerm clus μ j)| ≤ φ * φ :=
    abs_cov_le_mul D _ _ hφ hφ (abs_remTerm_le G clus hφ hμ i) (abs_remTerm_le G clus hφ hμ j)
  rw [abs_le] at hbr hrb hrr ⊢
  constructor <;> nlinarith [hbr.1, hbr.2, hrb.1, hrb.2, hrr.1, hrr.2]

end Proofs

end Viviano

end Papers.arxiv_2310_14983

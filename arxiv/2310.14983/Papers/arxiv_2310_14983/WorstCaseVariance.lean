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

public import Papers.arxiv_2310_14983.Covariance
public import Papers.arxiv_2310_14983.RuleOfThumb
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
Viviano et al., Lemma 3.2 (worst-case variance) and Theorem 3.3 (worst-case MSE), with an
explicit finite-sample error, at the paper's treatment probability `p = 1/2`.

Notation: `n` units, `S = ∑ₖ nₖ²/n²` (`sizeShare`), `Ψ = max(|ψ_L|, |ψ_R|)` (`psiMax`),
`ψ̄ = (2Ψ)²` (`psiBar`), `N_max = max(1, maxᵢ deg i)` (`nMax`), and Assumption 3's rate
`φ̄ · min(n, N_max²)` (`locRate`).

* `abs_var_sub_mainVar_le` (the decomposition in the proof of Lemma 3.2, lines 1727–1782): for
  any outcome in the class, `Var τ̂` is within `4(2Ψφ̄ + φ̄²)·D/n²` of
  `V₀ = (1/n²) ∑ₖ (∑_{i∈k} (μᵢ(1) + μᵢ(0)))²`, where `D` counts the dependent pairs.
* `depCount_div_le`: `D/n² ≤ 4 min(n, N_max²) S` (the paper's bound on `∑ᵢ |Bᵢ ∪ Gᵢ|`).
* **Lemma 3.2, finite sample** (`var_tauHat_le`, `exists_var_tauHat_ge`, `worstVar_bounds`):
  every outcome in the class has `Var τ̂ ≤ ψ̄ S (1 + κ)`, and one outcome, the same one that
  attains Lemma 3.1's bias bound, has `Var τ̂ ≥ ψ̄ S (1 − κ)`, with
  `κ = 17 φ̄ min(n, N_max²)/Ψ`. Neither `K → ∞` nor bounded cluster sizes (`γ̄`) is needed:
  the error is relative to `S` directly, so the paper's step `S ≥ 1/K` (line 1796) is avoided.
* The paper's line 1792 claims `V₀ = S (ψ̄^{1/2} − φ̄)²` for the attaining outcome; units with
  no neighbors make it a strict inequality. `mainVar_worstOutcome_ge` proves the `≥` form and
  `line1792_eq_false` refutes the literal equality on a one-unit graph.
* **Theorem 3.3, finite sample** (`worstMSE_bounds`): `Var + λ·bias² ≤ B* (1 + κ)` for every
  outcome in the class and `≥ B* (1 − κ)` for one outcome that attains both the bias and the
  variance bound, where `B* = ψ̄ S + λφ̄² b_n²` is `worstMSE`.
* **Asymptotic forms** (`worstVar_asymptotic`, `worstMSE_asymptotic`): under Assumption 3,
  `limsup φ̄ₙ min(n, N_max²) ≤ ε` (stated as: for every `η > 0`, eventually `≤ ε + η`), both
  hold with `κ ≤ (17/Ψ)(ε + η)` eventually: the paper's `ψ̄ + O(ε)` and `1 + O(ε)`, with the
  remainder `O(ε + o(1))` because Assumption 3 is a limsup.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset Filter
open Causalean.Experimentation.DesignBased

namespace Viviano

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- The paper's maximum degree `N_max = max(1, maxᵢ |Nᵢ|)` of a graph. -/
def nMax (G : Graph U) : ℕ := max 1 (univ.sup fun i => (G.N i).card)

/-- Assumption 3's spillover rate `φ̄ · min(n, N_max²)` for a graph and a
spillover bound. -/
noncomputable def locRate (G : Graph U) (φ : ℝ) : ℝ :=
  φ * min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2)

/-- The cluster-size share `S = ∑ₖ nₖ²/n²` of a clustering. -/
noncomputable def sizeShare (clus : U → C) : ℝ :=
  (∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2

/-- The number of dependent ordered pairs `#{(i, j) : Cᵢ ∩ Cⱼ ≠ ∅}` for a
graph and a clustering (the paper's `∑ᵢ |Bᵢ ∪ Gᵢ|`). -/
noncomputable def depCount (G : Graph U) (clus : U → C) : ℝ :=
  ∑ i, ∑ j, if DepPair G clus i j then (1 : ℝ) else 0

/-- The within-cluster variance term `V₀ = (1/n²) ∑ₖ (∑_{i∈k} (μᵢ(1) + μᵢ(0)))²` of the
proof of Lemma 3.2 for a clustering and potential outcomes. -/
noncomputable def mainVar (clus : U → C) (μ : U → (U → Bool) → ℝ) : ℝ :=
  (1 / (Fintype.card U : ℝ) ^ 2) *
    ∑ c, clusterTotal clus (fun i => μ i (fun _ => true) + μ i (fun _ => false)) c ^ 2

/-- The bias `E τ̂ − τ` of the Horvitz–Thompson estimator at `p = 1/2` for a
clustering and potential outcomes. -/
noncomputable def biasHalf (clus : U → C) (μ : U → (U → Bool) → ℝ) : ℝ :=
  (design (C := C) (1 / 2) (by norm_num) (by norm_num)).E (tauHat (1 / 2) clus μ) - gate μ

/-- The variance of the Horvitz–Thompson estimator at `p = 1/2` for a
clustering and potential outcomes. -/
noncomputable def varHalf (clus : U → C) (μ : U → (U → Bool) → ℝ) : ℝ :=
  (design (C := C) (1 / 2) (by norm_num) (by norm_num)).Var (tauHat (1 / 2) clus μ)

/-- The negated potential outcomes `−μ` of potential outcomes. -/
def negOutcome (μ : U → (U → Bool) → ℝ) : U → (U → Bool) → ℝ := fun i d => -μ i d

section Proofs

variable (G : Graph U) (clus : U → C)

/-! ### The variance as a double sum of covariances -/

omit [DecidableEq U] in
lemma var_tauHat_half_eq (μ : U → (U → Bool) → ℝ) :
    varHalf clus μ = 4 / (Fintype.card U : ℝ) ^ 2 *
      ∑ i, ∑ j, (design (C := C) (1 / 2) (by norm_num) (by norm_num)).Cov
        (summand clus μ i) (summand clus μ j) := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  unfold varHalf
  rw [D.Var_congr (tauHat_half_eq clus μ), FiniteDesign.Var_const_mul,
    show (fun ω => ∑ i, summand clus μ i ω) = fun ω => ∑ i, (1 : ℝ) * summand clus μ i ω by
      simp, FiniteDesign.Var_linear_comb]
  simp only [one_mul]
  ring

omit [DecidableEq U] in
/-- `∑ᵢ∑ⱼ [c(i) = c(j)] sᵢ sⱼ = ∑ₖ (∑_{i∈k} sᵢ)²`. -/
lemma sum_sum_same_cluster (s : U → ℝ) :
    ∑ i, ∑ j, (if clus i = clus j then s i * s j else 0) = ∑ c, clusterTotal clus s c ^ 2 := by
  have h : ∀ c, clusterTotal clus s c = ∑ i, if clus i = c then s i else 0 := by
    intro c; unfold clusterTotal; rw [Finset.sum_filter]
  simp only [h, sq, Finset.sum_mul_sum]
  symm
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [ite_mul, zero_mul]
  rw [Finset.sum_ite_eq univ (clus i)]
  simp only [Finset.mem_univ, ite_true, mul_ite, mul_zero]
  by_cases hij : clus i = clus j
  · rw [ite_eq_left hij.symm, ite_eq_left hij]
  · rw [ite_eq_right (Ne.symm hij), ite_eq_right hij]

/-- **The covariance decomposition of Lemma 3.2.** For outcomes in the paper's class
with a nonnegative spillover bound, `|Var τ̂ − V₀| ≤ 4(2Ψφ̄ + φ̄²)·D/n²`, where
`D` counts the dependent pairs. Pairs that do not depend contribute nothing (Lemma B.1); the
others are within `2Ψφ̄ + φ̄²` of their no-spillover covariance (Lemma B.2). -/
theorem abs_var_sub_mainVar_le {ψL ψR φ : ℝ} (hφ : 0 ≤ φ) {μ : U → (U → Bool) → ℝ}
    (hμ : InClass G ψL ψR φ μ) :
    |varHalf clus μ - mainVar clus μ|
      ≤ 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) * depCount G clus / (Fintype.card U : ℝ) ^ 2 := by
  set D := design (C := C) (1 / 2) (by norm_num) (by norm_num)
  set s : U → ℝ := fun i => μ i (fun _ => true) + μ i (fun _ => false)
  set m : U → U → ℝ := fun i j => if clus i = clus j then 1 / 4 * s i * s j else 0
  set e := 2 * psiMax ψL ψR * φ + φ ^ 2
  have he : 0 ≤ e := by have := psiMax_nonneg ψL ψR; positivity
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
      ≤ e * (if DepPair G clus i j then 1 else 0) := by
    intro i j
    split_ifs with hd
    · rw [mul_one]; exact abs_cov_summand_sub_le G clus hφ hμ i j
    · have hc : clus i ≠ clus j := fun h => hd (depPair_of_clus_eq G clus h)
      rw [cov_summand_eq_zero G clus hμ.local_dep i j hd]
      simp [m, hc]
  calc 4 / (Fintype.card U : ℝ) ^ 2 *
        |∑ i, (∑ j, D.Cov (summand clus μ i) (summand clus μ j) - ∑ j, m i j)|
      ≤ 4 / (Fintype.card U : ℝ) ^ 2 *
          ∑ i, ∑ j, e * (if DepPair G clus i j then 1 else 0) := by
        refine mul_le_mul_of_nonneg_left ?_ hn
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
        rw [← Finset.sum_sub_distrib]
        exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => hterm i j)
    _ = 4 * e * depCount G clus / (Fintype.card U : ℝ) ^ 2 := by
        unfold depCount
        simp only [← Finset.mul_sum]
        ring

/-! ### Counting dependent pairs -/

omit [Fintype C] in
lemma depCount_le_sq : depCount G clus ≤ (Fintype.card U : ℝ) ^ 2 := by
  unfold depCount
  calc ∑ i, ∑ j, (if DepPair G clus i j then (1 : ℝ) else 0) ≤ ∑ _i : U, ∑ _j : U, (1 : ℝ) :=
        Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => by split_ifs <;> norm_num
    _ = (Fintype.card U : ℝ) ^ 2 := by simp [sq]

omit [Fintype C] [DecidableEq C] in
lemma card_N_le_nMax (i : U) : (G.N i).card ≤ nMax G :=
  (Finset.le_sup (f := fun i => (G.N i).card) (Finset.mem_univ i)).trans (le_max_right _ _)

omit [Fintype C] [DecidableEq C] in
lemma one_le_nMax : 1 ≤ nMax G := le_max_left _ _

omit [Fintype C] in
/-- The units whose cluster set contains `c` number at most `2 N_max n_c`. -/
lemma card_mem_closedClusters_le (c : C) :
    (univ.filter fun i => c ∈ closedClusters G clus i).card ≤ 2 * nMax G * clusterSize clus c := by
  have hsub : (univ.filter fun i => c ∈ closedClusters G clus i)
      ⊆ (univ.filter fun v => clus v = c).biUnion (fun v => insert v (G.N v)) := by
    intro i hi
    obtain ⟨v, hv, hvc⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hi).2
    refine Finset.mem_biUnion.mpr ⟨v, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hvc⟩, ?_⟩
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem ((G.symm i v).mp hv)
  refine (Finset.card_le_card hsub).trans (Finset.card_biUnion_le.trans ?_)
  calc ∑ v ∈ univ.filter (fun v => clus v = c), (insert v (G.N v)).card
      ≤ ∑ _v ∈ univ.filter (fun v => clus v = c), 2 * nMax G :=
        Finset.sum_le_sum fun v _ => (Finset.card_insert_le _ _).trans (by
          have := card_N_le_nMax G v; have := one_le_nMax G; omega)
    _ = 2 * nMax G * clusterSize clus c := by
        rw [Finset.sum_const, smul_eq_mul, clusterSize]; ring

omit [Fintype C] in
/-- **The dependency degree** (paper eq. `eq:mi`). If every degree is at most `d` and
every cluster has at most `s` units, then unit `i` is dependent on at most
`(d + 1)²·s` units. -/
theorem card_depPair_le {d s : ℕ} (hd : ∀ v, (G.N v).card ≤ d)
    (hs : ∀ c, (univ.filter fun i => clus i = c).card ≤ s) (i : U) :
    (univ.filter fun j => DepPair G clus i j).card ≤ (d + 1) ^ 2 * s := by
  set B := (closedClusters G clus i).biUnion fun c => univ.filter fun w => clus w = c
  have hsub : (univ.filter fun j => DepPair G clus i j) ⊆ B.biUnion fun w => insert w (G.N w) := by
    intro j hj
    have hj := (Finset.mem_filter.mp hj).2
    unfold DepPair at hj
    obtain ⟨c, hci, hcj⟩ := Finset.not_disjoint_iff.mp hj
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hcj
    refine Finset.mem_biUnion.mpr ⟨w, Finset.mem_biUnion.mpr ⟨clus w, hci, by simp⟩, ?_⟩
    rcases Finset.mem_insert.mp hw with rfl | hw
    · exact Finset.mem_insert_self _ _
    · exact Finset.mem_insert_of_mem ((G.symm j w).mp hw)
  have hcard : ∀ v, (insert v (G.N v)).card ≤ d + 1 := fun v =>
    (Finset.card_insert_le _ _).trans (Nat.succ_le_succ (hd v))
  have hB : B.card ≤ (d + 1) * s := by
    refine (Finset.card_biUnion_le).trans ?_
    calc ∑ c ∈ closedClusters G clus i, (univ.filter fun w => clus w = c).card
        ≤ ∑ _c ∈ closedClusters G clus i, s := Finset.sum_le_sum fun c _ => hs c
      _ = (closedClusters G clus i).card * s := by simp
      _ ≤ (d + 1) * s := Nat.mul_le_mul_right _
          (Finset.card_image_le.trans (hcard i))
  calc (univ.filter fun j => DepPair G clus i j).card
      ≤ (B.biUnion fun w => insert w (G.N w)).card := Finset.card_le_card hsub
    _ ≤ ∑ w ∈ B, (insert w (G.N w)).card := Finset.card_biUnion_le
    _ ≤ ∑ _w ∈ B, (d + 1) := Finset.sum_le_sum fun w _ => hcard w
    _ = B.card * (d + 1) := by simp
    _ ≤ (d + 1) * s * (d + 1) := Nat.mul_le_mul_right _ hB
    _ = (d + 1) ^ 2 * s := by ring

/-- **The paper's count of dependent pairs** (lines 1743–1762): `D ≤ 4 N_max² ∑ₖ nₖ²`. -/
theorem depCount_le : depCount G clus ≤ 4 * (nMax G : ℝ) ^ 2 * ∑ c,
    (clusterSize clus c : ℝ) ^ 2 := by
  set a : C → ℝ := fun c => ∑ i, if c ∈ closedClusters G clus i then (1 : ℝ) else 0
  have hdep : ∀ i j, (if DepPair G clus i j then (1 : ℝ) else 0)
      ≤ ∑ c, (if c ∈ closedClusters G clus i then (1 : ℝ) else 0)
          * (if c ∈ closedClusters G clus j then 1 else 0) := by
    intro i j
    have hnn : ∀ c ∈ univ, 0 ≤ (if c ∈ closedClusters G clus i then (1 : ℝ) else 0)
        * (if c ∈ closedClusters G clus j then 1 else 0) := fun c _ => by
      split_ifs <;> norm_num
    split_ifs with hd
    · obtain ⟨c, hci, hcj⟩ := Finset.not_disjoint_iff.mp hd
      have := Finset.single_le_sum hnn (Finset.mem_univ c)
      simpa [hci, hcj] using this
    · exact Finset.sum_nonneg hnn
  have hsum : depCount G clus ≤ ∑ c, a c ^ 2 := by
    unfold depCount
    calc ∑ i, ∑ j, (if DepPair G clus i j then (1 : ℝ) else 0)
        ≤ ∑ i, ∑ j, ∑ c, (if c ∈ closedClusters G clus i then (1 : ℝ) else 0)
            * (if c ∈ closedClusters G clus j then 1 else 0) :=
          Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hdep i j
      _ = ∑ c, a c ^ 2 := by
          simp only [a, sq, Finset.sum_mul_sum]
          symm
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.sum_comm]
  have ha : ∀ c, 0 ≤ a c ∧ a c ≤ 2 * nMax G * clusterSize clus c := by
    intro c
    refine ⟨Finset.sum_nonneg fun i _ => by split_ifs <;> norm_num, ?_⟩
    have h := card_mem_closedClusters_le G clus c
    have : a c = ((univ.filter fun i => c ∈ closedClusters G clus i).card : ℝ) := by
      simp only [a]; rw [Finset.sum_boole]
    rw [this]
    exact_mod_cast h
  refine hsum.trans ?_
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun c _ => ?_
  have := ha c
  calc a c ^ 2 ≤ (2 * nMax G * clusterSize clus c : ℝ) ^ 2 :=
        pow_le_pow_left₀ this.1 this.2 2
    _ = 4 * (nMax G : ℝ) ^ 2 * (clusterSize clus c : ℝ) ^ 2 := by ring

omit [DecidableEq U] in
lemma sum_clusterSize : ∑ c, (clusterSize clus c : ℝ) = Fintype.card U := by
  have := Finset.card_eq_sum_card_fiberwise (s := univ) (t := univ) (f := clus)
    (fun _ _ => Finset.mem_univ _)
  simp only [clusterSize]
  exact_mod_cast this.symm

omit [DecidableEq U] in
/-- `S ≥ 1/n`: `∑ₖ nₖ² ≥ ∑ₖ nₖ = n`. -/
lemma one_le_card_mul_sizeShare (hU : 0 < Fintype.card U) :
    1 ≤ (Fintype.card U : ℝ) * sizeShare clus := by
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hge : (Fintype.card U : ℝ) ≤ ∑ c, (clusterSize clus c : ℝ) ^ 2 := by
    rw [← sum_clusterSize clus]
    refine Finset.sum_le_sum fun c _ => ?_
    rcases Nat.eq_zero_or_pos (clusterSize clus c) with h | h
    · simp [h]
    · have : (1 : ℝ) ≤ clusterSize clus c := by exact_mod_cast h
      nlinarith
  unfold sizeShare
  rw [mul_div_assoc', le_div_iff₀ (by positivity)]
  nlinarith

omit [DecidableEq U] in
lemma sizeShare_nonneg : 0 ≤ sizeShare clus := by unfold sizeShare; positivity

/-- **The dependent-pair share** (line 1771): `D/n² ≤ 4 min(n, N_max²) S`. -/
theorem depCount_div_le (hU : 0 < Fintype.card U) :
    depCount G clus / (Fintype.card U : ℝ) ^ 2
      ≤ 4 * min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2) * sizeShare clus := by
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  have hS := sizeShare_nonneg clus
  have h1 : depCount G clus / (Fintype.card U : ℝ) ^ 2 ≤ (Fintype.card U : ℝ) * sizeShare clus :=
    (div_le_one (by positivity)).mpr (depCount_le_sq G clus) |>.trans
      (one_le_card_mul_sizeShare clus hU)
  have h2 : depCount G clus / (Fintype.card U : ℝ) ^ 2 ≤ 4 * (nMax G : ℝ) ^ 2 * sizeShare clus := by
    rw [div_le_iff₀ (by positivity), sizeShare]
    have := depCount_le G clus
    rw [mul_div_assoc', div_mul_cancel₀ _ (by positivity)]
    exact this
  rcases min_cases (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2) with ⟨hm, _⟩ | ⟨hm, _⟩
  · rw [hm]; nlinarith
  · rw [hm]; linarith

/-! ### The leading term -/

omit [DecidableEq U] [Fintype C] in
lemma abs_clusterTotal_le (s : U → ℝ) (a : ℝ) (hs : ∀ i, |s i| ≤ a) (c : C) :
    |clusterTotal clus s c| ≤ clusterSize clus c * a := by
  unfold clusterTotal clusterSize
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc ∑ i ∈ univ.filter (fun i => clus i = c), |s i|
      ≤ ∑ _i ∈ univ.filter (fun i => clus i = c), a := Finset.sum_le_sum fun i _ => hs i
    _ = _ := by simp

/-- The leading term is at most `ψ̄ S` for any outcome in the class. -/
theorem mainVar_le {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ) :
    mainVar clus μ ≤ psiBar ψL ψR * sizeShare clus := by
  set s : U → ℝ := fun i => μ i (fun _ => true) + μ i (fun _ => false)
  have hs : ∀ i, |s i| ≤ 2 * psiMax ψL ψR := by
    intro i
    have h1 : |μ i (fun _ => true)| ≤ psiMax ψL ψR :=
      le_psiMax_of_mem (hμ.bounded i _).1 (hμ.bounded i _).2
    have h2 : |μ i (fun _ => false)| ≤ psiMax ψL ψR :=
      le_psiMax_of_mem (hμ.bounded i _).1 (hμ.bounded i _).2
    exact (abs_add_le _ _).trans (by linarith)
  have hT : ∀ c, clusterTotal clus s c ^ 2
      ≤ (2 * psiMax ψL ψR) ^ 2 * (clusterSize clus c : ℝ) ^ 2 := by
    intro c
    have h := abs_clusterTotal_le clus s _ hs c
    calc clusterTotal clus s c ^ 2 = |clusterTotal clus s c| ^ 2 := (sq_abs _).symm
      _ ≤ (clusterSize clus c * (2 * psiMax ψL ψR)) ^ 2 :=
          pow_le_pow_left₀ (abs_nonneg _) h 2
      _ = _ := by ring
  unfold mainVar psiBar sizeShare
  calc 1 / (Fintype.card U : ℝ) ^ 2 * ∑ c, clusterTotal clus s c ^ 2
      ≤ 1 / (Fintype.card U : ℝ) ^ 2 *
          ∑ c, (2 * psiMax ψL ψR) ^ 2 * (clusterSize clus c : ℝ) ^ 2 :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun c _ => hT c) (by positivity)
    _ = _ := by rw [← Finset.mul_sum]; ring

omit [DecidableEq U] in
/-- If every `μᵢ(1) + μᵢ(0)` is at least `a ≥ 0`, the leading term is at least `a² S`. -/
lemma mainVar_ge_of_le {μ : U → (U → Bool) → ℝ} {a : ℝ} (ha : 0 ≤ a)
    (hs : ∀ i, a ≤ μ i (fun _ => true) + μ i (fun _ => false)) :
    a ^ 2 * sizeShare clus ≤ mainVar clus μ := by
  set s : U → ℝ := fun i => μ i (fun _ => true) + μ i (fun _ => false)
  have hT : ∀ c, a ^ 2 * (clusterSize clus c : ℝ) ^ 2 ≤ clusterTotal clus s c ^ 2 := by
    intro c
    have hge : (clusterSize clus c : ℝ) * a ≤ clusterTotal clus s c := by
      unfold clusterTotal clusterSize
      calc ((univ.filter fun i => clus i = c).card : ℝ) * a
          = ∑ _i ∈ univ.filter (fun i => clus i = c), a := by simp
        _ ≤ _ := Finset.sum_le_sum fun i _ => hs i
    have h0 : 0 ≤ (clusterSize clus c : ℝ) * a := by positivity
    calc a ^ 2 * (clusterSize clus c : ℝ) ^ 2 = ((clusterSize clus c : ℝ) * a) ^ 2 := by ring
      _ ≤ _ := pow_le_pow_left₀ h0 hge 2
  unfold mainVar sizeShare
  calc a ^ 2 * ((∑ c, (clusterSize clus c : ℝ) ^ 2) / (Fintype.card U : ℝ) ^ 2)
      = 1 / (Fintype.card U : ℝ) ^ 2 * ∑ c, a ^ 2 * (clusterSize clus c : ℝ) ^ 2 := by
        rw [← Finset.mul_sum]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun c _ => hT c) (by positivity)

omit [Fintype C] [DecidableEq C] [Fintype U] in
/-- For the paper's attaining outcome (eq. `eq:worst_case`),
`μᵢ(1) + μᵢ(0) = 2ψ_R − φ̄|Nᵢ|/max(1,|Nᵢ|)`: `2ψ_R − φ̄` for units with neighbors and `2ψ_R` for
units without. -/
lemma worstOutcome_sum (ψR φ : ℝ) (i : U) :
    worstOutcome G ψR φ i (fun _ => true) + worstOutcome G ψR φ i (fun _ => false)
      = 2 * ψR - φ * (G.N i).card / G.degC i := by
  rw [worstOutcome_apply, worstOutcome_apply]
  simp only [treatedShare, ite_true, Bool.false_eq_true, ite_false, Finset.sum_const,
    nsmul_eq_mul, mul_one]
  ring

/-- **Line 1792, corrected.** For the paper's attaining outcome with `φ̄ ≤ 2ψ_R` and
`φ̄ ≥ 0`, the leading term is at least `S(2ψ_R − φ̄)²`. The paper writes `=`;
units without neighbors make it `≥`. -/
theorem mainVar_worstOutcome_ge {ψR φ : ℝ} (hφ0 : 0 ≤ φ) (hφ : φ ≤ 2 * ψR) :
    (2 * ψR - φ) ^ 2 * sizeShare clus ≤ mainVar clus (worstOutcome G ψR φ) := by
  refine mainVar_ge_of_le clus (by linarith) fun i => ?_
  rw [worstOutcome_sum]
  have h := card_div_degC_le_one G i
  have : φ * (G.N i).card / G.degC i ≤ φ := by
    rw [mul_div_assoc]; nlinarith
  linarith

/-! ### Negating the outcomes -/

omit [Fintype C] [DecidableEq C] [Fintype U] in
lemma inClass_negOutcome {ψL ψR φ : ℝ} {μ : U → (U → Bool) → ℝ}
    (hμ : InClass G (-ψR) (-ψL) φ μ) : InClass G ψL ψR φ (negOutcome μ) := by
  refine ⟨fun i d d' h => by simp only [negOutcome, hμ.local_dep i d d' h], fun i d => ?_,
    fun i d hd => ?_, fun i d hd => ?_⟩
  · have := hμ.bounded i d
    simp only [negOutcome]; constructor <;> linarith [this.1, this.2]
  · have := hμ.control_side i d hd
    simp only [negOutcome]
    rwa [show -μ i d - -μ i (fun _ => false) = -(μ i d - μ i (fun _ => false)) by ring, abs_neg]
  · have := hμ.treated_side i d hd
    simp only [negOutcome]
    rwa [show -μ i d - -μ i (fun _ => true) = -(μ i d - μ i (fun _ => true)) by ring, abs_neg]

omit [DecidableEq U] [Fintype C] [DecidableEq C] in
lemma tauHat_negOutcome (μ : U → (U → Bool) → ℝ) (z : C → Bool) :
    tauHat (1 / 2) clus (negOutcome μ) z = -tauHat (1 / 2) clus μ z := by
  unfold tauHat negOutcome
  rw [← mul_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

omit [DecidableEq U] in
lemma varHalf_negOutcome (μ : U → (U → Bool) → ℝ) :
    varHalf clus (negOutcome μ) = varHalf clus μ := by
  unfold varHalf
  rw [FiniteDesign.Var_congr _ (fun z => (tauHat_negOutcome clus μ z).trans (neg_one_mul _).symm),
    FiniteDesign.Var_const_mul]
  norm_num

omit [DecidableEq U] in
lemma biasHalf_negOutcome (μ : U → (U → Bool) → ℝ) :
    biasHalf clus (negOutcome μ) = -biasHalf clus μ := by
  have hg : gate (negOutcome μ) = -gate μ := by
    unfold gate negOutcome
    rw [← mul_neg, ← Finset.sum_neg_distrib]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  unfold biasHalf
  rw [FiniteDesign.E_congr _ (tauHat_negOutcome clus μ), FiniteDesign.E_neg, hg]
  ring

omit [DecidableEq U] in
lemma mainVar_negOutcome (μ : U → (U → Bool) → ℝ) :
    mainVar clus (negOutcome μ) = mainVar clus μ := by
  unfold mainVar negOutcome clusterTotal
  congr 1
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← neg_sq]
  congr 1
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  ring

/-! ### One outcome serves both bounds -/

/-- The attaining outcome when `|ψ_L| ≤ ψ_R`: the paper's `μ*` of eq. `eq:worst_case`. -/
lemma exists_attainer_pos {ψL ψR φ : ℝ} (hψ : |ψL| ≤ ψR) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) :
    ∃ μ, InClass G ψL ψR φ μ ∧ |biasHalf clus μ| = φ * G.bn clus ∧
      (2 * psiMax ψL ψR - φ) ^ 2 * sizeShare clus ≤ mainVar clus μ := by
  have hR : 0 ≤ ψR := (abs_nonneg _).trans hψ
  have hΨ : psiMax ψL ψR = ψR := by
    unfold psiMax; rw [abs_of_nonneg hR]; exact max_eq_right hψ
  refine ⟨worstOutcome G ψR φ, worstOutcome_inClass G ψL ψR φ hφ0 hφ, ?_, ?_⟩
  · unfold biasHalf worstOutcome
    rw [bias_linearOutcome_equal G clus _ 0 φ (1 / 2) (by norm_num) (by norm_num), abs_mul,
      abs_neg, abs_of_nonneg hφ0, abs_of_nonneg (G.bn_mem_Icc clus).1]
  · rw [hΨ]
    exact mainVar_worstOutcome_ge G clus hφ0 (by have := neg_abs_le ψL; linarith)

/-- **One outcome attains the bias bound and nearly attains the variance leading term.** For
`0 ≤ φ̄ ≤ ψ_R − ψ_L`, some outcome in the class has bias exactly `φ̄ b_n` (Lemma
3.1) and leading term at least `S(2Ψ − φ̄)²`. When `|ψ_R| ≥ |ψ_L|` it is the first branch
of the paper's `μ*` (eq. `eq:worst_case`). When `|ψ_L| > |ψ_R|` this proof uses the mirror image
`−μ*` of the first branch, for convenience; that is a valid alternative to the paper's own second
branch `ψ_L + φ̄·(treated share)`, which `worstOutcomeL_attains` proves directly. This is the
sharpness the proof of Theorem 3.3 (line 1851) needs: the *same* outcome serves both. The statement
is about the leading term `V₀`, not `Var τ̂`; `worstVar_bounds` has the variance. -/
theorem exists_attainer {ψL ψR φ : ℝ} (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) :
    ∃ μ, InClass G ψL ψR φ μ ∧ |biasHalf clus μ| = φ * G.bn clus ∧
      (2 * psiMax ψL ψR - φ) ^ 2 * sizeShare clus ≤ mainVar clus μ := by
  by_cases h : |ψL| ≤ ψR
  · exact exists_attainer_pos G clus h hφ0 hφ
  · push Not at h
    have hL : ψL < 0 := by
      by_contra hc; push Not at hc; rw [abs_of_nonneg hc] at h; linarith
    have h' : |-ψR| ≤ -ψL := by
      rw [abs_neg, abs_le]; constructor <;> linarith [abs_of_neg hL ▸ h]
    obtain ⟨μ, hμ, hb, hv⟩ := exists_attainer_pos G clus h' hφ0 (by linarith)
    have hΨ : psiMax (-ψR) (-ψL) = psiMax ψL ψR := by
      unfold psiMax; rw [abs_neg, abs_neg, max_comm]
    refine ⟨negOutcome μ, inClass_negOutcome G hμ, ?_, ?_⟩
    · rw [biasHalf_negOutcome, abs_neg, hb]
    · rw [mainVar_negOutcome, ← hΨ]; exact hv

/-- The second branch of the paper's attaining outcome (eq. `eq:worst_case`, case
`|ψ_L| > |ψ_R|`): the lower end `ψ_L` plus `φ̄` times the treated share of
neighbors, with no direct effect. -/
noncomputable def worstOutcomeL (ψL φ : ℝ) : U → (U → Bool) → ℝ :=
  linearOutcome G (fun _ => ψL) 0 φ φ

omit [Fintype U] in
lemma worstOutcomeL_apply (ψL φ : ℝ) (i : U) (d : U → Bool) :
    worstOutcomeL G ψL φ i d = ψL + φ * treatedShare G i d := by
  simp only [worstOutcomeL, linearOutcome]
  ring

omit [Fintype U] in
lemma worstOutcomeL_inClass (ψL ψR φ : ℝ) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) :
    InClass G ψL ψR φ (worstOutcomeL G ψL φ) := by
  have hshare_all_true : ∀ i, treatedShare G i (fun _ => true) = (G.N i).card / G.degC i := by
    intro i; simp [treatedShare]
  have hshare_all_false : ∀ i, treatedShare G i (fun _ => false) = 0 := by
    intro i; simp [treatedShare]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i d d' h
    rw [worstOutcomeL_apply, worstOutcomeL_apply]
    congr 2
    unfold treatedShare
    congr 1
    exact Finset.sum_congr rfl fun k hk => by rw [h k (Or.inr hk)]
  · intro i d
    rw [worstOutcomeL_apply]
    have hs0 := treatedShare_nonneg G i d
    have hs1 : treatedShare G i d ≤ (G.N i).card / G.degC i :=
      div_le_div_of_nonneg_right (sum_ind_le_card G i d) (G.degC_pos i).le
    have hc := card_div_degC_le_one G i
    have : φ * treatedShare G i d ≤ φ := by nlinarith
    constructor <;> nlinarith [mul_nonneg hφ0 hs0]
  · intro i d _
    rw [worstOutcomeL_apply, worstOutcomeL_apply, hshare_all_false]
    have hs0 := treatedShare_nonneg G i d
    rw [show ψL + φ * treatedShare G i d - (ψL + φ * 0) = φ * treatedShare G i d by ring,
      abs_of_nonneg (mul_nonneg hφ0 hs0), treatedShare]
    ring_nf
    rfl
  · intro i d _
    rw [worstOutcomeL_apply, worstOutcomeL_apply, hshare_all_true, sum_untreated]
    have hle : treatedShare G i d ≤ (G.N i).card / G.degC i :=
      div_le_div_of_nonneg_right (sum_ind_le_card G i d) (G.degC_pos i).le
    rw [show ψL + φ * treatedShare G i d - (ψL + φ * ((G.N i).card / G.degC i))
        = -(φ * ((G.N i).card / G.degC i - treatedShare G i d)) by ring,
      abs_neg, abs_of_nonneg (mul_nonneg hφ0 (by linarith)), treatedShare]
    field_simp
    exact le_rfl

/-- **The paper's second branch attains the bias bound and nearly attains the leading term.** When
`|ψ_L| > ψ_R` and `0 ≤ φ̄ ≤ ψ_R − ψ_L`, the outcome `ψ_L + φ̄·(treated
share)` of eq. `eq:worst_case` is in the class, has bias exactly `φ̄ b_n`, and has leading term at
least `S(2Ψ − φ̄)²` (lines 1788–1790, with `≥` for units without neighbors as at line 1792).
-/
theorem worstOutcomeL_attains {ψL ψR φ : ℝ} (hψ : ψR < |ψL|) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) :
    InClass G ψL ψR φ (worstOutcomeL G ψL φ) ∧
      |biasHalf clus (worstOutcomeL G ψL φ)| = φ * G.bn clus ∧
      (2 * psiMax ψL ψR - φ) ^ 2 * sizeShare clus ≤ mainVar clus (worstOutcomeL G ψL φ) := by
  have hL : ψL < 0 := by
    by_contra hc; push Not at hc; rw [abs_of_nonneg hc] at hψ; linarith
  rw [abs_of_neg hL] at hψ
  have hΨ : psiMax ψL ψR = -ψL := by
    unfold psiMax; rw [abs_of_neg hL]; exact max_eq_left (abs_le.mpr ⟨by linarith, by linarith⟩)
  refine ⟨worstOutcomeL_inClass G ψL ψR φ hφ0 hφ, ?_, ?_⟩
  · unfold biasHalf worstOutcomeL
    rw [bias_linearOutcome_equal G clus _ 0 φ (1 / 2) (by norm_num) (by norm_num), abs_mul,
      abs_neg, abs_of_nonneg hφ0, abs_of_nonneg (G.bn_mem_Icc clus).1]
  · rw [← mainVar_negOutcome, hΨ]
    refine mainVar_ge_of_le clus (by linarith) fun i => ?_
    simp only [negOutcome, worstOutcomeL_apply, treatedShare, ite_true, Bool.false_eq_true,
      ite_false, Finset.sum_const, nsmul_eq_mul, mul_one, mul_zero, zero_div]
    have h := card_div_degC_le_one G i
    have : φ * ((G.N i).card / G.degC i) ≤ φ := by nlinarith
    linarith

/-! ### Lemma 3.2 -/

/-- **Lemma 3.2, upper bound, finite sample.** For outcomes in the paper's class with
a nonnegative spillover bound on a nonempty population, `Var τ̂ ≤ S(ψ̄ +
16(2Ψφ̄ + φ̄²) min(n, N_max²))`. -/
theorem var_tauHat_le {ψL ψR φ : ℝ} (hφ : 0 ≤ φ) (hU : 0 < Fintype.card U)
    {μ : U → (U → Bool) → ℝ} (hμ : InClass G ψL ψR φ μ) :
    varHalf clus μ ≤ sizeShare clus * (psiBar ψL ψR
      + 16 * (2 * psiMax ψL ψR * φ + φ ^ 2) * min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2)) := by
  have h1 := abs_var_sub_mainVar_le G clus hφ hμ
  have h2 := depCount_div_le G clus hU
  have h3 := mainVar_le G clus hμ
  have he : 0 ≤ 2 * psiMax ψL ψR * φ + φ ^ 2 := by have := psiMax_nonneg ψL ψR; positivity
  have h4 : 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) * depCount G clus / (Fintype.card U : ℝ) ^ 2
      ≤ 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) *
        (4 * min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2) * sizeShare clus) := by
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left h2 (by positivity)
  have := (abs_le.mp h1).2
  nlinarith

/-- **Lemma 3.2, attainment, finite sample.** For `0 ≤ φ̄ ≤ ψ_R − ψ_L` on a
nonempty population, some outcome in the class has bias exactly `φ̄ b_n` and
`Var τ̂ ≥ S((2Ψ − φ̄)² − 16(2Ψφ̄ + φ̄²) min(n, N_max²))`. -/
theorem exists_var_tauHat_ge {ψL ψR φ : ℝ} (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL)
    (hU : 0 < Fintype.card U) :
    ∃ μ, InClass G ψL ψR φ μ ∧ |biasHalf clus μ| = φ * G.bn clus ∧
      sizeShare clus * ((2 * psiMax ψL ψR - φ) ^ 2
        - 16 * (2 * psiMax ψL ψR * φ + φ ^ 2) * min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2))
        ≤ varHalf clus μ := by
  obtain ⟨μ, hμ, hb, hv⟩ := exists_attainer G clus hφ0 hφ
  refine ⟨μ, hμ, hb, ?_⟩
  have h1 := abs_var_sub_mainVar_le G clus hφ0 hμ
  have h2 := depCount_div_le G clus hU
  have he : 0 ≤ 2 * psiMax ψL ψR * φ + φ ^ 2 := by have := psiMax_nonneg ψL ψR; positivity
  have h4 : 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) * depCount G clus / (Fintype.card U : ℝ) ^ 2
      ≤ 4 * (2 * psiMax ψL ψR * φ + φ ^ 2) *
        (4 * min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2) * sizeShare clus) := by
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left h2 (by positivity)
  have := (abs_le.mp h1).1
  nlinarith

omit [DecidableEq C] in
lemma one_le_min_card_nMax (hU : 0 < Fintype.card U) :
    1 ≤ min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2) := by
  have h1 : (1 : ℝ) ≤ Fintype.card U := by exact_mod_cast hU
  have h2 : (1 : ℝ) ≤ nMax G := by exact_mod_cast one_le_nMax G
  exact le_min h1 (by nlinarith)

/-- **Lemma 3.2, finite sample, in the paper's form.** For `ψ_L < ψ_R`, `0 ≤ φ̄ ≤
ψ_R − ψ_L` and a nonempty population, with
`κ = 17 φ̄ min(n, N_max²)/Ψ`: every outcome in the class has `Var τ̂ ≤ ψ̄ S (1 + κ)`, and one
outcome, which also attains the bias bound `φ̄ b_n`, has `Var τ̂ ≥ ψ̄ S (1 − κ)`. This is
`sup_μ Var τ̂ = S(ψ̄ + O(φ̄ min(n, N_max²)))` with an explicit constant `17·4Ψ = 68Ψ`. -/
theorem worstVar_bounds {ψL ψR φ : ℝ} (hψ : ψL < ψR) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL)
    (hU : 0 < Fintype.card U) :
    (∀ μ, InClass G ψL ψR φ μ →
      varHalf clus μ ≤ psiBar ψL ψR * sizeShare clus *
        (1 + 17 * locRate G φ / psiMax ψL ψR)) ∧
    ∃ μ, InClass G ψL ψR φ μ ∧ |biasHalf clus μ| = φ * G.bn clus ∧
      psiBar ψL ψR * sizeShare clus * (1 - 17 * locRate G φ / psiMax ψL ψR)
        ≤ varHalf clus μ := by
  set Ψ := psiMax ψL ψR
  set m := min (Fintype.card U : ℝ) ((nMax G : ℝ) ^ 2)
  have hΨ : 0 < Ψ := psiMax_pos hψ
  have hφΨ : φ ≤ 2 * Ψ := hφ.trans (sub_le_two_psiMax ψL ψR)
  have hm : 1 ≤ m := one_le_min_card_nMax G hU
  have hS := sizeShare_nonneg clus
  have hL : locRate G φ = φ * m := rfl
  have hkey : 17 * locRate G φ / Ψ * psiBar ψL ψR = 68 * Ψ * (φ * m) := by
    rw [hL]; unfold psiBar; field_simp; ring
  have he : 2 * Ψ * φ + φ ^ 2 ≤ 4 * Ψ * φ := by nlinarith
  refine ⟨fun μ hμ => ?_, ?_⟩
  · refine (var_tauHat_le G clus hφ0 hU hμ).trans ?_
    have h16 : 16 * (2 * Ψ * φ + φ ^ 2) * m ≤ 68 * Ψ * (φ * m) := by nlinarith
    calc sizeShare clus * (psiBar ψL ψR + 16 * (2 * Ψ * φ + φ ^ 2) * m)
        ≤ sizeShare clus * (psiBar ψL ψR + 68 * Ψ * (φ * m)) :=
          mul_le_mul_of_nonneg_left (by linarith) hS
      _ = _ := by rw [← hkey]; ring
  · obtain ⟨μ, hμ, hb, hv⟩ := exists_var_tauHat_ge G clus hφ0 hφ hU
    refine ⟨μ, hμ, hb, le_trans ?_ hv⟩
    have hlow : psiBar ψL ψR - 68 * Ψ * (φ * m)
        ≤ (2 * Ψ - φ) ^ 2 - 16 * (2 * Ψ * φ + φ ^ 2) * m := by
      unfold psiBar; nlinarith
    calc psiBar ψL ψR * sizeShare clus * (1 - 17 * locRate G φ / Ψ)
        = sizeShare clus * (psiBar ψL ψR - 68 * Ψ * (φ * m)) := by rw [← hkey]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hlow hS

/-! ### Theorem 3.3 -/

/-- **Theorem 3.3, finite sample.** For `ψ_L < ψ_R`, `0 ≤ φ̄ ≤ ψ_R − ψ_L`,
a nonempty population and a bias weight `λ ≥ 0`, with
`κ = 17 φ̄ min(n, N_max²)/Ψ` and `B* = ψ̄ S + λφ̄² b_n²` (`worstMSE`): every outcome in the
class has `Var τ̂ + λ·bias² ≤ B*(1 + κ)`, and one outcome attains `|bias| = φ̄ b_n` and
`Var τ̂ + λ·bias² ≥ B*(1 − κ)`. The same outcome serves both bounds (line 1851). -/
theorem worstMSE_bounds {ψL ψR φ lam : ℝ} (hψ : ψL < ψR) (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL)
    (hU : 0 < Fintype.card U) (hlam : 0 ≤ lam) :
    (∀ μ, InClass G ψL ψR φ μ →
      varHalf clus μ + lam * biasHalf clus μ ^ 2
        ≤ worstMSE G clus (psiBar ψL ψR) (lam * φ ^ 2) * (1 + 17 * locRate G φ / psiMax ψL ψR)) ∧
    ∃ μ, InClass G ψL ψR φ μ ∧ |biasHalf clus μ| = φ * G.bn clus ∧
      worstMSE G clus (psiBar ψL ψR) (lam * φ ^ 2) * (1 - 17 * locRate G φ / psiMax ψL ψR)
        ≤ varHalf clus μ + lam * biasHalf clus μ ^ 2 := by
  obtain ⟨hup, μ, hμ, hb, hlow⟩ := worstVar_bounds G clus hψ hφ0 hφ hU
  have hκ : 0 ≤ 17 * locRate G φ / psiMax ψL ψR := by
    have := psiMax_pos hψ
    have : 0 ≤ locRate G φ := by
      unfold locRate; exact mul_nonneg hφ0 ((one_le_min_card_nMax G hU).trans' zero_le_one)
    positivity
  have hW : worstMSE G clus (psiBar ψL ψR) (lam * φ ^ 2)
      = psiBar ψL ψR * sizeShare clus + lam * φ ^ 2 * G.bn clus ^ 2 := by
    unfold worstMSE sizeShare; ring
  have hB : 0 ≤ lam * φ ^ 2 * G.bn clus ^ 2 := by positivity
  refine ⟨fun ν hν => ?_, μ, hμ, hb, ?_⟩
  · have hbias : |biasHalf clus ν| ≤ φ * G.bn clus :=
      abs_bias_le G clus ψL ψR φ (1 / 2) (by norm_num) (by norm_num) ν hν
    have hsq : biasHalf clus ν ^ 2 ≤ (φ * G.bn clus) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hbias 2
    have := hup ν hν
    rw [hW]
    nlinarith [mul_le_mul_of_nonneg_left hsq hlam]
  · have hsq : biasHalf clus μ ^ 2 = (φ * G.bn clus) ^ 2 := by rw [← sq_abs, hb]
    rw [hW, hsq]
    nlinarith

/-- **Line 1792's equality fails.** On one unit with no neighbors, outcome range `[0, 1]` and
`φ̄ = 1`, the paper's attaining outcome has leading term `4` (`μ(1) + μ(0) = 2ψ_R`), not
`S(ψ̄^{1/2} − φ̄)² = 1`. -/
theorem line1792_eq_false :
    let G : Graph (Fin 1) := ⟨fun _ => ∅, by simp, by simp⟩
    mainVar (id : Fin 1 → Fin 1) (worstOutcome G 1 1)
      ≠ sizeShare (id : Fin 1 → Fin 1) * (2 * psiMax 0 1 - 1) ^ 2 := by
  intro G
  have hS : sizeShare (id : Fin 1 → Fin 1) = 1 := by
    have : clusterSize (id : Fin 1 → Fin 1) 0 = 1 := by decide
    simp [sizeShare, this]
  have hM : mainVar (id : Fin 1 → Fin 1) (worstOutcome G 1 1) = 4 := by
    have hs : ∀ i : Fin 1, worstOutcome G 1 1 i (fun _ => true)
        + worstOutcome G 1 1 i (fun _ => false) = 2 := by
      intro i
      rw [worstOutcome_sum]
      simp [G]
    have hT : clusterTotal (id : Fin 1 → Fin 1) (fun i => worstOutcome G 1 1 i (fun _ => true)
        + worstOutcome G 1 1 i (fun _ => false)) 0 = 2 := by
      unfold clusterTotal
      rw [show (univ.filter fun i : Fin 1 => id i = 0) = {0} by decide, Finset.sum_singleton, hs]
    unfold mainVar
    rw [Fin.sum_univ_one, hT]
    norm_num
  have hΨ : psiMax 0 1 = 1 := by simp [psiMax]
  rw [hS, hM, hΨ]
  norm_num

end Proofs

/-! ### Asymptotic forms -/

section Asymptotic

variable {U C : ℕ → Type*} [∀ n, Fintype (U n)] [∀ n, DecidableEq (U n)] [∀ n, Fintype (C n)]
  [∀ n, DecidableEq (C n)]

/-- **Lemma 3.2** (`sup_μ Var τ̂ = S(ψ̄ + O(ε))`, corrected to `O(ε + o(1))`). Along a sequence
of graphs and clusterings with fixed `ψ_L < ψ_R`, spillover bounds
`0 ≤ φ̄ₙ ≤ ψ_R − ψ_L` and nonempty populations, suppose Assumption 3:
`limsup φ̄ₙ min(n, N_max²) ≤ ε`, i.e. for every `η > 0`, eventually `φ̄ₙ min(n, N_max²) ≤ ε +
η`. Then for every `η > 0`, eventually every outcome in the class has
`Var τ̂ ≤ ψ̄ Sₙ (1 + (17/Ψ)(ε + η))`, and one outcome, which attains the bias bound, has
`Var τ̂ ≥ ψ̄ Sₙ (1 − (17/Ψ)(ε + η))`. Neither `Kₙ → ∞` nor bounded cluster sizes is
needed. -/
theorem worstVar_asymptotic (G : ∀ n, Graph (U n)) (clus : ∀ n, U n → C n) {ψL ψR ε : ℝ}
    (φ : ℕ → ℝ) (hψ : ψL < ψR) (hφ0 : ∀ n, 0 ≤ φ n) (hφ : ∀ n, φ n ≤ ψR - ψL)
    (hU : ∀ n, 0 < Fintype.card (U n))
    (hloc : ∀ η > 0, ∀ᶠ n in atTop, locRate (G n) (φ n) ≤ ε + η) :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (G n) ψL ψR (φ n) μ →
        varHalf (clus n) μ
          ≤ psiBar ψL ψR * sizeShare (clus n) * (1 + 17 / psiMax ψL ψR * (ε + η))) ∧
      ∃ μ, InClass (G n) ψL ψR (φ n) μ ∧ |biasHalf (clus n) μ| = φ n * (G n).bn (clus n) ∧
        psiBar ψL ψR * sizeShare (clus n) * (1 - 17 / psiMax ψL ψR * (ε + η))
          ≤ varHalf (clus n) μ := by
  intro η hη
  filter_upwards [hloc η hη] with n hn
  have hΨ := psiMax_pos hψ
  have hP : 0 ≤ psiBar ψL ψR * sizeShare (clus n) := by
    have := sizeShare_nonneg (clus n); unfold psiBar; positivity
  have hκ : 17 * locRate (G n) (φ n) / psiMax ψL ψR ≤ 17 / psiMax ψL ψR * (ε + η) := by
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right (by linarith) hΨ.le
  obtain ⟨hup, μ, hμ, hb, hlow⟩ := worstVar_bounds (G n) (clus n) hψ (hφ0 n) (hφ n) (hU n)
  refine ⟨fun ν hν => (hup ν hν).trans ?_, μ, hμ, hb, le_trans ?_ hlow⟩
  · exact mul_le_mul_of_nonneg_left (by linarith) hP
  · exact mul_le_mul_of_nonneg_left (by linarith) hP

/-- **Theorem 3.3** (`B_n = B*_n (1 + O(ε))`, corrected to `1 + O(ε + o(1))`). Under the
hypotheses of `worstVar_asymptotic` and a bias weight `λ ≥ 0`: for every `η > 0`,
eventually every outcome in the class has `Var τ̂ + λ·bias² ≤ B*ₙ (1 + (17/Ψ)(ε + η))`, and one
outcome, attaining `|bias| = φ̄ₙ b_n`, has `Var τ̂ + λ·bias² ≥ B*ₙ (1 − (17/Ψ)(ε + η))`. -/
theorem worstMSE_asymptotic (G : ∀ n, Graph (U n)) (clus : ∀ n, U n → C n) {ψL ψR ε lam : ℝ}
    (φ : ℕ → ℝ) (hψ : ψL < ψR) (hφ0 : ∀ n, 0 ≤ φ n) (hφ : ∀ n, φ n ≤ ψR - ψL)
    (hU : ∀ n, 0 < Fintype.card (U n)) (hlam : 0 ≤ lam)
    (hloc : ∀ η > 0, ∀ᶠ n in atTop, locRate (G n) (φ n) ≤ ε + η) :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (G n) ψL ψR (φ n) μ →
        varHalf (clus n) μ + lam * biasHalf (clus n) μ ^ 2
          ≤ worstMSE (G n) (clus n) (psiBar ψL ψR) (lam * φ n ^ 2)
            * (1 + 17 / psiMax ψL ψR * (ε + η))) ∧
      ∃ μ, InClass (G n) ψL ψR (φ n) μ ∧ |biasHalf (clus n) μ| = φ n * (G n).bn (clus n) ∧
        worstMSE (G n) (clus n) (psiBar ψL ψR) (lam * φ n ^ 2)
            * (1 - 17 / psiMax ψL ψR * (ε + η))
          ≤ varHalf (clus n) μ + lam * biasHalf (clus n) μ ^ 2 := by
  intro η hη
  filter_upwards [hloc η hη] with n hn
  have hΨ := psiMax_pos hψ
  have hW : 0 ≤ worstMSE (G n) (clus n) (psiBar ψL ψR) (lam * φ n ^ 2) := by
    have := sizeShare_nonneg (clus n)
    unfold worstMSE psiBar; unfold sizeShare at this; positivity
  have hκ : 17 * locRate (G n) (φ n) / psiMax ψL ψR ≤ 17 / psiMax ψL ψR * (ε + η) := by
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right (by linarith) hΨ.le
  obtain ⟨hup, μ, hμ, hb, hlow⟩ :=
    worstMSE_bounds (G n) (clus n) hψ (hφ0 n) (hφ n) (hU n) hlam
  refine ⟨fun ν hν => (hup ν hν).trans ?_, μ, hμ, hb, le_trans ?_ hlow⟩
  · exact mul_le_mul_of_nonneg_left (by linarith) hW
  · exact mul_le_mul_of_nonneg_left (by linarith) hW

end Asymptotic

end Viviano

end Papers.arxiv_2310_14983

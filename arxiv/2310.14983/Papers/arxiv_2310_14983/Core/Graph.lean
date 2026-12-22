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

public import Papers.arxiv_2310_14983.Causalean.Experimentation.DesignBased.Designs.ClusterRandomization

/-!
# Interaction graphs and the cut share `b_n`

Conventions follow the paper (arXiv:2310.14983v4, §2): neighborhoods are symmetric and irreflexive,
and the degree used as a denominator is clamped at one, `|N_i| = max{1, deg_i}`, so units without
neighbors are counted in the average and contribute zero.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators
open Finset

/-- For a finite population of units, an undirected interaction graph
given by each unit's neighborhood, which is symmetric and never contains the unit itself. -/
structure Graph (U : Type*) [DecidableEq U] where
  /-- The neighbors of each unit. -/
  N : U → Finset U
  /-- Neighborhoods are symmetric. -/
  symm : ∀ i j, j ∈ N i ↔ i ∈ N j
  /-- No unit is its own neighbor. -/
  irrefl : ∀ i, i ∉ N i

variable {U C : Type*} [Fintype U] [DecidableEq U] [DecidableEq C]

namespace Graph

variable (G : Graph U)

/-- For a graph and a unit, the clamped degree
`max 1 |N i|`, the denominator in the paper's spillover bound and in `b_n`. -/
noncomputable def degC (i : U) : ℝ := max 1 ((G.N i).card : ℝ)

/-- For a graph, a clustering and a unit, the
number of the unit's neighbors placed in a different cluster. -/
def cut (clus : U → C) (i : U) : ℕ := ((G.N i).filter (fun j => clus j ≠ clus i)).card

/-- For a graph and a clustering, the cut share
`b_n`: the average over all units of the share of each unit's neighbors that lie
in other clusters (paper eq. `eq:bn`). -/
noncomputable def bn (clus : U → C) : ℝ :=
  (1 / (Fintype.card U : ℝ)) * ∑ i, (G.cut clus i : ℝ) / G.degC i

omit [Fintype U] in
lemma degC_pos (i : U) : 0 < G.degC i := lt_of_lt_of_le one_pos (le_max_left _ _)

/-- Putting every unit in one cluster cuts nothing: `b_n = 0`. -/
theorem bn_const (c : C) : G.bn (fun _ : U => c) = 0 := by
  simp [bn, cut]

/-- With every unit in its own cluster, `b_n` is the share of units that have at least
one neighbor. -/
theorem bn_injective (clus : U → C) (h : Function.Injective clus) :
    G.bn clus =
      ((univ.filter (fun i => (G.N i).Nonempty)).card : ℝ) / (Fintype.card U : ℝ) := by
  have hcut : ∀ i, G.cut clus i = (G.N i).card := by
    intro i
    unfold cut
    congr 1
    apply Finset.filter_true_of_mem
    intro j hj hji
    exact G.irrefl i (h hji ▸ hj)
  have hterm : ∀ i, ((G.cut clus i : ℝ) / G.degC i) =
      if (G.N i).Nonempty then 1 else 0 := by
    intro i
    rw [hcut i]
    split_ifs with hne
    · have h1 : (1 : ℝ) ≤ (G.N i).card := by exact_mod_cast hne.card_pos
      rw [degC, max_eq_right h1, div_self (by linarith)]
    · rw [Finset.not_nonempty_iff_eq_empty.mp hne]
      simp
  simp only [bn, hterm, Finset.sum_boole]
  ring

/-- `b_n` lies in `[0, 1]`. -/
theorem bn_mem_Icc (clus : U → C) : 0 ≤ G.bn clus ∧ G.bn clus ≤ 1 := by
  have hterm : ∀ i, 0 ≤ (G.cut clus i : ℝ) / G.degC i ∧
      (G.cut clus i : ℝ) / G.degC i ≤ 1 := by
    intro i
    refine ⟨div_nonneg (Nat.cast_nonneg _) (G.degC_pos i).le, ?_⟩
    rw [div_le_one (G.degC_pos i)]
    have : (G.cut clus i : ℝ) ≤ (G.N i).card := by
      exact_mod_cast Finset.card_filter_le _ _
    exact this.trans (le_max_right _ _)
  have hsum_nonneg : 0 ≤ ∑ i, (G.cut clus i : ℝ) / G.degC i :=
    Finset.sum_nonneg fun i _ => (hterm i).1
  have hsum_le : ∑ i, (G.cut clus i : ℝ) / G.degC i ≤ Fintype.card U := by
    calc ∑ i, (G.cut clus i : ℝ) / G.degC i ≤ ∑ _i : U, (1 : ℝ) :=
          Finset.sum_le_sum fun i _ => (hterm i).2
      _ = Fintype.card U := by simp
  refine ⟨mul_nonneg (by positivity) hsum_nonneg, ?_⟩
  rcases Nat.eq_zero_or_pos (Fintype.card U) with h0 | hpos
  · simp [bn, h0]
  · have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hpos
    unfold bn
    rw [one_div, inv_mul_le_iff₀ hn, mul_one]
    exact hsum_le

end Graph

end Papers.arxiv_2310_14983

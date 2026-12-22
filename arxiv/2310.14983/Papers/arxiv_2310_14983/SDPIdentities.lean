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

public import Papers.arxiv_2310_14983.Results.CPM
public import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
The trace identities behind Viviano et al.'s Theorem 4.1 (trace-optimization program).

With `M` the 0/1 membership matrix (`M_ik = [c(i) = k]`), `J = 11ᵀ` and `L = V⁻¹A`
(`V = diag(|N_i|)` with clamped degrees):

- `Tr(J MMᵀ) = ∑_k n_k²`;
- `(1/n) Tr(Lᵀ(J − MMᵀ)) = b_n`;
- `[[t, z], [z, 1]] ⪰ 0 ↔ z² ≤ t`.

Together these give the core of Theorem 4.1: for a fixed clustering, the smallest value of
`(ξ/n²) Tr(J MMᵀ) + t` over the feasible `(z, t)` is `R_n = (ξ/n²) ∑_k n_k² + b_n²`
(eq. (9)), attained at `z = b_n`, `t = b_n²`.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators Matrix
open Finset Matrix

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]

/-- The membership matrix `M_ik = [c(i) = k]` of a clustering. -/
def memberMat (clus : U → C) : Matrix U C ℝ := Matrix.of fun i k => if clus i = k then 1 else 0

/-- The all-ones matrix `J = 11ᵀ`. -/
def onesMat (U : Type*) : Matrix U U ℝ := Matrix.of fun _ _ => 1

/-- The degree-normalized adjacency `L = V⁻¹A` of a graph, with clamped
degrees (so rows of units without neighbors are zero). -/
noncomputable def normAdj (G : Graph U) : Matrix U U ℝ :=
  Matrix.of fun i j => if j ∈ G.N i then 1 / G.degC i else 0

/-- The SDP-form design objective `R_n = (ξ/n²) ∑_k n_k² + b_n²` (eq. (9)) with
the variance weight ξ. -/
noncomputable def sdpR (G : Graph U) (clus : U → C) (ξ : ℝ) : ℝ :=
  ξ / (Fintype.card U : ℝ) ^ 2 * ∑ c, (clusterSize clus c : ℝ) ^ 2 + G.bn clus ^ 2

section Proofs

variable (G : Graph U) (clus : U → C)

omit [Fintype U] [DecidableEq U] in
lemma memberMat_mul_transpose (i j : U) :
    (memberMat clus * (memberMat clus)ᵀ) i j = if clus i = clus j then 1 else 0 := by
  simp only [Matrix.mul_apply, Matrix.transpose_apply, memberMat, Matrix.of_apply]
  by_cases h : clus i = clus j
  · rw [ite_eq_left h, Finset.sum_eq_single (clus i)]
    · simp [h]
    · intro k _ hk; simp [Ne.symm hk]
    · simp
  · rw [ite_eq_right h]
    refine Finset.sum_eq_zero fun k _ => ?_
    by_cases hi : clus i = k
    · subst hi; simp [Ne.symm h]
    · simp [hi]

omit [Fintype U] [DecidableEq U] in
lemma memberMat_gram :
    memberMat clus * (memberMat clus)ᵀ = Matrix.of fun i j => if clus i = clus j then 1 else 0 := by
  ext i j
  rw [memberMat_mul_transpose, Matrix.of_apply]

omit [DecidableEq U] in
lemma trace_transpose_mul_eq (A B : Matrix U U ℝ) :
    Matrix.trace (Aᵀ * B) = ∑ i, ∑ j, A i j * B i j := by
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.transpose_apply]
  exact Finset.sum_comm

omit [DecidableEq U] in
/-- **`Tr(11ᵀ MMᵀ) = ∑_k n_k²`.** -/
theorem trace_ones_member : Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ))
    = ∑ c, (clusterSize clus c : ℝ) ^ 2 := by
  have hJ : onesMat U = (onesMat U)ᵀ := by ext i j; simp [onesMat]
  rw [hJ, trace_transpose_mul_eq, sum_sq_clusterSize_eq_pairs, memberMat_gram]
  simp [onesMat]

omit [Fintype C] in
/-- **`(1/n) Tr(Lᵀ(11ᵀ − MMᵀ)) = b_n`.** -/
theorem trace_normAdj_cut [Fintype C] :
    (1 / (Fintype.card U : ℝ)) *
        Matrix.trace ((normAdj G)ᵀ * (onesMat U - memberMat clus * (memberMat clus)ᵀ))
      = G.bn clus := by
  unfold Graph.bn
  congr 1
  rw [trace_transpose_mul_eq, memberMat_gram]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Matrix.sub_apply, onesMat, Matrix.of_apply, normAdj]
  -- row `i` is `∑_j L_ij (1 − [c(i) = c(j)])`
  rw [← Finset.sum_filter_add_sum_filter_not univ (fun j => j ∈ G.N i)]
  have h0 : ∑ j ∈ univ.filter (fun j => j ∉ G.N i),
      (if j ∈ G.N i then 1 / G.degC i else 0) * (1 - if clus i = clus j then (1 : ℝ) else 0) = 0 :=
    Finset.sum_eq_zero fun j hj => by simp [(Finset.mem_filter.mp hj).2]
  rw [h0, add_zero, Finset.filter_mem_eq_inter, Finset.univ_inter]
  have h1 : ∀ j ∈ G.N i,
      (if j ∈ G.N i then 1 / G.degC i else 0) * (1 - if clus i = clus j then (1 : ℝ) else 0)
        = if clus j = clus i then 0 else 1 / G.degC i := by
    intro j hj
    rw [ite_eq_left hj]
    by_cases h : clus i = clus j
    · simp [h]
    · simp [h, Ne.symm h]
  rw [Finset.sum_congr rfl h1, sum_same_cluster G clus i]
  ring

/-- **The 2×2 constraint:** `[[t, z], [z, 1]] ⪰ 0 ↔ z² ≤ t`. -/
theorem posSemidef_two_iff (t z : ℝ) : (!![t, z; z, 1] : Matrix (Fin 2) (Fin 2) ℝ).PosSemidef
    ↔ z ^ 2 ≤ t := by
  rw [Matrix.posSemidef_iff_dotProduct_mulVec]
  have hquad : ∀ x : Fin 2 → ℝ, star x ⬝ᵥ (!![t, z; z, 1] *ᵥ x)
      = t * x 0 ^ 2 + 2 * z * x 0 * x 1 + x 1 ^ 2 := by
    intro x
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two]
    ring
  constructor
  · rintro ⟨-, h⟩
    have := h ![1, -z]
    rw [hquad] at this
    simp at this
    nlinarith
  · intro h
    refine ⟨?_, fun x => ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;> simp
    · rw [hquad]
      nlinarith [sq_nonneg (x 1 + z * x 0), sq_nonneg (x 0)]

/-- **Theorem 4.1, for a fixed clustering.** Every `(z, t)` satisfying the program's
constraints has objective `(ξ/n²) Tr(11ᵀMMᵀ) + t ≥ R_n` for any variance weight,
and `z = b_n`, `t = b_n²` is feasible and attains `R_n`. -/
theorem sdp_program_value (ξ : ℝ) :
    (∀ z t : ℝ,
        z = (1 / (Fintype.card U : ℝ)) *
          Matrix.trace ((normAdj G)ᵀ * (onesMat U - memberMat clus * (memberMat clus)ᵀ)) →
        (!![t, z; z, 1] : Matrix (Fin 2) (Fin 2) ℝ).PosSemidef →
        sdpR G clus ξ ≤ ξ / (Fintype.card U : ℝ) ^ 2 *
          Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ)) + t)
    ∧ (!![G.bn clus ^ 2, G.bn clus; G.bn clus, 1] : Matrix (Fin 2) (Fin 2) ℝ).PosSemidef
    ∧ ξ / (Fintype.card U : ℝ) ^ 2 *
          Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ)) + G.bn clus ^ 2
        = sdpR G clus ξ := by
  refine ⟨fun z t hz hpsd => ?_, (posSemidef_two_iff _ _).mpr le_rfl, ?_⟩
  · rw [trace_normAdj_cut] at hz
    rw [posSemidef_two_iff, hz] at hpsd
    rw [trace_ones_member, sdpR]
    linarith
  · rw [trace_ones_member, sdpR]

end Proofs

end Papers.arxiv_2310_14983

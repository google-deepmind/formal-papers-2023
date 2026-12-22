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

public import Papers.arxiv_2310_14983.Regret
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Algebra.Order.Star.Real

/-!
Viviano et al., the observable approximation certificate (Theorem
`thm:observable_approximation_error`, §4, and its proof in Appendix B).

The SDP relaxation (eq. `eq:SDP`) minimizes `(ξ/n²) Tr(11ᵀX) + t` over `X ⪰ 0`, `X_ii = 1`,
`z = (1/n) Tr(Lᵀ(11ᵀ − X))` and `[[t, z], [z, 1]] ⪰ 0` (`sdpFeasible`, `sdpObj`). Every
clustering's Gram matrix `MMᵀ`, with `z = b_n` and `t = b_n²`, is feasible and has objective
`R_n(C; ξ)` (`memberGram_feasible`). So any lower bound `v` on the SDP is a lower bound on
`R_n(C; ξ)` for every clustering, and `Γ = R_n(C★; ξ)/v` bounds the ratio of the returned
clustering's objective to that of every clustering (`sdp_certificate`).

* `trace_program_argmin_iff` is Theorem 4.1: over any set of clusterings, the minimizers of `B*` are
  the clusterings that solve the trace program.
* `memberGram_feasible_optional` adds the optional constraints of eq. `eq:SDP`.
* `sdp_certificate_min` is Theorem 4.2 with the minimum over `K` in its denominator.

What the certificate bounds:
* It is relative to the **surrogate** `B* = ψ̄ ∑ n_k²/n² + λφ̄² b_n²` (`worstMSE`), through
  `B* = λφ̄² R_n` (`sdp_certificate_worstMSE`), not to the true worst-case MSE `B_n`, which
  equals `B*` only up to the factor `1 + O(ε)` of Theorem 3.3.
* Without the optional constraints (`P = True`) it covers **every** clustering, with any number
  of clusters and any cluster type, not only the `K`-cluster class `𝔉`. With optional
  constraints `P` it covers the clusterings whose Gram matrix satisfies `P`
  (`sdp_certificate` takes `P` as a parameter; `memberGram_entries` checks the entrywise one).
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped BigOperators Matrix
open Finset Matrix

namespace Viviano

variable {U : Type*} [Fintype U] [DecidableEq U]

/-- The feasible set of the SDP relaxation (eq. `eq:SDP` without the optional
constraints) for a graph: a matrix `X` that is positive semidefinite with unit
diagonal, `z` the normalized cut `(1/n) Tr(Lᵀ(11ᵀ − X))`, and `t` with
`[[t, z], [z, 1]] ⪰ 0`. -/
def sdpFeasible (G : Graph U) (X : Matrix U U ℝ) (z t : ℝ) : Prop :=
  X.PosSemidef ∧ (∀ i, X i i = 1) ∧
    z = (1 / (Fintype.card U : ℝ)) * Matrix.trace ((normAdj G)ᵀ * (onesMat U - X)) ∧
    (!![t, z; z, 1] : Matrix (Fin 2) (Fin 2) ℝ).PosSemidef

/-- The SDP objective `(ξ/n²) Tr(11ᵀX) + t` with the variance weight `ξ` at
a matrix `X` and epigraph variable `t`. -/
noncomputable def sdpObj (ξ : ℝ) (X : Matrix U U ℝ) (t : ℝ) : ℝ :=
  ξ / (Fintype.card U : ℝ) ^ 2 * Matrix.trace (onesMat U * X) + t

section Proofs

variable (G : Graph U) {C : Type*} [Fintype C] [DecidableEq C] (clus : U → C)

omit [Fintype U] [DecidableEq U] in
/-- The Gram matrix `MMᵀ` has 0/1 entries (the optional constraint `0 ≤ X_ij ≤ 1`). -/
lemma memberGram_entries (i j : U) :
    0 ≤ (memberMat clus * (memberMat clus)ᵀ) i j ∧ (memberMat clus * (memberMat clus)ᵀ) i j
      ≤ 1 := by
  rw [memberMat_mul_transpose]
  split_ifs <;> norm_num

/-- **Every clustering is SDP-feasible** (the first step of the proof). For a
clustering, its Gram matrix `MMᵀ` with `z = b_n`, `t = b_n²` is feasible, and its
objective is `R_n(C; ξ)`, for any variance weight. -/
theorem memberGram_feasible (ξ : ℝ) :
    sdpFeasible G (memberMat clus * (memberMat clus)ᵀ) (G.bn clus) (G.bn clus ^ 2) ∧
      sdpObj ξ (memberMat clus * (memberMat clus)ᵀ) (G.bn clus ^ 2) = sdpR G clus ξ := by
  obtain ⟨-, hpsd, hobj⟩ := sdp_program_value G clus ξ
  refine ⟨⟨?_, fun i => ?_, (trace_normAdj_cut G clus).symm, hpsd⟩, hobj⟩
  · have h := Matrix.posSemidef_self_mul_conjTranspose (memberMat clus)
    rwa [Matrix.conjTranspose_eq_transpose_of_trivial] at h
  · rw [memberMat_mul_transpose, ite_eq_left_iff.mpr fun h => absurd rfl h]

omit [DecidableEq U] in
/-- **The member Gram meets the paper's trace constraints.** For a clustering into `K`
labels with cluster sizes at most `γ̄ n/K` (Assumption 4), `n²/K ≤
Tr(11ᵀMMᵀ) ≤ γ̄ n²/K`: the optional constraints of eq. `eq:SDP` hold at every feasible
clustering, so `sdp_certificate` applies with `P` these trace bounds. -/
theorem memberGram_trace_bounds {γ : ℝ} (hC : 0 < Fintype.card C)
    (hsize : ∀ c, (clusterSize clus c : ℝ) ≤ γ * Fintype.card U / Fintype.card C) :
    (Fintype.card U : ℝ) ^ 2 / Fintype.card C
        ≤ Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ)) ∧
      Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ))
        ≤ γ * (Fintype.card U : ℝ) ^ 2 / Fintype.card C := by
  have hsum : ∑ c, (clusterSize clus c : ℝ) = Fintype.card U := by
    have := Finset.card_eq_sum_card_fiberwise (s := Finset.univ) (t := Finset.univ) (f := clus)
      (fun _ _ => Finset.mem_univ _)
    simp only [clusterSize]
    exact_mod_cast this.symm
  have hK : (0 : ℝ) < Fintype.card C := by exact_mod_cast hC
  rw [trace_ones_member]
  constructor
  · rw [div_le_iff₀ hK, ← hsum, mul_comm]
    simpa using sq_sum_le_card_mul_sum_sq (s := Finset.univ)
      (f := fun c => (clusterSize clus c : ℝ))
  · calc ∑ c, (clusterSize clus c : ℝ) ^ 2
        ≤ ∑ c, (clusterSize clus c : ℝ) * (γ * Fintype.card U / Fintype.card C) :=
          Finset.sum_le_sum fun c _ => by
            rw [sq]; exact mul_le_mul_of_nonneg_left (hsize c) (Nat.cast_nonneg _)
      _ = γ * (Fintype.card U : ℝ) ^ 2 / Fintype.card C := by
          rw [← Finset.sum_mul, hsum]; ring

/-- **Every clustering is feasible for the SDP with its optional constraints** (lines 813 to 830).
For a clustering into `K` labels with cluster sizes at most `γ̄ n/K`, the
Gram matrix `MMᵀ` with `z = b_n`, `t = b_n²` is feasible, has entries in `[0, 1]`, satisfies
`n²/K ≤ Tr(11ᵀMMᵀ) = ∑ₖ nₖ² ≤ γ̄ n²/K`, and has objective `R_n(C; ξ)`, for any variance
weight. -/
theorem memberGram_feasible_optional (ξ : ℝ) {γ : ℝ} (hC : 0 < Fintype.card C)
    (hsize : ∀ c, (clusterSize clus c : ℝ) ≤ γ * Fintype.card U / Fintype.card C) :
    sdpFeasible G (memberMat clus * (memberMat clus)ᵀ) (G.bn clus) (G.bn clus ^ 2) ∧
      (∀ i j, 0 ≤ (memberMat clus * (memberMat clus)ᵀ) i j ∧
        (memberMat clus * (memberMat clus)ᵀ) i j ≤ 1) ∧
      Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ))
        = ∑ c, (clusterSize clus c : ℝ) ^ 2 ∧
      (Fintype.card U : ℝ) ^ 2 / Fintype.card C
        ≤ Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ)) ∧
      Matrix.trace (onesMat U * (memberMat clus * (memberMat clus)ᵀ))
        ≤ γ * (Fintype.card U : ℝ) ^ 2 / Fintype.card C ∧
      sdpObj ξ (memberMat clus * (memberMat clus)ᵀ) (G.bn clus ^ 2) = sdpR G clus ξ :=
  ⟨(memberGram_feasible G clus ξ).1, memberGram_entries clus, trace_ones_member clus,
    (memberGram_trace_bounds clus hC hsize).1, (memberGram_trace_bounds clus hC hsize).2,
    (memberGram_feasible G clus ξ).2⟩

/-- The constraints of the trace program of Theorem 4.1 for a graph and a
clustering: `z` is `(1/n) Tr(Lᵀ(11ᵀ − MMᵀ))`, and with `t` it
satisfies `[[t, z], [z, 1]] ⪰ 0`. -/
def traceFeasible (z t : ℝ) : Prop :=
  z = (1 / (Fintype.card U : ℝ)) *
      Matrix.trace ((normAdj G)ᵀ * (onesMat U - memberMat clus * (memberMat clus)ᵀ)) ∧
    (!![t, z; z, 1] : Matrix (Fin 2) (Fin 2) ℝ).PosSemidef

/-- **Theorem 4.1: the trace program and the design problem have the same minimizers.** Take any
set of clusterings `𝔉` (the paper's `𝔠_K` is one) and a clustering `cs`, in the
paper a member of `𝔉`. With `L = λφ̄² > 0` and `ξ = ψ̄/L`, `cs` has the smallest `B*`
over `𝔉` if and only if, with some `(z, t)`, it is feasible for the trace program and has the
smallest objective over all feasible `(c, z, t)` with `c ∈ 𝔉`. -/
theorem trace_program_argmin_iff (ψ L : ℝ) (hL : 0 < L) (F : Set (U → C)) (cs : U → C) :
    (∀ c ∈ F, worstMSE G cs ψ L ≤ worstMSE G c ψ L) ↔
      ∃ z t : ℝ, traceFeasible G cs z t ∧ ∀ c ∈ F, ∀ z' t' : ℝ, traceFeasible G c z' t' →
        sdpObj (ψ / L) (memberMat cs * (memberMat cs)ᵀ) t
          ≤ sdpObj (ψ / L) (memberMat c * (memberMat c)ᵀ) t' := by
  have hiff : ∀ c : U → C, worstMSE G cs ψ L ≤ worstMSE G c ψ L ↔
      sdpR G cs (ψ / L) ≤ sdpR G c (ψ / L) := fun c => by
      rw [worstMSE_eq_mul_sdpR G cs ψ L hL, worstMSE_eq_mul_sdpR G c ψ L hL]
      exact mul_le_mul_iff_right₀ hL
  have hatt : ∀ c : U → C, traceFeasible G c (G.bn c) (G.bn c ^ 2) ∧
      sdpObj (ψ / L) (memberMat c * (memberMat c)ᵀ) (G.bn c ^ 2) = sdpR G c (ψ / L) := fun c =>
    ⟨⟨(trace_normAdj_cut G c).symm, (sdp_program_value G c (ψ / L)).2.1⟩,
      (sdp_program_value G c (ψ / L)).2.2⟩
  have hlow : ∀ (c : U → C) (z t : ℝ), traceFeasible G c z t →
      sdpR G c (ψ / L) ≤ sdpObj (ψ / L) (memberMat c * (memberMat c)ᵀ) t := fun c z t h =>
    (sdp_program_value G c (ψ / L)).1 z t h.1 h.2
  constructor
  · intro h
    refine ⟨_, _, (hatt cs).1, fun c hc z' t' hf => ?_⟩
    rw [(hatt cs).2]
    exact ((hiff c).mp (h c hc)).trans (hlow c z' t' hf)
  · rintro ⟨z, t, hf, h⟩ c hc
    refine (hiff c).mpr ((hlow cs z t hf).trans ?_)
    rw [← (hatt c).2]
    exact h c hc _ _ (hatt c).1

/-- **The approximation certificate, against `R_n`.** Let `v > 0` be a lower bound
on the SDP objective over the feasible points satisfying optional constraints `P`, and
let the variance weight be nonnegative. Then for the returned clustering
`C★` and every clustering `C` whose Gram matrix satisfies `P`, the
ratio `R_n(C★; ξ)/R_n(C; ξ)` is at most `Γ = R_n(C★; ξ)/v`. With `P = True` this covers
every clustering, whatever its number of clusters. -/
theorem sdp_certificate (ξ v : ℝ) (hξ : 0 ≤ ξ) (P : Matrix U U ℝ → Prop)
    (hv : ∀ X z t, sdpFeasible G X z t → P X → v ≤ sdpObj ξ X t) (hv0 : 0 < v)
    {C' : Type*} [Fintype C'] [DecidableEq C'] (clusStar : U → C')
    (hP : P (memberMat clus * (memberMat clus)ᵀ)) :
    sdpR G clusStar ξ / sdpR G clus ξ ≤ sdpR G clusStar ξ / v := by
  obtain ⟨hfeas, hobj⟩ := memberGram_feasible G clus ξ
  have hle : v ≤ sdpR G clus ξ := hobj ▸ hv _ _ _ hfeas hP
  have hnum : 0 ≤ sdpR G clusStar ξ :=
    add_nonneg (mul_nonneg (div_nonneg hξ (sq_nonneg _))
      (Finset.sum_nonneg fun _ _ => sq_nonneg _)) (sq_nonneg _)
  exact div_le_div_of_nonneg_left hnum hv0 hle

/-- **The approximation certificate, against the surrogate `B*`.** Under the hypotheses of
`sdp_certificate` at the corrected weight `ξ = ψ̄/(λφ̄²)` with `ψ̄ ≥ 0` and
`λφ̄² > 0`, the surrogate ratio `B*(C★)/B*(C)` is at most `Γ`. The bound is
on the surrogate `B*` (`worstMSE`), not on the true worst-case MSE. -/
theorem sdp_certificate_worstMSE (ψ L v : ℝ) (hψ : 0 ≤ ψ) (hL : 0 < L)
    (P : Matrix U U ℝ → Prop)
    (hv : ∀ X z t, sdpFeasible G X z t → P X → v ≤ sdpObj (ψ / L) X t) (hv0 : 0 < v)
    {C' : Type*} [Fintype C'] [DecidableEq C'] (clusStar : U → C')
    (hP : P (memberMat clus * (memberMat clus)ᵀ)) :
    worstMSE G clusStar ψ L / worstMSE G clus ψ L ≤ sdpR G clusStar (ψ / L) / v := by
  rw [worstMSE_eq_mul_sdpR G clusStar ψ L hL, worstMSE_eq_mul_sdpR G clus ψ L hL,
    mul_div_mul_left _ _ hL.ne']
  exact sdp_certificate G clus (ψ / L) v (div_nonneg hψ hL.le) P hv hv0 clusStar hP

/-- **Theorem 4.2 with its minimum over `K`.** Let `𝒦` be the finite nonempty set of cluster
numbers of Algorithm 1 and, for each `K ∈ 𝒦`, let `v K` be a lower bound on the SDP with
the constraints that depend on `K`: `0 ≤ X_ij ≤ 1` and `n²/K ≤ Tr(11ᵀX) ≤ γ̄ n²/K`. Suppose
every `v K` is positive, `ψ̄ ≥ 0` and `λφ̄² > 0`, and put `ξ =
ψ̄/(λφ̄²)`. Then for the returned clustering `C★` and every clustering `C` into `K
∈ 𝒦` labels with sizes at most `γ̄ n/K`, both `R_n(C★; ξ)/R_n(C; ξ)` and
`B*(C★)/B*(C)` are at most `Γ = R_n(C★; ξ)/min_{K ∈ 𝒦} v K`. -/
theorem sdp_certificate_min (ψ L γ : ℝ) (hψ : 0 ≤ ψ) (hL : 0 < L) (Ks : Finset ℕ)
    (hKs : Ks.Nonempty) (v : ℕ → ℝ)
    (hv : ∀ K ∈ Ks, ∀ X z t, sdpFeasible G X z t → (∀ i j, 0 ≤ X i j ∧ X i j ≤ 1) →
      (Fintype.card U : ℝ) ^ 2 / K ≤ Matrix.trace (onesMat U * X) →
      Matrix.trace (onesMat U * X) ≤ γ * (Fintype.card U : ℝ) ^ 2 / K →
      v K ≤ sdpObj (ψ / L) X t)
    (hv0 : ∀ K ∈ Ks, 0 < v K) {C' : Type*} [Fintype C'] [DecidableEq C'] (clusStar : U → C')
    (hK : Fintype.card C ∈ Ks) (hC : 0 < Fintype.card C)
    (hsize : ∀ c, (clusterSize clus c : ℝ) ≤ γ * Fintype.card U / Fintype.card C) :
    sdpR G clusStar (ψ / L) / sdpR G clus (ψ / L)
        ≤ sdpR G clusStar (ψ / L) / Ks.inf' hKs v ∧
      worstMSE G clusStar ψ L / worstMSE G clus ψ L
        ≤ sdpR G clusStar (ψ / L) / Ks.inf' hKs v := by
  have hm0 : 0 < Ks.inf' hKs v := (Finset.lt_inf'_iff hKs).mpr hv0
  obtain ⟨hf, hent, -, hlo, hhi, hobj⟩ := memberGram_feasible_optional G clus (ψ / L) hC hsize
  have hle : Ks.inf' hKs v ≤ sdpR G clus (ψ / L) :=
    (Finset.inf'_le v hK).trans (hobj ▸ hv _ hK _ _ _ hf hent hlo hhi)
  have hnum : 0 ≤ sdpR G clusStar (ψ / L) :=
    add_nonneg (mul_nonneg (div_nonneg (div_nonneg hψ hL.le) (sq_nonneg _))
      (Finset.sum_nonneg fun _ _ => sq_nonneg _)) (sq_nonneg _)
  have h := div_le_div_of_nonneg_left hnum hm0 hle
  refine ⟨h, ?_⟩
  rwa [worstMSE_eq_mul_sdpR G clusStar ψ L hL, worstMSE_eq_mul_sdpR G clus ψ L hL,
    mul_div_mul_left _ _ hL.ne']

end Proofs

end Viviano

end Papers.arxiv_2310_14983

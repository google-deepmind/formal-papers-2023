module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Anurag Bishnoi, Jozefien D'haeseleer, Dion
   Gijswijt, Aditya Potukuchi, "Blocking sets, minimal codes and trifferent codes",
   arXiv:2301.09457 (v3), https://arxiv.org/abs/2301.09457. Original paper copyright (c) 2023
   the author(s), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/),
   provided without warranties (see https://creativecommons.org/licenses/by/4.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import Papers.arxiv_2301_09457.Trifferent
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Non-vacuity witnesses

The hypotheses of the headline theorems are satisfiable by non-degenerate examples:

- `lemma_1_2_hyps`: the set of all points of `PG(V)` is a nonempty point set (for `V ≠ 0`) and
  it is a strong `t`-blocking set for every `t`; by `lemma_1_2`, `V` itself is then an affine
  `(t + 1)`-blocking set. `lemma_1_2_concrete_hyps` gives an unconditional concrete witness on
  `𝔽_3^3` with `t = 1`.
- `theorem_6_1_hyps`: the `[4, 2, 3]_3` tetracode generator matrix has rank `2`, its row space
  is trifferent and minimal, and `{0} ∪ B ∪ -B` is `2`-blocking.
-/

public section

open Module Submodule Pointwise Matrix

namespace Papers.arxiv_2301_09457

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- The set of all points of the projective space `PG(V)`. -/
def allPoints (K V : Type*) [Field K] [AddCommGroup V] [Module K V] : Set (Submodule K V) :=
  {ℓ | finrank K ℓ = 1}

theorem isPointSet_allPoints : IsPointSet K (allPoints K V) := by
  rw [isPointSet_iff]
  exact fun _ h ↦ h

/-- Every subspace is spanned by the points it contains, so `allPoints` is a strong
`t`-blocking set for every `t`. -/
theorem isStrongBlocking_allPoints [FiniteDimensional K V] (t : ℕ) :
    IsStrongBlocking K t (allPoints K V) := by
  rw [isStrongBlocking_iff]
  intro W _
  refine le_antisymm (iSup₂_le fun ℓ _ ↦ iSup_le fun h ↦ h) fun w hw ↦ ?_
  by_cases hw0 : w = 0
  · rw [hw0]
    exact zero_mem _
  have hℓ : (K ∙ w) ∈ allPoints K V := finrank_span_singleton hw0
  have hle : (K ∙ w) ≤ W := (span_singleton_le_iff_mem w W).mpr hw
  have hS : (K ∙ w) ≤ ⨆ ℓ ∈ allPoints K V, ⨆ (_ : ℓ ≤ W), ℓ :=
    le_iSup₂_of_le (K ∙ w) hℓ (le_iSup_of_le hle le_rfl)
  exact hS (mem_span_singleton_self w)

/-- **Non-vacuity of `lemma_1_2`.** For `V ≠ 0` the set of all points is a nonempty point set,
and both sides of Lemma 1.2 hold for it. -/
theorem lemma_1_2_hyps [Nontrivial V] [FiniteDimensional K V] (t : ℕ) :
    (allPoints K V).Nonempty ∧ IsPointSet K (allPoints K V) ∧
      IsStrongBlocking K t (allPoints K V) ∧ IsBlocking K (t + 1) (lineUnion (allPoints K V)) := by
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  refine ⟨⟨K ∙ v, finrank_span_singleton hv⟩, isPointSet_allPoints,
    isStrongBlocking_allPoints t, ?_⟩
  exact (lemma_1_2 isPointSet_allPoints t).mp (isStrongBlocking_allPoints t)

/-- Unconditional concrete non-vacuity witness for `lemma_1_2` on `𝔽_3^3` with `t = 1`
(including nonempty codimension-`1` and codimension-`2` subspaces). -/
theorem lemma_1_2_concrete_hyps :
    (allPoints (ZMod 3) (Fin 3 → ZMod 3)).Nonempty ∧
      IsPointSet (ZMod 3) (allPoints (ZMod 3) (Fin 3 → ZMod 3)) ∧
      IsStrongBlocking (ZMod 3) 1 (allPoints (ZMod 3) (Fin 3 → ZMod 3)) ∧
      IsBlocking (ZMod 3) 2 (lineUnion (allPoints (ZMod 3) (Fin 3 → ZMod 3))) ∧
      (∃ W : Submodule (ZMod 3) (Fin 3 → ZMod 3),
        finrank (ZMod 3) W + 1 = finrank (ZMod 3) (Fin 3 → ZMod 3)) ∧
      (∃ V₀ : Submodule (ZMod 3) (Fin 3 → ZMod 3),
        finrank (ZMod 3) V₀ + 2 = finrank (ZMod 3) (Fin 3 → ZMod 3)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact (lemma_1_2_hyps (K := ZMod 3) (V := Fin 3 → ZMod 3) 1).left
  · exact isPointSet_allPoints
  · exact isStrongBlocking_allPoints 1
  · exact (lemma_1_2 isPointSet_allPoints 1).mp (isStrongBlocking_allPoints 1)
  · refine ⟨span (ZMod 3) (Set.range ![![(1 : ZMod 3), 0, 0], ![0, 1, 0]]), ?_⟩
    have hli : LinearIndependent (ZMod 3) ![![(1 : ZMod 3), 0, 0], ![0, 1, 0]] := by
      rw [LinearIndependent.pair_iff' (by decide)]
      intro c hc
      have := congrFun hc 1
      simp at this
    rw [finrank_span_eq_card hli, Fintype.card_fin, finrank_fin_fun]
  · refine ⟨span (ZMod 3) {![1, 0, 0]}, ?_⟩
    rw [finrank_span_singleton (by decide), finrank_fin_fun]

/-- Generator matrix of the `[4, 2, 3]_3` tetracode. -/
def tetracodeG : Matrix (Fin 2) (Fin 4) (ZMod 3) := !![1, 0, 1, 1; 0, 1, 1, 2]

/-- **Non-vacuity of `theorem_6_1` and `theorem_6_2`** via the `[4, 2, 3]_3` tetracode. -/
theorem theorem_6_1_hyps :
    tetracodeG.rank = 2 ∧
      IsBlocking (ZMod 3) 2 ({0} ∪ columns tetracodeG ∪ -columns tetracodeG) ∧
      IsTrifferent (rowSpace tetracodeG : Set (Fin 4 → ZMod 3)) ∧
      IsMinimalCode (rowSpace tetracodeG) := by
  have hrank : tetracodeG.rank = 2 := by
    have h1 : (1 : Matrix (Fin 2) (Fin 2) (ZMod 3)) =
        tetracodeG * (!![(1 : ZMod 3), 0; 0, 1; 0, 0; 0, 0] : Matrix (Fin 4) (Fin 2) (ZMod 3)) := by
      decide
    have hge : 2 ≤ tetracodeG.rank := by
      have := Matrix.rank_mul_le_left tetracodeG !![(1 : ZMod 3), 0; 0, 1; 0, 0; 0, 0]
      rw [← h1, Matrix.rank_one, Fintype.card_fin] at this
      exact this
    have hle : tetracodeG.rank ≤ 2 := by
      simpa using Matrix.rank_le_height tetracodeG
    exact le_antisymm hle hge
  have htriff : IsTrifferent (rowSpace tetracodeG : Set (Fin 4 → ZMod 3)) := by
    unfold IsTrifferent
    intro x hx y hy z hz hxy hyz hxz
    obtain ⟨wx, rfl⟩ := mem_rowSpace.mp hx
    obtain ⟨wy, rfl⟩ := mem_rowSpace.mp hy
    obtain ⟨wz, rfl⟩ := mem_rowSpace.mp hz
    have hdec : ∀ a b c : Fin 2 → ZMod 3,
        a ᵥ* tetracodeG ≠ b ᵥ* tetracodeG →
        b ᵥ* tetracodeG ≠ c ᵥ* tetracodeG →
        a ᵥ* tetracodeG ≠ c ᵥ* tetracodeG →
        ∃ i : Fin 4, (a ᵥ* tetracodeG) i ≠ (b ᵥ* tetracodeG) i ∧
          (b ᵥ* tetracodeG) i ≠ (c ᵥ* tetracodeG) i ∧
          (a ᵥ* tetracodeG) i ≠ (c ᵥ* tetracodeG) i := by decide
    exact hdec wx wy wz hxy hyz hxz
  have hblock : IsBlocking (ZMod 3) 2 ({0} ∪ columns tetracodeG ∪ -columns tetracodeG) :=
    (theorem_6_1 tetracodeG hrank).mp htriff
  have hmin : IsMinimalCode (rowSpace tetracodeG) :=
    (theorem_6_2 (rowSpace tetracodeG)).mp htriff
  exact ⟨hrank, hblock, htriff, hmin⟩

end Papers.arxiv_2301_09457

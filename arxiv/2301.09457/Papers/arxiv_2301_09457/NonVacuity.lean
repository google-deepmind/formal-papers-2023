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
  `(t + 1)`-blocking set.
- `theorem_6_1_hyps`: the identity matrix in `𝔽_3^{2 × 2}` has rank `2`.
-/

public section

open Module Submodule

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
theorem isStrongBlocking_allPoints (t : ℕ) : IsStrongBlocking K t (allPoints K V) := by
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

/-- **Non-vacuity of `theorem_6_1`.** The identity matrix in `𝔽_3^{2 × 2}` has rank `2`. -/
theorem theorem_6_1_hyps : (1 : Matrix (Fin 2) (Fin 2) (ZMod 3)).rank = 2 := by
  rw [Matrix.rank_one, Fintype.card_fin]

end Papers.arxiv_2301_09457

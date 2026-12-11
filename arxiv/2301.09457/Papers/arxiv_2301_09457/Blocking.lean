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

public import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Affine blocking sets and strong blocking sets

Section 1 and Section 2.3 of Bishnoi, D'haeseleer, Gijswijt, Potukuchi, *Blocking sets, minimal
codes and trifferent codes* (`paper_v2_jlms.tex:83–146`, `550–569`).

Throughout, `V` is a finite-dimensional vector space over a field `K` (in the paper,
`V = 𝔽_q^k`). The points of the projective space `PG(V)` are the `1`-dimensional subspaces of
`V`, i.e. the lines of `V` through the origin.

- An *`s`-blocking set* is a set `B ⊆ V` meeting every affine subspace of codimension `s`
  (`IsBlocking`). An affine subspace of codimension `s` is written `u + V₀` with `V₀` a linear
  subspace of codimension `s`; `isBlocking_iff_affineSubspace` restates the definition with
  Mathlib's `AffineSubspace`.
- (Definition 2.21) A set `𝓛` of points of `PG(V)` is a *strong `t`-blocking set* if it meets
  every subspace `W` of codimension `t` in a set of points spanning `W` (`IsStrongBlocking`).

## Main declarations

- `lemma_1_2`: **Lemma 1.2** (`lem:equivalence_strong_affine`). `𝓛` is a strong
  `(s - 1)`-blocking set iff `B = ⋃_{ℓ ∈ 𝓛} ℓ` is an affine `s`-blocking set.
-/

public section

open Module Submodule

namespace Papers.arxiv_2301_09457

variable (K : Type*) {V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- `B ⊆ V` is an (affine) *`s`-blocking set*: it meets every affine subspace `u + V₀` of
codimension `s`. -/
def IsBlocking (s : ℕ) (B : Set V) : Prop :=
  ∀ (V₀ : Submodule K V) (u : V),
    FiniteDimensional K (V ⧸ V₀) ∧ finrank K (V ⧸ V₀) = s → ∃ b ∈ B, b - u ∈ V₀

/-- `𝓛` is a set of points of the projective space `PG(V)`: every member is a line through the
origin. -/
def IsPointSet (L : Set (Submodule K V)) : Prop := ∀ ℓ ∈ L, finrank K ℓ = 1

/-- `𝓛` is a *strong `t`-blocking set*: for every subspace `W` of codimension `t`, the points of
`𝓛` lying in `W` span `W`. -/
def IsStrongBlocking (t : ℕ) (L : Set (Submodule K V)) : Prop :=
  ∀ W : Submodule K V,
    FiniteDimensional K (V ⧸ W) ∧ finrank K (V ⧸ W) = t → (⨆ ℓ ∈ L, ⨆ (_ : ℓ ≤ W), ℓ) = W

variable {K}

/-- The union `⋃_{ℓ ∈ 𝓛} ℓ ⊆ V` of the lines in `𝓛`. -/
def lineUnion (L : Set (Submodule K V)) : Set V := ⋃ ℓ ∈ L, (ℓ : Set V)

theorem isBlocking_iff [FiniteDimensional K V] {s : ℕ} {B : Set V} :
    IsBlocking K s B ↔
      ∀ (V₀ : Submodule K V) (u : V), finrank K V₀ + s = finrank K V → ∃ b ∈ B, b - u ∈ V₀ := by
  constructor
  · intro h V₀ u hV₀
    refine h V₀ u ⟨inferInstance, ?_⟩
    have := V₀.finrank_quotient_add_finrank
    omega
  · intro h V₀ u ⟨_, hV₀⟩
    refine h V₀ u ?_
    have := V₀.finrank_quotient_add_finrank
    omega

theorem isPointSet_iff {L : Set (Submodule K V)} :
    IsPointSet K L ↔ ∀ ℓ ∈ L, finrank K ℓ = 1 := Iff.rfl

theorem isStrongBlocking_iff [FiniteDimensional K V] {t : ℕ} {L : Set (Submodule K V)} :
    IsStrongBlocking K t L ↔
      ∀ W : Submodule K V, finrank K W + t = finrank K V → (⨆ ℓ ∈ L, ⨆ (_ : ℓ ≤ W), ℓ) = W := by
  constructor
  · intro h W hW
    refine h W ⟨inferInstance, ?_⟩
    have := W.finrank_quotient_add_finrank
    omega
  · intro h W ⟨_, hW⟩
    refine h W ?_
    have := W.finrank_quotient_add_finrank
    omega

theorem mem_lineUnion {L : Set (Submodule K V)} {x : V} :
    x ∈ lineUnion L ↔ ∃ ℓ ∈ L, x ∈ ℓ := by
  simp [lineUnion]

/-- The definition of `s`-blocking sets in terms of Mathlib's affine subspaces: `B` meets every
nonempty affine subspace whose direction has codimension `s`. -/
theorem isBlocking_iff_affineSubspace [FiniteDimensional K V] {s : ℕ} {B : Set V} :
    IsBlocking K s B ↔ ∀ A : AffineSubspace K V, (A : Set V).Nonempty →
      finrank K A.direction + s = finrank K V → (B ∩ A).Nonempty := by
  constructor
  · rintro h A ⟨p, hp⟩ hA
    obtain ⟨b, hb, hbA⟩ := isBlocking_iff.mp h A.direction p hA
    exact ⟨b, hb, (AffineSubspace.vsub_right_mem_direction_iff_mem hp b).mp hbA⟩
  · intro h
    rw [isBlocking_iff]
    intro V₀ u hV₀
    obtain ⟨b, hb, hbA⟩ := h (AffineSubspace.mk' u V₀) ⟨u, AffineSubspace.self_mem_mk' u V₀⟩
      (by rw [AffineSubspace.direction_mk']; exact hV₀)
    refine ⟨b, hb, ?_⟩
    have := (AffineSubspace.vsub_right_mem_direction_iff_mem
      (AffineSubspace.self_mem_mk' u V₀) b).mpr hbA
    rwa [AffineSubspace.direction_mk'] at this

variable [FiniteDimensional K V]

omit [FiniteDimensional K V] in
/-- A line `ℓ` containing a nonzero vector `b` is spanned by `b`. -/
theorem eq_span_of_finrank_eq_one {ℓ : Submodule K V} (hℓ : finrank K ℓ = 1) {b : V}
    (hb : b ∈ ℓ) (hb0 : b ≠ 0) : ℓ = K ∙ b := by
  have : FiniteDimensional K ℓ := Module.finite_of_finrank_eq_succ hℓ
  symm
  refine eq_of_le_of_finrank_eq ((span_singleton_le_iff_mem b ℓ).mpr hb) ?_
  rw [finrank_span_singleton hb0, hℓ]

/-- Adding a vector outside `V₀` increases the dimension by one. -/
theorem finrank_sup_span_singleton {V₀ : Submodule K V} {u : V} (hu : u ∉ V₀) :
    finrank K ↥(V₀ ⊔ K ∙ u) = finrank K V₀ + 1 := by
  have hu0 : u ≠ 0 := fun h ↦ hu (h ▸ V₀.zero_mem)
  have hinf : V₀ ⊓ (K ∙ u) = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨hx0, hxu⟩ := mem_inf.mp hx
    obtain ⟨c, rfl⟩ := mem_span_singleton.mp hxu
    by_cases hc : c = 0
    · simp [hc]
    · exact absurd (by simpa [hc] using V₀.smul_mem c⁻¹ hx0) hu
  have h := finrank_sup_add_finrank_inf_eq V₀ (K ∙ u)
  rw [hinf, finrank_bot, add_zero, finrank_span_singleton hu0] at h
  exact h

/-- Key step of the forward direction of Lemma 1.2: if `𝓛` is a strong `t`-blocking set and
`V₀` has codimension `t + 1`, then for every `u ∉ V₀` some point of `𝓛` contains a vector
`b ∈ V₀ + K u` with `b ∉ V₀`. -/
theorem exists_mem_sup_not_mem {t : ℕ} {L : Set (Submodule K V)} (hL : IsStrongBlocking K t L)
    {V₀ : Submodule K V} (hV₀ : finrank K V₀ + (t + 1) = finrank K V) {u : V} (hu : u ∉ V₀) :
    ∃ ℓ ∈ L, ∃ b ∈ ℓ, b ∉ V₀ ∧ b ∈ V₀ ⊔ K ∙ u := by
  set W := V₀ ⊔ K ∙ u
  have hW : finrank K W + t = finrank K V := by
    rw [finrank_sup_span_singleton hu]; omega
  have hspan := isStrongBlocking_iff.mp hL W hW
  by_contra hcon
  push Not at hcon
  have hle : (⨆ ℓ ∈ L, ⨆ (_ : ℓ ≤ W), ℓ) ≤ V₀ := by
    refine iSup₂_le fun ℓ hℓ ↦ iSup_le fun hℓW b hb ↦ ?_
    by_contra hbV
    exact hcon ℓ hℓ b hb hbV (hℓW hb)
  rw [hspan] at hle
  exact hu (hle (mem_sup_right (mem_span_singleton_self u)))

/-- Forward direction of Lemma 1.2: if `𝓛` is a strong `t`-blocking set, then `lineUnion 𝓛` is an
affine `(t + 1)`-blocking set. -/
theorem isBlocking_lineUnion_of_isStrongBlocking {t : ℕ} {L : Set (Submodule K V)}
    (hS : IsStrongBlocking K t L) : IsBlocking K (t + 1) (lineUnion L) := by
  rw [isBlocking_iff]
  intro V₀ u hV₀
  have hlt : V₀ ≠ ⊤ := by
    intro h
    rw [h, finrank_top] at hV₀
    omega
  by_cases hu : u ∈ V₀
  · obtain ⟨w, -, hw⟩ := IsConcreteLE.exists_of_lt (lt_top_iff_ne_top.mpr hlt)
    obtain ⟨ℓ, hℓ, -, -, -, -⟩ := exists_mem_sup_not_mem hS hV₀ hw
    exact ⟨0, mem_lineUnion.mpr ⟨ℓ, hℓ, ℓ.zero_mem⟩, by simpa using V₀.neg_mem hu⟩
  · obtain ⟨ℓ, hℓ, b, hbℓ, hbV, hbW⟩ := exists_mem_sup_not_mem hS hV₀ hu
    obtain ⟨y, hy, z, hz, rfl⟩ := mem_sup.mp hbW
    obtain ⟨c, rfl⟩ := mem_span_singleton.mp hz
    have hc : c ≠ 0 := by
      rintro rfl
      exact hbV (by simpa using hy)
    refine ⟨c⁻¹ • (y + c • u), mem_lineUnion.mpr ⟨ℓ, hℓ, ℓ.smul_mem _ hbℓ⟩, ?_⟩
    have : c⁻¹ • (y + c • u) - u = c⁻¹ • y := by
      rw [smul_add, smul_smul, inv_mul_cancel₀ hc, one_smul, add_sub_cancel_right]
    rw [this]
    exact V₀.smul_mem _ hy

/-- Hyperplane separation helper for `S < W`: yields `w ∈ W` and a codimension-1 subspace
`V' ≤ W` containing `S` with `w ∉ V'`. -/
private theorem exists_codim_one_subspace_of_lt {S W : Submodule K V} (hSW : S < W) :
    ∃ w ∈ W, ∃ V' ≤ W, S ≤ V' ∧ w ∉ V' ∧ finrank K V' + 1 = finrank K W := by
  obtain ⟨w, hwW, hwS⟩ := IsConcreteLE.exists_of_lt hSW
  have hw' : (⟨w, hwW⟩ : W) ∉ S.comap W.subtype := hwS
  obtain ⟨f, hfw, hSf⟩ := exists_le_ker_of_notMem hw'
  refine ⟨w, hwW, (LinearMap.ker f).map W.subtype, map_subtype_le _ _, fun x hx ↦ ?_, ?_, ?_⟩
  · exact ⟨⟨x, hSW.le hx⟩, hSf hx, rfl⟩
  · rintro ⟨x, hx, hxw⟩
    have : x = ⟨w, hwW⟩ := Subtype.ext hxw
    exact hfw (this ▸ hx)
  · have hf0 : f ≠ 0 := fun h ↦ hfw (by simp [h])
    have hrange : finrank K (LinearMap.range f) = 1 := by
      rw [LinearMap.range_eq_top.mpr (surjective_of_ne_zero_of_finrank_eq_one
        (finrank_self K) hf0), finrank_top, finrank_self]
    have hker := LinearMap.finrank_range_add_finrank_ker f
    rw [finrank_map_subtype_eq]
    omega

/-- Backward direction of Lemma 1.2: if `𝓛` is a point set and `lineUnion 𝓛` is an affine
`(t + 1)`-blocking set, then `𝓛` is a strong `t`-blocking set. -/
theorem isStrongBlocking_of_isBlocking_lineUnion {t : ℕ} {L : Set (Submodule K V)}
    (hL : IsPointSet K L) (hB : IsBlocking K (t + 1) (lineUnion L)) :
    IsStrongBlocking K t L := by
  rw [isStrongBlocking_iff]
  intro W hW
  set S := ⨆ ℓ ∈ L, ⨆ (_ : ℓ ≤ W), ℓ
  have hSW : S ≤ W := iSup₂_le fun ℓ _ ↦ iSup_le fun h ↦ h
  by_contra hne
  obtain ⟨w, hwW, V', hV'W, hSV', hwV', hdim⟩ :=
    exists_codim_one_subspace_of_lt (lt_of_le_of_ne hSW hne)
  obtain ⟨b, hb, hbw⟩ := isBlocking_iff.mp hB V' w (by omega)
  obtain ⟨ℓ, hℓ, hbℓ⟩ := mem_lineUnion.mp hb
  have hbW : b ∈ W := by simpa using W.add_mem (hV'W hbw) hwW
  have hbV' : b ∉ V' := fun h ↦ hwV' (by simpa using V'.sub_mem h hbw)
  have hb0 : b ≠ 0 := fun h ↦ hbV' (h ▸ V'.zero_mem)
  have hℓW : ℓ ≤ W := by
    rw [eq_span_of_finrank_eq_one (hL ℓ hℓ) hbℓ hb0]
    exact (span_singleton_le_iff_mem _ _).mpr hbW
  have hℓS : ℓ ≤ S := le_iSup₂_of_le ℓ hℓ (le_iSup_of_le hℓW le_rfl)
  exact hbV' (hSV' (hℓS hbℓ))

/-- **Lemma 1.2** (`lem:equivalence_strong_affine`). Let `𝓛` be a set of points of `PG(V)`.
Then `𝓛` is a strong `(s - 1)`-blocking set iff `B = ⋃_{ℓ ∈ 𝓛} ℓ ⊆ V` is an affine
`s`-blocking set (here `s = t + 1`). -/
theorem lemma_1_2 {L : Set (Submodule K V)} (hL : IsPointSet K L) (t : ℕ) :
    IsStrongBlocking K t L ↔ IsBlocking K (t + 1) (lineUnion L) :=
  ⟨isBlocking_lineUnion_of_isStrongBlocking, isStrongBlocking_of_isBlocking_lineUnion hL⟩

end Papers.arxiv_2301_09457

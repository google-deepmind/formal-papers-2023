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

public import Papers.arxiv_2301_09457.Blocking
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Dimension.OrzechProperty
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.ZMod.Basic

/-!
# Minimal codes and linear trifferent codes

Section 2.2–2.3 and Section 6 of Bishnoi, D'haeseleer, Gijswijt, Potukuchi, *Blocking sets,
minimal codes and trifferent codes* (`paper_v2_jlms.tex:395–480`, `822–885`).

- A code `C ⊆ 𝔽_3^n` is *trifferent* if any three distinct codewords have a coordinate where
  their values are pairwise distinct (`IsTrifferent`).
- (Definition 2.11) A linear code `C` is *minimal* if `supp u ⊊ supp v` implies `u = 0` for
  all `u, v ∈ C` (`IsMinimalCode`).

## Main declarations

- `theorem_6_1`: **Theorem 6.1** (`thm:triff_to_block`). For `G ∈ 𝔽_3^{k × n}` of rank `k`
  with set of columns `B` and row space `C`, `C` is trifferent iff `{0} ∪ B ∪ -B` is an affine
  `2`-blocking set in `𝔽_3^k`.
- `theorem_6_2`: **Theorem 6.2** (`thm:equivalence_triff_min`). A linear code `C ⊆ 𝔽_3^n` is
  trifferent iff it is minimal.
-/

public section

open Module Submodule Matrix
open scoped Pointwise

namespace Papers.arxiv_2301_09457

variable {ι : Type*}

/-- A code `C ⊆ 𝔽_3^ι` is *trifferent*: for all distinct `x, y, z ∈ C` there is a coordinate
`i` with `x i, y i, z i` pairwise distinct (equivalently `{x i, y i, z i} = 𝔽_3`). -/
@[expose] def IsTrifferent (C : Set (ι → ZMod 3)) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, ∀ z ∈ C, x ≠ y → y ≠ z → x ≠ z →
    ∃ i, x i ≠ y i ∧ y i ≠ z i ∧ x i ≠ z i

/-- A linear code `C ⊆ K^ι` is *minimal*: for all `u, v ∈ C`, `supp u ⊊ supp v` implies
`u = 0`. -/
def IsMinimalCode {K : Type*} [CommRing K] (C : Submodule K (ι → K)) : Prop :=
  ∀ u ∈ C, ∀ v ∈ C, Function.support u ⊂ Function.support v → u = 0

theorem isTrifferent_iff {C : Set (ι → ZMod 3)} :
    IsTrifferent C ↔ ∀ x ∈ C, ∀ y ∈ C, ∀ z ∈ C, x ≠ y → y ≠ z → x ≠ z →
      ∃ i, x i ≠ y i ∧ y i ≠ z i ∧ x i ≠ z i := Iff.rfl

theorem isMinimalCode_iff {K : Type*} [CommRing K] {C : Submodule K (ι → K)} :
    IsMinimalCode C ↔ ∀ u ∈ C, ∀ v ∈ C, Function.support u ⊂ Function.support v → u = 0 :=
  Iff.rfl

/-- **Theorem 6.2** (`thm:equivalence_triff_min`). A linear code `C ⊆ 𝔽_3^n` is trifferent if
and only if it is minimal. -/
theorem theorem_6_2 (C : Submodule (ZMod 3) (ι → ZMod 3)) :
    IsTrifferent (C : Set (ι → ZMod 3)) ↔ IsMinimalCode C := by
  constructor
  · intro hT u hu v hv hsub
    by_contra hu0
    have key : ∀ a : ZMod 3, a = -a → a = 0 := by decide
    have key2 : ∀ a b : ZMod 3, a ≠ -a → b ≠ 0 → a ≠ b → b ≠ -a → False := by decide
    have h1 : u ≠ v := fun h ↦ hsub.ne (by rw [h])
    have h2 : v ≠ -u := fun h ↦ hsub.ne (by rw [h, Function.support_neg])
    have h3 : u ≠ -u := fun h ↦ hu0 (funext fun i ↦ key _ (congrFun h i))
    obtain ⟨i, hi1, hi2, hi3⟩ := hT u hu v hv (-u) (C.neg_mem hu) h1 h2 h3
    rw [Pi.neg_apply] at hi2 hi3
    have hui : i ∈ Function.support u := fun h ↦ hi3 (by rw [h, neg_zero])
    exact key2 _ _ hi3 (hsub.subset hui) hi1 hi2
  · intro hM x hx y hy z hz hxy hyz hxz
    by_contra hcon
    push Not at hcon
    have key : ∀ a b c : ZMod 3, (a ≠ b → b ≠ c → a = c) →
        (a - c + (b - c) ≠ 0 ↔ a - c ≠ 0 ∨ b - c ≠ 0) := by decide
    have key2 : ∀ a b c : ZMod 3, (a ≠ b → b ≠ c → a = c) →
        (a - c ≠ 0 ↔ b - c ≠ 0) → a = b := by decide
    have hu : x - z ∈ C := C.sub_mem hx hz
    have hv : y - z ∈ C := C.sub_mem hy hz
    have huv : x - z + (y - z) ∈ C := C.add_mem hu hv
    have hsupp : ∀ i, i ∈ Function.support (x - z + (y - z)) ↔
        i ∈ Function.support (x - z) ∨ i ∈ Function.support (y - z) := fun i ↦ by
      simpa only [Function.mem_support, Pi.add_apply, Pi.sub_apply] using key _ _ _ (hcon i)
    have hsu : Function.support (x - z) ⊆ Function.support (x - z + (y - z)) :=
      fun i hi ↦ (hsupp i).mpr (Or.inl hi)
    have hsv : Function.support (y - z) ⊆ Function.support (x - z + (y - z)) :=
      fun i hi ↦ (hsupp i).mpr (Or.inr hi)
    by_cases h1 : Function.support (x - z) = Function.support (x - z + (y - z))
    · by_cases h2 : Function.support (y - z) = Function.support (x - z + (y - z))
      · refine hxy (funext fun i ↦ key2 _ _ _ (hcon i) ?_)
        have := congrArg (i ∈ ·) (h1.trans h2.symm)
        simpa only [Function.mem_support, Pi.sub_apply, eq_iff_iff] using this
      · exact hyz (sub_eq_zero.mp (hM _ hv _ huv (hsv.ssubset_of_ne h2)))
    · exact hxz (sub_eq_zero.mp (hM _ hu _ huv (hsu.ssubset_of_ne h1)))

section Matrix

variable {K : Type*} {k n : ℕ}

/-- The set of columns of a matrix `G ∈ K^{k × n}`, as vectors of `K^k`. -/
def columns (G : Matrix (Fin k) (Fin n) K) : Set (Fin k → K) := Set.range fun i j ↦ G j i

/-- The row space of a matrix `G ∈ K^{k × n}`, a linear code in `K^n`. -/
def rowSpace [Semiring K] (G : Matrix (Fin k) (Fin n) K) : Submodule K (Fin n → K) :=
  span K (Set.range G.row)

theorem mem_columns {G : Matrix (Fin k) (Fin n) K} {x : Fin k → K} :
    x ∈ columns G ↔ ∃ i, (fun j ↦ G j i) = x := by
  rw [columns, Set.mem_range]

theorem mem_rowSpace [CommSemiring K] {G : Matrix (Fin k) (Fin n) K} {c : Fin n → K} :
    c ∈ rowSpace G ↔ ∃ w, w ᵥ* G = c := by
  rw [rowSpace, ← range_vecMulLinear, LinearMap.mem_range]
  simp only [vecMulLinear_apply]

theorem vecMul_apply_col [CommSemiring K] (G : Matrix (Fin k) (Fin n) K) (w : Fin k → K)
    (i : Fin n) : (w ᵥ* G) i = w ⬝ᵥ fun j ↦ G j i := rfl

/-- A matrix of rank `k` with `k` rows has injective `vecMul`. -/
theorem vecMul_injective_of_rank [Field K] {G : Matrix (Fin k) (Fin n) K} (hG : G.rank = k) :
    Function.Injective fun w : Fin k → K ↦ w ᵥ* G := by
  refine vecMul_injective_iff.mpr (linearIndependent_iff_card_eq_finrank_span.mpr ?_)
  rw [Fintype.card_fin, Set.finrank, ← rank_eq_finrank_span_row, hG]

/-- Every linear functional on `K^k` is a dot product. -/
theorem exists_dotProduct_eq [Field K] (f : (Fin k → K) →ₗ[K] K) :
    ∃ w : Fin k → K, ∀ x, f x = w ⬝ᵥ x := by
  refine ⟨fun j ↦ f fun j' ↦ if j = j' then 1 else 0, fun x ↦ ?_⟩
  rw [LinearMap.pi_apply_eq_sum_univ f x, dotProduct]
  exact Finset.sum_congr rfl fun j _ ↦ by rw [smul_eq_mul, mul_comm]

end Matrix

variable {k n : ℕ}

/-- Backward implication of Theorem 6.1 (`2`-blocking => trifferent), for the two nonzero
codewords `a G` and `b G`. -/
theorem exists_col_of_isBlocking {G : Matrix (Fin k) (Fin n) (ZMod 3)} (hG : G.rank = k)
    (hB : IsBlocking (ZMod 3) 2 ({0} ∪ columns G ∪ -columns G)) {a b : Fin k → ZMod 3}
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) :
    ∃ i, (a ᵥ* G) i ≠ 0 ∧ (b ᵥ* G) i ≠ 0 ∧ (a ᵥ* G) i ≠ (b ᵥ* G) i := by
  have hinj := vecMul_injective_of_rank hG
  by_cases hdep : ∃ c : ZMod 3, c • a = b
  · obtain ⟨c, rfl⟩ := hdep
    have hc0 : c ≠ 0 := by rintro rfl; exact hb (zero_smul _ _)
    have hc1 : c ≠ 1 := by rintro rfl; exact hab (one_smul _ _).symm
    have hne : a ᵥ* G ≠ 0 := fun h ↦ ha (hinj (by simpa using h))
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    have key : ∀ c s : ZMod 3, c ≠ 0 → c ≠ 1 → s ≠ 0 → c * s ≠ 0 ∧ s ≠ c * s := by decide
    obtain ⟨h1, h2⟩ := key c _ hc0 hc1 hi
    refine ⟨i, hi, ?_, ?_⟩ <;> rw [smul_vecMul, Pi.smul_apply, smul_eq_mul] <;> assumption
  · push Not at hdep
    have hli : LinearIndependent (ZMod 3) ![a, b] := (LinearIndependent.pair_iff' ha).mpr hdep
    set M : Matrix (Fin 2) (Fin k) (ZMod 3) := Matrix.of ![a, b] with hM
    have hsurj : Function.Surjective M.mulVec := LinearIndependent.mulVec_surjective (M := M) hli
    obtain ⟨p, hp⟩ := hsurj ![1, -1]
    have hrange : LinearMap.range M.mulVecLin = ⊤ := LinearMap.range_eq_top.mpr hsurj
    have hdim := LinearMap.finrank_range_add_finrank_ker M.mulVecLin
    rw [hrange, finrank_top, finrank_fin_fun, finrank_fin_fun] at hdim
    obtain ⟨x, hx, hxp⟩ := isBlocking_iff.mp hB (LinearMap.ker M.mulVecLin) p
      (by rw [finrank_fin_fun]; omega)
    have hMx : M *ᵥ x = ![1, -1] := by
      rw [LinearMap.mem_ker, mulVecLin_apply, mulVec_sub, sub_eq_zero] at hxp
      rw [hxp, hp]
    have hax : a ⬝ᵥ x = 1 := by simpa [M, mulVec] using congrFun hMx 0
    have hbx : b ⬝ᵥ x = -1 := by simpa [M, mulVec] using congrFun hMx 1
    obtain ⟨h10, hm10, h1m1⟩ : (1 : ZMod 3) ≠ 0 ∧ (-1 : ZMod 3) ≠ 0 ∧ (1 : ZMod 3) ≠ -1 := by
      decide
    rcases hx with (hx | hx) | hx
    · rw [Set.mem_singleton_iff] at hx
      rw [hx, dotProduct_zero] at hax
      exact absurd hax.symm h10
    · obtain ⟨i, rfl⟩ := mem_columns.mp hx
      refine ⟨i, ?_⟩
      rw [vecMul_apply_col, vecMul_apply_col, hax, hbx]
      exact ⟨h10, hm10, h1m1⟩
    · obtain ⟨i, hi⟩ := mem_columns.mp (Set.mem_neg.mp hx)
      refine ⟨i, ?_⟩
      rw [vecMul_apply_col, vecMul_apply_col, hi, dotProduct_neg, dotProduct_neg, hax, hbx,
        neg_neg]
      exact ⟨hm10, h10, h1m1.symm⟩

/-- For a codimension-2 subspace `V₀ ⊆ (Fin k → ZMod 3)` and `p ∉ V₀`, constructs dot-product
vectors `wa, wb` with `wa ⬝ᵥ p = 1`, `wb ⬝ᵥ p = -1`, and `wa ⬝ᵥ x = 0 → wb ⬝ᵥ x = 0 → x ∈ V₀`. -/
private theorem exists_dotProduct_sep_of_codim_two {V₀ : Submodule (ZMod 3) (Fin k → ZMod 3)}
    (hV₀ : finrank (ZMod 3) V₀ + 2 = finrank (ZMod 3) (Fin k → ZMod 3))
    {p : Fin k → ZMod 3} (hp : p ∉ V₀) :
    ∃ wa wb : Fin k → ZMod 3, wa ⬝ᵥ p = 1 ∧ wb ⬝ᵥ p = -1 ∧
      ∀ x, wa ⬝ᵥ x = 0 → wb ⬝ᵥ x = 0 → x ∈ V₀ := by
  have hQ : finrank (ZMod 3) ((Fin k → ZMod 3) ⧸ V₀) = 2 := by
    have := V₀.finrank_quotient_add_finrank
    omega
  have hπp : V₀.mkQ p ≠ 0 := by rwa [mkQ_apply, Ne, Quotient.mk_eq_zero]
  have hlt : span (ZMod 3) {V₀.mkQ p} ≠ ⊤ := by
    intro h
    have := finrank_span_singleton (K := ZMod 3) hπp
    rw [h, finrank_top, hQ] at this
    omega
  obtain ⟨q, -, hq⟩ := IsConcreteLE.exists_of_lt (lt_top_iff_ne_top.mpr hlt)
  have hli : LinearIndependent (ZMod 3) ![V₀.mkQ p, q] :=
    (LinearIndependent.pair_iff' hπp).mpr fun c hc ↦
      hq (hc ▸ smul_mem _ c (mem_span_singleton_self _))
  set bs := basisOfLinearIndependentOfCardEqFinrank hli (by rw [Fintype.card_fin, hQ])
  have hbs0 : bs 0 = V₀.mkQ p := by simp [bs, coe_basisOfLinearIndependentOfCardEqFinrank]
  set α := bs.coord 0 ∘ₗ V₀.mkQ with hα
  set β := (bs.coord 1 - bs.coord 0) ∘ₗ V₀.mkQ with hβ
  have hαp : α p = 1 := by
    rw [hα, LinearMap.comp_apply, ← hbs0, Basis.coord_apply, Basis.repr_self,
      Finsupp.single_eq_same]
  have hβp : β p = -1 := by
    rw [hβ, LinearMap.comp_apply, ← hbs0, LinearMap.sub_apply, Basis.coord_apply,
      Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne (by decide), zero_sub]
  have hker : ∀ x, α x = 0 → β x = 0 → x ∈ V₀ := by
    intro x h1 h2
    rw [hβ, LinearMap.comp_apply, LinearMap.sub_apply] at h2
    rw [hα, LinearMap.comp_apply] at h1
    rw [h1, sub_zero] at h2
    rw [← Quotient.mk_eq_zero, ← mkQ_apply, ← bs.forall_coord_eq_zero_iff]
    intro i
    fin_cases i
    exacts [h1, h2]
  obtain ⟨wa, hwa⟩ := exists_dotProduct_eq α
  obtain ⟨wb, hwb⟩ := exists_dotProduct_eq β
  refine ⟨wa, wb, by rw [← hwa, hαp], by rw [← hwb, hβp], fun x h1 h2 ↦
    hker x (by rw [hwa, h1]) (by rw [hwb, h2])⟩

/-- Forward implication of Theorem 6.1 (trifferent => `2`-blocking). -/
theorem isBlocking_of_isTrifferent {G : Matrix (Fin k) (Fin n) (ZMod 3)} (hG : G.rank = k)
    (hT : IsTrifferent (rowSpace G : Set (Fin n → ZMod 3))) :
    IsBlocking (ZMod 3) 2 ({0} ∪ columns G ∪ -columns G) := by
  rw [isBlocking_iff]
  intro V₀ p hV₀
  by_cases hp : p ∈ V₀
  · exact ⟨0, by simp, by simpa using V₀.neg_mem hp⟩
  obtain ⟨wa, wb, hwap, hwbp, hker⟩ := exists_dotProduct_sep_of_codim_two hV₀ hp
  have hinj := vecMul_injective_of_rank hG
  have hmem : ∀ w, w ᵥ* G ∈ rowSpace G := fun w ↦ mem_rowSpace.mpr ⟨w, rfl⟩
  have key : ∀ s t : ZMod 3, 0 ≠ s → s ≠ t → 0 ≠ t → (s = 1 ∧ t = -1) ∨ (s = -1 ∧ t = 1) := by
    decide
  obtain ⟨h10, hm10, h1m1⟩ : (1 : ZMod 3) ≠ 0 ∧ (-1 : ZMod 3) ≠ 0 ∧ (1 : ZMod 3) ≠ -1 := by
    decide
  have hwa0 : (0 : Fin n → ZMod 3) ≠ wa ᵥ* G := by
    intro h
    have h0 : wa = 0 := hinj (by simpa using h.symm)
    rw [h0, zero_dotProduct] at hwap
    exact h10 hwap.symm
  have hwb0 : (0 : Fin n → ZMod 3) ≠ wb ᵥ* G := by
    intro h
    have h0 : wb = 0 := hinj (by simpa using h.symm)
    rw [h0, zero_dotProduct] at hwbp
    exact hm10 hwbp.symm
  have hab : wa ᵥ* G ≠ wb ᵥ* G := by
    intro h
    have h0 : wa = wb := hinj h
    rw [h0, hwbp] at hwap
    exact h1m1 hwap.symm
  obtain ⟨i, h1, h2, h3⟩ := hT 0 (zero_mem _) _ (hmem wa) _ (hmem wb) hwa0 hab hwb0
  rw [Pi.zero_apply, vecMul_apply_col] at h1
  rw [vecMul_apply_col, vecMul_apply_col] at h2
  rw [Pi.zero_apply, vecMul_apply_col] at h3
  rcases key _ _ h1 h2 h3 with ⟨hs, ht⟩ | ⟨hs, ht⟩
  · exact ⟨fun j ↦ G j i, by simp [mem_columns],
      hker _ (by rw [dotProduct_sub, hs, hwap, sub_self])
        (by rw [dotProduct_sub, ht, hwbp, sub_self])⟩
  · refine ⟨-fun j ↦ G j i, Or.inr (Set.mem_neg.mpr (by rw [neg_neg]; exact ⟨i, rfl⟩)), ?_⟩
    exact hker _ (by rw [dotProduct_sub, dotProduct_neg, hs, hwap, neg_neg, sub_self])
      (by rw [dotProduct_sub, dotProduct_neg, ht, hwbp, sub_self])

/-- **Theorem 6.1** (`thm:triff_to_block`). Let `G ∈ 𝔽_3^{k × n}` have rank `k`, let `B` be its
set of columns and `C` its row space. Then `C` is a linear trifferent code in `𝔽_3^n` iff
`{0} ∪ B ∪ -B` is a `2`-blocking set in `𝔽_3^k`. -/
theorem theorem_6_1 (G : Matrix (Fin k) (Fin n) (ZMod 3)) (hG : G.rank = k) :
    IsTrifferent (rowSpace G : Set (Fin n → ZMod 3)) ↔
      IsBlocking (ZMod 3) 2 ({0} ∪ columns G ∪ -columns G) := by
  refine ⟨isBlocking_of_isTrifferent hG, fun hB x hx y hy z hz hxy hyz hxz ↦ ?_⟩
  obtain ⟨wx, rfl⟩ := mem_rowSpace.mp hx
  obtain ⟨wy, rfl⟩ := mem_rowSpace.mp hy
  obtain ⟨wz, rfl⟩ := mem_rowSpace.mp hz
  obtain ⟨i, h1, h2, h3⟩ := exists_col_of_isBlocking hG hB (a := wy - wx) (b := wz - wx)
    (sub_ne_zero.mpr fun h ↦ hxy (by rw [h])) (sub_ne_zero.mpr fun h ↦ hxz (by rw [h]))
    (fun h ↦ hyz (by rw [sub_left_inj.mp h]))
  rw [sub_vecMul, Pi.sub_apply] at h1 h2 h3
  rw [sub_vecMul, Pi.sub_apply] at h3
  refine ⟨i, fun h ↦ h1 (by rw [h, sub_self]), fun h ↦ h3 (by rw [h]),
    fun h ↦ h2 (by rw [h, sub_self])⟩

end Papers.arxiv_2301_09457

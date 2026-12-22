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

public import Papers.arxiv_2310_14983.Chi
public import Papers.arxiv_2310_14983.WorstCaseVariance

/-!
Viviano et al., Theorem 5.2 (worst-case length of the bias-aware CI), with a multiplicative
repair of the proof's additive step (lines 2269 and 2274).

The interval is `I(b, ν) = [τ̂ ± χ(b, ν)]`, of length `2χ(b, ν)`, and the target is
`|I*| = 2χ(φ̄ b_n, σ*)` with `σ*² = ψ̄ ∑ n_k²/n²`. The paper's proof (line 2274) writes
`σ*√(1 + O(ε)) = σ* + O(ε)` and applies a Lipschitz bound. That equation is true, but it gives
only an *additive* `O(ε)` error, and the multiplicative claim does not follow from it in general:
`|I*|` can tend to `0` (for example when `K_n → ∞` and `φ̄ b_n → 0`), and then an additive `O(ε)`
can be larger than `|I*|` itself. `additive_error_vacuous` records the scaling fact behind this (it
is not a refutation of any stated equation). Positive homogeneity, `χ(cb, cν) = c·χ(b, ν)`, gives
the multiplicative statement directly:

* `ciLength_bounds` (finite): if every model has `|β| ≤ b*` and `ν ≤ σ*√(1 + κ)`, and some model
  has `|β| = b*` and `ν ≥ σ*√(1 − κ)`, then every length is at most `√(1 + κ)·|I*|` and that
  model's length is at least `√(1 − κ)·|I*|`.
* `ciLength_tauHat`, `ciLength_tauHat_asymptotic`: the same for `τ̂`, at finite `n` with Lemma 3.2's
  explicit `κ`, and along a sequence under Assumption 3, where the worst-case length is
  `|I*|·(1 + O(ε + o(1)))` in this two-sided sense.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open Filter Topology

namespace Viviano

section Proofs

variable {α : ℝ}

/-- **Theorem 5.2, finite form.** Fix a level `0 < α ≤ 1/2`, a family of outcome
models with bias `β` and standard deviation `ν ≥ 0`, a worst-case bias
`b* ≥ 0` and a worst-case standard deviation `σ* > 0`, and a relative
variance error `κ ≥ 0`. If every model has `|β| ≤ b*` and `ν ≤
σ*√(1 + κ)`, and some model `m₀` has `|β| = b*` and `ν ≥
σ*√(1 − κ)`, then every interval `2χ(|β|, ν)` is at most `√(1 + κ)·|I*|`, and `m₀`'s
is at least `√(1 − κ)·|I*|`, where `|I*| = 2χ(b*, σ*)`. For `κ ≥ 1` the lower bound is `0`,
since Lean's square root of a nonpositive number is `0`. -/
theorem ciLength_bounds (hα0 : 0 < α) (hα : α ≤ 1 / 2) {M : Type*} (β ν : M → ℝ)
    (hν0 : ∀ m, 0 ≤ ν m) {bs σs κ : ℝ} (hbs : 0 ≤ bs) (hσ : 0 < σs) (hκ0 : 0 ≤ κ)
    (hβ : ∀ m, |β m| ≤ bs) (hν : ∀ m, ν m ≤ σs * Real.sqrt (1 + κ)) (m₀ : M)
    (hβ₀ : |β m₀| = bs) (hν₀ : σs * Real.sqrt (1 - κ) ≤ ν m₀) :
    (∀ m, 2 * chi α |β m| (ν m) ≤ Real.sqrt (1 + κ) * (2 * chi α bs σs)) ∧
      Real.sqrt (1 - κ) * (2 * chi α bs σs) ≤ 2 * chi α |β m₀| (ν m₀) := by
  have hs1 : 1 ≤ Real.sqrt (1 + κ) :=
    Real.sqrt_one.symm.trans_le (Real.sqrt_le_sqrt (by linarith))
  have hs0' : Real.sqrt (1 - κ) ≤ 1 :=
    (Real.sqrt_le_sqrt (by linarith)).trans_eq Real.sqrt_one
  refine ⟨fun m => ?_, ?_⟩
  · have hup : 0 < σs * Real.sqrt (1 + κ) := mul_pos hσ (by linarith)
    have h1 : chi α |β m| (ν m) ≤ chi α |β m| (σs * Real.sqrt (1 + κ)) :=
      chi_mono_scale hα0 hα (abs_nonneg _) (hν0 m) (hν m)
    have h2 : chi α |β m| (σs * Real.sqrt (1 + κ)) ≤ chi α bs (σs * Real.sqrt (1 + κ)) :=
      chi_mono_bias hα0 hup (abs_nonneg _) (hβ m)
    have h3 : chi α bs (σs * Real.sqrt (1 + κ))
        ≤ chi α (Real.sqrt (1 + κ) * bs) (Real.sqrt (1 + κ) * σs) := by
      rw [mul_comm σs]
      exact chi_mono_bias hα0 (by rw [← mul_comm σs]; exact hup) hbs
        (le_mul_of_one_le_left hbs hs1)
    rw [chi_smul α bs σs (by linarith)] at h3
    linarith
  · rcases (Real.sqrt_nonneg (1 - κ)).eq_or_lt with hs00 | hs0
    · rw [← hs00, zero_mul]
      exact mul_nonneg (by norm_num) (chi_nonneg _ _ _)
    rw [hβ₀]
    have hlo : 0 < σs * Real.sqrt (1 - κ) := mul_pos hσ hs0
    have h1 : chi α bs (σs * Real.sqrt (1 - κ)) ≤ chi α bs (ν m₀) :=
      chi_mono_scale hα0 hα hbs hlo.le hν₀
    have h2 : chi α (Real.sqrt (1 - κ) * bs) (Real.sqrt (1 - κ) * σs)
        ≤ chi α bs (σs * Real.sqrt (1 - κ)) := by
      rw [mul_comm (Real.sqrt _) σs]
      exact chi_mono_bias hα0 hlo (mul_nonneg hs0.le hbs) (mul_le_of_le_one_left hbs hs0')
    rw [chi_smul α bs σs hs0] at h2
    linarith

/-- **Why an additive error does not give the multiplicative one.** For any bias and standard
deviation and any tolerance `e > 0`, rescaling both by a small enough `c > 0`
makes `|I*| = 2χ(cb, cν)` smaller than `e`. This is a scaling fact about `χ`, not a
refutation: the paper's `σ*√(1 + O(ε)) = σ* + O(ε)` is true. What fails is the step from that
additive error to `|I*|(1 + O(ε))`, since `σ* → 0` in Theorem 5.2 and an additive `O(ε)` can
exceed `|I*|` itself. -/
theorem additive_error_vacuous (b ν : ℝ) {e : ℝ} (he : 0 < e) :
    ∃ c : ℝ, 0 < c ∧ 2 * chi α (c * b) (c * ν) < e := by
  set x := chi α b ν
  have hx := chi_nonneg α b ν
  refine ⟨e / (2 * (x + 1)), by positivity, ?_⟩
  rw [chi_smul α b ν (by positivity)]
  rw [show 2 * (e / (2 * (x + 1)) * x) = e * (x / (x + 1)) by field_simp]
  have : x / (x + 1) < 1 := (div_lt_one (by linarith)).mpr (by linarith)
  nlinarith

end Proofs

/-! ### The Viviano Horvitz–Thompson estimator -/

section HT

variable {U C : Type*} [Fintype U] [DecidableEq U] [Fintype C] [DecidableEq C]
variable {α : ℝ}

omit [DecidableEq U] in
lemma sizeShare_pos (clus : U → C) (hU : 0 < Fintype.card U) : 0 < sizeShare clus := by
  have h := one_le_card_mul_sizeShare clus hU
  have hn : (0 : ℝ) < Fintype.card U := by exact_mod_cast hU
  by_contra hS
  push Not at hS
  nlinarith

lemma locRate_nonneg (G : Graph U) {φ : ℝ} (hφ0 : 0 ≤ φ) : 0 ≤ locRate G φ := by
  unfold locRate; positivity

lemma mul_sqrt_le_sqrt {V P κ : ℝ} (hP : 0 ≤ P) (h : P * κ ≤ V) :
    Real.sqrt P * Real.sqrt κ ≤ Real.sqrt V := by
  rw [← Real.sqrt_mul hP]; exact Real.sqrt_le_sqrt h

/-- The two `√` steps: `V ≤ ψ̄S(1 + κ)` gives `√V ≤ √(ψ̄S)·√(1 + κ)`. -/
lemma sqrt_le_sqrt_mul {V P κ : ℝ} (hP : 0 ≤ P) (h : V ≤ P * κ) :
    Real.sqrt V ≤ Real.sqrt P * Real.sqrt κ := by
  rw [← Real.sqrt_mul hP]; exact Real.sqrt_le_sqrt h

/-- **Theorem 5.2 for the Horvitz–Thompson estimator, finite `n`.** For `ψ_L < ψ_R`,
`0 ≤ φ ≤ ψ_R − ψ_L`, a nonempty population and a
level `0 < α ≤ 1/2`, with `κ = 17·locRate/Ψ`, every outcome model in the class has
oracle CI length `2χ(|β|, sd τ̂)` at most `√(1 + κ)` times `|I*| = 2χ(φ b_n, √(ψ̄ S))`, and some
outcome model has length at least `√(1 − κ)·|I*|`. `β = Eτ̂ − τ` is `biasHalf`, `sd τ̂ =
√varHalf`, and `κ` collects the paper's `O(ε)`. -/
theorem ciLength_tauHat (G : Graph U) (clus : U → C) {ψL ψR φ : ℝ} (hψ : ψL < ψR)
    (hφ0 : 0 ≤ φ) (hφ : φ ≤ ψR - ψL) (hU : 0 < Fintype.card U) (hα0 : 0 < α) (hα : α ≤ 1 / 2) :
    (∀ μ, InClass G ψL ψR φ μ →
      2 * chi α |biasHalf clus μ| (Real.sqrt (varHalf clus μ))
        ≤ Real.sqrt (1 + 17 * locRate G φ / psiMax ψL ψR)
          * (2 * chi α (φ * G.bn clus) (Real.sqrt (psiBar ψL ψR * sizeShare clus)))) ∧
    ∃ μ, InClass G ψL ψR φ μ ∧
      Real.sqrt (1 - 17 * locRate G φ / psiMax ψL ψR)
          * (2 * chi α (φ * G.bn clus) (Real.sqrt (psiBar ψL ψR * sizeShare clus)))
        ≤ 2 * chi α |biasHalf clus μ| (Real.sqrt (varHalf clus μ)) := by
  obtain ⟨hup, μ₀, hμ₀, hb₀, hv₀⟩ := worstVar_bounds G clus hψ hφ0 hφ hU
  have hP : 0 < psiBar ψL ψR * sizeShare clus :=
    mul_pos (by unfold psiBar; have := psiMax_pos hψ; positivity) (sizeShare_pos clus hU)
  have hκ0 : 0 ≤ 17 * locRate G φ / psiMax ψL ψR :=
    div_nonneg (by have := locRate_nonneg G hφ0; positivity) (psiMax_pos hψ).le
  have h := ciLength_bounds hα0 hα (M := {μ // InClass G ψL ψR φ μ})
    (fun m => biasHalf clus m.val) (fun m => Real.sqrt (varHalf clus m.val))
    (fun _ => Real.sqrt_nonneg _) (hb₀ ▸ abs_nonneg _) (Real.sqrt_pos.mpr hP) hκ0
    (fun m => abs_bias_le G clus ψL ψR φ (1 / 2) (by norm_num) (by norm_num)
      m.val m.property)
    (fun m => sqrt_le_sqrt_mul hP.le (hup m.val m.property)) ⟨μ₀, hμ₀⟩ hb₀
    (mul_sqrt_le_sqrt hP.le hv₀)
  exact ⟨fun μ hμ => h.1 ⟨μ, hμ⟩, μ₀, hμ₀, h.2⟩

variable {U C : ℕ → Type*} [∀ n, Fintype (U n)] [∀ n, DecidableEq (U n)] [∀ n, Fintype (C n)]
  [∀ n, DecidableEq (C n)]

/-- **Theorem 5.2 for the Horvitz–Thompson estimator, asymptotic form.** Along a sequence with
`ψ_L < ψ_R`, `0 ≤ φₙ ≤ ψ_R − ψ_L`, nonempty populations,
`locRate(Gₙ, φₙ) ≤ ε + o(1)` and a level `0 < α ≤ 1/2`, for every
`η > 0`, with `κ = 17(ε + η)/Ψ`, eventually every oracle length is at most `√(1 + κ)·|Iₙ*|` and some
is at least `√(1 − κ)·|Iₙ*|`: `|I| = |I*|(1 + O(ε) + o(1))` in multiplicative form. As in
the paper (line 410), `ε` is not restricted; for `κ ≥ 1` the lower bound reads `0 ≤ |I|`.

The range `α ≤ 1/2` is not in the printed theorem. The case `1/2 < α < 1` is not covered: there
`χ(b, ν)` can fall as `ν` rises (`chi_not_mono_scale`), so this proof does not apply. -/
theorem ciLength_tauHat_asymptotic (G : ∀ n, Graph (U n)) (clus : ∀ n, U n → C n)
    {ψL ψR ε : ℝ} (φ : ℕ → ℝ) (hψ : ψL < ψR) (hφ0 : ∀ n, 0 ≤ φ n)
    (hφ : ∀ n, φ n ≤ ψR - ψL) (hU : ∀ n, 0 < Fintype.card (U n))
    (hloc : ∀ η > 0, ∀ᶠ n in atTop, locRate (G n) (φ n) ≤ ε + η) (hα0 : 0 < α)
    (hα : α ≤ 1 / 2) :
    ∀ η > 0, ∀ᶠ n in atTop,
      (∀ μ, InClass (G n) ψL ψR (φ n) μ →
        2 * chi α |biasHalf (clus n) μ| (Real.sqrt (varHalf (clus n) μ))
          ≤ Real.sqrt (1 + 17 / psiMax ψL ψR * (ε + η)) * (2 * chi α (φ n * (G n).bn (clus n))
            (Real.sqrt (psiBar ψL ψR * sizeShare (clus n))))) ∧
      ∃ μ, InClass (G n) ψL ψR (φ n) μ ∧
        Real.sqrt (1 - 17 / psiMax ψL ψR * (ε + η)) * (2 * chi α (φ n * (G n).bn (clus n))
            (Real.sqrt (psiBar ψL ψR * sizeShare (clus n))))
          ≤ 2 * chi α |biasHalf (clus n) μ| (Real.sqrt (varHalf (clus n) μ)) := by
  intro η hη
  have hloc0 : ∀ᶠ n in atTop, 0 ≤ locRate (G n) (φ n) :=
    Eventually.of_forall fun n => locRate_nonneg (G n) (hφ0 n)
  filter_upwards [worstVar_asymptotic G clus φ hψ hφ0 hφ hU hloc η hη, hloc η hη, hloc0]
    with n ⟨hup, μ₀, hμ₀, hb₀, hv₀⟩ hl hl0
  have hP : 0 < psiBar ψL ψR * sizeShare (clus n) :=
    mul_pos (by unfold psiBar; have := psiMax_pos hψ; positivity) (sizeShare_pos (clus n) (hU n))
  have hκ0 : 0 ≤ 17 / psiMax ψL ψR * (ε + η) :=
    mul_nonneg (div_nonneg (by norm_num) (psiMax_pos hψ).le) (hl0.trans hl)
  have h := ciLength_bounds hα0 hα (M := {μ // InClass (G n) ψL ψR (φ n) μ})
    (fun m => biasHalf (clus n) m.val) (fun m => Real.sqrt (varHalf (clus n) m.val))
    (fun _ => Real.sqrt_nonneg _) (hb₀ ▸ abs_nonneg _) (Real.sqrt_pos.mpr hP) hκ0
    (fun m => abs_bias_le (G n) (clus n) ψL ψR (φ n) (1 / 2) (by norm_num) (by norm_num)
      m.val m.property)
    (fun m => sqrt_le_sqrt_mul hP.le (hup m.val m.property)) ⟨μ₀, hμ₀⟩ hb₀
    (mul_sqrt_le_sqrt hP.le hv₀)
  exact ⟨fun μ hμ => h.1 ⟨μ, hμ⟩, μ₀, hμ₀, h.2⟩

end HT

end Viviano

end Papers.arxiv_2310_14983

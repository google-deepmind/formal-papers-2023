# On commutators of idempotents (`arXiv:2311.16724`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Roman Drnovšek, *On commutators of idempotents* (`arXiv:2311.16724`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On commutators of idempotents*
- **Author(s)**: Roman Drnovšek
- **Copyright**: Copyright © 2023 Roman Drnovšek (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.16724v1 (`arXiv:2311.16724v1`); DOI: https://doi.org/10.1080/03081087.2024.2368734; Linear and Multilinear Algebra, 2024, 1--6
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Structure

All definitions, lemmas, and theorems reside in namespace `Papers.arxiv_2311_16724` under `Papers/arxiv_2311_16724/`:

- **`Papers/arxiv_2311_16724/RingCommutator.lean`** — Section 2 (Theorem 2.1):
  - `commutator_idempotent_tfae` and `commutator_idempotent_tfae_algebra`: in a unital ring `R` where `2` is invertible (and in any algebra over a field of characteristic not `2`), `t` is a commutator of two idempotents if and only if `4 * t` is a commutator of two involutions, if and only if there exist an involution `u` with `u * t + t * u = 0` and an element `s` commuting with `u` and `t` such that `s ^ 2 = t ^ 2 + (2⁻¹) ^ 2` (including the explicit converse `(ii) ⇒ (i)` omitted in the preprint).
  - `exists_commute_of_eq_commutator_idempotent` and `eq_commutator_idempotent_of_commute`: fixed-idempotent forms relating `p` and `u = 2 * p - 1`.

- **`Papers/arxiv_2311_16724/BlockOperators.lean`** — Section 2 (Theorem 2.2):
  - `blockIdempotent`, `blockInvolution`, `diagOperator`, `offDiagOperator`, and `blockOperator`: `2 × 2` block bounded linear operators on `X₁ × X₂`.
  - `conj_involution_eq_blockInvolution`, `conj_half_one_add_eq_blockIdempotent`, and `anticommute_involution_decomposition`: topological splitting `X ≃L[ℂ] X₁ × X₂` via the closed `±1`-eigenspaces of an involution `U`, conjugating `U` to `diag(I₁, -I₂)`, `(1 / 2) • (1 + U)` to `P = diag(I₁, 0)`, and any `T` satisfying `T * U + U * T = 0` to `offDiagOperator B C`.
  - `offDiagOperator_eq_commutator_blockIdempotent_iff`: `offDiagOperator B C` is a commutator of `P = blockIdempotent X₁ X₂` and some idempotent `Q` if and only if `B.comp C + (1 / 4 : ℂ) • 1` and `C.comp B + (1 / 4 : ℂ) • 1` admit square roots `S₁` and `S₂` satisfying `S₁.comp B = B.comp S₂` and `S₂.comp C = C.comp S₁`.

- **`Papers/arxiv_2311_16724/FunctionalCalculusCorollaries.lean`** — Section 2 (Corollaries 2.3 and 2.4):
  - `spectrum_comp_sdiff_zero` and `spectrum_comp_add_quarter_sdiff_eq`: nonzero spectrum equality for `B.comp C` and `C.comp B`, showing `spectrum ℂ (B.comp C + (1 / 4 : ℂ) • 1)` and `spectrum ℂ (C.comp B + (1 / 4 : ℂ) • 1)` differ at most at `1 / 4`.
  - `exists_sqrt_intertwining_of_notMem_filledHull` and `offDiagOperator_eq_commutator_blockIdempotent_of_notMem_filledHull`: if `spectrum ℂ (B.comp C + (1 / 4 : ℂ) • 1)` does not separate `0` from `∞` (`0 ∉ TauCeti.filledHull (...)`), then Riesz holomorphic functional calculus yields intertwining square roots `S₁`, `S₂` and hence a representation of `offDiagOperator B C` as a commutator of `blockIdempotent X₁ X₂` and an idempotent `Q`.
  - `notMem_filledHull_spectrum_add_quarter_of_spectralRadius_lt` and `offDiagOperator_eq_commutator_blockIdempotent_of_spectralRadius_lt`: specialization to `spectralRadius ℂ (B.comp C) < 1 / 4`.

- **`Papers/arxiv_2311_16724/ShiftOperators.lean`** — Section 3 (Lemma 3.1 and shift block decompositions):
  - `not_exists_sq_eq_of_finrank_ker` and `not_exists_sq_eq_of_dual`: if `dim (ker A) = 1` and `dim (ker A²) = 2` (or if the precomposition adjoint `A*` admits no square root), then `A` is not the square of any bounded operator.
  - `summable_norm_choose_one_half` and `binomialSqrt`: absolute convergence of `∑ |choose (1 / 2) n|` and commuting binomial square root of `1 + T` in a complex Banach algebra when `‖T‖ ≤ 1`.
  - `lpForwardShift`, `lpBackwardShift`, `c0ForwardShift`, `c0BackwardShift`, `lpParityEquiv`, `c0ParityEquiv`, `lpParityEquiv_conj_forwardShift`, `lpParityEquiv_conj_backwardShift`, `c0ParityEquiv_conj_forwardShift`, and `c0ParityEquiv_conj_backwardShift`: unilateral shifts on `ℓ^p(ℕ, ℂ)` (`1 ≤ p ≤ ∞`) and `C₀(ℕ, ℂ)` and their parity decompositions into `S₀ = offDiagOperator I S` and `B₀ = offDiagOperator B I`.

- **`Papers/arxiv_2311_16724/ShiftSpectrum.lean`** — Section 3 (unimodular diagonal symmetries and kernel dimensions):
  - `lpDiagMul`, `c0DiagMul`, `lp_block_forwardShift_diag_conj`, `lp_block_backwardShift_diag_conj`, `c0_block_forwardShift_diag_conj`, and `c0_block_backwardShift_diag_conj`: unimodular diagonal similarities reducing arbitrary `μ : ℂ` to `‖μ‖ ≥ 0`.
  - `finrank_ker_lpBackwardShift_sub_smul`, `finrank_ker_lpBackwardShift_sub_smul_sq`, `finrank_ker_c0BackwardShift_sub_smul`, `finrank_ker_c0BackwardShift_sub_smul_sq`, `not_exists_sq_eq_lpForwardShift_sub_smul`, and `not_exists_sq_eq_c0ForwardShift_sub_smul`: exact kernel dimensions `1` and `2` for `B - λ • 1` and `(B - λ • 1)²` (`‖λ‖ < 1`), and dual obstruction showing `S - λ • 1` has no bounded square root on `ℓ^p(ℕ, ℂ)` (`1 ≤ p < ∞`) or `C₀(ℕ, ℂ)`.

- **`Papers/arxiv_2311_16724/ShiftCommutator.lean`** — Section 3 (Theorems 3.2 and 3.3 for forward and backward shifts):
  - `lp_smul_blockForwardShift_eq_commutator_iff` and `c0_smul_blockForwardShift_eq_commutator_iff` (along with direct parity-conjugated versions `lp_smul_forwardShift_eq_commutator_iff` and `c0_smul_forwardShift_eq_commutator_iff`): for `μ : ℂ`, `μ • S₀` on `ℓ^p` (`1 ≤ p < ∞`) or `C₀(ℕ, ℂ)` is a commutator of `P = blockIdempotent` and an idempotent `Q` if and only if `‖μ‖ ≤ 1 / 2`.
  - `lp_smul_blockBackwardShift_eq_commutator_iff` and `c0_smul_blockBackwardShift_eq_commutator_iff` (along with `lp_smul_backwardShift_eq_commutator_iff` and `c0_smul_backwardShift_eq_commutator_iff`): for `μ : ℂ`, `μ • B₀` on `ℓ^p` (`1 ≤ p ≤ ∞`) or `C₀(ℕ, ℂ)` is a commutator of `P = blockIdempotent` and an idempotent `Q` if and only if `‖μ‖ ≤ 1 / 2` (supplying the full proof omitted in the preprint).

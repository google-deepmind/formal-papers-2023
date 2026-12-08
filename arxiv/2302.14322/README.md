# Euler-type integrals for the generalized hypergeometric matrix function (`arXiv:2302.14322`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Pal and Kumari's paper
*Euler-type integrals for the generalized hypergeometric matrix function* (`arXiv:2302.14322v1`),
under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

**Scope and disproof summary**: Under standard Lean axioms, this formalization proves Theorems 2.1
and 2.5, Corollaries 2.1 and 2.2, Remark 2.1, and repaired forms of Theorems 2.2, 2.3, 2.4, and 2.7
and Corollaries 2.3 and 2.4, paired with explicit `Fin 1` counterexamples to the unconditioned
literal claims in Theorems 2.2, 2.3, 2.4, and 2.7 and Corollaries 2.3 and 2.4. Theorem 2.6
(`main.tex:284-302`) is irreparably false under its standing and local hypotheses and is therefore
refuted (`Papers.arxiv_2302_14322.thm5_disproof`) rather than proved; see
[Formalization Notes](#formalization-notes) below.

## Source & Attribution

- **Title**: *Euler-type integrals for the generalized hypergeometric matrix function*
- **Author(s)**: Ankit Pal, Kiran Kumari
- **Copyright**: Copyright © 2023 Ankit Pal, Kiran Kumari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.14322 (`arXiv:2302.14322v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations reside strictly inside `namespace Papers.arxiv_2302_14322` and are re-exported
from [`Papers/arxiv_2302_14322/`](Papers/arxiv_2302_14322/). Note that Lean declaration
identifiers (such as `thm4`, `thm5_disproof`, `thm6_repaired`, `cor1`, `cor2_repaired`,
`cor3_repaired`) mirror the source file's internal LaTeX label names, whereas the table and notes
below refer to the compiled section-qualified numbering (Theorems 2.1–2.7, Corollaries 2.1–2.4,
Remark 2.1):

| Module | Contents & Main Declarations | Source Correspondence |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2302_14322/Defs.lean) | `IsPositiveStable`, `spectralMinRe`, `matrixPow`, `matrixPochhammer`, `matrixChoose`, `matrixRecipGamma`, `matrixGamma`, `matrixBeta`, `genHypergeomTerm`, `genHypergeomMatrix`, `hypergeomMatrix2F1`, `hypergeomMatrix3F2`, `paramDivList` | Section 1 (`main.tex:72-134`), Section 2 eq. (2.1) |
| [`MatrixAnalysis.lean`](Papers/arxiv_2302_14322/MatrixAnalysis.lean) | `norm_exp_smul_le_of_spectralAbscissa_lt`, `norm_matrixPow_le_Ioc`, `integrableOn_matrixBeta`, `integrableOn_matrixGamma`, `hasSum_matrixPochhammer_div_factorial`, `hasSum_matrixChoose_mul_pow`, `tendsto_sum_range_alternating_of_diff`, `tendsto_tsum_pow_nhdsLT_one` | Section 1 bounds & Section 2 convergence tools |
| [`SpectralBounds.lean`](Papers/arxiv_2302_14322/SpectralBounds.lean) | `exists_diag_of_commute_triple`, `isPositiveStable_add_of_commute`, `exists_spectral_idempotents`, `exists_joint_spectral_idempotents`, `spectralBlockShift`, nilpotent-block Pochhammer & binomial estimates | Joint spectral decomposition & contour estimates |
| [`MatrixGammaBeta.lean`](Papers/arxiv_2302_14322/MatrixGammaBeta.lean) | `matrixGamma_mul_matrixRecipGamma`, `matrixPochhammer_mul_eq`, `matrixGamma_eq_integral`, `matrixBeta_eq_gamma`, `matrixPochhammer_div_eq_beta`, `norm_matrixPow_Ioo_le`, `beta_shift_le` | Section 1 eqs. (1.5)–(1.11) & multiplication formula |
| [`EulerIntegrals.lean`](Papers/arxiv_2302_14322/EulerIntegrals.lean) | `thm1`, `corAfterThm1`, `thm2_counterexample`, `thm2_repaired_tendsto`, `thm2_repaired`, `cor1` | Section 2 (Theorem 2.1, Corollary 2.1, Theorem 2.2, Corollary 2.2; `main.tex:146-202`) |
| [`EulerTransforms.lean`](Papers/arxiv_2302_14322/EulerTransforms.lean) | `matrixPow_inv_ofReal`, `integral_beta_one_sub_sq_pow_eq`, `thm3_counterexample`, `thm3_repaired_tendsto`, `thm3_repaired_summable`, `thm3_repaired`, `cor2_counterexample`, `cor2_repaired_tendsto`, `cor2_repaired_summable`, `cor2_repaired` | Section 2 (Theorem 2.3, Corollary 2.3; `main.tex:204-231`) |
| [`HypergeomTransforms.lean`](Papers/arxiv_2302_14322/HypergeomTransforms.lean) | `thm6_counterexample`, `thm6_repaired_summable`, `thm6_repaired`, `cor3_rhs_summable`, `cor3_rhs_eq_integral` | Section 2 (Theorem 2.4, `main.tex:234-255`; Corollary 2.4 RHS, `main.tex:261-266`) |
| [`AlternatingTransforms.lean`](Papers/arxiv_2302_14322/AlternatingTransforms.lean) | `cor3_counterexample`, `cor3_repaired_tendsto`, `cor3_repaired_summable`, `cor3_repaired`, `remarkAfterThm6` | Section 2 (Remark 2.1 & Corollary 2.4; `main.tex:257-266`) |
| [`GeneralizedIntegrals.lean`](Papers/arxiv_2302_14322/GeneralizedIntegrals.lean) | `thm4`, `thm5_standing_nonvacuity`, `thm5_disproof`, `thm7_counterexample`, `thm7_repaired` | Section 2 (Theorems 2.5, 2.6, and 2.7; `main.tex:270-324`) |

## Verification

Built and checked under Lean `v4.36.0` (`warningAsError = true`, `module` system):

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2302_14322
lake exe axioms --module Papers.arxiv_2302_14322
```

## Formalization Notes

Notes and verified counterexamples concerning compiled claims in Ankit Pal and Kiran Kumari,
*Euler-type integrals for the generalized hypergeometric matrix function* (`arXiv:2302.14322v1`,
`main.tex`). All counterexamples, disproofs, and repaired theorems below are formalized under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). Theorem, corollary, and
remark numbers below follow the compiled section-qualified numbering in Section 2 (Theorems
2.1–2.7, Corollaries 2.1–2.4, Remark 2.1).

### 1. Irreparable Discrepancy (Disproved as Stated)

#### Theorem 2.6 (`main.tex:284-302`)

* **Compiled claim**: Under pairwise commutativity of `P, Q, R` and positive stability of `R`,
  `R - P`, `R - Q`, and `R - Q - P`, setting `q = 3` and `z = 1` in Theorem 2.5 is claimed to yield
  $${}_4F_3\!\left(P,\frac{Q}{3},\frac{Q+I}{3},\frac{Q+2I}{3};\frac{R}{3},\frac{R+I}{3},\frac{R+2I}{3};1\right)
  = \frac{\Gamma(R)\Gamma(R-Q-P)}{\Gamma(R-P)\Gamma(R-Q)}
  \sum_{m=0}^{\infty}\frac{(-1)^m (P)_m (Q)_m}{m!\,(R-P)_m}\,{}_2F_1(-mI, Q+mI; R-P+mI; -1).$$
* **Reason for failure**: In the proof (`main.tex:295-296`), `(1 - u^3)^{-P}` is factored as
  `(1 - u)^{-P} (1 + u + u^2)^{-P}` and `(1 + u(1 + u))^{-P}` is expanded as a binomial series in
  `u(1 + u)` inside the integral over `(0, 1)`. However, on the non-empty subinterval
  `((√5 - 1)/2, 1) ⊂ (0, 1)`, one has `u(1 + u) > 1` (reaching `2` as `u → 1⁻`), so the series
  diverges pointwise there and termwise integration produces exponentially growing summands.
* **Lean disproof & standing non-vacuity**:
  * `Papers.arxiv_2302_14322.thm5_disproof` (`GeneralizedIntegrals.lean`): instantiates
    `P = !![1]`, `Q = !![1]`, `R = !![3]` on `Fin 1`. All §1/§2 standing and local hypotheses hold
    (including Hermitianity, pairwise commutativity, and positive stability of `P`, `Q`, `R`,
    `R - P`, `R - Q`, `R - Q - P`); the left-hand `{}_4F_3(\dots; 1)` series converges with
    strictly positive real part, while every right-hand summand satisfies
    `2 ^ m / (2 * m + 1) ≤ ‖term m‖`, refuting both `tsum` equality and ordered partial-sum
    convergence.
  * `Papers.arxiv_2302_14322.thm5_standing_nonvacuity` (`GeneralizedIntegrals.lean`): constructs a
    genuinely non-Hermitian commuting triple on `Fin 2` satisfying all positive-stability conditions
    on `P, Q, R, R - P, R - Q, R - Q - P`.
* **Downstream impact**: None (Theorem 2.7 builds on Theorem 2.5 rather than Theorem 2.6).

### 2. Repairable Statement Discrepancies (Counterexamples and Repairs)

#### Theorem 2.2 (`main.tex:178-195`)

* **Discrepancy**: Theorem 2.2 omits `IsPositiveStable Q` (used for the Beta representation of
  Theorem 2.1 and `(Q + mI)` in `main.tex:190`) and omits a boundary convergence hypothesis on
  `R - Q - 2P` ensuring convergence of `{}_2F_1(P, Q; R - P; -1)` on the boundary `z = -1`.
* **Counterexample**: `Papers.arxiv_2302_14322.thm2_counterexample` (`EulerIntegrals.lean`) takes
  `P = !![3]`, `Q = !![1]`, `R = !![5]` on `Fin 1`, satisfying `IsPositiveStable Q`, `R`, `R - P`,
  `R - Q`, `R - Q - P` (`R - Q - 2P = -2I`), yet the `{}_2F_1(\dots; -1)` terms satisfy
  `‖term m‖ = (m + 2)/2 → ∞` while the left-hand side converges.
* **Repairs**: Adding `IsPositiveStable Q` and `IsPositiveStable (R - Q - 2 • P + 1)` yields
  ordered partial-sum convergence (`Papers.arxiv_2302_14322.thm2_repaired_tendsto`), and adding
  `IsPositiveStable (R - Q - 2 • P)` yields unconditional `tsum` equality
  (`Papers.arxiv_2302_14322.thm2_repaired`).

#### Theorem 2.3 (`main.tex:204-225`) and Corollary 2.3 (`main.tex:226-231`)

* **Discrepancy**: Evaluating `z = 1/2` via `(2 - u^2)^{-P} = (1 + (1 - u^2))^{-P}` (`main.tex:215`)
  sits on the boundary of convergence (`1 - u^2 → 1` as `u → 0⁺`) and requires a positive-stability
  hypothesis on `Q - 2P` for the resulting series to converge.
* **Counterexamples**: `Papers.arxiv_2302_14322.thm3_counterexample` and
  `Papers.arxiv_2302_14322.cor2_counterexample` (`EulerTransforms.lean`) take `P = !![2]`,
  `Q = !![1]`, `R = !![2]` on `Fin 1` (`Q - 2P = -3I`), satisfying all stated hypotheses while the
  right-hand summands are bounded below by `1` in norm (Theorem 2.3) / constant prefactor
  (Corollary 2.3) and diverge.
* **Repairs**: Adding `IsPositiveStable (Q - 2 • P + 2 • 1)` yields ordered partial-sum
  convergence (`thm3_repaired_tendsto`, `cor2_repaired_tendsto`), and adding
  `IsPositiveStable (Q - 2 • P)` yields unconditional summability and `tsum` equality
  (`thm3_repaired_summable`, `thm3_repaired`, `cor2_repaired_summable`, `cor2_repaired`).

#### Theorem 2.4 (`main.tex:234-255`)

* **Discrepancy**: Theorem 2.4 assumes only `w ∈ ℝ \ {0, -1}`, which permits `|w| ≤ 1` (so the
  binomial expansion of `(1 + (1 - u^2)/w)^{-P}` in powers of `(1 - u^2)/w` diverges on part of
  `(0, 1)`) and `|w + 1| ≤ 1` (so `z = 1/(w + 1)` exits the unit disk `|z| < 1` of Theorem 2.1).
* **Counterexample**: `Papers.arxiv_2302_14322.thm6_counterexample` (`HypergeomTransforms.lean`)
  takes `w = 1/2`, `P = !![1]`, `Q = !![1]`, `R = !![2]` on `Fin 1`, where `|1/(w+1)| = 2/3 < 1`
  (so the left-hand side converges) while the right-hand summands satisfy `3/4 ≤ ‖term m‖` and
  diverge.
* **Repairs**: Restricting `w : ℝ` to `1 < w ∨ w < -2` guarantees both `|(w + 1)⁻¹| < 1` and
  `|w⁻¹| < 1` (as well as `(w + 1)/w > 0`), yielding unconditional summability and equality
  (`thm6_repaired_summable`, `thm6_repaired`). Note that the boundary value `w = 1` falls outside
  `1 < w ∨ w < -2` and is covered separately by `thm3_repaired` / `cor2_repaired` (and
  `remarkAfterThm6` for Remark 2.1), while `w = -2` is covered by Corollary 2.4 below.

#### Corollary 2.4 (`main.tex:261-266`)

* **Discrepancy**: Evaluating Theorem 2.4 at `z = -1` (`w = -2`) places the left-hand
  `{}_3F_2(\dots; -1)` series on the boundary of convergence (`|z| = 1`) without a convergence
  hypothesis on `R - Q - P`. While the right-hand `(-2)⁻ᵐ` series converges unconditionally
  (`cor3_rhs_summable`, `cor3_rhs_eq_integral`), the left-hand series can diverge.
* **Counterexample**: `Papers.arxiv_2302_14322.cor3_counterexample` (`AlternatingTransforms.lean`)
  takes `P = !![2]`, `Q = !![1]`, `R = !![2]` on `Fin 1` (`R - Q - P = -I`), where the left-hand
  summands satisfy `1/2 ≤ ‖term m‖` (diverging) while the right-hand side is strictly positive.
* **Repairs**: Adding `IsPositiveStable (R - Q - P + 1)` yields ordered partial-sum convergence
  (`cor3_repaired_tendsto`), and adding `IsPositiveStable (R - Q - P)` yields unconditional `tsum`
  convergence (`cor3_repaired_summable`, `cor3_repaired`).

#### Theorem 2.7 (`main.tex:305-324`)

* **Discrepancy**: In `main.tex:308` (and the intermediate integral step in `main.tex:321`), the
  parameter `(Q + mI)/2` is a typographical carry-over from `q = 2` instead of `(Q + mI)/q`.
* **Counterexample**: `Papers.arxiv_2302_14322.thm7_counterexample` (`GeneralizedIntegrals.lean`)
  takes `q = 3`, `P = !![1]`, `Q = !![1]`, `R = !![2]`, `z = 1/2` on `Fin 1`, refuting the literal
  `(Q + mI)/2` formula.
* **Repair**: Replacing `(2⁻¹ : ℂ) • (Q + m • 1)` with `((q : ℂ)⁻¹) • (Q + m • 1)` gives the
  unconditional identity for all `1 ≤ q` and `‖z‖ < 1` (`Papers.arxiv_2302_14322.thm7_repaired`).

### 3. Section 1 Prose Note

* In `main.tex:76`, the prose writes *"A Hermitian matrix `P` in `ℂ^{R×R}` is a positive stable
  matrix if `Re(λ) > 0` for all `λ ∈ σ(P)`"*. Throughout Section 2 (Theorems 2.1–2.7) and in the
  Schur bounds of Section 1, Hermitianity is never needed: only the spectral positivity condition
  `∀ λ ∈ σ(P), 0 < Re(λ)` (`IsPositiveStable P`) is used. Our general theorems adopt
  `IsPositiveStable` without imposing `IsHermitian`, while all counterexamples explicitly satisfy
  `IsHermitian` as well, and `thm5_standing_nonvacuity` demonstrates that the hypotheses hold on
  genuinely non-Hermitian commuting matrices.

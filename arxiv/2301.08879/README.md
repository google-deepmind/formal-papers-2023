# Ramanujan Theta Function Identities and Quadratic Numbers (`arXiv:2301.08879v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hemant Masal, Hemant Bhate, and Subhash Kendre, *"Ramanujan Theta Function Identities and Quadratic Numbers"* (`arXiv:2301.08879v1`).

## Formalization Notes

Notes on statement discrepancies between the compiled LaTeX source (`arXiv:2301.08879v1`, `Ramanujan_Theta.tex`) and the formalized Lean 4 theorems in `Papers.arxiv_2301_08879`.

### 1. Sign in the Second Equality of the Jacobi Triple Product Identity (`Section 2, Eq. j1`)

- **Source location**: `arXiv:2301.08879v1` (`Ramanujan_Theta.tex`, Section 2, `Eq. (j1)`).
- **Note**: The source writes
  $$f(a,b) = (-a:ab)_{\infty} (-b:ab)_{\infty}(ab:ab)_{\infty} = (-a, -b,-ab : ab)_{\infty},$$
  where the third entry in the condensed product notation is printed as `-ab` rather than `ab`.
- **Counterexample**: At `a = 1/2` and `b = 1/2` (`‖a * b‖ = 1/4 < 1`), the two products differ because `(1/4; 1/4)_∞ ≤ 3/4 < 5/4 ≤ (-1/4; 1/4)_∞` while `(-1/2; 1/4)_∞ ≠ 0`. Formalized in [`jacobi_triple_second_eq_counterexample`](Papers/arxiv_2301_08879/RamanujanTheta.lean).
- **Formalized statement**: For all `a, b : ℂ` with `‖a * b‖ < 1`,
  `ramanujanTheta a b = TauCeti.qPochhammerInf (-a) (a * b) * TauCeti.qPochhammerInf (-b) (a * b) * TauCeti.qPochhammerInf (a * b) (a * b)`,
  proved in [`ramanujanTheta_eq_qPochhammerInf`](Papers/arxiv_2301_08879/RamanujanTheta.lean).

### 2. Summation Range, Sign, and Phase Scaling in the Size-3 `q`-Pochhammer Identity (`Section 4, Lemma r5` and `Eqs. 3:1–3:2`)

- **Source location**: `arXiv:2301.08879v1` (`Ramanujan_Theta.tex`, Section 4, `Lemma r5` and `Eqs. (3:1)–(3:2)`).
- **Note**: Three typographical discrepancies appear in passing from Eq. `R2:5` (lines 269–277) to Eqs. `3:1`–`3:2` and Lemma `r5`:
  1. The bilateral series over `m ∈ ℤ` in `f_{(α, 0, 3)}(a, b, x)` are written as unilateral sums `∑_{m=0}^∞`.
  2. The coefficient of the third right-hand term `- (2 / (1 + √3))` in Eq. `R2:5` is printed with a duplicated minus sign `- (-2 / (1 + √3))` in Lemma `r5` (line 222).
  3. The third right-hand term `f_{(0, 0, 1)}(a^{1/9}, b^{1/9}, x/3)` of Eq. `R2:5` expands with phase `e^{± 2π i m x / 3}`, whereas Eqs. `3:1`–`3:2` and Lemma `r5` write `e^{± 2π i m x}` and `(-a e^{2π i x}, -b e^{-2π i x} : ab)_∞` without dividing `x` by `3`.
- **Counterexamples**:
  - [`r5_stated_counterexample`](Papers/arxiv_2301_08879/Size3PochhammerCounterexamples.lean) shows that at `(a, b, x) = (1/2, 1/2, 0)` (where `a ≠ 0`, `b ≠ 0`, `‖a * b‖ = 1/4 < 1`), the stated unilateral left-hand side has strictly negative real part while the stated right-hand side has strictly positive real part.
  - [`r5_partial_fix_counterexample`](Papers/arxiv_2301_08879/Size3PochhammerCounterexamples.lean) shows that even after restoring bilateral `ℤ` summation and fixing the sign to `- 2 / (1 + √3)`, replacing `e^{± 2π i x / 3}` by `e^{± 2π i x}` still fails at `(a, b, x) = (1/2, 1/4, 1)`.
- **Amended statements**: Extending all three left-hand series to bilateral `ℤ` sums, using `- 2 / (1 + √3)`, and replacing `e^{± 2π i x}` by `e^{± 2π i x / 3}` in the third right-hand term yields an identity valid for all `a, b, x : ℂ` with `‖a * b‖ < 1`, proved in [`lemma_r5_theta_repaired`](Papers/arxiv_2301_08879/Size3PochhammerIdentity.lean) and [`lemma_r5_repaired`](Papers/arxiv_2301_08879/Size3PochhammerIdentity.lean).

## Source & Attribution

- **Title**: *Ramanujan Theta Function Identities and Quadratic Numbers*
- **Author(s)**: Hemant Masal, Hemant Bhate, Subhash Kendre
- **Copyright**: Copyright © 2023 Hemant Masal, Hemant Bhate, Subhash Kendre (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08879 (`arXiv:2301.08879v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all mathematical definitions, lemmas, theorems, corollaries, and remarks in Sections 1–5 of `arXiv:2301.08879v1` (`Ramanujan_Theta.tex`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms:

1. **Discrete Fourier Transform & Matveev Eigenvectors (Section 1)**: defines the unitary `n × n` DFT matrix `dftMatrix` with positive phase convention `n ^ (-1/2) * exp (2π i j k / n)`, proves unitarity and fourth-power periodicity `(dftMatrix n) ^ 4 = 1`, and proves Matveev's eigenvector theorem (`Theorem M1`) for any absolutely summable bilateral sequence `g : ℤ → ℂ`.
2. **Ramanujan Theta Functions with Characteristics & DFT Eigenvectors (Sections 2–3)**: defines the bivariate Ramanujan theta function `ramanujanTheta`, establishes its symmetry, special values at `±1`, shift transformation, and Jacobi triple product representation on `TauCeti.qPochhammerInf`, introduces the three-parameter theta function with characteristics `ramanujanThetaChar`, and proves `Theorem RT1` constructing DFT eigenvectors for eigenvalues `i ^ k`.
3. **Functional & Jacobi Theta Identities (Section 4)**: derives the size-2 DFT functional relations (`Lemma T1`), the linear combinations and quadratic product identity (`Corollary r4`), the order-3 DFT relation (`Eq. R2:5`) and repaired bilateral `q`-Pochhammer identity (`Lemma r5`), and the order-2 and order-3 identities for Mathlib's `jacobiTheta₂` on `UpperHalfPlane` (`Lemma 4`).
4. **Quadratic & Polygonal Generating Functions (Section 5)**: proves the quadratic generating function (`Lemma sn1`) both via direct bilateral decomposition and via specialization of `Corollary r4(1)`, establishes the shift remark and all seven items of `Corollary R5` (triangular, square, pentagonal, hexagonal, heptagonal, octagonal, and general `r`-gonal numbers), and proves the fifth-power pentagonal series identity with exact coefficients through `q^9` (`Remark 1`) as well as the shifted quadratic formula (`Remark 2`).

Two source statement discrepancies in `arXiv:2301.08879v1` (`Ramanujan_Theta.tex`, namely the sign `-ab` in the second equality of `Eq. j1`, and the unilateral summation, double-negative sign, and unscaled phase `e^{±2π i x}` in `Lemma r5`) are documented with compiling Lean counterexamples and sharp amended theorems in `## Formalization Notes`.

## Module Map

| Source Section / Item | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Root export | [`Papers/arxiv_2301_08879/`](Papers/arxiv_2301_08879/) | Re-exports all modules in `Papers.arxiv_2301_08879` |
| Section 1, Theorem `M1` | [`DFT.lean`](Papers/arxiv_2301_08879/DFT.lean) | `dftMatrix`, `dftMatrix_mul_conjTranspose`, `dftMatrix_sq_apply`, `dftMatrix_pow_four`, `matveevVec`, `matveev_dft_eigenvector` |
| Section 2 (`Def. 1`, `Eq. j1`, `Eq. 2`) & Section 3 (`Thm. RT1`) | [`RamanujanTheta.lean`](Papers/arxiv_2301_08879/RamanujanTheta.lean) | `ramanujanTheta`, `ramanujanTheta_comm`, `ramanujanTheta_one_left`, `ramanujanTheta_neg_one_left`, `ramanujanTheta_shift`, `ramanujanTheta_eq_qPochhammerInf`, `ramanujanThetaChar`, `rtGenSeq`, `ramanujanThetaVec`, `dft_eigenvector_ramanujanThetaChar` |
| Section 4 (`Lemma T1`, `Cor. r4`, `Eq. R2:5`) | [`FunctionalIdentities.lean`](Papers/arxiv_2301_08879/FunctionalIdentities.lean) | `lemma_T1_one`, `lemma_T1_two`, `corollary_r4_one`, `corollary_r4_two`, `corollary_r4_three`, `dftMatrix_three_eigenvector_relations`, `eq_R2_5` |
| Section 4 (`Lemma r5`, `Eqs. 3:1–3:2`, repaired) | [`Size3PochhammerIdentity.lean`](Papers/arxiv_2301_08879/Size3PochhammerIdentity.lean) | `ramanujanTheta_mul_exp_eq_tsum`, `lemma_r5_theta_repaired`, `lemma_r5_repaired` |
| Section 4 (`Lemma r5` counterexamples) | [`Size3PochhammerCounterexamples.lean`](Papers/arxiv_2301_08879/Size3PochhammerCounterexamples.lean) | `r5StatedLHS`, `r5StatedRHS`, `r5_stated_counterexample`, `r5_partial_fix_counterexample` |
| Section 4 (`Lemma 4`) | [`JacobiThetaIdentities.lean`](Papers/arxiv_2301_08879/JacobiThetaIdentities.lean) | `jacobiTheta_identity_one_twoVar`, `jacobiTheta_identity_one_complex`, `jacobiTheta_identity_one`, `jacobiTheta_identity_two_complex`, `jacobiTheta_identity_two` |
| Section 5 (`Lemma sn1`, `Cor. R5(1)–(4)`) | [`QuadraticNumbers.lean`](Papers/arxiv_2301_08879/QuadraticNumbers.lean) | `lemma_sn1`, `lemma_sn1_from_corollary_r4`, `remark_sn1_shifted_theta`, `corollary_R5_triangular`, `corollary_R5_square`, `corollary_R5_pentagonal`, `corollary_R5_hexagonal` |
| Section 5 (`Cor. R5(5)–(7)`, `Remarks 1–2`) | [`PolygonalGeneratingFunctions.lean`](Papers/arxiv_2301_08879/PolygonalGeneratingFunctions.lean) | `corollary_R5_heptagonal`, `corollary_R5_octagonal`, `polygonalNumber`, `corollary_R5_rgonal`, `fivePentagonalCount`, `remark_R5_fivePentagonal_genfun`, `fivePentagonalCount_small`, `remark_R5_fivePentagonal_expansion`, `remark_R5_shifted_quadratic` |

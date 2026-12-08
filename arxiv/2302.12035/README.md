# On classical orthogonal polynomials and the Cholesky factorization of a class of Hankel matrices

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the preprint *"On classical orthogonal polynomials and the Cholesky factorization of a class of Hankel matrices"* (`arXiv:2302.12035v1`).

## Formalization Notes

During formalization of Marriaga, Vera de Salas, Latorre, and Muñoz Alcázar, *"On classical orthogonal polynomials and the Cholesky factorization of a class of Hankel matrices"* (`arXiv:2302.12035v1`), five statement discrepancies were identified and formalized with explicit counterexamples and sharp hypotheses (all declarations live under `Papers.arxiv_2302_12035.OrthogonalPolynomial`).

### 1. Normalization `μ_0 ≠ 0` in Theorem 3.2

- **Source location**: `arXiv:2302.12035v1`, Section 3, Theorem 3.2 (`main.tex` lines 261–266).
- **Note**: Theorem 3.2 states without qualification that a sequence $\{\mu_n\}_{n \geqslant 0}$ is pre-classical if and only if its moment functional $\mathbf{u}$ satisfies $D(\phi\,\mathbf{u}) = \psi\,\mathbf{u}$ for nonzero $\phi, \psi$ with $\deg \phi \leqslant 2$, $\deg \psi = 1$, and $\frac{n}{2}\phi'' + \psi' \ne 0$ for all $n \geqslant 0$. However, Definition 3.1 (`main.tex` line 238) requires $\mu_0 \ne 0$ for a pre-classical sequence, whereas the distributional Pearson equation and the three-term moment recurrence (3.1) are homogeneous in $\mathbf{u}$ and admit the zero sequence $\mu_n = 0$.
- **Counterexample (`Basic.lean`)**: `zero_seq_satisfies_pearson_not_preClassical` verifies that the identically zero sequence satisfies `IsPearsonEquation` (with $\phi(x) = 1$, $\psi(x) = x$, and $(n/2)\phi'' + \psi' = 1 \ne 0$ for all $n \ge 0$), yet is not pre-classical (`¬ IsPreClassicalSeq`) because $\mu_0 = 0$.
- **Sharp statement (`Basic.lean`)**:
  - `satisfiesMomentRecurrence_iff_pearson` proves the equivalence without `μ 0 ≠ 0` between existence of moment-recurrence parameters and the nondegenerate Pearson equation.
  - `isPreClassicalSeq_iff_pearson` proves the equivalence with `IsPreClassicalSeq μ` under the explicit assumption `μ 0 ≠ 0` (and `isClassicalSeq_iff_isClassicalFunctional_and_nondeg` recovers `μ 0 ≠ 0` automatically from quasi-definiteness in the classical case).

### 2. Positive Definiteness Criterion for Hankel Matrices

- **Source location**: `arXiv:2302.12035v1`, Section 4, remark following Definition 4.1 (`main.tex` lines 334–337).
- **Note**: The source states that for $n \geqslant 0$, if $\det G_n > 0$, then $\mathfrak{B}_n(\cdot,\cdot)$ is an inner product on $\mathbb{R}^{n+1}$. For $n \geqslant 1$, positivity of the single determinant $\det G_n$ does not imply positive definiteness of $G_n$; by Sylvester's criterion, positive definiteness holds if and only if $\det G_k > 0$ for all $0 \leqslant k \leqslant n$.
- **Counterexample (`Cholesky.lean`)**: `not_posDef_hankelMatrix_two_neg_one` constructs the `2 × 2` Hankel matrix `G₁ = -I₂` attached to the moment sequence `μ = (-1, 0, -1, 0, ...)`, showing that `(hankelMatrix (momentFunctional μ) 2).det = 1 > 0` while `G₁` is not positive definite (indeed `G₁ 0 0 = -1 < 0`).
- **Sharp statement (`Cholesky.lean`)**: `hankelMatrix_posDef_iff_det_pos` proves unconditionally that `G_n` is positive definite if and only if `0 < (hankelMatrix (momentFunctional μ) (k + 1)).det` for every `k ≤ n`.

### 3. Nonsingularity `det G_{n+1} ≠ 0` in Theorem 4.3

- **Source location**: `arXiv:2302.12035v1`, Section 4, Theorem 4.3 (`main.tex` lines 382–406).
- **Note**: Theorem 4.3 assumes only that $G_n = S_n^{-1} H_n S_n^{-\top}$ is the Cholesky factorization of $G_n$ (so $\det G_n \ne 0$) and concludes that $G_{n+1} = S_{n+1}^{-1} H_{n+1} S_{n+1}^{-\top}$ where $S_{n+1}$ and $H_{n+1}$ are nonsingular bordered factors with $h_{n+1} = \det G_{n+1} / \det G_n$. While the congruence identity $S_{n+1} G_{n+1} S_{n+1}^{\top} = \mathrm{diag}(h_0, \dots, h_n, \det G_{n+1} / \det G_n)$ holds unconditionally whenever $G_n$ has a Cholesky factorization, $h_{n+1} = 0$ and $H_{n+1}$ is singular whenever $\det G_{n+1} = 0$, so `IsCholeskyFactorization` requires $\det G_{n+1} \ne 0$.
- **Counterexample (`Basic.lean` / `Cholesky.lean`)**: At `n = 0` for the Dirac delta sequence `diracSeq` (`μ₀ = 1`, `μₖ = 0` for `k ≥ 1`), `G₀ = [1]` has the trivial Cholesky factorization `(1, ![1])`, whereas `det_hankelMat_diracSeq_eq_zero` proves `(hankelMat diracSeq 1).det = 0`, preventing `G₁` from admitting any `IsCholeskyFactorization` by `IsCholeskyFactorization.det_ne_zero` (we formalize this witness as `not_isCholeskyFactorization_diracSeq_one` in `Cholesky.lean`).
- **Sharp statement (`Cholesky.lean`)**:
  - `border_mul_eq_diagonal` proves the algebraic bordering congruence `borderLower S (sHat μ n) * G_{n+1} * (borderLower S (sHat μ n))ᵀ = Matrix.diagonal (Fin.snoc h (det G_{n+1} / det G_n))` unconditionally from any Cholesky factorization `(S, h)` of `G_n`.
  - `isCholeskyFactorization_border` proves `IsCholeskyFactorization` for `G_{n+1}` under the explicit nonsingularity assumption `(hankelMatrix (momentFunctional μ) (n + 2)).det ≠ 0`.

### 4. Normalization `σ_0 ≠ 0` in Theorem 5.4

- **Source location**: `arXiv:2302.12035v1`, Section 5, Subsection *Hahn-type characterization*, Theorem 5.4 (`main.tex` lines 958–967).
- **Note**: Theorem 5.4 states that if $\{\mu_n\}_{n \geqslant 0}$ is pre-classical satisfying (3.1), then the shifted sequence $\sigma_n = a\,\mu_{n+2} + b\,\mu_{n+1} + c\,\mu_n$ is also pre-classical. While $\{\sigma_n\}_{n \geqslant 0}$ always satisfies the shifted recurrence with $(a, b, c, d + 2a, e + b)$, a general pre-classical sequence may have $\sigma_0 = a\mu_2 + b\mu_1 + c\mu_0 = 0$, violating the $\sigma_0 \ne 0$ requirement of Definition 3.1. (When $\{\mu_n\}_{n \geqslant 0}$ is classical, $\sigma_0 = h_0^{(1)} \ne 0$ holds automatically, so Corollary 5.7 holds without change.)
- **Counterexample (`ShiftSeq.lean`)**: Using the Dirac delta sequence `diracSeq` (`μ₀ = 1`, `μₙ = 0` for `n ≥ 1`), which is shown to be pre-classical with parameters `a = 0, b = 1, c = 0, d = 1, e = 0` (`isPreClassicalSeq_diracSeq` and `satisfiesMomentRecurrence_diracSeq`), the shifted sequence `shiftSeq 0 1 0 diracSeq` is identically zero (`shiftSeq_diracSeq`) and therefore fails to be pre-classical (`not_isPreClassicalSeq_shiftSeq_diracSeq`).
- **Sharp statement (`ShiftSeq.lean`)**:
  - `satisfiesMomentRecurrence_shiftSeq` proves the moment-recurrence inheritance unconditionally for any `SatisfiesMomentRecurrence μ a b c d e`.
  - `isPreClassicalSeq_shiftSeq` proves `IsPreClassicalSeq (shiftSeq a b c μ)` under the explicit hypothesis `shiftSeq a b c μ 0 ≠ 0`.

### 5. Distributional Rodrigues Sign Factor `(-1)^k`

- **Source location**: `arXiv:2302.12035v1`, Section 5, Subsection *Rodrigues-type formula*, remark following Theorem 5.13 (`main.tex` lines 1808–1812).
- **Note**: The remark writes the distributional consequence of the Rodrigues matrix identity in Theorem 5.13 as $D^k(\phi^k\,\mathbf{u}) = \varpi_k\,P_k\,\mathbf{u}$ where $\varpi_k = k!\, h_0^{(k)} / h_k$. Because $\langle D^k \mathbf{v}, p \rangle = (-1)^k \langle \mathbf{v}, p^{(k)} \rangle$ (`main.tex` line 158), passing from the matrix identity $N_{n+k}^{\top} \cdots N_{n+1}^{\top} G_n^{(k)} \bar{s}_{n,0} = \varpi_k\,G_{n+k}\,\bar{s}_{n+k,k}$ to distributional derivatives introduces a sign factor $(-1)^k$: the exact distributional identity is $D^k(\phi^k\,\mathbf{u}) = ((-1)^k\,\varpi_k)\,P_k\,\mathbf{u}$ (consistent at $k = 1$ with line 1794 and line 1806, where $\psi = -\varpi_1 P_1$ gives $D(\phi\,\mathbf{u}) = \psi\,\mathbf{u}$).
- **Counterexample (`Rodrigues.lean`)**: `distDeriv_chebyshevUSeq_one_ne_pos_three` checks the second-kind Chebyshev classical moment functional (`a = -1, b = 0, c = 1, d = -3, e = 0`) at `k = 1`, proving that `ϖ₁ = 3`, `distDeriv (mulLeft φ u) = (-ϖ₁) • mulLeft (choleskyPoly chebyshevUSeq 1) u`, and `distDeriv (mulLeft φ u) ≠ ϖ₁ • mulLeft (choleskyPoly chebyshevUSeq 1) u`.
- **Sharp statement (`Rodrigues.lean`)**: `distDeriv_iterate_mulLeft_pow_of_momentRecurrence` proves `distDeriv^[k] (mulLeft (φ ^ k) u) = ((-1)^k * ϖ_k) • mulLeft (choleskyPoly μ k) u`, and `distDeriv_iterate_mulLeft_pow_of_isClassicalFunctional` / `isClassicalFunctional_iff_rodrigues_poly` carry the exact signed nonzero scalar sequence.

## Source & Attribution

- **Title**: On classical orthogonal polynomials and the Cholesky factorization of a class of Hankel matrices
- **Authors**: Misael E. Marriaga, Guillermo Vera de Salas, Marta Latorre, Rubén Muñoz Alcázar
- **Copyright**: Copyright © 2023 Misael E. Marriaga, Guillermo Vera de Salas, Marta Latorre, and Rubén Muñoz Alcázar (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2302.12035](https://arxiv.org/abs/2302.12035) (`arXiv:2302.12035v1`, 2023-02-23)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) ([Legal Code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this formalization are provided as-is without warranties of any kind; see Section 5 of the [CC BY 4.0 Legal Code](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications & Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2302_12035/` and `Papers/arxiv_2302_12035/`, together with this `README.md`, are an AI-generated formalization adapted from the source preprint. Mathematical definitions, theorems, and proofs have been translated into Lean 4, and five statement discrepancies found during formalization are documented with explicit counterexamples and sharp hypotheses in `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all formal definitions, theorems, propositions, lemmas, corollaries, and examples across Sections 1–5 of `main.tex` (`arXiv:2302.12035v1`), verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Arrowhead inverse eigenvalue theorem (Section 1)**: real symmetric bordered-diagonal matrix realizations for arbitrary strictly interlacing spectra, proved via characteristic polynomials over `RatFunc ℝ`.
- **Moment functionals, Pearson equations, and classical sequences (Sections 2–3)**: real linear functionals on `ℝ[X]`, positive-definite and quasi-definite functionals, monic orthogonal polynomial sequences (MOPS), distributional derivatives, second-order moment recurrences, and the six-way classical characterization (Theorem 2.2) together with higher-order derivative MOPS (Theorem 2.3). (Section 2's expository paragraphs summarizing classical integral weight representations for Hermite, Laguerre, Jacobi, and Bessel functionals are narrative background without formal theorems in the preprint.)
- **Symmetric Cholesky (`LDLᵀ`) factorizations of Hankel matrices (Section 4)**: existence, uniqueness, orthogonality of columns of `S_nᵀ`, recursive bordering via Cramer's rule, Sylvester's positive-definiteness criterion, and the formal determinant representation of monic orthogonal polynomials.
- **Matrix and polynomial characterizations of classical sequences (Section 5)**: Bochner operator matrices `D_n = R_nᵀ N_n` and self-adjointness, Hahn-type orthogonal bases for shifted sequences `σ` and `σ^{(k)}`, first structure relation via `Φ_n`, second structure relation via banded unit-upper-triangular matrices `U_n` with explicit Pearson polynomial recovery, and Rodrigues-type matrix and distributional formulas.

Non-vacuity witnesses are verified on the concrete second-kind Chebyshev moment sequence (`chebyshevUSeq`, satisfying `a = -1, b = 0, c = 1, d = -3, e = 0`), the pre-classical non-classical Dirac delta sequence (`diracSeq`), and a `3 × 3` arrowhead spectrum instance (`exists_arrowheadMatrix_fin_three`).

## Module Structure

| Module | Paper Section(s) | Key Declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2302_12035/](Papers/arxiv_2302_12035/) | Root module | Re-exports all nine submodules |
| [Interlacing.lean](Papers/arxiv_2302_12035/Interlacing.lean) | Sec. 1 (Theorem 1.1) | `arrowheadMatrix`, `charpoly_arrowheadMatrix`, `exists_arrowheadMatrix_eigenvalues_eq` |
| [Basic.lean](Papers/arxiv_2302_12035/Basic.lean) | Sec. 2–3 (Theorem 3.2) | `IsPositiveDefinite`, `IsMonicOrthogonalFamily`, `mulLeft`, `distDeriv`, `IsPearsonEquation`, `IsClassicalFunctional`, `SatisfiesMomentRecurrence`, `IsPreClassicalSeq`, `IsClassicalSeq`, `satisfiesMomentRecurrence_iff_pearson`, `isPreClassicalSeq_iff_pearson`, `chebyshevUSeq`, `diracSeq` |
| [Cholesky.lean](Papers/arxiv_2302_12035/Cholesky.lean) | Sec. 4 (Theorem 4.2, Theorem 4.3) | `IsCholeskyFactorization`, `choleskyS`, `choleskyDiag`, `sCol`, `sHat_eq_adjugate_div_det`, `border_mul_eq_diagonal`, `isCholeskyFactorization_border`, `isCholeskyFactorization_choleskyS`, `hankelMatrix_posDef_iff_det_pos`, `choleskyPoly`, `choleskyPoly_succ_eq_det` |
| [ShiftSeq.lean](Papers/arxiv_2302_12035/ShiftSeq.lean) | Sec. 5 (Theorem 5.4, Lemma 5.10) | `shiftSeq`, `iterShiftSeq`, `satisfiesMomentRecurrence_shiftSeq`, `isPreClassicalSeq_shiftSeq`, `matrixPhi`, `hankelMat_shiftSeq_mulVec_snoc_snoc` |
| [Bochner.lean](Papers/arxiv_2302_12035/Bochner.lean) | Sec. 5 (Definition 5.1, eq. (5.1), Theorem 5.2, Theorem 5.3) | `matrixR`, `matrixN`, `matrixD`, `bochnerOp`, `IsPearsonEquation.nondeg_of_isQuasiDefinite`, `hankelForm_matrixD_comm`, `transpose_matrixD_mul_hankelMat`, `isClassicalSeq_iff_matrixD_eigenvectors` |
| [Hahn.lean](Papers/arxiv_2302_12035/Hahn.lean) | Sec. 2 (Theorem 2.3), Sec. 5 (Proposition 5.5, Theorem 5.6, Corollary 5.7, Theorem 5.8, Corollary 5.9) | `matrixN_transpose_mul_hankelMat_shiftSeq_mul_matrixN`, `sColShift`, `choleskySShift`, `choleskyDiagShift`, `isCholeskyFactorization_shiftSeq`, `isClassicalSeq_shiftSeq`, `isClassicalSeq_iff_sColShift_orthogonal`, `iterSColShift`, `isClassicalSeq_iterShiftSeq`, `isMonicOrthogonalFamily_iterDeriv_and_isClassicalFunctional` |
| [StructureRelations.lean](Papers/arxiv_2302_12035/StructureRelations.lean) | Sec. 5 (Theorem 5.11, Theorem 5.12) | `firstStructure_poly_of_isClassicalSeq`, `isClassicalSeq_iff_firstStructure_matrix`, `isClassicalFunctional_iff_firstStructure_poly`, `structureU`, `isPearsonEquation_of_secondStructure_matrix`, `isClassicalSeq_iff_secondStructure_matrix`, `isClassicalFunctional_iff_secondStructure_poly` |
| [Rodrigues.lean](Papers/arxiv_2302_12035/Rodrigues.lean) | Sec. 5 (Theorem 5.13) | `iterMatrixNTransposeMul`, `iterMatrixNMul`, `rodrigues_matrix_of_isClassicalSeq`, `isClassicalSeq_iff_rodrigues_matrix`, `distDeriv_iterate_mulLeft_pow_of_momentRecurrence`, `isClassicalFunctional_iff_rodrigues_poly` |
| [ClassicalChar.lean](Papers/arxiv_2302_12035/ClassicalChar.lean) | Sec. 2 (Theorem 2.2), Sec. 5 synthesis | `isClassicalFunctional_iff_bochner_poly`, `isClassicalFunctional_iff_hahn_poly`, `classicalFunctional_tfae`, `classicalSeq_tfae`, `classicalFunctional_tfae_chebyshevU_witness` |

## Verification

Scoped build, linter, module-system, and axiom checks for the entire formalization:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2302_12035
lake exe axioms --module Papers.arxiv_2302_12035
```

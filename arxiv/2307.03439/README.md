# Zig-Zag-Matrix Algebras and Solvable Quasi-Hermitian Quantum Models

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Miloslav Znojil, *Zig-zag-matrix algebras and solvable quasi-Hermitian
quantum models* (`arXiv:2307.03439v1`).

## Formalization Notes

The notes below record three mathematical discrepancies identified while formalizing
`arXiv:2307.03439v1` (Miloslav Znojil, *"Zig-zag-matrix algebras and solvable quasi-Hermitian
quantum models"*, `main.tex`), together with the corresponding
Lean 4 counterexamples in `Papers.arxiv_2307_03439.Errata` and amended statements in
`Papers.arxiv_2307_03439.Eigenvectors` and `Papers.arxiv_2307_03439.MetricTheory`.

### 1. Alternating Sign in Unit-Diagonal Off-Diagonal Parameters $q_k$ (Section 2, Lemma 2, Eq. (12); Section 3, Lemma 3, Eq. (17); and Theorem 4)

- **Location in `arXiv:2307.03439v1`**:
  - Section 2, Lemma 2, Equation (12), line 557.
  - Section 3, Lemma 3, Equation (17), line 633.
  - Section 3, Theorem 4, lines 656–710 (using $q_k$ from Equation (17)).
- **Observation**:
  1. In Lemma 1 (Equations (9)–(10)), the off-diagonal parameters $y_k$ are
     defined only for even 1-based indices $k = 2, 4, \dots$, where renormalizing the columns of
     $H^{(ZZM)}(\vec{x}, \vec{y})$ to unit diagonal yields $q_k = -c_k / (a_k - a_{k+1})$. For
     odd 1-based indices $k = 1, 3, \dots$, however, the column renormalization factor is
     $\varrho_k = 1 / x_k = +c_k / (a_k - a_{k+1})$, so $q_k = y_k \varrho_k = +c_k / (a_k - a_{k+1})$
     has the opposite sign. Equation (12) writes $q_k = -c_k / (a_k - a_{k+1})$ for all
     $k = 1, \dots, M-1$, which fails the eigenvector equation $H^{(ZZM)}(\vec{a}, \vec{c})
     |\widetilde{\psi}_n\rangle = a_n |\widetilde{\psi}_n\rangle$ whenever $k$ is odd and
     $c_k \neq 0$ (already at $M = 2$, $k = 1$).
  2. Similarly, for the transposed matrix $H^T = H^{(TZZM)}(\vec{a}, \vec{c})$ in Lemma 3,
     the unit-diagonal eigenvector matrix $W = H^{(TZZM)}(\vec{1}, \vec{q})$
     satisfies $H^T W = W\,\mathrm{diag}(\vec{a})$ if and only if
     $q_k^{(T)} = (-1)^k c_k / (a_k - a_{k+1})$ in 1-based indexing (i.e., $-c_k / (a_k - a_{k+1})$
     for odd $k$ and $+c_k / (a_k - a_{k+1})$ for even $k$). Equation (17)
     writes $q_k = -c_k / (a_k - a_{k+1})$ for all $k$, which fails at even $k$ (already at
     $M = 3$, $k = 2$) and consequently causes $\Theta$ in Theorem 4 to fail
     the quasi-Hermiticity intertwining relation $H^T \Theta = \Theta H$ at $M = 3$.
- **Formalization & Counterexamples**:
  - `Papers.arxiv_2307_03439.errata_lemma2_sign_counterexample` proves that for $M = 2$,
    $\vec{a} = (1, 2)$, and $\vec{c} = (1)$, the unalternating choice $q_1 = -c_1 / (a_1 - a_2) = 1$
    yields $(H |\widetilde{\psi}_1\rangle)_2 = 3 \neq 1 = a_1 |\widetilde{\psi}_1\rangle_2$.
  - `Papers.arxiv_2307_03439.errata_lemma3_sign_counterexample` proves that for $M = 3$,
    $\vec{a} = (1, 2, 3)$, and $\vec{c} = (1, 1)$, the unalternating choice $q_1 = 1, q_2 = 1$
    yields $(H^T |\psi_2\rangle\!\rangle)_3 = 4 \neq 2 = a_2 |\psi_2\rangle\!\rangle_3$.
  - `Papers.arxiv_2307_03439.errata_theorem4_sign_counterexample` proves that for $M = 3$,
    $\vec{a} = (1, 2, 3)$, $\vec{c} = (1, 1)$, and positive metric weights $\vec{\kappa}^2 = (1, 1, 1)$,
    the unalternating choice yields $(H^T \Theta)_{1, 3} = 2 \neq 4 = (\Theta H)_{1, 3}$, so
    $H$ is not $\Theta$-quasi-Hermitian.
  - `Papers.arxiv_2307_03439.zzEigenParam` ($q_k = (-1)^{k-1} c_k / (a_k - a_{k+1})$ in 1-based
    indexing) and `Papers.arxiv_2307_03439.tzzEigenParam`
    ($q_k^{(T)} = (-1)^k c_k / (a_k - a_{k+1})$ in 1-based indexing) give the repaired parameters,
    proved unique in `zzEigenParam_eq_of_mul_diagonal` and `tzzEigenParam_eq_of_mul_diagonal` and
    used throughout `Eigenvectors` and `MetricTheory`.

### 2. Spectral Non-Degeneracy Hypotheses (Section 2, Lemmas 1–2; Section 3, Lemma 3 and Theorem 4)

- **Location in `arXiv:2307.03439v1`**:
  - Section 2, Lemma 1, lines 477–509 (Equation (10)), and Lemma 2, lines 538–559.
  - Section 3, Lemma 3, lines 617–636, and Theorem 4, lines 656–710.
- **Observation**:
  1. While Lemma 1 explicitly assumes $c_j \neq 0$ for odd $j$ and Appendix A Lemma 8 explicitly
     assumes $a_j \neq 0$, the statements of Lemma 1 (for even $k$, where Equation (10) divides by
     $a_k - a_{k+1}$), Lemma 2, Lemma 3, and Theorem 4 omit the adjacent spectral distinctness
     hypothesis $a_k \neq a_{k+1}$. In infinite dimension ($M = \infty$), when $a_2 = a_3 = 1$
     (0-based `a 1 = a 2 = 1`) and $c_j = 1$ for all $j$, the denominator $a_2 - a_3$ in Equation (10)
     vanishes and no normalized zig-zag matrix $H^{(ZZM)}(\vec{x}, \vec{y})$ solves
     $H Q = Q\,\mathrm{diag}(\vec{a})$. In finite dimension ($M \ge 2$), when $a_k = a_{k+1}$ and
     $c_k \neq 0$, the denominator $a_k - a_{k+1}$ vanishes and $H^{(ZZM)}(\vec{a}, \vec{c})$ has a
     nontrivial $2 \times 2$ Jordan block, admitting neither a unit-diagonal eigenvector matrix
     nor any positive-definite quasi-Hermitian metric $\Theta$.
  2. Theorem 4 states that *every* metric $\Theta$ guaranteeing the quasi-Hermiticity $H^\dagger \Theta
     = \Theta H$ of $H^{(ZZM)}(\vec{a}, \vec{c})$ can be written in the three-component form
     $\Theta = \Theta^{(\mathrm{diag})} + \Theta^{(\mathrm{tridiag})} + \Theta^{(\mathrm{pentadiag})}$.
     Even when adjacent diagonal entries are distinct ($a_k \neq a_{k+1}$ for all $k$), if two
     non-adjacent diagonal entries coincide ($a_i = a_j$ with $|i - j| \ge 2$), the centralizer of
     $\mathrm{diag}(\vec{a})$ contains non-diagonal positive-definite matrices, so the admissible
     metrics $\Theta$ form a strictly larger family than the $M$-parameter three-component form.
     Pairwise distinctness $a_i \neq a_j$ ($i \neq j$, i.e., `Function.Injective a`) is the exact
     sharp condition for every intertwining metric to belong to the three-component family.
- **Formalization & Counterexamples**:
  - `Papers.arxiv_2307_03439.errata_lemma1_degenerate_counterexample` proves that for $M = \infty$
    with `a = degenerateInfDiag` ($a_2 = a_3 = 1$, i.e., 0-based `a 1 = a 2 = 1`) and $c_j = 1$
    for all $j$ (so $c_j \neq 0$ at all odd 1-based $j$), `infSolutionColFinite a c` fails
    $H Q = Q\,\mathrm{diag}(\vec{a})$ at entry $(1, 2)$ ($-2 \neq 0$), and no normalized zig-zag
    matrix $H^{(ZZM)}(\vec{x}, \vec{y})$ ($x_{2m} = 1$, $y_{2m-1} = 1$) satisfies the intertwining
    equation.
  - `Papers.arxiv_2307_03439.errata_lemma2_degenerate_no_unit_diag_eigenvector` proves that for
    $M = 2$, $\vec{a} = (1, 1)$, and $\vec{c} = (1)$, $H = H^{(ZZM)}(\vec{a}, \vec{c})$ admits no
    unit-diagonal zig-zag eigenvector matrix and is not quasi-Hermitian with respect to any metric
    $\Theta$.
  - `Papers.arxiv_2307_03439.errata_theorem4_degenerate_completeness_counterexample` proves that
    for $M = 3$, $\vec{a} = (1, 2, 1)$ (where $a_1 \neq a_2$ and $a_2 \neq a_3$, yet $a_1 = a_3$),
    and $\vec{c} = (0, 0)$, the positive-definite matrix `degenerateOffDiagMetric` (with diagonal
    $(2, 2, 2)$ and $(1, 3) = (3, 1) = 1$) makes $H$ quasi-Hermitian (`H.IsQuasiHermitianWith
    degenerateOffDiagMetric`) yet cannot equal $\Theta^{(diag)} + \Theta^{(tridiag)} +
    \Theta^{(pentadiag)}$ for any choice of parameters.
  - In `Eigenvectors` and `MetricTheory`, adjacent distinctness $a_k \neq a_{k+1}$ is stated
    explicitly for the eigenvector constructions (`∀ k, Odd k → a k ≠ a (k + 1)` in 0-based
    indexing for Lemma 1, and `∀ k, a k ≠ a (k + 1)` for Lemmas 2–3) and the sufficiency direction
    of Theorem 4 (`zigZagMatrix_isQuasiHermitianWith`), while pairwise distinctness
    `Function.Injective a` is stated explicitly for the completeness theorems
    (`eq_metricTheta_of_intertwining`, `eq_metricTheta_of_isQuasiHermitianWith`, and
    `eq_infMetricThetaRcfMatrix_of_intertwining`).

### 3. Odd-$M$ Breakdown of Formal Zero-Truncation of Lemma 1 (Section 2, lines 517–523)

- **Location in `arXiv:2307.03439v1`**:
  - Section 2, prose following Lemma 1, lines 517–523.
- **Observation**:
  - Following Lemma 1 (Equations (7)–(10)), the text states that to truncate
    the infinite-$M$ solution matrix $Q_{\mathrm{solution}} = H^{(ZZM)}(\vec{x}, \vec{y})$ to any
    finite $M < \infty$, *"it proves sufficient to set, formally, $a_{M+1} = a_{M+2} = \ldots = 0$
    and $c_M = c_{M+1} = \ldots = 0$."*
  - When $M$ is **even**, $M$ is an even 1-based index, so setting $c_M = 0$ preserves Lemma 1's
    non-vanishing assumption $c_j \neq 0$ at all odd 1-based $j$, avoids division by zero in
    Equations (9)–(10), and yields $M$ nonzero eigenvector columns.
  - When $M$ is **odd** (already at $M = 1$ or $M = 3$), $M$ is an **odd** 1-based index, so
    setting $c_M = 0$ violates Lemma 1's odd-$j$ non-vanishing hypothesis and divides by $c_M = 0$
    in $x_M = (a_M - a_{M+1}) / c_M$ (Equation (9)) and (for $M \ge 3$)
    $y_{M-1} = -\frac{(a_M - a_{M+1}) c_{M-1}}{(a_{M-1} - a_M) c_M}$ (Equation (10)). Under
    totalized division (`x / 0 = 0`), the $M$-th column $|\psi_M\rangle$ collapses identically to
    the zero vector `0` rather than an eigenstate, and the truncated matrix fails to be invertible.
    (As noted in lines 524–535, Lemma 2 resolves this singularity via unit-diagonal
    renormalization, which works for every $M \in \mathbb{N}$.)
- **Formalization & Counterexamples**:
  - `Papers.arxiv_2307_03439.errata_lemma1_odd_truncation_counterexample` proves that for odd
    $M = 3$, $\vec{a} = (1, 2, 3)$, and $\vec{c} = (1, 1)$ (where all finite-$M$ non-vanishing and
    adjacent-distinctness hypotheses hold), formal zero-extension sets $c_3 = 0$
    (`errata_lemma1_odd_truncation_conditions`), collapses the third column of
    `truncSolutionMatrix a c` identically to `0`, and makes `truncSolutionMatrix a c` non-invertible.
  - In `Eigenvectors`, `zigZagMatrix_mul_truncSolutionMatrix`,
    `zigZagMatrix_mulVec_truncSolutionMatrix_col`, and `truncSolutionMatrix_col_nonzero_of_even`
    state `Even M` explicitly so every division has a provably nonzero denominator and all $M$
    columns are nonzero eigenvectors (while `truncSolutionMatrix_col_nonzero_of_lt` covers the
    first $M - 1$ columns for odd $M$).

## Source & Attribution

- **Title**: *Zig-zag-matrix algebras and solvable quasi-Hermitian quantum models*
- **Author(s)**: Miloslav Znojil
- **Copyright**: Copyright © 2023 Miloslav Znojil (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03439 (`arXiv:2307.03439v1`); DOI: https://doi.org/10.1088/1751-8121/ace8d5; J. Phys. A: Math. Theor. 56 (2023) 335301 (10pp)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, lemmas, corollaries, algebraic identities, and theorems in `arXiv:2307.03439v1`
(`main.tex`) are proved in Lean 4 using standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms, covering both finite
$M \times M$ matrices (`Matrix (Fin M) (Fin M) R` for arbitrary $M \in \mathbb{N}$) and infinite
$\infty \times \infty$ matrices (`Matrix.RcfMatrix ℕ R` and `Matrix.ColFinite ℕ R` acting on
finitely supported sequences `ℕ →₀ R`):

1. **Zig-zag and transposed zig-zag matrices (Section 2, Section 3, and Appendix A)**:
   formalization of the sparse tridiagonal zig-zag family $H^{(ZZM)}(\vec{a}, \vec{c})$ (Eq. (5))
   and its transpose $H^{(TZZM)}(\vec{a}, \vec{c}) = (H^{(ZZM)}(\vec{a}, \vec{c}))^T$ (Eq. (15)),
   together with row-and-column-finite embeddings on $\mathbb{N}$ and the three-component
   pentadiagonal metric decomposition
   $\Theta = \Theta^{(\mathrm{diag})} + \Theta^{(\mathrm{tridiag})} + \Theta^{(\mathrm{pentadiag})}$
   (Theorem 4, Eqs. (18)–(23)).
2. **Zig-zag matrix algebra and spectral structure (Appendix A)**:
   - Closed-form determinant $\det H^{(ZZM)}(\vec{a}, \vec{c}) = \prod_{j=1}^M a_j$, secular
     determinant $\det(H^{(ZZM)}(\vec{a}, \vec{c}) - E I) = \prod_{j=1}^M (a_j - E)$,
     characteristic polynomial, and algebraic spectrum $\sigma(H^{(ZZM)}(\vec{a}, \vec{c})) =
     \{a_j\}$ in both finite and infinite dimensions (Appendix A, Lemma 5).
   - Closure and closed-form off-diagonal formulas under matrix multiplication (Appendix A,
     Lemma 6, Eqs. (24)–(27)) and natural/positive integer powers (Corollary 7).
   - Invertibility criterion ($a_j \neq 0$ for all $j$), closed-form inverse $b_j = a_j^{-1}$,
     $d_k = -c_k / (a_k a_{k+1})$, and closure under negative integer powers (Appendix A, Lemma 8,
     Eq. (28)), together with the diagonal-conjugation and fraction-free negative-power identities
     (Eqs. (29)–(30)).
3. **Closed-form bound-state and ketket eigenvectors (Sections 2 and 3)**:
   - Infinite-dimensional matrix of solutions $Q_{\mathrm{solution}} = H^{(ZZM)}(\vec{x}, \vec{y})$
     with $x_2 = x_4 = \dots = 1$ and $y_1 = y_3 = \dots = 1$ (Section 2, Lemma 1, Eqs. (6)–(10))
     and its finite-$M$ zero-truncation for even $M$ (see `## Formalization Notes` for the odd-$M$
     singularity at $c_M = 0$).
   - Unit-diagonal eigenvector matrices $H^{(ZZM)}(\vec{1}, \vec{q})$ for $H^{(ZZM)}(\vec{a}, \vec{c})$
     (Section 2, Lemma 2, Eqs. (11)–(12)) and $H^{(TZZM)}(\vec{1}, \vec{q}^{(T)})$
     for $H^{(TZZM)}(\vec{a}, \vec{c})$ (Section 3, Lemma 3, Eqs. (16)–(17)), incorporating the
     repaired parity-alternating signs (see `## Formalization Notes`), uniqueness of the
     off-diagonal parameters, and similarity diagonalizability (`Matrix.IsDiagonalizable`).
4. **Closed-form pentadiagonal physical metrics and Dyson maps (Sections 1 and 3)**:
   - Ketket outer-product factorization
     $\Theta = \sum_{n=1}^M |\psi_n\rangle\!\rangle \kappa_n^2 \langle\!\langle \psi_n | =
     W\,\mathrm{diag}(\vec{\kappa}^2)\,W^T$ (Eq. (14)), Hermiticity, closed-form
     inversion, positive definiteness over $\mathbb{R}$ and $\mathbb{C}$ (and positive-definite
     quadratic form on $\mathbb{N} \to_0 \mathbb{R}$), and quasi-Hermiticity
     $H^\dagger \Theta = \Theta H$ (`Matrix.IsQuasiHermitianWith`, `Matrix.IsQuasiHermitian`)
     of zig-zag Hamiltonians (Section 3, Theorem 4, Eqs. (18)–(23)).
   - Uniqueness and completeness of the three-component metric family among all intertwining
     matrices (and all positive-definite quasi-Hermitian metrics) when the diagonal spectrum
     $\vec{a}$ is pairwise distinct (`Function.Injective a`), in both finite and infinite
     dimensions.
   - Explicit Dyson map factorization $\Theta = \Omega^\dagger \Omega$, similarity transformation to
     the Hermitian diagonal partner $\mathfrak{h} = \Omega H \Omega^{-1} = \mathrm{diag}(\vec{a})$
     (Section 1, Eqs. (1)–(3)), orthogonal/unitary gauge freedom $\Omega \mapsto \mathcal{U}\Omega$,
     and concrete non-Hermitian finite and infinite witnesses.

## Module Overview

| Source section / result | Module | Key declarations |
|:--- |:--- |:--- |
| Section 2 (Eq. (5)), Section 3 (Eq. (15); Theorem 4, Eqs. (18)–(23)), Appendix A | `Papers/arxiv_2307_03439/Defs.lean` | `zigZagMatrix`, `transZigZagMatrix`, `IsZigZagMatrix`, `IsTransZigZagMatrix`, `infZigZagMatrix`, `infZigZagRcfMatrix`, `infZigZagColFinite`, `thetaDiag`, `thetaTridiag`, `thetaPentadiag`, `metricTheta`, `infMetricTheta` |
| Appendix A (Lemma 5, Lemma 6, Corollary 7, Lemma 8, Eqs. (24)–(30)) | `Papers/arxiv_2307_03439/ZigZagAlgebra.lean` | `det_zigZagMatrix`, `det_zigZagMatrix_sub_scalar`, `charpoly_zigZagMatrix`, `spectrum_zigZagMatrix`, `spectrum_infZigZagColFinite`, `zigZagMatrix_mul`, `infZigZagColFinite_mul`, `isZigZagMatrix_pow`, `zigZagMatrix_pow`, `zigZagInv`, `isUnit_zigZagMatrix_iff`, `zigZagMatrix_inv`, `zigZagMatrix_diag_mul_inv_mul_diag`, `zigZagMatrix_diag_sq_mul_inv_sq_mul_diag_sq` |
| Section 2 (Lemma 1, Lemma 2) and Section 3 (Lemma 3, Eqs. (16)–(17)) | `Papers/arxiv_2307_03439/Eigenvectors.lean` | `infEigenDiagX`, `infEigenOffDiagY`, `infSolutionMatrix`, `infSolutionColFinite`, `infZigZagColFinite_mul_infSolutionColFinite`, `truncSolutionMatrix`, `zzEigenParam`, `zzEigenMatrix`, `zigZagMatrix_mul_zzEigenMatrix`, `isDiagonalizable_zigZagMatrix`, `tzzEigenParam`, `tzzEigenMatrix`, `transZigZagMatrix_mul_tzzEigenMatrix`, `isDiagonalizable_transZigZagMatrix` |
| Section 1 (Eqs. (1)–(3)) and Section 3 (Eq. (14), Theorem 4) | `Papers/arxiv_2307_03439/MetricTheory.lean` | `metricTheta_eq_mul_diagonal_mul_transpose`, `metricThetaInv`, `isUnit_metricTheta`, `metricTheta_posDef`, `metricTheta_complex_posDef`, `infMetricTheta_quadratic_pos`, `transZigZagMatrix_mul_metricTheta`, `zigZagMatrix_isQuasiHermitianWith`, `zigZagMatrix_complex_isQuasiHermitianWith`, `eq_metricTheta_of_intertwining`, `eq_metricTheta_of_isQuasiHermitianWith`, `dysonMap`, `dysonMap_transpose_mul_self`, `dysonMap_conj_zigZagMatrix`, `dysonMap_unitary_gauge` |
| Counterexamples for `arXiv:2307.03439v1` statement discrepancies | `Papers/arxiv_2307_03439/Errata.lean` | `paperUnalternatingParam`, `errata_lemma2_sign_counterexample`, `errata_lemma3_sign_counterexample`, `errata_theorem4_sign_counterexample`, `degenerateInfDiag`, `errata_lemma1_degenerate_counterexample`, `errata_lemma1_odd_truncation_counterexample`, `errata_lemma2_degenerate_no_unit_diag_eigenvector`, `errata_theorem4_degenerate_completeness_counterexample` |
| Umbrella export | `Papers/arxiv_2307_03439/` | Re-exports all paper modules under `Papers.arxiv_2307_03439` |

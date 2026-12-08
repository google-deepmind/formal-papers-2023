# Random Generator of Orthogonal Matrices in Finite Fields (`arXiv:2305.08167v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, constructive proofs, filter-bank reconstruction
results, and finite-field examples from Lasha Ephremidze and Ilya Spitkovsky, *Random Generator of
Orthogonal Matrices in Finite Fields* (`arXiv:2305.08167v1`), organized inside the namespace
`Papers.arxiv_2305_08167`.

## Formalization Notes

The items below document three statement discrepancies observed when formalizing Lasha Ephremidze
and Ilya Spitkovsky, *Random Generator of Orthogonal Matrices in Finite Fields*
(`arXiv:2305.08167v1`), together with compiling counterexamples on finite fields in
[`ErrataCounterexamples.lean`](Papers/arxiv_2305_08167/ErrataCounterexamples.lean) and the corresponding amended statements.

### 1. Theorem 1 Non-Singularity Matrix ($\Delta^{(1)}$ vs. Section 3 $\Delta^{(3)}$)

- **Source location**: `document.tex` (`arXiv:2305.08167v1`),
  Section 1 (Theorem 1, Eq. (2) and the unnumbered display for $\Delta$, lines 153–166) and
  Section 3 (Eqs. (18) and (20), lines 307–317 and 332–336).
- **Note**: Theorem 1 defines $\Gamma_i$ (`hankelFull`) with nonzero first row
  $(0, \gamma_{i1}, \dots, \gamma_{iN})$ and sets $\Delta^{(1)} = \sum_{i=1}^{n-1} (\Gamma_i^{(1)})^2 + I_{N+1}$,
  whereas Section 3 replaces the top row of $\Gamma_i$ (`hankelSec3`) by zeros, introduces the
  matrix $D$ with first row $(1, 1, \dots, 1)$ and diagonal entries $1$ on the remaining rows, and sets
  $\Delta^{(3)} = \sum_{i=1}^{n-1} (D^{-1} \Gamma_i^{(3)})^2 + I_{N+1}$. Section 3 remarks that the
  difference in $\Gamma_i$ is immaterial (line 317) and that the condition $\det \Delta \neq 0$ in
  Theorem 1 is an equivalent form of $\det \Delta^{(3)} \neq 0$ (line 336). Over finite fields,
  neither invertibility condition implies the other.
- **Counterexample**: [`errata_deltaThm1_vs_deltaSec3`](Papers/arxiv_2305_08167/ErrataCounterexamples.lean) over $\mathbb{Z}_5$
  with $n = 2$, $N = 2$:
  - For $\gamma_1 = (1, 1)$, $\det \Delta^{(1)} = 3 \neq 0$ in $\mathbb{Z}_5$, yet
    $\det \Delta^{(3)} = 0$, the Section 3 system in Eqs. (14) and (16) has no column
    solutions, and no polynomial matrix $U \in (\mathcal{P}^+_2)^{2 \times 2}$ satisfies the Section 1
    conditions together with paraunitarity and $\det U(t) = t^2$.
  - Conversely, for $\gamma_2 = (2, 1)$, $\det \Delta^{(1)} = 0$ in $\mathbb{Z}_5$, while
    $\det \Delta^{(3)} = 3 \neq 0$, so the Section 3 construction succeeds.
- **Formalized statement**: [`sec3MatrixPoly_theorem`](Papers/arxiv_2305_08167/SystemReduction.lean) and
  [`sec3MatrixPoly_theorem_field`](Papers/arxiv_2305_08167/SystemReduction.lean) use `IsUnit (deltaSec3 γ).det` (respectively
  `(deltaSec3 γ).det ≠ 0`), and [`exists_solvesS1WithEval_iff_det_deltaSec3_ne_zero`](Papers/arxiv_2305_08167/SystemReduction.lean)
  establishes that `(deltaSec3 γ).det ≠ 0` is both necessary and sufficient for solvability of
  Eqs. (14) and (16) over any field.

### 2. Uniqueness Conditions in Theorem 1

- **Source location**: `document.tex` (`arXiv:2305.08167v1`),
  Section 1 (Theorem 1 and Eq. (4), lines 165–182).
- **Note**: Theorem 1 asserts existence and uniqueness of $U \in (\mathcal{P}^+_N)^{n \times n}$
  satisfying $G(t)\operatorname{diag}(1, \dots, 1, t^{-N})U(t) \in (\mathcal{P}^+)^{n \times n}$ and
  $U(1) = I_n$, stating paraunitarity $U(t)\widetilde{U}(t) = I_n$ afterwards ("Furthermore...")
  and $\det U(t) = t^N$ only in Section 4 (Eq. (22)). Without requiring both paraunitarity
  and $\det U(t) = t^N$ (or equivalently that $U$ arises from solutions to Eq. (14)), $U$ is not
  uniquely determined.
- **Counterexample**: [`errata_thm1_nonuniqueness_without_paraunitary`](Papers/arxiv_2305_08167/ErrataCounterexamples.lean)
  over $\mathbb{Z}_3$ with $n = 2$, $N = 1$, and $\gamma = 0$ (where $\det \Delta^{(3)} = 1 \neq 0$
  and the Section 3 solution is $U_1 = \operatorname{diag}(1, t)$):
  - $U_2 = \begin{pmatrix} t & 1 - t \\ 0 & t \end{pmatrix}$ belongs to $(\mathcal{P}^+_1)^{2\times 2}$,
    satisfies $G(t)\operatorname{diag}(1, t^{-1})U_2(t) \in (\mathcal{P}^+)^{2\times 2}$ and
    $U_2(1) = I_2$, yet $U_2 \neq U_1$ (and $U_2$ is not paraunitary).
  - $U_3 = \operatorname{diag}(t, t)$ satisfies all of the above conditions **and** is paraunitary,
    yet $U_3 \neq U_1$ because $\det U_3(t) = t^2 \neq t$.
- **Formalized statement**: [`unique_of_poly_criterion`](Papers/arxiv_2305_08167/SystemReduction.lean) and
  [`sec3MatrixPoly_theorem`](Papers/arxiv_2305_08167/SystemReduction.lean) include `IsParaunitary U` and
  `U.det = LaurentPolynomial.T (N : ℤ)` in the uniqueness specification (equivalently,
  [`matFromCols_eq_of_solvesS1WithEval`](Papers/arxiv_2305_08167/SystemReduction.lean) establishes uniqueness among matrices
  built from Eqs. (14) and (16) solutions).

### 3. Omitted Hypotheses in the Section 4 Converse

- **Source location**: `document.tex` (`arXiv:2305.08167v1`),
  Section 4 (Eqs. (21) and (23), lines 346–358).
- **Note**: The converse claim after Eq. (21) states that if
  $U(t) = \sum_{k=0}^N U_k t^k$ is paraunitary with $(U_N)_{n,j} \neq 0$, then the generators
  $\zeta_i$ can be reconstructed by Eq. (23) (implicit in the context of matrices constructible
  by the method, which satisfy $\det U(t) = t^N$ and $U(1) = I_n$). Without explicitly requiring
  both $\det U(t) = t^N$ and $U(1) = I_n$, $U$ need not come from the Section 3 construction and
  Eq. (23) can depend on the choice of column $j$.
- **Counterexamples**:
  - [`errata_sec4_converse_counterexample_det`](Papers/arxiv_2305_08167/ErrataCounterexamples.lean) ($\mathbb{Z}_5$, $n = 3$,
    $N = 1$): with $Q = I_3 - 2 v v^T$ for $v = (1, 1, 1)^T$, the matrix
    $U(t) = (I_3 - Q) + t Q$ lies in $(\mathcal{P}^+_1)^{3\times 3}$, is paraunitary, satisfies
    $U(1) = I_3$, and has $(U_1)_{3,j} \neq 0$ for every $j \in \{0, 1, 2\}$, yet $\det U(t) = t^2 \neq t$,
    columns $j = 0$ and $j = 2$ produce distinct reconstructed generators via Eq. (23), and
    $U$ is not produced by the Section 3 construction for any $\gamma$.
  - [`errata_sec4_converse_counterexample_evalOne`](Papers/arxiv_2305_08167/ErrataCounterexamples.lean) ($\mathbb{Z}_3$, $n = 2$,
    $N = 1$): $U(t) = \operatorname{diag}(-1, -t)$ lies in $(\mathcal{P}^+_1)^{2\times 2}$, is
    paraunitary, has $\det U(t) = t$, and has $(U_1)_{2,2} = 2 \neq 0$, yet $U(1) = -I_2 \neq I_2$ and
    $U$ is not produced by the Section 3 construction for any $\gamma$.
- **Formalized statement**: [`section4_converse_reconstruct`](Papers/arxiv_2305_08167/FilterBankReconstruction.lean) adds
  `evalMatrixOne U = 1` and `U.det = LaurentPolynomial.T (N : ℤ)` to `IsPolyDegLe N`,
  `IsParaunitary U`, and `(U_N)_{n, j₀} ≠ 0`, proving `(deltaSec3 γ).det ≠ 0`,
  `sec3MatrixPoly γ = U`, and independence of Eq. (23) across all columns `j₁` with
  `(U_N)_{n, j₁} ≠ 0`. (Under `IsParaunitary U` and `(U_N)_{n, j₀} ≠ 0` alone,
  [`isLaurentNonneg_genMatrix_reconstruct_mul`](Papers/arxiv_2305_08167/FilterBankReconstruction.lean) still holds.)

## Source & Attribution

- **Title**: *Random Generator of Orthogonal Matrices in Finite Fields*
- **Author(s)**: Lasha Ephremidze, Ilya Spitkovsky
- **Copyright**: Copyright © 2023 Lasha Ephremidze, Ilya Spitkovsky (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08167 (`arXiv:2305.08167v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Formalized mathematical content**:
  - **Section 1 & Section 3 (Theorem 1, `W₀`, block circulant `W`, Remark 1)**: The linear-system
    reduction from Eqs. (14) and (16) to Eqs. (18) and (20), direct
    algebraic proof of paraunitarity `U(t) U~(t) = I_n` and `det U(t) = t^N`, uniqueness under the
    full criterion, amended Theorem 1 over arbitrary commutative rings (`IsUnit (deltaSec3 γ).det`)
    and fields (`(deltaSec3 γ).det ≠ 0`), exact solvability equivalence for Eqs. (14) and (16),
    orthogonality of `W₀ = U(-1)` and the `n(N + 1) × n(N + 1)` block circulant
    matrix `W`, and Remark 1 over characteristic `2` (`W₀ = I_n` with a nontrivial `ZMod 2`
    block circulant orthogonal matrix `W ≠ I₆`).
  - **Section 2 (Notation)**: Orthogonality (`M Mᵀ = I_n`, equivalence with
    `Matrix.orthogonalGroup`, and `Mᵀ M = I_n`), Laurent polynomial subsets `P⁺`, `P⁻`, `P⁺_N`,
    `P⁻_N`, para-conjugation, and paraunitarity.
  - **Section 4 (Paraunitary filter banks & reconstruction)**: `det W₀ = det W = (-1)^N`,
    nonvanishing of the last row of `U_N`, the formal power series generator-reconstruction formula
    Eq. (23), and its repaired converse.
  - **Section 5 (Examples & finite-field orthogonal groups)**: Arbitrary scalar specialization
    `det U(a) = a^N`, the general `N = 1` Householder reflection formula and symmetry theorem for
    all `W₀`, verification of the three `7 × 7` orthogonal symmetric matrices over `GF(97)`, exact
    cardinality `|O(4, 5)| = 28800` and `14400 / 14400` determinant split, fixed-`N` determinant
    parity `(-1)^N`, and left/right alternating-group invariance.
  - **Formalization notes repairs**: Three statement discrepancies in `arXiv:2305.08167v1` are documented in
    `## Formalization Notes` with compiling finite-field counterexamples and amended theorems.
- **Computational benchmarks**: Empirical MATLAB runtime/failure-trial measurements (Tables 1–2
  and Figures 1–2 of Section 5) and the informal multiplication-count commentary in Section 1 are
  empirical benchmarking remarks rather than formalizable mathematical propositions.

## Module Map

| Module | Contents | Source correspondence |
|:--- |:--- |:--- |
| [`Papers/arxiv_2305_08167/`](Papers/arxiv_2305_08167/) | Umbrella re-export module | Sections 1–5 |
| [`LaurentPrelims.lean`](Papers/arxiv_2305_08167/LaurentPrelims.lean) | Orthogonal matrices and Laurent subsets `P⁺`, `P⁻`, `P⁺_N`, `P⁻_N` | Section 2 (Eqs. (7)–(9)) |
| [`ParaunitaryCirculant.lean`](Papers/arxiv_2305_08167/ParaunitaryCirculant.lean) | Para-conjugation, `evalMatrixOne`, `evalMatrixNegOne`, `IsParaunitary`, `W₀`, block circulant `W` | Sections 1–2 (Eqs. (5), (6), (10), (12), (13)) |
| [`SystemReduction.lean`](Papers/arxiv_2305_08167/SystemReduction.lean) | System equivalences (`S1`–`S2`–`DtX`), paraunitarity, uniqueness, amended Theorem 1 | Sections 1 & 3 (Theorem 1, Eq. (1), Eqs. (14)–(20)) |
| [`FilterBankReconstruction.lean`](Papers/arxiv_2305_08167/FilterBankReconstruction.lean) | Determinants `(-1)^N`, Remark 1 (`GF(2)`), last row of `U_N`, Eq. (23) reconstruction & repaired converse | Section 1 (Remark 1), Section 4 (Eqs. (22), (23)) |
| [`SimulationsAndExamples.lean`](Papers/arxiv_2305_08167/SimulationsAndExamples.lean) | `det U(a) = a^N`, `N = 1` Householder symmetry, `GF(97)` matrices, `|O(4,5)| = 28800`, parity & `A_n` invariance | Section 5 |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2305_08167/ErrataCounterexamples.lean) | Counterexamples for Theorem 1 (`Δ^(1)` vs `Δ^(3)`, uniqueness) and Section 4 converse | Sections 1, 3, 4 |

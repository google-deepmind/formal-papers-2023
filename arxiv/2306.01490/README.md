# Unifying Linear Algebra (`arXiv:2306.01490v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jerzy Dydak, *"Unifying Linear Algebra"*, `arXiv:2306.01490v1`
(`arXiv:2306.01490`, 2023-06-02).

## Source & Attribution

- **Title**: *Unifying Linear Algebra*
- **Author(s)**: Jerzy Dydak
- **Copyright**: Copyright © 2023 Jerzy Dydak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.01490 (`arXiv:2306.01490v1` / `arXiv:2306.01490`); arXiv math.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, observations, propositions, theorems,
corollaries, examples, and exercises in `arXiv:2306.01490v1` (Sections 2–4; Section 1 is
introductory prose), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) and zero external axioms or unformalized sections. All declarations reside in
`namespace Papers.arxiv_2306_01490` under `Papers/arxiv_2306_01490/`.

Dydak's paper develops determinant theory from a single vector-expansion identity ("the main
equation"):

$$D(v_1, \dots, v_n) \cdot b = \sum_{k=1}^n D(v_1, \dots, b, \dots, v_n) \cdot v_k$$

for a nonzero function $D : V^n \to \mathbb{F}$ on a vector space $V$ over a field $\mathbb{F}$ not
spanned by fewer than $n$ vectors ($\dim_{\mathbb{F}} V = n$). From this single equation and
dimension condition, the formalization establishes:

1. Vanishing on parallel and linearly dependent tuples, multilinearity, alternating and
   antisymmetric structure, and the equivalence $D(v_1, \dots, v_n) \ne 0 \iff (v_1, \dots, v_n)$ is
   linearly independent.
2. Characterization of alternating multilinear maps satisfying the main equation on spaces of
   dimension at most $n$, Cramer's rule, and scalar uniqueness of $n$-determinants.
3. Existence of determinants on subspaces via basis extension, inductive extension from $V$ to
   $\mathbb{F} \times V$ via first-column cofactor expansion, and existence of $n$-determinants on
   every $n$-dimensional vector space over $\mathbb{F}$.
4. Construction of the unique normalized determinant on $\mathbb{F}^n$ (`paperDet`, proved equal to
   Mathlib's `Matrix.det`), diagonal determinants, the tuple-action scaling law $D(A \cdot T) =
   \det(A) \cdot D(T)$, multiplicativity $\det(A \cdot B) = \det(A) \cdot \det(B)$, elementary
   row-operation matrices (bridged to `Matrix.swapRows`, `Matrix.scaleRow`, and `Matrix.addRow`)
   and factorizations, transpose invariance $\det(A^T) = \det(A)$, and Laplace cofactor expansion
   along arbitrary rows and columns using `Matrix.cofactor`.

Boundary adjustments for three statement discrepancies in `arXiv:2306.01490v1` (together with
compiling counterexamples on canonical carriers) are documented in [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

| Paper Section (`arXiv:2306.01490v1`) | Lean Module | Key Contents |
| :--- | :--- | :--- |
| Section 1 (*Introduction*) | — | Pedagogical introduction (no formal statements). |
| Section 2 (*Main equation*) | `Papers/arxiv-2306.01490/MainEquation.lean` | `SatisfiesMainEquation`, `example1Det`, `IsNDeterminant`, `AreParallel`, `IsMultilinear`, `IsAntisymmetric`, `IsAlternating`, elementary tuple operations, characterization of determinants, Cramer's rule (`cramers_rule_iff`), scalar uniqueness (`exists_ne_zero_smul_of_isNDeterminant`). |
| Section 3 (*Creating determinants*) | `Papers/arxiv-2306.01490/CreatingDeterminants.lean` | Linear-equivalence transport (`compLinearEquivDet`), subspace determinants (`subspaceDet`, `IsNDeterminant.exists_subspace_determinant`), cofactor product extension (`extendDet`, `IsNDeterminant.extendDet`), finite-dimensional existence (`exists_isNDeterminant_of_finrank_eq`), $2 \times 2$ determinant on $\mathbb{F} \times \mathbb{F}$ (`detTwoProd`), non-uniqueness when $\dim V < n$ (`cubicMainEqWitness`). |
| Section 4 (*Determinants of square matrices*, opening–Ex 4.5) | `Papers/arxiv-2306.01490/SquareMatrices.lean` | Recursive `paperDet` and `paperDet_eq_det`, normalized uniqueness on $\mathbb{F}^n$, diagonal determinants (`paperDet_diagonal`), tuple multiplication (`matrixTupleMul`, `IsNDeterminant.apply_matrixTupleMul`), `paperDet_mul`, and `ElementaryMatrix` bridged to `Matrix.swapRows`/`scaleRow`/`addRow`. |
| Section 4 (Obs 4.6, Cor 4.7, Cor 4.8) | `Papers/arxiv-2306.01490/ElementaryFactorizations.lean` | Elementary swap/scale indicators, sharp elementary factorizations (`exists_elementary_mul_diagonal_mul_elementary`, `exists_elementary_mul_diagonal_of_paperDet_ne_zero`, `exists_elementary_mul_upperTriangular`), one- and two-sided determinant formulas, `singularNonDiagWitness` and `scalingElemWitness` counterexamples, and `paperDet_transpose`. |
| Section 4 (Cor 4.9 & witnesses) | `Papers/arxiv-2306.01490/CofactorExpansion.lean` | Row and column Laplace cofactor expansions (`paperDet_eq_sum_row_cofactor`, `paperDet_eq_sum_col_cofactor`) via `Matrix.cofactor`, plus $3 \times 3$ rational benchmark witnesses (`ratThreeWitnessMatrix`). |
| Umbrella | `Papers/arxiv_2306_01490/` | Re-exports all five section modules. |

## Formalization Notes

This document records statement discrepancies encountered while formalizing Jerzy Dydak,
*"Unifying Linear Algebra"*, `arXiv:2306.01490v1` (`main.tex`), together with the corresponding
Lean 4 counterexamples and repaired statements in `namespace Papers.arxiv_2306_01490`.

### 1. Dimension Bound and Characteristic $2$ in Theorem 2.9 and Corollary 2.11

- **Source location (`arXiv:2306.01490v1`)**: Section 2, antisymmetry definition (`main.tex`, lines
  211–215), Theorem 2.9 (`main.tex`, label `CharOfDeterminants`, lines 242–252), and Corollary
  2.11 (`main.tex`, label `UniquenessOfDet`, lines 267–276).
- **Discrepancy**:
  1. Theorem 2.9 states that for a vector space $V$ over a field $\mathbb{F}$, any multilinear and
     antisymmetric function $D : V^n \to \mathbb{F}$ satisfies the main equation
     $$D(v_1, \dots, v_n) \cdot b = \sum_{k=1}^n D(v_1, \dots, b, \dots, v_n) \cdot v_k$$
     for every $(n+1)$-tuple $(v_1, \dots, v_n, b)$ in $V$, without stating an upper bound on
     $\dim_{\mathbb{F}} V$. In Section 2, $\dim_{\mathbb{F}} V = n$ is part of Definition 2.2
     ($n$-determinants) rather than a standing assumption on $V$ itself, and the proof of Theorem
     2.9 (lines 251–252) relies implicitly on $\dim_{\mathbb{F}} V \le n$ when concluding that an
     $(n+1)$-tuple of basis elements either contains $0$ or repeats $b = e_k$. When
     $\dim_{\mathbb{F}} V > n$ (for example $V = \mathbb{Q}^3$ and $n = 2$), the top-left $2 \times
     2$ minor $D(u, w) = u_1 w_2 - u_2 w_1$ is multilinear, antisymmetric, and alternating over a
     characteristic-zero field, yet evaluates on $(e_1, e_2, e_3)$ to $D(e_1, e_2) e_3 = e_3 \ne 0 =
     D(e_3, e_2) e_1 + D(e_1, e_3) e_2$.
  2. Lines 211–215 treat "antisymmetric" ($f(\dots, u_j, \dots, u_i, \dots) = -f(\dots, u_i, \dots,
     u_j, \dots)$ for $1 \le i < j \le n$) as synonymous with "alternating" ($f(u) = 0$ whenever
     $u_i = u_j$ for $i \ne j$). Over a field of characteristic $2$ ($\mathbb{F} =
     \mathbb{Z}/2\mathbb{Z}$), $-1 = 1$, so symmetric multilinear forms also satisfy the sign-swap
     condition without vanishing on repeated arguments. On $V = (\mathbb{Z}/2\mathbb{Z})^2$ with
     $n = 2$ (satisfying $\dim_{\mathbb{F}} V = n$), the dot product $D_2(u, w) = u_1 w_1 + u_2 w_2$
     is multilinear and satisfies the sign-swap condition of lines 214–215, yet fails both the main
     equation of Theorem 2.9 at $(e_1, e_1, e_2)$ and the scalar-proportionality conclusion of
     Corollary 2.11 relative to the standard $2$-determinant $D_1(u, w) = u_1 w_2 - u_2 w_1$.
- **Counterexamples in Lean (`MainEquation.lean`)**:
  - `not_satisfiesMainEquation_ratProjDet2` (with `finrank_rat_three`, `isMultilinear_ratProjDet2`,
    `isAlternating_ratProjDet2`, and `isAntisymmetric_ratProjDet2` on `Fin 3 → ℚ`, $n = 2$).
  - `not_satisfiesMainEquation_zmodTwoDot` and `not_exists_smul_zmodTwoDot_zmodTwoStdDet` (with
    `finrank_zmodTwo_two`, `isNDeterminant_zmodTwoStdDet`, `isMultilinear_zmodTwoDot`, and
    `isAntisymmetric_zmodTwoDot` on `Fin 2 → ZMod 2`, $n = 2$).
- **Repaired statements in Lean (`MainEquation.lean`)**:
  - Characteristic-free alternating forms (all fields $\mathbb{F}$):
    `satisfiesMainEquation_of_alternatingMap` (assuming `Module.finrank F V ≤ n`),
    `isNDeterminant_iff_alternating`, `exists_smul_of_isNDeterminant_of_alternatingMap`, and
    unconditional `exists_ne_zero_smul_of_isNDeterminant` when both $D_1$ and $D_2$ are
    $n$-determinants.
  - Sign-antisymmetric multilinear forms under `(2 : F) ≠ 0`:
    `satisfiesMainEquation_of_isMultilinear_of_isAntisymmetric` (assuming `(2 : F) ≠ 0` and
    `Module.finrank F V ≤ n`) and `exists_smul_of_isNDeterminant_of_isAntisymmetric`.

### 2. Row-Only Diagonal Reduction for Singular Matrices in Observation 4.6

- **Source location (`arXiv:2306.01490v1`)**: Section 4, Observation 4.6 (`main.tex`, label
  `FactorizationOfMatrices`, lines 377–380).
- **Discrepancy**: Observation 4.6 states that every square matrix $A$ over $\mathbb{F}$ can be
  reduced to a diagonal matrix solely by the three elementary row operations and therefore written as
  $A = E_1 \cdots E_k \cdot C$ for elementary matrices $E_1, \dots, E_k$ and a diagonal matrix $C$.
  Because every elementary matrix is invertible, left multiplication by $E_1 \cdots E_k$ preserves
  linear dependence relations among columns; in any product $M \cdot C$ with $M$ invertible and $C$
  diagonal, all nonzero columns are scalar multiples of distinct columns of $M$ and are therefore
  linearly independent. Consequently, the singular $2 \times 2$ rational matrix
  $$A = \begin{pmatrix} 1 & 1 \\ 0 & 0 \end{pmatrix}$$
  (whose two columns are equal and nonzero) cannot be expressed as $E_1 \cdots E_k \cdot C$ for any
  list of elementary matrices $E_i$ and diagonal matrix $C$.
- **Counterexamples in Lean (`ElementaryFactorizations.lean`)**:
  - `not_exists_elementary_mul_isDiag_singularNonDiagWitness` and
    `not_exists_elementary_mul_diagonal_singularNonDiagWitness` on `singularNonDiagWitness`.
- **Repaired statements in Lean (`ElementaryFactorizations.lean`)**:
  - `exists_elementary_mul_diagonal_of_paperDet_ne_zero`: every invertible square matrix ($\det(A)
    \ne 0$) admits $A = E_1 \cdots E_k \cdot C$ with $C$ diagonal.
  - `exists_elementary_mul_upperTriangular`: every square matrix $A$ (including singular matrices)
    admits $A = E_1 \cdots E_k \cdot U$ via row interchanges and row replacements with $U$ upper
    triangular.
  - `exists_elementary_mul_diagonal_mul_elementary`: every square matrix $A$ admits a two-sided
    elementary factorization $A = E_1 \cdots E_k \cdot C \cdot F_1 \cdots F_r$ with $C$ diagonal
    (which directly supports the transpose proof in Corollary 4.8, `paperDet_transpose`).

### 3. Row-Scaling Multipliers in Corollary 4.7

- **Source location (`arXiv:2306.01490v1`)**: Section 4, unlabelled Corollary 4.7 (`main.tex`,
  lines 382–385).
- **Discrepancy**: For a factorization $A = E_1 \cdots E_k \cdot C$ into elementary matrices $E_i$
  and a diagonal matrix $C$, Corollary 4.7 states that $\det(A)$ is the product of the diagonal
  entries of $C$ and $(-1)^m$, where $m$ is the number of $E_i$ that swap rows. Exercise 4.5 (line
  373) includes row-scaling matrices multiplying a row of the identity matrix by an arbitrary
  nonzero scalar $c \in \mathbb{F}^\times$; each such factor contributes $c$ to $\det(A)$. For
  $E_1 = \mathrm{diag}(2, 1)$ and $C = I_2$ over $\mathbb{Q}$, $m = 0$ and $(1 \cdot 1) \cdot
  (-1)^0 = 1 \ne 2 = \det(E_1 C)$.
- **Counterexample in Lean (`ElementaryFactorizations.lean`)**:
  - `paperDet_scalingElemWitness_ne_prod_diag_mul_sign` on `scalingElemWitness`.
- **Repaired statements in Lean (`ElementaryFactorizations.lean`)**:
  - `paperDet_elementary_prod_mul_diagonal` and
    `paperDet_elementary_prod_mul_diagonal_mul_elementary`: exact one-sided and two-sided formulas
    including the product of `ElementaryMatrix.scaleFactor` across all elementary factors.
  - `paperDet_elementary_prod_mul_diagonal_of_scaleFactor_one`,
    `paperDet_elementary_prod_mul_diagonal_mul_elementary_of_scaleFactor_one`, and
    `paperDet_elementary_prod_mul_upperTriangular`: recover the sign-times-diagonal-product formula
    whenever all elementary factors have unit scale factor (interchanges and replacements only,
    which suffices in all three factorization theorems above).

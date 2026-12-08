# Formalization of `arXiv:2305.05547v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Samir Mondal and K. C. Sivakumar,
*"A short survey of $Z$-matrices and new results on the subclass of $F_0$-matrices"*
(`arXiv:2305.05547v1`), verified entirely under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

All compiled definitions, survey theorems, main theorems, lemmas, remarks, and concrete examples
from `main.tex` are formalized inside `namespace Papers.arxiv_2305_05547`
on canonical `Mathlib` and `PaperLib` carriers (`Matrix.IsZMatrix`, `Matrix.IsMMatrix`,
`Matrix.IsNonsingularMMatrix`, `Matrix.IsSingularMMatrix`, `Matrix.IsHMatrix`,
`Matrix.comparisonMatrix`, `Matrix.IsBlockReducible`, `Matrix.IsBlockIrreducible`, `Matrix.pinv`,
`IsGroupInvertible`, `drazinInverse`, `Matrix.IsTridiagonal`, `Complementarity.IsLCPSolution`,
`Complementarity.IsLCPFeasible`, `Matrix.IsQMatrix`, `Matrix.IsQ0Matrix`, `Matrix.IsR0Matrix`).

Minor arithmetic and boundary-condition discrepancies in Example 4.4, Theorem 4.17(i)(2)/(i)(3)/(ii),
and the Section 5 example are documented in [Formalization Notes](#formalization-notes) with formal disproofs of the
literal printed statements/formulas and adjusted formulations.

## Formalization Notes

This file records factual discrepancies found in the compiled LaTeX source
(`main.tex`, `arXiv:2305.05547v1`) during formalization. Each
discrepancy is accompanied by a formally verified disproof of the literal printed statement or
formula under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) together with
the exact adjusted formulation. All downstream results remain unaffected.

### 1. Arithmetic typos in the Moore–Penrose inverse of Example 4.4

- **Location**: Example 4.4 (`\label{mpcounter}`, `main.tex:467-473`, `arXiv:2305.05547v1`).
- **Printed formula**: The paper prints
  $$M^\dagger = \frac{1}{2609} \begin{pmatrix} 538 & 245 & -327 & 0 \\ -149 & 257 & -220 & 0 \\ -692 & -577 & 440 & 0 \\ -245 & -291 & -176 & 0 \end{pmatrix}.$$
- **Note**: Entries $(2, 2)$ and $(2, 3)$ (1-indexed; `(1, 1)` and `(1, 2)` in `Fin 4`) are
  incorrectly printed as $\frac{257}{2609}$ and $-\frac{220}{2609}$.
- **Exact formula**:
  $$M^\dagger = \frac{1}{5218} \begin{pmatrix} 1076 & 490 & -654 & 0 \\ -298 & 679 & -459 & 0 \\ -1384 & -1154 & 880 & 0 \\ -490 & -582 & -352 & 0 \end{pmatrix},$$
  so the true $(2, 2)$ and $(2, 3)$ entries are $\frac{679}{5218}$ and $-\frac{459}{5218}$
  (all remaining 14 entries agree with the printed matrix). The example's main conclusion—that
  $(M^\dagger)_{1,2} = \frac{245}{2609} > 0$, so $M^\dagger$ is not a $Z$-matrix—still holds.
- **Lean theorems** (`Papers/arxiv_2305_05547/MoorePenroseInverses.lean`):
  - Disproof of printed formula: `Papers.arxiv_2305_05547.pinv_example4_4Matrix_ne_printed`
  - Exact Moore–Penrose inverse: `Papers.arxiv_2305_05547.pinv_example4_4Matrix`
  - Preserved conclusion: `Papers.arxiv_2305_05547.not_isZMatrix_pinv_example4_4Matrix`

### 2. Sign discrepancy and omitted conditions in Theorem 4.17(i)(2)

- **Location**: Theorem 4.17(i)(2) (`\label{circ}`, `main.tex:791-794` and proof `main.tex:830-838`,
  `arXiv:2305.05547v1`).
- **Printed statement**: A matrix $A \in \mathcal{C}^{(-1)}$ with $z_A = a + i b$ is an inverse
  $N_0$-matrix if and only if
  $$(a - \tfrac{1}{2})^2 + (b - \tfrac{\sqrt{3}}{2})^2 \ge 1, \quad (a - \tfrac{1}{2})^2 + (b + \tfrac{\sqrt{3}}{2})^2 \ge 1, \quad a \le \tfrac{1}{2}.$$
- **Note**: For $\alpha_0 + \alpha_1 + \alpha_2 = -1$, the cofactors satisfy
  $3(\alpha_2^2 - \alpha_0 \alpha_1) = (a + \frac{1}{2})^2 + (b + \frac{\sqrt{3}}{2})^2 - 1$ and
  $3(\alpha_1^2 - \alpha_0 \alpha_2) = (a + \frac{1}{2})^2 + (b - \frac{\sqrt{3}}{2})^2 - 1$,
  so the center has real part $-\frac{1}{2}$ rather than $+\frac{1}{2}$. In addition,
  $A^{-1}$ being an $N_0$-matrix also requires $A$ to be nonsingular, i.e., $(a, b) \neq (0, 0)$,
  and the diagonal entries of $A^{-1}$ to be nonnegative, which translates to
  $\alpha_0^2 - \alpha_1 \alpha_2 \le 0$, i.e., $(a - 1)^2 + b^2 \le 1$.
- **Counterexample**: At $z_A = \frac{1}{2}$ ($a = \frac{1}{2}, b = 0$),
  $A = \mathrm{circulant3}(0, -\frac{1}{2}, -\frac{1}{2}) \in \mathcal{C}^{(-1)}$ is an inverse
  $N_0$-matrix (with $A^{-1} = \mathrm{circulant3}(1, -1, -1)$), yet
  $(a - \frac{1}{2})^2 + (b - \frac{\sqrt{3}}{2})^2 = \frac{3}{4} < 1$.
- **Formalization**: $A \in \mathcal{C}^{(-1)}$ is an inverse $N_0$-matrix if and only if
  $$(a + \tfrac{1}{2})^2 + (b - \tfrac{\sqrt{3}}{2})^2 \ge 1, \quad (a + \tfrac{1}{2})^2 + (b + \tfrac{\sqrt{3}}{2})^2 \ge 1, \quad (a - 1)^2 + b^2 \le 1, \quad a \le \tfrac{1}{2}, \quad (a, b) \neq (0, 0).$$
- **Lean theorems** (`Papers/arxiv_2305_05547/Circulant.lean`):
  - Disproof of literal statement: `Papers.arxiv_2305_05547.not_theorem4_17_i_2_literal`
  - Sharp characterization: `Papers.arxiv_2305_05547.isInverseN0Matrix_of_isCirculant3SumNegOne_iff`

### 3. Omitted diagonal-nonnegativity condition in Theorem 4.17(i)(3)

- **Location**: Theorem 4.17(i)(3) (`\label{circ}`, `main.tex:795-798` and proof `main.tex:840-848`,
  `arXiv:2305.05547v1`).
- **Printed statement**: A matrix $A \in \mathcal{C}^{(-1)}$ with $z_A = a + i b$ is an inverse
  $F_0$-matrix if and only if
  $$(a - \tfrac{1}{2})^2 + (b - \tfrac{\sqrt{3}}{2})^2 \ge 1, \quad (a - \tfrac{1}{2})^2 + (b + \tfrac{\sqrt{3}}{2})^2 \ge 1, \quad a > \tfrac{1}{2}.$$
- **Note**: In addition to the same $+\frac{1}{2}$ vs. $-\frac{1}{2}$ sign slip in the
  cofactor disks (which are in fact redundant once $a > \frac{1}{2}$), the characterization omits
  diagonal nonnegativity of $A^{-1}$, i.e., $(a - 1)^2 + b^2 \le 1$.
- **Counterexample**: At $z_A = 3$ ($a = 3, b = 0$),
  $A = \mathrm{circulant3}(\frac{5}{3}, -\frac{4}{3}, -\frac{4}{3}) \in \mathcal{C}^{(-1)}$
  satisfies all three literal inequalities, yet $A^{-1}$ has negative diagonal entries
  $-\frac{1}{9}$, so $A$ is not an inverse $F_0$-matrix.
- **Formalization**: $A \in \mathcal{C}^{(-1)}$ is an inverse $F_0$-matrix if and only if
  $a > \frac{1}{2}$ and $(a - 1)^2 + b^2 \le 1$.
- **Lean theorems** (`Papers/arxiv_2305_05547/Circulant.lean`):
  - Disproof of literal statement: `Papers.arxiv_2305_05547.not_theorem4_17_i_3_literal`
  - Sharp characterization: `Papers.arxiv_2305_05547.isInverseF0Matrix_of_isCirculant3SumNegOne_iff`

### 4. Omitted nonsingularity condition in Theorem 4.17(ii)

- **Location**: Theorem 4.17(ii) (`\label{circ}`, `main.tex:799-803` and proof `main.tex:850-861`,
  `arXiv:2305.05547v1`).
- **Printed statement**: A matrix $A \in \mathcal{C}^{(1)}$ with $z_A = a + i b$ is an inverse
  $M$-matrix if and only if
  $$(a - \tfrac{1}{2})^2 + (b - \tfrac{\sqrt{3}}{2})^2 \le 1 \quad \text{and} \quad (a - \tfrac{1}{2})^2 + (b + \tfrac{\sqrt{3}}{2})^2 \le 1.$$
- **Note**: The point $(a, b) = (0, 0)$ lies on the boundary of both closed disks
  ($(0 - \frac{1}{2})^2 + (0 \pm \frac{\sqrt{3}}{2})^2 = 1 \le 1$), but corresponds to the rank-$1$
  singular matrix $A = \mathrm{circulant3}(\frac{1}{3}, \frac{1}{3}, \frac{1}{3})$, which is not
  invertible and therefore not an inverse $M$-matrix.
- **Formalization**: $A \in \mathcal{C}^{(1)}$ is an inverse $M$-matrix if and only if both disk
  inequalities hold and $(a, b) \neq (0, 0)$ (equivalently, under the hypothesis that $A$ is
  nonsingular, the two disk inequalities hold).
- **Lean theorems** (`Papers/arxiv_2305_05547/Circulant.lean`):
  - Disproof of literal statement: `Papers.arxiv_2305_05547.not_theorem4_17_ii_literal`
  - Sharp characterizations: `Papers.arxiv_2305_05547.isInverseMMatrix_of_isCirculant3SumOne_iff`
    and `Papers.arxiv_2305_05547.isInverseMMatrix_of_isCirculant3SumOne_of_isUnit_iff`

### 5. Arithmetic typo in the inverse matrix of the Section 5 example

- **Location**: Section 5 Concluding Remarks (`main.tex:969-974`, `arXiv:2305.05547v1`).
- **Printed formula**: For $A = \begin{pmatrix} 3 & -2 & -2 \\ -2 & -1 & -1 \\ -2 & -1 & 0 \end{pmatrix}$,
  the paper prints
  $$A^{-1} = \frac{1}{7} \begin{pmatrix} 1 & -2 & 0 \\ -2 & 4 & -1 \\ 0 & -1 & 1 \end{pmatrix}.$$
- **Note**: The $(2, 3)$, $(3, 2)$, and $(3, 3)$ entries (1-indexed) were not multiplied by
  $7$ inside the factor $\frac{1}{7}$. The exact inverse is
  $$A^{-1} = \frac{1}{7} \begin{pmatrix} 1 & -2 & 0 \\ -2 & 4 & -7 \\ 0 & -7 & 7 \end{pmatrix}.$$
  The section's reverse-Ostrowski inequality $\mathcal{M}_A^{-1} \le |A^{-1}|$ still holds for
  the exact inverse.
- **Lean theorems** (`Papers/arxiv_2305_05547/SurveyBasic.lean`):
  - Disproof of printed formula: `Papers.arxiv_2305_05547.section5ExampleMatrix_inv_ne_paperFormula`
  - Exact inverse: `Papers.arxiv_2305_05547.section5ExampleMatrix_inv`
  - Preserved reverse-Ostrowski inequality:
    `Papers.arxiv_2305_05547.section5ExampleMatrix_reverse_ostrowski`

## Source & Attribution

- **Title**: *A short survey of $Z$-matrices and new results on the subclass of $F_0$-matrices*
- **Author(s)**: Samir Mondal, K. C. Sivakumar
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.05547 (`arXiv:2305.05547v1`); arXiv math.RA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2305_05547/` | Top-level umbrella re-exporting all modules below |
| `Papers/arxiv_2305_05547/Defs.lean` | Definition 1.1 (`IsF0Matrix`), matrix classes ($N$, $N_0$, inverse $M$/$N_0$/$F_0$), `maxPrincipalPerronRoot`, `borderedMatrix`, `typeDMatrix`, `deleteRowCol`, minor predicates, $3 \times 3$ circulant classes, row-monotonicity, semimonotonicity, left poverse |
| `Papers/arxiv_2305_05547/SurveyBasic.lean` | Section 2 stochastic $M$-matrices, Theorem 2.1 (Ostrowski), Fan's shift theorem & converse, $N_0$-matrix inverse nonpositivity & irreducibility, bordered determinant formula, Section 5 reverse-Ostrowski example & typo disproof |
| `Papers/arxiv_2305_05547/SurveyClasses.lean` | Section 2 spectral characterizations of $N$-, $N_0$-, and $F_0$-matrices (Theorem 2.4), Johnson's bordered $N$-matrix construction, Jacobi's complementary minor identity, Theorems 2.5–2.7, bordered $F_0$ representation |
| `Papers/arxiv_2305_05547/GroupInverses.lean` | Section 3 generalized inverse preliminaries (full-rank factorizations, nilpotent/idempotent criteria) and Section 4.1 group inverses of singular $F_0$-matrices (introductory example, Theorem 4.1, Lemma 4.2, Theorem 4.3) |
| `Papers/arxiv_2305_05547/MoorePenroseInverses.lean` | Section 4.1 Moore–Penrose inverses of singular $F_0$-matrices (Example 4.4 + typo disproof, row-monotonicity equivalence, Example 4.5, Theorem 4.6, Example 4.7, Theorems 4.8–4.9, Examples 4.10–4.11) |
| `Papers/arxiv_2305_05547/Complementarity.lean` | Section 4.2 linear complementarity properties (Lemma 4.12, Theorem 4.13, Remark 4.14, Example 4.15, Lemma 4.16) |
| `Papers/arxiv_2305_05547/Circulant.lean` | Section 2 $3 \times 3$ circulant algebra & $M$-/$N_0$-characterizations and Section 4.3 Theorem 4.17 (exact (i)(1), adjusted formulations and literal counterexamples for (i)(2), (i)(3), and (ii)) |
| `Papers/arxiv_2305_05547/InverseF0.lean` | Explicit tridiagonal inverse and minor formula for type $D$ matrices, Section 2 Theorems 2.2–2.3, and Section 4.4 Theorems 4.18–4.21 & Example 4.22 |

## Main Results Index

- **Definition 1.1** (`main.tex:124-128`): `Papers.arxiv_2305_05547.IsF0Matrix`
- **Theorem 2.1** (Ostrowski, `main.tex:150-153`): `Papers.arxiv_2305_05547.ostrowski_inv_entrywiseAbs_le_comparisonMatrix_inv`
- **Theorem 2.2** (Markham, `main.tex:194-196`): `Papers.arxiv_2305_05547.isTypeDMatrix_isInverseMMatrix_and_isTridiagonal`
- **Theorem 2.3** (G. A. Johnson, `main.tex:200-202`): `Papers.arxiv_2305_05547.isTypeDMatrix_isInverseN0Matrix_and_isTridiagonal`
- **Theorem 2.4** (Chen, `main.tex:206-208`): `Papers.arxiv_2305_05547.isF0Matrix_iff_exists_repr`
- **Theorem 2.5** (`\label{f0mot}`, `main.tex:217-219`): `Papers.arxiv_2305_05547.IsF0Matrix.det_neg_and_inv_isZMatrix_and_exists_diag_pos`
- **Theorem 2.6** (`\label{charf0}`, `main.tex:223-228`): `Papers.arxiv_2305_05547.isF0Matrix_iff_det_neg_and_inv_principalMinors`
- **Theorem 2.7** (Smith, `main.tex:232-234`): `Papers.arxiv_2305_05547.IsF0Matrix.inv_principalMinor_nonpos`
- **Theorem 4.1** (`\label{singularf0}`, `main.tex:319-324`): `Papers.arxiv_2305_05547.singular_f0_bordered_properties`, `Papers.arxiv_2305_05547.singular_f0_properties`
- **Lemma 4.2** (`\label{aux}`, `main.tex:359-385`): `Papers.arxiv_2305_05547.isN0Matrix_fin_two_iff_four_forms`
- **Theorem 4.3** (`\label{3x3groupinv}`, `main.tex:387-389`): `Papers.arxiv_2305_05547.drazinInverse_nonpos_of_isF0Matrix_fin_three`
- **Examples 4.4–4.5** (`main.tex:455-486`): `Papers.arxiv_2305_05547.pinv_example4_4Matrix`, `Papers.arxiv_2305_05547.not_isZMatrix_pinv_example4_4Matrix`, `Papers.arxiv_2305_05547.not_isRowMonotone_neg_example4_4Matrix`
- **Theorem 4.6 & Example 4.7** (`main.tex:490-514`): `Papers.arxiv_2305_05547.nonneg_of_borderedMatrix_mulVec_nonpos`, `Papers.arxiv_2305_05547.example4_7_nonneg_of_mulVec_nonpos`
- **Theorem 4.8** (`\label{3x3mpinv_red}`, `main.tex:518-520`): `Papers.arxiv_2305_05547.isZMatrix_pinv_of_isF0Matrix_reducible_fin_three`
- **Theorem 4.9** (`\label{3x3mpinv_irred}`, `main.tex:583-585`): `Papers.arxiv_2305_05547.pinv_nonpos_of_isF0Matrix_irreducible_fin_three`
- **Examples 4.10–4.11** (`main.tex:674-700`): `Papers.arxiv_2305_05547.example4_10_properties`, `Papers.arxiv_2305_05547.example4_11_properties`
- **Lemma 4.12** (`\label{necessaryQ0}`, `main.tex:707-709`): `Papers.arxiv_2305_05547.exists_nonneg_ne_zero_transpose_mulVec_nonpos_of_isQ0Matrix_of_not_isQMatrix`
- **Theorem 4.13 & Remark 4.14** (`\label{compl}`, `main.tex:711-737`): `Papers.arxiv_2305_05547.isR0Matrix_borderedMatrix_iff`, `Papers.arxiv_2305_05547.not_isSemimonotone_borderedMatrix`, `Papers.arxiv_2305_05547.eq_zero_of_isQ0Matrix_neg_borderedMatrix`, `Papers.arxiv_2305_05547.negHasLeftPoverse_borderedMatrix`
- **Example 4.15 & Lemma 4.16** (`main.tex:741-777`): `Papers.arxiv_2305_05547.example4_15_properties`, `Papers.arxiv_2305_05547.exists_isLCPSolution_neg_borderedMatrix`, `Papers.arxiv_2305_05547.exists_isLCPSolution_neg_borderedMatrix_of_reducible`
- **Theorem 4.17** (`\label{circ}`, `main.tex:784-804`): `Papers.arxiv_2305_05547.isF0Matrix_of_isCirculant3SumNegOne_iff`, `Papers.arxiv_2305_05547.isInverseN0Matrix_of_isCirculant3SumNegOne_iff`, `Papers.arxiv_2305_05547.isInverseF0Matrix_of_isCirculant3SumNegOne_iff`, `Papers.arxiv_2305_05547.isInverseMMatrix_of_isCirculant3SumOne_iff` (see `## Formalization Notes` for literal counterexamples)
- **Theorem 4.18** (`\label{charinvf0}`, `main.tex:870-873`): `Papers.arxiv_2305_05547.isInverseF0Matrix_iff_det_neg_and_deleteRowCol_det_eq_zero`
- **Theorem 4.19** (`\label{totallynonpositive}`, `main.tex:888-890`): `Papers.arxiv_2305_05547.isTypeDMatrix_isTotallyNonpositive`
- **Theorem 4.20** (`\label{dn+1}`, `main.tex:892-896`): `Papers.arxiv_2305_05547.isTypeDMatrix_hasNonposMinorsOfOrderAtLeastTwo_and_det_neg`
- **Theorem 4.21 & Example 4.22** (`\label{d_n+1f0}`, `main.tex:927-960`): `Papers.arxiv_2305_05547.isTypeDMatrix_isInverseF0Matrix_and_isTridiagonal`, `Papers.arxiv_2305_05547.example4_22Matrix_isInverseF0_and_isTridiagonal`
- **Section 5 Concluding Remarks Example** (`main.tex:964-987`): `Papers.arxiv_2305_05547.section5ExampleMatrix_inv`, `Papers.arxiv_2305_05547.section5ExampleMatrix_reverse_ostrowski`

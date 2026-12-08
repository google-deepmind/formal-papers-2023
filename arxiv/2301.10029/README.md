# Further Norm and Numerical Radius Inequalities for Sum of Hilbert Space Operators (`arXiv:2301.10029`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sections 2 and 3 of Davood Afraz, Ramatollah Lashkaripour, and Mojtaba Bakherad, *"Further norm and numerical radius inequalities for sum of Hilbert space operators"* (`arXiv:2301.10029v2`, submitted 2023-01-24, revised 2023-10-09).

## Formalization Notes

Notes on mathematical discrepancies and typographical slips observed while formalizing `arXiv:2301.10029v2` (*"Further norm and numerical radius inequalities for sum of Hilbert space operators"*, submitted 2023-01-24, revised 2023-10-09).

### 1. Theorem 2.3 (`main.tex` lines 183, 248, 256, 259): `\min_{t>0}` vs `\inf_{t>0}`

- **Compiled source statement**: For normal operators $S, T \in \mathbb{B}(\mathscr{H})$ and nonnegative continuous functions $f_1, f_2, g_1, g_2$ on $[0, \infty)$ satisfying $f_1(x)f_2(x) = x$ and $g_1(x)g_2(x) = x$, the statement writes
  $$\|S + T\| \le \frac{1}{2}(\|S\| + \|T\|) + \frac{1}{2}\min_{t>0}\sqrt{(\|S\| - \|T\|)^2 + \left\|\frac{1}{t} f_1(|S|)g_1(|T|) + t f_2(|S|)g_2(|T|)\right\|^2}.$$
- **Note**: The minimum over $t > 0$ need not be attained when one of the two products $f_1(|S|)g_1(|T|)$ and $f_2(|S|)g_2(|T|)$ is $0$ while the other is nonzero.
- **Concrete counterexample**: On $\mathscr{H} = \mathbb{C}^2$ (`EuclideanSpace ℂ (Fin 2)`), take $S = I$, $T = 0$, $f_1(x) = 1$, $f_2(x) = x$, $g_1(x) = x$, and $g_2(x) = 1$. All hypotheses of Theorem 2.3 hold (including nonnegativity of $f_1, f_2, g_1, g_2$), while $f_1(|S|)g_1(|T|) = 0$ and $f_2(|S|)g_2(|T|) = I$. For every $t > 0$, the expression under the minimum equals $\sqrt{1 + t^2} > 1$, so the infimum $1$ is not attained at any $t_0 > 0$.
  - Formalized disproof: `Papers.arxiv_2301_10029.exists_not_min_attained_norm_add` in `Papers/arxiv-2301.10029/NormInequalities.lean`.
- **Formalized statement**: Replacing $\min_{t>0}$ with $\inf_{t>0}$ (`sInf` over `Set.Ioi 0`), or stating the inequality universally for all $t > 0$, restores unconditional validity.
  - Formalized repairs: `Papers.arxiv_2301_10029.norm_add_le_sInf_of_isStarNormal` and `Papers.arxiv_2301_10029.norm_add_le_of_isStarNormal_of_pos`.
  - Note: In Corollary 2.5 (`main.tex` lines 287–300), where $S, T$ are additionally assumed invertible and $f, g$ strictly positive, both operator products are invertible and hence nonzero on nontrivial spaces, so the minimum over $t > 0$ is genuinely attained (`exists_isMinOn_norm_add_of_isUnit_of_isStarNormal`, `exists_isMinOn_rpow_norm_add_of_isUnit_of_isStarNormal`).

### 2. Formalization Notes (Typographical & Proof Gaps, True Statements)

- **Corollary 2.6 (`main.tex` line 312)**: The first display prints `\max\{\|S\|+\|T\|\}` with `+` in place of `,`; the remainder of Corollary 2.6 (line 317) and its proof (lines 335, 345, 348) use `\max\{\|S\|,\|T\|\}`, which we formalize in `norm_add_le_max_norm_ringInverse_of_isStarNormal`.
- **Theorem 2.8 (`main.tex` line 376)**: The statement omits an explicit quantifier on $t > 0$ appearing inside $\alpha$ and $\beta$; `norm_add_le_of_pos` makes `{t : ℝ} (ht : 0 < t)` explicit.
- **Theorem 3.4 proof (`main.tex` line 602)**: The proof in the preprint obtains the weaker constant $\sqrt{2}/2$ in place of $1/2$, while the theorem statement (lines 585–586) has $1/2$. The $1/2$ inequality itself is unconditionally true and is proved directly in `numericalRadius_le_max_realPart_imaginaryPart_add_half_rpow`.

## Source & Attribution

- **Title**: *Further norm and numerical radius inequalities for sum of Hilbert space operators*
- **Author(s)**: Davood Afraz, Ramatollah Lashkaripour, Mojtaba Bakherad
- **Copyright**: Copyright © 2023 Davood Afraz, Ramatollah Lashkaripour, Mojtaba Bakherad (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10029 (`arXiv:2301.10029`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: All formal mathematical results (Lemmas 2.1–2.2, Horn's inequality, Theorems 2.3 and 2.8, Corollaries 2.4, 2.5, 2.6, and 2.9, Remark 2.7, Theorems 3.1, 3.3, and 3.4, and Remark 3.2) are formalized on complex Hilbert spaces `H` (`[NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]`) using continuous functional calculus (`cfc`, `CFC.rpow`), `ContinuousLinearMap.modulus`, `ContinuousLinearMap.numericalRadius`, `2 × 2` block operators (`ContinuousLinearMap.blockOp`), and `EuclideanSpace ℂ (Fin 2)` witnesses.
- **Formalization notes & Adjustments**: Theorem 2.3 (`\min_{t>0}` vs `\inf_{t>0}`) is repaired with a compiling counterexample and infimum formulation in `## Formalization Notes`. Where the paper's functional-calculus results assume nonnegativity of `f₁, f₂, g₁, g₂` without using it in the proofs, our theorems omit that unused hypothesis, strictly generalizing the statements.

## Module Structure

| Source Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2: Lemmas 2.1–2.2, Horn's inequality, block-dilation CFC | `Papers/arxiv-2301.10029/Preliminaries.lean` | `blockOp_opNorm_le_matrixNorm`, `symmTwoByTwoMatrix_l2_opNorm`, `norm_comp_le_norm_realPart_comp_swap`, `norm_add_le_norm_modulus_add`, `cfc_blockOp_diag`, `modulus_blockOp_offDiag_adjoint`, `numericalRadius_blockOp_diag`, `sInf_inv_mul_add_mul_Ioi`, `sInf_sqrt_sq_add_sq_Ioi` |
| Section 2: Theorems 2.3 & 2.8, Corollaries 2.4–2.6 & 2.9, Remark 2.7 | `Papers/arxiv-2301.10029/NormInequalities.lean` | `norm_add_le_of_isStarNormal_of_pos`, `norm_add_le_sInf_of_isStarNormal`, `exists_not_min_attained_norm_add`, `norm_add_le_sqrt_of_isStarNormal`, `norm_add_le_ringInverse_of_isStarNormal_of_pos`, `exists_isMinOn_norm_add_of_isUnit_of_isStarNormal`, `norm_add_le_max_norm_ringInverse_of_isStarNormal`, `norm_add_le_max_norm_rpow_of_isStarNormal`, `norm_add_le_of_pos`, `norm_add_le_max_norm_rpow`, `norm_add_le_max_norm_sqrt` |
| Section 3: Theorems 3.1, 3.3 & 3.4, Remark 3.2 | `Papers/arxiv-2301.10029/NumericalRadius.lean` | `numericalRadius_sub_ge_max_numericalRadius_sub_max_norm_rpow`, `norm_sub_ge_max_norm_sub_rpow_of_isStarNormal`, `norm_sub_ge_max_norm_sub_sqrt_of_nonneg`, `numericalRadius_le_half_norm_add_quarter_max`, `numericalRadius_le_half_norm_add_quarter_norm`, `numericalRadius_le_max_realPart_imaginaryPart_add_half_rpow` |
| Package Umbrella | `Papers/arxiv_2301_10029/` | Re-exports `Preliminaries`, `NormInequalities`, `NumericalRadius` |

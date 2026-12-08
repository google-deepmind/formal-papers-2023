# On the generating function and growth of the positive singular braid monoid (`arxiv-2311.00881`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization under standard Lean axioms of *On the generating function and growth of the positive singular braid monoid* by A. L. Anisimov, G. A. Kameneva, and V. V. Vershinin (`arXiv:2311.00881`).

## Formalization Notes

The following four statement discrepancies appear in the compiled LaTeX source `main.tex` (`arXiv:2311.00881`, A. L. Anisimov, G. A. Kameneva, and V. V. Vershinin, *On the generating function and growth of the positive singular braid monoid*). All main theorems of the paper hold as stated; each discrepancy below is accompanied by a compiling Lean witness and a amended theorem.

### 1. Duplicate generator product in the inline length-2 enumeration of $SB_3^+$ (Section 2, lines 335–336)

- **Source location**: `main.tex` (`arXiv:2311.00881`), Section 2, inline display following Corollary 2.3.
- **Note**: The display listing the $14$ elements of length $2$ in $SB_3^+$ prints $x_2 \sigma_2$ twice (`$x_2\sigma_2,  x_2 \sigma_2$`) instead of $x_2 \sigma_1, x_2 \sigma_2$, so the printed list spans only $13$ distinct elements and omits $x_2 \sigma_1$.
- **Lean witness**: `Papers.arxiv_2311_00881.erratum_sec2_len2_list_duplicate` (`Papers/arxiv_2311_00881/ThreeStrandsSeries.lean`) verifies that the printed 14-element list has `toFinset.card = 13`, while `sing 1 * sigma 0` lies in `lengthSlice 3 2` and does not appear in the printed list.
- **Formalized statement**: `Papers.arxiv_2311_00881.sb3LengthTwoList`, `sb3LengthTwoList_nodup`, and `sb3LengthTwoList_toFinset` establish that replacing the first copy of $x_2 \sigma_2$ with $x_2 \sigma_1$ yields a duplicate-free enumeration of all $14$ elements of `lengthSlice 3 2`.

### 2. Non-uniqueness of maximal right divisors for $n \ge 4$ in the Subsection 3.1 predecessor system (Subsection 3.1, lines 349–397, `\label{sys}`–`\label{sysy}`)

- **Source location**: `main.tex` (`arXiv:2311.00881`), Section 3 and Subsection 3.1, definition of $M_n^j$, $\mathrm{Pred}(g_i)$, and equations `\label{sys}`–`\label{sysy}`.
- **Note**: For $n \ge 4$, generators on disjoint pairs of strands commute ($x_1 x_3 = x_3 x_1$, $x_1 \sigma_3 = \sigma_3 x_1$, $x_3 \sigma_1 = \sigma_1 x_3$). Consequently, elements such as $x_1 x_3 \in SB_4^+$ admit two incomparable maximal right divisors ($x_1$ and $x_3$) among $\{g_1, \dots, g_m\}$, so the sets $M_n^j$ overlap rather than partitioning $SB_n^+$. In addition, the stated rule that $\mathrm{Pred}(x_k)$ contains all $x_j$ counts both $(x_1, x_3)$ and $(x_3, x_1)$ (as well as $(x_1, \sigma_3)$ vs $(\sigma_3, x_1)$ and $(x_3, \sigma_1)$ vs $(\sigma_1, x_3)$), predicting $5 + 27 = 32$ elements of length $2$ in $SB_4^+$ instead of the true value $b_2^{[4]} = 29$. (For $n = 3$, no two generators have $|i - j| > 1$, so the Subsection 3.2 system is unaffected.)
- **Lean witness**: `Papers.arxiv_2311_00881.erratum_sec3_four_strands_overlap` (`Papers/arxiv_2311_00881/Rationality.lean`) verifies `sing (n := 4) 0 * sing 2 = sing 2 * sing 0`, proves that `sbCount 4 2 = 29`, and evaluates the Subsection 3.1 length-2 count at $n = 4$ to $32 \ne 29$.
- **Amended proof of Theorem 1**: `Papers.arxiv_2311_00881.sbComplementPresentation_cubeCondition` (`Papers/arxiv_2311_00881/CubeCondition.lean`) and `isSemiringRational_sbGeneratingSeries` (`Papers/arxiv_2311_00881/Rationality.lean`) establish rationality of $f^{[n]}(t)$ for all $n \in \mathbb{N}$ via Dehornoy's cube condition and inclusion–exclusion over conditional right least common multiples.

### 3. Omitted minus sign in the denominator factorization of $f^{[3]}(t)$ (Section 4, lines 500–504)

- **Source location**: `main.tex` (`arXiv:2311.00881`), Section 4, equation `\label{sysx2}`.
- **Note**: Equation `\label{sysx2}` writes
  $$f^{[3]}(t) = \frac{1}{(1-t)(1-3t-t^2+2t^3)} = \frac{1}{2(1-t)(r_1-t)(r_2-t)(r_3-t)}.$$
  Because $2t^3 - t^2 - 3t + 1 = 2(t - r_1)(t - r_2)(t - r_3) = -2(r_1 - t)(r_2 - t)(r_3 - t)$, the right-hand side is missing an overall minus sign; at $t = 0$, the left-hand side equals $1$ while the unsigned right-hand side evaluates to $-1$.
- **Lean witness**: `Papers.arxiv_2311_00881.erratum_sysx2_sign_counterexample` (`Papers/arxiv_2311_00881/GrowthAnalysis.lean`) proves that at $t = 0$ the two sides are unequal ($1 \ne -1$).
- **Formalized statement**: `Papers.arxiv_2311_00881.sb3Rational_eq_neg_prod` proves the signed identity
  $$\frac{1}{(1 - t)(1 - 3t - t^2 + 2t^3)} = -\frac{1}{2(1 - t)(r_1 - t)(r_2 - t)(r_3 - t)}$$
  for all $t \notin \{1, r_1, r_2, r_3\}$.

### 4. Sign of the partial-fraction residue formula for $a_3$ (Section 4, lines 523–525)

- **Source location**: `main.tex` (`arXiv:2311.00881`), Section 4, displayed formula for $a_3$.
- **Note**: The displayed formula writes
  $$a_3 = -\frac{1}{2}\frac{2r_3^2 + r_3 - 2}{(r_3 - r_1)(r_3 - r_2)} \approx 0.5752399310.$$
  Since $r_3 \approx 1.340665322 > 1$, we have $2r_3^2 + r_3 - 2 > 0$, $r_3 - r_1 > 0$, and $r_3 - r_2 > 0$, so the expression with the leading minus sign is strictly negative ($\approx -0.5752399310$), contradicting both the printed positive numerical value and the partial-fraction decomposition.
- **Lean witness**: `Papers.arxiv_2311_00881.erratum_a3_sign_counterexample` (`Papers/arxiv_2311_00881/GrowthAnalysis.lean`) proves that $-\frac{1}{2}\frac{2r_3^2 + r_3 - 2}{(r_3 - r_1)(r_3 - r_2)} < 0$ and therefore cannot serve as the coefficient of $(r_3 - t)^{-1}$ in the partial-fraction expansion.
- **Formalized statement**: `Papers.arxiv_2311_00881.sb3Coeff₃` defines $a_3 = \frac{1}{2}\frac{2r_3^2 + r_3 - 2}{(r_3 - r_1)(r_3 - r_2)}$, and `sb3Coeff₃_pos`, `sb3Coeff₃_bounds`, and `sb3Rational_eq_partialFractions` verify $0.575 < a_3 < 0.576$ and the partial-fraction decomposition.

## Source & Attribution

- **Title**: *On the generating function and growth of the positive singular braid monoid*
- **Author(s)**: A. L. Anisimov, G. A. Kameneva, V. V. Vershinin
- **Copyright**: Copyright © 2024 A. L. Anisimov, G. A. Kameneva, V. V. Vershinin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00881 (`arXiv:2311.00881v2`); DOI: https://doi.org/10.1016/j.jpaa.2024.107641; Journal of Pure and Applied Algebra
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every formalizable definition, proposition, lemma, theorem, and corollary in Sections 1–4 of `main.tex` (`arXiv:2311.00881`) is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Four minor typographical or presentation discrepancies in the source preprint are documented with compiling Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Architecture

| Module | Paper Coverage | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2311_00881/`](Papers/arxiv_2311_00881/) | Top-level export | Re-exports all seven submodule components of `Papers.arxiv_2311_00881` |
| [`Papers/arxiv_2311_00881/Defs.lean`](Papers/arxiv_2311_00881/Defs.lean) | Sections 1 & 2 | `SingularBraidMonoid`, `PositiveSingularBraidMonoid`, `sigma`, `sing`, `wordLen`, `sigmaCount`, `singCount`, `reverseSymm`, `strandRev`, `fromArtinMonoid`, `forgetSingToArtinMonoid`, `toBraidGroup`, `sbCount`, `sbGeneratingSeries`, `sbGeneratingSeriesReal`, `sb3PresentationEquiv` |
| [`Papers/arxiv_2311_00881/ComplementedMonoid.lean`](Papers/arxiv_2311_00881/ComplementedMonoid.lean) | Section 2 & Subsection 3.1 infrastructure | `Complemented.ComplementPresentation`, Dehornoy right-reversing (`RevStep`, `Reverses`), cube condition (`SatisfiesCubeCondition`), `isLeftCancelMul`, `exists_isRightLcm_of_common_mul`, `denomPoly`, `denomPoly_mul_growthSeries`, `isSemiringRational_growthSeries` |
| [`Papers/arxiv_2311_00881/CubeCondition.lean`](Papers/arxiv_2311_00881/CubeCondition.lean) | Section 2 & Subsection 3.1 infrastructure | `sbComp`, `sbComplementPresentation`, `sbComplementEquiv`, `sbComplementPresentation_cubeCondition` |
| [`Papers/arxiv_2311_00881/Rationality.lean`](Papers/arxiv_2311_00881/Rationality.lean) | Section 2 & Subsection 3.1 | `instIsLeftCancelMul`, `instIsRightCancelMul`, `ofGen_mul_eq_ofGen_mul_iff`, `exists_isRightLcm_of_common_mul`, `sbDenomPoly`, `isSemiringRational_sbGeneratingSeries`, `isSemiringRational_sbGeneratingSeriesReal`, `sbDenomPoly_one`, `sbDenomPoly_two`, `sbCount_four_two`, `erratum_sec3_four_strands_overlap` |
| [`Papers/arxiv_2311_00881/ThreeStrands.lean`](Papers/arxiv_2311_00881/ThreeStrands.lean) | Subsection 3.2 (Table 1) | `SB3Cell`, `sb3Factor`, `sb3FactorLen`, `sb3Pred`, `sb3MemCell`, `existsUnique_sb3MemCell`, `sb3CellOf`, `sb3MemCell_iff_exists_pred` |
| [`Papers/arxiv_2311_00881/ThreeStrandsSeries.lean`](Papers/arxiv_2311_00881/ThreeStrandsSeries.lean) | Section 2, Subsection 3.2, Section 4 | `sb3CellSeries`, `sb3CellSeries_g2_eq_g3`, `sb3CellSeries_g4_eq_g5`, `sb3CellSeries_g7_eq_g8`, `sb3DenomPoly_mul_sbGeneratingSeries_three`, `sbCount_three_rec_four`, `sbCount_three_rec_three`, `sbCount_three_initial_values`, `sb3LengthTwoList_toFinset`, `erratum_sec2_len2_list_duplicate`, `sbCount_three_binet`, `hasSum_sbCount_three`, `tendsto_sbCount_three_growthRate` |
| [`Papers/arxiv_2311_00881/GrowthAnalysis.lean`](Papers/arxiv_2311_00881/GrowthAnalysis.lean) | Section 2 & Section 4 | `sb3Cubic`, `sb3DepressedCubic`, `sb3CardanoDiscr`, `sb3Root₁`, `sb3Root₂`, `sb3Root₃`, `sb3Root₁_bounds`, `sb3Root₂_bounds`, `sb3Root₃_bounds`, `sb3Root₂_inv_bounds_tight`, `sb3Cubic_eq_prod`, `sb3Rational_eq_neg_prod`, `sb3Coeff₀`, `sb3Coeff₁`, `sb3Coeff₂`, `sb3Coeff₃`, `sb3Rational_eq_partialFractions`, `erratum_sysx2_sign_counterexample`, `erratum_a3_sign_counterexample` |

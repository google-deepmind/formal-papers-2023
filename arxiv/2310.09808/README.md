# An Alternative Approach to Inverse $\mathcal{Z}$-Transform of Rational Functions

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Vaez, Hosseini, and Jamshidi (`arXiv:2310.09808v3`).

## Formalization Notes

The core theorems and proofs of Vaez, Hosseini, and Jamshidi, *An Alternative Approach to Inverse $\mathcal{Z}$-Transform of Rational Functions* (`arXiv:2310.09808v3`, `main.tex`), are mathematically sound and are formalized verbatim on canonical carriers. During formalization, four minor typographical discrepancies in `arXiv:2310.09808v3` were identified and resolved:

1. **Pole subscript in Eq. (2.3) (`main.tex`, line 94)**
   - **Note**: For a pole $z_i$ of multiplicity $m$, the left-hand side of Eq. (2.3) is printed as $\mathrm{Res}_{z=z_k}(X(z)z^{n-1})$ with subscript $z_k$, while the right-hand side evaluates $\frac{1}{(m-1)!}\lim_{z\to z_i}\frac{d^{m-1}}{dz^{m-1}}[(z-z_i)^m X(z)z^{n-1}]$ at $z_i$.
   - **Resolution**: Formalized with pole $z_i$ on both sides in `Papers.arxiv_2310_09808.residue_rational_mul_zpow` and `Papers.arxiv_2310_09808.tendsto_iteratedDeriv_rational_mul_zpow` (`Papers/arxiv_2310_09808/RationalTransforms.lean`).

2. **Exponent sign in definition of $D_k(z)$ in Jurić's method (`main.tex`, lines 171–174)**
   - **Note**: In the review of Jurić (2023), $D_k(z)$ is printed as $(z - z_k)^{m_k} D(z)$ for $z \neq z_k$ (and $\lim_{z \to z_k}(z - z_k)^{m_k} D(z)$ at $z = z_k$). Since $z_k$ is a root of $D(z)$ of multiplicity $m_k$, multiplying by $(z - z_k)^{m_k}$ would yield $D_k(z_k) = 0$ in the denominator of Eq. (2.8). The intended function removes the $(z - z_k)^{m_k}$ factor from $D(z)$:
     $$D_k(z) = \frac{D(z)}{(z - z_k)^{m_k}} = \prod_{s \neq k} (z - z_s)^{m_s}.$$
   - **Resolution**: Formalized using the product over $s \neq k$ in `Papers.arxiv_2310_09808.juricCoeff` and `Papers.arxiv_2310_09808.juric_partial_fraction` (`Papers/arxiv_2310_09808/RationalTransforms.lean`).

3. **Swapped coefficients $A$ and $B$ in Example 4.2 (`main.tex`, line 370)**
   - **Note**: For $X(z) = \frac{A z + B}{(z^2 - 2az + (a^2 + b^2))^3}$, Corollary 3.4 (Eq. (3.14) with $A_1 = A$, $A_0 = B$) gives $x[n] = A f_0[n + 1] + B f_0[n]$. Line 370 prints $x[n] = A f_0[n] + B f_0[n + 1]$ with $A$ and $B$ interchanged.
   - **Counterexample**: At $A = 1$, $B = 0$, $r = 1$, $\theta = \pi / 2$ (so $X(z) = z / (z^2 + 1)^3$) and $n = 6$, the true sequence value is $x[6] = \text{paperG } 1\ 0\ 1\ (\pi/2)\ 3\ 6 = 0$, whereas $1 \cdot f_0[6] + 0 \cdot f_0[7] = 1 \neq 0$ (`Papers.arxiv_2310_09808.example2_source_display_counterexample` in `Papers/arxiv_2310_09808/Examples.lean`).
   - **Resolution**: Formalized with $x[n] = A f_0[n + 1] + B f_0[n]$ in `Papers.arxiv_2310_09808.example2_proposed_zTransform` and `Papers.arxiv_2310_09808.example2_expanded_eq` (`Papers/arxiv_2310_09808/Examples.lean`).

4. **Trigonometric arguments and sign of $S_1$ in the expanded $k = 3$ display of Example 4.2 (`main.tex`, lines 383–388)**
   - **Note**: Expanding $A f_0[n+1] + B f_0[n]$ for $k = 3$ and $n \ge 6$ via Eq. (3.9) produces
     $$x[n] = A\delta[n - 5] + \frac{r^{n-6} u[n-6]}{16 \sin^5\theta}(S_0 - S_1 + S_2),$$
     where
     $$\begin{aligned}
     S_0 &= A r \binom{n-3}{2}\sin(n\theta) + B \binom{n-4}{2}\sin((n-1)\theta),\\
     S_1 &= A r \binom{n}{1}\binom{n-4}{1}\sin((n-2)\theta) + B \binom{n-1}{1}\binom{n-5}{1}\sin((n-3)\theta),\\
     S_2 &= A r \binom{n}{2}\sin((n-4)\theta) + B \binom{n-1}{2}\sin((n-5)\theta).
     \end{aligned}$$
     In `main.tex` lines 383–388, the sine arguments $\sin((n - 2j)\theta)$ and $\sin((n - 2j - 1)\theta)$ are interchanged between the $A r$ and $B$ terms in $S_0$, $S_1$, and $S_2$ (with $\sin((n - 5)\theta)$ repeated in both terms of $S_2$), and the alternating sign $(-1)^1 = -1$ on $S_1$ is omitted when writing $S_0 + S_1 + S_2$.
   - **Counterexample**: At $A = 1$, $B = 0$, $r = 1$, $\theta = \pi / 2$, and $n = 6$, the unedited display evaluates to $3 / 8$, whereas the true value is $0$ (`Papers.arxiv_2310_09808.example2_source_display_counterexample` in `Papers/arxiv_2310_09808/Examples.lean`).
   - **Resolution**: Formalized with the exact corrected summands `example2S0`, `example2S1`, `example2S2` and alternating signs $S_0 - S_1 + S_2$ in `Papers.arxiv_2310_09808.example2_expanded_eq` (`Papers/arxiv_2310_09808/Examples.lean`).

## Source & Attribution

- **Title**: *An Alternative Approach to Inverse $\mathcal{Z}$-Transform of Rational Functions*
- **Author(s)**: MohammadJavad Vaez, Alireza Hosseini, Kamal Jamshidi
- **Copyright**: Copyright © 2023 MohammadJavad Vaez, Alireza Hosseini, Kamal Jamshidi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09808 (`arXiv:2310.09808v3`, submitted 2023-10-15); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable compiled results in `main.tex` (`arXiv:2310.09808v3`)—covering contour and residue inversion, long-division initial-value properties, Moreira–Basilio's partial fraction table, Jurić's recursive method, real partial fraction expansion, real non-zero pole formulas, the closed-form complex-pole inverse $\mathcal{Z}$-transform formulas (Theorem 3.2, Corollary 3.3, Corollary 3.4), both Appendices A and B, and the worked comparisons in Section 4—are proved unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

Four minor typographical discrepancies in `arXiv:2310.09808v3` (in Eq. (2.3), the prose definition of $D_k(z)$ in Section 2.4, and the expanded display of Example 4.2) are documented with compiling Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Overview

- [`Papers/arxiv_2310_09808/`](Papers/arxiv_2310_09808/): Root module re-exporting all four formalization modules.
- [`Combinatorics.lean`](Papers/arxiv_2310_09808/Combinatorics.lean): Extended integer binomial coefficients (`paperChoose`), falling factorials (`fallingFact`), alternating ball-in-box power sums (`alternating_sum_choose_mul_sub_pow_eq_zero`), and the Appendix A polynomial-interpolation factorization (`internalSumPoly_eq`, `internalSum_eq`, `internalSum_div_factorial_eq`).
- [`RationalTransforms.lean`](Papers/arxiv_2310_09808/RationalTransforms.lean): Multiple-pole residue formula (`residue_rational_mul_zpow`), long-division initial vanishing and leading-coefficient theorems (`long_division_vanishing_of_lt`, `long_division_leading_coeff`), all five cases of Moreira–Basilio Table 1, Jurić's recursive coefficients and partial-fraction inversion (`juricCoeff`, `juric_partial_fraction`, `juric_inverse_zTransform`), existence and uniqueness of real partial fraction decompositions (`real_partial_fraction_existence`, `real_partial_fraction_unique`), and real non-zero pole inverse transforms (`hasUnilateralZTransformOn_real_pole_pow`, `tendsto_real_pole_coeff_zero`).
- [`ComplexPoles.lean`](Papers/arxiv_2310_09808/ComplexPoles.lean): Closed-form real inverse $\mathcal{Z}$-transform sequences `paperF0`, `paperF1`, and `paperG`, initial vanishing (Remark 2), the Appendix B causal-convolution proof (`complexQuadInvSeq_eq_zero_of_lt`), and the Appendix A Cauchy-residue and Leibniz-rule proof of Theorem 3.2 (`hasUnilateralZTransformOn_paperF0`), Corollary 3.3 (`hasUnilateralZTransformOn_paperF1`), and Corollary 3.4 (`hasUnilateralZTransformOn_paperG`).
- [`Examples.lean`](Papers/arxiv_2310_09808/Examples.lean): Worked comparisons across the proposed method, Moreira–Basilio's complex partial fraction method, and Jurić's formula on $X(z) = 1 / (z^2 + 1)$ (Example 4.1) and $X(z) = (A z + B) / (z^2 - 2az + (a^2 + b^2))^3$ (Example 4.2), including the sharp $k = 3$ expansion (`example2_expanded_eq`) and counterexample (`example2_source_display_counterexample`).

## Source Correspondence

| Source (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Section 2.1, Eq. (2.1)–(2.3) (L86–95) | `Complex.HasUnilateralZTransformOn.eq_circleIntegral`, `Complex.HasUnilateralZTransformOn.eq_sum_residue`, `residue_rational_mul_zpow`, `tendsto_iteratedDeriv_rational_mul_zpow` |
| Section 2.2, Eq. (2.5), Eq. (2.6) (L104–110) | `long_division_vanishing_of_lt`, `long_division_leading_coeff` |
| Section 2.3, Table 1 (L123–154) | `hasUnilateralZTransformOn_moreira_origin`, `hasUnilateralZTransformOn_moreira_real_single`, `hasUnilateralZTransformOn_moreira_real_multiple`, `hasUnilateralZTransformOn_moreira_complex_single`, `hasUnilateralZTransformOn_moreira_complex_multiple` |
| Section 2.4, Eq. (2.7)–(2.12) (L160–183) | `fallingFact`, `juricCoeff`, `juricCoeff_zero`, `juricCoeff_one`, `juricCoeff_two`, `juric_partial_fraction`, `juric_inverse_zTransform` |
| Section 3, Real partial fraction expansion Eq. (3.1) (L188–199) | `realLinearFactor`, `realQuadFactor`, `realQuadFactor_irreducible`, `real_partial_fraction_existence`, `real_partial_fraction_unique`, `real_partial_fraction_eval_complex` |
| Section 3.1–3.2, Powers of $z$ (Eq. (3.2)), Theorem 3.1 (Eq. (3.3)–(3.5)), Remark 1 (L203–240) | `Complex.hasBilateralZTransformOn_unitImpulse_add`, `paperChoose`, `chen_chien_wu_unitStep_one`, `chen_chien_wu_unitStep_shift`, `hasUnilateralZTransformOn_real_pole_pow`, `real_pole_pow_eq_symm`, `tendsto_real_pole_coeff_zero` |
| Section 3.3, Theorem 3.2 (Eq. (3.9), L242–253) | `paperF0`, `hasUnilateralZTransformOn_paperF0`, `eq_paperF0_of_hasUnilateralZTransformOn` |
| Section 3.3, Corollary 3.3 (Eq. (3.11), L259–288) | `paperF1`, `hasUnilateralZTransformOn_paperF1`, `eq_paperF1_of_hasUnilateralZTransformOn` |
| Section 3.3, Corollary 3.4 (Eq. (3.14), L291–298) | `paperG`, `paperG_eq_paperF0`, `hasUnilateralZTransformOn_paperG`, `eq_paperG_of_hasUnilateralZTransformOn` |
| Section 3.3, Remark 2 (L325–327) | `paperF0_eq_zero_of_lt`, `paperF0_zero`, `paperF1_eq_zero_of_lt` |
| Section 4, Example 4.1 (Eq. (4.1)–(4.3), L333–367) | `example1_proposed_eval`, `example1_proposed_zTransform`, `example1_moreira_decomp`, `example1_moreira_mul_z`, `example1_moreira_zTransform`, `example1_juric_zTransform`, `example1_methods_agree` |
| Section 4, Example 4.2 (L368–407) | `example2_proposed_zTransform`, `example2S0`, `example2S1`, `example2S2`, `example2_expanded_eq`, `example2_moreira_A11`, `example2_juric_conj_pair`, `example2_source_display_counterexample` |
| Appendix A, Lemma A.1, Lemma A.2, Corollary A.3, Corollary A.4 (Eq. (A.1)–(A.42), L419–654) | `internalSum`, `paperInternalCoeff`, `alternating_sum_choose_mul_sub_pow_eq_zero`, `internalSumPoly_eq`, `internalSum_eq`, `internalSum_div_factorial_eq`, `complexQuadInvSeq_eq_paperF0` |
| Appendix B, Convolution proof of Lemma A.1 (Eq. (B.1), L657–669) | `complexQuadPoly_eval_eq_mul`, `complexQuadInvSeq`, `hasUnilateralZTransformOn_complexQuadInvSeq`, `complexQuadInvSeq_eq_sum_Icc`, `complexQuadInvSeq_eq_zero_of_lt` |

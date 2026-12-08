# Tight Bounds on the Smallest Support Size of Integer Solutions to Linear Equations (`arXiv:2307.08826`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yatharth Dubey and Siyue Liu, *"A Short Proof of Tight Bounds on the Smallest Support Size of Integer Solutions to Linear Equations"* (`arXiv:2307.08826`; published in *Mathematical Programming*, 2025, as *"On the smallest support size of integer solutions to linear equations"*).

## Source & Attribution

- **Title**: *On the smallest support size of integer solutions to linear equations* (arXiv preprint title: *A Short Proof of Tight Bounds on the Smallest Support Size of Integer Solutions to Linear Equations*)
- **Author(s)**: Yatharth Dubey, Siyue Liu
- **Copyright**: Copyright © 2023 Yatharth Dubey, Siyue Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08826 (`arXiv:2307.08826v2`); DOI: https://doi.org/10.1007/s10107-025-02202-7; *Mathematical Programming* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, theorems, corollaries, and remarks in `arXiv:2307.08826` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external axiom assumptions and zero `sorry`s. All declarations reside in `namespace Papers.arxiv_2307_08826`.

For an integer matrix $A \in \mathbb{Z}^{m \times n}$ with column lattice $\mathcal{L}(A) = \{A x \mid x \in \mathbb{Z}^n\}$, define the minimum support size $\min\{\|x\|_0 \mid A x = b,\, x \in \mathbb{Z}^n\}$, the integer linear rank $f(A) = \max_{b \in \mathcal{L}(A)} \min\{\|x\|_0 \mid A x = b,\, x \in \mathbb{Z}^n\}$, and the worst-case bound $h(m, t) = \max_{\|A\|_\infty \le t} f(A)$. Writing $p_i$ for the $i$-th prime ($p_1 = 2, p_2 = 3, \dots$), $\Gamma(A)$ for the largest absolute $m \times m$ subdeterminant of $A$, and $\gcd(A)$ for the greatest common divisor of all $m \times m$ subdeterminants of $A$:

1. **Subdeterminant prime-power bound and tightness (Theorem 2, Theorem 6, Proposition 10)**: Every full-row-rank integer matrix $A \in \mathbb{Z}^{m \times n}$ satisfies
   $$\frac{\Gamma(A)}{\gcd(A)} \ge p_2^m p_3^m \cdots p_{\lfloor f(A)/m \rfloor}^m p_{\lceil f(A)/m \rceil}^{f(A) - m \lfloor f(A)/m \rfloor},$$
   and equality is achieved by explicit full-row-rank block matrices `tightMatrix m k` of arbitrarily large row count $m$ and entrywise supremum norm $\|A\|_\infty > t$.
2. **Truncated prime $\Omega$-function bound (Equation (6), Remark 1)**: Every full-row-rank integer matrix $A \in \mathbb{Z}^{m \times n}$ satisfies
   $$f(A) \le m + \min_{\tau \in \binom{[n]}{m},\, \det(A_\tau) \ne 0} \Omega_m\!\left(\frac{|\det(A_\tau)|}{\gcd(A)}\right).$$
3. **Worst-case support bound parameterized by $m$ and $\|A\|_\infty$ (Corollary 9, Theorem 1)**: Combining Theorem 2 with Hadamard's determinant inequality $|\det(B)| \le (\sqrt{m}\, \|B\|_\infty)^m$ gives $\mathrm{primeSupportBound}(m, h(m, t)) \le (\sqrt{m}\, t)^m$ for $t \ge 1$. Using the elementary odd-prime factorial estimate $(k / e)^k \le k! \le \prod_{i=2}^k p_i$ yields both an explicit uniform bound
   $$h(m, t) \le 18 \cdot \frac{m \log(\sqrt{m}\, t)}{\log \log(\sqrt{m}\, t)} \quad (\sqrt{m}\, t > e)$$
   and the asymptotic estimate $h(m, t) = O\bigl(m \log(\sqrt{m}\, t) / \log \log(\sqrt{m}\, t)\bigr)$ as $\sqrt{m}\, t \to \infty$.

## Module Structure & Source Correspondence

| Module | Paper Sections | Key Formalized Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2307_08826/IntegralIndependence.lean` | Sections 1, 2, 3.1 | `zeroNorm`, `colLattice`, `minSupportSize`, `integerLinearRank` ($f(A)$), `maxMinSupport` ($h(m, t)$), full-row-rank attainment `exists_fullRowRank_integerLinearRank_eq_maxMinSupport`, conic counterparts `intCone`, `realCone`, `IsHilbertBasis`, `nonnegMaxMinSupport` ($g(m, t)$) with $h(m, t) \le g(m, t)$, `IsIntegrallyIndependentMatrix`, Proposition 4 (`isIntegrallyIndependentMatrix_tfae`), and minimum-support column submatrix extraction |
| `Papers/arxiv_2307_08826/UnimodularJacobi.lean` | Sections 1, 2, 3.2 | `submatrixFinset`, `maxSubdet` ($\Gamma(A)$), Fact 1 (`minorGcd_mul_unimodular`) and Fact 2 (`minorGcd_eq_zero_iff_not_linearIndependent_row`), lower-triangular Hermite decomposition `IsLowerHermiteDecomposition` and `exists_isLowerHermiteDecomposition`, Lemma 7 (`det_submatrixFinset_classicalAdjoint`, `det_classicalAdjoint_submatrix_perm`), Corollary 8 (`det_inv_submatrix_unimodular_real`, `natAbs_det_inv_submatrix_unimodular_int`), `nthPrimeOne`, `primeSupportBound`, greedy prime-product optimality `primeSupportBound_le_prod_primes`, and `truncatedPrimeOmega` ($\Omega_m$) |
| `Papers/arxiv_2307_08826/SupportBound.lean` | Sections 1, 2, 3.2 | `hermiteNullBlock`, Lemma 5 (`hermiteNullBlock_properties_of_isIntegrallyIndependentMatrix`), Theorem 6 (`primeSupportBound_le_maxSubdet_div_minorGcd_of_isIntegrallyIndependentMatrix`), Theorem 2 upper bound (`primeSupportBound_le_maxSubdet_div_minorGcd`), and Remark 1 / Equation (6) (`integerLinearRank_le_add_truncatedPrimeOmega`, `integerLinearRank_le_add_sInf_truncatedPrimeOmega`) |
| `Papers/arxiv_2307_08826/TightExample.lean` | Sections 1, 3.4 | Explicit prime-quotient block matrix `tightMatrix` and target `tightTarget`, exact norm, $\gcd(A) = 1$, $\Gamma(A) = \prod_{s=2}^k p_s^m$, $f(A) = k m$, and Proposition 10 (`exists_tight_matrix_of_rows_pos`, `exists_arbitrarily_large_tight_matrix`) |
| `Papers/arxiv_2307_08826/AsymptoticBounds.lean` | Sections 1, 3.3 | Combined Theorem 2 (`subdet_ratio_ge_primeSupportBound_and_tight`), Hadamard's inequality (`abs_det_le_sqrt_mul_norm_pow`), Corollary 9 (`primeSupportBound_maxMinSupport_le_sqrt_mul_pow`), Theorem 1 (`maxMinSupport_le_mul_log_div_log_log`, `maxMinSupport_isBigO`, `maxMinSupport_isBigO_atTop_prod`, `maxMinSupport_isBigO_right`), and concrete evaluation `tightMatrix_two_three_summary` on `tightMatrix 2 3` |
| `Papers/arxiv_2307_08826/` | All sections | Top-level umbrella module re-exporting all submodules |

## Verification

Build and lint the paper umbrella from the workspace root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2307_08826'
```

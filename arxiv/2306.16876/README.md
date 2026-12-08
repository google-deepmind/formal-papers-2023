# Vieta-Lucas Wavelet Based Schemes for the Numerical Solution of the Singular Models (`arXiv:2306.16876v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Shivani Aeri, Rakesh Kumar, Dumitru Baleanu, and Kottakkaran Sooppy Nisar**,
*"Vieta-Lucas Wavelet based schemes for the numerical solution of the singular models"*,
`arXiv:2306.16876v2` (2023).

## Formalization Notes

The notes below record statement discrepancies identified during the Lean 4 formalization of
Shivani Aeri, Rakesh Kumar, Dumitru Baleanu, and Kottakkaran Sooppy Nisar, *"Vieta-Lucas Wavelet
based schemes for the numerical solution of the singular models"*, `arXiv:2306.16876v2`
(`main.tex`).

### 1. Theorem 7.4 (`main.tex`, lines 736–764): Sign Reversal in the Rational Tail Integral and Active-Cell Dilation Factor

#### Source Statement (`arXiv:2306.16876v2`, `main.tex` lines 737–740 and 748–760)

For $M > 2$ and a function $Y$ on $[0, 2]$ satisfying $|Y''(\zeta)| \le H$ (Theorem 7.2),
Theorem 7.4 states

$$\|Y(\zeta) - \bar{Y}(\zeta)\|_{w_s} < H \sqrt{\pi \frac{(M^2 - 2M)\ln M - M^2 \ln(M - 2) + (2\ln(M - 2) - 2)M + 2}{\left(2^{5(2^{k-1} - 1)}\, 5 \ln 2\right) 4M(M - 2)}},$$

derived on lines 748–760 via

$$\|Y(\zeta) - \bar{Y}(\zeta)\|_{w_s}^2 = \sum_{s = 2^{k-1} + 1}^{\infty} \sum_{m = M}^{\infty} \Lambda_{s,m}^2 < H^2 \pi \int_{2^{k-1}}^{\infty} \frac{d\zeta}{2^{5\zeta - 5}} \int_{M - 1}^{\infty} \frac{dz}{(z^2 - 1)^2}.$$

#### Note

Two arithmetic and indexing steps in this derivation affect the displayed right-hand side:

1. **Sign of the definite integral $\int_{M-1}^{\infty} (z^2 - 1)^{-2}\,dz$ (`main.tex` lines 739, 759).**
   The antiderivative of $(z^2 - 1)^{-2}$ on $(1, \infty)$ is
   $F(z) = \frac{1}{4}\left(-\frac{2z}{z^2 - 1} + \ln\frac{z + 1}{z - 1}\right)$, which tends to $0$
   as $z \to \infty$. Evaluating $0 - F(M - 1)$ gives

   $$\int_{M - 1}^{\infty} \frac{dz}{(z^2 - 1)^2} = \frac{2(M - 1) - M(M - 2)\ln\left(\frac{M}{M - 2}\right)}{4M(M - 2)} > 0 \quad (M > 2).$$

   Lines 739 and 759 record $F(M - 1) - 0$ in the numerator, namely
   $(M^2 - 2M)\ln M - M^2\ln(M - 2) + (2\ln(M - 2) - 2)M + 2 = -4M(M - 2)\int_{M-1}^{\infty}(z^2 - 1)^{-2}\,dz$,
   which is strictly negative for every $M > 2$. Consequently, the squared-error bound on line 759
   is nonpositive (`≤ 0`, and `< 0` whenever $H \ne 0$) and the radicand on line 739 is negative.

2. **Summation over the $2^{k-1}$ active dyadic cells versus integration in the dilation exponent (`main.tex` lines 748–759).**
   At fixed resolution $k \ge 1$, the Vieta-Lucas wavelets on $[0, 2)$ are supported on the
   $2^{k-1}$ disjoint cells $s = 1, \dots, 2^{k-1}$ (whereas wavelets with $s > 2^{k-1}$ are
   supported in $[2, \infty)$ and vanish identically on $[0, 2)$). By Parseval's identity, the
   squared weighted $L^2$ truncation remainder of $\bar{Y}(\zeta) = \sum_{s=1}^{2^{k-1}} \sum_{m=0}^{M-1} \Lambda_{s,m}\Upsilon_{s,m}(\zeta)$ is

   $$\|Y - \bar{Y}\|_{W_k}^2 = \sum_{s = 1}^{2^{k-1}} \sum_{m = M}^{\infty} \Lambda_{s,m}^2.$$

   Applying the proven cellwise coefficient bound $|\Lambda_{s,m}|^2 \le H^2 \pi \, 2^{-(5k - 5)} (m^2 - 1)^{-2}$
   (`main.tex` line 714) across the $2^{k-1}$ cells gives the dilation factor
   $2^{k-1} \cdot 2^{-(5k - 5)} = 2^{-4(k - 1)}$ rather than $\left(2^{5(2^{k-1} - 1)} \, 5\ln 2\right)^{-1}$.
   Even after restoring the positive numerator $2(M - 1) - M(M - 2)\ln(M / (M - 2))$, the smooth
   cubic polynomial $Y(\zeta) = \zeta^3 / 12$ on $[0, 2]$ satisfies $Y \in C^{\infty}([0, 2])$ and
   $|Y''(\zeta)| = \zeta / 2 \le 1 = H$ on $[0, 2]$, yet at $k = 5, M = 3$ its weighted $L^2$
   truncation error strictly exceeds the doubly-exponential bound because its $(s = 1, m = 3)$
   wavelet coefficient alone satisfies $\Lambda_{1,3}^2 = \pi / (9 \cdot 2^{38}) > \pi \int_2^{\infty}(z^2 - 1)^{-2}\,dz / (2^{75} \cdot 5\ln 2)$.

#### Formal Counterexamples and Amended Statement

- **Exact integral & negative literal numerator** (`Papers/arxiv-2306.16876/TailEstimates.lean` &
  `Papers/arxiv-2306.16876/Convergence.lean`):
  - `Papers.arxiv_2306_16876.integral_Ioi_inv_sq_sub_one_sq`, `Papers.arxiv_2306_16876.errorTailIntegralVal_pos`
  - `Papers.arxiv_2306_16876.paperLiteralErrorNumerator_eq_neg`, `Papers.arxiv_2306_16876.paperLiteralErrorNumerator_neg`
  - `Papers.arxiv_2306_16876.paperLiteralErrorRadicand_neg`, `Papers.arxiv_2306_16876.not_norm_sq_lt_paperLiteralErrorBound`,
    `Papers.arxiv_2306_16876.not_norm_sq_le_paperLiteralErrorBound_cubicBenchmark`
- **Smooth intended-domain counterexample to the sign-corrected doubly-exponential denominator**
  (`Papers/arxiv-2306.16876/Convergence.lean`):
  - `Papers.arxiv_2306_16876.cubicBenchmark` ($\zeta \mapsto \zeta^3 / 12$),
    `Papers.arxiv_2306_16876.contDiffOn_cubicBenchmark`,
    `Papers.arxiv_2306_16876.abs_iteratedDerivWithin_two_cubicBenchmark_le`,
    `Papers.arxiv_2306_16876.gt_paperDoublyExpErrorBound_cubicBenchmark`
- **Sharp repaired $L^2$ truncation error bounds** (`Papers/arxiv-2306.16876/Convergence.lean`):
  - `Papers.arxiv_2306_16876.norm_sub_truncatedWaveletSeriesLp_lt` (for $1 \le k$, $2 < M$, $0 < H$):
    $$\|Y - \bar{Y}\|_{L^2(W_k)} < \frac{H}{2^{2(k - 1)}} \sqrt{\pi \, \frac{2(M - 1) - M(M - 2)\ln\left(\frac{M}{M - 2}\right)}{4M(M - 2)}}.$$
  - `Papers.arxiv_2306_16876.norm_sub_truncatedWaveletSeriesLp_le` (corresponding weak bound `≤` valid for all $H \in \mathbb{R}$, including $H = 0$).

## Source & Attribution

- **Title**: *Vieta-Lucas Wavelet based schemes for the numerical solution of the singular models*
- **Authors**: Shivani Aeri, Rakesh Kumar, Dumitru Baleanu, and Kottakkaran Sooppy Nisar
- **Copyright**: Copyright © 2023 Shivani Aeri, Rakesh Kumar, Dumitru Baleanu, and Kottakkaran Sooppy Nisar (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2306.16876v2 (`arXiv:2306.16876v2`, submitted 2023-06-29; `math.NA`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is licensed without warranties of any kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of the CC BY 4.0 license (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv-2306.16876/`, `Papers/arxiv_2306_16876/`, and the accompanying documentation (`README.md`) constitute an AI-generated formalization adapted from `arXiv:2306.16876v1`, translating the mathematical definitions, statements, and proofs into Lean 4 and repairing one statement discrepancy in the Section 7 error-bound formula. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every formalizable definition, proposition, lemma, theorem, corollary, remark, and benchmark ODE
solution in Sections 1–8 of `arXiv:2306.16876v2` is formalized and proved in **Lean with standard
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or external
postulates:

- **Sections 2 & 3 — Vieta-Lucas and Shifted Vieta-Lucas Polynomials**: Modeled directly on
  Mathlib's rescaled Chebyshev polynomials of the first kind `Polynomial.Chebyshev.C`. Covers the
  inverse-cosine characterization on $[-2, 2]$, three-term recurrence, explicit formulas up to
  degree $6$, factorial power-basis expansion for $m \ge 1$ (with sharpness at $m = 0$), weighted
  orthogonality on $[-2, 2]$ against $(4 - \zeta^2)^{-1/2}$, formal `PowerSeries` and real-analytic
  generating functions, the second-order Vieta-Lucas differential equation, Rodrigues'
  differentiation formula on $(-2, 2)$, explicit zeros and extrema, monomial-to-Vieta-Lucas
  inversion, orthogonal derivative expansions, and shifted Vieta-Lucas polynomials on $[0, 2]$ with
  weight $(2\zeta - \zeta^2)^{-1/2}$.
- **Sections 4 & 5 — Vieta-Lucas Wavelets and Operational Matrix of Differentiation**: Defines the
  normalized Vieta-Lucas polynomials, the dyadic partition of $[0, 2)$ into $2^{k-1}$ disjoint
  cells, the Vieta-Lucas wavelets $\Upsilon_{s,m}$ and flattened vector $\Upsilon(\zeta)$, the
  global finite piecewise-weighted measure on $[0, 2)$, exact $L^2$-orthonormality, wavelet
  expansion coefficients and truncated series, the $M \times M$ operational block $F$ and
  block-diagonal matrix $D$, pointwise derivative identities off dyadic breakpoints and universal
  right-hand derivative identities at every $\zeta \in \mathbb{R}$, the worked $k = 2, M = 3$
  ($6 \times 6$) example, higher-order operational matrix powers $D^r$, and degree-$< M$ polynomial
  exactness at $k = 1$.
- **Sections 6 & 8 — Singular Differential Equation Schemes and Benchmark Models**: Formalizes the
  second-order singular differential operator $Y''(\zeta) + \frac{\mu}{\zeta} Y'(\zeta) + f(\zeta, Y(\zeta))$,
  initial-value and Dirichlet boundary-value solution predicates with explicit non-vanishing and
  genuine differentiability guards, the origin removable-singularity limit $Y'(\zeta)/\zeta \to Y''(0)$
  when $Y'(0) = 0$, the operational-matrix Collocation, Tau, and Galerkin residual systems,
  verified closed-form exact solutions for all five Section 8 singular models (Examples 8.1–8.5),
  exact $\eta = 5$ ($k = 1, M = 5$) Collocation/Tau/Galerkin recovery of Example 8.3
  ($\zeta^4 - \zeta^3$), and exact $\eta = 3$ ($k = 1, M = 3$) logarithmic-transform recovery of
  Examples 8.4 ($e^{-\zeta^2}$) and 8.5 ($e^{\zeta^2}$). (Numerical floating-point polynomial
  coefficients, error plots, and comparison tables in Sections 8–9 are empirical illustrations and
  are outside formal theorem scope.)
- **Section 7 — $L^2$ Hilbert Basis, Uniform Convergence, and Repaired Truncation Error Bound**:
  Constructs the complete orthonormal `HilbertBasis` of Vieta-Lucas wavelets in
  $L^2([0, 2), \text{waveletMeasure } k)$, proves unconditional $L^2$ wavelet convergence and
  Parseval's remainder identity, proves the dyadic cosine integral formula, integration-by-parts
  coefficient decay bounds, and uniform convergence on $[0, 2)$ for $C^2$ functions on $[0, 2]$,
  proves the improper integral remainder lemma, and provides both compiling counterexamples and the
  sharp repaired $O(2^{-2(k-1)})$ weighted $L^2$ truncation error bound for Theorem 7.4 (see
  `## Formalization Notes`).

## Section-to-Module Mapping

| Source Section (`arXiv:2306.16876v2`) | Lean Module | Highlights |
|:--- |:--- |:--- |
| Sections 2 & 3 (`main.tex:112–305, 416`) | `Papers/arxiv-2306.16876/VietaLucas.lean` | `eval_C_eq_two_mul_cos_arccos`, `C_eq_sum_vietaLucasPowerCoeff`, `integral_eval_C_mul_eval_C_vietaLucasWeight`, `mul_mk_eval_C_eq`, `hasSum_eval_C_mul_pow`, `vietaLucas_ode_real`, `eval_C_eq_rodrigues`, `roots_C_real`, `pow_eq_sum_eval_C`, `shiftedVietaLucas`, `derivative_shiftedVietaLucas_eq_sum` |
| Section 4 (`main.tex:306–362, 390–400, 439–467`) | `Papers/arxiv-2306.16876/Wavelets.lean` | `normalizedVietaLucas`, `waveletSupport`, `vietaLucasWavelet`, `waveletVec`, `waveletMeasure`, `integral_vietaLucasWavelet_mul_waveletMeasure`, `waveletCoeff`, `truncatedWaveletSeries` |
| Section 5 (`main.tex:363–500`) | `Papers/arxiv-2306.16876/OperationalMatrix.lean` | `omBlock`, `operationalMatrix`, `hasDerivAt_waveletVec_of_notMem_breakpoints`, `hasDerivWithinAt_waveletVec_Ici`, `operationalMatrix_two_three_apply`, `iteratedDeriv_waveletVec_of_notMem_breakpoints`, `exists_waveletExpansion_of_natDegree_lt` |
| Sections 1 & 8 ODEs (`main.tex:91–103, 504–515, 766–905`) | `Papers/arxiv-2306.16876/SingularODEs.lean` | `singularDiffOp`, `IsSingularIVPSolutionOn`, `IsSingularBVPSolutionOn`, `tendsto_deriv_div_self_nhdsNE_zero`, `isSingularIVPSolutionOn_ex1Exact`, `isGeneralSingularODESolutionOn_ex2Exact`, `isSingularIVPSolutionIoi_ex3Exact`, `isSingularIVPSolutionOn_ex4Exact`, `isSingularIVPSolutionOn_ex5Exact` |
| Sections 6 & 8 Schemes (`main.tex:501–603, 838–905`) | `Papers/arxiv-2306.16876/WaveletSchemes.lean` | `waveletResidual`, `waveletResidual_eq_singularDiffOp_sub`, `IsCollocationIVPSolution`, `IsTauIVPSolution`, `IsGalerkinSolution`, `isCollocationIVPSolution_ex3`, `isTauIVPSolution_ex3`, `isGalerkinSolution_ex3`, `exp_waveletApprox_ex4`, `exp_waveletApprox_ex5` |
| Section 7 Tail & Cosine Estimates (`main.tex:673–760`) | `Papers/arxiv-2306.16876/TailEstimates.lean` | `tsum_le_integral_Ioi_of_antitoneOn`, `integral_Ioi_inv_sq_sub_one_sq`, `paperLiteralErrorNumerator_neg`, `abs_integral_dyadicCosPoint_mul_cos_le` |
| Section 7 Convergence & Error Bounds (`main.tex:605–764`) | `Papers/arxiv-2306.16876/Convergence.lean` | `vietaLucasWaveletHilbertBasis`, `hasSum_vietaLucasWaveletLp_nat`, `tendstoUniformlyOn_truncatedWaveletSeries`, `gt_paperDoublyExpErrorBound_cubicBenchmark`, `norm_sub_truncatedWaveletSeriesLp_lt` |
| Umbrella Export | `Papers/arxiv_2306_16876/` | Re-exports all seven modules |

# Some Expansion Formulas for Brenke Polynomial Sets (`arXiv:2301.13643v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified in `BrenkeExpansion.tex` (`arXiv:2301.13643v1`, *Some Expansion Formulas for Brenke Polynomial Sets*, by H. Chaggara, A. Gahami, and N. Ben Romdhane) together with their amended formulations and machine-checked counterexamples in `Papers/arxiv-2301.13643/ErrataCounterexamples.lean`.

### 1. Beta Prefactor in Multi-Variable Hypergeometric Integral Representation (Section 2.3.1, Proposition 2.2, Eq. 2.16)

- **Source location**: `BrenkeExpansion.tex`, Section 2.3.1, Proposition 2.2, Eq. (2.16) (line 357) and its proof (line 372).
- **Source statement**: For $\theta(x^n) = \prod_{i=1}^p \frac{(\gamma_i)_n}{(\delta_i)_n} x^n$ with $0 < \Re(\gamma_i) < \Re(\delta_i)$, Eq. (2.16) writes the prefactor $\prod_{i=1}^p \frac{1}{\beta(\gamma_i, \delta_i)}$ in front of $\int_{]0,1[^p} \prod_{i=1}^p u_i^{\gamma_i-1}(1-u_i)^{\delta_i-\gamma_i-1} \,{}_rF_s\bigl((\alpha_r); (\beta_s); x\prod_{i=1}^p u_i\bigr)\,du_1\cdots du_p$ (and line 372 swaps $\gamma_p$ and $\delta_p$ in the exponents).
- **Counterexample**: Setting $p = 1$, $r = s = 0$, $\gamma_1 = 1$, $\delta_1 = 2$ ($0 < \Re(\gamma_1) < \Re(\delta_1)$), and $x = 0$ ($|x| < 1$), the true left-hand side is $\theta({}_0F_0)(0) = {}_1F_1(1; 2; 0) = 1$ and the integral equals $\beta(1, 1) = 1$, whereas the source prefactor $1/\beta(1, 2) = 2$ yields $2 \ne 1$. Formalized in `Papers.arxiv_2301_13643.counterexample_eq_2_17`.
- **Formalized statement**: The prefactor is $\prod_{i=1}^p \frac{1}{\beta(\gamma_i, \delta_i - \gamma_i)}$, formalized in `Papers.arxiv_2301_13643.transferSeries_multi_hyp_integral`.

### 2. Denominator in Single-Parameter Hypergeometric $XD$-Expansion (Section 2.3.2, Proposition 2.3, Eq. 2.20)

- **Source location**: `BrenkeExpansion.tex`, Section 2.3.2, Proposition 2.3, Eq. (2.20) (line 405).
- **Source statement**: For $\theta(x^n) = \frac{(\gamma)_n}{(\delta)_n} x^n$, Eq. (2.20) writes $\theta = \sum_{k=0}^\infty \frac{(-1)^k}{k!} \frac{(\delta - \gamma)_k}{(\gamma)_k} X^k D^k$.
- **Counterexample**: Taking $\gamma = 1$, $\delta = 3$ ($0 < \Re(\gamma) < \Re(\delta)$) and $f(x) = x$, the true value is $\theta(x) = \frac{(1)_1}{(3)_1} x = \frac{1}{3} x$, whereas the source operator with denominator $(\gamma)_k$ evaluates to $x - \frac{(2)_1}{(1)_1} x = -x \ne \frac{1}{3} x$. Formalized in `Papers.arxiv_2301_13643.counterexample_eq_2_21`.
- **Formalized statement**: Substituting Chu–Vandermonde summation (Eq. 2.21, ${}_2F_1(-k, \gamma; \delta; 1) = (\delta - \gamma)_k / (\delta)_k$) into Eq. (2.18) yields denominator $(\delta)_k$, formalized in `Papers.arxiv_2301_13643.transferPoly_single_hyp_eq_xdExpansion`.

### 3. Denominator Index and Summation Upper Bound in GGHPS Linearization (Section 4.2, unnumbered display)

- **Source location**: `BrenkeExpansion.tex`, Section 4.2, unnumbered displayed equation (lines 986–991) and the $N$-fold product extension (lines 995–1011).
- **Source statement**: The Section 4.2 linearization display writes $\gamma_{\mu_2}(j - r(d+1))$ instead of $\gamma_{\mu_2}(j - m(d+1))$ in the denominator of the $(n, m)$ summand, and omits the upper bound $m + n \le r$ (and $s_1 + \cdots + s_N \le r$ in the $N$-fold product sum) required for $(r - m - n)!$ to be defined.
- **Counterexample**: For $d = 1$, $a_1 = a_2 = a_3 = 1$, $\mu_1 = \mu_2 = \mu_3 = 0$, $i = 2$, $j = 2$, and $r = 2$, the true linearization coefficient is $L_{2,2}(0) = 8$, whereas the source expression with $\gamma_{\mu_2}(j - r(d+1))$ evaluates to $16 \ne 8$ (and at $r = 1$ even with $m + n \le r$ imposed, it evaluates to $-18 \ne -8$). Formalized in `Papers.arxiv_2301_13643.counterexample_eq_4_11_unbounded` and `Papers.arxiv_2301_13643.counterexample_eq_4_11_bounded`.
- **Formalized statement**: The denominator is $\gamma_{\mu_2}(j - m(d+1))$ and the inner summation is restricted to $m + n \le r$ (respectively $s_1 + \cdots + s_N \le r$), formalized in `Papers.arxiv_2301_13643.linCoeff_gghPoly` and `Papers.arxiv_2301_13643.prod_gghPoly_eq_sum`.

### 4. Generating Function Exponent for Generalized Hermite Polynomials (Section 4.3, Eq. 4.8)

- **Source location**: `BrenkeExpansion.tex`, Section 4.3, Eq. (4.8) (line 1018).
- **Source statement**: Eq. (4.8) (line 1018) prints $e^{-t^{d+1}} \exp_\mu(2 x t) = \sum_{n=0}^\infty \frac{H_n^\mu(x)}{n!} t^n$.
- **Formalized statement**: As specified in Eq. (4.2) ($H_n^\mu(x) = Q_n^{(2)}(2x, -1, \mu)$, i.e., $d = 1$ and $a = -1$) and used on line 1036 of the proof ($e^{-t^2} \theta(t^m e^{t^2})$), the exponential factor is $e^{-t^2}$. Formalized in `Papers.arxiv_2301_13643.genHermitePoly` and `Papers.arxiv_2301_13643.genHermitePoly_def`.

## Source & Attribution

- **Title**: *Some Expansion Formulas for Brenke Polynomial Sets*
- **Author(s)**: H. Chaggara, A. Gahami, and N. Ben Romdhane
- **Copyright**: Copyright © 2023 H. Chaggara, A. Gahami, and N. Ben Romdhane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13643 (`arXiv:2301.13643v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of every definition, proposition, theorem, corollary, and proof in `BrenkeExpansion.tex` (`arXiv:2301.13643v1`), inside `namespace Papers.arxiv_2301_13643`.

All theorems, lemmas, and counterexamples are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms. Where the compiled LaTeX source contains minor typographical or index discrepancies (specifically in Eq. 2.16, Eq. 2.20, the unnumbered Section 4.2 linearization display, and Eq. 4.8), the main theorems formalize the mathematically amended statements and `ErrataCounterexamples.lean` provides machine-checked counterexamples to the literal source expressions (see `## Formalization Notes`).

## Module Map

| Module | Paper Section(s) | Key Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv-2301.13643/Defs.lean` | §1 & §2.1 (Eqs. 1.1–1.4, 2.1–2.9) | `IsPolynomialSet`, `polyCoords`, `connCoeff`, `linCoeff`, `brenkePoly`, `brenkeGenSeries`, `isPolynomialSet_brenkePoly`, `loweringOp`, `evalPowerSeriesOp`, `transferPolyMap`, `transferPoly`, `transferSeries`, `transferSeries_mul_series`, `transferSeries_eq` |
| `Papers/arxiv-2301.13643/Operators.lean` | §2.2 & §2.3 (Props. 2.1–2.4, Eqs. 2.10–2.30) | `pochhammer`, `xdCoeff`, `transferPoly_eq_xdExpansion` (Prop. 2.1), `genHypergeomSeries`, `genHypergeom`, `transferSeries_multi_hyp_integral` (Prop. 2.2, Eq. 2.16), `transferPoly_hyp_eq_xdExpansion` (Eq. 2.18), `transferSeries_hypergeom_integral` (Prop. 2.3, Eq. 2.19), `chuVandermonde` (Eq. 2.21), `dunklFact`, `dunklExpSeries`, `transferSeries_dunkl_integral` (Prop. 2.4, Eq. 2.26), `dunklIntertwining` (Eq. 2.30) |
| `Papers/arxiv-2301.13643/ConnectionLinearization.lean` | §3.1 & §3.2 (Thms. 3.1–3.2, Eqs. 3.1–3.12) | `brenke_connCoeff_genSeries` (Thm. 3.1), `connCoeff_brenke`, `brenkePoly_eq_sum_monomial`, `monomial_eq_sum_brenkePoly`, `appell_connCoeff_genSeries`, `coeff_appell_connCoeff`, `genTransOp`, `genTransOp_brenkePoly`, `appellSeriesOp_genTransOp_brenkePoly`, `brenkePoly_comp_C_mul_X`, `connCoeff_brenke_comp_C_mul_X`, `brenke_linCoeff_genSeries` (Thm. 3.2), `appell_linCoeff_genSeries` (Carlitz), `hermitePoly_mul_eq_sum` (Feldheim), `linCoeff_brenke` |
| `Papers/arxiv-2301.13643/GouldHopper.lean` | §4.0 & §4.1 (Thm. 4.1, Prop. 4.2, Eqs. 4.1–4.7) | `gghSeries`, `gghPoly`, `gghPoly_fold_symmetry` (§4.0), `gghPoly_eq_hermitePoly`, `gouldHopperPoly`, `genHermitePoly` (Eq. 4.2), `gghPoly_connCoeff_eq_sum` (Thm. 4.1, Eq. 4.3), `gghPoly_connCoeff_integral_rep` (Prop. 4.2), `gghPoly_eq_sum_monomial` (Eq. 4.4), `monomial_eq_sum_gghPoly` (Eq. 4.5), `genTransOp_gghPoly` (Eq. 4.6), `genTransOp_gghPoly_conv` (Eq. 4.7), `hermitePoly_runge_conv`, `gghPoly_comp_C_mul_X` (§4.1) |
| `Papers/arxiv-2301.13643/GeneralizedHermite.lean` | §4.2 & §4.3 (Prop. 4.3, Eqs. 4.8–4.9) | `linCoeff_gghPoly_eq_zero_of_not_dvd`, `linCoeff_gghPoly` (§4.2), `prod_gghPoly_eq_sum`, `normGenHermitePoly`, `connCoeff_genHermitePoly`, `connCoeff_genHermitePoly_real`, `normGenHermitePoly_conn`, `normGenHermitePoly_conn_real` (Prop. 4.3, Eq. 4.9) |
| `Papers/arxiv-2301.13643/ErrataCounterexamples.lean` | §2.3 & §4.2 formalization notes witnesses | `counterexample_eq_2_17`, `counterexample_eq_2_21`, `counterexample_eq_4_11_unbounded`, `counterexample_eq_4_11_bounded` |
| `Papers/arxiv_2301_13643/` | Root re-export | Re-exports all six leaf modules under `Papers.arxiv_2301_13643` |

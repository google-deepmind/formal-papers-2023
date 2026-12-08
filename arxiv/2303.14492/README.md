# Formalization of `arXiv:2303.14492v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Bakir Farhi, *Characterization of the Bernoulli polynomials via the Raabe functional equation* (`arXiv:2303.14492v1`, `main.tex`).

## Formalization Notes

The notes below record two mathematical statement discrepancies encountered when formalizing `arXiv:2303.14492v1` (`main.tex`), together with compiling counterexamples on the paper's objects and the corresponding repaired formal statements under standard Lean axioms.

### 1. One-sided vs. two-sided asymptotic condition at infinity (Remarks 3.7 (item 2), `main.tex:401`)

- **Compiled source statement (`main.tex:401`)**: Item 2 of Remarks 3.7 states that the hypothesis "$\lim_{h \to 0} \frac{\int_h^{h+1} f(t)\,dt}{h^n}$ exists" in Theorem 3.6 can be replaced by the one-sided asymptotic condition "$\lim_{y \to +\infty} \frac{f(y)}{y^n}$ exists".
- **Note**:
  - When $n \in \{0, 1\}$, existence of the one-sided limit $\lim_{y \to +\infty} f(y)/y^n$ in $\overline{\mathbb{R}}$ is indeed equivalent to the decomposition $f = c B_n + \tau$ (`Papers.arxiv_2303_14492.continuous_satisfiesRaabe_iff_of_tendsto_div_pow_atTop_of_le_one`, [ContinuousSolutions.lean](Papers/arxiv_2303_14492/ContinuousSolutions.lean)).
  - For $n = 2$ and every integer $a \ge 2$, the one-sided hypothesis does not suffice. Define the piecewise-linear continuous function
    $$f(x) = \sum_{j = 0}^{\lceil -x \rceil - 1} \min(x + j, 0)$$
    (`Papers.arxiv_2303_14492.halfLineRaabeCounterexample`). Then $f$ is continuous on $\mathbb{R}$ (`continuous_halfLineRaabeCounterexample`), solves $(\mathbb{E}_{2, a})$ on $\mathbb{R}$ for every $a \ge 1$ (`halfLineRaabeCounterexample_satisfiesRaabe`), and vanishes identically on $[0, +\infty)$ so $\lim_{y \to +\infty} f(y)/y^2 = 0$ (`tendsto_halfLineRaabeCounterexample_div_sq_atTop`), yet cannot be written as $c B_2 + \tau$ with $\tau$ $1$-periodic (`not_bernoulli_add_periodic_halfLineRaabeCounterexample`, `exists_continuous_satisfiesRaabe_two_tendsto_atTop_not_decomp`), because $f(-1) = -1$ whereas $f(0) = f(1) = f(2) = 0$ (and $\lim_{y \to -\infty} f(y)/y^2 = -1/2 \ne 0$, giving distinct one-sided limits $0$ and $-1/2$ for $h^{-2} \int_h^{h+1} f(t)\,dt$ as $h \to 0^+$ and $h \to 0^-$).
- **Formalization**: Requiring existence of the two-sided limit $\lim_{\lvert y \rvert \to +\infty} f(y)/y^n$ in $\overline{\mathbb{R}}$ (along `Filter.cocompact ℝ`, i.e., `Filter.atBot ⊔ Filter.atTop`) restores the equivalence in Theorem 3.6 for every $n \in \mathbb{N}_0$ and every $a \ge 2$ (`Papers.arxiv_2303_14492.continuous_satisfiesRaabe_iff_of_tendsto_div_pow`, [ContinuousSolutions.lean](Papers/arxiv_2303_14492/ContinuousSolutions.lean)).

### 2. Convergence threshold for the odd-part Fourier example $f_2$ (Examples 3.9, `main.tex:477, 483`)

- **Compiled source statement (`main.tex:477, 483`)**: Examples 3.9 (following Theorem 3.8) introduces a fixed positive integer $n$ "which we take $\ge 2$ if necessary" and defines
  $$f_2(x) := \sum_{k = 1}^{+\infty} \frac{\mathrm{odd}(k)}{k^n} \cos(2\pi k x) \qquad (\forall x \in \mathbb{R}),$$
  where $\mathrm{odd}(k)$ is the odd part of $k$.
- **Note**: While $n \ge 2$ gives everywhere absolute convergence for $f_1$ (since $s_2(k) \le \lfloor \log_2 k \rfloor + 1$) and $n \ge 1$ suffices for the lacunary series $f_3$, for $f_2$ at $n = 2$ and $x = 0$ the odd-indexed summands satisfy $\mathrm{odd}(2m + 1) / (2m + 1)^2 \cdot \cos(0) = 1 / (2m + 1)$. Hence the partial sums $\sum_{k = 1}^N (\mathrm{odd}(k)/k^2) \cos(2\pi k \cdot 0)$ diverge to $+\infty$ (`Papers.arxiv_2303_14492.exampleFunc2_partialSum_two_zero_tendsto_atTop`), fail to converge to any real limit (`exampleFunc2_two_zero_not_convergent`), and the defining series is not summable at $(n, x) = (2, 0)$ (`not_summable_exampleFunc2_two_zero`, [FourierExamples.lean](Papers/arxiv_2303_14492/FourierExamples.lean)).
- **Formalization**: Everywhere absolute convergence of the series defining $f_2$, its trigonometric Fourier expansion, membership in $(\mathbb{E}_{n, 2})$, and non-membership in $(\mathbb{E}_{n, a})$ for $a \ge 2$ not a power of $2$ hold for all $n \ge 3$ (`exampleFunc2_hasTrigFourierExpansion`, `exampleFunc2_satisfiesRaabe_two`, `exampleFunc2_not_satisfiesRaabe`, [FourierExamples.lean](Papers/arxiv_2303_14492/FourierExamples.lean)).

## Source & Attribution

- **Title**: *Characterization of the Bernoulli polynomials via the Raabe functional equation*
- **Author(s)**: Bakir Farhi
- **Copyright**: Copyright © 2023 Bakir Farhi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14492 (`arXiv:2303.14492v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, intermediate lemma, theorem, corollary, remark, and example in `main.tex` is formalized inside `namespace Papers.arxiv_2303_14492` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatized theorems.
- Two mathematical statement discrepancies identified in `arXiv:2303.14492v1`—together with compiling counterexamples on the paper's genuine carriers and sharp amended theorems—are documented in `## Formalization Notes`:
  1. In Remarks 3.7 (item 2) (`main.tex:401`), the one-sided limit $\lim_{y \to +\infty} f(y)/y^n$ suffices for $n \le 1$ (`continuous_satisfiesRaabe_iff_of_tendsto_div_pow_atTop_of_le_one`), fails at $n = 2$ as witnessed by `halfLineRaabeCounterexample` (`exists_continuous_satisfiesRaabe_two_tendsto_atTop_not_decomp`), and is repaired for all $n \in \mathbb{N}_0$ via the two-sided `Filter.cocompact ℝ` limit (`continuous_satisfiesRaabe_iff_of_tendsto_div_pow`).
  2. In Examples 3.9 (`main.tex:477, 483`), the series for $f_2$ diverges to $+\infty$ at $n = 2, x = 0$ (`exampleFunc2_partialSum_two_zero_tendsto_atTop`, `not_summable_exampleFunc2_two_zero`), and everywhere convergence holds for $n \ge 3$ (`exampleFunc2_hasTrigFourierExpansion`, `exampleFunc2_satisfiesRaabe_two`, `exampleFunc2_not_satisfiesRaabe`).
- For Example 3.11, $x \mapsto \log(2\lvert\sin(\pi x)\rvert)$ (`main.tex:533-539`), whose Fourier series converges on $\mathbb{R} \setminus \mathbb{Z}$, the functional equation $(\mathbb{E}_{1, a})$ is formalized on the exact singularity-avoiding domain $\mathbb{R} \setminus \frac{1}{a}\mathbb{Z}$ via `SatisfiesRaabeOn` (`logTwoAbsSin_satisfiesRaabeOn`, `fourier_satisfiesRaabeOn_iff`, `fourier_satisfiesRaabeOn_all_iff`).

## Module Map

All modules live under [Papers/arxiv_2303_14492/](Papers/arxiv_2303_14492/).

| Module | Source Coverage | Key Declarations (`Papers.arxiv_2303_14492`) |
|:--- |:--- |:--- |
| [Defs.lean](Papers/arxiv_2303_14492/Defs.lean) | Section 1 ((1.1), $(\mathbb{E}_{n, a})$, (1.6)) & Section 2 (Lemmas 2.1–2.3, Remark 2.4) | `SatisfiesRaabe`, `SatisfiesRaabeOn`, `PolySatisfiesRaabe`, `bernoulliPolyC_generating_function`, `bernoulliFun_satisfiesRaabe`, `carlitz_bernoulli_symm`, `raabeSubmodule`, `SatisfiesRaabe.deriv`, `SatisfiesRaabe.mul`, `satisfiesRaabe_forall_iff_prime` |
| [PolynomialAnalytic.lean](Papers/arxiv_2303_14492/PolynomialAnalytic.lean) | (1.2), Theorem 3.1 ($\mathbb{C}[X]$ and $\mathbb{R}[X]$), Theorem 3.2 (entire/analytic) | `bernoulliPolyC_derivative_succ`, `poly_satisfiesRaabe_iff`, `real_poly_satisfiesRaabe_iff`, `monic_poly_satisfiesRaabe_iff`, `entire_satisfiesRaabe_zero_eq_const`, `entire_satisfiesRaabe_iff`, `analytic_satisfiesRaabe_iff` |
| [ContinuousZero.lean](Papers/arxiv_2303_14492/ContinuousZero.lean) | (1.3), (3.3), Theorem 3.3 ($\mathscr{C}^0$ at $n = 0$), Remark 3.4 ($\mathbf{1}_{\mathbb{Q}}$), Corollary 3.5 ($\mathscr{C}^n$) | `bernoulliFun_add_one_sub`, `tendsto_leftRiemannSum_pow`, `continuous_satisfiesRaabe_zero_iff`, `indicatorRat_satisfiesRaabe_zero`, `not_const_indicatorRat`, `contDiff_satisfiesRaabe_iff` |
| [ContinuousSolutions.lean](Papers/arxiv_2303_14492/ContinuousSolutions.lean) | Theorem 3.6 ((3.8), (3.6)), Remarks 3.7 (items 1–3), Remarks 3.7 (item 2) counterexample & repair | `continuous_satisfiesRaabe_iff_of_tendsto_integral_div`, `tendsto_integral_div_zero_of_continuous`, `continuous_satisfiesRaabe_iff_of_tendsto_div_pow`, `continuous_satisfiesRaabe_iff_of_tendsto_div_pow_atTop_of_le_one`, `halfLineRaabeCounterexample`, `exists_continuous_satisfiesRaabe_two_tendsto_atTop_not_decomp`, `not_tendsto_sin_two_pi_atTop`, `periodic_continuous_isLittleO_pow`, `periodic_eq_zero_of_isLittleO_one` |
| [FourierSeries.lean](Papers/arxiv_2303_14492/FourierSeries.lean) | Trivial $a = 1$ case & $L^1([0,1])$ trigonometric Fourier-series framework | `satisfiesRaabe_one`, `satisfiesRaabeOn_one`, `trigPartialSum`, `HasTrigFourierExpansionOn`, `hasTrigFourierExpansionOn_of_summable` |
| [LogSinFourier.lean](Papers/arxiv_2303_14492/LogSinFourier.lean) | Pointwise & $L^1([0,1])$ Fourier expansion of $\log(2\lvert\sin(\pi x)\rvert)$ | `periodic_logTwoAbsSin`, `logTwoAbsSin_fourier_series`, `intervalIntegrable_logTwoAbsSin`, `integral_logTwoAbsSin`, `integral_logTwoAbsSin_mul_sin`, `two_mul_integral_logTwoAbsSin_mul_cos`, `hasTrigFourierExpansionOn_logTwoAbsSin` |
| [BernoulliFourier.lean](Papers/arxiv_2303_14492/BernoulliFourier.lean) | (1.4), (1.5), and linear-combination bridge for Corollary 3.10 | `conjugateBernoulliPartialSum`, `conjugateBernoulliFun`, `bernoulliFun_eq_trigSeries`, `conjugateBernoulliFun_eq_tsum`, `conjugateBernoulliFun_one_eq_neg_log_div_pi`, `bernoulliFun_fourier_coeffs`, `conjugateBernoulliFun_fourier_coeffs`, `tendsto_bernoulli_comb_partialSum`, `fourier_coeffs_of_eq_bernoulli_comb` |
| [FourierSolutions.lean](Papers/arxiv_2303_14492/FourierSolutions.lean) | Theorem 3.8 & Corollary 3.10 (on $\mathbb{R}$ and on $\mathbb{R} \setminus \mathbb{Z}$) | `hasTrigFourierExpansionOn_satisfiesRaabe_coeff`, `fourier_satisfiesRaabe_iff`, `fourier_satisfiesRaabeOn_iff`, `fourier_satisfiesRaabe_all_iff`, `fourier_satisfiesRaabe_all_iff_bernoulli`, `fourier_satisfiesRaabeOn_all_iff`, `fourier_satisfiesRaabeOn_all_iff_bernoulli` |
| [FourierExamples.lean](Papers/arxiv_2303_14492/FourierExamples.lean) | Examples 3.9 ($f_1, f_2, f_3$, $\mathscr{C}^{n-1} \setminus \mathscr{C}^n$ regularity of $f_3$) & Example 3.11 ($\log(2\lvert\sin(\pi x)\rvert)$) | `binaryDigitSum`, `exampleFunc1_satisfiesRaabe_two`, `exampleFunc1_not_satisfiesRaabe_three`, `oddPartNat`, `exampleFunc2_partialSum_two_zero_tendsto_atTop`, `exampleFunc2_satisfiesRaabe_two`, `powTwoIndicator`, `exampleFunc3_eq_lacunary`, `exampleFunc3_contDiff_sub_one`, `exampleFunc3_not_contDiff`, `logTwoAbsSin_satisfiesRaabeOn` |

# Fractional Integration and Differentiation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Oleg Yaremko and Andrey Yachmenev, *Fractional integration and differentiation* (`arXiv:2309.03207v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The following statement discrepancies were identified in `main.tex` (`arXiv:2309.03207v1`, submitted 2023-08-18) during formalization. Each item is accompanied by a compiling counterexample in [`Errata.lean`](Papers/arxiv_2309_03207/Errata.lean) and an adjusted formulation in the main formalization modules:

1. **Lower limit of integration in Equation `(1.1)` (`main.tex:36-38`)**:
   - *Source statement*: Equation `(1.1)` displays $I^\alpha f(x) = \frac{1}{\Gamma(\alpha)} \int_\alpha^x f(t)(x - t)^{\alpha - 1}\,dt$ with lower limit $\alpha$ rather than $0$ (or a general basepoint $a$).
   - *Discrepancy*: Subsequent formulas such as `(1.11)` integrate from $0$ to $x$. Setting the lower limit to $\alpha$ causes $I^\alpha f(\alpha) = 0$ identically; for $f(t) = 1$ and $\alpha = x = 1/2$, $\int_{1/2}^{1/2} (1/2 - t)^{-1/2}\,dt = 0$ whereas $\frac{1}{\Gamma(1/2)} \int_0^{1/2} (1/2 - t)^{-1/2}\,dt = \frac{(1/2)^{1/2}}{\Gamma(3/2)} \neq 0$ (`counterexample_eq_1_1_lower_limit` in `Errata.lean`). The formalization uses `MeasureTheory.riemannLiouvilleIntegral α 0 f x` anchored at $0$.

2. **Convergence criteria for Equations `(1.7)` and `(1.13)` (`main.tex:73, 148`)**:
   - *Source statement*: Line 73 states that $f \in C^\infty \lor \lim_{n \to \infty} f^{(n)}(x)/n! = 0$ suffices for the series representation `(1.7)` of $\int_0^x f(t)\,dt$, and line 148 states that $f \in C^\infty \lor \lim_{n \to \infty} \binom{\alpha}{n} f^{(n)}(x)/\Gamma(n + 1 - \alpha) = 0$ suffices for `(1.13)`.
   - *Discrepancy*: Smoothness ($C^\infty$) and pointwise vanishing of all derivatives at $x$ do not force the Taylor remainder on $[0, x]$ to vanish. For a smooth compactly supported bump function `smoothCompactBump : ContDiffBump (1 / 2 : ℝ)` supported in $(1/8, 7/8)$, every derivative at $x = 1$ is $0$, so both series `(1.7)` and `(1.13)` sum to $0$, whereas $\int_0^1 f(t)\,dt > 0$ (`counterexample_smooth_bump_eq_1_7`) and $D_{0^+}^{1/2} f(1) < 0$ (`counterexample_smooth_bump_eq_1_13` in `Errata.lean`). The formalization establishes `(1.7)` and `(1.13)` for real-analytic functions whose power series at $x$ converges on a ball covering $[0, x]$ (`hasSum_ibpIntTerm_of_hasFPowerSeriesOnBall` in `SeriesIntegration.lean`, `hasSum_rlDerivSeriesTerm` in `FractionalSeries.lean`).

3. **Growth-exponent set $N_n$ in Section 4 (`main.tex:152-154`)**:
   - *Source statement*: Section 4 defines $N_n = \{\omega_n \in \mathbb{R} \mid \exists h \in \mathbb{R} : \binom{\alpha}{n} \frac{f^{(n)}(z)}{\Gamma(n + 1 - \alpha)} \le h z^{\omega_n}\}$ and states that if $N_n \neq \emptyset$ and $\min(N_n)$ grows linearly, the series converges.
   - *Discrepancy*: For any $z > 0$ and any $\omega \in \mathbb{R}$, $z^\omega > 0$, so choosing $h$ sufficiently large gives $N_n = \mathbb{R}$, which has no minimum (`counterexample_growthExponentSet_eq_univ` in `Errata.lean`). Moreover, a one-sided upper bound $\le h z^{\omega_n}$ without absolute values allows negative terms to diverge even with fixed $h = 0$ and $\omega_n = n$ (`counterexample_one_sided_bound_diverges` in `Errata.lean`). Requiring a two-sided bound $\left|\binom{\alpha}{n} \frac{f^{(n)}(x)}{\Gamma(n + 1 - \alpha)}\right| \le h x^\omega$ with uniform $h \ge 0$, $0 < x < 1$, and $\omega \ge c n + d$ ($c > 0$) yields absolute convergence (`summable_rlDerivSeriesTerm_of_linear_growthExponent` in `Properties.lean`).

4. **Sign of $\alpha$ in the exponent of Equation `(1.16)` (`main.tex:174`)**:
   - *Source statement*: Lines 3 and 4 of `(1.16)` write $x^{k + \alpha}$ in place of $x^{k - \alpha}$.
   - *Discrepancy*: Rewriting $\binom{\alpha}{k}$ via the falling factorial $(\alpha)^{\underline{k}} / k!$ leaves the power $x^{k - \alpha}$ unchanged; replacing $k - \alpha$ by $k + \alpha$ fails even for $f = g = 1$, $k = 0$, $\alpha = 1/2$, $x = 2$ (`counterexample_eq_1_16_exponent_sign` in `Errata.lean`). The sharp product and Euler-reflection formulas with $x^{k - \alpha}$ are proved in `rlDerivSeriesTerm_mul_eq_fallingFactorial` and `rlDerivSeriesTerm_mul_eq_sin_reflection` (`Properties.lean`).

5. **Omitted scalars and exponent signs in Equation `(1.17)` (`main.tex:180-181`)**:
   - *Source statement*: Line 2 of `(1.17)` omits the scalar coefficients $a$ and $b$, and line 3 writes $x^\alpha$ and $x^\beta$ instead of $x^{-\alpha}$ and $x^{-\beta}$.
   - *Discrepancy*: Factoring $x^k / k!$ out of $a \binom{\alpha}{k} \frac{x^{k-\alpha}}{\Gamma(k-\alpha+1)} + b \binom{\beta}{k} \frac{x^{k-\beta}}{\Gamma(k-\beta+1)}$ yields $a \frac{(\alpha)^{\underline{k}} x^{-\alpha}}{\Gamma(k-\alpha+1)} + b \frac{(\beta)^{\underline{k}} x^{-\beta}}{\Gamma(k-\beta+1)}$ (`counterexample_eq_1_17_coefficients_and_exponents` in `Errata.lean`; proved in `linear_comb_rlDerivSeriesTerm_eq` in `Properties.lean`).

6. **Additive constant in the particular solution of Example 5 (`main.tex:265`)**:
   - *Source statement*: Example 5 displays the general solution of the three-term truncated second-order Euler–Cauchy equation as $u(x) = 0.170874 + c_2 x^{17.9686} + \frac{c_1}{x^{0.333915}} + \ln(x)$.
   - *Discrepancy*: Substituting $u(x) = C + \ln x$ into the truncated equation yields $\frac{C + \ln x}{\sqrt{\pi x}} + \left(\frac{1}{2\sqrt{\pi}} + 1\right)\frac{1}{\sqrt{x}} + \frac{1}{6\sqrt{\pi x}} = \frac{\ln(4x)}{\sqrt{\pi x}} + \frac{1}{\sqrt{x}}$, which determines the exact additive constant $C = \ln 4 - \frac{7}{6} \approx 0.2196276945$ rather than $0.170874$ (`counterexample_example5_additive_constant` and `repair_example5_exact_additive_constant` in `Errata.lean`, and `example5_general_solution_solves_truncDE` in `Applications.lean`).

## Source & Attribution

- **Title**: *Fractional integration and differentiation*
- **Author(s)**: Oleg Yaremko, Andrey Yachmenev
- **Copyright**: Copyright © 2023 Oleg Yaremko, Andrey Yachmenev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.03207 (`arXiv:2309.03207v1`); arXiv math.GM (2023), submitted 2023-08-18
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), building on `PaperLib.Analysis.SpecialFunctions.RiemannLiouville`, `PaperLib.Analysis.SpecialFunctions.FractionalDerivative`, and `Mathlib.RingTheory.Binomial`. The formalization covers every mathematical definition, derivation, property, application, and worked example in `main.tex` (`arXiv:2309.03207v1`), together with adjusted formulations and compiling counterexamples for minor statement discrepancies in the preprint (see `## Formalization Notes`):

1. **Fractional Operators & Series Terms (Section 1, equations `(1.1)`–`(1.4)`)**:
   - Left-sided Riemann–Liouville fractional integrals (`MeasureTheory.riemannLiouvilleIntegral`), piecewise real-order fractional derivatives `rlDerivPiecewise` (`(1.2)`), complex-order operators `rlIntegralC` and `rlDerivOrderC`, and left- and right-sided Grünwald–Letnikov difference approximations (`(1.3)`–`(1.4)`).
   - Series terms `ibpIntTerm`, `iteratedIntSeriesTerm`, `rlIntegralSeriesTerm`, `rlIntegralSeriesTermC`, `rlDerivSeriesTerm`, `rlDerivSeriesTermC`, truncated operators `fractDiffTrunc`, falling factorials `fallingFactorial` (`(1.14)`), and growth-exponent sets `growthExponentSet`.
2. **Repeated Integration by Parts & Illustrative Examples (Section 2 & Section 3, equations `(1.5)`–`(1.10)`)**:
   - Single-step (`(1.5)`) and `n`-step (`(1.6)`) integration by parts on `[0, x]` with explicit integral remainder, convergence to `∫ t in 0..x, f t` and `∫ t in α..x, f t` (`(1.7)`–`(1.8)`) for real-analytic functions, and worked evaluations for `t^m` (Example 1), `exp` (Example 2), and `log` on `[1, x]` (Example 3).
   - Double and `n`-fold repeated integral series representations (`(1.9)`–`(1.10)`), including the explicit inductive step from `n` to `n + 1`.
3. **Fractional Integral and Derivative Series (Section 3, equations `(1.11)`–`(1.13)`)**:
   - Unconditional `HasSum` series expansions for real- and complex-order Riemann–Liouville fractional integrals (`(1.11)`) via dominated convergence on `(0, x)`.
   - Termwise `iteratedDeriv` interchange on open intervals (`iteratedDeriv_tsum_on_isOpen`), termwise Leibniz expansion (`(1.12)`), and Chu–Vandermonde binomial reindexing (`sum_choose_mul_choose_eq_choose`) yielding `(1.13)` across all real orders (negative, zero, natural, and positive non-integer) and complex orders `α` with `α.re < n`.
4. **Operator Scope, Algebraic Properties & Binomial Remark (Sections 4, 5, and 7, equations `(1.14)`–`(1.17)`)**:
   - Positive convergence criteria via geometric majorants and two-sided linear growth-exponent bounds (`summable_rlDerivSeriesTerm_of_geom_bound`, `summable_rlDerivSeriesTerm_of_linear_growthExponent`).
   - Falling-factorial Gamma quotients (`(1.14)`), linearity (`(1.15)`), Leibniz product rule and Euler reflection sine formula (`(1.16)`), linear combinations of distinct orders (`(1.17)`), and the Section 7 binomial interpretation `rlDerivSeriesTerm α f x k = Ring.choose α k * rlDerivPiecewise (α - k) 0 (fun _ ↦ 1) x * iteratedDeriv k f x`.
5. **Truncated Approximations & Fractional Differential Equations (Section 6, equations `(1.18)`–`(1.19)`, Examples 4–5)**:
   - Convergence of `n`-term truncations `fractDiffTrunc n α f x` (`FractDiff`), stabilization on polynomials, and integer-order consistency of left- and right-sided Grünwald–Letnikov derivatives (`hasGrunwaldLetnikovLeftDeriv_natCast`, `hasGrunwaldLetnikovRightDeriv_natCast`).
   - Exact verification of `D^{1/3}(x^2) = (2 / Γ(8/3)) x^{5/3}` and its exact three-term truncation (Example 4), pointwise linear fractional differential equations (`(1.18)`–`(1.19)`), exact fractional calculus of `Real.log` (`I^{1/2}_0(ln)(x) = (2 √x / √π)(ln(4x) - 2)`, `D^{1/2}_0(ln)(x) = ln(4x) / √(π x)`), and the exact general solution `u(x) = (ln 4 - 7/6) + c₂ x^{r₂} + c₁ x^{r₁} + ln x` of the three-term truncated Euler–Cauchy equation in Example 5.

## Module Map

- [`Papers/arxiv_2309_03207/`](Papers/arxiv_2309_03207/): Root umbrella importing all six modules.
- [`Defs.lean`](Papers/arxiv_2309_03207/Defs.lean): Piecewise and complex Riemann–Liouville operators, Grünwald–Letnikov difference quotients, series terms, falling factorials, truncations, and growth-exponent sets.
- [`SeriesIntegration.lean`](Papers/arxiv_2309_03207/SeriesIntegration.lean): Repeated integration by parts (`(1.5)`–`(1.8)`), Examples 1–3, and repeated integral series (`(1.9)`–`(1.10)`).
- [`FractionalSeries.lean`](Papers/arxiv_2309_03207/FractionalSeries.lean): Real- and complex-order fractional integral and derivative series (`(1.11)`–`(1.13)`).
- [`Properties.lean`](Papers/arxiv_2309_03207/Properties.lean): Convergence criteria (Section 4), falling-factorial, sum, product, and linear-combination identities (`(1.14)`–`(1.17)`), and Section 7 binomial remark.
- [`Applications.lean`](Papers/arxiv_2309_03207/Applications.lean): Truncation convergence, Grünwald–Letnikov integer-order limits, Example 4, fractional differential equations (`(1.18)`–`(1.19)`), and Example 5.
- [`Errata.lean`](Papers/arxiv_2309_03207/Errata.lean): Compiling counterexamples and repairs for statement discrepancies in the source preprint.

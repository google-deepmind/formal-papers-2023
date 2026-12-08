# Stress-strength reliability estimation for type-1 pathway generated exponential distribution with applications to AIDS incubation time

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Gladwin James V., Thomas Xavier, Nicy Sebastian
- **Preprint**: `arXiv:2303.05060v1` (`stat.ME`, `math.ST`, `stat.TH`, 2023)
- **Root Module**: `Papers.arxiv_2303_05060` (`Papers/arxiv_2303_05060/`)
- **Axioms**: Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope & Mathematical Content

This formalization covers all definitions, distributional properties, estimation equations, information-matrix derivations, and interval estimators in Sections 1–3 and the Appendix of `arXiv:2303.05060v1`:

1. **Pathway Family and $\mathrm{PGE\text{-}1}$ Distribution (`Distribution.lean`)**:
   - Scalar pathway densities $f_1, f_2, f_3$ (`\eqref{p2.1}`–`\eqref{p2.3}`) and their limiting reductions as $q \to 1^-$ and $q \to 1^+$.
   - Pathway-generated density family $g_1, g_2, g_3$ from a continuous baseline $(G, g)$ (`\eqref{p.1}`–`\eqref{p.3}`).
   - Right-truncated Type-1 Pathway Generated Exponential distribution $\mathrm{PGE\text{-}1}(a, \delta, \lambda, \eta, q)$ on $(0, -\lambda^{-1} \ln[1 - (a(1-q))^{-1/\delta}])$ (`\eqref{pe.4}`, `\eqref{pe.1}`), survival function $S(x)$ (`\eqref{Surv}`), hazard rate $h(x) = f(x)/S(x)$ (`\eqref{H}`), canonical probability measure `pge1Measure` on $\mathbb{R}$, exponential reduction at $\delta = 1, a(1-q) = 1$, and constant hazard rate $(2\eta + 1)\lambda$ at $\delta = 1, a = 2, q = 1/2$.
2. **Distributional Properties (`Properties.lean`)**:
   - **Section 2.1 (Moment generating function)**: Euler Beta integral representation via $u = a(1-q)(1 - e^{-\lambda x})^\delta$ and convergent ascending-Pochhammer / Beta series expansion for all $t \in \mathbb{R}$.
   - **Section 2.2 (Stochastic ordering)**: likelihood ratio $f_X(x)/g_Y(x)$, its exact derivative, likelihood-ratio dominance ($\le_{\mathrm{lr}}$), and first-order stochastic dominance ($\le_{\mathrm{st}}$).
   - **Section 2.3 (Stress-strength reliability)**: exact closed-form integral and probability identity $R = P(Y < X) = (\eta_2 + 1 - q) / (\eta_1 + \eta_2 + 2(1 - q))$ (`\eqref{R}`) for independent $\mathrm{PGE\text{-}1}$ strength $X$ and stress $Y$.
3. **Maximum Likelihood Estimation (`Estimation.lean`)**:
   - **Section 3.1**: two-sample joint likelihood $L(x, y)$ and log-likelihood $\ell$, exact coordinate-wise `HasDerivAt` proofs for all six first-order score functions ($\partial \ell / \partial a$, $\partial \ell / \partial \delta$, $\partial \ell / \partial \eta_1$, $\partial \ell / \partial \eta_2$, $\partial \ell / \partial \lambda$, $\partial \ell / \partial q$), closed-form conditional MLEs $\hat{\eta}_1, \hat{\eta}_2$, and plug-in reliability estimator $\hat{R}$.
4. **Observed Fisher Information Matrix (`Information.lean`)**:
   - **Section 3.2 & Appendix**: exact definitions and coordinate-wise `HasDerivAt` proofs for all 21 distinct second-order partial derivatives of $\ell$, together with the symmetric $6 \times 6$ observed information matrix $I = -H$.
5. **Asymptotic and Parametric Bootstrap Confidence Intervals (`ConfidenceIntervals.lean`)**:
   - **Section 3.2**: gradient vector $G = \nabla R$ with exact partial derivatives, delta-method variance approximation $\widehat{\mathrm{Var}}(\hat{R}) = G^T I^{-1} G$, asymptotic $100(1-\gamma)\%$ confidence interval $\hat{R} \pm Z_{\gamma/2}\sqrt{\widehat{\mathrm{Var}}(\hat{R})}$, and Gaussian pivot approximation law.
   - **Section 3.3**: percentile bootstrap (`Boot-p`) and studentized bootstrap (`Boot-t`) $100(1-\gamma)\%$ confidence intervals formulated via `MeasureTheory.Measure.quantile`, with endpoint ordering and studentized pivot inversion.
6. **Compiled-Source Discrepancy Counterexamples (`Counterexamples.lean`, `## Formalization Notes`)**:
   - Concrete parameter and sample witnesses inside the valid model domain establishing the exact corrections to display-equation slips in `arXiv:2303.05060v1`.

Section 4 of `arXiv:2303.05060v1` presents Monte Carlo simulation tables and an empirical goodness-of-fit illustration on CDC AIDS blood transfusion data without formal mathematical theorems or proofs.

## Module Map

| File | Description |
| --- | --- |
| `Papers/arxiv_2303_05060/` | Umbrella module re-exporting all formalization submodules |
| `Papers/arxiv_2303_05060/Distribution.lean` | Pathway densities, $\mathrm{PGE\text{-}1}$ density/CDF/survival/hazard, canonical probability measure, and exponential specializations |
| `Papers/arxiv_2303_05060/Properties.lean` | Moment generating function series, likelihood-ratio and stochastic ordering, and stress-strength reliability $R$ |
| `Papers/arxiv_2303_05060/Estimation.lean` | Joint likelihood, log-likelihood, first-order score functions, and closed-form conditional MLEs |
| `Papers/arxiv_2303_05060/Information.lean` | All 21 second-order partial derivatives and symmetric $6 \times 6$ observed information matrix $I = -H$ |
| `Papers/arxiv_2303_05060/ConfidenceIntervals.lean` | Gradient $\nabla R$, delta-method variance, asymptotic confidence interval, and `Boot-p` / `Boot-t` intervals |
| `Papers/arxiv_2303_05060/Counterexamples.lean` | Concrete counterexamples for display-equation discrepancies in `arXiv:2303.05060v1` |
| `## Formalization Notes` | Formalization notes documented against compiled `arXiv:2303.05060v1` |

## Formalization Notes

The following typographical and algebraic discrepancies in the compiled LaTeX source `TPE.tex` (`arXiv:2303.05060v1`) fail under the paper's standing parameter assumptions ($q < 1$, $a, \delta, \lambda, \eta, \eta_1, \eta_2 > 0$, $(a(1-q))^{-1/\delta} < 1$) and are amended in the formalization, with concrete counterexample witnesses verified in `Papers/arxiv_2303_05060/Counterexamples.lean`:

1. **Section 2.1, Moment Generating Function prefactor (`TPE.tex`, lines 178–180)**:
   - *Printed statement*: Under the substitution $u = a(1-q)(1 - e^{-\lambda x})^\delta$, line 178 prints prefactor $(\eta + 1 - q)$ and lines 179–180 print $(\eta + 1 - q) / (a(1-q))^{-1/\delta}$.
   - *Discrepancy & repair*: Since $\mathrm{d}u/\mathrm{d}x = a(1-q)\delta\lambda e^{-\lambda x}(1 - e^{-\lambda x})^{\delta-1}$, dividing $f(x)$ by $\mathrm{d}u/\mathrm{d}x$ cancels $a$ and introduces a factor of $1/(1-q)$, giving the exact prefactor $(\eta + 1 - q)/(1 - q)$. At $t = 0$ with $(a, \delta, \lambda, \eta, q) = (6, 1, 1, 1, 1/2)$, the true MGF equals $1$, whereas the printed series evaluates to $3/2 \neq 1$ (`mgf_printed_formula_ne_one_at_zero`). Amended in `pge1MgfTerm`, `mgf_pge1Measure_eq_integral_Ioo`, and `hasSum_pge1MgfTerm` (`Properties.lean`).

2. **Section 2.2, Likelihood-ratio derivative and stochastic ordering direction (`TPE.tex`, lines 192–195)**:
   - *Printed statement*: For $\eta_1 \le \eta_2$, lines 192–193 print $\frac{\partial}{\partial x}\frac{f_X(x)}{g_Y(x)} = a\delta\lambda(\eta_1 - \eta_2)\frac{\eta_1+1-q}{\eta_2+1-q}e^{-\lambda x}(1-e^{-\lambda x})^{\delta-1}[1 - a(1-q)(1-e^{-\lambda x})^\delta]^{(\eta_1-\eta_2)/(1-q)}$ and conclude $X \le_{\mathrm{lr}} Y$.
   - *Discrepancy & repair*: Differentiating $[1 - a(1-q)(1 - e^{-\lambda x})^\delta]^{(\eta_1 - \eta_2)/(1-q)}$ multiplies by $-a(1-q)\delta\lambda e^{-\lambda x}(1-e^{-\lambda x})^{\delta-1}$ and decrements the exponent by $1$, producing $(\eta_2 - \eta_1)$ instead of $(\eta_1 - \eta_2)$ and exponent $(\eta_1 - \eta_2)/(1-q) - 1$. At $(a, \delta, \lambda, \eta_1, \eta_2, q) = (4, 1, 1, 1, 2, 1/2)$ and $x = \ln(4/3)$, the true derivative is $72/5$, whereas the printed expression equals $-36/5 \neq 72/5$ (`likelihood_ratio_deriv_printed_ne_actual`). Consequently, $\eta_1 \le \eta_2$ makes $f_X(x)/g_Y(x)$ increasing ($Y \le_{\mathrm{lr}} X$ and $Y \le_{\mathrm{st}} X$), while $\eta_2 \le \eta_1$ yields $X \le_{\mathrm{lr}} Y$ and $X \le_{\mathrm{st}} Y$ (`hasDerivAt_pge1Pdf_div_pge1Pdf`, `isLikelihoodRatioDominated_pge1Pdf`, `stochOrderLe_pge1Measure`, `isLikelihoodRatioDominated_pge1Pdf_of_le`, `stochOrderLe_pge1Measure_of_le` in `Properties.lean`).

3. **Section 3.1, Log-likelihood summation index and $\partial\ell/\partial q$ signs (`TPE.tex`, lines 224 and 244)**:
   - *Printed statement*: Line 224 sums the final $Y$-sample term in $\ell$ from $j = 1$ to $n_1$ instead of $n_2$; line 244 prints $\partial\ell/\partial q$ with $+n_1/(\eta_1+1-q) + n_2/(\eta_2+1-q)$.
   - *Discrepancy & repair*: For $(n_1, n_2) = (1, 2)$, summing to $n_1$ omits the second $Y$-observation, dropping $4\ln(3/5) \neq 0$ (`logLikelihood_printed_sum_bound_ne_actual`). Differentiating $n_1\ln(\eta_1+1-q) + n_2\ln(\eta_2+1-q)$ with respect to $q$ yields $-n_1/(\eta_1+1-q) - n_2/(\eta_2+1-q)$, differing from the printed score by $32/15 \neq 0$ at $(n_1, n_2) = (1, 1)$ (`scoreQ_printed_ne_actual`). Amended in `pge1LogLikelihood` and `pge1ScoreQ` (`Estimation.lean`).

4. **Section 3.2 & Appendix, $\partial R/\partial q$ and second-order partial derivatives (`TPE.tex`, lines 272 and 458–486)**:
   - *Printed statement*: Line 272 prints $\partial R/\partial q = (\eta_1 - \eta_2)/(\eta_1 + \eta_2 + 2(1-q))^2$; the Appendix (lines 458–486) prints incorrect signs, powers, or missing factors in nine entries of the Hessian matrix ($\partial^2\ell/\partial a^2$, $\partial^2\ell/\partial\delta^2$, $\partial^2\ell/\partial\lambda^2$, $\partial^2\ell/\partial q^2$, $\partial^2\ell/\partial a\partial\delta$, $\partial^2\ell/\partial a\partial\lambda$, $\partial^2\ell/\partial\delta\partial\lambda$, $\partial^2\ell/\partial\delta\partial q$, and $\partial^2\ell/\partial\eta_1\partial q$).
   - *Discrepancy & repair*: Differentiating $R = (\eta_2 + 1 - q)/(\eta_1 + \eta_2 + 2(1-q))$ with respect to $q$ yields $(\eta_2 - \eta_1)/(\eta_1 + \eta_2 + 2(1-q))^2$ (`gradR_q_printed_ne_actual`). Each of the nine Appendix Hessian discrepancies is repaired and proved to equal the exact derivative of the corresponding first-order score in `Information.lean` (`hasDerivAt_pge1ScoreA_a` through `hasDerivAt_pge1ScoreLam_q`), with concrete counterexamples `hessAA_printed_ne_actual` through `hessEta1Q_printed_ne_actual` in `Counterexamples.lean`.

## Source & Attribution

- **Title**: *Stress-strength reliability estimation for type-1 pathway generated exponential distribution with applications to AIDS incubation time*
- **Author(s)**: Gladwin James V., Thomas Xavier, Nicy Sebastian
- **Copyright**: Copyright © 2023 Gladwin James V., Thomas Xavier, Nicy Sebastian (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05060 (`arXiv:2303.05060v1`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

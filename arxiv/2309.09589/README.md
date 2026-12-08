# Maximum-likelihood fits of piece-wise Pareto distributions with finite and non-zero core (`arXiv:2309.09589v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Benjamin F. Maier, *Maximum-likelihood fits of piece-wise Pareto distributions with finite and non-zero core* (`arXiv:2309.09589v1`, 2023), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All notes below refer strictly to the compiled text of `main.tex` (`arXiv:2309.09589v1`). Every algebraic, sign, and branch discrepancy identified during formalization has a compiling Lean 4 counterexample theorem proving the mismatch under the paper's standing assumptions alongside the amended theorem; items 1 and 6(a) are unbound-symbol notation slips ($y$ for $x_{\min}$).

1. **`pow-Pareto` and forced `pow-Pareto` normalization constant (`main.tex` lines 204, 211, 298, 304)**:
   - *Discrepancy*: The denominator prints $y$ instead of $x_{\min}$.
   - *Resolution*: Both `normalizationConst_powCore` and `normalizationConst_forcedPowCore` in `Papers/arxiv_2309_09589/PowerLawCore.lean` formalize the exact expression with $x_{\min}$.

2. **`pow-Pareto` log-likelihood core exponent (`main.tex` line 217)**:
   - *Discrepancy*: The third term prints $-\alpha n_S \langle \ln(x_{\min}/x) \rangle_S$, duplicating $-\alpha$ instead of using $-\beta$.
   - *Counterexample & Repair*: `powPareto_logL_literal_typo_counterexample` proves that `Real.log (piecewiseParetoLikelihood powCore 2 1 1 x)` disagrees with the literal line-217 formula whenever $S \ne \emptyset$, $\Lambda \ne \emptyset$, and $\langle \ln(1/x) \rangle_S \ne 0$. The amended formula with $-\beta$ is proved in `piecewiseParetoLogLikelihood_powCore`.

3. **`pow-Pareto` joint interior MLE for $\ln \hat x_{\min}$ and $\hat\beta$ (`main.tex` lines 275–284)**:
   - *Discrepancy*: Eq. (16) (line 275) writes $\ln \hat x_{\min} = \frac{n_\Lambda}{(\beta + 1)(n - n_\Lambda)} + \langle \ln x \rangle_\Lambda$ with a positive sign on the first term, whereas substituting $\hat\alpha = (n(\beta + 1) - \beta n_\Lambda)/n_\Lambda$ into $\partial \ln \mathcal{L} / \partial \alpha = 0$ yields $\langle \ln x \rangle_\Lambda - \ln \hat x_{\min} = \frac{n_\Lambda}{(\beta + 1)(n - n_\Lambda)}$, i.e., $\ln \hat x_{\min} = \langle \ln x \rangle_\Lambda - \frac{n_\Lambda}{(\beta + 1)(n - n_\Lambda)}$. That sign flip propagates into the subsequent expression for $\hat\beta$ (lines 279–284); the exact solution of $\partial_\alpha \ln \mathcal{L} = \partial_\beta \ln \mathcal{L} = \partial_{x_{\min}} \ln \mathcal{L} = 0$ is $\hat\beta = -1 + \frac{n}{n_S(\langle \ln x \rangle_\Lambda - \langle \ln x \rangle_S)}$ (which satisfies $\hat\beta > -1$ unconditionally whenever $\langle \ln x \rangle_\Lambda > \langle \ln x \rangle_S$).
   - *Counterexample & Repair*: `powPareto_joint_mle_erratum_counterexample` exhibits the failure of the literal expressions at $n_\Lambda = 1, n_S = 2, n = 3, \langle \ln x \rangle_\Lambda = 1, \langle \ln x \rangle_S = 0$; `powPareto_dLda_log_xm_iff` and `powPareto_joint_interior_mle` prove the exact simultaneous solution.

4. **Appendix C `pow-Pareto` first moment (`main.tex` line 934)**:
   - *Discrepancy*: The mean for $\alpha > 2$ is printed as $x_{\min} \frac{2(\alpha - 1)\alpha(\beta + 1)}{(\alpha^2 - 4)(\alpha + \beta)}$, whereas direct integration gives $x_{\min} \frac{(\alpha - 1)(\beta + 1)}{(\alpha - 2)(\beta + 2)}$.
   - *Counterexample & Repair*: `powPareto_mean_appendixC_counterexample` proves that at $\alpha = 3, \beta = 1, x_{\min} = 1$, $\int x\,dP = 4/3$, while the printed formula evaluates to $6/5 \ne 4/3$. `integral_id_powParetoMeasure` proves the exact formula for all $\alpha > 2, \beta > -1, x_{\min} > 0$.

5. **Forced `exp-Pareto` ($\beta = \alpha$) threshold estimator $\hat\alpha$ (`main.tex` line 477)**:
   - *Discrepancy*: Solving $\partial \ln \mathcal{L} / \partial x_{\min} = 0$ prints $\hat\alpha = \frac{n x_{\min}}{n_\Lambda + n_S \langle x \rangle_S}$, omitting the factor $x_{\min}$ multiplying $n_\Lambda$ in the denominator.
   - *Counterexample & Repair*: `forcedExpPareto_alphaHat_typo_counterexample` proves that at $x_{\min} = 2, n_\Lambda = 1, n_S = 1, \langle x \rangle_S = 1$, the printed value does not satisfy $\partial_{x_{\min}} \ln \mathcal{L} = 0$. The repaired estimator $\hat\alpha = \frac{n x_{\min}}{n_\Lambda x_{\min} + n_S \langle x \rangle_S}$ (`forcedExpParetoAlphaHat`) is proved in `forcedExpPareto_xm_stationarity`.

6. **Appendix B `exp-Pareto` second moment and inverse CDF (`main.tex` lines 894, 913–922)**:
   - *Discrepancies*: (a) Line 894 prints $y^2$ instead of $x_{\min}^2$ in the numerator of $\langle x^2 \rangle$. (b) Lines 913–921 swap the quantile branches: the Pareto-tail branch $q > 1 - \frac{\beta}{(\alpha - 1)(e^\beta - 1) + \beta}$ is attached to the condition $q \le 1 - \frac{\beta}{(\alpha - 1)(e^\beta - 1) + \beta}$, and the exponential-core branch is placed on `"otherwise"`.
   - *Counterexample & Repair*: `expPareto_invCDF_swapped_branch_counterexample` proves that at $\alpha = 2, \beta = 1, x_{\min} = 1, q = 0$, the literal branch formula evaluates to $e^{-1} \ne 0$ whereas `expParetoCDF 2 1 1 0 = 0` and `expParetoCDF 2 1 1 (exp (-1)) ≠ 0`. `integral_sq_expParetoMeasure`, `expParetoInvCDF`, `expParetoCDF_expParetoInvCDF`, and `quantile_expParetoMeasure_eq` formalize the amended statements.

7. **`alg-Pareto` log-likelihood derivative wrt $x_{\min}$ and Eq. (52) (`main.tex` lines 530, 536–543)**:
   - *Discrepancies*: (a) Line 530 omits the factor $\beta$ in front of $n_S$, printing $+\frac{n_S}{x_{\min}} \left\langle \frac{1}{2(x_{\min}/x)^\beta - 1} \right\rangle_S$ instead of $+\frac{\beta n_S}{x_{\min}} \left\langle \frac{1}{2(x_{\min}/x)^\beta - 1} \right\rangle_S$. (b) Lines 536–543 (Eq. (52)) likewise omit $\beta$ on the core average and print $-\frac{n_\Lambda}{n_S}\hat\alpha$ instead of $+\frac{n_\Lambda}{n_S}\hat\alpha$, making the literal LHS strictly negative when $\hat\alpha > 1$ and $\beta > 0$.
   - *Counterexample & Repair*: `algPareto_dLdxm_missing_beta_counterexample` proves both mismatches on $x = (1/2, 2)$ at $\alpha = 2, \beta = 2, x_{\min} = 1$ (true derivative $2/7 \ne 1/7$, and literal Eq. (52) LHS $-27/7 \ne 0$). `hasDerivAt_algParetoLogLikelihood_xm` and `algPareto_xmin_estimator_iff` formalize the repaired derivative and stationarity equation.

8. **Appendix D Santa Fe threshold notation and log-likelihood sign (`main.tex` lines 981, 989)**:
   - *Discrepancies*: (a) Line 981 writes $y_k = \Phi^{-1}(1 - k / (n - 1))$ using sample size $n$ in place of system size $N$ (compare Eq. (84) on line 975). (b) Line 989 prints $-n t \langle y_k \rangle \frac{\sqrt{1 - \rho}}{\rho}$ instead of $+n t \langle y_k \rangle \frac{\sqrt{1 - \rho}}{\rho}$ when summing $\ln p_k$ from Eq. (84); the subsequent derivative $\partial \ln \mathcal{L} / \partial t = 0 \implies \hat t = \langle y_k \rangle \sqrt{1 - \rho}$ on line 995 corresponds to the repaired $+$ sign.
   - *Counterexample & Repair*: `santaFe_logL_sign_typo_counterexample` proves that $\sum_i \ln p_k(y_i)$ disagrees with the literal line-989 expression whenever $t \ne 0$ and $\langle y_k \rangle \ne 0$, while `santaFeThreshold`, `sum_log_santaFeProb_eq`, and `hasDerivAt_santaFeLogLikelihood_joint_mle` formalize the amended threshold, log-likelihood, and joint MLE.

## Source & Attribution

- **Title**: *Maximum-likelihood fits of piece-wise Pareto distributions with finite and non-zero core*
- **Author(s)**: Benjamin F. Maier
- **Copyright**: Copyright © 2023 Benjamin F. Maier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.09589 (`arXiv:2309.09589v1`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every analytical definition, probability measure, CDF, quantile formula, moment formula, log-likelihood identity, partial derivative, closed-form estimator, profile-likelihood reduction, Hessian saddle-point theorem, and Santa Fe contact-model MLE in `main.tex` (`Section 2`, `Section 3.1`–`3.4`, `Appendix A`–`Appendix D`) is formalized on canonical `Mathlib` (`MeasureTheory.Measure`, `ProbabilityTheory.paretoPDFReal`, `ProbabilityTheory.cdf`, `ProbabilityTheory.gaussianReal`, `HasDerivAt`) and `TauCeti` (`MeasureTheory.Measure.quantile`) carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Non-analytical software notes in `Section 2.3` (`Software`), empirical random-variate simulations (`Figure 2`), and numerical root-finding/optimization implementations (`bisection`, `Newton–Raphson`, `Nelder–Mead`) are outside the mathematical theorem scope; where the paper relies on root-finding (`forced pow-Pareto`, `exp-Pareto` profile equation `z(β) = 0`, `alg-Pareto` core inverse CDF), the exact score/objective equations, derivatives, monotonicity/concavity, and unique-root existence theorems are proved. Several typographical discrepancies identified in the source text are amended in the main theorems and documented with compiling counterexamples in `## Formalization Notes`.

## Module Map

- [Papers/arxiv_2309_09589/](Papers/arxiv_2309_09589/): public umbrella module exporting all paper modules.
- [Papers/arxiv_2309_09589/PiecewisePareto.lean](Papers/arxiv_2309_09589/PiecewisePareto.lean): general two-regime piece-wise Pareto density, normalization constant, `MeasureTheory.Measure.withDensity` probability measure, CDF, general $k$-th moments, observation partition $(\Lambda, S)$, sample averages, and general log-likelihood (`Section 2`).
- [Papers/arxiv_2309_09589/PowerLawCore.lean](Papers/arxiv_2309_09589/PowerLawCore.lean): `pow-Pareto` and forced ($\beta = \alpha$) `pow-Pareto` distributions, MLE score equations, concavity, joint interior stationarity, and `Appendix C` properties.
- [Papers/arxiv_2309_09589/ExponentialCore.lean](Papers/arxiv_2309_09589/ExponentialCore.lean): `exp-Pareto` and forced ($\beta = \alpha$) `exp-Pareto` distributions, $C^1$ smoothness at $x_{\min}$, MLE score equations, profile reductions, and `Appendix B` properties.
- [Papers/arxiv_2309_09589/AlgebraicAndUniformCore.lean](Papers/arxiv_2309_09589/AlgebraicAndUniformCore.lean): `alg-Pareto` and forced ($\beta = \alpha$) `alg-Pareto` distributions (`Section 3.3`), `uni-Pareto` and Hessian saddle-point theorem (`Section 3.4`), `Appendix A` properties (including unique core root for inverse CDF), and `Appendix D` Santa Fe contact-model MLE.
- `## Formalization Notes`: statement discrepancies and formalization notes with compiling Lean counterexamples.

# Scaling behavior for the median of the Poisson distribution of order $k$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of S. R. Mane, *Scaling behavior for the median of the Poisson distribution of order $k$* (`arXiv:2310.14537`), proven under standard Lean axioms.

## Source & Attribution

- **Title**: *Scaling behavior for the median of the Poisson distribution of order $k$*
- **Author(s)**: S. R. Mane
- **Copyright**: Copyright © 2023 S. R. Mane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14537v1 (`arXiv:2310.14537v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Summary

All analytical and combinatorial statements of `arXiv:2310.14537` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of `Mathlib`, `TauCeti`, and `PaperLib`:

1. **Adelson Compound Poisson Laws, Moments, and Kostadinova–Minkova PMF (Sections 1–2)**:
   - Adelson's (1966) compound Poisson probability-generating function $f(\bm{a}, x) = \exp(-\sum_i a_i)\exp(\sum_i a_i x^i)$ on $[-1, 1]$, specialization to the Poisson distribution of order $k$ (`ProbabilityTheory.poissonOrderMeasure`), and reduction to the standard Poisson law at $k = 1$.
   - Philippou's (1984) closed-form mean $\mu_k(r) = \frac{1}{2}k(k + 1)r$ and variance $\sigma_k^2(r) = \frac{1}{6}k(k + 1)(2k + 1)r$, together with strict overdispersion $\sigma_k^2(r) > \mu_k(r)$ for $k \ge 2$ and $r > 0$.
   - Zero-median equivalence $\nu_k(r) = 0 \iff r \le (\ln 2)/k$, least-integer cumulative-mass definition and unit-step jumps of the discrete lower median `ProbabilityTheory.poissonOrderMedian`, standard Poisson mode classification, non-unit modal jump at $k = 2$, and Kostadinova and Minkova's (2013) three-regime combinatorial probability mass formula.
   - The large-rate integer-mean median and mode formulas cited from `arXiv:2309.05190` (`ManeLargeRateMedianConjecture` and `ManeLargeRateModeConjecture`) are recorded faithfully as `Prop` statements.

2. **Exact Threshold-Rate Equation for $\nu \in [0, k]$ and Iterative / Lambert-$W$ Analysis (Section 3)**:
   - Exact threshold-rate equation $\frac{1}{2}e^{k\lambda_{\nu,*}} = \sum_{j=0}^\nu \binom{\nu}{j}\frac{\lambda_{\nu,*}^j}{j!}$ for $0 \le \nu \le k$ via the hockey-stick binomial identity, together with the explicit $\nu = k + 1$ subtraction correction illustrating why $\nu > k$ leaves the pure polynomial regime.
   - Exact lower-branch Lambert $W_{-1}$ closed form $\lambda_{1,*} = -1 - \frac{1}{k} W_{-1}\!\left(-\frac{k e^{-k}}{2}\right)$, logarithmic fixed-point equation, and rigorous first- and second-order iterative bounds for $\nu = 1$.
   - Strict monotonicity of $\nu \mapsto \lambda_{\nu,*}$ for fixed $k$, the upper bound $\lambda_{\nu,*} \le (\ln 2)/(k - \nu)$ for $\nu < k$, and the large-$k$ asymptotic $\lim_{k \to \infty} (k - \nu)\lambda_{\nu,*} = \ln 2$ for fixed $\nu$.

3. **Breakpoint ($\nu = k$) and Scaling Laws (Sections 4–6)**:
   - Two-sided $O(1/k)$ bounds $\frac{1}{k} \le \lambda_{k,*} \le \frac{6}{k}$ (via Markov's and Chebyshev's inequalities) and linear bounds $\frac{k + 1}{2} \le \mu_{k,*} \le 3(k + 1)$ at the breakpoint $\nu = k$, plus the residual decomposition of $\Delta_k = \mu_{k,*} - k$.
   - Exact $k$-invariant normalized threshold mean $\mu_{0,*}/(k + 1) = (\ln 2)/2$ at $\nu = 0$, uniform bounds $\frac{\ln 2}{2} \le \frac{\mu_{\nu,*}}{k + 1} \le 3$ across the unit interval $\nu/k \in [0, 1]$, and vanishing of the cubic residual at $\nu = 0$.
   - Exact integer-mean identity $\mu_k(n/\kappa) = n$, the $\lambda < 1 \iff n < \kappa$ regime characterization, and the rigorous left-edge limit $\lim_{k \to \infty} (\nu_{\mathrm{base}}(k, n_0(k)) - \nu_k(n_0(k)/\kappa))/k = \frac{\ln 2}{2} - \frac{1}{8}$ at the zero-median boundary $n_0(k) = \lfloor\frac{1}{2}(k + 1)\ln 2\rfloor$.

## Module Structure

- [`Papers/arxiv_2310_14537/`](Papers/arxiv_2310_14537/): Top-level entry point re-exporting all paper modules.
- [`Papers/arxiv-2310.14537/Defs.lean`](Papers/arxiv_2310_14537/Defs.lean): Scaling parameter $\kappa$, moment abbreviations, threshold means, empirical polynomial fits, base-median offsets, and cited large-rate conjectures.
- [`Papers/arxiv-2310.14537/Foundations.lean`](Papers/arxiv_2310_14537/Foundations.lean): Sections 1–2 background identities (Adelson pgf, Philippou moments, zero-median criterion, unit-step median progression, modal behavior, and Kostadinova–Minkova pmf).
- [`Papers/arxiv-2310.14537/MedianEquation.lean`](Papers/arxiv_2310_14537/MedianEquation.lean): Section 3 threshold-rate equation for $\nu \in [0, k]$, $\nu = k + 1$ subtraction correction, Lambert $W_{-1}$ solution and iterative bounds for $\nu = 1$, and large-$k$ asymptotics.
- [`Papers/arxiv-2310.14537/ScalingLaws.lean`](Papers/arxiv_2310_14537/ScalingLaws.lean): Sections 4–6 breakpoint bounds, unit-interval normalized threshold mean bounds, and integer-mean left-edge limit.
- `## Formalization Notes`: Formalization notes log (`None.`).

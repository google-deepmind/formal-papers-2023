# Models, Metrics, and Their Formulas for Typical Electric Power System Resilience Events (`arXiv:2303.07930v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ian Dobson, *Models, metrics, and their formulas for typical electric power system resilience events* (`arXiv:2303.07930v2`, IEEE Transactions on Power Systems, vol. 38, no. 6, pp. 5949–5952, November 2023).

## Formalization Notes

None.

All mathematical statements, derivations, and parameter formulas in `relatemetricsARXIV2.tex` (`arXiv:2303.07930v2`) are mathematically consistent under the paper's standing hypotheses.

## Source & Attribution

- **Title**: *Models, metrics, and their formulas for typical electric power system resilience events*
- **Author(s)**: Ian Dobson
- **Copyright**: Copyright © 2023 Ian Dobson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07930 (`arXiv:2303.07930v2`); DOI: https://doi.org/10.1109/TPWRS.2023.3300125; IEEE Transactions on Power Systems, vol. 38, no. 6, pp. 5949-5952, November 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate derivations, and main results across Sections I–VI of `relatemetricsARXIV2.tex` (`arXiv:2303.07930v2`) are formalized in Lean 4 inside `namespace Papers.arxiv_2303_07930`.

## Module Map

- [`Papers/arxiv_2303_07930/`](Papers/arxiv_2303_07930/): public umbrella exporting all five formalization modules.
- [`Papers/arxiv-2303.07930/ProcessDefs.lean`](Papers/arxiv_2303_07930/ProcessDefs.lean): mean cumulative outage curve $\overline{O}(t) = \int_0^t \lambda_O(\tau)\,d\tau$, mean cumulative restore curve $\overline{R}(t) = \int_0^t \lambda_R(\tau)\,d\tau$, mean performance curve $\overline{P}(t) = \overline{R}(t) - \overline{O}(t)$, normalized density $f(t) = \lambda(t)/n_c$, mean event time $\int_0^\infty \tau f(\tau)\,d\tau$, conditional event-time probability measure, area $\overline{A}$, and nadir $\overline{N}$ (Section I, Equations `(Ot)`–`(Pt)`; Section II, Equations `(A)` and `(126)`).
- [`Papers/arxiv-2303.07930/GeneralMetrics.lean`](Papers/arxiv_2303_07930/GeneralMetrics.lean): area between outage and restore curves, commutation of area with stochastic expectation $\overline{A} = \mathbb{E}[A]$, Fubini/tail-expectation formula $\overline{A} = \int_0^\infty (t\lambda_R(t) - t\lambda_O(t))\,dt = n_c(\overline{r} - \overline{o})$, nadir characterization for disjoint ($r_a \ge o_b$) and overlapping ($r_a < o_b$) intervals, and proportional area scaling laws (Section II, Equations `(A)`, `(112)`, `(generalarea)`, `(126)`; Section VI).
- [`Papers/arxiv-2303.07930/ConstantAndExponential.lean`](Papers/arxiv_2303_07930/ConstantAndExponential.lean): closed-form cumulative curves, mean times, areas, nadirs, and durations for constant-rate outage/restore processes and exponential-rate restore processes bridged to `ProbabilityTheory.exponentialPDFReal` and `ProbabilityTheory.expMeasure` (Section III-A, Equations `(averageO)`, `(averageR)`, `(areaRconstant)`; Section III-C, Equations `(averageRexponential)`, `(areaRexp)`, `(260)`–`(263)`).
- [`Papers/arxiv-2303.07930/LognormalRestore.lean`](Papers/arxiv_2303_07930/LognormalRestore.lean): lognormal restore rate model bridged to `ProbabilityTheory.gaussianReal`, closed-form area $\overline{A} = n_c(r_a + e^{\mu + \sigma^2/2} - o_b/2)$, inflection time $t_{\mathrm{inflect}} = r_a + e^{\mu - \sigma^2}$, second-derivative convexity/concavity analysis, quadratic critical time $t_*$, 4-case nadir classification $\overline{N} = -\min\{\overline{P}(t_*), \overline{P}(o_b)\}$, geometric-mean and 95% restore durations, and evaluation on the North American transmission system median parameters (Section III-B, Equations `(averageRlognormal)`, `(areaRlognormal)`, `(202)`, `(210)`, `(tNlognormal0)`, `(tNlognormal)`, `(238)`, `(242)`; Section V).
- [`Papers/arxiv-2303.07930/EmpiricalData.lean`](Papers/arxiv_2303_07930/EmpiricalData.lean): empirical step-function outage/restore curves $O(t), R(t)$, permutation area identity $A = \sum_{i=1}^n (c_{\pi(i)} r_i - c_i o_i)$, component repair-time formula $A = \sum_{i=1}^n c_i \rho_i$, equal-quantity specialization $A_{\overline{c}} = n_c \overline{\rho}$, and expectation formula $\mathbb{E}[A] = n\overline{c}(\mathbb{E}[\overline{r}] - \mathbb{E}[\overline{o}]) = n\overline{c}\,\mathbb{E}[\overline{\rho}]$ under independent random outage quantities (Section IV, Equations `(cumulativeoutages)`, `(285)`, `(Adiscrete)`, `(Adiscreterepair)`, `(A1discrete)`, `(311)`).

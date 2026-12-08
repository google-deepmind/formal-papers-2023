# The Maximum Overlap Time in the M/M/1 Queue (`arXiv:2311.04387v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sergio Palomo and Jamol Pender, *The Maximum Overlap Time in the M/M/1 Queue*, `arXiv:2311.04387v2`.

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing Sergio Palomo and Jamol Pender, *The Maximum Overlap Time in the M/M/1 Queue*, `arXiv:2311.04387v2` (<https://arxiv.org/abs/2311.04387v2>). All references below are to the compiled LaTeX source `Maximum_Overlap.tex` of `arXiv:2311.04387v2`.

### 1. Steady-State Maximum Overlap Laplace Transform (Theorem 3.5, Section 3)

- **Source location**: `arXiv:2311.04387v2`, Section 3, Theorem 3.5.
- **Note**: For a subcritical $M/M/1$ queue ($0 < \lambda < \mu$) with steady-state maximum overlap time $M_\infty$, Theorem 3.5 states
  $$\mathbb{E}\left[e^{-\theta M_\infty}\right] = \frac{\mu - \lambda}{\mu + \lambda} + \frac{2\lambda}{(\mu + \lambda)(\mu + \theta - \lambda)}.$$
  In the proof, the integral over $(0, \infty)$ integrates the upper-tail survival function $\mathbb{P}(M_\infty > t) = \frac{2\lambda}{\mu + \lambda} e^{-(\mu - \lambda)t}$ against $e^{-\theta t}$ in place of its Lebesgue density $-\frac{d}{dt}\mathbb{P}(M_\infty > t) = \frac{2\lambda(\mu - \lambda)}{\mu + \lambda} e^{-(\mu - \lambda)t}$, omitting the rate factor $\mu - \lambda$ in the numerator of the second term. Whenever $0 < \lambda < \mu$, $\mu + \theta - \lambda > 0$, and $\mu - \lambda \neq 1$, the displayed expression differs from $\mathbb{E}[e^{-\theta M_\infty}]$ (for instance, at $\theta = 0$ the displayed right-hand side does not equal $1$, and for sufficiently small $\theta > 0$ when $\mu - \lambda < 1$ it exceeds $1$).
- **Counterexamples in Lean (`Papers/arxiv_2311_04387/Errata.lean`)**:
  - `Papers.arxiv_2311_04387.laplace_mm1MaxOverlap_eq_printed_iff` and `Papers.arxiv_2311_04387.laplace_mm1MaxOverlap_ne_printed_of_sub_ne_one` prove that for $0 < \lambda < \mu$ and $0 < \mu + \theta - \lambda$, equality with the displayed expression holds if and only if $\mu - \lambda = 1$.
  - `Papers.arxiv_2311_04387.stationary_maxOverlap_laplace_counterexample_half_one` instantiates the canonical stationary $M/M/1$ path space `ProbabilityTheory.mm1StationaryPathMeasure (1 / 2) 1` (the right-panel parameter pair $\lambda = 0.5, \mu = 1$ of Figure 1) at $\theta = 1 > 0$, proving that customer $1$'s all-customer maximum overlap $M_1$ satisfies $\mathbb{E}[e^{-M_1}] = 5 / 9$ whereas the displayed expression evaluates to $7 / 9 \neq 5 / 9$.
  - `Papers.arxiv_2311_04387.stationary_maxOverlap_laplace_gt_one_counterexample_four_fifths_one` instantiates `ProbabilityTheory.mm1StationaryPathMeasure (4 / 5) 1` (the left-panel parameter pair $\lambda = 0.8, \mu = 1$ of Figure 1) at $\theta = 1 / 5 > 0$, proving $\mathbb{E}[e^{-(1/5) M_1}] = 5 / 9 \le 1$ whereas the displayed expression evaluates to $7 / 3 > 1$.
- **Amended statement (`Papers/arxiv_2311_04387/MaxOverlap.lean`)**: `Papers.arxiv_2311_04387.laplace_mm1MaxOverlap` (and stationary queue specialization `Papers.arxiv_2311_04387.IsMM1Queue.laplace_stationary_maxOverlap`) proves that for $0 < \lambda < \mu$ and $0 < \mu + \theta - \lambda$,
  $$\mathbb{E}\left[e^{-\theta M_\infty}\right] = \frac{\mu - \lambda}{\mu + \lambda} + \frac{2\lambda(\mu - \lambda)}{(\mu + \lambda)(\mu + \theta - \lambda)},$$
  along with the exact exponential-integrability characterization `Papers.arxiv_2311_04387.integrable_exp_neg_mul_mm1MaxOverlap_iff` and companion moment-generating function `Papers.arxiv_2311_04387.mgf_mm1MaxOverlap` ($\mathbb{E}[e^{t M_\infty}]$ for $t < \mu - \lambda$).

### 2. Steady-State Minimum Adjacent Overlap Laplace Transform (Theorem 4.4, Section 4)

- **Source location**: `arXiv:2311.04387v2`, Section 4, Theorem 4.4.
- **Note**: For the steady-state minimum overlap time of adjacent customers $M_\infty^*$, Theorem 4.4 states
  $$\mathbb{E}\left[e^{-\theta M_\infty^*}\right] = \left(1 - \frac{2\lambda^2}{\mu(\mu + \lambda)}\right) + \frac{2\lambda^2}{\mu(\mu + \lambda)(\mu + \theta - \lambda)}.$$
  As in Theorem 3.5, the proof integrates the tail survival function $\mathbb{P}(M_\infty^* > t) = \frac{2\lambda^2}{\mu(\mu + \lambda)} e^{-(\mu - \lambda)t}$ over $(0, \infty)$ rather than its Lebesgue density $\frac{2\lambda^2(\mu - \lambda)}{\mu(\mu + \lambda)} e^{-(\mu - \lambda)t}$, omitting the rate factor $\mu - \lambda$ in the numerator of the second term.
- **Counterexamples in Lean (`Papers/arxiv_2311_04387/Errata.lean`)**:
  - `Papers.arxiv_2311_04387.laplace_mm1MinAdjOverlap_eq_printed_iff` and `Papers.arxiv_2311_04387.laplace_mm1MinAdjOverlap_ne_printed_of_sub_ne_one` prove that for $0 < \lambda < \mu$ and $0 < \mu + \theta - \lambda$, equality with the displayed expression holds if and only if $\mu - \lambda = 1$.
  - `Papers.arxiv_2311_04387.stationary_minAdjOverlap_laplace_counterexample_half_one` instantiates `ProbabilityTheory.mm1StationaryPathMeasure (1 / 2) 1` (right panel of Figure 2) at $\theta = 1 > 0$, proving $\mathbb{E}[e^{-M_1^*}] = 7 / 9$ whereas the displayed expression evaluates to $8 / 9 \neq 7 / 9$.
  - `Papers.arxiv_2311_04387.stationary_minAdjOverlap_laplace_gt_one_counterexample_four_fifths_one` instantiates `ProbabilityTheory.mm1StationaryPathMeasure (4 / 5) 1` (left panel of Figure 2) at $\theta = 1 / 5 > 0$, proving $\mathbb{E}[e^{-(1/5) M_1^*}] = 29 / 45 \le 1$ whereas the displayed expression evaluates to $31 / 15 > 1$.
- **Amended statement (`Papers/arxiv_2311_04387/MinOverlap.lean`)**: `Papers.arxiv_2311_04387.laplace_mm1MinAdjOverlap` (and stationary queue specialization `Papers.arxiv_2311_04387.IsMM1Queue.laplace_stationary_minAdjOverlap`) proves that for $0 < \lambda < \mu$ and $0 < \mu + \theta - \lambda$,
  $$\mathbb{E}\left[e^{-\theta M_\infty^*}\right] = \left(1 - \frac{2\lambda^2}{\mu(\mu + \lambda)}\right) + \frac{2\lambda^2(\mu - \lambda)}{\mu(\mu + \lambda)(\mu + \theta - \lambda)},$$
  along with `Papers.arxiv_2311_04387.integrable_exp_neg_mul_mm1MinAdjOverlap_iff` and `Papers.arxiv_2311_04387.mgf_mm1MinAdjOverlap`.

## Source & Attribution

- **Title**: *The Maximum Overlap Time in the M/M/1 Queue*
- **Authors**: Sergio Palomo and Jamol Pender (Cornell University)
- **Copyright**: Copyright © 2023 Sergio Palomo and Jamol Pender (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: <https://arxiv.org/abs/2311.04387v2> (formalized version: `arXiv:2311.04387v2`, submitted 2023-11-07)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work is provided on an "as-is" basis, without warranties or conditions of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2311_04387/` and `Papers/arxiv-2311.04387/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from `arXiv:2311.04387v1`, translating and formalizing the paper's definitions, propositions, lemmas, theorems, and proofs in Lean 4 (including repaired Laplace-transform formulas documented in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, propositions, lemmas, and theorems in Sections 2–4 of `arXiv:2311.04387v2` are formalized in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with **zero custom axioms**, **zero imported megatheorems**, and **zero open-conjecture hypotheses** (Sections 1 and 5 are prose introduction and conclusion, and Figures 1 and 2 are simulation histograms whose parameter pairs $(\lambda, \mu) = (0.8, 1)$ and $(0.5, 1)$ are verified analytically in Lean):

1. **Pollaczek–Khinchine stationary $M/M/1$ waiting-time law (`PaperLib/Probability/Queueing/MM1Waiting.lean`)**:
   Proves from first principles that the atom-exponential mixture `ProbabilityTheory.mm1WaitingMeasure` ($(1 - \lambda/\mu)\delta_0 + (\lambda/\mu)\mathrm{Exp}(\mu - \lambda)$ for $0 \le \lambda < \mu$) is invariant under `ProbabilityTheory.lindleyKernel` for centered asymmetric Laplace increments $S - A$ and coincides with Loynes's unique stationary waiting-time measure `ProbabilityTheory.lindleyStationaryMeasure`, with stationary trajectory invariance and transient $n \to \infty$ tail convergence for `ProbabilityTheory.IsMM1Queue`.
2. **Single-server FIFO overlap model and $G/G/1$ indicator representations (`Papers/arxiv_2311_04387/OverlapModel.lean`)**:
   Defines cumulative arrival times `Papers.arxiv_2311_04387.fifoArrivalTime`, departure times `Papers.arxiv_2311_04387.fifoDepartureTime`, pairwise sojourn-interval overlap `Papers.arxiv_2311_04387.customerOverlap`, and all-customer maximum overlap `Papers.arxiv_2311_04387.maxOverlap`; proves Equation (1) (`customerOverlap_of_le`), the back-to-back Lindley waiting-time identities (`customerOverlap_succ`, `customerOverlap_pred`), FIFO reduction of `maxOverlap` over all other customers to adjacent neighbors (`maxOverlap_eq_max_adj`), the waiting-time indicator formulas for maximum overlap (Proposition 3.1, `maxOverlap_eq_indicator`) and minimum adjacent overlap (Proposition 4.1, `minAdjOverlap_eq_indicator`), and the two-sided exponential density of $X - Y$ for independent exponential variables (Lemma 3.2, `pdf_sub_expMeasure_ae_eq`).
3. **Steady-state maximum overlap time (`Papers/arxiv_2311_04387/MaxOverlap.lean`)**:
   Defines `Papers.arxiv_2311_04387.mm1MaxOverlapMeasure` and proves the steady-state upper-tail distribution $\mathbb{P}(M_\infty > t) = \frac{2\lambda}{\mu + \lambda} e^{-(\mu - \lambda)t}$ for $t \ge 0$ (`probReal_mm1MaxOverlap_gt`, stationary queue law `IsMM1Queue.hasLaw_maxOverlap_mm1MaxOverlapMeasure`, and transient $n \to \infty$ convergence `IsMM1Queue.tendsto_measureReal_Ioi_maxOverlap`), positive integer raw moments $\mathbb{E}[M_\infty^p] = \frac{2\lambda}{\mu + \lambda}\frac{p!}{(\mu - \lambda)^p}$ (`moment_mm1MaxOverlap`), variance $\frac{4\lambda\mu}{(\lambda + \mu)^2(\mu - \lambda)^2}$ (`variance_mm1MaxOverlap`), and the repaired Laplace transform (`laplace_mm1MaxOverlap`) and moment-generating function (`mgf_mm1MaxOverlap`).
4. **Steady-state minimum adjacent overlap time (`Papers/arxiv_2311_04387/MinOverlap.lean`)**:
   Defines `Papers.arxiv_2311_04387.mm1MinAdjOverlapMeasure` and proves the steady-state upper-tail distribution $\mathbb{P}(M_\infty^* > t) = \frac{2\lambda^2}{\mu(\mu + \lambda)} e^{-(\mu - \lambda)t}$ for $t \ge 0$ (`probReal_mm1MinAdjOverlap_gt`, stationary queue law `IsMM1Queue.hasLaw_minAdjOverlap_mm1MinAdjOverlapMeasure`, and transient $n \to \infty$ convergence `IsMM1Queue.tendsto_measureReal_Ioi_minAdjOverlap`), positive integer raw moments $\mathbb{E}[(M_\infty^*)^p] = \frac{2\lambda^2}{\mu(\mu + \lambda)}\frac{p!}{(\mu - \lambda)^p}$ (`moment_mm1MinAdjOverlap`), variance (`variance_mm1MinAdjOverlap`), and the repaired Laplace transform (`laplace_mm1MinAdjOverlap`) and moment-generating function (`mgf_mm1MinAdjOverlap`).
5. **Laplace-transform statement discrepancies and joint stationary witness (`Papers/arxiv_2311_04387/Errata.lean`, `## Formalization Notes`)**:
   Proves that the displayed Laplace-transform formulas in Theorem 3.5 and Theorem 4.4 omit the exponential density rate factor $\mu - \lambda$ and agree with the true expectations if and only if $\mu - \lambda = 1$, provides explicit counterexamples on the canonical stationary $M/M/1$ path space at $(\lambda, \mu) = (1/2, 1)$ and $(4/5, 1)$, and verifies all queue and overlap formulas jointly at $(\lambda, \mu) = (4/5, 1)$ (`mm1_stationary_four_fifths_one_joint_witness`).

## Module Mapping

| Source section (`arXiv:2311.04387v2`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 2 (steady-state $M/M/1$ wait tail) | `PaperLib/Probability/Queueing/MM1Waiting.lean` | `mm1WaitingMeasure`, `measureReal_Ioi_mm1WaitingMeasure_of_nonneg`, `mm1WaitingMeasure_eq_lindleyStationaryMeasure`, `IsMM1Queue` |
| Section 2 (Equation (1), overlap recursion) | `Papers/arxiv_2311_04387/OverlapModel.lean` | `fifoArrivalTime`, `fifoDepartureTime`, `customerOverlap`, `customerOverlap_of_le`, `customerOverlap_succ`, `customerOverlap_pred` |
| Section 3 (Proposition 3.1 & Lemma 3.2) | `Papers/arxiv_2311_04387/OverlapModel.lean` | `maxOverlap`, `maxOverlap_eq_max_adj`, `maxOverlap_eq_indicator`, `expDiffPDFReal`, `pdf_sub_expMeasure_ae_eq` |
| Section 3 (Theorems 3.3, 3.4, and 3.5) | `Papers/arxiv_2311_04387/MaxOverlap.lean` | `mm1MaxOverlapMeasure`, `probReal_mm1MaxOverlap_gt`, `moment_mm1MaxOverlap`, `variance_mm1MaxOverlap`, `laplace_mm1MaxOverlap`, `mgf_mm1MaxOverlap` |
| Section 4 (Proposition 4.1) | `Papers/arxiv_2311_04387/OverlapModel.lean` | `minAdjOverlap`, `minAdjOverlap_eq_indicator`, `min_customerOverlap_adj_eq_indicator` |
| Section 4 (Theorems 4.2, 4.3, and 4.4) | `Papers/arxiv_2311_04387/MinOverlap.lean` | `mm1MinAdjOverlapMeasure`, `probReal_mm1MinAdjOverlap_gt`, `moment_mm1MinAdjOverlap`, `variance_mm1MinAdjOverlap`, `laplace_mm1MinAdjOverlap`, `mgf_mm1MinAdjOverlap` |
| Laplace-transform discrepancies & joint intended-domain witness | `Papers/arxiv_2311_04387/Errata.lean` | `laplace_mm1MaxOverlap_eq_printed_iff`, `laplace_mm1MinAdjOverlap_eq_printed_iff`, `stationary_maxOverlap_laplace_counterexample_half_one`, `stationary_minAdjOverlap_laplace_counterexample_half_one`, `mm1_stationary_four_fifths_one_joint_witness` |
| Paper umbrella | `Papers/arxiv_2311_04387/` | Re-exports `OverlapModel`, `MaxOverlap`, `MinOverlap`, and `Errata` |

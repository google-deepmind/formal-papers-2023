# Formalization of Bennedsen, Hillebrand, and Koopman (`arXiv:2311.01053v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *A Regression-Based Approach to the CO2 Airborne Fraction: Enhancing Statistical Precision and Tackling Zero Emissions* (`arXiv:2311.01053v4`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), inside `namespace Papers.arxiv_2311_01053`.

## Formalization Notes

The notes below record verified mathematical discrepancies found in the compiled LaTeX source
`AF_analysis_NCC_v50_joint_R2_arxiv.tex`
(`arXiv:2311.01053v4`, strictly before `\end{document}`), together with formal Lean 4
counterexamples and repairs in `Papers.arxiv_2311_01053`.

---

### 1. Summation Index Typo in Random-Walk Definition (Section S1, line 641)

- **Compiled location**: Supplementary Information Section S1, line 641
  of `arXiv:2311.01053v4`.
- **Printed statement**: The stochastic trend component is printed as $x_t = \sum_{\tau=1}^t \xi_t$
  (repeated index $t$ inside the summand).
- **Note**: With $\xi_t$ fixed inside the sum, $x_t = t \xi_t$, so the first difference
  $x_2 - x_1 = 2 \xi_2 - \xi_1$ disagrees with the random-walk increment $\xi_2$ whenever
  $\xi_2 \neq \xi_1$.
- **Formal counterexample**:
  `Papers.arxiv_2311_01053.randomWalkLevel_literal_typo_counterexample` in
  `Papers/arxiv_2311_01053/Model.lean` constructs an explicit sequence $\xi : \mathbb{N} \to \mathbb{R}$
  with $(\sum_{\tau=1}^2 \xi_2) - (\sum_{\tau=1}^1 \xi_1) \neq \xi_2$.
- **Intended form and repair**: As confirmed in Section 2 (, line 335),
  Section S1 (, Remark S4, line 748), and Section S2.2
  (, line 868), the intended definition is
  $x_t = \sum_{\tau=1}^t \xi_\tau$ (`randomWalkLevel`), which satisfies
  $x_{t+1} - x_t = \xi_{t+1}$ (`randomWalkLevel_succ`) and $z_{t+1} - z_t = b + \xi_{t+1}$
  (`driftEmissionLevel_succ_sub`).

---

### 2. Unjustified Nonvanishing of $c_3 = \sum_{t=1}^\infty (z_0 + b t)^{-3}$ (Section S1, Proof of Proposition S4(i), line 808)

- **Compiled location**: Supplementary Information Section S1, proof of Proposition S4(i), line 808 of `arXiv:2311.01053v4`.
- **Printed claim**: The proof asserts that whenever $b \neq 0$, the cubic series
  $c_3 = \sum_{t=1}^\infty (z_0 + b t)^{-3}$ satisfies $c_3 < \infty$ and $c_3 \neq 0$, and uses
  $\mathbb{E}[C_T^3] \to s c_3 \neq 0$ to conclude that $C_T$ cannot have a Gaussian limit.
- **Note**: The condition $b \neq 0$ (even together with $z_0 + b t \neq 0$ for all $t \ge 1$)
  does not imply $c_3 \neq 0$ when $z_0$ and $b$ have opposite signs and the early negative summands
  cancel the positive tail. Specifically, for $b = 1$ and $z_0 = -2 - \varepsilon$ with
  $\varepsilon \in [1/4, 3/4]$, we have $z_0 + t \neq 0$ for all $t \ge 1$,
  $c_3(1/4) < -62 + 1 < 0$, and $c_3(3/4) > 60 > 0$, so by the intermediate value theorem there
  exists $\varepsilon_* \in [1/4, 3/4]$ with $c_3(\varepsilon_*) = 0$.
- **Formal counterexample**:
  `Papers.arxiv_2311_01053.exists_linearTrend_tsum_cube_eq_zero` in
  `Papers/arxiv_2311_01053/RatioNoCLT.lean`.
- **Formalization**:
  - `Papers.arxiv_2311_01053.tsum_inv_linearTrend_cube_ne_zero` proves that $c_3 \neq 0$ holds
    whenever $b \neq 0$ and $0 < 1 + z_0 / b$ (so all summands $(z_0 + b t)^{-3}$ for $t \ge 1$
    share the strict sign of $b$, covering all positive-trend applications with $z_0 \ge 0, b > 0$).
  - `Papers.arxiv_2311_01053.exists_not_tendstoInDistribution_gaussianReal_of_nonzero_trend`
    proves Proposition S4(i) unconditionally for every $z_0, b \in \mathbb{R}$ with $b \neq 0$ and
    $z_0 + b t \neq 0$ ($t \ge 1$) via symmetric $\pm 1$ Rademacher disturbances and
    characteristic functions.

---

### 3. Window Lower-Index Typo in Moving-Window CAF (Section S3, Eq. `\eqref{eq:CAFapp2}`, line 973)

- **Compiled location**: Supplementary Information Section S3,
  Eq. `\eqref{eq:CAFapp2}`, line 973 of `arXiv:2311.01053v4`.
- **Printed formula**: The moving-window cumulative airborne fraction is printed as
  $\mathrm{CAF}_{t_0, t}(w) = \mathrm{CAF}_{\max\{t_0 - w + 1,\, t_0\}, t} =
  \sum_{j = \max\{t_0 - w + 1,\, t_0\}}^t G_j / \sum_{j = \max\{t_0 - w + 1,\, t_0\}}^t E_j$
  for $w \ge 1$.
- **Note**: Over $\mathbb{N}$ (or any integer window length $w \ge 1$), $t_0 - w + 1 \le t_0$,
  so $\max\{t_0 - w + 1, t_0\} = t_0$ identically. Thus the literal formula collapses to the
  full-sample $\mathrm{CAF}_{t_0, t}$ for every window size $w \ge 1$, contradicting lines 976–983
  where $w = 1$ yields the yearly ratio $G_t / E_t$.
- **Formal counterexample**:
  `Papers.arxiv_2311_01053.movingWindowCAF_literal_typo_counterexample` in
  `Papers/arxiv_2311_01053/Extensions.lean` verifies this failure explicitly at $t_0 = 2023$,
  $t = 2024$, $w = 1$.
- **Intended form and repair**: Replacing $t_0 - w + 1$ with $t - w + 1$ yields
  $\mathrm{CAF}_{\max\{t - w + 1,\, t_0\}, t}$ (`movingWindowCAF`), which recovers $G_t / E_t$ at
  $w = 1$ (`movingWindowCAF_one`) and has window cardinality $\min(w, t - t_0 + 1)$
  (`card_movingWindowCAF_support`).

## Source & Attribution

- **Title**: *A Regression-Based Approach to the CO2 Airborne Fraction: Enhancing Statistical Precision and Tackling Zero Emissions*
- **Author(s)**: Mikkel Bennedsen, Eric Hillebrand, Siem Jan Koopman
- **Copyright**: Copyright © 2023 Mikkel Bennedsen, Eric Hillebrand, Siem Jan Koopman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01053 (`arXiv:2311.01053v4`); arXiv stat.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, algebraic identities, finite-sample comparisons, limit theorems, moment non-existence results, and state-space filter properties in the compiled preprint `AF_analysis_NCC_v50_joint_R2_arxiv.tex` (`arXiv:2311.01053v4`, strictly before `\end{document}`) are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), built on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers. Empirical data analyses, historical climate time-series estimates, and Monte Carlo simulation experiments in the preprint contain no mathematical theorems and are not part of the formalization.

Verified mathematical discrepancies in the compiled source text, together with formal Lean 4 counterexamples and amended statements, are documented in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2311_01053/`](Papers/arxiv_2311_01053/) — Root export module re-exporting all formalization submodules.
- [`Model.lean`](Papers/arxiv_2311_01053/Model.lean) — Ratio and regression airborne fraction models (1)–(4) (`ratioEstimator`, `regressionEstimator`, `covariateRatioEstimate`, `covariateRegressionEstimate`), homoskedastic Gauss–Markov variance comparison (`variance_regressionEstimator_le_variance_ratioEstimator`), cointegration predicate (`IsCointegratedWith`), variance estimator (`regressionVarianceEstimate`), random-walk-with-drift emissions (`driftEmissionLevel`), and càdlàg partial-sum process (`cadlagPartialSum`).
- [`LaggedWalkLimit.lean`](Papers/arxiv_2311_01053/LaggedWalkLimit.lean) — Section 1 cointegration verification (`isCointegratedWith_driftEmissionLevel`), bivariate Brownian limit predicate (`IsBivariateBrownianD01`) and asymptotic variance (`regressionAsymptoticVar`, `regressionAsymptoticVar_pos`), almost-sure cubic emissions normalization (`ae_tendsto_denominator_driftEmissionLevel`), and lagged walk-innovation convergence in probability (`tendsto_measureReal_lagged_walk_mul`).
- [`TrendFunctionalLimit.lean`](Papers/arxiv_2311_01053/TrendFunctionalLimit.lean) — Skorokhod $J_1$ closedness of $C[0, 1]$ (`isClosed_continuous_skorokhodD01`), linear-trend Riemann functional (`trendFunctionalSeq`, `trendFunctional`), diagonal Skorokhod convergence (`tendsto_trendFunctionalSeq_diag_of_continuous`), and Brownian Gaussian law $\mathcal{N}(0, b^2 V_{00} / 3)$ (`hasLaw_mul_trendFunctional_brownian`).
- [`RegressionAsymptotics.lean`](Papers/arxiv_2311_01053/RegressionAsymptotics.lean) — Proposition S1 super-efficient CLT (`tendstoInDistribution_regressionEstimator_sub`), Remark S1 variance-estimator consistency (`tendstoInMeasure_mul_pow_regressionVarianceEstimate`), and standard normal Studentization (`tendstoInDistribution_studentized_regressionEstimator`, `tendstoInDistribution_studentized_regressionEstimator_of_iIndepFun`).
- [`DonskerWitness.lean`](Papers/arxiv_2311_01053/DonskerWitness.lean) — Remark S2 explicit bivariate Donsker realization (`exists_cointegrated_bivariate_donsker_witness`), verifying joint satisfiability of cointegration and all Proposition S1 / Remark S1 hypotheses on an independent Rademacher innovation space.
- [`RatioConsistencyMoments.lean`](Papers/arxiv_2311_01053/RatioConsistencyMoments.lean) — Proposition S2 superconsistency of $\hat{\alpha}_1$ (`tendstoInMeasure_ratioEstimator_sub`), Remark S4 stationary-ergodic strong-law bridge (`tendstoInMeasure_ratioEstimator_sub_of_isErgodicProcess`), Proposition S3 non-existence of inverse and ratio moments (`not_integrable_inv_pow_of_continuous_pdf`, `not_integrable_div_of_continuous_pdf`, `not_integrable_div_gaussianReal`), and Remark S5 Roe–Baker climate sensitivity ratio (`not_integrable_roeBakerClimateSensitivity_of_continuous_pdf`, `not_integrable_climateTemperatureResponse_of_gaussianReal`).
- [`RatioNoCLT.lean`](Papers/arxiv_2311_01053/RatioNoCLT.lean) — Deterministic-trend moments and $T^{-2}$ variance scaling (`integral_ratioEstimator_deterministicTrend`, `variance_ratioEstimator_deterministicTrend`, `tendsto_mul_sq_variance_ratioEstimator_deterministicTrend`), Proposition S4(i) failure of a general CLT (`exists_not_tendstoInDistribution_gaussianReal_of_nonzero_trend`), line 808 cubic-sum counterexample and adjusted formulation (`exists_linearTrend_tsum_cube_eq_zero`, `tsum_inv_linearTrend_cube_ne_zero`), and Proposition S4(ii) exact and asymptotic Gaussian distribution under Gaussian disturbances (`hasLaw_mul_ratioEstimator_sub_gaussianReal`, `tendstoInDistribution_mul_ratioEstimator_sub_gaussianReal`).
- [`Extensions.lean`](Papers/arxiv_2311_01053/Extensions.lean) — Section S2.1 ADF and Engle–Granger residual uniform consistency (`adfNullResidual`, `adfAltResidual`, `engleGrangerResidual`, `abs_engleGrangerResidual_sub_le`), Section S2.2 drift estimator (`driftEstimator`, `tendsto_variance_driftEstimator_atTop`), Section S2.5 Deming regression (`demingEstimate`, `isMinOn_demingObjective`, `tendsto_demingEstimate_atTop`, `tendsto_demingEstimate_nhdsGT_zero`), Section S3 cumulative airborne fraction and moving-window CAF (`cumulativeAF`, `movingWindowCAF`, `movingWindowCAF_literal_typo_counterexample`), and Sections 4 / S5 time-varying Kalman filter recursion well-posedness at zero emissions (`scalar_kalmanFilterGain_zero_emission`, `scalar_kalmanMeasUpdateCov_zero_emission`).

# Bell-INGARCH Model (`arXiv:2311.11352v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, distribution theory, stationary stochastic
process realizations, moment and autocovariance identities, and conditional maximum likelihood
estimation calculus from Ying Wang, Shuang Chen, and Lianyong Qian, *Bell-INGARCH Model*
(`arXiv:2311.11352v1`), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Formalization Notes

This document records mathematical discrepancies identified in the compiled LaTeX source
(`main.tex`, `arXiv:2311.11352v1`) of Ying Wang, Shuang Chen, and
Lianyong Qian, *Bell-INGARCH Model*, together with the amended formulations and Lean 4
counterexamples included in this formalization.

---

### 1. Compound-Poisson Summand Law in Section 2 (`main.tex`, line 119)

- **Source text (`main.tex`, line 119)**:
  The third bullet summarizing the Bell distribution states:
  > *"If the random variable $Z \sim Bell(\theta)$, $\{Y_i, i=1,2\dots N\}$ is the zero-truncated Poisson distribution with parameter $\theta$ and $Y_i \sim Poisson(e^{\theta}-1)$, then $Y_1+Y_2+\dots+Y_N$ has the same distribution with $Z$."*
- **Note**:
  The text assigns two incompatible distributions to the summands $Y_i$: the zero-truncated Poisson
  law $\mathrm{ZTP}(\theta)$ (`ProbabilityTheory.ztPoissonMeasure θ`, supported on $\{1, 2, \dots\}$
  with PGF $(e^{s\theta} - 1)/(e^\theta - 1)$ for $\theta > 0$) and $\mathrm{Poisson}(e^\theta - 1)$
  (which places positive mass $\exp(1 - e^\theta) > 0$ at $0$). In Castellares, Ferrari, and
  Lemonte (2018), $\mathrm{Poisson}(e^\theta - 1)$ is the distribution of the random number of
  summands $N$, while each $Y_i$ follows $\mathrm{ZTP}(\theta)$.
- **Lean 4 counterexample and amended statement (`Papers/arxiv-2311.11352/BellDistribution.lean`)**:
  - `ztPoissonMeasure_ne_poissonMeasure_exp_sub_one` proves that for every $\theta \ge 0$,
    `ztPoissonMeasure θ ≠ poissonMeasure (Real.exp θ - 1).toNNReal`.
  - `not_hasLaw_ztPoisson_and_poisson_exp_sub_one` proves that no random variable $Y$ under any
    measure can simultaneously have both laws (with non-vacuity witness
    `exists_hasLaw_ztPoissonMeasure`).
  - `bellDistribution_eq_compoundPoisson` and `bellDistribution_hasLaw_random_sum` formalize the
    repaired compound-Poisson identity $\mathrm{Bell}(\theta) = \mathrm{CP}(e^\theta - 1, \mathrm{ZTP}(\theta))$
    and the random-sum representation $\sum_{i=1}^N Y_i \sim \mathrm{Bell}(\theta)$ with
    $N \sim \mathrm{Poisson}(e^\theta - 1)$ and $Y_i \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{ZTP}(\theta)$.

---

### 2. Parameter-Linear vs. Mean-Linear Recursion in Section 3 (`main.tex`, lines 137 and 174)

- **Source text (`main.tex`, lines 137 and 174)**:
  Equation `(3.2)` defines the linear model recursion on the Bell parameter $\lambda_t$ as
  $\lambda_t = \alpha_0 + \alpha_1 X_{t-1} + \beta_1 \lambda_{t-1}$ (more generally
  $\lambda_t = \alpha_0 + \sum_{i=1}^p \alpha_i X_{t-i} + \sum_{j=1}^q \beta_j \lambda_{t-j}$),
  whereas line 174 expands the conditional mean process $Z_t = \mathbb{E}[X_t \mid \mathcal{F}_{t-1}] = \lambda_t e^{\lambda_t}$
  as $Z_t = \alpha_0 + \sum_{i=1}^p \alpha_i X_{t-i} + \sum_{j=1}^q \beta_j Z_{t-j}$.
- **Note**:
  Because the map $\lambda \mapsto \lambda e^\lambda$ is nonlinear and grows superlinearly, a linear
  recursion on $\lambda_t$ is distinct from a linear recursion on $Z_t = \lambda_t e^{\lambda_t}$.
  Moreover, under the parameter-linear recursion `IsLinearBellIngarch`, whenever $\alpha_0 > 0$ and
  at least one lagged-count coefficient $\alpha_i > 0$, iterating the Bell moment-generating
  function over two steps yields a double-exponential series against `bellMeasure` that diverges to
  $+\infty$, so no process on a probability space can even have integrable counts at all times. By
  contrast, the mean-linear recursion `IsMeanLinearBellIngarch` admits genuine square-integrable
  second-order stationary realizations (`meanLinearPairPathMeasure`).
- **Formalization (`Papers/arxiv-2311.11352/Defs.lean`, `MeanLinearStationary.lean`, `StationaryMoments.lean`)**:
  Both specifications are formalized separately as `IsLinearBellIngarch` and
  `IsMeanLinearBellIngarch`; `IsLinearBellIngarch.not_integrable_of_pos` and
  `IsLinearBellIngarch.not_isWeaklyStationary_of_pos` establish the double-exponential moment
  blowup for $\alpha_0 > 0, \exists i,\, \alpha_i > 0$, while
  `isMeanLinearBellIngarch_meanLinearPairProcess`, `isWeaklyStationary_meanLinearPairCount`, and
  `isWeaklyStationary_meanLinearPairCondMean` construct the stationary `L²` realization for
  `IsMeanLinearBellIngarch`.

---

### 3. Unconditional Mean Formula in Section 3, Theorem (1) (`main.tex`, line 154)

- **Source text (`main.tex`, line 154)**:
  For a second-order stationary BELL-INGARCH$(p, q)$ model with $\sum_{i=1}^p \alpha_i + \sum_{j=1}^q \beta_j < 1$,
  Theorem (1) prints:
  $$\mu = \frac{(1 - \sum_{j=1}^q \beta_j)\ln \alpha_0 + \sum_{i=1}^p \alpha_i(\alpha_0 - \ln \alpha_0)}{\sum_{i=1}^p \alpha_i} \cdot \exp\!\left(\frac{(1 - \sum_{j=1}^q \beta_j)\ln \alpha_0 + \sum_{i=1}^p \alpha_i(\alpha_0 - \ln \alpha_0)}{\sum_{i=1}^p \alpha_i}\right).$$
- **Note**:
  1. When $\sum_{i=1}^p \alpha_i = 0$ (for example, `(p, q) = (1, 1)` with $\alpha_0 = 1, \alpha_1 = 0, \beta_1 = 1/2$),
     the printed denominator $\sum_{i=1}^p \alpha_i$ vanishes so the closed-form quotient is
     mathematically undefined, whereas the stationary parameter-linear `IsLinearBellIngarch`
     process `twoStateBellPathMeasure 2 2` exists and has true unconditional mean $2 e^2 > 0$.
  2. When $\sum_{i=1}^p \alpha_i > 0$ (the well-defined regime for the printed quotient), taking
     expectations in the mean-linear recursion
     $Z_t = \alpha_0 + \sum_{i=1}^p \alpha_i X_{t-i} + \sum_{j=1}^q \beta_j Z_{t-j}$ yields
     $\mu = \alpha_0 / (1 - \sum_{i=1}^p \alpha_i - \sum_{j=1}^q \beta_j)$. At $(p, q) = (1, 1)$
     with $(\alpha_0, \alpha_1, \beta_1) = (1, 1/2, 0)$ ($\sum \alpha_i = 1/2 > 0$), the printed
     formula is well-defined and evaluates to $e$, whereas every stationary
     `IsMeanLinearBellIngarch` process (witnessed unconditionally by
     `meanLinearPairPathMeasure 1 (1/2) 0`) has unconditional mean $2 \ne e$ (and under
     `IsLinearBellIngarch`, no integrable stationary process exists by item 2).
- **Formal repair and counterexamples (`Papers/arxiv-2311.11352/StationaryMoments.lean`)**:
  - `IsCondBell.integral_natCast_eq_integral_condMeanBell` proves $\mathbb{E}[X_t] = \mathbb{E}[Z_t] = \mathbb{E}[\lambda_t e^{\lambda_t}]$.
  - `IsMeanLinearBellIngarch.integral_natCast_eq` proves
    $\mathbb{E}[X_t] = \alpha_0 / (1 - (\sum_{i=1}^p \alpha_i + \sum_{j=1}^q \beta_j))$.
  - `not_printedBellMeanFormula_meanLinear` and `not_printedBellMeanFormula_meanLinear_witness`
    formally refute `printedBellMeanFormula` on well-defined parameters ($\alpha_0 = 1$,
    $\alpha_1 = 1/2 > 0$, $\beta_1 = 0$); `IsLinearBellIngarch.not_isWeaklyStationary_of_pos`
    rules out weakly stationary parameter-linear processes whenever $\alpha_0 > 0$ and
    $\sum \alpha_i > 0$; and `exists_stationary_paramLinear_zero_alpha` witnesses a genuine
    stationary parameter-linear process with mean $2 e^2$ at $\alpha = 0$ where the printed
    denominator vanishes.

---

### 4. Unconditional Variance Identity in Section 3, Theorem (2) (`main.tex`, line 161)

- **Source text (`main.tex`, lines 160–161)**:
  Theorem (2) writes:
  $$\sigma^2 = \operatorname{Var}(X_t) = E(\operatorname{Var}(X_t \mid \mathcal{F}_{t-1})) + \operatorname{Var}(E(X_t \mid \mathcal{F}_{t-1})) = E(\lambda_t)(1 + E(\lambda_t)) \cdot e^{E(\lambda_t)} + \operatorname{Var}(\lambda_t) \cdot e^{\operatorname{Var}(\lambda_t)}.$$
- **Note**:
  While the law of total variance $\mathrm{Var}(X_t) = \mathbb{E}[\lambda_t(1 + \lambda_t)e^{\lambda_t}] + \mathrm{Var}(\lambda_t e^{\lambda_t})$
  holds for every square-integrable `IsCondBell` process, replacing $\mathbb{E}[\lambda_t(1+\lambda_t)e^{\lambda_t}] + \mathrm{Var}(\lambda_t e^{\lambda_t})$
  by $\mathbb{E}[\lambda_t](1 + \mathbb{E}[\lambda_t])e^{\mathbb{E}[\lambda_t]} + \mathrm{Var}(\lambda_t)e^{\mathrm{Var}(\lambda_t)}$
  interchanges nonlinear functions with expectations and variances and fails on genuine stationary
  Bell-INGARCH models.
- **Formal repair and counterexamples (`Papers/arxiv-2311.11352/StationaryMoments.lean`)**:
  - `IsCondBell.variance_natCast_eq` proves the exact law of total variance decomposition
    $\mathrm{Var}(X_t) = \mathbb{E}[\mathrm{condVarBell}\,\lambda\,t] + \mathrm{Var}(\mathrm{condMeanBell}\,\lambda\,t)$.
  - `not_printedBellVarFormula_twoStateBellProcess` proves strict failure on the stationary
    two-state process `twoStateBellPathMeasure 1 2`.
  - `not_printedBellVarFormula_meanLinear` and `not_printedBellVarFormula_meanLinear_witness` prove
    strict failure (`printedBellVarFormula < Var(X_t)`) across every second-order stationary
    `IsMeanLinearBellIngarch 1 1 1 ![1/2] ![0]` process, instantiated unconditionally on
    `meanLinearPairPathMeasure 1 (1/2) 0`.

---

### 5. Lower Summation Limit in Section 3, Theorem (4) (`main.tex`, line 175)

- **Source text (`main.tex`, line 175)**:
  For $k \ge 1$, Theorem (4) prints:
  $$\operatorname{cov}(Z_t, X_{t-k}) = \sum_{i=1}^p \alpha_i \gamma_X(|k-i|) + \sum_{j=1}^{\min(k-1, q)} \beta_j \gamma_X(k-j) + \sum_{j=1}^q \beta_j \gamma_Z(j-k).$$
- **Note**:
  In expanding $\sum_{j=1}^q \beta_j \mathrm{cov}(Z_{t-j}, X_{t-k})$, the indices $1 \le j \le \min(k-1, q)$
  (where $k - j \ge 1$, giving $\mathrm{cov}(Z_{t-j}, X_{t-k}) = \gamma_X(k - j)$) are already
  separated into the second sum, so the third sum covers the remaining indices $j \ge k$, i.e.
  $j = \min(k - 1, q) + 1, \dots, q$ (where $j - k \ge 0$ and $\mathrm{cov}(Z_{t-j}, X_{t-k}) = \gamma_Z(j - k)$).
  Starting the third sum at $j = 1$ double-counts $1 \le j \le \min(k - 1, q)$.
- **Formal repair and counterexamples (`Papers/arxiv-2311.11352/StationaryMoments.lean`)**:
  - `IsMeanLinearBellIngarch.autocov_yuleWalker` proves the partitioned Yule–Walker identity with
    the third sum restricted to indices $j$ satisfying $\neg(j + 1 \le k - 1)$, i.e., $j + 1 \ge k$.
  - `not_printedYuleWalker_meanLinear` and `not_printedYuleWalker_meanLinear_witness` prove that
    for every second-order stationary `IsMeanLinearBellIngarch 1 1 1 ![1/4] ![1/4]` process
    (instantiated unconditionally on `meanLinearPairPathMeasure 1 (1/4) (1/4)`) at lag $k = 2$,
    $\gamma_Z(-1) = \frac{1}{2}\mathrm{Var}(Z_0) \ge \frac{1}{16} > 0$, so
    $\mathrm{cov}(Z_t, X_{t-2}) < \mathrm{printedYuleWalkerRHS}$.

---

### 6. Score and Second-Derivative Formulas in Section 4 (`main.tex`, lines 220 and 225)

- **Source text (`main.tex`, lines 215, 220, and 225)**:
  For the single-observation log-likelihood contribution
  $$l_t(\theta) = x_t \log(\lambda_t) + (-e^{\lambda_t} + 1) + \log(B_{x_t}) - \log(x_t!),$$
  line 220 prints the first derivative as
  $$\frac{\partial l_t(\theta)}{\partial \theta} = \left[\frac{x_t}{\lambda_t} - \lambda_t e^{\lambda_t}\right] \frac{\partial \lambda_t}{\partial \theta},$$
  and line 225 prints the second derivative as
  $$\frac{\partial^2 l_t(\theta)}{\partial \theta \partial \theta^T} = \left[-\frac{x_t}{\lambda_t^2} - e^{\lambda_t} - \lambda_t^2 e^{\lambda_t}\right]\left(\frac{\partial \lambda_t}{\partial \theta}\right)\left(\frac{\partial \lambda_t}{\partial \theta}\right)^T + \left[\frac{x_t}{\lambda_t} - \lambda_t e^{\lambda_t}\right]\frac{\partial^2 \lambda_t}{\partial \theta \partial \theta^T}.$$
- **Note**:
  Differentiating $-e^{\lambda_t} + 1$ with respect to $\lambda_t$ yields $-e^{\lambda_t}$ rather
  than $-\lambda_t e^{\lambda_t}$ (which is the negative Bell mean), and differentiating
  $x_t / \lambda_t - e^{\lambda_t}$ a second time with respect to $\lambda_t$ yields
  $-x_t / \lambda_t^2 - e^{\lambda_t}$ rather than $-x_t / \lambda_t^2 - e^{\lambda_t} - \lambda_t^2 e^{\lambda_t}$.
  Under $X_t \mid \lambda_t \sim \mathrm{Bell}(\lambda_t)$, the true scalar score $x_t / \lambda_t - e^{\lambda_t}$
  has expectation $0$ and satisfies Bartlett's identity
  $\mathbb{E}[-\partial_{\lambda_t}^2 l_t(\theta)] = \mathrm{Var}(\partial_{\lambda_t} l_t(\theta)) = e^{\lambda_t}/\lambda_t + e^{\lambda_t}$,
  whereas the printed score factor $x_t / \lambda_t - \lambda_t e^{\lambda_t}$ has nonzero
  expectation $(1 - \lambda_t)e^{\lambda_t}$ whenever $\lambda_t \ne 1$.
- **Formal repair and counterexamples (`Papers/arxiv-2311.11352/Likelihood.lean` and `Estimation.lean`)**:
  - `hasDerivAt_bellLogLikTerm`, `hasFDerivAt_bellLogLikTerm`, `hasFDerivAt_bellLogLik`,
    `hasDerivAt_bellScoreCoeff`, `bellHessianMatrixTerm_eq`, `integral_bellScoreCoeff_bellMeasure`,
    `integral_neg_bellHessianCoeff_bellMeasure`, and `variance_bellScoreCoeff_bellMeasure` formalize
    the true derivatives and Bartlett identities.
  - `integral_printedBellScore_eq`, `not_hasFDerivAt_bellLogLikTerm_printedScore_scenarioA1`, and
    `bellHessianMatrixTerm_ne_printedHessian_scenarioA1` prove that the printed formulas fail on
    every trajectory $x : \mathbb{N} \to \mathbb{N}$ under simulation scenario `(A1)`
    ($\theta = (0.6, 0.06, 0.10)$, $\lambda_0 = 0.6$).

## Source & Attribution

- **Title**: *Bell-INGARCH Model*
- **Author(s)**: Ying Wang, Shuang Chen, Lianyong Qian
- **Copyright**: Copyright © 2023 Ying Wang, Shuang Chen, Lianyong Qian (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11352 (`arXiv:2311.11352v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers the analytical definitions, probabilistic properties, and estimation
calculus of Sections 2–6 of `main.tex` (`arXiv:2311.11352v1`) under
standard Lean axioms:

1. **Bell Numbers and One-Parameter Bell Distribution (`Papers/arxiv-2311.11352/BellDistribution.lean`)**:
   Formalizes Section 2 (`main.tex`, lines 84–120) on top of the reusable measure-theoretic Bell
   distribution library (`PaperLib.Probability.Distributions.Bell.Basic` and
   `PaperLib.Probability.Distributions.Bell.Properties`):
   - Exponential generating function $\sum_{n=0}^\infty \frac{B_n}{n!} x^n = \exp(e^x - 1)$,
     Dobiński's formula $B_n = e^{-1} \sum_{k=0}^\infty k^n / k!$, and identification of $B_n$ as
     the $n$-th raw moment of $\mathrm{Poisson}(1)$ (`(2.1)`).
   - Bell probability mass function and random-variable law $P(Z = z) = \theta^z e^{-e^\theta + 1} B_z / z!$
     (Definition 1, `(2.2)`), probability-generating function $G_Z(s) = \exp(e^{s\theta} - e^\theta)$,
     mean $\mathbb{E}[Z] = \theta e^\theta$, variance $\mathrm{Var}(Z) = \theta(1 + \theta)e^\theta$
     (`(2.3)`), and strict overdispersion $\mathrm{Var}(Z)/\mathbb{E}[Z] = 1 + \theta > 1$ for $\theta > 0$.
   - Bidirectional non-nesting between positive-parameter Bell and Poisson families, quadratic
     small-parameter total-variation bound $d_{\mathrm{TV}}(\mathrm{Bell}(\theta), \mathrm{Poisson}(\theta)) \le 2\theta^2$,
     parameter identifiability, strict monotone likelihood ratio and first-order stochastic
     monotonicity, infinite divisibility, and the repaired compound-Poisson representation
     $\mathrm{Bell}(\theta) = \mathrm{CP}(e^\theta - 1, \mathrm{ZTP}(\theta))$ using canonical
     zero-truncated Poisson measures `ProbabilityTheory.ztPoissonMeasure` (see `## Formalization Notes` item 1).

2. **Filtered Conditional Bell Model (`Papers/arxiv-2311.11352/Defs.lean`)**:
   Formalizes Section 3 (`main.tex`, lines 122–147):
   - Filtered conditional Bell specification `IsCondBell` (`X_t | ℱ_{t-1} ~ Bell(λ_t)` on `ℤ`)
     and one-sided `IsCondBellNat` (`X_{t+1} | ℱ_t ~ Bell(λ_{t+1})` on `ℕ` for `{X_t, t ≥ 1}` with
     initial state `(X 0, lam 0)`), together with measure-theoretic derivations of the conditional
     mean $\mathbb{E}[X_t \mid \mathcal{F}_{t-1}] = \lambda_t e^{\lambda_t}$ and conditional
     variance $\mathrm{Var}(X_t \mid \mathcal{F}_{t-1}) = \lambda_t(1 + \lambda_t)e^{\lambda_t}$.
   - General Bell-INGARCH$(p, q)$ (`IsGeneralBellIngarch`, `(3.1)`), parameter-linear
     BELL-INGARCH$(p, q)$ (`IsLinearBellIngarch`, `(3.2)`) with its pure-ARCH (`q = 0`) and
     pure-feedback (`p = 0`) specializations, one-sided nonlinear perturbed NBELL-INGARCH$(1, 1)$
     (`IsNonlinearBellIngarch`, `(3.3)`) with its $\gamma = 0$ reduction to the one-sided linear
     model `IsOneSidedLinearBellIngarch11` (`isNonlinearBellIngarch_zero_iff`), and mean-linear
     Bell-INGARCH$(p, q)$ (`IsMeanLinearBellIngarch`; see `## Formalization Notes` item 2).

3. **Markov Chain and Two-Sided Stationary Process Realizations (`MarkovRealization.lean`, `StationaryProcess.lean`, `MeanLinearStationary.lean`)**:
   - Constructs the one-sided Markov transition kernels `bellIngarchKernel`,
     `linearBellIngarchKernel`, and `nonlinearBellIngarchKernel` on $(\mathbb{N}^p) \times (\mathbb{R}_{\ge 0}^q)$,
     verifies their one-step recursions, strict intensity positivity, and conditional Bell
     singleton laws, and proves unconditional realizations of `IsNonlinearBellIngarch` (for all
     $\alpha_0 > 0$ and $\alpha_1, \beta_1, \gamma \ge 0$, including the paper's positive domain
     $\alpha_0, \alpha_1, \beta_1, \gamma > 0$) and `IsOneSidedLinearBellIngarch11`
     (`isNonlinearBellIngarch_markovChainLaw`, `exists_isNonlinearBellIngarch`,
     `isOneSidedLinearBellIngarch11_markovChainLaw`; `MarkovRealization.lean`).
   - Constructs a two-sided non-i.i.d. second-order stationary general Bell-INGARCH$(p, q)$ process
     on $\mathbb{Z} \to \mathbb{N}$ via Kolmogorov's projective extension (`twoStateBellPathMeasure`),
     proving `IsWeaklyStationary`, `IsGeneralBellIngarch p q`, strictly positive lag-$1$
     autocovariance, and non-independence of adjacent observations for $0 < \theta_0 < \theta_1$
     (`StationaryProcess.lean`).
   - Constructs a two-sided square-integrable second-order stationary mean-linear
     Bell-INGARCH$(1, 1)$ count and conditional-mean realization on
     $\mathbb{Z} \to \mathbb{N} \times \mathbb{R}_{\ge 0}$ (`meanLinearPairPathMeasure`) for all
     $\alpha_0 > 0$ and $\alpha_1 + \beta_1 \le 1 / 2$ via Krylov–Bogoliubov tightness and
     Kolmogorov's projective extension (`MeanLinearStationary.lean`).

4. **Unconditional Moments, Variance, Cross-Covariance, and Yule–Walker Equations (`StationaryMoments.lean`)**:
   Formalizes all four parts of the main theorem of Section 3 (`main.tex`, lines 148–201):
   - Part (1): $\mathbb{E}[X_t] = \mathbb{E}[Z_t] = \mathbb{E}[\lambda_t e^{\lambda_t}]$, the
     stationary mean $\alpha_0 / (1 - \sum_{i=1}^p \alpha_i - \sum_{j=1}^q \beta_j)$ under
     `IsMeanLinearBellIngarch`, double-exponential moment blowup (`IsLinearBellIngarch.not_integrable_of_pos`)
     under `IsLinearBellIngarch` whenever $\alpha_0 > 0$ and some $\alpha_i > 0$, and non-vacuous
     stationary counterexamples to `printedBellMeanFormula` (see `## Formalization Notes` item 3).
   - Part (2): Law of total variance decomposition
     $\mathrm{Var}(X_t) = \mathbb{E}[\lambda_t(1 + \lambda_t)e^{\lambda_t}] + \mathrm{Var}(\lambda_t e^{\lambda_t})$,
     together with disproofs of the second printed equality both on `twoStateBellPathMeasure 1 2`
     and across all stationary linear realizations `IsMeanLinearBellIngarch 1 1 1 ![1/2] ![0]`
     (see `## Formalization Notes` item 4).
   - Part (3): Piecewise cross-covariance identity
     $\mathrm{cov}(X_t, Z_{t-k}) = \mathrm{cov}(Z_t, Z_{t-k})$ for $k \ge 0$ and
     $\mathrm{cov}(X_t, Z_{t-k}) = \mathrm{cov}(X_t, X_{t-k})$ for $k < 0$.
   - Part (4): Autocovariance identity $\gamma_X(k) = \mathrm{cov}(Z_t, X_{t-k})$ ($k \ge 1$) and
     the partitioned Yule–Walker recursion for $\gamma_X(k)$, together with a stationary
     counterexample on `IsMeanLinearBellIngarch 1 1 1 ![1/4] ![1/4]` (`meanLinearPairPathMeasure`)
     to the printed unshifted lower summation limit (see `## Formalization Notes` item 5).

5. **Conditional Maximum Likelihood Calculus, Information Criteria, and Diagnostics (`Likelihood.lean`, `Estimation.lean`)**:
   Formalizes Sections 3–6 (`main.tex`, lines 135–145, 205–231, 298–315, 422–440):
   - Conditional log-likelihood `bellLogLikTerm` and `bellLogLik`, global single-observation
     maximality and Kullback–Leibler divergence optimality (`bellKLDivergence`), repaired score and
     Hessian coefficients (guarded by `0 < lam`), first- and second-order Fréchet derivatives,
     observed information matrix $H_n(\theta)$, score unbiasedness, Bartlett's second identity, and
     positive semidefiniteness of the conditional Fisher information matrix (`Likelihood.lean`).
   - General `(p, q)` (`p* = max(p, q)`) and `(1, 1)` linear and nonlinear BELL-INGARCH intensity
     trajectories, the full Section 4 optimization constraint set
     `linearBellParamSet11 = {θ | 0 < θ 0 ∧ 0 ≤ θ 1 ∧ 0 ≤ θ 2 ∧ θ 1 + θ 2 < 1}` (`main.tex`,
     lines 129, 227, 286, 370) together with its open interior
     `linearBellParamInterior11 = interior linearBellParamSet11` (`interior_linearBellParamSet11`),
     composite log-likelihood smoothness and interior CML score optimality over
     `linearBellParamSet11` (`score_linearBellIntensity11_eq_zero_of_isMaxOn`, requiring interiority
     `θ ∈ linearBellParamInterior11` since boundary maximizers at $\alpha_1 = 0$ or $\beta_1 = 0$
     need not satisfy $\partial l / \partial \theta = 0$) with an explicit interior maximizer
     witness (`exists_isMaxOn_linearBellParamSet11`), disproofs of the printed Section 4 score and
     Hessian derivative formulas on simulation scenario `(A1)` (see `## Formalization Notes` item 6),
     simulation error metrics (`made`, `mse`, $\mathrm{MADE}^2 \le \mathrm{MSE}$), information
     criteria (`aic`, `bic`, $\mathrm{AIC} \le \mathrm{BIC}$ for $n \ge 8$), and zero-mean,
     unit-variance, lag-uncorrelated filtered Pearson residuals (`Estimation.lean`).

Numerical Monte Carlo tables (Section 5) and empirical R numerical optimization fits on the two
real datasets (Section 6) are empirical simulations and data-analysis tables rather than mathematical
theorems, and are outside the formalization scope.

## Module Structure

- `Papers/arxiv_2311_11352/`: Root export module.
- `Papers/arxiv-2311.11352/BellDistribution.lean`: Bell numbers, Dobiński formula, EGF, PMF, PGF,
  moments, overdispersion, Poisson comparisons, identifiability, stochastic monotonicity, infinite
  divisibility, and compound-Poisson representation (Section 2).
- `Papers/arxiv-2311.11352/Defs.lean`: Conditional Bell specification `IsCondBell`, conditional
  expectation/variance derivations, and Bell-INGARCH$(p, q)$ model predicates (Section 3).
- `Papers/arxiv-2311.11352/MarkovRealization.lean`: One-sided Markov kernels and step realizations
  for general, linear, and nonlinear Bell-INGARCH processes (Section 3).
- `Papers/arxiv-2311.11352/StationaryProcess.lean`: Two-sided non-i.i.d. second-order stationary
  general Bell-INGARCH$(p, q)$ process on $\mathbb{Z} \to \mathbb{N}$ via Kolmogorov extension
  (Section 3).
- `Papers/arxiv-2311.11352/MeanLinearStationary.lean`: Two-sided square-integrable second-order
  stationary mean-linear Bell-INGARCH$(1, 1)$ process on $\mathbb{Z} \to \mathbb{N} \times \mathbb{R}_{\ge 0}$
  via Krylov–Bogoliubov tightness and Kolmogorov extension (Section 3).
- `Papers/arxiv-2311.11352/StationaryMoments.lean`: Section 3 Theorem (1)–(4) unconditional mean,
  parameter-linear moment blowup, variance decomposition, cross-covariance, and Yule–Walker
  equations (Section 3).
- `Papers/arxiv-2311.11352/Likelihood.lean`: Conditional log-likelihood, Kullback–Leibler
  optimality, repaired score, Hessian, observed information matrix, Bartlett identity, and Fisher
  information matrix (Section 4).
- `Papers/arxiv-2311.11352/Estimation.lean`: General `(p, q)` and `(1, 1)` linear/nonlinear
  intensity recursions, interior CML optimality, Section 4 formula disproofs, `MADE`/`MSE`,
  `AIC`/`BIC`, and filtered Pearson residuals (Sections 3–6).
- `## Formalization Notes`: Detailed mathematical notes and compiling counterexamples
  for statement discrepancies in `arXiv:2311.11352v1`.

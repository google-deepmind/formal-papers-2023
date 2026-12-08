# Mixed Poisson Process with Stacy Mixing Variable (`arXiv:2303.10226v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Mixed Poisson process with Stacy mixing variable - Working version* by
Pavlina K. Jordanova, Mladen Savov, Assen Tchorbadjieff, and Milan Stehlík (`arXiv:2303.10226v1`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing the compiled LaTeX source
`arXiv_2023.tex` of Pavlina K. Jordanova, Mladen Savov, Assen
Tchorbadjieff, and Milan Stehlík, *Mixed Poisson process with Stacy mixing variable - Working
version* (`arXiv:2303.10226v1`). Each item below is accompanied by a compiling Lean 4 counterexample
on genuine probability and measure carriers satisfying the paper's standing assumptions, together
with the corresponding amended statement.

---

### 1. Section 2, Remark on $c = -1$ (`arXiv_2023.tex`, line 122)

- **Source statement (`arXiv:2303.10226v1`, Section 2, line 122)**: For $\tau \in \mathrm{Exp\text{-}St}(\alpha, \beta; c)$
  at $c = -1$ and $t > 0$, the remark writes
  $$P_\tau(t) = 2\frac{\beta}{\Gamma(\alpha)}\sqrt{(\beta t)^{\alpha - 1}} K_{\alpha - 1}\!\left(2\sqrt{\beta t}\right).$$
- **Note**: In Definition 1 (Eq. (7), lines 97–101) and Theorem 1(b)
  ($k\tau \in \mathrm{Exp\text{-}St}(\alpha, k\beta; c)$), $\beta > 0$ is a scale parameter of $\tau$
  (entering through $t/\beta$), whereas the displayed formula on line 122 treats $\beta$ as a rate
  parameter (replacing $1/\beta$ by $\beta$). Evaluating Definition 1 at $c = -1$ via
  $Z_1^\nu(x) = 2 x^{\nu/2} K_\nu(2\sqrt{x})$ at $x = t/\beta$ and $\nu = \alpha - 1$ gives
  $$P_\tau(t) = \frac{2}{\beta \Gamma(\alpha)}\left(\frac{t}{\beta}\right)^{(\alpha - 1)/2} K_{\alpha - 1}\!\left(2\sqrt{\frac{t}{\beta}}\right), \quad t > 0,$$
  which agrees with line 122 when $\beta = 1$ but differs for $\beta \ne 1$. For instance, at
  $\alpha = 1/2, \beta = 2, c = -1, t = 2$, Definition 1 gives $\frac{1}{2} e^{-2}$, whereas line
  122 gives $e^{-4}$.
- **Lean counterexample & amended theorem** (`Papers/arxiv_2303_10226/ExpStacy.lean`):
  - Counterexample: `Papers.arxiv_2303_10226.expStacyPDFReal_neg_one_counterexample`
  - Amended statement: `Papers.arxiv_2303_10226.expStacyPDFReal_neg_one_right`

---

### 2. Section 2, Definition 2 (Eq. (8), lines 126–132) and Theorem 1(e) (line 147)

- **Source statement (`arXiv:2303.10226v1`, Definition 2, lines 128–131)**: Equation (8)
  defines the joint density of
  $(\tau, \xi) \in \mathrm{Exp\text{-}Stacy\text{-}I}(\alpha, \beta; c)$ on $t > 0, x > 0$ as
  $$P_{\tau, \xi}(t, x) = |c|\, t\, \frac{\beta^{c\alpha}}{\Gamma(\alpha)} x^{c\alpha - 1} e^{-(\beta x)^c - t x}.$$
- **Note**: In Theorem 1 (line 139) and its proof (lines 170, 193, 197), $(\tau \mid \xi = x) \in \mathrm{Exp}(x)$
  has conditional density $P_\tau(t \mid \xi = x) = x e^{-tx}$, so the joint density
  $P_\tau(t \mid \xi = x) P_\xi(x)$ of $(\tau, \xi)$ has prefactor $x \cdot x^{c\alpha - 1} = x^{c\alpha}$
  rather than $t x^{c\alpha - 1}$. With $t x^{c\alpha - 1}$, integrating over $t \in (0, \infty)$
  yields $x^{-2}$, so the double integral over $(0, \infty)^2$ diverges to $+\infty$ at
  $\alpha = 1, \beta = 1, c = 1$ and evaluates to $1/2 \ne 1$ at $\alpha = 3, \beta = 1, c = 1$.
  Replacing $t x^{c\alpha - 1}$ by $x^{c\alpha}$ yields a normalized joint probability density that
  matches Theorem 1(a), 1(e), 1(f), and 1(h).
- **Lean counterexamples & repaired declarations** (`Papers/arxiv_2303_10226/ExpStacy.lean`):
  - Counterexamples: `Papers.arxiv_2303_10226.lintegral_literal_bivariateExpStacy_eq_top` and
    `Papers.arxiv_2303_10226.integral_literal_bivariateExpStacy_eq_half`
  - Repaired declarations: `Papers.arxiv_2303_10226.bivariateExpStacyIPDFReal`,
    `Papers.arxiv_2303_10226.isProbabilityMeasure_bivariateExpStacyIMeasure`, and
    `Papers.arxiv_2303_10226.hasLaw_bivariateExpStacyIMeasure_of_hasCondDistrib`

---

### 3. Section 2, Theorem 1(d) (lines 145–146) and Theorem 2(d) (lines 256–257) — Strict Moment-Existence Boundaries

- **Source statement (`arXiv:2303.10226v1`, lines 145–146 and 256–257)**: Theorem 1(d) states finite
  moment and variance formulas for $z \ge -1$, $\frac{z}{c} \le \alpha$, and
  $\max(\frac{2}{c}, \frac{1}{c}) \le \alpha$; Theorem 2(d) similarly writes $\frac{1}{c} \le \alpha$
  for $\mathbb{E}T_n$ and $\max(\frac{1}{c}, \frac{2}{c}) \le \alpha$ for $\mathbb{D}T_n$.
- **Note**: As reflected in Eq. (3) (line 53, $\delta/c > -\alpha$ with
  $\delta = -z$) and in the Section 2 Notes on $c = 1$ (line 302, $\alpha > 1$ and $\alpha > 2$),
  the Gamma factors $\Gamma(z + 1)$, $\Gamma(\alpha - z/c)$, $\Gamma(\alpha - 1/c)$, and
  $\Gamma(\alpha - 2/c)$ have poles at the boundary endpoints and the corresponding improper
  Lebesgue expectations diverge to $+\infty$ when $z = -1$, $z/c = \alpha$, $1/c = \alpha$, or
  $2/c = \alpha$ (for example, at $\alpha = 1, \beta = 1, c = 1$, $\tau$ has Pareto density
  $(t + 1)^{-2}$ on $(0, \infty)$, so both $\mathbb{E}[\tau^{-1}] = +\infty$ and
  $\mathbb{E}[\tau^1] = +\infty$). Strict inequalities $-1 < z$, $z/c < \alpha$, $1/c < \alpha$,
  and $\max(1/c, 2/c) < \alpha$ characterize finite integrability sharply.
- **Lean counterexamples & amended theorems** (`Papers/arxiv_2303_10226/ExpStacy.lean`,
  `Papers/arxiv_2303_10226/ErlangStacy.lean`):
  - Counterexamples: `Papers.arxiv_2303_10226.lintegral_rpow_expStacyMeasure_neg_one_boundary`,
    `Papers.arxiv_2303_10226.lintegral_rpow_expStacyMeasure_pos_one_boundary`,
    `Papers.arxiv_2303_10226.lintegral_sq_expStacyMeasure_two_boundary`,
    `Papers.arxiv_2303_10226.lintegral_id_erlangStacyMeasure_one_boundary`, and
    `Papers.arxiv_2303_10226.lintegral_sq_erlangStacyMeasure_two_boundary`
  - Amended theorems: `Papers.arxiv_2303_10226.integrable_rpow_of_hasCondDistrib_expRateKernel_iff`,
    `Papers.arxiv_2303_10226.integral_rpow_of_hasCondDistrib_expRateKernel`,
    `Papers.arxiv_2303_10226.variance_of_hasCondDistrib_expRateKernel`,
    `Papers.arxiv_2303_10226.integral_sum_of_hasCondDistrib_iidExpRateKernel`, and
    `Papers.arxiv_2303_10226.variance_sum_of_hasCondDistrib_iidExpRateKernel`

---

### 4. Section 3, Theorem 3(b) (`arXiv_2023.tex`, line 377) — Scale Factors in $\mathbb{D}N(t)$

- **Source statement (`arXiv:2303.10226v1`, Section 3, line 377)**: Theorem 3(b) writes
  $$\mathbb{D}N(t) = \lambda(t)\frac{\Gamma\left(\alpha + \frac{1}{c}\right)}{\beta\Gamma(\alpha)}\left(1 + \frac{\Gamma\left(\alpha + \frac{2}{c}\right)}{\Gamma\left(\alpha + \frac{1}{c}\right)} - \frac{\Gamma\left(\alpha + \frac{1}{c}\right)}{\beta\Gamma(\alpha)}\right), \quad \alpha > -\min\!\left(\frac{1}{c}, \frac{2}{c}\right).$$
- **Note**: For $N(t) = N_1(\xi \lambda(t))$, the law of total variance gives
  $\mathbb{D}N(t) = \mathbb{E}[\xi \lambda(t)] + \mathbb{D}(\xi \lambda(t)) = \lambda(t)\mathbb{E}[\xi] + \lambda(t)^2 \mathbb{D}\xi$.
  Factoring out $\lambda(t)\mathbb{E}[\xi] = \lambda(t)\frac{\Gamma(\alpha + 1/c)}{\beta\Gamma(\alpha)}$
  multiplies both remaining terms inside the parentheses by $\lambda(t)/\beta$:
  $$\mathbb{D}N(t) = \lambda(t)\frac{\Gamma\left(\alpha + \frac{1}{c}\right)}{\beta\Gamma(\alpha)}\left(1 + \frac{\lambda(t)}{\beta}\frac{\Gamma\left(\alpha + \frac{2}{c}\right)}{\Gamma\left(\alpha + \frac{1}{c}\right)} - \frac{\lambda(t)}{\beta}\frac{\Gamma\left(\alpha + \frac{1}{c}\right)}{\Gamma(\alpha)}\right).$$
  At $\alpha = 1, \beta = 1/4, c = 1, \lambda(t) = t, t = 1$, the true Negative Binomial variance is
  $20$, whereas the expression on line 377 evaluates to $-4 < 0$.
- **Lean counterexamples & amended theorems** (`Papers/arxiv_2303_10226/MixedPoissonStacyProcess.lean`):
  - Counterexamples: `Papers.arxiv_2303_10226.erratum_theorem3b_literal_variance_neg` and
    `Papers.arxiv_2303_10226.erratum_theorem3b_variance_ne_literal`
  - Amended theorems: `Papers.arxiv_2303_10226.IsMPPSProcess.variance_natCast` and
    `Papers.arxiv_2303_10226.variance_mppsProcess`

---

### 5. Section 3, Theorem 3(c) and Post-Proof Note 2 (`arXiv_2023.tex`, lines 378–379 and 430) — Generating Function Domain

- **Source statement (`arXiv:2303.10226v1`, lines 379 and 430)**: Theorem 3(c) and Note 2 state
  $$\mathbb{E}(z^{N(t)}) = \mathbb{E}\!\left(e^{-\xi \lambda(t)(1 - z)}\right) = \frac{|c|}{\Gamma(\alpha)} Z_{-c}^{-c\alpha}\!\left(\frac{\lambda(t)}{\beta}(1 - z)\right), \quad z < 1.$$
- **Note**: While the Laplace/Krätzel right-hand side is finite for every $z < 1$,
  interchanging expectation and summation for negative $z$ requires integrability of $z^{N(t)}$ (i.e.,
  $\mathbb{E}[|z|^{N(t)}] < \infty$). When $z < -1$, $z^{N(t)}$ need not be integrable nor need the
  power series $\sum_{n=0}^\infty z^n \mathbb{P}(N(t) = n)$ converge: for $\alpha = 1, \beta = 1,
  c = 1, \lambda(t) = t, t = 1$, $N(1)$ is $\mathrm{Geometric}(1/2)$ with
  $\mathbb{P}(N(1) = n) = 2^{-(n+1)}$, so at $z = -3 < 1$ the terms $(-3/2)^n / 2$ diverge and
  $z^{N(1)} \notin L^1(\mathbb{P})$. For all $z \in [-1, 1]$ (in particular all $z \in [-1, 1)$ and
  $z \in [0, 1)$), $z^{N(t)}$ is integrable across all valid parameters and both identities hold
  for every $t \ge 0$.
- **Lean counterexample & amended theorems** (`Papers/arxiv_2303_10226/MixedPoissonStacyProcess.lean`):
  - Counterexample: `Papers.arxiv_2303_10226.erratum_theorem3c_pgf_not_integrable_neg_three`
  - Amended theorems: `Papers.arxiv_2303_10226.IsMPPSProcess.integrable_pow_of_mem_Icc`,
    `Papers.arxiv_2303_10226.integral_pow_mppsProcess_eq_laplace`, and
    `Papers.arxiv_2303_10226.IsMPPSProcess.integral_pow`

---

### 6. Section 3, Theorem 3(g, h) (`arXiv_2023.tex`, lines 386–389) — Strict Positivity and Ordering of Time Grid

- **Source statement (`arXiv:2303.10226v1`, lines 386–389)**: Theorem 3(g) and Theorem 3(h) quantify
  over $0 \le t_1 \le t_2 \le \dots \le t_n$ while asserting membership in
  $O_{PS}(\alpha, \beta, c; \lambda(t_1), \dots, \lambda(t_n))$ and
  $M_{PS}(\alpha, \beta, c; \lambda(t_1), \dots, \lambda(t_n))$.
- **Note**: Definitions 7 and 8 (lines 350 and 356) define $O_{PS}$ and $M_{PS}$ only for
  strictly increasing positive parameters $0 < \lambda_1 < \lambda_2 < \dots < \lambda_n$. Since
  $\lambda(0) = 0$ and $\lambda$ is strictly increasing on $[0, \infty)$, this requires
  $0 < t_1 < t_2 < \dots < t_n$ (moreover, when $t_1 = \dots = t_n = 0$ so $\lambda(t_n) = 0$, the
  Krätzel factor $Z_{-c}^{-c\alpha - k_n}(0)$ in Definitions 7–8 diverges for e.g. $c = -1,
  \alpha = 1/2, k_n = 1$). Under $0 < t_1 < \dots < t_n$, both Theorem 3(g) and Theorem 3(h) hold
  verbatim, and for $0 \le t_1 \le \dots \le t_n$ with $t_n > 0$ the explicit finite-dimensional
  probability mass formula also holds with $0^0 = 1$.
- **Lean counterexample & amended theorems** (`Papers/arxiv_2303_10226/MixedPoissonStacyProcess.lean`):
  - Counterexample: `Papers.arxiv_2303_10226.erratum_theorem3gh_zero_time_not_orderedPoissonStacy`
  - Amended theorems: `Papers.arxiv_2303_10226.IsMPPSProcess.hasLaw_grid`,
    `Papers.arxiv_2303_10226.IsMPPSProcess.hasLaw_increments`, and
    `Papers.arxiv_2303_10226.IsMPPSProcess.probReal_increments_of_monotone`

---

### 7. Section 3, Theorem 3(i, j) (`arXiv_2023.tex`, lines 390–391) — Time-Change Function $\lambda(t)$ vs. $\lambda(t) = t$

- **Source statement (`arXiv:2303.10226v1`, lines 368–372 and 390–391)**: For a general
  $\{N(t), t \ge 0\} \in \mathrm{MPPS}(\alpha, \beta, c, \lambda(t))$, Theorem 3(i) states that the
  inter-occurrence times $\tau_1, \tau_2, \dots$ are dependent and
  $\mathrm{Exp\text{-}St}(\alpha, \beta; c)$ distributed, and Theorem 3(j) states that
  $T_n \in \mathrm{Erlang\text{-}St}(n; \alpha, \beta; c)$.
- **Note**: Because $N(t) = N_1(\xi \lambda(t))$, the survival probability of $T_1 = \tau_1$
  is $\mathbb{P}(T_1 > t) = \mathbb{P}(N(t) = 0) = \frac{|c|}{\Gamma(\alpha)} Z_{-c}^{-c\alpha}(\lambda(t)/\beta)$,
  which depends on $\lambda(t)$: for instance, at $\alpha = 1, \beta = 1, c = 1$ with
  $\lambda(t) = 2t$, $\mathbb{P}(T_1 > 1) = 1/3$, whereas $\mathrm{Exp\text{-}St}(1, 1; 1)$ assigns
  mass $1/2$ to $(1, \infty)$. Theorem 3(i) and Theorem 3(j) hold as stated for the homogeneous
  linear time scale $\lambda(t) = t$, and for any unbounded time-change function $\lambda$ hold for
  the $\lambda$-transformed arrival times $\lambda(T_n)$ and increments
  $\lambda(T_{k+1}) - \lambda(T_k)$ (matching the inverse transformation `T = TL^(1/2)` in the R
  simulation script of Section 5 for $\lambda(t) = t^2$).
- **Lean counterexamples & amended theorems** (`Papers/arxiv_2303_10226/MixedPoissonStacyRenewal.lean`):
  - Counterexamples: `Papers.arxiv_2303_10226.erratum_theorem3i_not_hasLaw_two_mul` and
    `Papers.arxiv_2303_10226.erratum_theorem3j_not_hasLaw_two_mul`
  - Amended theorems: `Papers.arxiv_2303_10226.hasLaw_countingInterArrival_mppsProcess_id`,
    `Papers.arxiv_2303_10226.not_indepFun_countingInterArrival_mppsProcess_id`,
    `Papers.arxiv_2303_10226.hasLaw_countingArrival_mppsProcess_id`,
    `Papers.arxiv_2303_10226.hasLaw_lam_countingArrival_mppsProcess`, and
    `Papers.arxiv_2303_10226.hasLaw_lam_interArrival_mppsProcess`

---

### 8. Section 3, Theorem 4(b) (`arXiv_2023.tex`, lines 437–440) — Independence of the Random Summation Index $\eta$

- **Source statement (`arXiv:2303.10226v1`, lines 437–440)**: Theorem 4(b) states that if $\eta$ is
  a discrete random variable with values in $\{1, 2, \dots\}$, then
  $N_{1,\xi}(\lambda(t)) + \dots + N_{\eta,\xi}(\lambda(t)) \stackrel{\mathrm{f.d.d.}}{=} N_{\alpha, \beta/\eta, c, \lambda(t)}$,
  where given $\eta = s$, $N_{\alpha, \beta/\eta, c, \lambda} \in \mathrm{MPPS}(\alpha, \beta/s, c, \lambda)$.
- **Note**: Applying Theorem 4(a) inside the law of total probability (line 457) requires
  $\eta$ to be independent of $(\xi, (N_{j,\xi})_{j \ge 1})$. Without independence, taking
  $\alpha = 1, \beta = 1, c = 1, \lambda(t) = t$ and $\eta = 2$ when $N_{1,\xi}(1) = 0$ and $\eta = 1$
  otherwise gives $\mathbb{P}(\sum_{j=1}^\eta N_{j,\xi}(1) = 0) = 1/3$, whereas an $\eta$-mixture of
  $\mathrm{MPPS}(1, 1/s, 1, \mathrm{id})$ processes with the same marginal distribution
  $\mathbb{P}(\eta = 1) = \mathbb{P}(\eta = 2) = 1/2$ assigns probability $5/12 \ne 1/3$ to zero at
  $t = 1$. Assuming $\eta$ independent of $(\xi, (N_{j,\xi})_{j \ge 1})$ yields equality of both the
  full path law and all finite-dimensional distributions.
- **Lean counterexample & amended theorems** (`Papers/arxiv_2303_10226/MixedPoissonStacySuperposition.lean`):
  - Counterexample: `Papers.arxiv_2303_10226.erratum_theorem4b_dependent_eta_counterexample`
  - Amended theorems: `Papers.arxiv_2303_10226.hasLaw_randomSum_mppsScaleKernel`,
    `Papers.arxiv_2303_10226.identDistrib_randomSum_mpps`, and
    `Papers.arxiv_2303_10226.identDistrib_fdd_randomSum_mpps`

## Source & Attribution

- **Title**: *Mixed Poisson process with Stacy mixing variable - Working version*
- **Authors**: Pavlina K. Jordanova, Mladen Savov, Assen Tchorbadjieff, and Milan Stehlík
- **Source**: https://arxiv.org/abs/2303.10226 (`arXiv:2303.10226v1`, 2023-03-17)
- **Copyright**: Copyright © 2023 Pavlina K. Jordanova, Mladen Savov, Assen Tchorbadjieff, and Milan Stehlík (retained under the Creative Commons Attribution 4.0 International license).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work is provided "as-is", without warranties or conditions of any kind, as set forth in Section 5 of CC BY 4.0.
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2303_10226/`, the umbrella `Papers/arxiv_2303_10226/`, and the accompanying `README.md` files constitute an AI-generated formalization adapted from `arXiv:2303.10226v1`.
- **Non-Endorsement Notice**: Nothing in this formalization implies any endorsement by the original authors or licensors.

## Mathematical Scope

All mathematical definitions, propositions, theorems, numbered equations, and analytical special-case
notes in **Sections 1–3** of `arXiv:2303.10226v1` are formalized and proved in **Lean with standard
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom extensions or
unproved conjecture hypotheses:

- **Section 1 (*Description of the Model and Preliminaries*)**: the Stacy (generalized Gamma) law
  $\mathrm{Stacy}(\alpha, \beta; c)$ on $\mathbb{R}$, its Lebesgue density, power and positive/negative
  scale transformations, Gamma power characterization $\xi \stackrel{d}{=} \eta^{1/c}$, Weibull
  ($\alpha = 1, c > 0$) and Fréchet ($\alpha = 1, c < 0$) specializations, sharp real-power moments
  and divergence outside $\delta / c > -\alpha$, cumulative distribution function in terms of the
  lower incomplete Gamma function, Krätzel's integral function $Z_\rho^\nu(x)$ (`Real.kratzel` and
  `Complex.kratzel` in `PaperLib.Analysis.SpecialFunctions.KratzelFunction.Basic` and `PaperLib.Analysis.SpecialFunctions.KratzelFunction.MellinLaplace`), and the Laplace–Stieltjes transform
  $\mathbb{E}[e^{-t\xi}] = \frac{|c|}{\Gamma(\alpha)} Z_{-c}^{-c\alpha}(t/\beta)$.
- **Section 2 (*Exp-Stacy and Erlang-Stacy Distributions*)**: univariate $\mathrm{Exp\text{-}St}(\alpha, \beta; c)$,
  bivariate $\mathrm{Exp\text{-}Stacy\text{-}I}(\alpha, \beta; c)$, multivariate
  $\mathrm{Exp\text{-}Stacy\text{-}II}(\alpha, \beta; c)$, and $\mathrm{Erlang\text{-}St}(n; \alpha, \beta; c)$
  distributions, Pareto ($c = 1$), Macdonald Bessel $K_{\alpha - 1}$ ($c = -1$), and Beta-prime
  ($c = 1$) closed forms, Theorem 1(a)–(h), and Theorem 2(a)–(g), together with concrete product-space
  realizations.
- **Section 3 (*The Mixed Poisson-Stacy Process*)**: univariate $\mathrm{MPStacy}(\alpha, \beta, c)$,
  Negative Binomial specialization at $c = 1$, ordered ($O_{PS}$) and increment ($M_{PS}$)
  multivariate discrete laws, Propositions 1 and 2, the time-changed Mixed Poisson-Stacy counting
  process $\mathrm{MPPS}(\alpha, \beta, c, \lambda)$, Theorem 3(a)–(j), and Theorem 4(a)–(b),
  together with concrete product-space realizations.
- **Sections 4 & 5 (*Conclusions* and *Appendix with the Codes for Simulation of the Sample Paths*)**:
  Section 4 is a qualitative discussion of open parameter-estimation questions, and Section 5
  provides an R script for Monte Carlo trajectory plots rather than formal theorems (note that the
  inverse time-change relationship `T = TL^(1/2)` used in the Section 5 simulation for
  $\lambda(t) = t^2$ is formalized analytically for general unbounded time changes in
  `MixedPoissonStacyRenewal.lean`).

Several minor statement discrepancies in `arXiv:2303.10226v1` (such as strict vs. non-strict
moment-existence boundary inequalities, omitted scale factors $\lambda(t)/\beta$ and $\lambda(t)$ in
the variance formula of Theorem 3(b), and omitted independence of the random index $\eta$ in
Theorem 4(b)) are documented with compiling counterexamples and sharp amended theorems in
`## Formalization Notes`.

## Section-to-Module Mapping

| Paper section / items | Lean module | Principal declarations |
|:--- |:--- |:--- |
| Analytical prerequisite: Krätzel's integral $Z_\rho^\nu(x)$, special values, derivatives, Mellin & stretched-exponential Laplace transforms (Sec. 1, Eq. (5)) | `PaperLib.Analysis.SpecialFunctions.KratzelFunction.Basic`, `PaperLib.Analysis.SpecialFunctions.KratzelFunction.MellinLaplace` | `Complex.kratzel`, `Real.kratzel`, `Real.kratzel_eq_integral_inv`, `Real.kratzelIntegrable_iff_of_pos`, `Real.kratzel_zero`, `Real.kratzel_zero_left`, `Real.kratzel_neg_one_left`, `Real.kratzel_one_left`, `Real.integral_Ioi_rpow_mul_kratzel`, `Real.integral_Ioi_stacy_laplace_nat` |
| Measure-theoretic kernels, homogeneous Poisson counting processes, arrival times, and process superposition kernels | `Papers.arxiv_2303_10226.PoissonCounting` | `Papers.arxiv_2303_10226.expRateKernel`, `Papers.arxiv_2303_10226.iidExpRateKernel`, `Papers.arxiv_2303_10226.IsTimeChangeFunction`, `Papers.arxiv_2303_10226.IsHomogeneousPoissonProcess`, `Papers.arxiv_2303_10226.countingArrival`, `Papers.arxiv_2303_10226.countingInterArrival`, `Papers.arxiv_2303_10226.poissonProcessPathKernel`, `Papers.arxiv_2303_10226.iidPoissonProcessSeqKernel` |
| Section 1: Stacy law, Eq. (1), power/scale closure, Eq. (2), Weibull/Fréchet cases, Eq. (3), Eq. (4), Eq. (6) | `Papers.arxiv_2303_10226.Stacy` | `Papers.arxiv_2303_10226.stacyMeasure`, `Papers.arxiv_2303_10226.stacyPDFReal`, `Papers.arxiv_2303_10226.stacyMeasure_map_rpow`, `Papers.arxiv_2303_10226.stacyMeasure_map_const_mul`, `Papers.arxiv_2303_10226.hasLaw_stacyMeasure_iff_exists_gammaMeasure`, `Papers.arxiv_2303_10226.integral_rpow_of_hasLaw_stacyMeasure`, `Papers.arxiv_2303_10226.measureReal_lt_of_hasLaw_stacyMeasure_of_pos`, `Papers.arxiv_2303_10226.integral_exp_neg_mul_of_hasLaw_stacyMeasure` |
| Section 2, Part I: Definitions 1 & 2 (Eqs. (7), (8)), $c = \pm 1$ notes, Theorem 1(a)–(h) | `Papers.arxiv_2303_10226.ExpStacy` | `Papers.arxiv_2303_10226.expStacyMeasure`, `Papers.arxiv_2303_10226.bivariateExpStacyIMeasure`, `Papers.arxiv_2303_10226.expStacyPosteriorKernel`, `Papers.arxiv_2303_10226.hasLaw_expStacyMeasure_of_hasCondDistrib`, `Papers.arxiv_2303_10226.integral_rpow_of_hasCondDistrib_expRateKernel`, `Papers.arxiv_2303_10226.variance_of_hasCondDistrib_expRateKernel`, `Papers.arxiv_2303_10226.hasCondDistrib_expStacyPosteriorKernel`, `Papers.arxiv_2303_10226.condExp_xi_given_tau_expStacy` |
| Section 2, Part II: Definitions 3 & 4 (Eqs. (9), (11)), Theorem 2(a)–(g), $c = 1$ Beta-prime notes | `Papers.arxiv_2303_10226.ErlangStacy` | `Papers.arxiv_2303_10226.multivariateExpStacyIIMeasure`, `Papers.arxiv_2303_10226.erlangStacyMeasure`, `Papers.arxiv_2303_10226.hasLaw_multivariateExpStacyIIMeasure_of_hasCondDistrib`, `Papers.arxiv_2303_10226.hasLaw_sum_erlangStacyMeasure_of_hasCondDistrib`, `Papers.arxiv_2303_10226.integral_sum_of_hasCondDistrib_iidExpRateKernel`, `Papers.arxiv_2303_10226.variance_sum_of_hasCondDistrib_iidExpRateKernel`, `Papers.arxiv_2303_10226.erlangStacyMeasure_map_div_eq_betaPrimeMeasure` |
| Section 3, Part I: Definitions 5, 7, 8 (Eq. (12)), Note 2 ($c = 1$), Propositions 1 & 2, discrete Bayes posterior kernel | `Papers.arxiv_2303_10226.MixedPoissonStacyDist` | `Papers.arxiv_2303_10226.mpStacyMeasure`, `Papers.arxiv_2303_10226.orderedPoissonStacyMeasure`, `Papers.arxiv_2303_10226.mixedPoissonStacyVecMeasure`, `Papers.arxiv_2303_10226.hasLaw_diffVec_of_orderedPoissonStacyMeasure`, `Papers.arxiv_2303_10226.hasLaw_partialSumVec_of_mixedPoissonStacyVecMeasure`, `Papers.arxiv_2303_10226.mpStacyPosteriorKernel` |
| Section 3, Part II: Definition 6, Theorem 3(a)–(h), Section 3 Notes | `Papers.arxiv_2303_10226.MixedPoissonStacyProcess` | `Papers.arxiv_2303_10226.mppsProcess`, `Papers.arxiv_2303_10226.IsMPPSProcess`, `Papers.arxiv_2303_10226.IsMPPSProcess.hasLaw`, `Papers.arxiv_2303_10226.IsMPPSProcess.integral_natCast`, `Papers.arxiv_2303_10226.IsMPPSProcess.variance_natCast`, `Papers.arxiv_2303_10226.IsMPPSProcess.integral_pow`, `Papers.arxiv_2303_10226.hasCondDistrib_mppsProcess_posterior`, `Papers.arxiv_2303_10226.IsMPPSProcess.hasLaw_grid`, `Papers.arxiv_2303_10226.IsMPPSProcess.hasLaw_increments` |
| Section 3, Part III: Theorem 3(i) and Theorem 3(j) (inter-arrival and arrival laws & dependence) | `Papers.arxiv_2303_10226.MixedPoissonStacyRenewal` | `Papers.arxiv_2303_10226.hasLaw_countingInterArrival_mppsProcess_id`, `Papers.arxiv_2303_10226.not_indepFun_countingInterArrival_mppsProcess_id`, `Papers.arxiv_2303_10226.hasLaw_countingArrival_mppsProcess_id`, `Papers.arxiv_2303_10226.hasLaw_lam_countingArrival_mppsProcess` |
| Section 3, Part IV: Theorem 4(a) and Theorem 4(b) (deterministic and random-index superpositions) | `Papers.arxiv_2303_10226.MixedPoissonStacySuperposition` | `Papers.arxiv_2303_10226.mppsPathMeasure`, `Papers.arxiv_2303_10226.mppsScaleKernel`, `Papers.arxiv_2303_10226.identDistrib_sum_mpps_of_isMPPSProcess`, `Papers.arxiv_2303_10226.identDistrib_randomSum_mpps`, `Papers.arxiv_2303_10226.identDistrib_fdd_randomSum_mpps` |

## Verification Commands

```bash
lake build --no-ansi -q PaperLib.Analysis.SpecialFunctions.KratzelFunction.Basic PaperLib.Analysis.SpecialFunctions.KratzelFunction.MellinLaplace Papers.arxiv_2303_10226
lake exe runLinter --no-build PaperLib.Analysis.SpecialFunctions.KratzelFunction.Basic PaperLib.Analysis.SpecialFunctions.KratzelFunction.MellinLaplace Papers.arxiv_2303_10226
lake exe axioms --module Papers.arxiv_2303_10226
```

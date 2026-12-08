# Formalization of `arXiv:2305.16010v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Olga S. Rozanova, *"On the solution of the Kolmogorov-Feller equation arising in the model of biological evolution"*, `arXiv:2305.16010v2` (`Vestnik_eng.tex`).

## Formalization Notes

This document records four local mathematical discrepancies identified in Olga S. Rozanova, *"On the solution of the Kolmogorov-Feller equation arising in the model of biological evolution"*, `arXiv:2305.16010v2` (`Vestnik_eng.tex`), together with concrete counterexamples to the literal printed expressions and the amended statements proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Zero-Order Coefficient in the Laplace-Transformed PDE (`Vestnik_eng.tex:169–173`)

- **Printed statement:** Applying the Laplace transform $x \mapsto w$ to Eq. `(1)`, the paper writes
  $$\frac{\partial}{\partial t}\mathcal{L}\{P\} + \beta w \frac{\partial}{\partial w}\mathcal{L}\{P\} + \frac{\lambda k}{w+k}\mathcal{L}\{P\} = 0.$$
- **Discrepancy:** Since $\mathcal{L}\bigl\{k \int_0^x P(t,z)e^{-k(x-z)}\,\mathrm{d}z - P(t,x)\bigr\}(w) = \bigl(\frac{k}{w+k} - 1\bigr)\mathcal{L}\{P\}(t,w) = -\frac{w}{w+k}\mathcal{L}\{P\}(t,w)$, moving the right-hand side to the left yields $+\frac{\lambda w}{w+k}\mathcal{L}\{P\}$, not $+\frac{\lambda k}{w+k}\mathcal{L}\{P\}$. Note that the paper's subsequent solution formula `\label{FPLsol}` (`Vestnik_eng.tex:176–177`) satisfies the corrected PDE with $+\frac{\lambda w}{w+k}$.
- **Formalization:**
  - Counterexample: `Papers.arxiv_2305_16010.paper_FPL_counterexample` (`Papers/arxiv_2305_16010/GreenFunction.lean`) proves that for every parameter triple $p = (\beta, \lambda, k)$ with $\beta, \lambda, k > 0$, substituting $\mathcal{L}\{\mathcal{G}\}(t,w,y)$ into the printed expression with $\frac{\lambda k}{w+k}$ at $w = 0$ evaluates to $\lambda \ne 0$.
  - Repair: `Papers.arxiv_2305_16010.laplaceTransform_kfOperator`, `Papers.arxiv_2305_16010.laplaceGreenImage_pde` (`Papers/arxiv_2305_16010/GreenFunction.lean`), and `Papers.arxiv_2305_16010.laplaceTransform_cauchySol_pde` (`Papers/arxiv_2305_16010/CauchyProblem.lean`).

---

### 2. Missing Prefactor $k$ in the Explicit Green's Function $\mathcal{G}_1$ (`Vestnik_eng.tex:232`)

- **Printed statement:** For $\alpha = n = 1$ ($\lambda = \beta$), Section 3 states
  $$\mathcal{G}_1(t,\bar{x}) = (1 - e^{-\beta t}) e^{-k\bar{x}} + e^{-\beta t}\delta(\bar{x}).$$
- **Discrepancy:** Evaluating Eq. `(6)` (`\label{Gfull}`, `Vestnik_eng.tex:199–201`) at $\alpha = 1$ gives a single term $i = s = 1$ with coefficient $C_1^1 (e^{-\beta t} - 1) C_1^1 \frac{(-1)^1}{0!} k^1 = k(1 - e^{-\beta t})$. Without the factor $k$, the total probability mass on $[0, \infty)$ is $\int_0^\infty (1 - e^{-\beta t}) e^{-ku}\,\mathrm{d}u + e^{-\beta t} = \frac{1 - e^{-\beta t}}{k} + e^{-\beta t}$, which fails to equal $1$ whenever $k \ne 1$ and $t > 0$.
- **Formalization:**
  - Counterexample: `Papers.arxiv_2305_16010.paper_G1_formula_mass_ne_one` (`Papers/arxiv_2305_16010/ExamplesAndHyperbolic.lean`) proves that whenever $\alpha = 1$, $k \ne 1$, and $t > 0$, the printed formula has total mass $(1 - e^{-\beta t})/k + e^{-\beta t} \ne 1$.
  - Repair: `Papers.arxiv_2305_16010.greenRegKernel_alpha_one` and `Papers.arxiv_2305_16010.integral_greenRegKernel_alpha_one_add_sing` (`Papers/arxiv_2305_16010/ExamplesAndHyperbolic.lean`) establish $\mathcal{G}_{1,\mathrm{reg}}(t,u) = k(1 - e^{-\beta t})e^{-ku}$ on $u \ge 0$ and unit total probability mass for all $k > 0$ and $t \in \mathbb{R}$.

---

### 3. Regime Condition $\alpha > 1$ for Asymptotic Decay of Jump Discontinuities (`Vestnik_eng.tex:225–226`)

- **Printed statement:** Section 3 remarks without parameter restriction that discontinuities in the initial data $\phi$ persist for all $t > 0$ and that their amplitude tends to zero as $t \to \infty$.
- **Discrepancy:** By Eq. `(3)` and Eq. `(6)`, $P(t,x) = e^{(1-\alpha)\beta t}\phi(x e^{\beta t}) + P_{\mathrm{reg}}(t,x)$ for $x \ge 0$, where $P_{\mathrm{reg}}(t,\cdot)$ is continuous on $[0, \infty)$ for every $\phi \in L^1(0, \infty)$. Consequently, a jump discontinuity $\Delta\phi = \phi(x_0^+) - \phi(x_0^-)$ at $x_0 > 0$ propagates along the characteristic $x(t) = x_0 e^{-\beta t}$ with exact jump magnitude $e^{(1-\alpha)\beta t}|\Delta\phi|$. This amplitude tends to $0$ as $t \to \infty$ if and only if $\alpha = \lambda/\beta > 1$ ($\lambda > \beta$); for $\alpha = 1$ it remains constant ($= |\Delta\phi|$), and for $0 < \alpha < 1$ it grows exponentially as $e^{(1-\alpha)\beta t} \to \infty$.
- **Formalization:**
  - Exact jump law: `Papers.arxiv_2305_16010.cauchySol_jump_at_charCurve` (`Papers/arxiv_2305_16010/CauchyExamples.lean`).
  - Counterexamples: `Papers.arxiv_2305_16010.paper_discontinuity_decay_counterexample` ($\alpha = 1$, $(\beta,\lambda,k) = (1,1,1)$, $\phi = \mathbf{1}_{[0,1]}$, constant jump $1$ for all $t \ge 0$) and `Papers.arxiv_2305_16010.paper_discontinuity_blowup_alpha_lt_one` ($\alpha = 1/2$, $(\beta,\lambda,k) = (1,1/2,1)$, $\phi = \mathbf{1}_{[0,1]}$, jump $e^{t/2} \to \infty$ as $t \to \infty$) in `Papers/arxiv_2305_16010/CauchyExamples.lean`.

---

### 4. Sign of the Zero-Order Term $k\beta Y$ in the Second-Order Hyperbolic PDE (`Vestnik_eng.tex:267–270`)

- **Printed statement:** Setting $Y(t,x) = \int_0^x P(t, x-z)e^{-kz}\,\mathrm{d}z$, Section 4 states that Eq. `(1)` reduces to
  $$\frac{\partial^2 Y}{\partial t\partial x} - \beta x \frac{\partial^2 Y}{\partial x^2} + k \frac{\partial Y}{\partial t} + \bigl(\lambda - \beta(kx + 1)\bigr)\frac{\partial Y}{\partial x} + k\beta Y = 0, \quad x \ge 0.$$
- **Discrepancy:** Since $\partial_x Y + kY = P$, substituting $P = \partial_x Y + kY$ into $\partial_t P = \beta P + \beta x \partial_x P + \lambda k Y - \lambda P$ gives
  $$\partial_{tx} Y + k\partial_t Y = \beta(\partial_x Y + kY) + \beta x(\partial_{xx} Y + k\partial_x Y) + \lambda k Y - \lambda(\partial_x Y + kY),$$
  and moving all terms to the left-hand side cancels $\pm\lambda k Y$ and leaves $-k\beta Y = 0$, with a minus sign rather than $+k\beta Y$.
- **Formalization:**
  - Counterexample: `Papers.arxiv_2305_16010.paper_hyperbolic_plus_sign_counterexample` (`Papers/arxiv_2305_16010/ExamplesAndHyperbolic.lean`) shows that for $(\beta,\lambda,k) = (1,1,1)$ and the smooth classical stationary solution $P(t,x) = e^{-x}$ on $(0,\infty) \times [0,\infty)$ (where $Y(t,x) = x e^{-x}$), the expression with $+k\beta Y$ evaluates at $(t,x) = (1,1)$ to $2e^{-1} \ne 0$.
  - Repair: `Papers.arxiv_2305_16010.hyperbolic_pde_of_solvesKF` (`Papers/arxiv_2305_16010/ExamplesAndHyperbolic.lean`) proves the exact identity with $-k\beta Y = 0$ for every $C^2$ classical solution $P$ of Eq. `(1)`.

## Source & Attribution

- **Title**: *On the solution of the Kolmogorov-Feller equation arising in the model of biological evolution*
- **Author(s)**: Olga S. Rozanova
- **Copyright**: Copyright © 2023 Olga S. Rozanova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16010 (`arXiv:2305.16010v2`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Context

The paper studies the Kolmogorov–Feller integro-differential equation Eq. `(1)` on the half-line $x \ge 0$, $t \ge 0$,
$$\frac{\partial P}{\partial t}(t,x) = \frac{\partial}{\partial x}\bigl(\beta x P(t,x)\bigr) + \lambda\left(k \int_0^x P(t,z)e^{-k(x-z)}\,\mathrm{d}z - P(t,x)\right), \qquad \lim_{x \to 0^+} x P(t,x) = 0,$$
with positive rates $\beta, \lambda, k > 0$ and shape ratio $\alpha = \lambda / \beta > 0$.

Every compiled definition, identity, series representation, stationary limit, Cauchy representation, Section 3 closed-form example, and Section 4 generalization/hyperbolic reduction in `Vestnik_eng.tex` (`arXiv:2305.16010v2`) is formalized. Four local sign/prefactor/regime discrepancies in the source preprint are documented with concrete counterexamples and amended statements in [Formalization Notes](#formalization-notes):

1. **Laplace-transformed PDE (`\label{FPL}`, `Vestnik_eng.tex:169–173`)**: repaired zero-order term $+\frac{\lambda w}{w+k}\mathcal{L}\{P\}$ (paper writes $+\frac{\lambda k}{w+k}\mathcal{L}\{P\}$); counterexample `Papers.arxiv_2305_16010.paper_FPL_counterexample`.
2. **Explicit Green's function $\mathcal{G}_1$ (`Vestnik_eng.tex:232`)**: repaired regular prefactor $k(1 - e^{-\beta t})e^{-k\bar{x}}$ (paper omits $k$, breaking unit probability mass for $k \ne 1$); counterexample `Papers.arxiv_2305_16010.paper_G1_formula_mass_ne_one`.
3. **Characteristic jump propagation (`Vestnik_eng.tex:225–226`)**: exact jump magnitude $e^{(1-\alpha)\beta t}|\phi(x_0^+) - \phi(x_0^-)|$ along $x(t) = x_0 e^{-\beta t}$, decaying as $t \to \infty$ iff $\alpha > 1$; counterexamples `Papers.arxiv_2305_16010.paper_discontinuity_decay_counterexample` ($\alpha = 1$) and `Papers.arxiv_2305_16010.paper_discontinuity_blowup_alpha_lt_one` ($\alpha = 1/2$).
4. **Second-order hyperbolic PDE (`Vestnik_eng.tex:267–270`)**: repaired zero-order term $-k\beta Y$ (paper writes $+k\beta Y$); counterexample `Papers.arxiv_2305_16010.paper_hyperbolic_plus_sign_counterexample`.

## Module Structure

### Reusable Library Module (`PaperLib`)

- `PaperLib/Analysis/Fourier/LaplaceTransform.lean`:
  - `MeasureTheory.laplaceTransform`, `MeasureTheory.measureLaplaceTransform`, and `MeasureTheory.laplaceTransformℂ` (one-sided real, Borel-measure, and complex Laplace transforms on $(0, \infty)$ / $[0, \infty)$).
  - Linearity, scaling, differentiation with respect to parameter (`MeasureTheory.hasDerivAt_laplaceTransform`), integration by parts (`MeasureTheory.laplaceTransform_deriv`, `MeasureTheory.laplaceTransform_deriv_mul_id`), forward convolution theorem (`MeasureTheory.laplaceTransform_posConvolution`, `MeasureTheory.laplaceTransform_posConvolution_mul`), closed-form exponential and Gamma transforms (`MeasureTheory.laplaceTransform_gammaPDFReal`), Lerch's uniqueness theorem (`MeasureTheory.laplaceTransform_injective_of_continuousOn`), and the complex Laplace–Fourier bridge (`MeasureTheory.laplaceTransformℂ_eq_fourier_indicator`).

### Paper Modules (`Papers.arxiv_2305_16010`)

- `Papers/arxiv_2305_16010/`: top-level re-export umbrella for the package.
- `Papers/arxiv_2305_16010/Defs.lean`: parameter structure `KFRates`, jump integral `expJumpIntegral`, Kolmogorov–Feller operator `kfOperator`, classical solution predicate `solvesKF`, Laguerre-type basis functions `psiKernel` and `innerLaguerreSum`, Green's kernel `greenRegKernel` / `greenReg`, Green's probability measure `greenMeasure`, Schwartz distribution `greenDistribution`, stationary Gamma density `stationaryDensity`, Cauchy representation `cauchySolSing` / `cauchySolReg` / `cauchySol`, and exponential convolution transform `expConvTransform`.
- `Papers/arxiv_2305_16010/LaguerreSeries.lean`: Cauchy-integral bounds for `innerLaguerreSum`, absolute convergence and smoothness of `greenRegKernel`, Laplace transforms of `psiKernel`, `innerLaguerreSum`, `greenReg`, and `greenMeasure`, nonnegativity via compound-Poisson series expansion (`greenRegKernel_nonneg`, `greenReg_nonneg`), and unit probability mass (`isProbabilityMeasure_greenMeasure`).
- `Papers/arxiv_2305_16010/GreenFunction.lean`: Laplace transform of `kfOperator` (`laplaceTransform_kfOperator`), repaired Laplace PDE (`laplaceGreenImage_pde`) and Note #1 counterexample (`paper_FPL_counterexample`), binomial expansion (`laplaceGreenImage_binomial_hasSum`), zero-time Dirac/distribution recovery (`greenMeasure_zero_time`, `greenDistribution_zero_time`), finite-sum reduction for integer $\alpha = n \in \mathbb{N}$ (`greenRegKernel_eq_sum_of_natCast`), and classical PDE verification for `greenRegKernel` and `greenReg`.
- `Papers/arxiv_2305_16010/StationaryAsymptotics.lean`: long-time exponential decay of the singular amplitude (`tendsto_greenSingAmp_atTop`), Fourier-inversion and dominated-convergence proof that `u * greenRegKernel p t u` converges uniformly to `u * stationaryDensity p u`, pointwise convergence `greenReg p t x y → stationaryDensity p x` (`tendsto_greenReg_atTop`, `tendsto_greenRegKernel_atTop`), and Laplace-transform convergence (`tendsto_measureLaplaceTransform_greenMeasure_atTop`).
- `Papers/arxiv_2305_16010/StationarySeries.lean`: pointwise convergence of the stationary Laguerre series `\label{Gst}` (`tendsto_stationarySeries_atTop`), finite-sum reduction for integer $\alpha = n \ge 1$ (`stationarySeries_eq_of_natCast`), and global mode classification (`stationaryDensity_strictAntiOn_Ioi_of_le_one`, `stationaryDensity_tendsto_atTop_nhdsWithin_zero_of_lt_one` for $\alpha \le 1$, and `stationaryDensity_max_at_sub_one_div_k` at $x = (\alpha - 1)/k$ for $\alpha > 1$, `Vestnik_eng.tex:215`).
- `Papers/arxiv_2305_16010/CauchyProblem.lean`: Cauchy integral representation Eq. `(3)` (`cauchySol_eq_sing_add_full_integral`, `integral_cauchySol_mul_eq_greenMeasure`), initial-data recovery (`cauchySol_zero_time`), nonnegativity (`cauchySol_nonneg`), exponential integrability and Laplace transform (`laplaceTransform_cauchySol`, `laplaceTransform_cauchySol_pde`), mass conservation (`integral_cauchySol`, `integral_cauchySol_eq_one`), continuity and uniform bounds on `cauchySolReg` (`continuousOn_cauchySolReg`, `abs_cauchySolReg_le`), and the zero-flux boundary condition $\lim_{x \to 0^+} x P(t,x) = 0$ (`tendsto_mul_cauchySol_nhdsWithin_zero`).
- `Papers/arxiv_2305_16010/CauchyClassical.lean`: full classical solvability theorem `solvesKF_cauchySol` proving that `cauchySol p φ` satisfies `solvesKF p` for every initial datum $\phi \in C^1([0, \infty)) \cap L^1(0, \infty)$ (`Vestnik_eng.tex:135–163`).
- `Papers/arxiv_2305_16010/CauchyExamples.lean`: jump-discontinuity propagation along characteristic curves (`cauchySol_jump_at_charCurve`), Note #3 counterexamples (`paper_discontinuity_decay_counterexample`, `paper_discontinuity_blowup_alpha_lt_one`), and explicit closed-form Section 3 Cauchy solutions at $\alpha = 1$ for piecewise-constant and exponential initial data (`cauchySol_indicator_Ioc_alpha_one`, `cauchySol_gammaDensity_zero_alpha_one`).
- `Papers/arxiv_2305_16010/ExamplesAndHyperbolic.lean`: Section 3 explicit Green's functions $\mathcal{G}_1$ and $\mathcal{G}_2$ (`greenRegKernel_alpha_one`, `greenRegKernel_alpha_two`, `paper_G1_formula_mass_ne_one`), normalized Gamma and stretched-Gaussian initial-data families (`gammaDensity`, `stretchedGaussianDensity`), closed-form evolution and Figure 1 (`KF1.ps`, `KF2.ps`, $k = 0.2$, $\beta = 1$, $n \in \{1, 2\}$, $\phi(x) = x e^{-x}$) trajectories (`cauchySol_fig1Rates_n1_exampleInitPhi`, `cauchySol_fig1Rates_n2_exampleInitPhi`, `tendsto_cauchySol_fig1Rates_n1_exampleInitPhi`, `tendsto_cauchySol_fig1Rates_n2_exampleInitPhi`), Section 4 exponential-mixture jump kernels (`expMixtureJump`, `constCoeffDiffOp_expMixtureJump_eq_zero`), repaired second-order hyperbolic PDE reduction (`hyperbolic_pde_of_solvesKF`, `paper_hyperbolic_plus_sign_counterexample`), principal symbol, discriminant, and characteristic curves (`hyperbolicPrincipalSymbol_eq_zero_iff`, `hyperbolicDiscriminant_pos`, `hasDerivAt_charCurve`).

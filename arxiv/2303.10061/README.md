# The Nonlocal Advection Diffusion Equation and the Two-Slit Experiment in Quantum Mechanics (`arXiv:2303.10061v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, integral and differential equations,
asymptotic space-time dilation estimates, operator semigroup constructions, Theorem 3.1, and
two-slit benchmark initial data from Glenn Webb, *"The nonlocal advection diffusion equation and
the two-slit experiment in quantum mechanics"* (`arXiv:2303.10061v1`), proved in Lean 4 under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s. All Lean
declarations reside in `namespace Papers.arxiv_2303_10061`.

## Formalization Notes

Formalization notes for Glenn Webb, *"The nonlocal advection diffusion equation and the two-slit
experiment in quantum mechanics"* (`arXiv:2303.10061v1`, compiled source
`QM-November21,2022.tex`):

### 1. Compact-Set versus Global Uniformity in Equation (2.5)

- **Source location**: Section 2, Equation (2.5), `QM-November21,2022.tex`, lines 141–147.
- **Statement note**: Following the space-time dilation inequality in Equation (2.4)
  (which holds uniformly for all $x \in \mathbb{R}$, $T > 0$, and $t \ge 1$), Equation (2.5)
  states that
  $$\lim_{t \to \infty} t\,\rho(x, t) = \lim_{T \to \infty} t T\,\rho(x, t T) =
    \frac{1}{2\pi} \left|\int_{-\infty}^{\infty} \psi_0(y)\,dy\right|^2$$
  uniformly for $x \in \mathbb{R}$. For initial data
  $\psi_0 \in L^1((\mathbb{R};\mathbb{C}), y^2\,dy) \cap L^2(\mathbb{R};\mathbb{C})$ with
  $\int_{-\infty}^{\infty} \psi_0(y)\,dy \neq 0$, this limit holds pointwise for every
  $x \in \mathbb{R}$ and uniformly on every bounded interval $[-M, M] \subset \mathbb{R}$, but not
  uniformly over all $x \in \mathbb{R}$: for each fixed $t > 0$, the density $x \mapsto \rho(x, t)$
  is integrable on $\mathbb{R}$ with total integral $\int_{-\infty}^{\infty} \rho(x, t)\,dx =
  \|\psi_0\|_{L^2}^2$, whereas a non-negative function uniformly close on all of $\mathbb{R}$ to a
  strictly positive constant cannot have finite integral over $\mathbb{R}$.
- **Formalized statements and witness**:
  - Pointwise convergence for every $x \in \mathbb{R}$:
    `Papers.arxiv_2303_10061.tendsto_mul_freeSchrodingerDensity1D` and
    `Papers.arxiv_2303_10061.tendsto_mul_freeSchrodingerDensity1D_mul` in
    `Papers/arxiv_2303_10061/SchrodingerAsymptotics.lean`.
  - Quantitative rate and uniform convergence on every bounded interval $[-M, M] \subset \mathbb{R}$:
    `Papers.arxiv_2303_10061.abs_mul_freeSchrodingerDensity1D_sub_le_on_Icc`,
    `Papers.arxiv_2303_10061.tendstoUniformlyOn_mul_freeSchrodingerDensity1D_Icc`, and
    `Papers.arxiv_2303_10061.tendstoUniformlyOn_mul_freeSchrodingerDensity1D_mul_Icc` in
    `Papers/arxiv_2303_10061/SchrodingerAsymptotics.lean`.
  - Disproof of global uniform convergence over all $x \in \mathbb{R}$ whenever
    $\int_{\mathbb{R}} \psi_0 \neq 0$, instantiated on the paper's two-slit rectangular step initial
    wavefunction (`s = 1`, `b = 1/10`):
    `Papers.arxiv_2303_10061.not_tendstoUniformly_mul_freeSchrodingerDensity1D` and
    `Papers.arxiv_2303_10061.not_tendstoUniformly_mul_freeSchrodingerDensity1D_mul` in
    `Papers/arxiv_2303_10061/SchrodingerAsymptotics.lean` and
    `Papers.arxiv_2303_10061.not_tendstoUniformly_mul_freeSchrodingerDensity1D_twoSlit_fig3` in
    `Papers/arxiv_2303_10061/SchrodingerTwoSlit.lean`.

### 2. Gaussian Normalization Factor $\sqrt{\pi}$ in Equation (3.5)

- **Source location**: Section 3.1, Equation (3.5), `QM-November21,2022.tex`, lines 261–267 (and
  subsequent contraction and mass-conservation statements on lines 268, 277, and 311).
- **Statement note**: Equation (3.5) writes the prefactor of the one-dimensional
  diffusion semigroup $T_\sigma(t)$ as $\frac{1}{2\sqrt{\sigma t}}$:
  $$(T_\sigma(t) f)(x) = \frac{1}{2\sqrt{\sigma t}} \int_{-\infty}^{\infty}
    \exp\left(-\frac{(x - y)^2}{4\sigma t}\right) f(y)\,dy,$$
  omitting the factor $\sqrt{\pi}$ in the denominator of the standard one-dimensional Gaussian heat
  kernel $\frac{1}{2\sqrt{\pi \sigma t}} \exp(-(x - y)^2 / (4\sigma t))$. Because
  $\int_{-\infty}^{\infty} \exp(-(x - y)^2 / (4\sigma t))\,dx = 2\sqrt{\pi \sigma t}$, the literal
  prefactor $\frac{1}{2\sqrt{\sigma t}}$ yields a kernel of total integral $\sqrt{\pi} \neq 1$ and
  scales $\int_{-\infty}^{\infty} f(y)\,dy$ by $\sqrt{\pi}$ rather than preserving unit integral in
  Equation (3.7) and Theorem 3.1.
- **Formalized statements and witness**:
  - Proof that the literal unnormalized kernel in Equation (3.5) integrates to
    $\sqrt{\pi}$ for all $\sigma > 0$, $t > 0$, and $y \in \mathbb{R}$, scales the total integral
    of every $f \in L^1(\mathbb{R})$ by $\sqrt{\pi}$, and fails to preserve unit integral ($\neq 1$)
    on every unit-mass $f \in L^1(\mathbb{R})$ — instantiated explicitly on the nonnegative
    unit-normalized two-slit initial probability density `nladTwoSlitInitialL1 1 (1/10)`:
    `Papers.arxiv_2303_10061.nladDiffusionKernelUnnormalized` and
    `Papers.arxiv_2303_10061.integral_nladDiffusionKernelUnnormalized` in
    `Papers/arxiv_2303_10061/NladDiffusion.lean`,
    `Papers.arxiv_2303_10061.integral_nladDiffusionKernelUnnormalized_mul_eq_sqrt_pi_mul` and
    `Papers.arxiv_2303_10061.integral_nladDiffusionKernelUnnormalized_mul_ne_one` in
    `Papers/arxiv_2303_10061/NladDiffusionEquation.lean`, and
    `Papers.arxiv_2303_10061.integral_nladDiffusionKernelUnnormalized_twoSlit_ne_one` in
    `Papers/arxiv_2303_10061/NladSemigroup.lean`.
  - Formalization of the standard normalized diffusion kernel
    $K_\sigma(t, x, y) = \frac{1}{2\sqrt{\pi \sigma t}} \exp(-(x - y)^2 / (4\sigma t))$ and
    contraction semigroup $T_\sigma(t)$ satisfying $\|T_\sigma(t)\| \le 1$, Equation (3.6),
    Equation (3.7), and Theorem 3.1:
    `Papers.arxiv_2303_10061.nladDiffusionKernel`,
    `Papers.arxiv_2303_10061.integral_nladDiffusionKernel`,
    `Papers.arxiv_2303_10061.nladDiffusionSemigroup`,
    `Papers.arxiv_2303_10061.integral_nladDiffusionSemigroup` in
    `Papers/arxiv_2303_10061/NladDiffusion.lean`,
    `Papers.arxiv_2303_10061.deriv_time_nladDiffusionSol_eq` and
    `Papers.arxiv_2303_10061.generator_nladDiffusionSemigroup` in
    `Papers/arxiv_2303_10061/NladDiffusionEquation.lean`, and
    `Papers.arxiv_2303_10061.nladSemigroup_nonneg_and_integral_eq_one` in
    `Papers/arxiv_2303_10061/NladSemigroup.lean`.

### 3. Minor Typographical Notes in Displayed Equations

- **Section 2, line 102**: The parenthetical comment before Equation (2.2) states
  "with scaling $\hbar / 2m = 1$", whereas line 98 specifies $\hbar / m = 1$; the propagator kernel
  $(2\pi i t)^{-1/2} \exp(i(x - y)^2 / (2t))$ in Equation (2.2) corresponds to
  $\hbar / m = 1$, i.e., $\partial_t \psi = \frac{i}{2}\partial_x^2 \psi$
  (`Papers.arxiv_2303_10061.deriv_time_freeSchrodingerKernel1D_eq` in
  `Papers/arxiv_2303_10061/SchrodingerPropagator.lean`).
- **Section 3, lines 227–229, 272, 289, and 291–293**:
  - In Equation (3.4), lines 227–229 write integral limits $\pm \frac{3}{2b}$ and
    $\pm \frac{5}{2b}$ (with $s = 1$ substituted) while lines 237–241 write the general shifts
    $\frac{3s}{2b}$ and $\frac{5s}{2b}$
    (`Papers.arxiv_2303_10061.hasDerivAt_nonlocalAdvectionIntegral_threeLevel` in
    `Papers/arxiv_2303_10061/NladDiffusion.lean`).
  - In Equation (3.6), line 272 writes $\frac{\partial}{\partial x} u(x,t)$ on the
    left-hand side of the diffusion equation $\frac{\partial}{\partial t} u(x,t) = \sigma
    \frac{\partial^2}{\partial x^2} u(x,t)$
    (`Papers.arxiv_2303_10061.deriv_nladDiffusionKernel_time_eq_mul_deriv_sq` in
    `Papers/arxiv_2303_10061/NladDiffusion.lean` and
    `Papers.arxiv_2303_10061.deriv_time_nladDiffusionSol_eq` in
    `Papers/arxiv_2303_10061/NladDiffusionEquation.lean`).
  - On line 289, the displayed definition of $B_2 f$ writes shift $s$ in place of $\frac{5s}{2b}$
    from lines 241 and 285 (`Papers.arxiv_2303_10061.nladDiffOp2` in
    `Papers/arxiv_2303_10061/NladOperators.lean`).
  - On lines 291–293, the intermediate step of the exponential factorization writes
    $e^{-2\beta_k t}\exp(t B_k)$ before $e^{-2\beta_k t}\exp(t B_{k,+})\exp(t B_{k,-})$
    (`Papers.arxiv_2303_10061.exp_smul_nladDiffOp` in
    `Papers/arxiv_2303_10061/NladOperators.lean`).

## Source & Attribution

- **Title**: The nonlocal advection diffusion equation and the two-slit experiment in quantum
  mechanics
- **Author**: Glenn Webb
- **Copyright / Public Domain Dedication**: Dedicated to the public domain by the author under the
  CC0 1.0 Universal Public Domain Dedication (`CC0 1.0`, 2023).
- **Source**: `arXiv:2303.10061v1` (<https://arxiv.org/abs/2303.10061>); `arXiv quant-ph (2023)`;
  staged LaTeX source in `QM-November21,2022.tex`.
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (`CC0 1.0`),
  <https://creativecommons.org/publicdomain/zero/1.0/> (legal text:
  <https://creativecommons.org/publicdomain/zero/1.0/legalcode>).
- **Disclaimer of Warranties**: The original paper and this adaptation are provided on an "as-is"
  basis without warranties or representations of any kind (see Section 4(b) of CC0 1.0 at
  <https://creativecommons.org/publicdomain/zero/1.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2303_10061/`
  and `Papers/arxiv_2303.10061/*.lean`) and its accompanying documentation (`README.md`,
  `## Formalization Notes`) are an AI-generated formalization adapted from the source preprint, translating and
  formalizing the mathematical statements and proofs into Lean 4. No endorsement by or affiliation
  with the original author is implied.

## Mathematical Summary & Scope

The paper compares two partial differential equation models of the quantum-mechanical two-slit
experiment on the real line $\mathbb{R}$:

1. **The one-dimensional free Schrödinger equation model (`SE`, Section 2)**:
   For initial data $\psi_0 \in L^1((\mathbb{R};\mathbb{C}), y^2\,dy) \cap L^2(\mathbb{R};\mathbb{C})$
   normalized so that $\int_{-\infty}^{\infty} |\psi_0(x)|^2\,dx = 1$, the solution of
   $\partial_t \psi = \frac{i}{2}\partial_x^2 \psi$ (with scaling $\hbar / m = 1$) is represented
   by the oscillatory integral
   $$\psi(x, t) = \frac{1}{\sqrt{2\pi i t}} \int_{-\infty}^{\infty}
     e^{\frac{i(x - y)^2}{2t}} \psi_0(y)\,dy, \quad t > 0,$$
   with position probability density $\rho(x, t) = (\mathrm{Re}\,\psi(x, t))^2 +
   (\mathrm{Im}\,\psi(x, t))^2$ given by the cosine-sine integral formula (2.3) and satisfying
   total probability conservation $\int_{-\infty}^{\infty} \rho(x, t)\,dx = 1$. In the far-field
   regime, $\rho(x, t)$ satisfies the quantitative uniform space-time dilation inequality (2.4):
   $$\left|\rho(x, tT) - \frac{1}{t}\rho\left(\frac{x}{t}, T\right)\right| \le
     \frac{\sqrt{2}}{\pi t T^2}
     \left(\int_{-\infty}^{\infty} y^2 |\psi_0(y)|\,dy\right)
     \left(\int_{-\infty}^{\infty} |\psi_0(y)|\,dy\right)$$
   for all $x \in \mathbb{R}$, $T > 0$, and $t \ge 1$, together with the asymptotic limit
   $\lim_{t \to \infty} t\,\rho(x, t) = \frac{1}{2\pi} |\int_{-\infty}^{\infty} \psi_0(y)\,dy|^2$
   (pointwise on $\mathbb{R}$ and uniformly on every bounded interval $[-M, M] \subset \mathbb{R}$).
   Section 2.1 instantiates the model on symmetric two-slit rectangular step initial data centered
   at $\pm s$ with half-width $b$ ($0 < b < s$, specifically $s = 1$ and $b = 1/10$), along with
   the Remark 2.1 fringe grouping intervals and Phase 2 dilation error bound from $T = 1/\pi$ to
   $t_c = c/\pi$.

2. **The three-level nonlocal advection-diffusion equation model (`NLAD`, Sections 3 and 4)**:
   On the Banach space $X = L^1(-\infty, \infty)$, the three-level NLAD evolution equation (3.4)
   combines diffusion $\alpha \partial_x^2 \omega$ with nonlocal sign-kernel advection terms at
   three sensing radii $L_0 = s$, $L_1 = \frac{3s}{2b}$, and $L_2 = \frac{5s}{2b}$ with rates
   $\beta_0, \beta_1, \beta_2 > 0$, whose spatial derivatives equal the centered second-difference
   operators
   $$(B_k f)(x) = \beta_k \bigl(f(x + L_k) - 2 f(x) + f(x - L_k)\bigr), \quad k \in \{0, 1, 2\}.$$
   The diffusion contraction semigroup $T_\sigma(t)$ satisfies the pointwise diffusion PDE
   $\partial_t u_\sigma(x, t) = \sigma \partial_x^2 u_\sigma(x, t)$ as well as strong/mild
   $L^1(\mathbb{R})$ Cauchy problem properties with infinitesimal generator $\sigma \frac{d^2}{dx^2}$
   on $C_c^2(\mathbb{R})$, immediate smoothing into the generator domain for $t > 0$, and a bounded
   analytic (holomorphic) extension of its complexification on $L^1(\mathbb{R}; \mathbb{C})$ over
   every open sector $\Sigma_\alpha$ ($\alpha \in (0, \pi/2)$). Since the shift operators
   $(B_{k,\pm} f)(x) = \beta_k f(x \pm L_k)$ and $T_\alpha(t)$ pairwise commute on
   $L^1(\mathbb{R})$, each exponential factors as
   $\exp(t B_k) = e^{-2\beta_k t}\exp(t B_{k,+})\exp(t B_{k,-})$, and Theorem 3.1 proves that
   $$T(t)\omega_0 = T_\alpha(t)\exp(t B_0)\exp(t B_1)\exp(t B_2)\omega_0, \quad t \ge 0,$$
   defines a strongly continuous semigroup of bounded linear operators on $L^1(\mathbb{R})$ giving
   the unique mild (generalized) solution of the abstract Cauchy problem (with explicit PDE
   generator identification on $C_c^2(\mathbb{R})$ and strong differentiability for $t > 0$) and
   preserving almost-everywhere non-negativity and unit total probability
   $\int_{-\infty}^{\infty} (T(t)\omega_0)(x)\,dx = 1$. Section 4 introduces the Phase 1 evaluation
   times, the Phase 2 space-time dilated densities $\hat{\omega}(x, t_c) = \frac{1}{c}\omega(x/c, t_c)$,
   and the benchmark simulation parameters ($\alpha = 1/\pi^3$, $s = 1$, $b = 1/10$,
   $\beta_0 = 1/(8b^2)$, $\beta_1 = \pi/(2b\cdot 15^2)$, $\beta_2 = \pi/(2b\cdot 25^2)$). Empirical
   visual comparisons of the plotted numerical curves in Figures 1–11 are outside the scope of
   deductive formalization; all analytical formulas and benchmark parameters are formalized and
   verified.

## Section-to-Module Mapping

All symbols listed below belong to `Papers.arxiv_2303_10061`:

| Source location (`QM-November21,2022.tex`) | Module | Key Lean declarations |
|:--- |:--- |:--- |
| Section 2, Equations (2.1), (2.2) | `SchrodingerPropagator.lean` | `freeSchrodingerKernel1D`, `freeSchrodingerKernel1D_eq_schrodingerKernel`, `deriv_time_freeSchrodingerKernel1D_eq`, `freeSchrodingerWave1D`, `MemSchrodingerWeightedDomain1D`, `MemSchrodingerWeightedDomain1D.integrable`, `deriv_time_freeSchrodingerWave1D_eq` |
| Section 2, Equations (2.2), (2.3), probability conservation | `SchrodingerDensity.lean` | `freeSchrodingerDensity1D`, `freeSchrodingerDensityTrig1D`, `freeSchrodingerDensity1D_eq_trig`, `schrodingerPropagator_ae_eq_freeSchrodingerWave1D`, `tendsto_freeSchrodingerWave1D_zero_L2`, `integrable_freeSchrodingerDensity1D`, `integral_freeSchrodingerDensity1D_eq`, `integral_freeSchrodingerDensity1D_eq_one` |
| Section 2, Equations (2.4), (2.5) | `SchrodingerAsymptotics.lean` | `abs_freeSchrodingerDensity1D_mul_sub_div_le`, `MemSchrodingerWeightedDomain1D.abs_freeSchrodingerDensity1D_mul_sub_div_le`, `tendsto_mul_freeSchrodingerDensity1D`, `tendsto_mul_freeSchrodingerDensity1D_mul`, `abs_mul_freeSchrodingerDensity1D_sub_le_on_Icc`, `tendstoUniformlyOn_mul_freeSchrodingerDensity1D_Icc`, `tendstoUniformlyOn_mul_freeSchrodingerDensity1D_mul_Icc`, `not_tendstoUniformly_mul_freeSchrodingerDensity1D`, `not_tendstoUniformly_mul_freeSchrodingerDensity1D_mul` |
| Section 2.1 (Figure 3, Remark 2.1, Eq. (3.4) intervals, Phase 2 SE dilation) | `SchrodingerTwoSlit.lean` | `twoSlitStepDensity`, `twoSlitStepWave`, `freeSchrodingerDensity1D_twoSlitStepWave_zero`, `setIntegral_twoSlitStepDensity_slits_eq_one`, `integral_twoSlitStepDensity_eq_one`, `memSchrodingerWeightedDomain1D_twoSlitStepWave`, `integral_twoSlitStepWave`, `deriv_time_freeSchrodingerWave1D_twoSlit_eq`, `fringeCentralInterval`, `fringePosInterval`, `fringeNegInterval`, `fringe_fig3_intervals_eq`, `fringe_eq3_4_additional_intervals_eq`, `abs_freeSchrodingerDensity1D_twoSlit_dilation_le`, `tendsto_mul_freeSchrodingerDensity1D_twoSlit_fig3` |
| Section 3, Equations (3.1), (3.2), (3.4), (3.5), (3.7) | `NladDiffusion.lean` | `nonlocalAdvectionIntegral`, `nonlocalAdvectionIntegral_eq_sub`, `hasDerivAt_nonlocalAdvectionIntegral`, `hasDerivAt_nonlocalAdvectionIntegral_threeLevel`, `nladDiffusionKernel`, `nladDiffusionKernel_eq_heatKernel`, `deriv_nladDiffusionKernel_time_eq_mul_deriv_sq`, `nladDiffusionKernelUnnormalized`, `integral_nladDiffusionKernelUnnormalized`, `nladDiffusionSemigroup`, `norm_nladDiffusionSemigroup_le`, `integral_nladDiffusionSemigroup`, `ae_nonneg_nladDiffusionSemigroup` |
| Section 3.1, Equations (3.5), (3.6) (pointwise PDE, `L¹` Cauchy problem, smoothing, generator) | `NladDiffusionEquation.lean` | `nladDiffusionSol`, `nladDiffusionSemigroup_ae_eq_integral`, `integral_nladDiffusionSol`, `integral_nladDiffusionKernelUnnormalized_mul_eq_sqrt_pi_mul`, `integral_nladDiffusionKernelUnnormalized_mul_ne_one`, `hasDerivAt_spatial_nladDiffusionSol`, `hasDerivAt_spatial_second_nladDiffusionSol`, `hasDerivAt_time_nladDiffusionSol`, `deriv_time_nladDiffusionSol_eq`, `tendsto_nladDiffusionSemigroup_zero`, `isMildSolution_nladDiffusionSemigroup`, `isClassicalSolution_nladDiffusionSemigroup`, `nladDiffusionSemigroup_mem_domain_of_pos`, `hasDerivAt_nladDiffusionSemigroup_of_pos`, `isClassicalSolution_shift_nladDiffusionSemigroup_of_pos`, `mem_domain_nladDiffusionSemigroup`, `generator_nladDiffusionSemigroup` |
| Section 3.1, line 268 (holomorphic / bounded analytic diffusion semigroup on `L¹(ℝ; ℂ)`) | `NladDiffusionHolomorphic.lean` | `nladDiffusionSemigroupComplex`, `isComplexLinear_nladDiffusionSemigroupComplex`, `nladDiffusionSemigroupComplex_ae_eq_ofReal`, `nladDiffusionKernelComplex`, `integral_norm_nladDiffusionKernelComplex`, `nladDiffusionSemigroupComplexExt`, `differentiableOn_nladDiffusionSemigroupComplexExt`, `isBoundedAnalyticExtension_nladDiffusionSemigroupComplex`, `isBoundedAnalyticSemigroup_nladDiffusionSemigroupComplex`, `isAnalyticSemigroup_nladDiffusionSemigroupComplex` |
| Section 3.1, Shift & difference operators $B_{k,\pm}$, $B_k$ and exponentials | `NladOperators.lean` | `nladShiftOp`, `nladDiffOp`, `nladShiftOp0Pos`, `nladShiftOp0Neg`, `nladShiftOp1Pos`, `nladShiftOp1Neg`, `nladShiftOp2Pos`, `nladShiftOp2Neg`, `nladDiffOp0`, `nladDiffOp1`, `nladDiffOp2`, `exp_smul_nladDiffOp`, `integral_nladDiffOp_pow_eq_zero`, `integral_exp_smul_nladDiffOp`, `ae_nonneg_exp_smul_nladDiffOp`, `nladDiffusionSemigroup_commutesWith_nladDiffOp` |
| Section 3.1, Theorem 3.1, Equations (3.8)–(3.10), and Section 4 (Figures 4–11) | `NladSemigroup.lean` | `nladAdvectionOp`, `exp_smul_nladAdvectionOp`, `nladSemigroup`, `nladSemigroup_apply_eq_comp_exp`, `nladSemigroup_generator`, `mem_domain_nladSemigroup`, `generator_nladSemigroup_ae_eq`, `generator_nladSemigroup_ae_eq_integral_advection`, `nladSemigroup_mem_domain_of_pos`, `hasDerivAt_nladSemigroup_of_pos`, `isMildSolution_nladSemigroup`, `eq_nladSemigroup_of_isMildSolution`, `nladSemigroup_nonneg_and_integral_eq_one`, `nladSemigroup_theorem_3_1`, `nladDilatedDensity`, `integrable_nladDilatedDensity`, `ae_nonneg_nladDilatedDensity`, `integral_nladDilatedDensity`, `nladBenchmarkAlpha`, `nladBenchmarkS`, `nladBenchmarkB`, `nladBenchmarkBeta0`, `nladBenchmarkBeta1`, `nladBenchmarkBeta2`, `memLp_twoSlitStepDensity`, `nladTwoSlitInitialL1`, `coeFn_nladTwoSlitInitialL1_eq_freeSchrodingerDensity1D_zero`, `integral_nladDiffusionKernelUnnormalized_twoSlit_ne_one`, `nladBenchmark_nonneg_and_integral_eq_one`, `nladBenchmark_phase1_wellPosed`, `nladBenchmark_phase2_wellPosed` |

## Verification

- `lake build`
- `lake exe runLinter --no-build` (includes axiom auditing)
- `lake exe module-system 'Papers.arxiv_2303_10061'`
- See [Formalization Notes](#formalization-notes) for formalization notes.

# `arxiv-2304.00307` — Model Reduction of Brownian Oscillators: Quantification of Errors and Long-Time Behaviour

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of:

> Matteo Colangeli, Manh Hong Duong, and Adrian Muntean, *Model reduction of Brownian oscillators: quantification of errors and long-time behaviour*, J. Phys. A: Math. Theor. **56** (2023), 355203 (`arXiv:2304.00307`, DOI `10.1088/1751-8121/ace948`, compiled source `error.tex`).

## Formalization Notes

The notes below record mathematical discrepancies identified during the Lean 4 formalization of `error.tex` (*Model reduction of Brownian oscillators: quantification of errors and long-time behaviour*, by Matteo Colangeli, Manh Hong Duong, and Adrian Muntean, `arXiv:2304.00307`). Every discrepancy below refers strictly to the compiled source text, satisfies all standing assumptions of the paper, and is accompanied by a compiling Lean counterexample and an amended theorem inside `namespace Papers.arxiv_2304_00307`.

---

### 1. Stationary Lyapunov Equation Sign (Section 2.2, Lemma 2.1, line 180)

- **Source location**: `error.tex`, Section 2.2, Lemma 2.1, line 180 (for `arXiv:2304.00307`).
- **Source statement**: For $\Sigma_\infty := 2\int_0^\infty e^{sC} D e^{sC^T}\,ds$, the paper writes
  $$2D = C\Sigma_\infty + \Sigma_\infty C^T.$$
- **Note**: Because $C$ is stable (so $e^{tC} \to 0$ as $t \to \infty$), differentiating the finite-horizon integral and applying the fundamental theorem of calculus gives $C\Sigma_\infty + \Sigma_\infty C^T = -2D$, not $+2D$.
- **Lean counterexample**: [`Papers.arxiv_2304_00307.not_paper_lyapunov_sign_finOne`](Papers/arxiv_2304_00307/LinearFokkerPlanckPDE.lean) takes $d = 1$, $C = (-1)$, and $D = (1)$, where $C$ is Hurwitz stable, $D$ is positive definite, and $(C, \sqrt{2D})$ is controllable. Then $\Sigma_\infty = 2\int_0^\infty e^{-2s}\,ds = 1$, so $C\Sigma_\infty + \Sigma_\infty C^T = -2 \neq 2 = 2D$.
- **Formalized statement**: [`Papers.arxiv_2304_00307.isHurwitzStable_lyapunov_eq`](Papers/arxiv_2304_00307/LinearFokkerPlanckPDE.lean) proves $C \Sigma_\infty + \Sigma_\infty C^T = -2D$ for every Hurwitz-stable matrix $C \in M_d(\mathbb{R})$ and $D \in M_d(\mathbb{R})$. (Note also minor typos in Lemma 2.1: line 174 writes "$C$ and $K$" instead of "$C$ and $D$", and Eq. (5) at line 167 implicitly requires $\Sigma(t)$ to be positive definite, established via initial positive definiteness or Kalman controllability in `posDef_linearDiffusionCov_of_posDef` and `posDef_linearDiffusionCov_of_isControllable`.)

---

### 2. Discriminant Hypothesis in the `2 × 2` Matrix Exponential Formula (Section 2.3, Lemma 2.2, lines 185–203)

- **Source location**: `error.tex`, Section 2.3, Lemma 2.2, Eq. (7), lines 185–203 (for `arXiv:2304.00307`).
- **Source statement**: For arbitrary $a, b, c, d \in \mathbb{R}$ satisfying only $a^2 + b^2 + c^2 + d^2 > 0$, the lemma sets $\Delta := \sqrt{(a-d)^2 + 4bc}$ and states $\exp\begin{pmatrix} a & b \\ c & d \end{pmatrix} = \frac{1}{\Delta} \begin{pmatrix} m_{11} & m_{12} \\ m_{21} & m_{22} \end{pmatrix}$ in real hyperbolic functions.
- **Note**: The formula requires the strictly positive real discriminant $(a - d)^2 + 4bc > 0$:
  1. When $(a - d)^2 + 4bc = 0$, $\Delta = 0$, so $1/\Delta$ is undefined in $\mathbb{R}$ (and evaluates to $0$ under Lean's totalized division).
  2. When $(a - d)^2 + 4bc < 0$, no real square root $\Delta \in \mathbb{R}$ satisfies $\Delta^2 = (a - d)^2 + 4bc$, and the eigenvalues are non-real complex conjugates so $\exp$ is trigonometric rather than real hyperbolic.
- **Lean counterexamples**:
  - [`Papers.arxiv_2304_00307.not_magic_formula_identity_finTwo`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) ($I_2 = \mathrm{twoByTwo}\,1\,0\,0\,1$) and [`Papers.arxiv_2304_00307.not_magic_formula_jordan_finTwo`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) ($\mathrm{twoByTwo}\,1\,1\,0\,1$) satisfy $a^2 + b^2 + c^2 + d^2 > 0$ with discriminant $0$, giving a counterexample to the stated identity.
  - [`Papers.arxiv_2304_00307.not_magic_formula_rotation_finTwo`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) ($\mathrm{twoByTwo}\,0\,1\,(-1)\,0$) satisfies $0^2 + 1^2 + (-1)^2 + 0^2 = 2 > 0$ with discriminant $-4 < 0$, proves no $\Delta \in \mathbb{R}$ has $\Delta^2 = -4$, and verifies $(\exp A)_{00} = \cos 1 \neq 0$ ([`Papers.arxiv_2304_00307.exp_rotation_finTwo_apply_zero_zero`](Papers/arxiv_2304_00307/MatrixExpTwo.lean)).
- **Amended statements**: [`Papers.arxiv_2304_00307.exp_twoByTwo_of_disc_pos`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) and [`Papers.arxiv_2304_00307.exp_smul_twoByTwo_eq_of_disc_pos`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) prove the formula under $(a - d)^2 + 4bc > 0$, complemented by [`Papers.arxiv_2304_00307.exp_twoByTwo_of_disc_eq_zero`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) and [`Papers.arxiv_2304_00307.exp_twoByTwo_of_disc_neg`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) completing the real $2 \times 2$ exponential trichotomy.

---

### 3. Missing Square in Theorem 3.1 `(v)` (Section 3, line 272 and lines 427–431)

- **Source location**: `error.tex`, Section 3, Theorem 3.1 `(v)`, Eq. (12), line 272 and proof lines 427–431 (for `arXiv:2304.00307`).
- **Source statement**:
  $$W_2^2(\mu_t, \bar{\mu}_t) \le \left[\frac{\omega|x_0| + |v_0|}{\sqrt{\gamma^2 - 4\omega^2}} + \frac{10}{\beta(\gamma^2 - 4\omega^2)}\right] e^{-\lambda_2 t}.$$
- **Note**: In the derivation at lines 426–427, the square on $(m_x(t) - \bar{m}(t))^2$ was dropped when substituting the bound on $|m(t) - \bar{m}(t)|$, producing a linear prefactor $(\omega|x_0| + |v_0|)/\sqrt{\gamma^2 - 4\omega^2}$ instead of the quadratic prefactor $(\omega|x_0| + |v_0|)^2 / (\gamma^2 - 4\omega^2)$. For large initial data $(x_0, v_0)$, the printed bound fails.
- **Lean counterexample**: [`Papers.arxiv_2304_00307.not_theorem_3_1_v_unsquared`](Papers/arxiv_2304_00307/BrownianOscillatorBounds.lean) takes $\omega = 1$, $\gamma = 5/2$, $\beta = 1$, $x_0 = 0$, $v_0 = 100$, and $t = 2$ (satisfying $0 < \omega$, $2\omega < \gamma$, $0 < \beta$, $0 < t$), showing $W_2^2(\mu_2, \bar{\mu}_2) > 400$ while the printed right-hand side is strictly below $30$.
- **Formalized statement**: [`Papers.arxiv_2304_00307.theorem_3_1_v_repaired`](Papers/arxiv_2304_00307/BrownianOscillatorBounds.lean) proves
  $$W_2^2(\mu_t, \bar{\mu}_t) \le \left[\frac{(\omega|x_0| + |v_0|)^2}{\gamma^2 - 4\omega^2} + \frac{10}{\beta(\gamma^2 - 4\omega^2)}\right] e^{-\lambda_2 t}$$
  for all $t \ge 0$ (and `tendsto_theorem_3_1_v_atTop` deduces $W_2(\mu_t, \bar{\mu}_t) \to 0$). Note also that in the proof of part `(iv)` at line 391, the factor $e^{-2\lambda_1 t}$ in the $e^{-\gamma t}$ term should read $e^{-(\lambda_1 - \lambda_2)t}$, which does not affect the bound since $\lambda_1 > \lambda_2$.

---

### 4. Missing Finite Second Moment and Scaling in Theorem 3.1 `(vi)` (Section 3, line 279 and lines 435–443)

- **Source location**: `error.tex`, Section 3, Theorem 3.1 `(vi)`, line 279 and proof lines 435–443 (for `arXiv:2304.00307`).
- **Source statement**: Claims that if $x_0$ is distributed according to an even probability measure $\rho_0 \in L^1(\mathbb{R})$, then the $W_2$ estimates in parts `(iii)` and `(iv)` still hold (asserting in line 437 that $\mu_t = \mathcal{N}(m(t), \sigma(t)) * \rho_0$).
- **Note**:
  1. An even probability density in $L^1(\mathbb{R})$ need not have a finite second moment. When $\rho_0$ lacks a finite second moment and the linear position scalings $a(t)$ and $e^{-\lambda_2 t}$ differ, both $W_2(\mu_t^{\mathrm{mix}}, \bar{\mu}_t^{\mathrm{mix}})$ and $W_2(\mu_t^{\mathrm{mix}}, \mu_\infty)$ can be infinite.
  2. The random position $x(t) = a(t) x_0 + b(t) v_0 + \text{noise}$ scales $x_0$ by $a(t)$ rather than $1$, so $\mu_t^{\mathrm{mix}}$ is a Markov-kernel mixture (equivalently $\mathcal{N}(b(t)v_0, \sigma(t)) * (a(t)_* \rho_0)$), not $\mathcal{N}(m(t), \sigma(t)) * \rho_0$.
- **Lean counterexample**: [`Papers.arxiv_2304_00307.not_theorem_3_1_vi_cauchy`](Papers/arxiv_2304_00307/BrownianOscillatorBounds.lean) takes $\rho_0 = \mathrm{Cauchy}(0, 1)$ (which is an even probability measure with $L^1$ density `cauchyPDFReal 0 1`), $\omega = 1$, $\gamma = 5/2$, $\beta = 1$, $v_0 = 0$, and $t = 1$, proving both $W_2(\mu_1^{\mathrm{mix}}, \bar{\mu}_1^{\mathrm{mix}}) = \infty$ and $W_2(\mu_1^{\mathrm{mix}}, \mu_\infty) = \infty$.
- **Amended statements**: [`Papers.arxiv_2304_00307.theorem_3_1_vi_repaired_high_friction`](Papers/arxiv_2304_00307/BrownianOscillatorBounds.lean) and [`Papers.arxiv_2304_00307.theorem_3_1_vi_repaired_equilibrium`](Papers/arxiv_2304_00307/BrownianOscillatorBounds.lean) establish the high-friction and equilibrium-convergence bounds for any initial probability measure $\rho_0 \in P_2(\mathbb{R})$ (`TauCeti.HasFiniteMoment 2 ρ₀`) via Markov-kernel disintegration (`wassersteinEDist_two_affineGaussian_comp_le`), replacing $(\omega|x_0| + |v_0|)^2$ by $\int_{\mathbb{R}} (\omega|x| + |v_0|)^2\,\rho_0(dx)$.

---

### 5. Constant-Term and Discriminant Signs in the Invariance Equation (Section 4.1, lines 553 and 593)

- **Source location**: `error.tex`, Section 4.1, Eq. (26) (line 553) and selected root $\hat{\alpha}$ (line 593) (for `arXiv:2304.00307`).
- **Source statement**: Line 553 writes
  $$\alpha(a - k) + \alpha^2 k = k + \alpha(d - k) \iff k\alpha^2 + (a - d)\alpha + k = 0,$$
  and line 593 writes
  $$\hat{\alpha} = \alpha_+ = \frac{-(a - d) + \sqrt{(a - d)^2 - 4k^2}}{2k}.$$
- **Note**: Expanding $\alpha(a - k) + \alpha^2 k = k + \alpha(d - k)$ yields $k\alpha^2 + (a - d)\alpha - k = 0$ (matching the $+4k^2$ discriminant printed on line 561, rather than $+k = 0$ on line 553 or $-4k^2$ on line 593).
- **Lean counterexamples**:
  - [`Papers.arxiv_2304_00307.not_paper_invariance_eq_sign`](Papers/arxiv_2304_00307/CoupledOscillators.lean) takes $a = d = -1$, $k = 1$, $\alpha = 1$: the slaving identity $\alpha(a - k) + \alpha^2 k = k + \alpha(d - k)$ holds for all $\langle x_1 \rangle$, whereas $k\alpha^2 + (a - d)\alpha + k = 2 \neq 0$.
  - [`Papers.arxiv_2304_00307.not_paper_alpha_plus_disc_sign`](Papers/arxiv_2304_00307/CoupledOscillators.lean) takes $a = d = -1$, $k = 1$, showing $(a - d)^2 - 4k^2 = -4 < 0$ admits no real square root.
- **Amended statements**: [`Papers.arxiv_2304_00307.macroSlavingDeriv_eq_microSlavingDeriv_iff`](Papers/arxiv_2304_00307/CoupledOscillators.lean) proves the equivalence with $k\alpha^2 + (a - d)\alpha - k = 0$, and [`Papers.arxiv_2304_00307.coupledAlphaPlus_solves_invariance`](Papers/arxiv_2304_00307/CoupledOscillators.lean) and [`Papers.arxiv_2304_00307.tendsto_reducedDrift_coupledAlphaPlus_nhdsWithin_zero`](Papers/arxiv_2304_00307/CoupledOscillators.lean) verify the $+4k^2$ roots and the small-$k$ selection $a - k + k\alpha_+ \to a$ for $d \le a$.

---

### Additional Formalization Notes

- **Reduced coupled SDE volatility convention (Section 4.2, line 620 vs. line 707)**: Eq. (30) prints $d\hat{x}(t) = \lambda_+\hat{x}(t)\,dt + \hat{D}\,dW_t$ with $\hat{D} = -\lambda_+\overline{\Sigma}_{11}$, whereas the reduced variance $\hat{\Sigma}_1(t) = \overline{\Sigma}_{11}(1 - e^{2\lambda_+ t})$ on line 707 corresponds to diffusion coefficient $\hat{D}$ (noise amplitude $\sqrt{2\hat{D}}$), matching Section 3's $\sqrt{2D_r}\,dW(t)$ convention (`reducedCoupledOUKernel`).
- **Uniform-in-$k$ estimate and proof item labels (Section 4.3, lines 645–649 and 717–798)**: Theorem 4.1 `(i)` is noted at line 745 "for any bounded $k$"; using $1 - e^{-2kt} \le \min(2kt, 1)$, [`Papers.arxiv_2304_00307.theorem_4_1_i_uniform`](Papers/arxiv_2304_00307/CoupledOscillatorsBounds.lean) proves $W_2(\rho_1(t), \hat{\rho}_1(t))^2 \le C k$ uniformly for all $k > 0$ and $t \ge 0$. In the proof of Theorem 4.1, lines 747 and 786 label parts `(ii)` and `(iii)` as `(iii)` and `(iv)`, lines 780–781 write $\hat{\rho}_1(t)^2$ for $\hat{\mu}_1(t)^2$, and the random-initial-data remark at line 798 extends cleanly to arbitrary joint laws on $\mathbb{R}^2$ with finite second moments (`theorem_4_1_random_i_uniform`, `theorem_4_1_random_ii`, `theorem_4_1_random_iii`).

## Source & Attribution

- **Title**: *Model reduction of Brownian oscillators: quantification of errors and long-time behaviour*
- **Author(s)**: M. Colangeli, M. H. Duong, A. Muntean
- **Copyright**: Copyright © 2023 M. Colangeli, M. H. Duong, A. Muntean (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00307 (`arXiv:2304.00307v1`); DOI: https://doi.org/10.1088/1751-8121/ace948; J. Phys. A: Math. Theor. **56** (2023), 355203
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, lemmas, theorems, and formal remarks across Sections 2–4 of `error.tex`, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No external axiomatic pillars or open conjectures are assumed.

- Sections 1 (Introduction) and 5 (Summary and outlook) are expository prose without formal mathematical statements.
- The inactive commented-out draft block (lines 809–865 of `error.tex`) lies outside the compiled document and is excluded.
- Five statement discrepancies found in the compiled text (the sign in Lemma 2.1's stationary Lyapunov equation, the discriminant condition in Lemma 2.2, the missing square in Theorem 3.1 `(v)`, the missing finite second moment and scaling in Theorem 3.1 `(vi)`, and the signs in Section 4.1's invariance equation) are paired with explicit counterexamples and sharp amended theorems; see `## Formalization Notes`.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2304_00307/`](Papers/arxiv_2304_00307/) | Pure re-export umbrella for all eight section modules. |
| [`WassersteinGaussian.lean`](Papers/arxiv_2304_00307/WassersteinGaussian.lean) | Section 2.1: $P_2(\mathbb{R}^d)$, variational $W_2^2$ (Eq. (1)), multivariate Bures–Wasserstein (Eq. (2)), 1D Gaussian $W_2^2$ (Eq. (3)), convolution contraction, and affine Gaussian Markov-kernel disintegration bounds. |
| [`MatrixExpTwo.lean`](Papers/arxiv_2304_00307/MatrixExpTwo.lean) | Section 2.3: $2 \times 2$ real matrix constructor, amended Lemma 2.2 (Eq. (7)) for $(a-d)^2 + 4bc > 0$ via Sylvester–Lagrange interpolation, full real $2 \times 2$ exponential trichotomy, and zero/negative-discriminant counterexamples. |
| [`LinearFokkerPlanck.lean`](Papers/arxiv_2304_00307/LinearFokkerPlanck.lean) | Section 2.2: Lemma 2.1 explicit Gaussian mean/covariance trajectories (Eqs. (5)–(6)), Kalman controllability, and positive definiteness. |
| [`LinearFokkerPlanckPDE.lean`](Papers/arxiv_2304_00307/LinearFokkerPlanckPDE.lean) | Section 2.2: pointwise classical Fokker–Planck PDE verification (Eq. (4)), long-time weak and $W_2$ equilibrium limits, repaired continuous Lyapunov equation, and sign counterexample. |
| [`BrownianOscillator.lean`](Papers/arxiv_2304_00307/BrownianOscillator.lean) | Section 3: 2D underdamped Brownian harmonic oscillator kinetic Fokker–Planck PDE, exact bivariate Gaussian moments, reduced 1D Ornstein–Uhlenbeck kernel and stationary law, and Theorem 3.1 `(i)`. |
| [`BrownianOscillatorBounds.lean`](Papers/arxiv_2304_00307/BrownianOscillatorBounds.lean) | Section 3: Theorem 3.1 `(ii)`–`(iv)`, and counterexamples plus amended statements for Theorem 3.1 `(v)` and `(vi)`. |
| [`CoupledOscillators.lean`](Papers/arxiv_2304_00307/CoupledOscillators.lean) | Section 4.1–4.2: 2-coupled overdamped Brownian oscillators, eigenvalues (Eq. (25)), invariance equation (Eq. (26)) counterexamples and repaired roots with small-coupling selection, symmetric 2D Fokker–Planck PDE (Eq. (32)), and reduced Ornstein–Uhlenbeck kernel. |
| [`CoupledOscillatorsBounds.lean`](Papers/arxiv_2304_00307/CoupledOscillatorsBounds.lean) | Section 4.3: uniform-in-$k$ Theorem 4.1 `(i)`–`(iii)` and random-initial-data extensions. |

## Source Correspondence Table

All formal declarations live inside `namespace Papers.arxiv_2304_00307`.

| Source item (`error.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| Section 2.1, $P_2(\mathbb{R}^d)$ and Eq. (1) (lines 123–136) | `hasFiniteMoment_two_iff_integrable_sq`, `isCoupling_iff_measure_prod_univ`, `wassersteinEDist_two_sq_eq_iInf`, `wassersteinEDist_two_toReal_sq_eq_sInf`, `wassersteinSpace_two_dist_sq_eq_sInf` | Canonical `TauCeti.WassersteinSpace 2 (EuclideanSpace ℝ (Fin d))` and `TauCeti.wassersteinEDist 2`. |
| Section 2.1, Eq. (2) (lines 140–145) | `wassersteinEDist_two_multivariateGaussian_rpow_two_symm`, `wassersteinEDist_two_multivariateGaussian_toReal_sq_symm` | Givens–Shortt / Bures–Wasserstein formula for arbitrary PSD covariances. |
| Section 2.1, 1D Gaussian $W_2^2$, Eq. (3) (lines 146–149) | `gaussianReal_eq_map_multivariateGaussian_finOne`, `wassersteinEDist_two_gaussianReal_toReal_sq`, `wassersteinEDist_two_gaussianReal_sq_stdDev` | Variance and standard-deviation forms plus `sq_sqrt_sub_sqrt_le_abs`. |
| Section 2.2, Eq. (4) (lines 154–160) | `spatialPartial`, `spatialDiv`, `linearDiffusionDensity_solves_fokkerPlanck`, `deriv_linearDiffusionDensity_eq_fokkerPlanck` | Pointwise classical PDE in `HasDerivAt` and `deriv` forms. |
| Section 2.2, Lemma 2.1, Eqs. (5)–(6) (lines 162–182) | `linearDiffusionMean`, `linearDiffusionCov`, `linearDiffusionInfCov`, `linearDiffusionLaw_eq_withDensity`, `linearDiffusionDensity_eq_inv_sqrt_two_pi_det`, `posDef_linearDiffusionCov_of_posDef`, `posDef_linearDiffusionCov_of_isControllable`, `tendsto_linearDiffusionMean_atTop_zero`, `tendsto_linearDiffusionCov_atTop`, `tendsto_wassersteinEDist_toReal_linearDiffusionLaw_atTop`, `isHurwitzStable_lyapunov_eq`, `not_paper_lyapunov_sign_finOne` | Positive definiteness via initial `PosDef` or Kalman controllability; repaired Lyapunov equation $C\Sigma_\infty + \Sigma_\infty C^T = -2D$ and 1D sign counterexample. |
| Section 2.3, Lemma 2.2, Eq. (7) (lines 185–206) | `twoByTwo`, `paperExpTwoNumerator`, `exp_twoByTwo_of_disc_pos`, `exp_smul_twoByTwo_eq_of_disc_pos`, `exp_twoByTwo_of_disc_eq_zero`, `exp_twoByTwo_of_disc_neg`, `not_magic_formula_identity_finTwo`, `not_magic_formula_jordan_finTwo`, `not_magic_formula_rotation_finTwo`, `not_forall_magic_formula_of_sq_sum_pos` | Repaired for $(a-d)^2 + 4bc > 0$ via Sylvester–Lagrange interpolation; complete real $2 \times 2$ trichotomy and counterexamples for $(a-d)^2 + 4bc \le 0$. |
| Section 3, underdamped oscillator & kinetic Fokker–Planck PDE (lines 213–228, 283–326) | `oscillatorDriftMatrix`, `oscillatorDiffMatrix`, `isHurwitzStable_oscillatorDriftMatrix`, `isControllable_oscillator`, `posDef_linearDiffusionCov_oscillator`, `linearDiffusionDensity_oscillator_solves_fokkerPlanck`, `reducedOUKernel` | Kinetic Fokker–Planck PDE on $\mathbb{R}^2$ and reduced 1D Ornstein–Uhlenbeck transition kernel `ProbabilityTheory.ornsteinUhlenbeckKernel`. |
| Section 3, Theorem 3.1 `(i)`–`(iv)`, Eqs. (8)–(11) (lines 229–268, 289–406) | `linearDiffusionMean_oscillator_eq`, `linearDiffusionCov_oscillator_eq`, `theorem_3_1_i`, `theorem_3_1_ii`, `theorem_3_1_iii`, `tendsto_theorem_3_1_iii_high_friction`, `theorem_3_1_iv` | Exact bivariate moments, 1D position marginal, OU invariance, $W_2^2$, high-friction rate, and exponential equilibrium rate $\lambda_2$. |
| Section 3, Theorem 3.1 `(v)`, Eq. (12) (lines 269–278, 408–434) | `not_theorem_3_1_v_unsquared`, `theorem_3_1_v_repaired`, `tendsto_theorem_3_1_v_atTop` | Counterexample to unsquared prefactor and repaired long-time bound. |
| Section 3, Theorem 3.1 `(vi)` (lines 279, 435–444) | `oscillatorPosMarginalMixture`, `oscillatorReducedMixture`, `not_theorem_3_1_vi_cauchy`, `theorem_3_1_vi_repaired_high_friction`, `tendsto_theorem_3_1_vi_high_friction`, `theorem_3_1_vi_repaired_equilibrium` | Standard Cauchy counterexample ($W_2 = \infty$) and $P_2(\mathbb{R})$ disintegration repair via `wassersteinEDist_two_affineGaussian_comp_le`. |
| Section 4.1, deterministic system & invariance equation, Eqs. (24)–(26) (lines 459–595) | `coupledDriftMatrix`, `coupledLambdaPlus`, `coupledLambdaMinus`, `isHurwitzStable_coupledDriftMatrix`, `macroSlavingDeriv_eq_microSlavingDeriv_iff`, `not_paper_invariance_eq_sign`, `not_paper_alpha_plus_disc_sign`, `coupledAlphaPlus`, `coupledAlphaMinus`, `coupledAlphaPlus_solves_invariance`, `tendsto_reducedDrift_coupledAlphaPlus_nhdsWithin_zero` | Exact eigenvalues, invariance sign counterexamples, repaired roots, and small-$k$ selection under $d \le a$. |
| Section 4.2–4.3, symmetric coupled Fokker–Planck PDE (Eq. (32)), reduced OU (Eq. (30)), & Theorem 4.1 `(i)`–`(iii)` (lines 596–797) | `symCoupledDriftMatrix`, `linearDiffusionDensity_solves_fokkerPlanck_symCoupled`, `exp_smul_symCoupledDriftMatrix`, `linearDiffusionMean_symCoupled`, `linearDiffusionCov_symCoupled`, `reducedCoupledOUKernel`, `invariant_reducedCoupledOUKernel`, `theorem_4_1_i_uniform`, `theorem_4_1_i`, `theorem_4_1_ii`, `theorem_4_1_iii` | Exact 2D PDE and OU match; uniform-in-$k > 0$ bound $W_2(\rho_1(t), \hat{\rho}_1(t))^2 \le C k$ and exponential convergence at rate $a$. |
| Section 4.3, random initial data remark (line 798) | `symCoupledMarginalKernel`, `reducedCoupledProdKernel`, `theorem_4_1_random_i_uniform`, `theorem_4_1_random_ii`, `theorem_4_1_random_iii` | Extensions of Theorem 4.1 `(i)`–`(iii)` to finite-second-moment joint initial laws on $\mathbb{R}^2$. |

# Spontaneous Stochasticity in the Presence of Intermittency (`arXiv:2305.09839v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the mathematical definitions, operators, boundary-value problems, and
analytical results in *"Spontaneous stochasticity in the presence of intermittency"* by André Luís
Peixoto Considera and Simon Thalabard (`arXiv:2305.09839v2`), proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Spontaneous stochasticity in the presence of intermittency*
- **Author(s)**: André Luís Peixoto Considera, Simon Thalabard
- **Copyright**: Copyright © 2023 André Luís Peixoto Considera, Simon Thalabard (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09839 (`arXiv:2305.09839v2`); arXiv physics.flu-dyn (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all analytical definitions, equations, and mathematical arguments in the
compiled LaTeX source (`main.tex` and `supplemental.tex`, `arXiv:2305.09839v2`), proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Spatial Correlation Kernel and Cholesky Factorization (`CorrelationCholesky.lean`)**:
   - Piecewise power-law and logarithmic correlation kernel $C^{(\xi)}(r)$ (Eqs. (1) and (6)),
     nonnegativity, decay monotonicity, and Yaglom/Pólya convexity on $(0, 1]$ for $0 < \xi \le 1$.
   - Two-particle correlation matrix $C_2(\xi, r)$ (Eq. (9)), determinant $r^\xi(2 - r^\xi)$,
     positive semidefiniteness on $[0, 1]$, positive definiteness on $(0, 1]$, and explicit
     lower-triangular Cholesky factor $L(\xi, r)$ with $L L^T = C_2$, uniqueness, and
     pair-separation increment covariance $\|L(\xi, r)^T (-1, 1)^T\|^2 = 2 r^\xi$.

2. **Log-Normal Multifractal Scaling and Effective Kolmogorov Roughness (`MultifractalRoughness.lean`)**:
   - Structure-function scaling exponent $\zeta(p) = p(\xi/2 + \gamma^2) - \gamma^2 p^2 / 2$
     (Eq. (7)), invariance $\zeta(2) = \xi$, and quadratic peak bound.
   - Kolmogorov continuity roughness $\xi_K(\xi, \gamma) = 2 \sup_{p > 0} (\zeta(p) - 1)/p$
     (Eq. (8)), recovery $\xi_K(\xi, 0) = \xi$, exact optimizer $p_K = \sqrt{2}/|\gamma|$, closed
     form $\xi_K(\xi, \gamma) = \xi + 2\gamma^2 - 2\sqrt{2}|\gamma|$, strict roughness enhancement
     $\xi_K < \xi$ for $0 < |\gamma| < \sqrt{2}$, strict monotonicity on $[0, \sqrt{2}/2]$, and
     positivity threshold $\gamma < (\sqrt{2} - \sqrt{2 - 2\xi})/2$.

3. **Gaussian Multiplicative Chaos Normalization and Diffusion Generators (`GaussianChaosOperators.lean`)**:
   - Log-normal GMC $L^2$-normalization $Z_\eta = e^{\gamma^2 v}$ (Eq. (5)), Gaussian MGF
     identities on `ProbabilityTheory.gaussianReal`, and second-moment normalization on both
     Gaussian and `TauCeti.Probability.logNormalMeasure` laws.
   - Quenched two-particle separation diffusion generator $\mathcal{L}_2^Y(x_1, r)$ (Eq. (10)) via
     `ProbabilityTheory.diffusionGenerator`, equivalence with the Cholesky SDE quadratic
     variation (Eq. (9)), and annealed two-point expectation $r^\xi f''(r)$.
   - Boundary-value problem $(\gamma\text{-BVP})$: interior maximum/minimum principles,
     strict monotonicity, strict positivity, uniqueness, and exact monofractal witness at
     $\gamma = 0$.
   - Mean-field generator $\mathcal{L}_2^*(r) = (1 - r^\xi/2) r^{\xi + 4\gamma^2} \partial_{rr}$
     (Eq. (13)) and two-sided operator bounds against $r^{\xi_\gamma}\partial_{rr}$.

4. **Intermittency-Induced Phase Transition and Mean-Field Exit Times (`PhaseTransitionExitTime.lean`)**:
   - Paradoxical strict ordering $\xi_K(\xi, \gamma) < \xi < \xi_\gamma(\xi, \gamma)$ (Eq. (14)).
   - Mean-field critical curve $\gamma_c(\xi) = \frac{1}{2}\sqrt{1 - \xi} \le 1/2 < \sqrt{2}/2$
     (Eq. (15)), boundary values $\gamma_c(0) = 1/2$ and $\gamma_c(1) = 0$, and exact
     equivalences $\xi_\gamma < 1 \iff |\gamma| < \gamma_c(\xi)$ and
     $\xi_\gamma \ge 1 \iff |\gamma| \ge \gamma_c(\xi)$.
   - Asymptotic reduction of the averaged $(\gamma\text{-BVP})$ under the mean-field closure
     (Eq. (12)) to $\mathcal{L}_2^*$ as $Z_\eta \to +\infty$.
   - Well-posedness, uniqueness, and exact double-integral solution of $\mathcal{L}_2^* \tau_1 = -1$,
     two-sided comparison against $\tau_1^{\mathrm{mf}}(\xi_\gamma) = (2(1 - \xi_\gamma)(1 - \xi_\gamma/2))^{-1}$,
     and the $\eta \to 0^+$ phase transition between finite separation times ($\gamma < \gamma_c$)
     and divergent deterministic separation times ($\gamma \ge \gamma_c$).
   - Quantitative evaluation at 3D homogeneous isotropic turbulence parameters $\xi = 0.69$,
     $\gamma = 0.15$.

Empirical Monte-Carlo trajectory simulations and figures (Figs. 1–3, Table I) are numerical
illustrations in the source paper and are outside the scope of deductive proof formalization.

## Formalization Notes

- **GMC normalization convention (Eq. (5))**: In Eq. (5), the normalization factor
  $Z_\eta = e^{\gamma^2 \mathbb{E}[Y^2]}$ provides the $L^2$-normalization ensuring
  $\mathbb{E}[e^{2\gamma Y} / Z_\eta^2] = 1$ for a centered Gaussian random variable $Y$ (since
  $\mathbb{E}[e^{2\gamma Y}] = e^{2\gamma^2 \mathbb{E}[Y^2]} = Z_\eta^2$), rather than an
  $L^1$-normalization of $e^{\gamma Y}$. In `GaussianChaosOperators.lean`, `gmcNorm` formalizes
  $Z_\eta = e^{\gamma^2 v}$ and establishes the corresponding Gaussian and log-normal second-moment
  identities (`gmc_normalized_sq_expectation`, `gmc_logNormal_second_moment`).
- **Equation numbering for $(\gamma\text{-BVP})$ and $\mathcal{L}_2^Y$**: In the source manuscript,
  the quenched boundary-value problem carries the custom tag $(\gamma\text{-BVP})$ without a
  sequential equation number, so the immediately following quenched generator $\mathcal{L}_2^Y$ is
  Eq. (10), followed by the annealed separation time (Eq. (11)), the mean-field Ansatz (Eq. (12)),
  the mean-field operator $\mathcal{L}_2^*$ (Eq. (13)), the effective driving Hurst parameter
  $\xi_\gamma$ (Eq. (14)), and the critical curve $\gamma_c$ (Eq. (15)).
- **3D HIT numerical evaluation (Concluding remarks)**: Substituting the 3D homogeneous isotropic
  turbulence parameters $\xi = 0.69$ and $\gamma = 0.15$ into $\xi_\gamma = \xi + 4\gamma^2$ gives
  the exact rational value $\xi_\gamma = 0.69 + 0.09 = 0.78$ and corresponding Richardson exponent
  $2/(2 - \xi_\gamma) = 100/61 \approx 1.639 > 3/2$, whereas the concluding remarks of the paper
  report two-digit approximations $\xi_\gamma \simeq 0.77$ and $R \sim t^{1.62}$ (matching
  $2/(2 - 0.77) = 200/123 \approx 1.626$). In `PhaseTransitionExitTime.lean`,
  `hit_effectiveHurst_and_richardson` proves both the exact arithmetic at $(\xi, \gamma) = (0.69, 0.15)$
  and the value at the paper's rounded $\xi_\gamma = 0.77$.
- **Explicit domains and comparison constants**: For the Kolmogorov continuity roughness (Eq. (8)),
  the formalization makes explicit that the supremum is taken over $p > 0$, uses $|\gamma|$ in the
  optimizer $p_K = \sqrt{2}/|\gamma|$, and states the exact subcritical domain $0 < |\gamma| < \sqrt{2}$
  for $\xi_K < \xi$. For the mean-field exit time, `meanFieldExitTime_zero_bounds` makes explicit
  the factor-of-2 comparison bounds relating the exact double-integral solution of
  $\mathcal{L}_2^* \tau_1 = -1$ to the monofractal Kraichnan estimate
  $\tau_1^{\mathrm{mf}}(\xi_\gamma) = (2(1 - \xi_\gamma)(1 - \xi_\gamma/2))^{-1}$.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_09839/` | Top-level module importing all formalization components |
| `Papers/arxiv_2305_09839/CorrelationCholesky.lean` | Spatial correlation kernel $C^{(\xi)}(r)$, matrix $C_2(\xi, r)$, and Cholesky factor $L(\xi, r)$ |
| `Papers/arxiv_2305_09839/MultifractalRoughness.lean` | Log-normal scaling exponents $\zeta(p)$ and Kolmogorov roughness $\xi_K(\xi, \gamma)$ |
| `Papers/arxiv_2305_09839/GaussianChaosOperators.lean` | GMC normalization $Z_\eta$, generators $\mathcal{L}_2^Y$ and $\mathcal{L}_2^*$, and $(\gamma\text{-BVP})$ |
| `Papers/arxiv_2305_09839/PhaseTransitionExitTime.lean` | Critical curve $\gamma_c(\xi)$, exact mean-field exit time, $\eta \to 0^+$ phase transition, and 3D HIT values |

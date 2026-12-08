# Fast Energy Decay for Wave Equation with a Monotone Potential and an Effective Damping

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Xiaoyan Li, Ryo Ikehata
- **Preprint**: `arXiv:2305.12666v1` ([https://arxiv.org/abs/2305.12666](https://arxiv.org/abs/2305.12666), `math.AP`, 2023-05-21)
- **Lean Namespace**: `Papers.arxiv_2305_12666`
- **Axiom Footprint**: Proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.

## Overview & Scope

This formalization covers the full mathematical content of Sections 1, 2, and 3 of `arXiv:2305.12666v1` for the one-dimensional damped wave Cauchy problem with potential on `ℝ`:

$$u_{tt}(t, x) - u_{xx}(t, x) + V(x) u(t, x) + a(x) u_t(t, x) = 0, \quad (t, x) \in (0, \infty) \times \mathbb{R},$$

with initial data $(u_0, u_1) \in H^1(\mathbb{R}) \times L^2(\mathbb{R})$ supported in $[-R, R]$, under effective damping `(A.1)` ($a_1 (1 + |x|)^{-\alpha} \le a(x) \le a_2 (1 + |x|)^{-\alpha}$ with $0 \le \alpha \le 1$, $a_1, a_2 > 0$) and radially monotone positive potential `(A.2)` ($V \in C^1(\mathbb{R})$ bounded, $V(x) > 0$, $x V_x(x) \le 0$).

In addition to the paper's multiplier estimates and main theorems, the formalization supplies complete proofs of:
- Global well-posedness and uniqueness in $C([0, \infty); H^1(\mathbb{R})) \cap C^1([0, \infty); L^2(\mathbb{R}))$ via m-dissipative $C_0$-semigroup theory and $H^2(\mathbb{R})$ elliptic regularity of time-integrated weak solutions;
- Finite speed of propagation $u(t, x) = 0$ for $|x| > \max(R, 0) + t$;
- Lemma 2.4, which the paper cites without proof from Ikehata (`arXiv:2211.03389v1`), proved unconditionally by testing the time-integrated equation $w_{xx} = u_t - u_1 + V w + a(u - u_0)$ against $u = w_t$.

## Section-to-Module Mapping (`arXiv:2305.12666v1`)

| Source Location (`main.tex`) | Lean Module | Key Declarations |
|---|---|---|
| Section 1: `(A.1)`, `(A.2)`, `(1.1)`–`(1.3)`, `(1.5)`, Examples | `Papers/arxiv_2305_12666/Defs.lean` | `IsEffectiveDamping`, `IsMonotonePotential`, `HasInitialSupportInBall`, `IsWeakDampedWaveSol`, `dampedWaveEnergy`, `isEffectiveDamping_invOneAddAbsPow`, `isMonotonePotential_gaussian`, `isMonotonePotential_algebraic`, `isMonotonePotential_const` |
| Section 2–3: Cutoff $\phi(x)$, $G(t)$, $F_1$–$F_4$, $K_1, K_2$, Lemmas 2.2, 2.3, 2.5, Section 3 parameter checks | `Papers/arxiv_2305_12666/MultiplierCoeffs.lean` | `cutoffPhi`, `cutoffXPhi`, `multiplierF1`–`multiplierF4`, `multiplierK1`, `multiplierK2`, `multiplierG`, `pointwise_multiplier_identity`, `exists_sec2_params_subcritical`, `exists_sec2_params_critical_gt_two`, `exists_sec3_params_critical_le_two`, `half_thetaF_energy_le`, `counterexample_global_multiplierK1` |
| Section 2: Well-posedness of `(1.1)` | `Papers/arxiv_2305_12666/WellPosedness.lean` | `WavePhaseSpace`, `waveBaseGenerator`, `dampedWaveSemigroup`, `dampedWaveSol`, `isWeakDampedWaveSol_dampedWaveSol` |
| Section 2: Uniqueness of weak solutions | `Papers/arxiv_2305_12666/Propagation.lean` | `IsWeakDampedWaveSol.exists_h2_timeIntegral`, `IsWeakDampedWaveSol.eq_dampedWaveSol`, `existsUnique_isWeakDampedWaveSol` |
| Section 2: Energy dissipation & finite propagation speed | `Papers/arxiv_2305_12666/FiniteSpeed.lean` | `IsWeakDampedWaveSol.dampedWaveEnergy_le_zero`, `IsWeakDampedWaveSol.eq_zero_of_lt_abs` |
| Section 2: Spatial integration by parts with Lipschitz cutoff $x \phi(x)$ | `Papers/arxiv_2305_12666/MultiplierIdentity.lean` | `integral_cutoffXPhi_mul_h1ValueL_mul_h1DerivL_self`, `integral_cutoffXPhi_mul_h2DerivL_mul_h2SecondDerivL`, `integral_cutoffXPhi_mul_potential_mul_h2ValueL_mul_h2DerivL` |
| Section 2: Eq. `(2.1)` (Lemma 2.1) integrated identity along classical orbits | `Papers/arxiv_2305_12666/MultiplierDeriv.lean` | `classicalOrbit_multiplierG_hasDerivWithinAt`, `tendsto_integral_weight_mul_L2` |
| Section 2–3: Differential inequality `(2.7)` & integrated bounds `(2.21)`, `(2.23)` | `Papers/arxiv_2305_12666/MultiplierBounds.lean` | `multiplierG_eq_four_terms`, `multiplierG_le_of_params` |
| Section 1–3: Lemma 2.4, Main Theorems 1.1 & 1.2, Section 1 benchmarks | `Papers/arxiv_2305_12666/EnergyDecay.lean` | `ikehataJ0Sq`, `ikehata_l2_damping_bound`, `theorem_1_1`, `theorem_1_2_part1`, `theorem_1_2_part2`, `benchmark_gaussian_subcritical`, `benchmark_algebraic_critical_le_two`, `benchmark_kleinGordon_critical_gt_two` |

## Formalization Notes

All citations below refer to the compiled LaTeX source `main.tex` of `arXiv:2305.12666v1`.

### 1. Domain Restriction in Lemma 2.2, Part `(i)`

- **Source location**: `main.tex` (`arXiv:2305.12666v1`), Section 2, Lemma 2.2, lines 358–479, equations `(2.8)`–`(2.9)`.
- **Note**: Lemma 2.2 states that for well-chosen parameters $\varepsilon_1, \varepsilon_2, \varepsilon_3 > 0$ and $t > t_0 \gg 1$, `(i)` $K_1(t, x) \ge 0$ holds for all $x \in \mathbb{R}$. While `(ii)` $K_2(t, x) \ge 0$ does hold globally for all $x \in \mathbb{R}$, when $\alpha > 0$ we have $a(x) \le a_2 (1 + |x|)^{-\alpha} \to 0$ as $|x| \to \infty$, whereas the remaining terms $-f'(t) - 2 g(t) - |h_t(t, x)| = -2 \varepsilon_1 (1 + t) - 2 \varepsilon_2 (1 + t) - \varepsilon_3$ are strictly negative and independent of $x$. Hence $K_1(t, x) < 0$ for sufficiently large $|x|$ at every fixed time $t \ge 0$. In equation `(2.9)`, the proof implicitly uses $|x| \le R + t$ from finite speed of propagation.
- **Formalized counterexample**: `Papers.arxiv_2305_12666.exists_multiplierK1_lt_zero_of_alpha_pos` and its concrete instantiation `Papers.arxiv_2305_12666.counterexample_global_multiplierK1` on the effective damping $a(x) = (1 + |x|)^{-1/2}$ ($\alpha = 1/2$, $a_1 = 1$).
- **Sharp amended statement**: Restrict `(i)` $K_1(t, x) \ge 0$ to the light cone $|x| \le R + t$ (proved in `exists_sec2_params_subcritical`, `exists_sec2_params_critical_gt_two`, and `exists_sec3_params_critical_le_two`). Outside $|x| > R + t$, $u_t(t, x) = 0$ almost everywhere (`IsWeakDampedWaveSol.ae_waveTimeDeriv_eq_zero_of_lt_abs`), so the integral $\int_{\mathbb{R}} K_1(t, x) |u_t(t, x)|^2 \, dx \ge 0$ in `(2.7)` remains valid.

### 2. Minor Display Typos in Lemma 2.1, Eq. `(2.1)`

- **Source location**: `main.tex` (`arXiv:2305.12666v1`), Section 2, Lemma 2.1, equation `(2.1)`.
- **Note**: In the auxiliary definitions accompanying Eq. `(2.1)`, $F_2(t, x)$ is printed as $2 g(x) - f_t(t) + h_x(t, x)$ (rather than $2 g(t) - f_t(t) + h_x(t, x)$), and the first term of $K(t, x)$ is printed as $-2 f(t, x) u_t(t, x) u_x(t, x)$ (rather than $-2 f(t) u_t(t, x) u_x(t, x)$), even though $f(t)$ and $g(t)$ depend only on $t$. Both are minor typographical slips that do not affect the proof (Step 1 in Eq. `(2.2)`, Step 2 in Eq. `(2.3)`, and the subsequent expressions for $K_2$ in Eqs. `(2.10)`–`(2.11)` and `(3.3)`–`(3.4)` all use $f(t)$ and $g(t)$). The formalization (`multiplierF2`, `multiplierK`, and `pointwise_multiplier_identity` in `Papers/arxiv_2305_12666/MultiplierCoeffs.lean`) uses the intended $f(t)$ and $g(t)$.

### 3. Section 3 Parameter Checks: $|\theta - 1|$ and Light-Cone Restriction for $-F_3$

- **Source location**: `main.tex` (`arXiv:2305.12666v1`), Section 3, equations `(3.1)`–`(3.4)` and `(3.7)`.
- **Note**:
  1. In Eqs. `(3.1)`–`(3.4)`, the term $-|h_t(t, x)|$ for $h(t, x) = \varepsilon_3 (1 + t)^{\theta - 1} x \phi(x)$ is written with $(\theta - 1)$ instead of $|\theta - 1|$. When $0 < a_1 \le 2$ and $\theta = a_1 - \delta \in (0, 1)$, $\theta - 1 < 0$, so $|h_t(t, x)| = \varepsilon_3 |\theta - 1| (1 + t)^{\theta - 2} |x \phi(x)|$ requires the absolute value $|\theta - 1|$. Since the resulting remainder still decays as $O((1 + t)^{-2})$ relative to $(1 + t)^\theta$ in $K_1$ and $O((1 + t)^{-1})$ relative to $(1 + t)^{\theta - 1}$ in $K_2$, the positivity of $K_1$ and $K_2$ for large $t$ is unaffected.
  2. In Eq. `(3.7)`, the bound on $-F_3(t, x)$ replaces $1$ by $\frac{1 + R + t}{a_1} a(x)$ using `(A.1)` at $\alpha = 1$, which holds on the light cone $|x| \le R + t$ rather than globally on $\mathbb{R}$. Because $u(t, x) = 0$ for $|x| > R + t$ by finite speed of propagation, restricting $-F_3(t, x) \le C a(x)$ to $|x| \le R + t$ (proved in `exists_sec3_params_critical_le_two`) suffices for the integral $\int_{\mathbb{R}} F_3(t, x) |u(t, x)|^2 \, dx$ in `(2.7)`.

## Source & Attribution

- **Title**: *Fast energy decay for wave equation with a monotone potential and an effective damping*
- **Authors / Creators**: Xiaoyan Li, Ryo Ikehata
- **Copyright Notice**: Copyright © 2023 Xiaoyan Li and Ryo Ikehata (retained under CC BY 4.0)
- **Source Location**: [https://arxiv.org/abs/2305.12666](https://arxiv.org/abs/2305.12666) (`arXiv:2305.12666v1`)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical deed at [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), full legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided without warranties of any kind (see Section 5 of the CC BY 4.0 legal code).
- **Modification / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2305_12666/`, `Papers/arxiv_2305_12666/*.lean`, and `README.md`) is an AI-generated adaptation translating the definitions, lemmas, theorems, and proofs of `arXiv:2305.12666v1` into Lean 4.
- **Non-Endorsement**: Neither Xiaoyan Li nor Ryo Ikehata endorses this formalization or its adaptation.

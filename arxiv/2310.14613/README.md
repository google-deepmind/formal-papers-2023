# Optimal Modulation Current for Gain-Switching Lasers (`arXiv:2310.14613v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alex Borisevich, *Optimal Modulation Current for Gain-Switching Lasers* (`arXiv:2310.14613v2`, `eess.SY`, 2023). All definitions, lemmas, propositions, and theorems are formalized inside `namespace Papers.arxiv_2310_14613` and proved unconditionally from Mathlib under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

1. **Slew-rate minimum pulse duration formula (`Notes_2023.tex:286–299`, Section 2.3)**:
   - **Compiled statement**: Starting from the slew-rate condition at $t = T$,
     $$\dot{I}(T) = \frac{e V N_{th}}{\tau_N^2 \sinh(T / \tau_N)} \exp(T / \tau_N) \le (dI/dt)_{\max}$$
     and $B = \frac{\tau_N^2}{e V N_{th}} (dI/dt)_{\max}$ (`Notes_2023.tex:286, 298`), `Notes_2023.tex:292` states that the pulse duration $T$ must satisfy
     $$T \ge \tau_N \sqrt{\frac{B}{B - 2}}.$$
   - **Note**: Setting $u = T / \tau_N > 0$ and $B > 2$, we have $\frac{e^u}{\sinh u} = \frac{2}{1 - e^{-2u}}$, so
     $$\dot{I}(T) \le (dI/dt)_{\max} \iff \frac{2}{1 - e^{-2u}} \le B \iff e^{2u} \ge \frac{B}{B - 2} \iff T \ge \frac{\tau_N}{2} \ln\left(\frac{B}{B - 2}\right),$$
     with a logarithm $\frac{1}{2}\ln\left(\frac{B}{B - 2}\right)$ rather than a square root $\sqrt{\frac{B}{B - 2}}$. Because $\frac{1}{2}\ln x < \sqrt{x}$ for all $x > 1$, the printed inequality $T \ge \tau_N \sqrt{\frac{B}{B - 2}}$ is strictly stronger than the slew-rate limit (sufficient, but not necessary).
   - **Counterexample (`slewRate_paper_sqrt_not_necessary` in `Papers/arxiv_2310_14613/PulseDuration.lean`)**: For $\tau_N = 1$, $e = 1$, $V = 1$, $N_{th} = 1$, $(dI/dt)_{\max} = 100$ (so $B = 100 > 2$), and $T = 1/2$, the slew-rate bound holds everywhere on $[0, T]$ since $\dot{I}(T) = \frac{e^{1/2}}{\sinh(1/2)} \approx 3.164 \le 100$, whereas $T = \frac{1}{2} < \sqrt{\frac{100}{98}}$.
   - **Formalization**: `Papers.arxiv_2310_14613.slewRate_iff_pulseDuration_ge_half_log` proves the exact equivalence $T \ge \frac{\tau_N}{2} \ln\left(\frac{B}{B - 2}\right)$, `slewRate_of_pulseDuration_ge_paper_sqrt` proves that $T \ge \tau_N \sqrt{\frac{B}{B - 2}}$ remains a valid sufficient condition, and `slewRate_paper_sqrt_not_necessary` formalizes the counterexample above.

2. **LTI preservation of $\rho$-optimality (Section 3.2, Property 3, Theorem 2)**:
   - **Compiled statement**: Theorem 2 states that for a family of nonnegative signals $F = \{f_a\}$ with a $\rho$-optimal signal $f_{a^*}$ and an LTI system with impulse response $h$,
     $$\rho[f_{a^*}] \ge \rho[f_a] \Longrightarrow \rho[h * f_{a^*}] \ge \rho[h * f_a].$$
     The paper's proof proceeds by expressing each non-optimal signal as a convolution $f_a = h_a * f_{a^*}$ with an LTI kernel $h_a$ and applying Theorem 1 to $g = h * f_{a^*}$.
   - **Note**: For general nonnegative signals, the unrestricted premise $\rho[f_{a^*}] \ge \rho[f_a]$ alone admits counterexamples (and does not imply the existence of a nonnegative $L^1$ deconvolution kernel $h_a$ with $f_a = h_a * f_{a^*}$). For instance, taking $h = \mathbf{1}_{[0,1]}$, $f_{a^*} = 5\,\mathbf{1}_{[0, 1/10]} + \frac{1}{2}\,\mathbf{1}_{[2,3]}$, and $f_a = 2\,\mathbf{1}_{[0, 1/2]}$ gives $\|f_{a^*}\|_1 = \|f_a\|_1 = \|h\|_1 = 1$ with $\rho[f_{a^*}] = 5 > 2 = \rho[f_a]$, whereas $\rho[h * f_{a^*}] = \frac{1}{2} < 1 = \rho[h * f_a]$.
   - **Formalization**: `Papers.arxiv_2310_14613.pulseMetric_lti_preserves_optimal` (in `Papers/arxiv_2310_14613/PulseShapeMetric.lean`) replaces the unrestricted premise $\rho[f_{a^*}] \ge \rho[f_a]$ with the nonnegative $L^1$ deconvolution factorization hypothesis `hDeconv` ($f_a = h_a * f_{a^*}$ for a nonnegative $h_a \in L^1(\mathbb{R})$) assumed in the paper's proof.

3. **Amplitude scaling invariance positivity convention (Section 3.2, Property 1)**:
   - **Note**: Section 3.2 restricts attention to nonnegative signals $f(t) \ge 0$ and states $\rho[k \cdot f] = \rho[f]$ for a scalar constant $k$ without writing $k > 0$ explicitly. Positivity $k > 0$ is implicitly needed so that $k \cdot f$ remains nonnegative (preserving $\max_t (k f(t)) = k \max_t f(t)$) and $k$ cancels in the quotient.
   - **Formalization**: `Papers.arxiv_2310_14613.pulseMetricOn_smul`, `Papers.arxiv_2310_14613.pulseMetric_smul`, and `Papers.arxiv_2310_14613.discretePulseMetric_smul` (in `Papers/arxiv_2310_14613/PulseShapeMetric.lean`) make the `0 < k` positivity convention explicit.

## Source & Attribution

- **Title**: *Optimal Modulation Current for Gain-Switching Lasers*
- **Author(s)**: Alex Borisevich
- **Copyright**: Copyright © 2023 Alex Borisevich (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14613 (`arXiv:2310.14613v2`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Mathematical content covered**: All analytical models, variational derivations, asymptotic limits, slew-rate bounds, pulse-shape metric theorems, and circuit differential equations in `Notes_2023.tex` (`arXiv:2310.14613v2`) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Non-formalized empirical/numerical parts**: SPICE circuit simulation plots, numerical ODE integration plots, PCB photographs, and empirical oscilloscope measurements (Section 5, Table 1) are physical/experimental data rather than mathematical theorems and are not formalized.
- **Slew-rate pulse-duration formula**: `Notes_2023.tex:292` prints the slew-rate minimum duration bound with a square root rather than a logarithm; `Papers.arxiv_2310_14613.PulseDuration` proves the exact equivalence `slewRate_iff_pulseDuration_ge_half_log`, proves that the printed square-root bound remains a valid sufficient condition (`slewRate_of_pulseDuration_ge_paper_sqrt`), and provides a counterexample (`slewRate_paper_sqrt_not_necessary`) showing it is not necessary (see `## Formalization Notes`).

## Module Map

| Module | Source Section (`Notes_2023.tex`) | Key Declarations (`Papers.arxiv_2310_14613`) |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_14613/` | Root export | Re-exports all four paper modules |
| `Papers/arxiv_2310_14613/OptimalPrecharge.lean` | Sections 2.1–2.2 (`52–199`) | `mediumGain`, `SatisfiesLaserRateEquations`, `thresholdCarrierDensity`, `thresholdCurrent`, `SatisfiesLinearPrecharge`, `ohmicLoss`, `eulerLagrangeResidual`, `optimalCarrierDensity`, `optimalCurrent`, `eulerLagrange_iff_secondOrderODE`, `optimalCarrierDensity_unique_bvp`, `optimalCurrent_global_optimality`, `optimalCurrent_unique_minimizer` |
| `Papers/arxiv_2310_14613/PulseDuration.lean` | Section 2.3 (`210–302`) | `optimalOhmicLoss`, `ohmicLoss_optimalCurrent_eq`, `optimalOhmicLoss_strictAnti`, `tendsto_optimalOhmicLoss_atTop`, `tendsto_optimalPeakCurrent_atTop`, `slewRateParameter`, `slewRate_iff_pulseDuration_ge_half_log`, `slewRate_of_pulseDuration_ge_paper_sqrt`, `slewRate_paper_sqrt_not_necessary` |
| `Papers/arxiv_2310_14613/PulseShapeMetric.lean` | Sections 3.1–3.2 (`304–454`) | `pulseMetricOn`, `discretePulseMetric`, `pulseMetric`, `rectPulse`, `deltaApproxPulse`, `pulseMetricOn_rectPulse`, `tendsto_pulseMetricOn_deltaApproxPulse`, `pulseMetricOn_strictMono_peak`, `pulseMetricOn_strictAnti_energy`, `pulseMetric_smul`, `convolution_linfty_le` (Prop. 1), `convolution_l1_eq` (Prop. 2), `pulseMetric_convolution_le` (Thm. 1), `pulseMetric_lti_preserves_optimal` (Thm. 2) |
| `Papers/arxiv_2310_14613/DriverCircuits.lean` | Sections 4.1–4.4, 5 (`457–660`, `690–694`) | `ebersMollCurrent`, `ebersMoll_linear_ramp`, `multiResonantCurrent`, `multiResonantBranchCurrent_ode`, `inductiveRampCurrent`, `parallelCapCurrent`, `parallelCapCurrent_ode`, `saturatingInductance`, `saturatingInductorFlux`, `saturatingInductor_exists_unique_solution`, `driverEfficiency` |

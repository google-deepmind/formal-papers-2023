# Time-zero limits of Kaden's spirals and 2D Euler (`arXiv:2305.15356`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (verified **under standard Lean axioms** `propext`, `Classical.choice`,
`Quot.sound`) of Bartosz Bieganowski, Tomasz Cieślak, and Jakub Siemianowski, *Time-zero limits of
Kaden's spirals and 2D Euler*, `arXiv:2305.15356v2` (`main.tex`,
2025-04-05).

All mathematical definitions, lemmas, propositions, theorems, and corollaries in Sections 1–4 of the
paper are formalized in `namespace Papers.arxiv_2305_15356` on canonical `Mathlib`, `TauCeti`,
and `PaperLib` carriers (`EuclideanSpace ℝ (Fin 2)`, `ℂ`, `MeasureTheory.Measure`, and
test-function spaces `𝓓(⊤, ...)`), with all source discrepancies explicitly documented and repaired
(with formal counterexamples) in [Formalization Notes](#formalization-notes). The exploratory Python `mpmath`
quadrature experiment at `main.tex:604–654` (`Listing 1`–`Listing 2`, explicitly noted by the authors
as non-rigorous numerical evidence) is non-formalized numerical speculation.

---

## Source & Attribution

- **Title**: *Time-zero limits of Kaden's spirals and 2D Euler*
- **Author(s)**: Bartosz Bieganowski, Tomasz Cieślak, Jakub Siemianowski
- **Copyright**: Copyright © 2025 Bartosz Bieganowski, Tomasz Cieślak, Jakub Siemianowski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.15356v2 (`arXiv:2305.15356v2`); arXiv math.AP (2023; rev. 2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Main Formalized Results

### Section 1 & Section 3: Main Theorems and Necessity Corollaries
- **Theorem 1.1 (Eq. (1.6)) — Critical exponent $\mu = 2/3$ ($\alpha = 1/2$)** (`TimeZeroHalfImpulse.lean`, `TimeZeroLimit.lean`):
  - Exact unit-circle velocity profile $v_{1/2}(e^{i\theta}) = -\frac{1}{4} e^{i\theta/2}$
    (`timeZeroVelocity_half_unitCircle`) and explicit origin impulse
    $Y = (-\frac{\pi}{16}, 0) \neq 0$ (`timeZeroOriginImpulse`, `timeZeroOriginImpulse_eq`,
    `timeZeroOriginImpulse_ne_zero`).
  - Convective weak pairing `timeZeroVelocity_half_convectiveWeakPairing` and repaired
    distributional Euler equations `timeZeroVelocity_half_distributional_euler` /
    `timeZeroVelocity_two_thirds_distributional_euler`: $(v_{1/2} \cdot \nabla) v_{1/2} + \nabla p = -Y \delta_{(0,0)}$.
  - Sign counterexample for the printed $+Y \delta_{(0,0)}$ in Eq. (1.6):
    `timeZeroVelocity_half_paper_sign_counterexample` (see [Formalization Notes](#formalization-notes)).
  - Necessity of spherical $L^2$ average decay at the origin:
    `timeZeroVelocity_half_not_isWeakSteadyEuler` and
    `timeZeroVelocity_two_thirds_not_isWeakSteadyEuler`.
- **Theorem 1.2 (Eq. (1.7)) — Subcritical exponents $\mu \in (2/3, 1)$ ($\alpha \in (1/2, 1)$)** (`TimeZeroLimit.lean`):
  - Convective weak pairing `timeZeroVelocity_convectiveWeakPairing` and distributional
    inhomogeneous steady 2D Euler equations `timeZeroVelocity_distributional_euler`,
    `timeZeroVelocity_distributional_euler_measure`, and
    `timeZeroVelocity_mu_gt_two_thirds_distributional_euler`.
  - Necessity of normal velocity matching ($v_2^+ = 0$):
    `timeZeroVelocity_not_isWeakSteadyEuler` and
    `timeZeroVelocity_mu_gt_two_thirds_not_isWeakSteadyEuler`.

### Section 2: Steady Vortex Sheets along the Half-Line Slit
- **Lemma 2.1 (Eq. (2.4))** (`SlitGreenTheorem.lean`, `SlitEulerLemma.lean`,
  `SlitErrataCounterexample.lean`):
  - Slit annulus Green / divergence identity (`integral_annulus_pointwiseDiv_eq`) and corrected
    boundary-flux identity (`slit_convectiveWeakPairing_eq`,
    `slit_convectiveWeakPairing_tendsto_flux`).
  - Explicit counterexample to the printed slit integral in Eq. (2.4):
    `slit_convectiveWeakPairing_paper_sign_counterexample` (see [Formalization Notes](#formalization-notes)).
- **Corollary 2.2 (Eqs. (2.5)–(2.7))** (`SlitEulerLemma.lean`):
  - Weak steady 2D Euler sufficiency under sharp pressure continuity $\|v^+\| = \|v^-\|$
    (`isWeakSteadyEuler_of_slitVortexSheet_of_norm_eq`) and under the literal condition
    $v_1^+ = v_1^-$ (`isWeakSteadyEuler_of_slitVortexSheet`).

### Section 3: Regularity, Traces, Energy, and Principal-Value Sign of $v_\alpha$
- **Proposition 3.1 (Eqs. (3.1)–(3.2))** (`TimeZeroRegularity.lean`, `TimeZeroCircleL2.lean`,
  `TimeZeroPoissonLimit.lean`, `TimeZeroTraces.lean`, `TimeZeroWeakDivCurl.lean`):
  - Disk vorticity mass `timeZeroVorticityMeasure_ball`, homogeneity `timeZeroVelocity_smul_pos`
    (Eq. (3.3)), off-slit $C^\infty$ regularity `timeZeroVelocity_contDiffOn`, and
    incompressibility/irrotationality off $\Sigma$.
  - Exact spherical $L^2$ identity `timeZeroVelocity_circle_l2_eq` (Eq. (3.1)), disk kinetic
    energy `integral_ball_timeZeroVelocity_norm_sq` (Eq. (1.5)), local $L^2$
    integrability `timeZeroVelocity_locallyIntegrable_sq`, subcritical decay
    `timeZeroVelocity_circle_l2_tendsto_zero` (Eq. (2.6)), and critical non-decay
    `timeZeroVelocity_half_circle_l2_not_tendsto_zero`.
  - Harmonic/Poisson jump limits `tendsto_timeZero_harm_upper` / `tendsto_timeZero_harm_lower`
    (Eq. (3.4)), Hilbert principal-value limit `tendsto_timeZero_anharm` (Eq. (3.5)),
    two-sided slit continuity (`timeZeroVelocity_continuousOn_upper`,
    `timeZeroVelocity_continuousOn_lower`), `SlitVortexSheet` verification
    (`timeZeroVelocity_slitVortexSheet`), and distributional $\mathrm{div}\,v_\alpha = 0$,
    $\mathrm{curl}\,v_\alpha = \omega_0$ (`timeZeroVelocity_weak_div_zero`,
    `timeZeroVelocity_weak_curl_eq`).
- **Lemma 3.2** (`TimeZeroPrincipalValue.lean`):
  - Sign characterization of $\mathrm{PV}\int_0^\infty \frac{t^{\alpha - 1}}{1 - t}\,dt$
    (`cauchyPV_rpow_one_sub_lt_zero`, `cauchyPV_rpow_one_sub_eq_zero`,
    `cauchyPV_rpow_one_sub_gt_zero`, `cauchyPV_rpow_one_sub_eq_zero_iff`).

### Section 4: Kaden's Self-Similar Spirals ($\mu \in (1/2, 1)$)
- **Spiral parametrization, regularity, and Lemma 4.1 (Eqs. (4.2)–(4.4))** (`KadenMoments.lean`):
  - Spiral reparametrization `kadenSpiralParam_eq_kadenSpiralRadiusParam`, ball mass
    `kadenVorticityMeasure_ball`, off-spiral $C^\infty$ / $\mathrm{div} = \mathrm{curl} = 0$,
    self-similar scaling `kadenVelocity_scaling` (Eq. (4.1)), and moment estimates
    `kaden_innerMoment_bound`, `norm_kaden_innerMoment_zero`, `kaden_outerMoment_bound`
    (Eqs. (4.2)–(4.4)).
- **Proposition 4.2 (Eq. (4.5), using Eq. (1.8))** (`KadenSphericalAverages.lean`):
  - Circular $L^2$ moment series identity `kaden_circular_l2_eq_moment_series` (Eq. (1.8)), origin decay
    `kaden_spherical_average_tendsto_zero` for $\mu \in (2/3, 1)$ (Eq. (4.5)), and
    critical $\mu = 2/3$ non-decay (`kaden_spherical_average_two_thirds_ge`,
    `kaden_spherical_average_two_thirds_not_tendsto_zero`).
- **Proposition 4.3 (Eqs. (4.6)–(4.7))** (`KadenOscillatoryIntegrand.lean`, `KadenVelocityMatching.lean`):
  - Characterization `kaden_velocity_matching_iff_pv_integral` of the normal velocity matching
    condition $n \cdot (w - \frac{2}{3} z)|_{\Sigma_1} = 0$ (Eq. (4.6)) via the oscillatory Cauchy principal
    value integral `kadenOscillatoryPVIntegral = 1 / π` (Eq. (4.7)).

---

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2305_15356/` | Root export importing all 17 leaf modules |
| `Papers/arxiv_2305_15356/Defs.lean` | Planar bridges, Kaden & time-zero objects, Biot–Savart, moments, weak steady Euler, slit fluxes |
| `Papers/arxiv_2305_15356/SlitPolarCoords.lean` | Slit geometry, $\nabla^\perp \chi$ test fields, polar 1-forms, annulus polar change of variables |
| `Papers/arxiv_2305_15356/SlitGreenTheorem.lean` | Slit annulus divergence theorem (`integral_annulus_pointwiseDiv_eq`) and circular $L^1$/$L^2$ bounds |
| `Papers/arxiv_2305_15356/SlitEulerLemma.lean` | Lemma 2.1 and Corollary 2.2 |
| `Papers/arxiv_2305_15356/SlitErrataCounterexample.lean` | Formal counterexample to the printed slit boundary flux in Eq. (2.4) |
| `Papers/arxiv_2305_15356/TimeZeroRegularity.lean` | $\omega_0$ ball mass, radial integral formula, homogeneity (Eq. (3.3)), off-slit $C^\infty$ |
| `Papers/arxiv_2305_15356/TimeZeroCircleL2.lean` | Circular $L^2$ formula (Eq. (3.1)), disk energy (Eq. (1.5)), $L^2_{\mathrm{loc}}$, decay (Eq. (2.6)) |
| `Papers/arxiv_2305_15356/TimeZeroPrincipalValue.lean` | Traces $v^\pm$, PV scaling, and Lemma 3.2 |
| `Papers/arxiv_2305_15356/TimeZeroPoissonLimit.lean` | Non-tangential and vertical Poisson jump limits (Eq. (3.4)) |
| `Papers/arxiv_2305_15356/TimeZeroTraces.lean` | Hilbert PV limits (Eq. (3.5)), slit continuity, `SlitVortexSheet` verification |
| `Papers/arxiv_2305_15356/TimeZeroWeakDivCurl.lean` | Distributional $\mathrm{div}\,v_\alpha = 0$ and $\mathrm{curl}\,v_\alpha = \omega_0$ |
| `Papers/arxiv_2305_15356/TimeZeroHalfImpulse.lean` | Unit-circle profile $v_{1/2}(e^{i\theta})$ and explicit impulse $Y = (-\frac{\pi}{16}, 0)$ |
| `Papers/arxiv_2305_15356/TimeZeroLimit.lean` | Theorems 1.1 & 1.2, necessity corollaries, and Eq. (1.6) sign counterexample |
| `Papers/arxiv_2305_15356/KadenMoments.lean` | Kaden spiral reparametrization, off-spiral regularity, scaling (Eq. (4.1)), Lemma 4.1 |
| `Papers/arxiv_2305_15356/KadenSphericalAverages.lean` | COPS moment expansion (Eq. (1.8)) and Proposition 4.2 (Eq. (4.5)) |
| `Papers/arxiv_2305_15356/KadenOscillatoryIntegrand.lean` | Spiral normal vector $n$, oscillatory PV integrand, and algebraic reductions (Eqs. (4.8), (4.7)) |
| `Papers/arxiv_2305_15356/KadenVelocityMatching.lean` | Oscillatory PV convergence, $s = t^2$ Jacobian reduction, and Proposition 4.3 (Eqs. (4.6)–(4.7)) |

## Formalization Notes

Below are the mathematical statement discrepancies between the compiled preprint
Bartosz Bieganowski, Tomasz Cieślak, Jakub Siemianowski, *Time-zero limits of Kaden's spirals and
2D Euler* (`arXiv:2305.15356v2`, `main.tex`, 2025-04-05) and the
verified Lean 4 formalization under standard Lean axioms in `namespace Papers.arxiv_2305_15356`.

---

### 1. Slit Boundary Flux Formula in Lemma 2.1 (Eq. (2.4)) and Slit Proofs

- **Location**: `main.tex:211–229` (Lemma 2.1, Eq. (2.4)) and
  `main.tex:411, 448` (proofs of Theorems 1.1 and 1.2).
- **Source formulation**: The printed slit boundary integral in Eq. (2.4) reads
  $$\int_{(r,\infty)} \frac{1}{2}\bigl(|v^+|^2 - |v^-|^2\bigr) \phi_1 \, dx_1 + \int_{(r,\infty)} \phi \cdot (v^+ - v^-) v_2^+ \, dx_1.$$
  In addition, at `main.tex:411` and `main.tex:448`, the proofs write $v_1^+ - v_1^- = \alpha s^{\alpha - 1}$
  while keeping the positive sign $+\int_{(r,\infty)} (v_1^+ - v_1^-) v_2^+ \phi_1 \, dx_1$.
- **Discrepancy and verified repair**:
  For the horizontal slit $\Sigma = \{(x_1, 0) : x_1 \ge 0\}$, the outward unit normal to the upper
  half-plane $\{x_2 > 0\}$ is $(0, -1)$, and the outward unit normal to the lower half-plane
  $\{x_2 < 0\}$ is $(0, 1)$. Applying the divergence theorem to the momentum flux field
  $F(x) = \langle v(x), \phi(x) \rangle v(x) - \frac{1}{2}\|v(x)\|^2 \phi(x)$ (with $v_2^+ = v_2^-$)
  produces the slit flux integral (`slitMomentumFlux` in `Defs.lean`)
  $$\int_{(r,\infty)} \left(\frac{1}{2}\bigl(\|v^+(s)\|^2 - \|v^-(s)\|^2\bigr) \phi_2(s, 0) - \langle \phi(s, 0), v^+(s) - v^-(s) \rangle v_2^+(s)\right) ds,$$
  so the kinetic-energy jump pairs with $\phi_2$ (not $\phi_1$), and the jump-flux term carries a
  minus sign (not a plus sign). Along the slit in Eq. (3.2) (`main.tex:260–261`),
  $v_1^+(s, 0) - v_1^-(s, 0) = -\alpha s^{\alpha - 1}$ (not $+\alpha s^{\alpha - 1}$), so the two
  sign errors in the proof of Theorem 1.2 cancel out to give the correct final integral
  $\int_r^\infty \alpha s^{\alpha - 1} v_2(s, 0) \phi_1(s, 0) \, ds$.
- **Lean verification**:
  - Counterexample to the printed Eq. (2.4) expression (under all `SlitVortexSheet`
    hypotheses on the holomorphic vortex sheet $v(z) = 1 - i \overline{(-z)^{1/2}}$ off
    $[0, \infty)$ and a divergence-free test field $\phi = \nabla^\perp \chi$ supported near
    $(2, 0)$): `Papers.arxiv_2305_15356.slit_convectiveWeakPairing_paper_sign_counterexample`
    (`Papers/arxiv_2305_15356/SlitErrataCounterexample.lean`).
  - Repaired Lemma 2.1: `Papers.arxiv_2305_15356.slit_convectiveWeakPairing_eq` and
    `Papers.arxiv_2305_15356.slit_convectiveWeakPairing_tendsto_flux`
    (`Papers/arxiv_2305_15356/SlitEulerLemma.lean`).

---

### 2. Distributional Sign in Theorem 1.1 (Eq. (1.6))

- **Location**: `main.tex:147–153` (Theorem 1.1, Eq. (1.6)) and
  `main.tex:422–426`.
- **Source formulation**: For $\mu = 2/3$ ($\alpha = 1/2$), Eq. (1.6) states that in
  the sense of distributions
  $$(v \cdot \nabla) v + \nabla p = Y \delta_{(0,0)}, \qquad Y = \int_{\partial B(0,1)} \left(\frac{1}{2}|v(x)|^2 x - (v(x) \cdot x) v(x)\right) dS(x).$$
- **Discrepancy and verified repair**:
  For a divergence-free field $v \in L^2_{\mathrm{loc}}(\mathbb{R}^2)$ and divergence-free
  $\phi \in \mathcal{D}(\mathbb{R}^2, \mathbb{R}^2)$, integrating $(v \cdot \nabla) v$ against $\phi$
  by parts gives
  $$\langle (v \cdot \nabla) v + \nabla p, \phi \rangle = -\int_{\mathbb{R}^2} \sum_{i,j=1}^2 v_i v_j \partial_i \phi_j \, dx = -\text{convectiveWeakPairing}(v, \phi).$$
  The boundary integral computation (`timeZeroVelocity_half_convectiveWeakPairing`) evaluates the
  positive pairing to $\int_{\mathbb{R}^2} \sum_{i,j=1}^2 v_i v_j \partial_i \phi_j \, dx = +\langle Y, \phi(0) \rangle$
  with $Y = (-\frac{\pi}{16}, 0) \neq 0$ (`timeZeroOriginImpulse_eq`). Consequently, the
  distributional Euler operator satisfies
  $$(v_{1/2} \cdot \nabla) v_{1/2} + \nabla p = -Y \delta_{(0,0)},$$
  carrying $-Y \delta_{(0,0)}$ rather than $+Y \delta_{(0,0)}$.
- **Lean verification**:
  - Counterexample to the $+Y \delta_{(0,0)}$ sign using an explicit divergence-free bump test
    vector field $\phi$ with $\phi(0) = (1, 0)$ (for which the Euler pairing equals $+\frac{\pi}{16}$
    while $\langle Y, \phi(0) \rangle = -\frac{\pi}{16}$):
    `Papers.arxiv_2305_15356.timeZeroVelocity_half_paper_sign_counterexample`
    (`Papers/arxiv_2305_15356/TimeZeroLimit.lean`).
  - Verified Theorem 1.1 statements:
    `Papers.arxiv_2305_15356.timeZeroVelocity_half_convectiveWeakPairing`,
    `Papers.arxiv_2305_15356.timeZeroVelocity_half_distributional_euler`, and
    `Papers.arxiv_2305_15356.timeZeroVelocity_two_thirds_distributional_euler`
    (`Papers/arxiv_2305_15356/TimeZeroLimit.lean`).

---

### 3. Corollary 2.2 Hypothesis Sharpening (Eq. (2.5))

- **Location**: `main.tex:231–243` (Corollary 2.2, Eq. (2.5)).
- **Note**: Equation (2.5) states $v_1^+(x_1, 0) = v_1^-(x_1, 0)$ for $x_1 > 0$,
  while the following remark (`main.tex:243`) and the proofs of Theorems 1.1–1.2
  (`main.tex:405, 442`) point out that the condition actually required is continuity of kinetic
  energy / pressure across $\Sigma$, namely $\|v^+(s)\| = \|v^-(s)\|$ (note that $v_\alpha$ has
  $v_1^+ = -v_1^- \neq 0$ yet $\|v^+\| = \|v^-\|$). Both versions are formalized in
  `Papers/arxiv_2305_15356/SlitEulerLemma.lean`: `isWeakSteadyEuler_of_slitVortexSheet_of_norm_eq`
  (sharp hypothesis $\|v^+\| = \|v^-\|$) and `isWeakSteadyEuler_of_slitVortexSheet` (literal
  hypothesis $v_1^+ = v_1^-$).

---

### 4. Minor Source Notation and Parameter Typos

- **`main.tex:126` (spiral phase exponent)**: The inline parametrization prints
  $s \mapsto s \exp(\frac{it}{2\pi} s^{1 - 1/\mu})$, whereas Eq. (1.2) (`main.tex:128`) and
  Eq. (1.1) (`main.tex:124`) correctly use $s^{-1/\mu}$. `kadenSpiralRadiusParam` uses
  the correct exponent $-1/\mu$, verified via `kadenSpiralParam_eq_kadenSpiralRadiusParam`
  (`KadenMoments.lean`).
- **`main.tex:415` (prefactor in $v_2(1, 0)$)**: The display equation
  $v_2(s, 0) = s^{\alpha - 1} v_2(1, 0) = s^{\alpha - 1} \mathrm{PV}\int_0^\infty \frac{t^{\alpha - 1}}{1 - t}\,dt = 0$
  omits the factor $\frac{\alpha}{2\pi}$ present in Eq. (3.2) (`main.tex:260`); both
  sides vanish at $\alpha = 1/2$. `timeZeroVPlus` retains the exact $\frac{\alpha}{2\pi}$ factor.
- **`main.tex:487` (Lemma 4.1 parameter range)**: The lemma statement prints
  $\mu \in (0, 1)$, whereas the Kaden density $g_t(s) = (2 - 1/\mu) s^{1 - 1/\mu}$ and the ball
  mass identity Eq. (4.3) require $2 - 1/\mu > 0$, i.e., $\mu \in (1/2, 1)$ (as introduced in
  Eq. (1.1), `main.tex:126`). All Lemma 4.1 statements in `KadenMoments.lean` use
  `1 / 2 < μ` and `μ < 1`.
- **`main.tex:522, 526` (moment argument)**: Inside the proof of Proposition 4.2,
  $M_{r,n}(\omega)$ is printed in place of $M_{r,n}(\omega_t)$.

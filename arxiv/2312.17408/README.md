# Supersonic Flow Past an Airfoil (`arXiv:2312.17408v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yannis Angelopoulos, *Supersonic flow past an airfoil* (`arXiv:2312.17408v2`).

**Important mathematical status**: Every compiled definition, algebraic/differential reduction,
energy coercivity estimate, transport estimate, and $2 \times 2$ characteristic analysis of
Sections 2–8 that is mathematically sound is formalized under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`). However, the main lifespan upper bound and sonic-line formation
claims of Theorem 5.1 (`supersonic.tex:423–487`), the corner supersonic initial-data
assumption of Theorem 1.1 (`supersonic.tex:132–139`), the half-line Poincaré
coercivity claim (`supersonic.tex:549–551`), the literal (5.3) + (5.4) $L^2$
data conditions (`supersonic.tex:431–436`), and the literal sign-omitted statement of
Theorem 8.1 (`supersonic.tex:861–872`) do not hold as literally stated and are
formally refuted under standard Lean axioms below (see [Formalization Notes](#formalization-notes)). Downstream conclusions depending strictly on
these refuted results are omitted rather than wrapped conditionally.

## Source & Attribution

- **Title**: *Supersonic flow past an airfoil*
- **Author(s)**: Yannis Angelopoulos
- **Copyright**: Copyright © 2023 Yannis Angelopoulos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.17408 (`arXiv:2312.17408v2`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (including Formalization Notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

The formalization establishes all sound mathematical structures, algebraic/differential reductions,
energy coercivity estimates, transport asymptotics, characteristic analyses, and machine-checked
refutations for Sections 2–8 of `supersonic.tex` (`arXiv:2312.17408v2`;
note `supersonic-figure.pdf` referenced in Figure 1 at
`supersonic.tex:141–147` is omitted from the source tarball, and its initial curve $\Sigma$ and
upper domain $\mathcal{D}$ are formalized from the explicit analytic definitions in Section 3):

1. **Steady 2D potential Euler equations, Bernoulli law, and Chaplygin hodograph system**
   (Section 2 and Remark 2.1): barotropic equation of state `BernoulliEOS` with concrete
   polytropic (`polytropicBernoulliEOS`), diatomic air (`airBernoulliEOS`), and monatomic
   (`monatomicBernoulliEOS`) instantiations, automatic satisfaction of irrotationality and steady
   momentum conservation for $C^2$ velocity potentials, equivalence between steady mass
   conservation and the quasilinear potential equation (2.2), discriminant
   classification into elliptic/sonic/hyperbolic regimes, and derivation of Chaplygin's linear
   hodograph equation (2.3) from the first-order hodograph system.
2. **Airfoil geometry and slip boundary condition** (Section 3): smooth concave symmetric airfoil
   profiles `AirfoilProfile` (instantiated by `parabolicAirfoil`), initial boundary curve
   $\Sigma$, upper domain $\mathcal{D}$, unit normal field, impermeability condition
   `SatisfiesAirfoilSlipBC`, global supersonic solvability of uniform flows, obstruction to the
   slip condition for nonzero linear potentials, and the corner stagnation refutation together with
   a nontrivial $C^\infty$ slip-BC witness.
3. **Acoustic Lorentzian metric, null frame, wave system, and transport equations** (Section 4):
   explicit inverse acoustic metric $g^{-1}(\Phi)$ and Lorentzian metric $g(\Phi)$, mutual matrix
   inverses, determinant formulas and Lorentzian signature $\det g(\Phi) < 0$ in the supersonic
   regime, reduction of (2.2) to the quasilinear wave system (4.1), eikonal
   function, inverse foliation density $\mu$, null frame $(L, \underline{L})$ with $g(L, L) = 0$,
   $g(L, \underline{L}) = -2$, $g(\underline{L}, \underline{L}) = 0$, dynamical coordinate
   Jacobian (4.5) with exact metric pullback/pushforward and covariant
   Laplace–Beltrami equivalence, frame expansion (4.6), exact $C^2$ null-frame
   commutator and 1+1D wave operator factorization (4.9), tensor connection
   coefficients (4.7)–(4.8) (with index-corrected `omega1True`,
   `omega2True`), and chain-rule derivations of the transport equations (4.11) and
   repaired (4.10).
4. **Renormalized wave system, multiplier energy coercivity, near-infinity absorption, and
   bootstrap bounds** (Section 6): renormalization $(\Psi_1, \Psi_2) = (\Phi_1, \Phi_2 - K)$
   around the asymptotic supersonic state, classical lifespan $T^*_U$, wave energy-momentum tensor
   $\mathbb{T}_{\alpha\beta}[\psi]$, multiplier $V = (1 + \mu)L + \underline{\check{L}}$, exact
   sum-of-squares coercivity lower bound and Cauchy–Schwarz upper bound for the boundary energy
   density ((6.15), repaired (6.18)), deformation contraction
   (6.17), divergence and finite-rectangle energy identities, near-infinity energy
   absorption and smallness bootstrap closure (`NearInfinityEnergy.lean`), wired interior nonlinear
   null-form and connection-coefficient bootstrap bounds ((6.9)–(6.11)),
   and the repaired near-infinity $O(\varepsilon^2)$ bound for (6.12)
   (`BootstrapBounds.lean`, paired with the $\Theta(\varepsilon^2)$ counterexample in
   [`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)).
5. **Upstream Grönwall, transport integration, and asymptotic limits** (Sections 5 and 7):
   negative-part functional $[p]_-$, interior $u$-Grönwall propagation via
   `TauCeti.le_mul_exp_of_le_add_mul_integral`, interior $t$-integration bootstrap closure bounds
   and bilinear transport remainder estimates, first-order transport asymptotics for $\mu(t, u)$
   and $q^2(t, u)$ along $L = \partial_t$ (with the exact $2\delta_2$ leading rate), and
   preservation of the asymptotic Mach state $(0, K)$ as $u \to -\infty$.
6. **First-order $2 \times 2$ quasilinear system and characteristic eigenvalues** (Section 8):
   matrix formulation $\partial_y u + A_e(u)\partial_x u = 0$ ((8.3)), equivalence
   with (2.2) and irrotationality, exact characteristic polynomial and eigenvalues
   $\lambda_{\pm}(u)$, strict hyperbolicity in the supersonic regime versus coalescence on the
   sonic line, Kong's $2 \times 2$ Riemann-invariant system predicates, finite-time compressive
   Riccati gradient blowup, and the global $C^1$ rarefaction counterexample to the literal
   sign-omitted statement of Theorem 8.1.
7. **Exact Prandtl–Meyer simple-wave refutation of Theorem 5.1** (Sections 5 and 7):
   explicit rotated Prandtl–Meyer wave curve on `monatomicBernoulliEOS`, $C^3$ Hermite compact
   bump, global characteristic inversion, exact $C^3$ velocity potential solving (2.2),
   exact $C^2$ eikonal function solving (4.2), full verification of repaired initial
   data bounds, and violation of the lifespan upper bound and sonic-line formation claims.

## Module Structure

| Module | Source Section (`supersonic.tex`) | Contents |
| :--- | :--- | :--- |
| [`Papers/arxiv_2312_17408/`](Papers/arxiv_2312_17408/) | Sections 1–8 | Root module re-exporting all 13 submodules |
| [`Defs.lean`](Papers/arxiv_2312_17408/Defs.lean) | Sections 2–3 | Planar partial derivatives, `BernoulliEOS`, `polytropicBernoulliEOS`, `airBernoulliEOS`, `AirfoilProfile`, `parabolicAirfoil`, `SatisfiesAirfoilSlipBC` |
| [`SteadyPotentialAndHodograph.lean`](Papers/arxiv_2312_17408/SteadyPotentialAndHodograph.lean) | Sections 2–3, Remark 2.1 | Steady 2D Euler residuals, (2.2), discriminant classification, Chaplygin hodograph equation (2.3), uniform-flow airfoil benchmarks |
| [`AcousticMetricAndNullFrame.lean`](Papers/arxiv_2312_17408/AcousticMetricAndNullFrame.lean) | Section 4 | Acoustic metrics $g^{-1}(\Phi), g(\Phi)$, Lorentzian signature, eikonal & null frame $(L, \underline{L})$, dynamical Jacobian (4.5), frame change (4.6), $C^2$ wave factorization (4.9), tensor (4.7)–(4.8), `omega1True`, `omega2True`, (4.10), (4.11) |
| [`AcousticWaveSystem.lean`](Papers/arxiv_2312_17408/AcousticWaveSystem.lean) | Section 4 | Full $C^3$ derivation of (4.1), dynamical metric pullback/pushforward, covariant Laplace–Beltrami equivalence of `dynWaveOp`, chain-rule derivations of (4.11) and repaired (4.10) |
| [`EnergyAndBootstrap.lean`](Papers/arxiv_2312_17408/EnergyAndBootstrap.lean) | Sections 5 & 6.3 | Renormalization (6.1), classical lifespan $T^*_U$, energy-momentum tensor, multiplier $V$, null energy coercivity (repaired (6.18)), deformation (6.17), divergence & finite-rectangle energy identities |
| [`NearInfinityEnergy.lean`](Papers/arxiv_2312_17408/NearInfinityEnergy.lean) | Section 6.3 | Grönwall-ready near-infinity multiplier energy absorption step and smallness bootstrap closure bound |
| [`BootstrapBounds.lean`](Papers/arxiv_2312_17408/BootstrapBounds.lean) | Section 6.2 | Null-form bracket identities, connection-coefficient bounds, wired bootstrap bounds (6.9)–(6.11), and repaired (6.12) scaling |
| [`ShockAndSonicBlowup.lean`](Papers/arxiv_2312_17408/ShockAndSonicBlowup.lean) | Sections 5 & 7 | Negative part `negPart`, interior $u$-Grönwall bound, interior $t$-integration bootstrap closure bounds, $t$-transport asymptotics for $\mu$ and $q^2$, asymptotic limit preservation as $u \to -\infty$ |
| [`FirstOrderSystem.lean`](Papers/arxiv_2312_17408/FirstOrderSystem.lean) | Section 8 | First-order $2 \times 2$ system (8.3), characteristic eigenvalues $\lambda_{\pm}(u)$, sonic coalescence, Kong Riemann-invariant predicates & compressive Riccati blowup |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean) | Sections 1–8 | Machine-checked counterexamples and refutations for the corner stagnation, half-line Poincaré, (5.3) + (5.4) $L^2$, $C^1$ Kong sign, Euler momentum, metric/renormalized-metric sign, frame expansion, $4\delta_2$, (4.7)–(4.8) index, (6.12) scaling, and (6.18) LHS discrepancies in [Formalization Notes](#formalization-notes) |
| [`PrandtlMeyerWave.lean`](Papers/arxiv_2312_17408/PrandtlMeyerWave.lean) | Sections 5 & 7 | `monatomicBernoulliEOS`, rotated Prandtl–Meyer curve, $C^3$ Hermite bump `bumpM`, and global characteristic inversion `charInv` |
| [`PrandtlMeyerEikonal.lean`](Papers/arxiv_2312_17408/PrandtlMeyerEikonal.lean) | Sections 5 & 7 | Exact $C^3$ left simple-wave potential `pmWavePhi` solving (2.2) and exact $C^2$ eikonal function `pmWaveEikonal` solving (4.2) |
| [`MainTheoremRefutation.lean`](Papers/arxiv_2312_17408/MainTheoremRefutation.lean) | Sections 5 & 7 | Null-frame evaluation on $\Sigma$, `refutation_thm_main_lifespan_and_sonic_line`, and `thm_main_repaired_hypotheses_nonvacuous` |

## Formalization Notes

The notes below record statement, algebraic, and analytic divergences observed in the compiled
LaTeX source `supersonic.tex` (`arXiv:2312.17408v2`, lines 1–1119
before `\end{document}`). All counterexamples and refutations are machine-checked in Lean 4 under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in
[`MainTheoremRefutation.lean`](Papers/arxiv_2312_17408/MainTheoremRefutation.lean) and
[`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean).

### 1. Lifespan Upper Bound and Sonic-Line Formation in Theorem 5.1

- **Source location**: `supersonic.tex:423` (Section 5,
  Theorem 5.1, lines 423–487, specifically `supersonic.tex:448–459` and
  `supersonic.tex:480–484`) and Section 7 (`supersonic.tex:756–841`), `arXiv:2312.17408v2`.
- **Mathematical observation**: Theorem 5.1 asserts that for initial data satisfying
  the smallness/supersonic conditions (5.1)–(5.5) with $q|_{\Sigma} > q_{\mathrm{cr}}$
  (after renormalizing (5.4) from $\Phi_2$ to $\Phi_2 - K$; see Note 3 below), the
  classical lifespan $T^* = \sup\{t > 0 \mid \mu > 0 \text{ and } q > q_{\mathrm{cr}}\}$ satisfies
  $$0 < T^* \le \min\left(\frac{2}{\delta_1},\, \frac{\min_u q^2(0, u) - q_{\mathrm{cr}}^2}{2\delta_2}\right),$$
  where $\delta_2 \doteq \sup_\Sigma [\Phi_2 \cdot L\Phi_2]_-$, and that when
  $\frac{1}{\delta_1} > \frac{\min_u q^2(0, u) - q_{\mathrm{cr}}^2}{4\delta_2}$ (or with the
  repaired $2\delta_2$ factor from Note 10 below), a sonic line $q = q_{\mathrm{cr}}$ forms at
  $T^* = (1 + O(\epsilon^2))\frac{\min_u q^2(0, u) - q_{\mathrm{cr}}^2}{4\delta_2}$.
  In a genuinely 2D supersonic flow, however, a compactly supported Prandtl–Meyer simple wave along
  one characteristic family ($\underline{\check{L}}\Phi_\kappa \equiv 0$) can combine a steep
  rarefaction front (making $\delta_2 \sim \eta$ and
  $\delta_1 = \sup_\Sigma [\omega_1^{\mathrm{true}}]_- \sim \eta$ while $L\mu > 0$) with a broad,
  gentle compression tail (making $\sup_\Sigma [L\mu]_- \sim \eta / M$ arbitrarily small, which
  also shows that the approximation $L\mu \approx \omega_1$ at `supersonic.tex:814` does not hold
  on simple waves). Along such an exact simple wave, the flow speed $q$ takes values solely along
  the initial hodograph curve and remains uniformly bounded above $q_{\mathrm{cr}}$ with $\mu > 0$
  for the entire smooth existence time $T_0 \sim M / \eta$, violating both
  $T^* \le \frac{\min_u q^2(0, u) - q_{\mathrm{cr}}^2}{2\delta_2}$ and $T^* \le \frac{2}{\delta_1}$
  (as well as the sonic-line formation asymptotic (5.6)) by an arbitrarily large
  factor $A > 0$.
- **Lean 4 refutation and non-vacuity witness**:
  `Papers.arxiv_2312_17408.refutation_thm_main_lifespan_and_sonic_line` and
  `Papers.arxiv_2312_17408.thm_main_repaired_hypotheses_nonvacuous`
  ([`MainTheoremRefutation.lean`](Papers/arxiv_2312_17408/MainTheoremRefutation.lean), built on
  [`PrandtlMeyerWave.lean`](Papers/arxiv_2312_17408/PrandtlMeyerWave.lean) and
  [`PrandtlMeyerEikonal.lean`](Papers/arxiv_2312_17408/PrandtlMeyerEikonal.lean)). On `monatomicBernoulliEOS`
  ($\gamma = 5/3$, $C = 1$, $H_0 = 2$, $q_{\mathrm{cr}} = 1$, $q_{\max} = 2$), for every
  $\varepsilon > 0$, $\delta > 0$, and $A > 0$, the constructed exact $C^3$ potential $\varphi$
  solves `steadyPotentialOp monatomicBernoulliEOS φ = 0` and the exact $C^2$ eikonal function $u$
  solves `eikonalResidual = 0` with $\partial_y u > 0$, $u(x, 0) = 1 - x$, $\mu > 0$,
  $q > q_{\mathrm{cr}}$, and $M > 1$ on $\mathbb{R} \times [0, T_0]$, satisfying all repaired
  initial-data bounds (5.1)–(5.5), $\delta_1 > 0$, $\delta_2 > 0$, the
  sonic-line regime $\frac{q_{\min}^2 - q_{\mathrm{cr}}^2}{2\delta_2} < \frac{1}{\delta_1}$, and
  both $A \cdot \frac{q_{\min}^2 - q_{\mathrm{cr}}^2}{2\delta_2} < T_0$ and
  $A \cdot \frac{2}{\delta_1} < T_0$. `thm_main_repaired_hypotheses_nonvacuous` instantiates this
  at $\varepsilon = 1/10$, $\delta = 1$, $A = 10$.
- **Downstream handling**: The lifespan upper bound, breakdown dichotomy (5.6),
  $L^\infty$ bootstrap closure (5.7)–(5.9), and shock/sonic-line formation
  conclusions of Theorem 5.1 and Theorem 1.1 are
  omitted rather than wrapped conditionally; all sound upstream analytic tools remain formalized.

### 2. Corner Stagnation Obstruction on the Airfoil Boundary (Theorem 1.1 and Section 3)

- **Source location**: `supersonic.tex:132` (Section 1,
  Theorem 1.1, lines 132–139) and `supersonic.tex:228` (Section 3,
  lines 228–241), `arXiv:2312.17408v2`.
- **Mathematical observation**: Section 3 defines the airfoil curve
  $\mathcal{P} = \{(x, f(x)) : |x| < 1\}$ for a smooth concave function $f$ with $f(x) > 0$ on
  $(-1, 1)$ and $f(\pm 1) = 0$, the initial boundary $\Sigma = \mathcal{P} \cup \{(x, 0) : |x| \ge 1\}$,
  and the slip boundary condition $\partial_n \varphi|_{\Sigma} = 0$, while
  Theorem 1.1 assumes $q = \sqrt{(\partial_y\varphi)^2 + (\partial_x\varphi)^2} > q_{\mathrm{cr}}$
  on $\Sigma$. Because concavity and $f(0) > 0 = f(\pm 1)$ force $f'(1) < 0 < f'(-1)$, the unit
  normal jumps discontinuously at the corners $(\pm 1, 0)$ between $(0, 1)$ on $|x| \ge 1$ and
  $(-f'(x), 1)/\sqrt{1 + f'(x)^2}$ on $|x| < 1$, forcing $\nabla\varphi(\pm 1, 0) = (0, 0)$ and
  $q(\pm 1, 0) = 0 < q_{\mathrm{cr}}$ for every $C^1$ potential satisfying the slip condition on
  $\Sigma$.
- **Lean 4 refutation and non-vacuity witness**:
  `Papers.arxiv_2312_17408.refutation_airfoil_slipBC_supersonic_initial_data` and
  `Papers.arxiv_2312_17408.airfoil_slipBC_nontrivial_witness`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)). The witness
  $\varphi(x, y) = (y(y - (1 - x^2)))^2$ is $C^\infty$, satisfies
  `SatisfiesAirfoilSlipBC parabolicAirfoil φ`, and has $\nabla\varphi(0, 2) = (0, 12) \ne (0, 0)$.

### 3. Literal $L^2((-\infty, U_c])$ Incompatibility in (5.3) + (5.4)

- **Source location**: `supersonic.tex:431` (Section 5,
  Theorem 5.1, (5.3) and (5.4), lines 431–436, compared with
  `supersonic.tex:535` and `supersonic.tex:585`), `arXiv:2312.17408v2`.
- **Mathematical observation**: (5.3) requires $\inf_\Sigma |\Phi_2| \ge K - \epsilon$
  (with $0 < \epsilon < K$), while (5.4) writes
  $\|\Phi_2\|_{L^2(\Sigma \cap \{u \le U_c\})} \le \epsilon$. Because $(-\infty, U_c]$ has
  infinite Lebesgue measure, no measurable function with $|\Phi_2(u)| \ge K - \epsilon > 0$ on
  $(-\infty, U_c]$ is square-integrable there; later in Section 5 (line 535) and Section 6 (line
  585), $\Phi_2$ is replaced by the renormalized variable $\Psi_2 = \Phi_2 - K$.
- **Lean 4 counterexample**:
  `Papers.arxiv_2312_17408.erratum_data3_data4_L2_contradiction`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)).

### 4. Half-Line Poincaré Coercivity Inequality

- **Source location**: `supersonic.tex:549` (Section 5,
  lines 549–551), `arXiv:2312.17408v2`.
- **Mathematical observation**: Lines 549–551 state an unweighted $L^2$ coercivity bound on the
  unbounded half-line $\Sigma_t \cong (-\infty, U_0]$ controlling
  $\int_{\Sigma_t} [\Phi_1^2 + (\Phi_2 - K)^2]\,du$ by the derivative energy, whereas no unweighted
  Poincaré inequality holds on an infinite half-line.
- **Lean 4 refutation**:
  `Papers.arxiv_2312_17408.refutation_halfLine_poincare_coercivity`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)), using the smooth $H^1((-\infty, U_0])$
  family $\Phi_1(u) = e^{\alpha(u - U_0)}$ with $\alpha = (\sqrt{C} + 1)^{-1} > 0$,
  $\Phi_2 \equiv K$, and $\mu \equiv 1$.
- **Downstream handling**: The unweighted near-infinity $L^2$ closure step of Subsection 6.3
  (`supersonic.tex:685`) is omitted.

### 5. Sign-Matching Hypothesis in Quoted Theorem 8.1

- **Source location**: `supersonic.tex:861` (Section 8,
  Theorem 8.1, lines 861–872), `arXiv:2312.17408v2`.
- **Mathematical observation**: The quoted statement of Kong's shock-formation theorem assumes
  strict hyperbolicity $\lambda_1 < \lambda_2$, two-sided genuine nonlinearity
  $\partial_{v_1}\lambda_1 \ne 0$, $\partial_{v_2}\lambda_2 \ne 0$, and initial negative slope
  $v'_{1;0}(x_0) < 0$ or $v'_{2;0}(x_0) < 0$, without matching the sign of
  $\partial_{v_i}\lambda_i$ to the sign of $v'_{i;0}(x_0)$ (i.e., requiring
  $\partial_{v_i}\lambda_i \cdot v'_{i;0}(x_0) < 0$). When $\partial_{v_1}\lambda_1 < 0$ and
  $v'_{1;0} < 0$, characteristic speeds increase with $x$, yielding a globally smooth rarefaction
  wave rather than finite-time gradient blowup.
- **Lean 4 refutation and repaired mechanism**:
  `Papers.arxiv_2312_17408.erratum_kong_sign_condition_counterexample` and
  `Papers.arxiv_2312_17408.refutation_thm_kong_sign_omitted`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) construct a globally strictly
  hyperbolic, genuinely nonlinear $C^1$ system with $\lambda_1(w_1, w_2) = -\arctan w_1 - 2$,
  $\lambda_2(w_1, w_2) = \arctan w_2 + 2$ admitting a globally $C^1$ rarefaction wave on
  $[0, \infty) \times \mathbb{R}$ with $\partial_x v_1(0, 0) = -1 < 0$ and
  $|\partial_x v_1(t, x)| \le 1$. The repaired compressive Riccati blowup mechanism is proved in
  `Papers.arxiv_2312_17408.riccati_characteristic_blowup_bound`
  ([`FirstOrderSystem.lean`](Papers/arxiv_2312_17408/FirstOrderSystem.lean)).
- **Downstream handling**: The unconditioned shock-formation and Hölder singularity-profile
  assertions of Theorem 8.1 (`supersonic.tex:861`) are omitted.

### 6. Pressure-Gradient Sign in the Steady 2D Euler Momentum Equation

- **Source location**: `supersonic.tex:176` (Section 2,
  (2.1), line 176), `arXiv:2312.17408v2`.
- **Mathematical observation**: The second line of (2.1) prints
  $-\frac{1}{\rho}\partial_{x_i} p$, whereas Bernoulli's differential relation $dp/dq = -q\rho$
  (line 216) and $(u_1, u_2) = (\partial_x\varphi, \partial_y\varphi)$ give steady momentum
  conservation with $+\frac{1}{\rho}\partial_{x_i} p$.
- **Lean 4 counterexample and repair**:
  `Papers.arxiv_2312_17408.erratum_euler_momentum_minus_sign_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) evaluates the minus-sign residual to
  $4 \ne 0$ on `airBernoulliEOS` for $\varphi(x, y) = 2x + \frac{1}{2}x^2 + \frac{9}{2}y^2$;
  `Papers.arxiv_2312_17408.steadyEuler2DMomentumResidual` and
  `Papers.arxiv_2312_17408.steadyEuler2DMomentumResidual_potential_eq_zero`
  ([`SteadyPotentialAndHodograph.lean`](Papers/arxiv_2312_17408/SteadyPotentialAndHodograph.lean)) formalize the $+\rho^{-1}\partial_{x_i} P$ equation.

### 7. Hodograph Partial Derivative Label

- **Source location**: `supersonic.tex:213` (Remark 2.1,
  line 213), `arXiv:2312.17408v2`.
- **Mathematical observation**: Both partial derivative identities for $z = x + i y$ print
  $\frac{\partial z}{\partial\vartheta}$ on the left-hand side; from
  $dz = \frac{e^{i\vartheta}}{q}(d\phi + i\frac{1}{\rho}d\psi)$ (line 211), the first left-hand
  side is $\frac{\partial z}{\partial q}$ (as used on line 214 to equate mixed partials).
- **Lean 4 formalization**: `Papers.arxiv_2312_17408.chaplyginHodographOp_eq_zero_of_hodographSystem`
  ([`SteadyPotentialAndHodograph.lean`](Papers/arxiv_2312_17408/SteadyPotentialAndHodograph.lean)) derives (2.3)
  directly from the first-order hodograph system on line 215.

### 8. Off-Diagonal Sign in the Acoustic Metric $g(\Phi)$

- **Source location**: `supersonic.tex:285` (Subsection 4.1,
  lines 285–294), `arXiv:2312.17408v2`.
- **Mathematical observation**: Given $g^{-1}(\Phi)$ on lines 278–281, lines 292–293 print the
  off-diagonal entries of $g(\Phi) = (g^{-1}(\Phi))^{-1}$ with a plus sign rather than the minus
  sign $-\frac{(c^2 - \Phi_1^2)\Phi_1\Phi_2}{c^2(c^2 - \Phi_1^2 - \Phi_2^2)}$ required by matrix
  inversion.
- **Lean 4 counterexample and repair**:
  `Papers.arxiv_2312_17408.erratum_acousticMetric_offdiag_sign_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) shows that the printed sign yields
  $(g_{\mathrm{paper}}(\Phi)\,g^{-1}(\Phi))_{01} = -24/13 \ne 0$ at $(c, \Phi_1, \Phi_2) = (1, 1/2, 2)$;
  `acousticMetric`, `acousticMetric_mul_acousticInvMetric`, and `acousticInvMetric_mul_acousticMetric`
  ([`AcousticMetricAndNullFrame.lean`](Papers/arxiv_2312_17408/AcousticMetricAndNullFrame.lean)) formalize the exact inverse.

### 9. Coordinate Frame Expansion in Terms of $(L, \underline{\check{L}})$

- **Source location**: `supersonic.tex:363` (Subsection 4.3,
  line 363, compared with (4.6) at `supersonic.tex:356`), `arXiv:2312.17408v2`.
- **Mathematical observation**: Equation (4.6) (line 356) gives
  $\partial_y = (1 + \frac{\mu L^1}{2X^1})L - \frac{L^1}{2X^1}\underline{\check{L}}$ and
  $\partial_x = -\frac{\mu}{2X^1}L + \frac{1}{2X^1}\underline{\check{L}}$, whereas line 363
  writes $\partial_y = L$ and $\partial_x = -\frac{2L^1 + \mu}{2X^1}L + \frac{1}{2X^1}\underline{\check{L}}$,
  which disagrees whenever $L^1 \ne 0$.
- **Lean 4 counterexample and repair**:
  `Papers.arxiv_2312_17408.erratum_frame_partialY_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) and
  `Papers.arxiv_2312_17408.partialY_partialX_eq_nullFrame`
  ([`AcousticMetricAndNullFrame.lean`](Papers/arxiv_2312_17408/AcousticMetricAndNullFrame.lean)).

### 10. Rate Factor ($2\delta_2$ vs. $4\delta_2$) in the Sonic-Line Formula

- **Source location**: `supersonic.tex:457` (Theorem 5.1
  (5.6), lines 457, 481, 483) and `supersonic.tex:839` (Subsubsection 7.1.2, lines
  833, 839, 840, compared with `supersonic.tex:452` and `supersonic.tex:831`), `arXiv:2312.17408v2`.
- **Mathematical observation**: Integrating $L(q^2) = 2(\Phi_1 L\Phi_1 + \Phi_2 L\Phi_2)$ (line
  831) gives leading coefficient $2$ (matching line 452) rather than $4$ (as printed on lines 457
  and 839). Even with the repaired $2\delta_2$ factor, Theorem 5.1 remains refuted by Note 1 above.
- **Lean 4 counterexample and repair**:
  `Papers.arxiv_2312_17408.erratum_sonic_time_factor_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) and
  `Papers.arxiv_2312_17408.transport_speed_sq_asymptotic`
  ([`ShockAndSonicBlowup.lean`](Papers/arxiv_2312_17408/ShockAndSonicBlowup.lean)).

### 11. Index Contraction in the Connection Coefficients $\omega_1, \omega_2$ ((4.7)–(4.8))

- **Source location**: `supersonic.tex:377` and `supersonic.tex:381`
  (Subsection 4.3, (4.7) and (4.8), lines 375–382, compared with
  (4.10), line 403), `arXiv:2312.17408v2`.
- **Mathematical observation**: Equations (4.7)–(4.8) contract the
  field index $\gamma$ of $H^\gamma_{\alpha\beta} = \partial_{\Phi_\gamma} g_{\alpha\beta}$ against
  $L_\gamma$ or $\check{X}_\gamma$ and contract the spatial vector $\check{X}^\lambda$ (whose
  $0$-component vanishes) against $X\Phi_\lambda$ / $L\Phi_\lambda$. Differentiating
  $g(\Phi)(L, L) = 0$ together with $L(\mu X_{\mathrm{raw}}^1) = X(L^1)$ yields instead
  $$\omega_1^{\mathrm{true}} = \frac{1}{2} H^\lambda_{\alpha\beta} L^\alpha L^\beta (X\Phi_\lambda), \qquad \omega_2^{\mathrm{true}} = -\frac{1}{2} H^\lambda_{\alpha\beta} L^\alpha L^\beta (L\Phi_\lambda) - H^\lambda_{\alpha\beta} \check{X}^\alpha L^\beta (L\Phi_\lambda)$$
  satisfying $L\mu = \omega_1^{\mathrm{true}} + \mu \omega_2^{\mathrm{true}}$.
- **Lean 4 counterexample and repair**:
  `Papers.arxiv_2312_17408.erratum_omega1_omega2_index_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) demonstrates `omega1 = 0 ≠ 5/3 = omega1True`
  and `omega2 = -5 ≠ -5/3 = omega2True` on `airBernoulliEOS` at $\Phi = (0, 2)$;
  `omega1True`, `omega2True` ([`AcousticMetricAndNullFrame.lean`](Papers/arxiv_2312_17408/AcousticMetricAndNullFrame.lean))
  and `transport_mu_eq_omega1True_add_mu_omega2True` ([`AcousticWaveSystem.lean`](Papers/arxiv_2312_17408/AcousticWaveSystem.lean))
  derive the repaired transport equation.

### 12. Near-Infinity Scaling in Bootstrap Estimate (6.12)

- **Source location**: `supersonic.tex:664` (Subsection 6.2,
  (6.12), lines 664–667), `arXiv:2312.17408v2`.
- **Mathematical observation**: Equation (6.12) states
  $|\mathbf{N}_2(\Psi_1, \Psi_2)| \le \mathcal{C}'''' \epsilon^2 \sum_{i=1}^2 |L\Psi_i| = O(\epsilon^3)$
  near spacelike infinity where $|\Psi_\kappa|, |L\Psi_\kappa|, |\underline{\check{L}}\Psi_\kappa| = O(\epsilon)$.
  Around a nonzero supersonic background $(0, K)$ with $K \ne 0$, the inverse-metric coefficient
  $a(\Phi_1, \Phi_2) = \frac{\Phi_1\Phi_2}{c^2 - \Phi_1^2}$ has $\partial_{\Phi_1} a(0, K) = K/c^2 = O(1)$,
  so quadratic derivative products scale as $\Theta(\epsilon^2)$ rather than $O(\epsilon^3)$.
- **Lean 4 counterexample and repair**:
  `Papers.arxiv_2312_17408.erratum_boot_non4_scaling_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)) exhibits
  `waveNonlinearity2 airBernoulliEOS φ (0, 0) = 30 * ε ^ 2 > C * ε ^ 3` around $(0, 2)$ for every
  $C > 0$ and $0 < \epsilon < 30 / C$; the sharp $O(\epsilon^2)$ bound is proved in
  `Papers.arxiv_2312_17408.waveNonlinearity2_near_infinity_repaired_bound`
  ([`BootstrapBounds.lean`](Papers/arxiv_2312_17408/BootstrapBounds.lean)).

### 13. Section 6 Algebraic and Notation Notes ((6.1), (6.18), Subsections 6.2–6.3)

- **Source locations**: `supersonic.tex:597–602`, `674`, `716–741`,
  and `737`, `arXiv:2312.17408v2`.
- **Notes**:
  1. **Renormalized inverse metric off-diagonal sign (`supersonic.tex:597–598`)**:
     $\mathbf{g}^{-1}(\Psi)$ prints minus signs on the off-diagonal entries, contrary to the plus
     signs of $g^{-1}(\Phi)$ at `supersonic.tex:279–280`. Counterexample:
     `Papers.arxiv_2312_17408.erratum_renormalized_gInv_offdiag_sign_counterexample`
     ([`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)).
  2. **Renormalized sound speed formula (`supersonic.tex:602`)**:
     $\mathbf{c}(\Psi) = c(\Psi_1^2 + (\Psi_2 + q_{\mathrm{cr}})^2)$ prints $q_{\mathrm{cr}}$
     instead of $K$ (from $\Phi_2 = \Psi_2 + K$ at line 585) and omits $\sqrt{\cdot}$.
  3. **Lower bound on $|X^1|$ (`supersonic.tex:674`)**:
     line 674 prints $|X^i| \le c_X$ where bounding $1/|X^1|$ from above requires $|X^1| \ge c_X > 0$
     (used in `nullBracket_bootstrap_bound`, `waveNonlinearity1_bootstrap_bound`, and
     `waveNonlinearity2_bootstrap_bound` in [`BootstrapBounds.lean`](Papers/arxiv_2312_17408/BootstrapBounds.lean)).
  4. **$\check{X}$ printed for $X = \mu\check{X}$ (`supersonic.tex:716, 720, 726, 737, 741`)**:
     the multiplier $V = (1 + \mu)L + \underline{\check{L}} = (1 + 2\mu)L + 2X$ and boundary energy
     density $Q_\mu(L\psi, X\psi) = \frac{1}{2}(1 + 2\mu)\mu(L\psi)^2 + 2\mu(L\psi)(X\psi) + 2(X\psi)^2$
     involve $X = \mu\check{X}$ rather than $\check{X}$ (`multiplierV_eq_XCheck` and
     `dynEnergyFluxT_eq_nullEnergyDensity` in [`EnergyAndBootstrap.lean`](Papers/arxiv_2312_17408/EnergyAndBootstrap.lean)).
  5. **Unreduced left-hand side in (6.18) (`supersonic.tex:737`)**:
     dropping the cross term $2\mu(L\Psi)(X\Psi)$ from $Q_\mu(L\Psi, X\Psi)$ without reducing the
     diagonal weights from $\frac{1}{2}(1 + 2\mu)\mu(L\Psi)^2 + 2(X\Psi)^2$ to
     $\frac{1}{2}\mu(L\Psi)^2 + (X\Psi)^2$ fails pointwise (`erratum_enestPsi1_unreduced_lhs_counterexample`
     in [`ErrataCounterexamples.lean`](Papers/arxiv_2312_17408/ErrataCounterexamples.lean)); the sharp repaired lower bound
     is `nullEnergyDensity_lower_bound` in [`EnergyAndBootstrap.lean`](Papers/arxiv_2312_17408/EnergyAndBootstrap.lean)).

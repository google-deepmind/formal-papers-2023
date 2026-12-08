# Formalization of `arXiv:2303.14493v1`: Integrability and Trajectory Confinement in $\mathcal{PT}$-Symmetric Waveguide Arrays

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Integrability and trajectory confinement in $\mathcal{PT}$-symmetric waveguide arrays*
- **Author(s)**: I V Barashenkov, Frank Smuts, Alexander Chernyavsky
- **Copyright**: Copyright © 2023 I V Barashenkov, Frank Smuts, Alexander Chernyavsky (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14493 (`arXiv:2303.14493v1`); DOI: https://doi.org/10.1088/1751-8121/acc3ce; arXiv physics.optics (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This project formalizes all mathematical definitions, equations, dynamical-systems reductions, integrability proofs, trajectory classifications, and confinement results of Sections 1–4 of Barashenkov, Smuts, and Chernyavsky (`arXiv:2303.14493v1`, compiled source `BARASHENKOV_JPhysA_118177_CLEAN.tex`) **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms or external megatheorems. (Section 5, *Concluding remarks*, is a prose summary of Sections 2–4; Figures 1–4 illustrate the Bloch-sphere phase portraits and translated potential $U_\xi(\theta)$, all underlying geometric and analytic properties of which are proved directly.)

Four local discrepancies identified in the source text (swapped node-stability labels at L336–340, a missing $\omega^{-1}$ factor in Eq. (12) at L380, a missing factor of $2$ in the Case (b) trapped-orbit period at L922, and a reversed phase sign in the Manakov gauge reduction at L448–453) are documented in [Formalization Notes](#formalization-notes), accompanied by explicit standard-Lean-axioms disproof theorems and sharp repairs.

Shared canonical carriers and results are imported from `Mathlib` (`IsIntegralCurve`, `IsIntegralCurveOn`, `EuclideanSpace ℝ (Fin 3)`, `EuclideanSpace ℝ (Fin 2)`), `TauCeti` (`TauCeti.stdSymplecticForm`, `SymplecticForm.hamiltonianVectorField`, `SymplecticForm.poissonBracket`), and `PaperLib` (`LinearMap.IsPoissonBracket`, `ODE.existsUnique_globalForward_of_compactTrapping`). All paper-specific declarations are isolated in `namespace Papers.arxiv_2303_14493`.

## Module Map

- [`Papers/arxiv_2303_14493/`](Papers/arxiv_2303_14493/) — Root export module importing all 14 leaf modules.
- [`Defs.lean`](Papers/arxiv_2303_14493/Defs.lean) — Dimer vector fields (Eqs. (1), (2), (13), (15), (16)), Stokes projection Eq. (3), Bloch-sphere vector fields Eqs. (4) and (17), polar coordinate maps, Darboux Hamiltonians Eqs. (8) and (23), and Kerr potential Eqs. (25)–(26).
- [`NecklacePoisson.lean`](Papers/arxiv_2303_14493/NecklacePoisson.lean) — Weighted diagonal planar Poisson bracket on smooth functions `C^∞⟮𝓘(ℝ, Fin n → ℂ), Fin n → ℂ; ℝ⟯`, complex-valued extension, `U(1)`-invariance cancellation criterion, and Gerdjikov–Ivanov–Kulish (GIK) bracket specialization.
- [`LinearDimer.lean`](Papers/arxiv_2303_14493/LinearDimer.lean) — Section 2.1, 2.2, and 2.4: linearization at `0`, total power conservation, global existence/uniqueness, Stokes-sphere equivalence, polar reduction, Darboux Hamiltonian equations and Liouville integrability, saturable/linear dimer reduction Eq. (14), Karthiga family Eq. (15), and Manakov gauge reduction Eq. (13) (including Note 4 disproof `manakovDimer_verbatim_gauge_counterexample` and bidirectional repairs).
- [`LinearDimerSolutions.lean`](Papers/arxiv_2303_14493/LinearDimerSolutions.lean) — Section 2.3: equivalence with Eqs. (9) and (10), explicit integration for $\mathcal{R} > \gamma^{-1}$ (Note 1 disproof `linearDimer_largeR_node_stability_disproof` and repair `linearDimer_largeR_node_stability_repaired`), polar-angle paradox resolution, $\mathcal{R} < \gamma^{-1}$ (Note 2 disproof `linearDimer_smallR_verbatim_amplitude_disproof` and repair `linearDimer_smallR_periodic_solution`), borderline homoclinic orbit $\mathcal{R} = \gamma^{-1}$, and `(u, v)` phase reconstruction.
- [`KerrDimer.lean`](Papers/arxiv_2303_14493/KerrDimer.lean) — Sections 3.1 and 3.2: Hermitian linearization of Eq. (16), power conservation, global well-posedness, fiber amplifier mapping, Bloch-sphere spin ODE Eq. (17), polar variables Eq. (18), conserved integral Eq. (20), and Darboux Hamiltonian integrability Eq. (23).
- [`KerrPotential.lean`](Papers/arxiv_2303_14493/KerrPotential.lean) — Section 3.3: fictitious particle energy law Eq. (24), derivatives and critical points Eq. (27), saddle-center bifurcation at Eq. (26), uniqueness and monotonicity of `θ^{(1)}(ξ)` and `θ^{(2)}(ξ)`, translated higher-interval extrema Eqs. (34)–(36), barrier monotonicity, asymptotics, and comparisons Eqs. (37), (38)–(39).
- [`KerrEquilibria.lean`](Papers/arxiv_2303_14493/KerrEquilibria.lean) — Section 3.4 fixed points and linearizations: Newton's law identity, Bloch-sphere equilibria Eqs. (41)–(42), tangent-plane linearizations (foci, centres, saddle), polar correspondence for extrema, and the inverse barrier threshold `ξ_d(R)`.
- [`KerrQuadrature.lean`](Papers/arxiv_2303_14493/KerrQuadrature.lean) — Section 3.4: global spin/polar ODE existence and uniqueness, time-reversal symmetry, hemisphere emergence governed by $\partial_\theta U_\xi(\theta_0)$, and implicit quadrature Eq. (40) away from and starting at turning points.
- [`KerrEscape.lean`](Papers/arxiv_2303_14493/KerrEscape.lean) — Section 3.4(a)–(b): `2πℤ` shift reduction, escape velocity bound and heteroclinic focus-to-focus flow for Case (a) ($\mathcal{R} > \gamma^{-1}$), Case (b) escaping regimes ($\xi \le \xi_c$, $\xi > \xi_d(\mathcal{R})$, and $\theta_0 > \theta^{(2)}(\xi)$), and joint non-vacuity witnesses.
- [`KerrPeriodic.lean`](Papers/arxiv_2303_14493/KerrPeriodic.lean) — Section 3.4(b): potential-well periodic trajectories, minimal-period quadrature, Case (b) trapped dichotomy, and Note 3 disproof (`kerrDimer_midR_period_disproof`) and repair (`kerrDimer_midR_period_repaired`).
- [`KerrHomoclinic.lean`](Papers/arxiv_2303_14493/KerrHomoclinic.lean) — Section 3.4(b): general polar energy conservation, non-constant periodic orbits in every neighborhood of nondegenerate equatorial centres, Case (b) centre thickets, joint non-vacuity witness `kerrDimer_midR_trapped_nonempty`, and the homoclinic separatrix at $\xi = \xi_d(\mathcal{R})$.
- [`KerrConfinement.lean`](Papers/arxiv_2303_14493/KerrConfinement.lean) — Section 3.4(c): parameter accessibility $\xi > \xi_c$, global confinement and complete disappearance of aperiodic orbits for $0 < \mathcal{R} < (1+\gamma^2)^{-1/2}$, thickets around both centres $S_\pm$, and the focus-saddle nilpotent collision at $\mathcal{R} = (1+\gamma^2)^{-1/2}$.
- [`Trimer.lean`](Papers/arxiv_2303_14493/Trimer.lean) — Section 4.1: integrable Ablowitz–Ladik $\mathcal{PT}$-symmetric trimer Eq. (43), $\mathcal{PT}$-symmetry, Hermitian linearization, canonical GIK Hamiltonian representation Eq. (44), commuting independent integrals `(H, M, Π)`, global power confinement, and the generalized nonintegrable cross-compensated family Eq. (45).
- [`Quadrimer.lean`](Papers/arxiv_2303_14493/Quadrimer.lean) — Section 4.2: integrable $\mathcal{PT}$-symmetric quadrimer Eq. (46), $\mathcal{PT}$-symmetry, Hermitian linearization, canonical GIK Hamiltonian structure, all six vanishing Poisson brackets and linear independence of `(H, M, Π, I)`, and global power confinement.

## Formalization Notes

All compiled mathematical statements in `BARASHENKOV_JPhysA_118177_CLEAN.tex` (`arXiv:2303.14493v1`, DOI `10.1088/1751-8121/acc3ce`) are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). During formalization, four local statement discrepancies were identified in the source text; each is disproved verbatim and proved in sharp repaired form under standard Lean axioms inside `namespace Papers.arxiv_2303_14493`.

### 1. Swapped Node Stability Labels in the Supercritical Linear Dimer

- **Source location**: `BARASHENKOV_JPhysA_118177_CLEAN.tex:336-340` (`arXiv:2303.14493v1`, Section 2.3, $\mathcal{R} > \gamma^{-1}$, comparing with Figure 1(a)).
- **Discrepancy**: The text describes $S_- = (0, -\gamma^{-1}, -\sqrt{\mathcal{R}^2 - \gamma^{-2}})$ as an attracting fixed point (stable node) and $S_+ = (0, -\gamma^{-1}, +\sqrt{\mathcal{R}^2 - \gamma^{-2}})$ as a repelling fixed point (unstable node).
- **Correction**: Because $\dot{\eta} = \gamma Z$ with $\gamma > 0$ (Eq. (6)), trajectories move upward in $Z$ away from $S_-$ and toward $S_+$ (which agrees with the directional arrows in Figure 1(a)). At $S_-$, the tangent-plane linearization of Eq. (4) is $+\nu\,\mathrm{id}$ ($\nu = \sqrt{\gamma^2 \mathcal{R}^2 - 1} > 0$), so $S_-$ is repelling; at $S_+$, the tangent-plane linearization is $-\nu\,\mathrm{id}$, so $S_+$ is attracting, and explicit solutions flow from $S_-$ ($\tau \to -\infty$) to $S_+$ ($\tau \to +\infty$).
- **Lean declarations (`LinearDimerSolutions.lean`)**:
  - Disproof: `Papers.arxiv_2303_14493.linearDimer_largeR_node_stability_disproof`
  - Sharp repair: `Papers.arxiv_2303_14493.linearDimer_largeR_node_stability_repaired`

### 2. Missing $\omega^{-1}$ Factor in Eq. (12) (Subcritical Linear Dimer)

- **Source location**: `BARASHENKOV_JPhysA_118177_CLEAN.tex:380` (`arXiv:2303.14493v1`, Section 2.3, Eq. (12), $0 < \mathcal{R} < \gamma^{-1}$).
- **Discrepancy**: Equation (12) prints the oscillation amplitude as
  $$A = \frac{\gamma}{\omega}\sqrt{\gamma^2 \mathcal{R}^2 - \cos^2\theta}, \qquad \omega = \sqrt{1 - \gamma^2 \mathcal{R}^2}.$$
- **Correction**: Substituting $K(\tau) = A\cos(\omega\tau) + \gamma\omega^{-2}\sin\theta$ into the first-integral relation Eq. (9) with the verbatim amplitude yields the nonzero constant residual
  $$\dot{K}^2 - (\gamma^2\mathcal{R}^2 - 1) K^2 - 2\gamma\sin(\theta) K + \gamma^2 = \gamma^2(\gamma^2\mathcal{R}^2 - \cos^2\theta)(1 - \omega^{-2}) < 0$$
  for all $\tau \in \mathbb{R}$ whenever $\cos^2\theta < \gamma^2\mathcal{R}^2$ (since $0 < \omega < 1$). The exact amplitude solving Eqs. (9) and (10) is $A = \frac{\gamma}{\omega^2}\sqrt{\gamma^2\mathcal{R}^2 - \cos^2\theta}$.
- **Lean declarations (`LinearDimerSolutions.lean`)**:
  - Disproof: `Papers.arxiv_2303_14493.linearDimer_smallR_verbatim_amplitude_disproof`
  - Sharp repair: `Papers.arxiv_2303_14493.linearDimer_smallR_periodic_solution`

### 3. Missing Factor of $2$ in the Case (b) Trapped-Orbit Period

- **Source location**: `BARASHENKOV_JPhysA_118177_CLEAN.tex:922` (`arXiv:2303.14493v1`, Section 3.4(b), $(1+\gamma^2)^{-1/2} < \mathcal{R} < \gamma^{-1}$).
- **Discrepancy**: For $\xi \in (\xi_c, \xi_d(\mathcal{R}))$ and turning points $\theta_0, \theta_{\mathrm{turn}} \in [0, \theta^{(2)}(\xi))$ with $U_\xi(\theta_0) = U_\xi(\theta_{\mathrm{turn}}) = \mathcal{R}^2$ ($\theta_{\mathrm{turn}} \neq \theta_0$), the text states the period as
  $$T = \left| \int_{\theta_0}^{\theta_{\mathrm{turn}}} \frac{d\theta'}{\sqrt{\mathcal{R}^2 - U_\xi(\theta')}} \right|.$$
- **Correction**: By time-reversal symmetry around the turning points, the integral from $\theta_0$ to $\theta_{\mathrm{turn}}$ is the half-period $\tau_1 > 0$: at $\tau = \tau_1$, the trajectory reaches the opposite turning point $\theta(\tau_1) = \theta_{\mathrm{turn}} \neq \theta_0$, with $\eta(\tau_1) \neq \eta(0)$ and $\mathbf{S}(\tau_1) \neq \mathbf{S}(0)$. The exact minimal period is $T = 2\tau_1 = 2\left|\int_{\theta_0}^{\theta_{\mathrm{turn}}} (\mathcal{R}^2 - U_\xi(\theta'))^{-1/2}\,d\theta'\right|$.
- **Lean declarations (`KerrPeriodic.lean`, `KerrHomoclinic.lean`)**:
  - Disproof: `Papers.arxiv_2303_14493.kerrDimer_midR_period_disproof` (`KerrPeriodic.lean`)
  - Joint non-vacuity witness: `Papers.arxiv_2303_14493.kerrDimer_midR_trapped_nonempty` (`KerrHomoclinic.lean`)
  - Sharp repair: `Papers.arxiv_2303_14493.kerrDimer_midR_period_repaired` (`KerrPeriodic.lean`)

### 4. Phase Sign in the Manakov Gauge Reduction (Eq. (2) $\leftrightarrow$ Eq. (13))

- **Source location**: `BARASHENKOV_JPhysA_118177_CLEAN.tex:448-453` (`arXiv:2303.14493v1`, Section 2.4, Eq. (13)).
- **Discrepancy**: The text states that the gauge transformation $U(t) = e^{-i(|u|^2+|v|^2)t} u(t)$, $V(t) = e^{-i(|u|^2+|v|^2)t} v(t)$ maps Eq. (2) onto Eq. (13) (cf. line 442: "The dimer (13) maps onto our system (2)").
- **Correction**: With conserved total power $P = |u|^2 + |v|^2$, the negative phase factor $e^{-i P t}$ maps solutions $(U, V)$ of Eq. (13) to solutions $(u, v)$ of Eq. (2), whereas mapping a solution $(u, v)$ of Eq. (2) forward to $(U, V)$ solving Eq. (13) requires the positive phase $e^{+i P t}$. Applying $e^{-i P t}$ to the solution of Eq. (2) with $(u(0), v(0)) = (1, 0)$ ($P = 1$) fails Eq. (13) at $t = 0$.
- **Lean declarations (`LinearDimer.lean`)**:
  - Disproof: `Papers.arxiv_2303_14493.manakovDimer_verbatim_gauge_counterexample`
  - Sharp forward repair (Eq. (2) $\to$ Eq. (13), phase $+i P t$): `Papers.arxiv_2303_14493.manakovDimer_of_linearDimer`
  - Sharp inverse repair (Eq. (13) $\to$ Eq. (2), phase $-i P t$): `Papers.arxiv_2303_14493.linearDimer_of_manakovDimer`

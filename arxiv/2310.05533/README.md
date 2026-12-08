# The Lagrange top and the fifth Painlevé equation (`arXiv:2310.05533v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Holger R. Dullin, *"The Lagrange top and the fifth Painlevé equation"* (`arXiv:2310.05533v1`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Formalization Notes

The notes below record mathematical discrepancies found in the compiled LaTeX source (`PainleveLagrange.tex`) of Holger R. Dullin, *"The Lagrange top and the fifth Painlevé equation"* (`arXiv:2310.05533v1`), together with the amended formulas and formal counterexample witnesses verified in Lean 4 under standard Lean axioms.

### 1. Spurious factor of $2$ in the Euler-angle $\dot{\phi}$ and $\dot{\psi}$ equations (Section 3, `eqn:phipsi`, lines 181–184)

- **Printed statement**: The Euler-angle velocity equations (`eqn:phipsi`, lines 182–183) print
  $$\frac{d\phi}{dt} = \frac{p_\phi - 2 p_\psi \cos\theta}{I_1 \sin^2\theta}, \qquad \frac{d\psi}{dt} = \frac{p_\psi - 2 p_\phi \cos\theta}{I_1 \sin^2\theta} + \left(\frac{1}{I_3} - \frac{1}{I_1}\right) p_\psi.$$
- **Correction**: From the kinetic energy $T = \frac{1}{2} I_1 (\dot{\theta}^2 + \dot{\phi}^2 \sin^2\theta) + \frac{1}{2} I_3 (\dot{\psi} + \dot{\phi}\cos\theta)^2$, the canonical momenta are $p_\phi = I_1 \dot{\phi}\sin^2\theta + p_\psi \cos\theta$ and $p_\psi = I_3 (\dot{\psi} + \dot{\phi}\cos\theta)$. Inverting the Legendre transform and evaluating $\dot{\phi} = \partial H / \partial p_\phi$ and $\dot{\psi} = \partial H / \partial p_\psi$ gives
  $$\frac{d\phi}{dt} = \frac{p_\phi - p_\psi \cos\theta}{I_1 \sin^2\theta}, \qquad \frac{d\psi}{dt} = \frac{p_\psi - p_\phi \cos\theta}{I_1 \sin^2\theta} + \left(\frac{1}{I_3} - \frac{1}{I_1}\right) p_\psi$$
  without the factor of $2$ on the $\cos\theta$ cross-terms.
- **Lean witness and repair**: `lagrangeTop_printed_phi_not_hamiltonian` and `isLagrangeTopHamSolOn_iff_coords` in [LagrangeTop.lean](Papers/arxiv_2310_05533/LagrangeTop.lean).

### 2. Sectional curvature vs. scalar curvature of round $SO(3)$ (Section 4, lines 215–216)

- **Printed statement**: In the proof of Theorem 1 (lines 215–216), the text states that the round bi-invariant metric $\frac{1}{I_1} ds^2 = d\theta^2 + d\phi^2 + d\psi^2 + 2\cos\theta \, d\phi \, d\psi$ on $SO(3)$ *"is a metric of constant sectional curvature $3 / (2 I_1)$ whose Ricci tensor is proportional to the metric with proportionality factor $1 / (2 I_1)$."*
- **Correction**: Under the unit-quaternion double cover $S^3 \to SO(3)$ (`hopfS3Point` and `unitQuatToSO3`), the kinetic metric pulls back to $4 I_1 \, g_{S^3}$, which is isometric to the round 3-sphere of radius $2\sqrt{I_1}$. Its constant sectional curvature is $K = 1 / (4 I_1)$ and its Ricci tensor satisfies $\mathrm{Ric} = 2 K g = \frac{1}{2 I_1} g$, so its scalar curvature in dimension $3$ is $R = 6 K = 3 / (2 I_1)$ (the text swaps the scalar curvature $3 / (2 I_1)$ with the sectional curvature $1 / (4 I_1)$).
- **Lean formalization**: `roundS3_hasConstantSectionalCurvature`, `roundS3_ricciTensor`, and `roundS3_scalarCurvature` in [Equivalence.lean](Papers/arxiv_2310_05533/Equivalence.lean).

### 3. Sign and factor of $2$ in $\gamma$ in Theorem 2 for linear inertia $I_1(t) = a + b t$ (Section 4, line 285)

- **Printed statement**: In the proof of Theorem 2 (line 285), the text states that transforming the Lagrange top with linear inertia $I_1(t) = a + b t$ and gravity potential $U(\cos\theta) = g \cos\theta$ via $a + b t = a e^\tau$ yields the degenerate trigonometric fifth Painlevé equation with $\gamma = a g / b^2$.
- **Correction**: Substituting $t(\tau) = a(e^\tau - 1)/b$ into $\frac{d}{dt}((a + b t)\dot{\theta}) = \dots - g \sin\theta$ gives $\theta''(\tau) = \dots + \frac{a g}{b^2} e^\tau \sin\theta$, which matches the trigonometric $P_V$ convention $\theta'' = -V_{\mathrm{trig}}'(\tau, \theta)$ (where $-V_{\mathrm{trig}}'$ contains $-\frac{\gamma}{2} e^\tau \sin\theta$) iff
  $$\gamma = -\frac{2 a g}{b^2}.$$
- **Lean witness and repair**: `theorem2_printed_gamma_fails_witness` and `theorem2_linearInertiaLagrangeTop_to_trigPainleveV` in [Equivalence.lean](Papers/arxiv_2310_05533/Equivalence.lean).

### 4. Signs and factor of $2$ in the algebraic $z$-form of $P_V$ (Section 5, `eqn:PVz`, lines 332–335)

- **Printed statement**: Equation `eqn:PVz` (lines 332–335) prints the transformed $P_V$ differential equation for $z = \cos\theta$ with right-hand side
  $$\frac{1}{1 - z^2}\frac{d^2 z}{d\tau^2} = \frac{-z}{(1 - z^2)^2}\left(\frac{dz}{d\tau}\right)^2 + \frac{p_+^2}{(1 + z)^2} - \frac{p_-^2}{(1 - z)^2} - \gamma e^\tau - \frac{1}{2}\delta e^{2\tau} z.$$
- **Correction**: Under both $z = \cos\theta$ from trigonometric $P_V$ (`IsTrigPainleveVOn`) and the Möbius transformation $w = -(1 + z)/(1 - z)$ from standard $P_V$ (`IsPainleveVOn`), the differential equation is
  $$\frac{1}{1 - z^2}\frac{d^2 z}{d\tau^2} = \frac{-z}{(1 - z^2)^2}\left(\frac{dz}{d\tau}\right)^2 + \frac{p_+^2}{(1 + z)^2} - \frac{p_-^2}{(1 - z)^2} + \frac{1}{2}\gamma e^\tau + \frac{1}{2}\delta e^{2\tau} z$$
  (i.e., $+\frac{1}{2}\gamma e^\tau + \frac{1}{2}\delta e^{2\tau} z$ on the right-hand side, matching the Hamiltonian `eqn:Hamz` with $U(z) = -\frac{1}{2}\gamma e^\tau z - \frac{1}{4}\delta e^{2\tau} z^2$ via $z'' = (1 - z^2)(-\partial H / \partial z) + \dots$).
- **Lean witnesses and repairs**: `printed_PVz_rhs_sub_exact`, `printed_PVz_fails_on_trig_sol`, `isZPainleveVOn_cos_iff_isTrigPainleveVOn`, and `isModifiedPainleveVOn_mobius_iff_isZPainleveVOn` in [ConfluentHeun.lean](Papers/arxiv_2310_05533/ConfluentHeun.lean).

### 5. Signs in the $\mathbb{C}^2$ Euler–Poisson system (`eqn:C2sys`, Section 6, lines 400–408) and nonlinear pole ODE (line 443)

- **Printed statements**:
  1. Writing $a = a_x + i a_y$ and $l = l_x + i l_y$, `eqn:C2sys` (lines 401–407) prints
     $$\begin{pmatrix} a' \\ l' \end{pmatrix} = i \begin{pmatrix} -l_z & a_z \\ -U'(a_z) & 0 \end{pmatrix} \begin{pmatrix} a \\ l \end{pmatrix}.$$
  2. Eliminating $l$ along $a_z \neq 0$ in original time $t = e^\tau$ (line 443) prints
     $$t \ddot{a} + (1 + i l_z)\dot{a} - a_z(c + 2 d t a_z) a = i \frac{a \dot{\bar{a}} + \bar{a} \dot{a}}{2 a_z^2}(t \dot{a} + i l_z a).$$
- **Correction**:
  1. From the real Euler–Poisson equations $\mathbf{a}' = -\mathbf{a} \times \mathbf{l}$ and $\mathbf{l}' = -U'(a_z)(\mathbf{a} \times \mathbf{e}_z)$, taking $x + i y$ components yields
     $$\begin{pmatrix} a' \\ l' \end{pmatrix} = i \begin{pmatrix} l_z & -a_z \\ U'(a_z) & 0 \end{pmatrix} \begin{pmatrix} a \\ l \end{pmatrix},$$
     whereas the printed matrix governs the complex conjugates $(\bar{a}, \bar{l})$.
  2. Differentiating $t \dot{a} = i(l_z a - a_z t l)$ with respect to $t$ and substituting $t l = (l_z a + i t \dot{a})/a_z$ produces
     $$t \ddot{a} + (1 - i l_z)\dot{a} - a_z U'(a_z) a = -\frac{a \dot{\bar{a}} + \bar{a} \dot{a}}{2 a_z^2}(t \dot{a} - i l_z a)$$
     (and for $\bar{a}$, $t \ddot{\bar{a}} + (1 + i l_z)\dot{\bar{a}} - a_z U'(a_z) \bar{a} = -\frac{a \dot{\bar{a}} + \bar{a} \dot{a}}{2 a_z^2}(t \dot{\bar{a}} + i l_z \bar{a})$), with prefactor $-1$ rather than $+i$ on the right-hand side.
- **Lean witnesses and repairs**: `sphereC2Matrix`, `printedSphereC2Matrix`, `IsSphereTopSolOn.c2Matrix_system`, `sphereTop_uniformPrecession_witness`, `IsSphereTopSolOn.nonlinear_complex_ode_origTime`, `IsSphereTopSolOn.nonlinear_conj_complex_ode_origTime`, and `printed_nonlinear_complex_ode_fails_on_greatCircle` in [SphereDynamics.lean](Papers/arxiv_2310_05533/SphereDynamics.lean); `regularPoleNonlinearTauODE_of_c2sys`, `regularPoleNonlinearTimeODE_of_c2sys`, and `printed_regularPoleNonlinear_fails_witness` in [SphereLinearization.lean](Papers/arxiv_2310_05533/SphereLinearization.lean).

### 6. Equatorial free-motion condition $z \equiv 0$ ($\theta \equiv \pi / 2$) as $\tau \to -\infty$ (Section 6, line 482)

- **Printed statement**: In the free-motion limit ($\gamma = \delta = 0$, line 482), the paper states that the non-oscillating equatorial great circle $z \equiv 0$ ($\theta \equiv \pi / 2$) occurs when $p_+ p_- = 0$.
- **Correction**: Along a free trajectory, $z(\tau)$ satisfies $z''(\tau) + 2 E z(\tau) = p_+^2 - p_-^2$. Substituting $z \equiv 0$ gives $p_+^2 - p_-^2 = 0$, i.e.,
  $$p_+^2 = p_-^2 \iff p_\varphi p_\psi = 0$$
  (since $p_\varphi = p_+ + p_-$ and $p_\psi = p_+ - p_-$), rather than $p_+ p_- = 0$. For example, $p_+ = p_- = 1$ gives $p_+ p_- = 1 \neq 0$ yet yields the equatorial great circle $z \equiv 0$, whereas $p_+ = 1, p_- = 0$ satisfies $p_+ p_- = 0$ yet does not admit $z \equiv 0$ as a solution.
- **Lean witness and repair**: `free_const_zero_erratum_witness`, `isZPainleveVOn_free_const_zero_iff`, and `sq_eq_sq_iff_euler_momenta_mul_eq_zero` in [PainleveVAsymptotics.lean](Papers/arxiv_2310_05533/PainleveVAsymptotics.lean).

## Source & Attribution

- **Title**: *The Lagrange top and the fifth Painlev\'e equation*
- **Author(s)**: Holger R Dullin
- **Copyright**: Copyright © 2023 Holger R Dullin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.05533 (`arXiv:2310.05533v1`); arXiv nlin.SI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations live in `namespace Papers.arxiv_2310_05533` under [Papers/arxiv_2310_05533/](Papers/arxiv_2310_05533/):

1. [PainleveV.lean](Papers/arxiv_2310_05533/PainleveV.lean) — **Sections 1–2**: Standard fifth Painlevé equation $P_V(\alpha, \beta, \gamma, \delta)$ (`IsPainleveVOn`), modified Painlevé V (`IsModifiedPainleveVOn`), hyperbolic and trigonometric forms (`IsHyperbolicPainleveVOn`, `IsTrigPainleveVOn`), complex holomorphic counterparts, discrete $w \leftrightarrow 1/w$ and $\theta \leftrightarrow \pi - \theta$ symmetries, seed trajectory $w \equiv -1$, and $\delta \to 0$ / $\gamma \to 0$ degeneration limits.
2. [LagrangeTop.lean](Papers/arxiv_2310_05533/LagrangeTop.lean) — **Section 3**: Symmetric rigid body (`lagrangeRotKinetic`, `rotKineticEnergyTwo_bodyAngularVel_eulerZXZ`), time-dependent harmonic potential $U(z, t) = g(t) z + \frac{1}{2}\omega(t) z^2$, Legendre transform and inverse velocities, canonical Hamiltonian `lagrangeTopHam`, round-metric reduction `lagrangeTopRoundHam`, effective 1-DOF potential `lagrangeTopEffPot`, cyclic momentum and energy conservation, $S^1$ rotational symmetry, circular trajectories, and sleeping-top pole bounds.
3. [Equivalence.lean](Papers/arxiv_2310_05533/Equivalence.lean) — **Section 4 (Theorems 1 & 2)**: Round bi-invariant metric on $SO(3)$ via unit quaternions $S^3 \to SO(3)$ (`hopfS3Point`, `unitQuatToSO3`), sectional curvature $1/(4 I_1)$ and scalar curvature $3/(2 I_1)$, Hopf-coordinate Hamiltonian `lagrangeTopHopfHam`, Theorem 1 (bidirectional equivalence between the time-dependent harmonic Lagrange top and trigonometric $P_V$ under $t = e^\tau$), and Theorem 2 (bidirectional equivalence for time-dependent linear inertia $I_1(t) = a + b t$ under $a + b t = e^\tau$ with $\gamma = -2 a g / b^2$).
4. [ConfluentHeun.lean](Papers/arxiv_2310_05533/ConfluentHeun.lean) — **Section 5**: Trigonometric and algebraic confluent Heun operators (`confluentHeunTrigOp`, `confluentHeunAlgOp`), change of variables $z = \cos\theta$, algebraic $z$-form of $P_V$ (`IsZPainleveVOn`) and its non-autonomous Hamiltonian `zPainleveVHam`, exact bidirectional equivalences with trigonometric $P_V$ via $z = \cos\theta$ and with standard $P_V$ via the Möbius transformation $w = -(1+z)/(1-z)$, and the time-dependent confluent Heun Schrödinger operator.
5. [SphereDynamics.lean](Papers/arxiv_2310_05533/SphereDynamics.lean) — **Section 6 (first half)**: Poisson/Euler–Poisson formulation on $T^* S^2 \subset \mathbb{R}^6$ (`sphereTopHam`, `IsSphereTopSolOn`), conservation of $|\mathbf{a}|^2 = 1$, $\mathbf{a} \cdot \mathbf{l} = L_3$, and $l_z$, exact reduction of $z = a_z$ to algebraic $P_V$, reconstruction of Euler-angle trajectories from $T^* S^2$ solutions, non-positivity of $w = -(1+z)/(1-z)$ on $(-1, 1)$, sleeping-top equilibria, and the $\mathbb{C}^2$ complex formulation (`eqn:C2sys`).
6. [SphereLinearization.lean](Papers/arxiv_2310_05533/SphereLinearization.lean) — **Section 6 (pole linearization & stability)**: Linearization at the poles $z = \pm 1$ in $\tau$ and $t = e^\tau$ (`IsLinearizedPoleTauODE`, `IsLinearizedPoleTimeODE`), exact nonlinear pole blow-up equation, Bessel-function solutions for $\delta = 0$ (`linearizedPoleBesselSol`, `besselJ_eq_cpow_mul_linearizedPoleBesselSol`), confluent hypergeometric / Kummer solutions for $d \neq 0$ (`linearizedPoleKummerSol`, `isLinearizedPoleTimeODE_kummerSol`), and the autonomous gyroscopic Hopf stability threshold $l_z^2 \ge 4 \omega_0$ (`autonomousPoleCharPoly_roots_purelyImaginary_iff`, `upright_sleepingTop_gyroscopic_iff`, `hanging_sleepingTop_linearly_stable`).
7. [PainleveVAsymptotics.lean](Papers/arxiv_2310_05533/PainleveVAsymptotics.lean) — **Section 6 (qualitative $\tau \to \pm\infty$ regimes)**: Real Lagrange-top parameter cone $\alpha \le 0, \beta \ge 0$, zero-momenta time-dependent pendulum limit (`IsTimeDepPendulumOn`) and spiralling energy divergence to $-\infty$, free-motion ($\tau \to -\infty$) great-circle limit on $S^3$ and equatorial characterization $p_+^2 = p_-^2$, autonomous polar accessibility obstructions ($p_+ = 0$ at $z = -1$, $p_- = 0$ at $z = +1$), upright stable-manifold approach $\theta(t) = 2 \arccos(\tanh t)$, and monotone oscillation-free connection $z(\tau) = \tanh(e^\tau)$.
8. [OrbifoldReduction.lean](Papers/arxiv_2310_05533/OrbifoldReduction.lean) — **Section 7**: $S^1$ symplectic / Poisson reduction of $T^* S^2$ to the 3D Poisson space $(T, z, v) \in \mathbb{R}^3$ via Hermitian invariants $u + i v = a \bar l$, Casimir polynomial $C(T, z, v) = (L_3 - z l_z)^2 + v^2 - (1 - z^2) T = 0$, Poisson operator field $J_C = \widehat{\nabla C}$, Liouville divergence-free flow, non-compactness of the reduced level surface, Hessian diagonalization and unimodular symplectic scaling (`orbifoldPlaneMatrix`, `orbifoldRotMatrix`, `orbifoldScaleMatrix`) at the conical singularities $L_3 = \pm l_z$, and the double-cover unrolling map $(\tilde{Y}, \tilde{v}) \mapsto (r, (\tilde{Y}^2 - \tilde{v}^2)/r, 2\tilde{v}\tilde{Y}/r)$.

## Scope & Verification

- Every theorem, proposition, equation, and proof step in Sections 1–7 of `arXiv:2310.05533v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Six typographical sign or constant discrepancies identified during formalization of `arXiv:2310.05533v1` are documented with explicit Lean counterexample witnesses and corrected statements in `## Formalization Notes`.

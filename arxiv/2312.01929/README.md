# Adjoint-Based Enforcement of State Constraints in PDE Optimization Problems (`arXiv:2312.01929v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical framework, governing PDE and adjoint systems, Riesz gradient representations, tangent-subspace projections, homogeneous retractions, error decompositions, and analytic witnesses from Pritpal Matharu and Bartosz Protas, *Adjoint-Based Enforcement of State Constraints in PDE Optimization Problems* (`arXiv:2312.01929v2`, July 25, 2024; *Journal of Computational Physics* 517, 113298, 2024).

## Source & Attribution

- **Title**: *Adjoint-Based Enforcement of State Constraints in PDE Optimization Problems*
- **Author(s)**: Pritpal Matharu, Bartosz Protas
- **Copyright**: Copyright © 2023 Pritpal Matharu, Bartosz Protas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.01929 (`arXiv:2312.01929v2`, source file `mp23a_v14x.tex`); DOI: https://doi.org/10.1016/j.jcp.2024.113298; Journal of Computational Physics 517, 113298, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical content**: All mathematical formulations, PDE and adjoint systems, duality identities, Riesz-gradient boundary-value problems, Radon–Nikodym pushforward density formulas, tangent-projection and retraction flows, $\kappa$-test convergence theorems, three-error scalings, benchmark specifications, and non-degenerate analytic PDE witnesses across Sections 1–6 of `mp23a_v14x.tex` (including Figures 1 and 2, which encode the manifold-projection diagram and the $\kappa$-test error diagram).
- **Errata**: Three statement discrepancies in the compiled source are documented with compiling genuine-carrier counterexamples and sharp repairs in [Formalization Notes](#formalization-notes).
- **Computational simulation plots**: Numerical finite-difference, pseudo-spectral, and Chebyshev PDE simulation outputs and empirical convergence plots in Sections 4 and 5 (`Figs/*.eps`, Figures 3–12) are computational experiment outputs rather than mathematical theorem statements and are not simulated numerically inside Lean; all underlying analytical equations, discretization scalings, benchmark parameters, and non-degenerate exact PDE/adjoint witnesses are formally verified.

## Module Map

All declarations live inside `namespace Papers.arxiv_2312_01929` under [`Papers/arxiv_2312_01929/`](Papers/arxiv_2312_01929/).

| Module | Source sections & labels | Mathematical contents |
| :--- | :--- | :--- |
| [`ConstrainedFlow.lean`](Papers/arxiv_2312_01929/ConstrainedFlow.lean) | Sec. 1, 3.1, 3.2, 6 (`(A)`, `(B)`, `(C)`) | Equivalence & duality of Problems (A), (B), (C); Riesz representers; codimension-1 and codimension-$m$ tangent projections; projected gradient flows & $O(\tau_n^2)$ drift bounds |
| [`RetractionAndKappa.lean`](Papers/arxiv_2312_01929/RetractionAndKappa.lean) | Sec. 1, 3.2, 4 | Degree-2 homogeneous retractions; exact zero-drift retracted gradient flows; $\kappa$-test convergence, $O(\epsilon)$ / $O(\epsilon^2)$ truncation, three-error decomposition; $\ell^2(\mathbb{N})$ witness |
| [`WeightedSobolev.lean`](Papers/arxiv_2312_01929/WeightedSobolev.lean) | Sec. 2.1 | Time-average functional $[f]_T$ and length-scale weighted Sobolev Hilbert spaces $H^p(a, b; \ell)$ built on `TauCeti.Wkp` |
| [`HelmholtzRieszBVP.lean`](Papers/arxiv_2312_01929/HelmholtzRieszBVP.lean) | Sec. 2.1, 3.1, 3.2 | Weighted $H^1(0, T; \ell)$ / $H^1_0(0, T; \ell)$; weak & classical Helmholtz Dirichlet/Neumann BVPs; hyperbolic Green's existence; weak-classical equality; spectral filtering |
| [`FourthOrderRieszBVP.lean`](Papers/arxiv_2312_01929/FourthOrderRieszBVP.lean) | Sec. 2.2, 3.3 | Closure control space $\mathcal{S} \subset C^3([0, 1])$; $H^2(0, 1; \ell_1, \ell_2)$ Neumann subspace; fourth-order Riesz BVP; weak-classical equality; cosine spectral damping |
| [`HeatEquation.lean`](Papers/arxiv_2312_01929/HeatEquation.lean) | Sec. 2.1, 3.1, 4.1, 5.1 | Classical 1D heat IBVP; uniqueness; degree-2 energy homogeneity for $u_0 \equiv 0$ vs non-homogeneity for $u_0 \not\equiv 0$; Problem 1 & 2 formulations; smooth reflected heat-kernel perturbations |
| [`HeatAdjoint.lean`](Papers/arxiv_2312_01929/HeatAdjoint.lean) | Sec. 3.1, 3.2 | Backward 1D adjoint heat IBVPs; time-reversal equivalence & uniqueness; duality pairings; counterexample & $T^{-1}$ repair for `\label{eq:adj2}` |
| [`HeatAdjointOptimization.lean`](Papers/arxiv_2312_01929/HeatAdjointOptimization.lean) | Sec. 3.1, 3.2, 4.1, 5.1 | $L^2$ / $H^1_0$ Sobolev gradients & flows; endpoint trace invariance & exact energy constraint along retracted flows; Algorithm 1 note; $\kappa_1 / \kappa_2$ convergence; analytic heat witness |
| [`TurbulentClosureEquations.lean`](Papers/arxiv_2312_01929/TurbulentClosureEquations.lean) | Sec. 2.2, 4.2, 5.2 | Doubly $2\pi$-periodic 2D Navier–Stokes & filtered LES vorticity systems; Smagorinsky/Leith closure ansatz; enstrophy & palinstrophy; Problem 3; Kolmogorov modes |
| [`TurbulentClosureAdjoint.lean`](Papers/arxiv_2312_01929/TurbulentClosureAdjoint.lean) | Sec. 3.3 | Gâteaux differentials; exact eddy-flux linearization and chain-rule counterexamples for `\label{eq:Pert}` / `\label{eq:AdjJ2}`; periodic space-time duality; objective & enstrophy adjoints |
| [`TurbulentClosureRieszAndKappa.lean`](Papers/arxiv_2312_01929/TurbulentClosureRieszAndKappa.lean) | Sec. 3.3, 4.2 | Radon–Nikodym pushforward representation of $L^2(0, 1)$ gradients and normal elements; $H^2$ Riesz bridges & flow invariance; Section 4.2 benchmarks; $\kappa_3 / \kappa_4$ convergence |
| [`AnalyticClosureWitness.lean`](Papers/arxiv_2312_01929/AnalyticClosureWitness.lean) | Sec. 2.2, 3.3, 4.2, 5.2 | Kolmogorov pushforward $L^2(0, 1)$ regularity criteria and complete non-degenerate analytic 2D LES optimal closure witness verifying PDE/adjoint/Riesz non-parallelism and $\kappa_3, \kappa_4 \to 1$ |

## Verification

Build and inspect the formalization with:

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2312_01929'
```

## Formalization Notes

The three items below record statement discrepancies observed while formalizing `mp23a_v14x.tex` (`arXiv:2312.01929v2`, July 25, 2024). All counterexamples are formally verified under standard Lean axioms on genuine PDE/Hilbert carriers satisfying all standing assumptions of the paper.

### 1. Missing $T^{-1}$ Factor in the Energy-Constraint Adjoint Equation (`\label{eq:adj2}`, Section 3.2)

- **Source statement (`mp23a_v14x.tex`, lines 1084, 1104, 1114)**: Equation `\label{eq:dE0}` defines the directional derivative of the time-averaged thermal energy as
  $$[E'(\cdot; \phi, \phi')]_T = \frac{1}{T} \int_0^T \int_\Omega u(t, x; \phi)\,u'(t, x; \phi, \phi')\,dx\,dt,$$
  yet the adjoint PDE in `\label{eq:adj2}` (line 1104) is written as $\mathcal{K}^* v^* := -\partial_t v^* - \Delta v^* = u(t, x; \phi)$ without the factor $T^{-1}$ on the right-hand side. The duality relation `\label{eq:dualE0}` (line 1114) then equates $\int_0^T \int_\Omega u'\,(\mathcal{K}^* v^*)\,dx\,dt$ with $[E'(\cdot; \phi, \phi')]_T$, which holds only when $T = 1$ (including the Section 4.1 numerical benchmark where $T = 1$), whereas in general the integral equals $T \cdot [E'(\cdot; \phi, \phi')]_T$.
- **Verified counterexample ([`HeatAdjoint.lean`](Papers/arxiv_2312_01929/HeatAdjoint.lean))**:
  - `heatEnergyAdjoint_printed_factor_T` proves that for any solution $v_{\mathrm{print}}^*$ of the printed system `SolvesHeatEnergyAdjointPrinted a b T u vPrint`, the rescaled field $T^{-1} v_{\mathrm{print}}^*$ satisfies the exact adjoint system `SolvesHeatEnergyAdjoint` and $\int_0^T (-v_{\mathrm{print}}^*(t, a))\,\phi'(t)\,dt = T \cdot \bigl(T^{-1}\int_0^T \int_a^b u\,u'\,dx\,dt\bigr)$.
  - `heatEnergyAdjoint_printed_counterexample` constructs an explicit solution $u(t, x) \equiv 1$ (`SolvesHeatIBVP 0 1 2`), smooth reflected heat-kernel perturbation $u'$ (`SolvesHeatPerturbation 0 1 2`), and linear printed adjoint $v_{\mathrm{print}}^*(t, x) = 2 - t$ (`SolvesHeatEnergyAdjointPrinted 0 1 2`) on $[0, 2] \times [0, 1]$ ($T = 2 \neq 1$), proving $\int_0^2 (-v_{\mathrm{print}}^*(t, 0))\,\phi'(t)\,dt \neq \frac{1}{2} \int_0^2 \int_0^1 u(t, x)\,u'(t, x)\,dx\,dt$.
- **Sharp repair**: `SolvesHeatEnergyAdjoint` places the source $T^{-1} u(t, x)$ on the right-hand side of $\mathcal{K}^* v^*$, under which `heatAvgEnergy_duality` recovers `\label{eq:dE0}` and `\label{eq:dualE0}` verbatim for every $T > 0$.

### 2. Projected Update Direction in Algorithm 1 (`\label{algo1}`, Section 3.2)

- **Source statement (`mp23a_v14x.tex`, Algorithm `\label{algo1}`, line 14, lines 1212–1213)**: Step 14 writes the retracted update as
  $$\phi^{(n)} \leftarrow \mathcal{R}_{\mathcal{M}}\!\left(\phi^{(n)} - \tau_n\,P_{\mathcal{T}\mathcal{M}_{\phi^{(n)}}}\phi^{(n)}\right),$$
  applying the tangent-subspace projection $P_{\mathcal{T}\mathcal{M}_{\phi^{(n)}}}$ to the current iterate $\phi^{(n)}$ instead of to the Sobolev objective gradient $\nabla_\phi \mathcal{J}(\phi^{(n)})$ computed in Steps 8 and 12 (lines 1204 and 1208) and prescribed by `\label{eq:desc}` (lines 512–514).
- **Verified counterexample ([`HeatAdjointOptimization.lean`](Papers/arxiv_2312_01929/HeatAdjointOptimization.lean))**: `algo1_project_state_not_descent` proves in any real Hilbert space $Y$ (including $H^1(0, T; \ell)$) that moving along $d = P_{\mathcal{T}\mathcal{M}_\phi}\phi$ gives directional derivative $\frac{d}{d\tau}\mathcal{J}(\phi - \tau d)\big|_{\tau=0} = \frac{d}{d\tau}\mathcal{J}(\mathcal{R}_{\mathcal{M}}(\phi - \tau d))\big|_{\tau=0} = -\langle \nabla \mathcal{J}(\phi), d \rangle \ge 0$ whenever $\langle \nabla \mathcal{J}(\phi), P_{\mathcal{T}\mathcal{M}_\phi}\phi \rangle \le 0$, and strictly increases $\mathcal{J}$ for small step sizes $\tau > 0$ whenever $\langle \nabla \mathcal{J}(\phi), P_{\mathcal{T}\mathcal{M}_\phi}\phi \rangle < 0$.
- **Sharp repair**: `projGradStep` and `retractedGradStep` (in [`ConstrainedFlow.lean`](Papers/arxiv_2312_01929/ConstrainedFlow.lean) and [`RetractionAndKappa.lean`](Papers/arxiv_2312_01929/RetractionAndKappa.lean)) project the objective gradient `tangentProj1 (normalC φ) (gradJ φ)`, yielding strict first-order objective descent along both `projGradStep` (`hasDerivAt_projGradStep`, `exists_projGradStep_lt`) and `retractedGradStep` (`hasDerivAt_retractedGradStep`, `exists_retractedGradStep_lt`) whenever the projected gradient is nonzero.

### 3. Chain-Rule Coefficient in the Linearized and Adjoint 2D LES Fluxes (`\label{eq:Pert}`, Section 3.3)

- **Source statement (`mp23a_v14x.tex`, lines 1250 and 1264)**: In the linearized eddy-flux divergence of `\label{eq:Pert}` (line 1250) and the corresponding adjoint flux of `\label{eq:AdjJ2}` (line 1264), where $\nu(s) = (\eta^3 \sqrt{s} + \nu_0)\,\varphi(s / s_{\max})$, the scalar factor inside the rank-one term $2(\nabla \tilde{\omega} \cdot \nabla \tilde{\omega}')\,(\cdots)\nabla \tilde{\omega}$ (respectively $2(\nabla \tilde{\omega} \cdot \nabla \tilde{\omega}^*)\,(\cdots)\nabla \tilde{\omega}$) is printed as
  $$\frac{d\nu}{ds}\,\varphi + \frac{\eta^3\sqrt{s} + \nu_0}{s_{\max}}\,\frac{d\varphi}{d\sigma}.$$
  Since $\nu(s)$ already incorporates $\varphi(s/s_{\max})$, multiplying $\frac{d\nu}{ds}$ by $\varphi$ and adding $\frac{\eta^3\sqrt{s}+\nu_0}{s_{\max}}\frac{d\varphi}{d\sigma}$ a second time differs from the exact derivative $\frac{d\nu}{ds}(s) = \frac{\eta^3}{2\sqrt{s}}\varphi(s/s_{\max}) + \frac{\eta^3\sqrt{s} + \nu_0}{s_{\max}}\varphi'(s/s_{\max})$ whenever $\varphi \not\equiv 1$ or $\varphi' \not\equiv 0$ (whereas at $\varphi \equiv 1, \varphi' \equiv 0$, the two expressions coincide).
- **Verified counterexamples ([`TurbulentClosureAdjoint.lean`](Papers/arxiv_2312_01929/TurbulentClosureAdjoint.lean))**:
  - `les_perturbation_chain_rule_counterexample` proves at $\eta = \nu_0 = s_{\max} = 1$, $\varphi \equiv 2$, $\varphi' \equiv 0$, $g = g' = (1, 0)$ (for every $\nu_N \in \mathbb{R}$) that the true directional derivative `eddyFluxLinearized` (`hasDerivAt_eddyFluxVec`) differs from the printed expression `eddyViscosityDerivSPrinted`.
  - `lesAdjointOp1_printed_ne` constructs an explicit doubly $2\pi$-periodic smooth pair $\tilde{\omega}(t, y) = \sqrt{2}\cos(y_0)$, $\tilde{\omega}^*(t, y) = \cos(y_0)$ with $\eta = \nu_0 = s_{\max} = 1$, $\varphi \equiv 2$, and proves at $x = (\pi/4, 0)$ that `lesAdjointOp1Printed` differs pointwise from the true adjoint operator `lesAdjointOp1` (the printed divergence differs by $-2\sqrt{2}$, so the operator differs by $+2\sqrt{2} \neq 0$).
- **Sharp repair**: `eddyViscosityDerivS`, `eddyFluxLinearized`, `lesLinearOp1`, and `lesAdjointOp1` use the exact product-rule derivative (`hasDerivAt_eddyViscosity`, `hasDerivAt_eddyFluxVec`), under which `les_duality_pairing` and `les_adjoint_gradient_pairing` hold cleanly for all $C^1$ closures $\varphi$.

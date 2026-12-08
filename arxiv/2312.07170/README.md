# Formalization of `arXiv:2312.07170`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of:

> Mirco Ciallella, Stephane Clain, Elena Gaburro, Mario Ricchiuto,
> *Very high order treatment of embedded curved boundaries in compressible flows: ADER
> discontinuous Galerkin with a space-time Reconstruction for Off-site data*,
> arXiv:2312.07170 (2023).

## Scope

This formalization covers all analytical PDE models, calculus derivations, numerical-analysis
theorems, algebraic well-posedness results, and exact benchmark state proofs across Sections 2–6 of
the compiled preprint (`ms.tex`, dated 2023-12-12 per
`SOURCE_LICENSE.txt`; no separate arXiv version tag is recorded in
`SOURCE_LICENSE.txt`). All formalized theorems compile with zero `sorry`s under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

**Out of scope / not simulated:**
- Empirical CFD time-marching convergence experiments, numerical $L^2$ error tables (`Tables 1–7`),
  and density/limiter contour plots in Section 6;
- Procedural runtime solver algorithms (discrete Picard fixed-point iteration loops in Section 3.3
  and the *a posteriori* MOOD troubled-cell detector cited in Section 3.4);
- Narrative introduction and conclusions prose (Sections 1 and 7).

## Section-to-Module Map

| Paper Section / Equations | Module | Summary of Formalized Content |
|:--- |:--- |:--- |
| Sec. 2 (`\eqref{eq:euler0}`–`\eqref{eq:euler1}`), Sec. 3.2 (`\eqref{eq:constistencyDG}`, `\eqref{eq:rusanov flux}`), Sec. 4.1, Sec. 5.3.2 (`\eqref{eq:BergerFlux}`) | [`EulerModel.lean`](Papers/arxiv_2312_07170/EulerModel.lean) | 2D ideal-gas conservative/primitive states, EOS, fluxes, $4 \times 4$ normal Jacobian and hyperbolic eigenstructure, Rusanov flux, reflecting ghost states, Berger–Krivodonova wall flux, PDE predicates, and `airWitnessState`. |
| Sec. 3.1–3.2 (`\eqref{eq:basis psi}`, `\eqref{eq:DGweak semidiscrete 2}`) | [`SpatialDg.lean`](Papers/arxiv_2312_07170/SpatialDg.lean) | Simplicial triangulations, curved-boundary domain discrepancy (`unitDiamondDomain_ne_closedBall`), modal DG space, positive-definite spatial mass matrix, planar triangle Gauss–Green identity, and semi-discrete DG / $M = 0$ FV consistency. |
| Sec. 3.3 (`\eqref{eq:predictor0}`, `\eqref{eq:predictor2}`) | [`SpaceTimePredictor.lean`](Papers/arxiv_2312_07170/SpaceTimePredictor.lean) | Space-time Taylor modal basis dimension, linear independence, and span on `Module.polyFunSubmodule`, space-time $L^2$ Gram positive definiteness, temporal integration by parts, weak predictor consistency, and stiffness matrix invertibility (`IsUnit`) for $t_0 < t_1$. |
| Sec. 3.3 (`\eqref{eq:corrector2}`, `\eqref{eq:corrector2a}`), Sec. 3.4 (`\eqref{eqn.cfl}`), Sec. 4.2 & 5.1 | [`AderDg.lean`](Papers/arxiv_2312_07170/AderDg.lean) | Continuous and Gauss–Legendre ADER correctors, steady-state and modal-solution exactness, explicit DG CFL stability and $(2M+1)^d$ sub-cell FV equivalence, and curved-circle Robin ROD KKT unique solvability. |
| Sec. 4.2 (`\eqref{eq:slip1}`–`\eqref{eq:slipeqv}`), Sec. 5.3.1 | [`SlipWallCalculus.lean`](Papers/arxiv_2312_07170/SlipWallCalculus.lean) | Signed-distance frame calculus, Frenet–Serret curvature identity $k = -\mathrm{div}\,\mathbf{n}$, nonconservative Euler momentum reduction, equivalence of curved slip-wall conditions, conservative-to-slip diffeomorphism, and circular witnesses. |
| Sec. 5.1–5.2 (`\eqref{eq:systemLSconstrained}`, `\eqref{eq:systemLSconstrained2}`), Sec. 5.3.1 (`\eqref{eq:proj}`, `\eqref{eq:slipvariables}`), Sec. 6 (`9 × 9`, `14 × 14`) | [`RodReconstruction.lean`](Papers/arxiv_2312_07170/RodReconstruction.lean) | Spatial monomial basis and inverse-distance weights, spatial weighted least squares and Robin KKT saddle-point theory (plus squared-weight discrepancy counterexample/repair), space-time Schur projection and mode/constraint reduction, space-time $L^2$-projection, and concrete $P_1$ witness. |
| Sec. 6.1–6.3 (`\label{test:manuf}`, `\eqref{eq:vortex2D rho}`, `\eqref{eq:vortex2D u p}`) | [`Benchmarks.lean`](Papers/arxiv_2312_07170/Benchmarks.lean) | Manufactured inhomogeneous steady solution and three-lobed boundary curve, isentropic supersonic vortex (disproof of the $(\gamma + 1)/2$ formula and adjusted formulation for $(\gamma - 1)/2$), and Rankine–Hugoniot normal-shock jump and entropy increase. |
| Root module | [`Papers/arxiv_2312_07170/`](Papers/arxiv_2312_07170/) | Re-exports all seven modules above. |

## Verification

Build the entire formalization from the repository root with:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2312_07170'
```

Two compiled-TeX formula discrepancies uncovered during formalization—along with their Lean 4
counterexamples and amended theorems—are recorded in `## Formalization Notes`.

## Formalization Notes

Recorded from formalizing the compiled source `ms.tex`
(`arXiv:2312.07170`, dated 2023-12-12 per `SOURCE_LICENSE.txt`).

1. **Section 5.1 (`ms.tex`, lines 832 and 877 vs. lines 843–845 and 889): placement of quadrature weights inside the least-squares objective**
   - **Note**: In the minimization objective $\hat{\mathcal{J}}(\eta)$ (line 832) and the
     Lagrangian $\mathcal{L}(\eta, \lambda)$ (line 877), the weights $w_q$ are written inside the
     square as $\frac{1}{2} \sum_q [w_q \mathcal{P}_M(\mathbf{x}_q - \mathbf{m})\eta -
     w_q \bar{\mathcal{U}}_q]^2$, whereas the unconstrained normal system $\mathcal{A}\eta = b$
     (lines 843–845) and the first-order optimality condition $\nabla_\eta \mathcal{L} =
     \mathcal{A}\eta - b + \mathcal{C}^T\lambda = 0$ (line 889) use linear weights $w_q$ inside
     $\mathcal{A} = \sum_q w_q \mathcal{P}_M^T \mathcal{P}_M$ and $b = \sum_q w_q
     \mathcal{P}_M^T \bar{\mathcal{U}}_q$. Minimizing the printed functional corresponds instead
     to squared weights $w_q^2$ in $\mathcal{A}$ and $b$.
   - **Lean counterexample**: In [`RodReconstruction.lean`](Papers/arxiv_2312_07170/RodReconstruction.lean),
     `Papers.arxiv_2312_07170.exists_spatialRodCostPaperSq_counterexample` exhibits a concrete $M = 0$
     ($N = 1$), $Q = 2$ stencil with inverse-distance weights $w_0 = \mathrm{rodWeight}(0, 1, 1)
     = 1$, $w_1 = \mathrm{rodWeight}(1, 1, 1) = 1/2$, design matrix $P = [1, 1]^T$, and data
     $\bar{U} = [0, 1]^T$ where the unique linear-weight normal solution $\eta_A = [1/3]$ gives
     strictly larger printed cost than $\eta_{\mathrm{sq}} = [1/5]$.
   - **Amended statements**: `Papers.arxiv_2312_07170.isMin_spatialRodCost_iff_normal_mulVec` proves
     equivalence between linear-weight normal equations (`spatialRodNormalMatrix P w *ᵥ η =
     spatialRodRhs P w uBar`) and the objective $\frac{1}{2}\sum_q w_q (P_M(\mathbf{x}_q -
     \mathbf{m})\eta - \bar{U}_q)^2$; symmetrically,
     `Papers.arxiv_2312_07170.isMin_spatialRodCostPaperSq_iff_sq_weights` proves equivalence between
     minimizing the printed squared-weight functional `spatialRodCostPaperSq` and solving the
     normal system with weights $w_q^2$.

2. **Section 6.2 (`ms.tex`, `\eqref{eq:vortex2D rho}`, line 1306): sign of $(\gamma \pm 1)$ in the isentropic supersonic vortex density**
   - **Note**: Equation `\eqref{eq:vortex2D rho}` prints the exact vortex density as
     $$\rho = \rho_i \left(1 + \frac{\gamma + 1}{2} M_i^2 \left(1 - \left(\frac{r_i}{r}\right)^2\right)\right)^{\frac{1}{\gamma - 1}}$$
     with $\frac{\gamma + 1}{2}$ instead of the isentropic Bernoulli factor
     $\frac{\gamma - 1}{2}$. For $\gamma > 1$, the printed prefactor makes the radial pressure
     gradient $\frac{dp}{dr}$ equal to $\frac{\gamma + 1}{\gamma - 1}$ times the required
     centrifugal term $\rho \|\mathbf{u}\|^2 / r$ rather than $1$.
   - **Lean counterexample**: In [`Benchmarks.lean`](Papers/arxiv_2312_07170/Benchmarks.lean),
     `Papers.arxiv_2312_07170.hasDerivAt_vortexDensityPaper_pressure_eq` computes the exact radial
     pressure derivative of `vortexDensityPaper`, and
     `Papers.arxiv_2312_07170.not_satisfiesSteadyEuler2DAt_vortexStatePaper` proves that under the
     benchmark parameters ($\gamma = 7/5$, $\rho_i = 1$, $M_i = 9/4$, $r_i = 1$, $c_i = 1$),
     `vortexStatePaper` fails to satisfy `SatisfiesSteadyEuler2DAt` at the interior annulus point
     $x_0 = (6/5, 0)$ ($1 < \|x_0\| < 1.384$).
   - **Amended statements**: Replacing $\frac{\gamma + 1}{2}$ by $\frac{\gamma - 1}{2}$ in
     `Papers.arxiv_2312_07170.vortexDensity` and `Papers.arxiv_2312_07170.vortexState` restores physical
     admissibility (`isPhysical_vortexState`), constant entropy $S = 1/\gamma$ (`entropy_vortexState`),
     constant total enthalpy (`totalEnthalpy_vortexState`), irrotationality
     (`vorticity2D_vortexState`), exact satisfaction of the homogeneous steady 2D Euler PDE on
     $r_i \le \|x\|$ (`satisfiesSteadyEuler2DAt_vortexState`), and all four curved slip-wall
     conditions `\eqref{eq:slipeqv}` on concentric circles $R \ge r_i$
     (`vortexState_slipWall_on_circle`, `vortexBenchmarkState_slipWall_outerCircle`).

## Source & Attribution

- **Title**: *Very high order treatment of embedded curved boundaries in compressible flows: ADER discontinuous Galerkin with a space-time Reconstruction for Off-site data*
- **Author(s)**: Mirco Ciallella, Stephane Clain, Elena Gaburro, Mario Ricchiuto
- **Copyright**: Copyright © 2023 Mirco Ciallella, Stephane Clain, Elena Gaburro, Mario Ricchiuto (retained under CC BY 4.0).
- **Source**: [https://arxiv.org/abs/2312.07170](https://arxiv.org/abs/2312.07170) (`arXiv:2312.07170v1`, 2023-12-12; `arXiv math.NA (2023)`; LaTeX source `ms.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (**CC BY 4.0**), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules ([`Papers/arxiv_2312_07170/`](Papers/arxiv_2312_07170/) and all submodules under `Papers/arxiv_2312_07170/`) together with [`README.md`](README.md) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

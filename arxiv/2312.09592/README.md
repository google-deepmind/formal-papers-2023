# Efficient Time Discretization for Exploring Spatial Superconvergence of Discontinuous Galerkin Methods

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Xiaozhou Li, *"Efficient Time Discretization for Exploring Spatial Superconvergence of Discontinuous Galerkin Methods"*, `arXiv:2312.09592v2` (2023), in `namespace Papers.arxiv_2312_09592`.

## Formalization Notes

Source: Xiaozhou Li, *"Efficient Time Discretization for Exploring Spatial Superconvergence of Discontinuous Galerkin Methods"*, `arXiv:2312.09592v2` (`TimeDG_PP2023.tex`).

### 1. Initial-Node Quadrature Term in Algorithm 2 and Theorem 4.2

- **Compiled location**: `TimeDG_PP2023.tex` (`arXiv:2312.09592v2`), Section 4.2, Algorithm 2 (Explicit SDC Scheme, $ExSDC_p^K$), line 479, together with Theorem 4.2, lines 492–494.
- **Statement in source**: On $[t_n, t_{n+1}]$ with right Gauss–Radau nodes $t_n < t_{n,0} < t_{n,1} < \dots < t_{n,p} = t_{n+1}$ (line 463), line 479 of Algorithm 2 initializes each correction sweep at the first right Gauss–Radau node $t_{n,0}$ by setting
  $$u_{n,0}^{k+1} = u_n,$$
  whereas Algorithm 1 (Explicit SDG Scheme, $ExSDG_p^K$, line 371) includes the integral over $[t_n, t_{n,0}]$ via $\frac{\Delta t_n}{2}\sum_{j=0}^p \tilde{L}_{0,j} \omega_j f(t_{n,j}, u_{n,j}^k)$. (Standard spectral deferred correction formulations on Lobatto nodes have $t_{n,0} = t_n$, where $u_{n,0}^{k+1} = u_n$ is exact; on right Gauss–Radau nodes, $t_{n,0} - t_n = \Delta t_n \, \tau_0 > 0$.)
- **Counterexample under standing assumptions**: On the smooth scalar autonomous ODE $u'(t) = 1$, $u(0) = 0$ on $[0, T]$ (`EuclideanSpace ℝ (Fin 1)`), the literal update `printedExSDCSweep` (`u_{n,0}^{k+1} = u_n`) produces global error
  $$\|u_N - u(T)\| = T \, \tau_0 > 0$$
  for every polynomial degree $p \ge 0$, sweep count $K \ge 1$, and step count $N \ge 1$, independent of $\Delta t = T / N$ (`Papers.arxiv_2312_09592.printedExSDC_const_velocity_error_eq`), and therefore does not achieve order $\min\{2p+1, K+1\}$ at $(p, K) = (1, 2)$ (`Papers.arxiv_2312_09592.not_printedExSDC_order_min` in `Papers/arxiv-2312.09592/TimeDiscretization/Schemes.lean`).
- **Formalization**: Including the initial-subinterval Lagrange quadrature contribution
  $$u_{n,0}^{k+1} = u_n + \frac{\Delta t_n}{2} \sum_{j=0}^p S_{0,j} f(t_{n,j}, u_{n,j}^k), \qquad S_{0,j} = \frac{2}{\Delta t_n}\int_{t_n}^{t_{n,0}} \ell_j(t)\,dt = \int_{-1}^{\xi_0} \ell_j(s)\,ds$$
  (`sdcInitWeight`, `exSDCSweep`, `exSDCTrajectory`) restores the right Gauss–Radau collocation fixed point (`exSDCSweep_eq_self_iff_radauCollocation`), matches $\tilde{L}_{0,j} \omega_j$ (`sdcInitWeight_eq_sdgMatrixLWave_zero_mul_radauRefWeight`), and satisfies the $\min\{2p+1, K+1\}$-order global error bound of Theorem 4.2 (`exSDC_global_error_le` in `Papers/arxiv-2312.09592/TimeDiscretization/Convergence.lean`).

### 2. Omitted Forcing Term in Equation (5.2) (Section 5.2)

- **Compiled location**: `TimeDG_PP2023.tex` (`arXiv:2312.09592v2`), Section 5.2, Equation (5.2), lines 684–688.
- **Statement in source**: Line 684 displays the homogeneous conservation law $u_t + (a u)_x = 0$ on $[0, 1] \times [0, T]$, while the immediately following sentence on line 688 specifies $a(x, t) = 2 + \sin(2\pi(x + t))$ and states that *"the right-side term $f(x, t)$ is chosen to make the exact solution be $u(x, t) = \sin(2\pi(x - t))$"*.
- **Counterexample to literal homogeneous display**: For $a(x, t) = 2 + \sin(2\pi(x + t))$ and $u(x, t) = \sin(2\pi(x - t))$, evaluating the left-hand side at $(x, t) = (0, 0) \in [0, 1] \times [0, T]$ gives $u_t(0, 0) + (a u)_x(0, 0) = 2\pi \neq 0$, so $u$ does not satisfy the literal homogeneous equation $u_t + (a u)_x = 0$ (`Papers.arxiv_2312_09592.not_varAdvectionExact_homogeneous_pde` in `Papers/arxiv-2312.09592/TimeDiscretization/SpaceTime.lean`).
- **Formalization**: Formalized with the explicit manufactured source term $f(x, t) = u_t(x, t) + (a u)_x(x, t)$ (`varAdvectionForcing`), proving its closed-form trigonometric expression and exact satisfaction of $u_t + (a u)_x = f$ with $u(x, 0) = \sin(2\pi x)$ (`Papers.arxiv_2312_09592.varAdvectionExact_satisfies_forced_pde`).

## Source & Attribution

- **Title**: *Efficient Time Discretization for Exploring Spatial Superconvergence of Discontinuous Galerkin Methods*
- **Author(s)**: Xiaozhou Li
- **Copyright**: Copyright © 2023 Xiaozhou Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09592 (`arXiv:2312.09592v2`); arXiv math.NA (submitted 2023-12-15)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All declarations in `Papers/arxiv_2312_09592/` and `Papers/arxiv-2312.09592/` are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero open-conjecture hypotheses:

- **Spatial DG discretization, SIAC post-processing & Theorem 3.1**: Full formalization of the uniform-mesh piecewise polynomial DG space $V_h$, Lax–Friedrichs flux, Shu–Osher TVD-RK3 and classical RK4 schemes, accuracy-matched step-size restriction $\Delta t_{\mathrm{acc}} = O(\Delta x^{(2p+1)/3})$, central B-spline and SIAC convolution kernels, polynomial reproduction up to degree $2p$, and the Cockburn–Luskin–Shu–Süli $O(h^{2p+1})$ $L^2([a, b])$ superconvergence theorem (`linearAdvection_postProcessed_l2_error_le`).
- **Temporal `ExSDG` & `ExSDC` schemes, Theorems 4.1–4.2, Remarks 4.1–4.4 & Adaptive Indicator**: Full formalization of the temporal DG weak formulation on right Legendre–Gauss–Radau nodes, the weak-form defect derivation of Algorithm 1 (`ExSDG`), the implicit SDG sweep characterization (Remark 4.1), endpoint superconvergence $O(\Delta t^{2p+2})$ on right Gauss–Radau nodes together with Remark 4.2 order-reduction barriers (`lobattoCollocation_exact_order_two_mul`, `uniformCollocation_not_superconvergent_two_mul_add_one`: exact global order $2p$ on Gauss–Lobatto nodes for all $p \ge 1$, strict order reduction below $2p+1$ on uniform nodes for all $p \ge 1$, exact order $p+1$ on odd-degree benchmarks $p = 1, 3$, and parity-cancelled exact order $p+2 = 4 < 2p+1 = 5$ on Simpson uniform nodes $p = 2$), Algorithm 2 (`ExSDC`) with both a counterexample to the literal unshifted line-479 initial-node assignment and the repaired initial-subinterval quadrature rule (documented in `## Formalization Notes`), global $\min\{2p+1, K+1\}$-order convergence on $\mathbb{R}^{n_s}$ without global Lipschitz assumptions (`exSDG_global_error_le`, `exSDC_global_error_le`), per-step evaluation-count parity (Remarks 4.3 & 5.1), and asymptotic bounds for the iteration-stopping indicator $|u_{n,p}^K - u_{n,p}^{K-1}| < \varepsilon$.
- **Coupled Space-Time Superconvergence & Section 5 Benchmarks**: End-to-end $O(h^{2p+1} + \Delta t^{2p+1})$ $L^2$ error bounds for SIAC post-processed `ExSDG` and `ExSDC` DG trajectories (`exSDGDG_postProcessed_total_error_le`, `exSDCDG_postProcessed_total_error_le`, `linearBenchmark_postProcessed_total_error_le`), exact forcing evaluation and homogeneous-PDE disproof for the Section 5.2 variable-coefficient benchmark (`varAdvectionExact_satisfies_forced_pde`, `not_varAdvectionExact_homogeneous_pde`), and the smooth $2\pi$-periodic pre-shock classical solution, conservation-law equivalence, and characteristic injectivity on $[0, 1/2]$ (versus post-shock characteristic crossing for $t > 1$) for the Section 5.3 inviscid Burgers benchmark (`burgersBenchmark_sin_classicalSolution`, `burgersBenchmark_isClassicalConservationSolution_iff`, `burgers_sin_characteristics_strictMono`). Empirical floating-point error tables, timing tables, and figure plots in Sections 3 and 5 are numerical experiments rather than mathematical theorems; as noted in Section 5.3 of `arXiv:2312.09592v2` (line 806), theoretical $O(h^{2p+1})$ SIAC superconvergence for nonlinear conservation laws is stated in the paper as open ongoing work and is accordingly not claimed.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_09592/` | Top-level umbrella re-exporting all modules of the formalization. |
| `Papers/arxiv-2312.09592/DiscontinuousGalerkin.lean` | Section 2 umbrella (`Spaces`, `SpatialRK`). |
| `Papers/arxiv-2312.09592/DiscontinuousGalerkin/Spaces.lean` | Scalar conservation laws, uniform meshes, $V_h$, periodic DG spaces, traces, and orthonormal modal coordinates (`dgModalEquiv`). |
| `Papers/arxiv-2312.09592/DiscontinuousGalerkin/SpatialRK.lean` | Lax–Friedrichs flux, DG weak form, modal operator `dgSpatialOp`, TVD-RK3, RK4, and CFL vs accuracy step scaling. |
| `Papers/arxiv-2312.09592/BSplineKernel.lean` | Section 3 SIAC kernel umbrella and polynomial reproduction / Taylor remainder bounds. |
| `Papers/arxiv-2312.09592/BSplineKernel/CentralBSpline.lean` | Central B-spline recursion (`centralBSpline`) and iterated convolution (`iterConvBSpline`) equivalence. |
| `Papers/arxiv-2312.09592/BSplineKernel/DividedDiff.lean` | Central, forward, and backward divided differences and Peano B-spline derivative duality. |
| `Papers/arxiv-2312.09592/BSplineKernel/SIAC.lean` | Shifted B-spline moment matrix invertibility (`isUnit_siacMomentMatrix`), `siacCoeff`, `siacKernel`, and `postProcess`. |
| `Papers/arxiv-2312.09592/Superconvergence.lean` | Section 3 spatial superconvergence umbrella. |
| `Papers/arxiv-2312.09592/Superconvergence/Projection.lean` | Elementwise $L^2$ projection, polynomial Markov/trace bounds, and semi-discrete DG ODE existence and uniqueness. |
| `Papers/arxiv-2312.09592/Superconvergence/GaussRadau.lean` | Upwind Gauss–Radau projection (`dgGaussRadauProj`) and spatial DG form orthogonality. |
| `Papers/arxiv-2312.09592/Superconvergence/SemiDiscreteError.lean` | Standard $O(h^{p+1})$ semi-discrete DG $L^2$ error estimate (`linearAdvection_dg_l2_error_le`). |
| `Papers/arxiv-2312.09592/Superconvergence/InterfaceTraces.lean` | $O(h^{p+1/2})$ cumulative squared interface jump estimate (`linearAdvection_dg_traces_sq_le`). |
| `Papers/arxiv-2312.09592/Superconvergence/NegativeNorm.lean` | Divided-difference commutativity and $O(h^{2p+1})$ negative-order dual error bound (`abs_integral_linearAdvection_dg_error_mul_le`). |
| `Papers/arxiv-2312.09592/Superconvergence/PostProcessing.lean` | Theorem 3.1 (`linearAdvection_postProcessed_l2_error_le`) and Section 3.1 benchmark (`sinAdvection_postProcessed_l2_error_le`). |
| `Papers/arxiv-2312.09592/RadauSuperconvergence.lean` | Right Gauss–Radau nodal matrices $L, L_\Delta, \tilde{L}$, $O(\Delta t^{2p+2})$ local collocation superconvergence, and Banach-space upper bounds for Lobatto/uniform nodes. |
| `Papers/arxiv-2312.09592/TimeDiscretization.lean` | Sections 4–5 time-discretization and benchmark umbrella. |
| `Papers/arxiv-2312.09592/TimeDiscretization/Schemes.lean` | Temporal DG weak form, defect derivation, `ExSDG`, `ExSDC`, fixed-point characterizations, and Algorithm 2 line-479 counterexample. |
| `Papers/arxiv-2312.09592/TimeDiscretization/NodeComparison.lean` | Remark 4.2 degree-$2p$ quadrature non-exactness, exact monomial collocation errors, and order-reduction barriers for Gauss–Lobatto and uniform nodes. |
| `Papers/arxiv-2312.09592/TimeDiscretization/StageAnalysis.lean` | Unified sweep recurrence (`genSweep`), local stage order $\min\{2p+1, K+1\}$, and endpoint quadrature superconvergence. |
| `Papers/arxiv-2312.09592/TimeDiscretization/Convergence.lean` | Global $\min\{2p+1, K+1\}$-order convergence on $\mathbb{R}^{n_s}$ (`exSDG_global_error_le`, `exSDC_global_error_le`). |
| `Papers/arxiv-2312.09592/TimeDiscretization/Adaptive.lean` | Adaptive stopping indicator (`satisfiesAdaptiveStopping`) and asymptotic step-size existence bounds. |
| `Papers/arxiv-2312.09592/TimeDiscretization/SpaceTime.lean` | Remark 4.1, per-step cost parity, coupled $O(h^{2p+1} + \Delta t^{2p+1})$ post-processed convergence, and Section 5 benchmarks (`burgersBenchmark_sin_classicalSolution`). |

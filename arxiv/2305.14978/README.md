# `arxiv-2305.14978` — Probabilistic Exponential Integrators

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) of:

> Nathanael Bosch, Philipp Hennig, and Filip Tronarp, *"Probabilistic Exponential Integrators"*,
> `arXiv:2305.14978v2` (`paper.tex` and
> `appendix.tex`).

## Scope

- Formalizes all mathematical definitions, constructions, intermediate lemmas, propositions, proofs,
  Rosenbrock extensions, and discretized differential-equation models from Sections 2–4 and
  Appendices A–D of `arXiv:2305.14978v2`. Empirical runtime/error benchmark plots in Section 4
  (Figures 1–5) are outside mathematical theorem scope; the underlying IVPs and finite-difference
  semi-linear ODE systems in Section 4 and Appendix D are formalized in full.

## Mathematical Overview

For semi-linear initial value problems $\dot{y}(t) = L y(t) + N(y(t), t)$ on $\mathbb{R}^d$,
probabilistic exponential integrators place a $q$-times integrated Ornstein–Uhlenbeck process
($\mathrm{IOUP}$) prior with rate matrix $L$ on the derivative-jet state
$Y(t) = [Y^{(0)}(t), \dots, Y^{(q)}(t)] \in \mathbb{R}^{d(q+1)}$, coupled with a noiseless Dirac
observation model $\mathcal{I}[Y](t_n) = E_1 Y(t_n) - f(E_0 Y(t_n), t_n) = 0$ and extended Kalman
filtering with spatial linearization $F_y = L$ (`EKL`).

Key results formalized across the four modules:
1. **Exact linear-ODE mean trajectories (`Remark 1`)**:
   `ioupMeanZero_solves_linear_ode_iff` proves that the zeroth-block $\mathrm{IOUP}$ mean
   trajectory $\mu^{(0)}(t) = E_0 \exp(t A_{\mathrm{IOUP}(d, q)}) \mu_0$ solves
   $\dot{\mu}^{(0)}(t) = L \mu^{(0)}(t)$ everywhere if and only if
   $\mu_0 = [y_0, L y_0, \dots, L^q y_0]$.
2. **Block structure of the $\mathrm{IOUP}$ transition matrix (`Proposition 2`)**:
   `ltiTransition_ioupDrift_eq_fromBlocks`, `ioupPhi12_eq_vanLoan_matrix_integral`, and
   `ioupPhi12_block_eq_vanLoan_integral` establish the $2 \times 2$ block decomposition of
   $\Phi(h) = \exp(h A_{\mathrm{IOUP}(d, q)})$ into $\exp(h A_{\mathrm{IWP}(d, q-1)})$,
   $\Phi_{12}(h) = [h^{q-r} \varphi_{q-r}(h L)]_{r=0}^{q-1}$, and $\exp(h L)$, together with Van
   Loan's matrix-level and block-level integral representations.
3. **Quadrature-QR covariance square-roots (`Section 3.2`)**:
   `isCovSqrt_quadCovApprox_of_qr`, `exists_quadCovApprox_qr_sqrt`, and
   `exists_ioup_gaussLegendre_qr_sqrt` prove that QR factorization of the stacked weighted
   square-root factors on scaled $q$-node Gauss–Legendre quadrature rules produces an upper-trapezoidal
   factor $R$ with nonnegative diagonal whose transpose $R^\top$ satisfies
   $R^\top R = \widehat{Q}(h)$ and $\widehat{Q}(h) \succeq 0$.
4. **Equivalence to the PEC exponential trapezoidal rule (`Proposition 3`)**:
   `peiEklFilterRun_mean_zero_eq_expTrapPec_of_kappa` (for arbitrary nonzero diffusion scale
   $\kappa \ne 0$) and `peiEklFilterRun_mean_zero_eq_expTrapPec` (for unit diffusion $\kappa = 1$)
   prove by induction that on an equidistant grid with $q = 1$ and `EKL` linearization, the
   filtered position mean $E_0 \mu_n$ coincides identically at every step $n \in \mathbb{N}$ with
   the classic exponential trapezoidal rule in predict-evaluate-correct mode with exponential Euler
   predictor.
5. **$A$-stability and $L$-stability (`Proposition 4`)**:
   `pei_dahlquist_scalar_test_step`, `pei_dahlquist_complex_test_step`, `isAStable_peiStabilityFunction`,
   `isLStable_peiStabilityFunction`, and `pei_is_lStable` prove that the probabilistic exponential
   integrator solves both real and complex scalar Dahlquist test equations $\dot{y} = \lambda y$ with
   stability function $R(z) = \exp(z)$, which is both $A$-stable ($\|R(z)\| < 1$ on $\mathrm{Re}(z) < 0$)
   and $L$-stable ($R(z) \to 0$ as $\mathrm{Re}(z) \to -\infty$).
6. **Probabilistic exponential Rosenbrock methods and ODE benchmarks (`Section 3.6`, `Section 4`,
   `Appendix D`)**:
   `peiRosenbrockStep`, `fderiv_rosenbrockRemainder_self_eq_zero`,
   `peiRosenbrockStep_eq_peiStep_of_affine`, `exists_peiRosenbrockEk1_step_witness`, and exact
   semi-linear discretizations for the logistic ODE, zero-Dirichlet Burgers' equation, and
   zero-Neumann reaction-diffusion model.

## Module Structure

- [`Papers/arxiv_2305_14978/`](Papers/arxiv_2305_14978/): Top-level umbrella re-exporting all
  submodules.
- [`Papers/arxiv_2305_14978/GaussMarkovFilter.lean`](Papers/arxiv_2305_14978/GaussMarkovFilter.lean): Selection matrices
  $E_r$, $q$-times integrated Wiener process ($\mathrm{IWP}$) drift/diffusion and exact nilpotent
  matrix exponential, LTI SDE transition matrices and multivariate Gaussian Markov kernels, ODE
  information operator $\mathcal{I}$, extended Kalman filter prediction, linearization (`EK0`,
  `EK1`, `DiagonalEK1`), noiseless update and Joseph/quadratic covariance algebra, Rauch–Tung–Striebel
  backward smoother, and rectangular covariance square-roots.
- [`Papers/arxiv_2305_14978/IOUPTransition.lean`](Papers/arxiv_2305_14978/IOUPTransition.lean): Semilinear vector fields,
  entrywise matrix $\varphi$-integrals and equivalence to `NumericalAnalysis.phiSeries`, matrix
  $\varphi$-recurrences and derivative/integral identities, variation-of-constants $\varphi$-series,
  $\mathrm{IOUP}$ drift/diffusion and exact linear-ODE mean theorem, $\mathrm{IOUP}$ transition
  matrix block structure and Van Loan integral representations, upper-trapezoidal quadrature-QR
  covariance square-roots with scaled Gauss–Legendre rules, and the `EKL` probabilistic exponential
  integrator.
- [`Papers/arxiv_2305_14978/EquivalenceAndStability.lean`](Papers/arxiv_2305_14978/EquivalenceAndStability.lean): Classic
  exponential Euler and PEC exponential trapezoidal schemes, $q = 1$ $\mathrm{IOUP}$ transition
  and covariance identities (`prop:QH`, `prop:HQH`, `prob:HSigmapH`), inductive proof of mean
  equivalence for arbitrary nonzero diffusion $\kappa \ne 0$ and unit diffusion
  (`prop:exp-trapezoidal`), real and complex Dahlquist linear test-equation exactness, and $A$- and
  $L$-stability (`prop:l-stability`).
- [`Papers/arxiv_2305_14978/RosenbrockAndModels.lean`](Papers/arxiv_2305_14978/RosenbrockAndModels.lean): Probabilistic
  exponential Rosenbrock step and multi-step recursion (`sec:rosenbrock`), remainder derivative
  vanishing at the linearization point, affine reduction, non-degenerate `EK1` step witness, and the
  logistic, Burgers', and reaction-diffusion ODE models (`sec:experiments`, `appendix:experiments`).

## Upstream Libraries Reused

Built directly on canonical carriers (`Fin n → ℝ`, `Matrix`, `EuclideanSpace ℝ σ`,
`MeasureTheory.Measure`, `ProbabilityTheory.Kernel`, `ℂ`) and shared definitions and theorems from
`Mathlib`, `TauCeti`, and `PaperLib`:
- `PaperLib.NumericalAnalysis.TimeIntegration.ExponentialIntegrator.AugmentedMatrix` and
  `PhiSeries` (`NumericalAnalysis.phiSeries`, `NumericalAnalysis.augmentedBlockMatrix`,
  `NumericalAnalysis.extractBlock`, `NumericalAnalysis.isSemilinearMatrixODESolution_iff_duhamel`).
- `PaperLib.Probability.Filtering.KalmanRecursion` (`ProbabilityTheory.kalmanInnovCov`,
  `ProbabilityTheory.kalmanFilterGain`, `ProbabilityTheory.kalmanMeasUpdateCov`,
  `ProbabilityTheory.joseph_completion_of_squares_of_isUnit`).
- `PaperLib.NumericalAnalysis.LinearAlgebra.Householder` (`Matrix.exists_qr_factorization`,
  `Matrix.IsUnitaryCols`, `Matrix.IsUpperTrapezoidal`).
- `PaperLib.NumericalAnalysis.Quadrature.GaussLegendreLobatto`
  (`Quadrature.gaussLegendreUnitRule`, `Quadrature.isPositive_gaussLegendreUnitRule`).
- `PaperLib.NumericalAnalysis.TimeIntegration.DeferredCorrection`
  (`Dahlquist.IsAStableAmplification`).
- `PaperLib.Analysis.ODE.RosenbrockLinearization` (`ODE.rosenbrockJacobian`,
  `ODE.rosenbrockRemainder`, `ODE.fderiv_rosenbrockRemainder_self`).
- `PaperLib.NumericalAnalysis.FiniteDifference.DirichletLaplacian`
  (`Matrix.dirichletLaplacian1D`, `Matrix.isSymm_dirichletLaplacian1D`,
  `Matrix.posDef_dirichletLaplacian1D`).

## Formalization Notes

Source: `paper.tex` and `appendix.tex`
(*"Probabilistic Exponential Integrators"*, Nathanael Bosch, Philipp Hennig, and Filip Tronarp,
`arXiv:2305.14978v2`).

None.

## Source & Attribution

- **Title**: *Probabilistic Exponential Integrators*
- **Author(s)**: Nathanael Bosch, Philipp Hennig, Filip Tronarp
- **Copyright**: Copyright © 2023 Nathanael Bosch, Philipp Hennig, Filip Tronarp (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14978 (`arXiv:2305.14978v2`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

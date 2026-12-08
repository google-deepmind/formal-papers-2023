# Wigner Transport in Linear Electromagnetic Fields (`arXiv:2310.08376v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *Wigner transport in linear electromagnetic fields* by Clemens
Etl, Mauro Ballicchia, Mihail Nedjalkov, and Josef Weinbub (`arXiv:2310.08376v2`,
DOI: `10.1088/1751-8121/ad29a8`).

## Source & Attribution

- **Title**: *Wigner transport in linear electromagnetic fields*
- **Author(s)**: Clemens Etl, Mauro Ballicchia, Mihail Nedjalkov, and Josef Weinbub
- **Copyright**: Copyright © 2023 Clemens Etl, Mauro Ballicchia, Mihail Nedjalkov, and Josef
  Weinbub (retained under CC BY 4.0).
- **Source**: `https://arxiv.org/abs/2310.08376` (`arXiv:2310.08376v2`;
  DOI: `https://doi.org/10.1088/1751-8121/ad29a8`; categories `quant-ph`, `math-ph`, `math.MP`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (`https://creativecommons.org/licenses/by/4.0/`, legal code:
  `https://creativecommons.org/licenses/by/4.0/legalcode`)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see `https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2310_08376/` and
  `Papers/arxiv_2310_08376/*.lean`) and the companion [Formalization Notes](#formalization-notes)
  section are an AI-generated mathematical formalization adapted from the source preprint
  `arXiv:2310.08376v2`. No endorsement by or affiliation with the original authors or copyright
  holders is implied.

## Scope

All compiled mathematical definitions, equations, lemmas, algorithms, and theorems in
`paper.tex` (`arXiv:2310.08376v2`, compiled body lines 1–1110) are formalized and proved with zero
`sorry`s using standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All declarations live strictly inside `namespace Papers.arxiv_2310_08376`. Every analytical claim
in Section 4 (exponential weight growth, active-path count explosion, short-time asymptotic
dominance, alternating-sign cancellation, and Markovian time-splitting uniqueness) is formalized
alongside non-degenerate joint witnesses for the linear Wigner PDE, the finite-difference Wigner
PDE, and `linearLorentzPhaseFlow`.

## Module Structure & Source Correspondence

| Module | Paper Section(s) | Key Content |
| :--- | :--- | :--- |
| [`Defs`](Papers/arxiv_2310_08376/Defs.lean) | Sections 1–2.2, Appendix A | Density matrix (`pureStateDensityMatrix`), Weyl and Weyl–Stratonovich transforms (`weylTransform`, `weylStratonovichTransform`, Eqs. (1)–(3)), spatial gradient/curl and gauge transformations (`electricField`, `magneticField`, `kineticMomentum`), 2D linear EM fields and Lorentz force (`linearMagneticField3D`, `linearElectricField3D`, `linearLorentzForce2D`, `linearPlanarHamiltonian`), `deriv`-based Liouville and quantum magnetic operators (`liouvilleOperator`, `quantumMagneticOperator`, `IsLinearWignerPDESolutionOn` with `m ≠ 0`, Eq. (4)), backward/forward Newtonian trajectories and flows (`IsBackwardNewtonianTrajectory`, `IsForwardNewtonianTrajectory`, `NewtonianPhaseFlow`, `IsVolumePreservingFlow`, Eqs. (5)–(8)), damped integral RHS (`dampedWignerIntegralRHS`, Eq. (9)), and 15-point central-difference stencil (`wignerDampingGamma`, Eq. (10); `wignerStencilAlpha`, `IsFiniteDiffWignerPDESolutionOn` with `m ≠ 0, ΔP ≠ 0, ΔX ≠ 0`). |
| [`WignerTransport`](Papers/arxiv_2310_08376/WignerTransport.lean) | Sections 1–2.2.1 | Hermitian density matrix properties, genuine `C²` gauge invariance of `electricField` and `magneticField`, Wannier–Stark vs. Houston gauge equivalence (`gaugeTransform_wannierStark_eq_houston`), kinetic-momentum and Weyl–Stratonovich gauge invariance (`weylStratonovichTransform_gauge_invariant`), zero-vector-potential reduction, large-coherence-length momentum grid convergence (`tendsto_coherenceMomentumStep_atTop`), 2D linear-field potentials and momentum-divergence incompressibility (`momentumDivergence_linearLorentzForce2D_eq_zero`), characteristic ODE reduction (`hasDerivAt_along_backwardNewtonianTrajectory`, `characteristic_dampedIntegralForm_eq`, `isLinearWignerPDESolutionOn_hamiltonian`, `linearField_characteristic_dampedIntegralForm_witness`, Eq. (9)), `t₀`-derivative cancellation (`deriv_dampedIntegralRHS_t0_eq_zero`), and the classical limit `B₁ = 0, γ = 0` (`dampedIntegralForm_of_B1_zero_gamma_zero`). |
| [`LorentzFlow`](Papers/arxiv_2310_08376/LorentzFlow.lean) | Section 2.1 | Constant-force phase flow (`constantForcePhaseFlow`, `isVolumePreservingFlow_constantForcePhaseFlow`) and global 2D linear electromagnetic Lorentz phase flow (`linearLorentzPhaseFlow`, `continuous_linearLorentzPhaseFlow_uncurry`, `eq_linearLorentzPhaseFlow_of_isBackwardNewtonianTrajectory`, `eq_linearLorentzPhaseFlow_of_isForwardNewtonianTrajectory`, `isVolumePreservingFlow_linearLorentzPhaseFlow`, Eqs. (5)–(8)) via Carathéodory flow theory, with non-degenerate witness `linearLorentzPhaseFlow_nondegenerate_witness`. |
| [`FredholmEquation`](Papers/arxiv_2310_08376/FredholmEquation.lean) | Section 2.2.2, Appendices A–B | 15 active stencil pairs (`card_filter_wignerStencilAlphaInt_ne_zero`), stencil sum `1` (`sum_wignerStencilAlpha`) and `ℓ¹` sum `41` (`sum_abs_wignerStencilAlpha`), written-out kernel equivalence (`sum_wignerStencilAlpha_mul_eq_writtenOut`, Eq. (11) & Appendix A, Eq. (A.1)), polynomial exactness of central differences (`centralDiffPy2X_sq_mul_eq_two`, `centralDiffPxPyY_mul_mul_eq_one`), end-to-end PDE-to-stencil and Fredholm-to-PDE correspondence (`isFiniteDiffWignerPDESolutionOn_hamiltonian`, `isFiniteDiffWignerPDESolutionOn_of_fredholm`, `linearField_finiteDiff_integralForm_eq`, `linearField_finiteDiff_integralForm_witness`), and general Fredholm second-kind and adjoint resolvent series and Exchange Lemma (`IsFredholmSecondKindSolution`, `IsAdjointFredholmSolution`, `fredholm_exchange_lemma`, Appendix B). |
| [`ScatteredTrajectories`](Papers/arxiv_2310_08376/ScatteredTrajectories.lean) | Sections 2.3.2, 2.4.2, Figs. 1–2 | Recursive backward scattered trajectories (`bwScatteredTrajectory`, `bwScatteredTrajectory_succ_zero`, `bwScatteredTrajectory_two_zero`, Eq. (14) & Fig. 1), recursive forward scattered trajectories (`fwScatteredTrajectoryFrom`, `fwScatteredTrajectory`, `fwScatteredTrajectory_succ_horizon`, `fwScatteredTrajectory_two_horizon`, Eq. (22) & Fig. 2), step-peeling lemmas, and measure-preserving multi-scattering phase-space bijection (`scatteredFlowEquiv`, `measurePreserving_scatteredFlowEquiv`). |
| [`SimplexResolvent`](Papers/arxiv_2310_08376/SimplexResolvent.lean) | Sections 2.3.1–2.3.3, Appendix C | Weak observable expectation and series (`wignerObservableExpectation_eq_tsum`, Eqs. (12)–(13)), backward and forward time simplices (`bwSimplex`, `fwSimplex`), recursive simplex integrals (`iteratedBwTimeIntegral`, `iteratedFwTimeIntegral`) and Fubini simplex reversal (`iteratedBwTimeIntegral_eq_iteratedFwTimeIntegral`), backward Wigner resolvent terms (`bwWignerResolventTerm`, Eq. (15)), exponential-factorial bounds (`abs_bwWignerResolventTerm_le`), continuity, and Appendix C proof that the resolvent series solves the Fredholm integral equation (`tsum_bwWignerResolventTerm_solves_fredholm`). |
| [`AdjointResolvent`](Papers/arxiv_2310_08376/AdjointResolvent.lean) | Sections 2.3.3, 2.4.1–2.4.2 | Backward observable stencil sums and phase-space resolvent terms (`bwObservablePathIntegrand`, `bwObservableStencilSum`, `bwObservableResolventTerm`, `wignerObservableTerm_bwWignerResolventTerm_eq`, Eq. (16)), weak-form initial-term adjoint transformation (`integral_exp_mul_fw0_bwFlow_mul_eq`, Eq. (19)), adjoint observable expectation series (`adjointObservableTerm`, `adjointObservableExpectation_eq_tsum`, Eq. (19)), and adjoint Fredholm resolvent sequence (`adjointResolventTimeIntegrand`, `adjointResolventTermFn`, `adjointResolventTermFn_succ_eq_integral`, Eq. (21) & Eq. (23)). |
| [`ResolventSeries`](Papers/arxiv_2310_08376/ResolventSeries.lean) | Section 2.4.2–2.4.3 | Forward observable path integrands and resolvent terms (`fwObservablePathIntegrand`, `fwObservableStencilSum`, `fwObservablePhaseSpaceIntegral`, `fwObservableResolventTerm`, Eq. (24)), identification of the adjoint Fredholm resolvent terms and full Eq. (19) weak series with the forward observable series (`integral_adjointResolventTermFn_zero_eq_fwObservableResolventTerm`, `integral_adjointResolventTermFn_succ_eq_fwObservableResolventTerm`, `adjointObservableTerm_adjointResolvent_eq_fw`, `adjointObservableExpectation_adjointResolvent_eq_tsum`, Eqs. (19), (23)–(24)), uniform bounds (`abs_adjointResolventTermFn_succ_le`), continuity (`continuousOn_adjointResolventTermFn_succ`), and convergence of the adjoint resolvent series (`tsum_adjointResolventTermFn_succ_eq`). |
| [`BackwardForwardDuality`](Papers/arxiv_2310_08376/BackwardForwardDuality.lean) | Sections 2.3–2.4 | Volume-preserving change-of-variables duality equating backward and forward observable phase-space integrals (`bwObservablePhaseSpaceIntegral_eq_fwObservablePhaseSpaceIntegral`), simplex-integrated resolvent terms (`bwObservableResolventTerm_eq_fwObservableResolventTerm`, Eq. (16) = Eq. (24)), and the full summed backward-to-adjoint weak observable expectation (`wignerObservableExpectation_bwWignerResolvent_eq_tsum`, `wignerObservableExpectation_tsum_eq_adjointObservableExpectation`, Eqs. (12)–(13) & (19)), plus concrete specializations to `constantForcePhaseFlow` and `linearLorentzPhaseFlow`. |
| [`MonteCarlo`](Papers/arxiv_2310_08376/MonteCarlo.lean) | Section 3.1, Algorithm 3.1, Fig. 3 | Stencil transition probabilities and sign decomposition (`wignerStencilAbsSum`, `stencilTransitionProb`, `stencilSign`, `multiStencilTransitionProb`), backward simplex uniform density (`bwTimeLengthProd`, `backwardMCDensity`, `integral_bwSimplex_backwardMCDensity`), backward Monte Carlo estimator (`backwardMCEstimator`, `concreteBackwardMCEstimator`), unbiasedness (`backwardMCDensity_mul_backwardMCEstimator`, `integral_bwSimplex_backwardMCDensity_mul_concrete_eq_wignerObs`, Eqs. (25)–(26)), and equivalence with Algorithm 3.1 (`algoBWWeight`, `algoBWStep6_eq_backwardMCEstimator`, `algoBWReturn_eq_sum_of_mul`). |
| [`ForwardMonteCarlo`](Papers/arxiv_2310_08376/ForwardMonteCarlo.lean) | Section 3.2, Algorithm 3.2, Fig. 4 | Exponential inter-scattering density and constant joint density (`expScatteringDensity`, `expJointScatteringDensity_eq`, Eq. (27)), Poisson event-count probability sum (`poissonScatteringProb`, `tsum_poissonScatteringProb`), inverse-transform exponential sampling (`invTransformExpSample`, `volume_Ioo_inter_lt_invTransformExpSample`), forward Monte Carlo density and estimator (`forwardMCDensity`, `forwardMCEstimator`, `tsum_sum_integral_fwSimplex_forwardMCDensity`, Eq. (28)), unbiasedness and backward–forward Monte Carlo equality (`integral_backwardMCDensity_mul_concrete_eq_forward`), and equivalence with Algorithm 3.2 (`algoFWWeight`, `algoFWStep7_eq_forwardMCEstimator`, `algoFWReturn_eq_of_mul`). |
| [`QuantumSignProblem`](Papers/arxiv_2310_08376/QuantumSignProblem.lean) | Section 4 | Exponential weight growth `|s| = 41^n` (`abs_algoFWWeight_eq_forty_one_pow`, `abs_algoBWWeight_eq`), active `15^n` scattering path count (`activeStencilPairs`, `card_activeStencilPairs`, `card_piFinset_activeStencilPairs`), resolvent exponential-factorial bounds (`abs_fwObservableResolventTerm_le`, `abs_bwObservableResolventTerm_le`), short-time zeroth-order dominance (`tendsto_poissonScatteringProb_zero_right`), alternating-sign cancellation (`tsum_neg_pow_div_factorial`), bounded continuous Fredholm uniqueness (`eq_of_solves_damped_fredholm`), Markovian time-splitting semigroup property (`tsum_bwWignerResolventTerm_add`, `linearLorentzPhaseFlow_tsum_bwWignerResolventTerm_add`), and non-degenerate 4D Gaussian joint witness `linearLorentzPhaseFlow_mc_joint_witness`. |

## Main Results

- **Weyl–Stratonovich Transform & Gauge Invariance (Section 1)**:
  `Papers.arxiv_2310_08376.weylStratonovichTransform_zero_vecPot`,
  `Papers.arxiv_2310_08376.weylStratonovichTransform_gauge_invariant`,
  `Papers.arxiv_2310_08376.gaugeTransform_wannierStark_eq_houston`,
  `Papers.arxiv_2310_08376.kineticMomentum_gauge_invariant`
- **2D Linear-Field Wigner PDE, Lorentz Phase Flow & Integral Form (Sections 1–2.2)**:
  `Papers.arxiv_2310_08376.linearLorentzForce2D_eq_crossProduct`,
  `Papers.arxiv_2310_08376.momentumDivergence_linearLorentzForce2D_eq_zero`,
  `Papers.arxiv_2310_08376.isVolumePreservingFlow_linearLorentzPhaseFlow`,
  `Papers.arxiv_2310_08376.hasDerivAt_along_backwardNewtonianTrajectory`,
  `Papers.arxiv_2310_08376.characteristic_dampedIntegralForm_eq`,
  `Papers.arxiv_2310_08376.isLinearWignerPDESolutionOn_hamiltonian`,
  `Papers.arxiv_2310_08376.linearField_characteristic_dampedIntegralForm_eq`,
  `Papers.arxiv_2310_08376.linearField_characteristic_dampedIntegralForm_witness`,
  `Papers.arxiv_2310_08376.dampedIntegralForm_of_B1_zero_gamma_zero`
- **15-Point Stencil & Fredholm Resolvent Theory (Section 2.2.2, Appendices A–B)**:
  `Papers.arxiv_2310_08376.finiteDiff_wignerRHS_add_gamma_eq_sum_stencil`,
  `Papers.arxiv_2310_08376.sum_wignerStencilAlpha_mul_eq_writtenOut`,
  `Papers.arxiv_2310_08376.card_filter_wignerStencilAlphaInt_ne_zero`,
  `Papers.arxiv_2310_08376.isFiniteDiffWignerPDESolutionOn_hamiltonian`,
  `Papers.arxiv_2310_08376.isFiniteDiffWignerPDESolutionOn_of_fredholm`,
  `Papers.arxiv_2310_08376.linearField_finiteDiff_integralForm_eq`,
  `Papers.arxiv_2310_08376.linearField_finiteDiff_integralForm_witness`,
  `Papers.arxiv_2310_08376.isFredholmSecondKindSolution_tsum_resolvent`,
  `Papers.arxiv_2310_08376.fredholm_exchange_lemma`,
  `Papers.arxiv_2310_08376.tsum_bwWignerResolventTerm_solves_fredholm`,
  `Papers.arxiv_2310_08376.tsum_adjointResolventTermFn_succ_eq`,
  `Papers.arxiv_2310_08376.adjointObservableExpectation_adjointResolvent_eq_tsum`
- **Scattered Trajectories & Backward–Forward Duality (Sections 2.3–2.4)**:
  `Papers.arxiv_2310_08376.bwScatteredTrajectory_succ_zero`,
  `Papers.arxiv_2310_08376.fwScatteredTrajectory_succ_horizon`,
  `Papers.arxiv_2310_08376.measurePreserving_scatteredFlowEquiv`,
  `Papers.arxiv_2310_08376.bwObservableResolventTerm_eq_fwObservableResolventTerm`,
  `Papers.arxiv_2310_08376.wignerObservableExpectation_tsum_eq_adjointObservableExpectation`,
  `Papers.arxiv_2310_08376.linearLorentzPhaseFlow_bwObservableResolventTerm_eq_fw`,
  `Papers.arxiv_2310_08376.linearLorentzPhaseFlow_wignerObservableExpectation_tsum_eq_adjoint`
- **Backward & Forward Monte Carlo Unbiasedness and Section 4 Analysis (Sections 3–4)**:
  `Papers.arxiv_2310_08376.integral_bwSimplex_backwardMCDensity_mul_concrete_eq_wignerObs`,
  `Papers.arxiv_2310_08376.algoBWStep6_eq_backwardMCEstimator`,
  `Papers.arxiv_2310_08376.expJointScatteringDensity_eq`,
  `Papers.arxiv_2310_08376.integral_backwardMCDensity_mul_concrete_eq_forward`,
  `Papers.arxiv_2310_08376.algoFWStep7_eq_forwardMCEstimator`,
  `Papers.arxiv_2310_08376.abs_algoFWWeight_eq_forty_one_pow`,
  `Papers.arxiv_2310_08376.card_piFinset_activeStencilPairs`,
  `Papers.arxiv_2310_08376.eq_of_solves_damped_fredholm`,
  `Papers.arxiv_2310_08376.linearLorentzPhaseFlow_tsum_bwWignerResolventTerm_add`,
  `Papers.arxiv_2310_08376.linearLorentzPhaseFlow_mc_joint_witness`

## Formalization Notes

All compiled mathematical statements in Clemens Etl, Mauro Ballicchia, Mihail Nedjalkov, and
Josef Weinbub, *Wigner transport in linear electromagnetic fields* (`arXiv:2310.08376v2`) hold as
intended under the paper's standing assumptions, with standard regularity, integrability, and
nonzero-parameter hypotheses (such as `m ≠ 0`, `ΔP ≠ 0`, `ΔX ≠ 0`, `0 < T`, `0 < γ`, and
`P ≠ 0` a.e.) made explicit. During formalization, two minor typographical slips in the source
preprint were resolved to match the surrounding derivations:

1. **Eq. (14) (Section 2.3.2, backward scattered trajectories)**: In the source preprint, the
   position recurrence for `x_n(t')` prints `x_{n-1}(t_n) + i_n ΔP` in the momentum argument
   instead of `p_{n-1}(t_n) + i_n ΔP`, and the introductory text writes the backward scattering
   times as `t_1 < t_2 < ⋯ < t_n` instead of `T > t_1 > t_2 > ⋯ > t_n > 0` (the decreasing
   ordering used in Eq. (15), Eq. (16), and Appendix C). The formalization
   (`Papers.arxiv_2310_08376.bwScatteredTrajectory` and `Papers.arxiv_2310_08376.bwSimplex`) uses
   the intended momentum argument `p_{n-1}(t_n) + i_n ΔP` and decreasing backward scattering times
   `T > t_1 > t_2 > ⋯ > t_n > 0`.
2. **Eq. (23) (Section 2.4.2, adjoint resolvent terms)**: In the source preprint, Eq. (23) and
   its `g_0` specialization omit primes on the forward-parameterized trajectory arguments
   (`p_n, x_n` in `A_T(p_n(T), x_n(T), T)`, and `x, p_0, x_0` in
   `g_0(p'(t), x(t), t) = A_T(p_0(t), x_0(t), t)`). The formalization
   (`Papers.arxiv_2310_08376.adjointResolventTermFn` and
   `Papers.arxiv_2310_08376.fwScatteredTrajectory`) consistently uses the primed forward
   trajectories `p'_n, x'_n, x', p'_0, x'_0`, matching Eq. (22) and Eq. (24).

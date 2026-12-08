# Reduced-Memory Methods for Linear Discontinuous Discretization of the Time-Dependent Boltzmann Transport Equation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, discretizations, reduced-memory slope
reconstructions, benchmark configurations, and asymptotic diffusion theory in `arXiv:2305.08983v1`.

## Source & Attribution

- **Title**: *Reduced-Memory Methods for Linear Discontinuous Discretization of the Time-Dependent Boltzmann Transport Equation*
- **Author(s)**: Rylan C. Paye, Dmitriy Y. Anistratov, Jim E. Morel, James S. Warsa
- **Copyright**: Copyright © 2023 Rylan C. Paye, Dmitriy Y. Anistratov, Jim E. Morel, James S. Warsa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08983 (`arXiv:2305.08983`, `arXiv:2305.08983v1`); Proceedings of the International Conference on Mathematics and Computational Methods Applied to Nuclear Science and Engineering, M&C 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations and proofs live inside `namespace Papers.arxiv_2305_08983` and are verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external
megatheorems or open-conjecture assumptions:

- **Formalized under standard Lean axioms**:
  - Continuous 1D slab one-group linear Boltzmann transport equation (BTE) with isotropic
    scattering, inflow boundary conditions, initial condition, and exact derivation of the
    continuous Low-Order Second Moment (LOSM) PDE system via differentiation under the angular
    integral.
  - Spatial slab meshes, Linear-Discontinuous (LD) basis functions, cell-average and first spatial
    moment (FSM) projections, $L^2$-orthogonality, double Gauss–Legendre discrete-ordinates
    quadratures (including the 8-angle double-$S_4$ set), and the exact factor-of-two state-space
    dimension reduction when discarding between-step angular FSM storage.
  - Cell-wise Galerkin weak-form derivation of the LD Backward-Euler (LD-BE) balance equations,
    $2 \times 2$ upwind cell solvers, multi-cell fixed-source sweeps, global multi-angle discrete
    energy coercivity, unconditional unique solvability, modal $L^2$ contractivity, discrete LOSM
    algebraic consistency, modified-FSM consistency residuals, Algorithm 1 two-level SM iteration
    and spectral-radius stopping criteria, and outgoing-flux non-positivity on optically thick cells.
  - All five reduced-memory FSM approximations and reconstructions in Section 4: zero-slope, $P_1$
    expansion, Cockburn–Shu `minmod` slope reconstruction with slope limiting (SR-SL, including
    interior and boundary-cell formulas), and the rate-of-change $\beta_{\bar{\phi}}$ and
    $\beta_{LR}$ schemes, together with their moment identities, affine exactness,
    total-variation-diminishing corner bounds, Eq. (28) reduction, affineness of linear sweeps
    versus genuine nonlinearity of $\beta_{\bar{\phi}}$ and $\beta_{LR}$ sweeps, and explicit
    non-vacuity witnesses for coupled nonlinear $\beta_{\bar{\phi}}$ and $\beta_{LR}$ steps.
  - Concrete Test A ($I = 100, M = 8$) and Test B ($I = 25, M = 8$) benchmark meshes and transport
    parameters, Euclidean 2-norm relative grid error, exact zero error on the first time step, and
    asymptotic thick-diffusion ($\varepsilon \to 0^+$) preservation across all five reduced-memory
    schemes (uniform modal $L^2$ boundedness, $O(\varepsilon)$ angular isotropy, interior scalar-flux
    continuity, discrete Fick's law limit independent of $\hat{\psi}^{\star,n-1}$, and
    $O(\varepsilon)$ coincidence with the reference LD-BE solution for scalar-moment-consistent
    schemes).
- **Analytical scope of Section 5 numerical tests**: Empirical floating-point error curves and
  observed iteration counts from numerical runs in Figures 1–5 and Table 1 of Section 5 are
  experimental observations rather than analytical theorems; their underlying meshes, parameters,
  error metrics, step-1 exactness, and thick-diffusion asymptotic behavior are formalized
  analytically.
- **Formalization notes**: Two minor typographical omissions in the printed equations of Section 2
  and Section 4 of `arXiv:2305.08983v1` (the left inflow edge index in Eq. (4d) and the $\Delta x_i$
  factor in the cell-integrated time-difference terms) are documented with Lean counterexamples and
  repaired formulations under `## Formalization Notes` below.

## Section-to-Module Mapping

| Paper Section (`arXiv:2305.08983v1`) | Lean Module | Highlights |
| :--- | :--- | :--- |
| Sec. 1 (Eqs. (1)–(3), memory reduction), Sec. 2 (Eqs. (5)–(9)), Sec. 3 (Eqs. (10)–(12)) | `Papers/arxiv_2305_08983/TransportMoments.lean` | `SlabTransportProblem`, `IsSlabBTESolution`, `IsLOSMSolution`, `losm_of_isSlabBTESolution`, `SlabMesh`, `cellAvg`, `cellFSM`, `ldCellProject`, `AngularQuadrature`, `doubleGaussLegendre`, `doubleS4Quadrature`, `finrank_fullAngularState_eq_two_mul` |
| Sec. 2 (Eqs. (4a)–(4d)), Sec. 3 (discrete LOSM & Algorithm 1), Sec. 4 (Eqs. (13)–(14)), Sec. 6 (non-positivity) | `Papers/arxiv_2305_08983/Discretization.lean` | `CellStepCoeff`, `upwindEdgeFlux`, `cell_galerkin_ldbe_of_hasDerivAt`, `IsModifiedLDBEStep`, `IsLDBEStep`, `sum_ldStepOp_pairing_eq`, `existsUnique_isModifiedLDBEStep`, `isDiscreteLOSMStep_of_isLDBEStep`, `modifiedLDBE_scalar_fsm_defect`, `IsSMStoppingReached`, `exists_isLDBEStep_neg_outgoing_flux` |
| Sec. 4.1 (zero-slope & $P_1$), Sec. 4.2 (SR & `minmod` SR-SL), Sec. 4.3 ($\beta_{\bar{\phi}}$ & $\beta_{LR}$) | `Papers/arxiv_2305_08983/SlopeReconstruction.lean` | `zeroSlopeFSM`, `p1FSM`, `srUnlimitedFSM`, `paperMinmod3_eq_minmod3`, `srSlFSM`, `srSlFSM_interior`, `srSlFSM_left_boundary`, `srSlFSM_right_boundary`, `srSlFSM_affine_interior`, `corners_srSlFSM_interior_mem_Icc`, `betaPhiBarFSM`, `betaLRFSM`, `exists_cornerScaled_betaLR_exact_betaPhiBar_ne`, `discScalarMoment_betaLRFSM_eq_phiHatPrev` |
| Sec. 4 (coupled RMM steps & Eq. (28)), Sec. 5.1 (2-norm error & step-1 exactness), Sec. 6 (nonlinear $\beta$-coupling) | `Papers/arxiv_2305_08983/ReducedMemoryStep.lean` | `IsZeroSlopeStep`, `IsP1Step`, `IsSRSLStep`, `IsBetaPhiBarStep`, `isBetaPhiBarStep_iff_one_sub_beta`, `IsBetaLRStep`, `betaLRStep_scalar_fsm_conservation`, `fixedSourceSweepSolve_affine`, `exists_not_midpoint_affine_betaPhiBarSweep`, `exists_not_midpoint_affine_betaLRSweep`, `relL2GridError`, `first_step_relL2GridError_eq_zero` |
| Sec. 5.1 (Test A), Sec. 5.2 (Test B & thick-diffusion limit) | `Papers/arxiv_2305_08983/BenchmarksAndDiffusion.lean` | `discreteChangeRate`, `testAMesh`, `testAStepCoeff`, `testA_joint_solvability_and_memory`, `testBMesh`, `testBStepCoeff`, `diffusiveStepCoeff_realizes_testB`, `diffusive_modal_l2_bounded`, `tendsto_diffusive_anisotropy_zero`, `tendsto_diffusive_interior_jump_zero`, `tendsto_diffusive_ficks_law`, `tendsto_diffusive_sub_ref_zero` |
| Sec. 3 (Algorithm 1 SM sweep), Sec. 4.3 & Sec. 5.2 non-vacuity witnesses | `Papers/arxiv_2305_08983/NonVacuityWitnesses.lean` | `IsTwoLevelSMSweepStep`, `isTwoLevelSMSweepStep_of_isLDBEStep`, `exists_nondegenerate_isBetaPhiBarStep_and_isBetaLRStep`, `exists_coupled_nonzero_beta_step`, `exists_nonzero_testB_diffusive_step`, `exists_nonzero_testB_diffusive_family` |
| Sec. 5.2 asymptotic thick-diffusion & $\beta_{LR}$ limit witnesses | `Papers/arxiv_2305_08983/DiffusiveLimitWitnesses.lean` | `exists_nonzero_ficks_law_diffusive_limit_witness`, `exists_nonzero_diffusive_betaLR_witness` |
| Umbrella re-export | `Papers/arxiv_2305_08983/` | Re-exports all seven modules under `Papers.arxiv_2305_08983` |

## Formalization Notes

Two minor typographical omissions appear in the compiled LaTeX source
`rp-dya-jm_jw_RMM-for-BTE-arXiv.tex` (`arXiv:2305.08983v1`). Both have standard-Lean-axioms
counterexamples on physical slab meshes with `doubleS4Quadrature` and repaired formulations proved
in `Papers/arxiv_2305_08983/Discretization.lean`:

1. **Left-boundary edge subscript in Eq. (4d) (`rp-dya-jm_jw_RMM-for-BTE-arXiv.tex:255-258`,
   `arXiv:2305.08983v1`)**: Eq. (4d) prints $\psi_{m,1}^n = \psi_{in,m}^{+,n}$ for $\mu_m > 0$
   rather than $\psi_{m,0}^n = \psi_{in,m}^{+,n}$ at the left slab boundary $x_0 = 0$ (whereas
   Eq. (4c) at line 250 already assigns $\psi_{m,1}^n = \bar{\psi}_{m,1}^n + \hat{\psi}_{m,1}^n$).
   `Papers.arxiv_2305_08983.not_exists_isLiteralEq4dLDBEStep` shows that on a 1-cell unit slab
   mesh ($\Delta x_1 = 1$, where cell-integrated and unscaled time factors coincide) with
   `doubleS4Quadrature`, $v = 1$, $\Delta t = (3\mu_{m_0})^{-1} > 0$, $\sigma_t = \sigma_s = 0$,
   zero source, zero initial state, and unit left inflow, no state satisfies the literal Eq. (4d)
   system `IsLiteralEq4dLDBEStep`. Imposing $\psi_{m,0}^n = \psi_{in,m}^{+,n}$ for $\mu_m > 0$
   (`IsFixedSourceSweep`, `IsModifiedLDBEStep`, `IsLDBEStep`) yields a strictly positive cell
   determinant (`ldCellDet_pos`) and unconditional unique solvability
   (`existsUnique_isModifiedLDBEStep`, `existsUnique_isLDBEStep`).

2. **Cell-width factor $\Delta x_i$ in time-difference terms of Eqs. (4a), (4b), (14), and (28)
   (`rp-dya-jm_jw_RMM-for-BTE-arXiv.tex:238-247,365-369,499-503`, `arXiv:2305.08983v1`)**: The
   streaming, collision, scattering, and source terms appear in cell-integrated form while the
   backward-Euler time-difference terms are printed with $\frac{1}{v\Delta t^n}$ rather than
   $\frac{\Delta x_i}{v\Delta t^n}$. Integrating the backward-Euler semi-discretization of Eq. (1)
   over $[x_{i-1}, x_i]$ against $1$ and $\frac{6}{\Delta x_i}(x - \bar{x}_i)$ yields
   $\frac{\Delta x_i}{v\Delta t^n}$ (`cell_galerkin_ldbe_of_hasDerivAt`).
   `Papers.arxiv_2305_08983.not_isLiteralUnscaledLDBEStep_homogeneous_be` shows that on a 2-cell
   uniform mesh on $[0, 1]$ ($\Delta x_i = 1/2$) with `doubleS4Quadrature`, $v = \Delta t = \sigma_t
   = 1$, $\sigma_s = q = 0$, and spatially uniform $\psi^0 = 1$, the exact spatially homogeneous
   backward-Euler solution $\psi^1 = 1/2$ satisfies `IsLDBEStep` (`isLDBEStep_homogeneous_be`) but
   fails the unscaled system `IsLiteralUnscaledLDBEStep`. Including $\frac{\Delta x_i}{v\Delta t^n}$
   restores exact Galerkin consistency, discrete LOSM consistency
   (`isDiscreteLOSMStep_of_isLDBEStep`), and the Section 5.2 thick-diffusion scaling.

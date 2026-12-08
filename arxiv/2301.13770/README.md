# Energy-Conserving Neural Network for Turbulence Closure Modeling

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical framework and proofs of Toby van Gastelen, Wouter Edeling,
and Benjamin Sanderse, *Energy-Conserving Neural Network for Turbulence Closure Modeling*
(`arXiv:2301.13770`, dated 2023-01-31), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with no external axioms and no `sorry`s.

## Formalization Notes

The notes below record two minor formula discrepancies observed in the compiled LaTeX source of
Toby van Gastelen, Wouter Edeling, and Benjamin Sanderse, *Energy-Conserving Neural Network for
Turbulence Closure Modeling* (`arXiv:2301.13770`, dated 2023-01-31), together with compiling Lean 4
counterexamples and the consistent formulations used in the formalization.

### 1. Discrete Burgers Convective Prefactor (`sections/methodology.tex`, line 52)

- **Source location**: `sections/methodology.tex`, Section 2.2,
  line 52 (`arXiv:2301.13770`, 2023-01-31).
- **Note**: The continuous Burgers equation in  (line 29) has
  convective term $-\frac{1}{2}\frac{\partial u^2}{\partial x} = -u \frac{\partial u}{\partial x}$,
  whose energy-conserving split form is
  $-\frac{1}{3}\frac{\partial (u^2)}{\partial x} - \frac{1}{3} u \frac{\partial u}{\partial x}$.
  When each first derivative is discretized by the second-order central difference
  $(f_{i+1} - f_{i-1}) / (2h)$, the combined prefactor is $-\frac{1}{6h}$:
  $$(\mathbf{C}(\mathbf{u})\mathbf{u})_i = -\frac{1}{6h}(u_{i+1}^2 - u_{i-1}^2) - \frac{1}{6h} u_i (u_{i+1} - u_{i-1}).$$
  Line 52 of the preprint writes $-\frac{1}{3h}$ instead of $-\frac{1}{6h}$, omitting the factor of
  $\frac{1}{2}$ from the central difference and doubling the convective term relative to the
  continuous equation. Skew-symmetry ($\mathbf{u}^T \mathbf{C}(\mathbf{u})\mathbf{u} = 0$) and
  semi-discrete momentum and kinetic-energy conservation hold for any scalar prefactor $c / h$, so
  the subsequent conservation laws are unaffected.
- **Lean counterexample**: `Papers.arxiv_2301_13770.burgersConvective_scaling_counterexample` in
  [`Discretization.lean`](Papers/arxiv_2301_13770/Discretization.lean) evaluates `skewConvMatrix 5 c 1 u *ᵥ u` on the
  linear profile $u(x) = x$ sampled at spacing $h = 1$ on `ZMod 5` at the interior node $i = 2$
  (where the continuous Burgers convective term $-u u'$ equals $-2$), proving that $c = 1/3$ yields
  $-4$ whereas $c = 1/6$ recovers $-2$.
- **Formalization**: `skewConvMatrix N c h u` is parameterized by $c \in \mathbb{R}$ so that all
  skew-symmetry, momentum, energy, and shift-equivariance theorems hold uniformly for both
  $c = 1/6$ and $c = 1/3$.

### 2. Back-Projection Factor in SGS Ghost-Cell Derivation (`appendices/boundary_conditions.tex`, line 101)

- **Source location**: `appendices/boundary_conditions.tex`, Appendix D.3, line 101 (`arXiv:2301.13770`, 2023-01-31).
- **Note**: In `sections/framework.tex` (, line 66) and
  `appendices/SGS_compression.tex` (, line 9), the compressed SGS variable is
  defined by $s_i = \mathbf{t}^T \boldsymbol{\mu}_i$ with $\mathbf{t} = J^{-1/2}\hat{\mathbf{t}}$
  and $\hat{\mathbf{t}}^T \hat{\mathbf{t}} = 1$, giving $J \mathbf{t}^T \mathbf{t} = 1$. Projecting
  $\boldsymbol{\mu}_i$ onto $\mathrm{span}(\hat{\mathbf{t}})$ therefore gives
  $$\boldsymbol{\mu}_i \approx \hat{\mathbf{t}}(\hat{\mathbf{t}}^T \boldsymbol{\mu}_i) = (\sqrt{J}\mathbf{t})(\sqrt{J}\mathbf{t}^T\boldsymbol{\mu}_i) = J \mathbf{t} s_i.$$
  Line 101 prints $\boldsymbol{\mu}_i \approx \sqrt{J}\mathbf{t} s_i$ instead of
  $J \mathbf{t} s_i$, whereas the immediately following displayed equations on lines 105 and
  109–110 ($s_i = J \mathbf{t}^T \mathbf{t} s_i$, $s_{-i+1} = -J \mathbf{t}^T \mathbf{P}\mathbf{t} s_i$,
  and $s_{I+i} = J \mathbf{t}^T \mathbf{P}\mathbf{t} s_{I-i+1}$) all use the consistent factor $J$.
- **Lean counterexample**: `Papers.arxiv_2301_13770.sgsGhost_sqrtJ_erratum_counterexample` in
  [`DissipationAndBCs.lean`](Papers/arxiv_2301_13770/DissipationAndBCs.lean) exhibits a genuine zero-mean $J = 2$ subgrid
  profile $\boldsymbol{\mu} = (1, -1)$ and zero-mean normalized compression vector
  $\mathbf{t} = (\tfrac{1}{2}, -\tfrac{1}{2})$ (satisfying $\sum_j t_j = 0$, $\sum_j \mu_j = 0$,
  $2\mathbf{t}^T \mathbf{t} = 1$, and $s = \mathbf{t}^T \boldsymbol{\mu} = 1$), proving that
  $\boldsymbol{\mu}_{\mathrm{lit}} = \sqrt{2}\, s \mathbf{t}$ satisfies neither
  $\mathbf{t}^T \boldsymbol{\mu}_{\mathrm{lit}} = s$ nor
  $-\mathbf{t}^T \mathbf{P}\boldsymbol{\mu}_{\mathrm{lit}} = -2(\mathbf{t}^T \mathbf{P}\mathbf{t})s$,
  whereas `projectedSGS 2 t s` $= 2 s \mathbf{t}$ recovers $\boldsymbol{\mu}$ exactly and satisfies
  both identities.
- **Formalization**: `projectedSGS`, `dotProduct_t_projectedSGS`, `leftSGSGhost_of_projected`, and
  `rightSGSGhost_of_projected` in [`DissipationAndBCs.lean`](Papers/arxiv_2301_13770/DissipationAndBCs.lean) formalize the
  consistent factor-$J$ back-projection and recover lines 105 and 109–110 exactly.

## Source & Attribution

- **Title**: *Energy-Conserving Neural Network for Turbulence Closure Modeling*
- **Author(s)**: Toby van Gastelen, Wouter Edeling, Benjamin Sanderse
- **Copyright**: Copyright © 2023 Toby van Gastelen, Wouter Edeling, Benjamin Sanderse (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13770 (`arXiv:2301.13770v5`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

All mathematical definitions, algebraic identities, conservation and dissipation laws, stability
theorems, equivariance properties, and optimality results from Sections 2–3, 4.1.1, 4.2
(architecture specification), 4.3 (NRMSE and I-NRMSE error metrics), and Appendices A–D of
`arXiv:2301.13770` (2023-01-31) are formalized inside `namespace Papers.arxiv_2301_13770` under
standard Lean axioms:

- **Continuous and discrete governing equations (Section 2.2, 2.5)**: continuous periodic Burgers
  and KdV momentum conservation and kinetic-energy balance/dissipation; weighted inner products,
  momentum, and kinetic energy; skew-symmetric periodic Burgers and KdV semi-discretizations on
  `ZMod N`, variable- and constant-viscosity discrete diffusion `-Qᵀ diag(ν) Q`, and exact
  semi-discrete momentum and energy laws.
- **Discrete filtering and energy decomposition (Sections 2.3–2.6, Appendix A)**: arbitrary
  non-uniform cell-partition overlap, volume-weighted averaging filter, and piecewise-constant
  reconstruction (`O`, `W`, `R`); right-inverse and projection laws (`W R = I`, `(W R)^p W = W`);
  adjoint intertwiner `Ω W ω⁻¹ = Rᵀ`; inner-product isometry `(R ā, R b̄)_ω = (ā, b̄)_Ω`;
  resolved/SGS orthogonality `(R ū, u')_ω = 0`; orthogonal energy decomposition and its time
  derivative; momentum invariance upon filtering and exact momentum conservation of the discrete
  closure term; uniform `I × J` grid specialization.
- **Structure-preserving closure framework (Sections 3.1, 3.3)**: block-extended state `a = [ū; s]`
  and block mass matrix `Ω₂`; skew-symmetric advective and symmetric negative-semidefinite diffusive
  closure operators `K - Kᵀ` and `-Qᵀ Q`; exact extended energy balance, monotonicity, Lyapunov `L²`
  boundedness, conservative invariance (`Q = 0`), and an explicit analytical backscatter trajectory
  witness; zero-sum-constrained centered periodic stencils `B_i` guaranteeing exact momentum
  conservation for arbitrary unconstrained weights.
- **Convolutional parameterization, equivariance, losses, baselines, and metrics (Sections 3.3–3.4,
  4.1.1, 4.2, 4.3)**: multi-layer 1D circular CNN (`CircularCNN`) built on
  `NeuralNetwork.circularConv1D`, full cyclic shift equivariance of the CNN and the complete
  structure-preserving Burgers and KdV closure systems (with an explicit instantiation matching the
  paper's 2-hidden-layer, width-20, kernel-5 ReLU Burgers architecture with `2,744` CNN plus `36`
  stencil = `2,780` total parameters), derivative- and trajectory-fitting loss functionals,
  momentum and dissipation properties of the vanilla CNN and constant Smagorinsky baselines, and
  NRMSE / I-NRMSE error metrics.
- **Linear SGS compression and SVD/POD optimality (Section 3.2, Appendix C)**: subcell extraction
  and exact coarse SGS energy `(W (u')²)_i = J⁻¹ μ_iᵀ μ_i`; linear compression `T_s` and state
  reduction `T = [W; T_s (I - R W)]` with constant Jacobian and forcing compatibility; exact
  equivalence between the SGS energy compression loss `ℒ_s` and the rank-1 orthogonal projection
  error; global rank-1 optimality of the leading left singular vector via full SVD and Sirovich
  snapshot POD.
- **Coarse vs. fine dissipation comparison and non-periodic ghost-cell BCs (Appendices B and D)**:
  periodic uniform filter on `ZMod (I * J)`, dissipation difference `Δ_D`, symmetric comparison
  matrix `D_Δ`, periodic zero eigenvalue `λ_1^Δ = 0`, Rayleigh upper bound, and a complete analytic
  Cauchy–Schwarz proof that `uᵀ D_Δ u ≤ 0`, `Δ_D ≤ 0`, and every eigenvalue of `D_Δ` is non-positive
  for all positive `I` and `J` (strengthening the paper's numerical eigenvalue evidence into an
  analytic theorem); reversal permutation `P`, fine-to-coarse/SGS ghost-cell reflection splitting
  for inflow Dirichlet and outflow symmetric boundary conditions, and rank-1 projected SGS ghost
  rules.

**Out of scope**: Empirical numerical experiments—including explicit RK4 time integration,
Adam/Glorot neural-network training in Flux.jl, convergence/ensemble/extrapolation simulations,
energy spectra, kernel density estimates, and timing measurements in Sections 4.2–4.7 and
Appendix E—as well as the qualitative 2D/3D Navier–Stokes discussion in Section 5 are not
formalized.

Two minor formula discrepancies noted in the compiled LaTeX source are documented with compiling
Lean counterexamples and consistent formulations in `## Formalization Notes`.

## Module Map

| Module | Paper Sections | Key Formalized Results |
|:--- |:--- |:--- |
| [`Discretization.lean`](Papers/arxiv_2301_13770/Discretization.lean) | Sec. 2.2, 2.5 | Continuous periodic Burgers and KdV laws; weighted inner products/energy/momentum; `varDiffusionMatrix`, `diffusionMatrix`, `skewConvMatrix`, `thirdOrderSkewMatrix`, `burgersRHS`, `kdvRHS`; momentum/energy theorems; convective prefactor witness |
| [`DiscreteFiltering.lean`](Papers/arxiv_2301_13770/DiscreteFiltering.lean) | Sec. 2.3–2.6, App. A | General partition `coarseVolumes`, `overlapMatrix`, `filterMatrix`, `reconMatrix`, `sgsContent`, `closureTerm`; projection, adjoint, isometry, orthogonality, energy decomposition, momentum invariance; `uniformOwner` |
| [`ClosureFramework.lean`](Papers/arxiv_2301_13770/ClosureFramework.lean) | Sec. 3.1, 3.3 | `massMatrix₂`, `extendedEnergy`, `diffusiveOp`, `advectiveOp`, `extendedRHS`, `extendedRHSFromOps`; energy balance, Lyapunov `L²` stability, conservation, `backscatter_witness`; `zeroSumWeights`, `periodicStencilMatrix`, `constrainedBlockOp`, exact momentum conservation |
| [`ConvolutionalModels.lean`](Papers/arxiv_2301_13770/ConvolutionalModels.lean) | Sec. 3.3–3.4, 4.1.1, 4.2–4.3 | `CircularCNN` (`numHiddenLayers`, `paramCount`), `closureOperatorQ`, `closureOperatorK`, `extendedRHS_cnn_circShift`; `burgersClosure_structure_preserving`, `kdvClosure_structure_preserving`, `burgersPaperCNN`; `derivativeLoss`, `trajectoryLoss`, `vanillaCNNClosure`, `smagorinskyClosure`, `nrmse`, `integratedNrmse` |
| [`SGSCompression.lean`](Papers/arxiv_2301_13770/SGSCompression.lean) | Sec. 3.2, App. C | `subcellExtract`, `sgsCompressionMatrix`, `stateReductionMatrix`, linear Jacobian & forcing compatibility; `sgsEnergyLoss_eq_sgsProjectionLoss`; SVD (`sgsEnergyLoss_firstLeftSingular_le`, `exists_sgsEnergyLoss_minimizer`) & POD (`sgsEnergyLoss_snapshotPodMode_le`) optimality |
| [`DissipationAndBCs.lean`](Papers/arxiv_2301_13770/DissipationAndBCs.lean) | App. B, App. D | `uniformPeriodicFilter`, `dissipationDiff`, `dissipationDiffMatrix`, Rayleigh bound, analytic proofs `dissipationDiff_nonpos`, `eigenvalues₀_dissipationDiffMatrix_nonpos`, `eigenvalues₀_dissipationDiffMatrix_zero`; `reversalMatrix`, `leftGhostFine_decomp`, `rightGhostFine_decomp`, `projectedSGS`, ghost-cell scaling witness |
| [`Papers/arxiv_2301_13770/`](Papers/arxiv_2301_13770/) | All | Top-level export importing all six modules |

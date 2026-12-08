# MgNO: Efficient Parameterization of Linear Operators via Multigrid (`arXiv:2310.19809v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *MgNO: Efficient Parameterization of Linear Operators via Multigrid*
- **Author(s)**: Juncai He, Xinliang Liu, Jinchao Xu
- **Copyright**: Copyright © 2023 Juncai He, Xinliang Liu, Jinchao Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19809 (`arXiv:2310.19809v3`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, universal approximation theorems, convolutional multigrid algorithms,
complexity bounds, boundary-preserving discretization theorems, and concrete Courant $\mathcal P_1$
Dirichlet Poisson multigrid convergence proofs from the compiled source (`arXiv:2310.19809v3`,
following active `\input` files up to `\end{document}`) are formalized inside
`namespace Papers.arxiv_2310_19809` and verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with no custom axioms, no axiomatized external pillars, and no
open-conjecture hypotheses.

Empirical neural-operator experiments, PDE benchmark datasets (Darcy, Navier–Stokes, Pipe,
Helmholtz), training schedules, hyperparameter tables, and numerical convergence plots in
Section 4 and Appendix B/D remain outside formalization scope.

## Module Map

- [Papers/arxiv_2310_19809/](Papers/arxiv_2310_19809/) — Root export module importing all eight
  formalization leaves.
- [Defs.lean](Papers/arxiv_2310_19809/Defs.lean) — Shallow and deep neural operator carriers (`ShallowNeuralOp`,
  `DeepNeuralOp`, `DeepNeuralOpVar`) on `TauCeti.Wkp volume Ω 2 s`, constant Sobolev embeddings,
  pointwise Sobolev activations, and proof that `gelu` is continuous and non-polynomial.
- [Conv2D.lean](Papers/arxiv_2310_19809/Conv2D.lean) — Multi-channel 2D convolution (`conv2D`), Dirichlet/Neumann/periodic
  padding (`padGrid2D`), periodic circular-shift equivariance (`conv2D_periodic_circShift2D`),
  stride-2 restriction and transposed prolongation adjointness across all boundary conditions
  (`grid2DInner_conv2DStride2_eq`, `grid2DInner_conv2DStride2_dirichlet_eq`), channelwise layer
  normalization (`layerNormGrid2D`), and parameter/FLOP counters.
- [ShallowApprox.lean](Papers/arxiv_2310_19809/ShallowApprox.lean) — Equivalent Hilbert structure (`WkpHilbert`) and
  compact finite-rank orthonormal projections on `TauCeti.Wkp volume Ω 2 s`, five-step proof of
  shallow neural operator universal approximation (`thm_snn_approx`, `thm_snn_approx_inf`,
  `thm_snn_approx_gelu`, `thm_snn_approx_gelu_inf`), GNO/FNO local linear bias parameterization
  (`localLinearBias`, `gnoHiddenLayer_eval_eq`), and an explicit nonlinear planar `H¹` witness
  (`exists_planar_h1_gelu_shallow_approx`).
- [MultigridConv.lean](Papers/arxiv_2310_19809/MultigridConv.lean) — Multi-channel convolutional V-cycle / Backslash-cycle
  (`MgCycleLevels`, `MgOperatorW`), exact linearity and residual-shift identities, logarithmic
  parameter bound (`paramCount_le_log_two`), sharp geometric-series FLOP bound
  (`three_mul_flopCount_le`, `flopCount_le_sq`), `Matrix.vCycleWork` bridge, and two-level
  `3 × 3 → 1 × 1` Dirichlet Poisson cycle witness (`dirichletPoissonTwoLevelVCycle`).
- [MultigridConvergence.lean](Papers/arxiv_2310_19809/MultigridConvergence.lean) — Recursive matrix hierarchy
  (`MgMatrixLevels`), two-level Galerkin contraction (`energyQuad_mgTwoLevelPrecond_error_le`),
  grid-to-matrix bridge (`grid2DFlatEquiv`, `grid2DLinToMatrix`, `grid2DFlatEquiv_iterSolve`),
  Backslash-cycle factorization (`mgBackslashW`, `MgMatrixLevels.precond_eq_mgBackslashW`),
  callback-free Xu–Zikatanov multiplicative-Schwarz V-cycle convergence in `Matrix.energyNorm`
  (`MgMatrixLevels.energyNorm_sub_precond_mulVec_le`,
  `MgMatrixLevels.energyNorm_sub_precond_mulVec_le_of_exactCoarsest`), geometric `l`-step decay
  (`MgMatrixLevels.energyNorm_sub_mgMatrixIterSolve_le`), and non-degenerate two-level
  `Fin 2 → Fin 1` witness (`exists_xuZikatanov_vCycle_fin_two`).
- [MgNO.lean](Papers/arxiv_2310_19809/MgNO.lean) — Discrete `MgNO` architecture (`MgNOLayer`, `MgNOArch`), layer-scaling
  parameter/FLOP bounds (`totalParamCount_le`, `totalFlopCount_le`), Dirichlet boundary
  preservation (`MgNOArch.vanishesOnBoundary_eval_of_b1_zero`) and `B¹ ≠ 0` counterexample
  (`exists_b1_nonzero_breaks_dirichlet_bc`), Neumann zero-normal-difference preservation
  (`MgNOArch.hasZeroNormalDiff_eval_of_b1_zero`) and `B¹ ≠ 0` counterexample
  (`exists_b1_nonzero_breaks_neumann_bc`), and periodic lattice invariance and shift equivariance
  (`MgNOArch.eval_shiftGrid2D`).
- [BoundaryDiscretization.lean](Papers/arxiv_2310_19809/BoundaryDiscretization.lean) — End-to-end wiring of concrete
  `MgOperatorW` operators into `ConcreteMgNOArch`, callback-free `O(log(d) n² L)` and
  `O(d² n² L)` bounds, Dirichlet interior/boundary extension (`dirichletMgOp`,
  `vanishesOnBoundary_eval_dirichletConcrete`) and positive `5 × 5` interior witness
  (`exists_dirichletPoissonTwoLevel_mgno_pos_interior`), Neumann ghost-cell zero-flux identities
  (`padGrid2D_neumann_neg_one_row`, `extendInteriorNeumannReflect_eq_padGrid2D`,
  `hasZeroNormalDiff_eval_neumannReflectConcrete`, `exists_neumann_layerNorm_mgno_nonzero`), and
  single-level and dyadic multi-level periodic torus shift equivariance
  (`eval_shiftGrid2D_periodicCoarsest`, `eval_even_shiftGrid2D_dyadicPeriodic`,
  `exists_periodic_twoLevel_four_by_four_mgno_shiftEquivariant`).
- [DirichletExample.lean](Papers/arxiv_2310_19809/DirichletExample.lean) — Appendix C Courant $\mathcal P_1$ Dirichlet
  Poisson multigrid example: equivalence with `NumericalAnalysis.dirichletLaplacian2DMatrix`,
  `DiscreteL2Space` energy-norm identity (`inner_dirichletLaplacian2DCLM_eq_energyNorm_sq`), SPD
  property, damped Richardson identity $I - B A = (I - A/8)^2$ and contraction for all $d \ge 1$,
  adjointness $R = P^{\mathsf T}$, injectivity of $P$, exact Galerkin identity $R A_f P = A_c$ for
  all $d_c \in \mathbb N$, arbitrary-depth V-cycle contraction
  (`energyQuad_dirichletPoissonMatrixHierarchy_error_le`, `energyNorm_sub_dirichletPoissonVCycle_le`),
  and quantitative $49/64$ contraction rate on the $3 \times 3 \to 1 \times 1$ hierarchy.

## Correspondence with Source Text

| Source Location (`arXiv:2310.19809v3`) | Mathematical Item | Lean Declaration(s) |
|:--- |:--- |:--- |
| `NOwNeuron.tex` | Shallow neural operator on Sobolev spaces | [`ShallowNeuralOp`](Papers/arxiv_2310_19809/Defs.lean), [`ShallowNeuralOp.eval`](Papers/arxiv_2310_19809/Defs.lean) |
| `NOwNeuron.tex`, `Appendix_Approx.tex` | Universal approximation for shallow neural operators & 5-step proof | [`step1_piecewise_rank_approx`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`step2_finite_dim_discretization`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`step3_shallow_nn_cube_approx`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`step4_shallow_neural_op_realization`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`thm_snn_approx`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`thm_snn_approx_inf`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`thm_snn_approx_gelu`](Papers/arxiv_2310_19809/ShallowApprox.lean) |
| `NOwNeuron.tex` | Deep neural operators & GNO/FNO local linear bias | [`DeepNeuralOp`](Papers/arxiv_2310_19809/Defs.lean), [`DeepNeuralOpVar`](Papers/arxiv_2310_19809/Defs.lean), [`localLinearBias`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`localLinearBias_mem_span`](Papers/arxiv_2310_19809/ShallowApprox.lean), [`gnoHiddenLayer_eval_eq`](Papers/arxiv_2310_19809/ShallowApprox.lean) |
| `NOwNeuron.tex`, `Appendix_Approx.tex` | Multi-channel convolutional multigrid `W_{Mg}` & smoothing | [`MgCycleLevels`](Papers/arxiv_2310_19809/MultigridConv.lean), [`mgSmoothStep`](Papers/arxiv_2310_19809/MultigridConv.lean), [`MgOperatorW`](Papers/arxiv_2310_19809/MultigridConv.lean) |
| `NOwNeuron.tex` | Multilevel `A`-energy contraction and iterative decay | [`MgMatrixLevels.precond_eq_mgBackslashW`](Papers/arxiv_2310_19809/MultigridConvergence.lean), [`MgMatrixLevels.energyNorm_sub_precond_mulVec_le`](Papers/arxiv_2310_19809/MultigridConvergence.lean), [`MgMatrixLevels.energyNorm_sub_mgMatrixIterSolve_le`](Papers/arxiv_2310_19809/MultigridConvergence.lean), [`exists_xuZikatanov_vCycle_fin_two`](Papers/arxiv_2310_19809/MultigridConvergence.lean) |
| `NOwNeuron.tex` & complexity prose | Discrete `MgNO` architecture & $O(\log(d) n^2 L)$ / $O(d^2 n^2 L)$ complexity | [`MgNOArch`](Papers/arxiv_2310_19809/MgNO.lean), [`ConcreteMgNOArch.totalParamCount_le`](Papers/arxiv_2310_19809/BoundaryDiscretization.lean), [`ConcreteMgNOArch.totalFlopCount_le`](Papers/arxiv_2310_19809/BoundaryDiscretization.lean) |
| `NOwNeuron.tex` (boundary discretization) | Dirichlet, Neumann, and periodic preservation (`B¹ = 0`) & sharpness | [`vanishesOnBoundary_eval_dirichletConcrete`](Papers/arxiv_2310_19809/BoundaryDiscretization.lean), [`exists_b1_nonzero_breaks_dirichlet_bc`](Papers/arxiv_2310_19809/MgNO.lean), [`hasZeroNormalDiff_eval_neumannReflectConcrete`](Papers/arxiv_2310_19809/BoundaryDiscretization.lean), [`exists_b1_nonzero_breaks_neumann_bc`](Papers/arxiv_2310_19809/MgNO.lean), [`eval_shiftGrid2D_periodicCoarsest`](Papers/arxiv_2310_19809/BoundaryDiscretization.lean), [`eval_even_shiftGrid2D_dyadicPeriodic`](Papers/arxiv_2310_19809/BoundaryDiscretization.lean) |
| `Appendix_Approx.tex` | Concrete Courant $\mathcal P_1$ Dirichlet Poisson multigrid example | [`dirichletPoissonMatrix_eq_reindex`](Papers/arxiv_2310_19809/DirichletExample.lean), [`inner_dirichletLaplacian2DCLM_eq_energyNorm_sq`](Papers/arxiv_2310_19809/DirichletExample.lean), [`one_sub_richardsonSmootherMatrix_mul_eq_sq`](Papers/arxiv_2310_19809/DirichletExample.lean), [`amgCoarseMatrix_courant_dirichletPoissonMatrix`](Papers/arxiv_2310_19809/DirichletExample.lean), [`energyQuad_dirichletPoissonMatrixHierarchy_error_le`](Papers/arxiv_2310_19809/DirichletExample.lean), [`energyNorm_sub_dirichletPoissonVCycle_iterSolve_zero_le`](Papers/arxiv_2310_19809/DirichletExample.lean), [`dirichletTwoLevel_rate_le_49_div_64`](Papers/arxiv_2310_19809/DirichletExample.lean) |

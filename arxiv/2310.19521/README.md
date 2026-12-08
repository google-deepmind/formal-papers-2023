# Maximum principle preserving time implicit DGSEM for linear scalar hyperbolic conservation laws

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of the mathematical definitions, lemmas, theorems, algorithms, and
appendices of Riccardo Milani, Florent Renac, and Jean Ruel, *Maximum principle preserving time
implicit DGSEM for linear scalar hyperbolic conservation laws* (`arXiv:2310.19521`), verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero
extra axioms.

## Source & Attribution

- **Title**: *Maximum principle preserving time implicit DGSEM for linear scalar hyperbolic conservation laws*
- **Author(s)**: Riccardo Milani, Florent Renac, Jean Ruel
- **Copyright**: Copyright © 2023 Riccardo Milani, Florent Renac, Jean Ruel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19521 (`arXiv:2310.19521v1`); arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: All compiled mathematical definitions, lemmas, theorems, remarks, algorithms, and appendices in `arXiv:2310.19521` are formalized on canonical Gauss–Lobatto–Legendre quadrature, SBP differentiation, Lagrange interpolation, Kronecker product, M-matrix, and Woodbury matrix carriers:
  - Section 2.2: GLL differentiation matrix `D`, generalized derivatives `D^{(α)}`, nilpotency `D^{p+1} = 0`, resolvent `(I - y D)⁻¹`, kernel and rank `p`, generalized telescoping, discrete integration, and SBP identities.
  - Section 3: 1D backward-Euler upwind DGSEM scheme, cell-average balance, discrete square-entropy inequality, existence and uniqueness, M-matrix characterizations (`th:M-matrix2`, `th:M-matrixCorr`), positivity-implies-MP equivalence (`th:PP_implies_MP`), existence of finite `λ_min(p)` (`th:lemme_lambda_min`), Theorem `th:MP_preservation_CFL`, exact Table 1 bounds for `p = 1, 2`, Remarks on linear hyperbolic systems, geometric source terms (`rk:adv_reac_pbs`), and Dirichlet boundary conditions (`rk:Dirichlet_BC`), unconditional invertibility and Sherman–Morrison inverse of 1D diagonal blocks (`eq:1D_diag_blocks`), and global 1D system solution via Algorithm 1 (`algo:invert_A1d`).
  - Section 4 & Appendix B: 2D backward-Euler DGSEM scheme, Kronecker vector form, cell-average balance, discrete `L^2` stability, graph viscosity conservation and dissipation, Lemma `th:Mmat_condition_on_GV` (2D LO M-matrix maximum principle) with exact Table 2 lower bounds for `p = 1, 2`, 2D FCT limiter (`sec:FCT_limiter`) with cell-average bounds and conservation, explicit eigenpairs and unconditional complex diagonalization of `L_cal` (`sec:1D_building_blocks`, via the Legendre ODE and polynomial separability), 2D HO diagonal block inversion (`eq:inverse_L2d`), and 2D LO diagonal block Woodbury inversion via Algorithm 2 (`algo:invert_L2d^v`).
  - Section 5.1: Zhang–Shu linear scaling limiter (`eq:pos_limiter`) preserving cell averages and enforcing nodal bounds `[m, M]`.
  - Appendix A & Appendix C: 2D and 3D difference-matrix nilpotency (`D_{2d}^{2p+1} = 0`, `D_{3d}^{3p+1} = 0`), 3D HO/LO schemes and M-matrix maximum principle, 3D FCT limiter with cell-average bounds and conservation, and 3D HO/LO diagonal block inversion via Algorithm 3 (`algo:invert_L3d^v`).
- **Non-theorem content**: Empirical benchmark tables, floating-point convergence plots, and Python/NumPy runtime timings in Section 5.2–5.3 and Appendix B.2 are computational illustrations rather than mathematical theorems and are outside the formal theorem inventory. The `p = 1, 2` exact algebraic entries of Table 1 and Table 2 are formally proved.
- **Verified source discrepancies**: Three minor formula discrepancies in the compiled source (intermediate formula at Section 3.4 line 834; non-uniform mesh conservation weight in Section 4.3 and Appendix C.2; omitted sign and CFL factors in Appendix C.2 3D FCT fluxes) are documented with compiling counterexamples and sharp repairs in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Paper Section(s) | Key Formalized Results |
|---|---|---|
| `Papers/arxiv_2310_19521/` | Umbrella | Re-exports all 10 submodules |
| `Papers/arxiv_2310_19521/Defs.lean` | Sec. 2–5.1, App. A–C | Shared definitions (`lagrangePoly`, `genDiffMatrix`, `calDMatrix`, `calLMatrix`, `blockL1D`, `IsDGSEM1DSolution`, `IsDGSEM2DSolution`, `IsDGSEM3DSolution`, `graphViscosity2D/3D`, `graphViscosityMinCoeff`, `blockL2D/2D0/2Dv`, `blockL3D/3D0/3Dv`, `linearScalingLimiter`) |
| `Papers/arxiv_2310_19521/LagrangeDiff.lean` | Sec. 2.2, 3.2, 4.1, App. A, C.1 | `gllDiffMatrix_pow_succ_eq_zero`, `calDMatrix_eq_inv`, `rank_gllDiffMatrix`, `genDiffMatrix_last_last_pos`, `sum_weight_mul_genDiffMatrix`, `gll_sbp_entry`, `isNonsingularMMatrix_iff_semi_positive`, `isNonsingularMMatrix_of_strictlyRowDiagDominant`, `diffMatrix2D_pow_eq_zero`, `inv_one_sub_diffMatrix2D`, `diffMatrix3D_pow_eq_zero` |
| `Papers/arxiv_2310_19521/OneDimMP.lean` | Sec. 3.1, 3.3, 5.1 | `discrete_entropy_ineq_1D`, `existsUnique_isDGSEM1DSolution`, `positivity_implies_mp_1D`, `cellAvg1D_linear_system`, `cellAvg1D_matrix_isNonsingularMMatrix`, `exists_lambda_min_mpp`, `dgsem1D_cellAvg_mp`, `exists_lambda_min_dgsem1D_cellAvg_mp`, `satisfiesStrictMPPCond_one`, `satisfiesMPPCond_two_iff`, `hyperbolic_system_roe_decouple`, `dgsem1D_geometric_source_positivity`, `dgsem1D_dirichlet_cellAvg_mp`, `linearScalingLimiter_preserves_avg`, `linearScalingLimiter_mem_Icc` |
| `Papers/arxiv_2310_19521/OneDimLinearSystem.lean` | Sec. 3.4 | `isUnit_blockL1D`, `isUnit_blockL1D_mul_massMatrix1D`, `blockL1D_inv_sherman_morrison`, `blockL1D_mul_massMatrix1D_inv`, `blockL1D_inv_last_zero`, `isUnit_globalMatrix1D`, `algo_invert_A1d_denom_ne_zero`, `algo_invert_A1d_correct`, `uniform_W_last_entry`, `erratum_L834_counterexample` |
| `Papers/arxiv_2310_19521/CalLEigen.lean` | Sec. 4.4.1, App. B.1 | `calLMatrixC_eigenpair_iff`, `calLMatrixC_eigenvalue_re_neg`, `calLEigenPolyReal_ode`, `exists_calL_diagonalization`, `blockL1D_diagonalization` |
| `Papers/arxiv_2310_19521/TwoDimGraphViscosity.lean` | Sec. 4.1–4.2 | `graphViscosity2D_eq_kronecker`, `isDGSEM2DSolution_iff_kronecker`, `sum_graphViscosity2D_eq_zero`, `dotProduct_graphViscosity2D_nonneg`, `cellAvg2D_eq_of_isDGSEM2DSolution`, `discrete_entropy_ineq_2D`, `globalMatrix2D_isNonsingularMMatrix`, `dgsem2D_gv_mp`, `blockL2Dv_mul_mass_isNonsingularMMatrix`, `graphViscosityMinCoeff_one`, `graphViscosityMinCoeff_two` |
| `Papers/arxiv_2310_19521/TwoDimFCT.lean` | Sec. 4.3 | `cellAvg2D_ho_sub_lo_eq_sum_fctFlux`, `cellAvg2D_fctLimitedDOF2D`, `cellAvg2D_fctLimitedDOF2D_mem_Icc`, `sum_vol_cellAvg2D_fctLimitedDOF2D_eq`, `sum_cellAvg2D_fctLimitedDOF2D_eq_uniform`, `erratum_nonuniform_2D_conservation_counterexample` |
| `Papers/arxiv_2310_19521/BlockInversion2D.lean` | Sec. 4.4.2–4.4.3, App. B.1 | `blockL2D_diagonalization`, `isUnit_blockL2D`, `blockL2D_mul_mass_inv_eq`, `blockL2Dv_eq_sub_uv_vv`, `blockL2D0_diagonalization`, `isUnit_blockL2Dv`, `isUnit_capacitance2D`, `blockL2Dv_inv_woodbury`, `algo_invert_L2d_v_step1_eq`, `algo_invert_L2d_v_step2_eq`, `algo_invert_L2d_v_correct` |
| `Papers/arxiv_2310_19521/ThreeDimGraphViscosity.lean` | App. C.1–C.2 | `graphViscosity3D_eq_kronecker`, `isDGSEM3DSolution_iff_kronecker`, `sum_graphViscosity3D_eq_zero`, `dotProduct_graphViscosity3D_nonneg`, `cellAvg3D_eq_of_isDGSEM3DSolution`, `blockL3Dv_mul_mass_isNonsingularMMatrix`, `globalMatrix3D_isNonsingularMMatrix`, `dgsem3D_gv_mp`, `cellAvg3D_ho_sub_lo_eq_sum_fctFlux`, `cellAvg3D_fctLimitedDOF3D`, `cellAvg3D_fctLimitedDOF3D_mem_Icc`, `sum_vol_cellAvg3D_fctLimitedDOF3D_eq`, `sum_cellAvg3D_fctLimitedDOF3D_eq_uniform`, `erratum_3D_fct_flux_missing_sign_cfl_counterexample` |
| `Papers/arxiv_2310_19521/BlockInversion3D.lean` | App. C.3 | `blockL3D_diagonalization`, `isUnit_blockL3D`, `blockL3D_mul_mass_inv_eq`, `blockL3Dv_eq_sub_uv_vv`, `blockL3D0_diagonalization`, `isUnit_blockL3Dv`, `isUnit_capacitance3D`, `blockL3Dv_inv_woodbury`, `algo_invert_L3d_v_step1_eq`, `algo_invert_L3d_v_step2_eq`, `algo_invert_L3d_v_correct` |

## Verification

Build and check this formalization with:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_19521'
```

## Formalization Notes

Source: Riccardo Milani, Florent Renac, Jean Ruel, *Maximum principle preserving time implicit
DGSEM for linear scalar hyperbolic conservation laws* (`arXiv:2310.19521`,
`article_DGSEM_implicite_scalar_eqn.tex`).

Three minor formula discrepancies were identified during formalization. Each is accompanied by a
compiling counterexample on the paper's exact GLL/DGSEM carriers and a formally proved sharp repair
under standard Lean axioms.

---

### 1. Intermediate formula for `({\bf L}_{1d}^{-1})_{p0}` and `{\bf e}_{N_x}^p \cdot {\bf W}` (Section 3.4, line 834)

- **Compiled location**: Section 3.4 (`sec:1D_linear_sys_solution`), paragraph following Algorithm 1
  (`algo:invert_A1d`), line 834 of `article_DGSEM_implicite_scalar_eqn.tex`.
- **Printed statement**: On a uniform mesh (`\lambda_i = \lambda`), the text writes
  `{\bf e}_{N_x}^p \cdot {\bf W} = \lambda^{N_x - 1} (\frac{1}{\omega_p} ({\bf L}_{1d}^{-1})_{p0})^{N_x}`
  with
  `({\bf L}_{1d}^{-1})_{p0} = \frac{2}{\omega_p}(1 - \frac{2\lambda}{\omega_p + 2\lambda {\cal D}_{pp}} {\cal D}_{pp}) {\cal D}_{p0} = \frac{2\lambda {\cal D}_{p0}}{\omega_p + 2\lambda {\cal D}_{pp}}`.
- **Discrepancy**: From the Sherman–Morrison formula on line 815,
  `({\bf L}_{1d}^{-1})_{p0} = (1 - \frac{2\lambda {\cal D}_{pp}}{\omega_p + 2\lambda {\cal D}_{pp}}) {\cal D}_{p0} = \frac{\omega_p {\cal D}_{p0}}{\omega_p + 2\lambda {\cal D}_{pp}}`,
  without the leading factor `2 / \omega_p` and with numerator `\omega_p {\cal D}_{p0}` instead of
  `2\lambda {\cal D}_{p0}`. Moreover, since `{\bf M}^{-1} = \mathrm{diag}(2/\omega_0, \dots, 2/\omega_p)`,
  each step contributes `2 / \omega_p` from `{\bf M}^{-1}`, yielding
  `{\bf e}_{N_x}^p \cdot {\bf W} = \lambda^{N_x - 1} (\frac{2}{\omega_p} ({\bf L}_{1d}^{-1})_{p0})^{N_x} = \lambda^{N_x - 1} (\frac{2 {\cal D}_{p0}}{\omega_p + 2\lambda {\cal D}_{pp}})^{N_x}`,
  and hence `\lambda ({\bf e}_{N_x}^p \cdot {\bf W}) = (\frac{2\lambda {\cal D}_{p0}}{\omega_p + 2\lambda {\cal D}_{pp}})^{N_x}`.
- **Counterexample**: `Papers.arxiv_2310_19521.erratum_L834_counterexample` in
  `Papers/arxiv_2310_19521/OneDimLinearSystem.lean` shows that for `p = 1` and `\lambda = 1`
  (where `\omega_1 = 1`, `{\cal D}_{11} = 2`, `{\cal D}_{10} = 1`), the true entry is
  `({\bf L}_{1d}^{-1})_{1,0} = 1/5`, whereas the printed expression evaluates to `2/5 \neq 1/5`.
- **Repaired statements**: `blockL1D_inv_last_zero`, `uniform_W_last_entry`, and
  `algo_invert_A1d_denom_ne_zero` in `Papers/arxiv_2310_19521/OneDimLinearSystem.lean` prove the
  exact identities and establish `1 - \lambda_1 ({\bf e}_{N_x}^p \cdot {\bf W}) \neq 0` on
  arbitrary (possibly non-uniform) meshes for all `p \geq 1` and `\lambda_i > 0`.

---

### 2. Unweighted global conservation and flux skew-symmetry on non-uniform grids (Section 4.3, lines 1045 & 1078; Appendix C.2, line 1990)

- **Compiled location**: Section 4.3 (`sec:FCT_limiter`), lines 1045 and 1078, and Appendix C.2,
  line 1990 of `article_DGSEM_implicite_scalar_eqn.tex`.
- **Printed statement**: Having introduced general non-uniform Cartesian cells
  `|\kappa_{ij}| = \Delta x_i \Delta y_j` with `\lambda_{x_i} = c_x \Delta t / \Delta x_i`,
  `\lambda_{y_j} = c_y \Delta t / \Delta y_j`, the text asserts literal flux skew-symmetry
  `A_{ij}^{(i-1)j} = -A_{(i-1)j}^{ij}` and unweighted global conservation
  `\sum_{ij} \langle u_h^{(n+1)}\rangle_{ij} = \sum_{ij} \langle u_h^{(n)}\rangle_{ij}`
  (and similarly in 3D at line 1990).
- **Discrepancy**: Since `A_{ij}^{(i-1)j}` carries `\lambda_{x_i} = c_x \Delta t / \Delta x_i`
  while `A_{(i-1)j}^{ij}` carries `\lambda_{x_{i-1}} = c_x \Delta t / \Delta x_{i-1}`, the fluxes
  satisfy volume-weighted skew-symmetry
  `|\kappa_{ij}| A_{ij}^{(i-1)j} = -|\kappa_{(i-1)j}| A_{(i-1)j}^{ij}` and the scheme conserves
  the physical integral (volume-weighted sum)
  `\sum_{ij} \Delta x_i \Delta y_j \langle u_h^{(n+1)}\rangle_{ij} = \sum_{ij} \Delta x_i \Delta y_j \langle u_h^{(n)}\rangle_{ij}`.
  Unweighted sum conservation and literal flux skew-symmetry hold on uniform grids
  (`\Delta x_i = \Delta x`, `\Delta y_j = \Delta y`) but fail on non-uniform grids.
- **Counterexample**: `Papers.arxiv_2310_19521.erratum_nonuniform_2D_conservation_counterexample`
  in `Papers/arxiv_2310_19521/TwoDimFCT.lean` exhibits an explicit `p = 1` periodic 2D solution on
  a `2 \times 1` non-uniform grid (`\lambda_x = (1, 2)`, `\lambda_y = (1)`, `d_{LO} = 1 = d_{\min}(1)`)
  where both `A_{0,0}^{1,0} \neq -A_{1,0}^{0,0}` and
  `\sum_{i,j} \langle u_{h,LO}^{(n+1)}\rangle_{ij} \neq \sum_{i,j} \langle u_h^{(n)}\rangle_{ij}`.
- **Repaired statements**: `sum_vol_cellAvg2D_fctLimitedDOF2D_eq` and
  `sum_cellAvg2D_fctLimitedDOF2D_eq_uniform` in `Papers/arxiv_2310_19521/TwoDimFCT.lean` (and their
  3D counterparts `sum_vol_cellAvg3D_fctLimitedDOF3D_eq` and
  `sum_cellAvg3D_fctLimitedDOF3D_eq_uniform` in
  `Papers/arxiv_2310_19521/ThreeDimGraphViscosity.lean`) prove exact volume-weighted conservation on
  arbitrary non-uniform Cartesian meshes and unweighted conservation on uniform meshes.

---

### 3. Omitted minus signs and CFL factors in the 3D FCT antidiffusive fluxes (Appendix C.2, lines 1974–1976)

- **Compiled location**: Appendix C.2 (`app:3D_DGSEM_scheme`), lines 1974–1976 of
  `article_DGSEM_implicite_scalar_eqn.tex`.
- **Printed statement**: The 3D FCT antidiffusive fluxes are printed as
  `A_{ijk}^{(i+1)jk} = -A_{(i+1)jk}^{ijk} = \sum_{0\leq m,r\leq p} \frac{\omega_m\omega_r}{4}(U_{ijk,HO}^{pmr,n+1} - U_{ijk,LO}^{pmr,n+1})`
  (and analogously for `A_{ijk}^{i(j+1)k}` and `A_{ijk}^{ij(k+1)}`).
- **Discrepancy**: Comparing with the 3D cell-average balance equation and the explicit 3D interface
  update immediately above (lines 1957–1959), as well as the 2D counterpart in Section 4.3 (lines
  1038–1040), the positive-face fluxes require both the CFL factor (`\lambda_{x_i}`, `\lambda_{y_j}`,
  `\lambda_{z_k}`) and a minus sign:
  `A_{ijk}^{(i+1)jk} = -\lambda_{x_i} \sum_{m,r} \frac{\omega_m\omega_r}{4}(U_{ijk,HO}^{pmr,n+1} - U_{ijk,LO}^{pmr,n+1})`,
  while the negative-face flux is
  `A_{ijk}^{(i-1)jk} = +\lambda_{x_i} \sum_{m,r} \frac{\omega_m\omega_r}{4}(U_{(i-1)jk,HO}^{pmr,n+1} - U_{(i-1)jk,LO}^{pmr,n+1})`
  (and analogously in `y` and `z`). Without the minus sign and CFL factors, the flux decomposition
  `\langle u_{h,HO}^{(n+1)}\rangle_{ijk} - \langle u_{h,LO}^{(n+1)}\rangle_{ijk} = \sum_{(l,m,r)\in\mathcal{S}(i,j,k)} A_{ijk}^{lmr}`
  fails even on a uniform grid.
- **Counterexample**:
  `Papers.arxiv_2310_19521.erratum_3D_fct_flux_missing_sign_cfl_counterexample` in
  `Papers/arxiv_2310_19521/ThreeDimGraphViscosity.lean` exhibits an explicit `p = 1` periodic 3D
  solution on a `2 \times 1 \times 1` uniform grid (`\lambda_x = \lambda_y = \lambda_z = 2`,
  `d_{LO} = 1 = d_{\min}(1)`) for which the literal printed fluxes violate
  `\langle u_{h,HO}^{(n+1)}\rangle_{0,0,0} - \langle u_{h,LO}^{(n+1)}\rangle_{0,0,0} = \sum A_{0,0,0}^{\mathrm{face}}`.
- **Repaired statements**: `cellAvg3D_ho_sub_lo_eq_sum_fctFlux`, `cellAvg3D_fctLimitedDOF3D`, and
  `cellAvg3D_fctLimitedDOF3D_mem_Icc` in `Papers/arxiv_2310_19521/ThreeDimGraphViscosity.lean` prove
  exact flux decomposition, consistency with the explicit 3D interface update (lines 1957–1959),
  and cell-average maximum-principle preservation with the corrected fluxes.

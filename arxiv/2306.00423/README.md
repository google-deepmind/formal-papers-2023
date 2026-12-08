# Lean 4 Formalization of `arXiv:2306.00423`

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: *A provably stable numerical method for the anisotropic diffusion equation in confined magnetic fields*  
**Authors**: Dean Muir, Kenneth Duru, Matthew Hole, Stuart Hudson  
**Source**: `arXiv:2306.00423v4` (`https://arxiv.org/abs/2306.00423`, submitted 2023-06-01, revised 2025-02-12; `main.tex`, manuscript date April 2024)  
**Namespace**: `Papers.arxiv_2306_00423`  
**Package modules**: `Papers/arxiv_2306_00423/`

## Scope

This formalization uses canonical matrix, Euclidean-space, calculus, and SBP/Krylov infrastructure from `Mathlib` and `PaperLib` (`SummationByParts.{Operator, PeriodicSAT, FiniteDifferenceSBP}`, `LinearAlgebra.Krylov.ConjugateGradient`, `LinearAlgebra.RestrictedAdditiveSchwarz`).

- All sound continuous, semi-discrete, and fully-discrete definitions, benchmarks, and theorems of `main.tex` (v4, §2–§4, Appendices A–D) are formalized and proved, together with non-vacuity witnesses and adjusted statements for localized parameter and algorithmic discrepancies.
- **Theorem 3.5** (`theo:fully-discrete_stability_split_form`, `main.tex:662-671`, fourth theorem of §3 under shared `theorem`/`lemma` numbering with Lemma 3.2) does not hold as stated (or under any time-uniform constant bound). Rather than emitting conditional wrappers, it is negated in `Papers.arxiv_2306_00423.Errata` under all standing and local hypotheses (`Papers.arxiv_2306_00423.thm35_split_stability_disproof`, `Papers.arxiv_2306_00423.thm35_split_stability_unbounded_blowup`, and `Papers.arxiv_2306_00423.thm35_perm_singleStep_normH_disproof`); see [Formalization Notes](#formalization-notes).
- Note on numerical sections: §4.1–§4.2 verify the exact PDEs, boundary/initial conditions, divergence/contour identities, Table 1 parameter suites, and asymptotic $\kappa_\perp \to 0$ limit; numerical convergence plots (`data_MMS_DP_*.csv`, `data_NB_*.csv`, `data_SingleIslandField_*.csv`, Figs. 2–6) and the qualitative periodic-slab simulation (§4.4, Fig. 7) are empirical figures rather than theorem statements.

## Formalization Notes

All line citations below refer to the compiled source `main.tex` (`arXiv:2306.00423v4`). Every formal counterexample and non-vacuity witness lives inside `namespace Papers.arxiv_2306_00423` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and retains all standing and local hypotheses of the paper's compiled statements (`Papers.arxiv_2306_00423.exists_standingHypotheses_sbp21`).

### 1. Counterexample to Key Result as Stated

#### Theorem 3.5 (`theo:fully-discrete_stability_split_form`, `main.tex:662-671`)

- **Compiled claim**: Under $\mathbf{H}$-dissipativity of $\mathbf{P}_\perp$, $1/2 \le \theta \le 1$, and $\|\mathbf{P}_f\|_{l_2} \le 1$, $\|\mathbf{P}_b\|_{l_2} \le 1$, the split fully-discrete scheme (`main.tex:636-646`, using $\mathbf{P}_\parallel = -\tau_\parallel\kappa_\parallel\mathbf{H}^{-1}(\mathbf{I} - \frac{1}{2}[\mathbf{P}_f + \mathbf{P}_b])$) satisfies $\|\mathbf{u}^l\| \le \|\mathbf{f}\|$ for all $l \ge 0$ and $\Delta t_l > 0$ (when $\mathbf{g} = 0$, $\mathbf{F} = 0$). (The proof at `main.tex:705` concludes $\|\mathbf{u}^l\|_{\mathbf{H}} \le \|\mathbf{f}\|_{\mathbf{H}}$.)
- **Note**: In Stage 2 (`main.tex:690-706`), multiplying by $(\mathbf{u}^{l+1})^T(\mathbf{H} + \Delta t\tau_\parallel\kappa_\parallel\mathbf{I})$ yields contraction only in the $\mathbf{G}_\parallel$-norm ($\mathbf{G}_\parallel = \mathbf{H} + \Delta t\tau_\parallel\kappa_\parallel\mathbf{I}$), i.e., $\|\mathbf{u}^{l+1}\|_{\mathbf{G}_\parallel} \le \|\mathbf{u}^{l+1/2}\|_{\mathbf{G}_\parallel}$. However, `main.tex:701` claims $\|\mathbf{u}^{l+1}\|_{\mathbf{G}_\parallel} \le \|\mathbf{u}^{l+1/2}\|_{\mathbf{G}_\parallel} \iff \|\mathbf{u}^{l+1}\|_{\mathbf{H}} \le \|\mathbf{u}^{l+1/2}\|_{\mathbf{H}}$, which does not hold when SBP weights are non-uniform because $\mathbf{H}$ and $\mathbf{I}$ are not proportional (`splitStep_stage2_normH_le` proves only $\|\mathbf{u}^{l+1}\|_H \le (\beta/\alpha)\|\mathbf{u}^{l+1/2}\|_H$). Consequently, Stage 2 can strictly increase $\|\cdot\|_H$ (even when $\mathbf{\Pi}_f = \mathbf{\Pi}_b = \mathbf{I}$), and coupling Stage 1 and Stage 2 produces exponential growth. No downstream results in `main.tex` depend on `theo:fully-discrete_stability_split_form` (zero downstream results omitted; no subsequent theorem in `main.tex` relies on Theorem 3.5).
- **Lean 4 counterexamples (`Errata.lean`)**:
  - `Papers.arxiv_2306_00423.thm35_split_stability_disproof`: on a genuine $3 \times 2$ `sbp21` grid over $[0, 2] \times [0, 1]$ with repaired $\mathbf{P}_\perp$ (`(-(H2d * Pperp)).PosSemidef`), $\theta = 1/2$, $\Delta t = 1$, $\tau_\parallel = \kappa_\parallel = 1$, and symmetric rank-1 orthogonal projection $\mathbf{\Pi}_f = \mathbf{\Pi}_b$ ($\|\mathbf{\Pi}_f\|_{l_2} = 1$), $\mathbf{u}^1 = (86/85)\mathbf{f}$ grows strictly in both $\|\cdot\|_H$ and $\|\cdot\|_{l_2}$.
  - `Papers.arxiv_2306_00423.thm35_split_stability_unbounded_blowup`: iterating that eigenmode gives $\|\mathbf{u}^l\| = (86/85)^l \|\mathbf{f}\|$ in both norms, refuting any uniform constant bound $C$.
  - `Papers.arxiv_2306_00423.thm35_perm_singleStep_normH_disproof`: with $\mathbf{\Pi}_f = \mathbf{\Pi}_b = \mathbf{I}$, $\theta = 1$, $\Delta t = 1/10$, $\tau_\parallel = 50$, $\kappa_\parallel = 1$, and column-swap permutations $\sigma_f = \sigma_b$, $\|\mathbf{f}\|_H^2 = 127008 < 159422 = \|\mathbf{u}^1\|_H^2$.
- **Sound partial statements retained (`ParallelAndStability.lean`)**: Stage 1 $\mathbf{H}$-contraction (`splitStep_stage1_normH_le` for all $\theta \ge 1/2$), Stage 2 $\mathbf{G}_\parallel$-contraction (`splitStep_stage2_normG_le`), sharp $\beta/\alpha$ Stage 2, single-step, and multi-step bounds (`splitStep_stage2_normH_le`, `splitStep_stage2_normL2_le_sharp`, `splitStep_singleStep_normH_le`, `splitStep_multiStep_normH_le`, `splitStep_singleStep_normL2_le`, `splitStep_multiStep_normL2_le`, `splitStep_singleStep_perpMat_normL2_le`), grid alignment (`splitStep_aligned_eq`), and the $\kappa_\perp = 0$ asymptotic limit (`splitStep_kappaPerp_zero`).

### 2. Amended Statement Discrepancies

#### 2.1 Theorem 3.1 (`thm:spsd_perpendicular_diffution_operator`, `main.tex:424-431, 1553-1662`)

- **Compiled claim**: States $\mathbf{P}_\perp = -\mathbf{H}^{-1}\mathbf{A}_\perp$ with $\mathbf{A}_\perp = \mathbf{A}_\perp^T \succeq 0$ for $\tau_{x,1} = -1$, $\tau_{x,0} = -(1 + \tau_{x,2})$ ($\tau_{x,2} \ge 0$), $\tau_{y,1} = -\tau_{y,2} = 1/2$, and $\tau_{y,0} = -\kappa_\perp / (2 h_1)$.
- **Discrepancies**:
  1. For `SAT_x` (`main.tex:408-410`), symmetry and completing the square against $+(\mathbf{D}_x - \mathbf{H}_x^{-1}\mathbf{B}_x)^T \mathbf{H}(\mathbf{D}_x - \mathbf{H}_x^{-1}\mathbf{B}_x)$ (`main.tex:1578-1589`) require $\tau_{x,1} = +1$ rather than $-1$.
  2. For `SAT_y` (`main.tex:411-413`), symmetry against $\mathbf{B}_y \mathbf{D}_y$ requires $\tau_{y,1} = -1/2$ and $\tau_{y,2} = +1/2$ rather than $\tau_{y,1} = -\tau_{y,2} = 1/2$.
  3. The periodic penalty $\tau_{y,0}$ in Theorem 3.1 (`main.tex:426`) omits $\Delta y$ and $\max$ (correctly included in Appendix A at `main.tex:1655`, $\tau_{y,0} \le -\frac{\kappa_\perp}{2\Delta y}\max(1/h_{n_y}, 1/h_1)$; sharp threshold $-\frac{\kappa_\perp}{4\Delta y}(h_1^{-1} + h_{n_y}^{-1})$). In addition, `main.tex:412, 1567` include an extra $\kappa_\perp$ factor on the $\tau_{y,0}$ term, whereas `main.tex:426, 1591, 1615, 1639, 1655` absorb $\kappa_\perp$ into $\tau_{y,0}$; both counterexamples below use $\kappa_\perp = 1$, where both conventions agree identically.
- **Lean 4 counterexamples and repairs**:
  - `Papers.arxiv_2306_00423.literal_thm31_disproof` (`Errata.lean`): on a $2 \times 3$ `sbp21` grid over $[0, 1] \times [0, 1/5]$ ($\Delta x = 1, \Delta y = 1/10, \kappa_\perp = 1$), literal parameters give $\mathbf{A}_{\mathrm{lit}}^T \ne \mathbf{A}_{\mathrm{lit}}$ and negative quadratic form $-13/10 < 0$.
  - `Papers.arxiv_2306_00423.literal_thm31_missing_dy_disproof` (`Errata.lean`): even with signs fixed to $\tau_{x,1} = 1, \tau_{y,1} = -1/2, \tau_{y,2} = 1/2$, omitting $\Delta y$ in $\tau_{y,0}$ still yields negative quadratic form $-13/10 < 0$.
  - Amended statements are proved in `perpMat_eq_neg_inv_H2d_mul_sharp` and `perpMat_eq_neg_inv_H2d_mul` (`PerpendicularSBP.lean`).

#### 2.2 Algorithm 1 (`alg:cg`, `main.tex:1688, 1689, 1693`)

- **Compiled claim**: Line `1688` writes the `while` condition with `≤` (`‖r_k‖_H ≤ rtol ‖u_k‖_H`), line `1689` omits $\theta$ in $\mathbf{d}_k^T (\mathbf{H} + \Delta t\mathbf{A}_\perp)\mathbf{d}_k$, and line `1693` writes $\beta_k = r_k A r_k / d_k A d_k$ after overwriting $\mathbf{r}_k$.
- **Note**: Line `1688` flips the stopping inequality (`>`), and line `1693` breaks $(\mathbf{H}\mathbf{A})$-conjugacy $\mathbf{d}_{k+1}^T \mathbf{H}\mathbf{A}\mathbf{d}_k = 0$ on general SPD systems.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2306_00423.alg1_cg_beta_conjugacy_disproof` (`Errata.lean`) refutes both pre- and post-update readings of line `1693` and the `≤` loop guard on $\mathrm{diag}(1, 2, 4)$ in $\mathbb{R}^3$; repaired invariants $\beta_k = (\mathbf{r}_{k+1}^T \mathbf{H} \mathbf{M} \mathbf{d}_k)/(\mathbf{d}_k^T \mathbf{H} \mathbf{M} \mathbf{d}_k) = (\mathbf{r}_{k+1}^T \mathbf{H} \mathbf{r}_{k+1})/(\mathbf{r}_k^T \mathbf{H} \mathbf{r}_k)$ and CG convergence in the $\mathbf{H}$-weighted norm are proved in `BenchmarksAndCG.lean`.

### 3. Minor Typographical Notes

- `main.tex:212`: writes $\left.\partial u/\partial z\right|_{y_R}$ in place of $\left.\partial u/\partial z\right|_{z_R}$.
- `main.tex:373`: writes $B_{n_x} = \mathbf{e}_{n_y}\mathbf{e}_{n_x}^T$ in place of $B_{n_y} = \mathbf{e}_{n_y}\mathbf{e}_{n_y}^T$ (correct at `main.tex:391`).
- `main.tex:637`: writes $\theta\Delta t\mathbf{F}^l + (1 - \theta)\Delta t\mathbf{F}^{l+1/2}$ for the forcing weights in the $\theta$-method Stage 1 step (`IsSplitStep` follows the literal equation).
- `main.tex:1489`: writes $d\psi/d\zeta = \partial\chi/\partial\zeta$ in place of $\partial\chi/\partial\theta$.
- `main.tex:1717-1735`: Appendix C omits the $1/2$ factor in interior rows of $D_x$, omits the factor $2$ on $[K_x]_i$ in $M^{(k)}_{i,i}$, and writes $[D_{xx}^{(k)}]_1 = [D_{xx}^{(k)}]_N = 0$.

## Source & Attribution

- **Title**: *A provably stable numerical method for the anisotropic diffusion equation in confined magnetic fields*
- **Author(s)**: Dean Muir, Kenneth Duru, Matthew Hole, Stuart Hudson
- **Copyright**: Copyright © 2023–2025 Dean Muir, Kenneth Duru, Matthew Hole, Stuart Hudson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00423 (`arXiv:2306.00423v4`); arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from `arXiv:2306.00423v4`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Inventory

| Module | Contents | Key Declarations |
|:--- |:--- |:--- |
| [Defs.lean](Papers/arxiv_2306_00423/Defs.lean) | Continuous tensor/norms, 1D compatible 2nd-deriv SBP, 2D Kronecker operators, SATs, v4 `paraMat`, `IsSplitStep` | `diffTensor3D`, `gradParallel`, `gradPerp`, `IsCompatibleSecondDerivSBP`, `compatibleSecondDerivOp`, `H2d`, `Ih2d`, `normH`, `normL2`, `perpMat`, `paraMat`, `IsSplitStep` |
| [ContinuousADE.lean](Papers/arxiv_2306_00423/ContinuousADE.lean) | §2 3D splitting, spatially varying $\mathbf{B}$ divergence identities, Theorem 2.1 (`theo:well-posedness`) | `diffTensor3D_posDef`, `diffTensor3D_mulVec_eq_splitting`, `diffTensor3D_mulVec_eq_fullGrad_splitting`, `div3D_diffTensor3D_mulVec_grad3D`, `theo_well_posedness`, `exists_wellPosedness_solution` |
| [ContinuousADE2D.lean](Papers/arxiv_2306_00423/ContinuousADE2D.lean) | Appendix D 2D energy estimate (`theo_well_posedness_appendixD`), §3.3.1 continuous field-line tracing | `contL2Inner_laplacian_eq`, `hasDerivAt_contL2NormSq`, `theo_well_posedness_appendixD`, `exists_wellPosedness_appendixD_solution`, `contParaAvg`, `contParaOp`, `contParaOp_eq_zero_of_ode_invariant`, `contL2Inner_contParaOp_nonpos` |
| [PerpendicularSBP.lean](Papers/arxiv_2306_00423/PerpendicularSBP.lean) | §3.1 norm equivalence, Appendix A Kronecker identities, Schur matrix, amended Theorem 3.1 (`thm:spsd_perpendicular_diffution_operator`) | `normH_l2_equivalence`, `weightedOpNorm_H2d_le`, `x_part_eq_square`, `schurMat3x3_posSemidef`, `yEnergyMat1D_posSemidef`, `perpMat_eq_neg_inv_H2d_mul_sharp`, `perpMat_eq_neg_inv_H2d_mul`, `exists_repaired_perpMat_sbp21` |
| [ParallelAndStability.lean](Papers/arxiv_2306_00423/ParallelAndStability.lean) | §3.3 Lemma 3.2, Theorem 3.3, nonlinear `tauParaPenalty`, §3.4 Theorem 3.4, §3.5 split-step stability bounds | `parallelOp_l2_opNorm_le_one`, `paraMat_H_energy_bounds`, `paraMat_H_dissipative`, `tauParaPenalty`, `paraMat_H2d_residual_norm_le`, `theo_semiDiscrete_stability`, `splitStep_stage1_normH_le`, `splitStep_stage2_normG_le`, `splitStep_stage2_normH_le`, `splitStep_singleStep_normH_le`, `splitStep_singleStep_normL2_le`, `splitStep_aligned_eq`, `splitStep_kappaPerp_zero` |
| [BenchmarksAndCG.lean](Papers/arxiv_2306_00423/BenchmarksAndCG.lean) | §4.1 MMS (Table 1 parameters), §4.2 NIMROD exact & $\kappa_\perp \to 0$ limit, Appendix B $\mathbf{H}$-norm CG (`alg:cg`) | `mmsExact_solves_pde`, `mmsExact_spatial_params`, `mmsExact_temporal_params`, `mmsExact_benchmark_params`, `nimrodB_dot_grad_nimrodPsi`, `nimrodExact_solves_pde`, `tendsto_nimrodExact_zero`, `H_mul_cgSystemMat_posDef`, `cgIterateH_eq_solve_of_card_le`, `normH_cgIterateH_sub_le_chebyshev`, `algCG_step_invariants` |
| [Errata.lean](Papers/arxiv_2306_00423/Errata.lean) | Joint standing-hypothesis non-vacuity and all formal disproofs under standard Lean axioms | `exists_standingHypotheses_sbp21`, `literal_thm31_disproof`, `literal_thm31_missing_dy_disproof`, `thm35_split_stability_disproof`, `thm35_split_stability_unbounded_blowup`, `thm35_perm_singleStep_normH_disproof`, `alg1_cg_beta_conjugacy_disproof` |

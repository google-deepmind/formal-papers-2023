# Unified $hp$-HDG Frameworks for Friedrichs' PDE Systems (`arXiv:2304.03690v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jau-Uei Chen, Shinhoo Kang, Tan Bui-Thanh, and John N. Shadid, *"Unified
$hp$-HDG Frameworks for Friedrichs' PDE systems"* (`arXiv:2304.03690v1`, 2023-04-07; published in
*Computers & Mathematics with Applications*, 154 (2024), pp. 236–266).

## Source & Attribution

- **Title**: *Unified $hp$-HDG Frameworks for Friedrichs' PDE systems*
- **Author(s)**: Jau-Uei Chen, Shinhoo Kang, Tan Bui-Thanh, John N. Shadid
- **Copyright**: Copyright © 2023 Jau-Uei Chen, Shinhoo Kang, Tan Bui-Thanh, John N. Shadid (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03690 (`arXiv:2304.03690v1`); DOI: https://doi.org/10.1016/j.camwa.2023.12.009; Computers Mathematics with Applications, 154 (2024), pp. 236-266 (Rank #180)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: All mathematical constructions and theoretical results compiled in
  `main.tex` (`arXiv:2304.03690v1`, Sections 2–5 and Appendices A–B)
  are formalized in full generality over arbitrary spatial dimensions `d`, system sizes `m`,
  bounded convex polyhedral cells, and split-sided `hp`-nonconforming mortar meshes.
- **Concrete benchmarks and numerical experiments**: Section 5 formally defines every PDE system,
  domain geometry (including the five-material battery geometry `(E.3)`), boundary datum,
  integrating factor, and separation-of-variables mode for benchmarks `(E.1)–(E.3)`, `(HP.1)`, and
  `(HB.1)` and proves local and global primal/adjoint well-posedness for all of them. Empirical
  `MATLAB` cubature runs, finite-element assembly timings, and numerical error-convergence plots/tables
  (including the 20-term series evaluation in `(HB.1)`) are empirical experiments rather than
  mathematical theorems and are not executed.
- **Source discrepancies**: Several sign, notation, and hypothesis discrepancies in `arXiv:2304.03690v1`
  were identified during formalization; each is documented with a compiling Lean counterexample on
  genuine mesh/PDE objects and a repaired theorem in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Paper Section(s) | Main Contents |
| :--- | :--- | :--- |
| [Papers/arxiv_2304_03690/](Papers/arxiv_2304_03690/) | All | Root umbrella re-exporting all 17 modules |
| [SpectralSplitting.lean](Papers/arxiv_2304_03690/SpectralSplitting.lean) | Sec. 3.3, 5; App. B | `CFC.abs` spectral splitting, `JointlyInjectiveCol`, `d = 3` `(F1.c)` counterexample, closed-form elliptic & convection-diffusion `\|A\|` |
| [ReducedGodunovFlux.lean](Papers/arxiv_2304_03690/ReducedGodunovFlux.lean) | Sec. 3.3.2; App. B | Godunov flux reduction under `(F.1)`/`(F.2)`, Schur Gram invertibility, `σ*` elimination, `eq:flux5` fix |
| [FriedrichsSystem.lean](Papers/arxiv_2304_03690/FriedrichsSystem.lean) | Sec. 2, 3, 5 | `OneFieldFriedrichs`, `TwoFieldFriedrichs`, `(A.1)–(A.6)`, `(A4.a)–(A4.b)` + literal erratum, `(M.1)–(M.2)` admissibility |
| [PolyhedralMesh.lean](Papers/arxiv_2304_03690/PolyhedralMesh.lean) | Sec. 3.1–3.2 | `BdryKind`, `PolyhedralCell` (`box`, `planarTriangle`), `PolyVec`, `cellL2Inner`, Gauss–Green IBP |
| [MortarMesh.lean](Papers/arxiv_2304_03690/MortarMesh.lean) | Sec. 3.1–3.2 | `MortarMesh`, `TraceSpace`, `mortarL2Inner_self_eq_zero_iff`, `IsConnectedToBdry`, `hpNonconMesh` |
| [DiscreteSpaces.lean](Papers/arxiv_2304_03690/DiscreteSpaces.lean) | Sec. 3.1–3.3 | `VolumeSpace`, `TraceProductSpace`, `IsCellwiseC1On`, primal/adjoint finite-dim duality |
| [OneFieldHDGBasic.lean](Papers/arxiv_2304_03690/OneFieldHDGBasic.lean) | Sec. 3.3.1 | One-field Godunov flux, BC equivalence + `eq:Fds_one_hdg_bc` sign repair, global bilinear system |
| [OneFieldHDGWellPosed.lean](Papers/arxiv_2304_03690/OneFieldHDGWellPosed.lean) | Sec. 3.3.1 | One-field local/global conservation, energy identities, local & global well-posedness |
| [TwoFieldHDGBasic.lean](Papers/arxiv_2304_03690/TwoFieldHDGBasic.lean) | Sec. 3.3.2 | Two-field reduced HDG flux, Dirichlet/Neumann/Robin BC equivalence, variational equations |
| [TwoFieldHDGEnergy.lean](Papers/arxiv_2304_03690/TwoFieldHDGEnergy.lean) | Sec. 3.3.2 | Two-field local/global conservation and cell/local/global energy identities |
| [TwoFieldHDGWellPosed.lean](Papers/arxiv_2304_03690/TwoFieldHDGWellPosed.lean) | Sec. 3.3.2 | Full & partial coercivity local/global well-posedness, split-mortar & pure-Neumann counterexamples + repairs |
| [HpAdaptation.lean](Papers/arxiv_2304_03690/HpAdaptation.lean) | Sec. 4 | Dolejší & adjoint indicators, residuals + `eq:res_Fds_one`/`eq:res_Fds_two` fixes, exact DWR identities, regularity indicator, `hpAdaptTag` |
| [HpAdaptationErrata.lean](Papers/arxiv_2304_03690/HpAdaptationErrata.lean) | Sec. 4 | Counterexamples on `hpNonconMesh` refuting literal `eq:res_Fds_one` and `eq:res_Fds_two` against primal and adjoint bilinear forms |
| [AdjointOneField.lean](Papers/arxiv_2304_03690/AdjointOneField.lean) | App. A | One-field discrete adjoint, Lagrangian optimality, IBP sign errata + repairs, boundary switching, well-posedness |
| [AdjointTwoField.lean](Papers/arxiv_2304_03690/AdjointTwoField.lean) | App. A | Two-field discrete adjoint, transpose duality, mortar `L²`-projection, App. A errata, well-posedness |
| [ModelSystemsData.lean](Papers/arxiv_2304_03690/ModelSystemsData.lean) | Sec. 5 | Elliptic `(E.1)–(E.3)` (5-material battery), advection `(HP.1)` + integrating-factor fix, `(HB.1)` Eriksson–Johnson |
| [ModelWellPosedness.lean](Papers/arxiv_2304_03690/ModelWellPosedness.lean) | Sec. 5 | Local/global primal & adjoint well-posedness for elliptic, hyperbolic, and mixed PDEs + `(HB.1)` BC-swap counterexample |

## Building

```bash
lake build
```

## Formalization Notes

This document records mathematical and typographical discrepancies encountered when formalizing
compiled text of `main.tex` (`arXiv:2304.03690v1`, 2023-04-07;
published in *Computers & Mathematics with Applications* 154 (2024), 236–266). Every item below
includes a Lean 4 counterexample compiled under standard Lean axioms on genuine domain objects
and a corresponding repaired formalization.

### Summary of Discrepancies

### 1. Section 2 — Omitted Partial Derivative in Partial Coercivity `(A4.a)`
- **Source location**: `Sections/2_Friedrichs_System.tex`, line 90 (`\itmlab{A4a}`).
- **Discrepancy**: The printed condition states
  $G + G^T + \sum_{k=1}^d A_k \ge 2\mu_0 I_{m^\sigma}^o$, omitting the partial derivative
  $\partial_k$ on $A_k$. Without differentiation, the constant off-diagonal blocks
  $B_k = e_k$ enter the inequality and prevent positivity even for the 2D Poisson system ($\kappa = I_2$).
- **Counterexample & repair**: `FriedrichsSystem.lean` records the literal condition in
  `IsPartiallyCoerciveLiteral`, refutes it on `ellipticTwoFieldSystem` in
  `not_isPartiallyCoerciveLiteral_ellipticTwoFieldSystem_fin_two`, and formalizes the
  differentiated condition $\sum_{k=1}^d \partial_k A_k$ in `IsPartiallyCoercive`.

### 2. Section 3.3.1 — Sign of Boundary Data Term in `eq:Fds_one_hdg_bc`
- **Source location**: `Sections/3_hp-HDG_formulation.tex`, `eq:Fds_one_hdg_bc` (line 345) and
  `eq:Fds_one_hp_hdg_global` (line 361).
- **Discrepancy**: Combining inflow (`eq:Fds_one_hdg_bc1`) and outflow (`eq:Fds_one_hdg_bc2`) via
  $A_n = \frac{1}{2}(A_n + M) + \frac{1}{2}(A_n - M)$ yields
  $$
  \langle A_n z_h + M(z_h - \hat{z}_h), \hat{w}_h \rangle_{\mathcal{E}_h^\partial}
  = +\left\langle \tfrac{1}{2}(A_n - M)g, \hat{w}_h \right\rangle_{\mathcal{E}_h^\partial}
  + \left\langle \tfrac{1}{2}(A_n + M)\hat{z}_h, \hat{w}_h \right\rangle_{\mathcal{E}_h^\partial}.
  $$
  Lines 345 and 361 instead print a minus sign in front of $\langle \frac{1}{2}(A_n - M)g, \hat{w}_h \rangle$,
  which makes inflow boundary data enter with the opposite sign (hence when moved to the RHS of
  the bilinear equation `oneFieldPrimalBilin z w = oneFieldPrimalRhs w`, the RHS carries
  $-\langle \frac{1}{2}(A_n - M)g, \hat{w}_h \rangle$).
- **Counterexample & repair**: `OneFieldHDGBasic.lean` defines `oneFieldBdryCombinedLiteral`, refutes
  equivalence on inflow boundaries in `exists_not_oneField_bdry_combined_literal`, and proves the
  repaired equivalence in `oneField_bdry_combined_of_inflow_outflow` and `oneFieldPrimalRhs`.

### 3. Section 3.3.2 & Appendix B — Empty-Set Notation and $d \ge 3$ Insufficiency of `(F1.c)`
- **Source location**: `Sections/3_hp-HDG_formulation.tex` (`itm:F1c`, `theo:Fds_two_full_hp_globalCon`,
  `lem:Fds_two_partial_hp_localCon`, `theo:Fds_two_partial_hp_globalCon`), `Sections/5_Numerical_Results.tex`
  (lines 119, 268), and `Sections/Appendix/AppendixB.tex` (line 38).
- **Discrepancy**:
  1. The hypothesis $\bigcap_{k=1}^d \mathrm{Range}(B_k) = \emptyset$ should read $\{0\}$ because
     every subspace contains $0$.
  2. Even with $\{0\}$ and $\mathcal{N}(B_k) = \{0\}$ for all $k$, in dimension $d \ge 3$ linear
     combinations $B_n = \sum_{k=1}^d n_k B_k$ for unit $n \ne 0$ can still vanish or have a
     nontrivial kernel (when pairwise intersections are nonzero), rendering the Schur Gram matrix
     $\Phi^T B_n^T B_n \Phi$ singular. In $d = 2$, the $\{0\}$ condition is sufficient and
     equivalent to direct-sum column injectivity.
- **Counterexamples & repair**: `SpectralSplitting.lean` proves `jointlyInjectiveCol_fin_two_iff` for
  $d = 2$ and gives a $d = 3$ counterexample in `exists_not_ker_sum_smul_eq_bot_fin_three`.
  `ReducedGodunovFlux.lean` refutes invertibility of $\Phi^T B_n^T B_n \Phi$ in
  `exists_not_isUnit_schurGram_of_inter_range_eq_bot`. Using `JointlyInjectiveCol` (or pointwise
  injectivity of $B_n$) restores `ker_sum_smul_eq_bot_of_jointlyInjectiveCol` and
  `isUnit_conj_gram_of_mulVec_injective`.

### 4. Appendix B — Matrix Block and Missing Vector Factor in `eq:flux5`
- **Source location**: `Sections/Appendix/AppendixB.tex`, `eq:flux5` (lines 33–36).
- **Discrepancy**: Rearranging `eq:flux4` prints
  $\mathcal{A}^{\sigma\sigma}(\sigma - \sigma^*) = -(\Phi^T B_n^T B_n \Phi)^{-1}\Phi^T B_n^T B_n (\Psi + I)$:
  the left-hand matrix block multiplying $\sigma - \sigma^*$ in `eq:flux3` is $\mathcal{A}^{u\sigma}$
  (not $\mathcal{A}^{\sigma\sigma}$), and the right-hand side omits the vector factor $(u - u^*)$.
- **Repair**: `ReducedGodunovFlux.lean` proves the corrected elimination identity in
  `abs_uSigma_mulVec_sub_of_F1`.

### 5. Section 3.3.2 — Global Trace Uniqueness under Full Coercivity (`theo:Fds_two_full_hp_globalCon`)
- **Source location**: `Sections/3_hp-HDG_formulation.tex`, `theo:Fds_two_full_hp_globalCon` (lines 770–841).
- **Discrepancy**: Assuming only `(A.1)–(A.6)`, `(M.1)`, $\frac{1}{2} C_n + T \ge 0$, constant
  nonzero $B_k$, and `JointlyInjectiveCol`, global coercivity implies $\sigma_h = 0$ and $u_h = 0$,
  leaving only $\sum_{f, e \in \partial K} \langle B_n \hat{u}_h, w_\sigma \rangle_e = 0$ on
  non-Dirichlet faces. Opposite-facet cancellation of normal integrals allows nonzero trace modes
  $\hat{u}_h$ even for $d = 2$ and $p_K = 0$ (or $p_K = 1$ with $\hat{u}_h(y) = y - 1/2$ on $\{x=0,1\}$).
- **Counterexample & repairs**: `TwoFieldHDGWellPosed.lean` constructs a mixed Dirichlet/Neumann
  split-mortar witness with nontrivial kernel in `exists_ker_ne_bot_twoField_full_global`, and
  proves repaired well-posedness under strict skeleton positivity $\frac{1}{2} C_n + T > 0$
  (`twoField_full_global_wellPosed_of_quadPos`) or geometric trace-test injectivity `hTraceInj`
  (`twoField_full_global_wellPosed`).

### 6. Section 3.3.2 — Omitted Boundary Reachability under Partial Coercivity (`theo:Fds_two_partial_hp_globalCon`)
- **Source location**: `Sections/3_hp-HDG_formulation.tex`, `theo:Fds_two_partial_hp_globalCon` (lines 860–874).
- **Discrepancy**: With partial coercivity (`A4.a`–`A4.b`) and $\frac{1}{2} C_n + T > 0$, one deduces
  $\sigma_h = 0$, $u_h|_K$ constant, and $u_h = \hat{u}_h$ on skeleton facets. On pure-Neumann
  meshes with $\varrho = 0$ (satisfying `(M.1)` when $C = 0$), constant modes $(0, c, c)$ remain
  in the global kernel unless every cell reaches either a Dirichlet mortar or a strictly positive
  Robin/boundary mortar ($\frac{1}{2} C_n + \varrho I > 0$).
- **Counterexample & repair**: `TwoFieldHDGWellPosed.lean` constructs a pure-Neumann counterexample
  in `exists_ker_ne_bot_twoField_partial_pureNeumann` and establishes global well-posedness under
  `IsConnectedToBdry` in `twoField_partial_global_wellPosed`.

### 7. Section 4 — Skeleton Signs, Boundary Data, and Dirichlet Trace in `eq:res_Fds_one` and `eq:res_Fds_two`
- **Source location**: `Sections/4_Strategy_of_hp-adaptation.tex`, `eq:res_Fds_one` (lines 66–72),
  `eq:res_Fds_two` (lines 106–112), and lines 123, 127.
- **Discrepancies**:
  1. **One-field trace residual `eq:res_Fds_one`**: Lines 68–70 inherit the reversed sign error on
     $\langle \frac{1}{2}(A_n - M)g, \hat{w}_h \rangle_{\mathcal{E}_h^\partial}$ from
     `eq:Fds_one_hp_hdg_global` (see §2 above), so $R^{\mathrm{one}}_h[Z_h; W_h] \ne 0$ even at an
     exact primal solution with nonzero inflow datum $g$. In addition, lines 68–70 add the interior
     flux-jump and boundary numerical-flux pairings with $+$ signs rather than subtracting them from
     the volume residual to match the coercivity-signed bilinear form `oneFieldPrimalBilinFun`,
     breaking $R^{\mathrm{one}}_h = B_{\mathrm{one}} - \ell_{\mathrm{one}}$ and the exact DWR
     identity `eq:output_error`.
  2. **Two-field trace residual `eq:res_Fds_two`**: Line 110 prints
     $+\langle C_n \hat{u}_h, \hat{v}_h \rangle_{e \cap \Gamma_D}$ on Dirichlet boundary mortars
     instead of $+\langle \hat{u}_h, \hat{v}_h \rangle_{e \cap \Gamma_D}$ (making the Dirichlet
     trace residual vanish whenever $C = 0$, e.g. for elliptic systems). Lines 108–110 also omit
     the non-homogeneous boundary data terms $-\langle g_D, \hat{v}_h \rangle_{e \cap \Gamma_D}$
     and $+\langle g_{N,R}, \hat{v}_h \rangle_{e \cap (\Gamma_N \cup \Gamma_R)}$, and reverse the
     relative sign ($+$ instead of $-$) on the interior jump and Neumann/Robin skeleton pairings
     relative to `twoFieldPrimalBilinFun`.
- **Counterexamples & repairs**: `HpAdaptation.lean` realigns `oneFieldTraceResidual` and
  `twoFieldTraceResidual` (including space-varying $\rho$ and boundary data $g_D, g_{N,R}$) to
  match `oneFieldPrimalBilin - oneFieldPrimalRhs` and `twoFieldPrimalBilin - twoFieldPrimalRhs`
  identically (`oneFieldResidual_eq_bilinResidual`, `twoFieldResidual_eq_bilinResidual`), and proves
  exact primal residual vanishing and concrete DWR identities (`oneFieldResidual_eq_zero_of_sol`,
  `twoFieldResidual_eq_zero_of_sol`, `oneField_dwr_exact_identity`, `twoField_dwr_exact_identity`).
  `HpAdaptationErrata.lean` refutes both literal expressions on `hpNonconMesh` directly against
  `oneFieldPrimalBilin`, `oneFieldAdjointBilin`, `twoFieldPrimalBilin`, and `twoFieldAdjointBilin`
  (`not_dwr_exact_identity_oneFieldResidualLiteral` with inflow datum $g = 1$ and exact primal
  solution $(1, 1)$; `not_dwr_exact_identity_twoFieldResidualLiteral` for both $g_D = 1$ and
  homogeneous $g_D = 0$).

### 8. Appendix A — One-Field Discrete Adjoint Signs and Boundary Output Term
- **Source location**: `Sections/Appendix/AppendixA.tex`, `eq:Fds_one_ad_hdg_local` (line 18),
  `eq:Fds_one_ad_hdg_global` (lines 24–27), and `eq:Fds_one_bc_output` (line 33).
- **Discrepancies**:
  1. `eq:Fds_one_ad_hdg_local` prints $-\sum_k (\psi_h, \partial_k(A_k \delta z_h))_{\mathcal{T}_h}$
     rather than $+\sum_k (\psi_h, \partial_k(A_k \delta z_h))_{\mathcal{T}_h}$ obtained from exact
     Gauss–Green integration by parts of `eq:Fds_one_hp_hdg_local`.
  2. `eq:Fds_one_ad_hdg_global` prints $-\langle \frac{1}{2}(-A_n + M)^T \hat{\psi}_h, \delta \hat{z}_h \rangle - \delta \mathcal{J}/\delta \hat{z}_h$,
     reversing the relative sign between the interior jump pairing and boundary terms.
  3. `eq:Fds_one_bc_output` prints an extra leading minus sign in $\mathcal{J}[\mathscr{Z}_h]$,
     flipping the sign of the recovered adjoint solution under $B_{\text{ad}} \psi = -\delta\mathcal{J}$.
- **Counterexamples & repairs**: `AdjointOneField.lean` refutes all three literal forms on
  `hpNonconMesh` (`exists_not_oneFieldAdjoint_local_literal`,
  `exists_not_oneFieldAdjoint_global_literal`, `exists_not_oneFieldAdjoint_bc_output_literal`) and
  formalizes the exact IBP identity (`oneFieldPrimalBilin_eq_ibp`) and repaired boundary functional
  (`oneFieldAdjointBdryFunctional`, `oneField_adjoint_bdry_switching`).

### 9. Appendix A — Two-Field Discrete Adjoint Equations and Boundary Output Term
- **Source location**: `Sections/Appendix/AppendixA.tex`, lines 60, 66–70, 73–75, 78, 86, and
  91–120 (`eq:Fds_two_ad_hdg_*`, `eq:Fds_two_ad_Dirichlet`, `lem:Fds_two_*_ad_*`, `theo:Fds_two_*_ad_*`).
- **Discrepancies**:
  1. `eq:Fds_two_ad_hdg_local1` (line 60) prints $-\sum_k (\psi_u, \partial_k(B_k^T \delta \sigma_h))$
     and integrates $\langle B_n \hat{\psi}_u, \delta\sigma_h \rangle$ over all of $\partial\mathcal{T}_h$
     (whereas Dirichlet boundary mortars do not contribute because `eq:Fds_two_hp_hdg_local1` tests
     against $\hat{u}_h$ which is zeroed out on $\Gamma_D$ via the $L^2$ trace equation), and
     `eq:Fds_two_ad_hdg_local2` (lines 66–70) prints minus signs on the $\partial_k$ volume terms,
     omits the transpose $\tau^T$ when $\tau$ is nonsymmetric, and applies the non-Dirichlet flux on
     $\Gamma_D$.
  2. `eq:Fds_two_ad_hdg_global` (lines 73–75) omits $\tau^T$ and prints $-\delta\mathcal{J}/\delta\hat{u}_h$
     with the opposite relative sign against $\varrho \hat{\psi}_u$.
  3. `eq:Fds_two_ad_hdg_Dirichlet` (line 78) omits the $-(-B_n^T \psi_\sigma + \tau^T \psi_u) = B_n^T \psi_\sigma - \tau^T \psi_u$
     coupling from `eq:Fds_two_hp_hdg_local2` / `local1`, and `eq:Fds_two_ad_Dirichlet` (line 86)
     prints $(u_h + \hat{u}_h)$ instead of $(u_h - \hat{u}_h)$.
  4. `theo:Fds_two_full_ad_globalCon` and `theo:Fds_two_partial_ad_globalCon` (lines 98–120) inherit
     items 3, 5, and 6 above from their primal counterparts.
- **Counterexamples & repairs**: `AdjointTwoField.lean` refutes all literal equation discrepancies on
  `hpNonconMesh` (`exists_not_twoFieldAdjoint_local_literal`,
  `exists_not_twoFieldAdjoint_global_literal`, `exists_not_twoFieldAdjoint_dirichlet_literal`) and
  proves the exact IBP identity `twoFieldPrimalBilin_eq_ibp` together with repaired well-posedness
  theorems (`twoField_full_adjoint_global_wellPosed*`, `twoField_partial_adjoint_global_wellPosed`).

### 10. Section 5 — Model System Displays, Integrating Factors, and `(HB.1)` Labels
- **Source location**: `Sections/5_Numerical_Results.tex`, lines 113, 161, 181, 239, 468, and 502.
- **Discrepancies**:
  1. **Elliptic `|A|` display (line 113)**: prints $\|n\|_2^2$ instead of $\|n\|_2$ in block $(2,2)$;
     both equal `1` on unit outward normals (`cfc_abs_ellipticBoundaryOp`, `SpectralSplitting.lean`).
  2. **Variable-velocity integrating factor `eq:LinAd_TranMap` (lines 161, 181)**: differentiates
     $\chi(x) = \exp(-\gamma(x - x_0)\cdot \beta(x))$ as though $\beta$ were constant, omitting the
     Jacobian term $(\nabla \beta(x))^T (x - x_0)$ (`not_literal_div_formula_hp1Velocity`). Even with
     $\nabla \cdot \beta \ge 0$ and $\beta \cdot n \ne 0$ on all element edges, the divergence-free
     saddle velocity $\beta(x, y) = (x - 1/2, -(y - 1/2))$ fails `(A.4)` for every $\gamma, x_0$ due
     to its interior stagnation point `(1/2, 1/2)`
     (`not_coercive_advectionExpWeightLiteral_saddleVelocity`, `ModelSystemsData.lean`). Using a
     fixed directional vector $\eta$ with $\beta(x) \cdot \eta \ge c_0 > 0$ restores `(A.4)`
     (`advectionVarTransformedOneFieldSystem_isFullyCoercive`).
  3. **Convection-diffusion zero-flow mortars (line 239)**: assumes $\beta \cdot n \ne 0$ on all
     mortars, even though `(HB.1)` has $\beta \cdot n = 0$ on `ZeroBnd`. The continuous formula
     `convDiffStab` ($\tau = \frac{1}{2}(\sqrt{(\beta\cdot n)^2 + 4} - \beta\cdot n)$) smoothly
     connects `(F.1)` ($\beta \cdot n \ne 0$) and `(F.2)` ($\beta \cdot n = 0$) with
     $\frac{1}{2} C_n + \tau > 0$ (`convDiffStab_eq_stabParamF1`, `convDiffStab_zero_eq_stabParamF2`,
     `ModelWellPosedness.lean`).
  4. **`(HB.1)` Eriksson–Johnson velocity and boundary-type assignment (lines 468, 502)**: line 468
     prints $\beta := (0, 1)$, whereas `InBnd = {x = 0}`, `OutBnd = {x = 1}`, and `eq:hb1_sol`
     correspond to $\beta = (1, 0)$ (`not_hb1_literal_pde_mode_one`, `ModelSystemsData.lean`).
     Line 502 assigns $\Gamma_{\mathrm{in}} = \Gamma_D$ and $\Gamma_{\mathrm{out}} = \Gamma_R$, which
     together with $\varrho = -\beta \cdot n$ (line 237) yields $2\varrho + \beta \cdot n = -1 < 0$
     on `OutBnd`, violating `(M.1)` (`exists_not_M1_hb1_literal_bc_swap`, `ModelWellPosedness.lean`).
     Assigning `OutBnd` to Dirichlet and `InBnd` to Robin ($\varrho = 1$) restores admissibility
     and well-posedness (`hb1_erikssonJohnson_wellPosed`).

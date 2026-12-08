# Lean 4 Formalization of `arXiv:2305.03182v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, module system) formalization of Joao Faria Martins, Frank W Nijhoff, and Daniel Riccombeni, *The Darboux-KP system as an integrable Chern-Simons multiform theory in infinite dimensional space* (`arXiv:2305.03182v1`), strictly inside `namespace Papers.arxiv_2305_03182` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record verified mathematical and typographical discrepancies found during formalization of Joao Faria Martins, Frank W Nijhoff, and Daniel Riccombeni, *The Darboux-KP system as an integrable Chern-Simons multiform theory in infinite dimensional space* (`arXiv:2305.03182v1`, `main.tex`), together with Lean 4 counterexamples on genuine carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and adjusted formulations.

---

### 1. Index-Distinctness Condition in Eq. (1.4)

- **Source location**: `main.tex:250-252` (`arXiv:2305.03182v1`, Eq. (1.4)).
- **Printed statement**:
  $$\frac{\partial B_{p_i,p_j}}{\partial \xi_{p_k}} = B_{p_i,p_k} B_{p_k,p_j}, \quad \text{whenever } p_j, p_j, p_k \text{ are different}.$$
- **Issue**: First, the side condition repeats `$p_j$` in place of `$p_i$`. Second, even under a literal reading permitting $i = j \neq k$ (so that $p_j$ and $p_k$ are distinct), the diagonal equation $\partial_{\xi_k} B_{ii} = B_{ik} B_{ki}$ fails for standard smooth Darboux-KP solutions such as the vacuum field `expDarbouxField` (`B_{ii}(x) = e^{x_i}`), whose diagonal derivative along $e_k$ ($k \neq i$) is $0$ whereas $B_{ik}(0) B_{ki}(0) = -(i - k)^{-2} \neq 0$.
- **Lean counterexample**: `Papers.arxiv_2305_03182.eq_Beqs_distinct_indices_typo_counterexample` (`Papers/arxiv_2305_03182/HigherMultiforms.lean`) proves on `expDarbouxField` that `darbouxResidual expDarbouxField 1 0 0 0 = 1` and `darbouxResidual expDarbouxField 1 0 0 0 ≠ 0`, whereas `isDarbouxKPSolution_expDarbouxField` satisfies Eq. (1.4) for all pairwise distinct triples.
- **Formalization**: `IsDarbouxKPSolution` (`Papers/arxiv_2305_03182/DarbouxKP.lean`) requires all three indices to be pairwise distinct (`i ≠ j`, `j ≠ k`, `i ≠ k`), matching the Section 4 equivalence theorems (`isCriticalDarboux3Point_iff_isDarbouxKPSolution_int`, `isCriticalGeneratingCS_iff_isDarbouxKPSolution_int`) and the double- and higher-zero factorizations (`darbouxKPExtDerivComp_eq_doubleZero`, `darbouxTrCurvPowLp_factor_distinct`).

---

### 2. Curvature Power `n` and Index Typo `B_{j_n l_l}` in Section 3, Eq. (3.6)

- **Source location**: `main.tex:456-460` (`arXiv:2305.03182v1`, Section 3, Eq. (3.6)).
- **Printed statement**:
  $$\mathrm{d}\mathsf{L}^{(2n+1)} = \mathrm{Tr}(\boldsymbol{F}_B^{\wedge n}) = \sum_{j_1,l_1,\dots,j_n,l_n \in \mathbb{Z}} \cdots (\partial_{\xi_{j_n}} B_{l_{(n-1)} l_n} - B_{l_{(n-1)} j_n} B_{j_n l_l})\,\mathrm{d}\xi_{j_1}\wedge \cdots \wedge \mathrm{d}\xi_{l_{(n-1)}},$$
  accompanied by the claim that this expression has an `"$n$-fold zero"` on solutions of the Darboux-KP system.
- **Issue**:
  1. Since $\mathsf{L}^{(2n+1)} = CS_{2n+1}(\boldsymbol{B})$ is a $(2n + 1)$-form, its exterior derivative $\mathrm{d}\mathsf{L}^{(2n+1)}$ is a $(2n + 2)$-form equal to $\mathrm{Tr}(\boldsymbol{F}_B^{\wedge (n+1)})$ (having $n + 1$ curvature factors and an $(n + 1)$-fold zero, consistent with Section 2 Eq. (2.4) at `main.tex:355`), rather than the $2n$-form $\mathrm{Tr}(\boldsymbol{F}_B^{\wedge n})$.
  2. In the final curvature factor, `B_{j_n l_l}` is a typographical slip for `B_{j_n l_n}`.
- **Lean counterexample**: `Papers.arxiv_2305_03182.eq_3_7_printed_exponent_counterexample` (`Papers/arxiv_2305_03182/HigherMultiforms.lean`) at $n = 1$ defines `diagModifiedExpField` (modifying only the diagonal `(0, 0)` entry of `expDarbouxField` by `Real.sin (x 1)`). It verifies that `IsDarbouxKPSolution diagModifiedExpField`, `IsUniformlySmoothField diagModifiedExpField`, and `extDeriv (darbouxCSForm 1 diagModifiedExpField _) = 0`, yet the printed right-hand side `darbouxTrCurvPowForm 1 diagModifiedExpField _ 0 ![miwaBasisVec 1, miwaBasisVec 0] = 1 ≠ 0`, so `darbouxTrCurvPowForm 1 diagModifiedExpField _ ≠ 0`.
- **Formalization**:
  - `Papers.arxiv_2305_03182.extDeriv_darbouxCSForm` (`Papers/arxiv_2305_03182/DarbouxChernSimons.lean`): `extDeriv (darbouxCSForm n B hB) = darbouxTrCurvPowForm (n + 1) B hB`.
  - `Papers.arxiv_2305_03182.darbouxTrCurvPowForm_eq_sum_repaired` (`Papers/arxiv_2305_03182/HigherMultiforms.lean`): exact cyclic sum expansion of `\mathrm{Tr}(\boldsymbol{F}_B^{\wedge m})` with `B_{j_n l_n}` (here `l ⟨(r.val + m - 1) % m, _⟩` and `l r`).
  - `Papers.arxiv_2305_03182.extDeriv_darbouxCSForm_perturbation_pow` (`Papers/arxiv_2305_03182/HigherMultiforms.lean`): explicit `(n + 1)`-fold zero factorization proportional to `t ^ (n + 1)` on perturbations around a Darboux-KP solution.

---

### 3. Strict Weakness of Individual Higher-Degree (`n ≥ 2`) Variational Equations in Section 4

- **Source location**: `main.tex:479-481` (`arXiv:2305.03182v1`, Section 4).
- **Printed statement**: *"These higher Lagrangian multiforms, of arbitrary odd degree, are all compatible in the sense that the relevant EL equations all produce the multidimensionally consistent Darboux system (1.4)."*
- **Issue**: Every Darboux-KP solution is indeed a critical point of the $(2n + 1)$-form Chern-Simons action on closed cycles (`isCriticalDarbouxPoint_of_isDarbouxKPSolution`) and satisfies $\delta\mathrm{d}\mathsf{L}^{(2n+1)} = 0$ (`variation_extDeriv_darbouxCSForm_eq_zero`) for every $n \ge 1$, and at degree $n = 1$ ($CS_3$) criticality is equivalent to Eq. (1.4) (`isCriticalDarboux3Point_iff_isDarbouxKPSolution_int`). However, for any single fixed degree $n \ge 2$, the converse fails strictly: both the closed-cycle first variation $\mathrm{Tr}(\boldsymbol{\eta}\wedge\boldsymbol{F}_B^{\wedge n})$ and the multiform EL variation $\delta\mathrm{d}\mathsf{L}^{(2n+1)}$ involve products of at least two curvature residuals on distinct coordinate tuples, so a field violating Eq. (1.4) on a single index triple `(0, 1, 2)` leaves every multiple-residual product identically zero for all smooth restricted variations `\boldsymbol{\eta}`.
- **Lean counterexample**: `Papers.arxiv_2305_03182.sqPerturbField_critical_higher_not_darbouxKP` (`Papers/arxiv_2305_03182/GeneratingSeries.lean`) proves for every `n ≥ 2` that `sqPerturbField` (a uniformly smooth single-entry off-diagonal field with `sqPerturbField i j x = Real.sin (x 0)` if `(i, j) = (1, 2)` and `0` otherwise) satisfies:
  1. `IsCriticalDarbouxPoint n sqPerturbField isUniformlySmoothField_sqPerturbField` (vanishing first variation over every closed smooth singular `(2n + 1)`-cycle under every uniformly smooth restricted variation `\eta`);
  2. `HasDerivAt (fun t ↦ extDeriv (darbouxCSForm n (sqPerturbField + t * η)) x) 0 0` at every point `x` and for every uniformly smooth `\eta`;
  3. yet `darbouxResidual sqPerturbField 0 1 2 0 = 1` and `¬ IsDarbouxKPSolution sqPerturbField`.
- **Formalization**:
  - For $n = 1$ (`CS_3`), criticality is equivalent to the Darboux-KP system (`isCriticalDarboux3Point_iff_isDarbouxKPSolution`, `isCriticalDarboux3Point_iff_isDarbouxKPSolution_int` in `Papers/arxiv_2305_03182/GeneratingMultiform.lean`).
  - For all $n \ge 1$, Darboux-KP solutions are critical points of degree $2n + 1$ (`isCriticalDarbouxPoint_of_isDarbouxKPSolution` in `Papers/arxiv_2305_03182/GeneratingSeries.lean`).
  - Taken together, criticality across the full generating Chern-Simons multiform action $\mathcal{S}_\hbar^{(\infty)}$ is equivalent to the Darboux-KP system (`isCriticalGeneratingCS_iff_isDarbouxKPSolution`, `isCriticalGeneratingCS_iff_isDarbouxKPSolution_int` in `Papers/arxiv_2305_03182/GeneratingSeries.lean`), because the generating series includes the $n = 1$ term.

## Source & Attribution

- **Title**: *The Darboux-KP system as an integrable Chern-Simons multiform theory in infinite dimensional space*
- **Author(s)**: Joao Faria Martins, Frank W Nijhoff, Daniel Riccombeni
- **Copyright**: Copyright © 2023 Joao Faria Martins, Frank W Nijhoff, Daniel Riccombeni (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03182 (`arXiv:2305.03182v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture and Canonical Carriers

- **Infinite-dimensional Miwa coordinate space**: `MiwaSpace ι := ι →₀ ℝ` equipped with a scoped $\ell^1$ normed space structure (`instNormedAddCommGroupMiwaSpace`, `instNormedSpaceMiwaSpace`), coordinate differential $1$-forms `dXi`, elementary wedge forms `dXiWedge`, directional coordinate derivatives `partialXi` (`partialXi_comm`), and the $\ell^\infty$ Banach algebra `BoundedFamily α := lp (fun _ : α ↦ ℝ) ⊤` via `miwaSeriesCLM` and `IsUniformlySmoothField`.
- **Matrix differential forms**: `MatrixDiffForm E m k := Matrix (Fin m) (Fin m) (E → E [⋀^Fin k]→L[ℝ] ℝ)` linked to `Matrix.FinSuppMatrix` (`matrixDiffFormFinSuppEquiv`) on arbitrary real normed spaces `E`, using `Mathlib` exterior calculus (`extDeriv`), `PaperLib.Analysis.Calculus.DifferentialForm.AltAlgebra`, and `TauCeti.Analysis.Normed.Module.Alternating.Wedge.Specializations`.
- **Integration and Stokes' theorem**: `TauCeti.SmoothSimplex`, `TauCeti.chainIntegral`, `TauCeti.integrationCochain`, and `TauCeti.smoothSingularSubcomplex` (`TauCeti.Geometry.Manifold.SmoothSingular.{Chains,Stokes}`).
- **Generating series**: `PowerSeries ℝ` (`Mathlib.RingTheory.PowerSeries.Basic`).

## Module Map

Root re-export: [Papers/arxiv_2305_03182/](Papers/arxiv_2305_03182/)

| Module | Contents |
| --- | --- |
| [MiwaSpace.lean](Papers/arxiv_2305_03182/MiwaSpace.lean) | `MiwaSpace`, scoped $\ell^1$ norm, `dXi`, `dXiWedge`, `partialXi`, `BoundedFamily`, `miwaSeriesCLM`, `extDeriv_miwaSeriesCLM`, `IsUniformlySmoothField`. |
| [DarbouxKP.lean](Papers/arxiv_2305_03182/DarbouxKP.lean) | Section 1: `IsDarbouxKPSolution`, `darbouxKPLagrangian3Form`, `darbouxKPAction`, double-zero identity & closure, KP discrete/continuous vertex operators, `miwaTimeMap`, smooth `expDarbouxField` witness. |
| [MatrixForms.lean](Papers/arxiv_2305_03182/MatrixForms.lean) | Section 2 (matrix exterior algebra): `MatrixDiffForm`, `matrixDiffFormFinSuppEquiv`, `wedgeMat`, `wedgePowMat`, `trForm`, `dMat`, Leibniz, cyclicity, curvature & Bianchi identities. |
| [HigherChernSimons.lean](Papers/arxiv_2305_03182/HigherChernSimons.lean) | Section 2: `chernSimonsForm`, `CS_1`, `CS_3`, `CS_5`, general transgression `extDeriv_chernSimonsForm`, `\delta\mathrm{d}CS_{2n+1}`, `chernSimonsAction`, `CS_3` variations. |
| [ChernSimonsVariation.lean](Papers/arxiv_2305_03182/ChernSimonsVariation.lean) | Section 2: `chernSimonsBoundaryForm` (`\Theta_{2n}`), general-`(2n + 1)` pointwise, chain-level, and closed-cycle Chern-Simons first variations & flatness criticality. |
| [DarbouxChernSimons.lean](Papers/arxiv_2305_03182/DarbouxChernSimons.lean) | Section 3: `restrictedConn`, `altRestrictedConn`, `restrictedCurvEntry`, `darbouxCS3Form`, `darbouxCSForm`, `darbouxTrCurvPowForm`, `extDeriv_darbouxCSForm`, `\delta\mathrm{d}\mathsf{L} = 0`. |
| [HigherMultiforms.lean](Papers/arxiv_2305_03182/HigherMultiforms.lean) | Section 3: Footnote 3 completion, `\mathsf{L}^{(5)}` & Eq. (3.5), `\boldsymbol{F}_B^{\wedge 2}` & `\boldsymbol{F}_B^{\wedge 3}` non-vanishing witnesses, repaired Eq. (3.6), formalization notes counterexamples. |
| [GeneratingMultiform.lean](Papers/arxiv_2305_03182/GeneratingMultiform.lean) | Section 4: `darbouxVariationBulk3Form`, Eq. (4.1), exact equivalence `IsCriticalDarboux3Point ↔ IsDarbouxKPSolution`, `\boldsymbol{F}_B \neq 0` critical witness, `coordShear` non-invariance. |
| [GeneratingAction.lean](Papers/arxiv_2305_03182/GeneratingAction.lean) | Footnote 2 (`\mathrm{d}CS_1`), all-degree `\delta\mathrm{d}\mathsf{L}^{(2n+1)} = 0`, general-`(2n + 1)` `darbouxVariationBulkForm`, `darbouxVariationBdyForm`, `darbouxCSAction` & closed-cycle variations. |
| [GeneratingSeries.lean](Papers/arxiv_2305_03182/GeneratingSeries.lean) | Section 4: `IsCriticalDarbouxPoint`, strict weakness of `n ≥ 2` vs `IsDarbouxKPSolution`, `generatingCSAction`, `generatingCSCycleAction`, `IsCriticalGeneratingCS ↔ IsDarbouxKPSolution`. |

## Paper-to-Lean Correspondence

### Section 1: Generalized Darboux-KP System and $\tau$-Function Realizations (`main.tex:185-289`)
- **Action & Lagrangian 3-form** (Eqs. (1.1)–(1.3)): `darbouxKPLagrangianComp`, `darbouxKPLagrangian3Form`, `darbouxKPLagrangian3Form_eq_sum`, `darbouxKPLagrangian3Form_basis`, `darbouxKPAction` ([DarbouxKP.lean](Papers/arxiv_2305_03182/DarbouxKP.lean)).
- **Darboux-KP equations, double-zero factorization & closure** (Eq. (1.4), `main.tex:244-256`): `darbouxResidual`, `IsDarbouxKPSolution`, `darbouxKPExtDerivComp_eq_doubleZero`, `darbouxKPExtDerivComp_eq_zero_of_isDarbouxKPSolution`, `extDeriv_darbouxKPLagrangian3Form_eq_zero` ([DarbouxKP.lean](Papers/arxiv_2305_03182/DarbouxKP.lean)), and `\delta\mathrm{d}\mathsf{L} = 0` (`variation_extDeriv_darbouxKPLagrangian3Form_eq_zero` in [DarbouxChernSimons.lean](Papers/arxiv_2305_03182/DarbouxChernSimons.lean)).
- **KP vertex operators & Miwa time map** (`main.tex:264-289`): `kpDiscreteVertexPrefactor`, `kpDiscreteLatticeShift`, `kpDiscreteLatticeShiftInv`, `kpDiscreteVertexOp`, `miwaShift`, `miwaShiftOp`, `kpVertexAction`, `kpTauField`, `miwaTimeMap`, `partialXi_comp_miwaTimeMap`, `hasDerivAt_miwaShiftOp_miwaShiftInv`, `partialXi_comp_miwaTimeMap_eq_miwaShift` ([DarbouxKP.lean](Papers/arxiv_2305_03182/DarbouxKP.lean)).
- **Non-trivial smooth witness**: `expDarbouxField`, `isDarbouxKPSolution_expDarbouxField`, `isUniformlySmoothField_expDarbouxField`, `kpTauField_vacuum_eq_expDarbouxField`, `expDarbouxField_nonconstant`, `expDarbouxField_diagonal_curvature_nonzero` ([DarbouxKP.lean](Papers/arxiv_2305_03182/DarbouxKP.lean)).

### Section 2: Higher-Dimensional Matrix Chern-Simons Theories (`main.tex:293-378`)
- **Matrix forms, curvature & Bianchi identities**: `MatrixDiffForm`, `wedgeMat`, `wedgePowMat`, `trForm`, `dMat`, `dMat_dMat`, `dMat_wedgeMat`, `trForm_wedgeMat_comm`, `extDeriv_trForm`, `curvatureForm`, `deformedCurvature`, `variationCurvature`, `dMat_curvatureForm`, `dMat_deformedCurvature` ([MatrixForms.lean](Papers/arxiv_2305_03182/MatrixForms.lean)).
- **Chern-Simons forms & transgression** (Eqs. (2.1a)–(2.1b), Eqs. (2.2a)–(2.2b), Eq. (2.3), Footnote 2, Eq. (2.4)): `chernSimonsForm`, `chernSimonsForm_zero`, `chernSimonsForm_one`, `chernSimonsForm_two`, `extDeriv_chernSimonsForm`, `extDeriv_chernSimonsForm_one`, `extDeriv_chernSimonsForm_two`, `variation_extDeriv_chernSimonsForm`, `variation_extDeriv_chernSimonsForm_eq_zero` ([HigherChernSimons.lean](Papers/arxiv_2305_03182/HigherChernSimons.lean)), and `extDeriv_chernSimonsForm_zero` ([GeneratingAction.lean](Papers/arxiv_2305_03182/GeneratingAction.lean)).
- **Action & first variations** (Eq. (2.5)): `chernSimonsAction`, `variation_chernSimonsForm_one`, `variation_chernSimonsAction_one`, `variation_chernSimonsIntegration_one_of_cycle` ([HigherChernSimons.lean](Papers/arxiv_2305_03182/HigherChernSimons.lean)); general `(2n + 1)`-degree `chernSimonsBoundaryForm`, `variation_chernSimonsForm`, `variation_chernSimonsAction`, `variation_chernSimonsIntegration_of_cycle`, and `variation_chernSimonsIntegration_of_curvature_eq_zero` ([ChernSimonsVariation.lean](Papers/arxiv_2305_03182/ChernSimonsVariation.lean)).

### Section 3: Darboux-KP Multiforms from Chern-Simons Actions (`main.tex:380-468`)
- **Restricted connections & curvature**: `restrictedConn` (Eq. (3.1)), `altRestrictedConn` (Footnote 3 `\boldsymbol{C}`), `restrictedCurvEntry`, `curvatureForm_restrictedConn_eq_restrictedCurvEntry_of_subset`, `curvatureForm_altRestrictedConn_apply` ([DarbouxChernSimons.lean](Papers/arxiv_2305_03182/DarbouxChernSimons.lean)), `altRestrictedConn_curvature_eq_zero_iff`, `chernSimonsForm_one_altRestrictedConn_eq_of_subset` ([HigherMultiforms.lean](Papers/arxiv_2305_03182/HigherMultiforms.lean)).
- **Darboux-KP Chern-Simons multiforms** (`\mathsf{L}^{(3)}`, `\mathsf{L}^{(5)}`, `\mathsf{L}^{(2n+1)}`): `darbouxCS3Form`, `darbouxCSForm`, `darbouxCSForm_one`, `darbouxCSForm_eq_chernSimonsForm_of_subset`, `darbouxTrCurvPowForm`, `extDeriv_darbouxCSForm`, `extDeriv_darbouxCSForm_eq_zero_of_isDarbouxKPSolution` ([DarbouxChernSimons.lean](Papers/arxiv_2305_03182/DarbouxChernSimons.lean)); explicit 5-form `darbouxKP5Comp`, `darbouxL5Form`, `darbouxL5Form_eq_darbouxCSForm_two`, `darbouxCSForm_two_eq_sum`, `extDeriv_darbouxCSForm_two` ([HigherMultiforms.lean](Papers/arxiv_2305_03182/HigherMultiforms.lean)).
- **Curvature-power remarks & repaired Eq. (3.6)**: `wedgePowMat_two_restrictedConn_eq_zero_of_isDarbouxKPSolution`, `wedgePowMat_three_restrictedConn_eq_zero_of_isDarbouxKPSolution`, `curvatureForm_sq_not_doubleZero_witness`, `curvatureForm_cube_not_tripleZero_witness`, `darbouxTrCurvPowForm_eq_sum_repaired`, `extDeriv_darbouxCSForm_perturbation_pow` ([HigherMultiforms.lean](Papers/arxiv_2305_03182/HigherMultiforms.lean)); all-degree `\delta\mathrm{d}\mathsf{L}^{(2n+1)} = 0` (`variation_extDeriv_darbouxCSForm_eq_zero` in [GeneratingAction.lean](Papers/arxiv_2305_03182/GeneratingAction.lean)).

### Section 4: Criticality, Coordinate Non-Invariance, and Generating Series (`main.tex:475-537`)
- **Restricted first variations**: Eq. (4.1) (`darbouxVariationBulk3Form`, `darbouxVariationBdy2Form`, `variation_darbouxCS3Form`, `variation_darbouxCS3Integration_of_cycle` in [GeneratingMultiform.lean](Papers/arxiv_2305_03182/GeneratingMultiform.lean)) and general `(2n + 1)`-degree variations (`darbouxVariationBulkForm`, `darbouxVariationBdyForm`, `variation_darbouxCSForm`, `darbouxCSAction`, `variation_darbouxCSAction`, `variation_darbouxCSIntegration_of_cycle` in [GeneratingAction.lean](Papers/arxiv_2305_03182/GeneratingAction.lean)).
- **Exact `CS_3` criticality & nonvanishing curvature**: `IsCriticalDarboux3Point`, `isCriticalDarboux3Point_iff_isDarbouxKPSolution`, `isCriticalDarboux3Point_iff_isDarbouxKPSolution_int`, `expDarbouxField_isCritical_with_nonzero_curvature` ([GeneratingMultiform.lean](Papers/arxiv_2305_03182/GeneratingMultiform.lean)).
- **Coordinate non-invariance**: `coordShear`, `restrictedConn_not_coord_invariant`, `isDarbouxKPSolution_not_coord_invariant` ([GeneratingMultiform.lean](Papers/arxiv_2305_03182/GeneratingMultiform.lean)).
- **Higher-degree criticality & generating Chern-Simons multiform**: `IsCriticalDarbouxPoint`, `isCriticalDarbouxPoint_one_iff`, `isCriticalDarbouxPoint_of_isDarbouxKPSolution`, `sqPerturbField_critical_higher_not_darbouxKP`, `generatingCSAction`, `generatingCSCycleAction`, `generatingCSCycleAction_variation`, `IsCriticalGeneratingCS`, `isCriticalGeneratingCS_iff_forall_criticalPoint`, `isCriticalGeneratingCS_iff_isDarbouxKPSolution`, `isCriticalGeneratingCS_iff_isDarbouxKPSolution_int`, `isCriticalGeneratingCS_expDarbouxField`, `generatingCSCycleAction_extDeriv_variation_eq_zero` ([GeneratingSeries.lean](Papers/arxiv_2305_03182/GeneratingSeries.lean)).

## Scope

- **Formulation choices**: Infinite-sum coordinate forms on `MiwaSpace ι := ι →₀ ℝ` are realized analytically via `IsUniformlySmoothField` (`lp _ ⊤` uniformly bounded $C^\infty$ coefficient lifts) so infinite series of differential forms converge globally and differentiate termwise on all of `MiwaSpace ι`. The continuous KP time-derivative identities (`miwaTimeMap`, `kpTauField`) are formulated in arbitrary finite mode truncation `N : ℕ`. Source discrepancies in Eq. (1.4), Eq. (3.6), and Section 4 are documented with counterexamples and adjusted formulations in `## Formalization Notes`.

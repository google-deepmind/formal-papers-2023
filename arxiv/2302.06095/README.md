# Formalization of `arXiv:2302.06095v2` (S. N. Storchak)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the geometric representation of the path integral reduction Jacobian in the path integral for interacting systems: The case of dependent coordinates in the description of reduced motion on the orbit space*
- **Author(s)**: S. N. Storchak
- **Copyright**: Copyright © 2023 S. N. Storchak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.06095 (`arXiv:2302.06095v2`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This repository entry formalizes all mathematical calculations, tensor identities, curvature decompositions, and theorems of `arXiv:2302.06095v2` (`main.tex`, Sections 2–4 and Appendices A–C) in Lean 4 inside `namespace Papers.arxiv_2302_06095`.

- **Carriers and Geometry**: The Lie-group/adjoint framework is built on `Mathlib` and `TauCeti` Lie groups (`GroupLieAlgebra`, `tangentAd`, `mulInvariantVectorField`), `PaperLib.Geometry.Lie.BiInvariant` (unimodularity of compact Lie groups), and `TauCeti` Riemannian moving-frame and product-manifold curvature APIs (`IsLocalFrameOn`, `leviCivitaConnection`, `ricciTensor`, `scalarCurvature`).
- **Coordinate Gauge-Slice Formalization vs. Background Exposition**: Sections 2–4 and Appendices A–C work in a principal-bundle adapted-coordinate / gauge-slice chart (`GaugeSlice` over a finite-dimensional compact real Lie group `G` acting on coordinate charts of $\mathcal P \times \mathcal V$, with non-degenerate orbit metric $d_{\mu\nu}$ and Faddeev–Popov matrix $\Phi$). The heuristic Wiener path-integral / Girsanov / backward-Kolmogorov review recalled in Section 2 from earlier work is represented via the paper's explicit differential operators (`meanCurvNormalP`, `meanCurvNormalV`, `reducedLaplacian`, `reducedJacobian`, `reducedKolmogorovOp`, `reducedHamiltonian`), while the Section 4 scalar-curvature reduction $\check R_{\mathcal P \times \mathcal V} = \check R_{\mathcal P}$ is proved both via intrinsic Riemannian product-manifold moving frames (`nonholonomicScalarCurvature_prod_vectorSpace`) and via constant positive-definite symmetric metrics (`checkScalarCurvature_prod_constPosDefMatrix_apply`).

---

## Module Map

Package modules: `Papers/arxiv_2302_06095/` (`Papers.arxiv_2302_06095`).

| Module (`Papers/arxiv-2302.06095/...`) | Paper Section / Appendix | Contents |
| :--- | :--- | :--- |
| `LieAdjoint.lean` | §3, App. B | Structure constants `structConst`, unimodularity for compact `G` (`isUnimodular_of_compactSpace`), adjoint matrices `adMatrix` / `adMatrixInv`, left-invariant derivatives `leftDeriv`, divergence vanishing `sum_leftDeriv_adMatrixInv_eq_zero`. |
| `ManifoldBridge.lean` | §3, §4 (L1478) | Moving-frame nonholonomic Ricci/scalar curvature bridge (`nonholonomicScalarCurvature_eq_neg_scalarCurvature`), intrinsic Riemannian product theorem `scalarCurvature_prod_vectorSpace`, and constant positive-definite metric flatness `checkScalarCurvature_prod_constPosDefMatrix`. |
| `OrbitCurvature.lean` | §3.1, §3.2 (L1195–1204) | Right-invariant orbit metric `twistedMetric` / `twistedMetricInv`, orbit Christoffel symbols `orbitGamma`, orbit Ricci tensor `orbitRicci`, and closed orbit scalar curvature `orbitScalarCurv_eq_closed`. |
| `GaugeSlice.lean` | §2–4, App. A | Coordinate partial derivative `pderiv`, `GaugeSlice` chart bundle, metrics (`metricFull`, `orbitMetric`, `horizMetric`, `adaptedMetric`), projectors (`projN`, `projPi`, `projPPerp`), connection/curvature (`mechConn`, `mechCurv`), Christoffel symbols `horizChristoffel`, and reduced operators. |
| `Projectors.lean` | §2, §3, App. A | `ContDiffOn` regularity on `fullDomain S`, adapted-metric pseudoinverse and Schur determinant factorization (`det_adaptedMetric`), horizontal-metric orthogonality, and Appendix A algebraic/differentiated identities. |
| `O3Witness.lean` | §2, §3.3 (L1332) | Genuine compact semisimple $O(3)$ curved-slice chart `o3GaugeSlice` at `o3BasePoint` ($\chi = 0$, $R_{\mathcal G} \neq 0$, mixed $h^{u_1,f_3} \neq 0$, curved $\partial N \neq 0$) and compiling counterexample `pderiv_horizMetricInv_eq_1332_counterexample`. |
| `KillingAndSigma.lean` | §3.3, App. A, App. C | Horizontal Killing identities `I`–`IV`, horizontal Christoffel identities, Appendix C $\sigma$-identities, exact repaired $\partial h$ identity `pderiv_horizMetricInv_exact`, and contracted Section 3.3 identity `sum_projN_pderiv_horizMetricInv_mul_sigmaDeriv`. |
| `HorizontalLift.lean` | §3 (L471–531) | Horizontal-lift vector fields `horizFieldP`, `horizFieldV`, `leftField`, all six commutators (`comm_bundleDeriv`), and structure functions `frameStructConst`. |
| `NonholonomicChristoffel.lean` | §3.1 (L602–1030) | Nonholonomic Christoffel symbols `checkGamma`, all 27 block formulas, full Koszul theorem `checkGamma_koszul`, trace/unimodular divergence identities, and $C^2$ regularity. |
| `RicciBlocks.lean` | §3.2 (L1031–1219) | Nonholonomic Ricci tensor `checkRicci`, horizontal curvature `horizCurvTensor` and `horizScalarCurv`, block remainder splittings `PP`, `PV`, `VP`, `VV`, `GG`, and metric contraction `sum_nonholonomicMetricPseudoInv_mul_checkRicci`. |
| `RicciRemainders.lean` | §3.3, App. B | Mechanical curvature square `mechCurvSq`, gauge invariance `twistedMechCurvSq_eq_mechCurvSq`, covariant/horizontal-derivative identities for $\tilde d$, and unified horizontal remainder `sum_horizMetricInv_checkRicciRemainder`. |
| `RicciRemaindersBlocks.lean` | App. B (L1646–1841), §3.3 (L1411) | Exact Appendix B `PP`, `PV`, `VP`, `VV` remainder blocks, $h^{ab}\check\Gamma^\alpha_{ab} = 0$, repaired `PV` trace contraction `sum_PV_checkGamma_inr_diag`, and exact individual mixed traces `sum_checkGamma_inl_V_diag_inr` and `sum_checkGamma_inl_P_diag_inr`. |
| `RicciRemaindersOrbit.lean` | App. B (L1844–1895) | Orbit remainder contraction `sum_twistedMetricInv_checkRicciRemainderOrbit`, block split, and individual $\mathcal P$/$\mathcal V$ divergence vanishing lemmas. |
| `CovariantOrbitMetric.lean` | §3.3 (L1281–1435) | Covariant derivative `covDerivOrbitMetric` and `twistedCovDerivOrbitMetric`, second fundamental form `secondFundFormSq` ($\|j\|^2$), second-order `horizDeriv` cancellation, and simplified orbit remainder `sum_twistedMetricInv_checkRicciRemainderOrbit_simplified`. |
| `O3Errata.lean` | §2 (L318, 357, 385), §3.3 (L1411), App. A–B | General rank-deficiency proofs (`det_projPPerpP_eq_zero`, `det_adaptedMetric_eq_zero`) with `o3GaugeSlice` witnesses, compiling $O(3)$ counterexamples to literal `metric2c`/line 357 (`adaptedMetricLiteral318`), line 1411 (`checkRicciRemainder_PV_1411_counterexample`), and Appendix A lines 1574 & 1610 (`appA_caseC_1574_counterexample`, `appA_killing_caseII_1610_counterexample`), plus flat-slice $O(3)$ chart `o3FlatSlice` at `o3CounterPoint` proving $\sum_p \check\Gamma^p_{p0} = 1/5$ and $\sum_B \check\Gamma^B_{B0} = -1/5$. |
| `ScalarCurvature.lean` | §2, §3.3, §4 | **Main Theorem 1** (`sum_nonholonomicMetricPseudoInv_mul_checkRicci_eq_closed`), **Main Theorem 2** (`scalarCurvature_eq_add_reducedJacobianTilde`, `reducedJacobian_eq_scalarCurvature`, `reducedKolmogorovOp_eq_scalarCurvature`, `reducedHamiltonian_eq_scalarCurvature`), Section 4 intrinsic product-manifold corollaries, and joint $O(3)$ non-vacuity theorems. |

---

## Main Results & Joint Non-Vacuity Witnesses

- **Main Theorem 1 (Total Nonholonomic Scalar Curvature, `main.tex` line 1448)**:
  - `sum_nonholonomicMetricPseudoInv_mul_checkRicci_eq_closed` (and five-block form `sum_nonholonomicMetricPseudoInv_checkRicci_blocks_eq_closed`) proves that for unimodular `G` on `fullDomain S`,
    $$\check G^{\mathscr A \mathscr C} \check R_{\mathscr A \mathscr C} = {}^{\mathrm H}R_{\tilde\Sigma} + R_{\mathcal G} + \frac{1}{4}\mathscr F^2 + \|j\|^2 + \triangle^{\mathrm H}_{\tilde\Sigma}\ln d + \frac{1}{4}\langle \partial\sigma, \partial\sigma\rangle_{\tilde\Sigma}.$$
- **Main Theorem 2 (Geometric Representation of $\tilde J$, $J$, $\hat H_\kappa$, and $\hat H_{\tilde\Sigma}$, `main.tex` lines 438, 458, 1466–1473)**:
  - `scalarCurvature_eq_add_reducedJacobianTilde`, `reducedJacobianTilde_eq_scalarCurvature_sub`, `reducedJacobian_eq_scalarCurvature`, `reducedKolmogorovOp_eq_scalarCurvature`, and `reducedHamiltonian_eq_scalarCurvature` express $\tilde J$, $J$, $\hat H_\kappa$, and $\hat H_{\tilde\Sigma}$ in terms of $\check R_{\tilde{\mathcal P}} - {}^{\mathrm H}R_{\tilde\Sigma} - R_{\mathcal G} - \frac{1}{4}\mathscr F^2 - \|j\|^2$.
- **Product-Manifold Curvature Reduction (`main.tex` line 1478)**:
  - `nonholonomicScalarCurvature_prod_vectorSpace` proves that for any smooth local moving frame on a Riemannian product `P × V` with finite-dimensional real inner-product space `V`, the nonholonomic moving-frame scalar curvature equals $-\mathrm{scalarCurvature}(P, p)$.
  - `checkScalarCurvature_prod_constPosDefMatrix_apply` covers any constant positive-definite symmetric metric matrix `G_V` on `Fin nV → ℝ`.
- **Joint Non-Vacuity on $O(3)$**:
  - `o3BasePoint_scalarCurvature_eq_closed` and `o3BasePoint_reducedHamiltonian_eq_scalarCurvature` jointly instantiate Main Theorems 1 and 2 on the genuine compact semisimple Lie group `O3` (`unitarySubgroup (GL (Fin 3) ℝ)`) with curved slice `o3GaugeSlice` at `o3BasePoint` satisfying $\chi = 0$, $R_{\mathcal G} \neq 0$, mixed $h^{u_1, f_3} \neq 0$, and $\partial_{u_1} N^{v_3}_{u_1} \neq 0$.
  - `o3CounterPoint_scalarCurvature_and_mixed_traces` instantiates Main Theorem 1 on `o3FlatSlice` at `o3CounterPoint` ($\chi = 0$) where the individual mixed traces $\sum_p \check\Gamma^p_{p0} = 1/5$ and $\sum_B \check\Gamma^B_{B0} = -1/5$ are separately nonzero.

---

## Formalization Notes

Formalization uncovered seven mathematical statement / index discrepancies in `arXiv:2302.06095v2` together with minor typographic index typos; none affect Main Theorems 1 and 2, and all seven have compiling $O(3)$ counterexamples and exact verified repairs recorded in [Formalization Notes](#formalization-notes):

1. **Section 2 (`main.tex` lines 318, 357)**: Literal `metric2c` omits $(P_\perp)^C_B$ in its bottom-left block, breaking symmetry and pseudoinversion (`adaptedMetricLiteral318_not_isSymm_o3BasePoint`, `adaptedMetricPseudoInv_mul_adaptedMetricLiteral318_ne_o3BasePoint`; symmetrized in `adaptedMetric`).
2. **Section 2 (`main.tex` line 385)**: $\det(P_\perp)^A_B$ and $\det \tilde G_{\mathcal A \mathcal B}$ vanish identically whenever $n_{\mathcal G} > 0$ (`det_projPPerpP_eq_zero`, `det_adaptedMetric_eq_zero`, `projPPerpP_o3BasePoint_det_ne_one`).
3. **Section 3.3 (`main.tex` lines 1332, 1336, 1339, 1362, 1369)**: Uncontracted formulas for $\partial_{\tilde A} h^{\tilde D \tilde E}$ omit $+h^{\tilde C \tilde E}\partial_{\tilde A} N^{\tilde D}_{\tilde C} + h^{\tilde D \tilde B}\partial_{\tilde A} N^{\tilde E}_{\tilde B}$ on curved gauge slices (`pderiv_horizMetricInv_eq_1332_counterexample`, repaired in `pderiv_horizMetricInv_exact`; contracted identity `sum_projN_pderiv_horizMetricInv_mul_sigmaDeriv` remains exact).
4. **Section 3.3 (`main.tex` line 1411)**: Printed ${}^{\mathrm H}\Gamma^E_{bE}$ evaluates to `0` at `o3BasePoint`, whereas the left-hand side is `-(85 / 216)` (`checkRicciRemainder_PV_1411_counterexample`; repaired with upper index `q` in `sum_PV_checkGamma_inr_diag`).
5. **Appendix A (`main.tex` line 1574)**: Relation `(C)` prints $K^R_{\mu,n}$ (`0` identically) instead of $K^R_{\mu,D}$ (`appA_caseC_1574_counterexample`, repaired in `pderiv_killingFull_mul_horizMetric_caseC`).
6. **Appendix A (`main.tex` line 1610)**: Killing relation `II` prints $K^R_{\alpha,q}$ (`0` identically) instead of $K^r_{\alpha,q}$ (`appA_killing_caseII_1610_counterexample`, repaired in `killing_horizMetric_caseII`).
7. **Appendix B (`main.tex` lines 1683–1689, 1761–1763, 1795–1797)**: The block traces $\sum_B \check\Gamma^B_{B\alpha}$ and $\sum_p \check\Gamma^p_{p\alpha}$ need not vanish individually (`-1/5` and `1/5` in `O3Errata.lean`); only their sum vanishes identically (`sum_checkGamma_inl_diag_inr_eq_zero`).

This document records verified statement discrepancies and minor typographic index corrections found while formalizing `main.tex` (`arXiv:2302.06095v2`) in Lean 4. Every discrepancy below is established under all standing hypotheses of the paper via a compiling Lean counterexample on a genuine compact semisimple $O(3)$ gauge-slice chart, together with its exact proved repair. None of these issues invalidate Main Theorems 1 or 2 (`curvat_itog` and the geometric representation of $\tilde J$, $J$, $\hat H_\kappa$, and $\hat H_{\tilde\Sigma}$).

---

### 1. Omitted $(P_\perp)^C_B$ Factor in the Bottom-Left Block of $\tilde G_{\mathcal A \mathcal B}$

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Section 2, line 318 (eq. `metric2c`) and line 357.
- **Claimed statement**: Line 318 prints the bottom-left $(\beta, B)$ and $(\beta, b)$ blocks of $\tilde G_{\mathcal A \mathcal B}$ as $G_{BC} K^C_\mu \bar u^\mu_\beta$ and $G_{bp} K^p_\nu \bar u^\nu_\beta$, omitting the projection factor $(P_\perp)^C_B$ that appears in the top-right block at line 316, while line 357 asserts $\tilde G^{\tilde{\mathcal A}\tilde{\mathcal D}} \tilde G_{\tilde{\mathcal D}\tilde{\mathcal B}} = \mathrm{diag}(P_\perp, \delta^a_b, \delta^\alpha_\beta)$.
- **Mathematical discrepancy**: Without $(P_\perp)^C_B$ in the bottom-left block, the matrix is asymmetric whenever $G_{BC} K^C_\mu \bar u^\mu_\beta$ has a nonzero component orthogonal to $\mathrm{im}\, P_\perp$, and right-multiplying $\tilde G^{\mathcal A \mathcal D}$ by the literal matrix of line 318 fails to annihilate $\chi$-normal directions, breaking line 357.
- **Verified Lean counterexamples (`Papers/arxiv-2302.06095/O3Errata.lean`)**:
  - `adaptedMetricLiteral318` encodes the literal printed matrix of line 318.
  - On `o3GaugeSlice` at `o3BasePoint` with `uBar = vBar = 1`:
    - `adaptedMetricLiteral318_o3BasePoint_asym` evaluates the asymmetric entries `(BL)[0, 5] = -1` versus `(TR)[5, 0] = -1/2`.
    - `adaptedMetricLiteral318_not_isSymm_o3BasePoint` proves `¬ (adaptedMetricLiteral318 o3GaugeSlice o3BasePoint 1).IsSymm`.
    - `adaptedMetricPseudoInv_mul_adaptedMetricLiteral318_ne_o3BasePoint` proves that the `(inl (inl 0), inl (inl 0))` entry of `adaptedMetricPseudoInv * adaptedMetricLiteral318` equals `1`, whereas `projPPerp (inl 0) (inl 0) = 1/2`.
- **Verified repair (`Papers/arxiv-2302.06095/GaugeSlice.lean`, `Papers/arxiv-2302.06095/Projectors.lean`)**: `GaugeSlice.adaptedMetric` symmetrizes the bottom-left block as `topRightᵀ` (matching line 316), for which `adaptedMetricPseudoInv_mul_adaptedMetric` and `det_adaptedMetric` hold unconditionally on `fullDomain S`.

---

### 2. Rank Deficiency of $(P_\perp)^A_B$ and $\tilde G_{\mathcal A \mathcal B}$ on $\tilde\Sigma$

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Section 2, line 385.
- **Claimed statement**: The text writes that $\det \tilde G_{\mathcal A \mathcal B}$ does not vanish on the gauge-fixing surface $\tilde\Sigma$, and that on $\tilde\Sigma$, $\det(P_\perp)^A_B$ is equal to unity.
- **Mathematical discrepancy**: By definition (`main.tex` line 328 / line 1538),
  $$(P_\perp)^A_B = \delta^A_B - \chi^\alpha_B \, (\chi \chi^\top)^{-1}{}^\beta_\alpha \, (\chi^\top)^A_\beta$$
  projects onto the orthogonal complement of $\mathrm{span}\{\nabla \chi^\alpha\}$ with respect to $G^{AB}$, so $\sum_A \chi^{\alpha_0}_A (P_\perp)^A_B = 0$ for every $\alpha_0$. Whenever $n_{\mathcal G} > 0$, $(P_\perp)^A_B$ has rank $n_{\mathcal P} - n_{\mathcal G} < n_{\mathcal P}$ and therefore $\det(P_\perp)^A_B = 0$ identically everywhere on the chart, including on $\tilde\Sigma = \{\chi = 0\}$. By the Schur-complement determinant factorization (`main.tex` lines 369–380, formalized in `det_adaptedMetric`), $\det H = 0$ and $\det \tilde G_{\mathcal A \mathcal B} = 0$ everywhere as well. (What is non-degenerate on $\tilde\Sigma$ is the restriction / $(n_{\mathcal P} - n_{\mathcal G}) \times (n_{\mathcal P} - n_{\mathcal G})$ minor on tangent directions to $\Sigma$, for which $\tilde G^{\tilde{\mathcal A}\tilde{\mathcal B}}$ is a pseudoinverse rather than a strict matrix inverse.)
- **Verified Lean counterexamples (`Papers/arxiv-2302.06095/O3Errata.lean`)**:
  - Universal theorems for all `0 < nG`, all `S : GaugeSlice I_G G nP nV nG`, and all `x ∈ fullDomain S`:
    `det_projPPerpP_eq_zero`, `det_projPPerp_eq_zero`, `det_horizSchurMatrix_eq_zero`, and `det_adaptedMetric_eq_zero`.
  - Concrete $O(3)$ counterexamples on `o3GaugeSlice` at `o3BasePoint` (which lies on $\Sigma$ by `o3Chi_basePoint`):
    `projPPerpP_o3BasePoint_det_eq_zero`, `projPPerpP_o3BasePoint_det_ne_one`, and `adaptedMetric_o3BasePoint_det_eq_zero`.
- **Formalization resolution (`Papers/arxiv-2302.06095/Projectors.lean`)**: All pseudoinversion identities (`adaptedMetricPseudoInv_mul_adaptedMetric`, `nonholonomicMetricPseudoInv_mul_nonholonomicMetric`, `horizMetricInv_mul_horizMetric`) hold unconditionally on `fullDomain S` without assuming $\det \tilde G_{\mathcal A \mathcal B} \neq 0$.

---

### 3. Omitted $\partial N$ Terms in the Uncontracted Derivative $\partial_{\tilde A} h^{\tilde D \tilde E}$

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Section 3.3, line 1332 and the $\mathcal P$-derivative specializations at lines 1336, 1339, 1362, and 1369.
- **Claimed statement**: Equation line 1332 asserts
  $$\partial_{\tilde A} h^{\tilde D \tilde E} = -h^{\tilde B \tilde D}\,{}^{\mathrm H}\Gamma^{\tilde E}_{\tilde B \tilde A} - h^{\tilde C \tilde E}\,{}^{\mathrm H}\Gamma^{\tilde D}_{\tilde C \tilde A},$$
  and lines 1336, 1339, 1362, and 1369 expand the $\partial_E$ and $N^E_B \partial_E$ cases using only those two Christoffel sums.
- **Mathematical discrepancy**: Because $h^{\tilde D \tilde E}$ is only the pseudoinverse of $\tilde G^{\mathrm H}_{\tilde B \tilde C}$, satisfying $\sum_{\tilde B} h^{\tilde D \tilde B} \tilde G^{\mathrm H}_{\tilde B \tilde C} = N^{\tilde D}_{\tilde C}$ and $\sum_{\tilde B} h^{\tilde D \tilde B} N^{\tilde E}_{\tilde B} = h^{\tilde D \tilde E}$, differentiating $h N = h$ produces two additional slice-projector derivative terms:
  $$\partial_{\tilde A} h^{\tilde D \tilde E} = -h^{\tilde B \tilde D}\,{}^{\mathrm H}\Gamma^{\tilde E}_{\tilde B \tilde A} - h^{\tilde C \tilde E}\,{}^{\mathrm H}\Gamma^{\tilde D}_{\tilde C \tilde A} + h^{\tilde C \tilde E} \partial_{\tilde A} N^{\tilde D}_{\tilde C} + h^{\tilde D \tilde B} \partial_{\tilde A} N^{\tilde E}_{\tilde B}.$$
  When $\tilde A = q \in \mathrm{Fin}\, n_{\mathcal V}$ (`pderiv_inr_horizMetricInv_exact`), $\partial_q N = 0$ so both extra terms vanish (hence lines 1340–1341, 1366, 1373, 1389, and 1392 hold unconditionally). On a nonlinear curved gauge-fixing slice $\Sigma = \{\chi = 0\}$, however, $\partial_E N^{\tilde D}_{\tilde C} \neq 0$, so line 1332 fails uncontracted.
- **Verified Lean counterexample (`Papers/arxiv-2302.06095/O3Witness.lean`)**:
  - On the genuine compact semisimple $O(3)$ curved-slice chart `o3GaugeSlice` at `o3BasePoint` (satisfying $\chi(Q_0) = 0$ by `o3Chi_basePoint`), `pderiv_horizMetricInv_eq_1332_counterexample` proves that $\partial_{u_1} h^{v_3, u_1}(x_0) = 1$, whereas the right-hand side of line 1332 evaluates to $0$, an exact $+1$ discrepancy accounted for by $+h^{u_1, u_1}(x_0)\,\partial_{u_1} N^{v_3}_{u_1}(x_0) = 1$ (`o3_pderiv_projN_ne_zero`).
- **Verified exact repair (`Papers/arxiv-2302.06095/KillingAndSigma.lean`)**:
  - `pderiv_horizMetricInv_exact` proves the complete formula with both $+\partial N$ terms restored; `pderiv_inr_horizMetricInv_exact`, `pderiv_inr_horizMetricInv_inl_exact`, `pderiv_inr_horizMetricInv_inr_exact`, `sum_projN_inr_pderiv_horizMetricInv_inl_exact`, and `sum_projN_inr_pderiv_horizMetricInv_inr_exact` verify the $\partial_q$ / $N^p_B \partial_p$ specializations unconditionally.
  - `sum_projN_pderiv_horizMetricInv_mul_sigmaDeriv` (and `sum_projN_pderiv_horizMetricInv_mul_sigmaDeriv_split`) proves that the two omitted $\partial N$ terms cancel identically upon contracting into $N^{\tilde E}_{\tilde B}(\partial_{\tilde E} h^{\tilde B \tilde M}) \sigma_{\tilde M}$ (via $N^{\tilde E}_{\tilde B} K^{\tilde B}_\alpha = 0$ and the Appendix C identity `sum_horizMetricInv_mul_pderiv_projN_mul_sigmaDeriv_at`), leaving the remainder derivation in Section 3.3 exact.

---

### 4. Upper Christoffel Index in the Section 3.3 $\mathcal P\text{–}\mathcal V$ Trace Contraction

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Section 3.3, line 1411 (cf. Appendix B, line 1759).
- **Claimed statement**: Line 1411 states $-h^{Ab}\check\Gamma^q_{Ab}\check\Gamma^\alpha_{\alpha q} = -\frac12 h^{Eb}\,{}^{\mathrm H}\Gamma^E_{bE}\sigma_q$, printing upper index $E$ instead of $q$ on ${}^{\mathrm H}\Gamma$.
- **Mathematical discrepancy**: Substituting $\sum_\alpha \check\Gamma^\alpha_{\alpha q} = \frac12 \sigma_q$ (`sum_checkGamma_inr_diag_inl`) and $\sum_A h^{Ab} \check\Gamma^q_{Ab} = \sum_E h^{Eb}\,{}^{\mathrm H}\Gamma^q_{bE}$ (`checkGamma_inl_inl_inl` plus $hN = h$), the upper index on ${}^{\mathrm H}\Gamma$ must be $q$ as in Appendix B line 1759 (`-\frac12 h^{Eb}\,{}^{\mathrm H}\Gamma^q_{bE}\sigma_q`), rather than $E$ leaving $\sigma_q$ uncontracted.
- **Verified Lean counterexample (`Papers/arxiv-2302.06095/O3Errata.lean`)**:
  - On `o3GaugeSlice` at `o3BasePoint` (`a = 1`), `checkRicciRemainder_PV_1411_counterexample` proves that the left-hand side $-\sum_{A,b,q} h^{Ab}\check\Gamma^q_{Ab}\check\Gamma^\alpha_{\alpha q}$ equals $-85/216$, whereas the literal printed right-hand side $-\frac12 \sum_{E,b,q} h^{Eb}\,{}^{\mathrm H}\Gamma^E_{bE}\sigma_q$ evaluates to $0$.
- **Verified repair (`Papers/arxiv-2302.06095/RicciRemaindersBlocks.lean`)**:
  - `sum_PV_checkGamma_inr_diag` proves the exact identity with upper index `Sum.inr q` (`horizChristoffel S x (Sum.inr q) (Sum.inr b) (Sum.inl E)`), matching `checkRicciRemainder_PV_block` and Appendix B line 1759.

---

### 5. Derivative Index Typo $K^R_{\mu,n}$ in Appendix A Relation `(C)`

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Appendix A, line 1574 (relation `(C)`).
- **Claimed statement**: Differentiating $\tilde G^{\mathrm H}_{p\tilde R} K^{\tilde R}_\mu = 0$ with respect to $Q^D$, line 1574 prints the third term as $\tilde G^{\mathrm H}_{pR} K^R_{\mu,n}$.
- **Mathematical discrepancy**: The derivative is taken with respect to $Q^D$, so the third term must be $\tilde G^{\mathrm H}_{pR} K^R_{\mu,D}$; literally, $K^R_{\mu,n} = \partial_{f^n} K^R_\mu(Q^*) = 0$ vanishes identically for every $n \in \mathrm{Fin}\, n_{\mathcal V}$.
- **Verified Lean counterexample (`Papers/arxiv-2302.06095/O3Errata.lean`)**:
  - `appA_caseC_1574_counterexample` proves on `o3GaugeSlice` at `o3BasePoint` ($\mu = 0, p = 0, D = 2$) that the literal left-hand side of line 1574 with `pderiv (Sum.inr n)` evaluates to $-1/3 \neq 0$ for every `n : Fin 3`.
- **Verified repair (`Papers/arxiv-2302.06095/Projectors.lean`)**:
  - `pderiv_killingFull_mul_horizMetric_caseC` proves Appendix A relation `(C)` unconditionally on `fullDomain S` with `pderiv (Sum.inl D)`.

---

### 6. Index Case Typo $K^R_{\alpha,q}$ in Appendix A Killing Relation `II`

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Appendix A, line 1610 (Killing relation `II`).
- **Claimed statement**: For $(\tilde A, \tilde B) = (p, q)$, line 1610 prints the fourth term as $\tilde G^{\mathrm H}_{pr} K^R_{\alpha,q}$ with uppercase $R$.
- **Mathematical discrepancy**: Contraction over $r \in \mathrm{Fin}\, n_{\mathcal V}$ requires lowercase $r$ in $K^r_{\alpha,q}$; with uppercase $R$, the index $r$ is left uncontracted and $K^R_{\alpha,q} = \partial_{f^q} K^R_\alpha(Q^*) = 0$ vanishes identically for every $R \in \mathrm{Fin}\, n_{\mathcal P}$.
- **Verified Lean counterexample (`Papers/arxiv-2302.06095/O3Errata.lean`)**:
  - `appA_killing_caseII_1610_counterexample` proves on `o3GaugeSlice` at `o3BasePoint` ($\alpha = 0, p = 1, q = 2$) that the literal left-hand side of line 1610 with `Sum.inl R` evaluates to $-1 \neq 0$ for every `R : Fin 6`.
- **Verified repair (`Papers/arxiv-2302.06095/KillingAndSigma.lean`)**:
  - `killing_horizMetric_caseII` proves Killing relation `II` unconditionally on `fullDomain S` with `pderiv (Sum.inr q) (fun y ↦ killingFull S α y (Sum.inr r)) x`.

---

### 7. Separate Non-Vanishing of the Mixed Christoffel Traces $\check\Gamma^B_{B\alpha}$ and $\check\Gamma^p_{p\alpha}$

- **Compiled location (`arXiv:2302.06095v2`)**: `main.tex`, Appendix B, lines 1683–1689, 1761–1763, and 1795–1797.
- **Claimed statement**: The three Appendix B remainder tables state separately that $\check\Gamma^\epsilon_{AC} \check\Gamma^D_{D\epsilon} = 0$, $\check\Gamma^\alpha_{AC} \check\Gamma^p_{p\alpha} = 0$, $-\check\Gamma^\alpha_{Ab} \check\Gamma^B_{B\alpha} = 0$, $-\check\Gamma^\alpha_{Ab} \check\Gamma^p_{p\alpha} = 0$, $-\check\Gamma^\alpha_{bA} \check\Gamma^B_{B\alpha} = 0$, and $-\check\Gamma^\alpha_{bA} \check\Gamma^p_{p\alpha} = 0$.
- **Mathematical discrepancy**: Using the nonholonomic Christoffel formula for $\check\Gamma^{\tilde D}_{\tilde D \alpha}$ and antisymmetry of $\tilde{\mathscr F}^\sigma$ against symmetry of $h$, the diagonal $\mathcal P\text{–}\mathcal P$ and $\mathcal V\text{–}\mathcal V$ parts vanish (`sum_symm_mul_antisymm`), leaving
  $$\sum_{p} \check\Gamma^p_{p\alpha} = -\frac{1}{2} \sum_{E, p, \sigma} h^{Ep}\,\tilde{\mathscr F}^\sigma_{Ep}\,\tilde d_{\alpha\sigma}, \qquad \sum_{B} \check\Gamma^B_{B\alpha} = +\frac{1}{2} \sum_{E, p, \sigma} h^{Ep}\,\tilde{\mathscr F}^\sigma_{Ep}\,\tilde d_{\alpha\sigma}.$$
  Thus only the combined horizontal trace $\sum_B \check\Gamma^B_{B\alpha} + \sum_p \check\Gamma^p_{p\alpha} = 0$ vanishes identically (`sum_checkGamma_inl_diag_inr_eq_zero`), whereas the two block traces individually can be equal and opposite nonzero numbers whenever the cross-block inverse metric $h^{Ep}$ and mixed mechanical curvature $\tilde{\mathscr F}^\sigma_{Ep}$ couple nontrivially.
- **Verified Lean counterexamples (`Papers/arxiv-2302.06095/O3Errata.lean`)**:
  - On the flat-slice compact semisimple $O(3)$ chart `o3FlatSlice` at `o3CounterPoint` (with $\chi(Q_{\mathrm c}) = 0$ proved in `o3FlatSlice_chi_counterPoint`):
    - `sum_checkGamma_inl_V_diag_inr_o3Counter_eq` proves $\sum_p \check\Gamma^p_{p0} = 1/5$ (`sum_checkGamma_inl_V_diag_inr_counterexample` $\neq 0$).
    - `sum_checkGamma_inl_P_diag_inr_o3Counter_eq` proves $\sum_B \check\Gamma^B_{B0} = -1/5$ (`sum_checkGamma_inl_P_diag_inr_counterexample` $\neq 0$).
  - `o3CounterPoint_scalarCurvature_and_mixed_traces` (`Papers/arxiv-2302.06095/ScalarCurvature.lean`) confirms simultaneously that Main Theorem 1 still holds identically at `o3CounterPoint`.
- **Verified repair (`Papers/arxiv-2302.06095/NonholonomicChristoffel.lean`, `Papers/arxiv-2302.06095/RicciRemaindersBlocks.lean`)**:
  - `sum_checkGamma_inl_V_diag_inr` and `sum_checkGamma_inl_P_diag_inr` formalize the exact nonzero expressions for the individual traces, while `sum_checkGamma_inl_diag_inr_eq_zero` proves that their combined sum vanishes identically on `fullDomain S`, keeping the combined remainder sums in `checkRicci` and `checkRicciRemainder` exact.

---

### 8. Minor Typographic Index Notes

In addition to the seven mathematical discrepancies above, the following minor index/symbol typos in `main.tex` (`arXiv:2302.06095v2`) were identified and resolved using the intended indices in the Lean formalization:

| `main.tex` line | Printed text | Intended / formalized form | Lean module |
| :--- | :--- | :--- | :--- |
| 648 | $H_B \tilde G^{\mathrm H}_{AC}$ | $H_b \tilde G^{\mathrm H}_{AC}$ (matches line 655) | `NonholonomicChristoffel.lean` |
| 860 | Second equality repeats $\check\Gamma^D_{aB} = {}^{\mathrm H}\Gamma^D_{aB}$ | $\check\Gamma^p_{aB} = {}^{\mathrm H}\Gamma^p_{aB}$ (matches line 996) | `NonholonomicChristoffel.lean` |
| 883 | $\check\Gamma^D_{a\mu}\tilde G^{\mathrm H}_{Da} + \check\Gamma^p_{A\mu}\tilde G^{\mathrm H}_{pA} = -\frac12 \mathbb C^\epsilon_{Aa}\tilde d_{\mu\epsilon}$ | $\check\Gamma^D_{A\mu}\tilde G^{\mathrm H}_{Da} + \check\Gamma^p_{A\mu}\tilde G^{\mathrm H}_{pa} = -\frac12 \mathbb C^\epsilon_{Aa}\tilde d_{\mu\epsilon}$ (`checkGamma_koszul_mixed2`) | `NonholonomicChristoffel.lean` |
| 1049 | $\check\Gamma^E_{qC}\check\Gamma^q_{DC}$ | $\check\Gamma^E_{qC}\check\Gamma^q_{AE}$ (cf. lines 1090, 1121, 1150) | `RicciBlocks.lean` |
| 1063 | Omits $-\check\Gamma^\alpha_{AC}\check\Gamma^p_{p\alpha}$ | Include $-\check\Gamma^\alpha_{AC}\check\Gamma^p_{p\alpha}$ (present in lines 1104, 1135, 1162, 1688) | `RicciBlocks.lean` |
| 1094 | $\check\Gamma^E_{AC}$ | $\check\Gamma^E_{Ab}$ | `RicciBlocks.lean` |
| 1097 | $\check\Gamma^B_{qB}$ | $\check\Gamma^B_{qb}$ | `RicciBlocks.lean` |
| 1183 | $\check\Gamma^B_{Db}\check\Gamma^D_{\alpha\beta} + \check\Gamma^B_{qb}\check\Gamma^q_{\alpha B}$ | $\check\Gamma^B_{D\beta}\check\Gamma^D_{\alpha B} + \check\Gamma^B_{q\beta}\check\Gamma^q_{\alpha B}$ (cf. lines 1852, 1856) | `RicciBlocks.lean` |
| 1212 | ${}^{\mathrm H}R_{S\tilde E C}{}^M$ and $h^{Sb} N^{\tilde E}_M {}^{\mathrm H}R_{\tilde S \tilde E b}{}^M$ | ${}^{\mathrm H}R_{S\tilde E C}{}^{\tilde M}$ and $h^{Sb} N^{\tilde E}_{\tilde M} {}^{\mathrm H}R_{S\tilde E b}{}^{\tilde M}$ (`horizScalarCurv_eq_blocks`) | `RicciBlocks.lean` |
| 1725, 1727 | $\check\Gamma^B_{CE}$, $\check\Gamma^q_{CE}$ | ${}^{\mathrm H}\Gamma^B_{CE}$, ${}^{\mathrm H}\Gamma^q_{CE}$ (`checkRicciRemainder_PP_block`) | `RicciRemaindersBlocks.lean` |
| 1791 | $\check\Gamma^E_{ba}$ | $\check\Gamma^E_{bA}$ (`checkRicciRemainder_VP_block`) | `RicciRemaindersBlocks.lean` |

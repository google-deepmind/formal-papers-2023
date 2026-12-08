# Analysis of Linearized Weyl Gravity via the Hamilton–Jacobi Method

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Alberto Escalante and Víctor Alberto Zavala-Pérez, *"Analysis of
linearized Weyl gravity via the Hamilton-Jacobi method"*, `arXiv:2302.07997v1` (2023).

## Source & Attribution

- **Title**: *Analysis of linearized Weyl gravity via the Hamilton-Jacobi method*
- **Author(s)**: Alberto Escalante, Victor Alberto Zavala-Perez
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.07997 (`arXiv:2302.07997v1`); arXiv gr-qc (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Scope

Every compiled mathematical definition, construction, equation, identity, and dynamical theorem in
Sections 1–2 of `main.tex` (`arXiv:2302.07997v1`, including Eqs. (1)–(78) and the prose metric
convention, Hessian nullity, and 6-degree-of-freedom counting results at lines 36, 100, and 207;
Section 3 *Conclusions* is prose commentary) is formalized in `namespace Papers.arxiv_2302_07997`
with zero `sorry` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

The formalization builds on shared canonical carriers across `Mathlib`, `TauCeti`, and `PaperLib`:
- `EuclideanSpace ℝ (Fin 4)` (`Spacetime`), `EuclideanSpace ℝ (Fin 3)` (`Space3`), Schwartz function
  spaces `𝓢(Spacetime, ℝ)` and `𝓢(Space3, ℝ)` (`SchwartzMap`), and `LinearMap.BilinForm`;
- `PaperLib.Geometry.PseudoRiemannian.Conformal.WeylCurvature` and
  `PaperLib.LinearAlgebra.BilinearForm.LorentzianSpectrum` (`LinearMap.BilinForm.lorentzForm`) for
  the 4D Weyl-squared identity (Eq. (1)) and flat Minkowski curvature verification;
- `TauCeti.Manifold.ContMDiffNondegenerateMetric`, `TauCeti.linearLegendreMap`,
  `TauCeti.legendreHamiltonian`, `TauCeti.SymplecticForm`, and `TauCeti.cotangentSymplecticForm` for
  the smooth pseudo-Riemannian metric, Legendre transform, and canonical symplectic structure.

Minor statement discrepancies present in the source preprint (action normalization factors across
Eqs. (1), (3), and (5), Stage-2 Frobenius constraint indices and signs in Eqs. (38)–(40), off-shell
secondary-constraint terms omitted in Eqs. (45), (48)–(50), and (55), the `1/2` factor in Eq. (59)
vs. Eq. (63), typographical 2D/3D slips in Eqs. (22) and (25), and the `18` vs `24`
dynamical-variable count at Section 2, `main.tex:207`) are repaired in the formalization and
accompanied by explicit counterexample theorems proved under standard Lean axioms in
[Formalization Notes](#formalization-notes).

## Module Map

Package modules: [`Papers/arxiv_2302_07997/`](Papers/arxiv_2302_07997/) (`Papers.arxiv_2302_07997`).

| Module | Topic | Main Source Coverage |
| :--- | :--- | :--- |
| [`Spacetime.lean`](Papers/arxiv_2302_07997/Spacetime.lean) | `ℝ⁴`, `ℝ³`, mostly-positive Minkowski form `η = diag(-1,1,1,1)` | Sec. 1 (line 36) |
| [`WeylCurvature4D.lean`](Papers/arxiv_2302_07997/WeylCurvature4D.lean) | Smooth Minkowski metric, vanishing curvature, 4D Weyl-squared identity | Sec. 1, Eq. (1) |
| [`Perturbation4D.lean`](Papers/arxiv_2302_07997/Perturbation4D.lean) | 4D Schwartz calculus, `MetricPerturbation`, nondegeneracy of `η + h` | Eq. (2) |
| [`LinearizedCurvature.lean`](Papers/arxiv_2302_07997/LinearizedCurvature.lean) | Linearized Riemann/Ricci/scalar tensors and quadratic `L²` invariants | Eqs. (1)–(2) |
| [`LinearizedWeylAction.lean`](Papers/arxiv_2302_07997/LinearizedWeylAction.lean) | Linearized Weyl action (Eq. (3)), relation to Eq. (1), Euler–Lagrange tensor | Eqs. (3), (62) |
| [`FirstOrderAction.lean`](Papers/arxiv_2302_07997/FirstOrderAction.lean) | 3+1 decomposition, extrinsic variable `K_{ij}`, first-order action (Eq. (5)) | Eqs. (4)–(5) |
| [`LegendreAndHessian.lean`](Papers/arxiv_2302_07997/LegendreAndHessian.lean) | 22-dim velocity space, Legendre momenta, Hessian rank `5` / nullity `17`, `ℋ_c` | Eqs. (5)–(11), (17)–(19), Sec. 2 (line 100) |
| [`SpatialFields.lean`](Papers/arxiv_2302_07997/SpatialFields.lean) | 3D spatial Schwartz operators, `SymTensor3Field`, `FieldConfig3`, `PhaseSpace` | Sec. 2 (lines 81–125) |
| [`PhaseSpaceAndBrackets.lean`](Papers/arxiv_2302_07997/PhaseSpaceAndBrackets.lean) | `TauCeti.SymplecticForm` on `PhaseSpace`, cotangent bridge, Poisson brackets | Eqs. (12)–(16) |
| [`DiracBrackets.lean`](Papers/arxiv_2302_07997/DiracBrackets.lean) | Primary constraints, `Δ`/`Δ⁻¹` on symmetric tensors, Dirac brackets | Eqs. (19), (21)–(31) |
| [`FrobeniusInvolution.lean`](Papers/arxiv_2302_07997/FrobeniusInvolution.lean) | `canonicalHamVal`, Frobenius Stages 1–2, contracted Bianchi, non-vacuity | Eqs. (18), (32)–(40) |
| [`HamiltonJacobiEquations.lean`](Papers/arxiv_2302_07997/HamiltonJacobiEquations.lean) | HJ constraint `ℋ`, fundamental differential, characteristic equations, counterexamples | Eqs. (19)–(20), (33)–(61) |
| [`TimeSlice.lean`](Papers/arxiv_2302_07997/TimeSlice.lean) | Constant-time restriction `timeSlice t : 𝓢(Spacetime, ℝ) →L[ℝ] 𝓢(Space3, ℝ)` | Sec. 2 (lines 55–225) |
| [`GaugeSymmetry.lean`](Papers/arxiv_2302_07997/GaugeSymmetry.lean) | HJ variation ansatz `δh_{μν}` and expanded coefficients `Ξ_{(1)}, Ξ^i_{(2)}, Ξ_{(6)}, Ξ^{ij}_{(8)}` | Eqs. (63)–(69) |
| [`GaugeInvariance.lean`](Papers/arxiv_2302_07997/GaugeInvariance.lean) | Linearized Bach identities, reparametrization, Weyl + diff gauge invariance | Eqs. (70)–(78) |
| [`DynamicsEquivalence.lean`](Papers/arxiv_2302_07997/DynamicsEquivalence.lean) | Equivalence of 3+1 HJ evolution + constraints with linearized Bach / stationarity | Eqs. (37), (42)–(57), (62) |
| [`DegreesOfFreedomAndGaugeBridge.lean`](Papers/arxiv_2302_07997/DegreesOfFreedomAndGaugeBridge.lean) | Pure-gauge HJ–4D bridge, Eq. (59) & action counterexamples, exact `DOF = 6` counting | Eqs. (58)–(61), (63), (75)–(78), Sec. 2 (line 207) |

## Source Correspondence

- **Metric signature & 4D Weyl-squared identity (Sec. 1, `main.tex:36`, Eq. (1))**: `minkowskiBilin4_eq_neg_lorentzForm`, `minkowskiMetric4`, `minkowskiMetric4_curvature_vanishes`, and `weylTensor_contractSq_eq_four_dim` (Eq. (1)).
- **Metric perturbation & linearized Weyl action (Eqs. (2)–(3))**: `perturbedBilin4`, `perturbedBilin4_nondegenerate_of_bound`, `linearizedCurvatureAction_eq_invs`, `linearizedWeylAction`, and `linearizedWeylAction_eq_half_linearizedCurvatureAction`.
- **3+1 first-order formulation (Eqs. (4)–(5))**: `extrinsicVar`, `spatialRicci`, `firstOrderAction4`, `firstOrderAction4_onShell_eq_half_linearizedWeylAction`, and `firstOrderAction4_onShell_eq_quarter_linearizedCurvatureAction`.
- **Legendre map, Hessian rank/nullity, and canonical Hamiltonian (Eqs. (6)–(11), (17)–(18), Sec. 2, `main.tex:100`)**: `pointwiseMomentum`, `hessianLinearOp`, `rank_hessianMatrix` (`= 5`), `finrank_ker_hessianLinearOp` (`= 17`), `hessianNullVec0`, `pointwiseMomentum_k_trace` (`Ω_{(0)}`), `linearLegendreMap_pointwiseFirstOrderLag`, `legendreHamiltonian_pointwiseFirstOrderLag`, and `integral_hessian_norm_sq_sub_trace_sq`.
- **Poisson and Dirac brackets (Eqs. (12)–(16), (19), (21)–(31))**: `phaseSpaceSymplecticForm`, `phaseSpaceSymplecticForm_eq_integral_cotangent`, `poissonBracket_K_Pi` through `poissonBracket_lam_upsilon`, `omega0Field`–`omega4Field`, `poissonBracket_omega3_omega4`, `deltaSymOp`, `deltaSymOpInv`, `diracBracketGrad`, and `diracBracket_K_Pi` through `diracBracket_h_lam`.
- **Frobenius integrability & complete involution (Eqs. (32)–(40))**: `stage1FundamentalDiff_omega0`–`_omega2`, `omega6Field`–`omega8Field`, `diracBracket_omega0_hamC`–`diracBracket_omega8_hamC`, `isFirstClassSurface`, `frobenius_involution_closed`, and `exists_nontrivial_constraintSurface`.
- **HJ characteristic equations & 4D Bach equivalence (Eqs. (19)–(20), (41)–(57), (62))**: `hjHamiltonianConstraint`, `fundamentalDiff_eq_sum`, `fundamentalDiff_h`–`fundamentalDiff_piK_expanded`, `fundamentalDiff_firstClass_eq_zero`, `fundamentalDiff_hamC_eq_zero`, `fundamentalDiff_pureTime_*`, `firstOrderHJ_iff_linearizedBach`, `firstOrderHJ_iff_firstVariation`, `pureTimeHJ_iff_linearizedBach_of_traceGauge`, and `exists_nontrivial_traceGauge`.
- **Gauge symmetries & pure-gauge bridge (Eqs. (58)–(61), (63)–(78))**: `hjMetricVariation`, `deltaAction_hjMetricVariation_eq_eq63`, `xi1Expr_eq_xi6Expr`, `deltaAction_hjMetricVariation_eq_eq64`, `deltaAction_hjMetricVariation_eq_eq69`, `xiVecExpr_eq_eq70`, `deltaAction_reparam_eq_eq72`, `hjMetricVariation_eq_weylGaugeShift`, `linearizedWeylAction_add_weylGaugeShift`, `linearizedCurvatureAction_add_weylGaugeShift`, and `hjPureGauge_eq_timeSlice_weylGaugeShift`.
- **Constraint-rank & DOF counting (Sec. 2, `main.tex:207`)**: `finrank_phaseSpacePointwise` (`= 44`), `finrank_range_pointwiseSecondClassMap` (`= 12`), `finrank_range_fourierFirstClassMap` (`= 10` for all `k ≠ 0`), `finrank_range_fourierAllConstraintsMap` (`= 22`), `physicalDOF_full_phaseSpace` (`= 6`), `physicalDOF_dynamicalSpace` (`= 6` on 24-dim `DynamicalSpace`), and `physicalDOF_eighteen_erratum`.

## Formalization Notes

All entries below apply strictly to the compiled source `main.tex`
(`arXiv:2302.07997v1`, with compiled PDF equation numbers (1)–(78)) and are established under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in
`namespace Papers.arxiv_2302_07997`. Every item is a local statement discrepancy that admits an
exact repair preserving the paper's downstream derivations and conclusions.

### 1. Overall Action Normalization Factors (Eqs. (1), (3), (5))

- **Source locations**: Eq. (1) (`main.tex:42-44`), Eq. (3) (`main.tex:52-55`), and Eq. (5)
  (`main.tex:63-67`).
- **Discrepancy**: Expanding the 4D Weyl-squared curvature density
  `R_{αβμν} R^{αβμν} - 2 R_{μν} R^{μν} + (1/3) R²` (Eq. (1), represented at quadratic order by
  `linearizedCurvatureAction h`) around the Minkowski metric `η = diag(-1, 1, 1, 1)` yields twice
  the linearized Weyl action `linearizedWeylAction h` (Eq. (3)), whereas evaluating the first-order
  3+1 action `firstOrderAction4 h (extrinsicVar h) λ` (Eq. (5)) on the `K = extrinsicVar h` shell
  yields half of Eq. (3) (hence one quarter of `linearizedCurvatureAction h`).
- **Exact repaired relations & counterexample**:
  - `Papers.arxiv_2302_07997.linearizedWeylAction_eq_half_linearizedCurvatureAction`:
    `linearizedWeylAction h = (1 / 2) * linearizedCurvatureAction h`.
  - `Papers.arxiv_2302_07997.firstOrderAction4_onShell_eq_half_linearizedWeylAction`:
    `firstOrderAction4 h (extrinsicVar h) lam = (1 / 2) * linearizedWeylAction h`.
  - `Papers.arxiv_2302_07997.firstOrderAction4_onShell_eq_quarter_linearizedCurvatureAction`:
    `firstOrderAction4 h (extrinsicVar h) lam = (1 / 4) * linearizedCurvatureAction h`.
  - `Papers.arxiv_2302_07997.linearizedWeylAction_ne_linearizedCurvatureAction_counterexample`:
    constructs the explicit nonzero weak-field pure-lapse Gaussian metric perturbation
    `h = lapsePerturbation ((1 / 2 : ℝ) • realGaussian4)` (with `(perturbedBilin4 h x).Nondegenerate`
    everywhere) for which `linearizedWeylAction h ≠ 0` and all three actions
    (`linearizedCurvatureAction h`, `linearizedWeylAction h`,
    `firstOrderAction4 h (extrinsicVar h) 0`) take pairwise distinct values.
- **Impact**: Overall constant rescalings of the action leave the Euler–Lagrange equations and gauge
  invariance (Eqs. (62)–(78)) unchanged, though the relative `1/2` factor between Eq. (3) and Eq. (5)
  enters when comparing Eqs. (6)–(18) against the unreduced action.

### 2. Stage-2 Frobenius Integrability Brackets (Eqs. (38)–(40))

- **Source locations**: Eqs. (38)–(40) (`main.tex:175-178`).
- **Discrepancies**:
  1. Eq. (38) (`main.tex:175`) prints `(1/2) ∇² Ω_{(0)} + (1/2) Ω_{(6)}` in place of
     `(1/2)(∇² Ω_{(0)} + Ω_{(7)})`, repeating `Ω_{(6)} = π̃` where the Hamiltonian gradient
     contributes `Ω_{(7)} = ∂_i ∂_j Π^{ij}`.
  2. Eq. (39) (`main.tex:176`) prints `+2 ∂_i Ω_{(7)}^{0i}` in place of `-2 ∑_i ∂_i Ω_{(8)}^{0i}`,
     inverting the sign and writing label `(7)` for `(8)`.
  3. Eq. (40) (`main.tex:177`) prints `Ω_{(7)}^{0i}` instead of `Ω_{(8)}^{0i} = ∂_j π^{ij}`.
- **Exact repaired relations & counterexamples**:
  - `Papers.arxiv_2302_07997.diracBracket_omega6_hamC`:
    `diracBracketGrad (gradOmega6 φ) (gradHamC z) = (1 / 2) * l2Inner3 φ (laplacian3 (omega0Field z) + omega7Field z)`.
  - `Papers.arxiv_2302_07997.diracBracket_omega7_hamC`:
    `diracBracketGrad (gradOmega7 φ) (gradHamC z) = -2 * l2Inner3 φ (∑ i, partial3 i (omega8Field z i))`.
  - `Papers.arxiv_2302_07997.diracBracket_omega8_hamC`:
    `diracBracketGrad (gradOmega8 i φ) (gradHamC z) = 0` (by the 3D contracted Bianchi identity
    `div_spatialRicciAdjoint3`).
  - `Papers.arxiv_2302_07997.diracBracket_omega6_hamC_erratum_counterexample`: exhibits `(z, φ)`
    satisfying **all** primary constraints (`Ω_{(0)} = Ω_{(1)} = Ω_{(2)}^{0i} = Λ_{(3)} = Λ^{(4)} = 0`)
    for which the printed Eq. (38) RHS vanishes while `diracBracketGrad (gradOmega6 φ) (gradHamC z) ≠ 0`.
  - `Papers.arxiv_2302_07997.diracBracket_omega7_hamC_erratum_counterexample`: exhibits `(z, φ)`
    satisfying **all** primary constraints (`Ω_{(0)} = Ω_{(1)} = Ω_{(2)}^{0i} = Λ_{(3)} = Λ^{(4)} = 0`,
    together with `Ω_{(6)} = Ω_{(7)} = 0`) where the printed sign `+2` disagrees with the exact Dirac bracket.
- **Impact**: Weak closure on the full first-class constraint surface (`isFirstClassSurface`,
  `frobenius_involution_closed`) holds verbatim.

### 3. Off-Shell Secondary-Constraint Omissions in Characteristic Equations (Eqs. (45), (48)–(50), (55))

- **Source locations**: Eq. (45) (`main.tex:190`), Eqs. (48)–(50) (`main.tex:193-195`), and Eq. (55)
  (`main.tex:203`).
- **Discrepancies**: Off-shell (even on the primary constraint surface), the fundamental differential
  contributions from `spatialRicciAdjoint3` and `gradHamC` carry multiples of the secondary
  constraints `Ω_{(7)} = ∂_m ∂_n Π^{mn}` and `Ω_{(8)}^{0i} = ∂_m π^{im}` that vanish only once the
  secondary constraints are imposed:
  - Eq. (45) (`dλ^{ij}`) omits `+ δ_{ij} Ω_{(7)} dt`.
  - Eq. (48) (`dπ^{00}`) prints `0` instead of `(1/2) Ω_{(7)} dt`.
  - Eq. (49) (`dπ^{0i}`) prints `0` instead of `2 Ω_{(8)}^{0i} dt`.
  - Eqs. (50) and (55) (`dπ^{ij}`) omit `+ (1/2) δ_{ij} Ω_{(7)} dt`.
- **Exact repaired relations, on-shell recovery & counterexamples**:
  - Exact off-shell formulas: `fundamentalDiff_lam_expanded`, `fundamentalDiff_piH00`,
    `fundamentalDiff_piH0`, `fundamentalDiff_piH_expanded`, `fundamentalDiff_pureTime_piH`.
  - On-shell recovery (`Ω_{(7)} = 0` or `Ω_{(8)}^{0i} = 0`): `fundamentalDiff_lam_onShell`,
    `fundamentalDiff_piH00_onShell`, `fundamentalDiff_piH0_onShell`, `fundamentalDiff_piH_onShell`,
    `fundamentalDiff_pureTime_piH_onShell`.
  - Explicit primary-surface counterexamples:
    - `Papers.arxiv_2302_07997.fundamentalDiff_lam_erratum_counterexample` (Eq. (45)),
    - `Papers.arxiv_2302_07997.fundamentalDiff_piH00_erratum_counterexample` (Eq. (48)),
    - `Papers.arxiv_2302_07997.fundamentalDiff_piH0_erratum_counterexample` (Eq. (49)),
    - `Papers.arxiv_2302_07997.fundamentalDiff_piH_erratum_counterexample` (Eqs. (50) and (55)).

### 4. Shift Variation Coefficient `dh_{0i}` (Eq. (59) vs. Eq. (63))

- **Source locations**: Eq. (59) (`main.tex:211`) and Eq. (63) (`main.tex:223-225`).
- **Discrepancy**: Eq. (59) prints `dh_{0i} = dξ^{(2)}_{0i}` (factor `1`), whereas Eq. (63) writes
  `δh_{μν} = ... + (1/2)(δ_μ^0 δ_ν^i + δ_μ^i δ_ν^0) δξ^{(2)}_{0i}`, corresponding to
  `δh_{0i} = (1/2) δξ^{(2)}_{0i}` (factor `1/2`). All subsequent gauge identities (Eqs. (64), (67),
  (72), (76)–(78)) use the `1/2` normalization of Eq. (63) (`hjMetricVariation_eq_weylGaugeShift`,
  `hjPureGauge_eq_timeSlice_weylGaugeShift`).
- **Counterexamples**:
  - `Papers.arxiv_2302_07997.hjMetricVariation_zero_succ_ne_eq58`: proves
    `(hjMetricVariation ξ1 ξ2 ξ6 ξ8).entry 0 j.succ ≠ ξ2 j` whenever `ξ2 j ≠ 0`.
  - `Papers.arxiv_2302_07997.exists_hjMetricVariation_zero_succ_ne_eq58`: exhibits a concrete
    4D Gaussian witness `ξ2 _ = realGaussian4`.

### 5. Dynamical Variable Count in Degree-of-Freedom Counting (Section 2, `main.tex:207`)

- **Source location**: Section 2 (`main.tex:207`).
- **Discrepancy**: Line 207 states that *"the number of dynamical variables is 18. Not taking into
  account `Ω_{(1)}` and `Ω_{(2)}^{0i}` (since `π^{00}` and `π^{0i}` are not dynamical) we have six
  first class constraints, therefore the system has six degrees of freedom."* With `18` dynamical
  phase-space variables and `6` first-class constraints, Dirac's formula gives
  `(18 - 2 × 6) / 2 = 3 ≠ 6`.
- **Repair & witness**:
  - `Papers.arxiv_2302_07997.physicalDOF_eighteen_erratum`: verifies `(18 - 2 * 6) / 2 = 3` and
    `(18 - 2 * 6) / 2 ≠ 6`.
  - The dynamical canonical sector `(K_{ab}, h_{ab}, Π^{ab}, π^{ab})` has dimension
    `6 + 6 + 6 + 6 = 24` (`DynamicalSpace`, `finrank_dynamicalSpace = 24`), and quotienting by the
    `6` dynamical first-class constraints `(Ω_{(0)}, Ω_{(6)}, Ω_{(7)}, Ω_{(8)}^{0i})` (proved to have
    rank `6` at every nonzero spatial momentum `k ≠ 0` via `finrank_range_fourierDynamicalConstraintMap`)
    yields `(24 - 2 × 6) / 2 = 6` physical degrees of freedom (`physicalDOF_dynamicalSpace`),
    agreeing with the full 44-dimensional count `(44 - 2 × 10 - 12) / 2 = 6`
    (`physicalDOF_full_phaseSpace`).

### 6. Typographical and Notational Notes

- **3D integration and inverse matrix slips (Eqs. (22) and (25), `main.tex:117-119, 138-140`)**:
  Eq. (22) prints `d^2 y d^2 z` and Eq. (25) prints `δ^2(y-z)` with unsymmetrized `δ_c^b δ_j^k`; all
  canonical brackets (Eqs. (12)–(16), (21), (24), (26)–(31), (33)) are 3-dimensional over `Space3`,
  and `Δ` acts on symmetric `3 × 3` tensor fields (`deltaSymOp`, `deltaSymOpInv`,
  `deltaSymOp_comp_inv`, `deltaSymOpInv_comp`).
- **Spatial divergence in the Legendre Hamiltonian (Eqs. (17)–(18), `main.tex:91-99`)**:
  Pointwise, `TauCeti.legendreHamiltonian` of `pointwiseFirstOrderLag` differs from
  `canonicalHamDensity` (Eq. (18)) by `(1/8)(‖hessH00‖² - (∇² h_{00})²)`
  (`legendreHamiltonian_pointwiseFirstOrderLag`), which is a pure spatial divergence on `Space3`
  whose integral over `ℝ³` vanishes identically (`integral_hessian_norm_sq_sub_trace_sq`), so the
  integrated functional `canonicalHamVal` matches Eq. (18) verbatim.
- **Typo in Eq. (78) (`main.tex:287`)**: Eq. (78) drops `δ` before `ξ_ν` in the diffeomorphism term
  `(1/2)(∂_μ ξ_ν + ∂_ν ξ_μ)` while retaining `δξ` in `η_{μν} δξ` (`weylGaugeShift`).

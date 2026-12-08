# Formalization of *Learning Operators for Identifying Weak Solutions to the Navier-Stokes Equations* (`arXiv:2306.10685v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dixi Wang and Cheng Yu, *"Learning operators for identifying weak solutions to the Navier-Stokes equations"*, `arXiv:2306.10685v2` (`lop83.tex`).

All declarations in `Papers/arxiv-2306.10685/` reside inside `namespace Papers.arxiv_2306_10685` and are proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero megatheorems. Every compiled definition, lemma, assumption, and main theorem in `lop83.tex` is formalized on canonical periodic solenoidal Sobolev/Bochner Hilbert spaces (`H d`, `V d`, `Y d T = L²(0, T; V d)`), together with formal disproofs and sharp repairs for six literal discrepancies in `arXiv:2306.10685v2` (notably, the literal Section 3.5.2 / Remark 3.6 claim of 3D Galerkin invariance on arbitrary finite-mode subspaces is formally disproved for $D = 12$, while Theorems 2.8 and 2.9 are proved both unconditionally for the $D$-mode 3D Galerkin solution operator and for exact 3D Leray-Hopf weak solutions on convectively invariant finite-mode subspaces of arbitrary dimension).

## Source & Attribution

- **Title**: *Learning operators for identifying weak solutions to the Navier-Stokes equations*
- **Author(s)**: Dixi Wang, Cheng Yu
- **Copyright**: Copyright © 2023 Dixi Wang, Cheng Yu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10685 (`arXiv:2306.10685v2`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

Entry point: `Papers/arxiv_2306_10685/` (re-exports all 14 modules below).

- `Papers/arxiv-2306.10685/Defs.lean`: Periodic solenoidal Hilbert spaces `H d`, `V d`, Bochner solution space `Y d T = L²(0, T; V d)`, separable orthonormal basis `yBasis`, Stokes eigenbasis encoders/decoders (`encoderH`, `decoderH`, `projH`, `encoderY`, `decoderY`, `projY`), `FNNClass`, Lemma 2.3 (`lipschitzWith_encoderH`, `lipschitzWith_decoderH`, `lipschitzWith_encoderY`, `lipschitzWith_decoderY`), Assumptions 2.4–2.5 (`SatisfiesEnergyBound`, `IsLowDimInit`), projection errors (`projErrH`, `empProjErrH`, `projErrY`, `empProjErrY`), and reduced/neural operators (`psiReduced`, `psiApprox`, `psiNN`).
- `Papers/arxiv-2306.10685/WeakSolution.lean`: Smooth divergence-free compactly-supported test fields `IsSmoothDivFreeTestField`, distributional weak Navier-Stokes equation `IsWeakNS` (eq. (3)), literal and repaired energy inequalities (`IsEnergyInequalityLiteral`, `IsEnergyInequality`), and `IsLerayHopfWeakSol` (Definition 2.2).
- `Papers/arxiv-2306.10685/Galerkin.lean`: Finite-dimensional Galerkin ODE vector field `galerkinCoeffField`, global ODE solution `galerkinCoeffSol` (Section 3.1), uniqueness, and $H$-norm energy contractivity.
- `Papers/arxiv-2306.10685/GalerkinLipschitz.lean`: Galerkin solution `galerkinSol` and operator `galerkinSolOp`, exact projected weak identity (`galerkinSol_weak_identity`), convectively invariant mode sets (`IsConvectivelyInvariantModeSet`, `galerkinSol_eq_higher_of_invariant`, `isLerayHopfWeakSol_galerkinSol_of_invariantModeSet`), and Lemma 3.1 (`exists_lipschitzOnWith_galerkinSolOp_two`, `exists_lipschitzOnWith_galerkinSolOp_three`).
- `Papers/arxiv-2306.10685/LerayHopf2DEnstrophy.lean`: 2D periodic enstrophy cancellation `b(u, u, -Δu) = 0`, uniform enstrophy bounds for 2D Galerkin solutions, and strong Cauchy convergence in `Y 2 T` and `C([0, T]; H 2)`.
- `Papers/arxiv-2306.10685/LerayHopf2DUniqueness.lean`: 2D Lions-Prodi uniqueness `lerayHopf2D_unique` for arbitrary `IsWeakNS 2 ν T u₀` weak solutions (Remark 3.2).
- `Papers/arxiv-2306.10685/LerayHopf2D.lean`: Canonical 2D Leray-Hopf solution operator `lerayHopfSolOp2D`, strong convergence `tendsto_galerkinSolOp_two`, existence of a genuine Leray-Hopf weak solution representative (`exists_isLerayHopfWeakSol_two`), uniqueness identification (`eq_lerayHopfSolOp2D_of_isLerayHopfWeakSol`), global continuity, Borel measurability, and uniform-in-$T$ Lipschitz bound (`exists_lipschitzOnWith_lerayHopfSolOp2D`, Remark 3.2).
- `Papers/arxiv-2306.10685/NetworkApproximation.lean`: Lemma 3.4 (`empiricalProjError_le_H`, `empiricalProjError_le_Y`) and Lemma 3.5 (`exists_fnn_approx_lipschitz_expectation`, `exists_fnn_approx_lipschitz`).
- `Papers/arxiv-2306.10685/SensorBounds.lean`: Section 4 uniform trilinear sensor grid interpolation on $[-\pi, \pi]^3$ (`sensorGridNode`, `trilinearBasisInterp`, `trilinearBasisErr`, `tendsto_trilinearBasisErr`), depth-2 ReLU universal approximation with hidden bias (`depth2ReluNet`, `exists_depth2ReluNet_approx_of_isCompact`), and Lipschitz sensor approximation theorems (`exists_sensor_depth2_approx_of_lipschitz`, `exists_sensor_resolution_and_depth2_approx_of_lipschitz`).
- `Papers/arxiv-2306.10685/MainResults3D.lean`: Tail projection convergence (`tendsto_projErrH_zero`, `tendsto_projErrY_zero`), general Lipschitz operator approximation (`exists_fnn_approx_of_lipschitz`), arbitrary-dimension 3D convectively invariant shear subspaces (`exists_invariant_multimode_shear_subspace`), Theorem 2.8 (`approx_3d_galerkin_lowdim`, `approx_3d_lerayHopf_invariant`), Theorem 2.9 (`exists_sensor_approx_3d_galerkin`, `exists_sensor_approx_3d_lerayHopf_invariant`), and unconditional non-degenerate joint-hypothesis witnesses (`nonvacuity_approx_3d_lerayHopf_invariant`, `nonvacuity_sensor_approx_3d_lerayHopf_invariant`).
- `Papers/arxiv-2306.10685/MainResults.lean`: Theorem 2.7 (`approx_2d_lerayHopf`, `approx_2d_lerayHopf_canonical`) and its unconditional non-degenerate joint-hypothesis witness (`nonvacuity_approx_2d_lerayHopf`).
- `Papers/arxiv-2306.10685/ErrataCounterexamples.lean`, `ErrataGalerkinInvariance.lean`, `ErrataLearningBounds.lean`: Standard-Lean-axioms disproofs of the six literal source discrepancies listed below.

Reusable paper-independent foundations formalized in `PaperLib/`:
- `PaperLib.Analysis.Fourier.PeriodicSobolev.Ladyzhenskaya` (2D and 3D periodic Ladyzhenskaya inequalities)
- `PaperLib.Analysis.PDE.PeriodicStokes`, `PeriodicStokesEigen`, `PeriodicStokesConvection` (periodic solenoidal $L^2$/$H^1$ spaces, Stokes eigenbasis, Galerkin projections, trilinear convective form and skew-symmetry/Ladyzhenskaya bounds)
- `PaperLib.NumericalAnalysis.Approximation.TrilinearGrid` (3D trilinear interpolation and $O(m^{-2})$ error bounds)
- `PaperLib.NumericalAnalysis.NeuralNetwork.ShiftedGridWeights`, `LipschitzApproximation`, `LipschitzRates` (constructive ReLU network approximation rates for Lipschitz functions on $[-M, M]^d$)

## Paper-to-Lean Correspondence

| Paper Item (`lop83.tex`, `arXiv:2306.10685v2`) | Lean Declaration(s) (`Papers.arxiv_2306_10685.*`) |
|---|---|
| Remark 2.1 (`lop83.tex:592-596`) | `H`, `V`, `UnitAddTorus.PeriodicSolenoidalH1` |
| Definition 2.2 (`def:leray`, `lop83.tex:598-614`) | `IsWeakNS`, `IsEnergyInequality`, `IsLerayHopfWeakSol` (literal eq. (4): `IsEnergyInequalityLiteral`, refuted by `not_isEnergyInequalityLiteral_exactSingleModeDecay`) |
| Section 2.2–2.3 (`lop83.tex:617-680`) | `FNNClass`, `encoderH`, `decoderH`, `projH`, `encoderY`, `decoderY`, `projY` |
| Lemma 2.3 (`encoder lips`, `lop83.tex:682-696`) | `lipschitzWith_encoderH`, `lipschitzWith_decoderH`, `lipschitzWith_encoderY`, `lipschitzWith_decoderY` (literal output map refuted by `not_lipschitzWith_one_encoderYLiteral`, `not_lipschitzWith_one_decoderYLiteral`, `exists_nonconstant_Y_orth_range_decoderYLiteral`) |
| Assumptions 2.4–2.5 (`ass:energy`, `ass:lowdim`, `lop83.tex:726-736`) | `SatisfiesEnergyBound`, `IsLowDimInit` |
| Theorem 2.7 (`thm:ICNS_2D`, `lop83.tex:761-769, 1199-1235`) | `approx_2d_lerayHopf`, `approx_2d_lerayHopf_canonical`, `nonvacuity_approx_2d_lerayHopf` |
| Theorem 2.8 (`thm:ICNS_3D_lowdim`, `lop83.tex:774-780, 1236-1269`) | `approx_3d_galerkin_lowdim`, `approx_3d_lerayHopf_invariant`, `exists_invariant_multimode_shear_subspace`, `nonvacuity_approx_3d_lerayHopf_invariant` |
| Theorem 2.9 (`thm:low bound`, `lop83.tex:805-816, 1272-1354`) | `exists_sensor_approx_3d_galerkin`, `exists_sensor_approx_3d_lerayHopf_invariant`, `nonvacuity_sensor_approx_3d_lerayHopf_invariant` |
| Section 3.1 Galerkin ODE (`lop83.tex:823-898`) | `galerkinCoeffField`, `galerkinCoeffSol`, `galerkinSol`, `galerkinSolOp`, `galerkinSol_energy_eq`, `isEnergyInequality_galerkinSol`, `norm_galerkinSolOp_le`, `galerkinSol_weak_identity` |
| Lemma 3.1 (`ICNS:lips`, `lop83.tex:918-1001`) | `galerkinSol_two_diff_bound`, `exists_lipschitzOnWith_galerkinSolOp_two`, `galerkinSol_three_diff_bound`, `exists_lipschitzOnWith_galerkinSolOp_three` |
| Remarks 3.2–3.3 (`2D_psi_lips`, `3D_psi_lips`, `lop83.tex:1002-1008`) | `lerayHopfSolOp2D`, `tendsto_galerkinSolOp_two`, `exists_isLerayHopfWeakSol_two`, `lerayHopf2D_unique`, `exists_lipschitzOnWith_lerayHopfSolOp2D` (omitted prefactor refuted by `disproof_lipschitz_without_prefactor`) |
| Lemma 3.4 (`lemma:empirical proj`, `lop83.tex:1050-1055`) | `empiricalProjError_le_H`, `empiricalProjError_le_Y` |
| Lemma 3.5 (`lemma:auxi`, `lop83.tex:1114-1191`) | `exists_fnn_approx_lipschitz_expectation`, `exists_fnn_approx_lipschitz` (literal radius and unsquared `L_Ψ` refuted by `disproof_literal_input_box_radius`, `disproof_literal_unsquared_lipschitz_step`) |
| Section 3.5.2 & Remark 3.6 (`lop83.tex:1243, 1267-1269`) | Refuted for arbitrary finite-mode subspaces by `exists_lowDim_3d_convective_escape`, `disproof_3d_galerkin_12_isWeakNS`, `disproof_3d_galerkin_higher_eq`; repaired on convectively invariant mode sets by `galerkinSol_eq_higher_of_invariant`, `isLerayHopfWeakSol_galerkinSol_of_invariantModeSet` |

## Formalization Notes

Six literal discrepancies in `arXiv:2306.10685v2` (`lop83.tex`) were identified during formalization; each has a standard-Lean-axioms counterexample/disproof theorem and a sharp repaired formulation:

1. **Definition 2.2, eq. (4) (`lop83.tex:612`) — upper time limit in the energy inequality**: Equation (4) prints the dissipation integral as $\nu \int_0^T \int_{\mathbb{T}^d} |\nabla u|^2 \,dx\,dt$ instead of $\nu \int_0^t \int_{\mathbb{T}^d} |\nabla u|^2 \,dx\,dt$. At $t = 0$ (and all $t \in [0, T)$), any nonzero exact single-mode Stokes decay $u(t) = a e^{-\nu \lambda_0 t} w_0$ violates the literal inequality while satisfying `IsWeakNS` and the standard Leray-Hopf energy inequality over $[0, t]$.
   - Disproof: `Papers.arxiv_2306_10685.not_isEnergyInequalityLiteral_exactSingleModeDecay`.
   - Repair: `Papers.arxiv_2306_10685.IsEnergyInequality` integrates over $[0, t]$ for $t \in [0, T]$.

2. **Section 2.3, eqs. (9)–(10) & Lemma 2.3 (`lop83.tex:670-696`) — time-independent output basis on $Y = L^2(0, T; V)$**: Equations (9)–(10) define $\mathcal{P}^{d_Y}, \mathcal{R}^{d_Y}$ on $Y = L^2(0, T; V)$ using the time-independent spatial eigenmodes $w_k$, which are neither unit-norm in $Y$ (violating 1-Lipschitzness whenever $T > 1$) nor dense in $Y$ (missing all non-constant-in-time trajectories).
   - Disproofs: `Papers.arxiv_2306_10685.not_lipschitzWith_one_encoderYLiteral`, `Papers.arxiv_2306_10685.not_lipschitzWith_one_decoderYLiteral`, `Papers.arxiv_2306_10685.exists_nonconstant_Y_orth_range_decoderYLiteral`.
   - Repair: `encoderY`, `decoderY`, `projY` use a genuine orthonormal `HilbertBasis ℕ ℝ (Y d T)` (`yBasis`), satisfying `lipschitzWith_encoderY`, `lipschitzWith_decoderY`, and `tendsto_projY`.

3. **Lemma 3.1 & Remarks 3.2–3.3 (`lop83.tex:983, 1000, 1205, 1302`) — missing $(\nu, T)$ prefactor in the $Y$-Lipschitz constant**: The stated Lipschitz constants $\exp(C R^2)$ (2D) and $\exp(C R^4 \lambda_m)$ (3D) omit the $1/\sqrt{\nu}$ prefactor arising when dividing $\nu \|u - v\|_Y^2$ by $\nu$. Whenever $2\nu < 1 - e^{-2\nu T}$ (witnessed by `exists_nu_T_prefactor_violation` at $\nu = 1/4, T = 4$), exact single-mode decay solutions violate both prefactor-free bounds for arbitrarily small $R > 0$.
   - Disproof: `Papers.arxiv_2306_10685.disproof_lipschitz_without_prefactor`.
   - Repair: `exists_lipschitzOnWith_galerkinSolOp_two`, `exists_lipschitzOnWith_lerayHopfSolOp2D`, and `exists_lipschitzOnWith_galerkinSolOp_three` carry the explicit uniform-in-$T$ prefactor $1/\sqrt{\nu}$: $(1/\sqrt{\nu}) \exp(C_2 R^2 / \nu^2)$ (2D) and $(1/\sqrt{\nu}) \exp(C_3 R^4 \lambda_{m-1} / \nu^4)$ (3D).

4. **Section 3.5.2 & Remark 3.6 (`lop83.tex:1243, 1268`) — non-invariance of general finite-mode 3D Galerkin subspaces**: The compiled text asserts that whenever $u_0 \in \mathrm{span}\{w_1, \dots, w_D\}$, all higher-order 3D Galerkin solutions coincide with $u^D$ ($u^m = u^D$ for $m \ge D$), so the 3D Leray-Hopf weak solution equals $u^D$, is Lipschitz in $u_0$, and is unique. On the 12-mode unit-frequency subspace $\mathrm{span}\{w_0, \dots, w_{11}\}$ ($|k|^2 = 1$), the two-mode interaction $u_0(x) = (0, \cos x_0, \cos x_1)$ produces a nonzero divergence-free convective mode $(0, 0, \sin(x_0 + x_1))$ at frequency $(1, 1, 0)$ ($|k|^2 = 2$), orthogonal to the 12-mode subspace; consequently `galerkinSol 3 ... 12` does not satisfy `IsWeakNS 3 ν T` and disagrees with higher-order Galerkin solutions. The literal unconditional 3D Leray-Hopf claims of Theorem 2.8 (`thm:ICNS_3D_lowdim`, `lop83.tex:774-780`) and Theorem 2.9 (`thm:low bound`, `lop83.tex:805-816`) rely on this invariance step (finite-mode invariance and uniqueness of 3D Leray-Hopf weak solutions for arbitrary finite-mode initial data do not hold in general).
   - Disproofs: `Papers.arxiv_2306_10685.exists_lowDim_3d_convective_escape`, `Papers.arxiv_2306_10685.disproof_3d_galerkin_12_isWeakNS`, `Papers.arxiv_2306_10685.disproof_3d_galerkin_higher_eq`.
   - Repairs: Both theorems are formally proved in two sharp repaired forms: (i) unconditionally for the $D$-mode 3D Galerkin operator (`Papers.arxiv_2306_10685.approx_3d_galerkin_lowdim`, `Papers.arxiv_2306_10685.exists_sensor_approx_3d_galerkin`), and (ii) for exact 3D Leray-Hopf weak solutions on convectively invariant mode sets `IsConvectivelyInvariantModeSet 3 _ I` (`galerkinSol_eq_higher_of_invariant`, `isLerayHopfWeakSol_galerkinSol_of_invariantModeSet`, `Papers.arxiv_2306_10685.approx_3d_lerayHopf_invariant`, `Papers.arxiv_2306_10685.exists_sensor_approx_3d_lerayHopf_invariant`), unconditionally witnessed in every finite dimension $K$ by multi-mode 3D shear subspaces (`Papers.arxiv_2306_10685.exists_invariant_multimode_shear_subspace`).

5. **Lemma 3.5 & Theorems 2.7–2.8 (`lop83.tex:764, 775, 1119-1126, 1142, 1151`) — input box radius, unsquared $L_\Psi$, and complexity dependence on $L_\Psi$**:
   - Encoding $x = R w_0 \in B_R(H)$ yields $(R, 0, \dots, 0) \notin [-R/\sqrt{d_H}, R/\sqrt{d_H}]^{d_H}$ for $d_H \ge 2$ (`disproof_literal_input_box_radius`); the sharp enclosing cube is $[-R, R]^{d_H}$ (`mem_closedEuclidBox_encoderH`).
   - Squaring the Lipschitz bound in `lop83.tex:1142` gives $4 L_\Psi^2$ rather than $4 L_\Psi$ (`disproof_literal_unsquared_lipschitz_step`).
   - Yarotsky's ReLU approximation rate for an $L_\Psi$-Lipschitz function on $[-R, R]^{d_H}$ scales with $L_\Psi$ in the depth and parameter bounds.
   - Repair: `exists_fnn_approx_lipschitz`, `approx_2d_lerayHopf`, `approx_3d_galerkin_lowdim`, and `approx_3d_lerayHopf_invariant` use `FNNClass dH dY L r R`, the sharp factor $4 L_\Psi^2$, and the explicit $L_\Psi$-dependent complexity bounds.

6. **Theorem 2.9 & Section 4 (`lop83.tex:809-815, 1304, 1329-1332`) — hidden-layer bias in depth-2 ReLU networks and domain projection of $T_m$**:
   - The printed depth-2 expression $W_2 \sigma(W_1 a) + b_2$ omits the hidden-layer bias $b_1$ (and states $b_1 \in \mathbb{R}^{d_H}$ rather than $\mathbb{R}^k$). Without hidden bias, $a \mapsto W_2 \sigma(W_1 a) + b_2 - b_2$ is positively 1-homogeneous on rays from the origin and cannot uniformly approximate smooth nonlinear maps such as $a \mapsto \|a\|^2 e_0$ on $[-M, M]^{d_H}$ (`biaslessDepth2Relu_smul_sub_zero`, `disproof_biasless_depth2_universal_approx`).
   - Trilinear interpolation $T_m(u_0)$ on $[-\pi, \pi]^3$ need not be solenoidal or lie in $B_R(H)$ without Leray/Helmholtz and radial projection (`sensorInterpInitH`).
   - Repair: `depth2ReluNet` includes the hidden bias $b_1 \in \mathbb{R}^k$, `sensorInterpInitH` projects the trilinear interpolant onto $B_R(H)$ with `norm_decoderH_sub_sensorInterpInitH_le`, and `exists_sensor_approx_3d_galerkin` / `exists_sensor_approx_3d_lerayHopf_invariant` prove the full Section 4 / Theorem 2.9 bounds.

# Entropy Stable Discontinuous Galerkin Schemes for Two-Fluid Relativistic Plasma Flow Equations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Entropy Stable Discontinuous Galerkin Schemes for Two-Fluid Relativistic Plasma Flow Equations* by Deepak Bhoriya, Biswarup Biswas, Harish Kumar, and Praveen Chandrashekhar (`arXiv:2310.09566v1`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified during formalization of Deepak Bhoriya, Biswarup Biswas, Harish Kumar, and Praveen Chandrashekhar, *Entropy Stable Discontinuous Galerkin Schemes for Two-Fluid Relativistic Plasma Flow Equations*, `arXiv:2310.09566v1` (`main.tex`), together with Lean 4 counterexamples and adjusted formulations proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2310_09566/Errata.lean` (and supporting definitions in `Hyperbolicity.lean`, `QuadratureSBP.lean`, and `TimeSteppingAndTests.lean`).

Every counterexample below satisfies all standing physical hypotheses of the paper (`\gamma_i, \gamma_e \in (1, 2]`, `\rho_\alpha > 0`, `p_\alpha > 0`, `|\mathbf{v}_\alpha| < 1`).

---

### E1. Two-Dimensional CFL Time-Step Formula (`main.tex:1239`, Section 5)

- **Source statement (`main.tex:1239`)**:
  $$\Delta t = \mathrm{CFL} \cdot \min\left\{\frac{\Delta^i x}{\Lambda_{\max}^x(\mathbf{U}_{i,j})} + \frac{\Delta^j y}{\Lambda_{\max}^y(\mathbf{U}_{i,j})} : 1 \le i \le N_x,\ 1 \le j \le N_y\right\}.$$
- **Note**: Summing the directional time-step bounds `\Delta^i x / \Lambda_{\max}^x + \Delta^j y / \Lambda_{\max}^y` yields a time step strictly larger than the individual 1D directional bounds `\min(\Delta^i x / \Lambda_{\max}^x, \Delta^j y / \Lambda_{\max}^y)` and violates `\Delta t \cdot \Lambda_{\max}^x / \Delta^i x \le \mathrm{CFL}` whenever the `x` and `y` spacings or wave speeds are imbalanced.
- **Counterexamples**:
  - `Papers.arxiv_2310_09566.erratum_E1_cfl2DLiteral_counterexample`: on degree `k = 1` GLL subcell spacings with `\Delta x_0 = 1/10`, `\Delta y_0 = 1`, `\gamma_i = \gamma_e = 4/3`, `\chi = \kappa = 1`, `\mathrm{CFL} = 0.15`, and `samplePlasmaCons`, `cflTimeStep2DLiteral` violates `\Delta t \cdot \Lambda^x / \Delta^0 x \le 0.15`.
  - `Papers.arxiv_2310_09566.cflTimeStep2DLiteral_violates_cflX`: corresponding `k = 0` directional violation.
- **Formalization**: Replace the sum of directional time steps with the harmonic combination
  `cflTimeStep2DRepaired`: `\mathrm{CFL} \cdot \min_{i,j} (\Lambda_{\max}^x / \Delta^i x + \Lambda_{\max}^y / \Lambda^j y)^{-1}`. Proven strictly positive and bounded in both `x` and `y` directions at every cell and node in `Papers.arxiv_2310_09566.erratum_E1_cfl2DRepaired_gll_bounds`, `cflTimeStep2DRepaired_cflX`, and `cflTimeStep2DRepaired_cflY`.

---

### E2. Entropy–Source Orthogonality and Discrete Total-Entropy Drift (`main.tex:482–484, 868`, Remark 2 and Theorem 1)

- **Source statement (`main.tex:482–484`, ; used at `main.tex:868`)**: Remark 2 states `\bm{\mathcal{V}}^\top \bm{\mathcal{S}} = 0` for the two-fluid system `\eqref{eq:TFRP_sys}`, and the proof of Theorem 1 (`main.tex:868`) invokes `\bm{\mathcal{V}}_j^\top \bm{\mathcal{S}}_j = 0` to drop the source contribution from the time derivative of total discrete entropy `\mathcal{U} = \mathcal{U}_i + \mathcal{U}_e + \mathcal{U}_m`.
- **Note**: By exact computation (`dotProduct_fluidEntropyVar_fluidSource_eq_zero`, `dotProduct_maxwellEntropyVar_maxwellSource_eq`, `dotProduct_plasmaEntropyVar_plasmaSource_eq`), the fluid-only entropy-source pairing vanishes identically (`\bm{\mathcal{V}}_f^\top \bm{\mathcal{S}} = 0`), whereas the Maxwell entropy-source pairing adds `-\mathbf{E} \cdot \mathbf{j} + \chi \phi \rho_c`, so the total plasma pairing equals
  $$\bm{\mathcal{V}}^\top \bm{\mathcal{S}} = -\mathbf{E} \cdot \mathbf{j} + \chi \phi \rho_c.$$
  Whenever `\mathbf{E} \cdot \mathbf{j} \ne \chi \phi \rho_c`, the total discrete entropy of an entropy-conservative scheme need not be constant (`\frac{d}{dt} \int_h \mathcal{U} \ne 0`).
- **Counterexamples**:
  - `Papers.arxiv_2310_09566.erratum_E2_source_pairing_pos`: for admissible `erratumE2State` (`\gamma_i = \gamma_e = 4/3`, `\phi = \psi = 0`, `r_i = 1`, `r_e = -1`), `\bm{\mathcal{V}}^\top \bm{\mathcal{S}} = 3/2 > 0` while `\bm{\mathcal{V}}_f^\top \bm{\mathcal{S}} = 0`.
  - `Papers.arxiv_2310_09566.erratum_E2_periodic_uniform_totalEntropy_increases` and `Papers.arxiv_2310_09566.erratum_E2_periodic_uniform_totalEntropy_witness`: on a periodic `k = 1` GLL cell initialized uniformly at `erratumE2State`, the semi-discrete EC/ES scheme has exact total-entropy derivative `+3/2 > 0` while its fluid-only entropy derivative is `0`.
  - `Papers.arxiv_2310_09566.exists_plasmaEntropyVar_dot_plasmaSource_ne_zero`: additional witness with nonzero coupling.
- **Formalization**: Fluid-only discrete entropy conservation and stability (`plasmaFluidEntropy`) hold unconditionally for all `(r_i, r_e, \chi)` (`thm1_periodic_fluidEntropy_conservation_1D` through `thm5_compactSupport_plasmaLLF_fluidEntropy_stable_2D`). Total plasma entropy (`plasmaEntropy`) satisfies the explicit source balance (`scheme1D/2D_periodic_totalEntropy_balance`, `thm4_plasmaLLF_totalEntropy_balance_1D`, `thm5_plasmaLLF_totalEntropy_balance_2D`) and decays/conserves unconditionally when `r_i = r_e = 0` or the nodal source pairing vanishes (`thm3_periodic_totalEntropy_stable_neutral_1D`, `thm5_plasmaLLF_totalEntropy_stable_neutral_2D`, `scheme1D/2D_periodic_totalEntropy_conservation`).

---

### E3. Nodal Index in Blockwise Strong-Form Fluid Scheme (`main.tex:751, 754`, `\eqref{element_fluid}`)

- **Source statement (`main.tex:751, 754`)**: The blockwise strong-form element equation prints `\sum_{m=0}^k D_{jm} \mathbf{f}^x_{\alpha, j}` (fixed index `j` inside the summation over `m`) and source `\frac{\Delta x}{2} \bm{\mathcal{S}}_{\alpha, m}` (unindexed `m` instead of nodal index `j`).
- **Note**: Because each row of the Gauss–Lobatto differentiation matrix sums to zero (`\sum_{m=0}^k D_{jm} = 0`), pulling `\mathbf{f}^x_{\alpha, j}` out of the sum over `m` makes the volume derivative term identically zero for all nodal flux values.
- **Counterexamples**:
  - `Papers.arxiv_2310_09566.literalElementFluidVolumeSum_eq_zero`: proves `literalElementFluidVolumeSum k fα j = 0` for all `k`, `fα`, `j`.
  - `Papers.arxiv_2310_09566.erratum_E3_volumeSum_counterexample`: on `k = 1` with `samplePlasmaCons` and a second admissible state, `literalElementFluidVolumeSum` evaluates to `0` while the repaired sum evaluates to `-3/8` in component `0`.
- **Formalization**: Replace `\mathbf{f}^x_{\alpha, j}` by `\mathbf{f}^x_{\alpha, m}` (`repairedElementFluidVolumeSum`) and `\bm{\mathcal{S}}_{\alpha, m}` by `\bm{\mathcal{S}}_{\alpha, j}` (`dgElementBlockStrong1D`). Exact affine differentiation is proved in `repairedElementFluidVolumeSum_linear_flux`, and blockwise equivalence with `\eqref{element_system}` is proved in `dgElementSystem1D_iff_blocksRepaired` (`QuadratureSBP.lean`).

---

### E4. Central Rusanov / LLF Flux Under Average Wave Speed (`main.tex:1016, 1018–1020`, Section 3.1.4 and Theorem 4)

- **Source statement (`main.tex:1016, 1018–1020`, Theorem 4)**: Section 3.1.4 (`main.tex:1016`) states that the Local Lax–Friedrichs (LLF) / Rusanov flux built from the arithmetic flux average `\frac{1}{2}(\mathbf{f}^x(\mathbf{U}_L) + \mathbf{f}^x(\mathbf{U}_R)) - \frac{1}{2} \lambda_{\mathrm{avg}} (\mathbf{U}_R - \mathbf{U}_L)` with an average wave speed is entropy stable, citing Chen & Shu (2017) (`\cite{Chen2017}`), and Theorem 4 states entropy stability for the LLF interface flux.
- **Note**: Unlike an EC-based dissipation flux `\mathbf{F}_{EC}^x(\mathbf{U}_L, \mathbf{U}_R) - \frac{1}{2} \mathbf{D} (\bm{\mathcal{V}}_R - \bm{\mathcal{V}}_L)` (cf. Chen & Shu 2017), the central arithmetic-mean Rusanov flux `\frac{1}{2}(\mathbf{f}^x_L + \mathbf{f}^x_R) - \frac{1}{2} \alpha (\mathbf{U}_R - \mathbf{U}_L)` (`fluidRusanovFluxX`, `plasmaRusanovFluxX`) with average fluid wave speed fails Tadmor's entropy-stability inequality `(\bm{\mathcal{V}}_R - \bm{\mathcal{V}}_L)^\top \mathbf{F} \le \psi_R - \psi_L` even on smooth admissible states.
- **Counterexamples**:
  - `Papers.arxiv_2310_09566.erratum_E4_fluidRusanov_avgSpeed_not_entropyStable`: on admissible primitive states `erratumE4PrimL` and `erratumE4PrimR` at `\gamma = 4/3` with exact average fluid wave speed `53 / 84`, `fluidRusanovFluxX` violates Tadmor's inequality by `+4262371 / 1548288 > 0`, giving a counterexample to `IsEntropyStableFlux`.
  - `Papers.arxiv_2310_09566.erratum_E4_plasmaRusanov_vs_llfEC_avgSpeed`: on 18-component admissible states under ion-block average wave speed `53 / 84`, `plasmaRusanovFluxX` fails `IsEntropyStableFlux` by `+4262371 / 1548288 > 0`, whereas `plasmaLLFECFluxX` with the identical wave speed satisfies `IsEntropyStableFlux`.
- **Formalization**: Pair entropy-conservative interior fluxes `plasmaECFluxX/Y` with EC-based entropy-variable LLF dissipation (`plasmaLLFECFluxX/Y`) or positive semidefinite matrix dissipation (`plasmaMatrixESFluxX/Y`), both proved `IsEntropyStableFlux` in `NumericalFluxes.lean` and supplying Theorems 4 and 5 in `Scheme1D.lean` and `Scheme2D/Stability.lean`.

---

### E5. Singular Literal `x`-Directional Fluid Right-Eigenvector Matrix (`main.tex:1931–1933, 1980`, Appendix B)

- **Source statement (`main.tex:1931–1933, 1980`, Appendix B)**: In `\mathbf{R}_{\alpha, \mathbf{W}}^x`, column 3 is printed as `(0, 0, 1, 1, 0)^\top` and column 4 is printed as `(0, 0, 0, 0, 0)^\top`; additionally, row 3 column 5 at line 1931 prints `u_{x_\alpha}^2 - 1` and `Q_\alpha^y` at line 1980 prints `u_{x_\alpha}, u_{y_\alpha}, u_{z_\alpha}` in place of `v_{x_\alpha}, v_{y_\alpha}, v_{z_\alpha}`.
- **Note**: Because column 4 is identically zero (and columns 3 and 4 fail to span the two transverse shear eigenvectors), the literal `5 \times 5` matrix `fluidPrimRightEigenvectorsXLiteral` and the resulting `18 \times 18` matrix `plasmaRightEigenvectorsXLiteral` have determinant `0` identically and cannot form an eigenvector basis.
- **Counterexamples**:
  - `Papers.arxiv_2310_09566.det_fluidPrimRightEigenvectorsXLiteral_eq_zero` and `Papers.arxiv_2310_09566.not_isUnit_det_fluidPrimRightEigenvectorsXLiteral`: prove `\det(\mathbf{R}_{\alpha,\mathbf{W}}^{x,\mathrm{lit}}) = 0` for all `\gamma, W`.
  - `Papers.arxiv_2310_09566.det_plasmaRightEigenvectorsXLiteral_eq_zero` and `Papers.arxiv_2310_09566.erratum_E5_rightEigenvectorsXLiteral_singular_counterexample`: prove `\det(\mathbf{R}^{x,\mathrm{lit}}) = 0` at `samplePlasmaCons` while the repaired matrix `plasmaRightEigenvectorsX` is nonsingular (`IsUnit det`).
- **Formalization**: Replace columns 3 and 4 by `(0, 0, 1, 0, 0)^\top` and `(0, 0, 0, 1, 0)^\top` (matching `\mathbf{R}_{\alpha,\mathbf{W}}^y` at `main.tex:1985–1996`) and `u` by `v` in row 3 column 5 and `Q_\alpha^y` (`fluidPrimRightEigenvectorsX`, `plasmaRightEigenvectorsX`, `fluidQy`). Nonsingularity and the full eigenvector relations are proved in `Hyperbolicity.lean` (`isUnit_det_plasmaRightEigenvectorsX`, `plasmaFluxJacobianX_eigenvector`).

---

### E6. GEM Magnetic Reconnection Initial Data (`main.tex:1665, 1680–1686`, Section 5.2.3)

- **Source statement (`main.tex:1665, 1680–1686`, )**: The GEM challenge initial profile prints `B_x(y) = B_0 \tan(y/d)` in text (`1665`) and in the perturbed `B_x` formula (`1684`), electron pressure `p_e = -p_i` (`1683`), `\rho_e = (m_e/m_p) n` (`1681`), `p_i = 0.2 + \frac{B_0^2 \mathrm{sech}^2(y/d)}{4}\frac{5}{24\pi}` (`1680`), and leaves `\psi_0` unspecified as a parameter.
- **Note**:
  1. `p_e = -p_i < 0` everywhere (`p_i > 0`), violating physical pressure positivity `p_e > 0` (`AdmissibleFluidPrim`).
  2. `B_0 \tan(y/d)` with `d = 1` has a pole at `y = \pi/2 \in [-2\pi, 2\pi] = [-L_y/2, L_y/2]`, where `\tan` and `B_x` fail continuity and differentiability (instead of the Harris-sheet `\tanh(y/d)`).
- **Counterexamples**:
  - `Papers.arxiv_2310_09566.erratum_E6_gemLiteral_electronPressure_neg` and `not_admissibleFluidPrim_gemInitLiteralElectronPrim`: prove `gemInitLiteralElectronPrim y 4 < 0` and inadmissibility for every `y : \mathbb{R}`.
  - `Papers.arxiv_2310_09566.erratum_E6_gemLiteral_tan_pole_in_domain`: proves `\pi/2 \in [-2\pi, 2\pi]` and `\neg ContinuousAt` / `\neg DifferentiableAt` at `y = \pi/2` for `\tan` and `y \mapsto gemInitLiteralBx \psi_0 x y`.
- **Formalization**: Use `gemInitRepairedState \psi_0 x y` with `p_e = p_i > 0`, Harris-sheet `B_x` using `Real.tanh (y/d)` (`d = 1`, `B_0 = 1`), `\rho_e = (1/25) n` (`m_i/m_e = 25`), and explicit perturbation parameter `\psi_0 : \mathbb{R}`. Proven globally admissible on `\mathbb{R}^2`, `C^\infty`-smooth in `(B_x, B_y)`, and identically divergence-free (`\partial_x B_x + \partial_y B_y = 0`) in `Papers.arxiv_2310_09566.erratum_E6_gemRepaired_admissible_smooth_divFree`, with initial reconnected magnetic flux `|\psi_0|` proved in `reconnectedMagneticFlux_gemInitRepairedState`.

---

### E7. Fourteen-Digit Truncation in 5-Stage 4th-Order SSP-RK Weights (`main.tex:1209–1213`, Section 4)

- **Source statement (`main.tex:1209–1213`)**: The fifth stage of the 5-stage, 4th-order SSP-RK method prints coefficients `0.00683325884039`, `0.51723167208978`, `0.12759831133288`, and `0.34833675773694` multiplying `\mathbf{U}^{(0)}, \mathbf{U}^{(2)}, \mathbf{U}^{(3)}, \mathbf{U}^{(4)}`.
- **Note**: These four decimal weights sum to `1 - 10^{-14}` rather than `1` (`sspRK4_stage_coeff_sums`). Consequently, `sspRK4Step` fails steady-state preservation on `L = 0` and can increase convex functionals preserved unconditionally by forward Euler.
- **Counterexample**: `Papers.arxiv_2310_09566.erratum_E7_sspRK4Step_not_steadyState_and_not_ssp` proves that at `u_0 = samplePlasmaCons` and `L = 0`, `sspRK4Step (fun _ ↦ 0) 1 u_0 \ne u_0` and `J(sspRK4Step (fun _ ↦ 0) 1 u_0) > J(u_0)` for `J(u) = -u_0`, while `forwardEulerStep` preserves `J` unconditionally (`norm_sspRK4Step_sub_normalized` measures the norm difference `10^{-14} \|u_0\|`).
- **Formalization**: Adjust the 14th decimal digit of the first coefficient to `0.00683325884040` (`sspRK4StepNormalized`), restoring weight sum `1`, exact steady-state preservation (`sspRK4StepNormalized_zero_rhs`), and strong stability preservation `J(sspRK4StepNormalized L \Delta t u_0) \le J(u_0)` for `0 \le \Delta t \le \frac{3}{2} \tau_{\mathrm{FE}}` (`sspRK4StepNormalized_strong_stability`).

## Source & Attribution

- **Title**: *Entropy Stable Discontinuous Galerkin Schemes for Two-Fluid Relativistic Plasma Flow Equations*
- **Author(s)**: Deepak Bhoriya, Biswarup Biswas, Harish Kumar, Praveen Chandrashekhar
- **Copyright**: Copyright © 2023 Deepak Bhoriya, Biswarup Biswas, Harish Kumar, Praveen Chandrashekhar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09566 (`arXiv:2310.09566v1`); DOI: https://doi.org/10.1007/s10915-023-02387-z; *Journal of Scientific Computing*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, lemmas, propositions, theorems, algebraic derivations, exact-solution/PDE verifications, and formalization notes counterexamples and repairs are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2310_09566`, with zero `sorry`s, based on `main.tex` (`arXiv:2310.09566v1`).

Empirical simulation plots and numerical convergence benchmark tables (Tables 2–4), together with prose implementation remarks on slope/bound-preserving limiters (`main.tex:1279–1281`), `4\pi` Balsara source scaling (`main.tex:1278`), and fixed-10-iteration Newton root solving (`main.tex:1850`), reflect experimental/algorithmic notes rather than theorem claims; all exact analytical profiles, governing PDE identities, admissibility proofs, SSP-RK time-stepping properties, CFL bounds, and the GEM reconnected magnetic flux integral from Sections 4–5 are formalized in `TimeSteppingAndTests.lean` and `Scheme2D.lean`.

Seven mathematical statement discrepancies discovered during formalization (E1–E7: 2D CFL formula, total entropy-source pairing, nodal index in `\eqref{element_fluid}`, central Rusanov flux under average wave speed, singular literal `x`-eigenvector matrix, GEM initial data, and 14-digit SSP-RK4 stage weight truncation) are documented with formal genuine-carrier counterexamples and amended theorems in `## Formalization Notes` and `Papers/arxiv_2310_09566/Errata.lean`. Minor typographical notation slips (`u_{lb}, u_{ub}` for `v_{lb}, v_{ub}` in Appendix A `main.tex:1862`; `d = y` header in the `\mathbf{R}_m^x` display at `main.tex:1940–1942`) are normalized cleanly in `Scheme1D.lean` and `Hyperbolicity.lean`.

## Module Map

- **`Papers/arxiv_2310_09566/`**: Top-level export module for `Papers.arxiv_2310_09566`.
- **`Papers/arxiv_2310_09566/Defs.lean`** (Section 2, `main.tex:201–435`): 18-component state decomposition (`fluidIonBlock`, `fluidElectronBlock`, `maxwellBlock`, `fin18OfBlocks`), primitive admissibility (`AdmissibleFluidPrim`, `admissibleFluidConsSet`, `admissiblePlasmaConsSet`), ideal EOS and sound speed (`fluidSoundSpeedSq_lt_one`), `C^∞` conservative-to-primitive diffeomorphism (`fluidPrimToConsCLE`, `contDiffOn_fluidPrimOfCons`), physical fluxes (`plasmaFluxX`, `plasmaFluxY`), sources (`plasmaSource`), and non-vacuity witnesses (`samplePlasmaCons`).
- **`Papers/arxiv_2310_09566/Hyperbolicity/Algebra.lean` & `Hyperbolicity.lean`** (Subsection 2.1 & Appendices A–B, `main.tex:322–432, 1834–2012`): Flux Jacobians (`plasmaFluxJacobianX`, `plasmaFluxJacobianY`), similarity to primitive Jacobians, eigenvalues (`plasmaEigvalsX`, `plasmaEigvalsY`) with strict ordering and subluminality (`abs_fluidEigvalsX_lt_one`, `abs_fluidEigvalsY_lt_one`), right eigenvector matrices (`plasmaRightEigenvectorsX`, `plasmaRightEigenvectorsY`, plus literal singular `fluidPrimRightEigenvectorsXLiteral`), Lemma 1 (`plasmaFluxJacobianX/Y_eigenvector`, `isUnit_det_plasmaRightEigenvectorsX/Y`), and Appendix A quartic (`cons2PrimQuartic_eval_eq_zero`, `cons2Prim_recovery`).
- **`Papers/arxiv_2310_09566/EntropyPair/Calculus.lean` & `EntropyPair.lean`** (Subsection 2.2 & Section 3.1.1, `main.tex:434–486, 763–773, 922–938`): Thermodynamic/mathematical entropies (`plasmaEntropy`, `plasmaFluidEntropy`), entropy fluxes and variables, Tadmor flux-potential identities (`*_eq_fluxPotential`), strict convexity sharpness on `\gamma \in (1, 2]` (with `\gamma = 3` failure witness `fluidEntropyVarPrimCLM_dotProduct_neg_gamma_three`), Lax convexity (`isLaxConvexEntropyPairOn_plasmaFluxX/Y`), Proposition 1 (`plasma*Entropy_conservation`), Remark 1 (`Entropy_satisfiesLaxEntropyIneqOn_of_smooth`), and Remark 2 / Formalization note E2 source pairings (`dotProduct_plasmaEntropyVar_plasmaSource_eq`, `dotProduct_plasmaFluidEntropyVar_plasmaSource_eq_zero`).
- **`Papers/arxiv_2310_09566/NumericalFluxes.lean`** (Section 3.1.1–3.1.4 & 3.2, `main.tex:775–809, 940–1020, 1106–1136`): Definitions 1–2, fluid and Maxwell entropy-conservative fluxes (`fluidECFluxX/Y`, `maxwellECFluxX/Y`, `plasmaECFluxX/Y`), entropy-stable LLF and matrix-dissipation fluxes (`plasmaLLFECFluxX/Y`, `plasmaMatrixESFluxX/Y`), literal Rusanov fluxes (`fluidRusanovFluxX/Y`, `plasmaRusanovFluxX/Y`), `C^∞` regularity (`contDiffOn_plasmaECFluxX/Y`), and strict dissipation witnesses.
- **`Papers/arxiv_2310_09566/QuadratureSBP.lean`** (Section 3.1, `main.tex:493–760, 915–918, 1231`): 1D grid `Mesh1D`, continuous weak/strong DG equivalence (`dgCellWeakForm1D_iff_strong`), Table 1 GLL nodes and weights (`k = 1, 2, 3`), Lagrange basis matrices `D, M, S, B`, SBP/row-sum/column-sum properties (`dg_sbp_identity`, `dg_row_sum`, `sum_dgStiffnessMatrix_col`), repaired blockwise strong form (`dgElementSystem1D_iff_blocksRepaired`), physical-cell FSBP bridge (`isFSBPOperator_gllCell`), `k`-th order 1D volume accuracy (`gllVolumeFlux_accuracy_on_open`), and consistent entropy flux (`consistentEntropyFlux`).
- **`Papers/arxiv_2310_09566/Scheme1D.lean`** (Sections 3.1.1–3.1.4 & Appendix A, `main.tex:811–1021, 1851–1866`): 1D semi-discrete schemes (`scheme1DCellRHS`, `scheme1DCoupledRHS`, `scheme1DPeriodicRHS`), discrete integrals, Theorems 1–4 (`thm1_*`, `thm2_*`, `thm3_*`, `thm4_*`), Appendix A velocity-root bracketing (`cons2Prim_root_bracketing`), and strict dissipation witness (`scheme1D_llf_strict_dissipation_witness`).
- **`Papers/arxiv_2310_09566/Scheme2D/Defs.lean`, `Scheme2D/ConservationAndAccuracy.lean`, `Scheme2D/Stability.lean`, & `Scheme2D.lean`** (Section 3.2 & Section 5.2.3, `main.tex:1022–1140, 1693–1698`): 2D tensor-product mesh `Mesh2D` and scheme (`scheme2DCellRHS`, `scheme2DCoupledRHS`, `scheme2DPeriodicRHS`), Fubini decompositions, 2D conservation (`scheme2D_*_conservation`), `k`-th order directional volume accuracy (`gllVolumeFlux2D_accuracy_on_open`, `scheme2D_volume_accuracy`), 2D entropy balances and Theorem 5 (`thm5_*`), reconnected magnetic flux (`reconnectedMagneticFlux`, `reconnectedMagneticFlux_gemInitRepairedState`), and 2D dissipation witness (`scheme2D_thm5_strict_dissipation_witness`).
- **`Papers/arxiv_2310_09566/TimeSteppingAndTests.lean`** (Sections 4–5, `main.tex:1141–1799`): SSP-RK2/RK3/RK4 (`sspRK2_strong_stability`, `sspRK3_orderThree_and_ssp`, `sspRK4Step`), 1D/2D CFL bounds (`cflTimeStep1D_bound`, `cflTimeStep2DLiteral`, `cflTimeStep2DRepaired_cflX/Y`), resistive momentum/energy conservation (`resistivePlasmaSource_momentum_energy_conservation`), and analytical/PDE/admissibility proofs for `test:1d_smooth`, `test:CP_smooth`, `test:1d_sheet`, `test:1d_brio`, `test:2d_ot`, `test:2d_blast`, and repaired `test:2d_gem`.
- **`Papers/arxiv_2310_09566/Errata.lean`**: Genuine-carrier counterexamples and adjusted formulations for statement discrepancies E1–E7.

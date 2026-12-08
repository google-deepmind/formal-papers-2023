# Analysis of Heterogeneous Vehicular Traffic: Using Proportional Densities

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Nanyondo Josephine** and **Henry Kasumba**, *"Analysis of Heterogeneous Vehicular Traffic: Using Proportional Densities"*, `arXiv:2306.00692v1` (https://arxiv.org/abs/2306.00692; DOI: https://doi.org/10.1016/j.physa.2023.129387; *Physica A* 633 (2024), 129387).

## Formalization Notes

- **Paper**: Nanyondo Josephine and Henry Kasumba, *"Analysis of Heterogeneous Vehicular Traffic: Using Proportional Densities"*, `arXiv:2306.00692v1` (`Manu1ArXivSubmission.tex`, submitted 2023-06-01; DOI `10.1016/j.physa.2023.129387`).

During formalization of `arXiv:2306.00692v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), four mathematical statement discrepancies in the compiled LaTeX source (`Manu1ArXivSubmission.tex`) were identified, verified with compiling counterexamples on physically admissible domain configurations (`tableOneGeometry`), and paired with sharp amended statements.

---

### 1. Missing Factor $AO_c^{\max}$ in the $\delta$-Derivative of Car Equilibrium Speed

- **Compiled location**: Section 3, Equation (21) (`Manu1ArXivSubmission.tex`, line 298).
- **Statement in `arXiv:2306.00692v1`**: Differentiating the car equilibrium speed formula (Equation (17)),
  $$v_{ec} = v_{c\max}\left(1 - \frac{\rho_c}{AO_c^{\max} W}\left(a_c + \frac{\delta}{1 - \delta} a_m\right)\right),$$
  with respect to the motorcycle proportion $\delta$ at fixed car density $\rho_c$ is printed in Equation (21) as
  $$\frac{\partial v_{ec}}{\partial \delta} = -\frac{a_m \rho_c v_{c\max}}{W (1 - \delta)^2}.$$
- **Note**: Comparing Equation (21) with Equation (17) (and with the analogous motorcycle derivative in Equation (20), which retains $AO_m^{\max}$ in its denominator), the factor $AO_c^{\max}$ (`0.74` in Table 1) is omitted from the denominator. Whenever $AO_c^{\max} \ne 1$ and $\rho_c \ne 0$ on a physically admissible configuration, the printed expression (`paperClaimedCarEqSpeedPropDeriv`) differs from the exact derivative (`carEqSpeedPropDeriv`). Note that because $AO_c^{\max} > 0$, the qualitative sign conclusion $\partial v_{ec}/\partial \delta < 0$ stated on line 300 remains valid.
- **Counterexample & adjusted formulation (`EquilibriumSensitivity.lean`)**:
  - Disproof on `tableOneGeometry (1 / 5)` ($\delta = 1/5 \in (0, 1)$, $\rho_c = 1$, below jam occupancy): `Papers.arxiv_2306_00692.not_hasDerivAt_carEqSpeed_paperClaimed_tableOne` (general inequality when `cfg.maxAOCar ≠ 1` and `ρc ≠ 0`: `Papers.arxiv_2306_00692.carEqSpeedPropDeriv_ne_paperClaimed`).
  - Amended theorem: `Papers.arxiv_2306_00692.hasDerivAt_carEqSpeed_withMotoProp` proves the exact derivative
    $$\frac{\partial v_{ec}}{\partial \delta} = -\frac{a_m \rho_c v_{c\max}}{AO_c^{\max} W (1 - \delta)^2},$$
    together with negativity `Papers.arxiv_2306_00692.carEqSpeedPropDeriv_neg` and empirical specialization `Papers.arxiv_2306_00692.carEqSpeedPropDeriv_tableOne`.

---

### 2. Density-Regime Scope of Total Equilibrium Flow Monotonicity in $\delta$

- **Compiled location**: Section 3, prose following Figure 1c (`Manu1ArXivSubmission.tex`, line 309).
- **Statement in `arXiv:2306.00692v1`**: Summarizing the total equilibrium flow $Q(\rho) = \delta \rho v_{em}(AO) + (1 - \delta) \rho v_{ec}(AO)$, line 309 states without density restriction that as the proportion $\delta$ of motorcycles increases, total vehicle flow increases.
- **Note**: In Table 1, cars have a strictly larger free-flow speed than motorcycles ($v_{c\max} = 13.8\text{ m/s} > 11\text{ m/s} = v_{m\max}$), whereas motorcycles have a smaller lateral footprint ($a_m = 0.96\text{ m}^2 < 6.4\text{ m}^2 = a_c$) and larger jam occupancy ($AO_m^{\max} = 0.85 > 0.74 = AO_c^{\max}$). Consequently, increasing $\delta$ strictly increases total equilibrium flow in the intermediate- and high-density regimes, but strictly decreases total equilibrium flow at low total density (near free flow, where $Q(\rho) \approx \bigl(\delta v_{m\max} + (1 - \delta) v_{c\max}\bigr)\rho$).
- **Counterexample & adjusted formulation (`EquilibriumFlowAnalysis.lean`)**:
  - Low-density counterexample on `tableOneGeometry` at $\rho = 1/10$ comparing $\delta_1 = 1/5$ and $\delta_2 = 9/10$: `Papers.arxiv_2306_00692.totalEqFlow_tableOne_nine_tenths_lt_fifth_at_tenth` proves $Q_{9/10}(1/10) < Q_{1/5}(1/10)$ with positive equilibrium speeds in both classes.
  - Repaired high- and intermediate-density theorems: `Papers.arxiv_2306_00692.totalEqFlow_lt_of_motoProp_lt_highDensity` proves $Q_{\delta_1}(\rho) < Q_{\delta_2}(\rho)$ for $\delta_1 < \delta_2$ on the high-density dominance window, and `Papers.arxiv_2306_00692.totalEqFlow_tableOne_fifth_lt_nine_tenths_at_three_halves` ($\rho = 3/2$) and `Papers.arxiv_2306_00692.totalEqFlow_tableOne_fifth_lt_nine_tenths_at_two` ($\rho = 2$) establish strict increases on `tableOneGeometry`.

---

### 3. Toro Property (C) Across Density Jumps for the Arithmetic-Midpoint Roe Matrix

- **Compiled location**: Section 4.1.1, Equation (32) and Theorem 1, Property (C) (Equation (34); `Manu1ArXivSubmission.tex`, lines 482–534).
- **Statement in `arXiv:2306.00692v1`**: Using Roe's parameter vector $Z = (\sqrt{\rho_m}, X_m/\sqrt{\rho_m}, \sqrt{\rho_c}, X_c/\sqrt{\rho_c})^{\top}$ and its arithmetic average $\overline{Z} = \frac{1}{2}(Z_l + Z_r)$, Theorem 1 asserts that $\overline{A}(U_l, U_r) = \overline{C}(\overline{Z})\overline{B}(\overline{Z})^{-1}$ satisfies Toro's three Roe conditions globally on positive-density states, including exact conservation across discontinuities $\overline{A}(U_l, U_r)(U_r - U_l) = F(U_r) - F(U_l)$ (Property (C)).
- **Note**: Roe's parameter-vector identity $\int_0^1 DF_Z(Z_l + \theta(Z_r - Z_l))\,d\theta = DF_Z(\overline{Z})$ holds identically when $F(U(Z))$ is quadratic in $Z$ (so $DF_Z$ is affine in $Z$, as in isothermal Euler equations with $\gamma = 1$ in gas dynamics). In the Aw–Rascle flux (`arFlux`), the momentum components contain pressure terms $\rho_i (\psi_i \rho_i)^{\gamma_i} = \psi_i^{\gamma_i} z_{2i-1}^{2(1+\gamma_i)}$. For $\gamma_i > 0$ ($\gamma_m = 2.23, \gamma_c = 2.12$ in Table 1), the exponent $2(1 + \gamma_i) > 2$ makes $DF_Z(Z)$ nonlinear in $z_1, z_3$, so evaluating at the midpoint $\overline{Z}$ (`paperRoeMatrix`) satisfies Properties (A) and (B) (`isHyperbolicRoeMatrix_paperRoeMatrix`, `isConsistentRoeMatrix_paperRoeMatrix`) and exact jump conservation across pure-velocity discontinuities (`paperRoeMatrix_mulVec_sub_eq_of_densities_eq`), but violates `IsConservativeRoeMatrix` across unequal positive densities.
- **Counterexample & adjusted formulation (`RoeConservationRepair.lean`)**:
  - Disproofs on `arPosCone`: `Papers.arxiv_2306_00692.not_isConservativeRoeMatrix_paperRoeMatrix_tableOne` on `tableOneGeometry (1 / 5)` (and `Papers.arxiv_2306_00692.not_isConservativeRoeMatrix_paperRoeMatrix_of_gammaMoto_eq_one` for $\gamma_m = 1$).
  - Repaired globally conservative Roe matrix: replacing the midpoint pressure and product-derivative entries with the exact divided-difference averages `repairedRoePressureAvg` and `repairedRoeProdSlope` defines `Papers.arxiv_2306_00692.repairedRoeMatrix`, which satisfies all three Toro criteria (`IsHyperbolicRoeMatrix`, `IsConsistentRoeMatrix`, and `IsConservativeRoeMatrix`) globally on `arPosCone` (`Papers.arxiv_2306_00692.isRoeMatrix_repairedRoeMatrix`).

---

### 4. Reversed Inequality Sign in the Linear Stability Criteria

- **Compiled location**: Section 5, Equations (39)–(40) (`Manu1ArXivSubmission.tex`, lines 698–704).
- **Statement in `arXiv:2306.00692v1`**: Requiring both real parts via Equation (38) to be strictly negative, Equations (39)–(40) state the linear stability criteria for motorcycles and cars as
  $$\psi_m v_{em}'(\rho_{m0} \psi_m) < -p_m'(\rho_{m0}), \qquad \psi_c v_{em}'(\rho_{c0} \psi_c) < -p_c'(\rho_{c0}).$$
- **Note**: Setting $\mathrm{Re}(r_{i+}) < 0$ using Equation (38) is equivalent to $\sqrt{\frac{1}{2}(\sqrt{R_i^2 + I_i^2} + R_i)} < 1$, which simplifies algebraically for $k \ne 0$, $\rho_{i0} > 0$, $\tau_i > 0$ to
  $$\psi_i v_{ei}'\bigl(\psi_i v_{ei}' + p_i'(\rho_{i0})\bigr) < 0.$$
  Because $\psi_i > 0$ and the equilibrium velocity slope satisfies $v_{ei}' < 0$, the factor $\psi_i v_{ei}'$ is strictly negative; dividing by $\psi_i v_{ei}'$ reverses the inequality direction to $-p_i'(\rho_{i0}) < \psi_i v_{ei}'$ (i.e., $|\psi_i v_{ei}'| < p_i'(\rho_{i0})$, the classical multi-class Aw–Rascle sub-characteristic stability condition). In addition, Equation (40) writes $v_{em}'$ in place of $v_{ec}'$. The printed inequality $\psi_i v_{ei}' < -p_i'(\rho_{i0})$ is the exact criterion for linear instability ($\mathrm{Re}(r_{i+}) > 0$).
- **Counterexample & adjusted formulation (`LinearStabilityCriterion.lean`)**:
  - Disproof & exponential growth witness on `tableOneGeometry (1 / 5)` at $\rho_0 = 1/10$ ($\rho_{m0} = 1/50$, wavenumber $k = 1$) with `motoEqSpeed` and `carEqSpeed`: `Papers.arxiv_2306_00692.motoStabilityRootPlus_re_pos_tableOne_fifth` verifies $\psi_m v_{em}' < -p_m'(\rho_{m0})$ below jam occupancy while $\mathrm{Re}(r_{m+}) > 0$, and `Papers.arxiv_2306_00692.exists_exponential_growth_normalMode_tableOne_fifth` constructs a nontrivial real normal-mode solution of `SatisfiesLinearizedAR` whose amplitude grows exponentially to $+\infty$ as $t \to +\infty$.
  - Amended theorems: `Papers.arxiv_2306_00692.re_stabilityRootPlus_neg_iff_prod`, `Papers.arxiv_2306_00692.motoStabilityRootPlus_re_neg_iff`, `Papers.arxiv_2306_00692.carStabilityRootPlus_re_neg_iff`, `Papers.arxiv_2306_00692.motoStabilityRootPlus_greenshields_re_neg_iff`, `Papers.arxiv_2306_00692.carStabilityRootPlus_greenshields_re_neg_iff`, and the simultaneous two-class linear stability witness `Papers.arxiv_2306_00692.stableWitness_stability`.

## Source & Attribution

- **Title**: *Analysis of Heterogeneous Vehicular Traffic: Using Proportional Densities*
- **Author(s)**: Nanyondo Josephine, Henry Kasumba
- **Copyright**: Copyright © 2023 Nanyondo Josephine, Henry Kasumba (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00692 (`arXiv:2306.00692`, version `arXiv:2306.00692v1`); DOI: https://doi.org/10.1016/j.physa.2023.129387 (*Physica A* 633 (2024), 129387)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized content**: Sections 2–6 of `arXiv:2306.00692v1` (`Manu1ArXivSubmission.tex`), covering:
  - Section 2: proportional-density decomposition ($\rho_m = \delta \rho$, $\rho_c = (1 - \delta) \rho$), lateral area occupancy $AO = \rho_c \psi_c = \rho_m \psi_m$, anticipation pressure laws $p_i(\rho_i) = (\psi_i \rho_i)^{\gamma_i}$, primitive/conservative state bijections, and equivalences between the non-conservative, conservative primitive, and vector balance-law Aw–Rascle PDE systems;
  - Section 3: modified Greenshields equilibrium velocities, derivatives with respect to area occupancy, motorcycle proportion $\delta$, and total density $\rho$, earlier stopping of cars, jam densities and their strict monotonicity in $\delta$, and total equilibrium flow behavior across density regimes;
  - Section 4: exact flux Jacobian block-diagonalization and quasilinear equivalence, characteristic speeds, biorthogonal left/right eigenvectors, strict hyperbolicity, Lax genuine nonlinearity and linear degeneracy, Roe parameter-vector averages and matrix factors $\overline{B}, \overline{B}^{-1}, \overline{C}$, Toro's Roe matrix properties (including the globally conservative divided-difference repair across density jumps), characteristic wave strengths, Harten–Hyman entropy-fixed dissipation matrix, wave-flux equivalence, and periodic two-step operator-splitting mass conservation;
  - Section 5: exact $\varepsilon$-linearization of the non-conservative PDE residuals around positive uniform equilibria, normal-mode dispersion block determinant factorization, complex square-root real-part identities, unconditional damping of the minus dispersion branches, and sharp necessary and sufficient linear stability criteria;
  - Section 6: circular-road simulation grid parameters ($L = 200\text{ m}$, $\Delta x = 5\text{ m}$, $\Delta t = 0.05\text{ s}$, $T = 60\text{ s}$, $J = 40$, $N = 1200$), boundary-proportion singularities at $\delta \in \{0, 1\}$, periodic 40-cell freeway and congested initial states, exact discrete class-mass conservation, characteristic wave-speed bounds $|\lambda_i| \le 14$, and CFL stability verification.
- **Numerical plot boundary**: Figures 1–6 in `arXiv:2306.00692v1` display plotted curves of the analytical Section 3 formulas and empirical time-marching snapshots at $t \in \{0, 1, 20, 40, 60\}\text{ s}$ produced by iterating the formalized update `arSplitUpdate` from `freewayInitialState` and `congestedInitialState`. All underlying formulas, initial profiles, conservation invariants, and CFL bounds are formalized; empirical plot rendering itself is outside theorem scope.

## Upstream Canonical Carriers

- `PaperLib.Analysis.HyperbolicGTV.Basic` (`TauCeti.PDE.HyperbolicGTV`): `jacobianMatrix`, `SatisfiesFluxConservationSystem`, `SatisfiesQuasilinearSystem`, `IsRightEigenpair`, `IsLeftEigenpair`, `IsStrictlyHyperbolicAt`, `IsGenuinelyNonlinearField`, `IsLinearlyDegenerateField`.
- `PaperLib.NumericalAnalysis.FiniteVolume.LaxFriedrichs` (`NumericalAnalysis.FiniteVolume`): `cellCenter`, `timePoint`, `conservativeUpdate`, `sum_Icc_conservativeUpdate_eq_of_flux_eq`, `SatisfiesCFLCondition`.
- `PaperLib.NumericalAnalysis.FiniteVolume.RoeSolver` (`NumericalAnalysis.FiniteVolume`): `IsHyperbolicMatrixAt`, `IsHyperbolicRoeMatrix`, `IsConsistentRoeMatrix`, `IsConservativeRoeMatrix`, `IsRoeMatrix`, `roeCenteredMatrixFlux`, `roeWaveFlux`, `roeEigenMatrix`, `roeLeftMatrix`, `roeSpectralMatrix`, `hartenHymanDelta`, `hartenHymanSpeed`, `splitConservativeUpdate`.
- `TauCeti.LinearAlgebra.Matrix.Block` and `TauCeti.Analysis.Complex.Sqrt`: block-diagonal matrix determinant/characteristic-polynomial factorizations and complex square-root API.

## Module Map (`Papers/arxiv_2306_00692/`)

| Module | Source section | Main mathematical content |
|:--- |:--- |:--- |
| `ModelFormulation.lean` | Section 2.1, Table 1 | `TrafficGeometry`, `IsPhysical`, `tableOneGeometry`, proportional densities, `areaOccupancy`, `psiCar`, `psiMoto`, `motoPressure`, `carPressure`, pressure derivatives |
| `ConservationSystems.lean` | Section 2.2 | `primToCons`, `consToPrim`, `arFlux`, `arSource`, `SatisfiesNonConservativeAR`, `SatisfiesConservativePrimAR`, `SatisfiesBalanceLawSystem`, PDE equivalences |
| `EquilibriumVelocity.lean` | Section 3.1 | `greenshieldsSpeed`, `motoEqSpeed`, `carEqSpeed`, `motoEqSpeedTotal`, `carEqSpeedTotal`, area-occupancy derivatives |
| `EquilibriumSensitivity.lean` | Section 3.2 | `cfgWithMotoProp`, `motoEqSpeedPropDeriv`, `carEqSpeedPropDeriv`, Eq. (21) counterexample & repair, total-density derivatives |
| `EquilibriumFlowAnalysis.lean` | Section 3.3 | Earlier car stopping, `motoJamDensity`, `carJamDensity`, monotonicity in $\delta$, `totalEqFlow` density-regime theorems & witnesses |
| `JacobianMatrix.lean` | Section 4.1.1 | `arClassJacobian`, `arExactJacobian`, block-diagonalization, `hasFDerivAt_arFlux`, quasilinear PDE equivalence |
| `WaveHyperbolicity.lean` | Section 4.1.1 | `arEigenvalue`, `arRightEigenvector`, `arLeftEigenvector`, characteristic polynomial, strict hyperbolicity, Lax wave-field classification |
| `RoeParameterization.lean` | Section 4.1 | `arPosCone`, `roeParamVec`, `stateOfParamVec`, `paramFlux`, `roeParamAvg`, `roeBMatrix`, `roeBInvMatrix`, `roeCMatrix` |
| `RoeAveragedMatrix.lean` | Section 4.1.1 | Roe-averaged speeds & pressures, `paperRoeMatrix`, averaged eigenstructure, Toro Properties (A) & (B) |
| `RoeConservationRepair.lean` | Section 4.1.1 | Equal-density jump conservation, density-jump counterexamples for `paperRoeMatrix`, globally conservative `repairedRoeMatrix` (`IsRoeMatrix`) |
| `RoeEntropySplitting.lean` | Sections 4, 4.1.1–4.1.2 | `paperRoeWaveStrength`, discrete product-jump identities, `arHartenHymanDelta`, `arEntropyRoeMatrix`, `arRoeWaveFlux`, `arSplitUpdate`, periodic mass conservation |
| `LinearizedSystem.lean` | Section 5.1 | `nonconsARResiduals`, `linearizedARResiduals`, `SatisfiesLinearizedAR`, exact $\varepsilon$-linearization `hasDerivAt_nonconsARResiduals` |
| `DispersionAnalysis.lean` | Sections 5.2–5.3 | `normalMode`, `stabilityClassBlock`, `stabilityDispersionMatrix`, block determinant factorization, quadratic dispersion roots, `re_stabilityRootMinus_neg` |
| `LinearStabilityCriterion.lean` | Section 5.4 | Sharp stability/instability criteria (`-p_i' < \psi_i v_{ei}'`), Greenshields specializations, instability & exponential-growth counterexample, `stableWitness_stability` |
| `RoundaboutScheme.lean` | Section 6, Table 1 | Circular-road mesh & time horizon, $\delta \in \{0, 1\}$ singularities, `freewayInitialState`, `congestedInitialState`, 40-cell mass conservation, speed bound $\|\lambda_i\| \le 14$, `SatisfiesCFLCondition` |

Package modules: `Papers/arxiv_2306_00692/` (`Papers.arxiv_2306_00692`).

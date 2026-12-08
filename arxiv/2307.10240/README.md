# Nonautonomous Spectral Submanifolds for Model Reduction of Nonlinear Mechanical Systems under Parametric Resonance (`arXiv:2307.10240v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, derivations, lemmas, and analytical mechanical system models of `arXiv:2307.10240v1` inside `namespace Papers.arxiv_2307_10240`.

## Formalization Notes

The notes below record minor sign, subscript, exponent, and summation-domain discrepancies noted while formalizing `arXiv:2307.10240v1` (*Nonautonomous Spectral Submanifolds for Model Reduction of Nonlinear Mechanical Systems under Parametric Resonance*, Thomas Thurnher, George Haller, and Shobhit Jain, `Paper.tex`). Each item compares the printed expression in `arXiv:2307.10240v1` with the repaired Lean 4 formalization and cites a verified counterexample on concrete mechanical data satisfying the standing hypotheses.

---

### 1. Swapped Subscripts in the Expanded Modal Normalization Formula

- **Location in `arXiv:2307.10240v1`**: Section III (Non-autonomous invariant manifolds and model reduction), inline display immediately following Eq. (15) (`Paper.tex`, lines 215–218).
- **Printed expression**: Expanding $(\bm{u}_i)^* \bm{B} \bm{v}_j = \delta_{ij}$ with $\bm{v}_j = [\bm{\phi}_j; \lambda_j \bm{\phi}_j]$ and $\bm{u}_i = [\bm{\theta}_i; \bar{\lambda}_i \bm{\theta}_i]$ (so $(\bm{u}_i)^* = [\bm{\theta}_i^*, \lambda_i \bm{\theta}_i^*]$; lines 165–170) is written as
  $$\bm{\theta}_i^* \bm{C} \bm{\phi}_j + \lambda_i \bm{\theta}_i^* \bm{M} \bm{\phi}_j + \lambda_j \bm{\theta}_j^* \bm{M} \bm{\phi}_i = \delta_{ij}.$$
- **Formalization note**: Expanding the off-diagonal block product $(\bm{u}_i)^* \bm{B} \bm{v}_j$ keeps the left mode index $i$ on $\bm{\theta}_i^*$ and the right mode index $j$ on $\bm{\phi}_j$ in the third term:
  $$(\lambda_i + \lambda_j) \bm{\theta}_i^* \bm{M} \bm{\phi}_j + \bm{\theta}_i^* \bm{C} \bm{\phi}_j = \delta_{ij}.$$
- **Lean declarations**: `dotProduct_firstOrderMatrixB_modalLift` and `normalization_swapped_index_counterexample` (`Papers/arxiv_2307_10240/FirstOrderSetup.lean`, on a 2-DOF system with invertible real mass matrix $\bm{M} = I_2$).

---

### 2. Quadratic Column Subscripts and Tensor-Index Exponent in Appendix A.1

- **Location in `arXiv:2307.10240v1`**: Appendix A.1 (tensor redundancy discussion, `Paper.tex`, lines 1203–1217).
- **Printed expression**: Comparing with the quadratic tensor-expansion display in Appendix A.1 (lines 1164–1180), lines 1203–1207 write $\bm{W}_{(0,2)} = [W_{13}, W_{23}]^\top$, and lines 1210 and 1217 state that on a 2-dimensional SSM ($M = 2$) at expansion order $\Gamma$, the Kronecker tensor representation has $2^{\Gamma + 1}$ columns ($N 2^{\Gamma + 1}$ scalar entries), strictly exceeding the multi-index count $\Gamma + 1$.
- **Formalization note**: In the quadratic tensor-expansion display, the coefficient of $p_2^2$ is the fourth column $[W_{14}, W_{24}]^\top$ (0-indexed column `3` of a `2 × 4` matrix rather than column `2`), and $\bm{p}^{\otimes \Gamma}$ on $\mathbb{C}^2$ has $2^\Gamma$ columns ($N 2^\Gamma$ scalar entries, matching the $2 \cdot 2^2 = 8$ entries noted at $\Gamma = 2$ on line 1182), with strict inequality $\Gamma + 1 < 2^\Gamma$ holding for $\Gamma \ge 2$ (equality $1 + 1 = 2^1$ holds at $\Gamma = 1$).
- **Lean declarations**: `tensor_unique_quadratic`, `card_tensorIndices_two`, `lt_two_pow_of_two_le`, `card_multiIndices_lt_card_tensorIndices_two`, and `tensor_redundancy_index_and_exponent_counterexample` (`Papers/arxiv_2307_10240/MultiIndex.lean`).

---

### 3. Internal-Force Sign in Second-Order Cohomological Terms and Phase Term in Velocity Expansion

- **Location in `arXiv:2307.10240v1`**: Appendix A.1 (the multi-index force expansion for $\bm{F}$, `Paper.tex`, line 1243) and Appendix A.2 (the definitions of $\bm{Y}_{\bm{m}}$ and $\bm{Y}_{\bm{m},\bm{\kappa}}$ and the expanded non-autonomous velocity formula, `Paper.tex`, lines 1351, 1482–1488, and 1551–1559).
- **Printed expression**:
  1. The multi-index expansion of $\bm{F}$ in Appendix A.1 writes $\bm{F}_{(\bm{a},\bm{b})} = [\bm{f}_{\bm{a},\bm{b}}; \bm{0}_n]$, leading to $-\sum_{\bm{n}} \bm{f}_{\bm{n}} H_{\bm{n},\bm{m}}$ in $\bm{Y}_{\bm{m}}$ (line 1351, referenced by Lemma 1) and $-\sum_{\bm{n}} \bm{f}_{\bm{n}} \sum_{j=1}^{2n} n_j \sum_{\bm{u}+\bm{h}=\bm{m}} H_{\bm{n}-\bm{e}_j,\bm{h}} X^j_{\bm{u},\bm{\kappa}}$ in $\bm{Y}_{\bm{m},\bm{\kappa}}$ (line 1482, referenced by Lemma 3).
  2. The expanded non-autonomous velocity display in Appendix A.2 (lines 1551–1559) writes $\dot{\bm{x}}_{\bm{m},\bm{\kappa}} = \sum_{j=1}^M \sum_{\bm{u}+\bm{k}-\bm{e}_j=\bm{m}} (\bm{w}_{\bm{u}} u_j S^j_{\bm{k},\bm{\kappa}} + \bm{x}_{\bm{k},\bm{\kappa}} k_j R^j_{\bm{u}})$.
- **Formalization note**:
  1. In Section II (Eqs. (1) and (4)–(5), lines 113 and 131), the mechanical equation $\bm{M}\ddot{\bm{y}} + \bm{C}\dot{\bm{y}} + \bm{K}\bm{y} + \bm{f}(\bm{y},\dot{\bm{y}}) = \epsilon \bm{g}(\bm{\phi},\bm{y},\dot{\bm{y}})$ lifts to first-order form via $\bm{F}(\bm{z}) = [-\bm{f}(\bm{y},\dot{\bm{y}}); \bm{0}_n]$ and $\bm{G}(\bm{\phi},\bm{z}) = [\bm{g}(\bm{\phi},\bm{y},\dot{\bm{y}}); \bm{0}_n]$. Substituting $\bm{F}_{(\bm{a},\bm{b})} = [-\bm{f}_{\bm{a},\bm{b}}; \bm{0}_n]$ flips the sign of the $\bm{f}_{\bm{n}}$ sum to $+\sum_{\bm{n}} \bm{f}_{\bm{n}} \cdots$ inside $\bm{Y}_{\bm{m}}$ and $\bm{Y}_{\bm{m},\bm{\kappa}}$ (while keeping $-\sum_{\bm{n}} \bm{g}_{\bm{n},\bm{\kappa}} H_{\bm{n},\bm{m}}$ in $\bm{Y}_{\bm{m},\bm{\kappa}}$), so $-\bm{Y}_{\bm{m}}$ and $-\bm{Y}_{\bm{m},\bm{\kappa}}$ on the right-hand sides of Lemma 1 (Eq. (27)) and Lemma 3 (Eq. (35)) match $-\bm{f}(\bm{y},\dot{\bm{y}}) + \epsilon \bm{g}(\bm{\phi},\bm{y},\dot{\bm{y}})$.
  2. Differentiating $e^{i\langle\bm{\Omega},\bm{\kappa}\rangle t}$ with respect to $\bm{\phi}$ in $D_{\bm{\phi}}\bm{x} \cdot \bm{\Omega}$ adds $+ i \langle \bm{\Omega}, \bm{\kappa} \rangle \bm{x}_{\bm{m},\bm{\kappa}}$ to the expanded velocity formula, matching Lemma 4 (Eq. (38), line 509) and the Appendix A.2 non-autonomous velocity relation (line 1507; since $\Lambda_{\bm{m},\bm{\kappa}} = \langle\bm{\Lambda},\bm{m}\rangle + i\langle\bm{\Omega},\bm{\kappa}\rangle$ and the diagonal $R^j_{\bm{e}_j} = \lambda_j$ term in the unrestricted sum supplies $\langle\bm{\Lambda},\bm{m}\rangle \bm{x}_{\bm{m},\bm{\kappa}}$).
- **Lean declarations**: `secondOrderForceLift`, `secondOrderAutY`, `secondOrder_aut_force_sign_counterexample` (`Papers/arxiv_2307_10240/SecondOrderAutonomous.lean`), and `secondOrderNonautY`, `coeff_nonaut_vel_eq`, `secondOrder_nonaut_force_sign_counterexample`, `vel_exp_missing_phase_term_counterexample` (`Papers/arxiv_2307_10240/SecondOrderNonautonomous.lean`).

---

### 4. Signs at $\bm{m} = \bm{0}$ and Normal-Form Projection in First-Order Non-Autonomous Equations

- **Location in `arXiv:2307.10240v1`**: Appendix A.3 (order-zero non-autonomous invariance equation, `Paper.tex`, line 1855, and normal-form projection display, line 1914).
- **Printed expression**: Specializing the first-order non-autonomous cohomological system in Appendix A.3 (lines 1808–1834) to $\bm{m} = \bm{0}$ is written on line 1855 as $(\bm{A} - i\langle\bm{\Omega},\bm{\kappa}\rangle \bm{B})\bm{X}_{\bm{0},\bm{\kappa}} = \sum_{j=1}^M \bm{B}\bm{v}_j S^j_{\bm{0},\bm{\kappa}} + \bm{G}_{\bm{0},\bm{\kappa}}$, and projecting $\bm{\mathcal{L}}_{\bm{m},\bm{\kappa}} \bm{X}_{\bm{m},\bm{\kappa}} = \bm{\mathcal{D}}_{\bm{m},\bm{\kappa}} \bm{S}_{\bm{m},\bm{\kappa}} + \bm{\mathcal{C}}_{\bm{m},\bm{\kappa}}$ onto a resonant left eigenvector $(\bm{u}_i)^* \bm{\mathcal{L}}_{\bm{m},\bm{\kappa}} = \bm{0}$ is written on line 1914 as $S^i_{\bm{m},\bm{\kappa}} = (\bm{u}_i)^* \bm{\mathcal{C}}_{\bm{m},\bm{\kappa}}$.
- **Formalization note**: In the first-order non-autonomous cohomological system (line 1833), the external forcing term enters $\bm{\mathcal{C}}_{\bm{m},\bm{\kappa}}$ with a minus sign ($-\sum_{\bm{n}} \bm{G}_{\bm{n},\bm{\kappa}} H_{\bm{n},\bm{m}}$), so at $\bm{m} = \bm{0}$ ($H_{\bm{0},\bm{0}} = 1$) we have $\bm{\mathcal{C}}_{\bm{0},\bm{\kappa}} = -\bm{G}_{\bm{0},\bm{\kappa}}$, giving $-\bm{G}_{\bm{0},\bm{\kappa}}$ in the order-zero invariance equation. Likewise, $0 = (\bm{u}_i)^* (\bm{\mathcal{D}}_{\bm{m},\bm{\kappa}} \bm{S}_{\bm{m},\bm{\kappa}} + \bm{\mathcal{C}}_{\bm{m},\bm{\kappa}}) = S^i_{\bm{m},\bm{\kappa}} + (\bm{u}_i)^* \bm{\mathcal{C}}_{\bm{m},\bm{\kappa}}$ yields $S^i_{\bm{m},\bm{\kappa}} = -(\bm{u}_i)^* \bm{\mathcal{C}}_{\bm{m},\bm{\kappa}}$ in general, while at $\bm{m} = \bm{0}$ the two minus signs cancel to recover $S^i_{\bm{0},\bm{\kappa}} = (\bm{u}_i)^* \bm{G}_{\bm{0},\bm{\kappa}}$ as stated on line 1916.
- **Lean declarations**: `firstOrderNonautRHS_zero`, `firstOrderNonautInvarianceAt_zero_iff`, `firstOrderNonaut_normalForm_iff`, `firstOrderNonaut_normalForm_zero_iff`, and `firstOrder_nonaut_sign_counterexample` (`Papers/arxiv_2307_10240/FirstOrderCohomological.lean`).

---

### 5. Excluding the Separated $(\bm{0}, \kappa_0)$ Term in Lemma 5 Polar Equations and Jacobian

- **Location in `arXiv:2307.10240v1`**: Section VI.A (Lemma 5, `Paper.tex`, lines 834–845 and 876–888) and Appendix B (the complex reduced-dynamics display on line 1953 and the polar Jacobian derivation on lines 1977–1983).
- **Printed expression**: In Lemma 5's polar dynamics equation, its complex precursor in Appendix B (line 1953), the Appendix B polar Jacobian display (lines 1977–1983), and the Jacobian $J$, the leading external-forcing contribution $(\bm{m}, \kappa) = (\bm{0}, \kappa_0)$ is written explicitly in front, while the remaining sum is indexed over $\bm{m} \in \mathbb{N}^2$ (allowing $\bm{m} = \bm{0}$, and with the complex precursor on line 1953 also omitting the factor $\rho^{|\bm{m}|}$ retained on lines 841 and 1981).
- **Formalization note**: In the non-autonomous reduced-dynamics expansion (Eq. (40), line 543), the leading term $S^i_{\bm{0},\kappa_0} e^{i\kappa_0\phi}$ is separated from the higher-order sum over $|\bm{m}| > 0$. Excluding $(\bm{0}, \kappa_0)$ from the remaining non-autonomous support (for instance by requiring $|\bm{m}| \ge 1$ as in Eq. (40)) avoids double-counting $S^1_{\bm{0},\kappa_0}$ whenever $S^1_{\bm{0},\kappa_0} \neq 0$.
- **Lean declarations**: `frcPolarResidual`, `frcComplexReducedField`, `frcPolarJacobian`, `polar_reduced_dynamics_iff`, `hasFDerivAt_frcPolarVectorField`, and `frc_double_counted_zero_multiIndex_counterexample` (`Papers/arxiv_2307_10240/ForcedResponseCurve.lean`).

---

### 6. Axial Parametric Load Sign in the Prismatic Beam Modal ODEs

- **Location in `arXiv:2307.10240v1`**: Section V.B.3 (Eq. (48), `Paper.tex`, line 753) and Appendix D (the prismatic beam PDE on line 2154 and the projected modal ODEs on line 2200).
- **Printed expression**: From the dimensionless hinged-clamped beam PDE $\partial_y^4 w + \partial_t^2 w = \epsilon (H \partial_y^2 w - 2c \partial_t w - p_a(t) \partial_y^2 w)$ (Eq. (46), line 725, and the Appendix D beam PDE, lines 2151–2157, where line 2154 omits an additive separator before the transverse load $p_t(y,t)$ that line 2209 sets to zero), Galerkin projection onto orthonormal eigenfunctions $\psi_j$ with $a_{ji} = \int_0^l \psi_j \psi_i'' \, dy$ is written on lines 753 (Eq. (48)) and 2200 as
  $$\omega_j^2 z_j + \ddot{z}_j + 2c\epsilon \dot{z}_j = \sum_{i,k,s} \epsilon \alpha_{jiks} z_i z_k z_s + \epsilon \sum_i p_a(t) z_i a_{ji}.$$
- **Formalization note**: Since $H \partial_y^2 w$ and $-p_a(t) \partial_y^2 w$ have opposite signs on the right-hand side of Eq. (46) and the Appendix D beam PDE, and both project against $\psi_j$ via the same integral $a_{ji} = \int_0^l \psi_j \psi_i'' \, dy = -\int_0^l \psi_j' \psi_i' \, dy$ ($a_{jj} < 0$), projecting $-\epsilon p_a(t) \partial_y^2 w$ yields $-\epsilon \sum_i p_a(t) z_i a_{ji}$ on the right-hand side (physically representing compressive axial load reducing effective transverse stiffness when $p_a > 0$ and $a_{jj} < 0$).
- **Lean declarations**: `galerkin_projection_beamPdeResidual_iff`, `beamGalerkin_iff_firstOrder`, `exists_two_hingedClamped_eigenmodes`, and `prismatic_beam_axial_sign_counterexample` (`Papers/arxiv_2307_10240/BeamGalerkin.lean`, on a two-mode `Fin 2` hinged-clamped beam of nondimensional length $l = 17/10$).

## Source & Attribution

- **Title**: *Nonautonomous Spectral Submanifolds for Model Reduction of Nonlinear Mechanical Systems under Parametric Resonance*
- **Author(s)**: Thomas Thurnher, George Haller, Shobhit Jain
- **Copyright**: Copyright © 2023 Thomas Thurnher, George Haller, Shobhit Jain (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.10240 (`arXiv:2307.10240v1`, submitted 2023-07-16); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

- **Axiomatic foundation**: Every declaration in `Papers/arxiv_2307_10240/` is verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional megatheorem axioms and zero unproved conjecture hypotheses.
- **Formalized mathematical content**: All analytical definitions, derivations, lemmas, remarks, modal reductions, and analytical mechanical examples across Sections II–VI and Appendices A–D of `arXiv:2307.10240v1`, including:
  - First-order phase-space formulation of `n`-DOF mechanical systems, quadratic matrix pencils, modal lifts, left–right generalized eigenvalue equivalences, and modal biorthogonality / normalization (Sections II–III).
  - Smooth autonomous and `K`-quasiperiodic non-autonomous invariance equations, trajectory lifting, periodic-orbit lifting, parameter sensitivity equations in $\epsilon$ and $\Omega$, and Floquet period-doubling characterization via monodromy eigenvalue $-1$ (Sections III, IV.A, V.A, Appendix C).
  - Multi-index calculus on `Fin M →₀ ℕ` and formal multivariate power series `MvPowerSeries (Fin M) ℂ`, Haro–Ponsioen scalar/vector composition recursions, formal directional derivatives, and multi-index counting versus Kronecker tensor redundancy (Appendix A.1).
  - First-order autonomous and non-autonomous cohomological linear systems, graph-style versus normal-form projections, and resonance solvability conditions (Appendix A.3).
  - Second-order autonomous SSM cohomological equations and velocity parametrization (Section IV.B, Lemmas 1 & 2, Appendix A.2) and second-order non-autonomous SSM cohomological equations, harmonic velocity parametrization, and $1:1$ external / $2:1$ principal parametric resonance conditions (Section IV.C, Lemmas 3 & 4, Appendix A.2).
  - Polar coordinate normal-form reduced dynamics, steady-state forced response curves, exact Fréchet derivative / $2 \times 2$ polar Jacobian formula, and complete hyperbolic fixed-point stability characterization across Hurwitz-stable, saddle ($\det J < 0$), and repelling ($\operatorname{tr} J > 0, \det J > 0$) regimes (Section VI.A, Lemma 5, Appendix B).
  - Hinged-clamped Nayfeh prismatic beam nonlinear PDE, integration-by-parts modal symmetry and orthogonality, Galerkin modal ODE equivalence, and analytical existence of orthonormal $C^4$ hinged-clamped eigenmodes via the hyperbolic-trigonometric characteristic equation $\tan \beta l = \tanh \beta l$ (Section V.B.3, Appendix D).
  - Scalar and coupled 2-DOF nonlinear Mathieu oscillators with closed-form cubic autonomous and resonant parametric SSM instantiation, self-excited 2-DOF van der Pol–Duffing parametric oscillator with exact 4-harmonic Taylor–Fourier force expansion and normal-form selection rules, proportional Rayleigh-damped beam quadratic eigenproblem, and an end-to-end joint witness instantiating the full pipeline on a coupled 2-DOF system (Sections V.B.1–V.B.2, VI.B.1–VI.B.2, Appendix A.1).
- **Out-of-scope numerical experiments**: Numerical continuation curves computed with `COCO` and `SSMTool`, finite-element mesh assemblies for the cantilevered Bernoulli beam, collocation parameter tables (Appendix C.3), and empirical wall-clock runtime comparisons in Sections V.B and VI.B are numerical experiments outside formal scope.

## Shared Upstream Carriers

- **Multi-indices & formal power series (`Mathlib`)**: `Fin M →₀ ℕ`, `MvPowerSeries (Fin M) ℂ`, `MvPowerSeries.subst`, `MvPowerSeries.substAlgHom`, `MvPowerSeries.pderiv`, `Finsupp.sumFinsuppAddEquivProdFinsupp`.
- **Phase space & block matrices (`Mathlib`)**: `Fin n ⊕ Fin n → ℂ` (and `ℝ`), `Matrix.fromBlocks`, `Matrix.det`, nonsingular matrix inverses.
- **Calculus & PDE projections (`Mathlib`)**: `HasDerivAt`, `HasFDerivAt`, `ContDiff`, `iteratedDeriv`, `intervalIntegral`.
- **Planar ODE stability & Floquet theory (`PaperLib` / `TauCeti`)**: `Matrix.IsHurwitzStable`, `Matrix.IsSpectrallyHyperbolic`, `ODE.IsLocallyAsymptoticallyStable`, `ODE.IsLyapunovStable`, `TauCeti.monodromyOp`.

## Module Structure

| File | Source Sections | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2307_10240/MultiIndex.lean` | App. A.1 (multi-index calculus and tensor redundancy) | Spectral sums, Haro–Ponsioen composition recursion, formal directional derivatives, multi-index vs. tensor counting, phase-space multi-index splitting |
| `Papers/arxiv_2307_10240/FirstOrderSetup.lean` | Secs. II–III, IV.A, V.A, App. C (Setup, SSMs, continuation & Floquet) | First-order mechanical lift, quadratic matrix pencil, modal biorthogonality, smooth invariance PDE, periodic lifting, sensitivities, Floquet period-doubling |
| `Papers/arxiv_2307_10240/FirstOrderCohomological.lean` | App. A.3 (first-order SSM computation) | Autonomous and non-autonomous first-order power-series cohomological systems, graph-style and normal-form projections |
| `Papers/arxiv_2307_10240/SecondOrderAutonomous.lean` | Sec. IV.B, App. A.2 (Lemmas 1 & 2) | Lemmas 1 & 2: autonomous second-order SSM cohomological equations, velocity recursion, normal-form resonance projection |
| `Papers/arxiv_2307_10240/SecondOrderNonautonomous.lean` | Sec. IV.C, App. A.2 (Lemmas 3 & 4) | Lemmas 3 & 4: non-autonomous second-order SSM cohomological equations, harmonic velocity formula, external and $2:1$ parametric resonances |
| `Papers/arxiv_2307_10240/ForcedResponseCurve.lean` | Sec. VI.A, App. B (Lemma 5 and polar Jacobian) | Lemma 5: polar reduced ODEs, forced response curve zeros, $2 \times 2$ polar Jacobian, full hyperbolic stability characterization (Hurwitz, saddle, repelling) |
| `Papers/arxiv_2307_10240/BeamGalerkin.lean` | Sec. V.B.3, App. D (Prismatic Beam) | Hinged-clamped prismatic beam PDE, Galerkin projection equivalence, analytical eigenmode existence |
| `Papers/arxiv_2307_10240/CoupledMathieu.lean` | Sec. V.B.1 (Mathieu equation) | Scalar and coupled 2-DOF nonlinear Mathieu systems, modal eigenpairs, closed-form cubic/parametric SSM benchmark instantiation |
| `Papers/arxiv_2307_10240/MechanicalSystems.lean` | Secs. V.B.2, VI.B.1–VI.B.2, App. A.1 (self-excited oscillator and force expansion) | Self-excited 2-DOF parametric oscillator, 4-harmonic Taylor–Fourier expansion, Rayleigh damping, end-to-end joint SSM + FRC witness |
| `Papers/arxiv_2307_10240/` | All sections | Root export module |

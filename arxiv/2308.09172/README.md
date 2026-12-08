# Formalization of `arXiv:2308.09172v1`: *Bogomolny approach in description of superconducting structures*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Łukasz T. Stępień and Krzysztof Pomorski, *Bogomolny approach in description of superconducting structures* (`arXiv:2308.09172v1`, compiled source `main11Q3Done41.tex`, figure `figure_wire.png`), inside namespace `Papers.arxiv_2308_09172`.

## Source & Attribution

- **Title**: *Bogomolny approach in description of superconducting structures*
- **Author(s)**: Lukasz Stepien, Krzysztof Pomorski
- **Copyright**: Copyright © 2023 Lukasz Stepien, Krzysztof Pomorski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09172 (`arXiv:2308.09172v1`); arXiv cond-mat.supr-con (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results across all nine leaf modules and the root export [Papers/arxiv_2308_09172/](Papers/arxiv_2308_09172/) are proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra `axiom` or `megatheorem` declarations.

Mathematical statements follow `main11Q3Done41.tex` across Sections 2–6:

- **Section 2 (1D scalar $\phi^4$)**: Bogomolny completion, superpotential boundary bound, Bogomolny-to-Euler–Lagrange implication, explicit kink solution, and saturation of the topological energy bound.
- **Section 3 (2D static gauged Ginzburg–Landau / Abelian Higgs)**: 2+1D Abelian Higgs Lagrangian and static reduction, 2D static Euler–Lagrange equations and non-Bogomolny witness, Bogomolny energy lower bound at $\beta = 8e^2$, quantized magnetic flux, smooth finite-energy $n = 1$ vortex witness, Abrikosov radial ODE reduction, Bessel large-$r$ ($K_0, K_1$) and core small-$r$ asymptotics ($B_z(0) = 1/(4e\lambda^2)$). Numerical approximation of Abrikosov profiles (`C(n)`) is explicitly left in its analytic small-$r$/large-$r$ residual form.
- **Sections 4–5 (Curved-space Ginzburg–Landau model & CSNC)**: cylindrical wire surface geometry (`figure_wire.png`), 5-field 3D-to-2D (`A_r = 0`) variational reduction, general 2D scalar and 4-field Euler–Lagrange and CSNC frameworks, $C^2$ Euler–Lagrange invariance under divergent invariants and constant-$R_1$ topological invariants (`I₁`), CSNC non-invariance under null gauging, sine-Gordon topological sectors, $U(1)$ gauge covariance/invariance, and all 10 active jet partial derivatives of $\tilde{\mathcal{L}}$.
- **Sections 5–6 (Curved-space Bogomolny reduction & uniform magnetic field)**: reduction of the 10 CSNC equations and 4 second-order Euler–Lagrange equations to the 3 Bogomolny equations under $a_1 = a_2 = a_3 = a_4$, $a_5 = a_6 = -a_8$, $a_7 = a_8$, constant $R_1 = c_{R_1}$, vanishing $R_2, R_3$ partials ($R_{2,\omega} = R_{2,\omega^\ast} = R_{3,\omega} = R_{3,\omega^\ast} = 0$, sharpened by an equivalence showing nonzero constants break the derivative CSNC), and $V(\omega, \omega^\ast) = -a_8(\omega, \omega^\ast)^2/(2a_4 m) + c_2$ (with constant $a_4 \neq 0$ for the global potential-ansatz Euler–Lagrange theorem); reduction of the topological charge density to $c_{R_1}(A_{\phi,z} - A_{z,\phi})$; constant magnetic field conclusion; and non-vacuous smooth solution witnesses (both Landau-gauge condensate and non-constant potential/non-Hermitian $\tanh$ witness).

Discrepancies in printed signs, factors, and index conventions in the source preprint are documented with compiling Lean counterexamples and repaired forms in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Coverage | Key Declarations |
| --- | --- | --- |
| [`Papers/arxiv_2308_09172/`](Papers/arxiv_2308_09172/) | Root export | Public re-export of all nine leaf modules |
| [`ScalarPhi4.lean`](Papers/arxiv_2308_09172/ScalarPhi4.lean) | Section 2 | `phi4TotalEnergy`, `phi4Superpotential`, `phi4TotalEnergy_ge_bogomolny_bound`, `IsPhi4Bogomolny`, `phi4EulerLagrange_of_isPhi4Bogomolny`, `phi4Kink`, `phi4TotalEnergy_phi4Kink_eq_bogomolny_bound` |
| [`AbelianHiggs2D.lean`](Papers/arxiv_2308_09172/AbelianHiggs2D.lean) | Section 3 (core) | `glHamiltonian2D`, `IsBogomolny2DPos`, `IsBogomolny2DNeg`, `bogomolnyEnergyBound2D`, `bogomolnyQuantizedEnergyBound2D`, `IsAbrikosovRadialBogomolny`, `abrikosovBogomolny2DPos_iff`, `abrikosovMagFieldZ_alphaLead` |
| [`AbelianHiggsAsymptotics.lean`](Papers/arxiv_2308_09172/AbelianHiggsAsymptotics.lean) | Section 3 (2+1D, flux, asymptotics, errata) | `abelianHiggsLagrangian2Plus1_static`, `isAbelianHiggsStaticEL_of_isBogomolny2DPos`, `abrikosov_annular_flux`, `bogomolnyQuantizedEnergyBound2D_vortexWitness`, `fAsymp_ode_residual_isBigO`, `alphaAsymp_ode_residual_isBigO`, `abrikosovMagFieldZ_alphaAsymp`, Section 3 errata counterexamples |
| [`VariationalCSNC.lean`](Papers/arxiv_2308_09172/VariationalCSNC.lean) | Sections 4–5 (variational foundations) | `cylindricalCoordMap`, `eulerLagrange2D`, `IsStrongNecessary2D`, `eulerLagrange2D_eq_zero_of_isStrongNecessary2D`, `divergentInvariant2D`, `multiEulerLagrange2D`, `IsStrongNecessaryGL10`, `multiEulerLagrange2D_eq_zero_of_isStrongNecessaryGL10` |
| [`CurvedGLReduction3D.lean`](Papers/arxiv_2308_09172/CurvedGLReduction3D.lean) | Sections 4–5 (cable geometry & 3D→2D) | `wireSurface`, `radialSlice_constraint_deriv`, `multiEulerLagrange3D`, `IsStrongNecessary3D`, `multiEulerLagrange3D_reduce_2D`, `isStrongNecessary3D_iff_gl10` |
| [`CurvedGLPartials.lean`](Papers/arxiv_2308_09172/CurvedGLPartials.lean) | Sections 4–5 (curved GL & 10 partials) | `curvedGLLagrangian`, `gaugeTopInvariant1`, `divergentInvariantGL`, `gaugedCurvedGLLagrangian`, `multiJetPartialU_gaugedCurvedGLLagrangian_{zero..three}`, `multiJetPartial{Phi,Z}_gaugedCurvedGLLagrangian_*` |
| [`CurvedGLNullInvariance.lean`](Papers/arxiv_2308_09172/CurvedGLNullInvariance.lean) | Section 5 (C² null-Lagrangians) | `multiEulerLagrange2D_add`, `multiEulerLagrange2D_divergentInvariantGL_of_contDiff`, `multiEulerLagrange2D_gaugeTopInvariant1_of_contDiff`, `multiEulerLagrange2D_gaugeTopInvariant1_nonconst_ne_zero` |
| [`CurvedGLGaugeSymmetry.lean`](Papers/arxiv_2308_09172/CurvedGLGaugeSymmetry.lean) | Section 5 (CSNC & U(1) gauge symmetry) | `isStrongNecessary2D_not_invariant_of_divergentInvariant2D`, `eulerLagrange2D_sineGordon`, `topCharge1D_time_independent_of_inSineGordonSector`, `curvedGLLagrangian_gauge_invariant`, `gaugeTopInvariant1_gauge_invariant`, `divergentInvariantGL_not_gauge_invariant` |
| [`BogomolnyCurvedGL.lean`](Papers/arxiv_2308_09172/BogomolnyCurvedGL.lean) | Sections 5–6 (Bogomolny reduction & errata) | `IsCurvedGLBogomolny`, `potential_ansatz_derivs`, `isStrongNecessaryGL10_of_curvedGLBogomolny`, `multiEulerLagrange2D_eq_zero_of_curvedGLBogomolny`, `curvedGLTopChargeDensity_const_R1`, `uniformMagField_of_bps3`, `curvedGLBogomolny_landau_witness`, `curvedGLBogomolny_nonconst_potential_witness`, Section 5–6 errata counterexamples |

## Upstream Carrier Reuse

Shared upstream infrastructure is imported from `Mathlib`, `TauCeti`, and `PaperLib`:

- `PaperLib.Analysis.Variational.NullLagrangian` (1D Euler–Lagrange variational primitives)
- `PaperLib.Analysis.Calculus.PlanarPartial` (2D planar partial derivatives and Schwarz symmetry)
- `PaperLib.Analysis.SpecialFunctions.ModifiedBessel.{SecondKind,Bounds}` and `PaperLib.Analysis.SpecialFunctions.ModifiedBesselHolographic` (`Real.besselK` asymptotics and positivity)
- `TauCeti.Analysis.SpecialFunctions.Hyperbolic` (`Real.hasDerivAt_tanh`, hyperbolic identities)
- `TauCeti.MeasureTheory.Integral.PolarCoord` (2D annular integral in polar coordinates)

## Formalization Notes

This note records mathematical discrepancies found when formalizing Łukasz T. Stępień and Krzysztof Pomorski, *Bogomolny approach in description of superconducting structures* (`arXiv:2308.09172v1`, compiled source `main11Q3Done41.tex`). Each item cites the exact line numbers and labels in `main11Q3Done41.tex`, summarizes the minimal correction adopted in the formalization, and references a compiling Lean 4 counterexample verifying the discrepancy.

---

### 1. Omitted Charge `e` in 2D Covariant Derivatives (Section 3)

- **Location**: `main11Q3Done41.tex`, lines 136–137, 145, 158, 175.
- **Printed formula**: The covariant derivative is written $(\partial_\mu - 2 i A_\mu)\psi$ (and $(\partial_x - 2 i A_x) \pm i (\partial_y - 2 i A_y)\psi$), omitting the coupling $e$, while the Hamiltonian and Bogomolny equations (lines 147–148, 177) use $2e(|\psi|^2 - \eta^2)$, $\frac{1}{4}(\beta - 8e^2)$, and $B_z = \mp 2e(|\psi|^2 - \eta^2)$.
- **Formalized correction & counterexample**: Using $D_x \psi = \partial_x \psi - 2 i e A_x \psi$ and $D_y \psi = \partial_y \psi - 2 i e A_y \psi$ (`covDerivX`, `covDerivY` in `AbelianHiggs2D.lean`), the Bogomolny identities `bogomolnyIdentity2DPos` and `bogomolnyIdentity2DNeg` hold identically for all $e$. Theorem `covDeriv_omitted_e_counterexample` (`AbelianHiggsAsymptotics.lean`) verifies on smooth fields at $e = 2$, $\beta = 8e^2$ that omitting $e$ in the covariant derivative violates both the $+$ and $-$ Bogomolny identities.

### 2. Maxwell Tensor Contraction Factor (Section 3)

- **Location**: `main11Q3Done41.tex`, line 141 vs. lines 136, 147.
- **Printed formula**: Line 141 states $F_{\mu\nu} F^{\mu\nu} = \frac{1}{2}(B^2 - E^2/c^2)$, whereas substituting this into $-\frac{1}{4} F_{\mu\nu} F^{\mu\nu}$ (line 136) would yield $-\frac{1}{8} B_z^2$ rather than the static magnetic energy density $+\frac{1}{2} B_z^2$ in $\mathcal{H}$ (line 147).
- **Formalized correction & counterexample**: For a skew-symmetric 2-form $F_{\mu\nu}$ under Minkowski signature `(-1, 1, 1)`, the full contraction $F_{\mu\nu} F^{\mu\nu}$ equals $2(B_z^2 - F_{01}^2 - F_{02}^2)$, giving $-\frac{1}{4} F_{\mu\nu} F^{\mu\nu} = -\frac{1}{2} B_z^2$ when $F_{01} = F_{02} = 0$ (`neg_one_fourth_maxwellContraction2Plus1`). Theorem `maxwellContraction_paper_counterexample` (`AbelianHiggsAsymptotics.lean`) exhibits an explicit skew-symmetric tensor verifying $-\frac{1}{4} F_{\mu\nu} F^{\mu\nu} = -\frac{1}{2} \neq -\frac{1}{8}$.

### 3. Factor of `2` in the Abrikosov Vector-Potential Ansatz (Section 3)

- **Location**: `main11Q3Done41.tex`, lines 211–212 vs. lines 195, 217.
- **Printed formula**: Lines 211–212 write $A_x = -\frac{n}{e} \frac{y}{r^2}(1 + \alpha(r))$ and $A_y = \frac{n}{e} \frac{x}{r^2}(1 + \alpha(r))$ while simultaneously stating $\Phi = \int B_z\,d^2x = \frac{n\pi}{e}$ (line 195) and $B_z = \frac{n \alpha'(r)}{2er}$ (line 217).
- **Formalized correction & counterexample**: Under the Cooper-pair covariant derivative $\partial - 2ieA$, the quantized flux $\frac{n\pi}{e}$ and $B_z = \frac{n\alpha'(r)}{2er}$ correspond to the prefactor $\frac{n}{2e}$ (`abrikosovAx`, `abrikosovAy` in `AbelianHiggs2D.lean`, proved in `abrikosovMagFieldZ` and `abrikosov_annular_flux`). Theorem `abrikosovAnsatz_missing_two_counterexample` (`AbelianHiggsAsymptotics.lean`) verifies that using $\frac{n}{e}$ doubles $B_z$ to $\frac{n\alpha'(r)}{er}$ and doubles the annular flux to $\frac{2n\pi}{e}(\alpha(R) - \alpha(\varepsilon))$.

### 4. Sign in Large-`r` Asymptotic Magnetic Field (Section 3)

- **Location**: `main11Q3Done41.tex`, line 242 vs. lines 217, 236.
- **Printed formula**: With $\alpha_{\mathrm{asymp}}(r) = -\frac{r}{\lambda} K_1(r/\lambda)$ (line 236) and $B_z = \frac{n\alpha'(r)}{2er}$ (line 217), line 242 writes $2e\lambda^2 B_z \to -n K_0(r/\lambda) + O(e^{-2r/\lambda})$.
- **Formalized correction & counterexample**: Since $\frac{d}{dx}(x K_1(x)) = -x K_0(x)$, differentiating $\alpha_{\mathrm{asymp}}$ yields $\alpha_{\mathrm{asymp}}'(r) = \frac{r}{\lambda^2} K_0(r/\lambda)$, so $2e\lambda^2 B_z = +n K_0(r/\lambda)$ (`abrikosovMagFieldZ_alphaAsymp`). Theorem `abrikosovAsymp_magField_sign_counterexample` (`AbelianHiggsAsymptotics.lean`) proves $2e\lambda^2 B_z > 0 > -n K_0(r/\lambda)$ for all $n \ge 1$, $e > 0$, $\lambda > 0$, and $(x, y) \neq (0, 0)$.

### 5. Printed Jet Partial Derivatives of $\tilde{\mathcal{L}}$ and $I_1$ Sign Convention (Section 5)

- **Location**: `main11Q3Done41.tex`, lines 381–383, 405–407, 468–560 (`\label{gorneI_1}`–`\label{dolneI_A2}`), and 608–610.
- **Printed formulas**:
  1. `\label{gorneI_1}` (lines 470–484): lines 474–476 write $2cm$ in the denominators of $\partial a_5/\partial\omega$ (L474), $\partial a_6/\partial\omega$ (L475), and $\partial a_7/\partial\omega, \partial a_8/\partial\omega$ (L476) instead of $2m$; line 482 reverses the sign of the $R_1'$ curl term to $+R_1'\omega^\ast(A_{z,\phi} - A_{\phi,z})$ (exact term: $+R_1'\omega^\ast(A_{\phi,z} - A_{z,\phi})$); line 483 also omits a `+` before $R_{2,\omega\omega^\ast}\omega^\ast_{,\phi}$ and prints $R_{3,\omega\omega^\ast}\omega^\ast_{,\phi}$ in place of $R_{3,\omega\omega^\ast}\omega^\ast_{,z}$.
  2. `\label{gorneI_2}` (lines 488–506): line 494 prints $(-ih\omega^\ast_{,z} - e A_z \omega^\ast / c)$ instead of $(-ih\omega_{,z} - e A_z \omega / c)$ in the $\partial a_6/\partial\omega^\ast$ term; lines 493–497 write $2cm$ in the denominators of $\partial a_5/\partial\omega^\ast$ (L493), $\partial a_6/\partial\omega^\ast$ (L494), $\partial a_7/\partial\omega^\ast$ (L495), and $\partial a_8/\partial\omega^\ast$ (L497) instead of $2m$; line 504 reverses the $R_1'$ curl sign to $+R_1'\omega(A_{z,\phi} - A_{\phi,z})$; line 505 repeats the line-483 typos.
  3. `\label{gorneI_3}` (lines 512–515): line 513 prints $(-ih\omega^\ast_{,\phi} - e A_\phi \omega / c)$ instead of $(-ih\omega_{,\phi} - e A_\phi \omega / c)$ in the second $a_1$ term.
  4. `\label{gorneI_4}` (lines 519–522): line 520 prints $(-ih\omega^\ast_{,z} - e A_z \omega^\ast / c)$ in the second $a_2$ term and $(ih\omega^\ast_{,\phi} - e A_\phi \omega / c)$ instead of $(-ih\omega_{,\phi} - e A_\phi \omega / c)$ in the first $a_3$ term.
  5. `\label{dolneI_4}` (lines 550–554): line 553 prints $+R_{3,\omega}$ instead of $+R_{3,\omega^\ast}$.
  6. `\label{dolneI_A1}` (line 558): prints $-2c_1(A_{z,\phi} - A_{\phi,z}) - R_1 = 0$ instead of $-2c_1(A_{z,\phi} - A_{\phi,z}) + R_1 = 0$.
  7. `\label{dolneI_A2}` (line 559): prints $2c_1(A_{z,\phi} - A_{\phi,z}) + R_1 = 0$ instead of $2c_1(A_{z,\phi} - A_{\phi,z}) - R_1 = 0$.
  8. **Sign convention of $(A_\phi, A_z)$ terms in $I_1$**: `\label{niezmiennik1}` (lines 382–383) writes $-A_\phi(\omega_{,z}\omega^\ast + \omega\omega^\ast_{,z}) + A_z(\omega_{,\phi}\omega^\ast + \omega\omega^\ast_{,\phi})$, whereas `\label{lagrGLprzecech}` (lines 405–406) and Section 6 (line 609) write $-A_z(\omega_{,\phi}\omega^\ast + \omega\omega^\ast_{,\phi}) + A_\phi(\omega_{,z}\omega^\ast + \omega\omega^\ast_{,\phi})$. Both forms are formalized (`gaugeTopInvariant1` and `gaugeTopInvariant1Swapped`), agree identically when $R_1$ is constant, and have exact null/gauge parameters $\lambda = -1$ and $\lambda = +1$ respectively (`CurvedGLNullInvariance.lean`, `CurvedGLGaugeSymmetry.lean`).
- **Formalized correction & counterexamples**: All ten exact jet partial derivatives of `gaugedCurvedGLLagrangian` are proved in `CurvedGLPartials.lean`. Theorems `curvedGLJetPartials_paper_typos_counterexample` and `curvedGLFluxSign_counterexample` (`BogomolnyCurvedGL.lean`) verify the sign and factor discrepancies directly against `multiJetPartialU`, `multiJetPartialPhi`, and `multiJetPartialZ`.

### 6. Sign Errors in the Curved-Space Bogomolny Equations `\label{BPS2}` and `\label{BPS3}` (Section 5)

- **Location**: `main11Q3Done41.tex`, lines 578–579.
- **Printed formulas**: `\label{BPS2}` prints $-a_8(\omega, \omega^\ast) c$ inside the parenthesized right-hand side, and `\label{BPS3}` prints $2c_1(A_{z,\phi} - A_{\phi,z}) + c_{R_1} = 0$.
- **Formalized correction & counterexamples**: Compatibility with `\label{dolneI_1}`–`\label{dolneI_4}` and `\label{dolneI_A1}`–`\label{dolneI_A2}` requires $+a_8(\omega, \omega^\ast) c$ in `\label{BPS2}` and $2c_1(A_{z,\phi} - A_{\phi,z}) - c_{R_1} = 0$ in `\label{BPS3}` (`IsCurvedGLBogomolny`). Theorem `curvedGLBogomolnyPaperEq_counterexample` exhibits a constant field configuration with $a_8 = 1$ satisfying the printed `IsCurvedGLBogomolnyPaperEq` system whose $\omega_{,\phi}$ jet derivative equals $i \neq 0$, and `curvedGLFluxSign_counterexample` exhibits the analogous failure for the printed `\label{dolneI_A2}`/`\label{BPS3}` sign. Under the corrected signs (`IsCurvedGLBogomolny`), `isStrongNecessaryGL10_of_curvedGLBogomolny` and `multiEulerLagrange2D_eq_zero_of_curvedGLBogomolny` establish all 10 CSNC and all 4 second-order Euler–Lagrange equations.

### 7. Missing `a_8` Factor in the Potential Differential Condition (Section 5)

- **Location**: `main11Q3Done41.tex`, lines 586–587 vs. line 593.
- **Printed formula**: Lines 586–587 state $\frac{1}{a_4 m}(V_{,\omega} a_4 m + a_{8,\omega}) = 0$ and $\frac{1}{a_4 m}(V_{,\omega^\ast} a_4 m + a_{8,\omega^\ast}) = 0$, whereas line 593 gives $V(\omega, \omega^\ast) = -\frac{a_8(\omega, \omega^\ast)^2}{2a_4 m} + c_2$.
- **Formalized correction & counterexample**: Differentiating the line-593 potential gives $V_{,\omega} + \frac{a_8 a_{8,\omega}}{a_4 m} = 0$ and $V_{,\omega^\ast} + \frac{a_8 a_{8,\omega^\ast}}{a_4 m} = 0$ (`potential_ansatz_derivs` in `BogomolnyCurvedGL.lean`). Theorem `curvedGLPotentialCondition_missing_a8_counterexample` exhibits a smooth conjugate solution ($\omega \equiv i$, $\omega^\ast \equiv -i$, $a_8(w, w^\ast) = w$, $V(w, w^\ast) = -w^2/2$) satisfying all Bogomolny, CSNC, and Euler–Lagrange equations while violating the printed PDE (`1 - i ≠ 0`), and conversely shows that choosing $V_{\mathrm{bad}}(w, w^\ast) = -w$ to solve the printed PDE violates `\label{gorneI_1}` (`-1 + i ≠ 0`).

### 8. Nonzero Constants in Divergent-Invariant Partials `R_{2,\omega}, R_{2,\omega^\ast}, R_{3,\omega}, R_{3,\omega^\ast}` (Section 5)

- **Location**: `main11Q3Done41.tex`, line 571 vs. lines 527–554 (`\label{dolneI_1}`–`\label{dolneI_4}`) and lines 576–579 (`\label{BPS1}`–`\label{BPS3}`).
- **Printed assumption**: Line 571 states $R_{2,\omega} = \text{const}, R_{2,\omega^\ast} = \text{const}, R_{3,\omega} = \text{const}, R_{3,\omega^\ast} = \text{const}$ alongside $a_1 = a_2 = a_3 = a_4$, $a_5 = a_6 = -a_8$, $a_7 = a_8$, and $R_1 \equiv c_{R_1}$.
- **Formalized correction & counterexample**: Under $a_1 = a_2 = a_3 = a_4$, $a_5 = a_6 = -a_8$, $a_7 = a_8$, and constant $R_1 = c_{R_1}$, substituting `\label{BPS1}`–`\label{BPS2}` into `\label{dolneI_1}`–`\label{dolneI_4}` cancels the kinetic and $a_8$ terms identically, leaving $\tilde{\mathcal{L}}_{,\omega_{,\phi}} = R_{2,\omega}$, $\tilde{\mathcal{L}}_{,\omega_{,z}} = R_{3,\omega}$, $\tilde{\mathcal{L}}_{,\omega^\ast_{,\phi}} = R_{2,\omega^\ast}$, and $\tilde{\mathcal{L}}_{,\omega^\ast_{,z}} = R_{3,\omega^\ast}$. Consequently, all four constants must vanish for `\label{BPS1}`–`\label{BPS2}` to satisfy `IsStrongNecessaryGL10` (proved as a biconditional in `isStrongNecessaryGL10_constDiv_iff_of_curvedGLBogomolny`). Theorem `curvedGLDivergentConstants_nonzero_counterexample` (`BogomolnyCurvedGL.lean`) proves this evaluation explicitly on the conjugate Bogomolny configuration ($\omega \equiv 1$, $\omega^\ast \equiv 1$, $A_\phi \equiv 0$, $A_z \equiv 0$) and verifies that any nonzero constant among $(R_{2,\omega}, R_{2,\omega^\ast}, R_{3,\omega}, R_{3,\omega^\ast})$ falsifies `IsStrongNecessaryGL10`.

# `arxiv-2309.11746`: Discrete Spinning Tops — Difference Equations for Euler, Lagrange, and Kowalevski Tops

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below refer to the compiled LaTeX source `dKgeneric.tex`
(strictly before `\end{document}`) of Kiyoshi Sogo, *Discrete Spinning Tops -- Difference equations
for Euler, Lagrange, and Kowalevski tops*, `arXiv:2309.11746` (DOI: `10.7566/JPSJ.92.114002`).

### 1. Normalization factor $C$ in the Kowalevski fourth integral (eq. (1.7))

- **Source location**: Section 1.1, equation `(1.7)`, `dKgeneric.tex` lines 76–78.
- **Note**: Equation `(1.7)` states the Kowalevski integrable case with arbitrary $C$
  in $A = B = 2C$, $y_0 = z_0 = 0$, and $k^2 = |\omega^2 - c_0\gamma|^2 = \mathrm{const.}$,
  defining $c_0 = mgx_0$ on line 78 without dividing by $C$. The formula $c_0 = mgx_0$
  implicitly uses the normalization $C = 1$ (which the paper explicitly adopts later in
  Section 3.1, line 293). For general $C \neq 1$, the conserved fourth integral uses
  $c_0 = mgx_0 / C$, while $|\omega^2 - (mgx_0)\gamma|^2$ is not conserved.
- **Formal counterexample**: `Papers.arxiv_2309_11746.RigidBody.exists_kowalevski_unnormalized_c0_not_const` in
  [`EulerPoisson.lean`](Papers/arxiv_2309_11746/EulerPoisson.lean) exhibits the physical Kowalevski top $A = B = 4 > 0$,
  $C = 2 > 0$, $\boldsymbol{g} = (4, 0, 0)$ (so $A = B = 2C$ and $y_0 = z_0 = 0$), together
  with the global pendulum-separatrix solution
  $\boldsymbol{\omega}(t) = (0, 2\,\mathrm{sech}\,t, 0)$,
  $\boldsymbol{\gamma}(t) = (1 - 2\,\mathrm{sech}^2 t, 0, -2\,\mathrm{sech}\,t\,\tanh\,t)$
  satisfying $\boldsymbol{\gamma}(t)^2 = 1$ everywhere (`Papers.arxiv_2309_11746.RigidBody.isEulerPoissonSol_kowalevski_separatrix`).
  With $c_0 = g_0 = 4$, the quantity $|\omega^2 - 4\gamma|^2$ vanishes at $t = 0$ and equals
  $(4(1 - \cosh^2 1)/\cosh^2 1)^2 > 0$ at $t = 1$.
- **Formalization**: Using $c_0 = g_0 / C = mgx_0 / C$ for general $C \neq 0$ gives
  `Papers.arxiv_2309_11746.RigidBody.IsEulerPoissonSol.kowalevski_integral_const` (with the $C = 1$ specialization
  `Papers.arxiv_2309_11746.RigidBody.IsEulerPoissonSol.kowalevski_integral_const_of_C_eq_one` matching $c_0 = mgx_0$).

### 2. Typographical term in the sixth equation of the discrete Euler–Poisson HK scheme

- **Source location**: Section 2.1, equation `(2.1)`, `dKgeneric.tex` line 236.
- **Note**: The printed sixth equation reads
  $$\gamma_3^{n+1} - \gamma_3^n = \frac{h}{2}\left(\gamma_1^{n+1}\omega_2^n + \gamma_1^n\omega_2^{n+1} - \gamma_2^{n+1}\omega_1^n - \gamma_1^n\omega_2^{n+1}\right),$$
  where the last term repeats $-\gamma_1^n\omega_2^{n+1}$ (canceling the second term) instead of
  $-\gamma_2^n\omega_1^{n+1}$. As printed, the equation no longer discretizes
  $\dot{\gamma}_3 = \gamma_1\omega_2 - \gamma_2\omega_1$ and does not satisfy the stated
  time-reversal symmetry ($h \mapsto -h$, $n \leftrightarrow n + 1$).
- **Formal counterexample**: `Papers.arxiv_2309_11746.RigidBody.exists_printed_dEulerPoisson_not_timeReversal` in
  [`DiscreteLagrange.lean`](Papers/arxiv_2309_11746/DiscreteLagrange.lean) exhibits the rigid body $A = B = C = 1 > 0$,
  $\boldsymbol{g} = 0$ with $h = 2 > 0$, $\boldsymbol{\omega}^n = \boldsymbol{\omega}^{n+1} =
  (0, 1, 0)$, $\boldsymbol{\gamma}^n = (1, 0, 0)$ (with $(\boldsymbol{\gamma}^n)^2 = 1$), and
  $\boldsymbol{\gamma}^{n+1} = (1/2, 0, 1/2)$, satisfying all six printed equations of
  `(2.1)` while violating the time-reversed sixth equation ($-1/2 \neq -1$).
- **Formalization**: Replacing the final term with $-\gamma_2^n\omega_1^{n+1}$ gives
  `Papers.arxiv_2309_11746.RigidBody.IsEulerPoissonHKStep`, which is proved equivalent to the vector HK discretization
  (`Papers.arxiv_2309_11746.RigidBody.isEulerPoissonHKStep_iff_vector`) and satisfies exact time-reversal symmetry
  (`Papers.arxiv_2309_11746.RigidBody.isEulerPoissonHKStep_timeReversal`).

### 3. Exact time-reversal symmetry of the explicit three-stage hybrid scheme

- **Source location**: Section 3.2.3, `dKgeneric.tex` lines 520–534 (also note the minor printing
  omission of the exponent on $\omega$ in $|\omega - c_0\gamma|^2$ on line 532, written correctly
  as $|\omega^2 - c_0\gamma|^2$ on line 534).
- **Note**: The explicit three-stage hybrid algorithm of Section 3.2.3 computes:
  1. $(\gamma_{\mathrm{HK}}, \omega_{\mathrm{HK}})$ from $(\gamma^n, \omega^n)$ by one HK step;
  2. $\gamma^{n+1}$ by the modified BS update
     $\gamma^{n+1} - \gamma^n = \frac{h}{4}(\gamma^{n+1} + \gamma^n) \times (\omega_{\mathrm{HK}} + \omega^n)$;
  3. $(\omega_1^{n+1}, \omega_2^{n+1})$ by Bohlin's method.

  This algorithm preserves $(\gamma^n)^2 = 1$ and $k^2 = |\omega^2 - c_0\gamma|^2 = \mathrm{const.}$
  exactly (`Papers.arxiv_2309_11746.RigidBody.IsExplicitHybridStep.conserves_gamma_sq_and_kowalevski`). However, the
  statement on line 533 that the scheme "also has time reversal symmetry" does not hold exactly
  (only approximately, up to higher-order $O(h^3)$ discrepancies): because Step (3) modifies
  $(\omega_1, \omega_2)$ via Bohlin's method so that $\omega^{n+1} \neq \omega_{\mathrm{HK}}$,
  running the same three-stage algorithm backward from $(\gamma^{n+1}, \omega^{n+1})$ with step
  size $-h$ produces a backward HK predictor $\tilde{\omega}_{\mathrm{HK}}$ whose average with
  $\omega^{n+1}$ does not match $\omega_{\mathrm{HK}} + \omega^n$. Consequently, Step (2) does
  not return to $\gamma^n$.
- **Formal counterexample**: `Papers.arxiv_2309_11746.RigidBody.exists_explicitHybridStep_not_timeReversal` in
  [`BohlinHybrid.lean`](Papers/arxiv_2309_11746/BohlinHybrid.lean) exhibits the physical Kowalevski state $c_0 = 1$,
  $h = 1 > 0$, $\gamma^n = (1, 0, 0)$ (with $(\gamma^n)^2 = 1$), $\omega^n = (0, 1, 0)$, where
  Step (1) gives $\omega_{\mathrm{HK}} = (0, 11/9, 0)$, $\gamma_{\mathrm{HK}} = (5/9, 0, 8/9)$,
  Step (2) gives $\gamma^{n+1} = (28/53, 0, 45/53)$ (unit sphere), and Step (3) gives
  $\omega^{n+1} = (0, \sqrt{78/53}, 0)$. It proves that no backward HK predictor satisfies the
  time-reversed hybrid step from $(\gamma^{n+1}, \omega^{n+1})$ with $-h = -1$ to
  $(\gamma^n, \omega^n)$, under both the HK-$\omega_3$ and trapezoidal-$\omega_3$ interpretations
  (`¬ IsExplicitHybridStep 1 (-1) ω' γ' ω γ` and `¬ IsExplicitHybridTrapStep 1 (-1) ω' γ' ω γ`).
- **Formalization**: Coupling Step (2) directly to the post-Bohlin velocity $\omega^{n+1}$ rather than
  the intermediate HK predictor $\omega_{\mathrm{HK}}$,
  $$\gamma^{n+1} - \gamma^n = \frac{h}{4}(\gamma^{n+1} + \gamma^n) \times (\omega^{n+1} + \omega^n),$$
  together with the trapezoidal $\omega_3$ update and Bohlin's relation, yields
  `Papers.arxiv_2309_11746.RigidBody.IsSymmetricCoupledBohlinStep`. This coupled implicit system preserves both
  $(\gamma^n)^2 = 1$ and $|\omega^2 - c_0\gamma|^2 = \mathrm{const.}$ identically
  (`Papers.arxiv_2309_11746.RigidBody.IsSymmetricCoupledBohlinStep.conserves_gamma_sq_and_kowalevski`) and satisfies
  exact time-reversal symmetry (`Papers.arxiv_2309_11746.RigidBody.isSymmetricCoupledBohlinStep_timeReversal`).

## Source & Attribution

- **Title**: *Discrete Spinning Tops -- Difference equations for Euler, Lagrange, and Kowalevski tops*
- **Author**: Kiyoshi Sogo
- **Copyright**: Copyright © 2023 Kiyoshi Sogo (retained by the author under the CC BY 4.0 license)
- **Source**: [https://arxiv.org/abs/2309.11746](https://arxiv.org/abs/2309.11746) (`arXiv:2309.11746v1`; published in *Journal of the Physical Society of Japan*, 92 (2023) No. 11, 114002; DOI: `10.7566/JPSJ.92.114002`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal text: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work is provided without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules, and `README.md` constitute an AI-generated formalization adapted from the source preprint `dKgeneric.tex`, translating the mathematical definitions, differential/difference equations, conservation laws, and algebraic arguments into machine-checked Lean 4 proofs and adding formal counterexamples and repairs for the discrepancies noted in `## Formalization Notes`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- **Package modules**: [`Papers/arxiv_2309_11746/`](Papers/arxiv_2309_11746/) (`Papers.arxiv_2309_11746`, namespace `Papers.arxiv_2309_11746.RigidBody`).
- **Mathematical scope**: This formalization covers all analytical and algebraic definitions, equations, conservation laws, explicit solver formulas, and symmetry properties in Sections 1–3 of `dKgeneric.tex` (up to `\end{document}`). Numerical trajectory plots (Figures 1–4, generated with GSL over 50,000 steps) and the informal outlook remarks in Section 4 are not replicated as numerical simulations, though Yoshida's initial condition (Section 3.2.1) and rigorous bounds on its Kowalevski constant $k^2 \approx 9.000003$ are proved formally.
- **Formalization notes**: Three compiled-source discrepancies (the normalization factor $C$ in the Kowalevski fourth integral in eq. `(1.7)`, a typographical index swap in the sixth component of the general discrete Euler–Poisson HK system, and the exact time-reversal symmetry claim for the explicit three-stage hybrid algorithm in Section 3.2.3) are documented with formal counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Overview

| Module | Sections Covered | Main Contents |
|:--- |:--- |:--- |
| [`EulerPoisson.lean`](Papers/arxiv_2309_11746/EulerPoisson.lean) | Section 1.1 | Inertia parameters `TopParams`, angular momentum `m = diag(A,B,C) ω`, continuous Euler–Poisson ODEs in vector, component, $3 \times 3$ antisymmetric matrix, dual-number ($\varepsilon^2 = 0$), and $6 \times 6$ block Lax–Moser forms; general conservation laws ($\gamma^2$, $m \cdot \gamma$, $E$); fourth integrals for Euler, Lagrange, and Kowalevski tops; pendulum-separatrix solution and unnormalized-$C$ counterexample |
| [`DiscreteEuler.lean`](Papers/arxiv_2309_11746/DiscreteEuler.lean) | Section 1.2 | Explicit Cayley solver `cayleyStep` for $v' - v = (v' + v) \times u$; Euler Hirota–Kimura (HK) scheme, time-reversal symmetry, exact $m^2$ defect formula, and non-conservation witnesses for $m^2$ and $m \cdot \omega$; Euler Bobenko–Suris (BS) scheme, $m^2$ conservation, and time-reversal asymmetry witness; implicit midpoint scheme conserving $m^2$, $m \cdot \omega$, and time-reversal symmetry |
| [`DiscreteLagrange.lean`](Papers/arxiv_2309_11746/DiscreteLagrange.lean) | Section 2 | General Euler–Poisson HK scheme, vector and $6 \times 6$ linear-system forms, time-reversal symmetry, simultaneous violation of $(\gamma^2, m \cdot \gamma, E)$, and typographical counterexample for line 236; Lagrange and Kowalevski HK specializations; inertial-frame BS discrete Lagrange top, explicit two-step Cayley solver, and proofs of all four exact conservation laws including the $O(h)$-modified discrete energy |
| [`KowalevskiGeometry.lean`](Papers/arxiv_2309_11746/KowalevskiGeometry.lean) | Section 3.1, Section 3.2.2(1) | Normalized continuous Kowalevski top ($A = B = 2$, $C = 1$, $mgx_0 = c_0$), complex ODEs, $(d/dt)(\omega^2 - c_0\gamma) = -i\omega_3(\omega^2 - c_0\gamma)$, all four continuous conservation laws; Method (A) BS/Cayley update and asymmetry witness; Method (B) stereographic bijection, exact Riccati ODE $\dot{z} = \frac{i}{2}(\omega - 2\omega_3 z - \bar\omega z^2)$, forward Euler step, and asymmetry witness; Method (C) Rodrigues rotation matrix $R(\theta) \in \mathrm{SO}(3)$, norm preservation, and infinitesimal generator $\gamma \times \omega$ |
| [`BohlinHybrid.lean`](Papers/arxiv_2309_11746/BohlinHybrid.lean) | Section 3.2.1, Section 3.2.2(2), Section 3.2.3 | Bohlin's phase-rotation relation $\xi^{n+1} = e^{-i\chi}\xi^n$, exact conservation of $|\xi|^2$, exact time-reversal symmetry, polar complex square root and direct-predictor branch selection, trapezoidal $\omega_3$ update, three-step algorithms with Methods (A), (B), and (C), Yoshida initial condition and rigorous $k^2$ bounds, Section 3.2.3 explicit hybrid scheme (preserving $\gamma^2$ and $|\xi|^2$), counterexample to exact time-reversal symmetry of the explicit hybrid scheme, and coupled time-reversible repair |
| [`Papers/arxiv_2309_11746/`](Papers/arxiv_2309_11746/) | Sections 1–3 | Root umbrella re-exporting all five submodules |

## Section-to-Declaration Correspondence

| Source Item (`dKgeneric.tex`) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Continuous Euler–Poisson ODEs (Section 1.1, eqs. (1.1)–(1.3)) | `IsEulerPoissonSol`, `isEulerPoissonSol_iff_components` | `EulerPoisson` |
| General conservation laws (Section 1.1, eq. (1.4)) | `IsEulerPoissonSol.gamma_sq_const`, `IsEulerPoissonSol.angularMomentum_dot_gamma_const`, `IsEulerPoissonSol.totalEnergy_const` | `EulerPoisson` |
| Integrable fourth integrals (Euler, Lagrange, Kowalevski, eqs. (1.5)–(1.7)) | `IsEulerPoissonSol.euler_angularMomentum_sq_const`, `IsEulerPoissonSol.lagrange_omega3_const`, `IsEulerPoissonSol.kowalevski_integral_const`, `IsEulerPoissonSol.kowalevski_integral_const_of_C_eq_one`, `isEulerPoissonSol_kowalevski_separatrix`, `exists_kowalevski_unnormalized_c0_not_const` | `EulerPoisson` |
| Matrix, dual-number (Section 1.1, eq. (1.12)), and $6 \times 6$ block forms (eqs. (1.8)–(1.14)) | `hatMatrix`, `isEulerPoissonSol_iff_hatMatrix`, `isEulerPoissonSol_iff_dualNumber`, `isEulerPoissonSol_iff_laxBlock` | `EulerPoisson` |
| Discrete Euler HK scheme & $m^2$/energy non-conservation (Section 1.2, eqs. (1.15)–(1.17)) | `IsEulerHKStep`, `isEulerHKStep_iff_vector`, `isEulerHKStep_timeReversal`, `IsEulerHKStep.angularMomentum_sq_diff`, `exists_eulerHKStep_not_conserves_angularMomentum_sq`, `exists_eulerHKStep_not_conserves_energy` | `DiscreteEuler` |
| Discrete Euler BS scheme (Section 1.2, eq. (1.18)) & Cayley solver | `cayleyStep`, `IsEulerBSStep`, `isEulerBSStep_iff_cayleyStep`, `IsEulerBSStep.angularMomentum_sq_eq`, `exists_eulerBSStep_not_timeReversal` | `DiscreteEuler` |
| Discrete Euler implicit midpoint scheme (Section 1.2, eqs. (1.19)–(1.20)) | `IsEulerMidpointStep`, `isEulerMidpointStep_timeReversal`, `IsEulerMidpointStep.angularMomentum_sq_eq`, `IsEulerMidpointStep.energy_eq`, `exists_eulerMidpointStep_nonsteady` | `DiscreteEuler` |
| General Euler–Poisson HK scheme (Section 2.1, eq. (2.1)) & specializations (Section 2.2) | `IsEulerPoissonHKStep`, `isEulerPoissonHKStep_iff_div`, `isEulerPoissonHKStep_iff_vector`, `isEulerPoissonHKStep_timeReversal`, `isEulerPoissonHKStep_iff_linearSystem`, `exists_eulerPoissonHKStep_breaks_all_three_invariants`, `exists_printed_dEulerPoisson_not_timeReversal`, `IsLagrangeHKStep`, `IsKowalevskiGeneralHKStep`, `IsKowalevskiHKStep` | `DiscreteLagrange` |
| Discrete Lagrange BS scheme (Section 2.3, eqs. (2.2)–(2.3)) & 4 conservation laws (eqs. (2.4)–(2.7)) | `IsLagrangeBSStep`, `lagrangeBSStep`, `isLagrangeBSStep_iff_eq_lagrangeBSStep`, `lagrangeBSEnergy`, `IsLagrangeBSStep.axis_sq_eq`, `IsLagrangeBSStep.angularMomentum_dot_gravity_eq`, `IsLagrangeBSStep.angularMomentum_dot_axis_eq`, `IsLagrangeBSStep.energy_eq`, `exists_lagrangeBSStep_nonsteady` | `DiscreteLagrange` |
| Continuous Kowalevski ODEs (Section 3.1, eqs. (3.1)–(3.2), (3.5)) | `IsKowalevskiSol`, `isKowalevskiSol_iff_components`, `IsKowalevskiSol.complex_odes`, `IsKowalevskiSol.hasDerivAt_xi`, `IsKowalevskiSol.kowalevski_four_conservation_laws`, `isKowalevskiSol_precession`, `isKowalevskiSol_separatrix` | `KowalevskiGeometry` |
| Sphere-preserving methods (A), (B), (C) (Section 3.2.2(1), eqs. (3.9)–(3.14)) | `IsGammaMethodAStep`, `gammaMethodAStep`, `exists_gammaMethodA_not_timeReversal`, `stereoToGamma`, `gammaToStereo`, `stereoToGamma_dot_self`, `hasDerivAt_gammaToStereo_of_poisson`, `stereoEulerStep`, `gammaMethodBStep`, `gammaMethodBStep_dot_self`, `exists_gammaMethodB_not_timeReversal`, `rodriguesMatrix`, `rodriguesMatrix_mem_specialOrthogonalGroup`, `rodriguesMatrix_mulVec_dot_self`, `exists_gammaMethodC_not_timeReversal`, `hasDerivAt_gammaMethodCStep_zero` | `KowalevskiGeometry` |
| Yoshida initial condition (Section 3.2.1, eq. (3.7)) | `yoshidaInitOmega`, `yoshidaInitGamma`, `yoshidaInitGamma_dot_self`, `yoshidaInit_kowalevskiIntegral_bounds` | `BohlinHybrid` |
| Bohlin's method & three-step algorithms (Section 3.2.2(2), eqs. (3.15)–(3.20)) | `IsBohlinStep`, `IsBohlinStep.normSq_xi_eq`, `isBohlinStep_timeReversal`, `complexSqrt`, `complexSqrt_sq`, `bohlinDirectPredictor`, `bohlinSelectRoot`, `IsOmega3TrapezoidalStep`, `IsThreeStepBohlinA`, `IsThreeStepBohlinB`, `IsThreeStepBohlinC`, `threeStepBohlinAStep_spec`, `threeStepBohlinBStep_spec`, `threeStepBohlinCStep_spec` | `BohlinHybrid` |
| Hybrid scheme & time-reversal analysis (Section 3.2.3, eq. (3.21)) | `IsModifiedBSGammaStep`, `IsExplicitHybridStep`, `IsExplicitHybridStep.conserves_gamma_sq_and_kowalevski`, `exists_explicitHybridStep_not_timeReversal`, `IsSymmetricCoupledBohlinStep`, `isSymmetricCoupledBohlinStep_timeReversal`, `IsSymmetricCoupledBohlinStep.conserves_gamma_sq_and_kowalevski`, `exists_isSymmetricCoupledBohlinStep_nonsteady` | `BohlinHybrid` |

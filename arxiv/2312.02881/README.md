# Divergence-Free Flux Globalization Based Well-Balanced Path-Conservative Central-Upwind Schemes for Rotating Shallow Water Magnetohydrodynamics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical PDE theory, wave-speed structure, flux globalization,
WENO-Z / generalized minmod / divergence-free reconstructions, 1-D and 2-D well-balanced
path-conservative central-upwind (WB PCCU) numerical schemes, SSP Runge–Kutta and continuous-time
divergence-free preservation, and analytical physical regimes of `arXiv:2312.02881v1`, verified
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record six typographical and statement discrepancies encountered while formalizing
Alina Chertock, Alexander Kurganov, Michael Redle, and Vladimir Zeitlin, *Divergence-Free Flux
Globalization Based Well-Balanced Path-Conservative Central-Upwind Schemes for Rotating Shallow
Water Magnetohydrodynamics* (`arXiv:2312.02881v1`, `main-v.tex`) in
Lean 4 under standard Lean axioms inside `namespace Papers.arxiv_2312_02881`.

---

### 1. Off-Diagonal Induction Flux Signs in Display Equation `(3.1)`

- **Compiled location**: Section 3.1, Equation `(3.1)` (`main-v.tex` lines 696–705; induction
  equations on lines 701–702).
- **Note**: In the conservative 2-D MRSW system `(1.1)` (`main-v.tex` lines 208–216),
  $(h\bm b)_t + \nabla\cdot(h\bm b\otimes\bm u - h\bm u\otimes\bm b) = \bm 0$ gives off-diagonal
  induction fluxes $(h a)_t + (h a v - h b u)_y = 0$ and $(h b)_t + (h b u - h a v)_x = 0$, matching
  both the 1-D systems `(2.1)` (lines 314–323) and `(2.3)` (lines 339–348) and the 2-D flux
  vectors $\bm F^x(\bm U)$, $\bm F^y(\bm U)$ in `(3.3)`–`(3.4)` (lines 712–728) as well as the
  differentiated evolution equations `(3.5)` (lines 734–740). In the scalar display `(3.1)` on
  lines 701–702, however, the signs of the off-diagonal fluxes are transposed:
  $$(h a)_t + (h b u - h a v)_y = -u[(h a)_x + (h b)_y], \qquad
    (h b)_t + (h a v - h b u)_x = -v[(h a)_x + (h b)_y].$$
  Under these transposed signs, $\partial_x(h a)_t + \partial_y(h b)_t$ no longer cancels the mixed
  spatial derivatives and fails to match `(3.3)`–`(3.4)`.
- **Counterexample**: `Papers.arxiv_2312_02881.exists_smooth_divFree_powell2D_not_printedEq31`
  (`GoverningEquations.lean`) constructs a smooth positive-depth ($h \equiv 1$), divergence-free
  ($(h a)_x + (h b)_y \equiv 0$) solution of the vector Godunov–Powell system `(3.3)`–`(3.4)` that
  violates the literal induction equations printed in `(3.1)`.
- **Formalization**: `Papers.arxiv_2312_02881.IsPowellMRSW2DSolution` and
  `Papers.arxiv_2312_02881.IsPowellMRSW2DSolution.magDerivAB_evolution_and_div_transport`
  (`GoverningEquations.lean`) use the signs consistent with `(1.1)`, `(3.3)`–`(3.4)`, and `(3.5)`,
  proving both `(3.5)` and the divergence transport law $\sigma_t + (u\sigma)_x + (v\sigma)_y = 0$
  for $\sigma := (h a)_x + (h b)_y$.

---

### 2. Source-Term Sign in Global Variable Integrals `(2.12)` and `(3.7)`

- **Compiled location**: Section 2.1, Equation `(2.12)` (`main-v.tex` lines 417–420) and Section
  3.1, Equation `(3.7)` (`main-v.tex` lines 757–763).
- **Note**: Rewriting $\bm U_t + \bm F(\bm U)_y = Q(\bm U)\bm U_y + \bm S(\bm U)$ as
  $\bm U_t + \bm K(\bm U)_y = \bm 0$ with $\bm K(\bm U) := \bm F(\bm U) - \bm R(\bm U)$ in `(2.11)`
  (lines 411–415) requires $\bm R(\bm U)_y = Q(\bm U)\bm U_y + \bm S(\bm U)$, which is what the
  componentwise displays `(2.13)` (lines 422–430) and `(3.8)` (lines 765–777) and the discrete
  quadratures `(2.22)` (lines 581–601) and `(3.26)` (lines 1100–1114) evaluate. The compact vector
  formulas `(2.12)` and `(3.7)` print $-\bm S$ instead of $+\bm S$ inside the integrand:
  $$\bm R(\bm U) = \int_{\widehat y}^y \bigl[Q(\bm U)\bm U_\xi - \bm S(\bm U)\bigr]\,\mathrm{d}\xi.$$
- **Counterexamples**: `Papers.arxiv_2312_02881.exists_lakeAtRest_printedEq28_discrepancy` and
  `Papers.arxiv_2312_02881.exists_lakeAtRest_printedEq37_discrepancy` (`FluxGlobalization.lean`)
  show that on a smooth positive-depth lake-at-rest equilibrium over a sloping bed $Z(y) = y$, the
  printed $-\bm S$ integral disagrees with `(2.13)`/`(3.8)` and yields
  $(\bm F - \bm R_{\mathrm{printed}})_y \neq \bm 0$.
- **Formalization**: `Papers.arxiv_2312_02881.globalR1D`, `globalR2DX`, `globalR2DY`, and the FTC
  factorization theorems `globalFlux1D_deriv_eq_equilMatrix`, `globalFlux2DX_deriv_eq_equilMatrix`,
  and `globalFlux2DY_deriv_eq_equilMatrix` (`FluxGlobalization.lean`) use $+\bm S$ in agreement with
  `(2.13)` and `(3.8)`.

---

### 3. Super-Alfvénic Two-Root Branch Selection in Equation `(2.20)` and Theorem 2.2

- **Compiled location**: Section 2.2.1, Equation `(2.20)` and following paragraph (`main-v.tex`
  lines 557–566) and Section 2.2.3, Theorem 2.2 (`main-v.tex` lines 613–686).
- **Note**: On lines 564–566, the text states that `(2.20)` is solved by the same
  closest-to-$\breve h^\pm_{k+1/2}$ rule as `(2.18)` (lines 530–533) and asserts unconditionally
  that whenever $(h v)^-_{k+1/2} = (h v)^+_{k+1/2}$, $(h b)^-_{k+1/2} = (h b)^+_{k+1/2}$, and
  $E^-_{k+1/2} = E^+_{k+1/2}$, one obtains $\widehat h^-_{k+1/2} = \widehat h^+_{k+1/2}$ (so that
  numerical diffusion vanishes in Theorem 2.2 when preserving steady states `(2.7)` and `(2.10)`).
  In the sub-Alfvénic and still-water regimes ($(h v)^2 \le (h b)^2$), the cubic `(2.20)` is
  strictly monotone on $(0, \infty)$ and has a unique positive root, so
  $\widehat h^-_{k+1/2} = \widehat h^+_{k+1/2}$ indeed holds unconditionally. In the super-Alfvénic
  regime ($(h v)^2 > (h b)^2$), however, the depressed cubic has two distinct positive roots
  separated by $h_{\mathrm{crit}} = (((h v)^2 - (h b)^2)/g)^{1/3}$; because
  $\breve h^\pm_{k+1/2} := w^\pm_{k+1/2} - Z^\pm_{k+1/2}$ uses one-sided topography $Z^\pm_{k+1/2}$
  over a non-affine bed $Z(y)$, even when every cell average lies strictly on the same branch
  ($\bar h_m > h_{\mathrm{crit}}$ for all $m \in \mathbb{Z}$), the reference values
  $\breve h^-_{k+1/2}$ and $\breve h^+_{k+1/2}$ can lie on opposite sides of the midpoint of the two
  positive roots, causing `solveDepthCubic` to select different branches
  $\widehat h^-_{k+1/2} \neq \widehat h^+_{k+1/2}$ and nonzero numerical diffusion.
- **Counterexample**: `Papers.arxiv_2312_02881.exists_superAlfvenic_eq244_branch_discrepancy`
  (`Scheme1D.lean`) exhibits a single-branch ($\bar h_m > h_{\mathrm{crit}}$ for all $m \in
  \mathbb{Z}$) positive-depth discrete steady state satisfying `IsDiscreteSteady1D` ($g = 1$,
  $f \equiv 0$, $u = a = 0$, $(h v)_{\mathrm{eq}} = 9/4$, $(h b)_{\mathrm{eq}} = 3/4$,
  $E_{\mathrm{eq}} = 200$, $\Delta y = 1$, $\Theta = 13/10$, $\bar h_m = 2$ for $m \le 2$,
  $\bar h_3 = 10$, $\bar h_m = 100$ for $m \ge 4$) over positive non-affine topography
  $Z_m = 200 - \bar h_m - \frac{9}{4 \bar h_m^2} > 0$, proving equal reconstructed equilibrium
  variables at interface $k = 2$ ($y_{5/2}$) while $\widehat h^-_{5/2} \neq \widehat h^+_{5/2}$ and
  `semiDiscreteRHS1D ... 2 ≠ 0`.
- **Repairs**:
  1. `Papers.arxiv_2312_02881.semiDiscreteRHS1D_eq_zero_of_subAlfvenic_steady` and
     `semiDiscreteRHS1D_eq_zero_of_lakeAtRest` (`Scheme1D.lean`) prove unconditional 6-component
     well-balancedness whenever $(h v)_{\mathrm{eq}}^2 < (h b)_{\mathrm{eq}}^2$ and on submerged
     lake-at-rest equilibria (including Examples 1 and 2, verified concretely in
     `example1_wellBalanced` and `example2_wellBalanced`).
  2. `Papers.arxiv_2312_02881.semiDiscreteRHS1D_eq_zero_of_steady` (`Scheme1D.lean`) proves full
     6-component well-balancedness across all regimes under the interface branch-consistency
     condition $\widehat h^- = \widehat h^+$ (which holds automatically when
     $Z^-_{k+1/2} = Z^+_{k+1/2}$ or when both $\breve h^\pm_{k+1/2}$ stay on the same side of the
     root midpoint).

---

### 4. Trapezoidal Recursion Sign for $P^y_{j,k}$ in Section 3.2.1

- **Compiled location**: Section 3.2.1, unnumbered display on `main-v.tex` line 890.
- **Note**: In Equation `(3.11)` (lines 796–802),
  $P^x := -\int_{\widehat x}^x f(y) v\,\mathrm{d}\xi$ carries a minus sign while
  $P^y := +\int_{\widehat y}^y f(\eta) u\,\mathrm{d}\eta$ carries a plus sign (matching the 1-D
  trapezoidal rule `(2.17)` on lines 508–511 and the 2-D midpoint rule `(3.21)` on lines 982–988).
  On line 890, the base step $P^y_{1,k} = \frac{\Delta y}{4}(f_{1/2} u_{j,1/2} + f_1 u_{j,1})$ (with
  index $P^y_{1,k}$ itself a typographical slip for $P^y_{j,1}$) has the intended plus sign, whereas
  the recursive step prints a minus sign:
  $$P^y_{j,k} = P^y_{j,k-1} - \frac{\Delta y}{2}\bigl(f_{k-1} u_{j,k-1} + f_k u_{j,k}\bigr).$$
- **Counterexample**: `Papers.arxiv_2312_02881.printedCoriolisTrapP2DY_steady_discrepancy`
  (`Scheme2D.lean`) proves on Example 5's magnetized $\beta$-plane moving-water steady state
  ($g = 1$, $y_k = -10 + (k - 1/2)/5$, $\Delta y = 1/5$, $f(y) = \frac{1}{10} y$, $f_{1/2} = -1$,
  $u \equiv 1/4$, $v = 0$, $a \equiv 3$, $b = 0$, $Z(y) = \frac{1}{2} e^{-y^2}$,
  $h(y) = 6 - \frac{1}{80}(y^2 - (-10)^2) - Z(y) > 0$ for $0 \le k \le 101$, $E^y_{\mathrm{eq}} = 6$)
  that `coriolisTrapP2DY` preserves $E^y_{j,k} = 6$ for all $k \in \mathbb{Z}$, whereas the literal
  minus-sign recursion `printedCoriolisTrapP2DY` gives $E^y_{j,1} = 6$ and $E^y_{j,2} \neq 6$,
  breaking `(3.27)`.
- **Formalization**: `Papers.arxiv_2312_02881.coriolisTrapP2DY` and `coriolisTrapP2DY_affine`
  (`Scheme2D.lean`) use the $+\frac{\Delta y}{2}$ trapezoidal increment matching `(3.11)` and
  `(2.17)`, recovering exact quadratic primitives on affine $f(y) u(y)$ profiles (including Example 5
  in `example5_semiDiscreteRHS2D_eq_zero`).

---

### 5. Nonlinear Transverse Shear Jump in 2-D Well-Balanced Theorem 3.5

- **Compiled location**: Section 3.2.3, Theorem 3.5 (Equation `(3.27)`, `main-v.tex` lines
  1119–1168).
- **Note**: Theorem 3.5 states that the 2-D semi-discrete WB PCCU scheme exactly preserves the
  quasi-1-D steady-state families `(3.12)` (lines 808–811) and `(3.13)` (lines 813–816). Its proof
  (lines 1138–1167) establishes 5-component constancy of the globalized fluxes
  $(\bm K^x)^{\mathrm{E,W}}$ and $(\bm K^y)^{\mathrm{N,S}}$ under `(3.27)` (lines 1128–1136, using
  the tangential nullspace of $M^y(\bm U)$ on the second and fourth components of
  $(\bm E^y)^{\mathrm{N,S}}$), and concludes immediately without checking the central-upwind
  numerical diffusion term
  $\frac{s^+_{j,k+1/2} s^-_{j,k+1/2}}{s^+_{j,k+1/2} - s^-_{j,k+1/2}}\bigl(\widehat{\bm W}^{\,\mathrm{S}}_{j,k+1} - \widehat{\bm W}^{\,\mathrm{N}}_{j,k}\bigr)$ in Equation `(3.14)` (lines 837–847).
  Under `(3.12)`, the transverse profiles $u(y)$ and $a(y)$ may be arbitrary smooth functions of
  $y$; when $u(y)$ is nonlinear (for instance $u(y) = y^2$), piecewise linear generalized minmod
  reconstruction produces $u^{\mathrm{N}}_{j,k} \neq u^{\mathrm{S}}_{j,k+1}$, so
  $\widehat{\bm W}^{\,\mathrm{N}}_{j,k} \neq \widehat{\bm W}^{\,\mathrm{S}}_{j,k+1}$ while
  $s^+_{j,k+1/2} = \sqrt{g h} > 0 > -\sqrt{g h} = s^-_{j,k+1/2}$, yielding nonzero numerical
  diffusion in the zonal momentum equation (in addition to the super-Alfvénic cubic branch
  phenomenon from Item 3 along the normal direction).
- **Counterexample**: `Papers.arxiv_2312_02881.exists_quadraticShear_semiDiscreteRHS2D_ne_zero`
  (`WellBalanced2D.lean`) constructs the smooth positive-depth equilibrium $h \equiv 1$,
  $u(x, y) = y^2$, $v = a = b = Z = f = 0$, $g = 1$, proving that it satisfies both the PDE
  condition `IsQuasi1DSteadyX` (`(3.12)`) and the discrete condition `IsDiscreteQuasi1DSteadyX`
  (`(3.27)`), yet at $\Theta = 13/10$ and $\Delta x = \Delta y = 1$ gives
  $u^{\mathrm{N}}_{0,0} = 0 \neq 7/20 = u^{\mathrm{S}}_{0,1}$ and
  `semiDiscreteRHS2D ... 0 0 1 = 7/20 ≠ 0`.
- **Repairs**:
  1. `Papers.arxiv_2312_02881.discreteK2D_const_of_steadyX` and `discreteK2D_const_of_steadyY`
     (`WellBalanced2D.lean`) prove unconditionally that all 5 components of
     $(\bm K^x)^{\mathrm{E,W}}$ and $(\bm K^y)^{\mathrm{N,S}}$ are constant across every cell and
     interface for arbitrary transverse profiles, formalizing the exact algebraic calculation in
     lines 1140–1167.
  2. `Papers.arxiv_2312_02881.semiDiscreteRHS2D_eq_zero_of_quasi1DSteadyX` and
     `semiDiscreteRHS2D_eq_zero_of_quasi1DSteadyY` (`WellBalanced2D.lean`) prove exact 7-component
     vanishing of `semiDiscreteRHS2D` when the transverse generalized minmod reconstructions are
     continuous across tangential interfaces (which holds automatically for all constant and affine
     transverse profiles via `reconN_eq_reconS_of_affineY` / `reconE_eq_reconW_of_affineX`, covering
     Example 5 in `example5_semiDiscreteRHS2D_eq_zero`) and normal modified-cubic roots match.

---

### 6. Energy Flux Factor in `(4.1)` and Non-Axisymmetric Terms in `(4.6)`

- **Compiled location**: Section 4.1.1, Equation `(4.1)` (`main-v.tex` lines 1200–1203) and Section
  4.2.1, Equation `(4.6)` (`main-v.tex` lines 1558–1571).
- **Note**:
  1. In Equation `(4.1)` (line 1201), the 1-D energy flux prints $+g(h + Z)$ instead of
     $+g h v(h + Z)$:
     $$\left[h\frac{u^2+v^2+a^2+b^2}{2}+g h\left(\frac{h}{2}+Z\right)\right]_t +
       \left[h v\frac{u^2+v^2+a^2+b^2}{2} + g(h + Z) - h b(a u + b v)\right]_y = 0.$$
     Without the $h v$ factor, the $y$-derivative of the printed flux equals $g(h + Z)_y$ even on a
     stationary geostrophic flow with $v \equiv 0$ and $h_y \neq 0$.
  2. In Equation `(4.6)` (lines 1560–1567), the continuity equation prints
     $\frac{1}{r}\partial_\theta(h\mathfrak u)$ instead of
     $\frac{1}{r}\partial_\theta(h\mathfrak v)$ and the $\partial_\theta$ directional-derivative
     magnetic and induction terms omit the metric factor $\frac{1}{r}$. When
     $\partial_\theta \equiv 0$ and $\mathfrak u = \mathfrak a = 0$, all of those
     off-axisymmetric terms vanish, so the axisymmetric magneto-cyclo-geostrophic balance `(4.7)`
     (lines 1580–1583) is unaffected.
- **Counterexamples**:
  - `Papers.arxiv_2312_02881.exists_geostrophic_printedEnergyFlux1D_discrepancy`
    (`PhysicsAndExamples.lean`) exhibits a smooth positive-depth geostrophic steady state of `(2.1)`
    on which $\partial_t\mathcal E + \partial_y\mathcal G_{\mathrm{printed}} \neq 0$.
  - `Papers.arxiv_2312_02881.printedPolarMRSW_uniform_flow_false` and
    `printedPolarMRSW_uniform_mag_false` (`PhysicsAndExamples.lean`) show that a uniform Cartesian
    velocity field and a uniform Cartesian magnetic field over a flat bed ($f = 0$, $h \equiv 1$)
    violate the literal display `(4.6)` at every radius $r > 0$.
- **Repairs**:
  - `Papers.arxiv_2312_02881.IsMRSW1DSolution.energy_conservation` and
    `IsPowellMRSW1DVectorSolution.energy_conservation` (`PhysicsAndExamples.lean`) prove exact
    smooth energy conservation with `energyFlux1D` carrying $+g h v(h + Z)$.
  - `Papers.arxiv_2312_02881.IsPolarMRSWSolution`,
    `isPolarMRSWSolution_axisymmetric_iff_printed`, and
    `axisymmetric_isPolarMRSWSolution_iff_isMagnetoCycloGeostrophic` (`PhysicsAndExamples.lean`)
    formulate the geometrically exact polar MRSW system, prove its equivalence with `(4.6)` on
    axisymmetric states with $\mathfrak u = \mathfrak a = 0$, and establish `(4.7)`.

## Source & Attribution

- **Title**: *Divergence-Free Flux Globalization Based Well-Balanced Path-Conservative Central-Upwind Schemes for Rotating Shallow Water Magnetohydrodynamics*
- **Author(s)**: Alina Chertock, Alexander Kurganov, Michael Redle, Vladimir Zeitlin
- **Copyright**: Copyright © 2023 Alina Chertock, Alexander Kurganov, Michael Redle, Vladimir Zeitlin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02881 (`arXiv:2312.02881v1`, submitted December 5, 2023); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All definitions, structures, lemmas, and theorems reside inside
  `namespace Papers.arxiv_2312_02881`, exported via `Papers/arxiv_2312_02881/`.
- **Formalized mathematical content vs. empirical plots**: Every continuous PDE identity, Godunov–Powell
  modification, characteristic polynomial and 5-wave ordering, flux-globalization factorization,
  generalized minmod / fifth-order WENO-Z / divergence-free $\sigma_{j,k}$-scaled reconstruction,
  depressed equilibrium cubic solver, 1-D and 2-D semi-discrete WB PCCU scheme, discrete-time (SSP
  RK3) and continuous-time ODE divergence-free preservation theorem, 1-D and 2-D well-balancedness
  theorem, and analytical benchmark setup in Sections 1–4 and Appendices A–B of `arXiv:2312.02881v1`
  is formalized. Empirical simulation plots (Figures 4.1–4.21) and floating-point convergence tables
  (Tables 4.1–4.2) in Section 4 are outside mathematical theorem scope; the analytical convergence
  rate formula, Rossby regimes, divergence-free initial fields, vortex discriminant balance, and
  exact discrete preservation of the Example 1, Example 2, and Example 5 equilibria are proved.
- **Statement and formula notes**: Six typographical and statement discrepancies in
  `arXiv:2312.02881v1` are documented with compiling counterexamples and adjusted formulations in
  `## Formalization Notes`.

## Module Map

| Module | Lines | Summary of Formalized Results |
|:--- | ---: |:--- |
| `Papers/arxiv-2312.02881/Defs.lean` | 683 | Conservative, primitive, equilibrium, and augmented state vectors (`Fin 5 → ℝ`, `Fin 6 → ℝ`, `Fin 7 → ℝ`), $\beta$-plane Coriolis parameter, 1-D/2-D physical fluxes, Godunov–Powell matrices $Q, Q^x, Q^y$, equilibrium transformation matrices $M, M^x, M^y$, and augmented fluxes $\bm H, \bm H^x, \bm H^y$. |
| `Papers/arxiv-2312.02881/GoverningEquations.lean` | 747 | Conservative and Godunov–Powell 1-D/2-D MRSW PDE systems, reduction to RSW at zero magnetic field, magnetic derivative evolution $B_t + (v B)_y = 0$ and 2-D divergence transport, Fréchet derivatives $D\bm F(\bm U) - Q(\bm U)$, characteristic polynomial factorization, and strict ordering of the five Alfvén and magneto-gravity wave speeds. |
| `Papers/arxiv-2312.02881/FluxGlobalization.lean` | 777 | Continuous equilibrium energies $E, E^x, E^y$, steady linear $(u_y, a_y)$ system and quadratic $\beta$-plane primitives `(2.16)`, FTC global-flux factorizations $\bm K_y = M(\bm U)\bm E_y - f h v\bm e_2$, $\bm K^x_x = M^x(\bm U)\bm E^x_x$, $\bm K^y_y = M^y(\bm U)\bm E^y_y$, tangential nullspaces of $M^x, M^y$, and quasi-1-D PDE steady-state vanishing. |
| `Papers/arxiv-2312.02881/Reconstruction.lean` | 773 | Generalized 3-argument minmod (`minmod3 = minmod ∘ minmod`), 1-D/2-D affine exactness, nonexpansiveness and cell-interval bounds, fifth-order WENO-Z interpolation (`wenoZ5InterpMinus`, `wenoZ5InterpPlus`) and exactness on arbitrary quadratics, depressed equilibrium cubic root solver (`solveDepthCubic`), and HLL/central-upwind numerical flux (`wbPccuFlux`). |
| `Papers/arxiv-2312.02881/Scheme1D.lean` | 1,330 | Complete 1-D semi-discrete WB PCCU scheme (`pccuFlux1D`, `semiDiscreteRHS1D`), steady-state outflow ghost extrapolation (`withOutflowGhosts1D`), 5-component constancy of $\bm K(\bm U^\pm_{k+1/2})$, 6-component well-balancedness (general, unconditional sub-Alfvénic, and lake-at-rest), super-Alfvénic branch counterexample, and exact verification of Examples 1 and 2. |
| `Papers/arxiv-2312.02881/Scheme2D.lean` | 1,067 | Complete 2-D semi-discrete divergence-free WB PCCU scheme, trapezoidal and midpoint Coriolis quadratures $P^{x,y}$, $\sigma_{j,k}$-scaled magnetic reconstruction `(3.29)`, pointwise flux cancellation $\mathcal H^{x,y}_5 + \mathcal H^{x,y}_6$ and $\mathrm{RHS}_5 + \mathrm{RHS}_6 = 0$, and multi-step discrete divergence-free preservation under Forward Euler and 3-stage SSP RK3. |
| `Papers/arxiv-2312.02881/WellBalanced2D.lean` | 1,427 | Continuous-time ODE trajectory divergence-free preservation on $[0, T]$ (`ode_trajectory_preserves_divFree2D`), unconditional 5-component constancy of $(\bm K^{x,y})^{\mathrm{E,W,N,S}}$, 7-component quasi-1-D well-balancedness (`semiDiscreteRHS2D_eq_zero_of_quasi1DSteadyX/Y`), exact preservation of Example 5 (`example5_semiDiscreteRHS2D_eq_zero`), and smooth quadratic-shear counterexample (`exists_quadraticShear_semiDiscreteRHS2D_ne_zero`). |
| `Papers/arxiv-2312.02881/PhysicsAndExamples.lean` | 751 | Four-equation 1-D reduction, passive advection at $h b = 0$, smooth energy conservation law `(energy1)`, geostrophic and magneto-geostrophic equilibria, Rossby numbers, inertial-oscillation time-averaging `(4.6)`, Runge convergence rate, polar-coordinate MRSW system `(2Dpolar)` and axisymmetric magneto-cyclo-geostrophic vortex equilibria `(magcycgeo)`, and analytical properties of Examples 1–8. |

## Shared Carriers & Upstream Dependencies

- **Mathlib**: `Fin n → ℝ`, `Matrix (Fin 5) (Fin 5) ℝ`, `HasDerivAt`, `HasDerivWithinAt`,
  `HasFDerivAt`, `Convex.norm_image_sub_le_of_norm_hasDerivWithin_le`, `intervalIntegral`.
- **PaperLib (`NumericalAnalysis`)**:
  - `PaperLib.NumericalAnalysis.FiniteVolume.SlopeLimiter` (`minmod`, `minmodSlope`,
    `forwardDiff`, `centralDiff`, `backwardDiff`)
  - `PaperLib.NumericalAnalysis.FiniteVolume.WENO` (`wenoZTau`, `wenoZRawWeight`, `wenoZWeight`,
    `wenoZBlend`)
  - `PaperLib.NumericalAnalysis.FiniteVolume.RiemannSolver` (`hllStarFlux`, `hllStarFlux_self`)
  - `PaperLib.NumericalAnalysis.FiniteVolume.LaxFriedrichs` (`cellLeftEdge`, `cellRightEdge`,
    `cellCenter`)
  - `PaperLib.NumericalAnalysis.TimeIntegration.RungeKutta` (`forwardEulerStep`,
    `shuOsherStages`, `shuOsherRK3Alpha`, `shuOsherRK3Beta`)

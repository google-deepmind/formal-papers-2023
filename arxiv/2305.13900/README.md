# Formalization of *Revisiting the computation of the critical points of the Keplerian distance* (`arXiv:2305.13900v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All line numbers below refer to the compiled source `kepdist_new.tex` of `arXiv:2305.13900v2`. Each item records a statement discrepancy in the preprint under its standing hypotheses together with a compiling Lean 4 counterexample and adjusted formulation under standard Lean axioms.

### 1. Missing `r₂` factor in the Section 6.1 parabolic-circular cubic (`kepdist_new.tex:1499`)

- **Compiled source**: In Section 6.1 ("Reliability test for $d_{\min}$"), immediately below `\eqref{deltaomega}` (`kepdist_new.tex:1493-1500`), the stationary-point cubic defining `\xi = \xi(q, \omega)` for the squared distance `\delta^2` between the perpendicular parabolic trajectory (`e_1 = 1`, `i_1 = \pi/2`) and a circular orbit of radius `r_2` is printed as
  `x^3 + 4q(q + \cos\omega)x - 8 r_2 q^2 \sin\omega = 0`.
- **Note**: Differentiating `\delta^2(x)` (`gvParabolicDistSq q r₂ om x`) with respect to `x` yields (`hasDerivAt_gvParabolicDistSq` in `Papers/arxiv_2305_13900/ReliabilityTests.lean`)
  `d/dx (\delta^2(x)) = (x^3 + 4q(q + r_2 \cos\omega)x - 8 r_2 q^2 \sin\omega) / (4 q^2)`.
  Thus the factor `r_2` multiplying `\cos\omega` is omitted in the printed display. For `r_2 = 1` (such as a 1 AU reference orbit), the printed cubic (`gvCubicPaperTypo`) coincides identically with the exact derivative numerator (`gvCubicCorrected`, proved in `gvCubicPaperTypo_one`); for `r_2 \neq 1`, their unique real roots differ in general.
- **Counterexample (`gvRootXi_counterexample`, `gvCubicPaperTypo_counterexample`)**: At `(q, r_2, \omega) = (1/2, 5, \arcsin(4/5))` (satisfying `(q, \omega) \in \mathcal{D}(1.3)`, `0 < r_2`), the corrected cubic `gvCubicCorrected` has unique real root `\xi = 1`, where `\delta^2` attains its strict global minimum `18`. By contrast, `gvCubicPaperTypo` evaluates to `-24/5 \neq 0` at `x = 1`, and at its unique real root `\xi_{\mathrm{typo}}` we have `d/dx (\delta^2)(\xi_{\mathrm{typo}}) \neq 0` and `\delta^2(1) < \delta^2(\xi_{\mathrm{typo}})`.
- **Formalization repair**: `gvRootXi` is defined as the unique real root of `gvCubicCorrected q r₂ om`, under which `iInf_sqrt_gvParabolicDistSq_eq_gvDelta` and `keplerDmin_circular_le_gvOptimalBound` (in `Papers/arxiv_2305_13900/OptimalBounds.lean`) hold cleanly.

### 2. Omitted orthogonality condition in the opening characterization of planar critical points (`kepdist_new.tex:1644-1651`)

- **Compiled source**: At the start of Section 7 ("The planar case", `kepdist_new.tex:1644-1651`), the paper writes that `(f_1, f_2)` is a critical point of `d^2` if and only if `d^2(f_1, f_2) = 0` or the tangent vectors `\boldsymbol{\tau}_1(f_1)` and `\boldsymbol{\tau}_2(f_2)` are parallel.
- **Note**: Parallelism of `\boldsymbol{\tau}_1(f_1)` and `\boldsymbol{\tau}_2(f_2)` is necessary at non-intersection critical points (`distSq_eq_zero_or_areParallel2D_of_isCriticalPoint`), but not sufficient without also requiring `\boldsymbol{\tau}_1(f_1)` (equivalently `\boldsymbol{\tau}_2(f_2)`) to be orthogonal to the chord `\mathcal{X}_2(f_2) - \mathcal{X}_1(f_1)`, as the paper itself states later at `kepdist_new.tex:1722-1725`.
- **Counterexample (`planar_parallel_not_critical_counterexample` in `Papers/arxiv_2305_13900/PlanarCase.lean`)**: For the coplanar elliptic conic `c_1 = \langle 4/7, 3/4, 0 \rangle` and circular conic `c_2 = \langle 1, 0, 0 \rangle` at `(f_1, f_2) = (\pi/2, \arcsin(4/5))`, `distSq c₁ c₂ f₁ f₂ = 2/5 \neq 0` and `AreParallel2D (planarTangent c₁ f₁) (planarTangent c₂ f₂)` holds, yet `deriv (fun x ↦ ConfocalPlanarConic.distSq c₁ c₂ x f₂) f₁ = 3/2 \neq 0`, so `(f_1, f_2)` is not a critical point.
- **Formalization repair**: `isCriticalPoint_iff_inter_or_parallel_orthog` and `isCriticalPoint_iff_inter_or_parallel_orthog_of_isElliptic` (in `Papers/arxiv_2305_13900/PlanarCase.lean`) establish the exact biconditional `(distSq = 0) \vee (AreParallel2D \tau_1 \tau_2 \land \langle \tau_1, X_1 - X_2 \rangle = 0)` on confocal ellipses.

## Source & Attribution

- **Title**: *Revisiting the computation of the critical points of the Keplerian distance*
- **Author(s)**: Giovanni F. Gronchi, Giulio Baù, Clara Grassi
- **Copyright**: Copyright © 2023 Giovanni F. Gronchi, Giulio Baù, Clara Grassi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13900 (`arXiv:2305.13900v2`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This repository formalizes the mathematical definitions, algebraic reductions, analytic reliability tests, optimal distance bounds, and planar critical-point theorems of `arXiv:2305.13900v2` (`kepdist_new.tex`) in Lean 4 with zero `sorry`s under standard Lean axioms.

- **Conditional result**: The sharp `≤ 10` critical-point bound for two geometrically distinct non-circular coplanar confocal ellipses (`card_planar_two_ellipses_criticalPoints_le_ten_of_conjecture`) explicitly assumes the open conjecture `EuclideanGeometry.ConfocalEllipsesTenCriticalPointsConjecture` (defined in `PaperLib/Geometry/Euclidean/ConfocalConics.lean`), matching Section 7 of the paper. Both the `≤ 12` bound (`card_planar_two_ellipses_criticalPoints_le_twelve`) and the `10`-critical-point lower-bound witness (`ten_le_ncard_torusCriticalPoints_tenCritOrbits`) are proved unconditionally under standard Lean axioms.
- **Empirical outputs**: The near-Earth-asteroid runtime/error benchmarks and empirical root/contour figures in Section 6 (Table 1, Figures 1–2) and Table 3 / Figure 3 of Section 7 report outputs of external numerical Fortran runs rather than mathematical theorems and are not formalized as numerical tables; all underlying mathematical reliability checks (`weierstrass_check_eccCriticalPoint`, `morse_check_torusEccDistSq`, `keplerDmin_le_uniformSampleGridMin`, `keplerDmin_circular_le_gvOptimalBound`, `keplerDmin_le_gnMaxDeltaNodBound`) and the Table 2 orbital elements (`table2PlanarOrbit1`, `table2PlanarOrbit2`) are formalized.
- **Statement discrepancies**: Two literal display/prose omissions in `arXiv:2305.13900v2` (the missing `r₂` factor in the Section 6.1 cubic and the omitted orthogonality condition in the opening sentence of Section 7) are documented with compiling counterexamples and amended formulations in `## Formalization Notes`.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `EuclideanGeometry.ConfocalEllipsesTenCriticalPointsConjecture` (`PaperLib/Geometry/Euclidean/ConfocalConics.lean`), passed as an explicit `Prop` hypothesis to `Papers.arxiv_2305_13900.card_planar_two_ellipses_criticalPoints_le_ten_of_conjecture` and `EuclideanGeometry.ConfocalEllipsesTenCriticalPointsConjecture.ncard_le_ten`.

## Module Map

### Reusable Library Modules (`PaperLib/`)

- `PaperLib/NumericalAnalysis/SpectralChebyshev/ColleagueMatrix.lean` (`namespace SpectralChebyshev`): Chebyshev change-of-basis matrix, parity-induced nilpotent Neumann inverse (`chebyshevUnitLower_inv_eq`), `monomialToChebyshevCoeff`, colleague matrix `colleagueMatrix` / `colleagueMatrixReal`, characteristic polynomial identity `charpoly_colleagueMatrixReal`, and root–spectrum–eigenvector equivalence `isRoot_sum_chebyshevT_iff_isEigenvalue_colleagueMatrixReal` (`2 ≤ n`).
- `PaperLib/Geometry/Euclidean/ConfocalConics.lean` (`namespace EuclideanGeometry`): `ConfocalPlanarConic`, domain predicates (`IsNondegenerate`, `IsElliptic`, `IsCircular`, `IsNonCircularElliptic`), focus–eccentricity identity `norm_pos_add_inner_eccVec`, periodic torus critical points and intersections (`torusCriticalPoints`, `torusIntersections`), Gronchi–Tommei `≤ 2` intersection bound (`finite_and_ncard_torusIntersections_le_two`), `ConfocalEllipsesTenCriticalPointsConjecture`, and sharpness witnesses (`infinite_torusIntersections_self`, `infinite_torusCriticalPoints_concentric_circles`).

### Paper Modules (`Papers/arxiv_2305_13900/`)

All paper-specific declarations live inside `namespace Papers.arxiv_2305_13900` under `Papers/arxiv_2305_13900/`:

- `Papers/arxiv_2305_13900/Orbit.lean`: Section 2 orbital records (`KeplerOrbit`, `ConicOrbit`), perifocal orthonormal frames (`perifocalP`, `perifocalQ`, `K`, `L`, `M`, `N`), eccentric and true anomaly parameterizations, squared distances (`eccDistSq`, `trueDistSq`), derivatives, and bilinear expansions.
- `Papers/arxiv_2305_13900/EccentricOrdinary.lean`: Section 3, Subsection 3.1, and Appendix A coefficients `eccCoeffA1`–`eccCoeffA15`, Weierstrass substitution `(t, s)`, `6 × 6` Sylvester matrices `sylvesterS0`, `sylvesterShat`, `sylvesterT0`, `sylvesterThat`, `(1 + X²)²` determinant factorizations, degree bounds `≤ 16`, root soundness, and shifted back-substitution.
- `Papers/arxiv_2305_13900/EccentricTrig.lean`: Section 4, Proposition 1, and Subsection 4.1 trigonometric critical-point system, cosine quadratics `eccCosPoly1`/`2`, `4 × 4` Sylvester matrix `sylvesterCurlyS`, exact `β² g` factorization, bivariate degree bounds `(6, 6, 8)`, resultant `eccUnivPolyU` (`natDegree ≤ 16`), and bridge to `SpectralChebyshev.colleagueMatrixReal`.
- `Papers/arxiv_2305_13900/TrueAnomTrig.lean`: Section 5, Subsection 5.1, Appendix B (Proposition 2 and Remark), and Appendix C true-anomaly system `trueCritPts`, `4 × 4` Sylvester matrix `sylvesterCurlyT`, exact `(1 + e₂ cos f₂)² β² h` factorization, degree-8 polynomial `h(f₂)`, resultant `trueUnivPolyV` (`natDegree ≤ 16`), shifted system `trueShiftedCritPts`, and general binomial trigonometric shift `trigShift_eq`.
- `Papers/arxiv_2305_13900/ReliabilityTests.lean`: Section 6 smooth manifold formulation on `AnomalyTorus`, MOID `keplerDmin`, `keplerDmax`, Weierstrass check `weierstrass_check_eccCriticalPoint`, Morse check `morse_check_torusEccDistSq`, uniform sampling bound `keplerDmin_le_uniformSampleGridMin`, Gronchi–Valsecchi cubic counterexample (`gvRootXi_counterexample`, `gvCubicPaperTypo_counterexample`), and 3D mutual nodal bound `keplerDmin_le_deltaNod`.
- `Papers/arxiv_2305_13900/OptimalBounds.lean`: Section 6.1 sharp Gronchi–Valsecchi circular-orbit MOID bound (`keplerDmin_circular_le_gvOptimalBound`, coplanar attainment `keplerDmin_coplanar_circular_eq_sub`) and Gronchi–Niederman optimal nodal-distance bound (`deltaNod_le_gnMaxDeltaNodBound`, `sSup_deltaNod_gnSetCPrime_eq_gnMaxDeltaNodBound`, `keplerDmin_le_gnMaxDeltaNodBound`).
- `Papers/arxiv_2305_13900/PlanarCase.lean`: Section 7 planar critical-point characterization (`isCriticalPoint_iff_inter_or_parallel_orthog`), parallel-tangent counterexample (`planar_parallel_not_critical_counterexample`), and sharp `≤ 6` bound for a coplanar circle and ellipse (`card_planar_circular_elliptic_criticalPoints_le_six`).
- `Papers/arxiv_2305_13900/PlanarTwoEllipses.lean`: Section 7 two-ellipses elimination (`planarFinEq`), degree-10 Weierstrass resultant (`planarWeierstrassPoly`), non-intersection bound `≤ 10` (`finite_and_ncard_planarNonInterCriticalSet_le_ten`), unconditional `≤ 12` bound, conditional `≤ 10` bound, and certified rational `10`-critical-point configuration (`tenCritOrbit1`, `tenCritOrbit2`, `exists_ten_planarCriticalPoints`, `ten_le_ncard_torusCriticalPoints_tenCritOrbits`).
- `Papers/arxiv_2305_13900/Witnesses.lean`: Non-degenerate joint witnesses across 3D eccentric/true anomaly critical points, `16 × 16` Chebyshev colleague eigenvalues, a certified `TauCeti.IsMorse` instance for `torusEccDistSq`, Gronchi–Valsecchi and Gronchi–Niederman upper bounds, and planar configurations.

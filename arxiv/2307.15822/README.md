# Universally Optimal Periodic Configurations in the Plane (`arXiv:2307.15822v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Doug Hardin and Nathaniel Tenpas, *Universally Optimal Periodic
Configurations in the Plane* (`arXiv:2307.15822v4`), establishing the universal optimality of the
4-point `A₂`-periodic configuration `ω^*_4` and the 6-point `L`-periodic configuration `ω^*_6`,
along with the underlying periodic linear programming bounds, Fisher thermodynamic limit, equivalence
between periodic and infinite universal optimality, 1D universal optimality of `ℤ`, Bernstein
completely monotone extensions, and the four-family scaling equivalence for the open `A₂`
universal optimality conjecture.

## Formalization Notes

Each item below documents a claim or formula in the compiled source
`UniOpt4and6DA.tex` (`arXiv:2307.15822v4`) that does not hold as stated as
printed under the paper's standing assumptions, together with its compiling counterexample and
proved repair in `Papers.arxiv_2307_15822`.

### 1. Polynomial LP Equality vs. Inequality and Zero-Mode Condition (Section 2.5)

- **Source location**: `UniOpt4and6DA.tex`, Theorem 2.10 (displayed lower bound, line 752;
  condition 2, line 757) and Corollary 2.11 (condition 1, line 779).
- **Issue**: The displayed lower bound in Theorem 2.10 prints
  `E_g(\omega_n) = n^2 c_0 - n \tilde{g}(1, \ldots, 1)` where `≥` holds in general (strict
  inequality occurs when some non-zero dual mode `v ≠ 0` has `c_v > 0` and non-zero moment
  `M_{\sigma v}(\omega_n) > 0`). In addition, condition 2 of Theorem 2.10
  (`c_v M_{\sigma v}(\omega_n) = 0`) and condition 1 of Corollary 2.11 (`c_v = 0`) omit the
  restriction `v ≠ 0`, whereas `M_0(\omega_n) = n^2 > 0` forces `c_0 = 0` at `v = 0`.
- **Counterexamples**:
  - `Papers.arxiv_2307_15822.strict_gt_lp_lower_bound_counterexample` (`PolyLPFramework.lean`)
  - `Papers.arxiv_2307_15822.zero_mode_moment_mul_ne_zero_counterexample` (`PolyLPFramework.lean`)
- **Formalization**: `Papers.arxiv_2307_15822.general_poly_lp_bound` and
  `Papers.arxiv_2307_15822.isOptimalConfig_of_magic_interpolant` (`PolyLPFramework.lean`), which
  assert `n^2 c_0 - n \tilde{g}(1) ≤ E_g(\omega_n)` and restrict the Fourier-moment vanishing
  conditions to `v ≠ 0`.

### 2. Fisher Thermodynamic Limit and Equivalence of Notions for `[0, ∞]`-Valued Potentials (Appendix B)

- **Source location**: `UniOpt4and6DA.tex`, Lemma B.1 (lines 1895–1902) and Proposition B.2.
- **Issue**: Lemma B.1 states that the scaled energy limit
  `\lim_{k→∞} E_f(N_k, \ell_k \Omega) / N_k` exists for every lower semi-continuous
  `f : [0, ∞) → [0, ∞]` of `d`-rapid decay and every bounded Jordan-measurable `\Omega`. When `f`
  is allowed to take the value `∞` (e.g., the 1D hard-core potential `1_{[0, 1)} · ∞`), two
  admissible sequences `(N_k, \ell_k)` at density `ρ = 1` on `[0, 1]` yield limits `0` and `∞`,
  respectively.
- **Counterexample**: `Papers.arxiv_2307_15822.not_tendsto_fisher_hardCore`
  (`EquivalenceOfNotions.lean`).
- **Formalization**: `Papers.arxiv_2307_15822.basicfisherlemma` (`EquivalenceOfNotions.lean`)
  establishes the limit for all finite-valued potentials `f : ℝ → ℝ` of `d`-rapid decay.
  Downstream, Proposition B.2 (`Papers.arxiv_2307_15822.defnequivalences`,
  `EquivalenceOfNotions.lean`) inherits this finite-valued `f : ℝ → ℝ` restriction (narrowed from
  `[0, ∞]`-valued potentials in the source). This suffices for all Gaussian universal-optimality
  arguments in the paper, including
  `Papers.arxiv_2307_15822.isUniversallyOptimalLattice_iff_isInfiniteUniversallyOptimal` (while
  singular `r^{-s}` potentials on non-colliding configurations are handled via Bernstein's theorem).

### 3. Mixed Partial Derivative Right-Hand Side in Lemma 4.3 (Section 4.1.1, Appendices C.2 & D.2)

- **Source location**: `UniOpt4and6DA.tex`, Lemma 4.3 (line 1248), Appendix C.2 (line 2235), and
  Appendix D.2 (line 2755).
- **Issue**: Prints `\partial^2(\tilde{F} - \tilde{g}) / (\partial t_1 \partial t_2)(-1, 1/2)` as
  the upper bound in the chain `4 \partial_1 \tilde{F}(-1, 1/2) ≤ ...` instead of
  `\partial^2 \tilde{F} / (\partial t_1 \partial t_2)(-1, 1/2)`. Since
  `\partial^2 \tilde{g} / (\partial t_1 \partial t_2)(-1, 1/2) = b_1 = 2 \partial_1 \tilde{F}(-1,
  1/2) > 0`, subtracting `b_1` reverses the inequality on `tildeFA2 a` and `g4Magic a` (for
  example at `a = π²` and `a = 10`).
- **Counterexamples**:
  - `Papers.arxiv_2307_15822.inequality_string_printed_rhs_false_at_pi_sq` (`SmallABounds.lean`)
  - `Papers.arxiv_2307_15822.inequalitystring_mixed_partial_counterexample` (`LargeABounds.lean`)
  - `Papers.arxiv_2307_15822.inequalitystring_printed_rhs_counterexample` (`FourPointSmallA.lean`)
- **Formalization**: `Papers.arxiv_2307_15822.inequalitystring` (`FourPointSmallA.lean`) proves
  the intended inequality with `\partial^2 \tilde{F} / (\partial t_1 \partial t_2)(-1, 1/2)`
  (matching lines 2247 and 2770 and applied in line 1275).

### 4. Hessian Determinant of `\tilde{F}` on `[-1, 1]²` (Section 4.1.2)

- **Source location**: `UniOpt4and6DA.tex`, Section 4.1.2 (lines 1320–1328).
- **Issue**: Omitting the `2 \tilde{F}_{1,2}` mixed cross term when expanding `\det H_{\tilde{F}}`
  leads to the printed inequality `\det(H_{\tilde{F}}(t_1, t_2)) < 0` on all of `[-1, 1]²`. This
  fails at `a = 40` and `p = (\cos(\pi/6), \cos(7\pi/12)) \in [-1, 1]²`, where
  `\det(H_{\tilde{F}}(p)) > 0`.
- **Counterexample**: `Papers.arxiv_2307_15822.hessianDet_tildeFA2_pos_counterexample`
  (`FourPointHessian.lean`).
- **Formalization**: `Papers.arxiv_2307_15822.hessianDet_tildeFA2_sub_g4Linearized_neg`
  (`FourPointHessian.lean`) proves the full five-term Hessian determinant inequality
  `\det(H_{\tilde{F} - \tilde{g}_{c,d}}) < 0` directly throughout `[-1, 0) × [1/2, 1]` for all
  `a ≥ 21`.

### 5. Conditions 3–4 and Corner Strictness in Lemma 4.5 (Section 4.1.2)

- **Source location**: `UniOpt4and6DA.tex`, Lemma 4.5 (condition 3, line 1371; condition 4;
  strict conclusion, line 1380).
- **Issue**:
  1. Condition 3 prints `\det H_{\tilde{F} - \tilde{g}_{c,d}^*} < 0` in place of
     `\det H_{\tilde{F} - \tilde{g}_{c,d}} < 0`; under the printed hypothesis, `F` can drop
     strictly below `g` in the interior of `R`.
  2. Condition 4 states the `a`-derivative nonnegativity condition in terms of
     `e^{a/m_1}(\tilde{F} - \tilde{g}_{c,d})` rather than the truncated/bounding difference
     `e^{a/m_1}(\tilde{F}_T - \tilde{g}_{c,d}^*)` used in the boundary verification.
  3. Line 1380 concludes strict inequality `\tilde{F} > \tilde{g}` on all of `R` from the
     boundary condition on `\partial R`, which allows equality `\tilde{F}(c, d) = \tilde{g}(c, d)`
     at the upper-left corner `(c, d)` when `\tilde{F}_T(c, d) = \tilde{F}(c, d)`.
- **Counterexamples**:
  - `Papers.arxiv_2307_15822.linearizationlemma_as3_printed_counterexample`
    (`LinearizationLemma.lean`)
  - `Papers.arxiv_2307_15822.linearizationlemma_strict_eq_at_corner_counterexample`
    (`LinearizationLemma.lean`)
- **Adjusted formulations**: `Papers.arxiv_2307_15822.linearizationlemma` and
  `Papers.arxiv_2307_15822.linearizationlemma_strict` (`LinearizationLemma.lean`), which use
  `\det H_{\tilde{F} - \tilde{g}_{c,d}} < 0` in condition 3,
  `e^{a/m_1}(\tilde{F}_T - \tilde{g}_{c,d}^*)` in condition 4, and treat the corner strictness
  explicitly.

### 6. Hermite Factor Squared Exponent and `a_{0,1}` Formula (Section 5)

- **Source location**: `UniOpt4and6DA.tex`, Section 5 (line 1469 and the `a_{0,1}` coefficient
  display at line 1490).
- **Issue**:
  1. Line 1469 prints `H_{\{-1/2,-1/2\}}(\tilde{f}_2)(t_2) = \tilde{f}_2(-1/2) +
     \tilde{f}_2'(-1/2)(t_2 + 1/2)^2` with exponent `2` instead of linear `(t_2 + 1/2)`.
  2. Line 1490 prints `a_{0,1} = \tilde{f}_1(-1)\tilde{f}_2'(-1/2)` whereas the symmetry and
     interpolation derivative identity give `a_{0,1} =
     \tilde{f}_1(-1)\tilde{f}_2'(1/2) = \tilde{f}_1(1)\tilde{f}_2'(-1/2)`.
- **Counterexamples**:
  - `Papers.arxiv_2307_15822.hermiteInterp_two_double_sq_typo_ne` (`SixPointBoundary.lean`)
  - `Papers.arxiv_2307_15822.a01Large_ne_neg_one_neg_half` (`SixPointBoundary.lean`)
- **Adjusted formulations**: `Papers.arxiv_2307_15822.hermiteInterp_two_double`,
  `Papers.arxiv_2307_15822.a01Small_eq`, and `Papers.arxiv_2307_15822.a01Large_eq`
  (`SixPointBoundary.lean` and `SmallAFourierBounds.lean`).

### 7. Tangent Maximum and Equality Point in Six-Point Small-`a` Proof (Section 5.2)

- **Source location**: `UniOpt4and6DA.tex`, Section 5.2 (tangent-plane lower bound display at
  line 1632, and line 1680).
- **Issue**:
  1. Line 1632 prints `\max\{L_{-1}(t_1, t_2), L_{-1}(t_1, t_2)\}` instead of
     `\max\{L_{-1}(t_1, t_2), L_1(t_1, t_2)\}`; at `a = 1` and `(1, -1/2)`, `L_{-1}(1, -1/2) < 0`.
  2. Line 1680 lists `(-1, 1)` instead of `(-1, -1)` among the equality points of
     `\tilde{F} = \tilde{g}`; for all `a > 0`, `\tilde{g}(-1, 1) < \tilde{F}(-1, 1)`.
- **Counterexamples**:
  - `Papers.arxiv_2307_15822.linearAppLB_printed_max_typo_false` (`SixPointSmallA.lean`)
  - `Papers.arxiv_2307_15822.g6Large_lt_tildeFL_neg_one_one` (`SixPointSmallA.lean`)
- **Adjusted formulations**: `Papers.arxiv_2307_15822.linearAppLB`,
  `Papers.arxiv_2307_15822.g6Large_eval_neg_one_neg_one`, and
  `Papers.arxiv_2307_15822.g6Large_lt_tildeFL_critical_small_a` (`SixPointSmallA.lean` and
  `SixPointBoundary.lean`).

### 8. Printed Second-Coordinate Interval in Lemma 5.14 (Section 5.3)

- **Source location**: `UniOpt4and6DA.tex`, Lemma 5.14 (line 1770).
- **Issue**: Prints `D = [-\sqrt{2}/2, 0] × [1/5, 0]`, omitting the minus sign on `-1/5` so that
  `[1/5, 0] = ∅` (while the proof at line 1773 covers `[-\sqrt{2}/2, 0] × [-1/5, 0]`).
- **Counterexample**: `Papers.arxiv_2307_15822.linearization2_printed_interval_empty`
  (`SixPointLargeA.lean`).
- **Formalization**: `Papers.arxiv_2307_15822.linearization2` (`SixPointLargeA.lean`) proves
  `\tilde{g} < \tilde{F}` on `[-\sqrt{2}/2, 0] × [-1/5, 0]`.

### 9. Unscaled `\theta(\pi/a; x)` in Lemma D.1 (Appendix D.1)

- **Source location**: `UniOpt4and6DA.tex`, Lemma D.1 (lines 2471–2477) and Lemma D.2
  (lines 2518–2528), together with the prefactor typo `\sqrt{a/\pi}` at lines 646 and 2448–2449.
- **Issue**: Lines 2471–2477 write raw `\theta(\pi/a; x)` in place of `f_1(x) =
  \sqrt{\pi/a}\,\theta(\pi/a; x) = \sum_{n∈ℤ} e^{-a(n+x)^2}`; at `a = 16` and `x = 0`, the raw
  `jacobiTheta3 (\pi/16) 0` exceeds the printed upper bound `2(1 + \varepsilon)`.
- **Counterexample**: `Papers.arxiv_2307_15822.basicvalues_raw_jacobiTheta3_counterexample`
  (`LargeAGaussianBounds.lean`).
- **Formalization**: `Papers.arxiv_2307_15822.basicvalues`,
  `Papers.arxiv_2307_15822.f2Large_bounds_of_mem_Icc`,
  `Papers.arxiv_2307_15822.f1Large_one_bounds`,
  `Papers.arxiv_2307_15822.f1Large_neg_one_bounds`, and
  `Papers.arxiv_2307_15822.basicderivs` in `LargeAGaussianBounds.lean` (with the `(\pi/a)^{1/2}`
  Poisson prefactor proved in `Papers.arxiv_2307_15822.tsum_exp_neg_mul_sq_eq_jacobiTheta3`,
  `ThetaFunction.lean`).

### 10. Missing `1/4` Factor in the `(-1, 1/2)` Lower Bound (Appendix D.3)

- **Source location**: `UniOpt4and6DA.tex`, Appendix D.3 (lines 2879–2885).
- **Issue**: Substituting `b_1 ≥ b_1^l` into `(\tilde{F} - \tilde{g})(-1, 1/2) =
  \tilde{F}(-1, 1/2) - \tilde{F}(-1, 1) + b_1 / 4` omits the factor `1/4`, printing
  `3(2 - 4\varepsilon)a / (2\pi²)` instead of `3(2 - 4\varepsilon)a / (8\pi²)`. At `a = 21`, the
  printed lower bound strictly exceeds the true value `(\tilde{F} - \tilde{g})(-1, 1/2)`.
- **Counterexample**: `Papers.arxiv_2307_15822.g4Large_neg_one_half_printed_bound_counterexample`
  (`FourPointLargeA.lean`).
- **Formalization**: `Papers.arxiv_2307_15822.g4Large_neg_one_half_lt_tildeFA2`
  (`FourPointLargeA.lean`) proves `(\tilde{F} - \tilde{g})(-1, 1/2) > 0` for all `a ≥ 21` using the
  exact `3(2 - 4\varepsilon)a / (8\pi²)` term.

### 11. Underestimated `-c d` Term in `\tilde{g}_{c,d}^*` for `c < 0 < d` (Appendix D.5.3)

- **Source location**: `UniOpt4and6DA.tex`, Appendix D.5.3 (lines 3170–3172 and 3175).
- **Issue**: Line 3170 defines `\tilde{g}_{c,d}^*(t_1, t_2)` using `a_{0,2}^l (d t_1 + c t_2 - c
  d)` for `c < 0 < d` (in addition to omitting `+` before `a_{0,1}^u t_2` at line 3170 and
  `a_{0,1}^l t_2` at line 3175). Because `-c d > 0` when `c < 0 < d`, multiplying `-c d` by the
  lower bound `a_{0,2}^l` underestimates `-c d a_{0,2}`, so the printed `\tilde{g}_{c,d}^*`
  fails to dominate `\tilde{g}_{c,d}` near `(0, 0)` (e.g., at `a = 500`, `(c, d) = (-1, 1/2)`,
  `(t_1, t_2) = (-1/1000, 1/1000)`).
- **Counterexample**: `Papers.arxiv_2307_15822.g6StarPos_printed_counterexample`
  (`SixPointLinearizationBounds.lean`).
- **Formalization**: `Papers.arxiv_2307_15822.g6StarPos` (`SixPointLinearizationBounds.lean`),
  which uses `a_{0,2}^u (-c d)` (matching the final bounding formula in Appendix D.5.3) and
  restores `\tilde{g}_{c,d} ≤ \tilde{g}_{c,d}^*` across `{t_1 ≤ 0, t_2 ≥ 0}`.

## Source & Attribution

- **Title**: *Universally Optimal Periodic Configurations in the Plane*
- **Author(s)**: Doug Hardin, Nathaniel Tenpas
- **Copyright**: Copyright © 2023 Doug Hardin, Nathaniel Tenpas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.15822 (`arXiv:2307.15822v4`); DOI: https://doi.org/10.19086/da.144978; Hardin, Doug, and Nathaniel Tenpas. 2025. Universally Optimal Periodic Configurations in the Plane. Discrete Analysis, October
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source version**: `arXiv:2307.15822v4` (`UniOpt4and6DA.tex`).
- **Verification**: All theorems and lemmas across all 27 modules are proved unconditionally under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero
  custom axioms, and zero unproved conjecture assumptions.
- **Coverage**: All compiled definitions, propositions, lemmas, theorems, and corollaries in
  `arXiv:2307.15822v4` (Sections 1–5 and Appendices A–D) are formalized on canonical Mathlib and
  TauCeti `ZLattice`, `EuclideanSpace`, `CompletelyMonotone`, `RepresentsLaplace`, and
  `MeasureTheory` carriers, including:
  - Headline theorem `Papers.arxiv_2307_15822.mainThm`: `omega4Star` is `hexLatticeA2`-universally
    optimal and `omega6Star` is `rectLatticeL`-universally optimal.
  - Base cases `omega2Star` (`rectLatticeL`-optimal) and `omega3Star` (`hexLatticeA2`-optimal),
    plus 1D `intLattice` universal optimality (`isUniversallyOptimalLattice_intLattice` and
    `isInfiniteUniversallyOptimal_intLattice`).
  - Completely monotone extensions for both `[0, ∞)`-continuous kernels
    (`isOptimalConfig_of_isContinuousCompletelyMonotoneOnIoi`) and `(0, ∞)` singular kernels on
    non-colliding configurations (`periodicEnergy_le_of_isCompletelyMonotoneOnIoi`).
  - Equivalence between periodic and infinite universal optimality (`defnequivalences`,
    `isUniversallyOptimalLattice_iff_isInfiniteUniversallyOptimal`), infinite restatements of
    `mainThm` (`isInfiniteUniversallyOptimalAmong_omega4Star` and
    `isInfiniteUniversallyOptimalAmong_omega6Star`), and the six-way `TFAE` scaling equivalence
    for the open `A₂` conjecture (`isUniversallyOptimalLattice_hexLatticeA2_equivalences`).
- **Formalization notes**: Mathematical slips in printed formulas and auxiliary lemmas of
  `UniOpt4and6DA.tex` are documented with compiling genuine-carrier counterexamples and adjusted
  formulations in `## Formalization Notes`.

## Module Map

Root entry point: [Papers/arxiv_2307_15822/](Papers/arxiv_2307_15822/)

| Module | Paper Section | Contents |
|:--- |:--- |:--- |
| `LatticesAndLP.lean` | §1, §2.1–2.2 | Periodic potentials, symmetry groups, moments, linear programming bounds |
| `PolyLPFramework.lean` | §2.3–2.5 | Jacobi-symmetrized polynomial LP bounds (`general_poly_lp_bound`, `isOptimalConfig_of_magic_interpolant`) |
| `ThetaFunction.lean` | §2.4 | Jacobi theta functions, Poisson summation, triple product, `thetaTilde` |
| `ThetaDerivatives.lean` | App. C.1, D.1 | Fourier/Gaussian derivative series, Baernstein identities, Chebyshev identities |
| `HermiteInterp.lean` | App. A | Divided differences, Hermite interpolation error formula and sign criteria |
| `ChebyshevPSD.lean` | §2.6 | Chebyshev PSD criteria and Christoffel–Darboux positivity on doubled nodes |
| `InfiniteEnergy.lean` | §1 | Infinite configurations, density, average energy, `periodictoaverage` |
| `EquivalenceOfNotions.lean` | App. B | Fisher thermodynamic limit, hard-core counterexample, `defnequivalences` |
| `ZUniversalOptimality.lean` | §2.6 | Universal optimality of `zEvenConfig m` and `intLattice` (periodic & infinite) |
| `A2Lattices.lean` | §3 | `rectLatticeL`, `hexLatticeA2`, `rotHexLattice`, duals, coset configurations |
| `SmallAFourierBounds.lean` | App. C.1 | Small-`a` Fourier coefficient bounds and truncation estimates |
| `SmallABounds.lean` | App. C.2–C.3 | Small-`a` derivative bounds and `ABCLemma` (`0 < a ≤ π²`) |
| `LargeAGaussianBounds.lean` | App. D.1 | Large-`a` Gaussian sum bounds (`basicvalues`, `basicderivs`, endpoint bounds) |
| `LargeABounds.lean` | App. D.1–D.2, D.5.1–D.5.2 | Second/third partials, `inequalitystring`, `abounds`, `necConds` |
| `A2Framework.lean` | §3 | Potentials `tildeFA2`/`tildeFL`, `evenpartials`, `pospartials`, base cases, LP bridges |
| `LinearizationLemma.lean` | §4.1.2, §5.3 | 2D Hessian test, `linearizationlemma`, `partialatechnical`, mesh checks |
| `FourPointGridBounds.lean` | App. D.3 | Mesh evaluations for 4-point `a ≥ 21` linearization |
| `FourPointSmallA.lean` | §4.1.1, App. C.2 | 4-point interpolant `g4Magic` dominance for `0 < a ≤ 21` |
| `FourPointHessian.lean` | §4.1.2, App. D.3 | 4-point Hessian determinant negativity on `[-1, 0) × [1/2, 1]` |
| `FourPointLargeA.lean` | §4.1.2, App. D.3 | 4-point dominance (`21 ≤ a`) and `isLatticeUniversallyOptimal_omega4Star` |
| `SixPointBoundary.lean` | §5.1 | 6-point left/right boundaries and strip dominance (`t₂ ≥ 1/2`, `t₂ ≤ -1/2`) |
| `SixPointSmallA.lean` | §5.2 | 6-point critical region dominance (`0 < a ≤ π²`) |
| `SixPointLinearizationGrid.lean` | App. D.5.3 | Mesh evaluations for 6-point `a ≥ 9.6` linearizations |
| `SixPointLinearizationBounds.lean` | App. D.5.3 | `g6StarPos`/`g6StarNeg` bounds and boundary checks (`has4_linearization1_upper`, `has4_linearization1_lower`, `has4_linearization2_upper`, `has4_linearization2_lower`) |
| `SixPointAnalyticRegions.lean` | App. D.5.4–D.5.6 | `concaveOn_two_pi_sqrt_div_arccos`, `concaveOn_sincArccos_Icc`, `strictAntiOn_arccos_div_sin`, `sixPtL1_pos`, `sixPtL2_pos_on_regionE` |
| `SixPointLargeA.lean` | §5.3 | `linearization1`, `t1deriv`, `gradientcomp`, `linearization2`, `logderivprop`, `omega6Star` |
| `MainResults.lean` | §1 | Completely monotone extensions, scaling/isometry invariance, `mainThm`, `A₂` equivalences |

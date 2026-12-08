# Formalization of `arXiv:2308.03455` (Folding Domain Functions)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of:

> Fabrizio Masullo, Fabio Zanolin, and Josep Bonet Avalos, *Folding Domain Functions (FDF): a Random Variable Transformation technique for the non-invertible case, with applications to RDEs*, [`arXiv:2308.03455`](https://arxiv.org/abs/2308.03455), *Communications in Nonlinear Science and Numerical Simulation*, Vol. 133, June 2024, DOI `10.1016/j.cnsns.2024.107948`.

## Source & Attribution

- **Title**: *Folding Domain Functions (FDF): a Random Variable Transformation technique for the non-invertible case, with applications to RDEs*
- **Author(s)**: Fabrizio Masullo, Fabio Zanolin, Josep Bonet Avalos
- **Copyright**: Copyright © 2023 Fabrizio Masullo, Fabio Zanolin, Josep Bonet Avalos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03455 (`arXiv:2308.03455v1`); DOI: https://doi.org/10.1016/j.cnsns.2024.107948; Communications in Nonlinear Science and Numerical Simulation
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable compiled mathematical definitions, lemmas, RVT density/CDF theorems, discrete FDF algorithm guarantees, dynamical models, and Section 3/5 worked examples from `Article_MZBA.tex` are formalized inside `namespace Papers.arxiv_2308_03455` and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms or megatheorems.

- **Verified statement discrepancies and repairs**: Two local statement discrepancies in `Article_MZBA.tex` (Section 1 lines 406–407 initial conditions for (1.10), and Section 2.1 lines 962–968 crossing step formulas missing endpoint boundary terms) are refuted by formal counterexamples (`forcedHarmonicMap_initial_cond_erratum`, `crossing_formula_left_erratum_counterexample`, `crossing_formula_right_erratum_counterexample`) and replaced by the sharp repaired formulas (`forcedHarmonicMap_initial_cond`, `IsFoldingDomainFunction.card_fdfIndexSet_crossing`, `IsFoldingDomainFunction.card_fdfIndexSet_critValMid_succ`). See [Formalization Notes](#formalization-notes).
- **Non-theorem prose, simulations, and minor presentation notes**: Section 4.1 (Monte Carlo/Octave histogram comparison), Section 5 simulation plots, and Section 6's heuristic higher-dimensional discussion carry no formal theorem claims beyond the explicit model guarantees proved in `Models.lean` and `Examples.lean`. In `Article_MZBA.tex`, we also note four minor presentation/plot inconsistencies not affecting theorem statements: (i) line 872 writes `[\alpha_j, \alpha_{j+1}]` where the preceding 1-based equation (2.2) uses `[\alpha_{j-1}, \alpha_j]`; (ii) the `Figure 3` caption (lines 2012–2018) repeats `I_{t^*_1}(y)` in place of `I_{t^*_2}(y)` and `I_{t^*_3}(y)`; (iii) `Figure 5.7` (`gCOS.jpg`) plots $x + 2\cos(6x)$ (which has 6 critical values on `[2, 4]`) whereas the Section 5(c) forced harmonic oscillator formula with $k=1, A=2, \omega=6, t=1$ defines `ex5cMap` $x \mapsto x + 2\cos(6 + x)$ (which has 3 critical values and 1 interior minimum on `[2, 4]`, as proved in `ex5c_critVal_and_endpoint_jump`); and (iv) Figure 2 includes `duffing1` (`Duffing1.png` in the source directory).

## Module Map

- [`Papers/arxiv_2308_03455/`](Papers/arxiv_2308_03455/) — Umbrella re-export module for `Papers.arxiv_2308_03455`.
- [`Defs.lean`](Papers/arxiv_2308_03455/Defs.lean) — Core FDF predicate `IsFoldingDomainFunction`, partition cells `fdfCell`, branch increments `fdfDelta`, total/cumulative variation `fdfTotalVar` / `fdfCumVar`, unfolding map `unfoldFDF` ($\hat{g}$, (2.1)), inverse `invFDF` ($\eta$), ordered critical value set $B = \{b_0 < \dots < b_\ell\}$ (`critValFinset`, `critValMin`, `critValMax`, `critValCount`, `critValSeq`), active layer set `fdfIndexSet` ($I(y)$), layer coordinates `fdfLayerCoord` ($u_j(y)$, (2.3)), local branch inverses `fdfBranchInv` ($x_j(y)$), and pushforward density `fdfOutputDensity` ($\mu_Y$, (2.4)).
- [`Unfolding.lean`](Papers/arxiv_2308_03455/Unfolding.lean) — Cell partition properties, strict monotonicity and sign alternation on cells, bridges to `Dynamics.IsLapSubdivision`, `Dynamics.IsPiecewiseMonotoneOnIcc`, and `TauCeti.IsPiecewiseC1On`, continuity/monotonicity/differentiability of `unfoldFDF` ($\hat{g}' = |g'|$), and $C^1$ regularity plus $+\infty$ inflection-node slope limit for `invFDF` ($\eta$).
- [`Fibers.lean`](Papers/arxiv_2308_03455/Fibers.lean) — Lemma 2.1 (`strictMono_or_strictAnti_of_image_Ioo_eq`), Lemma 2.2 (`fdfIndexSet_eq_of_mem_Ioo`), algorithmic criterion (2.2) (`mem_fdfIndexSet_iff_sign`), preimage recovery (2.3) (`fdfBranchInv_eq_inv_unique`), preimage cardinality `#(g⁻¹({y}) ∩ [a, b]) = #I(y)`, layer superposition telescoping sum, and repaired critical-value fiber crossing formulas (`card_fdfIndexSet_right_of_critValSeq`, `card_fdfIndexSet_left_of_critValSeq`, `card_fdfIndexSet_crossing`, `card_fdfIndexSet_critValMid_succ`).
- [`RVT.lean`](Papers/arxiv_2308_03455/RVT.lean) — Section 2.2 RVT pushforward density theorem (`map_withDensity_eq_withDensity_fdfOutputDensity`), local interval probability identity (`map_measureReal_Ioo_eq_sum_fdfBranchInv`), equivalence with the classical RVT branch sum (`fdfOutputDensity_eq_classical_rvt`), `HasPDF` and `pdf` characterizations, total mass normalization (`integral_fdfOutputDensity_eq_one`), and pointwise CDF derivative $F_Y'(y) = \mu_Y(y)$ outside $B$ (`hasDerivAt_cdf_map_fdf`).
- [`Algorithm.lean`](Papers/arxiv_2308_03455/Algorithm.lean) — Section 4.2 discrete FDF algorithm (Steps 1–5): uniform grid `fdfGrid`, discrete extremum criterion (`isDiscreteExtremumIndex`, `exists_localExtr_of_fdfGrid_extremum`), algorithmic index set `discreteIndexSet` (`discreteIndexSet_eq_fdfIndexSet`), piecewise-linear interpolant of `η` (`strictMonoOn_piecewiseLinearInterp_fdfGrid`, `piecewiseLinearInterp_eq_invFDF_of_affine`, uniform `(b - a) / N` error bound `abs_piecewiseLinearInterp_fdfGrid_sub_invFDF_le`), and discrete density estimator `discreteFDFDensity`.
- [`Models.lean`](Papers/arxiv_2308_03455/Models.lean) — Section 5 input trigonometric PDF/probability measure (`trigInputDensity`, `trigInputMeasure`), forced harmonic oscillator `forcedHarmonicMap` (Sections 1, 3, 5(c); ODE (1.9), exact initial conditions, and erratum counterexample), logistic map FDF and third-iterate bounds (`Dynamics.logisticMap`), and Duffing/pendulum energies, conservation, separatrix confinement, and analytical pendulum IVP solution `pendulumSolution`.
- [`Examples.lean`](Papers/arxiv_2308_03455/Examples.lean) — Section 2.1 crossing-formula counterexamples, Section 3 / 5(c) oscillator `ex5cMap` critical-value/jump analysis and joint RVT/CDF/`N=200` witness (`ex5c_joint_rvt_witness`), Section 1 / 5(a) logistic map `r = 3.9` period-3 & all-period existence plus 8-branch `L^[3]` FDF/`N=400` theorem, and Section 5(b) analytical Duffing IVP (`duffingSolution_ivp`, `duffing_ex5b_energy`) and pendulum IVP (`pendulum_ex5b_ivp`).

## Canonical Shared Carriers Reused

- Interval subdivisions: `Order.IsStrictIntervalSubdivision`, `Order.IsIntervalSubdivision` (`PaperLib.Order.Interval.Subdivision`)
- Piecewise monotonicity & interval dynamics: `Dynamics.IsLapSubdivision`, `Dynamics.IsPiecewiseMonotoneOnIcc` (`PaperLib.Dynamics.Interval.PiecewiseMonotone`), `Dynamics.logisticMap` (`PaperLib.Dynamics.IntervalMap.TentLogistic`), `Dynamics.CoversInterval` and period-3 Sharkovskii theorem (`PaperLib.Dynamics.IntervalMap.Sharkovskii`)
- Numerical uniform nodes & piecewise-linear interpolation: `NumericalAnalysis.uniformNode`, `NumericalAnalysis.piecewiseLinearInterp` (`PaperLib.NumericalAnalysis.TimeIntegration.SecantAdjoint`)
- Piecewise $C^1$ regularity, measure change of variables, CDFs, and elliptic/pendulum functions: `TauCeti.IsPiecewiseC1On`, `TauCeti.MeasureTheory.map_withDensity_abs_deriv_mul`, `MeasureTheory.Measure.cdf_map`, `Real.pendulumAngle`, `Real.pendulumPeriod`, `TauCeti.Real.{jacobiCn,jacobiSn,jacobiDn,legendreK}` (`TauCeti.*`), `MeasureTheory.HasPDF`, `ProbabilityTheory.cdf` (`Mathlib.*`)

## Formalization Notes

Formalization target: Fabrizio Masullo, Fabio Zanolin, and Josep Bonet Avalos, *Folding Domain Functions (FDF): a Random Variable Transformation technique for the non-invertible case, with applications to RDEs*, `arXiv:2308.03455v1` (submitted 2023-08-07; published in *Communications in Nonlinear Science and Numerical Simulation*, Vol. 133, June 2024, DOI `10.1016/j.cnsns.2024.107948`), compiled TeX source `Article_MZBA.tex`.

### 1. Missing boundary terms in Section 2.1 crossing step formulas (`Article_MZBA.tex:962-968`)

- **Compiled statement (`Article_MZBA.tex:959-968`)**: For an ordered critical value $b_i \in B$ ($0 < i < \ell$ in 0-based Lean indexing, corresponding to $1 < i < \ell$ in the paper's 1-based indexing), the paper writes the left-to-right and right-to-left crossing formulas for the active branch index count $\#I(c_i)$ as:
  - Lines 962–963:
    $$\#I(c_{i+1}) = \#I(c_i) + 2\#\mathscr{C}_m^i - 2\#\mathscr{C}_M^i - \#\mathscr{E}_M^i$$
  - Lines 967–968:
    $$\#I(c_i) = \#I(c_{i+1}) - 2\#\mathscr{C}_m^i + 2\#\mathscr{C}_M^i - \#\mathscr{E}_m^i$$
- **Discrepancy**: Line 963 omits the boundary minimum contribution $+\#\mathscr{E}_m^i$, and line 968 omits the boundary maximum contribution $+\#\mathscr{E}_M^i$. Immediately below (lines 973 and 995), the paper states and proves both exact one-sided fiber formulas including the endpoint sets:
  $$\#I(y) = \#g^{-1}(\{b_i\}) + \#\mathscr{C}_m^i - \#\mathscr{C}_M^i - \#\mathscr{E}_M^i \quad (y \in (b_i, b_{i+1})),$$
  $$\#I(y) = \#g^{-1}(\{b_i\}) - \#\mathscr{C}_m^i + \#\mathscr{C}_M^i - \#\mathscr{E}_m^i \quad (y \in (b_{i-1}, b_i)).$$
  Subtracting these two exact formulas gives the complete symmetric crossing identity:
  $$\#I(c_{i+1}) = \#I(c_i) + 2\#\mathscr{C}_m^i - 2\#\mathscr{C}_M^i + \#\mathscr{E}_m^i - \#\mathscr{E}_M^i.$$
- **Formal counterexamples and repair (standard Lean axioms)**:
  - [`Papers.arxiv_2308_03455.crossing_formula_left_erratum_counterexample`](Papers/arxiv_2308_03455/Examples.lean): on $[0, 3]$ with subdivision `![0, 1, 3]` and $g(x) = (x - 1)^2$, the interior critical value $b_1 = 1 = g(0) = g(2)$ has $\#\mathscr{E}_M^1 = 1$, $\#\mathscr{E}_m^1 = \#\mathscr{C}_m^1 = \#\mathscr{C}_M^1 = 0$, $\#I(c_0) = 2$, and $\#I(c_1) = 1$; thus lines 967–968 assert $2 = 1$, while the repaired formula holds.
  - [`Papers.arxiv_2308_03455.crossing_formula_right_erratum_counterexample`](Papers/arxiv_2308_03455/Examples.lean): on $[0, 3]$ with subdivision `![0, 1, 3]` and $g(x) = -(x - 1)^2$, the interior critical value $b_1 = -1 = g(0) = g(2)$ has $\#\mathscr{E}_m^1 = 1$, $\#\mathscr{E}_M^1 = \#\mathscr{C}_m^1 = \#\mathscr{C}_M^1 = 0$, $\#I(c_0) = 1$, and $\#I(c_1) = 2$; thus lines 962–963 assert $2 = 1$, while the repaired formula holds.
  - Repaired general theorems in [`Fibers.lean`](Papers/arxiv_2308_03455/Fibers.lean): `IsFoldingDomainFunction.card_fdfIndexSet_right_of_critValSeq` (line 973), `IsFoldingDomainFunction.card_fdfIndexSet_left_of_critValSeq` (line 995), `IsFoldingDomainFunction.card_fdfIndexSet_crossing`, and `IsFoldingDomainFunction.card_fdfIndexSet_critValMid_succ`.

### 2. Initial conditions for the forced harmonic oscillator solution (1.10) (`Article_MZBA.tex:396-408`)

- **Compiled statement (`Article_MZBA.tex:396-408`)**: After stating the ODE $\frac{1}{\omega^2} y''(t) + y(t) = k\phi$ (1.9) and the family of solutions $\varphi(\phi, t) = k\phi + A\cos(\omega t + \phi)$ (1.10), lines 406–407 state:
  *"In addition, we further assume the following initial conditions $y(0) = k\phi + A,\quad y'(0) = 0$."*
- **Discrepancy**: Evaluating (1.10) at $t = 0$ gives
  $$\varphi(\phi, 0) = k\phi + A\cos\phi, \qquad \partial_t\varphi(\phi, 0) = -A\omega\sin\phi,$$
  whereas the stated initial values $y(0) = k\phi + A$, $y'(0) = 0$ instead pick out the solution $k\phi + A\cos(\omega t)$ (whose cosine phase does not depend on $\phi$). Later sections (equation (3.1) in Section 3 and the forced harmonic oscillator example in Section 5(c)) consistently use $\varphi(\phi, t) = k\phi + A\cos(\omega t + \phi)$.
- **Formal counterexample and exact initial conditions (standard Lean axioms)**:
  - [`Papers.arxiv_2308_03455.forcedHarmonicMap_solves_ode`](Papers/arxiv_2308_03455/Models.lean) proves that `forcedHarmonicMap k A ω · ϕ` solves (1.9).
  - [`Papers.arxiv_2308_03455.forcedHarmonicMap_initial_cond`](Papers/arxiv_2308_03455/Models.lean) establishes the exact initial values at $t = 0$.
  - [`Papers.arxiv_2308_03455.forcedHarmonicMap_initial_cond_erratum`](Papers/arxiv_2308_03455/Models.lean) proves that whenever $A \neq 0$ and $\omega \neq 0$, at $\phi = \pi / 2$ one has `forcedHarmonicMap k A ω 0 (π / 2) ≠ k * (π / 2) + A` and `deriv (fun s ↦ forcedHarmonicMap k A ω s (π / 2)) 0 ≠ 0`.

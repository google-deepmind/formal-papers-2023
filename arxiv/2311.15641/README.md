# Formalization of `arXiv:2311.15641v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Manh Tuan Hoang, *"A generalized nonstandard finite difference method for a class of autonomous dynamical systems and its applications"*, `arXiv:2311.15641v1` (`Hoang-BookChapter_Finalform.tex`).

## Formalization Notes

All items below concern compiled mathematical claims in Manh Tuan Hoang, *"A generalized nonstandard finite difference method for a class of autonomous dynamical systems and its applications"*, `arXiv:2311.15641v1` (`Hoang-BookChapter_Finalform.tex`). Each item is backed by a compiling counterexample satisfying all standing assumptions of the paper together with a proved sharp formulation.

### 1. Pole location of the exact GCL denominator $\phi_E(\Delta t)$ when $b_1 < m$

- **Source location**: Remark following Theorem 3.10, `Hoang-BookChapter_Finalform.tex`, line 662 (`arXiv:2311.15641v1`).
- **Source statement**: For $\phi^*(\Delta t) = (1 - e^{-b_1 \Delta t}) / b_1$ and $\phi_E(\Delta t) = \phi^*(\Delta t) / (1 - m \phi^*(\Delta t))$, the remark states that when $b_1 < m$, $\phi_E$ is defined only when $\Delta t \neq -\ln(m - b_1) / b_1$.
- **Note**: Solving the denominator equation $1 - m \phi^*(\Delta t) = 0$ yields $1 - (m / b_1)(1 - e^{-b_1 \Delta t}) = 0$, i.e., $e^{-b_1 \Delta t} = (m - b_1) / m$, so the unique pole is
  $$\Delta t_0 = \frac{\ln\bigl(m / (m - b_1)\bigr)}{b_1} > 0,$$
  rather than $-\ln(m - b_1) / b_1$ (missing the factor $m$ inside the logarithm). In particular, when $b_1 = 1$ and $m = 3$, the stated formula $-\ln(m - b_1)/b_1 = -\ln 2 < 0$ is negative and is not a pole, whereas $\Delta t_0 = \ln(3/2) > 0$ makes $1 - m \phi^*(\Delta t_0) = 0$.
- **Counterexample & proved repair** (`Papers/arxiv_2311_15641/Conservation.lean`):
  - `Papers.arxiv_2311_15641.phiE_remark_pole_counterexample`: exhibits the 1D affine-linear ODE $f(y) = 1 - y$ (satisfying `ContDiff ℝ ⊤`, `SatisfiesConditionC1`, `SatisfiesConditionC2`, and `SatisfiesGCL f 1 1`) with $m = 3 > b_1 = 1$, showing $0 < \Delta t_0 := \ln(3/2)$, $-\ln(3 - 1) < 0$, $\Delta t_0 \neq -\ln(3 - 1)$, and $1 - m \phi^*(\Delta t_0) = 0$.
  - `Papers.arxiv_2311_15641.phiE_pole_iff`: proves for all $0 < b_1 < m$ and $\Delta t : \mathbb{R}$ that $1 - m \phi^*(\Delta t) = 0 \iff \Delta t = \ln(m / (m - b_1)) / b_1$, and `Papers.arxiv_2311_15641.nsfd_preservesGCLAt_phiE` states GCL preservation away from the true pole $1 - m \phi^*(\Delta t) \neq 0$.

### 2. Sufficiency of $\mathcal{R}_0 \neq 1$ for Condition `(C2)` in the Gumel–Moghadas vaccination model

- **Source location**: Section 4, Example 4.3, `Hoang-BookChapter_Finalform.tex`, lines 1256–1259 (`arXiv:2311.15641v1`).
- **Source statement**: For the Gumel–Moghadas vaccination system `\eqref{eq:8}` with positive parameters $(\Pi, c, \beta_1, \beta_2, \xi, \alpha^*, \mu)$, the text states that Condition `(C2)` (finiteness and hyperbolicity of all equilibria) holds whenever the basic reproduction number satisfies $\mathcal{R}_0 \neq 1$.
- **Note**: While $\mathcal{R}_0 \neq 1$ characterizes hyperbolicity of the disease-free equilibrium $E^0$, the prophylactic vaccination model can admit a backward saddle-node bifurcation for $\mathcal{R}_0 < 1$ when $c \beta_2 > \mu$ (cf. Gumel and Moghadas, 2003), producing a non-hyperbolic endemic equilibrium in $\mathbb{R}^3_+$. For example, at $(\Pi, c, \beta_1, \beta_2, \xi, \alpha^*, \mu) = (4/3, 1, 40, 2, 3, 143/4, 1/4)$, all parameters are positive and $\mathcal{R}_0 = 256 / 351 \neq 1$, yet $u_{\mathrm{ce}} = (1, 4, 1/3) \in \mathbb{R}^3_+$ is a strictly positive equilibrium with singular Jacobian ($\det J(u_{\mathrm{ce}}) = 0$), so $u_{\mathrm{ce}}$ is non-hyperbolic and Condition `(C2)` fails both on $\mathbb{R}^3_+$ and globally.
- **Counterexample & proved repair** (`Papers/arxiv_2311_15641/VaccinationExample.lean`):
  - `Papers.arxiv_2311_15641.vaccination_c2_counterexample`: verifies $\mathcal{R}_0 = 256 / 351 \neq 1$, strict positivity of $u_{\mathrm{ce}} = (1, 4, 1/3)$, equilibrium membership in $\mathbb{R}^3_+$, $\det J(u_{\mathrm{ce}}) = 0$, $\neg \mathrm{IsHyperbolicEquilibrium}$, $\neg \mathrm{SatisfiesConditionC2On}$ on $\mathbb{R}^3_+$, and $\neg \mathrm{SatisfiesConditionC2}$.
  - `Papers.arxiv_2311_15641.vaccinationDFE_isHyperbolic_iff`: proves the exact equivalence between $\mathcal{R}_0 \neq 1$ and hyperbolicity of $E^0$.
  - `Papers.arxiv_2311_15641.vaccinationVec_satisfiesConditionC2On_of_le_mu`: proves that $c \beta_2 \leq \mu$ and $\mathcal{R}_0 < 1$ suffice for uniqueness of $E^0$ in $\mathbb{R}^3_+$ and `SatisfiesConditionC2On` on $\mathbb{R}^3_+$ (which holds for the benchmark parameters of Example 4.3).

### 3. Positivity failure at the rounded threshold $m = 0.98$ in Example 4.3

- **Source location**: Section 4, Example 4.3, `Hoang-BookChapter_Finalform.tex`, lines 1276 and 1296 (`arXiv:2311.15641v1`).
- **Source statement**: For the benchmark parameters $(\Pi, c, \beta_1, \beta_2, \xi, \alpha^*, \mu) = (700, 8, 10^{-4}, 10^{-6}, 0.95, 0.95, 0.03)$, lines 1276 and 1296 report $m_P = \max\{c\beta_1 + \xi + \mu, c\beta_2 + \mu, \alpha^* + \mu\} = 0.98$ and $m \geq \max\{m_P, m_S, m_{\mathrm{GCL}}\} = 0.98$.
- **Note**: Substituting the exact parameter values gives
  $$c\beta_1 + \xi + \mu = 8 \cdot 10^{-4} + 0.95 + 0.03 = \frac{613}{625} = 0.9808 > 0.98,$$
  whereas $c\beta_2 + \mu = 0.030008$ and $\alpha^* + \mu = 0.98$, so the exact positivity threshold is $m_P = 613/625 = 0.9808$. Rounding down to $m = 0.98 = 98/100$ violates positivity preservation on $\mathbb{R}^3_+$: with $\varphi(\Delta t) = \Delta t$, initial point $y_0 = (2000000, 0, 1) \in \mathbb{R}^3_+$, and step size $\Delta t = 30000$, the susceptible component after one NSFD step is $-971500 / 29401 < 0$.
- **Counterexample & proved repair** (`Papers/arxiv_2311_15641/VaccinationExample.lean`):
  - `Papers.arxiv_2311_15641.vaccTest_m_098_not_preservesPositivity`: proves $y_0 \in \mathbb{R}^3_+$, first-step susceptible value $-971500 / 29401 < 0$, and $\neg \mathrm{PreservesPositivity}(\mathrm{nsfdStep}\ \mathrm{vaccTestVec}\ (98/100)\ \mathrm{id})$.
  - `Papers.arxiv_2311_15641.vaccTest_mP`, `Papers.arxiv_2311_15641.vaccTest_threshold_max`, `Papers.arxiv_2311_15641.vaccTest_nsfd_dynamic_consistency`, and `Papers.arxiv_2311_15641.vaccTest_nonstandardEuler_dynamic_consistency`: establish the exact threshold $613/625 = 0.9808$, simultaneous NSFD dynamic consistency for all $m \geq 613/625$, and nonstandard Euler dynamic consistency for all $\tau > 625/613$ (in particular $\tau = 51/50 = 1.02$).

## Source & Attribution

- **Title**: *A generalized nonstandard finite difference method for a class of autonomous dynamical systems and its applications*
- **Author(s)**: Manh Tuan Hoang
- **Copyright**: Copyright © 2023 Manh Tuan Hoang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15641 (`arXiv:2311.15641v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every proof in `Papers.arxiv_2311_15641` and its supporting `PaperLib` prerequisites uses **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`s and no custom `axiom` declarations.

The formalization covers all mathematical definitions, stability and invariance preliminaries, theorems, lemmas, corollaries, analytical remarks, and benchmark dynamical-system examples (Examples 4.1–4.3) in `Hoang-BookChapter_Finalform.tex`, including first-order consistency and global finite-horizon convergence, unconditional positivity, local asymptotic stability, and conservation-law preservation for the generalized NSFD and nonstandard Euler schemes, as well as instability, positivity loss, and spurious fixed points for the standard Euler and explicit trapezoidal RK2 schemes. Floating-point error tables (`tabl1`, `tabl2`) and graphical phase-portrait plots (`Fig:1`–`Fig:5`) are outside the formal scope, and three verified statement discrepancies in the source preprint are documented with compiling counterexamples and proved repairs in `## Formalization Notes`.

## Module Map

### Supporting Reusable Prerequisites (`PaperLib`)

- `PaperLib/Analysis/ODE/IndirectLyapunov.lean`: Hyperbolic equilibrium compatibility (`ODE.IsHyperbolicEquilibrium`), Euclidean matrix-Jacobian indirect Lyapunov specializations, and the Horváth–Smith nonnegative-orthant positive invariance theorem (`ODE.isPositivelyInvariant_nonnegOrthant_of_conditionC1_locallyLipschitz`).
- `PaperLib/Dynamics/Hyperbolic/DiscreteStability.lean`: Discrete-time local attraction (`Dynamics.IsDiscreteLocallyAttracting`), Schur stability (`ContinuousLinearMap.IsSchurStable`), discrete hyperbolicity (`ContinuousLinearMap.IsDiscreteHyperbolic`, `Matrix.IsDiscreteHyperbolic`, `Dynamics.IsDiscreteHyperbolicFixedPt`), and the finite-dimensional discrete indirect Lyapunov theorem (combining Stein quadratic exponential decay for Schur-stable linearizations with characteristic-polynomial, `C¹`/`C²`, and Euclidean matrix-Jacobian unstable specializations built on `PaperLib.Dynamics.DifferenceEquation.LinearInstability`).

### Paper Formalization (`Papers/arxiv_2311_15641/`)

- `Papers/arxiv_2311_15641/`: Entry-point module re-exporting all seven paper modules.
- `Papers/arxiv_2311_15641/Defs.lean`: Autonomous ODE and discrete-time carriers on `EuclideanSpace ℝ (Fin n)`, Conditions `(C1)` and `(C2)` (`SatisfiesConditionC1`, `SatisfiesConditionC2`, `SatisfiesConditionC2On`), Jacobian matrices (`jacobianMatrix`), eigenvalue sets (`eigenvalueSet`), indirect Lyapunov and orthant-invariance theorems, and conservation laws (`SatisfiesDCL`, `SatisfiesGCL`, `SatisfiesSCL`).
- `Papers/arxiv_2311_15641/Positivity.lean`: Denominator functions (`IsPositiveDenominator`, `IsAsymptoticDenominator`, `expDenominator`), implicit/explicit generalized NSFD step (`IsNSFDStep`, `nsfdStep`), denominator renormalization (`renormDenominator`), first-order consistency (`nsfdStep_consistent_first_order`), global first-order finite-horizon convergence (`nsfdStep_convergent_order_one`, `nonstandardEulerStep_convergent_order_one`), positivity threshold `m_P`, and nonstandard Euler positivity threshold `φ_P`.
- `Papers/arxiv_2311_15641/Stability.lean`: Equilibrium preservation (`discreteEquilibriumSet_nsfdStep`), linearized spectral correspondence (`mem_eigenvalueSet_nsfd_iff`), local asymptotic stability preservation (`PreservesLASOn`, `PreservesLAS`, thresholds `m_S(Ω)` and `m_S`), and nonstandard Euler LAS threshold `φ_S`.
- `Papers/arxiv_2311_15641/Conservation.lean`: DCL, GCL, and SCL preservation (`nsfd_preservesDCL`, `nsfd_preservesGCL_of_ge_mGCL`, `nsfd_preservesGCLAt_phiE`, `nsfd_preservesSCL`), exact denominator `phiE` asymptotic and pole characterizations (with `phiE_remark_pole_counterexample`), unified dynamic consistency (`nsfd_dynamic_consistency`, `nsfd_simultaneous_dynamic_consistencyOn`), and independence witnesses (`positivity_las_conservation_independent`).
- `Papers/arxiv_2311_15641/SingleSpeciesExample.lean`: Cooke single-species population model (`singleSpeciesVec`, `IsCookeBirthRate`), birth-rate families `(B1)–(B3)`, affine-linear `B₃` GCL specialization, `a = d = 1, b = 12` benchmark thresholds (`m_P = 1`, `m_S = ln 12 / 2`), NSFD and nonstandard Euler consistency, standard Euler instability at `Δt = 1`, and explicit trapezoidal RK2 instability and spurious fixed point (`cookeTestVec_rk2_pathology`).
- `Papers/arxiv_2311_15641/PredatorPreyExample.lean`: Beddington–DeAngelis predator-prey system (`predatorPreyVec`), Conditions `(C1)–(C2)`, `A = 6, D = 5, E = 7` coexistence spectrum (`-5 / 84 ± i √4175 / 84`), NSFD dynamic consistency (`m ≥ 5`), nonstandard Euler dynamic consistency (`τ > 5`), and standard Euler instability for `Δt > 1 / 5`.
- `Papers/arxiv_2311_15641/VaccinationExample.lean`: Gumel–Moghadas vaccination model (`vaccinationVec`), disease-free spectrum and hyperbolicity characterization (`ℛ₀ ≠ 1`), sharp Condition `(C2)` on `ℝ³₊` when `c β₂ ≤ μ` and `ℛ₀ < 1`, backward saddle-node counterexample (`vaccination_c2_counterexample`), benchmark thresholds (`m_P = 613 / 625 = 0.9808`), `m = 0.98` positivity counterexample (`vaccTest_m_098_not_preservesPositivity`), standard Euler instability and single-step negativity at `Δt = 5 / 2` (`vaccTest_standardEuler_pathology`), and simultaneous NSFD and nonstandard Euler dynamic consistency.
- `## Formalization Notes`: Formal statement discrepancies and compiling counterexamples.

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using:

```bash
lake build PaperLib.Analysis.ODE.IndirectLyapunov PaperLib.Dynamics.Hyperbolic.DiscreteStability
lake exe runLinter --no-build PaperLib.Analysis.ODE.IndirectLyapunov PaperLib.Dynamics.Hyperbolic.DiscreteStability
lake exe module-system 'Papers.arxiv_2311_15641' PaperLib.Analysis.ODE.IndirectLyapunov PaperLib.Dynamics.Hyperbolic.DiscreteStability
lake exe axioms --module 'Papers.arxiv_2311_15641'
```

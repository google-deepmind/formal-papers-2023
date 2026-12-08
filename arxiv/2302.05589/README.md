# Lagrangian Formalism and Noether-Type Theorems for Second-Order Delay ODEs (`arXiv:2302.05589v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Lagrangian formalism and Noether-type theorems for second-order delay ODEs*
- **Author(s)**: Vladimir A. Dorodnitsyn, Roman V. Kozlov, Sergey V. Meleshko
- **Copyright**: Copyright © 2023 Vladimir A. Dorodnitsyn, Roman V. Kozlov, Sergey V. Meleshko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05589 (`arXiv:2302.05589v1`); DOI: https://doi.org/10.1088/1751-8121/ace5f6; IOP Mathematics (Nonlinearity / Inverse Problems)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Overview

All compiled definitions, variational identities, invariance criteria, first-integral theorems,
and Section 8 delay-oscillator and nonlinear DODE examples in Vladimir A. Dorodnitsyn, Roman V.
Kozlov, and Sergey V. Meleshko, *Lagrangian formalism and Noether-type theorems for second-order
delay ODEs* (`arXiv:2302.05589v1`, `main.tex`, DOI
`10.1088/1751-8121/ace5f6`), are formalized in Lean 4 under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2302_05589`, bridged to
`PointVectorField 1`, `totalDeriv1`, `totalDeriv2`, and `IsStrictNoetherPointSymmetryOn` from
`PaperLib.Geometry.Manifold.JetBundle.OdeSymmetry`.

Six localized printed formula discrepancies in `main.tex`
(`arXiv:2302.05589v1`) are refuted on smooth intended-domain witnesses and proved in sharp
repaired form alongside all downstream results; see `## Formalization Notes` below.

## Formalization Notes

1. **Horizontal variational operator (`\label{operator_variational_t}`, `main.tex:734–740`, `arXiv:2302.05589v1`)**:
   - *Printed formula*: `δ/δt = ∂/∂t + D(u̇ ∂/∂u̇) + S₊(∂/∂t⁻ + D(u̇ ∂/∂u̇⁻)) - D`, where `S₊` shifts all arguments (`main.tex:708`). Shifting `u̇` under `S₊` produces `D(u̇⁺ ∂L⁺/∂u̇)` rather than `D(u̇ ∂L⁺/∂u̇)` from `\label{Horizont}` (`main.tex:722–730`).
   - *Disproof*: `Papers.arxiv_2302_05589.exists_horizOperatorPrinted_ne_horizCurve` proves that for `L(t, t⁻, u, u⁻, u̇, u̇⁻) = u̇ u̇⁻`, `τ = 1`, `u(t) = t²`, and `t = 0`, `horizOperatorPrinted L 1 u 0 ≠ horizCurve L 1 u 0` (`8 ≠ 4`; exact difference in `Papers.arxiv_2302_05589.horizOperatorPrinted_sub_horizCurve`).
   - *Sharp repair*: Replacing `u̇` by `u̇⁻` inside `S₊` (`Papers.arxiv_2302_05589.horizOperatorRepaired`) yields `Papers.arxiv_2302_05589.horizOperatorRepaired_eq_horizCurve`, agreeing identically with `horizCurve` for all `C²` Lagrangians and curves, and all downstream variational and Noether theorems hold.

2. **Difference first integral of `u''⁺ = u''⁻` (`main.tex:972–985`, `arXiv:2302.05589v1`)**:
   - *Printed formula*: For the DODE `u''⁺ = u''⁻` (`main.tex:975`), `main.tex:983` states that `J = u'' - u''⁻` is a difference first integral (`(S₊ - 1) J = 0` on solutions).
   - *Disproof*: `Papers.arxiv_2302_05589.exists_example61_printedDiffIntegral_not_differenceFirstIntegral` exhibits the smooth solution `u(t) = cos t` at delay `τ = π`, which satisfies `u''⁺ = u''⁻` everywhere yet `(S₊ - 1)(u'' - u''⁻)(0) = 4 ≠ 0`.
   - *Sharp repair*: `Papers.arxiv_2302_05589.example61_repairedDiffIntegral` proves that `J_repaired = u'' + u''⁻` satisfies `(S₊ - 1) J_repaired = 0` on every solution of `u''⁺ = u''⁻` (with non-constant witness `Papers.arxiv_2302_05589.example61_repairedDiffIntegral_nonconst`), while proving `(S₊ + 1)(u'' - u''⁻) = 0` and `(S_{2τ,+} - 1)(u'' - u''⁻) = 0`.

3. **Sign in the second special Noether theorem (`\label{b1}`, `main.tex:1212–1217`, `arXiv:2302.05589v1`)**:
   - *Printed formula*: For `η = 0`, `\label{b1}` prints the conserved integral as `D̄[ξ L + u̇ ξ (∂L/∂u̇ + ∂L⁺/∂u̇)] = 0` (with `+ u̇ ξ`), opposite in sign to `(η - u̇ ξ)(∂L/∂u̇ + ∂L⁺/∂u̇)` in `\label{differC}` (`main.tex:1080–1085`).
   - *Disproof*: `Papers.arxiv_2302_05589.exists_secondSpecialNoetherPrinted_not_conserved` shows that for `L = u u⁻ - u̇ u̇⁻`, `X = ∂_t`, `τ = π`, and `u(t) = cos t`, all standing invariance, horizontal extremal (`horizCurve = 0`), and difference-relation hypotheses hold everywhere, yet `deriv (secondSpecialNoetherPrinted X L π cos) (π / 4) = 4 ≠ 0`.
   - *Sharp repair & sign convention note*: `Papers.arxiv_2302_05589.noether_temporal_horiz_at` and `Papers.arxiv_2302_05589.noether_temporal_horiz` prove conservation of `ξ L - u̇ ξ (∂L/∂u̇ + ∂L⁺/∂u̇)` (constant `-1` on the witness above, matching the sign used in Section 8.3 at `main.tex:1471`). Additionally, in Section 7 Consequence 2 (`main.tex:1135–1139`), an action change `X(L) + L D(ξ) = (S₊ - 1) B = -(1 - S₊) B` enters `(1 - S₊) delayDiffTerm` as `(1 - S₊)(delayDiffTerm + B)` (`Papers.arxiv_2302_05589.noether_diff_divergence_invariance_at`), corresponding to adding `+ B` rather than `- B` (which corresponds to `(1 - S₊) B`).

4. **Integration-constant relation in Linear Oscillator 1 (`\label{relait}`, `main.tex:1367`, `arXiv:2302.05589v1`)**:
   - *Printed formula*: Substituting `u = α sin t + β cos t` into `u cos τ + u⁻ = A sin t + B cos t` yields `2 α cos τ + β sin τ = A` and prints `2 β cos τ + α sin τ = B` at `main.tex:1367`.
   - *Disproof*: `Papers.arxiv_2302_05589.exists_oscSol_linOsc1_printed_relait_counterexample` sets `α = 1`, `β = 0`, `τ = π / 2`, `t = 0`: `u` solves the Elsgolts equation everywhere, yet the left-hand side evaluates to `-1` while the printed right-hand expression evaluates to `+1`.
   - *Sharp repair*: `Papers.arxiv_2302_05589.oscSol_linOsc1_solution_and_repaired_constants` proves `A = 2 α cos τ + β sin τ` and `B = 2 β cos τ - α sin τ` (matching `\label{relait2}` at `main.tex:1612`).

5. **Local extremal equation and difference integral in Nonlinear Oscillator 2 (`main.tex:1503, 1508`, `arXiv:2302.05589v1`)**:
   - *Printed formulas*: For `L = u u⁻ - u̇ u̇⁻` and `X₁ + X₃ = ∂_t + cos t ∂_u`, `main.tex:1503` prints `sin t (u̇⁺ + u̇⁻) + cos t (u⁻ + u⁺) = 0` as the local extremal equation, and `main.tex:1508` prints `u cos t⁻ + u̇ sin t⁻ + u⁺ cos t - u̇⁺ sin t = 0` as the difference condition from Theorem `\ref{thm_D3}`.
   - *Disproofs*: `Papers.arxiv_2302_05589.exists_nonlinearOsc2_printedExtremal_false` proves that `u(t) = cos t` at `τ = π` satisfies the full second-order local extremal equation everywhere (`horizCurve + cos t · elsgoltsCurve = 0`), while the printed expression at `main.tex:1503` evaluates to `-2 ≠ 0` at `t = 0`. Similarly, `Papers.arxiv_2302_05589.exists_nonlinearOsc2_printedDiffIntegral_false` proves that on `u = cos`, `τ = π`, the difference-term residual `(1 - S₊) delayDiffTerm` vanishes identically, while the printed left-hand side of `main.tex:1508` evaluates to `-2 ≠ 0` at `t = 0`.
   - *Sharp repairs*: `Papers.arxiv_2302_05589.localExtremalCurve_transPlusCosGen_coupledOscLag` derives the exact second-order local extremal equation, `Papers.arxiv_2302_05589.delayDiffTerm_sub_shift_transPlusCosGen_coupledOscLag` derives the exact difference relation `u cos t⁻ + u̇ sin t⁻ = u⁺ cos t + u̇⁺ sin t`, and `Papers.arxiv_2302_05589.nonlinearOsc2_unconditional_first_integral` and `Papers.arxiv_2302_05589.nonlinearOsc2_conditional_first_integral` establish both the unconditional and Bessel-Hagen conditional differential first integrals.

6. **Rational-velocity nonlinear DODE (`\label{dif4}`, `main.tex:1658–1715`, `arXiv:2302.05589v1`)**:
   For `L = (u - u⁻)² / (u̇ u̇⁻)`:
   - *Case 2 (`X₂ = u ∂_u`, `main.tex:1658–1667`)*: `\label{dif4}` prints `u̇²` instead of `u̇` in the denominator of the first term `u⁻ 2(u - u⁻) / (u̇² u̇⁻) + ...`, and `\label{inte4}` omits the factor `u` from `-u · (I₁ + I₂)`. Disproved in `Papers.arxiv_2302_05589.rationalDode_case2_flux_denom_ne` (`u(s) = 2 s`, `τ = 1`, `t = 0`: `-1 ≠ 0`) and `Papers.arxiv_2302_05589.exists_rationalDode_case2_printed_false` (`u(s) = exp s`, `τ = 1`: `u · rationalMomMag` is constant while `deriv (rationalMomMag Real.exp 1) 0 ≠ 0`); repaired in `Papers.arxiv_2302_05589.rationalDode_case2_stateScale`.
   - *Case 3 (`X₃ = u² ∂_u`, `main.tex:1680–1684`)*: `\label{dif5}` omits factors of `2` and mismatches velocities relative to `2 u u⁻ (u - u⁻) / (u̇ u̇⁻) = 2 u⁺ u (u⁺ - u) / (u̇⁺ u̇)`. Disproved in `Papers.arxiv_2302_05589.exists_rationalDode_case3_printedDiff_false` (`u(s) = s⁻¹`, `τ = 1`, `t = 2`: `elsgoltsCurve = 0`, `(1 - S₊) delayDiffTerm = 0`, and `D̄(u² rationalMomMag) = 0` on `(1, ∞)`, while the two printed sides evaluate to `1 ≠ 1/2`); repaired in `Papers.arxiv_2302_05589.rationalDode_case3_quadState`.
   - *Case 4 (`X₄ = ∂_t`, `main.tex:1709–1715`)*: Both equations omit the exponent `²` on `(u⁺ - u)` in the second numerator, printing `(u⁺ - u) / (u̇ u̇⁺)` instead of `(u⁺ - u)² / (u̇ u̇⁺)`. Disproved in `Papers.arxiv_2302_05589.exists_rationalDode_case4_printed_false` (`u = exp`, `τ = 1`: `horizCurve = 0` everywhere and the repaired Noether integral is constant, while the printed integral has derivative `-(1 - exp(-1)) ≠ 0` at `t = 0`); repaired in `Papers.arxiv_2302_05589.rationalDode_case4_paramTrans`.

## Module Map

- [Papers/arxiv_2302_05589/](Papers/arxiv_2302_05589/): Public umbrella importing all ten leaf modules below.
- [DelayJets.lean](Papers/arxiv_2302_05589/DelayJets.lean): Planar point vector fields, first and second prolongations, Lie brackets, second-order two-delay DODEs, method-of-steps reduction on `[t_n, t_{n+1}]`, and `PointVectorField 1` bridges (Sections 1–2).
- [DelayOperators.lean](Papers/arxiv_2302_05589/DelayOperators.lean): Delay 1-jet calculus, symmetric three-point 1-jets, shift operators `S₊, S₋`, delay-uniformity characterizations, symmetry criteria, Hermite cubic jet realizability, and curve/jet variational and Noether operators (Section 2).
- [LagrangianInvariance.lean](Papers/arxiv_2302_05589/LagrangianInvariance.lean): One-parameter Lie point flows, action reparametrization pullback, group-parameter Lie derivative, bidirectional delay Lagrangian invariance criteria, and the `τ = 0` classical Noether bridge (Section 3).
- [VariationalEquations.lean](Papers/arxiv_2302_05589/VariationalEquations.lean): Orbital first variation, Lagrange-Green integration by parts, fundamental lemma of the calculus of variations, local extremal equation, Elsgolts and horizontal equations, and Note 1 disproof/repair (Section 4).
- [TriJetCommutator.lean](Papers/arxiv_2302_05589/TriJetCommutator.lean): Three-point prolonged generator actions `prolongTriJet1`/`prolongTriJet2`, middle-slot Euler-Lagrange operator `triMidEulerLagrange`, two-step sum `triLagSum`, and the general three-point variational commutator identity (Section 5).
- [ElsgoltsInvariance.lean](Papers/arxiv_2302_05589/ElsgoltsInvariance.lean): Specialization of the three-point commutator to `X(L) + L D(ξ)`, Elsgolts commutator identity `\label{lemma2}`, and necessary and sufficient invariance criteria `\label{th:1}`/`\label{theorem12}` with `PointVectorField 1` bridges (Section 5).
- [ElsgoltsBenchmark.lean](Papers/arxiv_2302_05589/ElsgoltsBenchmark.lean): Four-dimensional delay-preserving Lie algebra `L_{4.13}`, commutator table, differential invariants `(I₁, I₂, I₃)`, invariance of the Elsgolts equation of `L(I₁, I₂)`, non-invariance under `X₃ = t ∂_t`, and the `u(t) = exp t` witness (Section 5).
- [NoetherTheorems.lean](Papers/arxiv_2302_05589/NoetherTheorems.lean): Differential and difference first integrals, variable-delay chain rule, Noether-type operator identity `\label{lem_D3}`, delay Noether theorem `\label{thm_D3}`, Bessel-Hagen and exact-divergence extensions, vertical and horizontal specializations, and Notes 2–3 disproofs/repairs (Sections 6–7).
- [LinearOscillators.lean](Papers/arxiv_2302_05589/LinearOscillators.lean): Linear delay oscillators 1 and 2, alternative unconditional divergence integrals, higher-frequency mode family `sin((2k+1)π t / (2τ))`, and Note 4 disproof/repair (Section 8.1, 8.2, 8.5).
- [NonlinearExamples.lean](Papers/arxiv_2302_05589/NonlinearExamples.lean): Nonlinear oscillators 1 and 2, rational-velocity nonlinear DODE `(u - u⁻)² / (u̇ u̇⁻)`, and Notes 5–6 disproofs/repairs (Section 8.3, 8.4, 8.6).

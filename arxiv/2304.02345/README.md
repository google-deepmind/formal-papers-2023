# Sharp Fourier Extension for Functions with Localized Support on the Circle (`arXiv:2304.02345`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Lars Becker, *"Sharp Fourier extension for functions with localized support on the circle"* (`arXiv:2304.02345`, DOI `10.4171/rmi/1532`, *Revista Matemática Iberoamericana*, published 2024-11-07), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

In `main.tex` (`arXiv:2304.02345`, DOI `10.4171/rmi/1532`), all theorem, lemma, and corollary statements hold as written. Inside Section 5 (proofs of Lemma 9 / `\label{AsymptoticsRho}`, Lemma 13 / `\label{Auxilliary2}`, and Lemma 14 / `\label{auxilliary3}`), five intermediate proof estimates have minor discrepancies that do not affect the truth of any lemma statement:

1. **Logarithmic remainder in the `r = 1 - ε` case of Lemma 9 (`main.tex`, Section 5, line 596)**:
   - *Source estimate*: For `0 < ε ≤ 1 / 10`, the proof of Lemma 9 writes `|(1 / 2) log (4 - ε) - log (2 - 2 ε)| ≤ ε / 2`.
   - *Discrepancy*: Expanding `(1 / 2) log (4 - ε) - log (2 - 2 ε) = (1 / 2) log ((4 - ε) / (2 - 2 ε)^2)` gives derivative `7 / 8 > 1 / 2` at `ε = 0`, and at `ε = 1 / 10` the difference equals `(1 / 2) log (65 / 54) ≥ 11 / 130 > 1 / 20 = ε / 2`.
   - *Lean counterexample & sharp amended statement*: `Papers.arxiv_2304_02345.erratum1_counterexample` and `Papers.arxiv_2304_02345.erratum1_repaired` (in `Papers/arxiv_2304_02345/ErrataCounterexamples.lean`), proving `|(1 / 2) log (4 - ε) - log (2 - 2 ε)| ≤ ε` for all `0 < ε ≤ 1 / 10` (used in `Papers.arxiv_2304_02345.asymptotics_rhoFormula`).

2. **Upper bound on `b` in the `r = 1 - ε` case of Lemma 9 (`main.tex`, Section 5, line 600)**:
   - *Source estimate*: For `b = (4 - ε) ε / (2 - 2 ε)` and `0 < ε ≤ 1 / 10`, the proof of Lemma 9 states `b ≤ (19 / 9) ε`.
   - *Discrepancy*: At `ε = 1 / 10`, `b = (39 / 10) (1 / 10) / (18 / 10) = 13 / 60 > 19 / 90 = (19 / 9) (1 / 10)`.
   - *Lean counterexample & sharp amended statement*: `Papers.arxiv_2304_02345.erratum2_counterexample` and `Papers.arxiv_2304_02345.erratum2_repaired` (in `Papers/arxiv_2304_02345/ErrataCounterexamples.lean`), proving `b ≤ (13 / 6) ε` for all `0 < ε ≤ 1 / 10` (together with `log (1 + 1 / b) ≤ -1 / 2 - log ε` in `Papers.arxiv_2304_02345.asymptotics_rhoFormula_lt_one`).

3. **Substitution parameter `b` in the `r = 1 + ε` case of Lemma 9 (`main.tex`, Section 5, line 625)**:
   - *Source estimate*: After changing variables `u = 1 - ((4 - ε^2) / (4 (1 + ε))) (1 + v)` in `ρ(1 + ε)` (and reflecting `v ↦ -v`), the proof of Lemma 9 writes the third factor under the square root with `b = 8 ε / (4 - ε^2)`.
   - *Discrepancy*: Direct substitution gives `1 + u = ((4 - ε^2) / (4 (1 + ε))) (2 (4 + ε) ε / (4 - ε^2) + 1 - v)`, so the exact parameter is `b = 2 (4 + ε) ε / (4 - ε^2) ≠ 8 ε / (4 - ε^2)` for `0 < ε ≤ 1 / 10`.
   - *Lean counterexample & sharp amended statement*: `Papers.arxiv_2304_02345.erratum3_counterexample` and `Papers.arxiv_2304_02345.erratum3_repaired` (in `Papers/arxiv_2304_02345/ErrataCounterexamples.lean`), together with `Papers.arxiv_2304_02345.asymptotics_rhoFormula_gt_one`, which tracks the resulting `log (1 - ε^2 / 4) - (1 / 2) log (1 + ε / 4)` shift in the main term and confirms Lemma 9 (`Papers.arxiv_2304_02345.asymptotics_rhoFormula`).

4. **Angular case-split threshold and `Q_6` display in Lemma 13 (`main.tex`, Section 5, lines 716–720 and 754)**:
   - *Source estimate*: In the proof of Lemma 13, lines 716–720 deduce `|α - π / 6| < 1 / 5` or `|α + π / 6| < 1 / 5` whenever `|√3 sin α - cos α| < 1 / 2` or `|√3 sin α + cos α| < 1 / 2` (and line 754 writes `31 cos^2(α)` in place of `31 cos^4(α)` from Table 1 when bounding `|Q_6|`).
   - *Discrepancy*: Since `√3 sin α - cos α = 2 sin(α - π / 6)` and `arcsin(1 / 4) > 11 / 50 > 1 / 5`, at `α = π / 6 + 11 / 50` one has `|√3 sin α - cos α| = 2 sin(11 / 50) < 11 / 25 < 1 / 2` while `|α - π / 6| = 11 / 50 > 1 / 5` and `|α + π / 6| = π / 3 + 11 / 50 > 1 / 5`. With the homogeneous degree-4 term `31 cos^4(α)` from Table 1, the maximum of `|Q_6|` is `31 / 2 < 17` rather than `5125 / 312 < 17`.
   - *Lean counterexample & sharp amended statement*: `Papers.arxiv_2304_02345.erratum4_counterexample` and `Papers.arxiv_2304_02345.erratum4_repaired` (in `Papers/arxiv_2304_02345/ErrataCounterexamples.lean`), together with `Papers.arxiv_2304_02345.abs_trigQ_le`, `Papers.arxiv_2304_02345.trigQ_three`, and `Papers.arxiv_2304_02345.abs_trigQ_three_le` (in `Papers/arxiv_2304_02345/TaylorWeight.lean`), establishing `|trigQ k α| ≤ 30 k^2 2^k` for all `1 ≤ k` and `|trigQ 3 α| ≤ 17`.

5. **Intermediate quadratic bound on `|x^2 - 1|` in Lemma 14 (`main.tex`, Section 5, line 795)**:
   - *Source estimate*: Setting `x = √a(c_4 + θ(s, α))`, the proof of Lemma 14 states on line 795 that Lemma 13 implies `|x - 1| ≤ |x^2 - 1| ≤ 2 s^2` for `0 ≤ s ≤ 1 / 20`.
   - *Discrepancy*: Because `x^2 - 1 = s^2 (3 sin^2 α - cos^2 α) (1 + ψ(s, α))` and `3 sin^2(π / 2) - cos^2(π / 2) = 3`, at `s = 1 / 20` and `α = π / 2` one has `|x^2 - 1| > 3 (99 / 100) (1 / 20)^2 > 2 (1 / 20)^2`.
   - *Lean counterexample & sharp amended statement*: `Papers.arxiv_2304_02345.erratum5_counterexample` and `Papers.arxiv_2304_02345.erratum5_repaired` (in `Papers/arxiv_2304_02345/ErrataCounterexamples.lean`), proving `|a(c_4 + θ(s, α)) - 1| ≤ (303 / 100) s^2` for all `0 ≤ s ≤ 1 / 20` and confirming the exact stated bound `-180 s^4 log s + 71 s^4` of Lemma 14 (`Papers.arxiv_2304_02345.auxilliary3` in `Papers/arxiv_2304_02345/TermIEstimate.lean`).

## Source & Attribution

- **Title**: *Sharp Fourier extension for functions with localized support on the circle*
- **Author(s)**: Lars Becker
- **Copyright**: Copyright © 2024 Lars Becker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02345 (`arXiv:2304.02345v1`); DOI: https://doi.org/10.4171/rmi/1532; *Revista Matemática Iberoamericana*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all formalizable mathematical statements and proofs of `arXiv:2304.02345` under standard Lean axioms:

- **Conjecture 1 (`Papers.arxiv_2304_02345.BeckerConjecture`)**: formalization of the Carneiro–Foschi–Oliveira e Silva–Thiele (2017) quadratic-form positivity conjecture on the subspace `V` of all antipodal functions in `L²((S¹)³, ℝ)`.
- **Main Theorem (`Theorem 2`, `Papers.arxiv_2304_02345.main_theorem_one_twentieth`, `main_theorem_of_le`, `main_theorem_add_const`)**: for `ε = 1 / 20` (and every `ε ≤ 1 / 20`), the quadratic form `Q(f)` is positive semi-definite on the subspace `V_ε` of antipodal functions in `L²((0, 2π)³)` supported in the `π ℤ³`-periodized `ε`-cylinder around `ℝ (1, 1, 1)`, as well as on `V_ε ⊕ ⟨1⟩`, together with an explicit non-trivial smooth-bump witness (`nonempty_nontrivial_subspaceVeps`).
- **Main Corollary (`Corollary 3`, `Papers.arxiv_2304_02345.main_corollary_bounded`, `main_corollary_of_le`, `main_corollary`, `main_corollary_interval`)**: for `ε' = √(3 / 8) * (1 / 20) = √6 / 80`, every nonzero `g ∈ L²(0, 2π)` supported in `(-ε', ε') + π ℤ` (or any translate `I + π ℤ` of an interval `I` of length `2 ε'`) satisfies the sharp `L²(S¹) → L⁶(ℝ²)` Tomas–Stein Fourier extension inequality `Φ(g) ≤ Φ(1)`, including a self-contained localized proof of Step 5 (`localized_step5_ineq`) via the 8-sign octant average bound (`radialKernelWeight_octant_avg_le`) and constant-1 integral lower bound (`integral_radialKernelWeight_ge`).
- **Remark on numerical constants (`Section 6`)**: the non-rigorous numerical discussion in Section 6 (which suggests `ε ≈ 0.104` and `ε' ≈ 0.063` without stating a theorem) and heuristic stationary-phase remarks on Fourier coefficients are not formalized; all 14 numbered lemmas, theorems, and corollaries and Conjecture 1 are formalized completely.

## Section-to-Module Map

- **`Papers/arxiv_2304_02345/Defs.lean`** (`Sections 1, 3.2, 4`): circle parametrization `circlePoint`, three-point sum `sumThree`, trigonometric weight `weightA`, zero-sum hyperplane `H` and polar parametrization `polarTheta`, lattice `Λ`, ball centers `c₁, c₂, c₃, c₄`, cyclic rotation `cyclicShift3`, cylindrical neighborhood `diagCylinder`, `periodicCylinder`, `IsAntipodal3`, `IsLocalized3`, circle Fourier extension `circleExtension`, and `L² → L⁶` functional `extensionRatio`.
- **`Papers/arxiv_2304_02345/JensenTrig.lean`** (`Section 5`): convexity/Jensen-type trigonometric bounds (`auxilliary4`).
- **`Papers/arxiv_2304_02345/TaylorWeight.lean`** (`Section 5`): power-series expansion and uniform bounds for `a(c₄ + θ) - 1` and its radial derivative (`Auxilliary2`).
- **`Papers/arxiv_2304_02345/AsymptoticsRho.lean`** (`Section 5`): explicit radial three-fold convolution density `ρ(r)`, elliptic-type integral estimates (`Auxilliary1`, `auxilliary5`, `auxilliary6`), and logarithmic asymptotics near `r = 1` (`AsymptoticsRho`).
- **`Papers/arxiv_2304_02345/ErrataCounterexamples.lean`** (`Section 5`): Lean counterexamples and sharp amended bounds for five intermediate numerical/algebraic proof estimates in Section 5 (see `## Formalization Notes`).
- **`Papers/arxiv_2304_02345/ConvolutionKernel.lean`** (`Sections 3.1, 3.3, 5`): coarea/Jacobian formula for the three-fold pushforward `T` (`triplePushforward`), exact derivation of `ρ = σ * σ * σ`, and Plancherel/Parseval identities.
- **`Papers/arxiv_2304_02345/FundamentalDomain.lean`** (`Section 3.2`): parallelogram fundamental domain `C` in `H` and prism fundamental domain `P` for `ℝ³ / (2π ℤ)³` (`FundamentalDomain`), four-ball decomposition, and polar integration.
- **`Papers/arxiv_2304_02345/TermIEstimate.lean`** (`Sections 4, 5`): asymptotic expansion near `c₄` (`auxilliary3`) and multiplier lower bound `m(θ) ≥ 30 ‖θ‖²` (`lem I est`).
- **`Papers/arxiv_2304_02345/TermIIEstimate.lean`** (`Section 5`): fiberwise radial-inverse coarea formula and off-diagonal bilinear estimate (`lem II est`).
- **`Papers/arxiv_2304_02345/OrthogonalDecomp.lean`** (`Section 3.1`): Fourier-mode orthogonal decomposition `V_ε = ⊕_{d ∈ ℤ} (V_ε ∩ X_d)`.
- **`Papers/arxiv_2304_02345/SesquilinearForm.lean`** (`Sections 1, 3.1`): radial kernel weight `radialKernelWeight`, explicit integral form `sesquilinearBInt`, `CubeL2`, periodic extension `extPeriod`, and `sesquilinearBLp`.
- **`Papers/arxiv_2304_02345/SesquilinearB.lean`** (`Sections 1, 3.1`): continuity and sesquilinearity of `sesquilinearBLp`, global extensions `sesquilinearB` and `quadraticQ`, and Conjecture 1 (`BeckerConjecture`).
- **`Papers/arxiv_2304_02345/RotationSymmetry.lean`** (`Sections 1, 3.1`): pushforward radial-multiplier identity, constant-function kernel `Q(1) = 0`, planar rotations `rot2D`, and simultaneous diagonal rotation invariance `B(R_t u, R_t v) = B(u, v)`.
- **`Papers/arxiv_2304_02345/FiberDisintegration.lean`** (`Section 3.2`): oscillatory phase `λ_d`, normalized `C`-fiber pushforward `fiberPushforwardC`, planar polar integration, and `C`-fiber disintegration for `X_d`.
- **`Papers/arxiv_2304_02345/DimReduction.lean`** (`Sections 3.2–3.3`): radial `12π`-reduction on `X_d`, 6D-to-4D dimension reduction onto `C` with oscillatory phase `λ_d` (`lem dimred`), and `B(f, f) ≥ 12π (I - II)`.
- **`Papers/arxiv_2304_02345/FourBallBounds.lean`** (`Sections 3.3, 4`): four-ball decomposition `I = I₁ + I₂ + I₃ + I₄` and integrated lower bound `termI_four_balls_ge_thirty` (`lem I est`).
- **`Papers/arxiv_2304_02345/ReducedLemma.lean`** (`Sections 3.3, 5`): combined `4 × 4` ball decomposition (`termII_off_center_le`, `lem II est`) and positive semi-definiteness of the reduced form for `ε ≤ 1 / 20` (`reduced_lemma`, `ReducedLemma`).
- **`Papers/arxiv_2304_02345/MainTheorem.lean`** (`Sections 1, 3`): assembly of Theorem 2 (`main_theorem_one_twentieth`, `main_theorem_of_le`, `main_theorem_add_const`) and non-triviality witness (`nonempty_nontrivial_subspaceVeps`).
- **`Papers/arxiv_2304_02345/AntipodalSymmetrization.lean`** (`Section 2`): antipodal symmetrization `g_#`, `L²` norm preservation, `L²(ℝ²)` integrability of `ρ(‖x‖)`, and complex three-fold pushforward identity.
- **`Papers/arxiv_2304_02345/PlancherelSymmetrization.lean`** (`Section 2`): `‖E g‖_{L⁶(ℝ²)}⁶ = (2π)² ‖T(g^{⊗ 3})‖_{L²(ℝ²)}²` and `‖T(g^{⊗ 3})‖_{L²(ℝ²)} ≤ ‖T(g_#^{⊗ 3})‖_{L²(ℝ²)}` (Steps 1–2 of Corollary 3).
- **`Papers/arxiv_2304_02345/CircleHelmholtz.lean`** (`Section 2`): real cosine representation `E u`, partial derivatives, Helmholtz equation `Δ(E u) = -E u`, and 1D tent-cutoff integration by parts.
- **`Papers/arxiv_2304_02345/CircleFourierPlancherel.lean`** (`Section 2`): Bochner–Plancherel identity `∫ ‖x‖² (T(u^{⊗ 3})(x))² dx = (2π)^{-2} 9 ∫ (E u(ξ))⁴ |∇(E u(ξ))|² dξ`.
- **`Papers/arxiv_2304_02345/FoschiIdentity.lean`** (`Section 2`): Carneiro–Foschi–Oliveira e Silva–Thiele identity `5 ∫ (E u)⁴ |∇(E u)|² = ∫ (E u)⁶` and evaluation of `Q(u^{⊗ 3})` (Steps 3–4 of Corollary 3).
- **`Papers/arxiv_2304_02345/OctantKernelBounds.lean`** (`Section 2`): localization radius `ε' = √(3 / 8) ε` and 8-sign octant average bound `≤ 761 / 100` on `[-ε', ε']³` (`radialKernelWeight_octant_avg_le`).
- **`Papers/arxiv_2304_02345/ConstantOneIntegral.lean`** (`Section 2`): lower bound `≥ 78 / 10` on the normalized constant-1 kernel integral (`integral_radialKernelWeight_ge`).
- **`Papers/arxiv_2304_02345/LocalizedStep5.lean`** (`Section 2`): localized Step 5 inequality (`localized_step5_ineq`).
- **`Papers/arxiv_2304_02345/MainCorollary.lean`** (`Sections 1, 2`): full assembly of Corollary 3 (`main_corollary_bounded_pow_six`, `main_corollary_bounded`, `main_corollary_of_le_pow_six`, `main_corollary_of_le`, `main_corollary`, `main_corollary_interval`, `extensionRatio_const_eq`).
- **`Papers/arxiv_2304_02345/`**: umbrella module exporting all declarations in `Papers.arxiv_2304_02345`.

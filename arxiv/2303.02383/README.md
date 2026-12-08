# Formalization of `arXiv:2303.02383v1`: Dissipative Localised Structures for the Complex Discrete Ginzburg–Landau Equation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled text of `DGL_Solitons_V27_ARXIV.tex` (`arXiv:2303.02383v1`). For each item, a compiling counterexample under the paper's standing assumptions is formalized in [`ALCounterexamples.lean`](Papers/arxiv_2303_02383/ALCounterexamples.lean) (Items 1–2) or [`Counterexamples.lean`](Papers/arxiv_2303_02383/Counterexamples.lean) (Items 3–8), alongside the amended statement proved in the main development.

1. **Proposition `\ref{thlocDNLSAL}` (1), Eq. `\eqref{ALbound2}` (L175–178) — uniform `C_κ` bound for focusing AL (`κ < 0`)**
   - **Preprint statement**: Claims `‖ψ(t)‖_{l^2}^2 ≤ C_κ ‖ψ^0‖_{l^2}^2` for all `t ≥ 0` with a constant `C_κ > 0` depending only on `κ`.
   - **Note**: On `ℓ²(ℤ, ℂ)`, the conserved modified power `P_{AL}(ψ) = ∑_n ln(1 + |κ| |ψ_n|^2)` grows at rate `|κ| ‖ψ^0‖_{l^2}^2`, giving the sharp exponential a priori bound `‖ψ(t)‖_{l^2}^2 ≤ (exp(|κ| ‖ψ^0‖_{l^2}^2) - 1) / |κ|`. No constant `C_κ` independent of `‖ψ^0‖` can hold across arbitrarily large initial amplitudes.
   - **Formalization & counterexample**: Proved sharp bound in `al_norm_sq_le_of_nonpos` / `al_global_wellPosedness_nonpos` (`WellPosedness.lean`); disproof for every `κ < 0` and every `C > 0` via a rescaled 3-site cubic-AL blow-up profile in `errata_ALbound2_disproof` (`ALCounterexamples.lean`).

2. **Proposition `\ref{thlocDNLSAL}` (2), Eqs. `\eqref{ged}` and `\eqref{ALbound3}` (L180–189) — missing square in `‖ψ^0‖_∞ < 1/κ` and dependence of `C'_κ` (`κ > 0`)**
   - **Preprint statement**: Assumes `‖ψ^0‖_∞ < 1/κ` and `P_{AL}(0) < ∞`, and concludes `‖ψ(t)‖_{l^2}^2 ≤ C'_κ ‖ψ^0‖_{l^2}^2` with `C'_κ` depending only on `κ`.
   - **Note**: Positivity `1 - κ |ψ^0_n|^2 > 0` requires `κ |ψ^0_n|^2 < 1`, i.e., `‖ψ^0‖_∞^2 < 1/κ` (rather than `‖ψ^0‖_∞ < 1/κ`); when `0 < κ < 1`, literal `‖ψ^0‖_∞ < 1/κ` permits amplitudes `|ψ^0_0| ∈ (1/√κ, 1/κ)` with `1 - κ |ψ^0_0|^2 < 0`. Moreover, even when `1 - κ |ψ^0_n|^2 > 0` holds at every site (and `‖ψ^0‖_{l^2}^2 < 1/κ`, `|P_{AL}(0)| < ∞`), no constant `C'_κ` depending solely on `κ` satisfies `‖ψ(t)‖_{l^2}^2 ≤ C'_κ ‖ψ^0‖_{l^2}^2` uniformly across initial data: as `max_n κ |ψ^0_n|^2 → 1^-`, a single near-critical site disperses over time and drives `‖ψ(t)‖_{l^2}^2 / ‖ψ^0‖_{l^2}^2` arbitrarily large. Under the amended hypothesis `sup_n κ |ψ^0_n|^2 ≤ c < 1` (equivalently `∀ n, ‖ψ^0_n‖^2 < 1/κ` for `ψ^0 ∈ ℓ²`), the sharp bound is `‖ψ(t)‖_{l^2}^2 ≤ (-P_{AL}(0))/κ ≤ (1 - c)^{-1} ‖ψ^0‖_{l^2}^2`.
   - **Formalization & counterexample**: Amended theorems `al_norm_sq_le_of_pos`, `al_global_wellPosedness_pos`, and `al_global_wellPosedness_pos_of_pointwise` (`WellPosedness.lean`); disproofs `errata_ged_positivity_disproof` and `errata_ALbound3_disproof` (`ALCounterexamples.lean`).

3. **Eq. `\eqref{equi}` (L438) — missing lattice-spacing `h` factors in weighted `l^p` norm equivalence**
   - **Preprint statement**: States `‖U‖_{l^q} ≤ ‖U‖_{l^p} ≤ N^{(q-p)/(qp)} ‖U‖_{l^q}` for `1 ≤ p ≤ q < ∞` alongside the `h`-weighted norm definitions `(h ∑ |U_n|^p)^{1/p}` (L429–433).
   - **Note**: With general lattice spacing `h > 0`, homogeneity yields `‖U‖_{l^q} ≤ h^{(p-q)/(pq)} ‖U‖_{l^p}` and `‖U‖_{l^p} ≤ (h N)^{(q-p)/(pq)} ‖U‖_{l^q}` (reducing to `\eqref{equi}` when `h = 1`; on the Dirichlet lattice, the interior cardinality is `N - 1`).
   - **Formalization & counterexample**: Sharp inequalities `periodicLpNorm_le_of_le`, `periodicLpNorm_mono_right`, `dirichletLpNorm_le_of_le`, and `dirichletLpNorm_mono_right_sharp` (`FiniteLattice.lean`); explicit `h = 1/4` and `h = 4` counterexamples in `errata_equi_lower_disproof` and `errata_equi_upper_disproof` (`Counterexamples.lean`).

4. **Theorem `\ref{FAP}` Case 1, Eqs. `\eqref{est1}` and `\eqref{feq3}` (L498–499, L531–532) — missing `h` factor in spatially averaged `χ(t)`**
   - **Preprint statement**: Using `χ(t) = (h / N) ∑ |u_n(t)|^2`, states `χ̇ ≤ 2 ε_1 χ - 2 ε_3 χ^2` and `limsup_{t → ∞} χ(t) ≤ ε_1 / ε_3`.
   - **Note**: Since the cubic term in `\eqref{feq1}` carries `h / N`, Cauchy–Schwarz yields `χ̇ ≤ 2 ε_1 χ - 2 (ε_3 / h) χ^2` and `limsup_{t → ∞} χ(t) ≤ h ε_1 / ε_3` (matching `\eqref{est1}` when `h = 1`, or for the spacing-normalized average `χ_avg(t) = (1 / N) ∑ |u_n(t)|^2`).
   - **Formalization & counterexample**: Both `fap_case1_periodic` (for `periodicChiAvg`) and `fap_case1_periodic_chiH` (with exact `ε_3 / h` scaling) proved in `FiniteLatticeAsymptotics.lean`; counterexample `N = 2, h = 2, ε_1 = ε_2 = ε_3 = 1, u^0 ≡ 1` in `errata_est1_disproof` (`Counterexamples.lean`).

5. **Theorem `\ref{FAP}` Case 2, Eq. `\eqref{est2}` (L504) — sign discrepancy in denominator term**
   - **Preprint statement**: Writes `χ(t) ≤ [e^{2 \tilde{ε}_1 t} / χ(0) + (ε_3 / \tilde{ε}_1)(1 - e^{2 \tilde{ε}_1 t})]^{-1}`.
   - **Note**: Because `1 - e^{2 \tilde{ε}_1 t} < 0` for `t > 0`, the second term has the opposite sign and causes the denominator to turn negative for large `t`. Integrating `u̇ ≥ 2 \tilde{ε}_1 u + 2 ε_3` gives `+(ε_3 / \tilde{ε}_1)(e^{2 \tilde{ε}_1 t} - 1)`.
   - **Formalization & counterexample**: Amended theorems `fap_case2_periodic`, `fap_case2_periodic_chiH`, and `fap_case2_dirichlet` (`FiniteLatticeAsymptotics.lean`); counterexample at `N = 1, h = 1, \tilde{ε}_1 = ε_2 = ε_3 = 1, u^0 ≡ 2, t = 1` in `errata_est2_disproof` (`Counterexamples.lean`).

6. **Theorem `\ref{FAP}` Case 3, Eqs. `\eqref{estim3}`, `\eqref{estim3a}`, and `\eqref{enes2}` (L507–514, L578–580) — threshold `> ε_1^{crit}`, spatial-average normalization `χ(0)`, and missing factor `1/2` at critical `ε_1`**
   - **Preprint statement**: States finite-time collapse for all `u^0 ∈ l^2` whenever `ε_1 ≥ 4 ε_2 - \tilde{ε}_3 ‖u^0‖^2`, and at `ε_1 = 4 ε_2` (or `ε_1 = 0` in `\eqref{enes2}`) gives `T_max ≤ 1 / (\tilde{ε}_3 ‖u^0‖_{l^2}^2)`.
   - **Discrepancies**:
     1. *Spatial average vs. `‖u^0‖^2`*: In the proof (L554–558), replacing the fourth-power sum by `‖u‖_{l^2}^4 / N` introduces a factor `1 / N` on `\tilde{ε}_3`, so the threshold is `ε_1 > 4 ε_2 - \tilde{ε}_3 χ_avg(0)` (for `h = 1`, `χ_avg(0) = ‖u^0‖_{l^2}^2 / N`). Using unaveraged `‖u^0‖_{l^2}^2` fails for both the threshold and the upper bound `\eqref{estim3}` when `N > 1`.
     2. *Strict inequality and nonzero initial data*: Blow-up requires `u^0 ≠ 0` and strict inequality `ε_1 > 4 ε_2 - \tilde{ε}_3 χ_avg(0)` (when equality holds, `T^* = ∞` and bounded/periodic solutions can exist globally).
     3. *Factor of `2` in `\eqref{estim3a}` and `\eqref{enes2}`*: Integrating `Ṗ ≥ 2 \tilde{ε}_3 P^2` (or `χ̇ ≥ 2 \tilde{ε}_3 χ^2`) yields `T_max ≤ 1 / (2 \tilde{ε}_3 χ_avg(0))`, rather than `1 / (\tilde{ε}_3 ‖u^0‖_{l^2}^2)`.
   - **Formalization & counterexamples**: Amended theorems `fap_case3_periodic`, `fap_case3_dirichlet`, `enes_blowup_periodic`, `enes_blowup_dirichlet` (`FiniteLatticeAsymptotics.lean`); explicit `ZMod 4` alternating-mode and constant-mode counterexamples `errata_estim3_l2_vs_chi_disproof`, `errata_estim3_boundary_equality_disproof`, `errata_estim3_upper_l2_disproof`, `errata_estim3a_factor_disproof`, and `errata_enes2_factor_disproof` (`Counterexamples.lean`).

7. **Plane-wave background analysis, Eqs. `\eqref{ans2}`, `\eqref{ans3}`–`\eqref{ans5}`, and `\eqref{ans9}` (L606–626, L662)**
   - **Preprint statements**: Writes `i Φ̇ = i ε_1 Φ + Λ Φ - (i ε_3 - κ)|Φ|^2 Φ` with `Λ = 4(i ε_2 - 1) sin^2(\tilde{k}/2)` (L606–608), states the polar reduction `φ̇ = ε_1 φ - ε_3 φ^3` for all modes `k` and `ε_2` via `Φ(t) = e^{i Λ t} b(t)` (L612–626, with `θ̇ = \hat{φ}^2` in L621), and writes `T_max = 1 / (\tilde{ε}_3 \hat{φ}_0^2)` for `ε_1 = 0` (L662).
   - **Discrepancies**:
     1. In `\eqref{eq:scaledGLEN}`, substituting `\eqref{ans1}` produces `+Λ Φ` on the left or `-Λ Φ` with `Λ = -4(i ε_2 - 1) sin^2(π k / N)` on the right (`i Φ̇ = i ε_1 Φ - Λ Φ ...`, equivalently `Φ̇ = ε_1 Φ - i Λ Φ - (ε_3 + i κ)|Φ|^2 Φ` where `k̃ h / 2 = π k / N`), and eliminating `+Λ Φ` uses `b(t) = e^{i Λ t} Φ(t)` (`Φ(t) = e^{-i Λ t} b(t)`).
     2. When `ε_2 ≠ 0` and `sin(π k / N) ≠ 0`, `i Λ` has nonzero real part `-4 ε_2 sin^2(π k / N)`, so `e^{i Λ t}` is not unimodular and `φ = |Φ|` satisfies `φ̇ = (ε_1 - 4 ε_2 sin^2(π k / N)) φ - ε_3 φ^3` rather than `\eqref{ans4}` (which holds when `k = 0` or `ε_2 = 0`, where `|b(t)| = |Φ(t)|` and `b(t)` satisfies `\eqref{ans3}`). Moreover, for `b(t) = \hat{φ}(t) e^{i θ(t)}` in `\eqref{ans3}` (or `Φ` at `k = 0`), the phase ODE is `θ̇ = -κ \hat{φ}^2` rather than `θ̇ = \hat{φ}^2` (L621, valid only at `κ = -1`), while for `Φ(t) = φ(t) e^{i θ(t)}` directly at `ε_2 = 0` it is `θ̇ = -4 sin^2(π k / N) - κ φ^2`.
     3. At `ε_1 = 0`, integrating `(φ^2)' = 2 \tilde{ε}_3 φ^4` gives `T_max = 1 / (2 \tilde{ε}_3 \hat{φ}_0^2)` rather than `1 / (\tilde{ε}_3 \hat{φ}_0^2)`.
   - **Formalization & counterexamples**: Exact `planeWaveLambda`, `planeWaveAnsatz_hasDerivAt_iff`, `planeWave_reduced_hasDerivAt_iff`, `polar_planeWave_hasDerivAt`, `polar_planeWave_hasDerivAt_zero_mode`, `polar_planeWaveReduced_hasDerivAt`, and `backgroundAmpSq_tendsto_atTop` (`PlaneWaveBackground.lean`); disproofs `errata_ans2_sign_disproof`, `errata_polar_dissipation_disproof`, `errata_polar_phase_disproof`, and `errata_ans9_factor_disproof` (`Counterexamples.lean`).

8. **Analytical AL soliton parameters, Eqs. `\eqref{eq:dark-soliton}` (L688–689) and `\eqref{eq:one-soliton}` (L725)**
   - **Preprint statements**: States `ω = -2 cos α cosh β` for the bright soliton `\eqref{eq:one-soliton}`, and `ω = cos α sech β`, `c = -β^{-1} sin α tanh β` for the dark soliton `\eqref{eq:dark-soliton}` (while L711 prints `c = (2/β) sin α tanh β`).
   - **Note**: Because `\eqref{eq:AL}` contains the on-site `+2 ψ_n` term from the discrete Laplacian `-(ψ_{n+1} + ψ_{n-1} - 2 ψ_n)`, substituting `\eqref{eq:one-soliton}` requires `ω = 2 - 2 cos α cosh β`, and substituting `\eqref{eq:dark-soliton}` requires `ω = 2 - 2 cos α sech^2 β` and `c = 2 β^{-1} sin α tanh β` (for general `κ ≠ 0`, amplitudes also include the factor `1 / √|κ|`).
   - **Formalization & counterexamples**: Exact verified solitons `alBrightSoliton_isGlobalALSol` and `alDarkSoliton_hasDerivAt` (`Solitons.lean`); disproofs `errata_bright_omega_disproof` and `errata_dark_omega_speed_disproof` (`Counterexamples.lean`).

## Source & Attribution

- **Title**: *Dissipative localised structures for the complex Discrete Ginzburg-Landau equation*
- **Author(s)**: Dirk Hennig, Nikos I. Karachalios, Jesús Cuevas-Maraver
- **Copyright**: Copyright © 2023 Dirk Hennig, Nikos I. Karachalios, Jesús Cuevas-Maraver (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02383 (`arXiv:2303.02383v1`); DOI: https://doi.org/10.1007/s00332-023-09904-2; arXiv nlin.PS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory contains a Lean 4 formalization of all analytical definitions, well-posedness results, finite-time closeness estimates, finite-lattice asymptotic bounds, plane-wave background reductions, and exact discrete soliton waveforms from `arXiv:2303.02383v1` (`DGL_Solitons_V27_ARXIV.tex`, compiled through line 933).

All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms and zero `sorry`. All declarations live inside `namespace Papers.arxiv_2303_02383`.

- **Formalized analytical content**:
  - **Section 1 & Section 2** (Equations, Well-Posedness, and Closeness): `ℓ^r(ℤ, ℂ) ↪ ℓ^s(ℤ, ℂ)` embeddings (`\eqref{eq:embeddings}`), scaled/unscaled DGL, DNLS, and AL lattice vector fields (`\eqref{eq:GLE}`–`\eqref{eq:scaledGLEN}`), local well-posedness and `C^1` continuous dependence for DGL (`Proposition \ref{thloc}`), conserved quantities and global well-posedness for DNLS and AL (`Proposition \ref{thlocDNLSAL}`), finite-time `O(ε)` DGL–DNLS closeness and inviscid limit (`Theorem \ref{Theorem:scaledcloseness}`), an unconditional proof on `ℓ²(ℤ, ℂ)` of the `O(ε³)` DNLS–AL closeness result (`Theorem \ref{Lemma:closeness}`, cited from `[DNJ2022]` in the preprint), DGL–AL transitivity (`Theorem \ref{Theorem:scaledclosenessAL}`), and equal-initial-data persistence (`Corollary \ref{JQ}`).
  - **Section 3.1** (Finite-Lattice Approximations and Plane-Wave Background): periodic (`ZMod N → ℂ`) and Dirichlet (`DirichletLattice N`) finite lattices, sharp `l^p` norm equivalence (`\eqref{equi}`), global saturation, decay, and finite-time blow-up horizon bounds (`Theorem \ref{FAP}`, Cases 1–3, and `\eqref{enes1}`–`\eqref{enes2}`), and the plane-wave background ODE reduction and asymptotic/blow-up formulas (`\eqref{ans1}`–`\eqref{ans9}`, `\eqref{sen1}`).
  - **Section 3.2** (Analytical AL Solitons): exact discrete bright soliton (`\eqref{eq:one-soliton}`) in `ℓ²(ℤ, ℂ)` with `O(√β)` norm bound and small-`ε` DGL–AL closeness witness (`Corollary \ref{JQ}` for `β = ε²`), exact discrete dark soliton (`\eqref{eq:dark-soliton}`), and exact discrete Peregrine soliton (`\eqref{prw_exact}`).
  - **Statement discrepancies & repairs**: See `## Formalization Notes`, [`ALCounterexamples.lean`](Papers/arxiv_2303_02383/ALCounterexamples.lean) (Items 1–2), and [`Counterexamples.lean`](Papers/arxiv_2303_02383/Counterexamples.lean) (Items 3–8) for compiling counterexamples to literal typos/missing hypotheses in the preprint and references to the amended theorems.
- **Empirical / numerical figures (not formalized as theorems)**: Figures 1–10 and Section 3.2's Dormand–Prince ODE integration diagnostics and log-log error fits are empirical numerical experiments reported in the paper rather than mathematical theorems.

## Module Map

| File | Scope |
|:--- |:--- |
| [`Papers/arxiv_2303_02383/`](Papers/arxiv_2303_02383/) | Top-level umbrella importing all modules below |
| [`Equations.lean`](Papers/arxiv_2303_02383/Equations.lean) | `ℓ^r ↪ ℓ^s` embeddings, shifts, discrete Laplacian, DGL/DNLS/AL fields, time scalings, conserved quantities |
| [`WellPosedness.lean`](Papers/arxiv_2303_02383/WellPosedness.lean) | Banach blow-up alternative, `Proposition thloc`, DNLS & AL conservation laws, `Proposition thlocDNLSAL` |
| [`Closeness.lean`](Papers/arxiv_2303_02383/Closeness.lean) | Sqrt-regularized Grönwall lemma, `Theorem Theorem:scaledcloseness`, `Theorem Lemma:closeness`, `Theorem Theorem:scaledclosenessAL`, `Corollary JQ` |
| [`FiniteLattice.lean`](Papers/arxiv_2303_02383/FiniteLattice.lean) | Periodic and Dirichlet finite-lattice spaces, sharp `l^p` bounds (`\eqref{equi}`), maximal existence, energy identities |
| [`FiniteLatticeAsymptotics.lean`](Papers/arxiv_2303_02383/FiniteLatticeAsymptotics.lean) | Bernoulli/Riccati comparison, `Theorem FAP` (Cases 1–3), `\eqref{enes1}`–`\eqref{enes2}` |
| [`PlaneWaveBackground.lean`](Papers/arxiv_2303_02383/PlaneWaveBackground.lean) | Plane-wave dispersion reduction (`\eqref{ans1}`–`\eqref{ans5}`), explicit `backgroundAmpSq`, limits and blow-up (`\eqref{ans6}`–`\eqref{ans9}`, `\eqref{sen1}`) |
| [`Solitons.lean`](Papers/arxiv_2303_02383/Solitons.lean) | Exact AL bright, dark, and Peregrine solitons and small-`β` bright-soliton DGL–AL closeness witness |
| [`ALCounterexamples.lean`](Papers/arxiv_2303_02383/ALCounterexamples.lean) | Compiling counterexamples for focusing and defocusing AL `ℓ²` bounds (Items 1–2 in `## Formalization Notes`) |
| [`Counterexamples.lean`](Papers/arxiv_2303_02383/Counterexamples.lean) | Non-vacuity witnesses and compiling disproofs for discrepancies 3–8 in `## Formalization Notes` |

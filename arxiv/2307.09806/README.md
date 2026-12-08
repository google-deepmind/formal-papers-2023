# Formalization of `arxiv-2307.09806`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below cite exact locations in the compiled SIAM online manuscript
`docsiamonline.tex` (`arXiv:2307.09806`, DOI
`10.1137/23m1587774`; `NOTICE` does not record a separate `vN` suffix). Every source statement
was formalized as written unless accompanied by a compiling counterexample under standard Lean
axioms (`[propext, Classical.choice, Quot.sound]`).

### 1. Pointwise vs. Filtered Hurwitz ISS Bound (Eq. `\eqref{ineq2}`, lines 424–429)

1. **Source location**: `docsiamonline.tex`, Proof of Theorem `\ref{theoremmain}`, Part 1 Step 2,
   lines 424–429.
2. **Mathematical counterexample**: The proof states that along any smooth error trajectory
   `e(t)` with Hurwitz companion output `y(t) = e^{(d)}(t) + \sum_{j=0}^{d-1} \lambda_{j+1}
   e^{(j)}(t)`, there exist a vanishing function `h(t, e(0), ..., e^{(d-1)}(0)) \to 0` (as
   `t \to \infty`) and a finite constant `\ell_2 > 0` satisfying the *pointwise* estimate
   `\|\xi(t) - \xi^r(t)\| \le h(t, e(0)) + \ell_2 \|y(t)\|` for all `t \ge 0`. For `d = 1`
   and `\mathrm{pol}([1], 1) = s + 1` (`\dot{e} + e = y`), given any `h(t, 0) \to 0` and
   `\ell_2 \in \mathbb{R}`, choose `t_* \ge 1` with `h(t_*, 0) < 1/2` and consider the `C^2`
   trajectory `e_0(t) = (a t - b t^2) e_1` with `a = (t_* + 2)/t_*` and `b = (t_* + 1)/t_*^2`.
   Then `e_0(0) = 0`, `e_0(t_*) = e_1`, `\dot{e}_0(t_*) = -e_1`, and `y(t_*) = 0`, so
   `\|\xi(t_*) - \xi^r(t_*)\| \ge 1` while `h(t_*, 0) + \ell_2 \|y(t_*)\| = h(t_*, 0) < 1/2`.
3. **Compiling Lean counterexample**:
   [`Papers.arxiv_2307_09806.not_uniform_error_bound_of_hurwitz`](Papers/arxiv_2307_09806/Errata.lean) in
   `Papers/arxiv_2307_09806/Errata.lean`.
4. **Sharp amended theorem**: The valid Hurwitz ISS bound replaces pointwise `\|y(t)\|` with the
   first-order exponential filter `companionISSFilter α y 1 t = ∫_1^t e^{-α (t - τ)} \|y(τ)\| dτ`
   (or past supremum `\sup_{[t_0, t]} \|y\|`), formalized in
   [`ODE.exists_companionISS_filter_bound`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ODE/CompanionISS.lean) and
   applied in the second Lyapunov function `W = ‖y‖²/2 + (φ - φ^*)²/(2γ) + v²/2` inside
   [`Papers.arxiv_2307_09806.IsClosedLoop.phi_bounded_and_sliding_l2`](Papers/arxiv_2307_09806/StepTwo.lean) in
   `Papers/arxiv_2307_09806/StepTwo.lean`.

### 2a. Asymptotic Tracking Can Hold Under Persistently Nonvanishing Mismatch

1. **Source location**: `docsiamonline.tex`, Theorem `\ref{theoremmain}` Part 2 and surrounding
   prose, lines 309, 476–506, 567, and 752.
2. **Mathematical counterexample**: The literal Part 2 statement asserts that whenever `\xi^r` is
   not a natural response of the uncontrolled system to `\sigma`, tracking
   `\xi(t) - \xi^r(t) \to 0` fails. Even for bounded continuous `\sigma`, smooth bounded `x_r \equiv 0`,
   and uniformly bounded mismatch satisfying `\|\Delta(t)\| > 1/2` for all `t \ge 0`, taking `d = 0,
   p = 1, m = 1, F = 0, \theta = 0, k = \kappa = \epsilon = 1, \gamma = 1/3` with
   `x(t) = -(t + 8)^{-1/3}` and `\phi(t) = (t + 8)^{1/3}` satisfies every closed-loop equation on
   `[0, \infty)` and drives `\xi(t) - \xi^r(t) \to 0` (because `\phi(t) \to \infty` cancels
   `-\Delta(t)` while `\phi(t) y(t) = -1` remains bounded).
3. **Compiling Lean counterexample**:
   [`Papers.arxiv_2307_09806.exists_closedLoop_tracking_nonnatural_nonvanishing`](Papers/arxiv_2307_09806/Errata.lean) in
   `Papers/arxiv_2307_09806/Errata.lean`.
4. **Sharp amended theorems**: Tracking error converges to `0` unconditionally whenever the
   reference mismatch `\Delta` is bounded (whether zero or nonzero, and whether `\phi` stays
   bounded or diverges to `+\infty`), formalized in
   [`Papers.arxiv_2307_09806.IsClosedLoop.tendsto_slidingOutput_zero_of_mismatch_bounded`](Papers/arxiv_2307_09806/PartTwo.lean)
   and
   [`Papers.arxiv_2307_09806.IsClosedLoop.tendsto_trackingError_zero_of_mismatch_bounded`](Papers/arxiv_2307_09806/PartTwo.lean)
   in `Papers/arxiv_2307_09806/PartTwo.lean`. What fails under persistent mismatch is
   **noninvasiveness**, captured via the sharp necessary conditions in item 2b below.

### 2b. Compactly Supported Transient Mismatch Still Allows Exact Noninvasive Tail Equilibrium

1. **Source location**: `docsiamonline.tex`, Theorem `\ref{theoremmain}` Part 2 and Eq. `\eqref{ztilde52}`,
   lines 309, 500–506, 567, and 752.
2. **Mathematical counterexample**: The unrestricted Part 2 claim asserts that whenever `\xi^r` is
   not identically a natural response to `\sigma` (`\Delta \not\equiv 0`), the tracking error system
   cannot remain at a noninvasive equilibrium `e = 0, u' = 0`. However, taking `d = 0, p = 1, m = 1,
   F = 0, \sigma = 0, k = \kappa = \epsilon = \gamma = 1`, zero `z̃ \equiv 0`, and a smooth compactly
   supported `y(t) = \int_0^t 2\tau(1-\tau)(1-2\tau)\,d\tau` on `[0, 1]` yields a bounded smooth
   reference `x_r` with `\Delta(1/2) \ne 0` (so `x_r` is not a natural response) while
   `\xi(t) - \xi^r(t) = 0` and `u'(t) = 0` identically for all `t \ge 1`.
3. **Compiling Lean counterexample**:
   [`Papers.arxiv_2307_09806.exists_closedLoop_noninvasive_nonnatural`](Papers/arxiv_2307_09806/Errata.lean) in
   `Papers/arxiv_2307_09806/Errata.lean`.
4. **Sharp amended theorem**: [`Papers.arxiv_2307_09806.IsClosedLoop.noninvasiveness_only_if`](Papers/arxiv_2307_09806/PartTwo.lean)
   and [`Papers.arxiv_2307_09806.IsClosedLoop.theoremmain_part2`](Papers/arxiv_2307_09806/PartTwo.lean) in
   `Papers/arxiv_2307_09806/PartTwo.lean` establish the sharp repaired Part 2 necessary conditions:
   - Windowed residual: `\int_t^{t+s} (u'(\tau) - \Delta(\tau))\,d\tau \to 0` for all `s > 0`;
   - Windowed mismatch decay: `u'(t) \to 0 \implies \forall s > 0, \int_t^{t+s} \Delta(\tau)\,d\tau \to 0`;
   - Uniformly continuous mismatch: `UniformContinuousOn \Delta [0, \infty) \land u'(t) \to 0 \implies \Delta(t) \to 0`;
   - Exact `T`-periodic CBC equivalence (`0 < T`): `u'(t) \to 0 \iff \forall t \ge 0, \Delta(t) = 0`;
   - Tail `[T_0, \infty)` equilibrium impossibility: exact tracking on `[T_0, \infty)` forces
     `u'(t) = \Delta(t)` on `[T_0, \infty)`, and joint `e(t) = 0 \land u'(t) = 0` on `[T_0, \infty)`
     forces `\Delta(t) = 0` on `[T_0, \infty)`.

### Additional Proof-Step Clarifications

- **Step 1 Case 2 barrier (`\eqref{betakyk}`–`\eqref{zktilde}`, lines 365–393 and 485–497)**:
  Case 2 treats `|y_k| > \epsilon` globally and leaves `\phi \ge 0` implicit (despite arbitrary
  initial `\phi(0) \in \mathbb{R}`).
  [`Papers.arxiv_2307_09806.IsClosedLoop.slidingOutput_bounded_of_mismatch_bounded`](Papers/arxiv_2307_09806/StepOne.lean)
  gives a complete proof for arbitrary `\phi(0) \in \mathbb{R}` via a last-exit-time FTC barrier
  around `|y_k| \le \epsilon`.
- **Step 2 bounded excitation hypothesis (`\eqref{limdz}`, lines 410–414)**:
  Deducing `\dot{\mathbold{z}}(t) \to 0` relies on uniform boundedness of `\sigma(t)` (which holds
  for harmonic `\sigma` in CBC). Lean separates boundedness of `\sigma` cleanly:
  [`Papers.arxiv_2307_09806.IsClosedLoop.tendsto_aux_zero`](Papers/arxiv_2307_09806/StepOne.lean) and all of Theorem 1
  Part 1 / Part 2 hold without assuming bounded `\sigma`, while
  [`Papers.arxiv_2307_09806.IsClosedLoop.tendsto_auxDeriv_and_regressor_zero`](Papers/arxiv_2307_09806/StepOne.lean) and
  [`Papers.arxiv_2307_09806.IsClosedLoop.tendsto_theta_of_pe`](Papers/arxiv_2307_09806/PartTwo.lean) state bounded
  `\sigma` explicitly.
- **Unbounded `\phi` branch in Part 2 (lines 475–502)**:
  Part 2 does not prove boundedness of `\phi(t)` when `\Delta \not\equiv 0`. Lean avoids assuming
  `\phi` bounded in
  [`Papers.arxiv_2307_09806.IsClosedLoop.tendsto_slidingOutput_zero_of_mismatch_bounded`](Papers/arxiv_2307_09806/PartTwo.lean)
  by splitting on `BddAbove (\phi '' [0, \infty))` and using
  [`Papers.arxiv_2307_09806.IsClosedLoop.slidingOutput_scaled_bounded`](Papers/arxiv_2307_09806/StepOne.lean).

## Source & Attribution

- **Title**: *Noninvasive Adaptive Control of a Class of Nonlinear Systems With Unknown Parameters*
- **Author(s)**: Hamed Rezaee, Ludovic Renson
- **Copyright**: Copyright © 2025 Hamed Rezaee, Ludovic Renson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09806 (`arXiv:2307.09806v3`); DOI: https://doi.org/10.1137/23m1587774; SIAM Journal on Applied Dynamical Systems (Rank #160)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source text**: Formalized from the compiled SIAM online manuscript
  `docsiamonline.tex` (`arXiv:2307.09806`, published version
  DOI `10.1137/23m1587774`; `NOTICE` does not record a separate arXiv `vN` suffix).
- **Canonical mathematical carriers**: Nonlinear ODE flows, Hurwitz companion ISS estimates,
  Lyapunov and Barbalat convergence arguments, Section 5 benchmark models, counterexamples, and
  non-vacuity witnesses are proved over canonical Mathlib, TauCeti, and PaperLib carriers
  (`EuclideanSpace ℝ`, `Matrix`, `Polynomial`, `HasDerivWithinAt`, Bochner and interval
  integrals). The formalization covers all analytical results and concrete mechanical models in
  Sections 2–5, with repaired Hurwitz ISS and Part 2 statements as documented in
  `## Formalization Notes`.

## Module Overview

### Supporting `PaperLib` Infrastructure

- [`PaperLib/Analysis/ODE/CompanionISS.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ODE/CompanionISS.lean):
  reusable infrastructure for monic polynomials `Polynomial.monicFromCoeffs`, Hurwitz coefficient
  positivity, Kronecker-product companion stability, the exponential filter `ODE.companionISSFilter`,
  filter-based and sup-norm companion ISS / CICS estimates covering `d = 0` and `d ≥ 1`, and a
  Hurwitz CICS witness plus non-Hurwitz oscillatory sharpness counterexample.

### Paper Formalization (`Papers/arxiv_2307_09806/`)

1. [`Saturation.lean`](Papers/arxiv_2307_09806/Saturation.lean): componentwise saturation `satScalar` / `satVec`, radial
   ball projection `clampBall`, `L²`-operator matrix/inner-product bounds, and symmetric positive
   definite quadratic-form calculus.
2. [`Benchmarks.lean`](Papers/arxiv_2307_09806/Benchmarks.lean): Section 5 mechanical models — forced bi-stable Duffing
   oscillator (`duffingRegressor`, `duffingTheta`, positive unstable equilibrium eigenvalue),
   1:1 cross-beam (`crossBeamRegressor`, `crossBeamTheta`), and 2-DOF cantilever beam with tip
   mechanism (`cantileverRegressor`, `cantileverTheta`, `cantileverInputMatrix`, invertibility,
   `‖θ‖ ≈ 55780`, local Lipschitz proofs).
3. [`Controller.lean`](Papers/arxiv_2307_09806/Controller.lean): plant state `stateVec`, tracking error `trackingError`,
   sliding output `slidingOutput`, adaptive controller laws (`adaptiveGain`, `adaptiveFeedback`,
   `adaptiveAux`, `adaptiveControl`), closed-loop predicate `IsClosedLoop`, natural response
   `IsNaturalResponse`, mismatch `refMismatch`, and finite/global structural identities.
4. [`StepOne.lean`](Papers/arxiv_2307_09806/StepOne.lean): Theorem 1 Step 1 — Lyapunov 1 energy decrease, uniform bounds
   on `z̃`, `θhat`, `y`, `stateVec`, and `z̃'` for arbitrary initial `φ 0` and bounded mismatch,
   `z̃(t) → 0` via `BarbalatSplit`, `φ • y` scaling bound, and `z̃'(t) → 0` / `F(ξ) θ̃ → 0` under
   bounded `σ`.
5. [`StepTwo.lean`](Papers/arxiv_2307_09806/StepTwo.lean): Theorem 1 Part 1 Step 2 — filter-ISS second Lyapunov analysis
   proving `φ` boundedness, `y ∈ L²([0, ∞))`, `y(t) → 0`, tracking convergence `e^{(j)} → 0`,
   noninvasiveness `u'(t) → 0`, and invertible input-gain `B u(t)` extension (`isClosedLoop_of_inputGain`).
6. [`PartTwo.lean`](Papers/arxiv_2307_09806/PartTwo.lean): Part 2 unconditional bounded-mismatch tracking convergence,
   six repaired noninvasiveness necessary conditions (`Papers.arxiv_2307_09806.IsClosedLoop.noninvasiveness_only_if`,
   including exact `T`-periodic equivalence `u'(t) → 0 ↔ Δ ≡ 0`), unified `Papers.arxiv_2307_09806.IsClosedLoop.theoremmain`,
   and Remark 2 persistent-excitation convergence (`peGramian`, `Papers.arxiv_2307_09806.IsClosedLoop.tendsto_theta_of_pe`).
7. [`Errata.lean`](Papers/arxiv_2307_09806/Errata.lean) & `## Formalization Notes`: compiling counterexamples under
   standard Lean axioms for `\eqref{ineq2}` pointwise Hurwitz ISS and the unrestricted Part 2
   converse claims on tracking and noninvasiveness of non-natural references.
8. [`DuffingWitness.lean`](Papers/arxiv_2307_09806/DuffingWitness.lean): joint intended-domain Duffing stabilizing
   witness solved via global Picard flow and quartic Duffing Lyapunov
   (`Papers.arxiv_2307_09806.exists_duffing_closedLoop_witness`).
9. [`Witnesses.lean`](Papers/arxiv_2307_09806/Witnesses.lean): closed-form `1 / cosh t` non-PE witness
   (`Papers.arxiv_2307_09806.exists_closedLoop_tracking_without_pe`), cantilever input-gain
   witness (`Papers.arxiv_2307_09806.cantilever_exists_adaptiveInput`), and persistent
   nonvanishing-mismatch witness (`Papers.arxiv_2307_09806.exists_nonvanishing_mismatch_part2_witness`).
10. [`Papers/arxiv_2307_09806/`](Papers/arxiv_2307_09806/): umbrella module re-exporting all
    nine modules above.

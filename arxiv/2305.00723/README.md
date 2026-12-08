# Predictions Based on Pixel Data: Insights from PDEs and Finite Differences (`arXiv:2305.00723`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Elena Celledoni, James Jackaman, Davide Murari, and Brynjulf Owren,
*Predictions Based on Pixel Data: Insights from PDEs and Finite Differences*
(`arXiv:2305.00723`, `https://arxiv.org/abs/2305.00723`).

## Overview & Scope

This formalization covers all mathematical definitions, constructions, theorems, corollaries, and
proof arguments from `main.tex` (`arXiv:2305.00723`, `2024-06-21`
revision; initially submitted `2023-05-01` as `v1`) under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero non-standard axioms:

- **ResNet time-stepping, substepped integrators, and rollout losses (Section 2)**:
  equivalence between residual layers and unit-step forward Euler updates, fixed-point behavior
  under zero vector fields, and nonnegativity / exact-fit vanishing of clean and noisy rollout
  losses (`Papers.arxiv_2305_00723.DynamicsAndError`).
- **Local error splitting and Grönwall flow stability bounds (Section 3.1)**:
  four-term local error decomposition `\eqref{eq:errorSplit}`, compact-domain exponential flow
  stability bound `\eqref{eq:timeBound}` (both bounded and `sSup` forms), order-`q` corollary
  `\eqref{eq:gronwall}`, non-vacuity witness, and explicit ODE-flow counterexample + repair for
  the unnumbered display at line 172 (`Papers.arxiv_2305_00723.DynamicsAndError`).
- **2D periodic convolutions as finite differences and CNN expressivity (Section 4)**:
  `p = 3` periodic border-padding trace identity, `O(δx²)` consistency of `3 × 3` centered
  first-derivative, second-derivative, mixed-partial (`∂_{xy}`), and five-point Laplacian
  stencils on smooth doubly periodic functions (`Papers.arxiv_2305_00723.FiniteDiffConsistency`),
  algebraic identities for `RePU`, `ReLU`, and `LeakyReLU` activations (`\eqref{eq:polyProp}`–
  `\eqref{eq:relu2Quad}`), **Theorem 1** (: exact representation of
  semi-discrete quadratic PDEs by a two-layer `RePU 2` CNN with `4 + 6 I` hidden channels),
  **Theorem 2** (: exact representation of semi-discrete linear PDEs by a
  two-layer `ReLU` or `LeakyReLU` CNN with `2` hidden channels), and **Corollary 1**
  (: combined `O(δx² + δt^{r+1})` approximation bound)
  (`Papers.arxiv_2305_00723.ConvFiniteDiff`).
- **Continuous and discrete norm preservation (Section 5)**:
  `L²([0, 1]²)` energy conservation for continuous divergence-free periodic advection with a
  traveling-wave witness, trace identity, Frobenius-orthogonality, and exact trajectory norm
  invariance for the sphere-tangent projected vector field,
  and root characterization, substepped preservation, and exact step-wise Frobenius norm
  preservation for the Lagrange-multiplier Euler integrator `\eqref{eq:projectionMethod}`
  (`Papers.arxiv_2305_00723.StabilityAndNorm`).
- **Filter embeddings, PDE architectures, evaluation metrics, curriculum schedule, and `Q₁`
  Crank–Nicolson FEM (Section 6 & Appendix A)**:
  lossless embedding of `3 × 3` and `1 × 1` kernels into `5 × 5` kernels, explicit `5 × 5` CNN
  representations for the linear advection (`2` channels), heat (`2` channels), and Fisher (`10`
  channels) semi-discretizations, nonnegativity and exact-fit vanishing of `maxE`, `mse`, and `rE`
  (`\eqref{eq:maxE}`–`\eqref{eq:relE}`), Algorithm 1 learning-rate scheduler,
  doubly periodic `Q₁` finite-element basis regularity and Fubini integration on `[0, 1]²`,
  discrete mass and `L²`/momentum conservation for linear advection,
  sharp `2 δt α` discrete heat dissipation identity, repaired Fisher
  weak residual, initial-condition periodicity/parity analysis, and
  concrete witnesses (`Papers.arxiv_2305_00723.NumericalExperiments`,
  `PeriodicFEMDefs`, `PeriodicHatBasis`, `PeriodicHatFubini`, `PeriodicQ1FEM`, and
  `PeriodicQ1FEMExamples`).

Empirical training curves, wall-clock benchmark tables, and visual solution heatmaps in Section 6
(`Figures/*.pdf`, referenced in `main.tex` but not distributed in the source archive) are
experimental illustrations rather than mathematical theorems and are outside the theorem scope;
all mathematical definitions, network architectures, metrics, curriculum rules, and
conservation/dissipation properties underlying those experiments are formalized.

## Module Map

- `Papers.arxiv_2305_00723` (`Papers/arxiv_2305_00723/`): root umbrella re-exporting all
  eleven paper submodules.
- `Papers.arxiv_2305_00723.Defs` (`Papers/arxiv_2305_00723/Defs.lean`): ResNet updates,
  substepped integrators, rollout losses, semi-discrete quadratic PDE right-hand sides (via
  `Matrix.hadamard`), two-layer periodic CNNs (via `Matrix.map`), 2D finite-difference stencils,
  Frobenius tangent projections (via `TauCeti.Analysis.Matrix.Frobenius`), Lagrange-multiplier
  Euler updates, test metrics, and Algorithm 1 curriculum scheduling.
- `Papers.arxiv_2305_00723.DynamicsAndError` (`Papers/arxiv_2305_00723/DynamicsAndError.lean`):
  Section 2 ResNet/forward-Euler equivalences and rollout loss properties; Section 3.1 local
  error splitting, compact-domain Grönwall flow stability bounds, order-`q` corollary, and
  ODE-flow counterexample + repair for line 172.
- `Papers.arxiv_2305_00723.FiniteDiffConsistency`
  (`Papers/arxiv_2305_00723/FiniteDiffConsistency.lean`): Section 4.1 `p = 3` periodic border
  padding trace identity and `O(δx²)` consistency of `3 × 3` centered difference stencils
  (`∂_x`, `∂_y`, `∂_{xx}`, `∂_{yy}`, `∂_{xy}`, `Δ`).
- `Papers.arxiv_2305_00723.ConvFiniteDiff` (`Papers/arxiv_2305_00723/ConvFiniteDiff.lean`):
  Section 4.2 activation identities, Theorem 1, Theorem 2, `LeakyReLU` extension, Corollary 1, and
  Theorem 2 proof-index witness.
- `Papers.arxiv_2305_00723.StabilityAndNorm` (`Papers/arxiv_2305_00723/StabilityAndNorm.lean`):
  Section 5.2 continuous `L²([0, 1]²)` conservation for divergence-free periodic advection,
  sphere-tangent projection trace identity and norm invariance, and Lagrange-multiplier Euler
  norm conservation.
- `Papers.arxiv_2305_00723.NumericalExperiments`
  (`Papers/arxiv_2305_00723/NumericalExperiments.lean`): Section 6 `5 × 5` filter embeddings,
  explicit `5 × 5` CNN representations of linear advection, heat, and Fisher semi-discretizations,
  trajectory test metrics, and Algorithm 1 curriculum scheduler.
- `Papers.arxiv_2305_00723.PeriodicFEMDefs` (`Papers/arxiv_2305_00723/PeriodicFEMDefs.lean`):
  doubly periodic `Q₁` hat basis, interpolant, spatial gradients, unit-square integral, and
  Appendix A initial conditions.
- `Papers.arxiv_2305_00723.PeriodicHatBasis` (`Papers/arxiv_2305_00723/PeriodicHatBasis.lean`):
  continuity, piecewise-constant cell derivatives, Lebesgue interval integrability, zero-mean,
  skew-adjointness, and nodal Kronecker-delta identities.
- `Papers.arxiv_2305_00723.PeriodicHatFubini`
  (`Papers/arxiv_2305_00723/PeriodicHatFubini.lean`): joint `Q₁` continuity, separable Fubini
  integration, partition of unity, and gradient-integral vanishing on `[0, 1]²`.
- `Papers.arxiv_2305_00723.PeriodicQ1FEM` (`Papers/arxiv_2305_00723/PeriodicQ1FEM.lean`):
  Appendix A doubly periodic `Q₁` Crank–Nicolson discrete mass and `L²`/momentum conservation for
  linear advection, sharp `2 δt α` discrete heat dissipation identity, and repaired Fisher weak
  residual.
- `Papers.arxiv_2305_00723.PeriodicQ1FEMExamples`
  (`Papers/arxiv_2305_00723/PeriodicQ1FEMExamples.lean`): concrete `p = 2` strict heat
  dissipation witness, Fisher constant equilibrium and printed-sign discrepancy, `L²` vs Frobenius
  norm counterexample, CFL time-step evaluation, and initial-condition periodicity/parity.
- Upstream shared dependencies: `PaperLib.NumericalAnalysis.NeuralNetwork.Conv2D`,
  `PaperLib.NumericalAnalysis.TimeIntegration.RungeKutta`,
  `PaperLib.NumericalAnalysis.FiniteDifference.CenteredExpansion.Taylor`, and
  `TauCeti.Analysis.Matrix.Frobenius`.

## Formalization Notes

During formalization of `main.tex` (`arXiv:2305.00723`, `2024-06-21`
revision), the following minor typographical or local discrepancies in the preprint were
identified, documented with machine-checked counterexamples or witnesses, and resolved in the
formalized statements:

1. **Section 3.1, unnumbered display (`main.tex:172`, `arXiv:2305.00723`, `2024-06-21`)**: The
   intermediate bound following `\eqref{eq:errorSplit}` replaces
   `‖Ψ^{δt}_F(U⁰) - Ψ^{δt}_{F_θ}(U⁰)‖` directly with `‖Φ^{δt}_F(U⁰) - Φ^{δt}_{F_θ}(U⁰)‖`,
   omitting the integrator truncation defect `‖Φ^{δt}_{F_θ}(U⁰) - Ψ^{δt}_{F_θ}(U⁰)‖` of `F_θ`
   (and `‖Ψ^{δt}_F(U⁰) - Φ^{δt}_F(U⁰)‖`). Refuted on explicit ODE flows in
   `Papers.arxiv_2305_00723.erratum_line172_counterexample` and proved in repaired form in
   `Papers.arxiv_2305_00723.local_error_splitting_repaired`. (Corollary 1  at
   `main.tex:378` uses `\eqref{eq:errorSplit}` directly and is unaffected.)
2. **Section 4.2, `\eqref{eq:polyProp}` (`main.tex:266`, `arXiv:2305.00723`, `2024-06-21`)**: The
   identity `x^q = RePU_q(x) + (-1)^q RePU_q(-x)` holds for positive integers `q ≥ 1` (`1 ∈ ℕ`
   convention, `Papers.arxiv_2305_00723.poly_prop_repu`); at `q = 0` (`x^0 = 1`), `RePU_0(x) = 1`
   gives `2 ≠ 1` (`Papers.arxiv_2305_00723.poly_prop_repu_zero_ne`).
3. **Section 4.2, proof of Theorem 2  (`main.tex:358`, `arXiv:2305.00723`,
   `2024-06-21`)**: The proof prints `\fb{\mathcal{H}}_{1,2} = -\fb{\mathcal{H}}_{1,2} = 1`
   (unsatisfiable `1 = -1`, `Papers.arxiv_2305_00723.erratum_line358_impossible_weight`), a
   repeated index for the intended `\fb{\mathcal{H}}_{1,1} = -\fb{\mathcal{H}}_{1,2} = 1` proved in
   `Papers.arxiv_2305_00723.thm_repr_linear_pde`.
4. **Section 6, Algorithm 1  (`main.tex:480`, `arXiv:2305.00723`,
   `2024-06-21`)**: Line 480 writes `if e ∈ [135, 270]` for the step scheduler described on
   line 468 ("dividing the learning rate by 10 every 135 epochs"); `curriculumStep` formalizes the
   intended two-element milestone list `[135, 270]` (`e = 135 ∨ e = 270`).
5. **Section 6.2 vs Appendix A.2 (`main.tex:521,523,683`, `arXiv:2305.00723`, `2024-06-21`)**:
   Footnote 2 on line 521 cross-references `\ref{sec:data:linadv}` instead of `\ref{sec:data:heat}`
   for `α = 0.01`, and `0.24 * δx² / α = 0.0024` at `p = 100` (`main.tex:523`) differs by a factor
   of `10` from `δt = 0.024` in Appendix A.2 (`main.tex:683`), verified in
   `Papers.arxiv_2305_00723.heat_cfl_time_step_eval`.
6. **Appendix A.1  (`main.tex:633`, `arXiv:2305.00723`, `2024-06-21`)**:
   Preserving the continuous `L²([0, 1]²)` finite-element norm `∫_Ω U₁² = ∫_Ω U₀²` is equivalent
   to preserving the mass-matrix weighted norm of `U`, not the unweighted matrix Frobenius norm
   `‖U₁‖ = ‖U₀‖` (`Papers.arxiv_2305_00723.q1_l2_norm_preserved_frob_norm_counterexample`).
7. **Appendix A.2  (`main.tex:667`, `arXiv:2305.00723`, `2024-06-21`)**:
   Multiplying the Crank–Nicolson weak equation tested against `V = U_{1/2}` by `2 δt` produces
   `∫_Ω U₁² = ∫_Ω U₀² - 2 δt α ∫_Ω ‖∇ U_{1/2}‖²`
   (`Papers.arxiv_2305_00723.q1_crank_nicolson_heat_dissipation`), whereas line 667 omits the
   `2 δt` factor (`Papers.arxiv_2305_00723.exists_nontrivial_q1_heat_step`).
8. **Appendix A.2/A.3 `\eqref{eq:heat:ic}` (`main.tex:680,683`, `arXiv:2305.00723`, `2024-06-21`)**:
   The initial condition `sin(kπ(x - x_p)) sin(kπ(y - y_p))` is `1`-periodic on `[0, 1]²` for
   even `k ∈ {2, 4, 6}` (`Papers.arxiv_2305_00723.heatInitCond_periodic_of_even`) and
   `1`-antiperiodic for odd `k ∈ {3, 5, 7}`
   (`Papers.arxiv_2305_00723.heatInitCond_antiperiodic_of_odd`).
9. **Appendix A.3  (`main.tex:702`, `arXiv:2305.00723`, `2024-06-21`)**:
   The second-order midpoint discretization of `-u(1 - u) = -u + u²` is
   `-(U_{1/2} - (1/3)(U₁² + U₁ U₀ + U₀²))` (`Papers.arxiv_2305_00723.fisherCNWeakResidual`,
   vanishing at `U₀ = U₁ = 1` in `Papers.arxiv_2305_00723.fisherCNWeakResidual_const_one`),
   whereas line 702 prints `-(U_{1/2} + (1/3)(U₁² + U₁ U₀ + U₀²))`
   (`Papers.arxiv_2305_00723.fisherCNWeakResidual_printed_sign_const_one_ne_zero`).

## Source & Attribution

- **Title**: *Predictions Based on Pixel Data: Insights from PDEs and Finite Differences*
- **Authors**: Elena Celledoni, James Jackaman, Davide Murari, Brynjulf Owren
- **Copyright**: Copyright © 2023 Elena Celledoni, James Jackaman, Davide Murari, Brynjulf Owren.
- **Source**: `arXiv:2305.00723v2` (`https://arxiv.org/abs/2305.00723`), compiled from
  `main.tex`.
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  `https://creativecommons.org/licenses/by/4.0/` (`http://creativecommons.org/licenses/by/4.0/`),
  legal code at `https://creativecommons.org/licenses/by/4.0/legalcode`.
- **Warranty Disclaimer**: As stated in CC BY 4.0 §5, the original work and this adaptation are
  provided "as is" without warranties or representations of any kind, either express or implied.
- **Adaptation Notice**: This repository contains an AI-generated Lean 4 formalization adapted
  from the original LaTeX preprint by translating its mathematical definitions, theorem statements,
  and proofs into machine-checked Lean 4 code.
- **Non-Endorsement**: In accordance with CC BY 4.0 §2(a)(5)(B), neither the original authors nor
  the licensors endorse this formalization or its creators.

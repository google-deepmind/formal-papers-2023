# Gradient Descent with Polyak's Momentum Finds Flatter Minima via Large Catapults (`arXiv:2311.15051v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, lemmas, theorems, and analytical derivations in
Prin Phunyaphibarn, Junghyun Lee, Bohan Wang, Huishuai Zhang, and Chulhee Yun,
*Gradient Descent with Polyak's Momentum Finds Flatter Minima via Large Catapults*
(`arXiv:2311.15051v3`), verified under standard Lean axioms.

## Source & Attribution

- **Title**: *Gradient Descent with Polyak's Momentum Finds Flatter Minima via Large Catapults*
- **Author(s)**: Prin Phunyaphibarn, Junghyun Lee, Bohan Wang, Huishuai Zhang, Chulhee Yun
- **Copyright**: Copyright © 2023 Prin Phunyaphibarn, Junghyun Lee, Bohan Wang, Huishuai Zhang, Chulhee Yun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15051 (`arXiv:2311.15051v3`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2311_15051` and depend only on standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems or conditional
conjecture hypotheses.

- **Formalized mathematical content**:
  - Variable-stepsize Polyak heavy-ball momentum, its specialization to
    `Optimization.heavyBallIter` under constant step sizes and to gradient descent at `β = 0`,
    maximum stable sharpness thresholds `2 / η` (GD) and `2 (1 + β) / η` (PHB) with learning-rate
    rescaling `(1 + β) η`, and largest-eigenvalue Hessian sharpness via
    `Matrix.IsHermitian.eigenvalues` (Sections 1 and 2.1).
  - The two-parameter ReLU scalar network `f(x; u, v) = v max(u x, 0)`, its single-datapoint MSE
    loss `(1/2) u^2 v^2 1[u ≥ 0]` on `EuclideanSpace ℝ (Fin 2)`, global Fréchet differentiability
    and gradient (including across `u = 0`), active-region Hessian and minimum sharpness
    `S(u, 0) = u^2` (`u ≥ 0`), and rescaled heavy-ball coordinate dynamics (Section 4.1).
  - Monotonicity and convergence of `u_t` (`u_∞ ≤ u_{t+1} ≤ u_t`) and the closed-form geometric
    limit `u_∞ = (u_{τ₀} - β u_{τ₀ - 1}) / (1 - β)` when `τ₀ < ∞` (`\label{lem:u}`, Section 4.1.2
    and Appendix B.1).
  - Finiteness of the threshold-crossing time `τ_u` for all `β ∈ [0, 1)` when `τ₀ = ∞` and
    `v₀ ≠ 0`, the finite-horizon `τ_u'(N)` contraction dichotomy, the PHB asymptotic upper bound
    `u_∞ ≤ C_u / (1 + η C_v) =: ū_∞`, and the resulting sharpness-reduction
    lower bound `ΔS_∞ ≥ u₀^2 - ū_∞^2` (Section 4.1.2 and Appendix B.2).
  - The auxiliary cubic inequality, the one-step GD elliptical energy
    bound `P_{t+1} ≤ P_t exp(2 η^2 u_t^2 v_t^2)`, the non-asymptotic
    GD elliptical energy and `u_∞` lower bound (`\label{thm:toy-GD-full}`, Appendix B.3), and the
    asymptotic `O(√ε)` / `Ω(ε)` GD sharpness-reduction bounds and `C_v = O(1)` bound
    (`\label{thm:toy-GD}`, Section 4.1.2).
  - The depth-2 linear diagonal network `f(x; u, v) = ⟨u ⊙ u - v ⊙ v, x⟩` (Section 2.1), the
    single-datapoint LDN MSE loss `(1/2) (u^2 - v^2 - 1)^2` with its exact Fréchet gradient,
    Hessian, rank-1 decomposition at global minima, unit leading eigenvector, and sharpness
    `S(u_*, v_*) = 8 v_*^2 + 4` (`\label{eq:LDNlossgH}`, Appendix C.5), the gradient-flow ODE
    conservation law `u(t) v(t) = u(0) v(0)`, positivity invariance, and convergence to the
    closed-form global minimum, and the generalized catapult quantities
    `C_u, C_v` (`\label{eq:CuCv2}`, Section 4.2).
- **Non-theorem empirical content**: numerical simulations, CIFAR-10 and synthetic rank-2 training
  curves, warmup schedule ablations, and trajectory plots in Sections 2, 4.1.1, 4.2, and
  Appendices C.1–C.4 are empirical illustrations rather than mathematical theorems.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2311_15051/` | Top-level umbrella re-exporting all paper modules |
| `Papers/arxiv_2311_15051/Defs.lean` | Variable-stepsize PHB, MSS, Hessian sharpness, ReLU scalar network Fréchet gradient & Hessian |
| `Papers/arxiv_2311_15051/ToyRecurrence.lean` | Rescaled PHB/GD coordinates, stopping times, catapult quantities, and `u_t` monotonicity |
| `Papers/arxiv_2311_15051/ToyPHBUpperBound.lean` | Crossing-time finiteness, finite-horizon contraction, and PHB upper bound |
| `Papers/arxiv_2311_15051/ToyGDLowerBound.lean` | Elliptical energy bounds and non-asymptotic / asymptotic GD lower bounds |
| `Papers/arxiv_2311_15051/LinearDiagonalNetwork.lean` | Depth-2 LDN, single-sample Hessian sharpness, gradient flow limit, and generalized `C_u, C_v` |
| `## Formalization Notes` | Formalization notes record (`None.`) |

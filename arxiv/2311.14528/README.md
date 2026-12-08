# Lean 4 Formalization of `arXiv:2311.14528v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the self-contained mathematical results of Maria Colombo, Gianluca Crippa, Elio Marconi, and Laura V. Spinolo on the nonlocal LWR compactness estimate (`arXiv:2311.14528v1`, `JEDP20.tex`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *An overview of the local limit of non-local conservation laws, and a new proof of a compactness estimate* (from `JEDP20.tex`; the arXiv metadata title reads *"An overview on the local limit of non-local conservation laws, and a new proof of a compactness estimate"*)
- **Author(s)**: Maria Colombo, Gianluca Crippa, Elio Marconi, Laura V. Spinolo
- **Copyright**: Copyright © 2023 Maria Colombo, Gianluca Crippa, Elio Marconi, Laura V. Spinolo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.14528 (`arXiv:2311.14528v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations reside in `namespace Papers.arxiv_2311_14528` and build on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (including `TauCeti.totalVariationOn`, whole-line essential variation equivalences, `ODE.nonautFlowGlobal`, and convolution/mollifier theory):

- **Core Definitions and Lemma 3.1** (`Defs.lean`): nonlocal kernel rescaling `η_ε` (`nonlocalKernel`, Eq. (1.2)) and convolution `w_ε = u_ε * η_ε` (`nonlocalConv`, Eq. (2.9)), standing hypotheses (`IsAdmissibleVelocity`, `IsAdmissibleDatum`, `IsAdmissibleKernel`, `IsConvexKernel`, Eqs. (2.4)–(2.6) and (2.10)), regularity hypotheses (`IsRegularKernel`, `IsRegularDatum`, Eqs. (4.2) and (4.3)), weak distributional solutions (`IsWeakNonlocalLwrSolution`, Eq. (1.2)), characteristic lines (`charLine`, Eq. (3.2)), truncated total variation (`gridVariation`, `IsTruncGrid`, `truncTotVar`, Eq. (4.6)), and **Lemma 3.1** (`lemma_3_1_deriv_eq_of_le`, `lemma_3_1_hasDerivAt_eq_of_le`).
- **Well-Posedness, Maximum Principle, and Uniqueness** (`KernelBounds.lean`–`WeakUniqueness.lean`): `L¹` monotone kernel decomposition, characteristic flow estimates, local Picard fixed-point contraction and global time-stepping (`exists_global_lagrangian_solution`), Blandin–Goatin `[0, 1]` maximum principle (Eqs. (2.7) and (3.1)), verification that the Lagrangian flow solves Eq. (1.2) distributionally (`lagrangian_isWeakNonlocalLwrSolution`), and linear-transport duality uniqueness identifying every weak solution `u` with the canonical Lagrangian solution (`weakSolution_uniqueness`, `exists_unique_weak_lagrangian_solution`).
- **Material Derivative, Heuristic Section 3.2, and Regular-Data Section 4.1** (`MaterialDeriv.lean`–`TVRegular.lean`): exact material-derivative formula Eq. (3.3) (`hasDerivAt_w_comp_charLine`), the compactly supported three-extremum heuristic (Section 3.2, Figure 1, `heuristic_three_extrema_deriv_nonpos`), BV left/right asymptotic limits `u_-`, `u_+`, one-sided kernel and tail-clamped datum approximation (Section 4.2, `KernelApprox.lean`), uniform left limit Eq. (4.5) (`WStarLimits.lean`), and monotonicity of `TotVar(w_ε(t, ·))` under regular data (`TVRegular.lean`: Steps 1–5, `totalVariationOn_wStar_le_of_regular`, `totalVariationOn_wStar_le_u₀_of_regular`).
- **Main Results: Theorem 2.1 and Lipschitz Regularity** (`MainTheorem.lean`): quantitative stability along characteristics (`lagrangian_w_sup_diff_le`), uniform convergence of regularized approximations on compact time strips (`tendsto_wStar_approx_uniform`), **Theorem 2.1** (Eq. (2.11): `theorem_2_1_lagrangian` and `theorem_2_1_totalVariation_nonincreasing`), and global space-time Lipschitz regularity `w_ε ∈ W^{1,∞}(ℝ₊ × ℝ)` (`theorem_wStar_lipschitz`).
- **Non-Vacuity, Exponential Kernel Identity, and Proof-Display Remarks** (`NonVacuityAndRemarks.lean`): joint inhabitation of all hypotheses (`witness_all_hypotheses_nonvacuous`, `witness_satisfies_theorem_2_1` with `V(u) = 1 - u`, `η(x) = e^x 1_{ℝ₋}(x)`, and `u₀(x) = max(0, min(1, x))`), the exponential-kernel relaxation identity `w_ε - ε ∂_x w_ε = u_ε` (`exponentialKernel_conv_deriv_identity`), and formal illustrations of harmless proof-display typos in `JEDP20.tex` (`display_step2B_forward_transport_negation`, `display_frozen_time_vs_material_deriv`; see note below).

Note on Section 2 and proof-display typos: Section 2 is an expository overview of external literature (diagram (2.3), viscous approximations Eqs. (2.1)–(2.2), Kružkov entropy convergence Eq. (2.12), total-variation blow-up Eq. (2.8), non-convex counterexamples, and Eq. (2.13)), rather than theorems proved in `JEDP20.tex`. Minor proof-display typos in the TeX exposition of `JEDP20.tex` (notably frozen `t_*` vs. `t` in Eqs. (3.7) and (4.15) at lines 389 and 586, a forward/backward inequality reversal in Step 2B at lines 511–516, `Step 2C` for `Step 2B` at line 530, `x`/`t` typos at line 595, and a missing `)` at line 614) do not affect any theorem statement, and the corrected proof steps are formalized in `TVTrunc.lean` and `TVRegular.lean` and illustrated in `NonVacuityAndRemarks.lean`.

## Formalization Notes

None.

## Module Map

- `Papers/arxiv_2311_14528/`: Root export module importing all submodules below.
- `Papers/arxiv-2311.14528/Defs.lean`: Rescaled kernel, nonlocal convolution, standing/regular hypotheses, weak solution predicate, characteristics, truncated variation, and Lemma 3.1.
- `Papers/arxiv-2311.14528/KernelBounds.lean`: Kernel `L¹`/`L^∞` bounds, measurable representative, and expanding-pullback estimates.
- `Papers/arxiv-2311.14528/SmoothTruncKernel.lean`: Smooth truncation helpers and kernel integration-by-parts identities.
- `Papers/arxiv-2311.14528/WeakKernelRep.lean`: Characteristic representation of `w = u * η_ε` (Eq. (2.9)) via pushforward.
- `Papers/arxiv-2311.14528/LagrangianFlow.lean`: Local Picard contraction on characteristic flows and fixed-point existence.
- `Papers/arxiv-2311.14528/MaxPrinciple.lean`: Blandin–Goatin maximum principle (`0 ≤ u, w ≤ 1`) on local slabs.
- `Papers/arxiv-2311.14528/GlobalFlow.lean`: Global-in-time Lagrangian solution by slab patching.
- `Papers/arxiv-2311.14528/CharPushforward.lean`: Change-of-variables and pushforward identities along characteristics.
- `Papers/arxiv-2311.14528/WeakTestC1.lean`: Smooth test-function manipulations for weak continuity equations.
- `Papers/arxiv-2311.14528/WeakPDE.lean`: Verification that the global Lagrangian solution solves Eq. (1.2) weakly.
- `Papers/arxiv-2311.14528/LinearPushforward.lean`: Linear transport pushforward estimates for difference equations.
- `Papers/arxiv-2311.14528/LinearTransportCutoffs.lean`: Space-time cutoff functions and cone-of-influence bounds.
- `Papers/arxiv-2311.14528/LinearTransportCommutator.lean`: Friedrichs commutator estimate for smoothed transport differences.
- `Papers/arxiv-2311.14528/LinearTransportUniqueness.lean`: Dual uniqueness theorem for bounded weak solutions of linear transport.
- `Papers/arxiv-2311.14528/WeakUniqueness.lean`: Uniqueness and regularity of weak solutions (`weakSolution_uniqueness`, `exists_unique_weak_lagrangian_solution`).
- `Papers/arxiv-2311.14528/MaterialDeriv.lean`: Exact material derivative Eq. (3.3) (`hasDerivAt_w_comp_charLine`).
- `Papers/arxiv-2311.14528/TVTrunc.lean`: Truncated variation properties, Section 3.2 heuristic (`heuristic_three_extrema_deriv_nonpos`), and Step 1–5 alternating-sum sign estimates.
- `Papers/arxiv-2311.14528/BVLimits.lean`: Whole-line `BV` essential asymptotic limits `u_-`, `u_+` and tail clamping.
- `Papers/arxiv-2311.14528/NonlocalConvTV.lean`: Total variation contraction `TotVar(u * η_ε) ≤ TotVar(u)`.
- `Papers/arxiv-2311.14528/WStarLimits.lean`: Gronwall inequality and uniform left limit Eq. (4.5).
- `Papers/arxiv-2311.14528/KernelApprox.lean`: One-sided mollified kernel `ηApprox` and datum `u₀Approx` convergence.
- `Papers/arxiv-2311.14528/TVRegular.lean`: Regular-data monotonicity `TotVar(w(t)) ≤ TotVar(w(0)) ≤ TotVar(u₀)`.
- `Papers/arxiv-2311.14528/MainTheorem.lean`: Quantitative stability, uniform approximation, **Theorem 2.1**, and `W^{1,∞}` Lipschitz regularity.
- `Papers/arxiv-2311.14528/NonVacuityAndRemarks.lean`: Concrete non-vacuity witness, exponential relaxation identity, and display-typo illustrations.

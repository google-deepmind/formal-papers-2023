# Formalization of `arxiv-2312.00904`: *Insider trading in discrete time Kyle games*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title:** Insider trading in discrete time Kyle games
- **Authors:** Christoph Kühn and Christopher Lorenz
- **Primary Source:** `arXiv:2312.00904v2` (https://arxiv.org/abs/2312.00904)
- **Published Version:** *Mathematics and Financial Economics* (online first: 19 October 2024), DOI: https://doi.org/10.1007/s11579-024-00376-w
- **License:** Original paper copyright © 2023 the author(s), licensed under **CC BY 4.0** (https://creativecommons.org/licenses/by/4.0/; legal code: https://creativecommons.org/licenses/by/4.0/legalcode), provided without warranties (§5).
- **Adaptation Notice:** This repository contains an AI-generated Lean 4 translation and formalization of the mathematical definitions, lemmas, theorems, remarks, and examples from `arXiv:2312.00904v2`. No endorsement by the original authors is implied. See `## Formalization Notes` below for source notes.

## Formalization Notes

None. All compiled mathematical definitions, assumptions, lemmas, theorems, remarks, and examples in `main.tex` are mathematically valid as stated and formalized under standard Lean axioms.

*(Minor exposition/diagram notes that do not falsify any compiled claim: (i) in `main.tex:1291`, the upper terminal label on the middle-branch child `(v = 1/2, x = 0, z = -1)` of Figure 3(a) prints `1` instead of `-1`, whereas the main text at `main.tex:1230,1244` correctly computes `y = 0 + (-1) = -1` and `S(-1) = 3/7`; (ii) in `main.tex:868–869`, at `β = 0` (`α⋆ > 0`), rational pricing alone leaves `S_2(2, 2)` unconstrained in `[0, 1]` since `(2, 2)` has probability `0`, while insider optimality at `(1, 1, 1)` still constrains `S_2(2, 2)`.)*

## Scope & Module Overview

All paper-specific definitions and proofs live inside `namespace Papers.arxiv_2312_00904`, re-exported via [`Papers/arxiv_2312_00904/`](Papers/arxiv_2312_00904/). A reusable prerequisite on uniform weak convergence over equicontinuous families (Rao 1962, Theorem 3.2; paper Appendix `lemma:rao_theorem`) is formalized in [`PaperLib/Probability/WeakConvergence/RaoEquicontinuous.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/WeakConvergence/RaoEquicontinuous.lean).

### Paper Modules (`Papers/arxiv_2312_00904/`)

1. [`DiscreteDefs.lean`](Papers/arxiv_2312_00904/DiscreteDefs.lean) — Section 2.1–2.4 extensive-form Kyle game `DiscreteKyleGame`, refining information partitions, game tree `(𝕋, E)`, behaviour strategies `Ξ`, completely mixed strategies `Ξ⁰`, `ε`-perturbed strategies `Ξ^ε`, pricing systems `𝒮`, rational pricing `IsRationalPricing`, Kyle equilibrium `IsKyleEquilibrium`, belief systems `ℳ`, rational and consistent beliefs, subgame optimality `IsSubgameOptimal`, `IsSequentialKyleEquilibrium`, and perturbed correspondence `perturbedCorr` (`F^ε`).
2. [`MixedStrategies.lean`](Papers/arxiv_2312_00904/MixedStrategies.lean) — Remark `25.6.2024.3` & Equation `27.6.2024.1`: mixed strategies `Ξ^m`, realisation equivalence (`realisationProb_behaviourToMixedStrategy`, Kuhn's theorem `exists_behaviourStrategy_realisationEquiv`), and `kyleEquilibrium_iff_fixedPoint_mixedBestReply` (`F^m` fixed-point characterisation).
3. [`SequentialEquilibrium.lean`](Papers/arxiv_2312_00904/SequentialEquilibrium.lean) — Section 2.3–2.4 existence proofs: `lemma_fixed_point` (`\label{lemma:fixed_point}` via `GameTheory.kakutani_fixed_point`), `lemma_subgame_optimal`, `lemma_sequential_equilibrium_limit`, `theorem_sequential_Kyle_equilibrium`, and `theorem_discrete_trade`.
4. [`MinimalistPoly.lean`](Papers/arxiv_2312_00904/MinimalistPoly.lean) — Finite-game coordinate reduction and exact rational-function / degree-7 polynomial analysis (`plot1.table`, `plot2.table`, `minimalistIndiffPoly`, `existsUnique_root_minimalistIndiffPoly_Icc`) for Example `example:no_pure_equilibrium`.
5. [`DiscreteExamples.lean`](Papers/arxiv_2312_00904/DiscreteExamples.lean) — Remark `remark:social_system` (`allowedRationalPrices`, `remark_social_system`) and the pure-strategy non-existence part of Example `example:no_pure_equilibrium` (`no_pure_equilibrium` for `0 < ε ≤ 3/16` and Figure 2(a) equal-weight node `(0, 1)^\star`).
6. [`DiscreteMixedExample.lean`](Papers/arxiv_2312_00904/DiscreteMixedExample.lean) — Mixed-strategy equilibrium family at `ε = 1/8` (`minimalistMixedStrategy`, `minimalistRationalPrice`, `indifference_poly_at_one_eighth`, `exists_mixed_kyle_equilibrium_one_eighth` with `α⋆ ∈ (3/4, 4/5)`) for Example `example:no_pure_equilibrium`.
7. [`SinglePeriodStructure.lean`](Papers/arxiv_2312_00904/SinglePeriodStructure.lean) — Section 3 single-period equilibrium structure: `SinglePeriodGridAssump` & `singlePeriodGridAssump_iff_convexHull` (Assumption `24.8.2023.2`), `lemma_14_8_2023_1` (`\label{14.8.2023.1}`, parts (i)–(iv)), and `theorem_single_period_structure` (`\label{theorem:single_period_structure}`, buy and sell bounds `6 + 6 / ζ({±1})`).
8. [`SinglePeriodExamples.lean`](Papers/arxiv_2312_00904/SinglePeriodExamples.lean) — Section 3 examples and remarks: `example_boundary_equilibrium` (unnumbered example on `E_X = {-2n, ..., 2n}`), `remark_boundary_dependence`, and `example_S_not_monotone_exists` / `example_S_not_monotone_unique` (`\label{example:S_not_monotone}`, Figure 3, unique equilibrium with `S(1) = 3/4 < 13/16 = S(0)`).
9. [`ContinuousDefs.lean`](Papers/arxiv_2312_00904/ContinuousDefs.lean) — Section 4 continuous-state single-period Kyle game `ContinuousKyleModel` (`E_V = [0, 1]`, `E_Z = [-1, 1]`, `ζ ≪ λ`, `E_X = [xLo, xHi]`), Young-measure strategies `IsContinuousStrategy`, `IsContinuousPrice`, `contExpectedUtility`, `IsContinuousRationalPricing`, `IsContinuousKyleEquilibrium`, `NarrowTendsto`, and dyadic discretisation `dyadicFloor`, `XiDisc`, `PriceDisc`, `discGame`.
10. [`ContinuousBridge.lean`](Papers/arxiv_2312_00904/ContinuousBridge.lean) — Section 4.1 dyadic π-system (`dyadicPiSystem`), discrete-to-continuous strategy and price embeddings (`embedDiscStrategy`, `embedDiscPrice`, `projectDiscStrategy`), and `discGame_equilibrium_embed`.
11. [`ContinuousConvergence.lean`](Papers/arxiv_2312_00904/ContinuousConvergence.lean) — Appendix `lemma_rao_theorem`, `lemma_approximation_narrow_topology`, and `lemma_convergence_utilities`.
12. [`ContinuousEquilibrium.lean`](Papers/arxiv_2312_00904/ContinuousEquilibrium.lean) — Main Section 4 equilibrium existence theorem `theorem_continuous_trade` (`\label{theorem:continuous_trade}` via Balder weak-strong compactness + disintegration and Delbaen–Schachermayer forward convex combinations), Remark `17.6.2024.1`, and non-vacuity witness `exists_continuousKyleModel`.

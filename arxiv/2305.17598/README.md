# Overlapping and Robust Edge-Colored Clustering in Hypergraphs (`arXiv:2305.17598`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of all
mathematical definitions, approximation guarantees, LP rounding analyses, integrality-gap
constructions, parameterized hardness reductions, fixed-parameter tractable algorithms, and
kernelization theorems in Sections 2–5 of Alex Crane, Brian Lavallee, Blair D. Sullivan, and
Nate Veldt, *Overlapping and Robust Edge-Colored Clustering in Hypergraphs* (`arXiv:2305.17598`).
All theorems are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`). The empirical evaluation on real-world datasets in Section 6 is outside the scope of
mathematical formalization.

## Source & Attribution

- **Title**: *Overlapping and Robust Edge-Colored Clustering in Hypergraphs*
- **Author(s)**: Alex Crane, Brian Lavallee, Blair D. Sullivan, Nate Veldt
- **Copyright**: Copyright © 2023 Alex Crane, Brian Lavallee, Blair D. Sullivan, Nate Veldt
- **Source**: https://arxiv.org/abs/2305.17598 (`arXiv:2305.17598v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.arxiv_2305_17598` and are re-exported by
`Papers/arxiv_2305_17598/`. The hypergraph model builds directly on
`PaperLib.Combinatorics.Hypergraph.MultiHypergraph`, and all parameterized complexity statements
use `Cslib.Complexity.{FPT, XP, WHard, FptReducible, HasKernel, SetCover, IndependentSet, Graph}`
together with `CslibFrontier` multi-tape polynomial-time Turing machine infrastructure and
`WCS`/`W`-hierarchy theorems.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2305_17598/Defs.lean` | Edge-colored hypergraphs, degree/chromatic-degree/rank invariants, Local/Global/Robust ECC colorings and optima, edge-deletion characterizations, and binary-encoded decision languages `LocalECC`, `GlobalECC`, `RobustECC`. |
| `Papers/arxiv_2305_17598/Greedy.lean` | Figure 1 greedy algorithms (`EdgeColoredHypergraph.greedyLocal`, `EdgeColoredHypergraph.greedyGlobal`, `EdgeColoredHypergraph.greedyRobust`), linear penalty bounds, and Theorem 4.1 (`r`-approximation for all three variants). |
| `Papers/arxiv_2305_17598/LinearProgram.lean` | LP relaxations (5), (6), (11), threshold rounding (7)–(10), Theorems 4.2–4.4 (bicriteria and single-criteria guarantees), and the 4-node `b = 1` Robust ECC integrality gap. |
| `Papers/arxiv_2305_17598/SetCoverW2HardCore.lean` | Polynomial-time fpt-reduction construction from weighted weft-2 circuit satisfiability (`WCS 2 d`) to `Cslib.Complexity.SetCover`. |
| `Papers/arxiv_2305_17598/SetCoverW2Hard.lean` | Unconditional proof of `SetCover_w2Hard : WHard 2 encSetCover Prod.snd SetCover`. |
| `Papers/arxiv_2305_17598/PartialVertexCover.lean` | `PartialVertexCover` decision problem and unconditional `W[1]`-hardness (`PartialVertexCover_w1Hard`) by degree-regularizing reduction from `IndependentSet`. |
| `Papers/arxiv_2305_17598/Hardness.lean` | Theorems 5.1–5.3 (`LocalECC_w2Hard`, `LocalECC_w1Hard`, `GlobalECC_w1Hard`, `RobustECC_w1Hard`). |
| `Papers/arxiv_2305_17598/FPTCore.lean` | Shared polynomial-time bitmask/list combinators and Section 5 `XP` membership in `t` (`LocalECC_mem_XP`, `GlobalECC_mem_XP`, `RobustECC_mem_XP`). |
| `Papers/arxiv_2305_17598/FPT.lean` | Shared path-simulation padding lemma (`mem_FPT_of_pad`), Theorem 5.4 (`LocalECC_mem_FPT`), and Theorem 5.6 (`RobustECC_mem_FPT`). |
| `Papers/arxiv_2305_17598/FPTGlobal.lean` | 4-way conflict-branching algorithm proving Theorem 5.5 (`GlobalECC_mem_FPT`). |
| `Papers/arxiv_2305_17598/Kernelization.lean` | Theorem 5.7 easy-node removal rules, exact `r * t` and `r * t + b` vertex bounds, polynomial-time vertex kernels, formal `HasKernel` certificates, and concrete non-degenerate witnesses. |

## Formalized Results

| Paper Item (`main.tex`) | Lean Declaration(s) (`namespace Papers.arxiv_2305_17598`) |
| :--- | :--- |
| Standard ECC equivalence (`b = 1` Local / `b = 0` Global & Robust, §3) | `EdgeColoredHypergraph.optLocalMistakes_one_eq_optGlobalMistakes_zero`, `EdgeColoredHypergraph.optGlobalMistakes_zero_eq_optRobustMistakes_zero` |
| Theorem 4.1 (`main.tex:502`): greedy `r`-approximation for Local, Global, and Robust ECC | `EdgeColoredHypergraph.greedyLocal_r_approx`, `EdgeColoredHypergraph.greedyGlobal_r_approx`, `EdgeColoredHypergraph.greedyRobust_r_approx` |
| Theorem 4.2 (`thm:LLP`, `main.tex:526`): Local ECC LP `(1/(1-ρ), 1/ρ - 1/b)` bicriteria approximation + corollaries (`main.tex:538`) | `localLP_bicriteria_approx`, `localLP_single_criteria_approx`, `localLP_half_approx` |
| Threshold rounding properties (8)–(10) (`main.tex:569–576`) | `le_thresholdRound_add`, `thresholdRound_le_add`, `thresholdRound_le_div` |
| Theorem 4.3 (`thm:GLP`, `main.tex:578`): Global ECC LP `((b+2)/(1-δ) + 1, 1/δ)` bicriteria approximation + `δ = 1/2` corollary (`main.tex:597`) | `globalLP_bicriteria_approx`, `globalLP_bicriteria_approx_padded`, `globalLP_half_approx` |
| Theorem 4.4 (`thm:RLP`, `main.tex:620`): Robust ECC LP `(2/(1-2ε), 1/ε)` bicriteria approximation + `ε ∈ {1/3, 1/4}` corollaries (`main.tex:631`) | `robustLP_bicriteria_approx`, `robustLP_bicriteria_approx_padded`, `robustLP_one_third_approx`, `robustLP_one_fourth_approx` |
| Robust ECC LP unbounded integrality gap (`main.tex:632`) | `robustLP_unbounded_integrality_gap` |
| Section 5 XP remark (`main.tex:644`): Local, Global, and Robust ECC are in `XP` in `t` | `LocalECC_mem_XP`, `GlobalECC_mem_XP`, `RobustECC_mem_XP` |
| Cited hardness foundations (`main.tex:654, 707`): `SetCover` is `W[2]`-hard and `PartialVertexCover` is `W[1]`-hard | `SetCover_w2Hard`, `PartialVertexCover_w1Hard` |
| Theorem 5.1 (`thm:loecc-w2`, `main.tex:672`): Local ECC is `W[2]`-hard (and `W[1]`-hard) in `t` | `fptReducible_SetCover_LocalECC`, `LocalECC_w2Hard`, `LocalECC_w1Hard` |
| Theorem 5.2 (`thm:goecc-w1`, `main.tex:713`): Global ECC is `W[1]`-hard in `t` | `fptReducible_PartialVertexCover_GlobalECC`, `GlobalECC_w1Hard` |
| Theorem 5.3 (`thm:recc-w1`, `main.tex:743`): Robust ECC is `W[1]`-hard in `t` | `fptReducible_PartialVertexCover_RobustECC`, `RobustECC_w1Hard` |
| Theorem 5.4 (`main.tex:756`): Local ECC is in `FPT` with respect to `t + b` | `LocalECC_mem_FPT` |
| Theorem 5.5 (`thm:goecc-fpt`, `main.tex:770`): Global ECC is in `FPT` with respect to `t + b` | `GlobalECC_mem_FPT` |
| Theorem 5.6 (`thm:recc-fpt`, `main.tex:786`): Robust ECC is in `FPT` with respect to `t + b` | `RobustECC_mem_FPT` |
| Theorem 5.7 (`thm:kernels`, `main.tex:800`): easy-node vertex kernels with `r * t` (Local) and `r * t + b` (Global / Robust) vertices + formal `HasKernel` certificates | `removeEasyNodesLocal_mem_iff`, `removeEasyNodesLocal_verts_card_le`, `localVertexKernel_mem_iff`, `localVertexKernel_verts_card_le`, `computableInPolyTime_localVertexKernel`, `removeEasyNodesGlobalRobust_mem_GlobalECC_iff`, `removeEasyNodesGlobalRobust_verts_card_le_of_GlobalECC`, `removeEasyNodesGlobalRobust_mem_RobustECC_iff`, `removeEasyNodesGlobalRobust_verts_card_le_of_RobustECC`, `globalVertexKernel_mem_GlobalECC_iff`, `globalVertexKernel_mem_RobustECC_iff`, `globalVertexKernel_verts_card_le`, `computableInPolyTime_globalVertexKernel`, `LocalECC_hasKernel`, `GlobalECC_hasKernel`, `RobustECC_hasKernel` |

## Modeling & Conventions

- **Decision problem phrasing (`main.tex:640`)**: The optimization objectives and proofs in
  Sections 5.1–5.2 use `|X| ≤ t` deleted hyperedges (`HasLocalSolution`, `HasGlobalSolution`,
  `HasRobustSolution`), which agrees with `|X| = t` whenever `t ≤ |E|` because deleting additional
  hyperedges preserves satisfiability.
- **LP (11) variables (`main.tex:608`)**: Equation (11) for Robust ECC includes a line `y_v ≥ 0`
  whose variable does not occur elsewhere in LP (11); `RobustLPSolution` tracks the active
  variables `(x_v^c, x_e, z_v)` directly.
- **Rounding empty vertex sets in Theorems 4.3 and 4.4 (`main.tex:578, 620`)**: Threshold rounding
  (`x_v^c < ρ_v` or `x_v^c < 1/2`) can leave some vertices with `∅` colors; both the raw rounded
  assignments (`globalLPRound`, `robustLPRound`) and their 1-color-padded completions
  (`globalLPRoundPadded`, `robustLPRoundPadded`, assigning an arbitrary palette color to any
  uncolored vertex at zero extra budget or mistake cost) are proved to satisfy the stated bicriteria
  guarantees.
- **Vertex kernel edge case (`main.tex:800`)**: On every YES-instance, removing easy nodes yields
  strictly at most `r * t` vertices for Local ECC and at most `r * t + b` vertices for Global and
  Robust ECC. When turning easy-node removal into a total polynomial-time kernel
  (`localVertexKernel`, `globalVertexKernel`), NO-instances exceeding the threshold are mapped to a
  1-vertex NO-instance (`max (r * t) 1` and `max (r * t + b) 1` vertices in all cases, matching
  `r * t` and `r * t + b` whenever the bound is positive or on every YES-instance).

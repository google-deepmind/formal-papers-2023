# Introduction to Robust Power Domination (`arXiv:2305.13430v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of *Introduction to Robust Power
Domination* by Beth Bjorkman and Esther Conrad (`arXiv:2305.13430v1`). Every definition,
observation, remark, proposition, theorem, corollary, and concrete example in the paper is
formalized on Mathlib's `SimpleGraph` carrier and proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

**Paper**: Beth Bjorkman and Esther Conrad, *Introduction to Robust Power Domination*,
`arXiv:2305.13430v1`.

None.

## Source & Attribution

- **Title**: *Introduction to Robust Power Domination*
- **Author(s)**: Beth Bjorkman, Esther Conrad
- **Copyright**: Copyright © 2023 Beth Bjorkman, Esther Conrad (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13430 (`arXiv:2305.13430v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`/`## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

### Paper Modules (`namespace Papers.arxiv_2305_13430`)

- `Papers/arxiv_2305_13430/`: Umbrella module re-exporting all five paper modules.
- `Papers/arxiv-2305.13430/Defs.lean`: Section 1 (`S_{16}` motivating example) and Section 2
  preliminaries (`k`-robust power dominating multisets `IsRobustPowerDominatingSet`,
  `robustPowerDominationNumber`, vertex-fault-tolerant power domination
  `IsFaultTolerantPowerDominatingSet` and `faultTolerantPowerDominationNumber`, the uniform
  power-dominating-set parameter `maxUniformPowerDomSetSize`, terminal paths/cycles, Observations
  2.2–2.3, Propositions 2.4–2.7, and Corollary 2.8).
- `Papers/arxiv-2305.13430/GeneralBounds.lean`: Section 3 general step bounds, degree-at-least-3
  support reduction, and exact multiplicity `(k + 1)` at vertices with two distinct terminal paths
  or a terminal cycle (Propositions 3.1, 3.3, 3.5; Corollary 3.2; Observation 3.4).
- `Papers/arxiv-2305.13430/UniformBounds.lean`: Section 3 extremal order bounds (Theorem 3.6 of
  Zhao, Kang, and Chang; Corollary 3.7) and general upper bounds in terms of `s(G)` (Definition
  3.8 examples, Proposition 3.9, Theorem 3.10, slope and asymptotic strictness comparisons, and
  Corollary 3.11).
- `Papers/arxiv-2305.13430/CompleteBipartite.lean`: Section 4 robust power domination of complete
  bipartite graphs `K_{n,m}` (Observation 4.1, Remark 4.2, Theorems 4.3–4.6, the `K_{4,6}`
  non-tightness example `γ̈_P^4(K_{4,6}) > 7`, and Corollary 4.7).
- `Papers/arxiv-2305.13430/Trees.lean`: Section 5 robust power domination of finite trees via
  spider covers (Theorems 5.1 and 5.2).

### Supporting `PaperLib` Modules

- `PaperLib/Combinatorics/PowerDomination/SpiderCover.lean`: Low-degree zero-forcing
  propagation, power domination of complete bipartite graphs and stars, spiders, spider covers,
  `SimpleGraph.spiderNumber`, and Haynes–Hedetniemi–Hedetniemi–Henning (2002, Theorem 12)
  `SimpleGraph.IsTree.powerDomNumber_eq_spiderNumber`.
- `PaperLib/Combinatorics/PowerDomination/ExtremalBase.lean`: The Zhao–Kang–Chang graph family
  (`SimpleGraph.zkcGraph`, `SimpleGraph.IsZKCGraph`), induced zero-forcing lifting, cut-set
  partition bounds, and order `≤ 6` extremal classification.
- `PaperLib/Combinatorics/PowerDomination/ExtremalCut.lean`: Extremal dominating/prescribed-PMU
  witnesses and single-vertex cut reduction and gluing for `IsZKCGraph`.
- `PaperLib/Combinatorics/PowerDomination/Extremal.lean`: Complete proof of Zhao, Kang, and
  Chang (2006, Theorem 3), `SimpleGraph.three_mul_powerDomNumber_le_natCard` and
  `SimpleGraph.three_mul_powerDomNumber_eq_natCard_iff`.

## Paper-to-Lean Correspondence

| Paper Reference | Description | Module & Lean Declaration(s) |
| :--- | :--- | :--- |
| Section 1 Example (`3.intro.tex`) | Separation on the 16-vertex star `S_{16}`: `γ_P^1(S_{16}) = 15`, `γ̈_P^1(S_{16}) = 2` | `Defs.lean`: `faultTolerantPowerDominationNumber_star16`, `robustPowerDominationNumber_star16` |
| Section 2 (`4.preliminaries.tex`) | Power domination closure, forcing chains, `γ_P(G)`, and vertex-fault-tolerant power domination `γ_P^k(G)` | `PaperLib/.../Basic.lean`: `SimpleGraph.powerDomStep`, `SimpleGraph.powerDomClosure`, `SimpleGraph.IsPowerDominatingSet`, `SimpleGraph.powerDomNumber`; `Defs.lean`: `IsFaultTolerantPowerDominatingSet`, `faultTolerantPowerDominationNumber` |
| Definition 2.1 | `k`-robust power dominating multiset and `γ̈_P^k(G)` | `Defs.lean`: `IsRobustPowerDominatingSet`, `robustPowerDominationNumber`, `IsMinRobustPowerDominatingSet` |
| Observation 2.2 (1) (`obs:compare`) | `γ̈_P^0(G) = γ_P^0(G) = γ_P(G)` | `Defs.lean`: `robustPowerDominationNumber_zero`, `faultTolerantPowerDominationNumber_zero` |
| Observation 2.2 (2) (`obs:compare`) | `γ̈_P^k(G) ≤ γ_P^k(G)` when `γ_P^k(G)` is defined | `Defs.lean`: `robustPowerDominationNumber_le_faultTolerantPowerDominationNumber` |
| Observation 2.2 (3) (`obs:compare`) | `γ_P(G) = 1 ↔ γ̈_P^k(G) = k + 1` | `Defs.lean`: `powerDomNumber_eq_one_iff_robust` |
| Observation 2.3 | Every vertex in a `γ̈_P^k`-set has multiplicity at most `k + 1` | `Defs.lean`: `count_le_succ_of_isMinRobustPowerDominatingSet` |
| Proposition 2.4 (`prop:nestedceil`) | `⌈(⌈x⌉ + m) / n⌉ = ⌈(x + m) / n⌉` for `n > 0` | `Defs.lean`: `ceil_ceil_add_div_eq` |
| Proposition 2.5 (`prop:ceiltofloor`) | `⌈a / b⌉ = ⌊(a - 1) / b⌋ + 1` for `b > 0` | `Defs.lean`: `ceil_div_eq_floor_sub_one_div_add_one` |
| Proposition 2.6 | `⌈-x⌉ = -⌊x⌋` | `Defs.lean`: `ceil_neg_eq_neg_floor` |
| Proposition 2.7 (`prop:sumofceil`) | `⌈x⌉ + ⌈y⌉ - 1 ≤ ⌈x + y⌉` | `Defs.lean`: `ceil_add_ceil_sub_one_le` |
| Corollary 2.8 (`cor:multceil`) | `a · ⌈x⌉ - (a - 1) ≤ ⌈a · x⌉` for `a ∈ ℤ⁺` | `Defs.lean`: `nat_mul_ceil_le_ceil_mul` |
| Proposition 3.1 (`prop:plusone`) | `γ̈_P^{k+1}(G) ≥ γ̈_P^k(G) + 1` | `GeneralBounds.lean`: `robustPowerDominationNumber_succ_ge` |
| Corollary 3.2 | `γ̈_P^{k + ℓ}(G) ≥ γ̈_P^k(G) + ℓ` | `GeneralBounds.lean`: `robustPowerDominationNumber_add_le` |
| Proposition 3.3 (`prop:basicbounds`) | `γ_P(G) + k ≤ γ̈_P^k(G) ≤ (k + 1) · γ_P(G)` | `GeneralBounds.lean`: `powerDomNumber_add_le_robust`, `robust_le_succ_mul_powerDomNumber`, `basic_robust_bounds` |
| Observation 3.4 (`obs:deg3`) | Existence of a `γ̈_P^k`-set supported on vertices of degree `≥ 3` when `Δ(G) ≥ 3` | `GeneralBounds.lean`: `exists_isMinRobustPowerDominatingSet_deg_ge_three` |
| Proposition 3.5 (1)–(2) (`prop:twotermpathsortermcycle`) | Terminal paths and terminal cycles force multiplicity `k + 1` | `Defs.lean`: `IsTerminalPath`, `IsTerminalCycle`; `GeneralBounds.lean`: `count_eq_succ_of_two_terminal_paths`, `count_eq_succ_of_two_distinct_terminal_paths`, `count_eq_succ_of_terminal_cycle` |
| Theorem 3.6 (`thm:powdomnover3`) | `γ_P(G) ≤ n / 3` with equality iff `G ∈ 𝒯 ∪ {K_{3,3}}` (Zhao–Kang–Chang 2006) | `UniformBounds.lean`: `powerDomNumber_le_card_div_three`, `powerDomNumber_eq_card_div_three_iff` |
| Corollary 3.7 | `γ̈_P^k(G) ≤ (k + 1) · (n / 3)`, with equality iff `G ∈ 𝒯 ∪ {K_{3,3}}` (`k = 0`) or `G ∈ 𝒯` (`k ≥ 1`) | `UniformBounds.lean`: `three_mul_robustPowerDominationNumber_le`, `robustPowerDominationNumber_le_succ_mul_card_div_three`, `robustPowerDominationNumber_eq_succ_mul_card_div_three_zero_iff`, `three_mul_robustPowerDominationNumber_eq_pos_iff`, `robustPowerDominationNumber_eq_succ_mul_card_div_three_pos_iff` |
| Definition 3.8 & Examples | Uniform power-dominating-set size `s(G)` and `s(S_{16}) = 16`, `s(K_{3,3}) = 6`, `s(K_{3,m}) = 4` (`m ≥ 4`) | `Defs.lean`: `maxUniformPowerDomSetSize`; `UniformBounds.lean`: `maxUniformPowerDomSetSize_star16`, `maxUniformPowerDomSetSize_K33`, `maxUniformPowerDomSetSize_K3m` |
| Proposition 3.9 (`prop:kleqbigpds`) | `γ̈_P^k(G) = γ_P(G) + k` for `k ≤ s(G) - γ_P(G)` | `UniformBounds.lean`: `robustPowerDominationNumber_eq_add_of_le_maxUniform` |
| Theorem 3.10 (`thm:gpQbound`) & Prose Comparisons | `γ̈_P^k(G) ≤ ⌈s(G)(k + γ_P(G) - 1) / (s(G) - γ_P(G) + 1)⌉` (`2 ≤ γ_P(G) < s(G)`), slope `< γ_P(G)`, and strict improvement for large `k` | `UniformBounds.lean`: `robustPowerDominationNumber_le_ceil_uniform`, `uniform_slope_lt_powerDomNumber`, `exists_threshold_robust_lt_succ_mul_powerDomNumber` |
| Corollary 3.11 (`cor:2Qbound`) | `γ̈_P^k(G) ≤ ⌈s(G)(k + 1) / (s(G) - 1)⌉` when `γ_P(G) = 2 < s(G)` | `UniformBounds.lean`: `robustPowerDominationNumber_le_ceil_uniform_of_eq_two` |
| Observation 4.1 (`obs:bip_pow_set`) | Necessary condition for power dominating sets in `K_{n,m}` | `CompleteBipartite.lean`: `isPowerDominatingSet_completeBipartiteGraph_cases`; `SpiderCover.lean`: `SimpleGraph.isPowerDominatingSet_completeBipartiteGraph_iff` |
| Remark 4.2 (`rem:rev_pigeonhole`) | Reverse pigeonhole principle | `CompleteBipartite.lean`: `reverse_pigeonhole` |
| Theorem 4.3 (`thm:k33`) | `γ̈_P^k(K_{3,3}) = k + ⌊k / 5⌋ + 2` | `CompleteBipartite.lean`: `robustPowerDominationNumber_K33` |
| Theorem 4.4 (`thm:k3bgeqk/3+3`) | `γ̈_P^k(K_{3,m}) = k + ⌊k / 3⌋ + 2` for `m ≥ ⌊k / 3⌋ + 3` | `CompleteBipartite.lean`: `robustPowerDominationNumber_K3m` |
| Theorem 4.5 (`thm:bipartite_lower`) | General lower bound on `γ̈_P^k(K_{n,m})` for `m ≥ n ≥ 4` | `CompleteBipartite.lean`: `robustPowerDominationNumber_completeBipartiteGraph_ge` |
| Section 4 Example (`6.complete_bipartite.tex`) | Non-tightness of Theorem 4.5: `γ̈_P^4(K_{4,6}) > 7` | `CompleteBipartite.lean`: `robustPowerDominationNumber_K46_four_gt_seven` |
| Theorem 4.6 (`thm:bipartite_upper`) | General upper bound on `γ̈_P^k(K_{n,m})` for `m ≥ n ≥ 4` | `CompleteBipartite.lean`: `robustPowerDominationNumber_completeBipartiteGraph_le` |
| Corollary 4.7 (`bipartite_balanced`) | Exact formula for balanced `γ̈_P^k(K_{n,n})` (`n ≥ 4`) | `CompleteBipartite.lean`: `robustPowerDominationNumber_completeBipartiteGraph_balanced` |
| Theorem 5.1 (`thm:treeshhhh02`) | `γ_P(T) = sp(T)` for every finite tree `T` (Haynes et al. 2002) | `Trees.lean`: `powerDomNumber_tree_eq_spiderNumber`; `SpiderCover.lean`: `SimpleGraph.IsTree.powerDomNumber_eq_spiderNumber` |
| Theorem 5.2 (`thm:trees`) | `γ̈_P^k(T) = (k + 1) · sp(T)` for every finite tree `T` | `Trees.lean`: `robustPowerDominationNumber_tree` |

*Notes on scope*: Section 6 (`8.end.tex`, *Conclusion*) states only open questions for future work
and contains no mathematical claims or definitions. Lines 68–196 of `7.trees.tex` (together with
`tree_pic.tex`) are commented out in the original LaTeX source. No mathematical errata were found;
see `## Formalization Notes` (`None.`).

# Formalization of Choi & Park (2023): *The minimal spectral radius with given independence number*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This document records mathematical inaccuracies found in the compiled text of Jinwon Choi and Jooyeon Park, *The minimal spectral radius with given independence number* (`arXiv:2304.06290`, `main.tex`), together with formalized counterexamples and adjusted formulations. All main results of the paper (including Theorem 1.1, Remark 1.2, Lemma 3.10, Theorem 4.2, Theorem 4.4, and Propositions 4.6–4.8) remain true under the amended statements.

### 1. Lemma 2.7 (`\label{b30}`, `main.tex`, lines 154–156): Omitted edge $v''w_1$ in the definition of $G'$

- **Compiled statement**: Let $G$ be a connected graph with Perron vector $x$, $vw_1$ a cut edge of $G$, $N_G(v) = \{w_1, w_2, \dots, w_t\}$ ($t \ge 3$), and $x_{w_1} = \min_{w \in N_G(v)} x_w$. The text defines $G'$ by replacing $v$ with two new vertices $v', v''$ and adding new edges $v'w_1, v'w_2, \dots, v'w_s$ and $v''w_{s+1}, \dots, v''w_t$ ($2 \le s \le t - 1$), asserting $\rho(G') \le \rho(G)$ with equality if and only if $t = 3$ and $x_{w_1} = x_{w_2} = x_{w_3}$.
- **Inaccuracy**: The text omits the edge $v''w_1$ connecting $v''$ to the cut-edge neighbor $w_1$ (note that Figure 3(b) on `main.tex`, line 422 includes the edge $v''w_1$ when applying Lemma 2.7 to prove Lemma 3.10). Without $v''w_1$, $G'$ is disconnected into two components and the equality characterization fails.
- **Formalized counterexample**: `Papers.arxiv_2304_06290.lem27_without_cut_edge_counterexample` in `Papers/arxiv_2304_06290/Preliminaries.lean`. On the star graph $G = K_{1,3}$ (`starGraphThree`) with $v = 0$, $w_1 = 1$, $S_1 = \{1, 2\}$, $S_2 = \{3\}$, all hypotheses of Lemma 2.7 hold ($G$ is connected, $vw_1$ is a cut edge, $t = 3$, and $x_{w_1} = x_{w_2} = x_{w_3}$), yet the graph `splitVertexWithoutCutEdge` (without $v''w_1$) is isomorphic to $P_3 \sqcup P_2$ and has $\rho(G') = \sqrt{2} < \sqrt{3} = \rho(G)$.
- **Formalization**: Include the edge $v''w_1$ in $G'$ (`splitVertexAtCutEdge`, matching Figure 3(b) and the cited source Hu–Huang–Lou). With this edge present, `adjSpectralRadius_splitVertexAtCutEdge_le` proves the exact inequality $\rho(G') \le \rho(G)$ together with the exact equality characterization ($t = 3$ and $x_w = x_{w_1}$ for all $w \in N_G(v)$), which directly yields Lemma 3.10 (`adjSpectralRadius_dumbbellBicyclic_step_le` in `BicyclicStep.lean`).

### 2. Lemma 3.3(1) (`\label{p&c}`, `main.tex`, line 270): Spread ordering of $\rho(P(m, p, q))$

- **Compiled statement**: "If $m + p + q$ is fixed, $\rho(P(m, p, q))$ decreases as $\max(m, p, q) - \min(m, p, q)$ decreases."
- **Inaccuracy**: For three path lengths with fixed sum, $\max(m, p, q) - \min(m, p, q)$ does not determine a total order on $\rho(P(m, p, q))$. Specifically, for $m + p + q = 13$, the triple $(1, 6, 6)$ has smaller spread $\max - \min = 5$ than $(2, 3, 8)$ which has $\max - \min = 6$, yet $\rho(P(2, 3, 8)) < \rho(P(1, 6, 6))$.
- **Formalized counterexample**: `Papers.arxiv_2304_06290.lem33_spread_order_counterexample` in `Papers/arxiv_2304_06290/BicyclicExtremal.lean`, proving rigorously that `1 + 6 + 6 = 2 + 3 + 8`, `max 1 (max 6 6) - min 1 (min 6 6) < max 2 (max 3 8) - min 2 (min 3 8)`, and `(thetaBicyclic 2 3 8).adjSpectralRadius < (thetaBicyclic 1 6 6).adjSpectralRadius`.
- **Formalization**: Replace total-order spread monotonicity by pairwise balancing (`adjSpectralRadius_thetaBicyclic_balance_lt`: if $a + 2 \le c$, then $\rho(P(a + 1, b, c - 1)) < \rho(P(a, b, c))$) and the resulting majorization monotonicity (`adjSpectralRadius_thetaBicyclic_majorize`). This sharp statement yields the exact global minimum (`adjSpectralRadius_thetaBicyclic_ge_balanced`) and second-smallest minima (`adjSpectralRadius_thetaBicyclic_ge_mod0`, `adjSpectralRadius_thetaBicyclic_ge_mod4`), covering every downstream application of Lemma 3.3(1) in Sections 3 and 4.

## Source & Attribution

- **Title**: *The minimal spectral radius with given independence number*
- **Author(s)**: Jinwon Choi, Jooyeon Park
- **Copyright**: Copyright © 2023 Jinwon Choi, Jooyeon Park (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.06290 (`arXiv:2304.06290v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of `arXiv:2304.06290` (`main.tex`), determining the unique adjacency spectral-radius minimizers among all connected simple graphs of order $n$ and independence number $\lceil n / 2 \rceil - 1$ for all $n \ge 7$ (Theorem 1.1), together with the small-order cases $n = 3, 4, 5, 6$ (Remark 1.2) and every intermediate lemma, proposition, and theorem in Sections 2–4.

All declarations live in `namespace Papers.arxiv_2304_06290`, are built on canonical `SimpleGraph` and adjacency spectral-radius carriers from `Mathlib`, `TauCeti`, and `PaperLib`, and are proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms and no `sorry`.

Two statements in the compiled preprint (`Lemma 2.7` and `Lemma 3.3(1)`) contain minor mathematical inaccuracies as written; both are witnessed by formalized counterexamples and replaced by their exact amended statements, which suffice for the entire proof of Theorem 1.1. See `## Formalization Notes` for details.

## Module Map

- `Papers/arxiv_2304_06290/`: top-level umbrella re-exporting all modules below.
- `Papers/arxiv_2304_06290/Defs.lean`: graph classes $\mathbb{G}_{n,\alpha}$ (`IsInG`), $\mathbb{B}_n$ (`IsInB`), spectral-radius minimizers (`IsMinimizerInG`, `IsMinimizerInB`), ceiling arithmetic (Remark 4.5), and the bicyclic families $P(m,p,q)$ (`thetaBicyclic`), $C(m,q)$ (`coalescedCycles`), and $B(m,p,q)$ (`dumbbellBicyclic`) (Definition 3.1).
- `Papers/arxiv_2304_06290/Independence.lean`: independence bounds for trees, unicyclic graphs, paths, and cycles, and exact independence numbers of $C(m,q)$, $B(m,p,q)$, and $P(m,p,q)$ (Lemma 4.3).
- `Papers/arxiv_2304_06290/Preliminaries.lean`: Perron–Frobenius (Lemma 2.1), Cauchy interlacing (Lemma 2.2), edge deletion (Lemma 2.3), join upper bound (Theorem 2.4), edge rotation (Lemma 2.6), repaired vertex splitting at a cut edge (Lemma 2.7), and the counterexample for the literal Lemma 2.7 text (`lem27_without_cut_edge_counterexample`).
- `Papers/arxiv_2304_06290/SubdivisionStep.lean` & `Papers/arxiv_2304_06290/Subdivision.lean`: Hoffman–Smith strict spectral-radius decrease under subdividing an edge on an internal path or internal cycle when $\rho(G) > 2$ (Lemma 2.5).
- `Papers/arxiv_2304_06290/BicyclicCycles.lean`: subgraph containment (`ContainsSubgraph`), $\rho(G) \ge 2$ for non-trees with equality iff $G \cong C_n$ (Lemma 4.1), and mutual cycle disjointness in the absence of $C(m,q)$ and $P(m,p,q)$ subgraphs.
- `Papers/arxiv_2304_06290/BicyclicCore.lean`: the graph $\tilde{D}_n$ (Figure 1) with $\rho(\tilde{D}_n) = 2$, the complete Lemma 2.5 characterization excluding $\tilde{D}_n$, spanning bicyclic subgraph extraction, bicyclic 2-core classification, and iterated subdivision monotonicity for $C(m,q)$, $P(m,p,q)$, and $B(m,p,q)$.
- `Papers/arxiv_2304_06290/BicyclicStructure.lean`: strict smaller-theta extraction for proper supergraphs of $P(a,b,c)$ and induced dumbbell subgraph extraction when cycles are mutually disjoint.
- `Papers/arxiv_2304_06290/BicyclicHyperbolic.lean`: hyperbolic recurrence solutions along paths (Lemma 3.6), Perron vector symmetry and endpoint comparison on $B(m,p,q)$ (Remark 3.7), symmetric dumbbell comparison (Lemma 3.8), and dumbbell vs. coalesced-cycle comparison (Lemma 3.9).
- `Papers/arxiv_2304_06290/BicyclicStep.lean`: cospectrality $\rho(P(m,p,m)) = \rho(B(m,p,m))$ (Lemma 3.2), strict inequality $\rho(P(m,p,q)) < \rho(B(m,p,q))$ for $m \ne q$, and the cycle-bridge step inequality $\rho(B(m,p,q)) \ge \rho(B(m,p-1,q+2))$ (Lemma 3.10).
- `Papers/arxiv_2304_06290/BicyclicExtremal.lean`: balancing and majorization inequalities for $P(m,p,q)$ (amended Lemma 3.3(1)), spread monotonicity for $C(m,q)$ (Lemma 3.3(2)) and $B(m,p,q)$ (Lemma 3.4), and the counterexample to the total-order spread formulation of Lemma 3.3(1) (`lem33_spread_order_counterexample`).
- `Papers/arxiv_2304_06290/BicyclicMinimizer.lean`: spectral-radius minimizers in $\mathbb{B}_n$ (Lemma 3.5) and the unique minimizer in $\mathbb{G}_{n, \lceil n/2 \rceil - 1}$ for $n \equiv 2 \pmod 6$ (Theorem 4.4).
- `Papers/arxiv_2304_06290/Section4Propositions.lean`: spectral-radius lower bounds for $n \equiv 0, 4 \pmod 6$ according to whether $G$ contains $C(m,q)$ (Proposition 4.6), contains $P(m,p,q)$ (Proposition 4.7), or has mutually disjoint cycles (Proposition 4.8).
- `Papers/arxiv_2304_06290/SmallAndOddCases.lean`: odd-order minimizers (Theorem 4.2) and small-order completeness cases $n = 3, 4, 5, 6$ (Remark 1.2).
- `Papers/arxiv_2304_06290/MainTheorem.lean`: unique minimizers for $n \equiv 0, 4 \pmod 6$ and assembly of Theorem 1.1 (`main_theorem`) plus non-vacuity witness (`exists_isMinimizerInG_of_ge_seven`).

## Paper-to-Lean Index

| Paper Item (`main.tex`) | Lean Declaration(s) | Module |
| --- | --- | --- |
| Theorem 1.1 | `main_theorem`, `isMinimizerInG_of_mod_six_eq_zero`, `isMinimizerInG_of_mod_six_eq_four` | `MainTheorem.lean` |
| Remark 1.2 ($n \le 6$) | `isInG_three_one_iff`, `isMinimizerInG_three_one_iff`, `isInG_four_one_iff`, `isMinimizerInG_four_one_iff`, `isMinimizerInG_five_two_iff`, `isMinimizerInG_six_two_iff` | `SmallAndOddCases.lean` |
| Lemma 2.1 | `perronFrobenius_simple_pos`, `existsUnique_perronVec`, `perronFrobenius_subeig_lt` | `Preliminaries.lean` |
| Lemma 2.2 | `adjEigenvalues_induce_interlace`, `adjSpectralRadius_induce_le` | `Preliminaries.lean` |
| Lemma 2.3 | `adjSpectralRadius_deleteEdges_lt` | `Preliminaries.lean` |
| Theorem 2.4 | `adjSpectralRadius_le_join_complete_indep` | `Preliminaries.lean` |
| Lemma 2.5 & Fig. 1 | `tildeD`, `tildeD_adjSpectralRadius_eq_two`, `adjSpectralRadius_subdivideEdge_lt_of_isInternalPath_of_not_iso_tildeD`, `adjSpectralRadius_subdivideEdge_lt_of_isInternalCycle_of_connected` | `Subdivision.lean`, `BicyclicCore.lean` |
| Lemma 2.6 | `adjSpectralRadius_lt_rotateEdges_of_perronVec` | `Preliminaries.lean` |
| Lemma 2.7 (`\label{b30}`, repaired) | `splitVertexAtCutEdge`, `adjSpectralRadius_splitVertexAtCutEdge_le`, `lem27_without_cut_edge_counterexample` | `Preliminaries.lean` |
| Definition 3.1 | `thetaBicyclic`, `coalescedCycles`, `dumbbellBicyclic` | `Defs.lean` |
| Lemma 3.2 | `adjSpectralRadius_thetaBicyclic_eq_dumbbellBicyclic` | `BicyclicStep.lean` |
| Lemma 3.3(1) (`\label{p&c}`, repaired) | `adjSpectralRadius_thetaBicyclic_balance_lt`, `adjSpectralRadius_thetaBicyclic_majorize`, `adjSpectralRadius_thetaBicyclic_ge_balanced`, `lem33_spread_order_counterexample` | `BicyclicExtremal.lean` |
| Lemma 3.3(2) | `adjSpectralRadius_coalescedCycles_balance_lt`, `adjSpectralRadius_coalescedCycles_le_of_spread_le` | `BicyclicExtremal.lean` |
| Lemma 3.4 | `adjSpectralRadius_dumbbellBicyclic_balance_lt`, `adjSpectralRadius_dumbbellBicyclic_le_of_spread_le` | `BicyclicExtremal.lean` |
| Lemma 3.5 | `isMinimizerInB_iff_iso` | `BicyclicMinimizer.lean` |
| Lemma 3.6 | `pathDiffSol`, `pathDiffSol_recurrence`, `eq_pathDiffSol_of_recurrence` | `BicyclicHyperbolic.lean` |
| Remark 3.7 | `dumbbellBicyclic_perronVec_eq_pathDiffSol`, `dumbbellBicyclic_branch_eqs`, `dumbbellBicyclic_endpoint_comparison` | `BicyclicHyperbolic.lean` |
| Lemma 3.8 | `adjSpectralRadius_dumbbellBicyclic_symm_lt` | `BicyclicHyperbolic.lean` |
| Lemma 3.9 | `adjSpectralRadius_dumbbellBicyclic_lt_coalescedCycles` | `BicyclicHyperbolic.lean` |
| Lemma 3.10 | `adjSpectralRadius_dumbbellBicyclic_step_le` | `BicyclicStep.lean` |
| Lemma 4.1 | `two_le_adjSpectralRadius_of_not_isTree` | `BicyclicCycles.lean` |
| Theorem 4.2 | `isMinimizerInG_of_odd` | `SmallAndOddCases.lean` |
| Lemma 4.3 | `indepNum_coalescedCycles`, `indepNum_dumbbellBicyclic`, `indepNum_thetaBicyclic` | `Independence.lean` |
| Theorem 4.4 | `isMinimizerInG_of_mod_six_eq_two` | `BicyclicMinimizer.lean` |
| Remark 4.5 | `odd_ceil_third_and_eq_of_mod_six_eq_two`, `even_ceil_third_and_eq_of_mod_six_eq_zero`, `even_ceil_third_and_eq_of_mod_six_eq_four` | `Defs.lean` |
| Proposition 4.6 | `adjSpectralRadius_gt_of_contains_coalescedCycles_mod0`, `adjSpectralRadius_gt_of_contains_coalescedCycles_mod4` | `Section4Propositions.lean` |
| Proposition 4.7 | `adjSpectralRadius_ge_of_contains_thetaBicyclic_mod0`, `adjSpectralRadius_ge_of_contains_thetaBicyclic_mod4` | `Section4Propositions.lean` |
| Proposition 4.8 | `adjSpectralRadius_ge_of_disjoint_cycles_mod0`, `adjSpectralRadius_ge_of_disjoint_cycles_mod4` | `Section4Propositions.lean` |

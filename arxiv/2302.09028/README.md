# Formalization of *Fractional colorings of partial $t$-trees with no large clique* (`arXiv:2302.09028`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two minor boundary and proof-step discrepancies identified while formalizing Peter Bradshaw, *Fractional colorings of partial $t$-trees with no large clique* (`arXiv:2302.09028`, `Fractional.tex`). All counterexamples referenced below are formalized on canonical finite simple-graph carriers in [`Papers/arxiv_2302_09028/Errata.lean`](Papers/arxiv_2302_09028/Errata.lean).

### 1. Degenerate $(t, \omega) = (1, 1)$ Boundary in Section 4 (`Fractional.tex:353, 359-363, 417-423, 428-432`)

- **Source statements (`arXiv:2302.09028`, Section 4, and `\label{eqn:t}`)**:
  Section 4 defines $f(t, \omega) = \sup\{\chi_f(G) : G \in \mathcal{G}_{t, \omega}\}$ for integers $t \ge 1$ and $1 \le \omega \le t + 1$, where $\mathcal{G}_{t, \omega}$ is the class of graphs of treewidth $t$ and clique number at most $\omega$. Under the hypotheses $t \ge 1$ and $\frac{t + 1}{2} \le \omega \le t$:
  1. Theorem 4.2 states $f(t, \omega) \ge t + 1 - \sum_{i = 1}^{t - \omega + 1} \frac{1}{f(t - 2i + 1, \omega - i + 1)}$.
  2. Corollary 4.4 states that there exists a graph $G$ of treewidth $t$ and clique number $\omega$ satisfying $\chi_f(G) \ge t + 1 - \sum_{i = 1}^{t - \omega + 1} \frac{1}{\omega - i + 1}$.
  3. Equation (1) states $f(t, \omega) > t - \log t$.
- **Note**:
  The parameter pair $(t, \omega) = (1, 1)$ satisfies $t \ge 1$, $1 \le \omega \le t + 1$, and $\frac{t + 1}{2} = 1 \le \omega \le t$, yet every finite simple graph $G$ with $\omega(G) \le 1$ is edgeless (`eq_bot_of_cliqueNum_le_one`) and therefore has treewidth $0 \ne 1$ (`not_treewidth_pos_and_cliqueNum_le_one`). Thus $\mathcal{G}_{1, 1} = \emptyset$:
  - No graph of treewidth $1$ and clique number $1$ exists (`not_exists_graph_cor_fixed_r_one_one`).
  - Moreover, whenever $2\omega = t + 1$ (for instance $(t, \omega) = (3, 2)$), the final index $i = t - \omega + 1$ in Theorem 4.2 evaluates $f(t - 2i + 1, \omega - i + 1) = f(0, 1)$, which lies at $t = 0$ (where nonempty edgeless graphs give $f(0, 1) = 1$). At $(t, \omega) = (1, 1)$, $\mathcal{G}_{1, 1} = \emptyset$ gives `maxFracChrom 1 1 = 0` while $1 + 1 - \frac{1}{f(0, 1)} = 1$ (`not_maxFracChrom_ge_recursion_one_one`).
  - Even if $\mathrm{tw}(G) = 1$ is relaxed to $\mathrm{tw}(G) \le 1$, every finite graph with $\omega(G) \le 1$ satisfies $\chi_f(G) \le 1 = 1 - \log 1$, so the strict inequality $f(1, 1) > 1 - \log 1$ in Equation (1) does not hold at $(t, \omega) = (1, 1)$ (`not_fractionalChromaticNumber_gt_one_sub_log_one_of_cliqueNum_le_one`).
- **Formalization resolution**:
  In [`Papers/arxiv_2302_09028/RecursiveLowerBound.lean`](Papers/arxiv_2302_09028/RecursiveLowerBound.lean) and [`Papers/arxiv_2302_09028/AsymptoticLowerBound.lean`](Papers/arxiv_2302_09028/AsymptoticLowerBound.lean), `maxFracChrom` is defined uniformly for all $t, \omega \in \mathbb{N}$ (giving `maxFracChrom 0 1 = 1` via `maxFracChrom_zero_of_one_le`), and `maxFracChrom_ge_recursion`, `exists_graph_fractionalChromaticNumber_ge_harmonic`, and `maxFracChrom_gt_sub_log` add the hypothesis $2 \le \omega$ (equivalently $2 \le t$ under $\frac{t + 1}{2} \le \omega \le t$, matching the standing bound $2 \le \omega \le t$ of Section 2's online coloring game). All $(t, \omega) = (1, 1)$ counterexamples are bundled in `exists_boundary_one_one_counterexample` in [`Errata.lean`](Papers/arxiv_2302_09028/Errata.lean).

### 2. Subclique Color-Union Count in Case 2 of the Proof of Theorem 1.1 (`Fractional.tex:314-318`)

- **Source step (`arXiv:2302.09028`, Section 3, Proof of `\label{thm:intro_UB}`, Case 2)**:
  When Bob attaches a vertex $v$ with $\ell = |N_B(v)| \ge \omega$ blue neighbors, Case 2 considers the clique $K'$ of order $\ell$ induced by $N_B(v)$, notes that the largest blue clique in $K'$ has order at most $\omega - 1$, and invokes Lemma 3.1 to write $|\gamma(V(K'))| \le \ell^2 - \ell + \omega - 1$ before adding $t(t - \ell)$ colors from the red neighbors $N_R(v)$.
- **Note**:
  Lemma 3.1 assumes both $|V(K)| = t$ and $|\gamma(w)| = t$. For the subclique $K' = G[N_B(v)]$, one has $|V(K')| = \ell$, whereas each vertex $w \in V(K')$ still carries a color set $\gamma(w)$ of cardinality $t$ rather than $\ell$. Whenever $\omega \le \ell < t$, $|\gamma(V(K'))|$ can exceed $\ell^2 - \ell + \omega - 1$: for example, at $(t, \omega) = (3, 2)$ on the initial red $K_3$ with $\gamma(0) = \{0, 1, 2\}$, $\gamma(1) = \{0, 3, 4\}$, $\gamma(2) = \{0, 5, 6\}$ and Bob's legal blue-neighbor subset $S = \{0, 1\}$ ($\ell = 2 \ge \omega$), $|\bigcup_{w \in S} \gamma(w)| = 5 > 3 = \ell^2 - \ell + \omega - 1$.
- **Formalization resolution**:
  The statement of Theorem 1.1 is completely unaffected. In [`Papers/arxiv_2302_09028/UpperBound.lean`](Papers/arxiv_2302_09028/UpperBound.lean), `card_biUnion_le_of_redBlueClique` and `card_biUnion_le_of_cliqueFree` generalize Lemma 3.1 to decouple clique order $|V(K')| = \ell$ from vertex color-set cardinality $|\gamma(w)| = t$, giving the sharp bound
  $$|\gamma(V(K'))| \le \ell(t - 1) + \omega - 1 = t\ell - \ell + \omega - 1.$$
  Adding at most $t(t - \ell)$ colors from $N_R(v)$ yields at most $t(t - \ell) + (t\ell - \ell + \omega - 1) = t^2 - \ell + \omega - 1$ forbidden colors out of $t^2 + \omega - 1$, still leaving at least $(t^2 + \omega - 1) - (t^2 - \ell + \omega - 1) = \ell$ available colors to complete $\gamma(v)$. Both the $(t, \omega) = (3, 2)$ counterexample to $\ell^2 - \ell + \omega - 1$ and the sharp bound $t\ell - \ell + \omega - 1$ are proved in `exists_case2_subclique_counterexample` and `card_biUnion_blueNeighbors_le` in [`Errata.lean`](Papers/arxiv_2302_09028/Errata.lean).

## Source & Attribution

- **Title**: *Fractional colorings of partial $t$-trees with no large clique*
- **Author(s)**: Peter Bradshaw
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.09028 (`arXiv:2302.09028v3`); DOI: https://doi.org/10.1016/j.disc.2025.114495; *Discrete Mathematics* (2025)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

This directory contains a Lean 4 formalization of Peter Bradshaw, *Fractional colorings of partial $t$-trees with no large clique* (`arXiv:2302.09028`), verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` placeholders and zero custom axioms:

- **Shared Graph-Theoretic & Measure-Theoretic Foundations**: Recursive $t$-trees (`SimpleGraph.IsTTree`), partial $t$-trees (`SimpleGraph.IsPartialTTree`), and their exact equivalence with `SimpleGraph.treewidth ≤ t` (`PaperLib.Combinatorics.GraphMinor.TTree`), together with Lebesgue-measurable fractional colorings (`SimpleGraph.IsMeasurableFractionalColoring`) and their exact equivalence and minimum attainment for `SimpleGraph.fractionalChromaticNumber` (`PaperLib.Combinatorics.FractionalColoring.Lebesgue`).
- **Section 2 (`OnlineGame`, `UniversalTree`, `GameEquivalence`)**: The $N$-turn red-blue online fractional coloring game between Alice and Bob on $K_{\omega+1}$-free partial $t$-trees, small-clique extension in $t$-trees (Lemma 4.1), the $N$-depth universal red-blue $t$-tree construction, cumulative-volume transport between arbitrary finite-measure color sets and open intervals, and the two-way equivalence between $\chi_f(G) \le k$ on graphs of treewidth $t$ and clique number at most $\omega$ and Alice's winning strategies using color sets of measure $k$ (Lemma 2.1).
- **Section 3 (`UpperBound`)**: The red-blue clique color-union bound $|\bigcup_{v \in V(K)} \gamma(v)| \le t^2 - t + \omega$ (Lemma 3.1, together with its decoupled subclique generalization), Alice's discrete-interval strategy over $\{1, \dots, t^2 + \omega - 1\}$, and the main upper bound $\chi_f(G) \le t + \frac{\omega - 1}{t}$ for graphs of treewidth at most $t$ (in particular treewidth $t$) and clique number at most $\omega$ with $2 \le \omega \le t$ (Theorem 1.1).
- **Section 4 (`RecursiveLowerBound`, `AsymptoticLowerBound`)**: The extremal function $f(t, \omega)$ (`maxFracChrom`), Claim 4.3 via scaled Venn-atom extraction, Bob's iterative red-matching plus completion strategy, the recursive inequality $f(t, \omega) \ge t + 1 - \sum_{i = 1}^{t - \omega + 1} \frac{1}{f(t - 2i + 1, \omega - i + 1)}$ (Theorem 4.2), the single-graph harmonic lower bound $\chi_f(G) \ge t + 1 - \sum_{i = 1}^{t - \omega + 1} \frac{1}{\omega - i + 1}$ (Corollary 4.4), exact tightness $f(t, t) = t + 1 - \frac{1}{t}$, fixed-$r$ lower bounds at $\omega = t - r$, the harmonic growth bound $f(t, \omega) > t - \log t = (1 + o(1)) t$ (Equation (1)), and the asymptotic lower bounds $f(t, \lfloor (1 - c) t \rfloor) \ge t + 1 + \frac{1}{2}\log(1 - 2c) - o(1)$ and $\chi_f(G) \ge t + 1 + \frac{1}{2}\log(1 - 2c) - o(1)$ for $0 < c < \frac{1}{2}$ (Corollary 4.5 and Theorem 1.2).
- **Statement & Proof-Step Notes (`Errata`)**: Two minor discrepancies in `arXiv:2302.09028` (the empty class $\mathcal{G}_{1, 1}$ at the $(t, \omega) = (1, 1)$ boundary of Section 4, and the intermediate subclique union formula $t\ell - \ell + \omega - 1$ vs. $\ell^2 - \ell + \omega - 1$ in Case 2 of the proof of Theorem 1.1) are documented in `## Formalization Notes` with compiling counterexamples in [`Errata.lean`](Papers/arxiv_2302_09028/Errata.lean).

## Module Structure

- [`Papers/arxiv_2302_09028/`](Papers/arxiv_2302_09028/): Root entry point importing all formalization modules.
- [`Papers/arxiv_2302_09028/OnlineGame.lean`](Papers/arxiv_2302_09028/OnlineGame.lean): Finite-step clique attachment `attachFinCliqueGraph`, online coloring game predicates (`IsValidGamePosition`, `IsLegalBobMove`, `IsLegalAliceResponse`, `AliceWinsFrom`, `AliceHasWinningStrategy`), non-vacuity step witness (`exists_nontrivial_onlineGame_step`), and small-clique padding (`tTree_clique_subset_nClique`, `aliceWinsFrom_of_smallClique`).
- [`Papers/arxiv_2302_09028/UniversalTree.lean`](Papers/arxiv_2302_09028/UniversalTree.lean): $N$-depth universal red-blue $t$-tree construction (`exists_universalBlueGraph`, `exists_universalBlueGraph_cliqueNum_le`).
- [`Papers/arxiv_2302_09028/GameEquivalence.lean`](Papers/arxiv_2302_09028/GameEquivalence.lean): Bradshaw's game-to-graph reduction, cumulative-volume transport, full game equivalence (`fractionalChromaticNumber_le_of_aliceHasWinningStrategy`, `onlineGame_equiv`, `onlineGame_equiv_exists_colorSet`, `onlineGame_equiv_fixedColorSet`, `onlineGame_equiv_nat`, `onlineGame_equiv_type`), and winning/non-winning game witness (`exists_winning_and_not_winning_onlineGame`).
- [`Papers/arxiv_2302_09028/UpperBound.lean`](Papers/arxiv_2302_09028/UpperBound.lean): Red-blue clique color-union bounds (`card_biUnion_le_of_redBlueClique`, `card_biUnion_le_t_sq_sub_t_add`), Alice's discrete-interval strategy (`aliceHasWinningStrategy_upperBound`), Theorem 1.1 (`fractionalChromaticNumber_le_upperBound`, `fractionalChromaticNumber_le_of_treewidth_eq`), and $C_5$ tightness witness (`fractionalChromaticNumber_cycleGraph_five_eq_upperBound`).
- [`Papers/arxiv_2302_09028/RecursiveLowerBound.lean`](Papers/arxiv_2302_09028/RecursiveLowerBound.lean): Extremal function `maxFracChrom`, Claim 4.3 (`exists_vertex_volume_inter_le`), Bob's parametric game engine (`exists_turn_bound_of_bob_strategy`), Theorem 4.2 (`maxFracChrom_ge_recursion`), and Corollary 4.4 (`exists_graph_fractionalChromaticNumber_ge_harmonic`).
- [`Papers/arxiv_2302_09028/AsymptoticLowerBound.lean`](Papers/arxiv_2302_09028/AsymptoticLowerBound.lean): Tightness at $\omega = t$ (`exists_graph_treewidth_eq_cliqueNum_eq_self`, `maxFracChrom_self`), fixed-$r$ lower bounds (`exists_tendsto_fixed_r_lowerBound`), Equation (1) (`maxFracChrom_gt_sub_log`, `tendsto_maxFracChrom_div_atTop`), Corollary 4.5 (`exists_tendsto_cor_asy`, `eventually_maxFracChrom_ge_log`), and Theorem 1.2 (`exists_tendsto_graph_intro_LB`, `eventually_exists_graph_intro_LB`).
- [`Papers/arxiv_2302_09028/Errata.lean`](Papers/arxiv_2302_09028/Errata.lean): Compiling counterexamples for the $(t, \omega) = (1, 1)$ boundary and the Case 2 subclique union count.

## Paper-to-Lean Correspondence

| Paper Item (`arXiv:2302.09028`) | Lean 4 Declarations (`Papers.arxiv_2302_09028`) |
|:--- |:--- |
| Section 1.1–1.2 ($t$-trees, partial $t$-trees, Lebesgue fractional colorings) | `SimpleGraph.IsTTree`, `SimpleGraph.IsPartialTTree`, `SimpleGraph.isPartialTTree_iff_treewidth_le`, `SimpleGraph.treewidth_eq_sInf_isPartialTTree`, `SimpleGraph.IsMeasurableFractionalColoring`, `SimpleGraph.measurableFractionalChromaticNumber_eq_fractionalChromaticNumber`, `SimpleGraph.exists_isMeasurableFractionalColoring_eq_fractionalChromaticNumber` |
| Theorem 1.1 | `fractionalChromaticNumber_le_of_treewidth_eq`, `fractionalChromaticNumber_le_upperBound`, `completeGraph_sub_fractionalChromaticNumber_ge`, `fractionalChromaticNumber_lt_of_cliqueNum_le_floor`, `completeGraph_sub_fractionalChromaticNumber_gt_of_cliqueNum_le_floor` |
| Theorem 1.2 | `exists_tendsto_graph_intro_LB`, `eventually_exists_graph_intro_LB` |
| Section 2 & Lemma 2.1 | `IsValidGamePosition`, `IsLegalBobMove`, `IsLegalAliceResponse`, `AliceWinsFrom`, `AliceHasWinningStrategy`, `exists_nontrivial_onlineGame_step`, `exists_universalBlueGraph`, `fractionalChromaticNumber_le_of_aliceHasWinningStrategy`, `onlineGame_equiv`, `onlineGame_equiv_exists_colorSet`, `onlineGame_equiv_fixedColorSet`, `onlineGame_equiv_nat`, `onlineGame_equiv_type`, `exists_winning_and_not_winning_onlineGame` |
| Lemma 3.1 | `card_biUnion_le_t_sq_sub_t_add`, `card_biUnion_le_of_redBlueClique`, `card_biUnion_le_of_cliqueFree` |
| Lemma 4.1 | `tTree_clique_subset_nClique`, `aliceWinsFrom_of_smallClique` |
| Theorem 4.2 | `maxFracChrom`, `maxFracChrom_ge_recursion`, `maxFracChrom_ge_recursion_of_div_le` (with $(1, 1)$ boundary counterexample `not_maxFracChrom_ge_recursion_one_one` in `Errata.lean`) |
| Claim 4.3 (`Fractional.tex:385-387`) | `exists_vertex_volume_inter_le` |
| Corollary 4.4 (`\label{cor:fixed_r}`, $\omega = t$ tightness, fixed-$r$) | `exists_graph_fractionalChromaticNumber_ge_harmonic`, `maxFracChrom_ge_harmonic`, `exists_graph_treewidth_eq_cliqueNum_eq_self`, `maxFracChrom_self`, `exists_graph_cliqueNum_sub_const_ge`, `exists_tendsto_fixed_r_lowerBound` |
| Equation (1) | `maxFracChrom_gt_sub_log`, `maxFracChrom_gt_sub_log_of_div_le`, `tendsto_maxFracChrom_div_atTop` |
| Corollary 4.5 | `exists_tendsto_cor_asy`, `eventually_maxFracChrom_ge_log` |

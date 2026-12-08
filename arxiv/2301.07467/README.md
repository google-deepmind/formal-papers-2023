# Many Hamiltonian Subsets in Large Graphs with Given Density (`arXiv:2301.07467v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stijn Cambie, Jun Gao, and Hong Liu, *Many Hamiltonian subsets in large
graphs with given density*, `arXiv:2301.07467` (`arXiv:2301.07467v1`, published in *Combinatorics,
Probability and Computing*, 2023, DOI: https://doi.org/10.1017/s0963548323000317).

## Formalization Notes

Source: Stijn Cambie, Jun Gao, and Hong Liu, *Many Hamiltonian subsets in large graphs with given
density*, `arXiv:2301.07467` (`arXiv:2301.07467v1`, `main.tex`).

Four intermediate or concluding statements in `main.tex` (`arXiv:2301.07467v1`) omit minor
parameter/minimum-order threshold hypotheses or state "perfect matching" on an odd-order clique. All
main results of the paper (Theorem 1.1, Theorem 1.2, and Proposition 1.3) hold as stated without
additional hypotheses. Each entry below records the exact compiled location in `main.tex`, a
machine-checked counterexample or disproof on `SimpleGraph`, and the sharp amended Lean theorem.

---

### 1. Lemma 2.5 (`main.tex`, lines 186–189, Section 2.1) — Upper Bound $\varepsilon_1 \le 1$

- **Compiled statement**: Let $\varepsilon_1 > 0$, $H$ be an $n$-vertex $(\varepsilon_1, 15)$-expander
  and $X, X', W \subseteq V(H)$. If $|X|, |X'| \ge x \ge 8$ and $|W| \le \frac{1}{4}\varepsilon(x) x$,
  then there is a path in $H - W$ from $X$ to $X'$ of length at most
  $\frac{2}{\varepsilon_1}\log^3 n$.
- **Note**: Unlike Lemma 2.3 (Section 2.1, line 175) and the standing setup of Section 3
  (line 345, $0 < \varepsilon_1 < 1$), Lemma 2.5 (citing Komlós–Szemerédi [16]) omits an upper bound
  such as $\varepsilon_1 \le 1$. In Definition 2.1, the $(\varepsilon_1, 15)$-expander condition
  constrains external neighborhoods only for subsets $S$ with $15 / 2 \le |S| \le n / 2$. On `Fin 100`
  ($n = 100$) with $\varepsilon_1 = 3$, let $H$ be the disjoint union of $7$ isolated vertices
  $\{0, \dots, 6\}$ and the $93$-clique on $\{7, \dots, 99\}$. Every subset $S$ with
  $8 \le |S| \le 50$ contains at least one clique vertex and therefore has at least
  $93 - |S| \ge 43 > \frac{3}{\log^2 |S|} |S|$ external neighbors, so $H$ is a $(3, 15)$-expander.
  Taking $X = \{0, \dots, 7\}$, $X' = \{8, \dots, 15\}$, $x = 8$, and $W = \{7\}$ gives
  $|X| = |X'| = 8 \ge x$ and $|W| = 1 \le \frac{1}{4} \cdot \frac{3}{\log^2 8} \cdot 8$, yet in
  $H - W$ every vertex of $X \setminus W = \{0, \dots, 6\}$ is isolated, so no path in $H - W$ joins
  $X \setminus W$ to $X' \setminus W$.
- **Counterexample**:
  `Papers.arxiv_2301_07467.not_forall_avoidW_short_path_of_one_lt_eps`
  (`Papers/arxiv-2301.07467/SublinearExpander.lean`).
- **Formalization**: `Papers.arxiv_2301_07467.exists_short_path_avoiding` includes the
  hypothesis `hε₁ : ε₁ ≤ 1`, which holds throughout Section 3 ($0 < \varepsilon_1 < 1$) and at
  $\varepsilon_1 = 1 / (300 \log 3)$ in Theorems 1.1 and 1.2.

---

### 2. Lemma 5.2 (`main.tex`, lines 765–767, Section 5) — Threshold $(c - 3\beta) n \ge 3$

- **Compiled statement**: Let $G$ be an $\beta$-graph and $0 < c < 1$. Then for every subset $S$
  with $c n$ vertices, $G[S]$ contains a cycle of length at least $(c - 3\beta) n$.
- **Note**: Every simple cycle in a simple graph has length at least $3$ (and Lemma 5.3
  in Section 5, cited from Krivelevich [17], guarantees a cycle of length at least
  $t + 1$ only when the expansion parameter $t$ satisfies $t \ge 2$). When $0 < (c - 3\beta) n < 3$,
  $G[S]$ need not contain any cycle at all, even when $c n$, $\beta n$, and $(c - 3\beta) n$ are all
  positive integers and $0 < \beta < 1 / 6$: on `Fin 8` ($n = 8$) with $\beta = 1 / 8$ and
  $c = 1 / 2$ (so $\beta n = 1$, $c n = 4$, and $(c - 3\beta) n = 1$), there is a $(1 / 8)$-graph
  with a $4$-element subset $S$ inducing only $2$ edges and hence no cycle.
- **Counterexample**:
  `Papers.arxiv_2301_07467.not_forall_cycle_in_betaGraph_unbounded`
  (`Papers/arxiv-2301.07467/BetaGraph.lean`).
- **Formalization**: `Papers.arxiv_2301_07467.exists_cycle_in_betaGraph_induce` adds
  `3 ≤ (c - 3 * β) * (Fintype.card V : ℝ)` (derived from the integer version
  `IsBetaGraph.exists_cycle_induce_of_three_mul_floor_add_three_le` under
  `3 * ⌊β * n⌋₊ + 3 ≤ #S`).

---

### 3. Proposition 5.1 (`main.tex`, lines 758–760, Section 5) — Threshold $(1 / 2 - 3\beta) n \ge 3$

- **Compiled statement**: Let $G$ be an $n$-vertex $\beta$-graph, then
  $h(G) \ge \binom{n}{\frac{1}{2} n} / \binom{(\frac{1}{2} + 3\beta) n}{3\beta n}$. Specially, if
  $\beta < 1 / 6$, then $h(G) \ge 2^{(\frac{1}{2} - 3\beta) n}$.
- **Note**: Because Proposition 5.1 applies Lemma 5.2 with $c = 1 / 2$ to subsets of size
  $\lceil n / 2 \rceil$, it requires the corresponding minimum-order threshold
  $(1 / 2 - 3\beta) n \ge 3$. Without a lower bound on $n$, on `Fin 3` ($n = 3$) with $G = K_3$ and
  $\beta = 1 / 12 \in (0, 1 / 6)$, $G$ is vacuously a $(1 / 12)$-graph with $h(K_3) = 1$, whereas
  $2^{(1 / 2 - 3\beta) \cdot 3} = 2^{3 / 4} > 1$ and the floor-rounded binomial ratio is
  $\binom{3}{1} / \binom{2}{0} = 3 > 1$.
- **Counterexample**:
  `Papers.arxiv_2301_07467.not_forall_betaGraph_hamiltonianSubsetCount_unbounded`
  (`Papers/arxiv-2301.07467/BetaGraph.lean`).
- **Formalization**:
  `Papers.arxiv_2301_07467.betaGraph_choose_ratio_le_hamiltonianSubsetCount` and
  `Papers.arxiv_2301_07467.two_rpow_le_hamiltonianSubsetCount_of_isBetaGraph`
  (`Papers/arxiv-2301.07467/BetaGraph.lean`) add the threshold
  `3 ≤ (1 / 2 - 3 * β) * (Fintype.card V : ℝ)`. Note that Proposition 1.3 (Section 1,
  `ndLambdaGraph_choose_ratio_le_hamiltonianSubsetCount` and
  `ndLambdaGraph_two_rpow_le_hamiltonianSubsetCount` in
  `Papers/arxiv-2301.07467/SpectralAndConcluding.lean`) for nonempty $(n, d, \lambda)$-graphs holds
  without any extra order threshold, because when $(1 / 2 - 3\beta) n < 3$ the spectral assumption
  $d / \lvert\lambda\rvert \ge 1 / \beta^2$ forces $d \ge 37$ and minimum degree $d$, giving
  $h(G) \ge d - 1 \ge 36$ directly.

---

### 4. Section 6 (`main.tex`, line 808, Concluding remarks) — Maximum (Near-Perfect) Matching on $K_{d+2}$ for Odd $d$

- **Compiled statement**: Following Problem 6.1 (where $d \ge 3$ is an odd integer and $G$ is a
  graph different from $K_{d+1}$ with $\delta(G) \ge d$), Section 6 states: "Equality occurs if
  $G \in \{2 K_{d+1}, K_{d+1} \star K_{d+1}, K_{d+2} \setminus M\}$, where $M$ is a perfect matching
  of $K_{d+2}$, or when $G = K_{3,3}$ and $d = 3$."
- **Note**: When $d$ is odd, $d + 2$ is also odd, so $K_{d+2}$ has an odd number of vertices and
  therefore admits no perfect matching (`SimpleGraph.Subgraph.IsPerfectMatching`). Taking $M$
  instead to be a maximum (near-perfect) matching of size $(d + 1) / 2$ covering $d + 1$ vertices of
  $K_{d+2}$ produces a graph $K_{d+2} \setminus M$ on $d + 2$ vertices (not isomorphic to $K_{d+1}$)
  with minimum degree $d$ ($d + 1$ vertices of degree $d$ and one unmatched vertex of degree $d + 1$)
  for which $h(K_{d+2} \setminus M) = 2 h(K_{d+1})$ holds identically.
- **Lean 4 counterexample and formalization**:
  `Papers.arxiv_2301_07467.not_exists_isPerfectMatching_completeGraph_succ_succ_of_odd`
  (`Papers/arxiv-2301.07467/ConcludingRemarks.lean`).
- **Formalization**:
  `Papers.arxiv_2301_07467.hamiltonianSubsetCount_top_sdiff_maxMatching_eq_two_mul` and
  `Papers.arxiv_2301_07467.exists_maxMatching_completeGraph_succ_succ_of_odd`
  (`Papers/arxiv-2301.07467/ConcludingRemarks.lean`).

## Source & Attribution

- **Title**: *Many Hamiltonian subsets in large graphs with given density*
- **Author(s)**: Stijn Cambie, Jun Gao, Hong Liu
- **Copyright**: Copyright © 2023 Stijn Cambie, Jun Gao, Hong Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07467 (`arXiv:2301.07467`, `arXiv:2301.07467v1`); DOI: https://doi.org/10.1017/s0963548323000317; Combinatorics, Probability and Computing
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Open problem representation**: Problem 6.1 in Section 6 (which asks whether every finite graph
  $G$ of odd minimum degree $d \ge 3$ not isomorphic to $K_{d + 1}$ satisfies
  $h(G) \ge 2 h(K_{d + 1})$) is formalized universe-polymorphically as the `Prop` definition
  `Papers.arxiv_2301_07467.KomlosOddExtensionQuestion`, accompanied by proofs of all four odd-$d$
  extremal equality constructions ($2 K_{d+1}$, $K_{d+1} \star K_{d+1}$, $K_{d+2} \setminus M$ for a
  maximum matching $M$, and $K_{3,3}$ at $d = 3$) and exact even-$d$ formulas on
  `SimpleGraph.cocktailPartyGraph`.
- **Statement threshold & parity notes**: Three intermediate statements in Sections 2 and 5 omit
  explicit parameter or minimum-order thresholds ($\varepsilon_1 \le 1$ in Lemma 2.5,
  $(c - 3\beta) n \ge 3$ in Lemma 5.2, and $(1/2 - 3\beta) n \ge 3$ in Proposition 5.1), and Section
  6 refers to a "perfect matching" of $K_{d+2}$ for odd $d$ where $K_{d+2}$ has odd order (repaired
  via a maximum matching of size $(d + 1) / 2$); see `## Formalization Notes` for details and verified
  counterexamples/disproofs. None of Theorem 1.1, Theorem 1.2, or Proposition 1.3 requires any
  additional hypothesis.

## Module & Declaration Map

All declarations live in `namespace Papers.arxiv_2301_07467` and are re-exported by
`Papers/arxiv_2301_07467/`:

| Module | Paper Section(s) & Labels | Key Lean Declarations |
|:--- |:--- |:--- |
| `Defs.lean` | Sec. 1, Sec. 2.3 (Lemma 2.8, Prop. 2.9, Prop. 2.10), Sec. 4 | `IsHamiltonianSubset`, `hamiltonianSubsets`, `hamiltonianSubsetCount`, `hamiltonianSubsetCountAt`, `bipartiteSubgraph`, `subgraphAverageDegree`, `IsAlphaCrux`, `cruxOrder`, `cruxOrder_le_ceil_of_lt`, `cruxOrder_le_ceil_card`, `IsNDLambdaGraph`, `IsNDLambdaGraph.abs_edgeCountBetween_sub_le`, `cruxOrder_gt_of_isNDLambdaGraph` |
| `SublinearExpander.lean` | Sec. 2.1 (Lemmas 2.2–2.5), Sec. 2.4 | `sublinearEps`, `IsSublinearExpander`, `exists_isSublinearExpander_subgraph`, `exists_large_ball_induce_compl`, `exists_connected_subset_metricBallFinset`, `exists_short_path_avoiding`, `DFSState`, `DFSValid`, `dfsSteps_le_two_mul_card` |
| `WheelAndChain.lean` | Sec. 2.2 (Def. 2.6, Fig. 1), Sec. 4 | `CycleNode`, `Chain`, `Wheel`, `Wheel.two_pow_le_hamiltonianSubsetCount`, `Wheel.two_pow_sub_one_le_hamiltonianSubsetCountAt`, `Wheel.exists_notMem_two_pow_sub_one_le_bipartiteSubgraph` |
| `ChainClose.lean` | Sec. 3, Step 3 (Prop. 3.3) | `Chain.closeToWheel` |
| `DisjointCycles.lean` | Sec. 3, Step 1 (Prop. 3.1, Fig. 2) | `exists_disjoint_cycles_ceil`, `exists_many_disjoint_cycles` |
| `ChainAndWheel.lean` | Sec. 3, Steps 2–3 (Prop. 3.2, Prop. 3.3) | `Chain.take`, `exists_long_chain_of_disjoint_cycles`, `exists_exact_chain_of_disjoint_cycles`, `exists_wheel_of_chain`, `exists_wheel_of_disjoint_cycles` |
| `ExpanderWheelAndHeavyVertex.lean` | Sec. 1 & Sec. 2.2 & Sec. 3 (Lemma 2.7, Thm. 1.2) | `exists_wheel_in_sublinearExpander`, `exists_vertex_many_hamiltonianSubsets`, `exists_heavy_vertex_induce_compl`, `exists_heavy_vertex_bipartiteSubgraph` |
| `MainTheorem.lean` | Sec. 1 & Sec. 4 (Thm. 1.1) | `exists_constants_hamiltonianSubsetCount_crux_bound`, `exists_noncomplete_sublinearExpander_wheel_benchmark`, `exists_noncomplete_graph_satisfying_main_theorem`, `exists_disconnected_graph_satisfying_main_theorem` |
| `BetaGraph.lean` | Sec. 5 (Prop. 5.1, Lemma 5.2, Lemma 5.3) | `IsBetaGraph`, `exists_cycle_length_ge_of_neighborhood_expansion`, `exists_cycle_in_betaGraph_induce`, `betaGraph_choose_ratio_le_hamiltonianSubsetCount`, `two_rpow_le_betaGraph_choose_ratio`, `two_rpow_le_hamiltonianSubsetCount_of_isBetaGraph`, `isBetaGraph_cocktailPartyGraph`, `exists_noncomplete_betaGraph_satisfying_threshold` |
| `SpectralAndConcluding.lean` | Sec. 1 & Sec. 5 (Prop. 1.3) | `sub_one_le_hamiltonianSubsetCount_of_minDegree`, `one_le_abs_lam_of_isNDLambdaGraph`, `IsNDLambdaGraph.isBetaGraph`, `ndLambdaGraph_choose_ratio_le_hamiltonianSubsetCount`, `ndLambdaGraph_two_rpow_le_hamiltonianSubsetCount`, `isNDLambdaGraph_cocktailPartyGraph`, `exists_noncomplete_ndLambdaGraph_benchmark` |
| `ConcludingRemarks.lean` | Sec. 6 (Problem 6.1, odd-$d$ equality constructions & even-$d$ formulas) | `KomlosOddExtensionQuestion`, `komlosOddExtensionQuestion_iff_u0`, `two_mul_hamiltonianSubsetCount_top_succ`, `hamiltonianSubsetCount_sum`, `hamiltonianSubsetCount_two_cliques`, `cliqueStar`, `hamiltonianSubsetCount_cliqueStar`, `hamiltonianSubsetCount_completeBipartiteGraph_three`, `hamiltonianSubsetCount_top_sdiff_matching_add_eq`, `not_exists_isPerfectMatching_completeGraph_succ_succ_of_odd`, `hamiltonianSubsetCount_top_sdiff_maxMatching_eq_two_mul`, `exists_maxMatching_completeGraph_succ_succ_of_odd`, `hamiltonianSubsetCount_cocktailPartyGraph_real`, `hamiltonianSubsetCount_cocktailPartyGraph_lt_two_mul_top` |

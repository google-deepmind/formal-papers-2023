# Formalization of `arXiv:2307.11983v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Xiutao Zhu and Yaojun Chen, *Extremal problems for a matching and any other graph* (`arXiv:2307.11983v1`, submitted July 2023; subsequently published in *Journal of Graph Theory*, 2024, DOI `10.1002/jgt.23210`).

## Formalization Notes

The notes below record statement discrepancies and explicit non-degeneracy hypotheses identified while formalizing Xiutao Zhu and Yaojun Chen, *Extremal problems for a matching and any other graph* (`arXiv:2307.11983v1`, 2023 preprint, `main.tex`; subsequently published in *Journal of Graph Theory*, 2024; Copyright © 2024 Xiutao Zhu, Yaojun Chen, licensed under CC BY 4.0 — see [Source & Attribution](#source--attribution) below for full attribution details).

### 1. Exact Formula and Uniqueness in Theorem 4 for $r \ge 3$

- **Location**: Theorem 4 (`main.tex`, lines 123–129; proof in Section 3, lines 252–256, `arXiv:2307.11983v1`).
- **Compiled claim**: Letting $p < \min\{s + 1, p(F)\}$ and $t$ attain the maximum of $\mathrm{ex}(p, K_{r-1}, \mathcal{F}[p])$, the second part states:
  > Moreover, if $p(F) \ge s + 1$ and $t = s$, then
  > $$\mathrm{ex}(n, K_r, \{M_{s+1}, F\}) = \mathrm{ex}(s, K_{r-1}, \mathcal{F}[s])(n - s) + \mathrm{ex}(s, K_r, \mathcal{F}[s]),$$
  > and $G(n, s, \mathcal{F}[s])$ is the unique extremal graph.
- **Note**:
  1. **Simultaneous maximization need not hold for $r \ge 3$**: For an $s$-vertex $\mathcal{F}[s]$-free graph $H$, the join $G(n, s, H) = H \vee \overline{K_{n - s}}$ contains $\mathcal{N}_{r-1}(H)(n - s) + \mathcal{N}_r(H)$ copies of $K_r$. When $r \ge 3$, no single $\mathcal{F}[s]$-free graph $H$ on $s$ vertices need simultaneously maximize $\mathcal{N}_{r-1}(H)$ and $\mathcal{N}_r(H)$. In that case, the exact extremal number is
     $$\max\bigl\{\mathcal{N}_{r-1}(H)(n - s) + \mathcal{N}_r(H) : |V(H)| = s,\; H \text{ is } \mathcal{F}[s]\text{-free}\bigr\},$$
     which is strictly smaller than $\mathrm{ex}(s, K_{r-1}, \mathcal{F}[s])(n - s) + \mathrm{ex}(s, K_r, \mathcal{F}[s])$.
  2. **Strict-maximum and clique-participation conditions for uniqueness**: The argument at `main.tex:253–255` requires $p = s$ to be the *strict* maximizer of $\mathrm{ex}(p, K_{r-1}, \mathcal{F}[p])$ on $p \le s$ (so that $|B| = s$ and $|A_B| = n - O(1)$ are forced), and adding missing cross-edges between $B$ and $V(G) \setminus (B \cup A_B)$ strictly increases the $K_r$-count only when every vertex of $H = G[B]$ belongs to at least one $K_{r-1}$ in $H$.
- **Formal counterexample**: `Papers.arxiv_2307_11983.errata_theorem3_exact_counterexample` in `Papers/arxiv_2307_11983/Errata.lean` constructs the 9-vertex graph $F = K_{1,3} \vee \overline{K_5}$ (`errataGraphF`) with $s = 4$ and $r = 3$, and proves under standard Lean axioms that:
  - $F$ is non-bipartite, so $p(F) = \infty \ge 5 = s + 1$ (`five_le_minIndepCovering_errataGraphF`);
  - $\mathrm{ex}(p, K_2, \mathcal{F}[p]) \le 3 < 4 = \mathrm{ex}(4, K_2, \mathcal{F}[4])$ for all $p < 4$ (`strict_max_at_four`), so $t = s = 4$ is the strict maximizer;
  - $\mathcal{F}[4]$ has $K_{1,3}$ as its minimal member (`isFamilyFree_coveringFamily_errataGraphF_four_iff`), giving $\mathrm{ex}(4, K_2, \mathcal{F}[4]) = 4$ (achieved only by $C_4$, which has $0$ triangles) and $\mathrm{ex}(4, K_3, \mathcal{F}[4]) = 1$ (achieved by $K_3 \cup K_1$, which has $3$ edges);
  - Consequently, for all sufficiently large $n$,
    $$\mathrm{ex}(n, K_3, \{M_5, F\}) = 4(n - 4) \neq 4(n - 4) + 1 = \mathrm{ex}(4, K_2, \mathcal{F}[4])(n - 4) + \mathrm{ex}(4, K_3, \mathcal{F}[4]).$$
- **Adjusted formulation & downstream impact**: `Papers.arxiv_2307_11983.theorem3_exact_and_unique` in `Papers/arxiv_2307_11983/GeneralTheorem.lean` proves under standard Lean axioms that whenever $r \ge 2$, $p(F) \ge s + 1$, and $p = s$ strictly maximizes $\mathrm{ex}(p, K_{r-1}, \mathcal{F}[p])$ on $p \le s$, for all sufficiently large $n$,
  $$\mathrm{ex}(n, K_r, \{M_{s+1}, F\}) = \max\bigl\{\mathcal{N}_{r-1}(H)(n - s) + \mathcal{N}_r(H) : |V(H)| = s,\; H \text{ is } \mathcal{F}[s]\text{-free}\bigr\},$$
  every extremal graph is a spanning subgraph of $G(n, s, H)$ for an $\mathcal{F}[s]$-free graph $H$ on $s$ vertices, and equals $G(n, s, H)$ up to isomorphism whenever every vertex of $H$ lies in a $K_{r-1}$ in $H$. All downstream results in Section 2 remain valid verbatim: for $r = 2$ (`theorem3_exact_r_eq_two`, `corollary5_exact_and_unique`), $\mathcal{N}_1(H) = s$ is constant and every vertex lies in a $K_1$; for edge-critical $F$ with $\chi(F) = k + 1 \ge \max\{r + 1, 4\}$ (`theorem7_colorCritical`), the Turán graph $T_{k-1}(s)$ uniquely maximizes $K_{r-1}$, simultaneously maximizes $K_r$, and has every vertex in a $K_{r-1}$.

### 2. Non-Degeneracy Hypothesis $1 \le p(F)$ in Corollary 2

- **Location**: Corollary 2 (`main.tex`, lines 146–150) and Theorem 2 (`main.tex`, lines 95–97).
- **Note**: Corollary 2 states $\mathrm{ex}(n, \{M_{s+1}, F\}) = (p(F) - 1)n + O(1)$ for $p(F) \le s$. When $F$ is edgeless, the empty set is an independent covering so $p(F) = 0$ and $(p(F) - 1)n$ would be negative (and underflow in $\mathbb{N}$). The Lean declarations `corollary6_bipartite_asymptotic` and `corollary6_isBigO` in `Papers/arxiv_2307_11983/Applications.lean` make the implicit non-degeneracy hypothesis $1 \le p(F)$ (`(1 : ℕ∞) ≤ minIndepCovering F`) explicit.

### 3. Non-Degeneracy Hypothesis $2 \le p$ in Theorem 8

- **Location**: Theorem 8 (`main.tex`, lines 261–266).
- **Note**: Theorem 8 states the exact Turán number and extremal graphs for a balanced forest $F$ with $v(F) = 2p \le 2s$, bounding the number of $K_{2p-1}$ components in the tree case by $t \le \frac{s - p + 1}{p - 1}$ (`main.tex:265`), which implicitly requires $p \ge 2$ (excluding $p = 0$ and the single-edge tree $F = K_2$ with $p = 1$, where division by $p - 1$ is undefined). The Lean declaration `theorem8_balancedForest` in `Papers/arxiv_2307_11983/BalancedForest.lean` makes the hypothesis $2 \le p$ explicit, and additionally isolates the Erdős–Sós extremal clique-union hypothesis (`SimpleGraph.ErdosSosExtremalConjectureFor F`) used at `main.tex:302` for the connected-tree extremal characterization.

## Source & Attribution

- **Title**: *Extremal Problems for a Matching and Any Other Graph*
- **Author(s)**: Xiutao Zhu, Yaojun Chen
- **Copyright**: Copyright © 2024 Xiutao Zhu, Yaojun Chen (2023 arXiv preprint, subsequently published in *Journal of Graph Theory* in 2024; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.11983 (`arXiv:2307.11983v1`, submitted 2023-07-22); published version in *Journal of Graph Theory* (2024), DOI: https://doi.org/10.1002/jgt.23210
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

All of the paper's definitions, theorems, corollaries, and remarks (Definitions 1–2, Theorem 4, Remark 1, Corollaries 1–2, Theorem 5, Theorem 8, and Remark 2), together with the external graph-theory theorems invoked in its proofs (Theorem 6 of Ma–Qiu, Zykov symmetrization, and Theorem 7 of Tutte–Berge) as well as Theorem 1(2) of Alon–Frankl and Theorem 2 of Gerbner, are formalized and proved in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

- **Conditional hypotheses**: As in the source paper, Theorem 8 is conditional on the Erdős–Sós conjecture for each connected component of the balanced forest (`SimpleGraph.ErdosSosConjectureFor`), and its extremal characterization for trees additionally takes the Erdős–Sós extremal clique-union hypothesis (`SimpleGraph.ErdosSosExtremalConjectureFor`) used at `main.tex:302`. An instantiation on $F = M_2 = K_2 \cup K_2$ (`theorem8_balancedForest_matchingTwo`) verifies joint satisfiability of all hypotheses.
- **Introductory survey citations**: Theorem 1(1) (`main.tex:88`) and Theorem 3 (`main.tex:104–107`) in Section 1 quote prior finite-$n$ results of Alon–Frankl (2024) and Ma–Hou (2023) for $F = K_{k+1}$ as motivation (writing $K_{2s+1}$ where the cited papers have $T_k(2s+1)$) and are not invoked in any proof; their large-$n$ regime is covered by `alon_frankl_colorCritical` and `theorem7_colorCritical`.
- **Statement discrepancy in Theorem 4**: The second part of Theorem 4 (`main.tex:126–128`) states an exact formula and uniqueness of $G(n, s, \mathcal{F}[s])$ for all $r \ge 2$ when $p(F) \ge s + 1$ and $t = s$. For $r \ge 3$, that unsharpened formula fails when no single $\mathcal{F}[s]$-free graph on $s$ vertices simultaneously maximizes $\mathcal{N}_{r-1}$ and $\mathcal{N}_r$. We include a counterexample (`errata_theorem3_exact_counterexample`) and prove the sharp general repair (`theorem3_exact_and_unique`), as well as the verbatim $r = 2$ specialization (`theorem3_exact_r_eq_two`) and all downstream results in Section 2. See [Formalization Notes](#formalization-notes) for details.
- **Lean identifier numbering vs. compiled LaTeX counters**: Because `main.tex` uses independent LaTeX counters for `theorem`, `corollary`, and `remark`, several Lean declaration names retain internal numbering that differs from the compiled PDF counters. In particular:
  - `theorem3_*` and `errata_theorem3_exact_counterexample` formalize compiled **Theorem 4**;
  - `remark4_cycleGraph_five` formalizes compiled **Remark 1**;
  - `corollary5_exact_and_unique` formalizes compiled **Corollary 1**;
  - `corollary6_bipartite_asymptotic` and `corollary6_isBigO` formalize compiled **Corollary 2** (and **Theorem 2**);
  - `theorem7_colorCritical` (in `Applications.lean`) formalizes compiled **Theorem 5**, whereas `theorem7_tutteBerge` (in `GeneralTheorem.lean`) formalizes compiled **Theorem 7** (Tutte–Berge);
  - `theorem8_balancedForest` formalizes compiled **Theorem 8**, and `remark9_balancedForest_coveringExtremal_*` formalize compiled **Remark 2**.

## Module Map

### Paper Modules (`namespace Papers.arxiv_2307_11983`)

- **`Papers/arxiv_2307_11983/`**: Top-level paper export module.
- **`Papers/arxiv_2307_11983/Defs.lean`**: Definitions of `matchingGraph`, `IsFamilyFree`, `familyGeneralizedExtremalNumber`, `familyExtremalNumber`, `IsCovering`, `IsIndepCovering`, `coveringFamily` ($\mathcal{F}[p]$, Definition 1, `main.tex:113–115`), `minIndepCovering` ($p(F)$, Definition 2, `main.tex:117–119`), `minIndepCovering_eq_sInf_colorClass` (`main.tex:122`), `joinEmptyGraph` ($G(n, s, H)$), `IsBalancedTree`, and `IsBalancedForest`.
- **`Papers/arxiv_2307_11983/GeneralTheorem.lean`**: Proof of Theorem 4 (`main.tex:123–129` and Section 3, `main.tex:201–256`):
  - `theorem7_tutteBerge`: Theorem 7 (`main.tex:211–217`), Tutte–Berge characterization of $M_{s+1}$-free graphs.
  - `theorem3_asymptotic_bounds` and `theorem3_isBigO`: Theorem 4 (Part 1), $\mathrm{ex}(n, K_r, \{M_{s+1}, F\}) = \mathrm{ex}(t, K_{r-1}, \mathcal{F}[t]) n + O(1)$.
  - `theorem3_exact_and_unique`: sharp repair of Theorem 4 (Part 2), exact formula $\max_{H} (\mathcal{N}_{r-1}(H)(n - s) + \mathcal{N}_r(H))$ and extremal characterization when $p(F) \ge s + 1$ and $t = s$ is the strict maximizer.
  - `theorem3_exact_r_eq_two`: verbatim $r = 2$ specialization of Theorem 4 (Part 2).
  - `remark4_cycleGraph_five`: Remark 1 (`main.tex:131–133`), showing $\mathrm{ex}(2, K_2, \mathcal{F}[2]) = 1$ and $\mathrm{ex}(p, K_2, \mathcal{F}[p]) = 0$ for all $p \ge 3$ when $F = C_5$.
- **`Papers/arxiv_2307_11983/Applications.lean`**: Section 2 (`main.tex:135–175`):
  - `corollary5_exact_and_unique`: Corollary 1 (`main.tex:136–143`), $\mathrm{ex}(n, \{M_{s+1}, F\}) = s(n - s) + \mathrm{ex}(s, \mathcal{F}[s])$ and unique extremal graph $G(n, s, \mathcal{F}[s])$ when $p(F) \ge s + 1$.
  - `corollary6_bipartite_asymptotic` and `corollary6_isBigO`: Corollary 2 (`main.tex:146–150`) and Theorem 2 (`main.tex:95–97`), $\mathrm{ex}(n, \{M_{s+1}, F\}) = (p(F) - 1) n + O(1)$ when $1 \le p(F) \le s$.
  - `theorem7_colorCritical`: Theorem 5 (`main.tex:154–175`), $\mathrm{ex}(n, K_r, \{M_{s+1}, F\}) = \mathrm{ex}(s, K_{r-1}, K_k)(n - s) + \mathrm{ex}(s, K_r, K_k)$ with unique extremal graph $G(n, s, T_{k-1}(s))$ for edge-critical $F$ with $\chi(F) = k + 1 \ge \max\{r + 1, 4\}$, $s \ge c(F, r)$, and $n \gg s$.
  - `alon_frankl_colorCritical`: Theorem 1(2) (`main.tex:89–91, 152`), classical Turán number and unique extremal graph $G(n, s, T_{k-1}(s))$ for edge-critical $F$ with $\chi(F) = k + 1 \ge 3$.
- **`Papers/arxiv_2307_11983/BalancedForestPrelims.lean`**: Structural preliminaries for Section 4 (`main.tex:272–296`): `treeExtremalGraph` ($G(n - t(2p - 1), p - 1, H) \cup t K_{2p - 1}$), twin-neighborhood extraction (`exists_common_neighborhood_twin_set`), iterated neighborhood shifting (`exists_iterated_shifted_graph`), and the no-cross-edge lemma (`no_edge_between_U_and_highDeg`).
- **`Papers/arxiv_2307_11983/BalancedForestRemark.lean`**: Remark 2 (`main.tex:268–270`, Bushaw–Kettle covering extremal value): `remark9_balancedForest_coveringExtremal_of_hasMatchingOfSize` and `remark9_balancedForest_coveringExtremal_eq_zero_of_not_hasMatchingOfSize`.
- **`Papers/arxiv_2307_11983/BalancedForest.lean`**: Section 4 (`main.tex:258–303`):
  - `theorem8_balancedForest`: Theorem 8 (`main.tex:261–266`), exact Turán number and extremal graph characterization for balanced forests on $2p \le 2s$ vertices ($2 \le p$).
  - `theorem8_balancedForest_matchingTwo`: instantiation on $F = M_2$ verifying joint satisfiability of all hypotheses.
- **`Papers/arxiv_2307_11983/Errata.lean`**: Counterexample (`errata_theorem3_exact_counterexample`) for Theorem 4 (Part 2) on $F = K_{1,3} \vee \overline{K_5}$, $s = 4$, $r = 3$.

### Reusable `PaperLib` Modules Added

- **`PaperLib/Combinatorics/ExtremalGraphTheory/ZykovSymmetrization.lean`**: Zykov symmetrization for $m$-clique counts in $k$-colorable and $K_{k+1}$-free graphs, with uniqueness of the Turán graph.
- **`PaperLib/Combinatorics/ExtremalGraphTheory/MaQiuTheorem.lean`**: Ma–Qiu generalized Turán theorem for edge-critical graphs (Theorem 6, `main.tex:166–168`, cited from Ma and Qiu 2020).
- **`PaperLib/Combinatorics/ExtremalGraphTheory/ErdosSosConjecture.lean`**: Per-tree `Prop` definitions `SimpleGraph.ErdosSosConjectureFor` and `SimpleGraph.ErdosSosExtremalConjectureFor`, the specialization bridge `SimpleGraph.ErdosSosConjecture.for_tree` from `PaperLib/Combinatorics/ExtremalGraphTheory/ErdosSos.lean`, and $K_2$ base-case witnesses.

(The Tutte–Berge decomposition in Theorem 7, `main.tex:211–217`, reuses `PaperLib/Combinatorics/SimpleGraph/TutteBerge.lean`.)

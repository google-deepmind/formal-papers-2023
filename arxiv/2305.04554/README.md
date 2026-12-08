# Formalization of *On Sombor Index of Graphs* (`arXiv:2305.04554`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This file records boundary-case discrepancies in the compiled source `main.tex` (`arXiv:2305.04554`, Batmend Horoldagva and Chunlei Xu) where the literal theorem statement is false at specific edge parameters under all standing assumptions, together with our Lean 4 counterexamples (proved under standard Lean axioms only) and sharp amended theorems.

### 1. Theorem 2.3 (`th11`, `main.tex:213`, `arXiv:2305.04554`) — Boundary Case $g = n - 1$

- **Compiled statement**: *"Let $SO(G)$ be minimum in the class of graphs of order $n$ with girth $g$. If $G$ is different from $C_n$, then $G$ is isomorphic to the unicyclic graph that has exactly one pendent path of length at least two."*
- **Issue**: When $g = n - 1$ (with $n \ge 4$), every connected graph of order $n$ and girth $g = n - 1$ is different from $C_n$ and has only $n - g = 1$ vertex outside its $(n-1)$-cycle, so no graph in the class can possess a pendent path of length at least $2$. The unique minimizer in this class is $C_{n,1}$ (one pendent edge attached to $C_{n-1}$, whose single pendent path has length $1$), as the authors themselves note inside the proof (`main.tex:220`, where `$C_{n-1}$` is also a typographical slip for `$C_{n,1}$`).
- **Lean counterexample**: `Papers.arxiv_2305_04554.thm23_literal_counterexample` (`Papers/arxiv_2305_04554/MinGirth.lean`) exhibits `G = unicyclicStar 3 1 _` ($C_{4,1}$, order $4$, girth $3$), proving that `G` is connected, has girth $3$, is not isomorphic to $C_4$, minimizes $SO$ among connected graphs of order $4$ and girth $3$, yet every pendent path in `G` has length strictly less than $2$.
- **Formalization**:
  - `Papers.arxiv_2305_04554.min_somborIndex_girth_characterization`: proves that a minimizer $G \not\cong C_n$ of order $n$ and girth $g \ge 3$ is unicyclic with $g < n$, is isomorphic to `tadpoleGraph g (n - g)` (unique pendent path of length $n - g \ge 2$, $SO(G) = \sqrt{5} + 3\sqrt{13} + 2\sqrt{2}(n - 4)$) when $g \le n - 2$, and is isomorphic to `unicyclicStar (n - 1) 1 _` ($C_{n,1}$, $SO(G) = 2\sqrt{2}(n - 3) + 2\sqrt{13} + \sqrt{10}$) when $g = n - 1$.
  - `Papers.arxiv_2305_04554.somborIndex_ge_of_girth_lt`: proves the universal lower bound `eq010` ($SO(G) \ge \sqrt{5} + 3\sqrt{13} + 2\sqrt{2}(n - 4)$) for all connected graphs of order $n$ with $3 \le g < n$, with equality if and only if $g \le n - 2$ and $G \cong T_{g, n-g}$.
  - Downstream Theorem 2.4 (`Papers.arxiv_2305_04554.somborIndex_cycleGraph_lt_of_unicyclic_not_iso`) holds unconditionally without modification.

### 2. Theorem 3.6 (`theorem57`, `main.tex:360-364`, `arXiv:2305.04554`) — Boundary Cases $(n, k) = (2, 2)$ and $k = n - 2$

- **Compiled statement**: *"Let $G$ be a connected graph of order $n$ with $k$ pendent vertices. Then $SO(G) \le \frac{(n-k-2)(n-k-1)^2}{\sqrt{2}} + k\sqrt{(n-1)^2+1} + (n-k-1)\sqrt{(n-1)^2+(n-k-1)^2}$, with equality if and only if $G$ is isomorphic to a graph obtained by attaching $k$ pendent edges to a vertex of $K_{n-k}$."*
- **Issues**:
  1. **$(n, k) = (2, 2)$**: The connected graph $K_2$ of order $n = 2$ has $k = 2$ pendent vertices and $SO(K_2) = \sqrt{2}$, whereas the stated right-hand side evaluates to $0 < \sqrt{2}$ (and $K_{n-k} = K_0$ has no vertex to which $2$ pendent edges can be attached).
  2. **$k = n - 2$ ($n \ge 4$)**: Attaching $k = n - 2$ pendent edges to one vertex of $K_2$ yields the star $K_{1, n-1}$, which has $n - 1$ pendent vertices rather than $k = n - 2$. Consequently, no connected graph of order $n \ge 4$ with $k = n - 2$ pendent vertices attains the stated upper bound: every such graph is a double star $S_{a+1, b+1}$ ($a, b \ge 1$, $a + b = n - 2$), whose Sombor index is strictly below the stated right-hand side and is uniquely maximized by the unbalanced double star $S_{n-2, 2}$ (`SimpleGraph.doubleStar (n - 3) 1`).
- **Lean counterexamples**:
  - `Papers.arxiv_2305_04554.thm36_counterexample_K2` (`Papers/arxiv_2305_04554/MaxPendentCut.lean`) proves that $K_2$ on `Fin 2` is connected with $2$ pendent vertices and satisfies `thm36Bound 2 2 < (⊤ : SimpleGraph (Fin 2)).somborIndex`.
  - `Papers.arxiv_2305_04554.thm36_counterexample_n_sub_2` (`Papers/arxiv_2305_04554/MaxPendentCut.lean`) proves at $(n, k) = (4, 2)$ that `cliqueWithPendants 2 2 _` has $3 \ne 2$ pendent vertices and that the maximizer `SimpleGraph.doubleStar 1 1` ($P_4$) among connected order-$4$ graphs with $2$ pendent vertices satisfies `SO(G) < thm36Bound 4 2`.
- **Formalization**:
  - `Papers.arxiv_2305_04554.somborIndex_le_of_pendantVertexCount`: proves the stated inequality and iff equality with $K_{n-k}^k$ (`cliqueWithPendants (n - k) k _`) for all $(n, k)$ with $(n = 1 \wedge k = 0)$ or $(n \ge 3 \wedge (k \le n - 3 \vee k = n - 1))$.
  - `Papers.arxiv_2305_04554.somborIndex_le_of_pendantVertexCount_n_sub_2`: proves for all $n \ge 4$ and $k = n - 2$ the sharp upper bound $SO(G) \le (n - 3)\sqrt{(n - 2)^2 + 1} + \sqrt{(n - 2)^2 + 4} + \sqrt{5}$, with equality if and only if $G \cong S_{n-2, 2}$ (`SimpleGraph.doubleStar (n - 3) 1`), together with the strict inequality $SO(G) < \mathrm{thm36Bound}(n, n - 2)$.
  - Downstream Theorem 3.7 (`Papers.arxiv_2305_04554.max_somborIndex_cutEdgeCount_iso`) holds unconditionally for all $n \ge 1$ and $r \in \mathbb{N}$ (since a connected graph of order $n \ge 3$ cannot have $r = n - 2$ cut edges, and for $n = 2$ we have $r = 1$ and $K_2 \cong K_1^1$).

### Note on Proof Details Corrected During Formalization

- In the proof of Theorem 3.4 (`main.tex:284-336`), assuming without loss of generality that the cyclic degree ratios $d_{j+1}/d_j$ are simultaneously sorted in cyclic order (`main.tex:329-330`) is not valid in general; the formalization (`Papers/arxiv_2305_04554/MaxUnicyclic.lean`) proves the same majorization directly via the elementwise inequality $p_j \cdot \frac{2+x_{j+1}}{2+x_j} \le p_j + x_{j+1}$ for all $0 \le p_j \le 2 + x_j$ without permuting the cycle.
- In the proof of Theorem 3.6 (`main.tex:387-395`), the sequences $A$ and $B$ listed in (`main.tex:389-392`) are not automatically non-increasing across the boundary between the $d_1$-block and the $d_t$-block; the formalization (`Papers/arxiv_2305_04554/MaxPendentCut.lean`) proves the same strict inequality directly term-by-term from the convexity of $s \mapsto \sqrt{s^2 + d_i^2}$ for each $i \notin \{1, t\}$.

## Source & Attribution

- **Title**: *On Sombor Index of Graphs*
- **Author(s)**: Batmend Horoldagva, Chunlei Xu
- **Copyright**: Copyright © 2023 Batmend Horoldagva, Chunlei Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04554 (`arXiv:2305.04554v1`); *MATCH Commun. Math. Comput. Chem.* 86 (2021) 703–713
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of every compiled definition, lemma, proposition, and theorem in `main.tex` (`arXiv:2305.04554`). All declarations live in `namespace Papers.arxiv_2305_04554`, live under `Papers/arxiv_2305_04554/`, and depend exclusively on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or megatheorems.

The formalization builds on shared canonical graph-theoretic and convex-analysis carriers: `SimpleGraph`, `SimpleGraph.girth`, `SimpleGraph.IsBridge`, `SimpleGraph.IsTree`, `SimpleGraph.cycleGraph`, `SimpleGraph.maxDegree`, `SimpleGraph.somborIndex`, `SimpleGraph.IsUnicyclic`, `SimpleGraph.IsPendant`, `SimpleGraph.attachPendants`, `SimpleGraph.doubleStar`, and `TauCeti.MajorizedBy`.

Two boundary-case discrepancies in the compiled preprint — `g = n - 1` in Theorem 2.3 and `(n, k) = (2, 2)` / `k = n - 2` in Theorem 3.6 — are formalized via explicit counterexamples together with their sharp amended statements and full proofs (see `## Formalization Notes`).

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2305_04554/Defs.lean` | Auxiliary function $\theta(t) = \sqrt{t^2+4}-\sqrt{t^2+1}$, `somborTerm`, graph predicates (`IsPendantPath`, `IsStarLikeTree`, `pendantVertexCount`, `cutEdgeCount`, `IsPendantEdge`, `IsMinSomborIn`, `IsMaxSomborIn`), transformations (`moveEdge`, `contractAttach`), extremal families (`unicyclicStar`, `cliqueWithPendants`, `tadpoleGraph`), and exact Sombor index formulas for $U_{n,g}$ and $K_m^k$. |
| `Papers/arxiv_2305_04554/PendantShift.lean` | **Lemma 2.1** (`somborIndex_moveEdge_lt_of_degrees`, `somborIndex_moveEdge_lt`), **Lemma 3.3** (`karamata_strictConvexOn`, `strictConvexOn_sqrt_one_add_sq`), and **Lemma 3.5** (`strictMonoOn_phiShift`, `sombor_pendant_shift_ineq`, `sombor_pendant_shift_lt`). |
| `Papers/arxiv_2305_04554/BridgeContraction.lean` | **Lemma 3.1** (`somborIndex_lt_contractAttach`, plus connectedness, unicyclicity, girth, and cut-edge preservation) and **Proposition 3.2** (`all_cutEdges_pendant_of_max_somborIndex`). |
| `Papers/arxiv_2305_04554/MinMaxDegree.lean` | Equation `(e10)` (`somborIndex_starLikeTree_eq`), **Theorem 2.2 (i)** (`min_somborIndex_maxDegree_le`), **Theorem 2.2 (ii)** (`min_somborIndex_maxDegree_gt`), and concrete non-vacuity witnesses (`min_somborIndex_maxDegree_le_nonvacuous`, `min_somborIndex_maxDegree_gt_nonvacuous`). |
| `Papers/arxiv_2305_04554/MinGirth.lean` | Exact formulas for `tadpoleGraph` and $C_{n,1}$, counterexample to literal Theorem 2.3 (`thm23_literal_counterexample`), sharp repaired **Theorem 2.3** (`min_somborIndex_girth_characterization`, `somborIndex_ge_of_girth_lt`), and **Theorem 2.4** (`somborIndex_cycleGraph_lt_of_unicyclic_not_iso`). |
| `Papers/arxiv_2305_04554/MaxUnicyclic.lean` | **Theorem 3.4** (`somborIndex_le_of_isUnicyclic_girth`) with direct subset-sum majorization and Karamata's inequality, plus non-vacuity witness (`somborIndex_unicyclicStar_4_2_witness`). |
| `Papers/arxiv_2305_04554/MaxPendentCut.lean` | Counterexamples to literal Theorem 3.6 (`thm36_counterexample_K2`, `thm36_counterexample_n_sub_2`), sharp repaired **Theorem 3.6** (`somborIndex_le_of_pendantVertexCount` for the main regime and `somborIndex_le_of_pendantVertexCount_n_sub_2` for $k = n - 2$ using `SimpleGraph.doubleStar`), **Theorem 3.7** (`max_somborIndex_cutEdgeCount_iso`), and non-vacuity witness (`max_somborIndex_cutEdgeCount_iso_nonvacuous`). |

## Paper-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2305_04554.*`) | Notes |
|---|---|---|
| Lemma 2.1 (`lemma31`, L134–170) | `somborIndex_moveEdge_lt_of_degrees`, `somborIndex_moveEdge_lt` | Exact local-degree and pendent-path forms |
| Theorem 2.2 (`e01`, `e02`, `e10`, L176–210) | `somborIndex_starLikeTree_eq`, `min_somborIndex_maxDegree_le`, `min_somborIndex_maxDegree_gt` | Both regimes ($2\Delta \le n - 1$ and $2\Delta > n - 1$) with iff equality |
| Theorem 2.3 (`th11`, `eq010`, L213–221) | `min_somborIndex_girth_characterization`, `somborIndex_ge_of_girth_lt`, `thm23_literal_counterexample` | Boundary $g = n - 1$ ($C_{n,1}$) separated cleanly; see `## Formalization Notes` |
| Theorem 2.4 (L224–231) | `somborIndex_cycleGraph_lt_of_unicyclic_not_iso` | Holds unconditionally for all unicyclic $G \not\cong C_n$ |
| Lemma 3.1 (`lemma22`, L237–247) | `somborIndex_lt_contractAttach` | Plus `contractAttach_{connected,isUnicyclic,girth_eq,cutEdgeCount_eq}` |
| Proposition 3.2 (`prop1`, L248–253) | `all_cutEdges_pendant_of_max_somborIndex` | Exact statement via `IsMaxSomborIn` and `IsPendantEdge` |
| Lemma 3.3 (`lem-8`, L259–263) | `karamata_strictConvexOn`, `strictConvexOn_sqrt_one_add_sq` | Karamata's inequality with iff equality on `TauCeti.MajorizedBy` |
| Theorem 3.4 (`theorem42`, `eq8`, L267–337) | `somborIndex_le_of_isUnicyclic_girth` | Sharp bound + iff equality with $U_{n,g}$ (`unicyclicStar`) |
| Lemma 3.5 (`lemma54`, L339–355) | `strictMonoOn_phiShift`, `sombor_pendant_shift_ineq`, `sombor_pendant_shift_lt` | Both non-strict and strict (`x > y`) forms |
| Theorem 3.6 (`theorem57`, L360–399) | `somborIndex_le_of_pendantVertexCount`, `somborIndex_le_of_pendantVertexCount_n_sub_2`, `thm36_counterexample_K2`, `thm36_counterexample_n_sub_2`, `max_somborIndex_cutEdgeCount_iso_nonvacuous` | Main regime + sharp $k = n - 2$ double-star repair; see `## Formalization Notes` |
| Theorem 3.7 (L402–403) | `max_somborIndex_cutEdgeCount_iso`, `max_somborIndex_cutEdgeCount_iso_nonvacuous` | Holds for all $n \ge 1$ and $r \in \mathbb{N}$ ($r = n - 2$ is impossible for cut edges when $n \ge 3$) |

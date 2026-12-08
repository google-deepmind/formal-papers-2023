# Graph Partition Method Based on Finite Projective Planes (`arXiv:2312.13861v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, constrained partitioning bounds, finite projective plane (FPP) and Determined FPP (DFPP) partition algorithms, Kőnig perfect-matching existence, and worked Fano plane example of:

> Oleg Kruglov, Anna Mastikhina, Oleg Senkevich, Dmitry Sirotkin, and Stanislav Moiseev, *"Graph partition method based on finite projective planes"*, `arXiv:2312.13861v1` (`math.CO`, 2023).

## Formalization Notes

All notes below refer to the compiled LaTeX source `FPP_graph_partition_article.tex` of `arXiv:2312.13861v1`.

### 1. Degenerate Single-Part Boundary ($n = 1, r = 0$) in Theorem 1.2

- **Source location**: Section 1.3, Theorem 1.2 (lines 242–267 of `FPP_graph_partition_article.tex`, `arXiv:2312.13861v1`).
- **Note**: Theorem 1.2 considers a set $S$ of size $n$ and subsets $S_1, \dots, S_n \subseteq S$ such that $S_i \cap S_j \ne \emptyset$ for all $i \ne j$ and every $s \in S$ belongs to at most $r$ of the subsets, concluding $r \ge \sqrt{n}$. Double-counting yields $r(r - 1) \ge n - 1$ (line 257), which holds for every $n \ge 1$. On line 260, the proof writes $r^2 \ge n - 1 + r \ge n$, implicitly using $r \ge 1$. When $n \ge 2$, the existence of distinct indices $i \ne j$ with $S_i \cap S_j \ne \emptyset$ guarantees an element $s \in S_i \cap S_j$, so $r \ge 2 \ge 1$ holds automatically; when $n = 0$, $\sqrt{0} = 0 \le r$ also holds trivially. However, in the degenerate single-part case $n = 1$, the condition $i \ne j$ is vacuous, so $S_1 = \emptyset$ with $r = 0$ satisfies all stated hypotheses while $0 < 1 = \sqrt{1}$.
- **Counterexample (`Papers/arxiv_2312_13861/LowerBounds.lean`)**: `Papers.arxiv_2312_13861.counterexample_constrained_degree_n_eq_one` exhibits $S = \mathrm{Fin}\; 1$, $S_1 = \emptyset$, and $r = 0$, verifying $|S| = 1$, vacuous pairwise non-empty intersection for $i \ne j$, element frequency $\le 0$, and $\neg (\sqrt{1} \le 0)$.
- **Sharp amended statements (`Papers/arxiv_2312_13861/LowerBounds.lean`)**:
  - `Papers.arxiv_2312_13861.mul_pred_ge_pred_of_card_eq`: proves $n - 1 \le r(r - 1)$ for all $n \ge 1$.
  - `Papers.arxiv_2312_13861.sqrt_le_of_pairwise_inter_nonempty`: proves $\sqrt{n} \le r$ unconditionally for all $n \ge 2$.
  - `Papers.arxiv_2312_13861.sqrt_le_of_pairwise_inter_nonempty_of_pos`: proves $\sqrt{n} \le r$ for all $n \in \mathbb{N}$ under $1 \le r$.

### 2. Degenerate Exponent $k = 0$ in Theorem 2.1

- **Source location**: Section 2.2, Theorem 2.1 (lines 373–391 of `FPP_graph_partition_article.tex`, `arXiv:2312.13861v1`).
- **Note**: Theorem 2.1 states the FPP partition replication bound for $n = p^{2k} + p^k + 1$ where $p$ is prime and $k$ is a non-negative integer, constructing the partition from the finite projective plane over the finite field of order $p^k$ (Section 1.1, line 149: *"where $q$ is a prime power $p^k$"*). For every positive integer $k \ge 1$, $\mathbb{F}_{p^k}$ is a finite field of order $p^k \ge 2$ and $\mathbb{P}^2(\mathbb{F}_{p^k})$ is a nondegenerate projective plane of order $p^k$ with $p^{2k} + p^k + 1$ points and lines and $p^k + 1$ points per line. At the boundary $k = 0$, $p^0 = 1$ is not the cardinality of any field, and no nondegenerate finite projective plane has order $1$ (every finite projective plane satisfies $\mathrm{order} > 1$, i.e., at least $3$ points per line, so that four points with no three collinear exist as stated on line 143).
- **Boundary witness (`Papers/arxiv_2312_13861/ProjectivePlanePartition.lean`)**: `Papers.arxiv_2312_13861.k_zero_not_projectivePlane_and_triangle_bound` proves both `¬ Configuration.ExistsFiniteProjectivePlane (p ^ 0)` and that for $n = p^{2 \cdot 0} + p^0 + 1 = 3$, the $3$-element triangle family `triangleSubsets` on $\mathrm{Fin}\; 3$ nevertheless realizes pairwise intersection size $1$ and subset size $p^0 + 1 = 2$.
- **Sharp amended statements (`Papers/arxiv_2312_13861/ProjectivePlanePartition.lean`)**:
  - `Papers.arxiv_2312_13861.fpp_replicationFactor_le_order_add_one` and `Papers.arxiv_2312_13861.fpp_replicationFactor_le_sqrt_add_one`: prove $RF \le q + 1 \le \sqrt{n} + 1$ for every finite projective plane of order $q$.
  - `Papers.arxiv_2312_13861.exists_fpp_partition_prime_pow`, `Papers.arxiv_2312_13861.exists_fpp_edgePartition_fin`, and `Papers.arxiv_2312_13861.exists_dfpp_partition_prime_pow`: prove the FPP and Determined FPP bounds over $\mathbb{P}^2(\mathbb{F}_{p^k})$ for all primes $p$ and $k \ne 0$.

## Source & Attribution

- **Title**: Graph partition method based on finite projective planes
- **Authors**: Oleg Kruglov, Anna Mastikhina, Oleg Senkevich, Dmitry Sirotkin, and Stanislav Moiseev (Huawei Technologies Co., Ltd.)
- **Copyright**: Copyright © 2023 Oleg Kruglov, Anna Mastikhina, Oleg Senkevich, Dmitry Sirotkin, and Stanislav Moiseev, retained under CC BY 4.0.
- **Source**: https://arxiv.org/abs/2312.13861v1 (`arXiv:2312.13861v1`, submitted 2023-12-21)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original preprint is licensed "as-is" without warranties or conditions of any kind; see Section 5 (Disclaimer of Warranties and Limitation of Liability) of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2312_13861/` and `Papers/arxiv_2312_13861/`, together with `README.md`, constitute an AI-generated formalization adapted from `arXiv:2312.13861v1` by translating and formalizing the mathematical definitions, statements, algorithms, and proofs in Lean 4. No endorsement by, or affiliation with, the original authors or Huawei Technologies Co., Ltd. is implied.

## Scope

- **Formalized Version**: `arXiv:2312.13861v1` (`FPP_graph_partition_article.tex`).
- **Scope**: Covers every mathematical definition, theorem, corollary, algorithm specification, and worked example in the article (Introduction metrics, Section 1, and Section 2). Section 3 (*Empirical results*, lines 463–600) reports experimental Apache Spark / GraphX cluster runtime tables on external datasets (`uk-2002`, `twitter-2010`, `com-friendster`, `arabic-2005`, `graph500`) and contains no mathematical definitions or theorems.

## Module Overview & Source Mapping

All declarations below reside in `namespace Papers.arxiv_2312_13861`.

| Paper Section | Informal Content (`arXiv:2312.13861v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Introduction (Eqs. 1–2) | Edge-partition balance $B$, replication factor $RF$, vertex-part double counting | `Papers/arxiv_2312_13861/PartitionMetrics.lean` | `Papers.arxiv_2312_13861.edgeVerts`, `IsEdgePartition`, `edgePartitionOfFun`, `balance`, `one_le_balance`, `replicationFactor`, `replicationFactor_eq_avg_vertexParts`, `minLoadBalance`, `minLoadBalance_le_one` |
| §1.1–1.2 | Constrained partitioning schema, `EdgePartition2D` ($RF \le 2\sqrt{n} - 1$, Theorem 1.1), `Torus` ($RF \le 1.5\sqrt{n} + 1$) | `Papers/arxiv_2312_13861/PartitionMetrics.lean` | `IsIntersectingFamily`, `IsConstrainedAssignment`, `exists_constrainedAssignment`, `replicationFactor_le_of_isConstrainedAssignment`, `gridCross`, `edgePartition2DAssign`, `edgePartition2D_replicationFactor_le`, `torusSubset`, `torus_replicationFactor_le` |
| §1.3 | Constrained degree lower bound $r \ge \sqrt{n}$ (Theorem 1.2), complete-graph bound $RF \ge \sqrt{\alpha}\sqrt{n}\sqrt{(m-1)/m}$ (Theorem 1.3), and $m \to \infty$ limit (Corollary 1.3.1) | `Papers/arxiv_2312_13861/LowerBounds.lean` | `mul_pred_ge_pred_of_pairwise_inter_nonempty`, `sqrt_le_of_pairwise_inter_nonempty`, `sqrt_le_of_pairwise_inter_nonempty_of_pos`, `counterexample_constrained_degree_n_eq_one`, `completeGraph_replicationFactor_ge`, `tendsto_completeGraphReplicationLowerBound` |
| §1.1 & §2.1–2.2 | Coordinate projective planes $\mathbb{P}^2(\mathbb{F}_{p^k})$, modular vertex hashing, FPP replication bound $RF \le p^k + 1 \le \sqrt{n} + 1$ (Theorem 2.1) | `Papers/arxiv_2312_13861/ProjectivePlanePartition.lean` | `projLineFinset`, `card_projLineFinset`, `card_inter_projLineFinset_eq_one`, `fpp_order_add_one_bounds`, `fpp_replicationFactor_le_order_add_one`, `card_projectivePlane_galoisField`, `order_projectivePlane_galoisField`, `exists_fpp_partition_prime_pow`, `exists_fpp_edgePartition_fin`, `k_zero_not_projectivePlane_and_triangle_bound` |
| §2.3 | Determined FPP (`DFPP`), Kőnig's perfect matching theorem on regular bipartite and Levi incidence graphs, deterministic same-line edge assignment | `Papers/arxiv_2312_13861/ProjectivePlanePartition.lean` | `Papers.arxiv_2312_13861.exists_isPerfectMatching_of_isBipartiteWith_of_isRegularOfDegree`, `Papers.arxiv_2312_13861.exists_isPerfectMatching_of_isBipartite_of_isRegularOfDegree`, `exists_isPerfectMatching_leviGraph`, `exists_incident_equiv_of_projectivePlane`, `dfppAssign`, `isConstrainedAssignment_dfppAssign`, `dfppAssign_replicationFactor_le`, `dfppAssign_same_line_eq`, `exists_dfpp_partition_prime_pow` |
| §2.4 | Worked Fano plane example over $\mathbb{Z}_2$ ($n = 7$, $8$ edges, $RF = 15/7 < \sqrt{7}$) | `Papers/arxiv_2312_13861/ProjectivePlanePartition.lean` | `fanoPointEquiv`, `fanoLineEquiv`, `fanoIncidentEquiv`, `fanoExampleGraph`, `fanoExamplePartition`, `fanoExample_replicationFactor_eq`, `fanoExample_replicationFactor_lt_sqrt_seven` |
| Umbrella | Public re-export of all modules | `Papers/arxiv_2312_13861/` | Exports `LowerBounds`, `PartitionMetrics`, `ProjectivePlanePartition` |

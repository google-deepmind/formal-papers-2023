# `arxiv-2308.07349` — On a Specific Problem of Partition of Graph

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Peisheng Yu, *On a specific problem of partition of graph* (`arXiv:2308.07349` `v1`, staged 2023-08-14 source in `main.tex`).

## Formalization Notes

The items below document mathematical discrepancies encountered while formalizing Peisheng Yu, *On a specific problem of partition of graph* (`arXiv:2308.07349` `v1`, staged 2023-08-14 source in `main.tex`).

### 1. Implicit degree / non-isolation condition $r(v) \leq d_v$ in Eq. (1), Eq. (5), and Eq. (20)

- **Source location (`arXiv:2308.07349` `v1`, 2023-08-14)**: Section 1 (lines 33–40, Eq. (1)), Section 2 Eq. (5) (line 65), and Section 3.2 Eq. (20) (lines 139–142).
- **Note**: In Section 1, $\mathcal{A}$ is assumed only to be a $2$-partition of $V$ (every $A \in \mathcal{A}$ has $|A| \geq 2$ and every pair $\{u, v\} \subseteq V$ belongs to a unique block $A \in \mathcal{A}$) whose induced subgraphs $G[A]$ are $c$-small. In Eq. (5) of Section 2 (line 65), the diagonal coefficient $r(v) = |\{A \in \mathcal{A} : v \in A\}|$ arising from $\sum_{i=1}^m (\sum_{v \in A_i} x_v)^2$ is bounded above by $d_v = \deg_G(v)$:
  $$\sum_{i=1}^m \sum_{u,v \in A_i} x_u x_v \leq \sum_{k=1}^n d_k x_k^2 + 2 \sum_{1 \leq i < j \leq n} x_i x_j.$$
  However, a $2$-partition can contain blocks $A$ in which $v \in A$ is an isolated vertex of $G[A]$, allowing $r(v) > d_v$ even when $G$ itself is connected and has no isolated vertices. Without requiring either $r(v) \leq d_v$ for all $v \in V$ or the stronger sufficient condition that no induced block $G[A]$ ($A \in \mathcal{A}$) has isolated vertices, Eq. (5), Eq. (1), and Eq. (20) do not hold as stated.
- **Counterexamples (`Errata.lean`)**:
  1. Disconnected graph ([`Papers.arxiv_2308_07349.erratum_missing_degree_bound_disconnected`](Papers/arxiv_2308_07349/Errata.lean)): on $V = \mathrm{Fin}\;4$, let $G = K_2 \sqcup K_2$ (`disconnPairGraph`, edges $\{0,1\}$ and $\{2,3\}$, every vertex has degree $1$) and let $\mathcal{A}$ (`allPairsFin4`) consist of all six $2$-element subsets of $V$. Then $\mathcal{A}$ is a $2$-partition, every $G[A]$ is isomorphic to $K_2$ or $E_2$ and hence $(1/2)$-small ($0 < 1/2 < 1$), yet for $S = \{0, 1\}$ we have $e(S, S^c) = 0$ while $e(S) = e(S^c) = 1$, violating Eq. (1) ($0 < 2/3$), Eq. (20) ($0 < 7/6$), and Eq. (5) at $x = (1, 1, -1, -1)$ ($0 < 4$).
  2. Connected graph ([`Papers.arxiv_2308_07349.erratum_missing_degree_bound_connected`](Papers/arxiv_2308_07349/Errata.lean)): on $V = \mathrm{Fin}\;12$, let $G$ (`bridgeBiCliqueGraph`) consist of two $K_{3,3}$ components on $\{0,\dots,5\}$ and $\{6,\dots,11\}$ joined by a single bridge edge $0 \sim 6$, and let $\mathcal{A}$ (`bridgeTwoPartition`) consist of $\{0,\dots,5\}$, $\{6,\dots,11\}$, and all $36$ cross-pairs $\{u, v\}$ ($u < 6 \leq v$). Then $G$ is connected, $\mathcal{A}$ is a $2$-partition, every $G[A]$ is $K_{3,3}$, $K_2$, or $E_2$ (all $(1/2)$-small), yet for $S = \{0,\dots,5\}$ we have $e(S, S^c) = 1$ and $e(S) = e(S^c) = 9$, violating Eq. (1) ($1 < 6$), Eq. (20) ($1 < 15/2$), and Eq. (5) at $x = (+1 \text{ on } S, -1 \text{ on } S^c)$ ($13 < 34$).
- **Amended formalization**: Theorems [`Papers.arxiv_2308_07349.dotProduct_mulVec_adjMatrix_le_of_twoPartition`](Papers/arxiv_2308_07349/MainBound.lean), [`Papers.arxiv_2308_07349.edgeCutCount_ge_lambda_min`](Papers/arxiv_2308_07349/MainBound.lean), and [`Papers.arxiv_2308_07349.edgeCutCount_ge_refined_piecewise`](Papers/arxiv_2308_07349/Refinement.lean) take `(hrle : ∀ v : V, blockDegree 𝒜 v ≤ G.degree v)` explicitly, paired with corollaries [`Papers.arxiv_2308_07349.edgeCutCount_ge_lambda_min_of_noIsolated`](Papers/arxiv_2308_07349/MainBound.lean) and [`Papers.arxiv_2308_07349.edgeCutCount_ge_refined_piecewise_of_noIsolated`](Papers/arxiv_2308_07349/Refinement.lean) assuming [`Papers.arxiv_2308_07349.IsTwoPartition.NoIsolatedSubgraphs`](Papers/arxiv_2308_07349/Defs.lean).

### 2. Missing upper bound $c < 1$ in Eq. (1), Eq. (15), and Eq. (18)–(20)

- **Source location (`arXiv:2308.07349` `v1`, 2023-08-14)**: Section 1 (lines 30–40, Eq. (1)), Section 2 Eq. (15) (line 104), and Section 3.2 Eq. (18)–(20) (lines 129–142).
- **Note**: Line 30 defines $c$-small graphs for an arbitrary positive real number $c > 0$, and line 40 states that $\lambda(c) = \frac{2(1-c)}{1+c}$ is a positive real number depending only on $c$. However, $\lambda(c) > 0$ requires $c < 1$ (since $\lambda(1) = 0$ and $\lambda(c) < 0$ for $c > 1$), the threshold $\frac{c^2}{4(1-c)}$ divides by zero at $c = 1$ and becomes negative for $c > 1$, and for $c > 1$ the inequality in Eq. (18) and Eq. (20) can fail because dividing by $1 - (1-c)(p^2+q^2)$ or multiplying by $4(1-c) < 0$ reverses inequalities.
- **Counterexample (`Errata.lean`)**: In [`Papers.arxiv_2308_07349.erratum_missing_c_lt_one`](Papers/arxiv_2308_07349/Errata.lean), consider $K_4$ (`⊤ : SimpleGraph (Fin 4)`) with the single-block $2$-partition $\mathcal{A} = \{\mathrm{Finset.univ}\}$. This configuration is connected, has no isolated subgraphs, satisfies $r(v) = 1 \leq 3 = \deg(v)$, and $K_4$ is $(3/4)$-small and hence $c$-small for every $c \geq 3/4$. At $c = 1$, $\lambda(1) = 0$ is not positive; at $c = 10$ with $S = \{0, 1\}$, we have $e(S) = e(S^c) = 1 > \frac{10^2}{4(1-10)} \cdot 4 = -\frac{100}{9}$ (so Case 1 applies), while the right-hand side of Eq. (18)/(20) evaluates to $\frac{2(1-10)}{11} \cdot 1 + \frac{10}{4} \cdot 4 = \frac{92}{11} > 4 = e(S, S^c)$.
- **Amended formalization**: Theorems [`Papers.arxiv_2308_07349.lambdaFactor_pos`](Papers/arxiv_2308_07349/Defs.lean), [`Papers.arxiv_2308_07349.edgeCutCount_ge_lambda_min`](Papers/arxiv_2308_07349/MainBound.lean), [`Papers.arxiv_2308_07349.edgeCutCount_ge_refinedBoundFn`](Papers/arxiv_2308_07349/Refinement.lean), [`Papers.arxiv_2308_07349.edgeCutCount_ge_sharpCaseOne`](Papers/arxiv_2308_07349/Refinement.lean), and [`Papers.arxiv_2308_07349.edgeCutCount_ge_refined_piecewise`](Papers/arxiv_2308_07349/Refinement.lean) include `(hc₁ : c < 1)`.

### 3. Missing denominator square in Eq. (17)

- **Source location (`arXiv:2308.07349` `v1`, 2023-08-14)**: Section 3.2, Eq. (17) (line 125).
- **Note**: Letting $f(p) = \frac{2(1-c)(1-2p+2p^2)e + c(p-p^2)n}{c + 2(1-c)(p-p^2)}$, Eq. (17) writes
  $$\frac{df(p)}{dp} = \frac{2p-1}{c + 2(1-c)(p-p^2)} \cdot (4(1-c)e - c^2 n),$$
  omitting the square on the denominator $(c + 2(1-c)(p-p^2))^2$ required by the quotient rule (though the sign and vanishing locus $p = 1/2$, $4(1-c)e - c^2 n$ used in the subsequent Case 1 / Case 2 analysis remain valid).
- **Counterexample (`Errata.lean`)**: In [`Papers.arxiv_2308_07349.erratum_eq17_missing_denominator_square`](Papers/arxiv_2308_07349/Errata.lean), taking $c = 1/2$, $e = 1$, $n = 1$, and $p = 1/4$ gives true derivative $f'(1/4) = -\frac{224}{121}$, whereas the expression written in Eq. (17) evaluates to $-\frac{14}{11} \neq -\frac{224}{121}$.
- **Amended formalization**: Theorem [`Papers.arxiv_2308_07349.hasDerivAt_refinedBoundFn`](Papers/arxiv_2308_07349/Refinement.lean) proves the exact derivative with denominator $(c + 2(1-c)(p-p^2))^2$, and the minimization in [`Refinement.lean`](Papers/arxiv_2308_07349/Refinement.lean) proves the Case 1 and Case 2 global inequalities algebraically via [`Papers.arxiv_2308_07349.refinedBoundFn_sub_half`](Papers/arxiv_2308_07349/Refinement.lean) and [`Papers.arxiv_2308_07349.refinedBoundFn_sub_zero`](Papers/arxiv_2308_07349/Refinement.lean).

## Source & Attribution

- **Title**: *On a specific problem of partition of graph*
- **Author**: Peisheng Yu
- **Retained Copyright**: Copyright © 2023 Peisheng Yu (retained by the author under the license below)
- **Source**: [`https://arxiv.org/abs/2308.07349`](https://arxiv.org/abs/2308.07349) (`arXiv:2308.07349v1` `v1`, `2023-08-14` TeX source; arXiv `math.CO`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — canonical URL: [`https://creativecommons.org/licenses/by/4.0/`](https://creativecommons.org/licenses/by/4.0/), full legal text: [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper and its adapted formalization are provided as-is without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2308_07349/` and the submodules under `Papers/arxiv_2308_07349/`) together with [`README.md`](README.md) is an AI-generated mathematical adaptation translated and formalized in Lean 4 from the original LaTeX preprint. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- **Mathematical scope**: Built on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`SimpleGraph`, `SimpleGraph.edgeCutCount`, `TauCeti.inducedEdgeCount`, `AssociationScheme.allOnes`, `Configuration.IsPairwiseBalanced`, `IsSteinerTriple`, `SteinerTriple.fanoBlocks`, `SimpleGraph.IsStar`, `SimpleGraph.IsCompleteBipartite`, `SimpleGraph.IsCompleteMultipartite`), the formalization proves the definitions, intermediate identities, `c`-small graph examples, main Laplacian cut lower bound, and refined piecewise bound for every finite simple graph `G : SimpleGraph V` admitting a `2`-partition `𝒜 : Finset (Finset V)` (`IsTwoPartition 𝒜`: every block has size at least `2` and every distinct pair of vertices belongs to a unique block of `𝒜`) into `c`-small induced subgraphs `G[A]` with `0 < c < 1` and block degree bound `∀ v, blockDegree 𝒜 v ≤ G.degree v` (implied when no induced subgraph `G[A]` has isolated vertices, `IsTwoPartition.NoIsolatedSubgraphs G 𝒜`):
  - Main cut lower bound Eq. (1) / Eq. (15): `e(S, Sᶜ) ≥ (2 * (1 - c) / (1 + c)) * min(e(S), e(Sᶜ))` (`edgeCutCount_ge_lambda_min`, `edgeCutCount_ge_lambda_min_of_noIsolated`).
  - Examples of `c`-small graphs (Section 3.1): star graphs (`c = 1/2`), complete bipartite graphs (`c = 1/2`), and complete `s`-partite graphs (`c = (s - 1)/s` for `s ≥ 2`).
  - Refined bound (Section 3.2): continuous bound `edgeCutCount_ge_refinedBoundFn`, corrected derivative `hasDerivAt_refinedBoundFn`, strict Case 1 sharpening `edgeCutCount_ge_sharpCaseOne`, Case 1/Case 2 bounds (`edgeCutCount_ge_caseOne`, `edgeCutCount_ge_caseTwo`), and piecewise bound `edgeCutCount_ge_refined_piecewise`.
  - Non-vacuity and intended-domain witnesses (`Witnesses.lean`): Fano-plane `STS(7)` `2`-partitions (`SteinerTriple.fanoBlocks`) on both `K_7` (`c = 2/3`) and the `14`-edge non-complete Fano-star union graph (`c = 1/2`), verifying both Case 1 and Case 2 alongside the main inequality.
  - Three statement discrepancies in the staged `v1` source—the implicit degree/non-isolation condition `r(v) ≤ d_v` needed in Eq. (1)/(5)/(20), the upper bound `c < 1` needed in Eq. (1)/(15)/(18)–(20), and a missing square on the denominator of Eq. (17)—are documented with compiling counterexamples and amended statements in `## Formalization Notes`.

## Module Structure and Source Correspondence

Package modules: [`Papers/arxiv_2308_07349/`](Papers/arxiv_2308_07349/) (`Papers.arxiv_2308_07349`, all declarations strictly inside `namespace Papers.arxiv_2308_07349`).

| Module | Source section (`main.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2308_07349/Defs.lean) | Section 1 (lines 30–40), Section 2 (lines 62–65, Eq. (8)–(9) lines 83–84) | `IsCSmall`, `isCSmall_iff_dotProduct_mulVec`, `isCSmall_iff_forall`, `IsCSmall.mono`, `isCSmall_congr`, `IsTwoPartition`, `isTwoPartition_iff_isPairwiseBalanced`, `isTwoPartition_of_isSteinerTriple`, `IsTwoPartition.pairBlock`, `blockDegree`, `sum_blocks_sq_eq`, `IsTwoPartition.NoIsolatedSubgraphs`, `blockDegree_le_degree_of_noIsolated`, `sum_degree_eq_two_mul_inducedEdgeCount_add_edgeCutCount`, `lambdaFactor` |
| [`MainBound.lean`](Papers/arxiv_2308_07349/MainBound.lean) | Section 1 Eq. (1) (lines 37–40), Section 2 Eq. (2)–(15) (lines 46–105) | `cutTestVec`, `cutTestVec_offDiag_sum`, `cutTestVec_orderedPair_sum`, `edgeCutCount_eq_lapMatrix_quadForm`, `lapMatrix_quadForm_eq_deg_sub_adj`, `dotProduct_mulVec_adjMatrix_eq_sum_blocks`, `dotProduct_mulVec_adjMatrix_le_of_twoPartition`, `lapMatrix_quadForm_ge_of_twoPartition`, `sum_degree_mul_cutTestVec_sq`, `edgeCutCount_weighted_ineq`, `edgeCutCount_ge_ratio_min`, `edgeCutCount_ge_lambda_min`, `edgeCutCount_ge_lambda_min_of_noIsolated` |
| [`Examples.lean`](Papers/arxiv_2308_07349/Examples.lean) | Section 3.1 (lines 110–116) | `isCSmall_starGraph`, `isCSmall_of_isStar`, `isCSmall_completeBipartiteGraph`, `isCSmall_of_completeBipartite`, `isCSmall_of_isCompleteBipartite`, `isCSmall_completeMultipartiteGraph`, `isCSmall_completeEquipartiteGraph`, `isCSmall_of_isCompleteMultipartite` |
| [`Refinement.lean`](Papers/arxiv_2308_07349/Refinement.lean) | Section 3.2 Eq. (16)–(20) (lines 119–142) | `refinedBoundFn`, `hasDerivAt_refinedBoundFn`, `refinedBoundFn_ge_half`, `refinedBoundFn_ge_zero`, `edgeCutCount_ge_refinedBoundFn`, `edgeCutCount_ge_sharpCaseOne`, `edgeCutCount_ge_caseOne`, `edgeCutCount_ge_caseTwo`, `edgeCutCount_ge_refined_piecewise`, `edgeCutCount_ge_refined_piecewise_of_noIsolated` |
| [`Witnesses.lean`](Papers/arxiv_2308_07349/Witnesses.lean) | Non-degenerate Fano-plane `2`-partition witnesses | `isTwoPartition_fanoBlocks`, `fanoStarUnionGraph`, `fano_complete_intended_witness`, `fano_starUnion_intended_witness` |
| [`Errata.lean`](Papers/arxiv_2308_07349/Errata.lean) | Counterexamples for `## Formalization Notes` | `disconnPairGraph`, `erratum_missing_degree_bound_disconnected`, `bridgeBiCliqueGraph`, `erratum_missing_degree_bound_connected`, `wholeBlockFin4`, `erratum_missing_c_lt_one`, `erratum_eq17_missing_denominator_square` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_07349
lake exe axioms --module Papers.arxiv_2308_07349
```

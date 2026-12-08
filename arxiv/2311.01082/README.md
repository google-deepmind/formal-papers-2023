# The Feasibility Problem — The Family $\mathcal{F}(G)$ of All Induced $G$-Free Graphs (`arXiv:2311.01082`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every definition, proposition, lemma, theorem, and corollary in `inducedGfree3.tex` (`arXiv:2311.01082`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes and statement discrepancies identified in the compiled LaTeX source `inducedGfree3.tex` (`arXiv:2311.01082`, lines 1–440).

### 1. Boundary Condition $|V(G)| \le 1$ in the Main Theorem (Section 1, lines 100–102)

- **Source statement**: `Theorem (Main)` states: *"Let $G$ be a graph --- the family ${\cal F}(G)$ of all induced $G$-free graphs is feasible if and only if $G$ is not a member of $\mbox{TNF} = \{ K_k, K_k\backslash K_2, \overline{K_k}, \overline{K_k \backslash K_2}\}$ for $k \geq 2$."*
- **Note**: Because $\mathrm{TNF}$ is defined only for $k \ge 2$, the graphs $K_0$ (empty vertex set) and $K_1$ (one vertex, zero edges) do not belong to $\mathrm{TNF}$. However, every graph on $n \ge 1$ vertices contains $K_0$ and $K_1$ as induced subgraphs, so $\mathcal{F}(K_0)$ and $\mathcal{F}(K_1)$ contain no graphs on $n \ge 1$ vertices and are therefore not feasible.
- **Counterexample and formalization**:
  - Compiling counterexample: `Papers.arxiv_2311_01082.not_inTNF_top_fin_one_and_not_isFeasible` in [`MainTheorem.lean`](Papers/arxiv_2311_01082/MainTheorem.lean) proves `¬ InTNF (⊤ : SimpleGraph (Fin 1))` alongside `¬ IsFeasible (inducedFreeClass (⊤ : SimpleGraph (Fin 1)))`.
  - Adjusted formulation: `Papers.arxiv_2311_01082.isFeasible_inducedFreeClass_iff` states the equivalence under `[Nontrivial W]` ($|V(G)| \ge 2$), and `Papers.arxiv_2311_01082.isFeasible_inducedFreeClass_iff_nontrivial` states the unrestricted equivalence `IsFeasible (inducedFreeClass G) ↔ Nontrivial W ∧ ¬ InTNF G`.

### 2. Reversed Inequality Direction in the Upper-Bound Argument for $f(n, \mathcal{F}(K_k \setminus K_2))$ (Section 4, line 430)

- **Source statement**: Section 4 (line 430) writes: *"Now suppose $G$ is a graph on $n$ vertices and $\binom{n}{2}-  t$ edges  where $ t \geq 1$ and   $n  -2t \leq  k-2$. The missing $t$ edges can cover (in the complement) at most $2t$ vertices hence in $G$ there are at least $k-2$ vertices forming a clique  and adjacent to all vertices of $G$."*
- **Note**: For the remaining uncovered vertices (at least $n - 2t$ of them) to number at least $k - 2$, the inequality must be $n - 2t \ge k - 2$ (equivalently $2t \le n - k + 2$, i.e., $t \le \lfloor (n - k + 2)/2 \rfloor$), rather than $n - 2t \le k - 2$. Under the printed inequality $n - 2t \le k - 2$, taking $t$ large allows $G$ to avoid $K_k \setminus K_2$ altogether.
- **Counterexample and formalization**:
  - Compiling counterexample: `Papers.arxiv_2311_01082.completeBipartite_two_three_counterexample` in [`ExtremalBounds.lean`](Papers/arxiv_2311_01082/ExtremalBounds.lean) exhibits $G = K_{2,3}$ on $n = 5$ vertices with $k = 4$ and $t = 4$, which has $\binom{5}{2} - 4 = 6$ edges and satisfies $n - 2t = -3 \le 2 = k - 2$ (both in $\mathbb{Z}$ and in truncated $\mathbb{N}$), yet is triangle-free and therefore induced-$(K_4 \setminus K_2)$-free.
  - Adjusted formulation: `Papers.arxiv_2311_01082.cliqueMinusEdge_isIndContained_of_edgeFinset_eq` in [`ExtremalBounds.lean`](Papers/arxiv_2311_01082/ExtremalBounds.lean) establishes the universal-clique embedding under the corrected hypothesis `k - 2 ≤ n - 2 * t` (`1 ≤ t`), yielding the paper's intended bound `minInfeasibleEdges (inducedFreeClass (cliqueMinusEdge k)) n ≤ n.choose 2 - (n - k + 2) / 2` (`minInfeasibleEdges_cliqueMinusEdge_le`).

## Source & Attribution

- **Title**: *The Feasibility Problem -- the family ${\cal F}$$(G)$ of all induced $G$-free graphs*
- **Author(s)**: Yair Caro, Matthew Cassar, Josef Lauri, Christina Zarb
- **Copyright**: Copyright © 2023 Yair Caro, Matthew Cassar, Josef Lauri, Christina Zarb (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01082 (`arXiv:2311.01082v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled source coverage**: All definitions, propositions, lemmas, theorems, and corollaries in the compiled document `inducedGfree3.tex` (lines 1–440, stopping strictly at `\end{document}`) are formalized in `namespace Papers.arxiv_2311_01082`.
- **Boundary & formalization notes**: For graphs $G$ on at most one vertex ($K_0$ or $K_1$), every graph on $n \ge 1$ vertices contains $G$ as an induced subgraph, so $\mathcal{F}(G)$ is not feasible even though $\mathrm{TNF}$ restricts to $k \ge 2$; the main classification is stated both for nontrivial vertex types (`[Nontrivial W]`) and unconditionally (`Nontrivial W ∧ ¬ InTNF G`). See `## Formalization Notes` for full details and compiling counterexamples.

## Module Map

- [`Papers/arxiv_2311_01082/`](Papers/arxiv_2311_01082/): Root umbrella re-exporting all six formalization modules.
- [`Papers/arxiv_2311_01082/Basic.lean`](Papers/arxiv_2311_01082/Basic.lean): Feasibility invariants (`IsFeasiblePair`, `IsFeasible`, `feasiblePairs`, `infeasiblePairs`, `infeasibleEdgeSet`, `minInfeasibleEdges`, `maxInfeasibleEdges`, `feasibleDensity`, `infeasibleDensity`), containment and complementation properties (`IsFeasible.mono`, `isFeasible_complClass_iff`, `IsFeasible.inducedFreeClass_of_isIndContained`), connected-graph and Turán examples, the trivial non-feasible family `InTNF`, and the graph families `hGraph` ($H(p, q, r)$) and `splitGraph` ($S(p, r)$).
- [`Papers/arxiv_2311_01082/UEP.lean`](Papers/arxiv_2311_01082/UEP.lean): The Universal Elimination Process (`uepGraph`), exact edge count, structural isomorphism to `hGraph`, feasibility of induced-$K_{1,r}$-free ($r \ge 3$), induced-$P_r$-free ($r \ge 3$), and induced-$r K_2$-free ($r \ge 2$) graph classes, and feasibility dichotomies for `splitGraph` and `hGraph p 0 r`.
- [`Papers/arxiv_2311_01082/K3K2Elimination.lean`](Papers/arxiv_2311_01082/K3K2Elimination.lean): The $\{K_3, K_2\}$-packing lemma, the elimination family `qGraph`, exact edge-count coverage of $[0, \binom{n}{2}]$, induced-$H(p, q, r)$-freeness, and feasibility of $\mathcal{F}(H(p, q, r))$ for $p \ge 4$ and $2 \le q \le p - 2$.
- [`Papers/arxiv_2311_01082/MainTheorem.lean`](Papers/arxiv_2311_01082/MainTheorem.lean): Case analysis for $H(p, q, r)$ when $p = 2$, $p = 3$, and $p \ge 4$ ($q = 1, p - 1$), induced-subgraph closure of `hGraph` (`exists_hGraph_iso_of_embedding`), and the complete Main Theorem (`isFeasible_inducedFreeClass_iff` and `isFeasible_inducedFreeClass_iff_nontrivial`).
- [`Papers/arxiv_2311_01082/FurtherResults.lean`](Papers/arxiv_2311_01082/FurtherResults.lean): Non-feasibility of $\mathcal{F}(\mathrm{Paw}, \mathrm{Claw})$ and $\mathcal{F}(P_3 \cup K_1, K_3 \cup K_1)$ with exact infeasible edge range $\lfloor n/2 \rfloor + 1 \le m \le n - 2$ ($n \ge 5$), and feasibility of $\mathcal{F}(\mathrm{Paw}, K_{1,r})$ for all $r \ge 4$ via `splitPackedGraph`.
- [`Papers/arxiv_2311_01082/ExtremalBounds.lean`](Papers/arxiv_2311_01082/ExtremalBounds.lean): Bounds on $f(n, \mathcal{F}(K_k \setminus K_2))$ and $F(n, \mathcal{F}(K_2 \cup (k - 2) K_1))$ for $n \ge k \ge 3$, empty-infeasible Turán boundary, and compiling errata counterexamples.

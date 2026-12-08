# Some Ramsey-type results (`arXiv:2305.01909v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jin Sun, *"Some Ramsey-type results"* (`arXiv:2305.01909v2`, 2023), in
`namespace Papers.arxiv_2305_01909`.

## Formalization Notes

The notes below record mathematical statement discrepancies encountered while formalizing Jin Sun,
*"Some Ramsey-type results"*, `arXiv:2305.01909v2` (`main.tex`).

### 1. Theorem 1.9 (`main.tex:234-246`, proof `main.tex:447-469`)

#### Source statement

For a family $\mathcal{H}$ of finite simple graphs, Theorem 1.9 (`main.tex:234-246`) states that
the following three conditions are equivalent:

1. There exist constants $c_1, c_2$ such that $\#\{v \in V(G) : \alpha(N(v)) \ge c_1\} < c_2$ for
   every $\mathcal{H}$-free finite graph $G$.
2. There exist constants $c_1, c_2$ such that $\#\{v \in V(G) : c(N(v)) \ge c_1\} < c_2$ for every
   $\mathcal{H}$-free finite graph $G$.
3. $\mathcal{H} \le \{K_{n,n}, nK_{1,n}, K_n + E_n, K_n^n\}$ for some positive integer $n$.

In the proof of `(2) → (3)` (`main.tex:450-452`), line 451 sets $n = c_1 + c_2$ and
writes that $\#\{v \in V(G) : c(N(v)) \ge c_1\}$ for $G = K_{n,n}, nK_{1,n}, K_n + E_n, K_n^n$
equals $2n, n, n, n$ respectively.

#### Note

In the split join $G = K_m + E_m$, every vertex has neighborhood component count $c(N(v)) \le 1$:

- For each clique vertex $v \in V(K_m)$ with $m \ge 2$, the neighborhood $N(v)$ induces
  $K_{m-1} + E_m$, in which every vertex of $E_m$ is adjacent to the nonempty clique $K_{m-1}$;
  hence $G[N(v)]$ is connected and $c(N(v)) = 1$ (whereas $\alpha(N(v)) = m$). For $m = 1$,
  $G[N(v)] \cong E_1$ also satisfies $c(N(v)) = 1$.
- For each independent-part vertex $v \in V(E_m)$ with $m \ge 1$, the neighborhood $N(v) = V(K_m)$
  induces a nonempty clique $K_m$, so $G[N(v)]$ is connected and $c(N(v)) = 1$.

Consequently, taking the nonempty finite family
$\mathcal{H} = \{K_{2,2}, 2K_{1,2}, K_2^2\}$:

- Every $\mathcal{H}$-free finite graph satisfies `(2)` with uniform constants $c_1, c_2$.
- Every split join $K_m + E_m$ ($m \ge 1$) is $\mathcal{H}$-free (since $K_m + E_m$ is a split
  graph and therefore contains none of $K_{2,2} \cong C_4$, $2K_{1,2}$, or $K_2^2$ as an induced
  subgraph), so $\mathcal{H} \not\le \{K_{n,n}, nK_{1,n}, K_n + E_n, K_n^n\}$ for every $n \ge 1$,
  and `# {v ∈ V(K_m + E_m) : α(N(v)) ≥ m} ≥ m` grows without bound as $m \to \infty$.

Thus `(2)` implies neither `(3)` nor `(1)`.

#### Counterexample and adjusted formulation in Lean

All results below are proved under standard Lean axioms in
`Papers/arxiv_2305_01909/LargeLocalIndepAndComp.lean`:

- **Neighborhood connectivity on $K_m + E_m$**:
  `Papers.arxiv_2305_01909.splitJoin_neighborComponentCount_le_one` and
  `Papers.arxiv_2305_01909.isFamilyFree_counterexample_splitJoin`.
- **Counterexample to `(2) → (3)` and `(2) → (1)`**:
  `Papers.arxiv_2305_01909.counterexample_bounded_large_neighborComp_not_localIndep` (using
  `Papers.arxiv_2305_01909.largeNeighborCompCounterexampleFamily`).
- **Valid implications of Theorem 1.9**:
  `(1) → (2)` (`Papers.arxiv_2305_01909.bounded_large_neighborComp_of_bounded_large_localIndep`)
  and `(1) ↔ (3)` (`Papers.arxiv_2305_01909.bounded_large_localIndep_iff`, plus $h$-index form
  `Papers.arxiv_2305_01909.bounded_localIndep_vertexHIndex_iff`).
- **Sharp characterization of `(2)`**: omitting $K_n + E_n$ from the forbidden family yields the
  exact equivalence `(2) ↔ ∃ n ≥ 1, ℋ ≤ {K_{n,n}, nK_{1,n}, K_n^n}`
  (`Papers.arxiv_2305_01909.bounded_large_neighborComp_iff`, plus $h$-index form
  `Papers.arxiv_2305_01909.bounded_neighborComp_vertexHIndex_iff`).

## Source & Attribution

- **Title**: *Some Ramsey-type results*
- **Author(s)**: Jin Sun (School of Mathematical Sciences, University of Science and Technology of China)
- **Copyright**: Copyright © 2023 Jin Sun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01909 (`arXiv:2305.01909v2`, `arXiv:2305.01909`, submitted 2023-05-03; arXiv `math.CO`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. Mathematical definitions, statements, and proofs have been translated and formalized in Lean 4, with one statement adjustment documented in `## Formalization Notes`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

Every compiled definition, graph family construction (including the five parametrized graphs
$K_{1,n}^*$, $K_n^*$, $CK_n$, $T_n$, and $K_n^n$ of Figure 1), proposition, lemma, theorem,
corollary, and concluding remark in `arXiv:2305.01909v2` is formalized on `SimpleGraph` and
`BipartiteGraph` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with
no additional axioms or conditional hypotheses.

One statement discrepancy in Theorem 1.9 (`main.tex:234-246`)
is recorded in `## Formalization Notes`: while `(1) → (2)` and `(1) ↔ (3)` hold as stated for
$\{K_{n,n}, nK_{1,n}, K_n + E_n, K_n^n\}$, every vertex $v$ of the split join $K_m + E_m$ satisfies
$c(N(v)) \le 1$, so condition `(2)` (uniformly bounded counts of vertices with large neighborhood
component count $c(N(v))$) is instead characterized by
$\mathcal{H} \le \{K_{n,n}, nK_{1,n}, K_n^n\}$ (`bounded_large_neighborComp_iff`), as witnessed by
the counterexample `counterexample_bounded_large_neighborComp_not_localIndep`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_01909/Defs.lean` | Finite graph families (`FinGraphFamily`, `IsFamilyFree`, `FamilyLe`), vertex-parameter inequality chain $\mathrm{adh}(v) \le c(N(v)) \le \alpha(N(v)) \le \deg(v)$ (`vertex_parameter_chain`), vertex $h$-index (`vertexHIndex`, `bounded_vertexHIndex_iff_exists_two_bounds`, `exists_two_bounds_iff_exists_equal_bound`), connected-component restriction bridges, multicolor Ramsey's theorem (`ramsey_multicolor_clique`), and Diestel's connected Ramsey proposition (`diestel_connected_ramsey`). |
| `Papers/arxiv_2305_01909/ForbiddenFamilies.lean` | Figure 1 graph $T_n$ (`splitApexGraph`), canonical forbidden-subgraph families for all connected, general, and large-parameter characterizations, induced-subgraph monotonicity lemmas, and Proposition 1.7 characterizing uniformly bounded maximum degree $\Delta(G)$ (`bounded_maxDegree_iff`). |
| `Papers/arxiv_2305_01909/ConnectedDegree.lean` | Lemma 2.1 on bipartite induced matchings and its tightness construction (`bipartite_induced_matching_ge`, `bipartite_induced_matching_tight`), Theorem 1.3 characterizing bounded $\#\{v : \deg(v) \ge 2\}$ in connected $\mathcal{H}$-free graphs (`bounded_connected_deg_ge_two_iff`), and the $C_4$ witness (`connected_deg_ge_two_cycleGraph_four_witness`). |
| `Papers/arxiv_2305_01909/ConnectedLocalIndep.lean` | Theorem 1.4 characterizing bounded $\#\{v : \alpha(N(v)) \ge 2\}$ in connected $\mathcal{H}$-free graphs (`bounded_connected_localIndep_ge_two_iff`) via connected deletion of simplicial vertices and two-color / $2^8$-color Ramsey analysis, plus $K_4$ / $K_{1,3}$ witnesses (`top_fin_four_connectedLocalIndepTwo_witness`). |
| `Papers/arxiv_2305_01909/ConnectedLocalAndCut.lean` | Theorem 2.2 on Furuya's domination / connected-domination characterization (`furuya_domination_family_tfae`), Lemma 2.3 on cut-vertex containment in connected dominating sets (`cutVertex_mem_of_isConnectedDominatingSet`, `two_le_vertexAdhesion_mem_of_isConnectedDominatingSet`), Theorem 1.6 on bounded cut-vertex counts and its multi-parameter formulation (`bounded_connected_vertexAdhesion_ge_two_iff`, `bounded_connected_vertexAdhesion_ge_two_iff_multi`), Theorem 1.5 on bounded $\#\{v : c(N(v)) \ge 2\}$ (`bounded_connected_neighborComp_ge_two_iff`), and the $C_4$ separation witness (`cycleGraph_four_adhesion_neighborComp_witness`). |
| `Papers/arxiv_2305_01909/LargeDegreeAndAdhesion.lean` | Lemma 3.1 on multipartite biclique / empty Ramsey extraction (`multipartite_biclique_or_empty_ramsey`), Theorem 1.8 on bounded high-degree vertex counts together with its degree $h$-index and single-constant formulations (`bounded_large_degree_iff`, `bounded_degree_vertexHIndex_iff`, `bounded_large_degree_single_const_iff`), Theorem 1.10 on bounded high-adhesion vertex counts and adhesion $h$-index (`bounded_large_vertexAdhesion_iff`, `bounded_vertexAdhesion_vertexHIndex_iff`), and $K_m$ separation (`largeAdhesionForbiddenFamily_two_free_top_separation`). |
| `Papers/arxiv_2305_01909/LargeLocalIndepAndComp.lean` | Theorem 1.9: `(1) → (2)` (`bounded_large_neighborComp_of_bounded_large_localIndep`), `(1) ↔ (3)` and its $h$-index form (`bounded_large_localIndep_iff`, `bounded_localIndep_vertexHIndex_iff`), the sharp characterization of `(2)` and its $h$-index form (`bounded_large_neighborComp_iff`, `bounded_neighborComp_vertexHIndex_iff`), and the split-join counterexample (`splitJoin_neighborComponentCount_le_one`, `counterexample_bounded_large_neighborComp_not_localIndep`). |
| `Papers/arxiv_2305_01909/DisconnectedCorollaries.lean` | Corollaries 4.1–4.4 extending the four connected nontrivial-vertex characterizations to general finite $\mathcal{H}$-free graphs (`bounded_deg_ge_two_iff`, `bounded_localIndep_ge_two_iff`, `bounded_neighborComp_ge_two_iff`, `bounded_vertexAdhesion_ge_two_iff`) and the $m P_3$ disconnected separation witness (`disconnected_adhesion_two_separation_witness`). |
| `Papers/arxiv_2305_01909/` | Top-level module exporting the formalization of `arXiv:2305.01909v2`. |

# Formalization of Kierstead–Ren (`arXiv:2305.05045`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of H. A. Kierstead and E. R. Ren, *"Improved upper bounds on longest-path and maximal subdivision transversals"* (`arXiv:2305.05045`, *Discrete Mathematics*, 2023).

## Formalization Notes

### Statement Discrepancy: Nonempty Edge Set in Proposition 1 (`prop:I`)

- **Source location**: `main.tex`, Section 1 (`\begin{proposition}\label{prop:I}`, lines 101–105, and the preliminary remark on line 99) and Section 3 (proof of Proposition 1, lines 425–428), in `arXiv:2305.05045` (`NOTICE` records `arXiv:2305.05045` without a separate `vN` tag).
- **Note**: Proposition 1 states that if $M$ is a connected multigraph with $c$ cut-edges and $G$ is a graph such that $\mathcal{L}(M, G)$ is not pairwise intersecting, then $\kappa(G) \le \|M\|^2 - c\|M\| + \binom{c}{2}$. This omits the requirement that $M$ has at least one edge ($E(M) \neq \emptyset$, i.e., $\|M\| \ge 1$). For the single-vertex edgeless multigraph $M = K_1$ ($|V(M)| = 1$, $\|M\| = 0$, $c = 0$) and $G = K_2$ (a $1$-connected simple graph on two vertices), every maximum $M$-subdivision in $G$ is a single-vertex subgraph with $0$ edges, so $\mathcal{L}(K_1, K_2)$ consists of the two disjoint vertex singletons and is not pairwise intersecting, while $\kappa(K_2) = 1 > 0 = 0^2 - 0 \cdot 0 + \binom{0}{2}$. In the Section 3 proof (`main.tex:425–428`), the auxiliary bipartite multigraph $\mathcal{H}$ with $V(\mathcal{H}) = \bigcup_{e \in F}(Q_e \cup R_e)$ and $E(\mathcal{H}) = \mathcal{T}$ requires $F = E(M) \neq \emptyset$ so that connector paths in $\mathcal{T}$ can be assigned endpoints in $\mathcal{H}$. (Similarly, the remark at `main.tex:99` that $(\|M\|^2 + 1)$-connectivity guarantees pairwise intersection requires $\|M\| \ge 1$, since $\|K_1\|^2 + 1 = 1$ and $K_2$ is $1$-connected.)
- **Formal counterexample**: `Papers.arxiv_2305_05045.proposition_pairwiseIntersecting_counterexample_edgeless` in [PairwiseIntersecting.lean](Papers/arxiv_2305_05045/PairwiseIntersecting.lean) constructs `M = Graph.noEdge ({()} : Set Unit) Empty` (`K₁`) and `G = ⊤ : SimpleGraph (Fin 2)` (`K₂`), proving in Lean that `M.Connected`, `E(M) = ∅`, `¬ IsPairwiseIntersecting (maxSubdivisionSet M G)`, `G.vertexConnectivity = 1`, and `((0 : ℕ) : ℕ∞) < G.vertexConnectivity`.
- **Formalized statement**: `Papers.arxiv_2305_05045.proposition_pairwiseIntersecting` in [PairwiseIntersecting.lean](Papers/arxiv_2305_05045/PairwiseIntersecting.lean) makes `(hE : E(M).Nonempty)` explicit and establishes the connectivity upper bound `E(M).ncard ^ 2 - M.bridgeSet.ncard * E(M).ncard + M.bridgeSet.ncard.choose 2`.

## Source & Attribution

- **Title**: *Improved upper bounds on longest-path and maximal-subdivision transversals*
- **Author(s)**: H.A. Kierstead, E.R. Ren
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.05045 (`arXiv:2305.05045v1`); DOI: https://doi.org/10.1016/j.disc.2023.113514; Discrete Mathematics (Rank #107)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

*(Note: `NOTICE` records the identifier `arXiv:2305.05045` without an explicit `vN` version tag, matching the 2023 Discrete Mathematics publication.)*

## Scope

All definitions, lemmas, propositions, and main theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

- **Graph setting**: Main transversal and connectivity results use finite simple host graphs `[Finite V]` and connected multigraphs `M : Graph W F` with finite edge sets `(hEfin : E(M).Finite)`, matching the paper's standing finite setting (`|G| = |V|`, `‖M‖ = |E(M)|`). The folklore intersection theorem for maximum paths (`isPairwiseIntersecting_maxPathSubgraph` and `isPairwiseIntersecting_maxSubdivisionSet_K2Graph`) is proved without finiteness on `V`.
- **Nonempty edge set in Proposition 1**: Proposition 1 (`prop:I`) requires `E(M).Nonempty` (`E(M) ≠ ∅`); see `## Formalization Notes` for the edgeless counterexample `proposition_pairwiseIntersecting_counterexample_edgeless` (`M = K₁`, `G = K₂`). Theorem `Main` (`main` and `main_of_card_ge_pow_six`) handles `E(M) = ∅` directly without needing `E(M).Nonempty`.
- **Cited background results**: Menger's theorem (`[Men]`) is imported from `TauCeti` (`SimpleGraph.exists_paths_setSeparator_card_eq`), and the prior bound `τ(M, G) ≤ 8 ‖M‖^{5/4} |G|^{3/4}` (`[MML]`) is stated in Section 1 of the paper solely for comparison with `main`.

## Main Results

All declarations live in `namespace Papers.arxiv_2305_05045`, exported by [Papers/arxiv_2305_05045/](Papers/arxiv_2305_05045/).

- **Main transversal bound (Theorem `Main`)**:
  - `main`: if `M` is connected with finitely many edges, `maxSubdivisionSet M G` is pairwise intersecting on a finite graph `G`, and `|E(M)|^3 < |V|`, then
    $$\tau(M, G) \le \max\bigl(5 |V|^{2/3},\, 2 |E(M)|^2 |V|^{1/3}\bigr).$$
  - `main_of_card_ge_pow_six`: in particular, if `|E(M)|^6 \le |V|`, then $\tau(M, G) \le 5 |V|^{2/3}$.
- **Gallai number bound**:
  - `isPairwiseIntersecting_maxPathSubgraph` and `isPairwiseIntersecting_maxSubdivisionSet_K2Graph`: any two maximum paths in a connected simple graph share a vertex.
  - `gallaiNumber_le_five_mul_rpow`: every finite connected simple graph `G` satisfies $\mathrm{Gal}(G) \le 5 |V|^{2/3}$.
- **Connectivity bound for pairwise intersection (Proposition `prop:I`)**:
  - `proposition_pairwiseIntersecting`: if `M` is connected with `E(M).Nonempty` and `c` bridges (`M.bridgeSet.ncard`), and `maxSubdivisionSet M G` is not pairwise intersecting on a finite graph `G`, then
    $$\kappa(G) \le |E(M)|^2 - c |E(M)| + \binom{c}{2}.$$
  - `isPairwiseIntersecting_of_vertexConnectivity_gt`, `isPairwiseIntersecting_of_isVertexConnected`, `main_of_isVertexConnected`, and `transversalNum_C1Graph_le_five_mul_rpow` (yielding $\tau(C_1, G) \le 5 |V|^{2/3}$ for finite `2`-vertex-connected graphs).
- **Joint non-vacuity checks**:
  - `cycleGraph_four_nonvacuity`: verifies all hypotheses and bounds for `K2Graph` and `C1Graph` on `SimpleGraph.cycleGraph 4`.
  - `banana_fin9_nonvacuity`: verifies all hypotheses and bounds simultaneously for a non-simple `2`-parallel-edge multigraph (`Graph.banana 0 1 Set.univ`) inside `⊤ : SimpleGraph (Fin 9)`.

## Section-to-Module Map

| Source section | Lean module | Contents |
|:--- |:--- |:--- |
| Section 1 & Section 2 setup | [Defs.lean](Papers/arxiv_2305_05045/Defs.lean) | `SubdivisionWitness`, `IsSubdivision`, `IsMaxSubdivision`, `maxSubdivisionSet`, `IsPairwiseIntersecting`, `IsTransversal`, `transversalNum`, `gallaiNumber`, `K2Graph`, `C1Graph`, `IsPretransversal` |
| Section 2 (`conpath`, `short`, `small` partition) | [CycleLemmas.lean](Papers/arxiv_2305_05045/CycleLemmas.lean) | `conpath_length_lt`, `conpath_walk`, `IsCycle.exists_long_short_paths`, `short_cycle`, `IsCycle.exists_separated_subpaths` |
| Section 2 & Section 3 surgery | [Surgery.lean](Papers/arxiv_2305_05045/Surgery.lean) | Path/cycle subpath surgery, `SubdivisionWitness.replace_edgeWalk`, `exists_replaceable_subpath`, `exists_replaceable_edge`, `exists_inner_subpaths_of_edge` |
| Section 2 (`Max`, Claims 1, 2, 4) | [ClaimsBase.lean](Papers/arxiv_2305_05045/ClaimsBase.lean) | `IsMaxPretransversal`, `claim_sep`, `claim_base`, `claim_small` |
| Section 2 (Claim 3 `nottr`) | [Claim3.lean](Papers/arxiv_2305_05045/Claim3.lean) | `claim_nottr_one`, `claim_nottr_two`, `claim_nottr` |
| Section 3 (`prop:I`) | [PairwiseIntersecting.lean](Papers/arxiv_2305_05045/PairwiseIntersecting.lean) | `proposition_pairwiseIntersecting`, `proposition_pairwiseIntersecting_counterexample_edgeless` |
| Section 1 & Section 2 assembly | [MainTheorem.lean](Papers/arxiv_2305_05045/MainTheorem.lean) | `main`, `main_of_card_ge_pow_six`, `gallaiNumber_le_five_mul_rpow`, connectivity corollaries, non-vacuity examples |
| Umbrella re-export | [Papers/arxiv_2305_05045/](Papers/arxiv_2305_05045/) | Public re-export of all modules |

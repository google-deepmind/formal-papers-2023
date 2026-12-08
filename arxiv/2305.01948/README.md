# Upper Bounds on the Acyclic Chromatic Index of Degenerate Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Nevil Anto, Manu Basavaraju, Suresh Manjanath Hegde, and Shashanka Kulamarva,
> *"Upper bounds on the acyclic chromatic index of degenerate graphs"*,
> `arXiv:2305.01948v1` (2023, <https://arxiv.org/abs/2305.01948>),
> *Discrete Mathematics* 347(4), 113898 (2024),
> DOI: <https://doi.org/10.1016/j.disc.2024.113898>.

## Formalization Notes

Source paper: Nevil Anto, Manu Basavaraju, Suresh Manjanath Hegde, and Shashanka Kulamarva,
*"Upper bounds on the acyclic chromatic index of degenerate graphs"*, `arXiv:2305.01948v1` (2023,
<https://arxiv.org/abs/2305.01948>; DOI: <https://doi.org/10.1016/j.disc.2024.113898>,
*Discrete Mathematics*, 2024).

All definitions, intermediate claims, and both main theorems (Theorem 1 and Theorem 2) are
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). One minor
wording discrepancy in a preliminary background lemma and two explicit hypothesis clarifications
are recorded below.

### 1. Section 2, Lemma 1 (`Degenerate.tex` lines 86–88)

- **Compiled statement**: *"Given a pair of colors $\alpha$ and $\beta$ in a proper coloring $f$
  of $G$, there is at most one $(\alpha,\beta)$-maximal bichromatic path containing a particular
  vertex $v$ in $G$, with respect to $f$."*
- **Context and discrepancy**: The introductory sentence immediately preceding Lemma 1
  (`Degenerate.tex` line 84, citing Basavaraju and Chandran, *Journal of Graph Theory* 69(1):1–27
  (2010)) observes that the lemma *"follows from the definition of acyclic edge coloring"*, and
  Section 2 (line 70) notes the convention of writing *"coloring"* for *"acyclic edge coloring"*
  where unambiguous; however, the formal lemma statement writes *"proper coloring $f$"*. For a
  proper edge coloring that is not acyclic, two-color subgraphs can contain bichromatic cycles, in
  which distinct maximal alternating paths share vertices.
- **Counterexample under properness alone**: On the $4$-cycle $C_4$ (`SimpleGraph.cycleGraph 4`, a
  finite simple graph) equipped with the proper $2$-edge-coloring assigning color $0$ to
  $\{0, 1\}, \{2, 3\}$ and color $1$ to $\{1, 2\}, \{3, 0\}$
  (`Papers.arxiv_2305_01948.properCycleGraphFourColoring`), the simple paths $(0, 1, 2, 3)$ and
  $(0, 3, 2, 1)$ are both $(0, 1)$-maximal bichromatic paths containing vertex $0$, yet have
  distinct endpoint sets ($\{0, 3\} \neq \{0, 1\}$) and distinct edge sets. This counterexample is
  formalized in `Papers.arxiv_2305_01948.exists_distinct_maxBichromaticPaths_cycleGraph_four`
  (`Papers/arxiv_2305_01948/BichromaticPaths.lean`).
- **Formalized statement**: Replacing *"proper coloring"* with *"acyclic edge coloring"*
  (`SimpleGraph.IsAcyclicEdgeColoring`) yields full endpoint, walk, and edge-set uniqueness
  (`Papers.arxiv_2305_01948.IsMaxBichromaticPath.endpoints_eq_of_mem`,
  `Papers.arxiv_2305_01948.IsMaxBichromaticPath.eq_or_eq_reverse_of_mem`,
  `Papers.arxiv_2305_01948.IsMaxBichromaticPath.edges_toFinset_eq_of_mem`, and
  `Papers.arxiv_2305_01948.IsMaxDirectedBichPath.eq_endpoint_of_start` in
  `Papers/arxiv_2305_01948/BichromaticPaths.lean`) and matches every invocation of Lemma 1 in
  Sections 3 and 4, where the ambient partial coloring is always acyclic.

### 2. Explicit hypotheses in Lemma 3 and Claims 2–4

- **Section 2, Lemma 3 (`exists_specialEdge`, `exists_specialEdge_of_isSubgraphDegenerate`, and
  minimum-degree refinements in `Papers/arxiv_2305_01948/SpecialEdge.lean`)**: The Lean statements
  include the explicit non-edgeless hypothesis `G ≠ ⊥` (i.e., $G$ contains at least one edge).
  This assumption is mathematically necessary because an edgeless graph has no edge $xy$, and it is
  automatically satisfied in the induction step of Section 4.
- **Section 3, Claims 2–4 (`Papers/arxiv_2305_01948/KDegenerateClaims.lean` and
  `Papers/arxiv_2305_01948/KDegenerateBound.lean`)**: The standalone statements of Claims 2–4 make
  explicit the proof-internal assumption $k \le \Delta$ (`k ≤ G.maxDegree`) used in the counting
  inequalities of Section 3. Theorem 1 itself (`acyclicChromaticIndex_le_of_isDegenerate` and
  `acyclicChromaticIndex_le_of_isSubgraphDegenerate`) does not require $k \le \Delta$ and
  discharges the small-$\Delta$ regimes ($\Delta \le 3$ and $4 \le \Delta < k$) automatically.

## Source & Attribution

- **Title**: *Upper bounds on the acyclic chromatic index of degenerate graphs*
- **Author(s)**: Nevil Anto, Manu Basavaraju, Suresh Manjanath Hegde, Shashanka Kulamarva
- **Copyright**: Copyright © 2023–2024 Nevil Anto, Manu Basavaraju, Suresh Manjanath Hegde, Shashanka Kulamarva (2023 `arXiv:2305.01948v1` preprint; 2024 *Discrete Mathematics* publication; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01948 (`arXiv:2305.01948v1`, 2023); DOI: https://doi.org/10.1016/j.disc.2024.113898; *Discrete Mathematics* 347(4), 113898 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, construction, preliminary lemma, intermediate counting claim, case analysis, and
main theorem in `Degenerate.tex` (`arXiv:2305.01948v1`) is formalized
and verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
with no external axioms or conditional assumptions.

Let $G$ be a finite simple graph (`SimpleGraph V` with `[Fintype V] [DecidableRel G.Adj]`) of
maximum degree $\Delta = G.\mathrm{maxDegree}$, and let $a'(G) = G.\mathrm{acyclicChromaticIndex}
\in \mathbb{N} \cup \{\infty\}$ denote its acyclic chromatic index. Both main theorems are proved
for both canonical formulations of $k$-degeneracy (`SimpleGraph.IsDegenerate` and
`SimpleGraph.IsSubgraphDegenerate`):

1. **Theorem 1 — `k`-degenerate upper bound (Sections 1 & 3)**:
   For every $k \ge 4$ and every $k$-degenerate finite simple graph $G$,
   $$a'(G) \le \left\lceil \frac{k + 1}{2}\,\Delta \right\rceil + 1$$
   (`Papers.arxiv_2305_01948.acyclicChromaticIndex_le_of_isDegenerate` and
   `Papers.arxiv_2305_01948.acyclicChromaticIndex_le_of_isSubgraphDegenerate` in
   `Papers/arxiv_2305_01948/KDegenerateBound.lean`).
2. **Theorem 2 — `3`-degenerate upper bound (Sections 1 & 4)**:
   For every $3$-degenerate finite simple graph $G$,
   $$a'(G) \le \Delta + 5$$
   (`Papers.arxiv_2305_01948.acyclicChromaticIndex_le_of_isDegenerate_three` and
   `Papers.arxiv_2305_01948.acyclicChromaticIndex_le_of_isSubgraphDegenerate_three` in
   `Papers/arxiv_2305_01948/ThreeDegenerateBound.lean`).

One minor wording discrepancy in preliminary Lemma 1 (where *"proper coloring"* is written in place
of *"acyclic edge coloring"*) and explicit hypothesis clarifications for Lemma 3 and Claims 2–4 are
documented in `## Formalization Notes` together with a counterexample on $C_4$.

## Shared Library Foundation

- `PaperLib/Combinatorics/EdgeColoring/Acyclic.lean`: defines `SimpleGraph.IsAcyclicEdgeColoring`,
  `SimpleGraph.IsAcyclicEdgeColorable`, `SimpleGraph.acyclicChromaticIndex`, and
  `SimpleGraph.FiamcikAcyclicEdgeColoringConjecture` on `SimpleGraph.EdgeLabeling`, together with
  cycle characterizations, subgraph/isomorphism permanence, chromatic-index lower bounds, forest
  identities, and separation witnesses on $K_3$, $K_4$, $C_4$, and $P_4$.

## Module Map (`namespace Papers.arxiv_2305_01948`)

- `Papers/arxiv_2305_01948/`: top-level umbrella re-exporting all modules of the paper.
- `Papers/arxiv_2305_01948/SpecialEdge.lean`: single-edge deletion degree/cardinality bounds,
  special-edge existence in $k$-degenerate graphs (Lemma 3), minimum-degree neighbor refinement,
  and the `5`-vertex `3`-degenerate witness `fiveVertexThreeDegenerateGraph`.
- `Papers/arxiv_2305_01948/PartialColoring.lean`: partial edge-coloring sets $F_x(f)$
  (`incidentColors`) and $F_{uv}(f)$ (`tailColors`), single-edge extensions (`extendEdge`,
  `extendDelete`), single-edge recoloring (`recolorEdge`), and two-edge color exchanges
  (`colorExchange`, `IsProperColorExchange`, `IsValidColorExchange`).
- `Papers/arxiv_2305_01948/BichromaticPaths.lean`: alternating bichromatic walks (`WalkAltColors`),
  maximal bichromatic paths (`IsMaxBichromaticPath`, `IsMaxDirectedBichPath`), critical paths
  (`IsCriticalPath`, `HasCriticalPath`), uniqueness of maximal bichromatic paths through a vertex
  under acyclic edge colorings (Lemma 1), and the $C_4$ counterexample under properness alone
  (`exists_distinct_maxBichromaticPaths_cycleGraph_four`).
- `Papers/arxiv_2305_01948/ColorValidity.lean`: candidate and valid colors (`IsCandidateColor`,
  `CreatesNewBichromaticCycle`, `IsValidCandidateColor`), the critical-path validity criterion
  (Lemma 2), and acyclic extension/recoloring characterizations.
- `Papers/arxiv_2305_01948/KDegenerateClaims.lean`: Section 3 neighborhood and color sets ($S$,
  $E^*$, $g(E^*)$, $C'$, $C''$, $C^*$) and Claims 1–3.
- `Papers/arxiv_2305_01948/KDegenerateBound.lean`: Subclaim 4.1, Claim 4, the main $k$-degenerate
  upper bound (Theorem 1), and a concrete witness on $K_5$.
- `Papers/arxiv_2305_01948/ThreeDegenerateFreeable.lean`: Section 4 neighborhood/color partitions
  ($N'(y)$, $N''(y)$, $S$, $R$), $\deg(x) \le 1$, Case 1, Case 2.1, freeable colors
  (`IsFreeableColor`), Subclaim 5.1, Claim 5, Claim 6, and the color-freeing lemma.
- `Papers/arxiv_2305_01948/ThreeDegenerateBound.lean`: Case 2.2.1, Case 2.2.2, Case 2, the main
  $3$-degenerate upper bound (Theorem 2), and a concrete witness on
  `fiveVertexThreeDegenerateGraph`.

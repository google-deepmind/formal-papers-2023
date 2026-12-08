# Formalization of *On Ahn-Hendrey-Kim-Oum question for twin-width of graphs with 6 vertices*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kajal Das, *On Ahn-Hendrey-Kim-Oum question for twin-width of graphs with
6 vertices* (`arXiv:2309.05297v1`, `arXiv:2309.05297`), proving that every simple graph on $6$
vertices has twin-width at most $2$ and hence that the Ahn–Hendrey–Kim–Oum question has a negative
answer for all graphs on $1 \le n \le 6$ vertices.

## Formalization Notes

The notes below record statement and diagram discrepancies observed while formalizing Kajal Das,
*On Ahn-Hendrey-Kim-Oum question for twin-width of graphs with 6 vertices*
(`arXiv:2309.05297v1`, `arXiv:2309.05297`, source file
`twin_width_six_vertices.tex`). None of these discrepancies
affect the truth of Theorem 1.2 (Main Theorem).

---

### 1. Proposition 3.2: Omitted Order Bound

- **Source location**: `twin_width_six_vertices.tex`, Section 3.1,
  Proposition 3.2 (lines 286–288), `arXiv:2309.05297v1`.
- **Source statement**: *"If a graph has a vertex which is connected to every other vertices, then
  the graph has twin-width less than equal to 2."*
- **Note**: The statement omits an upper bound on the number of vertices (such as
  $|V(G)| \le 6$, which suffices for every application in Section 4, or $|V(G)| \le 7$ if one
  uses the main theorem on $6$-vertex graphs). In general, removing a universal vertex $v$ from a
  finite graph on at least two vertices leaves the twin-width unchanged:
  $\mathrm{tww}(G) = \mathrm{tww}(G - v)$
  (`Papers.arxiv_2309_05297.twinWidth_eq_induce_compl_of_universal` in
  `Papers/arxiv_2309_05297/Ingredients.lean`). Consequently, joining a universal apex vertex $K_1$
  to any finite graph $H$ yields $\mathrm{tww}(K_1 + H) = \mathrm{tww}(H)$, which can be
  arbitrarily large.
- **Lean counterexample**: In `Papers/arxiv_2309_05297/ErrataCounterexamples.lean`,
  `ovctaCounterexample` constructs the $10$-vertex connected simple graph
  $K_1 + (K_3 \square K_3)$ (`(SimpleGraph.completeGraph Unit).join (completeGraph (Fin 3) □ completeGraph (Fin 3))`).
  - `ovctaCounterexample_connected` proves it is connected.
  - `ovctaCounterexample_isUniversal` and `ovctaCounterexample_has_universal_vertex` prove that
    `Sum.inl ()` is adjacent to every other vertex.
  - `ovctaCounterexample_twinWidth_eq_four` proves `ovctaCounterexample.trigraphTww = 4`.
  - `ovctaCounterexample_not_twinWidth_le_two`, `ovctaCounterexample_not_hasTwinWidthLe_two`,
    `ovctaCounterexample_not_hasTwinWidthLe_three`, and
    `not_forall_twinWidth_le_two_of_exists_isUniversal` witness that the unrestricted bound
    $\mathrm{tww}(G) \le 2$ does not hold.
- **Formalized statement**: `Papers.arxiv_2309_05297.universal_twinWidth_le_two_of_card_le_six`
  in `Papers/arxiv_2309_05297/Ingredients.lean` proves that every finite nonempty simple graph on
  at most $6$ vertices admitting a universal vertex has twin-width at most $2$ (by deleting the
  universal vertex to obtain a graph on at most $5$ vertices and applying the $5$-vertex bound
  `das_le_five_vertices`). This bounded-order version covers all $18$ universal-vertex cases in
  Section 4 (`Section4/CasesPart1.lean`).

---

### 2. Section 2 Worked Contraction Sequence: Edge Color in Fourth Diagram

- **Source location**: `twin_width_six_vertices.tex`, Section 2,
  worked $7$-vertex contraction sequence, fourth TikZ diagram (line 234), `arXiv:2309.05297v1`.
- **Note**: Starting from the $7$-vertex graph `exampleGraph7` on $\{a,b,c,d,e,f,g\}$ and
  contracting $(e, f)$, then $(a, d)$, then $(b, ef)$, the fourth diagram draws the edge between
  `bef` (`a2`) and `g` (`a7`) as a black edge (`\draw (a2) -- (a7);`). Immediately before
  contracting $b$ and $ef$, vertex $b$ has neither a black nor a red edge to $g$, whereas $ef$ is
  connected to $g$ by a black edge (`exampleGraph7Step2_adj_b_ef_g`). By the trigraph contraction
  rule (Section 2, lines 145–146), the resulting edge between `bef` and `g` is red rather than
  black.
- **Lean witness**: In `Papers/arxiv_2309_05297/ErrataCounterexamples.lean`:
  - `exampleGraph7Step2_adj_b_ef_g` verifies that in the trigraph after two contractions, $b$ and
    $g$ are non-adjacent while $ef$ and $g$ are black-adjacent.
  - `exampleGraph7Step3_red_bef_g` proves `exampleGraph7Step3.Red 1 3 ∧ ¬ exampleGraph7Step3.Adj 1 3`.
  - `exampleGraph7Step3_edges` gives the complete black/red edge classification of the fourth
    trigraph.
  - `exampleGraph7Step3_isRedDegBounded_two` and `exampleGraph7Step3_hasContractionSeq_two`
    (together with `exampleGraph7_twinWidth_le_two` in `Ingredients.lean`) confirm that every
    vertex still has red degree at most $2$ and the full $6$-step sequence remains a valid
    $2$-contraction sequence.

---

### 3. Section 4, Item 63: Contracted Pair in Prose Caption

- **Source location**: `twin_width_six_vertices.tex`, Section 4,
  Item 63, contracted diagram (line 4993) and prose caption (line 5017), `arXiv:2309.05297v1`.
- **Note**: The caption writes: *"In the above picture, if we contract the vertices `b' and
  `c', we obtain a graph with 5 vertices and with all black edges"* (apparently carried over from
  Item 62). In Item 63 (`paperGraph 62`), however, vertices `b` (index `1`) and `c` (index `2`)
  do not share the same neighborhood outside $\{b, c\}$ — for instance `a` (`0`) is adjacent to
  `b` and non-adjacent to `c` — so contracting `b` and `c` produces a red edge. The accompanying
  TikZ diagram on line 4993 actually contracts `b` and `d` (`\node (a2) at (0,1) {bd};`), which
  do have identical open neighborhoods $\{a, c, e\}$ and yield an all-black $5$-vertex graph.
- **Lean witness and repaired proof**: In `Papers/arxiv_2309_05297/Section4/CasesPart2.lean`:
  - `paperGraph_62_contractFin_one_two_has_red` proves that contracting vertices `1` (`b`) and `2`
    (`c`) in `paperGraph 62` creates a red edge (`(0, 1)` in `Fin 5`).
  - `paperGraph_62_twinWidth_le_two` verifies that contracting `1` (`b`) and `3` (`d`), matching
    the TikZ diagram, produces zero red edges and yields `(paperGraph 62).trigraphTww ≤ 2` via
    `five_vertices_twinWidth_le_two`.

---

### Minor Typographical and Omitted-Step Notes

The following minor editorial omissions in `arXiv:2309.05297v1` do not represent false
mathematical statements and are handled directly in the formalization:

- **Graph 9 (lines 662–691)**: The octahedron graph (`paperGraph 8`) is depicted with no
  accompanying proof sentence; contracting the non-adjacent twin pair `(a, d)` (`0` and `3`)
  produces an all-black $5$-vertex graph (`paperGraph_8_contractFin_redFree` in
  `Section4/CasesPart1.lean`).
- **Graphs 27 and 46 (lines 1769–1900, 3293–3416)**: Complete $5$-step contraction-sequence
  diagrams are drawn without a concluding summary sentence; both sequences are verified as valid
  $2$-contraction sequences (`paperGraph_26_checkFinSeq` and `paperGraph_45_checkFinSeq` in
  `Section4/CasesPart1.lean`).
- **Graph 48 (line 3668)**: The final $1$-vertex diagram (`abcdef`) retains a leftover
  `\draw[red] (a3) -- (a4);` command from the preceding $2$-vertex diagram; the $5$-step
  contraction sequence itself is a valid $1$-contraction sequence (`paperGraph_47_checkFinSeq`
  and `paperGraph_47_twinWidth_le_one` in `Section4/CasesPart1.lean`).
- **Disconnected $6$-vertex graphs and enumeration completeness**: Section 4 enumerates the $112$
  connected $6$-vertex graphs from Cvetković–Petrić (1984) without writing out the disconnected
  case or the isomorphism classification proof. `Section4/ClassificationFin5.lean` and
  `Section4/ClassificationFin6.lean` prove exhaustively that every connected simple graph on
  `Fin 6` is isomorphic to some `paperGraph k`, and `MainTheorem.lean` supplies the disconnected
  case (`twinWidth_le_two_of_card_eq_six_disconnected`) via connected components of order $\le 5$.

## Source & Attribution

- **Title**: *On Ahn-Hendrey-Kim-Oum question for twin-width of graphs with 6 vertices*
- **Author(s)**: Kajal Das
- **Copyright**: Copyright © 2023 Kajal Das (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05297 (`arXiv:2309.05297`, version `arXiv:2309.05297v1`, submitted 2023-09-11); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in `Papers/arxiv_2309_05297/` and its submodules are proved **under standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms, zero megatheorems,
and zero unproved or conjectural hypotheses.

The formalization covers the entire mathematical content of the paper (Sections 1–4):

1. **General twin-width foundations** (`PaperLib.Combinatorics.StructuralDecomposition.TwinWidth.{Basic,Pseudoforest,Caterpillar}`):
   trigraphs, vertex contractions, contraction sequences, `SimpleGraph.trigraphTww` and
   `SimpleGraph.twinWidthInf`, complementation and universal-vertex invariance, complete and
   complete bipartite graphs, small-order pigeonhole bounds ($|V| \le 4$ and $|V| \le 5$),
   pseudoforests and cycles ($\mathrm{tww} \le 2$), and the exact characterization of trees of
   twin-width at most $1$ as caterpillars (together with path graphs).
2. **Paper preliminaries, worked examples, and ingredients** (`Ingredients.lean`):
   the Ahn–Hendrey–Kim–Oum question predicate `ahkoQuestionAt`, the worked $7$-vertex contraction
   sequence (`exampleGraph7`), the worked $11$-vertex caterpillar tree (`exampleCaterpillar11`),
   and every structural ingredient of Section 3.
3. **Complete classification of connected $6$-vertex graphs** (`Section4/Graphs.lean`,
   `Section4/ClassificationFin5.lean`, `Section4/ClassificationFin6.lean`):
   all $112$ connected $6$-vertex graphs from Cvetković–Petrić (1984) as listed in Section 4,
   together with a self-contained inductive classification proving that every connected simple
   graph on `Fin 6` is isomorphic to `paperGraph k` for some `k : Fin 112`.
4. **Faithful case analysis for all $112$ graphs** (`Section4/CasesPart1.lean`,
   `Section4/CasesPart2.lean`):
   each graph is verified by the proof method used in Section 4 (complete graph, universal vertex,
   red-free contraction to $5$ vertices, explicit $5$-step contraction trace, unicyclic
   pseudoforest bound, or caterpillar tree bound).
5. **Main Theorem, disconnected graphs, and sharpness** (`MainTheorem.lean`):
   combines the $112$ connected cases with an explicit connected-component argument for
   disconnected $6$-vertex graphs to establish `mainTheorem_twinWidth_le_two`,
   `not_ahkoQuestionAt_six`, and `not_ahkoQuestionAt_of_le_six`, alongside a sharpness witness
   (`prism6_witness_twinWidth_eq_two`) showing that the triangular prism `paperGraph 50` achieves
   exact twin-width $2$.

## Module Structure

| Paper section | Lean module | Main contents |
| --- | --- | --- |
| Umbrella export | `Papers/arxiv_2309_05297/` | Public re-export of all paper modules |
| Sections 1–3 | `Papers/arxiv_2309_05297/Ingredients.lean` | `ahkoQuestionAt`, `das_le_five_vertices`, `exampleGraph7`, `exampleCaterpillar11`, Section 3 ingredients |
| Section 4 (graphs) | `Papers/arxiv_2309_05297/Section4/Graphs.lean` | `paperGraph : Fin 112 → SimpleGraph (Fin 6)` and connectivity proofs |
| Section 4 (classification, $n \le 5$) | `Papers/arxiv_2309_05297/Section4/ClassificationFin5.lean` | Exhaustive isomorphism classes on `Fin 3`, `Fin 4`, `Fin 5` |
| Section 4 (classification, $n = 6$) | `Papers/arxiv_2309_05297/Section4/ClassificationFin6.lean` | `connected_fin6_iso_paperGraph` proving completeness of the $112$ graphs |
| Section 4 (graphs 1–56) | `Papers/arxiv_2309_05297/Section4/CasesPart1.lean` | Case proofs for `paperGraph 0` .. `paperGraph 55` and `paperGraph_twinWidth_le_two_part1` |
| Section 4 (graphs 57–112) | `Papers/arxiv_2309_05297/Section4/CasesPart2.lean` | Case proofs for `paperGraph 56` .. `paperGraph 111` and `paperGraph_twinWidth_le_two_part2` |
| Section 1 & Section 4 (Theorem 1.2) | `Papers/arxiv_2309_05297/MainTheorem.lean` | `mainTheorem_twinWidth_le_two`, `hasTwinWidthLe_two_of_card_eq_six`, `not_ahkoQuestionAt_six`, `prism6_witness_twinWidth_eq_two` |
| Formalization notes witnesses | `Papers/arxiv_2309_05297/ErrataCounterexamples.lean` | Concrete `SimpleGraph`/`Trigraph` witnesses for Proposition 3.2 and Section 2 diagram discrepancies |

## Main Formalized Theorems

All declarations live in `namespace Papers.arxiv_2309_05297`:

- `mainTheorem_twinWidth_le_two`: for any `6`-vertex simple graph `G` (`Fintype.card V = 6`),
  `G.trigraphTww ≤ 2`.
- `hasTwinWidthLe_two_of_card_eq_six`: for any finite `V` with `Nat.card V = 6` and any
  `G : SimpleGraph V`, `G.HasTrigraphTwwLe 2` (without requiring `[Nonempty V]`).
- `mainTheorem_twinWidth_lt_half_card` / `mainTheorem_twinWidth_lt_half_fintypeCard`: for any
  `6`-vertex simple graph `G`, `(G.trigraphTww : ℝ) < (Nat.card V : ℝ) / 2`.
- `not_ahkoQuestionAt_six` and `not_ahkoQuestionAt_of_le_six`: `¬ ahkoQuestionAt 6` and
  `¬ ahkoQuestionAt n` for all `1 ≤ n ≤ 6`.
- `connected_fin6_iso_paperGraph`: every connected `SimpleGraph (Fin 6)` is isomorphic to
  `paperGraph k` for some `k : Fin 112`.
- `paperGraph_twinWidth_le_two`: `(paperGraph k).trigraphTww ≤ 2` for every `k : Fin 112`.
- `prism6_witness_twinWidth_eq_two`: the triangular prism `paperGraph 50` is connected, twin-free,
  has $9$ edges, and attains exact twin-width $2$.

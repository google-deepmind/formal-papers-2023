# On 3-Coloring Circle Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Patricia Bachmann, Ignaz Rutter, and Peter Stumpf,
*"On 3-Coloring Circle Graphs"* (`arXiv:2309.02258v1`), built on Mathlib's `SimpleGraph` API and
`Cslib.Logic.PL.CNF` (`CslibFrontier.Logics.Propositional.CNF`).

## Source & Attribution

- **Title**: *On 3-Coloring Circle Graphs*
- **Author(s)**: Patricia Bachmann, Ignaz Rutter, Peter Stumpf
- **Copyright**: Copyright © 2023 Patricia Bachmann, Ignaz Rutter, Peter Stumpf (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02258 (`arXiv:2309.02258v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all mathematical definitions, equivalences, SAT encodings, and
counterexample refutations in Sections 1–5 and Appendices A–C of `arXiv:2309.02258v1`, proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Book embeddings and circle graphs (Section 1, `main.tex:71-104`)**:
   - Bijection between $k$-page book embeddings of a graph $G$ with fixed spine placement and
     $k$-colorings of its edge-crossing circle graph (`bookEmbeddingEquivColoring`,
     `exists_bookEmbedding_iff_colorable`, `edgeCrossingGraph_isCircleChordGraph`), together with
     a concrete 3-page book embedding of $K_5$ (`bookEmbedding_completeGraph_fin5`).
   - Circle-graph chord placements and 3-colorability for all cycles $C_k$ ($k \ge 3$)
     (`cycleGraph_isCircleChordPlacement`, `cycleGraph_isCircleChordGraph`,
     `cycleGraph_colorable_three`).
2. **Auxiliary colorings and 2-SAT encodings of small important subgraphs (Section 2, `main.tex:129-179`)**:
   - Exact equivalence between realizability of an auxiliary coloring function $c_{\mathrm{aux}}$
     and satisfaction of Unger's 2-SAT clauses for $G_{\tailtriangle}$ (`pawGraph`),
     $G_{\boxslash}$ (`diamondGraph`), and $G_{\square}$ (`SimpleGraph.cycleGraph 4`), plus the
     necessary 2-SAT clauses for $C_5$ and the general equivalence between consistency and 2-SAT
     satisfiability for families of small important subgraphs (`smallFamilyCNF_isTwoSAT`,
     `smallFamilyCNF_satisfiable_iff_exists_consistent`).
3. **Counterexample 1 — Refutation of Unger's Claim 1 (1988 extended abstract; Section 3 & Appendix A, `main.tex:228-347, 457-573`)**:
   - Explicit 8-vertex, 14-edge circle graph `counterexample1` (`refutation_unger_claim1_extended_abstract`)
     that is connected, $K_4$-free, and non-3-colorable, has no important induced cycle $C_k$
     ($k \ge 5$), and admits a consistent auxiliary coloring function (and satisfying 2-SAT
     assignment) for its important subgraphs under both peeling levels and literal recursive
     levels. Also formalizes the Section 5 observation (`main.tex:445-447`) that removing level
     restrictions makes `counterexample1` inconsistent (`counterexample1_unrestricted_inconsistent`).
4. **Counterexample 2 — Refutation of Unger's Claim 1 (1990 dissertation; Section 3 & Appendix B, `main.tex:352-361, 575-731`)**:
   - Explicit 10-vertex, 21-edge circle graph `counterexample2` (`refutation_unger_claim1_thesis`)
     that is connected, $K_4$-free, and non-3-colorable, has no important induced cycle $C_k$
     ($k \ge 5$) in two adjacent peeling levels, and admits a consistent auxiliary coloring
     function (and satisfying 2-SAT assignment) for all thesis-version important subgraphs.
5. **Counterexample 3 — Refutation of Unger's backtracking algorithm on $C_5$ (Section 4 & Appendix C, `main.tex:364-395, 733-870`)**:
   - Unger's recursive function `cycleH`, proof of its equivalence to realizability on $C_k$ for
     all $k \ge 5$ (`cycle_realizable_iff_cycleH`), its CNF encoding `cycleCNF` and satisfiability
     equivalence (`cycleCNF_satisfiable_iff_realizable`, `cycleCNF_satisfiable`), proof that $C_5$
     is its own unique important subgraph (`cycle5_only_important_subgraph`), an operational model
     of Unger's modified backtracking algorithm (`UngerStep`, `UngerReportsUnsat`,
     `UngerGlobalReportsUnsat`), and the Table 5 execution trace showing it terminates and reports
     UNSAT on the 3-colorable circle graph $C_5$ under both per-node and global-tree readings of
     property (2) (`refutation_unger_backtracking_c5`).

The empirical runtime/benchmark evaluation in Section 4 (`main.tex:396-425`) and Appendix D
(`main.tex:873-885`) and the open complexity question in Section 5 (`main.tex:440-443`) are
experimental observations and open-problem remarks rather than formal theorem claims, and are
outside the formalization scope.

## Module Structure

All declarations live in `namespace Papers.arxiv_2309_02258` and are re-exported by
`Papers/arxiv_2309_02258/`.

| Module | Contents | Key Declarations |
| :--- | :--- | :--- |
| `Defs.lean` | Chord diagrams, book embeddings, $\mathcal{P}(H)$, realizability, consistency, encasing, levels, important subgraphs | `IsCircleChordPlacement`, `IsCircleChordGraph`, `BookEmbedding`, `edgeCrossingGraph`, `IsRealizable`, `IsConsistent`, `Encases`, `DirectlyEncases`, `inLiteralLevel`, `peelingLevel`, `importantSubgraphsExt`, `importantSubgraphsThesis` |
| `BookEmbedding.lean` | Book-embedding/coloring bijection, $K_5$ witness, cycle chord placements and 3-colorability | `bookEmbeddingEquivColoring`, `exists_bookEmbedding_iff_colorable`, `edgeCrossingGraph_isCircleChordGraph`, `bookEmbedding_completeGraph_fin5`, `cycleGraph_isCircleChordGraph`, `cycleGraph_colorable_three` |
| `SmallSubgraphs.lean` | 2-SAT CNF encodings for $G_{\tailtriangle}$, $G_{\boxslash}$, $C_4$, $C_5$ and consistency-satisfiability equivalence | `pawCNF`, `diamondCNF`, `squareCNF`, `pentagonTwoSATCNF`, `isRealizable_pawGraph_iff_cnf`, `isRealizable_diamondGraph_iff_cnf`, `isRealizable_cycleGraph_four_iff_cnf`, `smallFamilyCNF_isTwoSAT`, `smallFamilyCNF_satisfiable_iff_exists_consistent` |
| `CounterexampleExt.lean` | 8-vertex extended-abstract counterexample and formalization-note witnesses | `counterexample1`, `refutation_unger_claim1_extended_abstract`, `counterexample1_importantSubgraphsExt_eq`, `counterexample1_unrestricted_inconsistent` |
| `CounterexampleThesis.lean` | 10-vertex dissertation counterexample and formalization-note witnesses | `counterexample2`, `refutation_unger_claim1_thesis`, `counterexample2_no_important_cycle_ge5` |
| `BacktrackingC5.lean` | Cycle $h$-recurrence, CNF encoding, backtracking operational semantics, and $C_5$ refutation | `cycleH`, `cycle_realizable_iff_cycleH`, `cycleCNF`, `cycleCNF_satisfiable_iff_realizable`, `cycle5_only_important_subgraph`, `UngerStep`, `refutation_unger_backtracking_c5` |

## Formalization Notes

The following minor discrepancies between the prose/tables in `main.tex`
(`arXiv:2309.02258v1`) and the underlying mathematical objects were identified during formalization;
none affects the validity of any of the paper's three main refutations, and each is accompanied by
a compiling Lean witness under standard Lean axioms:

1. **Literal recursive level formula vs. peeling level partition (`main.tex:209-213` vs. `main.tex:238, 250, 471, 530, 603`)**:
   The recursive formula at `main.tex:209-213` defines level $k \ge 2$ as all chords directly
   encased by at least one chord in level $k - 1$. In non-graded encasing posets, a chord can be
   directly encased by chords in multiple levels and therefore belong to more than one literal
   level. For `counterexample1`, chords $v_6$ and $v_7$ are directly encased by both $v_3$ (level
   1) and $v_4, v_5$ (level 2), placing them in both literal level 2 and literal level 3; thus
   literal level 2 has size 5 and is not a clique (`counterexample1_literalLevel_two_not_clique`),
   contrary to the remark at `main.tex:250` that every level of `counterexample1` has at most 3
   chords and induces a clique. Under the unique peeling (maximum-depth) partition `peelingLevel`
   (`Defs.lean`), the levels of `counterexample1` are $\{v_1, v_3\}$, $\{v_2, v_4, v_5\}$, and
   $\{v_6, v_7, v_8\}$, matching the paper's shading and clique remarks. Moreover,
   `counterexample1_importantSubgraphsExt_eq` proves that both level definitions produce the exact
   same set of important subgraphs for `counterexample1`, so
   `refutation_unger_claim1_extended_abstract` holds unconditionally under both definitions. For
   `counterexample2` (Appendix B), `peelingLevel` yields the exact 5 levels of size $\le 3$
   ($\{v_2, v_3, v_4\}, \{v_1, v_5\}, \{v_6, v_{10}\}, \{v_7, v_8\}, \{v_9\}$).

2. **Counterexample 1 Table 1(c) / Appendix A omissions and Table 2 pair entry (`main.tex:340, 467-506`)**:
   - Table 2 (`main.tex:340`) lists $v_2 v_5$ with truth value `True`, whereas $v_2$ and $v_5$ are
     adjacent in `counterexample1` (as noted in `main.tex:480`, $v_2$ and $v_5$ form an edge of
     the induced $G_{\tailtriangle}$ on $\{v_2, v_3, v_4, v_5\}$); witnessed by
     `Papers.arxiv_2309_02258.counterexample1_adj_v2_v5`.
   - Table 1(c) lists seven important induced $G_{\tailtriangle}$ subgraphs (and Appendix A,
     `main.tex:467-506`, groups them into four subsections/cases, additionally noting the redundant
     $\{v_4, v_6, v_7, v_8\}$), omitting two additional important $G_{\tailtriangle}$ subgraphs
     $\{v_1, v_4, v_6, v_8\}$ and $\{v_1, v_4, v_7, v_8\}$
     (`counterexample1_paw_v1_v4_v6_v8_important`, `counterexample1_paw_v1_v4_v7_v8_important`).
     The paper's truth assignment `extAssign` satisfies these two subgraphs as well, so the
     refutation remains intact.

3. **Counterexample 2 Appendix B cycle remark and table typos (`main.tex:639-640, 678-679, 721`)**:
   - `main.tex:639-640` states that `counterexample2` contains no induced cycles of length $> 4$,
     whereas $\{v_1, v_3, v_2, v_7, v_{10}\}$ induces a chordless $C_5$
     (`Papers.arxiv_2309_02258.counterexample2_has_induced_c5`). However, this $C_5$ spans
     peeling levels 1, 2, 3, and 4 rather than two adjacent levels, and
     `Papers.arxiv_2309_02258.counterexample2_no_important_cycle_ge5` proves that
     `counterexample2` indeed has no *important* induced cycle $C_k$ ($k \ge 5$) contained in two
     adjacent peeling levels, preserving the Appendix B refutation.
   - In Table 3(b) row 2 (`main.tex:678-679`), the second clause prints $v_2 v_7$ in place of
     $v_1 v_7$, and Table 4 (`main.tex:721`) lists $v_2 v_{11}$, $v_7 v_8$, and $v_9 v_{10}$ in
     place of $v_2 v_{10}$ and $v_8 v_9$ (note $v_2 v_7$, $v_7 v_8$, and $v_9 v_{10}$ are edges of
     `counterexample2`, witnessed by
     `Papers.arxiv_2309_02258.counterexample2_adj_v2_v7_v7_v8_v9_v10`).

4. **Counterexample 3 Appendix C index range and Table 5 clause (10) label (`main.tex:798, 801, 863`)**:
   - The prose index range at `main.tex:801` writes $i \in \{3, 4, 5\}$ and $j \in \{4, 5\}$,
     whereas the recurrence domain $x + 3 \le i \le k$ (`main.tex:765`) for $k = 5$ gives
     $i \in \{4, 5\}$ (for $x = 1$) and $j = 5$ (for $x = 2$), matching `cycleCNF`.
   - Table 5 row (10) (`main.tex:863`) prints the dead-end clause as
     $(v_3, v_5) \vee h(v_2, v_5) \vee h(v_2, v_3) \vee h(v_1, v_4)$, with $h(v_1, v_4)$ instead
     of $h(v_2, v_4)$ from the schema at `main.tex:798` ($j = 5$). At the dead-end state
     `c5DeadEndStack`, $h(v_1, v_4)$ is assigned `true` so the literal printed clause is satisfied,
     whereas `c5DeadEndClause` with $h(v_2, v_4)$ is falsified and has no eligible jump variable
     (`Papers.arxiv_2309_02258.table5_clause10_typo_satisfied`).

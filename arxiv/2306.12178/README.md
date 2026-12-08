# Breaking Small Automorphisms by List Colourings (`arXiv:2306.12178v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of Jakub Kwaśny and Marcin Stawiski,
*Breaking small automorphisms by list colourings* (`arXiv:2306.12178v1`).

## Source & Attribution

- **Title**: *Breaking small automorphisms by list colourings*
- **Authors**: Jakub Kwaśny and Marcin Stawiski (AGH University, Faculty of Applied Mathematics,
  Kraków, Poland)
- **Copyright**: Copyright © 2023 Jakub Kwaśny and Marcin Stawiski (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2306.12178 (formalized version: `arXiv:2306.12178v1`);
  published in *Journal of Graph Theory* (2024), DOI: https://doi.org/10.1002/jgt.23181
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  https://creativecommons.org/licenses/by/4.0/ (legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided under CC BY 4.0 without warranties
  of any kind (see Section 5 of https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2306_12178/`
  and `Papers/arxiv_2306_12178/`, together with `README.md`, constitute an AI-generated
  formalization adapted from `arXiv:2306.12178v1` by translating its definitions, lemmas,
  theorems, and proofs into machine-checked Lean 4. No endorsement by or affiliation with the
  original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

- **Package modules**: [`Papers/arxiv_2306_12178/`](Papers/arxiv_2306_12178/)
  (`module Papers.arxiv_2306_12178`, namespace `Papers.arxiv_2306_12178`)
- **Foundations**: Proved unconditionally under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero custom axioms, zero
  imported megatheorems, and zero unproven conjecture assumptions.
- **Coverage**: Formalizes every compiled definition, lemma, theorem, and sharpness result in
  `main.tex`
  (`arXiv:2306.12178v1`) on arbitrary finite and infinite locally finite simple graphs
  (`SimpleGraph V` with `[G.LocallyFinite]`), including:
  - Small automorphisms (`IsSmallAut`), rooted automorphisms $\mathrm{Aut}(G, r)$ (`FixesRoot`),
    $K_2$-component exclusion (`IsK2Graph`, `HasNoK2Component`), and the necessity of excluding
    $K_2$ components (`smallDistinguishingIndex_eq_top_of_not_hasNoK2Component`,
    `smallListDistinguishingIndex_eq_top_of_not_hasNoK2Component`).
  - Both arbitrary-set lists of extended cardinality $\ge k$ (`EdgeFromLists`, `TotalLabeling.FromLists`)
    and finite `Finset` lists of exact cardinality $k$, together with universe-polymorphic list
    compression across arbitrary colour types `K : Type*` and invariance of $D'_s(G)$
    (`smallDistinguishingIndex`) and $D'_{l,s}(G)$ (`smallListDistinguishingIndex`) under graph
    isomorphism.
  - **Lemma 1 (Section 2)**: Every connected locally finite graph $G$ other
    than $K_2$ rooted at $r \in V(G)$ admits an edge colouring from any assignment of lists of
    length $2$ that breaks all small automorphisms of $(G, r)$
    (`exists_edgeFromLists_breaksRootedSmallAuts`, `exists_finset_breaksRootedSmallAuts`).
  - **Theorem 2 (Section 2)**: Every finite or infinite locally finite graph $G$ without a $K_2$
    component satisfies $D'_{l,s}(G) \le 3$ and $D'_s(G) \le 3$
    (`smallListDistinguishingIndex_le_three`, `smallDistinguishingIndex_le_three`,
    `admitsSmallListDistinguishingEdgeLabeling_three`,
    `exists_finset_breaksSmallAuts_of_card_three`, and the exact characterization
    `smallListDistinguishingIndex_le_three_iff_hasNoK2Component`), instantiated as well on an
    explicit connected infinite locally finite graph of unbounded vertex degree
    (`unboundedCliqueSpineGraph`).
  - **Theorem 3 (Section 3)**: Every finite or infinite locally finite graph $G$ without a $K_2$
    component admits a total colouring from any assignment of lists of length $2$ on vertices and
    edges that breaks all small automorphisms of $G$
    (`exists_totalFromLists_breaksSmallAuts_of_two_lists`,
    `exists_finset_totalBreaksSmallAuts_of_card_two`,
    `admitsSmallListDistinguishingTotalLabeling_two`,
    `smallListDistinguishingTotalIndex_le_two`).
  - **Sharpness & $C_4$ Evaluation (Section 1)**: Exact evaluations $D'_s(G) = D'_{l,s}(G) = 3$ for
    $G \in \{K_3, K_4, K_5, C_5\}$ and $2$ for list total colourings on $K_3$, together with the
    exact evaluation $D'_s(C_4) = D'_{l,s}(C_4) = 2$ (see `## Formalization Notes`).

## Formalization Notes

All numbered results in `arXiv:2306.12178v1` — Lemma 1 (`main.tex:75–78`), Theorem 2
(`main.tex:92–98`), and Theorem 3 (`main.tex:123–126`) — hold in full generality without
modification, as does the sharpness of the list sizes $3$ (for edge colourings, via
$G \in \{K_3, K_4, K_5, C_5\}$) and $2$ (for total colourings, via $K_3$).

### $C_4$ in the Section 1 Sharpness Remark (`main.tex:62`, `arXiv:2306.12178v1`)

- **Compiled source remark**: At `main.tex:62` (`arXiv:2306.12178v1`),
  Section 1 writes:
  > *"Note that both results are sharp because $D'_{l,s}(G)=3$ for $G\in \{K_3,K_4,K_5,C_4,C_5\}$."*
- **Mathematical analysis**: For $G \in \{K_3, K_4, K_5, C_5\}$, the equality
  $D'_s(G) = D'_{l,s}(G) = 3$ holds as stated (`smallListDistinguishingIndex_complete_three`,
  `smallListDistinguishingIndex_complete_four`, `smallListDistinguishingIndex_complete_five`,
  `smallListDistinguishingIndex_cycleGraph_five`), which establishes sharpness of Theorem 2
  (and `smallListDistinguishingTotalIndex_complete_three` establishes sharpness of Theorem 3).

  On the $4$-cycle $C_4$ (`SimpleGraph.cycleGraph 4`), however, $D'_s(C_4) = D'_{l,s}(C_4) = 2$
  rather than $3$. In the dihedral automorphism group $\mathrm{Aut}(C_4) \cong D_4$ of order $8$,
  only four automorphisms map a vertex to an adjacent vertex (the two rotations by $\pm 1$ and the
  two reflections across opposite edges), whereas the half-turn rotation and the two diagonal
  reflections fixing opposite vertices only move vertices to non-adjacent vertices at distance $2$
  and are therefore not small automorphisms under `main.tex:50`. Given any edge lists
  $L(e_0), L(e_1), L(e_2), L(e_3)$ of size at least $2$ in cyclic order around $C_4$, choosing
  $c(e_0) \in L(e_0)$, $c(e_2) \in L(e_2) \setminus \{c(e_0)\}$, $c(e_1) \in L(e_1)$, and
  $c(e_3) \in L(e_3) \setminus \{c(e_1)\}$ ensures $c(e_0) \neq c(e_2)$ and
  $c(e_1) \neq c(e_3)$, breaking all four small automorphisms of $C_4$. By contrast, every
  $2$-edge-colouring of $C_4$ preserves at least one non-identity automorphism (e.g., a diagonal
  reflection), so $D'(C_4) = D'_l(C_4) = 3$ (consistent with Kalinowski, Pilśniak, and Woźniak,
  *Discrete Appl. Math.* 232 (2017), 221–225), whereas $D'_s(C_4) = D'_{l,s}(C_4) = 2$.
- **Machine-checked counterexample and standing-hypothesis verification**
  ([`Sharpness.lean`](Papers/arxiv_2306_12178/Sharpness.lean), namespace `Papers.arxiv_2306_12178`, proved under standard
  Lean axioms):
  - Standing assumptions verified on `SimpleGraph.cycleGraph 4`:
    `Papers.arxiv_2306_12178.cycleGraph_four_standing_hyps`
    (`Nonempty (SimpleGraph.cycleGraph 4).LocallyFinite ∧ HasNoK2Component (SimpleGraph.cycleGraph 4)`).
  - Exact evaluation on $C_4$:
    `Papers.arxiv_2306_12178.admitsSmallListDistinguishingEdgeLabeling_cycleGraph_four_two`,
    `Papers.arxiv_2306_12178.smallDistinguishingIndex_cycleGraph_four` ($D'_s(C_4) = 2$),
    `Papers.arxiv_2306_12178.smallListDistinguishingIndex_cycleGraph_four` ($D'_{l,s}(C_4) = 2$),
    `Papers.arxiv_2306_12178.smallListDistinguishingIndex_cycleGraph_four_ne_three`
    ($D'_{l,s}(C_4) \neq 3$), and
    `Papers.arxiv_2306_12178.exists_ne_refl_edgePreserves_cycleGraph_four`.
- **Impact on numbered theorems:** None; Lemma 1, Theorem 2 (including sharpness via
  $K_3, K_4, K_5, C_5$), and Theorem 3 all hold and are formalized in full generality.

## Section-to-Module Mapping

| Source Location (`arXiv:2306.12178v1`) | Lean Module | Key Declarations (`Papers.arxiv_2306_12178`) |
| :--- | :--- | :--- |
| Section 1 (`main.tex:50–61`), Section 2 (`:69`), Section 3 (`:125–128`) | [`Defs.lean`](Papers/arxiv_2306_12178/Defs.lean) | `IsSmallAut`, `FixesRoot`, `IsK2Graph`, `HasNoK2Component`, `BreaksSmallAuts`, `BreaksRootedSmallAuts`, `smallDistinguishingIndex`, `smallListDistinguishingIndex`, `TotalLabeling`, `smallListDistinguishingTotalIndex` |
| Section 1 (`main.tex:50–62`), Section 2 (`:101`), Section 3 (`:128`) | [`ComponentGluing.lean`](Papers/arxiv_2306_12178/ComponentGluing.lean) | `hasNoK2Component_iff_not_hasIsolatedEdge`, `smallDistinguishingIndex_eq_top_of_not_hasNoK2Component`, `smallListDistinguishingIndex_eq_top_of_not_hasNoK2Component`, `glueEdgeLabeling`, `glueTotalLabeling` |
| Section 1 (`main.tex:50–61`), Section 3 (`:125–126`) | [`ListCompression.lean`](Papers/arxiv_2306_12178/ListCompression.lean) | `smallDistinguishingIndex_le_smallListDistinguishingIndex`, `smallDistinguishingIndex_eq_of_iso`, `smallListDistinguishingIndex_eq_of_iso`, `AdmitsSmallListDistinguishingEdgeLabeling.exists_fromLists`, `AdmitsSmallListDistinguishingTotalLabeling.exists_fromLists` |
| Section 2 (`main.tex:81, 104`, $\Delta(H) \le 2$) | [`LowDegree.lean`](Papers/arxiv_2306_12178/LowDegree.lean) | `exists_edgeFromLists_breaksAllAuts_of_connected_degree_le_two`, `admitsSmallListDistinguishingEdgeLabeling_three_of_connected_degree_le_two`, `smallListDistinguishingIndex_le_three_of_connected_degree_le_two` |
| Section 2 (`main.tex:75–90`, $\mathrm{Aut}(G, r)$-orbits) | [`RootedOrbits.lean`](Papers/arxiv_2306_12178/RootedOrbits.lean) | `Orbit`, `orb`, `orbitSet`, `orbitDist`, `orbLt`, `exists_rooted_coloring_of_degree_le_two`, `degree_orbitComponent_lt`, `exists_small_orbit_component` |
| Section 2, Lemma 1 (`main.tex:75–90, 106–112`) | [`AlmostDistinguishing.lean`](Papers/arxiv_2306_12178/AlmostDistinguishing.lean) | `exists_edgeFromLists_breaksRootedSmallAuts`, `exists_finset_breaksRootedSmallAuts`, `exists_pinned_neighbors_for_rooted_extension` |
| Section 1 (`main.tex:62`, $K_3, K_4$ symmetry lower bounds) | [`GraphSymmetries.lean`](Papers/arxiv_2306_12178/GraphSymmetries.lean) | `hasNoK2Component_complete_fin`, `hasNoK2Component_cycleGraph`, `three_le_smallDistinguishingIndex_complete_three`, `three_le_smallListDistinguishingIndex_complete_three`, `three_le_smallDistinguishingIndex_complete_four`, `three_le_smallListDistinguishingIndex_complete_four` |
| Section 1 (`main.tex:38, 62`, $K_5, C_5$ & $C_4$ evaluation) | [`Sharpness.lean`](Papers/arxiv_2306_12178/Sharpness.lean) | `three_le_smallDistinguishingIndex_complete_five`, `three_le_smallDistinguishingIndex_cycleGraph_five`, `two_le_smallDistinguishingTotalIndex_complete_three`, `cycleGraph_four_standing_hyps`, `smallDistinguishingIndex_cycleGraph_four`, `smallListDistinguishingIndex_cycleGraph_four`, `smallListDistinguishingIndex_cycleGraph_four_ne_three`, `exists_ne_refl_edgePreserves_cycleGraph_four` |
| Section 2, Theorem 2 (`main.tex:92–112`) & exact sharpness equalities | [`EdgeColoring.lean`](Papers/arxiv_2306_12178/EdgeColoring.lean) | `admitsSmallListDistinguishingEdgeLabeling_three`, `smallListDistinguishingIndex_le_three`, `smallDistinguishingIndex_le_three`, `smallListDistinguishingIndex_le_three_iff_hasNoK2Component`, `smallListDistinguishingIndex_complete_three`, `smallListDistinguishingIndex_complete_four`, `smallListDistinguishingIndex_complete_five`, `smallListDistinguishingIndex_cycleGraph_five`, `unboundedCliqueSpineGraph` |
| Section 3, Theorem 3 (`main.tex:123–130`) & total sharpness equalities | [`TotalColoring.lean`](Papers/arxiv_2306_12178/TotalColoring.lean) | `exists_totalFromLists_breaksSmallAuts_of_two_lists`, `exists_finset_totalBreaksSmallAuts_of_card_two`, `admitsSmallListDistinguishingTotalLabeling_two`, `smallListDistinguishingTotalIndex_le_two`, `smallDistinguishingTotalIndex_le_two`, `smallListDistinguishingTotalIndex_complete_three` |

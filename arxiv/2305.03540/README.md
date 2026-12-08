# Odd sun-free Triangulated Graphs are $S$-perfect (`arXiv:2305.03540v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of G. Ravindra, Sanghita Ghosh, and Abraham V. M.,
*Odd sun-free Triangulated Graphs are $S$-perfect* (`arXiv:2305.03540v1`), proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Statement discrepancies and formalization notes for G. Ravindra, Sanghita Ghosh, and
Abraham V. M., *Odd sun-free Triangulated Graphs are $S$-perfect* (`main.tex`,
`arXiv:2305.03540v1`, compiled lines 1–300 up to `\end{document}`). All counterexamples and repairs
below are formally proved in Lean 4 under standard Lean axioms.

1. **Section 1 remark on $3$-suns in extended suns (`main.tex` line 111)**
   - *Source statement*: *"A 3-sun is contained in every $k$-extended sun."*
   - *Formalization note*: While the example in Figure `new.jpg` contains an induced $3$-sun,
     general $k$-extended suns with $k \ge 4$ need not contain one. Both the $4$-sun `sunGraphFin 4`
     and the triangulated $k$-extended sun `completeSunFin k` (with $K_k$ core and one simplicial tip
     per cycle edge) are $k$-extended suns with no induced $3$-sun for all $k \ge 4$.
   - *Lean witnesses (`Errata/ExtendedSunRemark.lean`)*: `isChordal_completeSunFin`,
     `isExtendedSun_completeSunFin`, `not_hasInducedSun_three_sunGraphFin_four`, and
     `not_hasInducedSun_three_completeSunFin`.

2. **Theorem `\ref{sperfect}` & Section 3 Conjecture (`main.tex` lines 134–136, 262–270)**
   - *Source statements*: Theorem `\ref{sperfect}` (citing the manuscript `[starp]`) states that a
     graph $G$ is star-perfect if and only if $G$ is $(C_3, C_{3k+1}, C_{3k+2})$-free ($k \ge 1$).
     The Section 3 Conjecture states that a graph $G$ is $S$-perfect if and only if $G$ is
     $\{C_{3k+1}, C_{3k+2} : k \ge 1, \text{odd super sun}\}$-free.
   - *Formalization note*: The forward necessity direction of Theorem `\ref{sperfect}` holds and is
     formalized in `StructuralLemmas.lean` (`IsStarPerfect.forbidden_cycles`). However, the
     converse of Theorem `\ref{sperfect}` and the Section 3 Conjecture are both refuted by the
     $18$-vertex bipartite graph `g18Graph` ($C_6$ on `0..5` with three $P_4$-ears `1-6-7-8-9-2`,
     `2-10-11-12-13-3`, and `3-14-15-16-17-4`). Every induced cycle of length at least $3$ in
     `g18Graph` has length $6$, and since `g18Graph` is bipartite it contains no odd super sun, yet
     $\alpha_S(\mathrm{g18Graph}) = 5 < 6 = \gamma(\mathrm{g18Graph}) = \theta_{\mathrm{star}}(\mathrm{g18Graph})$.
   - *Lean witnesses (`Errata/BipartiteCounterexample.lean`, `Main.lean`)*:
     `isBipartite_g18Graph`, `cliqueFree_three_g18Graph`, `isOddSuperSunFree_g18Graph`,
     `eq_six_of_hasInducedCycle_g18Graph`, `sIndepNumber_g18Graph`, `dominationNumber_g18Graph`,
     `inducedStarCoverNumber_g18Graph`, `not_isStarPerfect_g18Graph`, `not_isSPerfect_g18Graph`,
     and `not_sPerfectionConjecture`.

3. **Lemma `\ref{l3}` (`main.tex` lines 154–156)**
   - *Source statement*: *"If $G$ is minimal $S$-imperfect graph, then $G$ is a block."*
   - *Formalization note*: This property does not hold for arbitrary (non-triangulated) minimal
     $S$-imperfect graphs. The $12$-vertex graph `g12Graph` ($C_6$ on `0..5` with three pendant
     $P_2$ paths `0-6-7`, `2-8-9`, and `4-10-11`) satisfies $\alpha_S = 4 < 5 = \gamma$, every
     single-vertex deletion is $S$-perfect, and vertices `0`, `2`, and `4` are cut vertices. When
     $G$ is triangulated (chordal), the lemma holds and is proved in `Main.lean` via the
     odd-sun characterization.
   - *Lean witnesses & repair (`Errata/CutVertexCounterexample.lean`, `Main.lean`)*:
     `isMinimalSImperfect_g12Graph`, `isCutVertex_g12Graph_zero`, `not_isBlock_univ_g12Graph`;
     amended statement `IsMinimalSImperfect.isBlock_univ_of_isChordal`.

4. **Lemma `\ref{anyv}` (`main.tex` lines 162–170)**
   - *Source statement & proof*: *"If $G$ is minimal $S$-imperfect, then $\theta_S(G) = \alpha_S(G) + 1$."*
     The proof opens by applying Lemma `\ref{unilemma}` to select a simplicial vertex $v$ assuming
     $G$ is triangulated, although chordality is omitted from the lemma statement.
   - *Formalization note*: The $5$-cycle `cycleGraph 5` is minimal $S$-imperfect without being
     chordal and possesses no simplicial vertex. Adding the hypothesis that $G$ has a simplicial
     vertex (in particular, that $G$ is chordal) yields a valid proof in `StructuralLemmas.lean`.
   - *Lean witnesses & repair (`Errata/SimplicialAndNeighborhood.lean`, `StructuralLemmas.lean`)*:
     `isMinimalSImperfect_cycleGraph_five`, `cycleGraph_five_not_isChordal`,
     `not_isSimplicial_cycleGraph_five`; amended statements
     `IsMinimalSImperfect.dominationNumber_eq_sIndepNumber_add_one_of_isSimplicial` and
     `IsMinimalSImperfect.dominationNumber_eq_sIndepNumber_add_one_of_isChordal`.

5. **Lemma `\ref{neighbor}` (`main.tex` lines 171–177)**
   - *Source statement*: *"If $G$ is a minimal $S$-imperfect graph, then for $u, v \in V(G)$,
     neither $N(u) \subseteq N(v)$ nor $N(v) \subseteq N(u)$."*
   - *Formalization note*: Even among chordal minimal $S$-imperfect graphs, the $3$-sun
     `sunGraphFin 3` satisfies both $N(u_0) \subseteq N(v_2)$ (open neighborhoods) and
     $N[u_0] \subseteq N[v_0]$ (closed neighborhoods), because removing $u_0$ allows $\{v_2\}$ to
     dominate the remaining $5$ vertices without dominating $u_0$. The restricted statement in
     Lemma `\ref{l1}` (where $u$ and $w$ are neighbors of a simplicial vertex $v$) holds and is
     formalized in `StructuralLemmas.lean` for both open and closed neighborhoods.
   - *Lean witnesses & repair (`Errata/SimplicialAndNeighborhood.lean`, `StructuralLemmas.lean`)*:
     `isMinimalSImperfect_sunGraphFin_three`, `isChordal_sunGraphFin_three`,
     `exists_neighborSet_subset_sunGraphFin_three`, `exists_closedNeighborSet_subset_sunGraphFin_three`;
     related positive theorems `not_neighborSet_subset_of_isSimplicial` and
     `IsMinimalSImperfect.not_closedNeighborSet_subset_of_isSimplicial`.

6. **Lemma `\ref{lemma2.9}` (`main.tex` lines 194–200)**
   - *Source statement*: Attaching a new simplicial vertex $u$ to an edge of a minimal $S$-imperfect
     graph $G$ whose endpoints are not adjacent to a simplicial vertex of $G$ gives a graph $G'$
     with $\alpha_S(G') \ne \theta_S(G')$.
   - *Formalization note*: Taking $G = C_5$ (minimal $S$-imperfect with no simplicial vertices) and
     attaching a simplicial vertex `5` to the edge `{0, 1}` yields the $6$-vertex graph
     `c5AppendSimplicial`, for which $\alpha_S(G') = \theta_S(G') = 2$. In our formalization, Theorem
     `\ref{main}` is proved directly via `ChordalBalanced.lean` without invoking Lemma `\ref{lemma2.9}`.
   - *Lean witness (`Errata/SimplicialAndNeighborhood.lean`)*:
     `isMinimalSImperfect_deleteVertex_five_c5AppendSimplicial`,
     `isSimplicial_c5AppendSimplicial_five`, `not_isSimplicial_c5AppendSimplicial_zero_one`,
     `sIndepNumber_c5AppendSimplicial`, and `dominationNumber_c5AppendSimplicial`.

7. **Lemma `\ref{evensunlemma}` (`main.tex` lines 223–228)**
   - *Source statement*: *"If $G$ is a 3-sun free triangulated even extended sun, then $G$ is $S$-perfect."*
   - *Formalization note*: The $16$-vertex graph `g16Graph` is chordal (triangulated), is an $8$-sun
     (hence an even extended sun), and contains no induced $3$-sun, yet contains `completeSunFin 5`
     as an induced subgraph (on core `{0, 1, 2, 3, 4}` and tips `{8, 9, 10, 11, 5}`) and therefore
     is not $S$-perfect.
   - *Lean witness (`Errata/EvenSunAndMainLemma.lean`)*: `isChordal_g16Graph`,
     `isSun_g16Graph_eight`, `not_hasInducedSun_three_g16Graph`, `completeSunFinFiveEmbeddingG16`,
     and `not_isSPerfect_g16Graph`.

8. **Lemma `\ref{mainlemma}` (`main.tex` lines 230–244)**
   - *Source statement*: *"Let $G$ be minimal $S$-imperfect triangulated graph. If for
     $v, u, w \in V(G)$ such that $v$ is a simplicial vertex in $G$, $u, w \in N(v)$, neither
     $N(u) \subseteq N(w)$ nor $N(w) \subseteq N(u)$, then $G$ contains 3-sun as an induced subgraph."*
   - *Formalization note*: The $10$-vertex graph `completeSunFin 5` (complete core $K_5$ on `.inl`
     and five simplicial outer vertices on `.inr`) is chordal and minimal $S$-imperfect
     ($\alpha_S = 2$, $\gamma = 3$), its simplicial vertex `.inr 0` has neighbors `.inl 0` and
     `.inl 1` with pairwise incomparable open and closed neighborhoods, yet `completeSunFin 5`
     contains no induced $3$-sun. Theorem `\ref{main}` nonetheless remains valid and is proved in
     `Main.lean` via closed-neighborhood balancedness (`ChordalBalanced.lean`).
   - *Lean witness (`Errata/EvenSunAndMainLemma.lean`)*: `isChordal_completeSunFin_five`,
     `sIndepNumber_completeSunFin_five`, `dominationNumber_completeSunFin_five`,
     `isMinimalSImperfect_completeSunFin_five`, `isSimplicial_completeSunFin_five_inr_zero`,
     `incomparable_neighborSets_completeSunFin_five`,
     `incomparable_closedNeighborSets_completeSunFin_five`, and
     `not_hasInducedSun_three_completeSunFin_five`.

## Source & Attribution

- **Title**: *Odd sun-free Triangulated Graphs are $S$-perfect*
- **Author(s)**: G. Ravindra, Sanghita Ghosh, Abraham V. M
- **Copyright**: Copyright © 2023 G. Ravindra, Sanghita Ghosh, Abraham V. M (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03540 (`arXiv:2305.03540v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled Source Scope**: Formalized directly from `main.tex`
  (`arXiv:2305.03540v1`, compiled body lines 1–300 ending at `\end{document}`, plus figures
  `new.jpg` and `5supersun.jpg`; trailing whitespace/blank lines after `\end{document}` are excluded).
- **Main Result & Proof Strategy**: The main characterization (`isSPerfect_iff_isOddSunFree_of_isChordal`,
  Theorem `\ref{main}`) — a chordal (triangulated) graph is $S$-perfect if and only if it is odd
  sun-free — is proved unconditionally via balancedness of the closed-neighborhood matrix
  `closedNeighborMatrix G` (`isBalanced_closedNeighborMatrix_of_isOddSunFree`) and
  Fulkerson–Hoffman–Oppenheim packing–covering duality (`isSPerfect_of_isBalanced_closedNeighborMatrix`),
  bypassing the intermediate lemmas that have counterexamples while formally documenting and
  remediating each discrepancy in `## Formalization Notes`.
- **Structural Results & Conjecture**: Includes exact $S$-independence and domination numbers for
  paths, $C_{3k}$, $C_{3k+1}$, $C_{3k+2}$, odd suns, odd extended suns, and special paths; the
  forward forbidden-cycle theorem for star-perfect graphs; unique-maximal-clique equivalence for
  simplicial vertices; repaired chordal versions of Lemmas `\ref{l3}` and `\ref{anyv}`; Hamiltonicity
  of chordal minimal $S$-imperfect graphs (`\ref{hamiltonian}`); induced embedding into extended suns
  (`\ref{implemma}`); and formal disproofs of the Section 3 `SPerfectionConjecture` and seven other
  source claims via explicit `SimpleGraph` counterexamples.

## Module Overview

- [`Papers/arxiv_2305_03540/`](Papers/arxiv_2305_03540/): Root module re-exporting the entire formalization.
- [`StarCovers.lean`](Papers/arxiv_2305_03540/StarCovers.lean), [`SPerfection.lean`](Papers/arxiv_2305_03540/SPerfection.lean), [`Suns.lean`](Papers/arxiv_2305_03540/Suns.lean), [`Defs.lean`](Papers/arxiv_2305_03540/Defs.lean): Section 1 & Section 2/3 definitions ($\mathbb{S}$-covers, $\theta_S(G) = \gamma(G)$, $\alpha_S(G)$, $S$-perfection, star-perfection, $k$-extended suns, $k$-suns, special paths, $k$-super suns), disjoint-union additivity, hereditary closure, and $K_{1,n}$ non-monotonicity.
- [`PathsAndCycles.lean`](Papers/arxiv_2305_03540/PathsAndCycles.lean), [`OddSuns.lean`](Papers/arxiv_2305_03540/OddSuns.lean), [`SpecialPaths.lean`](Papers/arxiv_2305_03540/SpecialPaths.lean), [`CyclesAndPaths.lean`](Papers/arxiv_2305_03540/CyclesAndPaths.lean): Lemmas `\ref{path}`, `\ref{lemma2.2}`, `\ref{forbidden}`, `\ref{oddsunlemma}`, `\ref{oddextendedsun}`, and `\ref{specialpath}`.
- [`BalancedNeighborhood.lean`](Papers/arxiv_2305_03540/BalancedNeighborhood.lean): Closed-neighborhood `{0, 1}` matrix `closedNeighborMatrix`, balanced-matrix implies $S$-perfect (`isSPerfect_of_isBalanced_closedNeighborMatrix`), and forest balancedness.
- [`ChordalContraction.lean`](Papers/arxiv_2305_03540/ChordalContraction.lean): Shortest chordless-cycle obstruction, disjoint row/column ranges for odd-cycle submatrices in chordal graphs, and preservation of chordality under edge contraction (`isChordal_contractEdgeGraph`).
- [`ChordalBalanced.lean`](Papers/arxiv_2305_03540/ChordalBalanced.lean): Chordal bipartite-cycle reduction proving every odd-cycle submatrix of `closedNeighborMatrix G` yields an induced odd sun, hence `isBalanced_closedNeighborMatrix_of_isOddSunFree`.
- [`StructuralLemmas.lean`](Papers/arxiv_2305_03540/StructuralLemmas.lean): Forward direction of `\ref{sperfect}`, unique-maximal-clique bridge for `\ref{unilemma}`, repaired `\ref{anyv}` and `\ref{l1}`, extended-sun embedding `\ref{implemma}`, and `IsSun.isBlock_univ` / `IsSun.isHamiltonian`.
- [`Main.lean`](Papers/arxiv_2305_03540/Main.lean): Main Theorem `\ref{main}`, chordal repairs of `\ref{l3}` and `\ref{hamiltonian}`, `SPerfectionConjecture` and `not_sPerfectionConjecture`, and intended-domain non-vacuity checks.
- [`Errata.lean`](Papers/arxiv_2305_03540/Errata.lean) & [`Errata/`](Papers/arxiv_2305_03540/Errata/): Compiling `SimpleGraph` counterexamples for all eight source discrepancies (`ExtendedSunRemark.lean`, `BipartiteCounterexample.lean`, `CutVertexCounterexample.lean`, `SimplicialAndNeighborhood.lean`, `EvenSunAndMainLemma.lean`).

## Verification

Run the scoped build, linter, module-system, and axiom checks from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_03540'
lake exe axioms --module 'Papers.arxiv_2305_03540'
```

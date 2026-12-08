# Matrix Product Factorization of Graphs (`arXiv:2312.08615v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On Matrix Product Factorization of graphs*
- **Author(s)**: Farzad Maghsoudi, Babak Miraftab, Sho Suda
- **Copyright**: Copyright © 2023–2024 Farzad Maghsoudi, Babak Miraftab, Sho Suda (2023 arXiv preprint; 2024 *Journal of Algebraic Combinatorics* publication; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08615v1 (`arXiv:2312.08615v1`, 2023); published in *Journal of Algebraic Combinatorics* (2024), DOI: https://doi.org/10.1007/s10801-024-01377-0
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This package formalizes `Matrix_multiplication.tex` (1,458 lines; `arXiv:2312.08615v1`, 2023; subsequently published in *Journal of Algebraic Combinatorics*, 2024, DOI `10.1007/s10801-024-01377-0`). All declarations live strictly inside `namespace Papers.arxiv_2312_08615`, and every compiled definition, lemma, proposition, theorem, and corollary in the paper is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Literature remarks & open questions**: Literature remarks in Section 1 / Table 1 (Bosch's symmetric matrix decomposition and Bhat–Sudhakara–Vinay's generalized wheel result) and the open `?` entries / closing questions of Section 4 (Cartesian products and strongly regular graphs) lie outside the paper's proved results.
- **Boundary conventions**: Standard finite-graph nontriviality hypotheses (e.g., `3 ≤ n` for cycles, `2 ≤ n` for paths, `1 ≤ r` for wheels, `1 ≤ n` for friendship graphs and complete/bipartite graphs) are stated explicitly alongside degenerate small-vertex boundary theorems (`cycleGraph 0`, `cycleGraph 1`, `cycleGraph 2`, `pathGraph 0`, `pathGraph 1`, `wheelGraph 0`, `friendshipGraph 0`, `hypercubeGraph 0`, `hypercubeGraph 1`, `completeBipartiteGraph (Fin 0) (Fin n)`).
- **Source discrepancies**: Six mathematical statement/proof discrepancies uncovered during formalization are documented with compiling Lean counterexamples and repaired theorems in [Formalization Notes](#formalization-notes).

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** The regular factorization conjecture for $K_{4n+1}$ at the end of Subsection 3.1 is formalized as the explicit `Prop` definition `Papers.arxiv_2312_08615.CompleteGraphRegularMPFConjecture` (not assumed or axiomatized), together with unconditional proofs of the infinite parameter families $(m_1, m_2) \in \{(2n, 2), (2, 2n)\}$ ($n \ge 1$) and $(m_1, m_2) \in \{(4, n), (n, 4)\}$ (even $n \ge 2$).

## Canonical Upstream Carriers Reused

- **Mathlib**: `SimpleGraph`, `SimpleGraph.cycleGraph`, `SimpleGraph.pathGraph`, `SimpleGraph.circulantGraph`, `SimpleGraph.completeBipartiteGraph`, `SimpleGraph.completeMultipartiteGraph`, `SimpleGraph.completeEquipartiteGraph`, `SimpleGraph.bipartiteDoubleCover`, `(⊤ : SimpleGraph (Fin 2)) □ cycleGraph m`, `ZMod`, `Matrix.orthogonalGroup`, `Matrix.kronecker`.
- **PaperLib**:
  - `PaperLib.Combinatorics.AssociationScheme.Defs` (`AssociationScheme.IsZeroOneMatrix`, `AssociationScheme.relAdjMatrix`, `IsSymmRelAssociationScheme`, `IsSymmAssociationScheme`, `AssociationScheme.intersectionNumber`)
  - `PaperLib.Combinatorics.Digraph.Basic` (`Digraph`, `Digraph.IsLoopless`)
  - `PaperLib.Combinatorics.EdgeColoring.Factorization` (`SimpleGraph.IsKFactor`, `SimpleGraph.IsOneFactor`)
  - `PaperLib.Combinatorics.FailedZeroForcing.Products` (`SimpleGraph.wheelGraph`)
  - `PaperLib.Combinatorics.Ramsey.FriendshipGraph` (`SimpleGraph.friendshipGraph`)
  - `PaperLib.Combinatorics.SimpleGraph.HammingGraph` (`SimpleGraph.hypercubeGraph`)
  - `PaperLib.Combinatorics.WeightedSpectrum.Graphs` (`SimpleGraph.completeMultipartiteGraphFin`)

## Module Map

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| [`Papers/arxiv_2312_08615/`](Papers/arxiv_2312_08615/) | Root umbrella | Re-exports all seven formalization modules |
| [`CommutingDecompositions.lean`](Papers/arxiv_2312_08615/CommutingDecompositions.lean) | Section 1 | `CommuteAdj`, `commuteAdj_circulantGraph`, `exists_commuting_one_or_two_regular_decomposition_completeGraph`, `exists_commuting_one_factor_decomposition_completeBipartiteGraph_iff` |
| [`Preliminaries.lean`](Papers/arxiv_2312_08615/Preliminaries.lean) | Section 2 & §3 intro | `relabel`, `classicalAdjMatrix`, `matrixProductAdj`, `matrixProductDigraph`, `IsGraphicalPair`, `graphicalProductDigraph`, `graphicalMatrixProduct`, `IsGraphicalPair.exists_orthogonal_simultaneous_diag`, `SatisfiesDiamondCondition`, `isGraphicalPair_iff_satisfiesDiamondCondition`, `isGraphicalPair_iff_satisfiesDiamondCondition_and_diag_le_one`, `IsGraphicalPair.degree_graphicalMatrixProduct`, `IsMPF`, `IsMPF.even_card_edgeFinset`, `webGraph` |
| [`Obstructions.lean`](Papers/arxiv_2312_08615/Obstructions.lean) | Section 3 | `not_isMPF_cycleGraph_odd`, `not_isMPF_of_isTree_of_even_card`, `not_isMPF_webGraph_odd`, `not_isMPF_of_exists_prime_dvd_unique_degree`, `even_card_filter_degree_eq_prime_of_isMPF`, `not_isMPF_pathGraph`, `not_isMPF_completeBipartiteGraph_primes`, `not_isMPF_of_even_card_of_exists_degree_pred`, `not_isMPF_completeGraph_even`, `not_isMPF_wheelGraph`, `not_exists_all_labelings_graphicalPair_loopless_no_isolated`, `not_isMPF_of_odd_card_of_forall_degree_mod_four_eq_two`, `not_isMPF_completeGraph_four_mul_add_three` |
| [`CompleteGraphs.lean`](Papers/arxiv_2312_08615/CompleteGraphs.lean) | Section 1 & §3.1 | `exampleNineOddCirculant`, `graphicalMatrixProduct_exampleNineOddCirculant`, `isMPF_completeGraph_four_mul_add_one`, `isMPF_completeGraph_iff`, `isMPF_top_iff`, `graphicalMatrixProduct_completeFourRegCirculant`, `graphicalMatrixProduct_exampleNineSecond`, `CompleteGraphRegularMPFConjecture`, `exists_regular_mpf_completeGraph_two_mul_two`, `exists_regular_mpf_completeGraph_four_even` |
| [`MultipartiteGraphs.lean`](Papers/arxiv_2312_08615/MultipartiteGraphs.lean) | Section 1 & §3.2 | `not_isMPF_completeBipartiteGraph_of_odd`, `isMPF_completeBipartiteGraph_two_mul`, `isMPF_completeBipartiteGraph_iff`, `isMPF_completeBipartiteGraph_fintype_iff`, `not_isMPF_completeMultipartiteGraph_of_odd_parts_mod_four`, `isMPF_completeEquipartiteGraph_two_mul`, `isMPF_completeMultipartiteGraphFin_const_two_mul` |
| [`FriendshipAndHypercube.lean`](Papers/arxiv_2312_08615/FriendshipAndHypercube.lean) | Section 3.3 | `row_eq_of_mul_of_row_eq_single`, `row_eq_of_mul_isSymm_isZeroOneMatrix`, `not_isMPF_friendshipGraph`, `isMPF_friendshipGraph_iff`, `hammingRel`, `hammingAdjMatrix`, `isSymmAssociationScheme_hammingAdjMatrix`, `intersectionNumber_hammingAdjMatrix_pred_top`, `isMPF_hypercubeGraph`, `isMPF_hypercubeGraph_iff` |
| [`DoubleCoverAndCirculants.lean`](Papers/arxiv_2312_08615/DoubleCoverAndCirculants.lean) | Section 3.3 | `isMPF_bipartiteDoubleCover`, `nonempty_bipartiteDoubleCover_cycleGraph_iso_of_odd`, `isMPF_cycleGraph_two_mul`, `isMPF_cycleGraph_iff`, `twinBlowup`, `isMPF_twinBlowup`, `exists_mpf_cycleGraph_four_mul_into_cycle_and_matching`, `isMPF_webGraph_two_mul`, `mobiusLadder`, `isMPF_circulantHalfStep`, `circulant_zmod_seven_mul` |

## Formalization Notes

### Source Statement & Proof Discrepancies (`arXiv:2312.08615v1`)

This section records mathematical discrepancies encountered when formalizing `Matrix_multiplication.tex` (`arXiv:2312.08615v1`, 2023; published in *Journal of Algebraic Combinatorics*, 2024, DOI `10.1007/s10801-024-01377-0`). All counterexamples and repaired formulations below compile cleanly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2312_08615/`.

---

### 1. Lemma 2.9(2) (lines 390–398; citing Prasad–Sudhakara–Sujatha–Vinay, Theorem 1)

- **Source statement**: For loopless graphs $G, H$ on $n$ vertices with labelings $g, h$, the pair $((G, g), (H, h))$ is graphical if and only if there is a $2$-edge colouring of $G \oplus H$ satisfying the diamond condition.
- **Discrepancy**: While every graphical pair satisfies the diamond condition (`IsGraphicalPair.satisfiesDiamondCondition`), the converse requires either edge-disjointness of the relabeled graphs (equivalently, that $G \oplus H$ is simple as in Lemma 2.9(1)) or a diagonal bound $\le 1$. When a $G$-edge and an $H$-edge share both endpoints $\{u, w\}$, an alternating $4$-cycle cannot visit $w$ twice, so the diamond condition can hold even while $(A(G)A(H))_{w,w} \ge 2$ or $(A(G)A(H))_{u,v} \ge 2$.
- **Lean counterexample**: On `Fin 4`, `diamondCounterexampleG` ($1 - 0 - 3 - 2$) and `diamondCounterexampleH` ($0 - 3 - 2 - 1$) satisfy `SatisfiesDiamondCondition`, yet their matrix product has entry $(0, 2) = 2$, $(2, 0) = 1$, and $(3, 3) = 2$ and is therefore not graphical (`satisfiesDiamondCondition_and_not_isGraphicalPair_diamondCounterexample` in `Preliminaries.lean`).
- **Repaired formalization**: `isGraphicalPair_iff_satisfiesDiamondCondition` (under `Disjoint (relabel G g) (relabel H h)`) and the unconditional equivalence `isGraphicalPair_iff_satisfiesDiamondCondition_and_diag_le_one` (adding `∀ i, matrixProductAdj G g H h i i ≤ 1`).

---

### 2. Lemma 3.7 (lines 498–513): Prime-degree multiplicity parity

- **Source statement**: Let $X$ be an MPF graph without loops. Then the multiplicity of a prime degree vertex in the degree sequence is even.
- **Discrepancy**: In the proof, a vertex $v$ with prime degree $\deg_X(v) = p$ has $\deg_G(v) = p$ and $\deg_H(v) = 1$ (say), with unique $H$-neighbor $v_1$. Lemma 2.12 gives $\deg_G(v_1) = p$, but does not constrain $\deg_H(v_1)$ to equal $1$. Whenever $\deg_H(v_1) > 1$, the vertex $v_1$ has degree $p \cdot \deg_H(v_1) > p$ in $X$ and lies outside the set $Z$ of degree-$p$ vertices.
- **Lean counterexample**: On `Fin 4 × Fin 3` ($12$ vertices), `primeDegreeCounterexampleG` ($4 K_3$) and `primeDegreeCounterexampleH` ($3 K_{1,3}$) factor the connected loopless graph `primeDegreeCounterexampleX` ($\cong K_{1,3} \times K_3$, `connected_primeDegreeCounterexampleX`, `isMPF_primeDegreeCounterexampleX`), which has nine vertices of prime degree $2$ and three vertices of degree $6$ (`card_filter_degree_primeDegreeCounterexampleX_eq_two`, `not_even_card_filter_degree_primeDegreeCounterexampleX_eq_two` in `Obstructions.lean`).
- **Repaired formalization**: `even_card_filter_degree_eq_prime_of_isMPF` adds the sharp condition that no vertex of $X$ has degree equal to a proper positive multiple of $p$ (`∀ u, 0 < X.degree u → p ∣ X.degree u → X.degree u = p`). This suffices for both applications in Corollary 3.8 (`not_isMPF_pathGraph_odd` and `not_isMPF_completeBipartiteGraph_primes`) and Proposition 3.9 (`not_isMPF_pathGraph`).

---

### 3. Proposition 3.13 (lines 556–571): Quantifier scope over graphical pairs

- **Source statement**: There are no graphs $G$ and $H$ without loops such that, for every graphical pair $((G, g), (H, h))$ of $G$ and $H$, the matrix product $G_g \ast_h H$ always yields a graph $X$ without isolated vertices and loops.
- **Discrepancy**: Case 1 of the proof constructs labelings $g, h$ that force an entry $> 1$ in $A(G)A(H)$ whenever both $G$ and $H$ have a vertex of degree at least $2$; such pairs $((G, g), (H, h))$ are not graphical. Quantified strictly over graphical pairs, the negative claim fails.
- **Lean counterexample**: `exists_connected_graphicalPair_always_loopless_no_isolated` (`Obstructions.lean`) shows that for the connected graphs $G = H = C_5$ on `Fin 5`, graphical pairs exist (`exists_isGraphicalPair_cycleGraph_five`), and every graphical pair $((C_5, g), (C_5, h))$ yields a loopless $4$-regular graph without isolated vertices (`isLoopless_and_not_isIsolated_of_isGraphicalPair_cycleGraph_five`).
- **Repaired formalization**: Quantifying over all pairs of labelings `g, h : Fin n ≃ Fin n` (`1 ≤ n`) matches the paper's proof and yields `not_exists_all_labelings_graphicalPair_loopless_no_isolated` (with `n = 0` sharpness in `exists_all_labelings_graphicalPair_loopless_no_isolated_zero`).

---

### 4. Theorem 3.17 (lines 708–710): Indexing of odd connection set for $K_{4n+1}$

- **Source statement**: The complete graph $K_{4n+1}$ factors as $\mathrm{Cay}(\mathbb{Z}_{4n+1}; S)_g \ast_h \mathrm{Cay}(\mathbb{Z}_{4n+1}; R)$, where $S = \pm\{2k - 1 \mid k = 0, \dots, n - 1\}$ and $R = \{2n, 2n + 1\}$.
- **Discrepancy**: Indexing $k$ from $0$ to $n - 1$ makes $k = 0$ ($-1$) and $k = 1$ ($+1$) collapse to the same symmetric pair $\{\pm 1\}$ while omitting $\pm(2n - 1)$, giving a $(2n - 2)$-regular graph for $n \ge 2$ instead of a $2n$-regular graph. (Example 3.16 on line 598 uses $k = 1, 2$ for $n = 2$, yielding $\{1, 3, 6, 8\}$.)
- **Lean counterexample**: At $n = 2$ on `ZMod 9`, `completeOddCirculantSetLiteral 2` collapses to `{1, 8}` (`completeOddCirculantSetLiteral_two`), is `2`-regular (`isRegularOfDegree_completeOddCirculantLiteral_two`), and its graphical matrix product with `circulantGraph (completeCycleCirculantSet 2)` is `4`-regular (`isRegularOfDegree_product_completeOddCirculantLiteral_two`) and unequal to `⊤` (`graphicalMatrixProduct_completeOddCirculantLiteral_two_ne_top` in `CompleteGraphs.lean`).
- **Repaired formalization**: `completeOddCirculantSet n` ($\pm\{2k + 1 \mid 0 \le k < n\} = \pm\{2k - 1 \mid 1 \le k \le n\}$) yields `isRegularOfDegree_completeOddCirculant` and `graphicalMatrixProduct_completeOddCirculant` ($= \top$ for all $n$), proving `isMPF_completeGraph_four_mul_add_one` and `isMPF_completeGraph_iff`.

---

### 5. Example 3.18 (Second $K_9$ Example, lines 738–768): Prose connection set vs. matrix/figure

- **Source statement**: Line 741 writes $G = \mathrm{Cay}(\mathbb{Z}_9; \{\pm 4, \pm 5\})$ with $E_k = \{i \sim i + 2 + 4k \pmod{9} \mid k \in \{0, 1\}\}$ and $H = \mathrm{Cay}(\mathbb{Z}_9; \{\pm 2\})$, asserting $A(G)A(H) = J_9 - I_9$.
- **Discrepancy**: In $\mathbb{Z}_9$, $-4 = 5$ and $-5 = 4$, so $\{\pm 4, \pm 5\} = \{4, 5\}$ generates a $2$-regular cycle rather than a $4$-regular graph, and $i + 2 + 4k$ ($k \in \{0, 1\}$) gives jumps $\{2, 6, 3, 7\}$. The displayed matrix $A(G)$ (lines 745–755) and accompanying figure instead show $\mathrm{Cay}(\mathbb{Z}_9; \{3, 4, 5, 6\})$ ($\{\pm 4, \pm 3\}$), matching the $n = 2$ specialization of Theorem 3.19 paired with $\mathrm{Cay}(\mathbb{Z}_9; \{2, 7\})$.
- **Lean counterexample**: `isRegularOfDegree_circulantGraph_pm_four_five_zmod_nine` verifies `{4, -4, 5, -5} = {4, 5}` (`2`-regular) in `ZMod 9`, and `graphicalMatrixProduct_circulantGraph_pm_four_five_zmod_nine_ne_top` (`CompleteGraphs.lean`) proves that pairing it with `circulantGraph ({2, -2} : Set (ZMod 9))` does not produce `⊤` ($K_9$).
- **Repaired formalization**: `graphicalMatrixProduct_exampleNineSecond` verifies the matrix/figure factorization `circulantGraph {3, 4, 5, 6}` with `circulantGraph {2, 7}` equals `⊤`.

---

### 6. Subsection 3.3 Proof Discrepancies (lines 1259–1329): Double covers and twin blowups

Each theorem/corollary statement in lines 1259–1329 is true as stated and proved unconditionally in `DoubleCoverAndCirculants.lean`, while four proof steps require adjustment:

1. **Corollary 3.31 (lines 1259–1265)**: The proof asserts $\widetilde{C_n} = C_{2n}$ for all $n$. When $n = 2k$ ($k \ge 1$) is even, $C_{2k}$ is bipartite, so $\widetilde{C_{2k}}$ is disconnected and not isomorphic to $C_{4k}$ (`not_connected_bipartiteDoubleCover_cycleGraph_even`, `isEmpty_bipartiteDoubleCover_cycleGraph_four_iso_cycleGraph_eight`). The theorem holds for all $n \ge 2$ via `nonempty_bipartiteDoubleCover_cycleGraph_iso_of_odd` (odd $n$) and the direct circulant factorization `mul_classicalAdjMatrix_circulant_four_mul` (even $n$, in `isMPF_cycleGraph_two_mul`).
2. **Lemma 3.33 (lines 1276–1286)**: The statement takes $G$ on $2n$ vertices while the proof writes labelings into $\{1, \dots, n\}$, $I_n$, and concludes $G_g \ast_h H = X$. For any finite graph $G$ on $V$, `twinBlowup G` has $2|V|$ vertices with matrix $J_2 \otimes A(G)$ and factors using `twinBlowup G` itself as left factor: $A(X)(A(K_2) \otimes I_{|V|}) = A(X)$ (`isMPF_twinBlowup`).
3. **Corollary 3.34 ($C_{4n}$ into $C_{4n}$ and a matching, lines 1290–1297)**: The proof takes $D = \mathsf{diag}(A(K_2), \dots, A(K_2))$ and claims $A(C_{4n}) = J_2 \otimes D$ under a suitable labeling. However, `twinBlowup (blockMatching n)` is a disjoint union of $n$ $4$-cycles, which for $n \ge 2$ is disconnected and non-isomorphic to $C_{4n}$ (`not_connected_twinBlowup_blockMatching_two`, `isEmpty_twinBlowup_blockMatching_two_iso_cycleGraph_eight`). The corollary statement holds for every $n \ge 1$ by factoring $C_{4n} \cong Ci_{4n}(1)$ directly into $Ci_{4n}(2n - 1) \cong C_{4n}$ and the $1$-factor $Ci_{4n}(2n)$ (`exists_mpf_cycleGraph_four_mul_into_cycle_and_matching`).
4. **Corollary 3.36 (lines 1311–1329)**: The proof forms the Möbius ladder $R = Ci_{2n}(1, n)$ (`mobiusLadder n`) and claims $\widetilde{R} \cong W_{2n,2}$. This isomorphism holds when $n = 2k$ ($k \ge 1$) is even (`nonempty_bipartiteDoubleCover_mobiusLadder_iso_webGraph`), whereas when $n$ is odd, $R$ is bipartite and $\widetilde{R}$ is disconnected; in particular at $n = 3$, $\widetilde{M_6}$ is disconnected and not isomorphic to $W_{6,2}$ (`not_connected_bipartiteDoubleCover_mobiusLadder_three`, `isEmpty_bipartiteDoubleCover_mobiusLadder_three_iso_webGraph_six`). The corollary still holds for all $n$ via the antipodal half-turn spoke-swap involution (`isMPF_webGraph_two_mul`).

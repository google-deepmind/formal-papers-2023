# Cohen-Macaulay Weighted Chordal Graphs (`arXiv:2309.02414`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shuai Wei, *Cohen-Macaulay Weighted Chordal Graphs* (`arXiv:2309.02414`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Cohen-Macaulay weighted chordal graphs*
- **Author(s)**: Shuai Wei
- **Copyright**: Copyright © 2023 Shuai Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02414 (`arXiv:2309.02414v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization proves every numbered definition, lemma, theorem, and example in `cohenMacaulayWeightedChordalGraph.tex` under standard Lean axioms inside `namespace Papers.arxiv_2309_02414`.

Main results:

- **Theorem 3.1 (`CMUnmixedEquivalenceThm`)** — `cohenMacaulay_weightedChordal_tfae`: for a finite weighted chordal graph `G` satisfying `SatisfiesNoForbiddenForest G` and any field `K`, the following are equivalent:
  1. `G` is Cohen–Macaulay (over every field);
  2. `G` is Cohen–Macaulay over `K`;
  3. `G` is unmixed;
  4. the vertex set is the disjoint union of the free-vertex facets of `G`.
- **Field-independent Cohen–Macaulay / unmixed equivalence (Abstract)** — `cohenMacaulay_iff_isUnmixed_of_isChordal`: for any finite weighted chordal graph `G` and any field `K`, Cohen–Macaulayness, Cohen–Macaulayness over `K`, and unmixedness are equivalent.
- **Theorem 3.3 (`CMUnmixedEquivalenceNecessaryThm`)** — `cohenMacaulay_weightedChordal_necessary` and `cohenMacaulay_weightedChordal_necessary_over`: if the vertex set of `G` is partitioned by its free-vertex facets and `G` is Cohen–Macaulay, then no free-vertex facet of `G` admits a forbidden rooted spanning forest.
- **Combined Combinatorial Characterization** — `cohenMacaulay_weightedChordal_characterization`: a finite weighted chordal graph is Cohen–Macaulay if and only if its vertex set is the disjoint union of its free-vertex facets and `SatisfiesNoForbiddenForest G` holds.

See [Formalization Notes](#formalization-notes) for two source discrepancies recorded during formalization (a non-chordal 4-cycle in the drawn graph of Example 3.2, verified by `Papers.arxiv_2309_02414.example_3_2_not_isChordal`, and a ring-membership gap in the paper's `(c) and (d) ⇒ (a)` proof step of Theorem 3.1, bypassed via polarization shelling).

## Module Map

| Module | Paper Coverage | Key Declarations |
|---|---|---|
| `Papers/arxiv_2309_02414/Defs.lean` | Definitions 2.1–2.9, Note 2.8, Theorem 3.1 setup | `WeightedGraph`, `weightedEdgeIdeal`, `IsCohenMacaulayOver`, `IsCohenMacaulay`, `WeightedVertexCover`, `IsUnmixed`, `IsFreeVertex`, `IsFreeFacet`, `isFreeVertex_iff_isSimplicial`, `FreeFacetsPartition`, `RootedSpanningForest`, `HasForbiddenForest`, `SatisfiesNoForbiddenForest` |
| `Papers/arxiv_2309_02414/WeightedCovers.lean` | Paulsen–Sather-Wagstaff [MR3055580] Props. 1.12, 1.14, 4.6, Thm. 3.5, Prop. 3.13; Thm. 3.1 `(b) ⇒ (c)` | `exists_minimal_weightedVertexCover_le`, `isUnmixedGraph_of_isUnmixed`, `exists_not_isFreeVertex_of_subset_minimal_cover`, `weightedEdgeIdeal_eq_iInf_minimal_coverIdeal`, `associatedPrimes_weightedEdgeIdeal`, `isUnmixed_of_isCohenMacaulayOver` |
| `Papers/arxiv_2309_02414/NonZeroDivisor.lean` | Lemma 2.10 (`NZDOnSModuloJLemma`), Example 2.11 | `lemma210Ideal`, `mem_lemma210Ideal_of_mul_sum_X_mem`, `isRegular_sum_X_quotient_lemma210Ideal`, `example_2_11_decomposition` |
| `Papers/arxiv_2309_02414/ChordalUnmixed.lean` | Herzog–Hibi–Zheng [MR2231097] Thm. 2.1; Thm. 3.1 `(c) ⇔ (d)`; Thm. 3.3 | `freeFacetsPartition_of_isChordal_of_isUnmixedGraph`, `freeFacetsPartition_of_isChordal_of_isUnmixed`, `isUnmixed_of_freeFacetsPartition_of_satisfiesNoForbiddenForest`, `not_isUnmixed_of_hasForbiddenForest`, `satisfiesNoForbiddenForest_of_isCohenMacaulay` |
| `Papers/arxiv_2309_02414/PolarizationShelling.lean` | Theorem 3.1 `(c) ⇒ (a)` via PEO lexicographic shelling of the polarized complex and depolarization regular sequence | `isCohenMacaulayOver_of_isChordal_of_isUnmixed`, `isCohenMacaulay_of_isChordal_of_isUnmixed` |
| `Papers/arxiv_2309_02414/Examples.lean` | Examples 2.12, 2.13, and 3.2 | `example_2_12_not_isUnmixed`, `example_2_13_not_isUnmixed`, `example_3_2_not_isChordal`, `example_3_2_not_isUnmixed`, `example_3_2_not_isCohenMacaulay` |
| `Papers/arxiv_2309_02414/Main.lean` | Theorems 3.1 and 3.3, Abstract corollary, non-vacuity witness | `cohenMacaulay_iff_isUnmixed_of_isChordal`, `cohenMacaulay_weightedChordal_tfae`, `cohenMacaulay_weightedChordal_necessary`, `cohenMacaulay_weightedChordal_characterization`, `weightedPath4_witness` |
| `Papers/arxiv_2309_02414/` | Root umbrella | Re-exports all modules above |

## Formalization Notes

Notes on two mathematical discrepancies identified in Shuai Wei, *Cohen-Macaulay Weighted Chordal Graphs* (`arXiv:2309.02414`, source file `cohenMacaulayWeightedChordalGraph.tex`). All main theorems of the paper remain valid and are proved under standard Lean axioms.

### 1. Example 3.2: Non-chordal 4-cycle in the drawn graph (`cohenMacaulayWeightedChordalGraph.tex:268–340`)

- **Source statement**: Line 269 describes the 26-vertex TikZ graph drawn on lines 271–339 as *"The following weighted chordal graph $G_\lambda$ where we only give part weights of $\lambda$ is not Cohen-Macaulay."*
- **Discrepancy**: In the drawn graph on vertex cliques $F_1 = \{a,\dots,l\}$, $F_2 = \{m,\dots,r\}$, $F_3 = \{s,\dots,x\}$, $F_4 = \{y,z\}$, the four edges
  - $b\text{--}e$ (inside the clique $F_1$, lines 275–279),
  - $e\text{--}s$ (line 327),
  - $s\text{--}m$ (line 314), and
  - $m\text{--}b$ (line 324)
  form an induced (chordless) 4-cycle $b\text{--}e\text{--}s\text{--}m\text{--}b$: neither diagonal $b\text{--}s$ nor $e\text{--}m$ is drawn among the cross-edges on lines 298–338. Thus the drawn graph is not chordal.
- **Formalization**:
  - The disproof of chordality is formalized as `Papers.arxiv_2309_02414.example_3_2_not_isChordal` (`Papers/arxiv_2309_02414/Examples.lean`), verified under standard Lean axioms.
  - The example's intended algebraic and combinatorial conclusions (that the weighted graph is mixed and not Cohen–Macaulay over any field, with minimal weighted vertex covers of cardinality $22$ and $\ge 23$) do not depend on chordality and are formally proved in `Papers.arxiv_2309_02414.example_3_2_exists_minimal_card_22`, `example_3_2_exists_minimal_card_ge_23`, `example_3_2_not_isUnmixed`, `example_3_2_not_isCohenMacaulayOver`, and `example_3_2_not_isCohenMacaulay`.
  - We also note that the vertex label `l^3` in the TikZ diagram (line 272) assigns weight $3$ to the $T_1$-leaf $l$ rather than weight $1$ as in the general construction of Theorem 3.3 (line 471); weight $3$ still yields a valid weighted vertex cover whose induced minimal covers all have cardinality $\ge 23$.

### 2. Theorem 3.1 proof, `(c) and (d) ⇒ (a)`: Ideal image step (`cohenMacaulayWeightedChordalGraph.tex:260–263`)

- **Source step**: On lines 260–263, for a free-vertex facet $F_i = \{i_1,\dots,i_\ell\}$ with nonfree vertices $i_1,\dots,i_k$, the proof writes
  $$I(G_\lambda) = (I(G'_{\lambda'}), J_1 X_{i_1}, \dots, J_k X_{i_k}, J), \qquad J_j = (X_{i_j}^{\lambda(i_j r) - 1} X_r^{\lambda(i_j r)} \mid i_j r \in E),$$
  defines $R = \mathbb{K}[X_s \mid s \in [n] \setminus F_i] / (I(G'_{\lambda'}), Y_1, \dots, Y_{i-1})$, and states *"where for each $j$, the ideal $I_j$ is the image of $J_j$ under the residue class map onto $R$"* in order to apply Lemma 2.10 (`NZDOnSModuloJLemma`).
- **Discrepancy**: Whenever an edge $i_j r$ leaving $F_i$ has weight $\lambda(i_j r) \ge 2$, the generator $X_{i_j}^{\lambda(i_j r) - 1} X_r^{\lambda(i_j r)} \in J_j$ still involves a positive power of $X_{i_j}$ ($i_j \in F_i$). Consequently, $J_j$ is not contained in $\mathbb{K}[X_s \mid s \in [n] \setminus F_i]$, does not map into $R$, and the displayed isomorphism on line 262 does not hold with ideals $I_j \subseteq R$ when $\lambda(i_j r) \ge 2$.
- **Resolution in formalization**: Both Lemma 2.10 (`NonZeroDivisor.lean`) and Theorem 3.1 (`Main.lean`) are true as stated. To prove `(c) ⇒ (a)` rigorously for arbitrary positive integer weights, `Papers/arxiv_2309_02414/PolarizationShelling.lean` polarizes $I(G_\lambda)$ to a squarefree monomial ideal $\widetilde{I(G_\lambda)}$, constructs a lexicographic shelling order on the facets of the polarized Stanley–Reisner complex from any perfect elimination ordering of $G$, deduces Cohen–Macaulayness of the polarized Stanley–Reisner ring, and recovers Cohen–Macaulayness of $\mathbb{K}[X_1,\dots,X_n] / I(G_\lambda)$ via a regular sequence collapsing the polarized variables $X_{v,t} - X_{v,1}$.

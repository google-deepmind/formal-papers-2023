# Essential Concepts of Digital Topology: Digital $k$-Connectivity and Product $k$-Adjacencies

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of Sang-Eon Han's paper *Essential concepts of digital topology (digital $k$-connectivity and $k$-adjacencis for digital products)* ([`arXiv:2309.01438`](https://arxiv.org/abs/2309.01438), `arXiv:2309.01438v1`).

## Scope

- **Source text**: `main.tex` and `SOURCE_LICENSE.txt` (`arXiv:2309.01438v1`).
- **Completeness**: All definitions (Definitions 1–5), equations (2.1)–(2.5) and (3.1)–(3.2), propositions (Propositions 3.1 and 3.3), remarks (Remarks 2.1, 3.2, 3.4, and 3.6), and concrete examples (Section 2 path-length and neighborhood examples and Example 3.5 (1)–(5)) from the LaTeX source are formalized faithfully with zero `sorry`s.

## Source & Attribution

- **Title**: *Essential concepts of digital topology (digital $k$-connectivity and $k$-adjacencis for digital products)*
- **Author(s)**: Sang-Eon Han
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: [https://arxiv.org/abs/2309.01438](https://arxiv.org/abs/2309.01438) (`arXiv:2309.01438v1`); arXiv math.GN (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication ([https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/), legal code: [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary

For lattice dimensions $n \ge 1$ and adjacency parameters $1 \le t \le n$, a digital image $(X, k(t, n))$ consists of a subset $X \subseteq \mathbb{Z}^n$ equipped with the $k(t, n)$-adjacency relation (`DigitalTopology.DigitalImage`), where distinct points $p, q \in \mathbb{Z}^n$ are adjacent when $\|p - q\|_\infty \le 1$ and $\|p - q\|_1 \le t$, giving each lattice point vertex degree $k(t, n) = \sum_{i=1}^t 2^i \binom{n}{i}$.

1. **Connectivities, Paths, and Neighborhoods (§§1–2)**: We establish the coordinate-difference adjacency characterization, the binomial degree formula and explicit evaluations for $1 \le n \le 6$, the structural distinction between planar $8$-adjacency $k(2, 2) = 8$ (which admits odd closed walks) and $4$-dimensional $8$-adjacency $k(1, 4) = 8$ (which is bipartite), the unit-radius neighborhood formula $N_k(x_0, 1) = \{x \in X \mid x \sim_k x_0\} \cup \{x_0\}$ (Definition 1, Eqs. (2.3)–(2.4)), concrete $4$-point and $5$-point planar examples, and $k$-connectedness.
2. **Simple Closed $k$-Curves in $\mathbb{Z}^n$ (§2, Eq. (2.5) & Remark 2.1)**: Using `SimpleGraph.IsSimpleClosedCurve`, we classify all realizable cycle lengths $l \ge 4$ of simple closed $k(t, n)$-curves $SC_k^{n, l}$ across every dimension $n \ge 2$ and parameter $1 \le t \le n$ — including non-existence proofs for $SC_4^{2, 6}$ and $SC_{18}^{3, 5}$, explicit cycle families in every realizable case, the $(t = 2, n \ge 4)$ regime via an explicit $5$-cycle in $(\mathbb{Z}^4, 32)$, and the parity decomposition $l \in \{2a, 2a + 1\}$ with $a \ge 2$ — together with sharp $\ell_1$-distance geometry on $SC_4^{2, 4}$, $SC_8^{2, 4}$, and $SC_{26}^{3, 5}$.
3. **$C$-Compatible and Normal Product $k$-Adjacencies (§3, Definitions 2–5, Propositions 3.1 & 3.3, Example 3.5 & Remark 3.6)**: For two digital images $(X, k_1)$ on $\mathbb{Z}^{n_1}$ and $(Y, k_2)$ on $\mathbb{Z}^{n_2}$, we formalize relational and unit-neighborhood $C$-compatible $k(t, n_1 + n_2)$-adjacencies (`IsCCompatibleAdjacency`, `IsNeighborhoodCCompatible`), prove their equivalence (Proposition 3.1) and graph isomorphism with Harary's Cartesian product `X.graph □ Y.graph`, formalize relational and unit-neighborhood normal $k(t, n_1 + n_2)$-adjacencies (`IsNormalAdjacency`, `IsNeighborhoodNormal`), and prove their equivalence (Proposition 3.3) and graph isomorphism with Berge's strong product `X.graph ⊠ Y.graph`. We then establish all five product cases of Example 3.5 (both universally over arbitrary realizations of $SC_k^{n, l}$ and on canonical representatives) as well as the non-existence and non-uniqueness phenomena of Remarks 3.2, 3.4, and 3.6.

## Module Mapping

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella module | `Papers/arxiv_2309_01438/` | Re-exports all five paper modules |
| §§1–2 Criterion (2.1), Eq. (2.2), Def. 1, Eqs. (2.3)–(2.4), path & neighborhood examples | [`Neighborhoods.lean`](Papers/arxiv_2309_01438/Neighborhoods.lean) | `digitalImage_adj_iff_coord_diff`, `digitalGridGraph_degree_eq_sum`, `lowDim_digitalAdjacencyNum`, `midDim_digitalAdjacencyNum`, `eightAdjacency_planar_vs_fourDim`, `planarDiamondArc_simplePathEdist`, `digitalNeighborhood_one_digitalImage_eq`, `planarTailedSquare_digitalNeighborhood_one_and_two`, `isDigitalConnected_singletonDigitalImage` |
| §2 Eq. (2.5) Cases (1)–(3) ($k = 2n$, $k = 4$, $k = 8$) & $SC_4^{2,4}, SC_8^{2,4}$ geometry | [`PlanarCycles.lean`](Papers/arxiv_2309_01438/PlanarCycles.lean) | `zeroPadLattice`, `not_exists_isSimpleClosedCurve_digitalGridGraph_two_one_six`, `exists_isSimpleClosedCurve_digitalGridGraph_two_one_iff`, `exists_isSimpleClosedCurve_digitalGridGraph_one_iff`, `exists_isSimpleClosedCurve_digitalGridGraph_two_two_iff`, `exists_close_nonAdj_of_isSimpleClosedCurve_two_one_four`, `intL1Dist_eq_two_of_isSimpleClosedCurve_two_two_four` |
| §2 Eq. (2.5) Cases (4)–(5) ($k = 18$, $3 \le t \le n$), $(t=2, n\ge 4)$, unified iff & Remark 2.1 | [`SpatialCycles.lean`](Papers/arxiv_2309_01438/SpatialCycles.lean) | `not_exists_isSimpleClosedCurve_digitalGridGraph_three_two_five`, `exists_isSimpleClosedCurve_digitalGridGraph_three_two_iff`, `scFiveCycle4D32`, `exists_isSimpleClosedCurve_digitalGridGraph_two_of_four_le_iff`, `exists_isSimpleClosedCurve_digitalGridGraph_of_three_le_iff`, `exists_isSimpleClosedCurve_digitalGridGraph_iff`, `simpleClosedCurve_length_even_or_odd`, `two_le_intL1Dist_of_isSimpleClosedCurve_three_three_five` |
| §3 Defs. 2–5, Eqs. (3.1)–(3.2), Props. 3.1 & 3.3, product graph isomorphisms & obstructions | [`ProductAdjacencies.lean`](Papers/arxiv_2309_01438/ProductAdjacencies.lean) | `prodImage`, `IsCCompatibleAdjacency`, `IsNeighborhoodCCompatible`, `isCCompatibleAdjacency_iff_isNeighborhoodCCompatible`, `IsCCompatibleAdjacency.boxProdIso`, `IsNormalAdjacency`, `IsNeighborhoodNormal`, `isNormalAdjacency_iff_isNeighborhoodNormal`, `IsNormalAdjacency.strongProdIso`, `isCCompatibleAdjacency_of_l1_bounds`, `isNormalAdjacency_of_close_imp_adj` |
| §3 Example 3.5 (1)–(5), Remarks 3.2, 3.4, and 3.6 (1)–(2) | [`ProductExamples.lean`](Papers/arxiv_2309_01438/ProductExamples.lean) | `isCCompatibleAdjacency_scFourCycle4_iff`, `isCCompatibleAdjacency_scFiveCycle26_three`, `isNormalAdjacency_scFiveCycle26_six`, `isNormalAdjacency_scSixCycle8_four`, `isNormalAdjacency_scFourCycle8_scSixCycle8_four`, `isCCompatibleAdjacency_scFourCycle8_iff`, `slantedHexImage3D18`, `isNormalAdjacency_slantedHexImage3D18_iff`, `mixedStepHexImage3D18`, `not_exists_isCCompatibleAdjacency_mixedStepHexImage3D18`, `not_exists_isNormalAdjacency_mixedStepHexImage3D18`, `not_exists_isNormalAdjacency_scFourCycle4_scSixCycle8` |

## Formalization Notes

None.

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2309_01438'
```

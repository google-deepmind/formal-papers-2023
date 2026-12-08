# Bounds on Piercing and Line-Piercing Numbers in Families of Convex Sets in the Plane

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Shira Zerbib**, *"Bounds on piercing and line-piercing numbers in families of convex sets in the plane"* (`arXiv:2303.16240`, *Discrete Mathematics*, DOI: `10.1016/j.disc.2023.113787`).

## Source & Attribution

- **Title**: *Bounds on piercing and line-piercing numbers in families of convex sets in the plane*
- **Author(s)**: Shira Zerbib
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2303.16240 (`arXiv:2303.16240v3`); *Discrete Mathematics*, DOI: https://doi.org/10.1016/j.disc.2023.113787
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, geometric constructions, introductory propositions, tightness examples, cited prerequisites (the open Knaster–Kuratowski–Mazurkiewicz theorem, Gale's colorful open KKM theorem, Gallai's compact interval theorem, and the Tardos–Kaiser separated `$d$-interval` transversal bound), and main theorems in `main.tex` (`arXiv:2303.16240`) are formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with `0` external `megatheorem` axioms and `0` open-conjecture or preprint hypotheses.

Historical background remarks in Section 1 discussing external asymptotic order bounds not used in the paper's proofs (e.g. Alon–Kleitman $(p, q)$ bounds and Wegner's axis-parallel rectangle problem) are narrative context rather than numbered claims of `arXiv:2303.16240`, while every concrete mathematical implication stated in Section 1 (isolated-set additivity, Radon's `(3, 3)` equivalence and planar Helly consequence, the `(t, 3)` property for $r + 1 \le \binom{t}{2}$, the greedy `(2r + p + 1, 4)` property, and `p`-line piercing via linear projection and Gallai's theorem) is formalized and proved in full.

## Module Overview

### Paper Modules (`namespace Papers.arxiv_2303_16240`)

- `Papers/arxiv_2303_16240/`: Umbrella module re-exporting all six paper modules below.
- `Papers/arxiv_2303_16240/DiskChords.lean`: Planar affine normalization into the open unit disk `Metric.ball 0 1` (`exists_affineEquiv_image_subset_ball`), period-1 unit-circle parametrization (`unitCircleMap`), extended periodic cumulative weights (`simplexCumSum`) on `Convexity.StdSimplex ℝ (Fin (2 * m))`, unit-disk chords and extending affine lines (`diskChord`, `diskChordUnion`, `diskChordLine`), unit-normal half-plane functionals (`chordNormal`, `chordHalfSign`), open wedges (`diskWedge`), recursive disjointized regions (`diskRecRegion`), and chord-complement regions (`diskRegion`).
- `Papers/arxiv_2303_16240/DiskRegions.lean`: Geometric and topological properties of the simplex-parameterized unit-disk regions: zero-coordinate vanishing on simplex faces (`diskRegion_eq_empty_of_weights_eq_zero`), exact chord zero-locus characterization in `Metric.ball 0 1` (`chordHalfSign_simplexCumSum_eq_zero_iff_mem_diskChord`), partition of `Metric.ball 0 1` into `diskChordUnion` and pairwise-disjoint open `diskRegion` pieces (`diskChordUnion_union_iUnion_diskRegion`, `pairwise_disjoint_diskRegion`, `isOpen_diskRegion`), openness of KKM containment covers (`isOpen_setOf_exists_subset_diskRegion`), and chord-line intersection for nonempty convex sets avoiding containment in every `diskRegion` (`exists_nonempty_inter_diskChordLine_of_not_subset_diskRegion`).
- `Papers/arxiv_2303_16240/LinePiercing.lean`: Open KKM and Gale colorful open KKM on `Convexity.StdSimplex` (`kkm_open_simplex`, `colorful_kkm_open_simplex`), the planar `(p + 1, 2)` line-piercing bound $\tau_{\mathrm{line}}(\mathcal{F}) \le \lfloor p / 2 \rfloor + 1$ (`isPiercedByLines_div_two_add_one`, `linePiercingNumber_le_div_two_add_one`, and `ConvexBody` forms `isPiercedByLines_convexBody_div_two_add_one`, `linePiercingNumber_convexBody_le_div_two_add_one`), empty-set boundary sharpness (`not_isPiercedByLines_singleton_empty_div_two_add_one`), and the colorful planar line-piercing theorem (`exists_isPiercedByLines_of_colorful`, `exists_linePiercingNumber_le_of_colorful`, `exists_isPiercedByLines_convexBody_of_colorful`, `exists_linePiercingNumber_convexBody_le_of_colorful`).
- `Papers/arxiv_2303_16240/OddGonTightness.lean`: Inscribed regular `(2p + 1)`-gon edge family (`regularPolygonVertex`, `regularOddGonEdges`, `regularOddGonConvexBodies`), proving cardinality `2 * p + 1` (`card_regularOddGonEdges`), the `(p + 1, 2)` property (`hasPQProperty_regularOddGonEdges`), the at-most-4 line-intersection bound (`card_le_four_of_subset_regularOddGonEdges_inter_line`), exact line-piercing number `p / 2 + 1` for all `1 ≤ p` (`linePiercingNumber_regularOddGonEdges`, `linePiercingNumber_regularOddGonConvexBodies`), and a colorful witness (`colorful_regularOddGonEdges_witness`).
- `Papers/arxiv_2303_16240/TriangleWitness.lean`: Explicit six-segment planar compact convex witness (`twoDisjointTrianglesFamily`, `twoDisjointTrianglesConvexBodies`) demonstrating joint satisfiability of all hypotheses of the main pairwise-intersection theorem in the nontrivial regime `2 ≤ r` (`p = 2`, `r = 6`, exact piercing number `4`; `twoDisjointTrianglesFamily_joint_spec`, `twoDisjointTrianglesConvexBodies_joint_spec`).
- `Papers/arxiv_2303_16240/MainTheorem.lean`: Gallai compact interval bounds (`gallai_compact_intervals`, `natPiercingNumber_gallai_compact_intervals`), planar `p`-line piercing via projection (`isPiercedByLines_plane_of_gallai`, `isPiercedByLines_convexBody_plane_of_gallai`), Tardos–Kaiser separated `$d$-interval` bounds and empty-set sharpness (`tardos_kaiser_separated_dIntervals`, `natPiercingNumber_tardos_kaiser_separated_dIntervals`, `not_piercingNumber_le_singleton_empty_dInterval`), the main planar point-piercing theorem via pairwise intersections (`piercingNumber_le_of_pairwiseIntersections`, `natPiercingNumber_le_of_pairwiseIntersections`, regime specializations, `piercingNumber_le_of_allNonemptyIntersections`, `piercingNumber_le_of_rawPairwiseIntersections`, `piercingNumber_convexBody_le_of_pairwiseIntersections`), and all introductory combinatorial and Radon–Helly propositions (`matchingNumber_eq_add_one_of_isIsolatedIn`, `piercingNumber_eq_add_one_of_isIsolatedIn`, `natPiercingNumber_eq_add_one_of_isIsolatedIn`, `hasPQProperty_three_three_of_pairwiseIntersections`, `hasPQProperty_two_two_and_pairwiseIntersections_iff_three_three`, `planar_helly_of_pairwiseIntersections`, `hasPQProperty_three_of_choose_two`, `exists_hasPQProperty_three_choose_two`, `hasPQProperty_four_of_pairwiseIntersections`).

### Supporting `PaperLib` Modules

- `PaperLib/Topology/FixedPoint/StdSimplexKKM.lean`: Open and colorful open KKM covers and intersection theorems on `Convexity.StdSimplex ℝ ι`.
- `PaperLib/Combinatorics/Hypergraph/FractionalMatching.lean` and `PaperLib/Combinatorics/Hypergraph/FractionalRyser.lean`: LP duality between fractional matching and fractional vertex-cover numbers and Aharoni–Holzman–Krivelevich fractional Ryser bounds for `$d$-partite` hypergraphs.
- `PaperLib/Geometry/Convex/Piercing/Defs.lean`: `(p, q)` property (`SetFamily.HasPQProperty`), matching number (`SetFamily.matchingNumber`), extended and natural piercing numbers (`SetFamily.piercingNumber`, `SetFamily.natPiercingNumber`), isolated sets (`SetFamily.IsIsolatedIn`, `SetFamily.HasNoIsolatedSets`), and pairwise intersections (`SetFamily.pairwiseIntersections`, `SetFamily.allNonemptyIntersections`).
- `PaperLib/Geometry/Convex/Piercing/LinePiercing.lean`: Affine line families (`SetFamily.IsAffineLine`, `SetFamily.IsPiercedByLines`, `SetFamily.linePiercingNumber`) and property $T(r)$ (`SetFamily.HasLineTransversalProperty`).
- `PaperLib/Geometry/Convex/Piercing/Gallai.lean`: Gallai's theorem for compact real intervals and planar `p`-line piercing via linear projection.
- `PaperLib/Geometry/Convex/Piercing/DInterval.lean`: Separated `$d$-intervals` (`SetFamily.IsSeparatedDInterval`) and Kaiser's topological fixed-point proof of the `(d^2 - d) * p` piercing bound (`SetFamily.piercingNumber_le_of_isSeparatedDInterval`).
- `PaperLib/Geometry/Convex/Piercing/LinePullback.lean`: Pullback of compact convex families along `d` affine lines to separated `$d$-interval` families (`SetFamily.pullbackDIntervalFamily`).

## Source Correspondence (`main.tex`)

| Paper item (`main.tex`) | Lean declarations in `Papers.arxiv_2303_16240` |
|---|---|
| Theorem 1.1 (lines 204–206; proof Section 3, lines 353–363) | `piercingNumber_le_of_pairwiseIntersections`, `natPiercingNumber_le_of_pairwiseIntersections`, `piercingNumber_le_of_pairwiseIntersections_of_two_le`, `natPiercingNumber_le_of_pairwiseIntersections_of_two_le`, `piercingNumber_le_of_pairwiseIntersections_of_lt_two`, `piercingNumber_le_of_pairwiseIntersections_one`, `piercingNumber_le_of_allNonemptyIntersections`, `piercingNumber_le_of_rawPairwiseIntersections`, `piercingNumber_convexBody_le_of_pairwiseIntersections` |
| Isolated-set additivity remark (line 208) | `matchingNumber_eq_add_one_of_isIsolatedIn`, `piercingNumber_eq_add_one_of_isIsolatedIn`, `natPiercingNumber_eq_add_one_of_isIsolatedIn` |
| Radon `(3, 3)` equivalence & planar Helly at `p = r = 1` (line 210) | `hasPQProperty_three_three_of_pairwiseIntersections`, `hasPQProperty_two_two_and_pairwiseIntersections_iff_three_three`, `planar_helly_of_pairwiseIntersections` |
| `(t, 3)` property for $r + 1 \le \binom{t}{2}$ at `p = 1` (line 212) | `hasPQProperty_three_of_choose_two`, `exists_hasPQProperty_three_choose_two` |
| Greedy `(2r + p + 1, 4)` property (line 215) | `hasPQProperty_four_of_pairwiseIntersections` |
| Projection + Gallai `p`-line piercing (line 227) | `isPiercedByLines_plane_of_gallai`, `isPiercedByLines_convexBody_plane_of_gallai` |
| Theorem 1.2 (lines 230–232; proof Section 2, lines 289–326) | `isPiercedByLines_div_two_add_one`, `linePiercingNumber_le_div_two_add_one`, `isPiercedByLines_convexBody_div_two_add_one`, `linePiercingNumber_convexBody_le_div_two_add_one` |
| Regular `(2p + 1)`-gon tightness construction (line 234) | `regularOddGonEdges`, `card_regularOddGonEdges`, `hasPQProperty_regularOddGonEdges`, `card_le_four_of_subset_regularOddGonEdges_inter_line`, `not_isPiercedByLines_regularOddGonEdges_div_two`, `linePiercingNumber_regularOddGonEdges`, `linePiercingNumber_regularOddGonConvexBodies` |
| Theorem 1.3 (lines 238–240; proof Section 2, lines 328–350) | `exists_isPiercedByLines_of_colorful`, `exists_linePiercingNumber_le_of_colorful`, `exists_isPiercedByLines_convexBody_of_colorful`, `exists_linePiercingNumber_convexBody_le_of_colorful`, `colorful_regularOddGonEdges_witness` |
| Theorem 1.4 (lines 250–254) | `kkm_open_simplex` |
| Theorem 1.5 (lines 259–262) | `colorful_kkm_open_simplex` |
| Theorem 1.6 (lines 269–271) | `gallai_compact_intervals`, `natPiercingNumber_gallai_compact_intervals` |
| Theorem 1.7 (lines 276–280) | `tardos_kaiser_separated_dIntervals`, `natPiercingNumber_tardos_kaiser_separated_dIntervals`, `not_piercingNumber_le_singleton_empty_dInterval` |

## Formalization Notes

- **Explicit member-nonemptiness convention (Theorems 1.2 and 1.7)**: Following standard convex-geometry conventions, the source paper implicitly assumes that members of the set families in Theorems 1.2 and 1.7 are nonempty (since the empty set cannot be pierced by any point or line). In the `Set`-family statements (`isPiercedByLines_div_two_add_one`, `linePiercingNumber_le_div_two_add_one`, `tardos_kaiser_separated_dIntervals`, `natPiercingNumber_tardos_kaiser_separated_dIntervals`), this convention is made explicit via `∀ S ∈ ℱ, S.Nonempty`, and companion `ConvexBody` variants build nonemptiness into the type. The boundary lemmas `not_isPiercedByLines_singleton_empty_div_two_add_one` and `not_piercingNumber_le_singleton_empty_dInterval` record that `{∅}` otherwise breaks the piercing bounds.
- **Simplex definition typo in Section 1**: In `main.tex`, the display defining the standard simplex $\Delta_k$ writes $\sum_{i=1}^{k+1} x_i = 0$ where $\sum_{i=1}^{k+1} x_i = 1$ is intended (as immediately confirmed by the vertex description on the next line). The formalization uses `Convexity.StdSimplex ℝ (Fin (k + 1))` with total weight `1`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2303_16240
```

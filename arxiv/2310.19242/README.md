# Rainbow Stars and Rota's Basis Conjecture for Graphic Matroids

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Anant Asthana and Shreev Goyal, *"Rainbow Stars and Rota's Basis Conjecture for Graphic Matroids"* (`arXiv:2310.19242v2`).

## Source & Attribution

- **Title**: *Rainbow Stars and Rota's Basis Conjecture for Graphic Matroids*
- **Author(s)**: Anant Asthana, Shreev Goyal
- **Copyright**: Copyright © 2023 Anant Asthana, Shreev Goyal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19242 (`arXiv:2310.19242v2`, submitted 2023-10-29); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every theorem, proposition, definition, enumerative formula, and concrete multigraph example in `arXiv:2310.19242v2` is formalized and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems.

- **Canonical carriers**: Multigraphs with parallel edges are modeled on `Graph α β` (`TauCeti.Combinatorics.Graph.Basic`, `PaperLib.Combinatorics.Graph.Tree`, `PaperLib.Combinatorics.Graph.RainbowSpanningTree`), matroids and transversal bases on `Matroid` (`PaperLib.Combinatorics.Matroid.RotaBasis`), and Latin squares and Shao–Wei `{0,1}`-matrix permanent sums on `LatinSquare` (`PaperLib.Combinatorics.LatinSquare.Basic`, `PaperLib.Combinatorics.LatinSquare.ShaoWei`).
- **Open conjectures**: Rota's Basis Conjecture for graphic matroids and general matroids remain open problems in combinatorics; accordingly, they are formalized as `Prop` predicates (`Papers.arxiv_2310_19242.RotaBasisConjectureGraphic`, `Matroid.RotaBasisConjecture`, and `Matroid.RotaBasisConjectureFor`), accompanied by proved equivalence and specialization theorems (`treesToTrees_iff_cycleMatroid_hasDisjointTransversalBases`, `rotaBasisConjecture_graphic`, and `rotaBasisConjectureFor_iff_exists_isMatrixBasisArrangement`).

## Module Map

All declarations in `Papers/arxiv_2310_19242/` reside inside `namespace Papers.arxiv_2310_19242` under `Papers/arxiv_2310_19242/`:

| Module | Paper Section(s) | Main Formalized Content |
| :--- | :--- | :--- |
| `Papers/arxiv_2310_19242/Defs.lean` | §2, §4 | Color-class spanning subgraphs (`colorClass`, `IsMonochromatic`), stars and spanning stars (`IsStarAt`, `IsStar`, `IsSpanningStarAt`, `IsSpanningStar`, `IsRainbowSpanningStar`, `IsRainbowSpanningStarAt`), spanning paths (`IsSpanningPath`, `IsRainbowSpanningPath`), degree identities, and center uniqueness |
| `Papers/arxiv_2310_19242/Decompositions.lean` | §2, §4 | Monochromatic spanning tree/star/path colorings (`IsMonoSpanningTreeColoring`, `IsMonoSpanningStarColoring`, `IsMonoSpanningPathColoring`), rainbow decompositions (`IsRainbowSpanningTreeDecomp`, `IsRainbowSpanningStarDecomp`, `IsRainbowSpanningPathDecomp`), and `TreesToTrees`, `StarsToStars`, `PathsToPaths` |
| `Papers/arxiv_2310_19242/RotaConjecture.lean` | §1, §2, §5 | Graphic Rota's Basis Conjecture (`RotaBasisConjectureGraphic`), cycle-matroid bridge (`treesToTrees_iff_cycleMatroid_hasDisjointTransversalBases`, `rotaBasisConjecture_graphic`), `n × n` matrix basis arrangements (`IsMatrixBasisArrangement`), and the 4-vertex motivating example (`introExampleGraph`) |
| `Papers/arxiv_2310_19242/DistinctCenters.lean` | §3.1 | `StarsToStars` (`starsToStars_of_distinct_centers`) and uniqueness of the rainbow spanning star decomposition (`existsUnique_isRainbowSpanningStarDecomp_of_injective_center`, `natCard_isRainbowSpanningStarDecomp_of_distinct_centers`) when all monochromatic stars have pairwise distinct centers |
| `Papers/arxiv_2310_19242/DistinctCenterExamples.lean` | §3.1 | Concrete `n`-vertex distinct-center multigraph family (`distinctCenterStarGraph`) and explicit 4- and 5-vertex witnesses (`distinctCenterStarGraph_four_witness`, `distinctCenterStarGraph_five_witness`) |
| `Papers/arxiv_2310_19242/IdenticalTrees.lean` | §3.3 | Identical underlying monochromatic spanning trees (`HasSameUnderlyingEdges`), bijection with unordered Latin row sets (`rainbowTreeDecompEquivLatinRowSet`), `treesToTrees_of_same_underlying_trees`, Shao–Wei enumeration (`card_rainbowTreeDecomp_eq_div_factorial`, `card_rainbowTreeDecomp_eq_shaoWeiSum`), and the 4-vertex spanning path witness (`identicalPathGraph`) |
| `Papers/arxiv_2310_19242/SameCenterStars.lean` | §3.2 | Common-center monochromatic stars (`starsToStars_of_same_center`), Latin-square quotient count `L_{n-1} / (n-1)!` (`card_rainbowStarDecomp_eq_div_factorial`), Shao–Wei `{0,1}`-matrix permanent formula (`card_rainbowStarDecomp_eq_shaoWeiSum`, `card_rainbowStarDecomp_eq_sum_isZeroOne`, Eqs. (1)–(2)), and exact small-order counts `1, 1, 1, 2, 24` for `1 ≤ n ≤ 5` (`sameCenterStarGraph`) |
| `Papers/arxiv_2310_19242/TwoCenters.lean` | §3.5 | Cyclic double-star decomposition proving `TreesToTrees` when all monochromatic star centers lie in at most two vertices (`treesToTrees_of_centers_in_pair`, `treesToTrees_of_two_centers`) |
| `Papers/arxiv_2310_19242/TwoCenterExamples.lean` | §3.4, §3.5 | 4-vertex counterexample to `StarsToStars` (`starCounterexampleGraph`, `not_starsToStars_starCounterexampleGraph`, `treesToTrees_starCounterexampleGraph`) and 5-vertex two-center witness (`twoCenterFiveGraph`) |
| `Papers/arxiv_2310_19242/WhenStarsToStars.lean` | §3.6 | Complete characterization of `StarsToStars` (`starsToStars_iff_same_center_or_distinct_centers`): `StarsToStars` holds iff all monochromatic stars share a common center or have pairwise distinct centers |
| `Papers/arxiv_2310_19242/PathsToPaths.lean` | §4 | 4-vertex monochromatic spanning path counterexample (`pathCounterexampleGraph`) proving `¬ PathsToPaths pathCounterexampleGraph Prod.fst` (`not_pathsToPaths_pathCounterexampleGraph`) |

In addition, the reusable Latin-square row-set quotient and Shao–Wei (1992) `{0,1}`-matrix permanent inclusion–exclusion formula are formalized in `PaperLib/Combinatorics/LatinSquare/ShaoWei.lean`.

## Formalization Notes

Authors: Anant Asthana, Shreev Goyal (`arXiv:2310.19242v2`).

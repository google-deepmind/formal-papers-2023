# Formalization of *The MorseResolutions package for Macaulay2* (`arXiv:2307.03633v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *The MorseResolutions package for Macaulay2*
- **Author(s)**: Trung Chau, Selvi Kara, Augustine O'Keefe
- **Copyright**: Copyright © 2023 Trung Chau, Selvi Kara, Augustine O'Keefe (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03633 (`arXiv:2307.03633v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization covers all definitions, theorems, algorithms, Macaulay2 package specifications, concrete running examples, Table 1 cycle-graph classifications (`3 ≤ n ≤ 10`), and conceptual results (non-bridge-friendliness for `n = 4` and all `n ≥ 7`, non-bridge-minimality for all odd `n ≥ 9`, universal trimmed-Lyubeznik minimality of the 4-cycle edge ideal, and characteristic-independent total Betti numbers of `C_9`) of Trung Chau, Selvi Kara, and Augustine O'Keefe, *The MorseResolutions package for Macaulay2* (`arXiv:2307.03633v1`, English, compiled `main.tex`, zero figures).

All declarations reside in `namespace Papers.arxiv_2307_03633` on shared canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`MvPolynomial`, `SimpleGraph.cycleGraph`, `SimpleGraph.edgeIdeal`, `MvPolynomial.TaylorCell`, `MvPolynomial.lyubeznikGradedResolution`, `MvPolynomial.barileMacchiaGradedResolution`, `MvPolynomial.trimmedLyubeznikGradedResolution`, and `TauCeti.mvPolyTotalBetti`).

## Module Map

- `Papers/arxiv_2307_03633/`: Root export importing all eight paper submodules.
- `Papers/arxiv_2307_03633/Background.lean`: Section 2 foundations — Taylor complex/resolution (`taylorComplex_cellLcm_universal`, `taylorResolution_basis_card`, `taylorResolution_diff_basisGen`), discrete Morse theory (`thm:morseres`, gradient-path minimality criterion), Lyubeznik matching/resolution (`def:Lyuusingmatchings`, order conventions), Algorithm 2.6 arbitrary-maximal-cardinality trace `BMPhase12Trace`, pick-order uniqueness (`bmPhase12Trace_unique`), Chau–Kara Theorem 2.11 (`barileMacchiaMatching_isHomogeneousAcyclic`), and Chau–Kara Theorem 2.29 (`chau_kara_isMinimal_of_isBridgeFriendlyOrder`).
- `Papers/arxiv_2307_03633/PackageFunctions.lean`: Sections 3 and 4.2 Macaulay2 package functions (`linearOrderOfList`, `bMMatching`, `possibleEdges`, `possibleEdgesWithPositions`, `isBridgeFriendlyOrderList`, `bridgeFriendlyList`, `criticalBMCells`, `bMRanks`, `lyubeznikMatchingList`, `criticalLyubeznikCells`, `lyubeznikRanks`, `trimmedMatching`, `criticalTrimmedCells`, `trimmedRanks`) and exact equivalences with the canonical `PaperLib` constructions.
- `Papers/arxiv_2307_03633/CycleBridgeDefs.lean`: Cycle-graph minimal monomial generators (`cycleEdgeExp`, `cycleGenEquiv`), vertex-set cover (`cycleCover`), combinatorial bridges (`cycleBridges`, `cycleSmallestBridge`), and ring-independent reduction `isBridgeFriendly_cycleGraph_iff`.
- `Papers/arxiv_2307_03633/CycleBridgeFriendly.lean`: Section 4.1 bridge-friendliness classification — constructive witnesses for `n ∈ {3, 5, 6}`, finite refutation for `n = 4`, conceptual obstruction for all `n ≥ 7` (`not_isCycleBridgeFriendlyOrder_of_seven_le`), `isBridgeFriendly_cycleGraph_iff_mem_three_five_six`, and Table 1 Column 2 (`cycleGraph_bridgeFriendly_classification`).
- `Papers/arxiv_2307_03633/TrimmedFourCycle.lean`: Subsection 4.2 concluding theorem (`main.tex:475`) — uniform proof for all total-order pairs `(ord₁, ord₂)` that the trimmed Lyubeznik resolution of `I(C_4)` is minimal (`trimmedLyubeznikGradedResolution_cycleGraph_four_isMinimal`, `trimmedLyubeznikGradedResolution_cycleGraph_four_isMinimal_ulift`) with Morse ranks `[1, 4, 4, 1, 0]` (`morseRank_trimmedLyubeznik_cycleGraph_four`).
- `Papers/arxiv_2307_03633/RunningExamples.lean`: Concrete computational examples from Sections 2–4 — Example `ex:BWmatching` (`bwExample_sigma1`–`bwExample_sigma3`), the triangle edge ideal `I = (xy, yz, xz)` (`cycleThree_all_orders_o9`), and the running 4-cycle `I = (wz, wx, xy, yz)` (`ex:1` / `ex:package1`, verbatim session outputs `o3`–`o17`, including `lyubeznik_runningC4_not_isMinimal` and `trimmedLyubeznik_runningC4_isMinimal`).
- `Papers/arxiv_2307_03633/CycleBridgeMinimalPos.lean`: `IsBridgeMinimal`, universe-lifted `IsCycleBridgeMinimal`, variable-renaming invariance, bitmask/trie decision engine proving bridge-minimality for `n ∈ {3, 4, 5, 6, 7, 8, 10}`, and characteristic-independent total Betti numbers `[1, 9, 27, 39, 27, 9, 2, 0, 0, 0]` of `C_9` (`totalBetti_cycleGraph_nine`).
- `Papers/arxiv_2307_03633/CycleBridgeMinimal.lean`: Odd-cycle universal order pattern (`exists_odd_cycle_pattern_ord`), exact 8-cell `P₇` fiber gradient-walk obstruction for all odd `n ≥ 9` (`not_isCycleBridgeMinimal_of_odd_of_nine_le`, `not_isBridgeMinimal_cycleGraph_of_odd_of_nine_le`), `C_9` strict Betti drops (`cycleGraph_nine_betti_strict_drop`), and full Table 1 classification (`table1_cycleGraph_classification`, `table1_cycleGraph_classification_univ`).

## Source Notes

- In `main.tex:386-389`, the verbatim output `o14` for `criticalLyubeznikCells(S)` prints `{ {y*z}, {x*y}, {w*x}, {w*z} }` twice at the end; `RunningExamples.lean` formalizes the mathematically exact critical Lyubeznik cells and ranks (`lyubeznikMatchingFinset_and_ranks_runningC4`) alongside the verbatim session structure.
- `CycleBridgeMinimal.lean` proves non-bridge-minimality not only for `n = 9` (verified via Macaulay2 loop in `main.tex:437-457`) but uniformly for every odd `n ≥ 9` over every field `k`.

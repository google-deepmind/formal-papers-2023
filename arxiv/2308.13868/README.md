# A Graph-Theoretic Model for a Generic Three-Jug Puzzle (`arXiv:2308.13868v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Graph-Theoretic Model for a Generic Three-Jug Puzzle*
- **Author(s)**: Suresh Manjanath Hegde, Shashanka Kulamarva
- **Copyright**: Copyright © 2023 Suresh Manjanath Hegde, Shashanka Kulamarva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.13868 (`arXiv:2308.13868v4`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of Suresh Manjanath Hegde and Shashanka Kulamarva, *"A Graph-Theoretic Model for a Generic Three-Jug Puzzle"* (`arXiv:2308.13868v4`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The paper generalizes the classical three-jug wine-dividing puzzle to arbitrary admissible initial distributions $(\tilde{a}, \tilde{b}, \tilde{c})$ of total even volume $d = 2k$ across jugs $A, B, C$ of capacities $a > b > c$ with $b \ge d / 2$, and constructs an independent directed graph model $G_Q$ on grid vertices $(i, j) \in \{0, \dots, b\} \times \{0, \dots, c\}$ whose directed edges coincide with single measurable pours.

## Source-to-Lean Correspondence

| Paper Reference (`ThreeJug.tex`, `arXiv:2308.13868v4`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1, Definition 1.2 & Puzzle 1.3: Measurable pours & Generic Three-Jug Puzzle | `Defs.lean` | `Jug`, `JugVolumes`, `pourStep`, `IsMeasurablePour`, `isMeasurablePour_iff_declarative`, `pourDigraph`, `ThreeJugPuzzle`, `ThreeJugPuzzle.IsGeneric` |
| Section 1, Figure 1: `(10, 7, 3)` example | `Examples.lean` | `fig1Puzzle`, `fig1Path`, `fig1Path_isDirectedPathFromTo`, `fig1Puzzle_edist_eq_nine`, `fig1Puzzle_hasEqualHalvesSolution` |
| Section 2, Definition 2.1: Quadruple `Q = (a, b, c, d)` & graph `G_Q` | `Defs.lean` | `JugQuadruple`, `JugQuadruple.IsAdmissible`, `GridVertex`, `jugGraph`, `jugGraph_isLoopless` |
| Section 2, Figure 3: `G_Q` for `(7, 4, 2, 6)` | `Examples.lean` | `fig2Quad`, `fig2Edges`, `fig2_jugGraph_adj_iff_mem_edges`, `fig2PuzzleSolvable_hasEqualHalvesSolution`, `fig2PuzzleUnsolvable_not_hasEqualHalvesSolution` |
| Section 3, Theorem 3.1: Edge-pour equivalence | `ModelEquivalence.lean` | `jugGraph_adj_iff_isMeasurablePour`, `jugGraph_adj_toGridVertex_iff`, `threeJugPuzzle_adj_iff`, `walkToGrid`, `liftWalkFromGrid`, `edist_pourDigraph_eq_jugGraph` |
| Section 3, Corollary 3.2: Solvability via directed paths | `Solvability.lean` | `ThreeJugPuzzle.CanReachTarget`, `ThreeJugPuzzle.HasEqualHalvesSolution`, `hasEqualHalvesSolution_iff_canReachTarget`, `canReachTarget_iff_exists_isPath`, `hasEqualHalvesSolution_iff_isDirectedPathFromTo` |
| Section 4: Optimal (minimum-pour) solutions | `Solvability.lean` | `exists_shortest_pour_walk` |
| Section 4 (Steps 1--5): Shortest-path decision algorithm | `Algorithm.lean` | `bfsShortestPath`, `solvePuzzle`, `bfsShortestPath_eq_some`, `bfsShortestPath_eq_none_iff`, `solvePuzzle_eq_some`, `solvePuzzle_eq_none_iff`, `decidableReflTransGen_jugGraph` |

## File Structure

- `Papers/arxiv_2308_13868/`: Top-level export module importing all submodules.
- `Papers/arxiv_2308_13868/Defs.lean`: Jugs, quadruples, grid vertices, the graph model `G_Q`, wine distributions, measurable pours, and generic three-jug puzzles.
- `Papers/arxiv_2308_13868/ModelEquivalence.lean`: Edge-pour equivalence (Theorem 3.1), length-preserving walk and path transport, and directed distance equality.
- `Papers/arxiv_2308_13868/Solvability.lean`: Solvability characterization (Corollary 3.2), equal-halves equivalence, and existence of optimal minimum-pour solutions.
- `Papers/arxiv_2308_13868/Algorithm.lean`: Verified layered breadth-first shortest-path solver implementing Section 4 (Steps 1--5).
- `Papers/arxiv_2308_13868/Examples.lean`: Formal verification of Figure 1, Figure 3 (`Q = (7, 4, 2, 6)`), and solvable/unsolvable benchmark puzzles.

## Formalization Notes

- `ThreeJugPuzzle.IsGeneric` permits arbitrary non-negative initial volumes (`ℕ`) rather than requiring strictly positive initial volumes, strictly generalizing the prose formulation while covering all instances of the classical and generic three-jug puzzles.
- The edge-pour equivalence `jugGraph_adj_iff_isMeasurablePour` is proved for arbitrary `JugQuadruple` values without requiring `IsAdmissible`, and specialized to generic puzzles in `threeJugPuzzle_adj_iff`.

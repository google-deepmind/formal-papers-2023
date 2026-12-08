# `arxiv-2305.08086`: Discrete Morse Theory on the Complex of Disconnected Graphs

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Anupam Mondal and Pritam Chandra Pramanik, *"A note on an application of
discrete Morse theoretic techniques on the complex of disconnected graphs"*
([arXiv:2305.08086](https://arxiv.org/abs/2305.08086), DOI:
[`10.1016/j.exco.2025.100174`](https://doi.org/10.1016/j.exco.2025.100174), *Examples and
Counterexamples*, Volume 7, June 2025, 100174).

## Scope

All definitions, lemmas, theorems, counterexamples, and homotopy equivalences (`n ≥ 3`, with the
empty-complex `n = 2` boundary) from Sections 1–6 of `main.tex`
(plus the underlying discrete Morse filtration, fundamental theorem, and sphere-wedge theorems in
`PaperLib/AlgebraicTopology/DiscreteMorse/{Basic,Filtration,FundamentalTheorem,SphereWedge}.lean`)
are formalized completely with zero `sorry`s and proved strictly under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

Vertices `{1, ..., n}` from the source paper are represented canonically by `0`-indexed `Fin n`
(`0, ..., n - 1` corresponding to `1, ..., n`).

## Module Map

- [`Papers/arxiv_2305_08086/`](Papers/arxiv_2305_08086/): root module exporting the full
  formalization.
- [`Papers/arxiv_2305_08086/Complex.lean`](Papers/arxiv_2305_08086/Complex.lean): `GraphEdge n`, `graphOfEdgesEquiv`, the
  complex $\mathcal{N}_n$ (`disconnectedGraphComplex`, `disconnectedGraphSimplicialComplex`), and
  connected-component counting under edge insertion and deletion (Section 2).
- [`Papers/arxiv_2305_08086/IncreasingForest.lean`](Papers/arxiv_2305_08086/IncreasingForest.lean): `IsIncreasingRay`,
  `IsIncreasingTwoForest`, edge count `n - 2`, and enumeration `(n - 1)!`
  (`card_increasingTwoForest`, Sections 3.1 and 5).
- [`Papers/arxiv_2305_08086/VectorField.lean`](Papers/arxiv_2305_08086/VectorField.lean): stagewise discrete vector field
  `vfTwo`, `vfStage`, and `vf`, exact unpaired invariants `not_isPaired_vfStage_iff`,
  critical-simplex count `card_critical_vf`, and Section 3.1 conditional sphere-wedge homotopy
  equivalence.
- [`Papers/arxiv_2305_08086/Observation.lean`](Papers/arxiv_2305_08086/Observation.lean): Section 2.1 sphere-wedge theorem
  (`homotopyEquiv_sphereBouquet_of_isGradient`), cyclic rotation of closed `V`-paths
  (`rotateClosedVPath`), and Section 6 first-exit and first-return criteria (`observation`,
  `isGradient_of_observation_first_exit`, `isGradient_of_observation_first_return`).
- [`Papers/arxiv_2305_08086/Counterexamples.lean`](Papers/arxiv_2305_08086/Counterexamples.lean): Section 4 formalization of
  Forman's stage-monotonicity claim (`FormanClaim`) and explicit refutations `not_formanClaim_five`
  (`n = 5`, Figure `\ref{counter}`) and `not_formanClaim_four` (`n = 4`, Figure `\ref{counter2}`).
- [`Papers/arxiv_2305_08086/Acyclicity.lean`](Papers/arxiv_2305_08086/Acyclicity.lean): Section 5 proofs that `vfTwo`
  (`isGradient_vfTwo`) and `vf` (`isGradient_vf`) are gradient discrete vector fields.
- [`Papers/arxiv_2305_08086/HomotopyType.lean`](Papers/arxiv_2305_08086/HomotopyType.lean): Section 1 unconditional main
  theorem `disconnectedGraphSimplicialComplex_homotopyEquiv_sphereBouquet` (`Theorem \label{thm}`)
  and concrete `n = 3`, `n = 4`, and `n = 2` boundary witnesses.

## Source & Attribution

- **Title**: *A note on an application of discrete Morse theoretic techniques on the complex of disconnected graphs*
- **Author(s)**: Anupam Mondal, Pritam Chandra Pramanik
- **Copyright**: Copyright © 2023 Anupam Mondal, Pritam Chandra Pramanik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08086 (`arXiv:2305.08086v2`); DOI: https://doi.org/10.1016/j.exco.2025.100174; Examples and Counterexamples, Volume 7, June 2025, 100174
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

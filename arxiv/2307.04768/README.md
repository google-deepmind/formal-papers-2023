# A Short Proof of Seymour's 6-Flow Theorem (`arXiv:2307.04768`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization of Matt DeVos and Kathryn Nurse, *A short proof of Seymour's 6-flow theorem* (`arXiv:2307.04768`, [arXiv:2307.04768](https://arxiv.org/abs/2307.04768)), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: A Short Proof of Seymour’s 6-Flow Theorem
- **Authors**: Matt DeVos, Kathryn Nurse
- **Copyright**: Copyright © 2023–2025 Matt DeVos and Kathryn Nurse (retained by the authors under the Creative Commons Attribution 4.0 International license)
- **Source**: [https://arxiv.org/abs/2307.04768](https://arxiv.org/abs/2307.04768) (`arXiv:2307.04768v1`; published in *The Electronic Journal of Combinatorics*, 2025-10-17, DOI: [https://doi.org/10.37236/14483](https://doi.org/10.37236/14483))
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source material and adapted formalization are provided without warranties of any kind (see Section 5 of the CC BY 4.0 license at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2307_04768/`, `Papers/arxiv_2307_04768/`, and `README.md` are an AI-generated Lean 4 formalization adapted from the original preprint listed above. Mathematical definitions, statements, and proofs were translated and formalized in Lean 4; no endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

All results in `short6flow.tex` are formalized without `sorry` and without external axioms beyond Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Finite multigraphs and oriented flows**: Graphs are modeled on Mathlib's `Graph α β` with `[Finite V(G)] [Finite E(G)]` (permitting loops and parallel edges), paired with `Graph.Orientation` and `Graph.Orientation.IsNowhereZeroFlow` from `PaperLib.Combinatorics.NowhereZeroFlow`.
- **Contraction extension lemmas (`Contraction.lean`)**:
  - `Papers.arxiv_2307_04768.Orientation.contract`: induced orientation on edge contractions `G.contractEdges S`.
  - `Papers.arxiv_2307_04768.Orientation.exists_flow_extension_contractEdges`: every `A`-flow on `G / S` extends to an `A`-flow on `G` agreeing on `E(G) \ S`.
  - `Papers.arxiv_2307_04768.Orientation.exists_flow_extension_parallel`: if `S` consists of at least two parallel non-loop edges and `|A| ≥ 3`, every `A`-flow on `G / S` extends to an `A`-flow on `G` nonzero on `S`.
  - `Papers.arxiv_2307_04768.IsEdgeConnected.contractEdges` and `Papers.arxiv_2307_04768.ncard_vertexSet_contractEdges_lt`: preservation of `2`-edge-connectivity and strict vertex-count drop under non-loop contraction.
- **Main theorems (`Main.lean`)**:
  - `Papers.arxiv_2307_04768.Orientation.exists_nowhereZeroFlow_zmod2_zmod3_zero_inc` (Theorem 2, main inductive theorem): every finite `2`-edge-connected oriented multigraph `(G, o)` with `u ∈ V(G)` has a nowhere-zero `(ZMod 2 × ZMod 3)`-flow `(f₂, f₃)` with `f₂ e = 0` for all `e` incident to `u`.
  - `Papers.arxiv_2307_04768.Orientation.exists_nowhereZeroFlow_zmod2_zmod3` (Theorem 1, Seymour): every finite `2`-edge-connected oriented multigraph admits a nowhere-zero `(ZMod 2 × ZMod 3)`-flow.
  - `Papers.arxiv_2307_04768.Orientation.exists_nowhereZeroFlow_zmod6` & `Papers.arxiv_2307_04768.Orientation.exists_isIntKFlow_six`: deduction of nowhere-zero `ZMod 6`-flows (via the Chinese Remainder Theorem) and nowhere-zero integer `6`-flows (via Tutte's lifting theorem).
  - Non-vacuity witness (`Papers.arxiv_2307_04768.exists_nontrivial_isEdgeConnected_two_and_flow_zero_inc`) on `K₃` and sharpness counterexample (`Papers.arxiv_2307_04768.not_exists_nowhereZeroFlow_of_isBridge`) for bridges.

## Module Structure

| File | Role |
|:--- |:--- |
| `Papers/arxiv_2307_04768/` | Umbrella re-export module |
| `Papers/arxiv_2307_04768/Contraction.lean` | Contraction connectivity, induced orientation, and flow extension Observations 1 & 2 |
| `Papers/arxiv_2307_04768/Main.lean` | Theorems 1 & 2, integer 6-flow corollary, non-vacuity and sharpness witnesses |
| `Papers/arxiv_2307_04768/README.md` | Standalone documentation and source attribution |

## Related formalizations

- [https://github.com/iiis-lean/SeymourSixFlow](https://github.com/iiis-lean/SeymourSixFlow) — Independent Lean 4 formalization referencing arXiv:2307.04768.

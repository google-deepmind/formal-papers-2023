# Formalization of *The infinite Fibonacci cube and its generalizations*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hiep Trinh and Trevor M. Wilson, *The infinite Fibonacci cube and its
generalizations* (`arXiv:2312.05242v1`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The infinite Fibonacci cube and its generalizations*
- **Author(s)**: Hiep Trinh, Trevor M. Wilson
- **Copyright**: Copyright © 2023 Hiep Trinh, Trevor M. Wilson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05242 (`arXiv:2312.05242v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

All compiled definitions, lemmas, the main reconstruction/rigidity theorem, and the infinite
Fibonacci cube corollary of `arXiv:2312.05242v1` are formalized under standard Lean axioms with
no `sorry`s and no additional axioms.

The formalization is built directly on shared carriers:

- `Hypergraph α` (`Mathlib.Combinatorics.Hypergraph.Basic`), `Hypergraph.neighborSet` /
  `Hypergraph.incEdges` (`PaperLib.Combinatorics.Hypergraph.Defs`), `Hypergraph.HasNoIsolated`
  (`PaperLib.Combinatorics.Hypergraph.EdgeInduced`), `Hypergraph.IsStrongIndep`
  (`PaperLib.Combinatorics.Hypergraph.Transversal`), and `Hypergraph.Iso` /
  `Hypergraph.Iso.mapSet` (`PaperLib.Combinatorics.Hypergraph.BergePath`, `Metric`).
- `SimpleGraph`, `SimpleGraph.ConnectedComponent`, and
  `SimpleGraph.ConnectedComponent.toSimpleGraph`
  (`Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected`), `SimpleGraph.IsIndepSet`
  (`Mathlib.Combinatorics.SimpleGraph.Clique`), `SimpleGraph.toHypergraph`
  (`PaperLib.Combinatorics.Hypergraph.TreeLike`), `SimpleGraph.natRayGraph`
  (`PaperLib.Combinatorics.WeightedGraph.Metric`), and `SimpleGraph.IsAsymmetric`
  (`PaperLib.Combinatorics.DistinguishingColoring.Basic`).

All declarations live in `namespace Papers.arxiv_2312_05242`.

## Section-to-Module Map

| Source section / result (`arXiv:2312.05242v1`, `main.tex`) | Module | Main Lean declarations |
|:--- |:--- |:--- |
| Section 1: Definitions (lines 33–46) | `Papers/arxiv_2312_05242/Defs.lean` | `IsFinitary`, `IsSimple`, `IsLocallyFinite`, `IsTail`, `hasNoIsolated_iff_of_iso`, `IndepSubset`, `fibCube`, `fibCube_adj_iff_encard_eq_one`, `mem_connectedComponentMk_fibCube_iff`, `exists_removeAdd_chain`, `componentIsoOfHypergraphIso` |
| Section 2: Construction of `x_s(v)`, `y_s(v)`, `f`, Lemma 1.1 (lines 65–105) | `Papers/arxiv_2312_05242/VertexMap.lean` | `xVertexSet`, `xVertex`, `yVertex`, `inducedVertexFun`, `symmDiff_map_xVertex_yVertex`, `symmDiff_map_of_symmDiff_eq_singleton` |
| Section 2: Lemma 1.2 (lines 112–127) | `Papers/arxiv_2312_05242/VertexMap.lean` | `injective_inducedVertexFun`, `surjective_inducedVertexFun`, `bijective_inducedVertexFun`, `inducedVertexEquiv`, `inducedVertexEquiv_symm` |
| Section 2: Lemma 1.3 (lines 130–155) | `Papers/arxiv_2312_05242/ComponentIso.lean` | `map_eq_symmDiff_const`, `map_eq_symmDiff_of_map_eq` |
| Section 2: Lemma 1.4 (lines 162–200) | `Papers/arxiv_2312_05242/ComponentIso.lean` | `hypergraphIso_of_finite_indep_iff`, `inducedHypergraphIso` |
| Section 2: Theorem 1, Parts 1 & 2 (lines 51–58, 251–301) | `Papers/arxiv_2312_05242/ComponentIso.lean` | `nonempty_hypergraphIso_of_componentIso`, `exists_hypergraphIso_mapSet_eq_of_componentIso`, `iso_and_mapSet_of_componentIso` |
| Section 2: Corollary 1.1 on `Γ_∞` (lines 26–31, 303–308) | `Papers/arxiv_2312_05242/InfiniteFibCube.lean` | `natRayHypergraph`, `infiniteFibCube`, `isStrongIndep_toHypergraph_iff`, `isAsymmetric_natRayGraph`, `natRayHypergraph_iso_eq_refl`, `isAsymmetric_connectedComponent_infiniteFibCube`, `eq_of_nonempty_iso_connectedComponent_infiniteFibCube`, `infiniteFibCube_components_asymmetric_and_nonisomorphic` |
| Non-vacuity & sharpness witnesses | `Papers/arxiv_2312_05242/InfiniteFibCube.lean` | `exists_distinct_connectedComponents_infiniteFibCube`, `sharpness_isolatedVertex_not_induced` |
| Umbrella export | `Papers/arxiv_2312_05242/` | Re-exports all four modules |

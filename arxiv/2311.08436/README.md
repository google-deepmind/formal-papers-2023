# Dependence of the Coarse Wiring Profile on the Choice of Parameter

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Ruth Raistrick**, *"Dependence of the coarse wiring profile on the choice
of parameter"* (`arXiv:2311.08436v1`).

## Source & Attribution

- **Title**: *Dependence of the coarse wiring profile on the choice of parameter*
- **Author**: Ruth Raistrick
- **Source**: [https://arxiv.org/abs/2311.08436](https://arxiv.org/abs/2311.08436) (`arXiv:2311.08436v1`, November 14, 2023)
- **Copyright**: Copyright © 2023 Ruth Raistrick
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided "as-is" without warranties or
  representations of any kind, as set forth in Section 5 of the `CC BY 4.0` license.
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2311.08436/`, `Papers/arxiv_2311_08436/`,
  and the accompanying `README.md` files are an AI-generated formalization adapted
  from the `arXiv:2311.08436v1` preprint.
- **Non-Endorsement**: Nothing in this formalization constitutes or implies endorsement by Ruth
  Raistrick or any attribution party.

## Scope & Foundations

All definitions, lemmas, and theorems in `arXiv:2311.08436v1` are formalized unconditionally in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external
axiomatized pillars or open-conjecture hypotheses.

Coarse wirings, wiring volumes, minimal wiring volumes, and coarse $k$-wiring profiles are built on
`SimpleGraph.Wiring`, `SimpleGraph.Wiring.IsCoarse`, `SimpleGraph.minWiringVolume`, and
`SimpleGraph.wiringProfile` (`PaperLib.Combinatorics.CoarseWiring.Basic`), while the ambient
$2$-dimensional integer grid $\mathbb{Z}^2$ is `intGridGraph 2`
(`Papers/arxiv_2311_08436/Defs.lean`). All paper-specific
constructions and theorems reside in `namespace Papers.arxiv_2311_08436`.

## Mathematical Overview & Module Mapping

| Paper Section (`arXiv:2311.08436v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1: Coarse wirings & asymptotic equivalence (Definition 1.1, line 63) | `Papers/arxiv_2311_08436/Defs.lean` (`PaperLib.Combinatorics.CoarseWiring.Basic`) | `SimpleGraph.Wiring`, `SimpleGraph.Wiring.IsCoarse`, `SimpleGraph.minWiringVolume`, `SimpleGraph.wiringProfile`, `NatAsympLE`, `NatAsympEquiv`, `ENatAsympLE`, `ENatAsympEquiv` |
| Section 2: Parameter function $f$, component graphs $X_n, Y_n$, disjoint unions $X, Y$, embeddings into $\mathbb{Z}^2$, and index sets $I_k$ (lines 90–160) | `Papers/arxiv_2311_08436/Defs.lean` | `IsParamFunc`, `paramFunc`, `isParamFunc_paramFunc`, `twoExpTower`, `volX`, `volY`, `subdividedGridGraph`, `graphXn`, `graphYn`, `graphX`, `graphY`, `intGridGraph`, `intGridSubgraphX`, `intGridSubgraphY`, `graphXIsoIntGridSubgraph`, `graphYIsoIntGridSubgraph`, `indexSet`, `infinite_indexSet` |
| Section 3: Lower bounds for $(f(n) - 1)$-wirings (lines 177–225) | `Papers/arxiv_2311_08436/LowerBound.lean` | `volume_ge_of_isCoarse_graphXn`, `minWiringVolume_graphXn_ge`, `wiringProfile_pred_volX_ge_two_mul_add_one`, `wiringProfile_pred_volX_ge_twoExpTower`, `ennreal_sq_div_volX_le_wiringProfile_pred`, `real_sq_div_volX_le_of_wiringProfile_pred_eq` |
| Section 4: Subdivision $1$-wirings (Lemma 4.1) and linear $f(n)$-wiring upper bounds (lines 231–300) | `Papers/arxiv_2311_08436/UpperBound.lean` | `subdivisionWiring`, `subdivisionWiring_isCoarse_one`, `subdivisionWiring_volume_le`, `exists_one_wiring_subgraph_graphXn`, `exists_coarse_wiring_of_ncard_lt_twoExpTower_succ`, `exists_coarse_wiring_of_ncard_le_volX`, `wiringProfile_apply_volX_le`, `wiringProfile_graphX_graphY_ne_top`, `exists_wiringProfile_graphX_graphY_eq_natCast` |
| Abstract, Question 7.8, & Theorem 1.2 (lines 39–41, 65–72) | `Papers/arxiv_2311_08436/MainTheorem.lean` | `intGridSubgraph_wiringProfile_gap`, `exists_intGridSubgraphs_wiringProfile_gap`, `exists_intGridSubgraphs_wiringProfile_gap_nat`, `exists_intGridSubgraphs_quadratic_vs_linear_of_lt`, `not_enatAsympLE_intGridSubgraphs`, `exists_intGridSubgraphs_forall_exists_gt_not_enatAsympEquiv`, `exists_intGridSubgraphs_forall_exists_gt_not_natAsympEquiv` |
| Umbrella export | `Papers/arxiv_2311_08436/` | Re-exports `Defs`, `LowerBound`, `UpperBound`, and `MainTheorem` |

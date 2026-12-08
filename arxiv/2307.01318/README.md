# A Contraction-Recursive Algorithm for Treewidth (`arXiv:2307.01318`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This package formalizes Hisao Tamaki's paper *"A contraction-recursive algorithm for treewidth"*
(`arXiv:2307.01318`) in Lean 4 (`v4.36.0`) inside `namespace Papers.arxiv_2307_01318`. All
definitions, algorithms, theorems, propositions, recurrences, concrete witnesses, and source-note
disproofs and repairs are proved unconditionally under standard Lean axioms with zero `sorry` and
zero custom axioms.

## Source & Attribution

- **Title**: *A contraction-recursive algorithm for treewidth*
- **Author(s)**: Hisao Tamaki
- **Copyright**: © 2023 Hisao Tamaki
- **Source**: https://arxiv.org/abs/2307.01318 (`arXiv:2307.01318v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Carriers Reused

All formalizations are built directly on canonical upstream graph-theory carriers without
duplicating upstream definitions:

- **`Mathlib`**: `SimpleGraph`, `SimpleGraph.Walk`, `SimpleGraph.IsTree`, `SimpleGraph.IsClique`,
  `SimpleGraph.neighborSet`, `SimpleGraph.induce`, `SimpleGraph.Iso` (`≃g`), `Sym2`, `ℕ∞`, `ℚ`.
- **`TauCeti`**: `SimpleGraph.IsVertexSep`, `SimpleGraph.IsMinVertexSep`
  (`TauCeti.Combinatorics.SimpleGraph.Connectivity.ArrowWalk`).
- **`PaperLib`**: `SimpleGraph.treewidth`, `SimpleGraph.IsTreeDecomposition`,
  `SimpleGraph.IsTreeDecompositionOfWidthLe`, `SimpleGraph.HasTreewidthLe`,
  `SimpleGraph.IsMinor`, `SimpleGraph.IsMinorModel`, `SimpleGraph.bagFiber`
  (`PaperLib.Combinatorics.GraphMinor.Treewidth`);
  `SimpleGraph.contractEdge`, `SimpleGraph.contractProj`, `SimpleGraph.edgeSetoid`
  (`PaperLib.Combinatorics.GraphMinor.Contraction`);
  `SimpleGraph.IsChordal`, `SimpleGraph.IsJunctionTree`,
  `SimpleGraph.IsChordal.exists_isJunctionTree`,
  `SimpleGraph.IsChordal.treewidth_eq_cliqueNum_sub_one`,
  `SimpleGraph.IsChordal.isClique_of_isMinVertexSep`
  (`PaperLib.Combinatorics.SimpleGraph.Chordal.*`);
  rooted tree utilities (`PaperLib.Combinatorics.SimpleGraph.RootedTree`).

## Module Structure

| Module | Paper sections | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2307_01318/` | Barrel | Root entry module re-exporting all 8 submodules |
| `Papers/arxiv_2307_01318/Prelims.lean` | §1–§2 | Open neighborhoods, minimal separators, full components, clique-separator splitting, contractors & contractions |
| `Papers/arxiv_2307_01318/Triangulations.lean` | §2, §5 | Minimal triangulations, PMCs, Bouchitté–Todinca cliquishness, junction trees, minimalization & admissible separators |
| `Papers/arxiv_2307_01318/BTDynamicProgramming.lean` | §2 | Blocks, caps, PMC-restricted tree-decompositions, `tw_{Π(G)}(G) = tw(G)`, component separation, BT Recurrence (1) |
| `Papers/arxiv_2307_01318/ContractionPMCs.lean` | §1, §6–§7 | Uncontracted PMC preservation, `uncontractPMCs` (Eqs. (2)–(3) & Algorithm 3), `contractPMCs` |
| `Papers/arxiv_2307_01318/HeuristicPID.lean` | §4 | Set size-lex order, small blocks, HPID digraph `W_H` acyclicity, separator-uniqueness disproof & repair, `SmallFeasibleGen` completeness |
| `Papers/arxiv_2307_01318/SafeSeparators.lean` | §8 | `fillClique`, safe separators, Bodlaender–Koster Theorem 1 (1)–(2), safe contractor `γ'`, sharp repairs & PMC lifting |
| `Papers/arxiv_2307_01318/EdgeSelection.lean` | §8–§10 | `pawGraph` & `K_3` disproofs, repaired almost-clique contraction theorems, deficiency & `edgeValue`, suppressed edges |
| `Papers/arxiv_2307_01318/MainAlgorithm.lean` | §1, §3 | Minimal contraction certificates, Algorithm 2 (`rtw`), Algorithm 1 (`mainIteration`), concrete witnesses (`C_4`, diamond) |

## Section and Result Correspondence

Every formalizable mathematical definition, identity, proposition, theorem, and algorithm in
`main.tex` (Sections 1–10) is formalized below. Sections 11–12
(Experiments and Conclusions, `main.tex:1037-1111`) report empirical runtime benchmarks
and concluding discussion and contain no mathematical claims.

| Source reference (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2307_01318` |
| :--- | :--- |
| §1 Contraction monotonicity (`main.tex:203-206`) | `IsContractionOf`, `IsContractionOf.isMinor`, `IsContractionOf.treewidth_le` |
| §1 Minimal contraction certificates (`main.tex:212-217`, `291-296`) | `IsMinimalContraction`, `exists_isMinimalContraction_of_le_treewidth` |
| §1 Uncontraction width bound `tw(G) ≤ tw(G/e) + 1` (`main.tex:218-222`) | `IsContractor.isTreeDecomposition_uncontract`, `treewidth_le_treewidth_contractEdge_add_one` |
| §2 Neighborhoods, components, minimal separators (`main.tex:329-392`) | `openNeighborhood`, `IsConnectedComponentOf`, `IsMinimalSeparator`, `IsFullComponentOf`, `isMinimalSeparator_iff_exists_two_isFullComponentOf` |
| §2 Minimal triangulations & Heggernes separator property (`main.tex:394-405`) | `IsTriangulation`, `IsMinimalTriangulation`, `exists_isMinimalTriangulation_le`, `IsMinimalTriangulation.isMinimalSeparator_of_isMinimalSeparator` |
| §2 Clique trees, minimal tree-decompositions & PMCs (`main.tex:407-431`) | `cliqueUnionGraph_eq_of_isJunctionTree`, `IsMinimalTreeDecomposition`, `exists_isMinimalTreeDecomposition_treewidth`, `IsPMC`, `pmcs` |
| §2 PMC-restricted treewidth `tw_{Π(G)}(G) = tw(G)` (`main.tex:434-447`) | `AdmitsTD`, `pmcWeightedTreewidth`, `pmcTreewidth`, `pmcTreewidth_pmcs_eq` |
| §2 Blocks, caps, partial TDs & BT Recurrence (1) (`main.tex:450-484`) | `IsBlock`, `IsCap`, `IsPartialTD`, `blockWeightedTreewidth_eq_iInf`, `blockTreewidth_eq_iInf` |
| §2 Contractors & `G / γ` (`main.tex:496-507`) | `IsContractor`, `contractGraph`, `IsContractor.of_mem_edgeSet`, `IsContractor.comp` |
| §3 Algorithm 1: Main iteration (`main.tex:521-539`) | `MainResult`, `initialMinimalPMCs`, `mainIterationLoop`, `mainIteration`, `mainIteration_correct` |
| §3 Algorithm 2: `RTW(G, k, Π)` (`main.tex:544-581`, `653-656`) | `RTWResult`, `rtwLoop`, `rtwFin`, `rtw`, `rtw_correct`, `rtw_yes_iff_treewidth_le`, `rtw_correct_of_le_succ` |
| §4 Set order, small blocks & `B(S, X)` (`main.tex:684-702`) | `SetSizeLexLT`, `IsSmallBlock`, `fullComponentOfClique` |
| §4 Separator uniqueness claim (`main.tex:703-708`) | `nonUniqueMinSepGraph_disproves_literal_uniqueness` (disproof), `eq_inter_of_fullComponentOfClique_ne` (repair) |
| §4 Proposition 1: `W_H` is acyclic (`main.tex:710-736`) | `hpidEdge`, `hpidEdge_acyclic` |
| §4 Rooted clique tree & HPID small-block completeness (`main.tex:738-785`) | `isSmallBlock_of_sink_component`, `isSmallBlock_of_cap_sink_component`, `SmallFeasibleGen`, `smallFeasibleGen_univ_iff` |
| §5 Minimalization & admissible minimal separators (`main.tex:805-819`) | `IsMinimalizationOfTD`, `exists_isMinimalizationOfTD`, `IsAdmissibleMinSep`, `IsMinimalizationOfTD.isAdmissibleMinSep_of_adj` |
| §6 Uncontracted PMC preservation (`main.tex:845-853`) | `IsMinimalizationOfTD.exists_bag_eq_of_isPMC_preimage`, `IsMinimalizationOfTD.not_width_le_of_isPMC_preimage`, `IsMinimalizationOfTD.bag_ne_of_not_isPMC_preimage` |
| §6 Eqs. (2)–(3) & Algorithm 3 (`main.tex:855-880`) | `uncontractWeight`, `uncontractPMCs`, `uncontractPMCs_subset_pmcs`, `pmcTreewidth_uncontractPMCs_le`, `pmcTreewidth_uncontractPMCs_contractEdge_le` |
| §7 Contracting TDs & `contractPMCs` (`main.tex:882-894`) | `IsContractor.isTreeDecomposition_contract`, `contractWeight`, `contractPMCs`, `contractPMCs_subset_pmcs`, `pmcTreewidth_contractPMCs_le` |
| §8 Safe separators & decomposition criterion (`main.tex:899-917`) | `fillClique`, `IsSafeSeparator`, `IsAlmostClique`, `IsRootedContractorOn`, `treewidth_fillClique_le_iff`, `treewidth_le_iff_of_isSafeSeparator` |
| §8 Theorem 1 Parts 1 & 2 (Bodlaender–Koster, `main.tex:918-931`) | `isSafeSeparator_of_almostClique_isMinimalSeparator`, `isSafeSeparator_of_rooted_complete_contractor` |
| §8 Safe-contractor extension `γ'` & treewidth identity (`main.tex:948-959`) | `safeContractorMap`, `safeContractorMap_spec`, `pawGraph_disproves_safe_contractor_equality` (disproof), `safeContractor_treewidth_eq_max`, `safeContractor_treewidth_eq_of_lt`, `safeContractor_treewidth_le_iff` (repairs) |
| §8 Safe-contractor PMC lifting (`main.tex:960-976`) | `safeContractor_liftPMCs` |
| §9 Proposition 2 (`main.tex:987-992`) | `pawGraph_disproves_prop_almost_clique_contraction`, `completeGraph_fin3_disproves_prop_almost_clique_contraction` (disproofs); `treewidth_contractEdge_eq_of_almostClique_isMinimalSeparator`, `treewidth_contractEdge_eq_of_almostClique_lt_treewidth`, `treewidth_le_max_contractEdge_of_almostClique` (repairs) |
| §9 Deficiency, directed deficiency & edge value (`main.tex:997-1010`) | `deficiency`, `deficiency_eq_zero_iff`, `directedDeficiency`, `directedDeficiency_eq_zero_iff`, `edgeValue`, `edgeValue_symm` |
| §10 Suppressed edges (`main.tex:1012-1036`) | `IsSuppressedEdge`, `suppressedContractor`, `isContractor_suppressedContractor`, `suppressedEdge_treewidth_le`, `suppressedEdge_contractPMCs` |
| Concrete joint-hypothesis witnesses | `cycle4Graph_witness`, `diamondGraph_almostClique_witness` |

## Formalization Notes

Three intermediate claims in `main.tex` (`arXiv:2307.01318v1`) require
a sharpened hypothesis or sharpened conclusion when stated literally; in each case, the paper's
main theorems and algorithms remain completely valid, and we provide both a compiling public
counterexample under standard Lean axioms and sharp repaired theorems covering all downstream
arguments.

1. **Inclusion-minimal separator inside `X ∩ Y` (`main.tex:703-708`, Section 4)**:
   The text asserts that for maximal cliques `X, Y ∈ Π(H)` of a chordal graph `H` whose
   intersection `X ∩ Y` is a separator of `H`, the inclusion-minimal minimal separator of `H`
   contained in `X ∩ Y` is unique. When `X` and `Y` share a separator containing two incomparable
   minimal separators that separate other cliques rather than separating `X` from `Y`, uniqueness
   fails: `Papers.arxiv_2307_01318.nonUniqueMinSepGraph_disproves_literal_uniqueness` constructs a
   connected 7-vertex chordal graph `nonUniqueMinSepGraph` with maximal cliques
   `X = {0, 1, 2, 3}`, `Y = {0, 1, 2, 4}`, `W₁ = {0, 1, 5}`, and `W₂ = {1, 2, 6}`, where both
   `{0, 1}` and `{1, 2}` are inclusion-minimal minimal separators contained in `X ∩ Y = {0, 1, 2}`.
   *Sharp repair*: Whenever a minimal separator `S ⊆ X ∩ Y` actually separates `X` from `Y` (i.e.,
   `B(S, X) ≠ B(S, Y)`), `S` is uniquely forced to equal `X ∩ Y`
   (`Papers.arxiv_2307_01318.eq_inter_of_fullComponentOfClique_ne`). Defining `W_H` via `X ∩ Y`
   (matching the paper's proof line `main.tex:730`, which uses `N_G(B(S, X_1)) = X_1 ∩ X_2`) and
   handling both `S' = S` and `S' ⊂ S` yields a direct unconditional proof of acyclicity
   (`Papers.arxiv_2307_01318.hpidEdge_acyclic`) and full HPID completeness
   (`Papers.arxiv_2307_01318.smallFeasibleGen_univ_iff`).

2. **Safe-contractor treewidth equality (`main.tex:956-959`, Section 8)**:
   Under the hypotheses of Theorem 1 (2) (`tw(G[C ∪ S] ∪ K(S)) ≤ lb ≤ tw(G)` and a complete
   contraction `γ` of `G[C ∪ S]` rooted on `S = N_G(C)`), the text writes `tw(G / γ') = tw(G)`
   for the extended contractor `γ'` satisfying `G / γ' = (G \ C) ∪ K(S)`. Because the lower-bound
   inequality allows equality `tw(G[C ∪ S] ∪ K(S)) = lb = tw(G)`, contracting `C` can strictly
   drop the treewidth when the treewidth of `G` is achieved inside `C ∪ S`:
   `Papers.arxiv_2307_01318.pawGraph_disproves_safe_contractor_equality` exhibits `C = {1}` and
   `S = {0, 2}` on the connected 4-vertex paw graph `pawGraph` (`tw(pawGraph) = 2`), where all
   hypotheses of Theorem 1 (2) hold with `lb = 2` yet `tw(pawGraph / γ') = 1`.
   *Sharp repairs*: Both Theorem 1 (2) itself
   (`Papers.arxiv_2307_01318.isSafeSeparator_of_rooted_complete_contractor`) and its recursive
   usage in RTW hold unconditionally via:
   - the exact identity `tw(G) = max tw(G / γ') tw(G[C ∪ S] ∪ K(S))`
     (`Papers.arxiv_2307_01318.safeContractor_treewidth_eq_max`),
   - strict equality `tw(G / γ') = tw(G)` whenever `tw(G[C ∪ S] ∪ K(S)) < tw(G)`
     (`Papers.arxiv_2307_01318.safeContractor_treewidth_eq_of_lt`), and
   - the exact decision equivalence `tw(G) ≤ k ↔ tw(G / γ') ≤ k` whenever
     `tw(G[C ∪ S] ∪ K(S)) ≤ k` (`Papers.arxiv_2307_01318.safeContractor_treewidth_le_iff`).
   In the companion PMC-lifting step (`main.tex:960-976`), we also make the standing hypothesis
   that `S` is a minimal separator explicit and combine both sides `Π₁ ∪ Π'₂` (correcting the
   typographical omission of `Π₁` in `main.tex:975`) in
   `Papers.arxiv_2307_01318.safeContractor_liftPMCs`.

3. **Almost-clique edge contraction (Proposition 2, `main.tex:987-992`, Section 9)**:
   The literal statement assumes only that `e = {u, v}` is an edge of `G` and `N_G(v) \ {u}` is a
   clique, concluding `tw(G / e) = tw(G)`. Without requiring that `N_G(v)` is a minimal separator
   of `G` (as needed to invoke Theorem 1 (1) per `main.tex:985`) or that `|N_G(v)| < tw(G)`, the
   conclusion fails both on complete graphs (`K_3`,
   `Papers.arxiv_2307_01318.completeGraph_fin3_disproves_prop_almost_clique_contraction`) and on
   connected non-complete graphs where `N_G(v)` is a non-minimal vertex separator (`pawGraph`,
   `Papers.arxiv_2307_01318.pawGraph_disproves_prop_almost_clique_contraction`, where
   `N(1) = {0, 2}` separates `1` from `3`, `N(1) \ {0} = {2}` is a clique, yet
   `tw(pawGraph / {0, 1}) = 1 < 2 = tw(pawGraph)`).
   *Sharp repairs*: We prove all three exact repaired forms:
   - adding `IsMinimalSeparator G (G.neighborSet v)` (the exact corollary of Theorem 1 (1)):
     `Papers.arxiv_2307_01318.treewidth_contractEdge_eq_of_almostClique_isMinimalSeparator`
     (with positive witness `Papers.arxiv_2307_01318.diamondGraph_almostClique_witness`),
   - adding `(G.neighborSet v).ncard < G.treewidth`:
     `Papers.arxiv_2307_01318.treewidth_contractEdge_eq_of_almostClique_lt_treewidth`, and
   - the unconditional sandwich `tw(G / s(u, v)) ≤ tw(G) ≤ max tw(G / s(u, v)) |N_G(v)|`:
     `Papers.arxiv_2307_01318.treewidth_le_max_contractEdge_of_almostClique`.

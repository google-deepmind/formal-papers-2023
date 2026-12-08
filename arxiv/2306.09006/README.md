# Functional Dependencies with Predicates: What Makes the $g_3$-error Easy to Compute?

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Functional Dependencies with Predicates: What Makes the $g_3$-error Easy to Compute?* (`arXiv:2306.09006`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Functional Dependencies with Predicates: What Makes the $g_3$-error Easy to Compute?*
- **Author(s)**: Simon Vilmin, Pierre Faure--Giovagnoli, Jean-Marc Petit, Vasile-Marian Scuturici
- **Copyright**: Copyright © 2023 Simon Vilmin, Pierre Faure--Giovagnoli, Jean-Marc Petit, Vasile-Marian Scuturici (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.09006 (`arXiv:2306.09006v1`); arXiv:2306.09006
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live inside `namespace Papers.arxiv_2306_09006` under `Papers/arxiv_2306_09006/`.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2306_09006/Defs.lean` | Predicate properties (`ref`, `tra`, `sym`, `asym`, partial/total orders), tuples, FDs with predicates (Def. 2), $g_3$-error (Defs. 1 & 3), counterexamples, conflict graphs, and independence-number equivalences. |
| `Papers/arxiv_2306_09006/Structural.lean` | Cograph proof for symmetric transitive predicates (Thm. 1 structural core), Example 4 induced $P_4$ witness for partial orders, comparability-graph proof for transitive LHS + total-order RHS (Prop. 1 structural core), and the Dilworth–König bipartite-matching independence-number identity. |
| `Papers/arxiv_2306_09006/Problem.lean` | Binary-encoded `EVPPInstance` (`encEVPPInstance`), predicate-class decision problems (`EVPP`, `EVPP_symTra`, `EVPP_symRef`, `EVPP_traRefAsym`, `EVPP_orderedFD`, `EVPP_lhsTraRhsTotal`, `EVPP_totalOrder`, `EVP_equality`), and `EVPP ∈ NP` (Appendix A). |
| `Papers/arxiv_2306_09006/Tractable.lean` | Polynomial-time algorithms (`∈ P`) for `EVPP_symTra` (Thm. 1), `EVP_equality` (Sec. 3), `EVPP_lhsTraRhsTotal` (Prop. 1), `EVPP_totalOrder` (Cor. 2), plus black-box fixed-scheme polynomial-time predicate versions. |
| `Papers/arxiv_2306_09006/HardnessSymRef.lean` | Polynomial-time reduction from `Clique` to `EVPP_symRef` (Thm. 2, Appendix A) and general `EVPP` `NP`-completeness. |
| `Papers/arxiv_2306_09006/HardnessPoset.lean` | Self-contained proof of Poljak's 2-subdivision lemma (`poljak1974note`), reduction to `EVPP_traRefAsym` (Thm. 3, Appendix B), and `NP`-completeness for ordered FDs (Cor. 1). |
| `Papers/arxiv_2306_09006/Witnesses.lean` | Concrete, non-degenerate ground witnesses confirming joint non-vacuity across every formalized predicate class. |

## Formalized Results

Every compiled definition, structural claim, example witness, theorem, proposition, and corollary in `main.tex` is formalized under standard Lean axioms:

| Source Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2306_09006.*`) |
| :--- | :--- |
| Definition 1 ($g_3$-error, classical FDs, `main.tex:358-365`) | `Satisfies`, `maxSatisfyingCard`, `g3Error`, `maxSatisfyingCard_classical_eq_indepNum` |
| Section 3 (`EVP` in `P` / cograph conflict graph, `main.tex:416`) | `isCograph_classicalConflictGraph`, `EVP_equality_mem_P` |
| Definition 2 (FDs with predicates, `main.tex:450-457`) | `Tuple`, `FunctionalDep`, `SatisfiesWithPreds`, `satisfiesWithPreds_iff` |
| Definition 3 ($g_3$-error with predicates, `main.tex:463-470`) | `g3ErrorWithPreds`, `g3ErrorWithPredsReal`, `g3ErrorWithPreds_le_iff`, `maxSatisfyingCard_eq_indepNum_undirectedConflictGraph` |
| Section 4 (`EVPP` problem & `NP`-completeness, `main.tex:475-477, 522`) | `EVPPInstance`, `EVPP`, `EVPP_mem_NP`, `EVPP_npComplete` |
| Section 5 (Predicate properties & `sym + asym → tra`, `main.tex:540-548`) | `PredRefl`, `PredTrans`, `PredSymm`, `PredAntisymm`, `PredPartialOrder`, `PredTotalOrder`, `predTrans_of_symm_antisymm` |
| Theorem 1 (`thm:vpp-ref`, `main.tex:557-601`) | `isCograph_prunedConflictGraph`, `EVPP_symTra_mem_P`, `EVPPFixedScheme_symTra_mem_P` |
| Theorem 2 (`thm:vpp-tra`, `main.tex:619-622`, App. A `main.tex:913-1035`) | `cliqueToEVPP`, `cliqueToEVPP_mem_iff`, `EVPP_symRef_npComplete` |
| Examples 3–4 (Partial-order conflict graph with induced $P_4$, `main.tex:637-681`) | `example3Preds`, `example3Preds_partialOrder`, `exists_partialOrder_conflictGraph_not_isCograph` |
| Poljak (1974) 2-subdivision lemma (App. B `main.tex:1045-1062`) | `twoSubdivision`, `poljak_twoSubdivision_mem_iff`, `TwoSubdivisionMIS_npHard` |
| Theorem 3 (`thm:vpp-sym`, `main.tex:688-691`, App. B `main.tex:1037-1213`) | `posetPairPred`, `indepSetToPosetEVPP`, `indepSetToPosetEVPP_mem_iff`, `EVPP_traRefAsym_npComplete` |
| Corollary 1 (`cor:ods`, ordered FDs, `main.tex:754-756`) | `EVPP_orderedFD`, `EVPP_orderedFD_npComplete` |
| Proposition 1 (`prop:total-order`, `main.tex:777-834`) | `isComparabilityGraph_undirectedConflictGraph`, `indepNum_strictOrderGraph_eq_sub_maxMatching`, `EVPP_lhsTraRhsTotal_mem_P`, `EVPPFixedSchemeFD_lhsTraRhsTotal_mem_P` |
| Corollary 2 (`cor:total-order`, `main.tex:839-842`) | `EVPP_totalOrder_mem_P`, `EVPPFixedScheme_totalOrder_mem_P` |

## Upstream Dependencies Reused

* **PaperLib**: `PaperLib.Combinatorics.StructuralDecomposition.Cograph` (`SimpleGraph.IsCograph`, `SimpleGraph.isCograph_iff_forall_four`).
* **CSLib**: `Cslib.Algorithms.Lean.MaxFlow.BipartiteMatching` (`exists_maxMatching_eq_minVertexCover`, `IsMatching`, `IsMaxMatching`, `IsVertexCover`).
* **cslib-frontier**: `Cslib.Complexity.{P, NP, NPHard, NPComplete, PolyTimeReducible, mem_NP_of_subsetWitness}`, `Cslib.Complexity.{Graph, Clique, Clique_npHard, IndependentSet, IndependentSet_npHard}`, `Cslib.Complexity.BipartitePerfectMatching.{maximumMatching, computableInPolyTime_maximumMatching, isMaxMatching_maximumMatching}`, and multi-tape polynomial-time encoding/arithmetic libraries (`enc_structure`, `encRat`, `ComputableInPolyTime.*`).

## Build & Verification

```bash
lake build
lake exe module-system Papers.arxiv_2306_09006
lake exe axioms --module Papers.arxiv_2306_09006
lake exe runLinter --no-build
```

# A PBPO+ Graph Rewriting Tutorial (`arXiv:2301.12912`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of *A PBPO+ Graph Rewriting Tutorial* by Roy Overbeek and Jörg Endrullis (`arXiv:2301.12912`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A PBPO+ Graph Rewriting Tutorial*
- **Author(s)**: Roy Overbeek, Jörg Endrullis
- **Copyright**: Copyright © 2023 Roy Overbeek, Jörg Endrullis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12912 (`arXiv:2301.12912v2`); DOI: https://doi.org/10.4204/EPTCS.377.3
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live inside `namespace Papers.arxiv_2301_12912` under `Papers/arxiv_2301_12912/`. The formalization covers all definitions (Definitions 1–17), theorems (Proposition 4.1, Lemma 5.1), footnotes, caveats, comparison observations, exercises (Exercises 1–3), and worked examples (Examples 1–9) from the tutorial:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2301_12912/CategoryRewriting.lean` | Abstract categorical formalisms (`ToyPO`, pushout complements, `DPO`, `ToyPB`, `PBPO+`, strong matches, `DPU`), Proposition 4.1, Footnotes 1–2, determinism up to isomorphism, terminal-unit pullback and strict-initial `DPU` laws. |
| `Papers/arxiv_2301_12912/Graphs.lean` | Category `DirGraph` of unlabeled directed multigraphs, explicit fibered-product pullbacks (Remark 2) and gluing pushouts, strict initiality, Section 3 pushout-complement caveats, and Exercise 3 preimage pullbacks. |
| `Papers/arxiv_2301_12912/LabeledGraphs.lean` | Complete lattices as categories (Definition 12) and the category `LabeledGraph L` ($\mathbf{Graph}^{(\mathscr{L},\le)}$, Definition 14) with componentwise pullbacks, pushouts, and strong-match characterization. |
| `Papers/arxiv_2301_12912/BDDLattice.lean` | BDD complete lattice `BDDLabel X` (Definition 13), Example 8 lattice rewriting, directed walks, `IsBDD`, `IsReducedBDD` (Definition 15), acyclicity, finiteness, and depth induction. |
| `Papers/arxiv_2301_12912/BDDRules.lean` | `PBPO+` reduction rules `leafRule` (`LEAF_b`) and `elimVacuousRule` (`elim-vacuous`) of Definition 16 with exact characterization and applicability theorems. |
| `Papers/arxiv_2301_12912/BDDMergeIso.lean` | `PBPO+` reduction schema `mergeIsoRule` (`MERGE-ISO_x`) and the combined BDD reduction relation `bddRawStep` (Definition 16). |
| `Papers/arxiv_2301_12912/BDDReduction.lean` | Vertex-count decrease (`bddRawStep_card_succ`), BDD invariance, normal-form equivalence, termination, strong normalization, and full proof of Lemma 5.1 via `Cslib` termination predicates. |
| `Papers/arxiv_2301_12912/DoublePullback.lean` | Category `SimpleDirGraph` (over Mathlib `Digraph`), Section 3 Caveat 2 simple-graph pushout-complement non-uniqueness, Section 6 `Set` 3-to-2 `DPU` step, Bauderon's VR-rules and Observation 1 nondeterminism vs. `PBPO+` determinism, and Bauderon–Jacquet `[4]` remarks. |
| `Papers/arxiv_2301_12912/Examples.lean` | Worked unlabeled graph examples and exercises: Examples 1–7, Exercises 1–2, and concrete joint non-vacuity witness for Proposition 4.1. |
| `Papers/arxiv_2301_12912/BDDExamples.lean` | Section 5 opening `p ∧ q` BDD reduction (`bddAndTree` to `bddAndReduced`) and Example 9 bottom-up reduction exercising all three Definition 16 rule schemas (`LEAF_false`, `LEAF_true`, `MERGE-ISO_q`, `elim-vacuous`) and Lemma 5.1. |

## Paper-to-Lean Correspondence

| Paper item (`paper.md`) | Lean declaration(s) in `Papers.arxiv_2301_12912` |
| :--- | :--- |
| Sec. 1 Preliminaries: directed multigraphs & homomorphisms | `DirGraph`, `DirGraph.Hom`, `DirGraph.mono_iff_injective`, `DirGraph.isIso_iff_bijective` |
| Definition 1 (`ToyPO` Rule) | `ToyPORule` |
| Example 1 | `ex1L`, `ex1R`, `ex1Rule` |
| Definition 2 (`ToyPO` Match) | `ToyPOMatch` |
| Example 2 | `ex2G`, `ex2Match`, `ex2NonMatch`, `example_2_matches`, `ex2H` |
| Definition 3 (Pushout) | `isPushout_iff_universal`, `DirGraph.poObj`, `DirGraph.isPushout_iff` |
| Exercise 1 | `exercise_1_pushout`, `ex1H'`, `ex1H''`, `exercise_1_H'_fails`, `exercise_1_H''_fails` |
| Definition 4 (`ToyPO` Rewrite Step) | `ToyPOStep`, `toyPOStep_unique_iso`, `toyPOStep_exists` |
| Sec. 3 Pushout Complement & Example 3 | `IsPushoutComplement`, `example_3_pushoutComplement` |
| Sec. 3 Caveat 1 (Dangling edges / gluing condition) | `dangling_edge_no_pushoutComplement` |
| Sec. 3 Caveat 2 (Non-uniqueness in `DirGraph`; uniqueness for monic rules; failure in `SimpleGraph`) | `non_unique_pushoutComplement_dirGraph`, `unique_pushoutComplement_dirGraph_of_mono`, `non_unique_pushoutComplement_simpleDirGraph_mono` |
| Definition 5 (`DPO` Rewriting) | `DPORule`, `DPOStep` |
| Definition 6 (`ToyPB` Rule) | `ToyPBRule` |
| Examples 4 & 5 | `ex4Rule`, `example_4_toyPBStep`, `ex5Rule`, `example_5_toyPBStep` |
| Definition 7 (Pullback) & Remark 2 (Fibered Product) | `isPullback_iff_universal`, `DirGraph.pbObj`, `DirGraph.isPullback_iff` |
| Exercise 2 | `exercise_2_empty_not_pullback`, `exercise_2_dup_not_pullback` |
| Definition 8 (`ToyPB` Rewrite Step) | `ToyPBStep`, `toyPBStep_unique_iso`, `toyPBStep_exists` |
| Exercise 3 (Computing Preimages) | `DirGraph.preimageSubgraph`, `DirGraph.exercise_3_preimage_iso` |
| Definition 9 (`PBPO+` Rewrite Rule) | `PBPORule` |
| Definition 10 (Strong Match) & Footnote 1 | `IsStrongMatch`, `IsStrongMatch.mono_match` |
| Example 6 | `example_6_strong_vs_weak` |
| Definition 11 (`PBPO+` Rewrite Step) & Footnote 2 | `PBPOStep`, `existsUnique_u_of_strongMatch`, `isPullback_topLeft_of_strongMatch`, `pbpoStep_unique_iso`, `pbpoStep_exists` |
| **Proposition 4.1** | `proposition_4_1` (witnessed by `example_7_pbpoStep`) |
| Example 7 (Figure 5) | `ex7Rule`, `ex7GL`, `ex7GK`, `ex7GR`, `example_7_pbpoStep` |
| Sec. 5 Opening `p ∧ q` BDD Example | `bddAndTree`, `bddAndReduced`, `bddAndTree_isBDD`, `bddAndReduced_isReducedBDD`, `section_5_and_bdd_reduction` |
| Definition 12 (Complete Lattice as Category) | `completeLattice_isPullback_inf`, `completeLattice_isPushout_sup`, `completeLattice_pbpoStep_iff` |
| Definition 13 (BDD Lattice) | `BDDLabel`, `BDDLabel.instCompleteLattice` |
| Example 8 (Rewriting in `(L_BDD, ≤)`) | `example_8_replace_var`, `example_8_identity` |
| Definition 14 (`Graph^(L, ≤)`) | `LabeledGraph`, `LabeledGraph.Hom`, `LabeledGraph.isPullback_iff`, `LabeledGraph.isPushout_iff`, `LabeledGraph.isStrongMatch_iff_elements` |
| Definition 15 (Binary Decision Diagram & Reduced BDD) | `IsBDD`, `LabeledGraph.rootedSubgraph`, `HasIsoSubgraph`, `IsReducedBDD` |
| Definition 16 (BDD Reduction Rules with `PBPO+`) | `leafRule`, `elimVacuousRule`, `mergeIsoRule`, `bddRules`, `bddRawStep` |
| Example 9 (Bottom-Up BDD Reduction) | `ex9D0`, `ex9Reduced`, `ex9D0_isBDD`, `ex9Reduced_isReducedBDD`, `example_9_bdd_reduction` |
| **Lemma 5.1** (Correctness of BDD Reduction) | `bddRawStep_card_succ`, `bddRawStep_preserves_isBDD`, `lemma_5_1_normal_iff_isReducedBDD`, `lemma_5_1_termination`, `lemma_5_1_sn`, `lemma_5_1` |
| Definition 17 (Double Pullback Rewriting) | `DPURule`, `IsPullbackComplement`, `DPUStep` |
| Sec. 6 Terminal unit law & `Set` 3-to-2 example | `isPullback_terminal_unit`, `dpu_set_three_to_two` |
| Sec. 6 Bauderon `[3]` `SimpleGraph`, alphabet, VR-rules, occurrences, Observation 1 vs. `PBPO+` | `SimpleDirGraph`, `bauderonAlphabet`, `IsVRRule`, `IsBauderonOccurrence`, `bauderonAddLoopRule`, `bauderon_dpu_nondeterministic`, `pbpoAddLoopRule`, `pbpo_add_loop_deterministic` |
| Sec. 6 Bauderon & Jacquet `[4]` slice & strict-initial remarks | `simpleDirGraph_over_terminal_equiv`, `dpuStep_strictInitial_self`, `dpuStep_simpleDirGraph_initial_self` |

## Upstream Libraries Used

- **`Cslib`**: `Cslib.Foundations.Relation.Termination` (`Relation.Terminating`, `Relation.SN`, `Relation.SN.normalizable`, `Relation.Normal`, `Relation.ReflTransGen`) for Lemma 5.1 termination, strong normalization, and normal-form normalization.
- **`Mathlib`**: `Mathlib.Combinatorics.Digraph.Basic` (`Digraph`) as the underlying relation carrier for `SimpleDirGraph`; `Mathlib.CategoryTheory.Comma.Over.Basic` (`Over`, `Over.equivalenceOfIsTerminal`) for `SimpleDirGraph / 1 ≌ SimpleDirGraph`; `Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Basic`, `StrictInitial`, `Types.Pullbacks`, `Types.Pushouts`, and `Mathlib.CategoryTheory.Category.Preorder` for universal pushouts, pullbacks, and complete-lattice categories.

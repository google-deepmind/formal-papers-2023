# Search-Space Pruning with Int-Splits for Faster QBF Solving (`arXiv:2304.08308`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, semantic properties, divide-and-conquer
pruning bounds, efficiency reordering theorems, offline unit-clause splitting, bottom-up tree
merging, and comment-based `(Q)DIMACS` syntax extension from Heisinger, Shaik, Seidl, and
van de Pol (`arXiv:2304.08308`, SAT 2023). Every result is proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Search-Space Pruning with Int-Splits for Faster QBF Solving*
- **Author(s)**: Maximilian Heisinger, Irfansha Shaik, Martina Seidl, Jaco van de Pol
- **Copyright**: Copyright © 2023 Maximilian Heisinger, Irfansha Shaik, Martina Seidl, and Jaco van de Pol
- **Source**: https://arxiv.org/abs/2304.08308 (`arXiv:2304.08308v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Upstream Carriers

All formal mathematical definitions, assumptions, worked examples, algorithmic soundness
properties, and the Appendix A `(Q)DIMACS` extension in `main.tex`
are formalized inside `namespace Papers.arxiv_2304_08308`. Empirical CPU/wall-clock benchmark
measurements on cluster hardware (Section 6, `main.tex:675-805`) are experimental data rather
than mathematical claims and are outside formalization scope.

Canonical upstream carriers reused directly from `CslibFrontier`:

- `Cslib.Logic.PL.Literal`, `Clause`, `CNF`, `CNF.eval`, `CNF.vars`
  (`CslibFrontier.Logics.Propositional.CNF`)
- `Cslib.Logic.PL.CNF.restrict`, `CNF.restrictList`, `CNF.applyAssignList`
  (`CslibFrontier.Logics.Propositional.CNF.Restrict`)
- `Cslib.Logic.PL.QBF`, `QBF.eval`, `QBF.exs`, `QBF.alls`, `QBF.ofCNF`, `QBF.Closed`,
  `QBF.updates` (`CslibFrontier.Logics.Propositional.QBF`, `.Assignment`, `.Blocks`)
- `Cslib.BitString`, `Cslib.BitString.card`, `Cslib.BitString.binaryValue`
  (`CslibFrontier.Foundations.Data.BitString.Basic`, `.List.Binary`)
- `Cslib.Logic.PL.CNF.ofDIMACS`, `CNF.toDIMACS`, `Dimacs.readLines`, `Dimacs.words`
  (`CslibFrontier.Logics.Propositional.CNF.Dimacs`)

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_08308/Defs.lean` | `Quantifier`, `PCNF`, `PCNF.eval`, `IntSplitConstraint`, `AnnotatedQuantifier`, `IntSplitQBF`, `IntSplitQBF.eval`, `CorrectIntSplits`, `IsAccountedExpansion`, `IsUnaccountedExpansion`, `AnnotatedQuantifier.efficiency` |
| `Papers/arxiv_2304_08308/Semantics.lean` | Big-endian sum identity, `msbEquivFin`, exact AE/UE counts (`AnnotatedQuantifier.aeCount_lt`, `AnnotatedQuantifier.aeCount_gt`, `AnnotatedQuantifier.aeCount_eqSet`), bridges to `Cslib.Logic.PL.QBF`, Assumption 1 monotonicity/criteria/counterexamples, Sections 2–3 examples & Figure 1 |
| `Papers/arxiv_2304_08308/DivideAndConquer.lean` | `prefixWidth`, `conventionalSubproblems`, `intSplitSubproblems`, `takeByDepth`/`dropByDepth`, same-quantifier permutation invariance, `sortByEfficiency`, pruning-ratio monotonicity & equal-width optimality of `η`, Section 4.2 examples |
| `Papers/arxiv_2304_08308/SplittingAndMerging.lean` | `MultiConstraint`, implicit bit-width `Nat.clog 2 v`, unit-clause existential rewrite soundness and necessity, `offlineSplit`, `mergeLayer`/`mergeTree`, end-to-end soundness `offlineSplit_merge_sound` and `offlineSplit_merge_sound_of_correct` |
| `Papers/arxiv_2304_08308/ExtendedDimacs.lean` | Appendix A `(Q)DIMACS` AST (`DimacsIntSplit`, `DimacsSplitDirective`, `DimacsPreambleLine`, `ExtQDimacs`), `toExtDimacs`, backward compatibility `ofDIMACS_toExtDimacs_eq`, joint non-vacuity witness `nonvacuity_end_to_end_intSplit` |
| `Papers/arxiv_2304_08308/` | Top-level re-export module |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2304_08308.*`) |
| :--- | :--- |
| Section 2 PCNF syntax & semantics (`main.tex:208-245`) | `PCNF`, `PCNF.Closed`, `PCNF.eval`, `PCNF.eval_eq_one_iff_toQBF` |
| Section 2 worked example `φ₁`, `φ₂` (`main.tex:246-251`) | `exampleSec2Phi1`, `exampleSec2Phi2`, `exampleSec2Phi1_eval`, `exampleSec2Phi2_eval` |
| Section 3 integer value `⟨(t₁,…,tₙ)⟩` & `⟨(1,0)⟩ = 2` (`main.tex:274-279`) | `Cslib.BitString.binaryValue`, `binaryValue_ofFn_eq_sum`, `msbEquivFin`, `example_bitvec_val_10` |
| Definition: Syntax of QBFs with Int-Splits (`main.tex:281-292`) | `IntSplitConstraint`, `AnnotatedQuantifier`, `IntSplitQBF`, `IntSplitQBF.WellFormed`, `IntSplitQBF.ofPCNF`, `exampleSec3Prefix_counts` |
| Definition: Semantics of QBFs with Int-Splits (`main.tex:306-334`) | `IntSplitQBF.evalPrefix`, `IntSplitQBF.eval`, `IntSplitQBF.evalPrefix_cons_ex_eq_one_iff`, `IntSplitQBF.evalPrefix_cons_all_eq_one_iff`, `IntSplitQBF.eval_ofPCNF`, `IntSplitQBF.eval_stripConstraints_eq_one_iff_toQBF` |
| Assumption 1: Correctness of Int-Splits (`main.tex:343-350`) | `IntSplitQBF.CorrectIntSplits`, `IntSplitQBF.eval_eq_one_iff_toQBF_of_correct`, `IntSplitQBF.correctIntSplits_of_unaccounted_irrelevant`, `IntSplitQBF.exists_incorrect_ex_intSplit`, `IntSplitQBF.exists_incorrect_all_intSplit` |
| Definition: Accounted / Unaccounted Expansion & Fig. 1 (`main.tex:362-380, 403-469`) | `IntSplitQBF.IsAccountedExpansion`, `IntSplitQBF.IsUnaccountedExpansion`, `AnnotatedQuantifier.aeCount`, `AnnotatedQuantifier.ueCount`, `AnnotatedQuantifier.aeCount_add_ueCount`, `AnnotatedQuantifier.aeCount_top`, `AnnotatedQuantifier.aeCount_lt`, `AnnotatedQuantifier.aeCount_gt`, `AnnotatedQuantifier.aeCount_eqSet`, `exampleFig1_counts` |
| Section 4.2 D&C sub-problem count, Footnote 1 & Example (`main.tex:518-542`) | `prefixWidth`, `conventionalSubproblems`, `intSplitSubproblems`, `intSplitSubproblems_le_conventional`, `intSplitSubproblems_lt_conventional_of_exists_ue`, `takeByDepth`, `takeByDepth_maximality`, `intSplitSubproblems_takeByDepth_le`, `exampleSec4_three_five_bit_lt19` |
| Section 4.2 reordering same-quantifier blocks (`main.tex:545-550, 592-595`) | `IntSplitQBF.evalPrefix_swap_same_quantifier`, `IntSplitQBF.evalPrefix_perm_same_quantifier`, `groupByQuantifier`, `sortBlockByEfficiency`, `IntSplitQBF.sortByEfficiency`, `IntSplitQBF.eval_sortByEfficiency`, `IntSplitQBF.correctIntSplits_sortByEfficiency` |
| Definition: Int-Split Efficiency `η = u / s` (`main.tex:562-574`) | `AnnotatedQuantifier.efficiency`, `AnnotatedQuantifier.efficiency_top`, `AnnotatedQuantifier.efficiency_example_lt3`, `AnnotatedQuantifier.efficiency_eq_two_pow_div_sub_one`, `AnnotatedQuantifier.efficiency_le_iff_pruning_ratio_le`, `intSplitSubproblems_take_sorted_le_of_eq_width` |
| Section 5.1 multi-constraints & implicit width `⌈log₂ s⌉` (`main.tex:619-626`) | `MultiConstraint`, `MultiConstraint.sat_toEqSet_iff`, `implicit_bitwidth_clog` |
| Section 5.2 unit-clause existential rewrite & offline splitting (`main.tex:595-602, 628-643`) | `assumptionClauses`, `evalPrefix_unitClause_ex_eq_restrict`, `evalPrefix_unitClause_all_eq_zero`, `evalPrefix_unitClause_prefix_eq_restrict`, `offlineSplit`, `offlineSplit_length` |
| Section 5.3 bottom-up tree merging (`main.tex:644-673`) | `mergeLayer`, `mergeTree`, `length_mergeTree`, `mergeTree_time_mem_leaves`, `offlineSplit_merge_sound`, `offlineSplit_merge_sound_of_correct` |
| Section 5.1 & Appendix A `(Q)DIMACS` extension (`main.tex:604-627, 843-902`) | `DimacsIntSplit`, `DimacsSplitDirective`, `DimacsPreambleLine`, `ExtQDimacs`, `toExtDimacs`, `ofDIMACS_toExtDimacs_eq` |

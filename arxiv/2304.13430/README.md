# The Logic of Logic Programming (`arXiv:2304.13430`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marc Denecker and David S. Warren, *"The Logic of Logic Programming"* (`arXiv:2304.13430`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *The Logic of Logic Programming*
- **Author(s)**: Marc Denecker, David S. Warren
- **Copyright**: Copyright © 2023 Marc Denecker, David S. Warren (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.13430 (`arXiv:2304.13430v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization develops the declarative logic $\mathcal{L}_D$ of positive logic programming over arbitrary first-order structures (`Mathlib.ModelTheory`), proving every compiled definition, theorem, example, and footnote in `arXiv:2304.13430`:

- **Section 2 (`Defs.lean`, `Semantics.lean`, `Reachability.lean`)**: First-order structures, subvocabularies, isomorphism relative to a vocabulary ($\cong_\Sigma$), Herbrand universes $HU(CF)$ and the Herbrand Axiom $H(CF)$ (including its algebraic characterization via bijectivity of ground-term evaluation), formal definitions $D$, dependency graphs and inductive definitions, minimal-model satisfaction $\models_D$, Clark completion entailment, the constructive $\omega$-step induction process and its equivalence to the Knaster–Tarski least fixed point, isomorphism invariance (Theorem 2.1), existence and uniqueness of defined-predicate expansions (Theorem 2.2), and the full compactness proof that graph reachability is not first-order expressible (Footnote `foot-reach`).
- **Section 3 (`Programs.lean`, `Examples.lean`)**: Full logic programs $\Pi = \{H(CF), D\}$, subvocabulary syntax restriction, construction and minimality of the Least Herbrand Model $LHM^{CF}(\Pi)$ (van Emden–Kowalski), characterization of models of $\Pi$ as precisely the structures $\Sigma$-isomorphic to $LHM^{CF}(\Pi)$ (Theorem 3.1), unconstrained extra symbols, and full formalizations of the `member` and `family` programs.
- **Section 4 (`Modularization.lean`, `Examples.lean`, `InductiveExamples.lean`)**: Partitions of a formal definition into component subdefinitions $D_0, \dots, D_{n-1}$, module-level acyclicity (`AcyclicModDep`) and cross-module predicate dependency acyclicity (`AcyclicCrossModulePredDep`), the three-way modularization equivalence (Theorem 4.1) for both arbitrary module-acyclic partitions and finite-predicate partitions, and sharpness counterexamples showing necessity of acyclicity and finiteness.
- **Section 5 (`Programs.lean`, `Examples.lean`)**: Semantic entailment of classical negations $\neg A$ for ground atoms false in $LHM^{CF}(\Pi)$ (and concretely $\neg\mathrm{member}(0, [1,2,3])$ in every model of the `member` program).

## Module Structure

All declarations live in `namespace Papers.arxiv_2304_13430` under `Papers/arxiv_2304_13430/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_13430/Defs.lean` | Definitions 2.1–2.7, `SubVocab`, `FunVocab`, `SatisfiesHerbrandAxiom`, `FormalDef`, `IsInductive`, `SatisfiesFO`, `SatisfiesDef`, `SatisfiesClarkCompletion`, FO formula bridge |
| `Papers/arxiv_2304_13430/Semantics.lean` | Theorem 2.1 (`iso_satisfiesDef_iff`), `immediateConsequence`, Knaster–Tarski `leastDefInterp`, constructive $\omega$-iteration `iterDefInterp`, Clark completion entailment, Theorem 2.2 (`existsUnique_expansion_satisfiesDef`) |
| `Papers/arxiv_2304_13430/Programs.lean` | Subvocabulary restriction (`FormalDef.restrict`), `LogicProgram`, `lhm`, Theorem 3.1 (`satisfies_program_iff_iso_lhm`), unconstrained extra symbols, Section 5 classical negation entailment (`groundAtom_false_in_all_models_of_not_lhm`) |
| `Papers/arxiv_2304_13430/Modularization.lean` | `DefPartition`, `ModDepEdge`, `AcyclicModDep`, `AcyclicCrossModulePredDep`, general and finite-predicate definition modularization, Theorem 4.1 (`program_modularization_tfae`, `program_modularization_tfae_of_finite_defPreds`) |
| `Papers/arxiv_2304_13430/Reachability.lean` | Graph reachability `D_R`, Example 2.1 (`reachExampleModel_satisfiesDef`), Footnote `foot-completion` counterexample (`reachClarkModel`), Footnote `foot-reach` compactness proof (`reachDef_not_fo_expressible`, `reachability_not_fo_expressible`) |
| `Papers/arxiv_2304_13430/Examples.lean` | `sibling` (`D_s`), `child_of`, `family` (Example `ex-family`, joint non-degenerate witnesses for Theorems 3.1 & 4.1), and `member` (Example `ex-member`, Horn countermodels, exact `LHM`, Section 5 `¬ member(0, [1, 2, 3])`) |
| `Papers/arxiv_2304_13430/InductiveExamples.lean` | `Listproduct` `D_L` & non-Herbrand structure `M_×` (Example 2.2), simultaneous induction `even`/`odd` on `ℕ`, and Section 4 modularization sharpness counterexamples |

## Correspondence with Source Paper (`main.tex`)

All references below point to the compiled text of `main.tex` (excluding `\ignore{...}` blocks and `%`-commented passages).

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2304_13430` |
| :--- | :--- |
| Definition 2.1 (L109–110): first-order structure | `FirstOrder.Language.Structure` with `[Nonempty M]` |
| Definition 2.2 (L111–114): $HU(\Sigma)$, Herbrand structure, no-constants remark | `HerbrandUniverse`, `IsHerbrandStructure`, `herbrandStructure`, `nonempty_herbrandUniverse_iff` |
| Definition 2.3 (L119–120): $\cong_\Sigma$ and $\cong$ | `SubVocab`, `SubVocab.IsoOn`, `SubVocab.isoOn_iff_exists_equiv` |
| Definition 2.4 (`\label{def-H}`, L140–145): Herbrand Axiom $H(CF)$, inconsistency without constants, UNA + DCA, isomorphism invariance | `FunVocab`, `FunVocab.SatisfiesHerbrandAxiom`, `FunVocab.satisfiesHerbrandAxiom_iff_bijective_eval`, `FunVocab.not_satisfiesHerbrandAxiom_of_no_constants`, `FunVocab.satisfiesHerbrandAxiom_iso_iff` |
| Non-Herbrand structure $M_\times \models_D H(CF)$ (L149) | `mTimesStructure`, `mTimes_satisfiesHerbrandAxiom_and_not_iso_herbrand` |
| Example definitions (`exdef` 1–2, L163–175, 197–216): `sibling` $D_s$, reachability $D_R$, `Listproduct` $D_L$, simultaneous `even`/`odd` | `siblingDef`, `siblingDef_not_isInductive`, `satisfiesDef_siblingDef_iff`; `reachDef`, `reachDef_isInductive`, `satisfiesDef_reachDef_iff`; `listProdDef`; `evenOddDef`, `evenOddDef_isInductive`, `natEvenOddStructure_satisfies_program` |
| Definition 2.5 (L185–189): formal definition $D$, $\mathrm{Def}(D)$, $\mathrm{Param}(D)$ | `RelAtom`, `BodyAtom`, `DefRule`, `FormalDef`, `FormalDef.defPreds`, `FormalDef.paramFuns`, `FormalDef.paramRels`, `FormalDef.paramVocab`, `DefRule.holds_iff_forall_realize_toFormula` |
| Definition 2.6 (L192–194): dependency graph and inductive definition | `FormalDef.DepEdge`, `FormalDef.IsInductive` |
| Definition 2.7 (`\label{def-sat}`, L227–229): $M \models_D D$ | `FormalDef.SatisfiesFO`, `FormalDef.SatisfiesDef` |
| Constructive induction process equivalence (L179, 234) | `FormalDef.immediateConsequence`, `FormalDef.leastDefInterp`, `FormalDef.iterDefInterp`, `FormalDef.leastDefInterp_eq_iSup_iter`, `FormalDef.satisfiesDef_iff_eq_leastDefInterp` |
| Example 2.1 (L237–240): $D_R$ has no Herbrand structures; $R^M = G^{M,+}$; 3-element model | `reachDef_no_herbrand_structures`, `satisfiesDef_reachDef_iff`, `ThreeNode`, `reachExampleModel`, `reachExampleModel_satisfiesDef` |
| Footnote `\label{foot-reach}` (L241): reachability not FO-expressible (compactness proof) | `reachDef_not_fo_expressible`, `reachability_not_fo_expressible` |
| Footnote `\label{foot-completion}` (L241): Clark completion entailed by $\models_D$, counterexample on $D_R$ | `FormalDef.SatisfiesClarkCompletion`, `FormalDef.SatisfiesDef.satisfiesClarkCompletion`, `reachClarkModel`, `reachClarkModel_satisfiesClarkCompletion`, `reachClarkModel_not_satisfiesDef` |
| Example 2.2 (L251–255): `Listproduct` $D_L$ on $M_\times$, pairs `([],1)`, `([2],2)`, `([3,2],6)`, `([5,3,2],30)` | `mTimesExpanded`, `mTimesExpanded_satisfiesDef_and_H`, `listProd_example_derivations` |
| **Theorem 2.1** (`\label{theo-iso}`, L258–259): isomorphism invariance of $\models_D$ | `FormalDef.iso_satisfiesDef_iff`, `FormalDef.equiv_satisfiesDef_iff` |
| **Theorem 2.2** (`\label{theo-unicity}`, L261–262): unique expansion for defined symbols | `FormalDef.existsUnique_expansion_satisfiesDef`, `FormalDef.existsUnique_ambient_expansion_satisfiesDef` |
| Section 3 logic program & $LHM^{CF}(\Pi)$ (L271–276) | `LogicProgram`, `LogicProgram.progVocab`, `LogicProgram.lhm`, `LogicProgram.lhm_isHerbrandStructure`, `LogicProgram.lhm_satisfiesDef`, `LogicProgram.lhm_isLeast_herbrandModel` |
| **Theorem 3.1** (L277–282): $M \models_D D \land H(CF) \iff M \cong_\Sigma LHM^{CF}(\Pi)$ and unconstrained extra symbols | `LogicProgram.satisfies_program_iff_iso_lhm`, `LogicProgram.satisfies_program_iff_of_agreesOn_progVocab` |
| Example `\label{ex-member}` & Section 1/2/5 `member` (L69–78, 136, 284–285, 355–368) | `memberProg`, `memberCFNoConsts_inconsistent`, `memberAllTrueModel_satisfiesFO_and_erroneous`, `memberCollapseModel_satisfiesFO_and_not_H`, `member_lhm_iff`, `member_zero_oneTwoThree_false_in_all_models`, `member_other_predicate_unconstrained` |
| Example `\label{ex-family}` & Section 4 `family` decomposition (L288–298, 323) | `familyProg`, `childOfDef`, `satisfiesDef_childOfDef_iff`, `familyPartition`, `familyPartition_acyclicModDep`, `familyModel`, `familyModel_modularization_witness` |
| **Theorem 4.1** (L325–336): three-way equivalence for modularized logic programs | `DefPartition`, `DefPartition.satisfiesDef_iff_forall_modules_of_acyclicModDep`, `DefPartition.satisfiesDef_iff_forall_modules_of_finite_defPreds`, `LogicProgram.program_modularization_tfae`, `LogicProgram.program_modularization_tfae_of_finite_defPreds` |
| Section 4 sharpness of modularization conditions (L325–326) | `mutualCycle_modularization_fails`, `infChain_crossModulePredAcyclic_not_sufficient` |
| Section 5 classical negation entailment (L367) | `LogicProgram.groundAtom_iff_lhm`, `LogicProgram.groundAtom_false_in_all_models_of_not_lhm`, `LogicProgram.groundAtom_true_in_all_models_of_lhm` |

## Upstream Mathlib Foundations Used

- `Mathlib.ModelTheory.{Basic, Syntax, Semantics, LanguageMap, Satisfiability}`: canonical first-order languages `FirstOrder.Language`, structures `L.Structure`, terms `L.Term`, formulas `L.Formula`, `LHom`, `Equiv`, and the first-order compactness theorem (`Theory.isSatisfiable_iff_isFinitelySatisfiable`).
- `Mathlib.Order.FixedPoints`: `OrderHom.lfp` (Knaster–Tarski least fixed point) for the immediate consequence operator $T_D$.
- `Mathlib.Logic.Relation`: `Relation.TransGen` and `Relation.ReflTransGen` for dependency graphs and transitive closure (reachability).
- `Mathlib.Data.List.TFAE`: `List.TFAE` for the three-way equivalence in Theorem 4.1.

## Modeling & Scope Notes

- **Vocabulary symbol $\Sigma_D$ in Theorem 4.1 (`main.tex:331`)**: The compiled statement writes $M \cong_{\Sigma_D} LHM^{CF}(\Pi)$ without introducing a separate symbol $\Sigma_D$; in context it refers to the program vocabulary $\Sigma = CF \cup \mathrm{Def}(D)$ from Section 3 (`main.tex:276`), formalized as `LogicProgram.progVocab`.
- **Module-level vs. predicate-level acyclicity in Theorem 4.1 (`main.tex:325–326`)**: Under module-level acyclicity (`DefPartition.AcyclicModDep`, `main.tex:325`), Theorem 4.1 holds for arbitrary (finite or infinite) formal definitions (`program_modularization_tfae`). Under the weaker cross-module predicate acyclicity phrasing (`DefPartition.AcyclicCrossModulePredDep`, `main.tex:326`), it holds whenever $\mathrm{Def}(D)$ is finite (`program_modularization_tfae_of_finite_defPreds`), which covers all finite logic programs; for infinite definitions, `infChain_crossModulePredAcyclic_not_sufficient` shows that predicate-level cross-module acyclicity alone does not suffice.
- **Section 5 discussion of stratified negation (`main.tex:370–378`)**: The paper's formal logic $\mathcal{L}_D$ covers positive rule bodies (with $\top, \bot, =, \neq$) and proves semantic entailment of classical negations $\neg A$ for false ground atoms (`groundAtom_false_in_all_models_of_not_lhm`, `member_zero_oneTwoThree_false_in_all_models`). The concluding informal illustration `compress/2` with negated body atoms (`not member(X, T1)`) points to full FO(ID) / well-founded semantics cited from external literature and is outside the formal syntax of $\mathcal{L}_D$ defined in Section 2.

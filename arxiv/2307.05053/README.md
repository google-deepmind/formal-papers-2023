# Strengthening Consistency Results in Modal Logic (`arXiv:2307.05053v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Strengthening Consistency Results in Modal Logic*
- **Author(s)**: Samuel Allen Alexander, Arthur Paul Pedersen
- **Copyright**: Copyright © 2023 Samuel Allen Alexander, Arthur Paul Pedersen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.05053 (`arXiv:2307.05053v1`); DOI: https://doi.org/10.4204/EPTCS.379.4; EPTCS 379, 2023, pp. 4–15
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, propositions, lemmas, theorems, and corollaries of Sections 2–6 and Appendix A of `arXiv:2307.05053v1` (`main.tex`), formalized over an arbitrary universe-polymorphic type of propositional atoms `α : Type u` (with `[Nonempty α]` made explicit in the negative theorems where the paper's standing nonemptiness hypothesis on the set of propositional atoms is used). All theorems are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Structure

- [`Papers/arxiv_2307_05053/`](Papers/arxiv_2307_05053/): umbrella module importing and re-exporting all formalization components.
- [`Papers/arxiv_2307_05053/BaseLogic.lean`](Papers/arxiv_2307_05053/BaseLogic.lean):
  - **Section 2**: propositional base epistemic logic formulas (`EpistemicFormula`), basic formulas (`EpistemicFormula.IsBasic`), base-logic epistemic models (`EpistemicModel`), recursive truth satisfaction (`EpistemicModel.Satisfies`), semantic entailment and validity (`EpistemicFormula.Entails`, `EpistemicFormula.Valid`), non-validity of $\mathrm{K}(p \vee \neg p)$ versus validity of $\mathrm{K}p \vee \neg \mathrm{K}p$, semantic compactness via finite implication chains (`EpistemicFormula.entails_iff_exists_impChain_valid`, `EpistemicFormula.entails_iff_exists_fin_impChain_valid`), consistency (`EpistemicFormula.IsConsistent`), closed theories (`EpistemicFormula.IsClosed`, `EpistemicFormula.knowClosure`), standard modal schemas $\mathbf{V}$, $\mathbf{K}$, $\mathbf{T}$, $\mathbf{KK}$ (`schemaV`, `schemaK`, `schemaT`, `schemaKK`), and schema $\mathbf{5}$ (`schema5`) from Section 6.
  - **Appendix A**: iterated knowledge operator $\mathrm{K}^n \varphi$ (`EpistemicFormula.iterKnow`) and proof of Simulated Necessitation (`EpistemicFormula.entails_know_of_isClosed`).
- [`Papers/arxiv_2307_05053/GenericTheory.lean`](Papers/arxiv_2307_05053/GenericTheory.lean):
  - **Section 4**: agent models $\mathscr{M}_{T,S}$ (`EpistemicModel.agentModel`), generic and closed generic theories (`EpistemicFormula.IsGeneric`, `EpistemicFormula.IsClosedGeneric`), closure under arbitrary unions and inclusion of $\mathbf{V}$ and $\mathbf{K}$ (`isGeneric_sUnion`, `isClosedGeneric_sUnion`, `IsGeneric.isClosedGeneric`, `isGeneric_schemaV`, `isGeneric_schemaK`), closed genericity of $\mathbf{V} \cup \mathbf{K} \cup \mathbf{KK}$ (`isClosedGeneric_schemaV_union_schemaK_union_schemaKK`), invariance under knowledge closure (`IsGeneric.knowClosure`, `IsClosedGeneric.knowClosure`) and deductive closure (`IsGeneric.entailsSet`, `IsClosedGeneric.entailsSet`), and the Normal Kripke Closure Theorem (`EpistemicFormula.normalKripkeClosure`, `IsGeneric.normalKripkeClosure`, `IsClosedGeneric.normalKripkeClosure`).
- [`Papers/arxiv_2307_05053/KnowerParadox.lean`](Papers/arxiv_2307_05053/KnowerParadox.lean):
  - **Section 3**: propositional Knower sentence $p \leftrightarrow \mathrm{K}\neg p$ (`EpistemicFormula.knowerSentence`), inconsistency of the closed Knower theory $T_{KP}$ (`EpistemicFormula.not_isConsistent_knowerParadoxTheory`), and consistency of the weakened Knower theory $T^-_{KP}$ (`EpistemicFormula.isConsistent_weakKnowerTheory`).
  - **Section 5 & Appendix A**: First and Second Generalized Consistency Statements for generic and closed generic background theories (`IsGeneric.satisfiesTheory_genKnowerTheory`, `IsGeneric.isConsistent_genKnowerTheory`, `IsClosedGeneric.satisfiesTheory_genKnowerTheory`, `IsClosedGeneric.isConsistent_genKnowerTheory`), including consistency with $\mathbf{V} \cup \mathbf{K} \cup \mathbf{KK} \cup \mathbf{T}$.
  - **Section 6**: non-closed-genericity of any superset of $\mathbf{T}$ or $\mathbf{5}$ (`not_isClosedGeneric_of_schemaT_subset`, `not_isClosedGeneric_of_schema5_subset`), with specializations to $\mathbf{S4}$, $\mathbf{S5}$, and $\mathbf{KD45}$.
- [`Papers/arxiv_2307_05053/NegativeResults.lean`](Papers/arxiv_2307_05053/NegativeResults.lean):
  - **Section 6 & Appendix A**: pathological countermodel constructions establishing non-genericity of $\mathbf{V} \cup \mathbf{K} \cup \mathbf{KK}$, $\mathbf{V} \cup \mathbf{KK}$, $\mathbf{K} \cup \mathbf{KK}$, and $\mathbf{KK}$, separation of closed generic from generic theories (`exists_isClosedGeneric_not_isGeneric`), characterization of closed genericity of $\mathbf{V} \cup \mathbf{KK}$ via at most one propositional atom (`not_isClosedGeneric_schemaV_union_schemaKK_of_ne`, `subsingleton_of_isClosedGeneric_schemaV_union_schemaKK`), and non-closed-genericity of $\mathbf{K} \cup \mathbf{KK}$ and $\mathbf{KK}$.

# Canonicity and Computability in Homotopy Type Theory (`arXiv:2308.09621`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of Dmitry Filippov, *"Canonicity and Computability in Homotopy Type Theory"* (`arXiv:2308.09621`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Canonicity and Computability in Homotopy Type Theory*
- **Author(s)**: Dmitry Filippov
- **Copyright**: Copyright © 2023 Dmitry Filippov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09621 (`arXiv:2308.09621v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

Every compiled mathematical definition, lemma, theorem, and corollary in `main.tex` is formalized in `namespace Papers.arxiv_2308_09621`, exported via [Papers/arxiv_2308_09621/](Papers/arxiv_2308_09621/):

1. **Constructive First-Order Logic** ([ConstructiveLogic.lean](Papers/arxiv_2308_09621/ConstructiveLogic.lean)): Syntax and Hilbert-style proof system of intuitionistic first-order logic over Mathlib's `FirstOrder.Language`, sound semantics in complete Heyting algebras (`HeytingStructure`, `hilbertProvable_sound`), and independence of the Law of Excluded Middle (`not_hilbertProvable_lem`).
2. **MLTT Identity Types, Equivalences, Univalence & Truncations** ([MlttIdentity.lean](Papers/arxiv_2308_09621/MlttIdentity.lean)): Groupoid semantics on Mathlib's `CategoryTheory.Grpd` for identity types, based path induction (`basedPathIndGrpd`), equivalence of based path induction with transport + uniqueness of based paths (`basedPathInd_iff_transport_and_idUniq`), path groupoid laws, coproduct uniqueness, `ap`, `transport`, homotopies, equivalences, univalence (realized on `SetUniverse`), mere propositions, propositional truncation, sets, and $n$-truncated types.
3. **Two-Dimensional Type Theory (2DTT) Syntax, Groupoid Semantics & Consistency** ([TwoDimSyntax.lean](Papers/arxiv_2308_09621/TwoDimSyntax.lean), [TwoDimGroupoidModel.lean](Papers/arxiv_2308_09621/TwoDimGroupoidModel.lean)–[TwoDimSemantics.lean](Papers/arxiv_2308_09621/TwoDimSemantics.lean)): Complete 12-judgement inductive syntax (`Judge`) of Licata–Harper 2DTT with `Bool`, `Unit`, `Π`, `Σ`, `Id`, universe `U`/`El`, and computational univalence (`ua`), soundness in `Grpd` (`groupoid_sound`), and consistency (`twoDim_consistent_eq`, `twoDim_consistent_equiv`, `twoDim_boolCode_ne_unitCode`).
4. **Groupoid Presentations, Theorem 27 & Canonicity Corollary** ([TwoDimSyntacticLaws.lean](Papers/arxiv_2308_09621/TwoDimSyntacticLaws.lean)–[TwoDimCanonicity.lean](Papers/arxiv_2308_09621/TwoDimCanonicity.lean)): Full proof of **Theorem 27 (Fundamental Theorem of 2DTT Canonicity)** (`fundamental_theorem_2dtt`) by mutual induction over all 253 rules of `Judge`, establishing the **Canonicity Corollary** (`canonicity_bool`, `canonicity_bool_unique`, `enjoysCanonicity_bool`, `enjoysCanonicity_unit`, `enjoysCanonicity_univ`), together with an unconditional non-degenerate witness exercising computational univalence (`ua`) on a non-trivial boolean term (`canonicity_nonvacuity_ua_witness`).

## Paper-to-Lean 1:1 Correspondence

| Source Item (`main.tex` line) | Lean Declaration(s) (`Papers.arxiv_2308_09621.*`) | Module |
| :--- | :--- | :--- |
| Definition 1: Constructive first-order logic (`main.tex:141`) | `FolFormula`, `HilbertProvable`, `HeytingStructure`, `hilbertProvable_sound`, `not_hilbertProvable_lem` | `ConstructiveLogic` |
| Lemma 2: Identity is an equivalence relation (`main.tex:593`) | `idSymmGrpd`, `idTransGrpd`, `id_equivalence_grpd` | `MlttIdentity` |
| Lemma 3: Coproduct characterization (`main.tex:624`) | `coprodUniqObj`, `coprodUniq_exists` | `MlttIdentity` |
| Lemma 4: Uniqueness of based paths (`main.tex:649`) | `basedPathUniq` | `MlttIdentity` |
| Lemma 5: Functoriality of identity `ap` (`main.tex:665`) | `apGrpd`, `ap_refl_eq`, `apGrpd_eq_map` | `MlttIdentity` |
| Lemma 6: Transport along identity (`main.tex:683`) | `transportGrpd`, `transport_refl_eq` | `MlttIdentity` |
| Theorem 7: Based path induction ↔ transport + uniqueness (`main.tex:701`) | `basedPathInd_iff_transport_and_idUniq`, `basedPathInd_comp_of_transport_and_uniq`, `exists_idUniq_without_transport`, `exists_transport_without_idUniq` | `MlttIdentity` |
| Definition 8: Homotopy (`main.tex:829`) | `DepHomotopy` | `MlttIdentity` |
| Definition 9: Equivalence (`main.tex:838`) | `IsGrpdEquiv`, `IsGrpdEquiv.leftInvIsoRightInv` | `MlttIdentity` |
| Definition 10: Equivalent types (`main.tex:849`) | `GrpdEquiv`, `GrpdEquiv.refl`, `grpdEquivGrpd` | `MlttIdentity` |
| Lemma 11: `IdToEq` (`main.tex:858`) | `idToEq`, `idToEq_refl`, `idToEqFunctor` | `MlttIdentity` |
| Definition 12: Univalence (`main.tex:870`) | `IsUnivalent` | `MlttIdentity` |
| Definition 13: Univalence Axiom (`main.tex:881`) | `UnivalenceAxiom`, `setUniverse_univalence`, `setUniverse_isUnivalent` | `MlttIdentity` |
| Definition 14: Mere Proposition (`main.tex:893`) | `IsMereProp`, `isMereProp_iff_coherent_paths`, `isMereProp_iff_equiv_unit_or_empty` | `MlttIdentity` |
| Definition 15: Propositional Truncation (`main.tex:904`) | `PropTrunc`, `propTruncMk`, `propTrunc_isMereProp` | `MlttIdentity` |
| Definition 16: Set (`main.tex:913`) | `IsSet`, `isSet_iff_subsingleton_hom`, `discrete_isSet`, `setUniverse_not_isSet` | `MlttIdentity` |
| Definition 17: $n$-truncated type (`main.tex:923`) | `IsTruncated`, `isTruncated_zero_iff`, `isTruncated_one_iff_isSet`, `isTruncated_succ_iff`, `grpd_isTruncated_two`, `setUniverse_truncated_two_not_one` | `MlttIdentity` |
| Definition 18: Canonical terms (`main.tex:937`) | `IsEagerCanonical`, `IsLazyCanonical`, `isLazyCanonical_of_isEagerCanonical` | `TwoDimSyntax` |
| Definition 19: Canonicity (`main.tex:955`) | `EnjoysCanonicity` | `TwoDimSyntax` |
| 2DTT judgement system, computational univalence & groupoid consistency (`main.tex:970-1067`) | `RawCtx`, `RawSub`, `RawSubEq`, `RawTy`, `RawTm`, `RawTmEq`, `Judge`, `eqTm_computational_univalence`, `groupoid_sound`, `twoDim_consistent_eq`, `twoDim_consistent_equiv`, `twoDim_boolCode_ne_unitCode` | `TwoDimSyntax`, `TwoDimSemantics` |
| Definition 20: Groupoid presented by context $\Gamma$ (`main.tex:1077`) | `SubQuot`, `SubHom`, `CtxPres`, `PresentedByCtx`, `PresCtxGrpd` | `TwoDimPresGrpd` |
| Definition 21: Groupoid presented by closed type $A$ (`main.tex:1086`) | `TmQuot`, `TmHom`, `TyPres`, `PresentedByTy`, `PresTyGrpd` | `TwoDimPresGrpd` |
| Definition 22: Functor presented by term $x : A \vdash M : B$ (`main.tex:1095`) | `PresentedByTerm` | `TwoDimPresGrpd` |
| Definition 23: Functor presented by type family $\Gamma \vdash A\ \mathrm{Type}$ (`main.tex:1103`) | `TyFamPres`, `PresentedByTyFamily`, `PresTyFamFunctor` | `TwoDimPresGrpd` |
| Definition 24: Reducible substitutions `RedSubst` (`main.tex:1111`) | `RedSub` | `TwoDimPresGrpd` |
| Definition 25: Reducible substitution equivalences `RedEquiv` (`main.tex:1120`) | `RedSubEquiv` | `TwoDimPresGrpd` |
| Definition 26: Reducible terms & term equivalences `RedTm` / `RedEquiv` (`main.tex:1127`) | `RedTm`, `RedTmEquiv` | `TwoDimPresGrpd` |
| Theorem 27: Fundamental Theorem of 2DTT (`main.tex:1137-1155`) | `interpCtxPartial`, `interpTyPartial`, `fundamental_ctx`, `fundamental_eqCtx`, `fundamental_sub`, `fundamental_subEq`, `fundamental_ty`, `fundamental_eqTy`, `fundamental_tm`, `fundamental_tmEq`, `fundamental_theorem_2dtt` | `TwoDimCanonicity` |
| Canonicity Corollary (`main.tex:1157-1164`) | `canonicity_bool`, `canonicity_bool_unique`, `canonicity_unit`, `canonicity_univ`, `canonicity_univ_unique`, `enjoysCanonicity_bool`, `enjoysCanonicity_unit`, `enjoysCanonicity_univ`, `canonicity_nonvacuity_ua_witness` | `TwoDimCanonicity` |

## Module Structure

- **Logic & MLTT Foundation**: `ConstructiveLogic`, `MlttIdentity`
- **2DTT Syntax & Groupoid Model Soundness**: `TwoDimSyntax`, `TwoDimGroupoidModel`, `TwoDimGroupoidTypes`, `TwoDimGroupoidOps`, `TwoDimGroupoidLaws`, `TwoDimGroupoidEqLaws`, `TwoDimGroupoidTypeEqLaws`, `TwoDimDenotation`, `TwoDimSoundnessSteps`, `TwoDimSoundnessEqSteps`, `TwoDimSoundnessTmEqSteps`, `TwoDimSemantics`
- **2DTT Syntactic Laws & Presentations**: `TwoDimSyntacticLaws`, `TwoDimTypeElimLaws`, `TwoDimPresGrpd`, `TwoDimPresBase`, `TwoDimPresExt`, `TwoDimPresPi`, `TwoDimPresSigma`, `TwoDimPresId`
- **Logical Relations & Canonicity Proof**: `TwoDimCanonicitySubSteps`, `TwoDimCanonicityBaseTmSteps`, `TwoDimCanonicityPiTmSteps`, `TwoDimCanonicitySigmaTmSteps`, `TwoDimCanonicityBaseEqSteps`, `TwoDimCanonicityPiUaEqSteps`, `TwoDimCanonicityPRel`, `TwoDimCanonicityEqTmCases`, `TwoDimCanonicityEqTmEqSubCases`, `TwoDimCanonicityEqTmEqRespCases`, `TwoDimCanonicityEqTmEqMapCases`, `TwoDimCanonicityCongCases`, `TwoDimCanonicityTmDispatch`, `TwoDimCanonicityTmEqDispatch`, `TwoDimCanonicityInduction`, `TwoDimCanonicity`

## Modeling & Notation Notes

- **Indexing of $n$-truncated types (`main.tex:913-926`)**: The source paper indexes $n$-truncated types starting at $0$ for mere propositions (`IsTruncated 0 A ↔ IsMereProp A`), $1$ for sets (`IsTruncated 1 A ↔ IsSet A`), and $2$ for groupoids (`grpd_isTruncated_two`). `MlttIdentity.IsTruncated` follows the paper's exact 0-based indexing.
- **Lemma 11 (`IdToEq`, `main.tex:860`)**: The minor unbound-variable typo `X ≅ B` in the type of `IdToEq` at `main.tex:860` is formalized as `X ≅ Y` (`GrpdEquiv (El.obj X) (El.obj Y)` in `idToEq`).
- **2DTT presentation conventions (`main.tex:1090, 1138-1148`)**: Minor typographical subscripts/labels in the source exposition (`M₁ ≃_Γ M₂` for `M₁ ≃_A M₂` at `main.tex:1090`, `"terms"` for `"types"` at `main.tex:1138`, and sub/superscript placement on `RedEquiv` at `main.tex:1144`) are formalized with their standard intended Licata–Harper (2012) types.
- **Upstream Mathlib reuse**: Built directly on Mathlib's `FirstOrder.Language`, `CompleteHeytingAlgebra`, `CategoryTheory.Grpd`, `CategoryTheory.Discrete`, `Equiv`, and `Finset`.

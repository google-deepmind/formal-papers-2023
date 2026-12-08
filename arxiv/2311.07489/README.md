# Twisted Commutators and Internal Crossed Modules (`arXiv:2311.07489v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Bo Shan Deval and Tim Van der Linden, *Twisted Commutators and Internal
Crossed Modules*, `arXiv:2311.07489v1` (`2023-11-13`), *Adv. Stu. Euro-Tbil. Math. J.* 17 (2024),
no. 3, 25--52, DOI `10.32513/asetmj/1932200824027`.

## Source & Attribution

- **Title**: *Twisted Commutators and Internal Crossed Modules*
- **Author(s)**: Bo Shan Deval, Tim Van der Linden
- **Copyright**: Copyright © 2023 Bo Shan Deval, Tim Van der Linden (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07489 (`arXiv:2311.07489v1`, `arXiv:2311.07489v1`); DOI: https://doi.org/10.32513/asetmj/1932200824027; Adv. Stu. Euro-Tbil. Math. J. 17 (2024), no. 3, 25--52
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, construction, lemma, proposition, theorem, corollary, and mathematical
remark in `arXiv:2311.07489v1` (together with all cited categorical prerequisites from `[CPP92]`,
`[CKP93]`, `[HVdL11]`, `[MVdL12]`, `[dMVdL20]`, and `[Sha23]`) is proved in Lean 4 under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside
`namespace Papers.arxiv_2311_07489`. No external `megatheorem` axioms or unproved conjecture
hypotheses are used.

Shared categorical algebra foundations from `Mathlib` and `PaperLib` are used directly, including
`CategoryTheory.IsProtomodular`, `CategoryTheory.IsBournProtomodular`, `CategoryTheory.IsHomological`,
`CategoryTheory.IsSemiAbelian`, `CategoryTheory.SplitExtOverCat`, `CategoryTheory.BFlatActionObj`,
`CategoryTheory.Subobject`, `CategoryTheory.IsNormalMono`, `CategoryTheory.HuqCooperate`,
`CategoryTheory.SmithCentralize`, `CategoryTheory.SmithIsHuq`, and
`CategoryTheory.InternalReflGraph`.

## Module Map

- `Papers/arxiv_2311_07489/RelativeCommutativity.lean` — **Sections 2.1 & 2.2**: relative
  commutativity `RelCommute` with respect to an arbitrary cospan `(k, s)` in any category, postcomposition and precomposition laws, specialization to
  Huq commutativity and subtractors, normal categories
  (`IsNormalCategory`), and the categorical relative commutator `relCommutator` (valued in
  `Subobject Y` via `imageSubobject`) together with direct-image
  preservation (`relCommutator_comp_right`) and detection of relative commutativity via
  `relCommute_iff_relCommutator_eq_bot`.
- `Papers/arxiv_2311_07489/ReflexiveGraphs.lean` — **Section 3.2 (Part 1)**: the normalisation
  `reflGraphNormalization` of an internal reflexive graph, characterizations of reflexive relations
  (`IsReflexiveRelation`) and connected reflexive graphs
  (`IsConnectedReflGraph`), Mal'tsev categories
  (`IsMaltsev`), Carboni--Kelly--Pedicchio regular pushouts (`isRegularPushout_of_isPushout_of_isMaltsev`,
  `[CKP93]`), and pushout characterizations of connected reflexive graphs.
- `Papers/arxiv_2311_07489/MultiplicativeGraphs.lean` — **Section 3.2 (Part 2)**: multiplicative
  (`IsMultiplicativeGraph`) and star-multiplicative (`IsStarMultiplicativeGraph`) internal reflexive
  graphs, the canonical split short exact sequence
  `starSplitShortExact`, implication `IsMultiplicativeGraph.isStarMultiplicativeGraph`, detection via `relCommutator`
  (`isStarMultiplicativeGraph_iff_relCommutator_eq_bot`), and
  Carboni--Pedicchio--Pirovano equivalence `isInternalGroupoid_iff_isMultiplicativeGraph` in
  Bourn-protomodular categories (`[CPP92]`).
- `Papers/arxiv_2311_07489/TwistedCommutators.lean` — **Section 2.3**: the bifunctor `bFlatBimap`,
  induced semidirect-product split extensions `semidirectSplitExt`,
  trivial, conjugation, and subtractor internal actions (`trivAction`, `conjAction`,
  `subtractorAction`; `\label{ex:triv action}`), `ξ`-commutativity `ActionCommute` and `ξ`-twisted commutators
  `actionCommutator` (`Subobject Y`) with `actionCommute_iff_actionCommutator_eq_bot`, and
  action-equivariance characterizations (`IsActionEquivariant`;
  `\label{lemma:equivariance => commutativity}`).
- `Papers/arxiv_2311_07489/CrossedModules.lean` — **Sections 3.1 & 3.3 (Part 1)**: `starAction` and
  `isStarMultiplicativeGraph_iff_actionCommutator_eq_bot`,
  Janelidze's internal precrossed modules (`IsInternalPrecrossedModule`) and internal crossed
  modules (`IsInternalCrossedModule`), characterization of
  internal precrossed modules via vanishing of the `ξ`-twisted commutator
  `actionCommutator ξ del (𝟙 B) = ⊥` (`isInternalPrecrossedModule_iff_actionCommutator_eq_bot`), and equivalence of the Peiffer Condition
  `actionCommutator (conjAction X) (semidirectKer ξ) (del ≫ semidirectSec ξ) = ⊥` with
  star-multiplicativity of `precrossedReflGraph`.
- `Papers/arxiv_2311_07489/StarMultiplicativeSmithHuq.lean` — **Sections 3.2 & 3.3 (Part 2)**:
  equivalence `starMultiplicativeIsMultiplicative_iff_smithIsHuq` between condition `(SM)` and the
  Smith-is-Huq condition `(SH)` in semi-abelian categories (`\label{thm:(SM) = (SH)}`, `[MVdL12]`),
  sufficiency of the Peiffer Condition under `(SH)`, and the combined two-commutator
  characterization `isInternalCrossedModule_iff_actionCommutators_eq_bot`.
- `Papers/arxiv_2311_07489/MonicCrossedModules.lean` — **Section 3.4 (Part 1)**: conjugation
  subobject actions (`IsConjSubobjectAction`), unconditional
  coincidence of normal monomorphisms, internal precrossed modules, and internal crossed modules
  when `del` is monic, and centrality of `kernel.ι del` (`\label{lemma:kappa central}`, proved both
  via action pullback and via `[Sha23]` subtractors).
- `Papers/arxiv_2311_07489/SpecialCases.lean` — **Section 3.4 (Part 2) & Witnesses**: preservation
  of regular epimorphisms by `bFlatMapLeft` and `bFlatMap`, action descent along regular
  epimorphisms (`bFlatActionObjOfRegularEpi`, `[dMVdL20]`), bijection between central extensions
  (`IsCentralExtension`) and internal crossed modules with
  regularly epic `del` under `(SH)`, and joint non-abelian witnesses on `S₃ = Equiv.Perm (Fin 3)` in
  `GrpCat.{0}`.
- `Papers/arxiv_2311_07489/` — Umbrella module re-exporting all eight leaf modules.
- `## Formalization Notes` — Formalization notes log (`None.`).

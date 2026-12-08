# Classical Mereology is Axiomatizable Using Primitive Fusion in Two-Sorted Logic

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Marcin Łyczak
- **Title**: *Classical Mereology is Axiomatizable Using Primitive Fusion in Two-Sorted Logic* (arXiv record title: *Classical Mereology is Axiomatizable Using Primitive Fusion in Two Sorted Logic*)
- **Source**: `arXiv:2312.15381v1` (`main.tex`, arXiv preprint submitted 2023-12-23 under CC BY 4.0; subsequently published in *Notre Dame Journal of Formal Logic*, 2024, DOI `10.1215/00294527-2024-0024`)
- **Axioms**: standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`)

## Formalization Notes

The notes below record formalization notes and compiled-source discrepancies encountered when
formalizing Marcin Łyczak, *Classical Mereology is Axiomatizable Using Primitive Fusion in
Two-Sorted Logic* (`main.tex`, `arXiv:2312.15381v1`).

### 1. Bound-variable misprint in the definition of fusion from parthood ($(\mathtt{df}F_P)$)

- **Source location**: `main.tex`, Section 3, line 113 (definition $(\mathtt{df}F_P)$).
- **Printed formula**:
  $$F_{zz} x \leftrightarrow \forall_{y \prec zz}(P z x) \land \forall y(P y x \to \exists_{v \prec zz}(O v y)).$$
- **Note**: In the first conjunct, the predicate is printed as $P z x$ with a free variable
  $z$ instead of the bound variable $y$. Every subsequent use of $(\mathtt{df}F_P)$ in Section 4
  (for instance in Lemma 4, Lemma 6, the proof of Lemma 9 on lines 218–219, Lemma 12 on line 248,
  and Lemma 13 on line 268) uses $\forall_{y \prec zz}(P y x)$.
- **Counterexample**: In the canonical $7$-element atomic classical mereology on
  $B = \mathcal{P}(\{0, 1, 2\})$ (`Papers.arxiv_2312_15381.completeBooleanAlgebraCarrier (Set (Fin 3))`),
  taking $zz = \{\{0\}\}$, $x = \{0\}$, and $z = \{1\}$ satisfies $F_{zz} x$ while failing
  $\forall_{y \prec zz}(P z x)$. Formalized in
  `Papers.arxiv_2312_15381.literal_defsum_typo_refutation`
  (`Papers/arxiv_2312_15381/DefinitionalEquivalence.lean`).
- **Amended statement formalized**: `Papers.arxiv_2312_15381.defFusionFromPart`
  (`Papers/arxiv_2312_15381/Axioms.lean`) uses the intended first conjunct
  $\forall_{y \prec zz}(P y x)$:
  $$F_{zz} x \leftrightarrow \forall_{y \prec zz}(P y x) \land \forall y(P y x \to \exists_{v \prec zz}(O v y)).$$

### Routine typographical notes (not mathematical discrepancies)

The following minor typographical slips in the compiled `.tex` source have unambiguous intended
readings and are handled silently without altering the mathematics:

- Section 1, $(\approx)$ (line 68): $xx \approx yy \leftrightarrow xx \preccurlyeq yy \land yy \preccurlyeq x$
  has $x$ in place of $xx$ at the end (`Papers.arxiv_2312_15381.plurEqFormula` /
  `Papers.arxiv_2312_15381.PlurEq` use $xx$).
- Section 4, Lemma 2 (line 157): the conclusion of $(\star\star)$ uses
  $x \prec \mathsf{I} z \cup \mathsf{I} x \cup \mathsf{I} y$ (printed $z \prec \mathsf{I} z \cup \mathsf{I} x \cup \mathsf{I} y$)
  to infer $P x z$ from $F_{\mathsf{I} z \cup \mathsf{I} x \cup \mathsf{I} y} z$.
- Section 4, Lemma 8 (line 211): $P y x$ is repeated in "we have $P y x$ and $P y x$"
  where the previous sentences established $P y x$ and $P x y$.

## Source & Attribution

- **Title**: *Classical Mereology is Axiomatizable Using Primitive Fusion in Two Sorted Logic*
- **Author(s)**: Marcin Łyczak
- **Copyright**: Copyright © 2023 Marcin Łyczak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15381v1 (`arXiv:2312.15381v1`, submitted 2023-12-23; subsequently published in *Notre Dame Journal of Formal Logic*, 2024, DOI `10.1215/00294527-2024-0024`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Overview

This formalization covers all sections, axioms, definitions, lemmas, and theorems of
`main.tex` in Lean 4 using the genuine multi-sorted first-order
syntax and Tarski semantics of `FirstOrder.MSLanguage` (`PaperLib.ModelTheory.MultiSorted`).

Two sorts — individuals (`MereologySort.ind`) and pluralities (`MereologySort.plur`) — are
equipped with the shared two-sorted language `Papers.arxiv_2312_15381.mereologyLang` containing
plural membership $\prec$, singleton $\mathsf{I}$, union $\cup$, intersection $\cap$, the
components-of function symbol $\mathsf{U}$, and the mereological predicates $F$, $P$, $PP$, $O$,
and $\mathrm{Mub}$, together with the unrestricted syntactic comprehension schema
(`Papers.arxiv_2312_15381.comprehensionSentence`, `Papers.arxiv_2312_15381.pluralLogicTheory`).

The main results (Theorem 3) establish that the primitive-fusion axiomatization
$\mathsf{GEM}^{\mathsf{pl}}_F + (\mathtt{df}P_F)$ (`Papers.arxiv_2312_15381.gemFDefTheory`) and
the primitive-parthood axiomatization $\mathsf{GEM}^{\mathsf{pl}}_P + (\mathtt{df}\mathsf{U}_P)$
(`Papers.arxiv_2312_15381.gemPDefTheory`) have the exact same models
(`Papers.arxiv_2312_15381.models_gemFDefTheory_iff_models_gemPDefTheory`), are semantically
equivalent (`Papers.arxiv_2312_15381.gemFDefTheory_semanticallyEquivalent_gemPDefTheory`), and
have identical sets of logical consequences
(`Papers.arxiv_2312_15381.consequenceSet_gemFDefTheory_eq_gemPDefTheory`), with unique
definitional expansions in both directions.

To witness non-vacuity and neutrality regarding the existence of atoms, every complete Boolean
algebra `B` is shown to induce a genuine two-sorted model `B \ {⊥}` of both theories
(`Papers.arxiv_2312_15381.models_gemFDefTheory_completeBooleanAlgebra`,
`Papers.arxiv_2312_15381.models_gemPDefTheory_completeBooleanAlgebra`), instantiated concretely by
both the atomic $7$-element mereology on `Set (Fin 3)`
(`Papers.arxiv_2312_15381.exists_atomic_model_gemFDefTheory`) and the atomless mereology of regular
open subsets of $\mathbb{Q}$ (`Papers.arxiv_2312_15381.exists_atomless_model_gemFDefTheory`).

## Module Structure and Section Mapping

| Module | Source Section / Items | Main Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_15381/TwoSortedLogic.lean` | Section 1: two-sorted plural logic, comprehension schema, $(\mathsf{I})$, $(\cup)$, $(\cap)$, $(\preccurlyeq)$, $(\approx)$ | `Papers.arxiv_2312_15381.MereologySort`, `Papers.arxiv_2312_15381.mereologyLang`, `Papers.arxiv_2312_15381.fusionLang`, `Papers.arxiv_2312_15381.partLang`, `Papers.arxiv_2312_15381.properPartLang`, `Papers.arxiv_2312_15381.comprehensionSentence`, `Papers.arxiv_2312_15381.pluralLogicTheory`, `Papers.arxiv_2312_15381.IsPluralModel`, `Papers.arxiv_2312_15381.Subplur`, `Papers.arxiv_2312_15381.PlurEq` |
| `Papers/arxiv_2312_15381/Axioms.lean` | Sections 2–3 (plus $(\mathtt{df}\mathsf{U}_P)$ and $(\mathtt{df\,Mub})$ from Section 4): $\mathsf{GEM}^{\mathsf{pl}}_F$ ($(\exists_F)$, $(\approx_F)$, $(\mathsf{ext}_F)$, $(\mathtt{id}_F)$, $(\mathtt{comp}_F)$, $(\mathtt{wsp}_F)$, $(\mathtt{df}\mathsf{U}_F)$, $(\mathtt{df}P_F)$), $\mathsf{GEM}^{\mathsf{pl}}_P$ ($(\mathtt{as}_{PP})$, $(\mathtt{trans}_{PP})$, $(\exists_F)$, $(\mathtt{fun}_F)$, $(\mathtt{df}F_P)$, $(\mathtt{df}P_{PP})$, $(\mathtt{df}O)$, $(\mathtt{ref}_P)$, $(\mathtt{antis}_P)$, $(\mathtt{trans}_P)$, $(\mathtt{df}PP_P)$), and $P$/$PP$ order equivalence | `Papers.arxiv_2312_15381.gemFTheory`, `Papers.arxiv_2312_15381.gemFDefTheory`, `Papers.arxiv_2312_15381.gemPTheory`, `Papers.arxiv_2312_15381.gemPDefTheory`, `Papers.arxiv_2312_15381.partOrderTheory_semanticallyEquivalent_ppOrderTheory` |
| `Papers/arxiv_2312_15381/FusionToPart.lean` | Section 4 (lines 135–192, 278): Lemma 1 ($(F_{\mathsf{I} x} x)$, $(P_F 2)$), Lemma 2 ($(\mathtt{ref}_P)$, $(\mathtt{antis}_P)$, $(\mathtt{trans}_P)$), Lemma 3 (uniqueness $(\mathtt{fun}_F)$), Lemma 4 (forward Leśniewski fusion), Lemma 5 ($(F_{\mathsf{U}\mathsf{I} x} x)$), Lemma 6 (converse Leśniewski fusion), $(\mathtt{df}\mathsf{U}_P)$, and Theorem 1 ($\mathsf{GEM}^{\mathsf{pl}}_P \subseteq \mathsf{GEM}^{\mathsf{pl}}_F + (\mathtt{df}P_F)$) | `Papers.arxiv_2312_15381.gemF_fusion_sing`, `Papers.arxiv_2312_15381.gemF_part_iff_fusion_pair`, `Papers.arxiv_2312_15381.gemF_part_refl`, `Papers.arxiv_2312_15381.gemF_part_antisymm`, `Papers.arxiv_2312_15381.gemF_part_trans`, `Papers.arxiv_2312_15381.gemF_fusion_unique`, `Papers.arxiv_2312_15381.gemF_fusion_imp_lesniewski`, `Papers.arxiv_2312_15381.gemF_fusion_comp_sing`, `Papers.arxiv_2312_15381.gemF_lesniewski_imp_fusion`, `Papers.arxiv_2312_15381.gemF_mem_comp_iff`, `Papers.arxiv_2312_15381.models_gemPTheory_of_models_gemFDefTheory`, `Papers.arxiv_2312_15381.gemFDefTheory_entails_gemPTheory` |
| `Papers/arxiv_2312_15381/PartToFusion.lean` | Section 4 (lines 194–277): Lemma 7 ($(\mathtt{WSP})$, $(F_P = \mathrm{Mub})$), Lemma 8 ($(\mathtt{id}_F)$), Lemma 9 ($(\mathsf{ext}_F)$), Lemma 10 ($(\mathtt{comp}_F)$), Lemma 11 ($(\mathtt{wsp}_F)$), Lemma 12 ($(\approx_F)$), Lemma 13 ($(\mathtt{df}P_F)$), Lemma 14 ($(\mathtt{df}\mathsf{U}_F)$), and Theorem 2 ($\mathsf{GEM}^{\mathsf{pl}}_F + (\mathtt{df}P_F) \subseteq \mathsf{GEM}^{\mathsf{pl}}_P + (\mathtt{df}\mathsf{U}_P)$) | `Papers.arxiv_2312_15381.gemP_strong_supplementation`, `Papers.arxiv_2312_15381.gemP_wsp`, `Papers.arxiv_2312_15381.gemP_fusion_iff_mub`, `Papers.arxiv_2312_15381.gemP_id_fusion`, `Papers.arxiv_2312_15381.gemP_ext_fusion`, `Papers.arxiv_2312_15381.gemP_comp_fusion`, `Papers.arxiv_2312_15381.gemP_wsp_fusion`, `Papers.arxiv_2312_15381.gemP_cong_fusion`, `Papers.arxiv_2312_15381.gemP_defPartFromFusion`, `Papers.arxiv_2312_15381.gemP_defCompFusion`, `Papers.arxiv_2312_15381.models_gemFDefTheory_of_models_gemPDefTheory`, `Papers.arxiv_2312_15381.gemPDefTheory_entails_gemFDefTheory` |
| `Papers/arxiv_2312_15381/DefinitionalEquivalence.lean` | Section 4 (lines 278–281) and Abstract: Main Theorem 3 ($\mathsf{GEM}^{\mathsf{pl}}_F + (\mathtt{df}P_F) = \mathsf{GEM}^{\mathsf{pl}}_P + (\mathtt{df}\mathsf{U}_P)$), unique expansions, complete Boolean algebra models, atomic and atomless models | `Papers.arxiv_2312_15381.models_gemFDefTheory_iff_models_gemPDefTheory`, `Papers.arxiv_2312_15381.gemFDefTheory_semanticallyEquivalent_gemPDefTheory`, `Papers.arxiv_2312_15381.consequenceSet_gemFDefTheory_eq_gemPDefTheory`, `Papers.arxiv_2312_15381.unique_expansion_of_models_gemFDefTheory`, `Papers.arxiv_2312_15381.unique_relations_of_models_gemPDefTheory`, `Papers.arxiv_2312_15381.models_gemFDefTheory_completeBooleanAlgebra`, `Papers.arxiv_2312_15381.exists_atomic_model_gemFDefTheory`, `Papers.arxiv_2312_15381.exists_atomless_model_gemFDefTheory`, `Papers.arxiv_2312_15381.literal_defsum_typo_refutation` |
| `Papers/arxiv_2312_15381/` | Umbrella re-export | Re-exports all five modules above |

# Arrow Algebras (`arXiv:2308.14096v5`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Benno van den Berg and Marcus Briet, *"Arrow algebras"* (`arXiv:2308.14096v5`,
dated `2025-10-13`, compiled source `arrow_algebra_revised.tex`).

## Source & Attribution

- **Title**: *Arrow algebras*
- **Author(s)**: Benno van den Berg, Marcus Briet
- **Copyright**: Copyright © 2023 Benno van den Berg, Marcus Briet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.14096 (`arXiv:2308.14096v5`); arXiv math.CT (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, lemmas, propositions, theorems, corollaries, examples, and
substantive mathematical remarks compiled in
`arrow_algebra_revised.tex` (`arXiv:2308.14096v5`, Sections 1–8 and
Appendix A) are formalized across the 16 modules below with zero `sorry`s strictly under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Two remaining Case-1 statement discrepancies in the `v5` source preprint are demonstrated via
standard-Lean-axiom counterexamples and sharply repaired so that all downstream results hold
verbatim; see [Formalization Notes](#formalization-notes) for full details:

1. **Preordered $\lambda$-terms under $\twoheadrightarrow_\beta$ (`{examplepca}` item (3),
   `arrow_algebra_revised.tex:243-244`)**: `MultiBeta` fails antisymmetry (`not_antisymm_multiBeta`)
   and its poset reflection `BetaPreorderQuot` cannot support a strict PCA (`(K a) b = a`,
   `isEmpty_pca_betaPreorderQuot`); repaired via `LaxCombinatoryPoset` matching `v5`'s relaxed
   `{pca}`(1) inequality `(K a) b ≤ a` (`arrow_algebra_revised.tex:198-205`).
2. **Uniform subset $S^I$ on $A^I$ (`arrow_algebra_revised.tex:880-885, 1093`)**: while
   Theorem `{strongarrowtripos}` (`arrow_algebra_revised.tex:887-889`) restricts to strong arrow
   algebras (`IsStrong.isSeparator_piUniformSep`), the prose at lines `880-885` still states that
   any separator $S$ on $A$ defines the separator $S^I$ on $A^I$, and line `1093` in the proof of
   `{subtriposfromnucleus}` treats $S^X$ as a separator on $A^X$ for an arbitrary arrow algebra $A$,
   where `piUniformSep` fails unrestricted modus ponens (`not_isSeparator_piUniformSep_diamond`);
   repaired in `ArrowTripos.lean` (`piUniformSep_mp_himp`) and `Subtriposes.lean`
   (`subalgebra_piUniformPreHeyting_le_iff`, `sep_closed_under_limited_mp`, `bComb_mp`).

Note on Section 8 (`Conclusion`, `arrow_algebra_revised.tex:1308-1314`): in `v5`, Section 8 is
brief expository discussion of related work and morphisms of arrow algebras, while functional
elements $A_{\rm fun}$ and their equivalence with $A$ appear in Section 5.3
(`{functional}`–`{partialcanberemoved}`).

## Shared `PaperLib` Foundations

Reusable paper-independent theory in `PaperLib/`:

- `PaperLib/Computability/TypeTheory/PartialCombinatoryAlgebra.lean`: `PartialApplicativePoset`,
  `DiscretePoset`, `IsApplicativeFilter`, `PartialCombinatoryAlgebra`, `PCATerm`, combinatory
  completeness (`combinatory_completeness`), and Kleene's first PCA (`kleeneFirstPCA`,
  `not_isTotal_kleeneFirstPCA`).
- `PaperLib/Computability/TypeTheory/CombinatoryAlgebra.lean`: `CombinatoryAlgebra` interface
  for total combinatory algebras.
- `PaperLib/Logic/Intuitionistic/ImplicativeFragment.lean`: purely implicative intuitionistic
  propositional formulas `ImpFormula`, Hilbert-style derivation `ImpDerives`, Kripke and Heyting
  semantics, and soundness/completeness (`completeness_tfae`), reused for Proposition
  `{inttautinsep}`.
- `PaperLib/Logic/ProofTheory/Rewriting.lean`: abstract rewriting relations (`Joinable`,
  `IsNormalForm`, `IsConfluent`, `IsChurchRosser`), reused for $\beta$-confluence.

## Module Map (`Papers/arxiv-2308.14096`)

| Module | Summary of Content | Source Correspondence |
| :--- | :--- | :--- |
| [`TriposDefinitions.lean`](Papers/arxiv_2308_14096/TriposDefinitions.lean) | `PreorderedSet`, `PreHeytingAlgebra`, `SetTripos`, `IndexedPreorder`, `TriposGeometricMorphism`, `TriposInclusion`, Beck–Chevalley equivalence | `{preHeytingalg}`, `{tripos}`, `{BCforexistential}`, `{geometricmorphism}`, `{inclusionoftriposes}` |
| [`ArrowAlgebraDefs.lean`](Papers/arxiv_2308_14096/ArrowAlgebraDefs.lean) | `ArrowStructure`, separators, `ArrowAlgebra`, `ArrowAlgebra.IsStrong`, `IsNucleus`, `ImplicativeStructure`, `ImplicativeAlgebra`, `appSet`/`app`/`lam`, locale/frame instances | `{implstr}`–`{implalgebra}`, §2.2.1, `{arrowstr}`–`{arrowalg}`, `{compwithjoins}`, `{nucleus}`, `{strongarrowalgebra}`, `{applicationinarrowstr}`, `{abstrinarrowstr}`, `{binaryimplicative}` |
| [`ArrowCombinators.lean`](Papers/arxiv_2308_14096/ArrowCombinators.lean) | Limited MP, `piUniformSep` repair, implicative tautologies (`{inttautinsep}`), `i`/`b` combinators, nucleus properties & subalgebras, `Diamond4` counterexample | `{inttautinsep}`, `{sepclosedunderlimitedMP}`, `{othercombinators}`, `{examofnuclei}`, `{nuclproperties}`, `{subarrowalgebras}`, L880–885, L1093 |
| [`PCAApplications.lean`](Papers/arxiv_2308_14096/PCAApplications.lean) | `pcaArrowAlgebra`, `totalPCAImplicativeAlgebra`, `PER`, `perArrowAlgebra`, `kleeneArrowAlgebra`, `kleenePERArrowAlgebra`, `{simplerdefinitionnotOK}`, `not_isStrong_kleeneArrowAlgebra` | `{impalgfromtcas}`, `{arrowalgfrompcas}`, `{PERsasanarrowalgebra}`, `{simplerdefinitionnotOK}`, `{notstrongarrowalgebra}` |
| [`Sierpinski.lean`](Papers/arxiv_2308_14096/Sierpinski.lean) | `SierpinskiPair`, `sierpinskiArrowStructure`, `sierpinskiSep`, `ArrowAlgebra.sierpinski` (`A^→`) | `{binaryimplicative}`, `{Sierpinskiconstruction}`, Appendix A (`{Sierp}`) |
| [`LambdaInterpretation.lean`](Papers/arxiv_2308_14096/LambdaInterpretation.lean) | Strong arrow-algebra application `IsStrong.app_mem`, `eComb`/`kCombTCA`/`sCombTCA`, `ImplicativeOCA`, `LambdaTerm`, `CombTerm`, `LambdaTerm.eval_closed_mem_sep`, `∂`-equivalence | Section 4 (`{lambdaterms}`–`{lambdacomb}`), `{partialcanberemoved}` |
| [`LaxCombinatoryPoset.lean`](Papers/arxiv_2308_14096/LaxCombinatoryPoset.lean) | `LaxCombinatoryPoset` (`(K a) b ≤ a`), `combinatory_completeness`, `laxDownSetImplicativeAlgebra`, `laxPERArrowAlgebra`, `ArrowAlgebra.IsStrong.toLaxCombinatoryPoset` | `{pca}` (v5), `{combcompleteness}`, `{impalgfromtcas}`, `{arrowalgfrompcas}`, `{PERsasanarrowalgebra}`, `{arrowalgebratca}` |
| [`StrongArrowTripos.lean`](Papers/arxiv_2308_14096/StrongArrowTripos.lean) | Logical preorder `⊢`, strong preHeyting algebra (`IsStrong.preHeytingAlgebra`), `IsStrong.arrowTripos`, `existsQuantJoin`, `IsFunctional`, `functionalSub` (`A_fun`), `indexedPreorderEquivFunctionalSub` | §5.1–§5.3 (`{strongHeytconstr}`–`{partialcanberemoved}`) |
| [`ArrowTripos.lean`](Papers/arxiv_2308_14096/ArrowTripos.lean) | `ArrowStructure.meet`/`join` via `A_fun`, uniform preHeyting combinators, `ArrowAlgebra.preHeytingAlgebra`, `arrowTripos`, `implicativeTripos`, `existsQuantJoin_adj`, `ulift` | `{preHeytingalgfromimpalg}`, `{imptripos}`, `{CompExt}`, `{Heytconstr}`, `{arrowtripos}` |
| [`MiquelImplicative.lean`](Papers/arxiv_2308_14096/MiquelImplicative.lean) | `MiquelAtom`, `miquelImplicativeStructure`, `miquelSep`, `ArrowAlgebra.toMiquelImplicativeAlgebra`, `ArrowAlgebra.miquelEquivArrowTripos`, `exists_miquelImplicativeAlgebra_nontrivial` | `{equivalentimplicativealgebra}` (L1046–1054) |
| [`Subtriposes.lean`](Papers/arxiv_2308_14096/Subtriposes.lean) | Locale separator/filter equivalence, `subalgebraTriposInclusion`, `subtriposIndexedPreorder`, `subtriposSetTripos`, `subtriposFixedSetTripos` (`\overline{P}^j`), connectives in `P^j` | §2.2.1, `{subtriposfromnucleus}`–`{connectivesinPj}` |
| [`LambdaTermPCA.lean`](Papers/arxiv_2308_14096/LambdaTermPCA.lean) | Untyped $\lambda$-calculus, Takahashi's Church–Rosser theorem, `BetaQuot` TCA, `MultiBeta` disproofs, `BetaPreorderQuot` `LaxCombinatoryPoset` | `{examplepca}` item (3) |
| [`KleeneSecondAlgebra.lean`](Papers/arxiv_2308_14096/KleeneSecondAlgebra.lean) | Kleene's second PCA $K_2$ (`kleeneSecondPCA`), relative computable-filter variant (`kleeneSecondRelPCA`), induced downset & PER arrow algebras | `{examplepca}` item (2) |
| [`ModifiedRealizability.lean`](Papers/arxiv_2308_14096/ModifiedRealizability.lean) | Disjunction nuclei, `ArrowAlgebra.modification`, `GraysonMRPred`, `graysonMREquivModification`, `graysonMRTripos` | `{disjnucl}`, `{modificationarrowalg}`, `{graysonstopos}`, `{MRTequiv}` |
| [`ExtensionalModifiedRealizability.lean`](Papers/arxiv_2308_14096/ExtensionalModifiedRealizability.lean) | Structural quasi-implicativity of `PER(P)`, `ExtMRPred`, `extMREquivModification`, `extMRTripos`, `isNucleus_meet`, domain-restriction nucleus `k` | `{triposT}`, `{PERtrip}`, `{domnucl}`(iii) |
| [`DeVriesTripos.lean`](Papers/arxiv_2308_14096/DeVriesTripos.lean) | `DeVriesPred`, `deVriesIndexedPreorder`, commuting nuclei (`{domnucl}`(i)–(iv)), shift nucleus `j`, `deVriesShiftArrowAlgebra` (`B^{jk}`), `deVriesEquivShiftArrowAlgebra`, `deVriesTripos` | `{meestripos}`, `{domnucl}`, `{arrowalgfordevries}` |

Root export: [`Papers/arxiv_2308_14096/`](Papers/arxiv_2308_14096/) (`public import`s all 16 paper
modules).

## Source-to-Lean Correspondence

| Paper Item (`arrow_algebra_revised.tex`) | Lean Declaration(s) (`Papers.arxiv_2308_14096.*`) |
| :--- | :--- |
| `{implstr}` (Def, L139) | `ImplicativeStructure` |
| `{separator}` (Def, L152) | `ImplicativeStructure.IsImplicativeSeparator` |
| `{implalgebra}` (Def, L166) | `ImplicativeAlgebra` |
| Locales (§2.2.1, L175) | `ImplicativeStructure.ofFrame`, `ImplicativeAlgebra.ofFramePFilter`, `isImplicativeSeparator_ofFrame_iff` |
| `{pap}`–`{pca}` (L179–205) | `PaperLib`: `PartialApplicativePoset`, `PartialCombinatoryAlgebra`; `LaxCombinatoryPoset` (`(K a) b ≤ a`) |
| `{combcompleteness}` (Thm, L218) | `PaperLib.Computability.TypeTheory.PartialCombinatoryAlgebra.combinatory_completeness`, `LaxCombinatoryPoset.combinatory_completeness` |
| `{examplepca}`(1) ($K_1$, L234) | `PaperLib`: `kleeneFirstPCA`, `kleeneFirstPCA_isDiscrete`, `kleeneFirstPCA_isAbsolute` |
| `{examplepca}`(2) ($K_2$, L235–242) | `kleeneSecondPCA`, `kleeneSecondRelPCA`, `kleeneSecondArrowAlgebra`, `kleeneSecondPERArrowAlgebra` |
| `{examplepca}`(3) ($\lambda$-terms, L243–244) | `BetaQuot`, `betaQuotPCA`, `not_antisymm_multiBeta`, `isEmpty_pca_betaPreorderQuot`, `instLaxCombinatoryPosetBetaPreorderQuot` |
| `{impalgfromtcas}` (Thm, L247) | `totalPCAImplicativeAlgebra`, `totalCAImplicativeAlgebra`, `laxDownSetImplicativeAlgebra` |
| `{preHeytingalg}` (Def, L260) | `PreorderedSet`, `PreHeytingAlgebra`, `PreHeytingHom`, `posetReflection` |
| `{tripos}` & `{BCforexistential}` (L263–291) | `SetTripos`, `propSetTripos`, `SetTripos.beckChevalleyExists_iff_beckChevalleyForall` |
| `{preHeytingalgfromimpalg}` (Prop, L293) | `ImplicativeAlgebra.preHeytingAlgebra` |
| `{imptripos}` (Thm, L313) | `ImplicativeAlgebra.implicativeTripos` |
| `{arrowstr}`–`{arrowalg}` (L350–367) | `ArrowStructure`, `ArrowStructure.IsSeparator`, `ArrowAlgebra` |
| `{inttautinsep}` (Prop, L371) | `evalImpFormula`, `iInf_evalImpFormula_mem_sep` (via `PaperLib`: `ImpFormula`, `completeness_tfae`) |
| `{sepclosedunderlimitedMP}` (Lemma, L376) | `sep_closed_under_limited_mp`, `sep_closed_under_limited_mp_of_himp` |
| `{othercombinators}` (Cor, L395) | `ArrowStructure.iComb`, `ArrowAlgebra.iComb_mem`, `ArrowStructure.bComb`, `ArrowAlgebra.bComb_mem` |
| `{compwithjoins}` (Def, L405) | `ArrowStructure.IsCompatibleWithJoins` |
| §3.2.1 Implicative algebras (L414) | `ImplicativeStructure.IsImplicativeSeparator.isSeparator`, `ImplicativeAlgebra.toArrowAlgebra` |
| `{arrowalgfrompcas}` (Thm, L420) | `pcaArrowStructure`, `pcaDownSetSep`, `isSeparator_pcaDownSetSep`, `pcaArrowAlgebra`, `laxDownSetArrowAlgebra` |
| `{PERsasanarrowalgebra}` (Thm, L453) | `PER`, `perArrowStructure`, `perSep`, `isSeparator_perSep`, `perArrowAlgebra`, `laxPERArrowAlgebra` |
| `{nucleus}`–`{subarrowalgebras}` (L468–555) | `ArrowAlgebra.IsNucleus`, `isNucleus_const_himp`, `isNucleus_double_neg`, `isNucleus_pierce`, `ArrowAlgebra.subalgebra` |
| `{simplerdefinitionnotOK}`–`{notstrongarrowalgebra}` (L557–570) | `ArrowStructure.unrestrictedAComb`, `ArrowAlgebra.IsStrong`, `not_mem_unrestrictedAComb_kleene`, `not_isStrong_kleeneArrowAlgebra` |
| `{lambdaterms}`–`{lambda}` (L582–655) | `LambdaTerm`, `ArrowStructure.appSet`, `ArrowStructure.app`, `ArrowStructure.lam`, `AppProp`/`abstraction` lemmas, `LambdaTerm.eval_closed_mem_sep` |
| `{SepApp}`–`{strongalgebrasareimplicativeocas}` (L660–721) | `ArrowAlgebra.IsStrong.app_mem`, `eComb`, `kCombTCA`, `sCombTCA`, `ImplicativeOCA`, `ArrowAlgebra.toImplicativeOCA`, `IsStrong.toLaxCombinatoryPoset` |
| `{combinatoryterm}`–`{lambdacomb}` (L723–785) | `CombTerm`, `CombTerm.eval_mem_sep`, `CombTerm.abstract`, `CombTerm.app_eval_abstract_le`, `LambdaTerm.toCombTerm`, `LambdaTerm.toCombTerm_eval_le` |
| `{strongHeytconstr}` (Prop, L813) | `ArrowAlgebra.vdash`, `ArrowStructure.meetStrong`, `ArrowStructure.joinStrong`, `ArrowAlgebra.IsStrong.preHeytingAlgebra` |
| `{strongarrowtripos}` (Thm, L880–965) | `IsStrong.isSeparator_piUniformSep`, `IsStrong.piUniformPreHeyting`, `IsStrong.arrowTripos` |
| `{CompExt}` (Lemma, L969) | `ArrowAlgebra.existsQuantJoin`, `ArrowAlgebra.existsQuantJoin_adj`, `existsQuantJoin_equiv_existsQuant` |
| `{functional}`–`{partialcanberemoved}` (L982–1028) | `ArrowStructure.IsFunctional`, `ArrowAlgebra.functionalSub`, `functionalSub_isStrong`, `indexedPreorderEquivFunctionalSub`, `iInf_himp_part_mem_sep`, `iInf_part_himp_mem_sep` |
| `{Heytconstr}`–`{arrowtripos}` (L1032–1040) | `ArrowStructure.meet`, `ArrowStructure.join`, `ArrowAlgebra.preHeytingAlgebra`, `ArrowAlgebra.piUniformPreHeyting`, `ArrowAlgebra.arrowTripos` |
| `{equivalentimplicativealgebra}` (Remark, L1046–1054) | `MiquelAtom`, `miquelImplicativeStructure`, `miquelSep`, `ArrowAlgebra.toMiquelImplicativeAlgebra`, `ArrowAlgebra.miquelEquivArrowTripos` |
| `{geometricmorphism}`, `{inclusionoftriposes}` (L1062–1066) | `TriposGeometricMorphism`, `TriposInclusion` |
| `{subtriposfromnucleus}`–`{connectivesinPj}` (L1070–1162) | `subalgebraTriposInclusion`, `not_isSeparator_piUniformSep_diamond`, `piUniformSep_mp_himp`, `subtriposSetTripos`, `subtriposFixedSetTripos` |
| `{binaryimplicative}`–`{Sierpinskiconstruction}`, `{Sierp}` (L1173–1183, L1323–1406) | `ArrowStructure.IsBinaryImplicative`, `SierpinskiPair`, `sierpinskiArrowStructure`, `sierpinskiSep`, `ArrowAlgebra.sierpinski` |
| `{disjnucl}`, `{modificationarrowalg}` (L1189–1197) | `ArrowAlgebra.isNucleus_join_const`, `ArrowAlgebra.modificationNucleus`, `ArrowAlgebra.modification` |
| `{graysonstopos}`, `{MRTequiv}` (L1201–1234) | `GraysonMRPred`, `graysonMRIndexedPreorder`, `graysonMREquivModification`, `graysonMRTripos` |
| `{triposT}`, `{PERtrip}` (L1246–1260) | `ExtMRPred`, `extMRIndexedPreorder`, `extMREquivModification`, `extMRTripos` |
| `{meestripos}`, `{domnucl}` (L1265–1297) | `DeVriesPred`, `deVriesIndexedPreorder`, `EquivalentNuclei`, `kleeneShiftModNucleus`, `sierpinskiRestrictDomNucleus`, `equivalentNuclei_shiftMod_restrictDom` |
| `{arrowalgfordevries}` (Prop, L1299–1303) | `deVriesShiftNucleus`, `deVriesShiftArrowAlgebra`, `deVriesEquivShiftArrowAlgebra`, `deVriesNucleus`, `deVriesEquivArrowAlgebra`, `deVriesTripos` |

## Verification

Verified on a frozen `HEAD` commit with zero `sorry`s using scoped `lake build`, `lean-probe
lint`, `module-system`, and standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

This section records two statement discrepancies identified during the formalization of Benno van
den Berg and Marcus Briet, *"Arrow algebras"* (`arXiv:2308.14096v5`, dated `2025-10-13`, compiled
source `arrow_algebra_revised.tex`). For each item below, we provide
a formalized counterexample verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) together with a sharp repair preserving all downstream constructions and theorems in
the paper. Minor notation slips that do not affect mathematical validity are listed in a final
note.

---

### 1. $\lambda$-Terms Ordered by $\twoheadrightarrow_\beta$ as a Combinatory Algebra (`{examplepca}` item (3))

- **Source location**: `arrow_algebra_revised.tex:243-244`
  (`arXiv:2308.14096v5`, Section 2.2, Example `{examplepca}`, item (3), second claim).
- **Statement discrepancy**: After noting that $\lambda$-terms modulo $\beta$-equivalence form an
  absolute discrete total combinatory algebra, the source states that *"the terms of the lambda
  calculus with $M \le N$ if $M \twoheadrightarrow_\beta N$"* form *"an example of an absolute
  total combinatory algebra"*. Under Definition `{pca}` (`arrow_algebra_revised.tex:198-205`,
  where `v5` already relaxed the $\km$-axiom to $\km a b \le a$), raw multi-step
  $\beta$-reduction $\twoheadrightarrow_\beta$ (`MultiBeta`) on `UntypedLambda` is only a preorder,
  not a partial order: the terms `omegaLoop := (λ x. (λ y. y) (x x)) (λ x. (λ y. y) (x x))` and
  `omegaStep := (λ y. y) (omegaW omegaW)` are syntactically distinct and mutually reduce in one
  step (`omegaLoop →β omegaStep` and `omegaStep →β omegaLoop`), violating antisymmetry. Moreover,
  even on the poset reflection `BetaPreorderQuot := Antisymmetrization UntypedLambda MultiBeta`, the
  strict equality $(\km a) b = a$ (required by `PaperLib`'s `PartialCombinatoryAlgebra`) fails
  because $(\km \cdot [x_0]) \cdot [x_0]$ strictly precedes $[x_0]$.
- **Disproof theorems** (`Papers/arxiv_2308_14096/LambdaTermPCA.lean`, standard Lean axioms):
  - `Papers.arxiv_2308_14096.not_antisymm_multiBeta`: `¬ Std.Antisymm MultiBeta`.
  - `Papers.arxiv_2308_14096.not_exists_partialOrder_multiBeta`: `IsEmpty { po : PartialOrder
    UntypedLambda // ∀ x y, po.le x y ↔ MultiBeta x y }`.
  - `Papers.arxiv_2308_14096.not_exists_kComb_eq_betaPreorderQuot` and
    `Papers.arxiv_2308_14096.betaPreorderApp_kTerm_var_lt`.
  - `Papers.arxiv_2308_14096.isEmpty_pca_betaPreorderQuot`: `IsEmpty { P :
    PartialCombinatoryAlgebra BetaPreorderQuot // ∀ x y, P.app x y = Part.some (betaPreorderApp x
    y) }`.
- **Non-vacuity and sharp repair**:
  1. The first part of `{examplepca}`(3) ($\lambda$-terms modulo $\beta$-equivalence) is verified
     faithfully via `Papers.arxiv_2308_14096.betaQuotPCA` (a nontrivial absolute discrete total
     PCA, using Takahashi's complete development proof of Church–Rosser
     `isChurchRosser_betaStep`).
  2. Modeling `{pca}`'s `v5` inequality $(\km a) b \le a$ via `Papers.arxiv_2308_14096.LaxCombinatoryPoset`
     shows that the poset reflection `BetaPreorderQuot` is a genuine nontrivial total absolute
     `LaxCombinatoryPoset` (`instLaxCombinatoryPosetBetaPreorderQuot`,
     `instNontrivialBetaPreorderQuot`), inducing implicative, downset arrow, and PER arrow algebras
     (`betaPreorderQuotImplicativeAlgebra`, `betaPreorderQuotDownSetArrowAlgebra`,
     `betaPreorderQuotPERArrowAlgebra`).

---

### 2. Uniform Subset $S^I$ on $A^I$ for General Arrow Algebras (`arrow_algebra_revised.tex:880-885, 1093`)

- **Source location**: `arrow_algebra_revised.tex:880-885`
  (Section 5.2, prose introducing $S^I$ before `{strongarrowtripos}`) and
  `arrow_algebra_revised.tex:1093` (Section 6, proof of Proposition `{subtriposfromnucleus}`).
- **Statement discrepancy**: While Theorem `{strongarrowtripos}` (`arrow_algebra_revised.tex:887-889`)
  explicitly assumes a strong arrow algebra (`IsStrong.isSeparator_piUniformSep`), the prose at
  lines `880-885` still states for a general arrow structure and separator $S$ that *"we can define
  two separators on $A^I$"* (including $S^I$), and line `1093` in the proof of
  `{subtriposfromnucleus}` for an arbitrary arrow algebra $A$ still asserts that $j^X = j \circ -$
  is a nucleus on $A^X$ with separator $S^X$. When $A$ is not strong, $S^I$ (`piUniformSep`) is
  upwards closed and contains ${\bf k}^I$, ${\bf s}^I$, and ${\bf a}^I$, yet is **not** closed
  under unrestricted modus ponens: from $\bigcurlywedge_i (\varphi(i) \to \psi(i)) \in S$ and
  $\bigcurlywedge_i \varphi(i) \in S$, ${\bf a} \in S$ only yields $\bigcurlywedge_i \psi(i) \in S$
  when each $\psi(i)$ is an implication (or a $\partial$-term).
- **Disproof theorem** (`Papers/arxiv_2308_14096/ArrowCombinators.lean`, standard Lean axioms):
  - `Papers.arxiv_2308_14096.not_isSeparator_piUniformSep_diamond`: for the four-element diamond
    complete lattice `Diamond4` (`bot < left, right < top`, with `left ⊓ right = bot`, and
    `himp x y` defined to equal `left` whenever `x = bot` or `y ≠ bot`, and `bot` when `x ≠ bot`
    and `y = bot`) and separator `S = {left, right, top}` (`diamondArrowAlgebra`, verified to be a
    genuine `ArrowAlgebra.{0}`), the uniform subset `diamondArrowAlgebra.piUniformSep (Fin 2)`
    fails modus ponens on $\varphi = (\mathrm{left}, \mathrm{left})$ and
    $\psi = (\mathrm{left}, \mathrm{right})$: $\bigcurlywedge_i \varphi(i) = \mathrm{left} \in S$
    and $\bigcurlywedge_i (\varphi(i) \to \psi(i)) = \mathrm{left} \in S$, whereas
    $\bigcurlywedge_i \psi(i) = \mathrm{bot} \notin S$.
- **Sharp repair**:
  - `Papers/arxiv_2308_14096/ArrowCombinators.lean` proves `piUniformSep_mem_of_sep`,
    `piUniformSep_mp_himp`, `piUniformSep_mp_part`, and `piUniformSep_mp_iInf_himp`: $S^I$ is
    closed under modus ponens whenever the consequent is pointwise an implication, a $\partial$-term,
    or an indexed infimum of implications.
  - `Papers/arxiv_2308_14096/Subtriposes.lean` proves Proposition `{subtriposfromnucleus}`
    (`ArrowAlgebra.subalgebraTriposInclusion`), `{nucltripagain}`, `{nucltripagainplus}`, and
    `{connectivesinPj}` for arbitrary `ArrowAlgebra`s directly via `subalgebra_piUniformPreHeyting_le_iff`,
    `sep_closed_under_limited_mp`, `bComb_mp`, and `ArrowAlgebra.IsNucleus` laws
    (`map_himp_himp_sep`, `j_sInf_le`, `j_iInf_le`) without invoking $S^X$ as a full separator on
    $A^X$.

---

### Minor Notation Notes

The following minor notation slips in `arrow_algebra_revised.tex`
do not alter the mathematical statements and are formalized under their clear intended meanings:

- `arrow_algebra_revised.tex:1246, 1249, 1251` (`{triposT}`): writes $(R, S) \in {\rm PER}(K_1)$
  for $(R, S) \in {\rm PER}(K_1)^2$, omits $(r, r) \in \dots$ in diagonal separator membership, and
  writes $\Sigma^X$ for $\Sigma_T^I$.
- `arrow_algebra_revised.tex:1267, 1268` (`{meestripos}`): writes $\Sigma^I$ for $\Sigma_V^I$ and
  $\beta_0(x)$ for $\beta_0(i)$.

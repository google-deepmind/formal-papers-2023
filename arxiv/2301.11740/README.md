# Implicative Models of Intuitionistic Set Theory (`arXiv:2301.11740v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Samuele Maschio, *Implicative models of intuitionistic set theory* (`arXiv:2301.11740v1`), constructing implicative $\mathbb{A}$-valued set-theoretic universes $\mathbf{W} = W_\kappa^{\mathbb{A}}$ in $\mathbf{IZF}$ and $\mathbf{ZF}$ and embedding them as internal $\mathcal{L}_\in$-models in elementary toposes arising from set-based triposes.

## Source & Attribution

- **Title**: *Implicative models of intuitionistic set theory*
- **Author(s)**: Samuele Maschio
- **Copyright**: Copyright © 2023 Samuele Maschio (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11740 (`arXiv:2301.11740v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Pinned source**: `IMPLICATIVESETMODELversionesemplificata.tex` (`arXiv:2301.11740v1`, 2023-01-27).
- **Explicit set-theoretic hypotheses**: The construction of $\mathbf{W} = W_\kappa^{\mathbb{A}}$ and **Theorem 5.1** take an explicit strongly inaccessible cardinal hypothesis `κ.IsInaccessible` and cardinality bound `#A < κ`. **Corollary 5.2** takes Tarski's inaccessible cardinal axiom (`∀ κ' : Cardinal.{u}, ∃ κ : Cardinal.{u}, κ' < κ ∧ κ.IsInaccessible`) explicitly as a hypothesis. In addition, three unconditional realizations in `Type 1` at `κ := Cardinal.univ.{0, 1}` (Boolean, strictly intuitionistic Heyting, and non-commutative Engeler combinatory realizability) prove non-vacuity without extra cardinal axioms.
- **Repaired Section 4 proof steps**: All main theorems and axiom-validity claims hold as stated; two local Section 4 proof-step expressions (the unswapped symmetry realizer $\boldsymbol{\sigma}$ in Lemma 4.1(3) and the domain of $\gamma_\alpha$ in Powerset) failed as written and were repaired alongside compiling counterexamples documented in [Formalization Notes](#formalization-notes), together with two minor typographical fixes (Lemma 4.1(3) $\in$ vs $\leq$ notation and Section 4.2.4 `e(p ⊤ r))`).

## Module Map

### Supporting Library Modules (`PaperLib/`)

- `PaperLib/SetTheory/CumulativeHierarchy/Reflection.lean` — first-order language `FirstOrder.Language.setTheory` ($\mathcal{L}_\in$) and cumulative hierarchy utilities.
- `PaperLib/SetTheory/CumulativeHierarchy/InaccessibleAxiom.lean` — `Cardinal.IsInaccessible`, `Cardinal.InaccessibleCardinalAxiom`, and `Cardinal.IsInaccessible.univ`.
- `PaperLib/Computability/TypeTheory/CombinatoryAlgebra.lean` — `CombinatoryAlgebra`, `EngelerBasis`, and Engeler's non-commutative graph combinatory algebra.
- `PaperLib/CategoryTheory/Logic/ImplicativeAlgebra.lean` — Miquel's `ImplicativeAlgebra`, $\lambda$-terms `LTerm`, classicality (`IsClassical`), and frame / combinatory algebra instances (`ofFrame`, `ofCombinatoryAlgebra`).
- `PaperLib/CategoryTheory/Logic/TriposToTopos.lean` — set-based triposes (`SetTripos`), tripos isomorphisms (`TriposIso`), the implicative tripos `SetTripos.implicativeTripos`, and the tripos-to-topos category `TriposSet`.
- `PaperLib/CategoryTheory/Logic/TriposLimits.lean` — finite limits, pullbacks, equalizers, and monomorphisms (`restrictObj`, `restrictIncl`) in `TriposSet P`.
- `PaperLib/CategoryTheory/Logic/TriposClassifier.lean` — subobject classifier $\Omega$ in `TriposSet P`.
- `PaperLib/CategoryTheory/Logic/TriposExponential.lean` — exponentials, power objects, `IsElementaryTopos (TriposSet P)`, `TriposIso.toEquivalence`, and Boolean vs. non-Boolean topos separation.
- `PaperLib/CategoryTheory/Logic/ImplicativeCompleteness.lean` — constructive proof of Miquel's tripos completeness theorem (`SetTripos.exists_implicativeTripos_iso`) and classicality/Boolean correspondence.

### Paper Modules (`Papers/arxiv-2301.11740`)

- [`Papers/arxiv_2301_11740/`](Papers/arxiv_2301_11740/) — root umbrella module re-exporting all 12 paper modules below.
- [`IZF.lean`](Papers/arxiv_2301_11740/IZF.lean) — $\mathcal{L}_\in$ formula shorthands and axioms/schemata of $\mathbf{IZF}$ and $\mathbf{ZF}$ (`IZFAxiom`, `izfTheory`, `dneSentence`).
- [`Hierarchy.lean`](Papers/arxiv_2301_11740/Hierarchy.lean) — cumulative hierarchy `wStage`, `u`-small universe `WSet A κ` ($\mathbf{W}$), domains/values (`dom`, `val`, `mkW`), and simultaneous rank-recursive truth values `memVal`, `subsetVal`, and `eqVal`.
- [`Semantics.lean`](Papers/arxiv_2301_11740/Semantics.lean) — positive formulas `IntFormula`, interpretation `IntFormula.eval`, validity `ValidInW`/`SentenceValidInW`, Heyting/realizability characterizations (`validInW_ofFrame_iff`, `validInW_ofCombinatoryAlgebra_iff`), **Lemma 4.1**, **Lemma 4.2**, and the Section 4.1 counterexample (`not_unswappedSigmaTerm_le_eqVal_symm`).
- [`Deduction.lean`](Papers/arxiv_2301_11740/Deduction.lean) — intuitionistic natural deduction `IntILProvable` ($\mathbf{IL}^=$), **Lemma 4.3** (`intILProvable_sound_term`), **Lemma 4.4** (`exMem_eval_equiv`, `allMem_eval_equiv`), and **Corollary 4.5** (`subset_eval_equiv`).
- [`AxiomsBasic.lean`](Papers/arxiv_2301_11740/AxiomsBasic.lean) — validity of $\mathbf{Emp}$, $\mathbf{Ext}$, $\mathbf{Pair}$, $\mathbf{Union}$, and $\mathbf{Pow}$ in $\mathbf{W}$, plus the Section 4.2.5 Powerset counterexample (`exists_unionRestrictSetW_not_mem_dom_powW`).
- [`AxiomsInfinity.lean`](Papers/arxiv_2301_11740/AxiomsInfinity.lean) — Krivine/Church numerals `churchNum`, decision combinator `infDecideComb`, `finW`/`omegaW`, and validity of $\mathbf{Inf}$ (`validInW_infSentence`).
- [`AxiomsSchema.lean`](Papers/arxiv_2301_11740/AxiomsSchema.lean) — validity of $\mathbf{Sep}$ (`validInW_sepSentence`), $\in$-$\mathbf{Ind}$ (`validInW_memIndSentence`), and $\mathbf{Col}$ (`validInW_colSentence`), full `validInW_intIZFTheory`, and classical $\mathbf{ZF}$ equivalence (`validInW_dne`, `validInW_lem`, `lemIntSentence`, `validInW_lemIntSentence`, `validInW_izfTheory_of_isClassical`).
- [`InternalSemantics.lean`](Papers/arxiv_2301_11740/InternalSemantics.lean) — **Theorem 3.1** (`theorem_3_1_miquel`), categorical internal $\mathcal{L}_\in$-models `InternalSetModel`, and subobject semantics (`subobjectInterp`, `intSubobjectInterp`, `SatisfiesInt`, `Satisfies`).
- [`InternalTransport.lean`](Papers/arxiv_2301_11740/InternalTransport.lean) — invariance of internal satisfaction along elementary topos equivalences (`InternalSetModel.mapEquivalence`, `satisfiesInt_mapEquivalence_iff`, `satisfies_mapEquivalence_iff`).
- [`TriposStrictPreds.lean`](Papers/arxiv_2301_11740/TriposStrictPreds.lean) — Heyting-algebra equivalence between `Subobject X` and strict extensional predicates `IsStrictExtPred X` in `TriposSet P`.
- [`TriposTupleBridge.lean`](Papers/arxiv_2301_11740/TriposTupleBridge.lean) — context tuples `tupleObj`, isomorphism `powObjIsoTuple`, and `subobjectToStrictPred` pullback translation lemmas for equality, membership, and quantifiers.
- [`ToposModels.lean`](Papers/arxiv_2301_11740/ToposModels.lean) — Maschio's internal model `wInternalSetModel` in `TriposSet (SetTripos.implicativeTripos A)`, categorical soundness equivalence (`wInternalSetModel_satisfiesInt_iff`, `wInternalSetModel_satisfies_iff`), **Theorem 5.1**, **Corollary 5.2**, and unconditional universe-`1` realizations.

## Source Correspondence

| Source Reference (`arXiv:2301.11740v1`) | Lean Declaration(s) | Module |
|---|---|---|
| Section 2 (lines 33–48): $\mathbf{IZF}$ axioms & schemata | `IZFAxiom`, `izfTheory`, `dneSentence` | `IZF.lean` |
| Section 4.1 (lines 263–265): calculus $\mathbf{IL}^=$ | `IntILProvable` | `Deduction.lean` |
| Section 3, **Theorem 3.1** (`teomiq`, lines 100–102) | `theorem_3_1_miquel` | `InternalSemantics.lean` |
| Section 4 (lines 140–154): $W_\alpha^{\mathbb{A}}$, $\mathbf{W}$, $=_{\mathbf{W}}$, $\subseteq_{\mathbf{W}}$, $\in_{\mathbf{W}}$ | `wStage`, `WSet`, `memVal`, `subsetVal`, `eqVal` | `Hierarchy.lean` |
| Section 4 (lines 155–171): semantics, Heyting & realizability instances | `IntFormula.eval`, `ValidInW`, `validInW_ofFrame_iff`, `validInW_ofCombinatoryAlgebra_iff` | `Semantics.lean` |
| Section 4.1, **Lemma 4.1** (`not`, lines 176–253) | `rhoComb_le_eqVal`, `jComb_le_val_imp_memVal`, `sigmaComb_le_eqVal_symm`, `s1Comb_le`, `s2Comb_le`, `s3Comb_le` | `Semantics.lean` |
| Section 4.1, **Lemma 4.2** (`subfor`, lines 256–261) | `exists_subst_term_int`, `exists_subst_realizer_int` | `Semantics.lean` |
| Section 4.1, **Lemma 4.3** (`sound_il`, lines 263–274) | `intILProvable_sound_term`, `intILProvable_single_entails` | `Deduction.lean` |
| Section 4.1, **Lemma 4.4** (`rest`, lines 276–295) | `exMem_eval_equiv`, `allMem_eval_equiv` | `Deduction.lean` |
| Section 4.1, **Corollary 4.5** (`sub`, lines 296–298) | `subset_eval_equiv` | `Deduction.lean` |
| Sections 4.2.1–4.2.5: $\mathbf{Emp}$, $\mathbf{Ext}$, $\mathbf{Pair}$, $\mathbf{Union}$, $\mathbf{Pow}$ | `validInW_empSentence`, `validInW_extSentence`, `validInW_pairSentence`, `validInW_unionSentence`, `validInW_powSentence` | `AxiomsBasic.lean` |
| Section 4.2.6: $\mathbf{Inf}$ via Krivine/Church numerals | `churchNum`, `infDecideComb`, `finW`, `omegaW`, `validInW_infSentence` | `AxiomsInfinity.lean` |
| Sections 4.2.7–4.2.9: $\mathbf{Sep}$, $\in$-$\mathbf{Ind}$, $\mathbf{Col}$, $\mathbf{ZF}$ | `validInW_sepSentence`, `validInW_memIndSentence`, `validInW_colSentence`, `validInW_intIZFTheory`, `lemIntSentence`, `validInW_lemIntSentence`, `validInW_izfTheory_of_isClassical` | `AxiomsSchema.lean` |
| Section 5, **Theorem 5.1** (lines 438–443) | `wInternalSetModel`, `wInternalSetModel_satisfiesInt_iff`, `theorem_5_1_izf`, `theorem_5_1_intIL_sound`, `theorem_5_1_zf`, `theorem_5_1_zf_dne`, `theorem_5_1_zf_lem` | `ToposModels.lean` |
| Section 5, **Corollary 5.2** (lines 444–446) | `corollary_5_2`, `corollary_5_2_boolean` | `ToposModels.lean` |
| Non-vacuity realizations at `κ := Cardinal.univ.{0, 1}` | `exists_internalSetModel_bool_universe`, `exists_internalSetModel_heyting_nonclassical_universe`, `exists_internalSetModel_engeler_universe` | `ToposModels.lean` |

## Verification

All modules compile under `lake build` with zero `sorry` and depend exclusively on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), verified by `lake exe axioms --module`, `lake exe runLinter --no-build`, and `lake exe module-system`.

## Formalization Notes

- **Title**: *Implicative models of intuitionistic set theory*
- **Author**: Samuele Maschio
- **Source**: `arXiv:2301.11740v1` (`https://arxiv.org/abs/2301.11740`, 2023)

All main theorems and axiom-validity claims of `arXiv:2301.11740v1` hold as stated. During
formalization on general implicative algebras, two local proof-step expressions in Section 4
required minor repairs; both are documented below together with compiling counterexamples to the
unmodified expressions and the repaired constructions used in the formalization.

### 1. Unswapped product projections in the symmetry realizer $\boldsymbol{\sigma}$ (Section 4.1, Proof of Lemma 4.1(3), line 201)

- **Compiled location**: Section 4.1 (*Useful lemmas*), Lemma 4.1(3) (line 181) and its proof
  (line 201 of `IMPLICATIVESETMODELversionesemplificata.tex`, `arXiv:2301.11740v1`).
- **Source expression**: Line 201 defines the symmetry realizer for
  $\bigwedge_{\alpha,\beta \in \mathbf{W}} (\alpha =_{\mathbf{W}} \beta \to \beta =_{\mathbf{W}} \alpha)$
  (written with $\in$ in place of $\leq$ at line 181) as the unswapped pair-rebuilding $\lambda$-term
  $\boldsymbol{\sigma} := \lambda x.\,\mathbf{p}(\mathbf{p}_1 x)(\mathbf{p}_2 x) \in \Sigma$.
- **Mathematical issue**: By definition (line 152),
  $\alpha =_{\mathbf{W}} \beta := (\alpha \subseteq_{\mathbf{W}} \beta) \times (\beta \subseteq_{\mathbf{W}} \alpha)$.
  Realizing $(\alpha \subseteq_{\mathbf{W}} \beta) \times (\beta \subseteq_{\mathbf{W}} \alpha) \to
  (\beta \subseteq_{\mathbf{W}} \alpha) \times (\alpha \subseteq_{\mathbf{W}} \beta)$ across all
  implicative algebras requires swapping the two product projections; in non-commutative
  implicative algebras induced by nontrivial total combinatory algebras $(R, \cdot)$, the product
  operation $a \times b$ is order-sensitive and $\lambda x.\,\mathbf{p}(\mathbf{p}_1 x)(\mathbf{p}_2 x)$
  does not realize symmetry of $=_{\mathbf{W}}$.
- **Formalized counterexample**: `Papers.arxiv_2301_11740.not_unswappedSigmaTerm_le_eqVal_symm`
  (and `not_unswappedSigmaTerm_le_eqVal_symm_of_nontrivial`) in
  `Papers/arxiv-2301.11740/Semantics.lean` proves that over the combinatory implicative algebra on
  Engeler's graph algebra $\mathcal{P}(\mathrm{EngelerBasis}(\mathsf{PUnit}))$ with any strongly
  inaccessible cardinal $\kappa > |\mathbb{A}|$, the encoding of
  $\lambda x.\,\mathbf{p}(\mathbf{p}_1 x)(\mathbf{p}_2 x)$ (`unswappedSigmaTerm`) is not bounded by
  $\bigwedge_{\alpha,\beta \in \mathbf{W}} (\alpha =_{\mathbf{W}} \beta \to \beta =_{\mathbf{W}} \alpha)$.
- **Formalized repair**: `Papers.arxiv_2301_11740.sigmaTerm` in
  `Papers/arxiv-2301.11740/Semantics.lean` defines
  $\boldsymbol{\sigma} := \lambda x.\,\mathbf{p}(\mathbf{p}_2 x)(\mathbf{p}_1 x)$ (mirroring the
  swapped definition already used inside the proof of items 4–6), and
  `Papers.arxiv_2301_11740.sigmaComb_le_eqVal_symm` proves Lemma 4.1(3) for every implicative
  algebra $\mathbb{A}$.

### 2. Domain of the restricted candidate $\gamma_\alpha$ in Powerset (Section 4.2.5, lines 339 and 358)

- **Compiled location**: Section 4.2.5 (*Powerset*), lines 339–359 of
  `IMPLICATIVESETMODELversionesemplificata.tex` (`arXiv:2301.11740v1`).
- **Source expression**: Line 339 defines the powerset witness $\pi_\alpha \in \mathbf{W}$ with
  domain $A^{\partial_0(\alpha)}$ and constant value $\top$, and for each $\gamma \in \mathbf{W}$
  defines $\gamma_\alpha \in \mathbf{W}$ with domain $\partial_0(\alpha) \cup \partial_0(\gamma)$
  and values $\gamma_\alpha(u) := (u \in_{\mathbf{W}} \alpha) \times (u \in_{\mathbf{W}} \gamma)$,
  asserting at line 358 that $\gamma_\alpha$ belongs to the domain of $\pi_\alpha$.
- **Mathematical issue**: Elements of $\partial_0(\pi_\alpha) = A^{\partial_0(\alpha)}$ are partial
  functions in $\mathbf{W}$ whose domain is $\partial_0(\alpha)$. Whenever
  $\partial_0(\gamma) \not\subseteq \partial_0(\alpha)$ — which occurs even when
  $(\gamma \subseteq_{\mathbf{W}} \alpha) \in \Sigma$, e.g., taking $\alpha = \emptyset$ and
  $\gamma$ with $\partial_0(\gamma) = \{\emptyset\}$ and $\gamma(\emptyset) = \bot$ — the candidate
  with domain $\partial_0(\alpha) \cup \partial_0(\gamma)$ has domain strictly larger than
  $\partial_0(\alpha)$ and therefore does not belong to $\partial_0(\pi_\alpha)$.
- **Formalized counterexample**:
  `Papers.arxiv_2301_11740.exists_unionRestrictSetW_not_mem_dom_powW` (and its specialization
  `exists_unionRestrictSetW_not_mem_dom_powW_ofFrame_bool` on `ImplicativeAlgebra.ofFrame Bool`) in
  `Papers/arxiv-2301.11740/AxiomsBasic.lean` proves that for every implicative algebra $\mathbb{A}$
  and strongly inaccessible cardinal $\kappa > |\mathbb{A}|$, there exist $\alpha, \gamma \in \mathbf{W}$
  such that $(\gamma \subseteq_{\mathbf{W}} \alpha) \in \Sigma$ while the union-domain candidate
  `unionRestrictSetW` does not lie in `dom (powW hκ hA α)`.
- **Formalized repair**: `Papers.arxiv_2301_11740.restrictSetW` in
  `Papers/arxiv-2301.11740/AxiomsBasic.lean` defines $\gamma_\alpha$ with domain $\partial_0(\alpha)$
  and values $\gamma_\alpha(v) := (v \in_{\mathbf{W}} \alpha) \times (v \in_{\mathbf{W}} \gamma)$,
  so $\gamma_\alpha \in \partial_0(\pi_\alpha)$ holds unconditionally; existential elimination on
  $u \in_{\mathbf{W}} \alpha$ for $u \in \partial_0(\gamma)$ establishes
  $\gamma \subseteq_{\mathbf{W}} \gamma_\alpha$, completing the proof of
  `Papers.arxiv_2301_11740.validInW_powSentence` ($\mathbf{W} \vDash \mathbf{Pow}$).

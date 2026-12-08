# Formalization of arXiv:2312.16035 — *On three-valued presentations of classical logic*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On three-valued presentations of classical logic*
- **Author(s)**: Bruno Da Ré, Damian Szmuc, Emmanuel Chemla, Paul Égré
- **Copyright**: Copyright © 2023 Bruno Da Ré, Damian Szmuc, Emmanuel Chemla, Paul Égré (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16035 (`arXiv:2312.16035v1`); DOI: https://doi.org/10.1017/S1755020323000114; *The Review of Symbolic Logic* 17 (2024) 682–704
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

- **Compiled Source**: `revised_version.tex`
- **Root Umbrella**: `Papers/arxiv_2312_16035/` (`Papers.arxiv_2312_16035`)
- **New `PaperLib` Foundation**: `PaperLib.Logic.ManyValued.ThreeValued`
- **Reused Upstream Foundations**: `Mathlib` finite types, cardinals (`Nat.card`, `Fintype.card`), finite sets/orders, and `PaperLib.Order.Lattice.BelnapBilattice` (`KleeneThreeChain`).
- **Verification Scope**: Complete formalization of all compiled theorems, lemmas, and corollaries under standard Lean axioms (`[propext, Classical.choice, Quot.sound]`; zero megatheorems, zero open conjectures).

## Mathematical Overview & Highlights

1. **Three-Valued Foundations & Consequence Lattice (`PaperLib.Logic.ManyValued.ThreeValued`)**:
   - Models truth tables on `KleeneThreeChain` ($\{0, 1/2, 1\}$) with rational order embedding `toRat`, Boolean embedding `fromBool`, $\alpha$-collapsers `collapser`, Fitting's information order `fittingLE`, and setwise chain extrema `setInf` / `setSup`.
   - Defines Boolean normality (`IsBooleanNormal*`), information monotonicity (`IsInfoMonotonic*`), and $\alpha$-collapsibility (`IsCollapsible*`); proves mutual exclusivity of monotonicity and collapsibility for negation, all five intersective mixed consequence relations (`ThreeValuedLogic.ThreeValuedConsequence`: `ss`, `tt`, `st`, `ts`, `ssInterTt`), strict separations on `strongKleeneScheme`, classical **LK** rules, and `isInferentiallyClassical_st_strongKleeneScheme`.
2. **Hyper-Classicality, Truth-Table Cells & Monotonic Matrix Characterization (`HyperClassical.lean`)**:
   - Formalizes hyper-classical operations (`IsHyperClassical*`) and strict inclusion inside Boolean-normal schemes (`exists_isHyperClassical_not_isBooleanNormal`).
   - Proves exact 21-cell truth-table `↔` equivalences matching all five figures (`isBooleanNormal_and_isMonotonic_iff_cells`, `isTruthCollapsible_iff_cells`, `isFalsityCollapsible_iff_cells`, `isBooleanNormal_and_isTruthCollapsible_iff_cells`, `isBooleanNormal_and_isFalsityCollapsible_iff_cells`).
   - Formalizes Appendix C: adjacency no-opposite-classical-values necessity (Fact C.1) and the biconditional monotonic matrix characterization for arbitrary Boolean-normal binary operators (`isInfoMonotonicBinary_iff_noAdjacentOneZero_of_isBooleanNormalBinary`), plus sharpness witnesses (`strongKleeneScheme` meet/join and asymmetric `lispConj`).
3. **Pure & Negative Consequence Relations (`PureConsequence.lean`)**:
   - Proves rational inf/sup equivalence for `ss ∩ tt`, vacuous classicality on empty atom domains (`P = Empty`), universal non-classicality of `ts` (Theorem 3.1) and `ss ∩ tt` (even in single-conclusion fragments), common inclusion lemmas (Lemmas A.1, A.2, A.3), and the exact `ss`/`tt` characterizations (Theorems 3.3, 3.4) with concrete `ℕ`-domain separation witnesses against `st`.
4. **Mixed Consequence `st`, Formalization Note 1 & Literature Schemes (`MixedConsequence.lean`)**:
   - Exhibits disproofs (`constantBotScheme`, `constantTopScheme`) refuting Lemma A.4 without Boolean normality (`not_lemma_monotonic_unrepaired`), and proves the repaired inclusion (`schemeEntails_st_of_classicalEntails_of_isMonotonic`).
   - Completes the full `st` characterization (Theorem 3.5, `isInferentiallyClassical_st_iff`) for `[Nontrivial P]`, proves `[Nontrivial P]` sharpness on `Unit` (`unitStCounterexampleScheme`), certifies `weakKleeneScheme`, `lispScheme`, `cantwellScheme`, and `falsityNormalScheme`, and formalizes Cantwell's four-connective conditional system `(cantwellScheme, cantwellCondOp)` under `tt` vs `st` vs `strongKleeneScheme`.
5. **Exact Scheme Counts & Naive Truth (`SchemeCounting.lean`)**:
   - Proves exact `Fintype.card` counts: total schemes `3 ^ 21`, `ss` classical (`8192`), `tt` classical (`8192`), Boolean-normal monotonic (`16`), Boolean-normal truth-collapsible (`256`), Boolean-normal falsity-collapsible (`256`), combined collapsible (`512`), and combined `st`-classical (`528`), plus `Nat.card` domain sharpness (`Empty` vs `Unit` vs `[Nontrivial P]`) and the Footnote 6 negation fixed-point dichotomy for naive truth theories.
6. **Gentzen Regularity, Standard **LK** & Constant-Expressive Uniqueness (`GentzenRegularity.lean`, `StandardLK.lean`, `ConstantExpressiveLK.lean`)**:
   - Formalizes arbitrary $n$-ary signature formulas `PropositionalGenFormula`, Disproofs A (`decoupledNegEntails`) and B (`infExtraEntails`), and the finite-sequent repaired characterizations of Lemma B.2 (`gentzen_regular_classical_finite_iff`) and Lemma 4.1 (`hasStandardLKRulesFinite_iff_classical_finite`), together with Appendix B Remarks 1–3 (`{¬, ↔}` functional incompleteness, swapped connective naming, atomic structural rules).
   - Proves constant-expressive **LK** uniqueness (`strongKleeneScheme` is the unique scheme among all `3 ^ 21` supporting constant-expressive **LK** under `st` or `ts`, `natCard_hasConstLKRules_eq_one = 1`), Cut failure under constant-expressive `st`, and universal failure of general Definition B.1 negation regularity under `ss ∩ tt`.

## Source-to-Lean Correspondence

All declarations defined in `Papers/arxiv_2312_16035/*.lean` live inside `namespace Papers.arxiv_2312_16035` (with `PropositionalGenFormula.*`, `CondPropositionalFormula.*`, and `ConstPropositionalFormula.*` nested inside `Papers.arxiv_2312_16035`), while foundational definitions in `PaperLib.Logic.ManyValued.ThreeValued` live in `KleeneThreeChain` and `ThreeValuedLogic`.

| Paper Item (`revised_version.tex`) | Lean Module(s) | Key Declarations |
| :--- | :--- | :--- |
| Sec. 1–2, Fig. 1, Consequence Relations (Fig. 2), Orders (Fig. 3), Properties (Definitions 2.2, 2.3, Collapsibility), Schemes | `PaperLib.Logic.ManyValued.ThreeValued`, `PureConsequence.lean`, `StandardLK.lean` | `KleeneThreeChain.collapser`, `KleeneThreeChain.fittingLE`, `KleeneThreeChain.IsBooleanNormal*`, `KleeneThreeChain.IsInfoMonotonic*`, `KleeneThreeChain.IsCollapsible*`, `ThreeValuedLogic.ThreeValuedScheme`, `ThreeValuedLogic.ThreeValuedConsequence`, `ThreeValuedLogic.schemeEntails`, `schemeEntails_ssInterTt_iff_toRat_setInf_le_toRat_setSup`, `HasStandardLKRules` |
| Sec. 2, Hyper-classicality Footnote & Truth-Table Cell Figures (Figs. 4–8) | `HyperClassical.lean` | `IsHyperClassical*`, `isHyperClassical_of_isBooleanNormal`, `isBooleanNormal_and_isMonotonic_iff_cells`, `isTruthCollapsible_iff_cells`, `isFalsityCollapsible_iff_cells`, `isBooleanNormal_and_isTruthCollapsible_iff_cells`, `isBooleanNormal_and_isFalsityCollapsible_iff_cells` |
| Sec. 3.1, Theorem 3.1 & Theorem 3.2 (`ss ∩ tt`) | `PureConsequence.lean`, `PaperLib.Logic.ManyValued.ThreeValued` | `not_isInferentiallyClassical_ts_witness`, `isInferentiallyClassical_ts_iff_isEmpty`, `not_isInferentiallyClassical_ssInterTt_witness`, `not_lem_and_explosion_ssInterTt`, `not_singleConclusion_classical_ssInterTt`, `isInferentiallyClassical_ssInterTt_iff_isEmpty` |
| Sec. 3.2 & App. A.1–A.4, Theorem 3.3, Theorem 3.4, Lemmas A.1, A.2, A.3, A.9, A.12 | `PureConsequence.lean` | `classicalEntails_of_schemeEntails_of_isBooleanNormal`, `schemeEntails_of_classicalEntails_of_isFalsityCollapsible`, `schemeEntails_of_classicalEntails_of_isTruthCollapsible`, `isInferentiallyClassical_ss_iff`, `isInferentiallyClassical_tt_iff`, `falsityCollapsibleNonNormalScheme_sep_st_nat`, `truthCollapsibleNonNormalScheme_sep_st_nat` |
| Sec. 3.2 & App. A.2, Theorem 3.5, Lemma A.4 (note 1), Theorem A.5, Lemma A.6, Lemma A.7, Theorem A.8, Sec. 2/4.2 Literature & Cantwell Conditional | `MixedConsequence.lean` | `not_lemma_monotonic_unrepaired`, `schemeEntails_st_of_classicalEntails_of_isMonotonic`, `st_classical_three_cases`, `isInferentiallyClassical_st_iff`, `unitStCounterexampleScheme_classical_unit_not_monotonic_or_collapsible`, `isInferentiallyClassical_st_weakKleeneScheme`, `isInferentiallyClassical_st_lispScheme`, `isInferentiallyClassical_tt_cantwellScheme`, `isInferentiallyClassical_st_cantwellScheme`, `condSchemeEntails_tt_cantwell_iff_classicalCondEntails`, `not_condClassical_strongKleene_cantwellCondOp` |
| Sec. 3.2–4.2, Exact Counts (`8192`, `8192`, `16`, `256`, `256`, `512`, `528`), Footnote 6 Naive Truth | `SchemeCounting.lean` | `card_threeValuedScheme`, `card_isFalsityCollapsible`, `card_isTruthCollapsible`, `card_isBooleanNormal_and_isMonotonic`, `card_isBooleanNormal_and_isTruthCollapsible`, `card_isBooleanNormal_and_isFalsityCollapsible`, `card_isBooleanNormal_and_isCollapsible`, `card_isBooleanNormal_and_isMonotonic_or_isCollapsible`, `natCard_isInferentiallyClassical_st`, `natCard_isInferentiallyClassical_st_unit_gt`, `exists_negOp_fixedPoint_of_isBooleanNormal_of_isMonotonic`, `negOp_ne_self_of_isCollapsible` |
| Sec. 4.1 & App. B, Definition B.1, Lemma B.2, Lemma 4.1, Remarks 1–3, Constant-Expressive **LK** Uniqueness & `ss ∩ tt` Failure | `GentzenRegularity.lean`, `StandardLK.lean`, `ConstantExpressiveLK.lean` | `PropositionalGenFormula.IsGentzenRegularFor`, `PropositionalGenFormula.GentzenRuleConsistent`, `PropositionalGenFormula.gentzen_regular_classical_finite_iff`, `PropositionalGenFormula.canonicalConclRules_zero_top`, `PropositionalGenFormula.not_exists_classical_eq_decoupledNegEntails`, `hasStandardLKRulesFinite_iff_classical_finite`, `not_classical_eq_infExtraEntails`, `PropositionalGenFormula.not_exists_iffNeg_eval_eq_conj`, `PropositionalGenFormula.stdOp_conj_eq_or_of_swapped_lk`, `PropositionalGenFormula.atomic_cut_of_atomicOverlap`, `hasConstLKRules_iff_eq_strongKleeneScheme`, `natCard_hasConstLKRules_eq_one`, `not_constNegGentzenRegular_of_isBooleanNormal` |
| App. C, Fact C.1 & Untitled Binary Monotonic Matrix Fact | `HyperClassical.lean` | `UnaryNoAdjacentOneZero`, `BinaryNoAdjacentOneZero`, `unaryNoAdjacentOneZero_of_isInfoMonotonicUnary`, `binaryNoAdjacentOneZero_of_isInfoMonotonicBinary`, `exists_unaryNoAdjacentOneZero_not_isInfoMonotonicUnary`, `isInfoMonotonicBinary_iff_noAdjacentOneZero_of_isBooleanNormalBinary`, `exists_noAdjacentOneZero_mid_bottom_not_isInfoMonotonicBinary`, `lispConj_isBooleanNormalBinary_and_matrix` |

## Module Breakdown

| Module | Lines |
| :--- | ---: |
| `PaperLib/Logic/ManyValued/ThreeValued.lean` | 1,011 |
| `Papers/arxiv_2312_16035/HyperClassical.lean` | 675 |
| `Papers/arxiv_2312_16035/PureConsequence.lean` | 826 |
| `Papers/arxiv_2312_16035/MixedConsequence.lean` | 963 |
| `Papers/arxiv_2312_16035/SchemeCounting.lean` | 589 |
| `Papers/arxiv_2312_16035/GentzenRegularity.lean` | 1,002 |
| `Papers/arxiv_2312_16035/StandardLK.lean` | 831 |
| `Papers/arxiv_2312_16035/ConstantExpressiveLK.lean` | 914 |
| `Papers/arxiv_2312_16035/` *(umbrella)* | 123 |
| **Total (`Papers/arxiv_2312_16035*`)** | **5,923** |
| **Total including `ThreeValued.lean`** | **6,934** |

## Formalization Notes

Two source discrepancies (1: missing Boolean normality hypothesis in Lemma A.4; 2a: uncoupled `(\mathcal{B}^p, \mathcal{B}^c)` rules in Definition B.1; 2b: unbounded infinite `Set` sequents in Lemma B.2 and Lemma 4.1) are documented below with compiling Lean 4 counterexamples and repaired theorems.

These notes record missing side conditions and statement discrepancies identified in
`revised_version.tex` (*On three-valued presentations of classical
logic*, Bruno Da Ré, Damian Szmuc, Emmanuel Chemla, and Paul Égré; DOI
`10.1017/S1755020323000114`). Each entry provides: (1) the exact source location, (2) a
mathematical explanation of the counterexample, (3) compiling Lean 4 counterexamples satisfying all
remaining stated hypotheses, and (4) the corresponding repaired theorem(s).

---

### 1. Missing Boolean-normality hypothesis in Appendix A Lemma A.4 (Section A.2, lines 813–815)

1. **Source location**: `revised_version.tex`, Appendix A.2, Lemma A.4 (lines 813–815; proof lines 816–860).
2. **Counterexample explanation**: Lemma A.4 asserts literally: *"Let $\mathbf{X}$ be a three-valued scheme. If $\mathbf{X}$ is monotonic, then $\vDash_{2} \subseteq \vDash^{st}_{\mathbf{X}}$."* Unlike the preceding Lemmas A.2 and A.3 (where collapsibility determines classical behavior on $\{0, 1\}$ automatically), information monotonicity $\le_{\mathrm{I}}$ imposes no constraint tying truth-table outputs on $\{0, 1\} = \{\mathtt{bot}, \mathtt{top}\}$ to the classical Boolean connectives.
   - Let `constantBotScheme` be the constant-`bot` scheme ($\neg x = \mathrm{bot}$, $x \wedge y = \mathrm{bot}$, $x \vee y = \mathrm{bot}$) and let `constantTopScheme` be the constant-`top` scheme ($\neg x = \mathrm{top}$, $x \wedge y = \mathrm{top}$, $x \vee y = \mathrm{top}$). Both schemes are information-monotonic because constant maps trivially preserve $\le_{\mathrm{I}}$, yet both fail Boolean normality.
   - Whenever the atom type $P$ is nonempty (take $p : P$):
     - Under `constantBotScheme`, $\emptyset \vDash_2 \{p, \neg p\}$ holds classically, whereas under `st` every valuation satisfies $\emptyset$ vacuously while both $p$ and $\neg p$ evaluate to undesignated `.bot` under $v(p) = \mathtt{bot}$.
     - Under `constantTopScheme`, $\{p, \neg p\} \vDash_2 \emptyset$ holds classically, whereas under `st` the valuation $v(p) = \mathtt{top}$ makes both $p$ and $\neg p$ evaluate to `.top`, leaving the empty conclusion set unsatisfied.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2312_16035/MixedConsequence.lean`):
   - `Papers.arxiv_2312_16035.constantBotScheme`, `Papers.arxiv_2312_16035.isMonotonic_constantBotScheme`, `Papers.arxiv_2312_16035.not_classicalEntails_subset_st_constantBotScheme`
   - `Papers.arxiv_2312_16035.constantTopScheme`, `Papers.arxiv_2312_16035.isMonotonic_constantTopScheme`, `Papers.arxiv_2312_16035.not_classicalEntails_subset_st_constantTopScheme`
   - `Papers.arxiv_2312_16035.not_lemma_monotonic_unrepaired`
4. **Repaired theorem** (`Papers/arxiv_2312_16035/MixedConsequence.lean`):
   - `Papers.arxiv_2312_16035.schemeEntails_st_of_classicalEntails_of_isMonotonic` (adding the Boolean-normality hypothesis `hbn : X.IsBooleanNormal`), which combines with `Papers.arxiv_2312_16035.classicalEntails_of_schemeEntails_of_isBooleanNormal` (`PureConsequence.lean`) to yield Theorem A.5 (`Papers.arxiv_2312_16035.isInferentiallyClassical_st_of_isBooleanNormal_and_isMonotonic_or_isCollapsible`).

---

### 2. Uncoupled `(Bᵖ, Bᶜ)` rules in Definition B.1 and infinite sequents in Lemma 4.1 / Lemma B.2 (Section 4.1 & Appendix B, lines 708–711 & 1274–1311)

1. **Source location**: `revised_version.tex`, Section 4.1 Lemma 4.1 (lines 708–711) and Appendix B Definition B.1 (lines 1274–1289) and Lemma B.2 (lines 1293–1311).
2. **Counterexample explanations (two independent discrepancies)**:
   - **Discrepancy A — Uncoupled premise/conclusion rule sets `(Bᵖ, Bᶜ)` in Definition B.1**: Definition B.1 defines an $n$-ary connective $C$ to be Gentzen-regular for $\vdash$ if *some* $\mathcal{B}^p$ characterizes $\Gamma, C(F_1,\dots,F_n) \vdash \Delta$ and *some* $\mathcal{B}^c$ characterizes $\Gamma \vdash C(F_1,\dots,F_n), \Delta$, without requiring $(\mathcal{B}^p, \mathcal{B}^c)$ to consistently match any single classical truth function $g(C) : \{0, 1\}^n \to \{0, 1\}$. Over the standard connective signature `StdOp = {neg, conj, disj}`, define `decoupledNegEntails` by evaluating `.neg φ` as `φ` inside premises (`decoupledNegPremEval`) and as constant `1` inside conclusions (`decoupledNegConclEval`), while evaluating `∧` and `∨` classically on both sides. Then `decoupledNegEntails` satisfies full `AtomicOverlap` on all atomic sequents and satisfies literal `IsGentzenRegular` on arbitrary `Set` sequents for every connective ($\mathcal{B}^p_{\neg} = \{(\{0\}, \emptyset)\}$, $\mathcal{B}^c_{\neg} = \emptyset$). Yet whenever $P$ is nonempty (take $p : P$), both $\{\neg p\} \vdash \{p\}$ and $\emptyset \vdash \{\neg p\}$ hold in `decoupledNegEntails`, making agreement with `classicalGenEntails g` impossible for *every* classical truth-table assignment `g`, even restricted to finite sequents.
   - **Discrepancy B — Unbounded infinite `Set` sequents in Lemma B.2 and Lemma 4.1**: Both lemmas are stated for arbitrary *sets* of formulas $\Gamma, \Delta$ (`Set`), and the proof in Appendix B relies on *"induction on the complexity of the formulae involved ... Eliminating connectives one after the other ... until no more reduction is possible."* When $\Gamma$ or $\Delta$ contains infinitely many compound formulas (and no compactness assumption is made on $\vdash$), stepwise elimination does not terminate. Define `infExtraEntails Γ Δ` on `ThreeValuedLogic.PropositionalFormula P` to hold whenever $\Gamma$ contains infinitely many non-atomic formulas, $\Delta$ contains infinitely many non-atomic formulas, or $\Gamma \vDash_2 \Delta$. Adding or removing a single compound formula preserves infinitude of non-atomic formulas, so `infExtraEntails` satisfies full `AtomicOverlap` on all atomic sequents and all six bidirectional **LK** rules (`HasStandardLKRules`) on arbitrary `Set` sequents. Yet whenever $P$ is nonempty (take $p : P$), taking $\Gamma = \{\neg^{2(k+1)} p \mid k \in \mathbb{N}\}$ and $\Delta = \emptyset$ yields `infExtraEntails Γ ∅` while `ThreeValuedLogic.PropositionalFormula.classicalEntails Γ ∅` fails under $v(p) = \mathtt{true}$.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2312_16035/GentzenRegularity.lean`, `StandardLK.lean`):
   - **Discrepancy A**: `Papers.arxiv_2312_16035.PropositionalGenFormula.decoupledNegEntails`, `Papers.arxiv_2312_16035.PropositionalGenFormula.atomicOverlap_decoupledNegEntails`, `Papers.arxiv_2312_16035.PropositionalGenFormula.isGentzenRegular_decoupledNegEntails`, `Papers.arxiv_2312_16035.PropositionalGenFormula.not_exists_classical_eq_decoupledNegEntails`
   - **Discrepancy B**: `Papers.arxiv_2312_16035.infExtraEntails`, `Papers.arxiv_2312_16035.atomicOverlap_infExtraEntails`, `Papers.arxiv_2312_16035.hasStandardLKRules_infExtraEntails`, `Papers.arxiv_2312_16035.not_classical_eq_infExtraEntails`
4. **Repaired theorems** (`Papers/arxiv_2312_16035/GentzenRegularity.lean`, `StandardLK.lean`):
   - Pairing $(\mathcal{B}^p, \mathcal{B}^c)$ via `Papers.arxiv_2312_16035.PropositionalGenFormula.GentzenRuleConsistent Bp Bc (g c)` (`IsGentzenRegularFor` / `IsGentzenRegularFiniteFor`) and restricting the equivalence to finite sequents ($\Gamma.\mathrm{Finite}$, $\Delta.\mathrm{Finite}$) yields the repaired bidirectional theorems:
     - `Papers.arxiv_2312_16035.PropositionalGenFormula.gentzen_regular_classical_finite_iff` (`GentzenRegularity.lean`, repaired Lemma B.2, including $0$-ary connectives such as $\top$)
     - `Papers.arxiv_2312_16035.hasStandardLKRulesFinite_iff_classical_finite` (`StandardLK.lean`, repaired Lemma 4.1 for standard $\{\neg, \wedge, \vee\}$)
   - The forward direction holds unconditionally for all `Set` sequents (`Papers.arxiv_2312_16035.PropositionalGenFormula.gentzen_regular_of_classical_eq`).

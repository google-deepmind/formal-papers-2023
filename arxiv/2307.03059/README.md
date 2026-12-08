# Explorations in Subexponential Non-Associative Non-Commutative Linear Logic (`arXiv:2307.03059v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the structured classical and intuitionistic non-associative
non-commutative subexponential linear logic calculi, designator theory, syntactic cut elimination,
embedding soundness and completeness, and associativity and additive-zero incompleteness results of
Eben Blaisdell, Max I. Kanovich, Stepan L. Kuznetsov, Elaine Pimentel, and Andre Scedrov
(`arXiv:2307.03059v2`). All declarations live in `namespace Papers.arxiv_2307_03059` and are
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
additional axioms, megatheorems, or open-conjecture hypotheses.

## Formalization Notes

Notes on two compiled statements in Eben Blaisdell, Max I. Kanovich, Stepan L. Kuznetsov, Elaine
Pimentel, and Andre Scedrov, *"Explorations in Subexponential non-associative non-commutative
Linear Logic (extended version)"* (`arXiv:2307.03059v2`), together with the corresponding Lean 4
counterexamples and amended formulations under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

### 1. Additive Top Unit $\top$ in the Formula Counter and Intuitionistic Polarization

- **Compiled location**: `classical-AMSLO23-arxiv.tex`, Section 3, Definition
  of $\natural(A)$ (lines 998–1016), Lemma 3.3 (lines 1030–1032), and Lemma 3.4 (*Intuitionistic
  Polarization*, lines 1040–1045).
- **Statement in `arXiv:2307.03059v2`**:
  - The intuitionistic syntax (`classical-AMSLO23-arxiv.tex`, lines 664 and 677) includes the
    additive unit $\top$ with $\widehat{\top} :\equiv \top$ and $\widehat{\top}^\perp = 0$.
  - The recursive table for the integer counter $\natural(A)$ (lines 1001–1010) omits clauses for
    $\top$ and $0$; for Lemma 3.2 ($\natural(\widehat{C}) = 0$ and
    $\natural(\widehat{C}^\perp) = 1$ for every intuitionistic formula $C$, lines 1020–1022) to
    hold on $C = \top$, one must set $\natural(\top) := 0$ and $\natural(0) := 1$.
  - Lemma 3.3 states that if $\Rightarrow \Gamma$ is a provable sequent with $n$ formulae all of
    the form $\widehat{C}$ or $\widehat{C}^\perp$, then $\sum_{A \in \Gamma} \natural(A) = n - 1$,
    and Lemma 3.4 deduces that $\Rightarrow \Gamma$ contains a single formula of the form
    $\widehat{C}$ (intuitionistic polarizability).
- **Observation and compiling counterexample**:
  Because the $(\top)$ axiom $\Rightarrow \Theta\{\top\}$ (`classical-AMSLO23-arxiv.tex`, Figure 1,
  line 255) allows arbitrary passive formulae in $\Theta$, $\Theta$ may contain additional
  positively translated formulae $\widehat{D}$ with $\natural(\widehat{D}) = 0$. Specifically, for
  any atomic proposition $p$ and any $\mathsf{SDML}$ signature $\Sigma$, the two-formula sequent
  $\Rightarrow (p, \top) = (\widehat{p}, \widehat{\top})$ is cut-free provable in
  $\mathsf{CacLL}_\Sigma$ via $(\top)$, has $n = 2$ formulae both of the form $\widehat{C}$, yet
  satisfies $\sum_{A \in \Gamma} \natural(A) = 0 \ne 1 = n - 1$ and contains two positive formulae
  rather than one (`Papers.arxiv_2307_03059.polarization_top_counterexample` in
  `Papers/arxiv_2307_03059/Polarization.lean`).
- **Formalization**:
  1. For the full language including $\top$, every provable sequent $\Rightarrow \Gamma$ whose
     formulae are all of the form $\widehat{C}$ or $\widehat{C}^\perp$ satisfies the sharp upper
     bound $\sum_{A \in \Gamma} \natural(A) \le n - 1$
     (`Papers.arxiv_2307_03059.ctrTree_le_leafCount_sub_one`), and hence contains at least one
     positively translated formula (`Papers.arxiv_2307_03059.not_cacllCutFree_all_ntrans` and
     `Papers.arxiv_2307_03059.not_cacllCutFree_mergeRight_ntrans`). Because the two impossible
     $(\otimes)$ subcases in the completeness proof (`appendices.tex`, lines 832–846) both have a
     premise $\Rightarrow (\widehat{\Delta}^\perp, \widehat{B}^\perp)$ consisting solely of
     negatively translated formulae, this upper bound suffices without restricting $\top$, so
     Lemma 3.5, Theorem 3.1, and Theorem 3.2 hold for the full intuitionistic language including
     $\top$.
  2. On the $\top$/$0$-free fragment (`ClassForm.TopZeroFree` / `IntForm.TopFree`), exact equality
     $\sum_{A \in \Gamma} \natural(A) = n - 1$ and intuitionistic polarizability hold as stated
     (`Papers.arxiv_2307_03059.ctrTree_eq_leafCount_sub_one_of_topZeroFree` and
     `Papers.arxiv_2307_03059.isIntPolarizable_of_cacllCutFree_of_topZeroFree`).

### 2. Direction of the Associativity Incompleteness Witness Formula in Section 3.1

- **Compiled location**: `classical-AMSLO23-arxiv.tex`, Section 3.1 (*Incompleteness with
  Associativity*, lines 1334–1352).
- **Statement in `arXiv:2307.03059v2`**:
  Lines 1335–1338 display the formula
  $((a \otimes b) \otimes {!^a c}) \to (a \otimes (b \otimes {!^a c}))$, describing it as encoding
  the converse to rule $(\mathsf{A2})$ of $\mathsf{acLL}$ and asserting that it has no cut-free
  proof in $\mathsf{acLL}$ while its translation is provable in $\mathsf{CacLL}$ via the derivation
  on lines 1340–1352 (whose step at line 1343 applies $(?\mathsf{A2})$ in the direction of Figure 2,
  line 367, despite being labelled $?\mathsf{A1}$).
- **Observation and compiling counterexamples**:
  In $\mathsf{acLL}$, rule $(\mathsf{A2})$ (`appendices.tex`, line 739; matching $(\mathsf{A2R})$ in
  Section 3.2, line 1372) has premise $\Theta\{(\Delta_1, (\Delta_2, {!^{a2} \Delta_3}))\} \Rightarrow G$
  and conclusion $\Theta\{((\Delta_1, \Delta_2), {!^{a2} \Delta_3})\} \Rightarrow G$. Consequently:
  - When $\mathsf{A2} \in f(a)$, the displayed formula
    $((a \otimes b) \otimes {!^a c}) \to (a \otimes (b \otimes {!^a c}))$ (`assocForwardFormula`) is
    the forward implication licensed by $(\mathsf{A2})$ and is cut-free provable in $\mathsf{acLL}$
    (`Papers.arxiv_2307_03059.assocForward_provable_acll` in
    `Papers/arxiv_2307_03059/Incompleteness.lean`).
  - Conversely, when $f(i) = \{\mathsf{A1}\}$ for all labels $i$ (so $\mathsf{A2} \notin f(a)$), the
    displayed formula is unprovable in $\mathsf{acLL}^+$ and its classical translation is unprovable
    in $\mathsf{CacLL}$, established semantically via a finite residuated non-associative magma
    quantale (`Papers.arxiv_2307_03059.assocForward_not_provable_acllPlus_const_A1` and
    `Papers.arxiv_2307_03059.assocForward_translation_not_provable_cacll_const_A1`).
- **Formalization**:
  The actual converse to $(\mathsf{A2})$ is the reversed implication
  $(a \otimes (b \otimes {!^a c})) \to ((a \otimes b) \otimes {!^a c})$ (`assocConverseFormula`).
  Whenever $\mathsf{A1} \in f(a)$, its classical translation is cut-free provable in
  $\mathsf{CacLL}_\Sigma$ using $(?\mathsf{A1})$
  (`Papers.arxiv_2307_03059.assocConverse_translation_provable_cacll`) and the formula itself is
  cut-free provable in $\mathsf{acLL}^+_\Sigma$ via $(\mathsf{A1R})$
  (`Papers.arxiv_2307_03059.assocConverse_provable_acllPlus`), whereas for every signature
  $\Sigma$ with $\forall i,\, f(i) \subseteq \{\mathsf{A1}, \mathsf{A2}\}$ (including
  $f(a) = \{\mathsf{A1}, \mathsf{A2}\}$), it is unprovable in $\mathsf{acLL}_\Sigma$ even in the
  presence of $(\mathsf{cut})$ (`Papers.arxiv_2307_03059.assocConverse_not_provable_acll` and
  `Papers.arxiv_2307_03059.acll_incomplete_assocConverse`). The dual $(\mathsf{A1})$-converse
  witness $((!^a c \otimes a) \otimes b) \to (!^a c \otimes (a \otimes b))$ (`assocLeftConverseFormula`)
  is likewise formalized (`Papers.arxiv_2307_03059.assocLeftConverse_translation_provable_cacll`
  and `Papers.arxiv_2307_03059.assocLeftConverse_not_provable_acll`).

## Source & Attribution

- **Title**: *Explorations in Subexponential non-associative non-commutative Linear Logic (extended version)*
- **Author(s)**: Eben Blaisdell, Max I. Kanovich, Stepan L. Kuznetsov, Elaine Pimentel, Andre Scedrov
- **Copyright**: Copyright © 2023 Eben Blaisdell, Max I. Kanovich, Stepan L. Kuznetsov, Elaine Pimentel, Andre Scedrov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03059 (`arXiv:2307.03059v2`); arXiv cs.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2307_03059/` — Top-level umbrella re-exporting all modules for
  `arXiv:2307.03059v2`.
- `Papers/arxiv_2307_03059/Syntax.lean` — Section 2 syntax: subexponential structural axioms
  `SubexpAxiom`, simply dependent multimodal linear logic signatures `SDML`, classical formulas
  `ClassForm` with tight involutive negation `ClassForm.neg`, non-empty binary tree structures
  `BinTree`, unit-quotiented structures `Struct`, and single-/two-hole contexts `Ctx`, `Ctx2`.
- `Papers/arxiv_2307_03059/Subexponentials.lean` — Section 2 subexponential contexts and upsets:
  multi-hole contraction contexts `ContractCtx`, question-marked leaf predicates `AllQuestAx` and
  `AllQuestAxStruct`, partial upset operations `upsetClassical` and `upsetClassicalStruct`, and
  Example 2.1 (`ExLabel`, `example_upsetClassical_with_W`, `example_upsetClassical_without_W`).
- `Papers/arxiv_2307_03059/Designator.lean` — Section 2.1 and Appendix A: top-level structural
  equivalence `StructStep`, `StructEquiv`, and `CtxEquiv`; the designator `designate` and reversed
  designator `designateRev`; Lemma 2.1 (`designate_correct`), Lemma 2.2
  (`designate_eq_of_ctxEquiv`), Corollary 2.1 (`structEquiv_right_unique`), non-derivability of
  deep exchange (`not_structEquiv_deep_exch`), and Lemma 2.3 (`Ctx2.designateCtx`,
  `designate_fill1`, `designate_fill1Struct`, `ContractStarCtx.extract_of_not_mem`).
- `Papers/arxiv_2307_03059/ClassicalSystem.lean` — Section 2 (Figures 1 and 2): cut-free and full
  structured calculi `CacLLCutFree` and `CacLL`, structural-equivalence invariance, non-structural
  derivation depth `CacLLRule` and `CacLLDepth`, upset-weakening admissibility, atomic-`init`
  equivalence `cacllCutFree_iff_atomicInit`, the promotion obstruction `example_not_prom_without_W`,
  and Boolean truth-value soundness and syntactic consistency (`CacLL.evalBool_sound`,
  `not_cacll_bot`, `not_cacll_zero`).
- `Papers/arxiv_2307_03059/CutElimination.lean` — Section 2.2 and Appendix B: multi-hole contexts
  `MultiHoleCtx`, promotion multicut admissibility `prom_multicut`, single-cut admissibility
  `CacLLCutFree.cut_admissible`, and Theorem 2.1 (`cacll_cut_elimination`).
- `Papers/arxiv_2307_03059/Intuitionistic.lean` — Section 3, Section 3.2 (Definition 7), and
  Appendix C: intuitionistic formulas `IntForm`, subexponential upsets `AllBangAx` and `upsetInt`,
  intuitionistic calculi `AcLLCutFree`, `AcLL`, `AcLLPlusCutFree`, and `AcLLPlus`, classical
  translations `IntForm.trans`, `IntForm.ntrans`, `ntransTree`, `ntransStruct`, and
  `translatedSequent`, Lemma 3.1 (`acll_soundness`, `acllPlus_soundness`), and structural
  observations (`CNLNoStruct`, `not_cnlNoStruct_impR_id`, `not_cnlNoStruct_curry`).
- `Papers/arxiv_2307_03059/Polarization.lean` — Section 3 formula counter and polarization:
  `ClassForm.ctr`, `ctrTree`, Lemma 3.2 (`ctr_trans`, `ctr_ntrans`), Corollary 3.1
  (`trans_ne_ntrans_of_ctr`), the $\top$ counterexample `polarization_top_counterexample`, repaired
  Lemma 3.3 (`ctrTree_le_leafCount_sub_one`, `not_cacllCutFree_all_ntrans`), $\top$/$0$-free
  polarization (`ctrTree_eq_leafCount_sub_one_of_topZeroFree`,
  `isIntPolarizable_of_cacllCutFree_of_topZeroFree`), and Remark 3.1
  (`polarizable_unique_ntrans_trans`).
- `Papers/arxiv_2307_03059/Completeness.lean` — Section 3, Section 3.2, and Appendices D and E:
  Theorem 3.2 (`acllPlus_completeness`, `acllPlus_embedding_iff`, `acllPlus_cut_elimination`) for
  arbitrary $\mathsf{SDML}$ signatures, and Lemma 3.5 and Theorem 3.1 (`acll_completeness`,
  `acll_embedding_iff`, `acll_cut_elimination_of_subset_cwe`) when $f(i) \subseteq \{\mathsf{C},
  \mathsf{W}, \mathsf{E}\}$.
- `Papers/arxiv_2307_03059/AdditiveZero.lean` — Section 3.3: additive-zero extension `IntFormZero`,
  `AcLLZeroCutFree`, and `AcLLZero`; cut-free classical derivations `schellinx_translation_provable`
  and `cnlZero_translation_provable`; and three-element Heyting algebra refutations
  `AcLLZero.evalH3_sound`, `schellinx_not_provable_acllZero`, and `acllZero_incomplete`.
- `Papers/arxiv_2307_03059/Incompleteness.lean` — Section 3.1: analysis of the displayed formula
  `assocForwardFormula` (`assocForward_provable_acll`,
  `assocForward_translation_not_provable_cacll_const_A1`) and the $(\mathsf{A2})$-converse witness
  `assocConverseFormula` (`assocConverse_translation_provable_cacll`,
  `assocConverse_provable_acllPlus`, `assocConverse_not_provable_acll`,
  `acll_incomplete_assocConverse`) via finite residuated non-associative magma quantales, plus the
  `IntForm.toZero` bridge to `IntFormZero`.

## Key Formalized Results

| Paper Reference | Lean Declaration(s) |
|:--- |:--- |
| Section 2.1, Lemma 2.1 (Correctness of Designator) | `designate_correct`, `designateRev_correct` |
| Section 2.1, Lemma 2.2 & Corollary 2.1 (Invariance & Uniqueness) | `designate_eq_of_ctxEquiv`, `structEquiv_right_unique` |
| Section 2.1, Lemma 2.3 (Independent Substructure Preservation) | `designate_fill1`, `designate_fill1Struct`, `ContractStarCtx.extract_of_not_mem` |
| Section 2.2, Theorem 2.1 & Appendix B (Cut Elimination) | `prom_multicut`, `CacLLCutFree.cut_admissible`, `cacll_cut_elimination` |
| Section 3, Theorem 3.1 (Faithful Embedding without Associativity) | `acll_embedding_iff`, `acllCutFree_embedding_iff` |
| Section 3, Lemma 3.1 & Appendix C (Soundness) | `acll_soundness`, `acllPlus_soundness` |
| Section 3, Lemma 3.2 & Corollary 3.1 (Formula Counter) | `ctr_trans`, `ctr_ntrans`, `trans_ne_ntrans_of_ctr` |
| Section 3, Lemmas 3.3–3.4 & Remark 3.1 (Polarization) | `ctrTree_le_leafCount_sub_one_of_cacll`, `isIntPolarizable_of_cacll_of_topZeroFree`, `polarizable_unique_ntrans_trans` |
| Section 3, Lemma 3.5 & Appendix D (Completeness for $\mathsf{acLL}_\Sigma$) | `acll_completeness`, `acll_completeness_of_no_assoc` |
| Section 3.1 (Incompleteness with Associativity) | `acll_incomplete_assocConverse`, `assocConverse_not_provable_acll` |
| Section 3.2, Theorem 3.2 & Appendix E (Completeness for $\mathsf{acLL}^+_\Sigma$) | `acllPlus_completeness`, `acllPlus_embedding_iff` |
| Section 3.3 (Incompleteness with Additive Constant $0$) | `schellinx_translation_provable`, `schellinx_not_provable_acllZero`, `acllZero_incomplete` |

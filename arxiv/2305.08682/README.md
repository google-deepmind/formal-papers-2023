# Quantifier-Free Induction for Lists (`arXiv:2305.08682`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stefan Hetzl and Jannik Vierling, *"Quantifier-free induction for lists"*
(`arXiv:2305.08682`, Archive for Mathematical Logic, DOI
`10.1007/s00153-024-00923-8`).

## Formalization Notes

Formalization-verified statement discrepancies in Stefan Hetzl and Jannik Vierling, *"Quantifier-free
induction for lists"* (`arXiv:2305.08682`, `paper.tex`), each
accompanied by a compiling counterexample on the paper's intended structure and a sharp repaired
formalization under standard Lean axioms.

### 1. Constant Terms in Lemma `\label{lem:A_atoms_eventually_true_on_even_main_suffixes}`

- **Compiled location**: `paper.tex`, lines 565–578 (`arXiv:2305.08682`,
  Section 3).
- **Note**: The lemma states that for any $m \ge 1$ and any
  $\mathcal{L}_A(M_1^m)$-term $t(X)$, there exists $K \in \mathbb{N}$ such that
  $M_1^m \models A(t(N_k))$ for all $k \ge K$ with $m \nmid k$. This omits the hypothesis that the
  distinguished variable $X$ actually occurs in $t$ ($X \in \mathrm{Var}(t)$), which is implicitly
  invoked in the proof when writing $t(l) = w \frown l$ for a fixed finite list $w \in \mathbb{N}^*$.
- **Counterexample (`Papers.arxiv_2305_08682.exists_counterexample_predA_eventually_const`)**:
  In `Papers/arxiv_2305_08682/BigStepModel.lean`, for $m = 2$, the constant
  $\mathcal{L}_A(M_1^2)$-term $t(X) := c_{N_0}$ satisfies $\neg\,\mathrm{termUsesZero}(t)$
  ($X \notin \mathrm{Var}(t)$) and evaluates to $N_0 \in M_1^2(\mathsf{list})$ for every input.
  Because $N_0$ has minimal tail decomposition $w_{N_0} = \varepsilon$ and $k_{N_0} = 0$ with
  $2 \mid 0$, we have $M_1^2 \not\models A(t(N_k))$ for every $k \in \mathbb{N}$ (in particular for
  every odd $k \ge K$).
- **Adjusted formulation (`Papers.arxiv_2305_08682.predA_realize_tailSeq_eventually`)**: Restores the
  variable-occurrence predicate `termUsesZero t` ($X \in \mathrm{Var}(t)$); constant $A$-atoms in
  `modelOneStepCarrier_models_bigStepInductionSchema` (`lem:two_step:structure_satisfies_open_induction`)
  are handled directly via constancy (`realize_eq_of_not_termUsesZero`).

### 2. Standard Elements in Lemma `\label{lem:1}`

- **Compiled location**: `paper.tex`, lines 1023–1037
  (`arXiv:2305.08682`, Section 4).
- **Note**: The displayed lemma quantifies over all $\lambda \in \mathfrak{L}$
  rather than non-standard elements $\lambda \in \mathfrak{L} \setminus \mathbb{N}^*$, even though
  the surrounding paragraph (line 1021) describes non-standard elements and the proof (line 1035)
  applies `\label{lem:7}` (`equations_stabilize_suffix_modelTwo`), which assumes
  $\lambda \in \mathfrak{L} \setminus \mathbb{N}^*$.
- **Counterexample (`Papers.arxiv_2305_08682.exists_counterexample_open_formula_stabilize_standard`)**:
  In `Papers/arxiv_2305_08682/RightCancelModel.lean`, taking the standard element
  $\lambda = \mathsf{nil}^{M_2} = \varepsilon \in \mathfrak{L}$ and the quantifier-free
  $\mathcal{L}_1(M_2)$-formula $\varphi(X) := (X = \mathsf{nil})$, every finite suffix satisfies
  $\varepsilon \uparrow n = \varepsilon$, so $M_2 \models \varphi(\lambda \uparrow n)$ holds for all
  $n \in \mathbb{N}$ whereas $M_2 \models \varphi((n))$ fails for all $n \in \mathbb{N}$.
- **Adjusted formulation (`Papers.arxiv_2305_08682.open_formula_stabilize_modelTwo`)**: Adds the
  intended non-standardness hypothesis `∀ w : List ℕ, l.1 ≠ Ordinal.Seq.ofList w`
  ($\lambda \in \mathfrak{L} \setminus \mathbb{N}^*$), matching its application in
  `modelTwoCarrier_models_bigStepInductionSchema` (`pro:2`).

## Source & Attribution

- **Title**: *Quantifier-free induction for lists*
- **Author(s)**: Stefan Hetzl, Jannik Vierling
- **Copyright**: Copyright © 2024 Stefan Hetzl, Jannik Vierling (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08682 (`arXiv:2305.08682v1`); DOI: https://doi.org/10.1007/s00153-024-00923-8; Archive for Mathematical Logic (Rank #231)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, syntactic induction schemas, constructive Hilbert-calculus derivations,
ordinal-sequence model constructions, independence theorems, and non-vacuity checks across
Sections 2–4 of `arXiv:2305.08682` are formally proved **under standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`).

- The paper's two open conjectures (`bigStepClauseConjecture` in Section 3 and
  `multivarBigStepRightCancelConjecture` in Section 4) are formalized faithfully as explicit `Prop`
  definitions rather than proved or axiomatized.
- Two auxiliary model-theoretic lemmas (`lem:A_atoms_eventually_true_on_even_main_suffixes` and
  `lem:1`) omit a necessary hypothesis in their printed statements; each is accompanied by a
  compiling counterexample and a amended statement in `## Formalization Notes`.
- Reusable multi-sorted Hilbert proof theory and transfinite ordinal-indexed sequences are
  formalized under standard Lean axioms in `PaperLib.ModelTheory.MultiSorted.HilbertProof` and
  `PaperLib.SetTheory.Ordinal.Sequence`.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2305_08682/`](Papers/arxiv_2305_08682/) | Root export importing all nine paper modules |
| [`Languages.lean`](Papers/arxiv_2305_08682/Languages.lean) | Sorts $\mathsf{i}, \mathsf{list}$; languages $\mathcal{L}_0, \mathcal{L}_A, \mathcal{L}_1$; terms $\mathrm{cons}(\vec{t}; T), \frown$; fragments $\mathrm{Open}, \forall_1, \forall_1\mathrm{Clause}$ |
| [`InductionSchemas.lean`](Papers/arxiv_2305_08682/InductionSchemas.lean) | One-step, $m$-step big-step, double, and multivariate big-step induction schemas and semantic characterizations |
| [`Theories.lean`](Papers/arxiv_2305_08682/Theories.lean) | Theories $T_0, T_1$, target sentences, and standard `List ℕ` non-vacuity witnesses (`natListCarrier`) |
| [`NonstandardSequences.lean`](Papers/arxiv_2305_08682/NonstandardSequences.lean) | Associativity and left cancellation of ordinal sequence concatenation, $N_k$, $\mathcal{N}$, and minimal tail decompositions $(w_N, k_N)$ |
| [`BigStepModel.lean`](Papers/arxiv_2305_08682/BigStepModel.lean) | Non-standard structure $M_1^m$, Section 3 independence proposition (`pro:two_step:main_claim`), Section 3 conjecture |
| [`RightCancelModel.lean`](Papers/arxiv_2305_08682/RightCancelModel.lean) | Structure $M_2$, Section 4 unprovability theorems (`thm:open_ind_not_proves_right_cancellation`, `cor:1`), Section 4 conjecture |
| [`ContextualProvability.lean`](Papers/arxiv_2305_08682/ContextualProvability.lean) | Bound-variable substitution algebra and contextual multi-sorted Hilbert combinators |
| [`BaseProvability.lean`](Papers/arxiv_2305_08682/BaseProvability.lean) | Derivations of $\mathrm{CA}$ and acyclicity (`lem:11`), big-step simulation (`lem:12`), and finite-domain reduction (`rem:1`) |
| [`AppendProvability.lean`](Papers/arxiv_2305_08682/AppendProvability.lean) | Derivations of append identities (`lem:8`), single-element right cancellation (`lem:9`), double induction (`lem:10`), and right cancellation (`lem:6`) |

## Main Results Correspondence

- **Section 2 (Preliminaries)**: `listBaseLang` (`def:1`), `listInductionAxiom` /
  `listInductionSchema` (`def:induction_schema_list`), `theoryListBase` (`def:theory_list_base`),
  `Ordinal.Seq.append` (`def:concatenation_ord_indexed_sequences`),
  `ordSeq_append_assoc` & `ordSeq_append_left_cancel`
  (`lem:ordinal_indexed_sequence_concatenation_has_left_cancellation`), `Ordinal.Seq.suffix`
  (`def:suffix`), `Ordinal.Seq.flatten` & `Ordinal.Seq.repeat` (`def:transfinite_sequence_flattening`).
- **Section 3 (Big-step induction)**: `listBigStepInductionAxiom` /
  `listBigStepInductionSchema` (`def:big_step_list_induction`),
  `hilbertProves_acyclicitySentence` & `hilbertProves_caseAnalysisSentence` (`lem:11`),
  `hilbertProves_imp_bigStepInductionAxiom` (`lem:12`),
  `hilbertProves_succBigStep_of_bigStep_finiteElemDomain` (`rem:1`), `listPredLang`
  (`def:language_list_base_with_unary_predicate`), `not_hilbertProves_bigStepPredASentence` &
  `not_hilbertProves_oneStep_twoStepPredA` (`pro:two_step:main_claim`), `tailSeq` / `NonstandardN` /
  `mainPrefix` / `mainIndex` (`def:two_step:non_standard_elements`), `modelOneStepCarrier`
  (`def:two_step:non_standard_model`), `modelOneStepCarrier_models_theoryListBase`
  (`lem:two_step:structure_satisfies_base_theory`), `predA_realize_tailSeq_eventually`
  (`lem:A_atoms_eventually_true_on_even_main_suffixes`), `equations_stabilize_modelOneStep`
  (`lem:list_equations_stabilize`), `modelOneStepCarrier_models_bigStepInductionSchema`
  (`lem:two_step:structure_satisfies_open_induction`), `not_models_bigStepPredASentence`
  (`lem:two_step_induction_counterexample`), `bigStepClauseConjecture` (Section 3 conjecture).
- **Section 4 (Right cancellation of concatenation)**: `theoryListAppend`
  (`def:theory_list_append`), `hilbertProves_appendNilRightSentence` &
  `hilbertProves_appendAssocSentence` (`lem:8`), `listDoubleInductionAxiom` /
  `listDoubleInductionSchema` (`def:double_induction`), `hilbertProves_singleElemRightCancelSentence`
  (`lem:9`), `hilbertProves_doubleInduction_of_forallOne` (`lem:10`),
  `hilbertProves_rightCancelSentence` (`lem:6`), `not_hilbertProves_leftIdRightCancelSentence` &
  `not_hilbertProves_rightCancelSentence` (`thm:open_ind_not_proves_right_cancellation`),
  `modelTwoCarrier` (`def:right_canc:structure`, `lem:2`),
  `modelTwoCarrier_models_theoryListAppend` (`lem:3`), `exists_term_decomp_modelTwo` (`lem:4`),
  `equations_stabilize_modelTwo` (`lem:5`), `equations_stabilize_suffix_modelTwo` (`lem:7`),
  `open_formula_stabilize_modelTwo` (`lem:1`), `modelTwoCarrier_models_bigStepInductionSchema`
  (`pro:2`), `listMultivarBigStepAxiom` / `listMultivarBigStepSchema`
  (`def:list_diagonal_big_step_heterogeneous_induction`), `multivarBigStepRightCancelConjecture`
  (`con:double_induction_right_cancellation`), `not_hilbertProves_rightDecompSentence` (`cor:1`).

## Formalization Note

In the informal proof of `\label{lem:two_step:structure_satisfies_open_induction}`
(`paper.tex`, lines 639–650), the divisibility condition is written
$m \mid K'' - 1$ alongside backward-indexed suffixes $l \uparrow |w| - i$ for $i = 0, \dots, j - 1$;
aligning the modulus residue to $K'' \equiv j \pmod m$ makes $m \nmid (K'' - i)$ hold directly for
every $0 \le i < j$, yielding the lemma without modifying its statement.

## Verification

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2305_08682'
```

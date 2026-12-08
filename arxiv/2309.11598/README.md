# Formalization of *A theory satisfying a strong version of Tennenbaum's theorem*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Patrick Lutz and James Walsh, *"A theory satisfying a strong version of
Tennenbaum's theorem"* (`arXiv:2309.11598v1`), constructed completely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`s.

## Source & Attribution

- **Title**: *A theory satisfying a strong version of Tennenbaum's theorem*
- **Author(s)**: Patrick Lutz, James Walsh
- **Copyright**: Copyright © 2023 Patrick Lutz, James Walsh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11598 (`arXiv:2309.11598v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable mathematical definitions, examples, intermediate lemmas, propositions, and theorems
from Sections 1–5 of `main.tex` (`arXiv:2309.11598v1`, submitted
`2023-09-20`) are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
including the external model-theoretic and computability prerequisites used in the proof (background
Theorem 1.1 of Pakhomov on escaping Tennenbaum's theorem for $\mathsf{PA}$ and the open Problems
Question 1.2, Question 5.1, Question 5.3, Question 5.4, and Question 5.5 are introductory context
and open questions rather than claims proved in this paper; on Remark 3.1,
`genericCounterexampleTheory`, satisfiability, and `IsRE` are formalized directly from its explicit
axiom schema while the parenthetical alternative at `main.tex` line 435 mentioning replacing $T$ by
its model completion is not separately formalized):

- **Algorithmic randomness and non-guessability**: construction of a computable infinite binary tree
  `Computability.randomComplementTree` (complement of level 1 of a universal Martin-Löf test) whose
  infinite paths are Martin-Löf random and not $O(n^2)$-guessable, together with structure oracle
  collapse (`PaperLib/Computability/AlgorithmicRandomness/Guessability.lean`).
- **Definitional equivalence and finite-signature reduction**: syntactic interpretations, model and
  formula translations, invariance, computable sentence translation, and finite-signature subtheory
  reduction `FirstOrder.Language.Theory.AreDefinitionallyEquivalent.exists_finite_subtheory`
  (`PaperLib/ModelTheory/DefinitionalEquivalence/`).
- **Mutual algebraicity and Laskowski's quantifier elimination theorems**: Laskowski's Lemma 3.1,
  Laskowski–Terry Lemma A.1, Laskowski's existential quantifier elimination theorem (Theorem 4.2,
  `Structure.exists_isBCExistentialQFMA`), Lutz–Walsh's existential QF-MA domination theorem
  (`Formula.exists_exQF_isMutuallyAlgebraic_of_imp`), and invariance of mutual algebraicity under
  definitional equivalence (`PaperLib/ModelTheory/MutualAlgebraicity/`).

## Formalization Notes

All main theorems (Sections 1, 3, and 4) and Section 5.1 Example 5.2 formalize as stated. Two minor
statement clarifications in Section 2 examples of `main.tex`
(`arXiv:2309.11598v1`) are recorded below:

1. **Example 2.8 (`main.tex` line 302, `arXiv:2309.11598v1`) — Quantifier elimination for
   $(\mathbb{N}, \mathrm{Succ})$**:
   - *Source statement*: "The structure $(\mathbb{N}, \mathrm{Succ})$ of natural numbers with the
     successor function has quantifier elimination and thus every formula is equivalent to a Boolean
     combination of atomic formulas."
   - *Clarification and counterexample*: In the bare unary-function language
     `unarySuccLanguage = {Succ}` without a constant symbol $0$ and without parameters from
     $\mathbb{N}$, $(\mathbb{N}, \mathrm{Succ})$ does not admit quantifier elimination: the shift
     $n \mapsto n + 1$ preserves equality of all quantifier-free terms built from a single variable
     and $\mathrm{Succ}$, so every quantifier-free formula $\psi(x)$ agrees on $0$ and $1$,
     whereas $\exists y\, (\mathrm{Succ}(y) = x)$ holds at $x = 1$ and fails at $x = 0$. This is
     formalized and verified in
     `Papers.arxiv_2309_11598.not_hasQuantifierElimination_nat_succ`
     (`Papers/arxiv_2309_11598/PrelimExamples.lean`).
   - *Repair and downstream proofs*: Adjoining either the constant $0$ (`unarySuccLanguage[[({0} :
     Set ℕ)]]`) or parameters from $\mathbb{N}$ (`unarySuccLanguage[[ℕ]]`) restores full quantifier
     elimination (`Papers.arxiv_2309_11598.hasQuantifierElimination_nat_succ_zero` and
     `Papers.arxiv_2309_11598.hasQuantifierElimination_nat_succ_params`), and mutual algebraicity
     holds unconditionally over bare `unarySuccLanguage`
     (`Papers.arxiv_2309_11598.isMutuallyAlgebraic_natSucc`).
2. **Example 2.4 (`main.tex` line 278, `arXiv:2309.11598v1`) — Unary function symbol wording**:
   - *Source statement*: The prose refers to $f$ as a "unary relation symbol in $\mathcal{L}$"
     while writing the nested term equation $\forall x, y\, (f(f(x)) = f(y))$ and binary
     defining formula $\phi_f(x, y)$.
   - *Clarification*: Formalized with `f : L.Functions 1` as a unary function symbol
     (`Papers.arxiv_2309_11598.ffEqfSentence`, `Papers.arxiv_2309_11598.ffEqfTargetSentence`,
     `Papers.arxiv_2309_11598.realize_translateSentence_ffEqfSentence_iff`, and
     `Papers.arxiv_2309_11598.models_translatedSentence_ffEqfSentence_iff` in
     `Papers/arxiv_2309_11598/PrelimExamples.lean`), reproducing the exact translated formula
     $\forall x, y\, \exists z_1, z_2, z_3\, (\phi_f(x, z_1) \land \phi_f(z_1, z_2) \land
     \phi_f(y, z_3) \land z_2 = z_3)$.

## Module Layout

All paper-specific declarations live inside `namespace Papers.arxiv_2309_11598` and are exported
from [`Papers/arxiv_2309_11598/`](Papers/arxiv_2309_11598/):

- [`PrelimExamples.lean`](Papers/arxiv_2309_11598/PrelimExamples.lean): Section 2 definitions and theorems recalled from
  `PaperLib` (`IsDefinitionalExtension`, `AreDefinitionallyEquivalent`,
  `IsMutuallyAlgebraicFormula`, `IsMutuallyAlgebraicStructure`, `exists_isBCExistentialQFMA`,
  `exists_exQF_isMutuallyAlgebraic_of_imp`, `isMutuallyAlgebraic_posConj_of_pairwiseDisjoint`,
  `exists_pairwiseDisjoint_of_infinite`) together with Section 2 examples (`Th(ℤ, +)` vs.
  `Th(ℤ, -)` and `Th(ℤ, ×)`, syntactic translation of $\forall x, y\, (f(f(x)) = f(y))$, `(ℕ, +)`
  mutual algebraicity vs. $x = y + z + 5$, and `(ℕ, Succ)` on `unarySuccLanguage` quantifier
  elimination and mutual algebraicity vs. `(ℚ, ≤)`).
- [`BiInterpretabilityTheory.lean`](Papers/arxiv_2309_11598/BiInterpretabilityTheory.lean): Section 5.1 Example 5.2 theories
  `infSetTheory` ($T$), `pairProjTheory` ($T'$), genuine two-sorted `pairProjMSLang` /
  `pairProjMSTheory`, and unified single-sorted `pairProjUnifiedTheory`, together with their
  semantic characterizations and cross-carrier bridges.
- [`BiInterpretabilityExample.lean`](Papers/arxiv_2309_11598/BiInterpretabilityExample.lean): Section 5.1 Example 5.2
  arbitrary-model bi-interpretability (`forgetSortInterp`, `pairCodingInterp`, definable round-trip
  isomorphisms `roundTripUEquiv` and `pairProjRoundTripEquiv`), failure of mutual algebraicity across
  every model of `pairProjTheory` and `pairProjUnifiedTheory`, and joint separation witness on `ℕ`.
- [`LanguageAndTheory.lean`](Papers/arxiv_2309_11598/LanguageAndTheory.lean): Section 3 signature
  `counterexampleLang` ($\{0, S, P, A\}$), theory `counterexampleTheory` ($T$), satisfiability,
  non-guessability of `modelPath M`, absence of computable models, recursive enumerability (`IsRE`),
  $\mathbb{Z}$-chain geometry (`chainSignedDist`, `chainDist`, `nhd`), and Remark 3.1's generic
  extension `genericCounterexampleTheory`.
- [`Indiscernibility.lean`](Papers/arxiv_2309_11598/Indiscernibility.lean): Section 4.2 prenex radii (`prenexRadiusL`,
  `prenexRadiusL'`), $r$-distance tables and $r$-types (`SameRType`), the indiscernibility
  principle (`indiscernibility_L`, `indiscernibility_L'`), quantifier elimination for
  `unprimeStructure` (`hasQuantifierElimination_unprime`), and mutual algebraicity of `M`
  (`isMutuallyAlgebraic_model`).
- [`SatisfactionAlgorithm.lean`](Papers/arxiv_2309_11598/SatisfactionAlgorithm.lean): Section 4.3 satisfaction algorithms for
  existential (`exists_satisfactionAlg_existential`) and arbitrary formulas
  (`exists_satisfactionAlg`), and `satisfactionRadius`.
- [`SuccessorGuessing.lean`](Papers/arxiv_2309_11598/SuccessorGuessing.lean): Section 4.4 quantifier-free $S$ warm-up,
  closeness of mutually algebraic pairs (`exists_finite_close_of_isMutuallyAlgebraic`), and the
  successor/predecessor guessing algorithm (`exists_guessingAlg_succ_pred`).
- [`GuessingAlgorithm.lean`](Papers/arxiv_2309_11598/GuessingAlgorithm.lean): Section 4.4 neighborhood guessing algorithm
  (`exists_guessingAlg_nhd`), $A$-guessing algorithm (`exists_guessingAlg_modelPath`), and relative
  guessability (`isGuessableIn_modelPath`).
- [`Main.lean`](Papers/arxiv_2309_11598/Main.lean): Theorem 1.3 (`exists_strong_tennenbaum_theory` for general
  `Primcodable` nonempty models, `thm_main` for models on $\mathbb{N}$,
  `not_isComputableStructure_of_areDefinitionallyEquivalent` via coded atomic diagrams) and a joint
  non-vacuity witness on $\mathbb{N}$ (`exists_nat_model_counterexampleTheory`).

## Correspondence With `main.tex`

| Paper Reference | Formalized Declaration(s) |
| :--- | :--- |
| Theorem 1.3 | `exists_strong_tennenbaum_theory`, `thm_main`, `not_computableModel_of_areDefinitionallyEquivalent`, `not_computableModel_nat_of_areDefinitionallyEquivalent`, `not_isComputableStructure_of_areDefinitionallyEquivalent` |
| Definition 2.1 & Definition 2.2 | `IsDefinitionalExtension` (`Theory.IsDefinitionalExtension`), `AreDefinitionallyEquivalent` (`Theory.AreDefinitionallyEquivalent`) |
| Example 2.3 (`Th(ℤ, +)` vs. `Th(ℤ, -)`, `Th(ℤ, ×)`) | `areDefinitionallyEquivalent_thIntAdd_thIntSub`, `not_areDefinitionallyEquivalent_thIntAdd_thIntMul` |
| Example 2.4 ($\forall x, y\, (f(f(x)) = f(y))$) | `realize_translateSentence_ffEqfSentence_iff`, `models_translatedSentence_ffEqfSentence_iff` |
| Definition 2.5 & Definition 2.7 | `IsMutuallyAlgebraicFormula` (`Formula.IsMutuallyAlgebraic`), `IsMutuallyAlgebraicStructure` (`Structure.IsMutuallyAlgebraic`) |
| Example 2.6 (`(ℕ, +)` mutual algebraicity) | `isMutuallyAlgebraicWithBound_eqAddFive`, `isMutuallyAlgebraic_eqAddFive`, `not_isMutuallyAlgebraic_eqAddTwoFive` |
| Example 2.8 (`(ℕ, Succ)` vs. `(ℚ, ≤)`) | `not_hasQuantifierElimination_nat_succ`, `hasQuantifierElimination_nat_succ_zero`, `hasQuantifierElimination_nat_succ_params`, `isMutuallyAlgebraic_natSucc`, `hasQuantifierElimination_ratOrder`, `not_exists_isBC_ratLeFormula`, `not_isMutuallyAlgebraic_ratOrder` |
| Theorem 2.9 / Laskowski | `exists_isBCExistentialQFMA` (`FirstOrder.Language.Structure.exists_isBCExistentialQFMA` in `PaperLib/ModelTheory/MutualAlgebraicity/ExistentialQE.lean`) |
| Theorem 2.10 | `exists_exQF_isMutuallyAlgebraic_of_imp` (`FirstOrder.Language.Formula.exists_exQF_isMutuallyAlgebraic_of_imp` in `PaperLib/ModelTheory/MutualAlgebraicity/ExistentialDomination.lean`) |
| Lemma 2.11 & Lemma 2.12 | `isMutuallyAlgebraic_posConj_of_pairwiseDisjoint`, `exists_pairwiseDisjoint_of_infinite` (`PaperLib/ModelTheory/MutualAlgebraicity/DisjointTuples.lean`) |
| Section 3 ($T$, consistency, c.e., no computable model) | `counterexampleTheory`, `counterexampleTheory_isSatisfiable`, `counterexampleTheory_isRE`, `not_isGuessable_modelPath`, `not_computableModel_counterexampleTheory` |
| Remark 3.1 | `genericPatternSent`, `genericCounterexampleTheory`, `genericCounterexampleTheory_isSatisfiable`, `genericCounterexampleTheory_isRE` |
| Proposition 4.1, Corollary 4.2, Remark 4.3 | `indiscernibility_L`, `indiscernibility_L'`, `hasQuantifierElimination_unprime`, `isMutuallyAlgebraic_model` |
| Proposition 4.4, Proposition 4.5 | `exists_satisfactionAlg_existential`, `exists_satisfactionAlg`, `satisfactionRadius`, `satisfactionRadius_spec` |
| Lemma 4.7 | `exists_finite_close_of_isMutuallyAlgebraic` |
| Lemma 4.8 | `exists_guessingAlg_succ_pred` |
| Lemma 4.9 | `exists_guessingAlg_nhd` |
| Lemma 4.10 | `exists_guessingAlg_modelPath`, `isGuessableIn_modelPath` |
| Example 5.2 (Bi-interpretability & mutual algebraicity) | `infSetTheory`, `pairProjTheory`, `pairProjMSTheory`, `pairProjUnifiedTheory`, `isMutuallyAlgebraic_emptyStructure`, `forgetSortInterp_interprets_model`, `entails_forgetSortInterp_translateSentence`, `pairCodingInterp_interprets`, `entails_pairCodingTranslateSentence`, `roundTripUEquiv`, `roundTripUFormula_defines_equiv`, `entails_roundTripUGraphBijSentence`, `pairProjRoundTripEquiv`, `realize_roundTripPairProjFormula_of_models`, `entails_roundTripPairProjBijSentence`, `not_isMutuallyAlgebraic_of_models_pairProjTheory`, `not_isMutuallyAlgebraic_of_models_pairProjUnifiedTheory`, `exists_biInterpretable_ma_separation_witness` |

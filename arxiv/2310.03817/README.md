# Logical Languages Accepted by Transformer Encoders with Hard Attention

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Logical Languages Accepted by Transformer Encoders with Hard Attention* (`arXiv:2310.03817`), establishing all compiled definitions, examples, lemmas, propositions, theorems, and corollaries unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Logical Languages Accepted by Transformer Encoders with Hard Attention*
- **Author(s)**: Pablo Barcelo, Alexander Kozachinskiy, Anthony Widjaja Lin, Vladimir Podolskii
- **Copyright**: Copyright © 2023 Pablo Barcelo, Alexander Kozachinskiy, Anthony Widjaja Lin, Vladimir Podolskii (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.03817 (`arXiv:2310.03817v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2310_03817` | Module |
| :--- | :--- | :--- |
| Example 1 (`main.tex:248-254`): `(ab)^+` in `FO` | `abPlusLang`, `foMon_abPlus`, `foMonLang_abPlus`, `abPlus_uhat_accepted` | `Witnesses.lean` |
| Example 2 (`main.tex:273-280`): `{a^n b^n \| n > 0}` in `FO(Mon)` | `anbnLang`, `midNumPred`, `foMon_anbn`, `foMonLang_anbn`, `anbn_uhat_accepted` | `Witnesses.lean` |
| Proposition 1 (`\label{notac0}`, `main.tex:302-304`): No UHAT accepts approximate majority; `AC^0 ⊄ UHAT` | `not_uhat_accepts_approxMajority`, `exists_ac0_not_uhat`, `exists_ac0_approxMajority` | `HahnRestriction.lean`, `AjtaiApproxMajority.lean` |
| Theorem 1 (`\label{main:fo}`, `main.tex:317-320`): Every `FO(Mon)` sentence is UHAT-accepted | `foMon_uhat_accepted` | `UHATExpressivity.lean` |
| Proposition 2 (`\label{kamp}`, `main.tex:346-348`): `FO(Mon) = LTL(Mon)` (Kamp's Theorem with unary numerical predicates) | `foMon_to_ltlMon`, `ltlMon_to_foMon`, `foMon_iff_ltlMon` | `Kamp.lean` |
| Proposition 3 (`\label{main:ltl}`, `main.tex:352-355`): Every `LTL(Mon)` formula is UHAT-accepted | `ltlMon_uhat_accepted` | `UHATExpressivity.lean` |
| Lemma 1 (`\label{last_pos}`, `main.tex:392-398`): UHAT zeroing the last position | `lemma_last_pos`, `eval_lastPosAHAT` | `TransformerCombinators.lean` |
| Corollary 1 (`main.tex:441-444`): Every regular language in `AC^0` is UHAT-accepted | `regular_ac0_uhat_accepted`, `regular_ac0_ltlMon` | `BarringtonAC0.lean` |
| Proposition 4 (`main.tex:461-463`, Parikh 1966): Parikh images of regular & context-free languages equal semilinear sets | `parikh_theorem_contextFree`, `parikh_theorem_regular` | `Parikh.lean` |
| Parikh-equivalence example (`main.tex:458-459`): `{a^n b^n}` and `(ab)^*` | `parikhEquiv_anbn_abStar` | `Witnesses.lean` |
| Proposition 5 (`\label{prop:parikh_uhat}`, `main.tex:467-470`): UHAT strictly exceeds regular languages up to Parikh equivalence | `exists_parikhEquiv_uhat_of_isRegular`, `exists_uhat_no_parikhEquiv_regular` | `Parikh.lean` |
| Theorem 2 (`\label{thm:terms}`, `main.tex:592-597`): Every `LTL(C, +)` formula is AHAT-accepted | `ltlcp_ahat_accepted` | `AHATExpressivity.lean` |
| Corollary 2 (`\label{cor:parikh_ahat}`, `main.tex:605-608`): Permutation closures of regular languages and all binary permutation-closed languages are AHAT-accepted | `permClosure_regular_ahat_accepted`, `permClosed_binary_ahat_accepted` | `ProperSemilinearLTLCP.lean` |
| Majority and parity in AHAT (`main.tex:610`) | `majorityLang`, `parityLang`, `majority_ahat_accepted`, `parity_ahat_accepted` | `ProperSemilinearLTLCP.lean` |

## Module Overview

- `Papers/arxiv_2310_03817/Defs.lean`: Core definitions (`UHAT`, `AHAT`, `UnaryNumPred`, `foMonLanguage`, `foMonStructure`, `foMonLang`, `LTLMon`, `LTLCP`, `parikhVec`, `parikhImage`, `ParikhEquiv`, `permClosure`, `IsPermClosed`, `InAC0`, `IsApproxMajority`).
- `Papers/arxiv_2310_03817/TransformerCombinators.lean`: Vector/affine combinators, right-extension state threading, ReLU gadgets (`max`, `min`, `not`, `or`, integer nonnegativity indicator), and **Lemma 1** (`lemma_last_pos`).
- `Papers/arxiv_2310_03817/AjtaiApproxMajority.lean`: Explicit `AC^0` circuit family for approximate majority (Ajtai 1983) targeting `Cslib.Circuits.Boolean.AC0`.
- `Papers/arxiv_2310_03817/DecisionListCollapse.lean`: Probabilistic decision-list collapse under random restrictions.
- `Papers/arxiv_2310_03817/HahnRestriction.lean`: Hahn's Restriction Lemma (2020) and **Proposition 1** (`not_uhat_accepts_approxMajority`, `exists_ac0_not_uhat`).
- `Papers/arxiv_2310_03817/WilkeBlocks.lean` & `Papers/arxiv_2310_03817/Wilke.lean`: Aperiodic finite semigroups and Wilke's algebraic proof of Kamp's theorem (`wilke_aperiodic_ltl`).
- `Papers/arxiv_2310_03817/Kamp.lean`: Ehrenfeucht–Fraïssé aperiodicity via `CslibFrontier` and **Proposition 2** (`foMon_iff_ltlMon`).
- `Papers/arxiv_2310_03817/UHATExpressivity.lean`: Trigonometric strict-maximum attention constructions for `X` and `U`, **Proposition 3** (`ltlMon_uhat_accepted`), and **Theorem 1** (`foMon_uhat_accepted`).
- `Papers/arxiv_2310_03817/HastadModP.lean`: Switching-lemma / Håstad lower bound showing `MOD_p ∉ AC^0` for `p ≥ 2` and wire-substitution closure of `AC^0`.
- `Papers/arxiv_2310_03817/BarringtonAC0.lean`: Algebraic characterization of regular languages in `AC^0` via quasi-aperiodic syntactic monoids (Barrington–Compton–Straubing–Thérien 1992) and **Corollary 1** (`regular_ac0_uhat_accepted`).
- `Papers/arxiv_2310_03817/ParikhTrees.lean` & `Papers/arxiv_2310_03817/Parikh.lean`: Parse-tree / context pumping proof of **Proposition 4** (Parikh's Theorem, `parikh_theorem_contextFree`, `parikh_theorem_regular`) and **Proposition 5** (`exists_parikhEquiv_uhat_of_isRegular`, `exists_uhat_no_parikhEquiv_regular`).
- `Papers/arxiv_2310_03817/AHATCounting.lean` & `Papers/arxiv_2310_03817/AHATExpressivity.lean`: Future-masked uniform averaging, quadratic count recovery and lookup attention, and **Theorem 2** (`ltlcp_ahat_accepted`).
- `Papers/arxiv_2310_03817/ProperSemilinearLTLCP.lean`: Proper semilinear decomposition + rational basis extension expressing regular permutation closures in `LTL(C, +)`, proving **Corollary 2** (`permClosure_regular_ahat_accepted`, `permClosed_binary_ahat_accepted`) and `majority_ahat_accepted` / `parity_ahat_accepted`.
- `Papers/arxiv_2310_03817/Witnesses.lean`: Examples 1 & 2, the Parikh-equivalence example, and intended-domain non-vacuity witnesses.
- `Papers/arxiv_2310_03817/`: Root export module.

## Upstream Libraries Used

- **`Mathlib`**: `FirstOrder.Language` / `BoundedFormula` / `Sentence` (`FO(Mon)`), `EuclideanSpace ℝ (Fin d)` and `AffineMap` (transformer layers), `Language`, `DFA`, `ContextFreeGrammar` (formal languages), `IsSemilinearSet` / `IsProperSemilinearSet` / `Nat.isSemilinearSet_iff_ultimately_periodic` (Presburger/semilinear sets), and `Module.Basis.extend` (basis extension over `ℚ`).
- **`Cslib`**: `Cslib.Circuits.Boolean.AC0` (`ConstDepth`, `Circuit`, `Unbounded`) and `Cslib.Computability.Languages.RegularLanguage`.
- **`CslibFrontier`**: `CslibFrontier.Logics.FirstOrder.EhrenfeuchtFraisse.Basic`, `CslibFrontier.Logics.SecondOrder.WordMSO.Composition`, and `CslibFrontier.Logics.SecondOrder.WordMSO.FirstOrder` (Ehrenfeucht–Fraïssé word composition for Kamp's theorem).

## Modeling & Proof Notes

- **Standing nonempty-word convention (`Σ^+`)**: Following `main.tex:218, 245, 331`, `UHAT.Accepts`, `AHAT.Accepts`, `foMonLang`, `LTLMon.lang`, and `LTLCP.lang` evaluate on nonempty words `w ≠ []`.
- **Completed proof details**: In the proof of Proposition 3 (`main.tex:414`), the indicator used to locate the first position where the `φ U ψ` witness must be checked is `χ := φ ∧ ¬ψ` (zeroed at `n - 1` via Lemma 1) rather than `φ` alone, ensuring `ψ` is evaluated at the minimal `j ≥ i` where `¬φ ∨ ψ` holds. In the proof of Lemma 1 (`main.tex:637`), zeroing coordinate `n - 1` for `x_i ∈ [0, 1]` uses `x_i - max(0, x_i + i - (n - 1))` (with `n - 1` broadcast from the last position rather than `n + 1`). All theorem, lemma, proposition, and corollary statements in `arXiv:2310.03817` hold unconditionally as stated.

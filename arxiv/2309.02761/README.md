# Solving the Weighted HOM-Problem With the Help of Unambiguity

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Andreea-Teodora Nász, *"Solving the Weighted HOM-Problem With the Help of Unambiguity"* (EPTCS 386 / AFL 2023, `arXiv:2309.02761`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external megatheorem axioms.

## Source & Attribution

- **Title**: *Solving the Weighted HOM-Problem With the Help of Unambiguity*
- **Author(s)**: Andreea-Teodora Nász
- **Copyright**: Copyright © 2023 Andreea-Teodora Nász (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02761 (`arXiv:2309.02761v1`); DOI: https://doi.org/10.4204/EPTCS.386.16
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Axioms

All external automata-theoretic results invoked by the paper—including the equivalence of unconstrained `WTG` and `WTA`, Dickson well-quasi-order zero-divisor elimination, and the regularity-linearization characterization and decidability theorem for unambiguous `TAHom` (Godoy, Giménez, Ramos, and Àlvarez, J. ACM 2013, Section 7)—are proved directly in Lean 4 under standard Lean axioms.

## Main Results

Every compiled definition, lemma, proposition, remark, theorem, and corollary in `main.tex` is formalized in `namespace Papers.arxiv_2309_02761`:

| Paper Item (`main.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Trees, homomorphisms, homomorphic image (`L182-280`) | `RankedTree`, `GroundTree`, `TreeHom`, `TreeHom.IsNonerasing`, `TreeHom.IsNondeleting`, `TreeHom.IsInputFinitary`, `TreeHom.homImage`, `TreeHom.isInputFinitary_of_nonerasing_nondeleting` | `Trees.lean` |
| Definition 1: `WTAh`, `WTG`, `WTA` (`L286-293`) | `Rule`, `WTAh`, `WTAh.IsWTG`, `WTAh.IsWTA`, `TAHom`, `IsRegularSeries`, `IsRegular` | `WTAh.lean` |
| Definition 2: Eq-restricted `WTAh` (`L326-341`) | `WTAh.IsEqRestricted` | `WTAh.lean` |
| Definition 3: Runs, weights, semantics, unambiguity (`L365-386`) | `PreRun`, `PreRun.IsValidRun`, `WTAh.runWeight`, `WTAh.IsAcceptingRun`, `WTAh.wtState`, `WTAh.series`, `WTAh.IsUnambiguous`, `WTAh.AvoidsZeroDivisors` | `WTAh.lean` |
| `WTG` / `WTA` equivalence (`L294-298`) | `WTAh.isRegularSeries_of_isWTG`, `TAHom.isRegular_of_isWTG` | `WTGToWTA.lean` |
| Lemma `lm:WTAh for hom image` (`L483-514`) | `homImageWTAh`, `isEqRestricted_homImageWTAh`, `series_homImageWTAh`, `exists_eqRestricted_homImage` | `HomImage.lean` |
| Definition `def:hR on runs` (`L521-537`) | `homRunRule`, `homRun`, `isValidRun_homRun`, `yield_homRun`, `target_homRun` | `HomImage.lean` |
| Lemma `lm:zero-divizors` (`L591-631`) | `removeZeroDivisors_eqRestricted`, `removeZeroDivisors_isWTA` | `ZeroDivisors.lean` |
| Lemma `lm:booleanization` (`L642-665`) | `WTAh.booleanize`, `WTAh.language_booleanize`, `WTAh.isUnambiguous_booleanize`, `WTAh.exists_taHom_booleanize`, `WTAh.exists_ta_booleanize_of_isWTA` | `Booleanization.lean` |
| Definition 5: Weighted linearization `lin(A, h)` (`L691-713`) | `TAHom.linearize`, `WTAh.linearize`, `WTAh.isWTG_linearize`, `WTAh.isRegularSeries_linearize` | `Linearization.lean` |
| Lemma `lm:lin is unambiguous` (`L739-759`) | `WTAh.card_acceptingRuns_linearize_le`, `WTAh.isUnambiguous_linearize`, `WTAh.series_linearize_eq_or_empty` | `Linearization.lean` |
| Lemma `lm:linB-Blin` (`L766-772`) | `WTAh.toTAHom_linearize_eq_linearize_booleanize_of_zeroSumFree`, `WTAh.toTAHom_linearize_eq_linearize_booleanize_of_coAccessible`, `WTAh.language_toTAHom_linearize_eq_language_linearize_booleanize`, `WTAh.support_series_linearize_eq_language_linearize_booleanize` | `Linearization.lean` |
| Unweighted `TAHom` regularity & decidability (`L794-808`) | `DTA`, `exists_dta_of_isRegular`, `ramsey_fin_color_four`, `TAHom.decideRegularity`, `TAHom.isRegular_iff_decideRegularity`, `TAHom.isRegular_iff_exists_linearize_eq`, `TAHom.decidableIsRegular` | `TAHomGraph.lean`, `TAHomRegularity.lean` |
| Theorem `thm:regularity` (`L776-798`) | `WTAh.isRegularSeries_of_isRegular_support`, `WTAh.isRegularSeries_iff_isRegular_support` | `Regularity.lean` |
| Corollary `cor:reg decid` (`L800-808`) | `WTAh.decideRegularity`, `WTAh.isRegularSeries_iff_decideRegularity`, `WTAh.decidableIsRegularSeries`, `WTAh.decidableIsRegularSeries_of_noZeroDivisors` | `Regularity.lean` |
| Definition 6: Tetris-free homomorphism (`L817-822`) | `TreeHom.IsTetrisFree` | `Trees.lean` |
| Definition 7: `h`-unambiguity (`L939-946`) | `PreRun.stateAt`, `WTAh.IsHomUnambiguous` | `HomUnambiguity.lean` |
| Remark `rm:tetris-free and h-unamb` (`L948-954`) | `WTAh.isUnambiguous_of_isHomUnambiguous` | `HomUnambiguity.lean` |
| Proposition `prop:tetris and unamb` (`L959-976`) | `isUnambiguous_homImageWTAh` | `HomUnambiguity.lean` |
| Corollary `cor:hom decid` (`L1041-1045`) | `homImageDecideRegularity`, `isRegularSeries_homImage_iff_decideRegularity`, `isRegularSeries_homImage_iff`, `decidableIsRegularSeries_homImage`, `decidableIsRegularSeries_homImage_of_noZeroDivisors` | `Regularity.lean` |
| Examples (`ex:hom image`, `ex:tetris`, Section 5 counterexamples) | `hTetris`, `hHatTetris`, `isTetrisFree_hTetris`, `not_injective_hTetris`, `not_isTetrisFree_hHatTetris`, `A_hom`, `A_homReg`, `not_isRegularSeries_homImage_A_hom`, `isRegularSeries_homImage_A_homReg`, `ArcticNat`, `not_isUnambiguous_homImage_A_notHUnamb`, `not_isUnambiguous_homImage_A_hat` | `Examples.lean` |

## Formalization Notes

1. **Literal automaton equality in Lemma `lm:linB-Blin` (`main.tex:766-772`, `arXiv:2309.02761`)**:
   Lemma `lm:linB-Blin` states that for an unambiguous eq-restricted `WTAh` `A` over an arbitrary commutative semiring `S`, the unweighted automaton `lin(A, h)^𝔹` literally equals `linearize(A^𝔹, h)`. Over a non-zero-sum-free commutative ring such as `ℤ`, however, an unambiguous `WTAh` may still contain a non-co-accessible state `q_c` admitting two distinct valid runs on the same tree `t` whose weights cancel (`1 + (-1) = 0`, so `wtState q_c t = 0`). Such a tree `t` belongs to the unweighted state language of `q_c` in `A^𝔹` and therefore produces a linearized rule in `linearize(A^𝔹, h)`, while its zero state weight excludes that rule from `lin(A, h)`.
   - **Witness**: `Papers.arxiv_2309_02761.linB_ne_Blin_int_counterexample` (`Counterexamples.lean`) exhibits an eq-restricted, unambiguous, zero-divisor-avoiding `WTAh` over `ℤ` with nonempty support (`A.series a ≠ 0`) for which `(A.linearize 4 hEqR 1).toTAHom _ ≠ (A.booleanize 4 hEqR).linearize 1`.
   - **Repairs and downstream proof**: `Linearization.lean` proves both sharp sufficient conditions for literal automaton equality—zero-sum freeness (`WTAh.toTAHom_linearize_eq_linearize_booleanize_of_zeroSumFree`) and co-accessibility/trimness (`WTAh.toTAHom_linearize_eq_linearize_booleanize_of_coAccessible`)—as well as unconditional language and support equality over *every* commutative semiring (`WTAh.language_toTAHom_linearize_eq_language_linearize_booleanize` and `WTAh.support_series_linearize_eq_language_linearize_booleanize`). Since Theorem `thm:regularity` only requires the language/support equality, both the general backward direction (`WTAh.isRegularSeries_of_isRegular_support`) and Theorem `thm:regularity` (`WTAh.isRegularSeries_iff_isRegular_support`) hold unconditionally without assuming trimness.

## Standing Conventions and Scope

- **Nontrivial semiring convention (`0 ≠ 1`) in Lemma `lm:zero-divizors` (`main.tex:591-599`)**:
  In the trivial (zero) semiring where `0 = 1`, every rule—including the weight-`1` sink rules of an eq-restricted `WTAh`—has weight `0`, so no eq-restricted `WTAh` can satisfy `AvoidsZeroDivisors`. Following the standard convention `0 ≠ 1` in Golan's semiring text cited in Section 2, `removeZeroDivisors_eqRestricted` assumes `[Nontrivial S]`. All downstream results (`WTAh.removeZeroDivisors_isWTA`, `WTAh.exists_taHom_booleanize`, `WTAh.exists_ta_booleanize_of_isWTA`, `WTAh.isRegularSeries_of_isRegular_support`, `WTAh.isRegularSeries_iff_isRegular_support`, and `isRegularSeries_homImage_iff`) handle the trivial semiring explicitly and hold without `[Nontrivial S]`.

- **Standing zero-divisor-avoidance convention (`main.tex:633`) on computable decision procedures**:
  Immediately after Lemma `lm:zero-divizors`, the paper adopts the standing convention *"From here on, we silently assume that each WTAh avoids zero-divizors."* (`main.tex:633`). While Theorem `thm:regularity` (`WTAh.isRegularSeries_iff_isRegular_support`) is proved unconditionally without assuming `AvoidsZeroDivisors` (invoking Lemma `lm:zero-divizors` internally), eliminating arbitrary zero-divisors in a general commutative semiring uses Dickson's lemma and is not uniform without extra effectiveness assumptions on `S`. Accordingly, the computable `Bool` decision procedures and `Decidable` instances for Corollaries `cor:reg decid` and `cor:hom decid` (`WTAh.decidableIsRegularSeries`, `decidableIsRegularSeries_homImage`) explicitly carry the standing `A.AvoidsZeroDivisors` hypothesis from `main.tex:633`, together with specializations (`WTAh.decidableIsRegularSeries_of_noZeroDivisors`, `decidableIsRegularSeries_homImage_of_noZeroDivisors`) for zero-divisor-free semirings (`[NoZeroDivisors S]`) such as `𝔹`, `ℕ`, and tropical/arctic semirings.

## Module Structure

- `Papers/arxiv_2309_02761/`: Public umbrella re-exporting all submodules.
- `Papers/arxiv_2309_02761/Trees.lean`: Ranked trees, ground trees, substitutions, tree homomorphisms, homomorphic images, and tetris-freeness.
- `Papers/arxiv_2309_02761/WTAh.lean`: `Rule`, `WTAh`, `TAHom`, `PreRun`, eq-restriction, semantics, unambiguity, and regularity predicates.
- `Papers/arxiv_2309_02761/WTGToWTA.lean`: Equivalence of unconstrained `WTG` and classical `WTA`.
- `Papers/arxiv_2309_02761/HomImage.lean`: Construction of `homImageWTAh` and `homRun` (`h^R`), proving Lemma `lm:WTAh for hom image`.
- `Papers/arxiv_2309_02761/HomUnambiguity.lean`: `h`-unambiguity, Remark `rm:tetris-free and h-unamb`, and Proposition `prop:tetris and unamb`.
- `Papers/arxiv_2309_02761/ZeroDivisors.lean`: Dickson WQO zero-divisor removal (Lemma `lm:zero-divizors`).
- `Papers/arxiv_2309_02761/Booleanization.lean`: Booleanization of `WTAh` and `WTA` (Lemma `lm:booleanization`) and forward direction of Theorem `thm:regularity`.
- `Papers/arxiv_2309_02761/Linearization.lean`: Weighted and unweighted linearizations, Lemma `lm:lin is unambiguous`, and Lemma `lm:linB-Blin`.
- `Papers/arxiv_2309_02761/TAHomGraph.lean`: Complete `DTA`, subset determinization, infinite 4-clique Ramsey theorem, computable `TAHom` graph analysis, and sufficiency of `TAHom.decideRegularity`.
- `Papers/arxiv_2309_02761/TAHomRegularity.lean`: Ramsey splicing necessity proof and computable regularity decision procedure for unambiguous `TAHom`.
- `Papers/arxiv_2309_02761/Regularity.lean`: Theorem `thm:regularity`, Corollary `cor:reg decid`, and Corollary `cor:hom decid`.
- `Papers/arxiv_2309_02761/Examples.lean`: Paper examples (`ex:tetris`, `ex:hom image`, Section 5 counterexamples) and non-degenerate joint-hypothesis witnesses.
- `Papers/arxiv_2309_02761/Counterexamples.lean`: Verified counterexample over `ℤ` to literal automaton equality in Lemma `lm:linB-Blin`.

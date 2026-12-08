# Formalization of arXiv:2307.02652v3 (Bourn–Erickson)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Palindromicity of the numerator of a statistical generating function*
- **Author(s)**: Rebecca Bourn, William Q. Erickson
- **Copyright**: Copyright © 2023 Rebecca Bourn, William Q. Erickson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02652 (`arXiv:2307.02652v3`); DOI: https://doi.org/10.1016/j.disc.2024.114336; *Discrete Mathematics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Foundational Scope

Complete, `sorry`-free formalization under standard Lean axioms of Rebecca Bourn and William Q. Erickson, *"Palindromicity of the numerator of a statistical generating function"* (`main.tex`, `arXiv:2307.02652v3`; published in *Discrete Mathematics*).

- Every cited external result used in the paper — including Bourn–Willenbring Prop. 6 (`one_sub_X_pow_mul_HpqDeriv`), Defant–Féray–Nadeau–Williams Thm. 1.2 on the Wiener index of Type A minuscule lattices (`YoungDiagram.mul_symmDiffSumDiag_eq`), Erickson Prop. 3.1 (`Combinatorics.compositionEMD_eq_symmDiffCard`), La Haye's identity (`Combinatorics.laHayeSum_eq`), Frohmader–Volkmer's scaling limit (`Papers.arxiv_2307_02652.tendsto_inv_mul_emdExpVal`), and both Section 5 propositions (`eval_one_NPoly_eq_laHayeSum` and `isNonposRealRooted_NPoly` / `splits_NPoly_real` / `forall_isRoot_NPoly_real_nonpos`, proved in Ding–Zeng after the authors' earlier conjectures) — is proved unconditionally under standard Lean axioms across `PaperLib` and `Papers/arxiv_2307_02652/`.

## Shared Mathematical Infrastructure (`PaperLib/`)

- [`PaperLib/Combinatorics/SimpleGraph/OrderedWienerSum.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/OrderedWienerSum.lean): ordered Wiener sum `SimpleGraph.orderedWienerSum`, unconditional unordered Wiener index `SimpleGraph.unorderedWienerIndex`, poset specialization `SimpleGraph.posetWienerSum`, parity, isomorphism and order-dual invariance.
- [`PaperLib/Combinatorics/Young/BoxSymmetricDiff.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Young/BoxSymmetricDiff.lean): `YoungDiagram.symmDiffCard`, Hasse distance `dist_hasse_boxDiagram`, rectangular sum `YoungDiagram.symmDiffSum`, conjugate symmetry `YoungDiagram.symmDiffSum_transpose`, and inclusion–exclusion recurrence `YoungDiagram.symmDiffSum_rec`.
- [`PaperLib/Combinatorics/Young/BoxLatticePath.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Young/BoxLatticePath.lean) & [`PaperLib/Combinatorics/Young/BoxWienerFormula.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Young/BoxWienerFormula.lean): lattice-path bijection `BoxDiagram.equivLatticePath`, slice metric, bivariate generating series in `MvPowerSeries (Fin 2) ℚ`, and proof under standard Lean axioms of Defant et al.'s closed Wiener index formula `YoungDiagram.mul_symmDiffSumDiag_eq`.
- [`PaperLib/Combinatorics/Enumerative/CompositionEMD.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Enumerative/CompositionEMD.lean): `Combinatorics.weakCompositionsFin`, `Combinatorics.weakCompEquivBoxDiagram`, `Combinatorics.compositionEMD`, optimal transport `TauCeti.wassersteinEDist 1` bridge `wassersteinEDist_one_histogramMeasure`, Erickson Prop. 3.1 (`compositionEMD_eq_symmDiffCard`), and La Haye's identity `Combinatorics.laHayeSum_eq`.

## Paper Modules (`Papers/arxiv_2307_02652/`)

All declarations in the paper modules reside in `namespace Papers.arxiv_2307_02652`.

- [`Papers/arxiv_2307_02652/`](Papers/arxiv_2307_02652/): Umbrella export module.
- [`GeneratingSeries.lean`](Papers/arxiv_2307_02652/GeneratingSeries.lean): Generating series `(1.1)`, `(2.1)`, `(1.2)`, numerator polynomials `W_{pq}` `(2.2)` (with Remark 2.1 North-to-East turn enumeration `neTurnCount` and `coeff_WpqPoly_eq_card_neTurnCount`) and `N_{pq}` `(2.3)`, proof under standard Lean axioms of `[BW, Prop. 6]`, and evaluations `N_1..N_4`.
- [`Palindromicity.lean`](Papers/arxiv_2307_02652/Palindromicity.lean): Section 2.2 recalls (`card_boxDiagram`, `symmDiffCard_example`, `symmDiffSum_conjugate` for Lemma 2.2, `symmDiffSum_construction` for Lemma 2.3), Theorem 3.1 (`NpqPoly_eq_sum_symmDiffSum`), Corollary 3.2 (palindromicity `isPalindromicAt_NPoly` and `NPoly_palindromic_totalDegree`), and Example 3.3 (`n = 4`).
- [`ExplicitFormulas.lean`](Papers/arxiv_2307_02652/ExplicitFormulas.lean): Theorem 4.1 (`mul_NPoly_eq_sum_choose`, `NPoly_map_eq_div_sum`, `N_5..N_8`), Corollary 4.2 (`strictMonoOn_coeff_NPoly`, `isUnimodalFin_coeff_NPoly`, `isLefschetzAt_NPoly`, and Theorem 1.1 `main_conjecture_settled`), Theorem 4.3 (`emdExpVal_eq`), and Remark 4.4 (`gamma_formula_eq_fv_factorial`, `tendsto_inv_mul_emdExpVal`).
- [`FurtherResults.lean`](Papers/arxiv_2307_02652/FurtherResults.lean): Section 5 Proposition 5.1 (`eval_one_NPoly_eq_laHayeSum`) and Proposition 5.2 (`splits_NPoly_real`, `nodup_roots_NPoly_real`, `isNonposRealRooted_NPoly`, `forall_isRoot_NPoly_real_nonpos`) proved unconditionally under standard Lean axioms, plus explicit `N_1..N_4` root multisets.

## Formalization Notes

None.

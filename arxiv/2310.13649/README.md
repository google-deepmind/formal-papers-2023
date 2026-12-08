# Long Increasing Subsequences and Non-Algebraicity (`arXiv:2310.13649`)

> This formalization is of v6 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Miklós Bóna's paper *Long increasing subsequences and non-algebraicity*, using canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib`.

## Formalization Notes

Paper: Miklós Bóna, *Long increasing subsequences and non-algebraicity*, `arXiv:2310.13649` (Discrete Mathematics & Theoretical Computer Science, vol. 26:1, 2024, DOI `10.46298/dmtcs.12539`).

- Positivity and index-range hypotheses left tacit in the prose are stated explicitly in the Lean formalization: `0 < c, C, K` in Lemma 2.4 (`bostan_lemma`, `bostan_lemma_real`), `1 ≤ i` in equation (2) (`defalpha`), `3 ≤ n` in Lemma 3.3 (`firstchain`) and `k - 2 ≤ n` in `firstchain_general`, `1 ≤ n` in Proposition 3.4 (`first`), `3 ≤ n` in Proposition 3.5 (`second`), and `1 ≤ n` in equation (3) (`squeeze_chain`), Theorem 3.7 (`general_theorem`), and the `k = 3` formula `avCount_patternA_three` (`|Av_n(A_{3,3})| = 2^(n-1)`, since `|Av_0(A_{k,k})| = 1` and `0^e = 0`).
- In the proof of Theorem 4.1 (`thebees_wilf`), permutations with no descents (the identity permutation `1`) vacuously satisfy the rightmost-descent construction by fixing `1`.

## Source & Attribution

- **Title**: *Long increasing subsequences and non-algebraicity*
- **Author(s)**: Miklós Bóna
- **Copyright**: Copyright © 2023 Miklós Bóna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13649v6 (`arXiv:2310.13649v6`); DOI: https://doi.org/10.46298/dmtcs.12539; Discrete Mathematics & Theoretical Computer Science, vol. 26:1, Permutation Patterns 2023, Special issues (August 21, 2024) dmtcs:12539
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled source**: `finallongtail_qed_right_aligned.tex`.
- **Open problems as explicit `Prop` predicates**: The paper's open asymptotic conjecture (Conjecture 3.1) and open right-to-left maximum bijection question (Question 5.2) are formalized as `Papers.arxiv_2310_13649.conjectureAsym` and `Papers.arxiv_2310_13649.ExistsRToLMaxBijection` and passed as explicit hypotheses to the conditional implications (`conjectureAsym_implies_conjectureNonAlg`, `isSetWilfEquivalent_patternA_patternAm_of_existsRToLMaxBijection`, `patternAm_nonalg_of_existsRToLMaxBijection`). Meanwhile, Conjecture 3.2 (`conjectureNonAlg`) is proved unconditionally by `nonalg_theorem`.
- **Explicit boundary hypotheses**: Positivity and index-range bounds left tacit in the prose (such as `0 < c, C, K` in Lemma 2.4, `1 ≤ i` in equation (2), `3 ≤ n` in Lemma 3.3 and Proposition 3.5, `1 ≤ n` in Proposition 3.4, equation (3), Theorem 3.7, and the `k = 3` formula, as well as the descent-free identity permutation in the proof of Theorem 4.1) are made explicit in the formal statements.

## Module Inventory

- [`Papers/arxiv_2310_13649/`](Papers/arxiv_2310_13649/): top-level export module importing all six paper modules.
- [`Papers/arxiv-2310.13649/Defs.lean`](Papers/arxiv_2310_13649/Defs.lean): pattern-set avoidance (`avoidsSet`), counting sequences (`avCount`), Wilf-equivalence (`IsSetWilfEquivalent`), generating series (`AvClass`, `avSeries`, `ogf_avClass_eq_avSeries`), pattern families (`patternA`, `patternB`, `patternAm`, `pattern213Tail`, `patternRevPrefix`) with explicit finite verifications (`patternA_three_eq`, `patternA_four_eq`, `patternA_five_eq`, `patternB_five_eq`, `patternAm_five_three_eq`), and open-problem predicates (`conjectureAsym`, `conjectureNonAlg`, `ExistsRToLMaxBijection` via `Equiv.Perm.IsRightToLeftMaxAt`).
- [`Papers/arxiv-2310.13649/FrontTail.lean`](Papers/arxiv_2310_13649/FrontTail.lean): entry rank (`entryRank`) and the front-tail decomposition inequalities (`firstchain_general`, `firstchain`).
- [`Papers/arxiv-2310.13649/ToolsAndBounds.lean`](Papers/arxiv_2310_13649/ToolsAndBounds.lean): Jungen's theorem (`jungen_theorem`), Regev's asymptotic formula (`regev_theorem`), even-monotone non-algebraicity (`evenMonotone_not_isAlgebraic`), Bostan's criterion (`bostan_lemma`, `bostan_lemma_real`), `conjectureAsym_implies_conjectureNonAlg`, two-sided Regev bounds (`regev_two_sided_bounds`, `defalpha`), and binomial-sum estimates (`first_general`, `first`, `second_general`, `second`).
- [`Papers/arxiv-2310.13649/LengthFiveAndGeneral.lean`](Papers/arxiv_2310_13649/LengthFiveAndGeneral.lean): exact enumeration `avCount_patternA_three` (`|Av_n(A_{3,3})| = 2^(n-1)` for `1 ≤ n`), general two-sided bounds (`general_theorem`), equation (3) (`squeeze_chain`), unconditional proof of Conjecture 3.2 (`nonalg_theorem`), and non-algebraicity of `A_{A_{k,k}}(z)` for all odd `k > 3` (`odd_gt_three_nonalg`).
- [`Papers/arxiv-2310.13649/FixingBijection.lean`](Papers/arxiv_2310_13649/FixingBijection.lean): co-rank (`coRank`), characterization of right-to-left maxima (`isRightToLeftMaxAt_iff_coRank_eq_one`), and West's bijection fixing entries of co-rank at most `ℓ - 2` (`fixing_lemma`).
- [`Papers/arxiv-2310.13649/WilfClasses.lean`](Papers/arxiv_2310_13649/WilfClasses.lean): rightmost-descent prefix replacement (`isSetWilfEquivalent_patternA_patternAm_of_existsRToLMaxBijection`), Wilf-equivalence and non-algebraicity for `Av(B_{k,k})` (`thebees_wilf`, `thebees_nonalg`, `thebees_theorem`), the Backelin--West--Xin theorem (`west_backelin_theorem`), and conditional non-algebraicity for `Av(A_{k,k,m})` (`patternAm_nonalg_of_existsRToLMaxBijection`).

## Paper-to-Lean Result Map

| Source section / label | Description | Lean 4 declaration(s) |
|:--- |:--- |:--- |
| Section 1 (`lines 81–102`) | Pattern-set avoidance, `|Av_n(S)|`, `A_S(z)` | `avoidsSet`, `avCount`, `AvClass`, `avSeries`, `ogf_avClass_eq_avSeries` |
| Section 2 (`lines 107–108`) | Algebraic power series | `isAlgebraic_iff_exists_poly_relation` |
| Theorem 2.1 (`lines 111–113`) | Jungen's non-algebraicity theorem | `jungen_theorem` |
| Theorem 2.2 (`lines 118–122`) | Regev's asymptotic for `|Av_n(12...k)|` | `regev_theorem` |
| Corollary 2.3 (`lines 124–126`) | Non-algebraicity of `A_{12...k}(z)` for even `k > 2` | `evenMonotone_not_isAlgebraic` |
| Lemma 2.4 (`lines 135–141`) | Bostan's two-sided coefficient-bound criterion | `bostan_lemma`, `bostan_lemma_real` |
| Section 3.1 (`lines 150–152`) | Definition of `A_{k,k}` and `A_{5,5}` | `patternA`, `patternA_five_eq` |
| Conjecture 3.1 (`lines 155–157`) | Asymptotic conjecture for `|Av_n(A_{5,5})|` | `conjectureAsym` |
| Line 159 & Conjecture 3.2 (`lines 161–163`) | Non-algebraicity of `A_{A_{5,5}}(z)` and implication | `conjectureNonAlg`, `conjectureAsym_implies_conjectureNonAlg` |
| Section 3.1 (`lines 170–175`) | Rank of an entry in a permutation | `entryRank`, `one_le_entryRank`, `entryRank_le_val_add_one` |
| Lemma 3.3 (`lines 179–182`) | Front-tail inequalities for `|Av_n(A_{5,5})|` | `firstchain_general`, `firstchain` |
| Equation (2) (`line 201`) | Two-sided bounds for `|Av_i(1234)|` (`1 ≤ i`) | `regev_two_sided_bounds`, `defalpha` |
| Proposition 3.4 (`lines 205–207`) | Upper bound `s_n ≤ C_1 * 10^n / n^4` | `first_general`, `first` |
| Proposition 3.5 (`lines 228–230`) | Lower bound `s_n ≥ c_1 * 10^n / n^4` | `second_general`, `second` |
| Equation (3) & Theorem 3.6 (`lines 250–259`) | Two-sided squeeze and non-algebraicity of `A_{A_{5,5}}(z)` | `squeeze_chain`, `nonalg_theorem` |
| Theorem 3.7 (`lines 262–267`) | Two-sided bounds for `|Av_n(A_{k,k})|` (`k ≥ 3`, `n ≥ 1`) | `general_theorem` |
| Section 3.2 (`lines 273–278`) | Exact `k = 3` formula and `A_{4,4}` check | `patternA_three_eq`, `avCount_patternA_three`, `patternA_four_eq` |
| Section 3.2 (`lines 281–283`) | Non-algebraicity of `A_{A_{k,k}}(z)` for odd `k > 3` | `odd_gt_three_nonalg` |
| Section 4 (`lines 292–296`) | Wilf-equivalence and `B_{k,k}` (`B_{5,5}`) | `IsSetWilfEquivalent`, `pattern213Tail`, `patternB`, `patternB_five_eq` |
| Section 4 (`lines 307–309`) | Right-to-left maxima and co-rank | `Equiv.Perm.IsRightToLeftMaxAt`, `coRank`, `isRightToLeftMaxAt_iff_coRank_eq_one` |
| Lemma 4.2 (`lines 311–314`) | West's co-rank-fixing bijection `Av_n(12...ℓ) ≃ Av_n(213...ℓ)` | `fixing_lemma` |
| Theorem 4.1 (`lines 297–300`) | Wilf-equivalence of `Av(A_{k,k})` and `Av(B_{k,k})` and non-algebraicity | `thebees_wilf`, `thebees_nonalg`, `thebees_theorem` |
| Theorem 5.1 (`lines 344–347`) | `|Av_n(12...k)| = |Av_n(m...21(m+1)...k)|` | `west_backelin_theorem` |
| Question 5.2 & Section 5 (`lines 362–368`) | Open bijection question, `A_{k,k,m}`, conditional non-algebraicity | `ExistsRToLMaxBijection`, `patternAm`, `patternAm_five_three_eq`, `isSetWilfEquivalent_patternA_patternAm_of_existsRToLMaxBijection`, `patternAm_nonalg_of_existsRToLMaxBijection` |

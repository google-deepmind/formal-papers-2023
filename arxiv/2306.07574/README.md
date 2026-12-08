# Stability for Hyperplane Covers (`arXiv:2306.07574`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Stability for hyperplane covers* by Shagnik Das, Valjakas Djaljapayan,
Yen-Chi Roger Lin, and Wei-Hsuan Yu (`arXiv:2306.07574`, version v4, compiled source
`stab-v4.tex`).

## Source & Attribution

- **Title**: *Stability for hyperplane covers*
- **Author(s)**: Shagnik Das, Valjakas Djaljapayan, Yen-Chi Roger Lin, Wei-Hsuan Yu
- **Copyright**: Copyright © 2023 Shagnik Das, Valjakas Djaljapayan, Yen-Chi Roger Lin, Wei-Hsuan Yu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.07574 (`arXiv:2306.07574v1`, v4); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, intermediate claims, theorems, corollaries, tightness constructions, and
explicit 6-dimensional almost `k`-covers from `stab-v4.tex` are
formalized strictly inside `namespace Papers.arxiv_2306_07574` and proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or `sorry`.

For Theorem 4.1 (second assertion, `stab-v4.tex:393`), rather than citing Boyd's asymptotic
`d_n = e^{(1 + o(1))n}`, the formalization proves directly under standard Lean axioms that every
prime `p > 11` with `n / 4 < p ≤ n` divides the reduced denominator `d_n = (harmonic n).den` and
combines this with the Prime Number Theorem for Chebyshev's `θ` function from
`PaperLib.NumberTheory.ExplicitPrimeAbundancy.ClassicalPNT` to establish
`n * C(n - 1, ⌊n / 2⌋) < d_n` for all sufficiently large `n`. For Theorem 1.5,
the formalization verifies Appendix A Table 2 (`k = 20`, 49 hyperplanes) verbatim together with 17
explicit `ℤ₅`-symmetric base covers for `k ∈ {23, ..., 41, 53}` using pure kernel `decide` (no
`native_decide`).

## Module Map

| Module | Paper Section | Key Contents |
| --- | --- | --- |
| `Papers/arxiv_2306_07574/Defs.lean` | §1.1 | Origin-avoiding affine hyperplanes (`IsOriginAvoidingHyperplane`, `affineHyperplaneOfVec`), Boolean cube points (`cubePoint` via `BooleanCube.vertex`), Clifton–Huang weights (`pointWeight`, `setWeight`, `hyperplaneWeight`), `∑ w(S) = H_n`, `IsAlmostCover`, `almostCoverMin` (`f(n, k)`), subadditivity. |
| `Papers/arxiv_2306_07574/PermRotation.lean` | §2–§3 | Initial segments `prefixFinset`, partial sums `prefixSum`, cyclic prefix rotations `rotatePrefix`, and full-cycle decomposition `card_filter_perm_eq_sum_basePerms`. |
| `Papers/arxiv_2306_07574/GoodBadRedundant.lean` | §1.1, §2 | `Yields`, `exists_rotatePrefix_yields`, `IsGood`, `IsBad`, `IsRedundant`, `IsSwitchablePerm`, eqs. (3) & (4), Theorem 1.2 (Clifton–Huang), eq. (2) (`ceil_harmonic_mul_le_almostCoverMin`), and `|𝒮| ≤ 2|ℛ|`. |
| `Papers/arxiv_2306_07574/WeightStability.lean` | §1.2, §3.1 | `IsWeightOneCoeff`, Section 3.1 Claim (`rotated_yields_of_min_tail_sum`), Theorem 1.3 (`weight_stability_main`, `weight_stability_main_affine`), tightness example `hyperplaneWeight_tight_example`, and Corollary 1.4 (`card_weightOne_vecs`, `card_weightOne_hyperplanes`). |
| `Papers/arxiv_2306_07574/FurtherStability.lean` | §3.2 | Section 3.2 Claim (`cyclic_bad_or_switchable_dichotomy`), Theorem 3.1 (`further_stability`, `further_stability_affine`), and tightness example for part (a) (`tight_example_gt_one`). |
| `Papers/arxiv_2306_07574/SixDimCovers.lean` | §1.2, §4.1, App. A | `harmonic_six`, kernel-decidable weighted cover verifier, Appendix A Table 2 (`appendixACover20`, `almostCoverMin_six_twenty`), 17 verified base covers, and Theorem 1.5 (`almostCoverMin_six_eq`). |
| `Papers/arxiv_2306_07574/LowerBoundImprovement.lean` | §4.1–§4.2 | Weight-`1`-only criterion for `Q⁶` (`six_dim_tight_cover_all_weight_one`), slack identity (`cover_card_sub_harmonic_mul`, eq. (5)), Theorem 4.1 (`ceil_harmonic_mul_add_one_le_almostCoverMin`, `eventually_infinite_strict_lower_bound`), and Section 4.2 Remark (`strict_lower_bound_of_modEq_neg_r`). |
| `Papers/arxiv_2306_07574/` | — | Umbrella module re-exporting all submodules above. |

## Paper-to-Lean Correspondence

| Source Item (`stab-v4.tex`) | Lean Declaration (`Papers.arxiv_2306_07574.*`) |
| --- | --- |
| Definition 1.1 (eq. (1), L71–80) | `pointWeight`, `setWeight`, `hyperplaneWeight` |
| Theorem 1.2 / Clifton–Huang Thm. 1.3 (L84–87) | `cliftonHuang_weight_le_one`, `cliftonHuang_setWeight_le_one` |
| Equation (2) (L90–92) | `ceil_harmonic_mul_le_almostCoverMin` |
| Theorem 1.3 (L102–111) | `weight_stability_main`, `hyperplaneWeight_eq_one_iff`, `weight_stability_main_affine` |
| Tightness remark for Theorem 1.3 (L113) | `hyperplaneWeight_tight_example` |
| Corollary 1.4 (L117–119) | `weightOneSignSeqEquiv`, `card_weightOne_vecs`, `card_weightOne_hyperplanes` |
| Theorem 1.5 (L134–138, L366–376) | `almostCoverMin_six_eq` |
| Definition 2.1 & eqs. (3)–(4) (L150–183) | `Yields`, `card_perm_eq_good_add_bad_add_redundant`, `hyperplaneWeight_eq_one_sub` |
| Section 3.1 Claim (L254–270) | `rotated_yields_of_min_tail_sum` |
| Theorem 3.1 (L282–288) & tight (a) (L290) | `further_stability`, `further_stability_affine`, `tight_example_gt_one` |
| Section 3.2 Claim (L303–333) | `cyclic_bad_or_switchable_dichotomy` |
| Section 4.1 weight-`1`-only remark (L378–384) | `six_dim_tight_cover_all_weight_one` |
| Theorem 4.1 (L390–420) & eq. (5) | `cover_card_sub_harmonic_mul`, `ceil_harmonic_mul_add_one_le_almostCoverMin`, `eventually_infinite_strict_lower_bound` |
| Section 4.2 Remark (L422–424) | `strict_lower_bound_of_modEq_neg_r` |
| Appendix A Table 2 (L483–547) | `appendixACover20`, `isAlmostCover_appendixACover20`, `almostCoverMin_six_twenty` |

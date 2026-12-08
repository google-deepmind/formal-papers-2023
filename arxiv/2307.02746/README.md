# The Third Hankel Determinant for Inverse Coefficients of Starlike Functions of Order 1/2

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Molla Basir Ahamed and Partha Pratim Roy, *The third Hankel determinant for inverse coefficients of starlike functions of order 1/2* ([arXiv:2307.02746v1](https://arxiv.org/abs/2307.02746)), all inside `namespace Papers.arxiv_2307_02746` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The third Hankel determinant for inverse coefficients of starlike functions of order 1/2*
- **Author(s)**: Molla Basir Ahamed, Partha Pratim Roy
- **Copyright**: Copyright © 2023 Molla Basir Ahamed, Partha Pratim Roy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02746 (`arXiv:2307.02746v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Carriers

- **Formalized scope**: Every compiled mathematical definition, lemma, coefficient formula, closed-cuboid optimization bound, extremal witness, main theorem, and invariance conclusion in `main.tex` (Lemma 1.1, Eq. (1.4), Eq. (1.7), Eqs. (2.1)–(2.10), Theorem 2.1, Questions 1.1–1.2, and Remark 2.1(i)–(ii)).
- **Canonical shared carriers**: Stated on `Complex.IsStarlikeOfOrder`, `Complex.IsConvexAnalytic`, `Complex.IsNormalizedCaratheodory`, `Complex.taylorCoeffZero`, `Complex.localInvZero`, `Complex.invTaylorCoeff`, and `Complex.taylorHankelDet` from `PaperLib`.

## Formalization Notes

During formalization of `main.tex` (`arXiv:2307.02746v1`), six typographical or intermediate algebraic discrepancies in the source formulas and proof steps were repaired, with compiling counterexample witnesses proved under standard Lean axioms in `Papers/arxiv_2307_02746/MainResult.lean`:

1. **Exponent `-a_3^2` for `-a_3^3` in `H_3(1)(f)` (Eq. (1.5), `main.tex:279`, `arXiv:2307.02746v1`)**: The printed expansion `2 a_2 a_3 a_4 - a_3^2 - a_4^2 + a_3 a_5 - a_2^2 a_5` replaces `-a_3^3` by `-a_3^2`. `Complex.taylorHankelDet_three_one_of_normalized` proves the exact expansion with `-a_3^3`, and `Papers.arxiv_2307_02746.erratum_eq15_a3_sq_vs_cube_counterexample` gives a concrete witness on `f(z) = z / (1 - z / 2) ∈ S*(1/2)` (where `H_3(1)(f) = 0 ≠ -3/64`).
2. **Misplaced `+ 2 c^2 δ^2` term in `g_1(c, δ)` (Eq. (2.9), `main.tex:369`, `arXiv:2307.02746v1`)**: The printed formula `g_1(c, δ) := δ^2 (4 - c^2)^2 (2 c^2 - (36 - 13 c^2) δ) + 2 c^2 δ^2` leaves `2 c^2 δ^2` outside `(4 - c^2)^2` rather than factoring `2 c^2 δ^4` inside `(4 - c^2)^2` (as in `main.tex:468`). `Papers.arxiv_2307_02746.g₁Inv` and `Papers.arxiv_2307_02746.hankelInvPoly_eq_param` establish the exact identity, and `Papers.arxiv_2307_02746.erratum_eq215_g1_misplaced_term_counterexample` witnesses the divergence at `(c, δ, η, ρ) = (1, 1, 0, 0)` (`-171 ≠ -187`).
3. **Omitted absolute value on `36 - 13 c^2` in `h_1(c, x)` (Eq. (2.10) and Cases 3.5–3.6, `main.tex:383,468,483`, `arXiv:2307.02746v1`)**: For `c ∈ (6 / √13, 2]`, `36 - 13 c^2 < 0`, so the signed expression is smaller than `|g_1(c, δ)|` at `δ = 1`. `Papers.arxiv_2307_02746.cuboidBoundInv` uses `|36 - 13 c^2|` (dominated by `Papers.arxiv_2307_02746.cuboidMajorant` with `36 + 13 c^2`), proved in `Papers.arxiv_2307_02746.norm_hankelInvPoly_le_cuboidMajorant` and `Papers.arxiv_2307_02746.cuboidMajorant_le_1024`, while `Papers.arxiv_2307_02746.erratum_h1_missing_abs_counterexample` exhibits the failure of the un-absoluted bound at `(c, δ) = (9/5, 1)`.
4. **Coefficients on `x = 1` in Cases 2.1 and 3.4 (`main.tex:401,464`, `arXiv:2307.02746v1`)**: On `x = 1`, the repaired bound evaluates to `(4 - c^2)^2 (4 c^2 + |36 - 13 c^2|)` rather than `(4 - c^2)^2 (36 - 13 c^2)` (`main.tex:401`) or `(4 - c^2)^2 (36 - c^2)` (`main.tex:464`). `Papers.arxiv_2307_02746.cuboidBoundInv_edge_x_one_le` proves `cuboidBoundInv c 1 y ≤ 576` for all `c ∈ [0, 2]`, and `Papers.arxiv_2307_02746.erratum_case21_coeff_counterexample` refutes both printed formulas at `c = 1, y = 1/2`.
5. **Omitted factor of `x` in Case 3.2 (`main.tex:449`, `arXiv:2307.02746v1`)**: On `c = 0`, `M(0, x, 0) = 1152 x - 576 x^3 = 576 x (2 - x^2)` (as in Case 2.3 at `main.tex:415`); omitting `x` yields `1170 > 1024` and `1098 > 1024` at `(x, y) = (1/2, 1/2)`. `Papers.arxiv_2307_02746.cuboidMajorant_edge_c_zero_y_zero_le` and `Papers.arxiv_2307_02746.cuboidMajorant_le_1024` establish the corrected bounds, and `Papers.arxiv_2307_02746.erratum_case32_missing_x_counterexample` witnesses the discrepancy at `(1/2, 1/2)`.
6. **Sign of `A_4` for the extremal function (`main.tex:511`, `arXiv:2307.02746v1`)**: Substituting `a_2 = a_3 = a_5 = 0`, `a_4 = 1/3` into `A_4 = 5 a_2 a_3 - 5 a_2^3 - a_4` (Eq. (1.7)) gives `A_4 = -1/3` rather than `1/3` (leaving `|H_3(1)(f_0^{-1})| = |-A_4^2| = 1/9` unchanged). `Papers.arxiv_2307_02746.invTaylorCoeff_extremalCubeRoot_two_to_five`, `Papers.arxiv_2307_02746.taylorHankelDet_localInvZero_extremalCubeRoot_three_one`, and `Papers.arxiv_2307_02746.erratum_extremal_A4_sign_counterexample` verify `A_4 = -1/3` and `H_3(1)(f_0^{-1}) = -1/9`.

## Module Map

| File | Paper Coverage | Key Declarations |
| --- | --- | --- |
| `Papers/arxiv_2307_02746/` | Umbrella re-export | Imports all paper modules |
| `Papers/arxiv_2307_02746/StarlikeHalfCoeffs.lean` | Lemma 1.1, Eq. (1.7), Eqs. (2.2)–(2.8), rotational reduction | `lem_liberaZlotkiewicz_four`, `starlikeHalfCaratheodory`, `invTaylorCoeff_two_of_isStarlikeOfOrder_half`..`five`, `taylorHankelDet_localInvZero_three_one_eq_caratheodory_poly`, `taylorHankelDet_three_one_eq_caratheodory_poly`, `exists_conj_unit_isStarlikeOfOrder_half_coeff_one_nonneg` |
| `Papers/arxiv_2307_02746/CuboidOptimization.lean` | Parameterization Eq. (2.9), triangle bound Eq. (2.10), closed-cuboid Cases 1–4 | `hankelInvPoly_eq_param`, `hankelDirPoly_eq_param`, `cuboidMajorant`, `norm_hankelInvPoly_le_cuboidMajorant`, `norm_hankelDirPoly_le_cuboidMajorant`, `cuboidMajorant_le_1024`, `cuboidBoundInv_edge_x_one_le`, `cuboidMajorant_edge_c_zero_y_zero_le`, `cuboidMajorant_zero_zero_one` |
| `Papers/arxiv_2307_02746/MainResult.lean` | Extremal Eq. (2.1), Theorem 2.1, Questions 1.1–1.2, Remark 2.1(i)–(ii), Marx–Strohhäcker convex corollary, source formula comparison witnesses | `extremalCubeRoot`, `isStarlikeOfOrder_half_extremalCubeRoot`, `theorem_2_1_bound`, `theorem_2_1_invFunOn_bound`, `theorem_2_1_sharp`, `isGreatest_norm_hankelInv_isStarlikeOfOrder_half`, `sSup_norm_hankelInv_isStarlikeOfOrder_half`, `norm_taylorHankelDet_three_one_le_one_ninth_of_isStarlikeOfOrder_half`, `sSup_norm_hankelInv_eq_sSup_norm_hankel`, `norm_taylorHankelDet_localInvZero_le_one_ninth_of_isConvexAnalytic` |
| `PaperLib/Analysis/UnivalentFunctions/MarxStrohhacker.lean` | Reusable Marx–Strohhäcker inclusion Eq. (1.4), starlike and `H₃(1)` rotational invariance, nonnegative-`c₁` fourth-order Carathéodory parameterization | `Complex.IsConvexAnalytic.isStarlikeOfOrder_half`, `Complex.IsStarlikeOfOrder.conj_unit`, `Complex.IsStarlikeOfOrder.rotateNormalized`, `Complex.IsNormalizedAnalytic.norm_taylorHankelDet_conj_unit`, `Complex.IsNormalizedCaratheodory.exists_coeff_one_to_four_real_nonneg_repr` |

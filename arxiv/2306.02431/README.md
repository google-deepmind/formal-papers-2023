# Sharp Coefficient Bounds for Starlike Functions Associated with Gregory Coefficients

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the preprint *Sharp coefficients bounds for Starlike functions associated with Gregory coefficients* (`arXiv:2306.02431`, v1, 2023-06-04) by Erhan Deniz, Sercan Kazımoğlu, and Hari Mohan Srivastava.

All declarations live in `namespace Papers.arxiv_2306_02431` and every theorem is proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). Every compiled definition, preliminary lemma, theorem, remark, sharpness statement, and open conjecture formulation in `Gregory1.tex` is formalized, with two intermediate algebraic coefficient typos corrected and accompanied by formal counterexamples (see [Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *Sharp coefficients bounds for Starlike functions associated with Gregory coefficients*
- **Author(s)**: Erhan Deniz, Sercan Kazımoğlu, Hari Mohan Srivastava
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.02431 (`arXiv:2306.02431v1`, v1, 2023-06-04); arXiv math.CV
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Inventory

- [`Papers/arxiv_2306_02431/`](Papers/arxiv_2306_02431/): root export module re-exporting the entire formalization.
- [`GregoryKernel.lean`](Papers/arxiv_2306_02431/GregoryKernel.lean): Gregory generating function $\Psi(z) = z / \ln(1+z)$, `IsNormalizedCaratheodory` proof, convergent power series `hasSum_gregoryKernel`, Gregory coefficients $G_0, \dots, G_6$, the class $\mathcal{S}_G^*$ (`IsGregoryStarlike`), and extremal functions `gregoryExtremal k` ($f_k$).
- [`CaratheodoryLemmas.lean`](Papers/arxiv_2306_02431/CaratheodoryLemmas.lean): Libera–Złotkiewicz parameterization (`libera_zlotkiewicz_repr`), Carathéodory bound (`caratheodory_coeff_norm_le_two`), generalized Pommerenke inequality (`caratheodory_coeff_add_sub_mul_le`, `caratheodory_coeff_add_sub_mul_real_le`), third-order Libera–Złotkiewicz inequality (`caratheodory_third_sub_two_mul_add_le_two`), Ravichandran–Verma fourth-order inequality (`ravichandran_verma_ineq`), and Choi–Kim–Sugawa / Ohno–Sugawa quadratic disc maximum bridges (`ohno_sugawa_disc_max_le`, `ohno_sugawa_disc_max_isGreatest`).
- [`GregoryCoeffs.lean`](Papers/arxiv_2306_02431/GregoryCoeffs.lean): Schwarz–Carathéodory bridge for $\mathcal{S}_G^*$, Taylor expansions of $w$, $\Psi \circ w$, and $z f'(z) / f(z)$, explicit formulas for $a_2, \dots, a_6$, $\beta_1, \dots, \beta_4$, and $A_2, A_3, A_4$, plus disproofs and repairs for the intermediate expansion typos in (3.3) and (3.28).
- [`CoefficientBounds.lean`](Papers/arxiv_2306_02431/CoefficientBounds.lean): sharp estimates for $a_2, \dots, a_5$ and upper bound for $a_6$, open conjectures (`GregorySixthCoeffConjecture`, `GregoryAllCoeffsConjecture`), Fekete–Szegő bound, $|a_2 a_3 - a_4| \le 1/6$, $|a_2 a_4 - a_3^2| \le 1/16$, and $|H_3(1)| \le 43/576$.
- [`LogAndInverseBounds.lean`](Papers/arxiv_2306_02431/LogAndInverseBounds.lean): sharp logarithmic coefficient bounds $|\beta_1|, \dots, |\beta_4|$ and inverse Taylor coefficient bounds $|A_2| \le 1/2$, $|A_3| \le 5/12$, $|A_4| \le 31/72$ (including sharpness on `gregoryExtremal 1` and `Function.invFunOn` corollaries).

## Paper-to-Lean Correspondence

| Compiled Source Item (`Gregory1.tex`) | Primary Lean 4 Declarations (`Papers.arxiv_2306_02431.`) |
| :--- | :--- |
| Section 1 (`180–200`): $\Psi(z) = z / \ln(1+z)$, $G_0 \dots G_6$, $\mathcal{S}_G^*$, `gregory.pdf` | `gregoryKernel`, `isNormalizedCaratheodory_gregoryKernel`, `hasSum_gregoryKernel`, `gregoryCoeff_zero`..`gregoryCoeff_six`, `IsGregoryStarlike`, `IsGregoryStarlike.isSchlicht`, `IsGregoryStarlike.conj_unit` |
| Lemma 2.1 (`206–222`, (2.1)–(2.2)) | `libera_zlotkiewicz_repr` |
| Lemma 2.2 (`224–247`, (2.3)–(2.5)) | `caratheodory_coeff_norm_le_two`, `caratheodory_third_sub_two_mul_add_le_two`, `caratheodory_coeff_add_sub_mul_le`, `caratheodory_coeff_add_sub_mul_real_le` |
| Lemma 2.3 (`249–266`, (2.6)–(2.7)) | `ravichandranVermaCond`, `exists_ravichandranVermaCond`, `exists_not_ravichandranVermaCond`, `ravichandran_verma_ineq` |
| Lemma 2.4 (`268–313`, Ohno–Sugawa disc maximum) | `ohno_sugawa_disc_max_le`, `ohno_sugawa_disc_max_isGreatest` (via `Complex.choiKimSugawaY`) |
| Equations (3.1)–(3.9) (`378–442`) | `exists_schwarz_and_caratheodory_of_isGregoryStarlike`, `schwarz_coeff_one_to_five`, `taylorCoeffZero_gregoryKernel_comp_schwarz` (repaired), `not_forall_gregory_eq23_literal`, `taylorCoeffZero_logDerivNormalized_zero_to_five`, `gregoryStarlike_taylorCoeffs` |
| Extremal maps (3.10)–(3.14) (`474–487`) | `gregoryExtremal`, `isGregoryStarlike_gregoryExtremal`, `taylorCoeffZero_gregoryExtremal_eq_zero`, `taylorCoeffZero_gregoryExtremal_succ`, `logCoeff_gregoryExtremal_self` |
| Theorem 3.1 (`367–489`) | `norm_taylorCoeffZero_two_le`..`norm_taylorCoeffZero_six_le`, `gregoryStarlike_taylorCoeff_bounds`, `exists_isGregoryStarlike_norm_taylorCoeffZero_eq`, `isGreatest_norm_taylorCoeffZero`, `isGreatest_norm_taylorCoeffZero_two`..`isGreatest_norm_taylorCoeffZero_five` |
| Conjecture 3.2 (`491–508`) | `GregorySixthCoeffConjecture`, `GregoryAllCoeffsConjecture`, `GregoryAllCoeffsConjecture.sixth`, `gregoryExtremal_five_sixth_coeff`, `gregoryExtremal_coeff_attains` |
| Theorem 3.3 (`518–629`, (3.15)–(3.17)) | `norm_feketeSzego_le`, `exists_isGregoryStarlike_norm_feketeSzego_eq`, `isGreatest_norm_feketeSzego`, `norm_taylorCoeff_two_mul_three_sub_four_le`, `exists_isGregoryStarlike_norm_two_mul_three_sub_four_eq`, `norm_taylorHankelDet_two_two_le`, `norm_taylorCoeff_two_mul_four_sub_three_sq_le`, `exists_isGregoryStarlike_norm_taylorHankelDet_two_two_eq` |
| Remark 3.4 (`631–639`) | `norm_taylorHankelDet_three_one_le` |
| Identities (3.20)–(3.23), (3.25)–(3.29) (`673–732`) | `IsNormalizedAnalytic.logCoeff_four`, `normalizedAnalytic_logCoeffs`, `gregoryStarlike_logCoeffs` (repaired), `gregory_ba4_literal_counterexample`, `not_forall_gregory_ba4_literal` |
| Theorem 3.5 (`689–749`, (3.24)) | `norm_logCoeff_one_le`..`norm_logCoeff_four_le`, `gregoryStarlike_logCoeff_bounds`, `exists_isGregoryStarlike_norm_logCoeff_eq` |
| Identities (3.32), (3.34)–(3.36) (`778–808`) | `schlicht_invCoeffs`, `gregoryStarlike_invCoeffs` |
| Theorem 3.6 (`788–936`, (3.33), `gregoryinversegraphic.pdf`) | `norm_invTaylorCoeff_two_le`..`norm_invTaylorCoeff_four_le`, `gregoryStarlike_invTaylorCoeff_bounds`, `norm_taylorCoeffZero_invFunOn_two_le`..`norm_taylorCoeffZero_invFunOn_four_le`, `invTaylorCoeff_gregoryExtremal_one_four`, `exists_isGregoryStarlike_norm_invTaylorCoeff_two_eq`..`exists_isGregoryStarlike_norm_invTaylorCoeff_four_eq` |

## Formalization Notes

- **Generalized Carathéodory inequalities**: `caratheodory_coeff_norm_le_two`, `caratheodory_coeff_add_sub_mul_le`, `caratheodory_third_sub_two_mul_add_le_two`, and `ravichandran_verma_ineq` are proved via Herglotz integral $L^2$ Cauchy–Schwarz estimates for all `IsNormalizedCaratheodory` functions without assuming `p₁ ≥ 0`, strictly generalizing Lemma 2.2 and Lemma 2.3.
- **Sharpness of the inverse coefficient bound $|A_4| \le 31/72$**: While Theorem 3.6 (`Gregory1.tex:798`) states "These bounds are sharp, except $A_4$", the boundary case $\sigma = 2$ in the proof is actually attained by `gregoryExtremal 1`, whose inverse fourth coefficient is `invTaylorCoeff (gregoryExtremal 1) 4 = -31 / 72` (`invTaylorCoeff_gregoryExtremal_one_four`). Thus `|A_4| ≤ 31 / 72` is also sharp (`exists_isGregoryStarlike_norm_invTaylorCoeff_four_eq`). In addition, `Gregory1.tex:935` writes `|A_3| ≤ 31/72` as a minor prose slip at the end of the `|A_4|` estimate (the sharper bound `|A_3| ≤ 5/12` holds unconditionally on $\mathcal{S}_G^*$).
- **Figures**: `gregory.pdf` depicts the starlike image $\Psi(\mathcal{U})$ symmetric about the real axis in the right half-plane, matching `re_pos_gregoryKernel` and `IsGregoryStarlike`. `gregoryinversegraphic.pdf` graphs $H_1(\sigma) = \frac{\sqrt{400 - 7\sigma^2}(19\sigma^2 + 48)}{576\sqrt{93}}$ on $(0, 2)$; in `LogAndInverseBounds.lean` (`invTaylorCoeff_four_subcase_C5`), the upper bound $H_1(\sigma) \le 31/72$ is verified algebraically via the exact polynomial identity $93 \cdot 248^2 - (400 - 7t)(19t + 48)^2 = (4 - t)(1199568 + (121524 - 2527t)t)$ for $t = \sigma^2 \in (0, 4)$.
- **Intermediate formula discrepancies**: Two minor algebraic discrepancies in intermediate coefficient expansions in `Gregory1.tex` (`arXiv:2306.02431`, v1, 2023-06-04) are formally disproved under standard Lean axioms and repaired in [`GregoryCoeffs.lean`](Papers/arxiv_2306_02431/GregoryCoeffs.lean) (all main theorems in the paper remain valid as stated):
  1. **Sign typo in the $z^5$ coefficient of $\Psi(w(z))$ ((3.3), `Gregory1.tex:413`)**:
     - **Printed formula**: The $p_1 p_4$ term in the $z^5$ coefficient of `(1/46080) (...)` is printed as `+ 13440 p_1 p_4`.
     - **Disproof under standard Lean axioms**: `Papers.arxiv_2306_02431.not_forall_gregory_eq23_literal` refutes the literal printed identity under all standing hypotheses (`f ∈ IsGregoryStarlike`, `ω` a Schwarz map, `p ∈ IsNormalizedCaratheodory`, `p₁ ≥ 0`, and subordination), witnessed by `gregoryExtremal 1`, `ω = id`, and `p z = (1 + z) / (1 - z)` (where the true fifth Taylor coefficient of `gregoryKernel ∘ ω` is `3/160`, whereas the literal printed right-hand side evaluates to `1129/480`).
     - **Repair**: The true coefficient is `- 13440 p_1 p_4`, formalized in `Papers.arxiv_2306_02431.taylorCoeffZero_gregoryKernel_comp_schwarz` and consistent with the downstream formula (3.9) (`Gregory1.tex:439`), which correctly uses `- 29520 p_1 p_4`.
  2. **Digit typo in the unfactored fourth logarithmic coefficient formula $\beta_4$ ((3.28), `Gregory1.tex:709`)**:
     - **Printed formula**: The unfactored expression for $\beta_4$ inside the proof of Theorem 3.5 reads
       $-\frac{1}{92160}(649 p_1^4 + 1680 p_2^2 + 3360 p_1 p_3 - 3060 p_1^2 p_2 - 2280 p_4)$.
     - **Disproof under standard Lean axioms**: `Papers.arxiv_2306_02431.gregory_ba4_literal_counterexample` and `Papers.arxiv_2306_02431.not_forall_gregory_ba4_literal` refute the literal printed identity under all standing hypotheses, witnessed by `gregoryExtremal 4` and `p z = (1 + z^4) / (1 - z^4)` (`p₁ = p₂ = p₃ = 0`, `p₄ = 2`), where `logCoeff (gregoryExtremal 4) 4 = 1/16` while the literal printed right-hand side evaluates to `19/384`.
     - **Repair**: The true coefficient of $p_4$ inside the parentheses is `- 2880 p_4` (matching `92160 / 32 = 2880` and the immediately following equation (3.29) at `Gregory1.tex:730`), formalized in `Papers.arxiv_2306_02431.gregoryStarlike_logCoeffs`.

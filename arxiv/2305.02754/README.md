# A Lower Bound for the Beta Function (`arXiv:2305.02754v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tiehong Zhao and Miaokun Wang, *"A lower bound for the beta function"* (`arXiv:2305.02754v1`), proving that for all $(x, y) \in (0, 1] \times (0, 1]$,

$$B(x, y) > \frac{x + y}{x y}\left(1 - \frac{2 x y}{x + y + 1}\right).$$

## Scope

Formalizes every definition, lemma, remark, example, case split, and theorem of `arXiv:2305.02754v1` (Section 1 comparison of Alzer's and Ivády's bounds, Theorem 1.1, Remark 1.1; Section 2 Lemmas 2.1–2.4, Remark 2.1, and Examples 2.1–2.2; Section 3 Case 1 and Case 2 with Subcases A, B, and C).

## Formalization Notes

- **Equality locus of Ivády's beta inequality (`main.tex:162–164`, `arXiv:2305.02754v1`)**: In the Section 1 historical summary of Ivády's double inequality (Eq. (1.2)),
  $$\frac{x + y - x y}{x y} \le B(x, y) \le \frac{x + y}{x y (1 + x y)} \qquad (x, y \in (0, 1]),$$
  the source text states that equality holds only for $x = y = 1$. On $(0, 1] \times (0, 1]$, equality holds in both inequalities whenever $x = 1$ or $y = 1$ (that is, along the full boundary union $\{1\} \times (0, 1] \cup (0, 1] \times \{1\}$), since $B(1, y) = 1 / y = (1 + y - y) / (1 \cdot y) = (1 + y) / (1 \cdot y \cdot (1 + y))$ for every $y \in (0, 1]$ and symmetrically when $y = 1$. Remark 1.1's subsequent deduction that equality cannot hold simultaneously in Eq. (1.3) for $x + y \ge 1$ remains unaffected, because $x = 1 \lor y = 1$ on $(0, 1]^2$ implies $x + y > 1$, where the second inequality in Eq. (1.3) is strict.
  - **Formalized boundary witness and disproofs**: `Papers.arxiv_2305_02754.ivady_beta_lower_boundary_counterexample`, `Papers.arxiv_2305_02754.not_ivady_eq_only_one_one`, and `Papers.arxiv_2305_02754.not_ivady_upper_eq_only_one_one` in [`MainTheorem.lean`](Papers/arxiv_2305_02754/MainTheorem.lean) (at $(1, 1/2) \in (0, 1]^2$).
  - **Sharp equality characterizations (`x = 1 ∨ y = 1`)**: `ProbabilityTheory.ivady_beta_lower_eq_iff` and `ProbabilityTheory.ivady_beta_upper_eq_iff` in [`AlzerIvady.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/DigammaBounds/AlzerIvady.lean) (recalled as `Papers.arxiv_2305_02754.ivady_beta_lower_eq_iff` and `Papers.arxiv_2305_02754.ivady_beta_upper_eq_iff` in [`DigammaLemmas.lean`](Papers/arxiv_2305_02754/DigammaLemmas.lean)).
- **Index notation in Section 3, Case 2 property `(iv)` (`main.tex:426`, `arXiv:2305.02754v1`)**: The source text prints $1/5 \le x \le 4/5$ for the $y$-range of $F(1/5, y) > 0$; formalized with the intended variable $y \in [1/5, 4/5]$ as `Papers.arxiv_2305_02754.betaLowerDiff_boundary_one_fifth` in [`CaseTwo.lean`](Papers/arxiv_2305_02754/CaseTwo.lean).

## Source & Attribution

- **Title**: *A lower bound for the beta function*
- **Author(s)**: Tiehong Zhao, Miaokun Wang
- **Copyright**: Copyright © 2023 Tiehong Zhao, Miaokun Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02754 (`arXiv:2305.02754v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

### Reusable Background (`PaperLib`)

- [`PaperLib/Analysis/SpecialFunctions/DigammaBounds/AlzerIvady.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/DigammaBounds/AlzerIvady.lean):
  - **Lemma 2.1** (`Real.alzer_digamma_sub_gt`, `Real.div_lt_digamma_add_one_sub_digamma_add`): Alzer's rational telescoping lower bound for $\psi(x + 1) - \psi(x + s)$ ($s \in (0, 1)$, $x > 0$) and companion upper bound.
  - **Ivády's beta bounds** (`ProbabilityTheory.ivady_beta_lower`, `ProbabilityTheory.ivady_beta_upper`, `ProbabilityTheory.ivady_beta_lower_strict`, `ProbabilityTheory.ivady_beta_lower_eq_iff`, `ProbabilityTheory.ivady_beta_upper_eq_iff`): sharp rational bounds on $B(x, y)$ for $(x, y) \in (0, 1]^2$.
- [`PaperLib/Analysis/SpecialFunctions/DigammaBounds/YangPolygamma.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/DigammaBounds/YangPolygamma.lean):
  - **Lemma 2.2** (`Real.yangDigammaApprox`, `Real.yangTrigammaApprox`, `Real.yangTetragammaApprox`, `Real.yangTrigammaApprox_four_fifths_lt_polygamma_one`, `Real.polygamma_one_lt_yangTrigammaApprox_two_fifths`, `Real.yangTetragammaApprox_two_fifths_lt_polygamma_two`, `Real.polygamma_two_lt_yangTetragammaApprox_four_fifths`): Yang's two-parameter rational approximations $\mathcal{L}_x(x, a)$ and $\mathcal{L}_{xx}(x, a)$ at $a \in \{2/5, 4/5\}$ bounding $\psi'(x + 1)$ and $\psi''(x + 1)$ for $x > 0$.
- [`PaperLib/Analysis/SpecialFunctions/DigammaBounds/YangPolygammaSharp.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/DigammaBounds/YangPolygammaSharp.lean):
  - **Sharp Lemma 2.2** (`Real.yangCriticalA_strict_chain`, `Real.yangTrigammaApprox_chain`, `Real.yangTetragammaApprox_chain`, `Real.forall_yangTrigammaApprox_lt_polygamma_one_iff`, `Real.forall_polygamma_one_lt_yangTrigammaApprox_iff`, `Real.forall_yangTetragammaApprox_lt_polygamma_two_iff`, `Real.forall_polygamma_two_lt_yangTetragammaApprox_iff`): full sharp trigamma and tetragamma chains with critical constants $a_1, a_2, a_3$ and best-possible constant characterizations on $(1/15, \infty)$.

### Paper Formalization (`Papers/arxiv_2305_02754`)

- [`Papers/arxiv_2305_02754/`](Papers/arxiv_2305_02754/): Root module re-exporting all formalization components.
- [`Papers/arxiv_2305_02754/DigammaLemmas.lean`](Papers/arxiv_2305_02754/DigammaLemmas.lean):
  - **Section 1 Eq. (1.2), Lemma 2.1, and full Lemma 2.2**: 1-to-1 recalls inside `namespace Papers.arxiv_2305_02754` of Ivády's inequalities and equality loci (`ivady_beta_lower`, `ivady_beta_upper`, `ivady_beta_lower_eq_iff`, `ivady_beta_upper_eq_iff`), Alzer's digamma bound (`alzer_digamma_sub_gt`), and Yang's full sharp trigamma/tetragamma chains and best-possible constant characterizations (`lemma_2_2_trigamma`, `lemma_2_2_tetragamma`, `yangTrigammaApprox_a1_best`, `yangTrigammaApprox_a2_best`, `yangTetragammaApprox_a3_best`, `yangTetragammaApprox_a1_best`).
- [`Papers/arxiv_2305_02754/PosNegPolynomial.lean`](Papers/arxiv_2305_02754/PosNegPolynomial.lean):
  - **Lemma 2.4 & Remark 2.1**: Positive-Negative (PN) and Negative-Positive (NP) type polynomials (`posNegPoly`), unique positive root existence (`existsUnique_pos_root_posNegPoly`), and interval sign preservation (`posNegPoly_pos_on_Icc_of_pos`, `posNegPoly_neg_on_Ioi_of_neg`).
- [`Papers/arxiv_2305_02754/AuxiliaryPolynomials.lean`](Papers/arxiv_2305_02754/AuxiliaryPolynomials.lean):
  - **Examples 2.1 & 2.2**: positivity certificates for $p_0, \dots, p_4$ (`zhaoWangP0_pos`–`zhaoWangP4_pos`), strict root chain $0 < x_1 < x_2 < x_3 < x_4 < x_5 < 1/2$ for $q_1, \dots, q_5$ (`zhaoWangQRoot_strict_chain`), and sequential negativity implications (`zhaoWangQ1_le_imp_Q2_neg`–`zhaoWangQ4_neg_imp_Q5_neg`).
  - **Section 3, Case 1 bivariate polynomial**: strict positivity of $Q(x, y)$ on $[1/5, 1/2] \times [0, 1 - x]$ (`zhaoWangBigQ_pos`) and partial-fraction combination (`case_one_alzer_rational_eq`).
- [`Papers/arxiv_2305_02754/DiagonalAndCaseOne.lean`](Papers/arxiv_2305_02754/DiagonalAndCaseOne.lean):
  - **Lemma 2.3**: strict positivity of the diagonal log-beta difference $f(x) > 0$ on $(0, (\sqrt{3} + 1)/2)$ (`diagLogBetaDiff_pos`).
  - **Section 3, Case 1**: normalized log-beta difference $F(x, y)$ (`betaLowerDiff`), partial derivatives $\partial_x F$ and $\partial_y F$, and positivity $F(x, y) > 0$ on $1/5 \le x \le 1/2$, $x \le y \le 1 - x$ (`betaLowerDiff_pos_case_one`).
- [`Papers/arxiv_2305_02754/CaseTwo.lean`](Papers/arxiv_2305_02754/CaseTwo.lean):
  - **Section 3, Case 2**: directional derivative difference $G(x, y) = \partial_x F - \partial_y F$ (`betaLowerGradDiff`), positivity across Subcases A, B, and C (`betaLowerGradDiff_pos`), boundary analysis on $\partial D$, and positivity $F(x, y) > 0$ on $0 < x < 1/5$, $x \le y \le 1 - x$ (`betaLowerDiff_pos_case_two`).
- [`Papers/arxiv_2305_02754/MainTheorem.lean`](Papers/arxiv_2305_02754/MainTheorem.lean):
  - **Section 1, Remark 1.1 & Section 3 assembly**: improvement of Ivády's lower bound over Alzer's optimal lower bound on $x + y \le 1$ (`ivady_beta_lower_gt_alzer`, `ivady_beta_lower_gt_alzer_optimal`), non-simultaneous equality analysis on $x + y \ge 1$ (`beta_gt_betaLowerBound_of_one_le_add`), strict improvement over Ivády's lower bound on $0 < x + y < 1$ (`betaLowerBound_gt_ivady_lower_of_add_lt_one`), Section 3 Case 2 boundary property `(i)` (`betaLowerDiff_boundary_add_one`), **Theorem 1.1** (`zhao_wang_beta_lower_bound`), non-vacuity witness, and disproofs of the equality-only-at-$(1, 1)$ claim (`ivady_beta_lower_boundary_counterexample`, `not_ivady_eq_only_one_one`, `not_ivady_upper_eq_only_one_one`).

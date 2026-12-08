# Formalization of *A note on a generalized double series* (`arXiv:2309.03342v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Robert Reynolds, *A note on a generalized double series* (`arXiv:2309.03342v1`, 2023), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no `sorry`s and no additional axioms.

## Formalization Notes

This section records compiled mathematical discrepancies identified in `amsproc-template.tex` (`arXiv:2309.03342v1`, Robert Reynolds, *A note on a generalized double series*). Every discrepancy below is locally repairable; each entry cites a formal counterexample theorem proved under standard Lean axioms in `Papers/arxiv_2309_03342/Errata.lean` together with the corresponding amended theorem.

### 1. Missing $-2 i$ prefactor in Eq. (3.1) (`amsproc-template.tex:170-178`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:170-178`)**: The derivation prose on line 167 specifies multiplying both sides of Eq. (1.3) by $-2 i (-1)^y e^{i b m (2 y + 1)}$, and the first and fourth members of Eq. (3.1) retain this factor (giving $-i \sec(b(m+w))$ on the fourth line). However, the two intermediate series expressions on lines 173 and 175 omit the prefactor $-2 i$, so they evaluate to $(-2 i)^{-1} = \frac{i}{2}$ times the first and fourth members.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_gen_sec_missing_prefactor` (at $a = 1, b = 1, m = 1/2 + i, r = 1/4, k = 0$, satisfying $-1 < \mathrm{Re}(m) < 1$ as well as $\mathrm{Re}(w + m) \ge 1/4 > 0$ and $\mathrm{Im}(m + w) \ge 3/4 > 0$ everywhere on $C(0, 1/4)$).
- **Formalized statement**: `Papers.arxiv_2309_03342.contour_lerch_sec` (retains the $-2 i$ prefactor on both intermediate series expressions so all four members agree).

### 2. Misplaced $\sum_{j=1}^z$ in Eq. (3.5) (`amsproc-template.tex:229-241`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:229-237`)**: The printed display places the inner sum $\sum_{j=1}^z$ after the $j$-dependent factors $(-1)^{j + z + 1}$ and $\exp\bigl(i m ((2 z + 1)^p - 2 j (2 z + 1)^{p - 1})\bigr)$, leaving $j$ unbound outside the inner sum. Both the derivation prose on line 227 ("take the finite sums over $p \in [0, n]$ and $j \in [1, z]$") and Theorem 4.1 (Eq. (4.1), line 280) place $\sum_{j=1}^z$ before those $j$-dependent factors. Evaluating the printed outside-factor form at fixed outer $j = 1$ disagrees with the right-hand contour integral on line 239 when $z \ge 2$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_lssc_sum_nesting` (at $a = 1, m = 1/2 + 10 i, r = 1/4, k = 0, n = 1, z = 2$, fixed outer $j = 1$, satisfying $n, z \ge 1$, $-1 < \mathrm{Re}(m) < 1$, $\mathrm{Re}(w + m) > 0$, and $\mathrm{Im}(m + w) > 0$ on $C(0, 1/4)$).
- **Formalized statement**: `Papers.arxiv_2309_03342.contour_lhs_second` (places $\sum_{j=1}^z$ before the $j$-dependent prefactors).

### 3. Opposite sign on the double sum in Example 4.6 (Eq. (4.6), `amsproc-template.tex:355-367`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:355-367`)**: The double finite sum on line 356 carries the coefficient $+2 e^{i \pi (j + z)} (2 z + 1)^{p - 1} \sec(x (2 z + 1)^p)$ instead of $-2 e^{i \pi (j + z)} (2 z + 1)^{p - 1} \sec(x (2 z + 1)^p)$. Differentiating the degenerate secant identity with respect to $x$ produces the opposite sign on the double-sum term.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_example_4_6_sign` (at $x = \pi / 4, n = 1, z = 1$).
- **Amended theorems**: `Papers.arxiv_2309_03342.trig_double_sum_tan_sec` and `Papers.arxiv_2309_03342.trig_double_sum_repaired`.

### 4. Misplaced Catalan boundary term inside $\sum_{j=1}^z$ in Example 5.1 (Eq. (5.1), `amsproc-template.tex:409-417`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:409-417`)**: On line 410, the $j$-independent term $16 C ((-1)^z - 1)$ is placed inside $\sum_{j=1}^z$, which multiplies it by $z$ rather than $1$. For odd $z \ge 3$ this introduces an extraneous shift of $(z - 1) \cdot 16 C ((-1)^z - 1) \sum_{p=0}^n (2 z + 1)^{-2 p} \neq 0$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_example_5_1_catalan_nesting` (at $n = 1, z = 3$).
- **Formalized statement**: `Papers.arxiv_2309_03342.polygamma_catalan_double_sum_repaired` (places $16 C ((-1)^z - 1)$ outside $\sum_{j=1}^z$).

### 5. Right-hand factor in Example 5.2 (Eq. (5.2), `amsproc-template.tex:425-430`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:425-430`)**: Taking $n \to \infty$ in the literal form of Example 5.1 propagates the extra factor of $z$ into the right-hand side, producing $\frac{4 C (2 z + 1)^2 (4 z - (-1)^z + 5)}{z + 1}$ on line 429 instead of $\frac{4 C (2 z + 1)^2 (4 z (z + 1) + 1 - (-1)^z)}{z (z + 1)}$. The two expressions coincide for even $z$ and for $z = 1$, but disagree for every odd $z \ge 3$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_example_5_2_catalan_rhs` (at $z = 3$).
- **Formalized statement**: `Papers.arxiv_2309_03342.polygamma_catalan_sum_repaired`.

### 6. Misplaced phase factor and missing $(n + 1)$ exponent in Example 5.9 (Eq. (5.9), `amsproc-template.tex:530-536`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:530-536`)**: Two discrepancies occur when $z$ is odd:
  1. On line 531, the $j$-independent factor $(i (2 z + 1)^p)^{((-1)^z - 1)/2}$ is placed inside $\prod_{j=1}^z$, contributing an extra factor $(i (2 z + 1)^p)^{(((-1)^z - 1)/2)(z - 1)}$.
  2. On lines 534–535, the right-hand factor $\bigl(3 \Gamma(-3/4) / \Gamma(-1/4)\bigr)^{(-1)^z - 1}$ omits the multiplicity $n + 1$ from the outer product over $p = 0, \dots, n$; the correct exponent is $(n + 1)((-1)^z - 1)$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_example_5_9_gamma_prod_nesting` (at $n = 1, z = 3$) and `Papers.arxiv_2309_03342.erratum_example_5_9_gamma_prod_exponent` (at $n = 1, z = 1$).
- **Amended theorems**: `Papers.arxiv_2309_03342.gamma_double_prod_repaired`, `Papers.arxiv_2309_03342.real_gamma_double_prod_even`, and `Papers.arxiv_2309_03342.real_gamma_double_prod_odd`.

### 7. Extraneous leading minus sign in Table 1 Row 6 (`amsproc-template.tex:578-582`)

- **Compiled statement (`arXiv:2309.03342v1`, `amsproc-template.tex:578-582`)**: Row 6 of Table 1 (arising from $n = 0, z = 3$ in Example 5.9) prints a leading minus sign before the quotient of positive Gamma values $\frac{\Gamma(3/28) \Gamma(11/28) \Gamma(15/28) \Gamma(19/28) \Gamma(23/28) \Gamma(27/28)}{\Gamma(1/28) \Gamma(5/28) \Gamma(9/28) \Gamma(13/28) \Gamma(17/28) \Gamma(25/28)}$, making the left-hand side strictly negative while the right-hand side $\frac{\Gamma(-1/4)^2}{9 \sqrt{7} \Gamma(-3/4)^2}$ is strictly positive.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_03342.erratum_table1_row6_sign`.
- **Formalized statement**: `Papers.arxiv_2309_03342.table1_row6_repaired`.

## Source & Attribution

- **Title**: *A note on a generalized double series*
- **Author(s)**: Robert Reynolds
- **Copyright**: Copyright © 2023 Robert Reynolds (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.03342 (`arXiv:2309.03342v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Coverage

Every compiled mathematical result in `amsproc-template.tex` (`arXiv:2309.03342v1`) is formalized in `namespace Papers.arxiv_2309_03342` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`Complex.lerchZeta`, `Complex.lerchZetaDeriv`, `Complex.eulerHypergeometric`, `Real.catalanConstant`, `Real.eulerMascheroniConstant`, `Real.Gamma`, `Complex.Gamma`, `Real.polygamma`, `Complex.polygamma`, and `circleIntegral`):

- **Sections 1 and 3** (`ContourIntegral.lean`): Hobson's finite secant telescoping sum (`hobson_secant_step`, `hobson_secant_sum`), the contour-integral secant identities Eq. (1.1) (`contour_secant_sum`, `contour_secant_sum_cpow`), Cauchy's integral formula Eq. (1.3) (`cauchy_gamma_contour`), the secant and cosine-secant Hurwitz–Lerch contour representations Eq. (3.1) (`contour_lerch_sec`), the cosine pair Eq. (3.2) (`contour_cos_pair`), Eq. (3.3) (`contour_lerch_cos_sec`), the four constituent integrals Eqs. (3.4)–(3.7) (`contour_lhs_first`, `contour_lhs_second`, `contour_rhs_first`, `contour_rhs_second`), and the contour-integral derivation of Theorem 4.1 (`lerchZeta_double_sum_of_contour`).
- **Section 4** (`MainTheorem.lean`, `DoubleSeries.lean`): Theorem 4.1 (Eq. (4.1), `lerchZeta_double_sum` and `lerchZeta_double_sum_strip`), its first partial derivative in $k$ (`deriv_lerchZeta_double_sum`), shared Hurwitz–Lerch special-value bridges (`lerchZeta_neg_one_two_one_half`, `exp_lerchZetaDeriv_neg_one_zero`, `lerchZetaDeriv_neg_one_neg_one_one_half`, `lerchZetaDeriv_neg_one_one_one_half`), and Examples 4.2–4.8 (Eqs. (4.2)–(4.8): `secant_double_sum_degenerate`, `gamma_quotient_double_prod`, `gamma_quotient_prod_eq_sqrt`, `lerchZeta_functional_eq_two_thirds`, `trig_double_sum_tan_sec`, `trig_double_sum_repaired`, `lerchZeta_functional_eq_cube_root`, `lerchZeta_trig_double_prod`).
- **Section 5** (`CatalanEulerCases.lean`, `GammaQuotients.lean`): Examples 5.1–5.9 (Eqs. (5.1)–(5.9): `polygamma_catalan_double_sum_repaired`, `polygamma_catalan_sum_repaired`, `lerchZetaDeriv_neg_one_catalan_sum`, `lerchZetaDeriv_one_euler_double_sum`, `exp_lerchZetaDeriv_one_sixth_five_sixths`, `exp_lerchZetaDeriv_one_sixth_five_sixths_cpow`, `lerchZetaDeriv_two_catalan_double_sum`, `tan_cot_sec_double_prod`, `lerchZeta_tan_double_prod`, `gamma_double_prod_repaired`, `real_gamma_double_prod_even`, `real_gamma_double_prod_odd`).
- **Section 6** (`GammaQuotients.lean`): Table 1 (all 10 rows `table1_row1`, `table1_row2`, `table1_row3`, `table1_row4`, `table1_row5`, `table1_row6_repaired`, `table1_row7`, `table1_row8`, `table1_row9`, `table1_row10`), Example 6.1 (Eq. (6.1), Gosper's relation: `gosper_trig_eq`, `hasProd_gosper_ten`, `tprod_gosper_ten`, `gosper_relation`), and Examples 6.2–6.3 (Eqs. (6.2)–(6.3): `lerchZeta_tan_quotient_double_prod`, `lerchZeta_tan_quotient_double_prod_ofReal`, `lerchZeta_tan_quotient_prod`).
- **Sections 7 and 8** (`HypergeometricAndDeriv.lean`): Example 7.1 (Eq. (7.1), `exp_eulerHypergeometric_reciprocal_angles`) and Examples 8.1–8.2 (Eqs. (8.1)–(8.2): `gamma_quotient_complex_pow_prod`, `lerchZetaDeriv_neg_cube_root_five_fourths`). Figures 1–4 in Section 7 (`p2.pdf`, `p3r.pdf`, `p3i.pdf`, `p3a.pdf`) are illustrative plots of the right-hand side of Example 7.1 and contain no additional mathematical claims.
- **Discrepancies and repairs** (`Errata.lean`, `## Formalization Notes`): Seven minor discrepancies in `arXiv:2309.03342v1` (in Eq. (3.1), Eq. (3.5), Example 4.6, Example 5.1, Example 5.2, Example 5.9, and Table 1 Row 6) are each formally disproved in `Papers/arxiv_2309_03342/Errata.lean` and proved in amended form in the corresponding modules; see [Formalization Notes](#formalization-notes) for details.

## Module Map

| File | Contents |
|---|---|
| `Papers/arxiv_2309_03342/` | Umbrella export for the formalization |
| `Papers/arxiv_2309_03342/ContourIntegral.lean` | Hobson secant sum, Section 1 & 3 contour integrals (Eqs. (1.1), (1.3), (3.1)–(3.7)), contour proof of Theorem 4.1 |
| `Papers/arxiv_2309_03342/MainTheorem.lean` | Theorem 4.1 (Eq. (4.1)), $k$-derivative, and Hurwitz–Lerch special-value bridges |
| `Papers/arxiv_2309_03342/DoubleSeries.lean` | Section 4 Examples 4.2–4.8 (Eqs. (4.2)–(4.8)) |
| `Papers/arxiv_2309_03342/CatalanEulerCases.lean` | Section 5 Examples 5.1–5.8 (Eqs. (5.1)–(5.8), Catalan/Euler/trig cases) |
| `Papers/arxiv_2309_03342/GammaQuotients.lean` | Example 5.9 (Eq. (5.9)), Section 6 Table 1 (rows 1–10), Examples 6.1–6.3 (Eqs. (6.1)–(6.3)) |
| `Papers/arxiv_2309_03342/HypergeometricAndDeriv.lean` | Section 7 Example 7.1 (Eq. (7.1), ${}_2F_1$) and Section 8 Examples 8.1–8.2 (Eqs. (8.1)–(8.2)) |
| `Papers/arxiv_2309_03342/Errata.lean` | Formal counterexamples for all discrepancies listed in `## Formalization Notes` |
| `PaperLib/Analysis/SpecialFunctions/SlitLerchTranscendent.lean` | Paper-independent slit-plane Hurwitz–Lerch transcendent $\Phi(z, s, v)$ |
| `PaperLib/Analysis/SpecialFunctions/Hypergeometric/CutPlaneContinuation.lean` | Upstream cut-plane Euler continuation `Complex.eulerHypergeometric` |
| `PaperLib/Analysis/SpecialFunctions/CatalanConstant.lean` | Upstream Catalan constant $G$ and trigamma evaluation |
| `PaperLib/NumberTheory/LSeries/HurwitzZetaDeriv.lean` | Upstream Lerch log-Gamma derivative formula for $\zeta'(0, x)$ |
| `PaperLib/NumberTheory/LSeries/QuarterShiftZeta.lean` | Paper-independent $\zeta_{\sin}(s, 1/4)$ and $\zeta_{\mathrm{odd}}(s, 1/4)$ identities and derivatives |

# Formalization of *Logarithmic integrals with applications to BBP and Euler--type sums* (`arXiv:2302.06640v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Necdet Batır, *Logarithmic integrals with applications to BBP and Euler--type sums* (`arXiv:2302.06640v1`).

## Formalization Notes

All main theorems and corollaries in Sections 2–3 of Necdet Batır, *Logarithmic integrals with applications to BBP and Euler--type sums* (`arXiv:2302.06640v1`), hold as stated. While formalizing Section 1, the Section 4 examples, and the Section 5 concluding remarks, six statement discrepancies in compiled `main.tex` were identified; for each item below, the formalization includes both a compiling disproof of the printed formula on canonical carriers and a proof of the amended identity under standard Lean axioms.

1. **Section 1, Introductory Display Equation `(1.3)` (`main.tex:65-67`)**
   - **Printed statement**:
     $$\int_0^1 \frac{\log(x^{10} + 1)}{x^2 + 1}\,\mathrm{d}x = -\frac{\pi}{2}\log\left(\frac{72 - 32\sqrt{5}}{5}\right) - 3G.$$
   - **Note**: Numerically, the left-hand side is $\approx 0.040672$, whereas the printed right-hand side evaluates to $\approx 1.049138$. Specializing Theorem 2.5 (odd-$m$ case) to $m = 5$ (consistent with Example 25 at $m = 5$) yields $\frac{\pi}{2}\log(10 + 4\sqrt{5}) - 5G = -\frac{\pi}{4}\log\left(\frac{72 - 32\sqrt{5}}{5}\right) + \frac{5\pi}{4}\log 2 - 5G$.
   - **Lean declarations (`Papers.arxiv_2302_06640` in `IntegralExamples.lean`)**:
     - Disproof: `integral_unit_log_pow_ten_add_one_div_sq_add_one_ne_intro_three`
     - Adjusted formulations: `integral_unit_log_pow_ten_add_one_div_sq_add_one`, `integral_unit_log_pow_ten_add_one_div_sq_add_one_eq_intro_three_repaired`

2. **Section 1, Lemma 1.1 (`main.tex:140-153`, equations `(1.11)` and `(1.12)`)**
   - **Printed statement**: For any non-zero real number $x$,
     $$\log\left[\left(\frac{1 - x}{x}\right)^m + 1\right] = \sum_{k=0}^{\frac{m}{2}-1} \log\big[1 - 2x(1 - x)(\varphi_k + 1)\big] - m\log x$$
     if $m \ge 2$ is even, and similarly with upper limit $\frac{m - 3}{2}$ if $m \ge 1$ is odd.
   - **Note**: In `main.tex:164-165` and `174`, expanding $\log(A / x^2) = \log A - 2\log x$ and $\log(1 / x) = -\log x$ omits absolute values when $x < 0$. For every $x < 0$, $-m\log x$ evaluates the logarithm at a negative real number, and for every odd $m \ge 1$ and $x < 0$ the left-hand argument $((1 - x)/x)^m + 1$ is also strictly negative (e.g. $-7$ at $m = 3, x = -1$). Over $\mathbb{C}$ with the principal logarithm `Complex.log` at $x = -1 \neq 0$, `(1.11)` at $m = 2$ gives $\log 5 \neq \log 5 - 2\pi i$ and `(1.12)` at $m = 1$ gives $\pi i \neq -\pi i$. Restricting to $x > 0$ (the domain $(0, 1)$ used throughout Section 2) makes all three logarithm arguments strictly positive, while writing $\log\big|\big(\frac{1 - x}{x}\big)^m + 1\big|$ and $\log|x|$ restores both identities for all $x \neq 0$.
   - **Lean declarations (`Papers.arxiv_2302_06640` in `CyclotomicBeta.lean`)**:
     - Disproofs: `one_sub_div_pow_add_one_neg_of_odd`, `cyclotomic_log_even_complex_neg_one_ne`, `cyclotomic_log_odd_complex_neg_one_ne`
     - Adjusted formulations: `log_one_sub_div_pow_add_one_of_even`, `log_one_sub_div_pow_add_one_of_odd`, `log_one_sub_div_pow_add_one` (for $x > 0$), and `log_abs_one_sub_div_pow_add_one_of_even`, `log_abs_one_sub_div_pow_add_one_of_odd`, `log_abs_one_sub_div_pow_add_one` (for $x \neq 0$)

3. **Section 4, Example 6 (`main.tex:709-714`)**
   - **Printed statement**:
     $$\int_0^1 \frac{(x + 1)\log(x^6 + 1)}{x^3 + 1}\,\mathrm{d}x = \frac{1}{6}\big(\psi'(5/6) - \psi'(1/3)\big) - \frac{2\pi^2}{9} - \frac{2\pi\sqrt{3}}{9}\log\left(\frac{5 - 3\sqrt{3}}{4}\right).$$
   - **Note**: Because $(3\sqrt{3})^2 = 27 > 25 = 5^2$, the printed logarithm argument $\frac{5 - 3\sqrt{3}}{4} \approx -0.049038$ is strictly negative; simplifying $2\sin^2(\pi/12)/(\sqrt{3} + 1) = \frac{2 - \sqrt{3}}{2(\sqrt{3} + 1)}$ from Theorem 2.6 (even-$m$ case) at $m = 2$ gives the positive argument $\frac{3\sqrt{3} - 5}{4} > 0$. Over $\mathbb{C}$ with the standard principal logarithm `Complex.log`, the printed right-hand side has nonzero imaginary part $-\frac{2\pi^2\sqrt{3}}{9}$ and differs from the real integral.
   - **Lean declarations (`Papers.arxiv_2302_06640` in `IntegralExamples.lean`)**:
     - Disproof (principal complex logarithm): `example6_complex_printed_rhs_ne`
     - Positivity guard and adjusted formulation: `three_mul_sqrt_three_sub_five_div_four_pos`, `integral_unit_add_one_mul_log_pow_six_add_one_div_cube_add_one`

4. **Section 4, Example 17, Second Equality `(4.30)` (`main.tex:988, 1012-1018`)**
   - **Printed statement**:
     $$\int_0^1 \frac{\log(x^3 + 1)}{x + 1}\,\mathrm{d}x = \frac{1}{2}\log^2 2 + \sum_{n=1}^{\infty} (-1)^{n+1} \sum_{k=2}^{n} \frac{(-1)^k}{k(k - 1)\binom{n + k}{k}}.$$
   - **Note**: Up to `main.tex:1012`, the beta-series derivation correctly gives $\int_0^1 \frac{\log(1 - x + x^2)}{x + 1}\,\mathrm{d}x = \sum_{n=0}^{\infty} (-1)^n \sum_{k=0}^{n} \frac{(-1)^{k+1}}{(k + 1)(n + k + 3)\binom{n + k + 2}{k + 1}}$. In `main.tex:1013-1017`, shifting the inner index $k \mapsto k - 1$ dropped the $k = n + 1$ term and replaced $n + k + 1$ by $k - 1$ in the denominator. Both series converge absolutely, with $\int_0^1 \frac{\log(1 - x + x^2)}{x + 1}\,\mathrm{d}x \approx -0.126935 < -\frac{1}{12}$ while the printed series evaluates to $\approx -0.059253 > -\frac{1}{12}$.
   - **Lean declarations (`Papers.arxiv_2302_06640` in `DilogarithmIntegralExamples.lean`)**:
     - Disproof: `summable_batir_example17_printed_series`, `integral_unit_log_cube_add_one_div_add_one_ne_printed_series`
     - Adjusted formulation: `summable_batir_example17_series_repaired`, `integral_unit_log_cube_add_one_div_add_one_eq_series_repaired` (alongside the exact dilogarithmic equality `(4.29)`, `integral_unit_log_cube_add_one_div_add_one`)

5. **Section 4, Example 27 (`main.tex:1124-1139`)**
   - **Printed statements**:
     - For $m = 1$ (`main.tex:1127-1128`): $\sum_{n=1}^{\infty} (-1)^{n+1}\left(\frac{H_n}{4n + 1} + \frac{H_n}{4n + 2}\right) = \frac{1}{16}\big(\psi'(7/8) - \psi'(3/8)\big) + \frac{3\pi\sqrt{2}}{4}\log 2 - \frac{\pi^2\sqrt{2}}{8}$.
     - For $m = 3$ (`main.tex:1133-1135`): $\sum_{n=1}^{\infty} (-1)^{n+1}\left(\frac{H_n}{12n + 1} + \frac{H_n}{12n + 3} - \frac{H_n}{12n + 5} - \frac{H_n}{12n + 7} + \frac{H_n}{12n + 9} + \frac{H_n}{12n + 11}\right) = \frac{1}{8}\big(\psi'(7/8) - \psi'(3/8)\big) + \frac{3\pi\sqrt{2}}{4}\log 2 - \frac{3\pi^2\sqrt{2}}{8} + \frac{\pi\sqrt{2}}{4}\log(21 + 12\sqrt{6})$.
   - **Discrepancies**:
     - Specializing Theorem 3.3 (`4mn + 4p + 3` and `4mn + 4p + 1`) to $m = 1$ ($p = 0$) yields denominators $4n + 1$ and $4n + 3$ rather than $4n + 1$ and $4n + 2$; the printed $4n + 2$ series converges to a strictly larger real limit ($\approx 0.195584 > 0.180210$).
     - Specializing Theorem 3.3 to $m = 3$ yields the closed form of Example 10 with prefactor $\frac{3}{16}$ on $\psi'(7/8) - \psi'(3/8)$ and logarithmic radical $21 + 12\sqrt{3}$ ($\approx 0.067070$), whereas the printed right-hand side with prefactor $\frac{1}{8}$ and $21 + 12\sqrt{6}$ evaluates to $\approx 0.659907$.
   - **Lean declarations (`Papers.arxiv_2302_06640` in `EulerBBPSums.lean`)**:
     - Disproofs: `exists_gt_tendsto_eulerBBP_example_twenty_seven_one_printed`, `not_tendsto_eulerBBP_example_twenty_seven_one_printed`, `not_tendsto_eulerBBP_example_twenty_seven_three_printed`
     - Adjusted formulations: `tendsto_eulerBBP_example_twenty_seven_one`, `tendsto_eulerBBP_example_twenty_seven_three`

6. **Section 5, Remark 5.4 (`main.tex:1150-1159`)**
   - **Printed statements**:
     $$\sum_{k=1}^{\infty} \frac{2^k}{k}\frac{\Gamma(k + 1/q)\Gamma(k + 1 - 1/q)}{(2k)!} = \frac{\pi}{\sin(\pi/q)}\int_0^{1/2} \frac{{}_2F_1(1/q, 1 - 1/q; 1/2; x)}{x}\,\mathrm{d}x$$
     (and similarly with $3^k$ and upper limit $3/4$, for $q > 1$).
   - **Note**: Because the left-hand series begin at $k = 1$ whereas ${}_2F_1(1/q, 1 - 1/q; 1/2; 0) = 1$, the unsubtracted quotient ${}_2F_1(\dots; x)/x$ satisfies ${}_2F_1(\dots; x)/x \ge 1/x$ on $(0, 1)$ and diverges at $x = 0$. Subtracting the $k = 0$ constant term $1$ yields the integrable kernel $({}_2F_1(1/q, 1 - 1/q; 1/2; x) - 1)/x$ for which both identities hold for all $q > 1$.
   - **Lean declarations (`Papers.arxiv_2302_06640` in `HypergeometricHerglotz.lean`)**:
     - Non-integrability disproofs: `not_intervalIntegrable_twoFOne_div_self_half`, `not_intervalIntegrable_twoFOne_div_self_three_fourths`
     - Adjusted formulations: `intervalIntegrable_twoFOne_sub_one_div_self_half`, `tsum_two_pow_mul_Gamma_eq_integral_twoFOne`, `intervalIntegrable_twoFOne_sub_one_div_self_three_fourths`, `tsum_three_pow_mul_Gamma_eq_integral_twoFOne`

## Source & Attribution

- **Title**: *Logarithmic integrals with applications to BBP and Euler--type sums*
- **Author(s)**: Necdet Batır (Necdet Batir)
- **Copyright**: Copyright © 2023 Necdet Batır (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.06640 (`arXiv:2302.06640v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted and modified from the source preprint. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

Every lemma, theorem, corollary, numbered example (Examples 1–27), introductory integral (`(1.1)`–`(1.3)`), and mathematical identity in Section 5 (Concluding Remarks) of `arXiv:2302.06640v1` is formalized inside `namespace Papers.arxiv_2302_06640` and verified strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorem axioms and zero unproved conjecture hypotheses.

Shared paper-independent prerequisites on Catalan's constant (`Real.catalanConstant`), alternating Hurwitz–trigamma differences, rational digamma differences, order-two Clausen distribution identities (`Real.multipleClausen [2]`), and classical real integrals for Catalan's constant are developed in `PaperLib.Analysis.SpecialFunctions.CatalanConstant`.

In Section 3 (Theorems 3.1–3.4) and Examples 25–27, the alternating harmonic Euler–BBP-type series have terms of magnitude $\asymp (\log n) / (q n)$ and therefore converge conditionally rather than absolutely (`not_summable_batir_thm_three_four`). To avoid Mathlib's totalized `0` default on non-`Summable` series, all Section 3 and Examples 25–27 series are formalized as limits of ordered partial sums over `Finset.Icc 1 N` as $N \to \infty$ via `Filter.Tendsto`. All other infinite series and improper integrals are accompanied by explicit `Summable`, `IntervalIntegrable`, and `IntegrableOn` convergence theorems. Statement discrepancies in `(1.3)`, Lemma 1.1, Example 6, Example 17 (`(4.30)`), Example 27, and Section 5 Remark 5.4 are documented with compiling disproofs and adjusted formulations in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2302_06640/`: Top-level umbrella re-exporting all ten leaf modules.
- `Papers/arxiv_2302_06640/CyclotomicBeta.lean`: Section 1 cyclotomic cosine nodes (`batirCosNode`), Lemma 1.1 logarithmic factorization, Gamma/digamma functional equations, and Beta–logarithm integrals.
- `Papers/arxiv_2302_06640/BinomialGeneratingSeries.lean`: Central-binomial, quartic-binomial, cubic-Raney, and harmonic central-binomial power-series identities.
- `Papers/arxiv_2302_06640/ParametricLogIntegrals.lean`: Section 2 general parametric logarithmic integral evaluations on $[0, 1]$ and $(0, \infty)$ (Theorem 2.1 and Corollaries 2.2–2.4).
- `Papers/arxiv_2302_06640/ExplicitLogIntegrals.lean`: Section 2 explicit cyclotomic logarithmic integral families on $[0, 1]$ for $q = 2, 3, 4$ (Theorems 2.5–2.7) and on $(0, \infty)$ for $q = 2, 3$ (Theorems 2.11–2.12).
- `Papers/arxiv_2302_06640/HigherDenominatorIntegrals.lean`: Section 2 higher-denominator digamma-series evaluations for $q > 1/2$ (Theorems 2.8–2.9).
- `Papers/arxiv_2302_06640/HarmonicBinomialSums.lean`: Section 2 Theorem 2.10 and Section 4 harmonic central-binomial sums (Examples 12, 13, 15, and 16).
- `Papers/arxiv_2302_06640/EulerBBPSums.lean`: Section 3 conditional Euler–BBP-type alternating harmonic series (Theorems 3.1–3.4) and Section 4 Examples 25–27.
- `Papers/arxiv_2302_06640/IntegralExamples.lean`: Section 1 introductory integrals `(1.1)`–`(1.3)` and Section 4 Examples 1–11 and 18.
- `Papers/arxiv_2302_06640/DilogarithmIntegralExamples.lean`: Section 4 Examples 14, 17 (dilogarithmic and alternating beta-binomial forms), and improper half-line Examples 19–24.
- `Papers/arxiv_2302_06640/HypergeometricHerglotz.lean`: Section 5 Gauss hypergeometric ${}_2F_1$ integral representations and the Radchenko–Zagier Herglotz function identity.

# An Elementary Proof of Stirling's Formula (`arXiv:2310.04872`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jakub Smolík, *"An elementary proof of Stirling's formula"*
(`arXiv:2310.04872`), proved completely under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) and no additional axioms.

## Source & Attribution

- **Title**: *An elementary proof of Stirling's formula*
- **Author(s)**: Jakub Smolík (Faculty of Mathematics and Physics, Charles University, Prague)
- **Copyright**: Copyright © 2023–2026 Jakub Smolík (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.04872 (`arXiv:2310.04872v2`; dated October 6, 2023;
  `arXiv math.CO (2026)`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, observations, propositions, lemmas, theorems, and corollaries in the compiled
source (`stirling.tex`, imported from `main.tex`) are formalized under standard Lean axioms
inside `namespace Papers.arxiv_2310_04872`. Rather than importing Mathlib's pre-existing proof of
Stirling's formula, the formalization follows Smolík's two-stage argument directly from power
series for the real logarithm (`Mathlib.Analysis.SpecialFunctions.Log.Deriv`), double factorials
(`Mathlib.Data.Nat.Factorial.DoubleFactorial`, `PaperLib.Data.Nat.DoubleFactorial`), and the
Wallis product (`Mathlib.Analysis.Real.Pi.Wallis`):

1. **Monotone convergence of the normalized factorial ratio**: For $n \ge 1$, let
   $$a_n \coloneqq \frac{n!}{\sqrt{n}\,n^n e^{-n}}, \qquad b_n \coloneqq \ln(a_n), \qquad k_n \coloneqq \frac{1}{2n+1}.$$
   Substituting $\frac{n+1}{n} = \frac{1+k_n}{1-k_n}$ into
   $b_n - b_{n+1} = \frac{2n+1}{2}\ln\bigl(\frac{n+1}{n}\bigr) - 1$ and expanding
   $\ln\bigl(\frac{1+k_n}{1-k_n}\bigr)$ into its odd-power Taylor series yields
   $$b_n - b_{n+1} = \sum_{i=1}^{\infty} \frac{k_n^{2i}}{2i+1} > 0,$$
   so $(b_n)_{n \ge 1}$ and $(a_n)_{n \ge 1}$ are strictly decreasing. Bounding the series above by
   the geometric sum $\sum_{i=1}^{\infty} k_n^{2i} = \frac{k_n^2}{1 - k_n^2} = \frac{1}{4n} - \frac{1}{4(n+1)}$
   shows that $b_n - \frac{1}{4n}$ is strictly increasing for $n \ge 1$, giving
   $b_n > b_n - \frac{1}{4n} \ge b_1 - \frac{1}{4} = \frac{3}{4}$ and $a_n > e^{3/4}$ for every
   $n \ge 1$. Monotone convergence implies that $A \coloneqq \lim_{n \to \infty} a_n$ exists and
   satisfies $A \ge e^{3/4} > 0$.
2. **Wallis product evaluation of the Stirling constant**: Using the double-factorial identities
   $(2n)!!(2n-1)!! = (2n)!$ and $(2n)!! = 2^n n!$, the Wallis product limit
   $\lim_{n \to \infty} \frac{(2n)!!^2}{(2n-1)!!^2(2n+1)} = \frac{\pi}{2}$ transforms into
   $$\lim_{n \to \infty} \frac{4^n (n!)^2}{\sqrt{n}\,(2n)!} = \sqrt{\pi}.$$
   Rewriting the left-hand side as $\frac{a_n^2}{\sqrt{2}\,a_{2n}} \to \frac{A}{\sqrt{2}}$ yields
   $A = \sqrt{2\pi}$, and therefore Stirling's asymptotic formula
   $$n! \sim \sqrt{2\pi n}\left(\frac{n}{e}\right)^n.$$

## Module Organization & Source Correspondence

| Source item (`stirling.tex`) | Module | Main Lean declarations (`Papers.arxiv_2310_04872`) |
|:--- |:--- |:--- |
| Proposition 1 & proof (lines 4–56) | `Papers/arxiv_2310_04872/Convergence.lean` | `stirlingRatio`, `stirlingRatio_div_succ`, `logStirlingRatio`, `logStirlingRatio_sub_succ`, `taylorParam`, `one_add_div_one_sub_taylorParam`, `hasSum_log_one_add_div_one_sub`, `hasSum_logStirlingRatio_sub_succ`, `strictAntiOn_stirlingRatio`, `logStirlingRatio_sub_succ_lt`, `shiftedLogRatio`, `strictMonoOn_shiftedLogRatio`, `exp_three_quarters_lt_stirlingRatio`, `exists_pos_tendsto_stirlingRatio`, `stirlingLimit`, `tendsto_stirlingRatio_stirlingLimit`, `stirlingLimit_pos` |
| Definition 1 (lines 60–62) | `Papers/arxiv_2310_04872/WallisLimit.lean` | `even_doubleFactorial_eq_prod_Icc`, `odd_intDoubleFactorial_eq_prod_Icc`, `odd_doubleFactorial_eq_prod_Icc` |
| Observation (lines 63–65) | `Papers/arxiv_2310_04872/WallisLimit.lean` | `even_mul_odd_intDoubleFactorial`, `even_mul_odd_doubleFactorial`, `doubleFactorial_identities` |
| Lemma 2 & proof (lines 67–84) | `Papers/arxiv_2310_04872/WallisLimit.lean` | `wallis_doubleFactorial_eq_pow_four_div`, `tendsto_wallis_doubleFactorial`, `tendsto_two_pow_four_mul_factorial_pow_four_div`, `tendsto_four_pow_mul_sq_factorial_div_sqrt_two_mul_add_one`, `tendsto_four_pow_mul_sq_factorial_div` |
| Theorem 3 & proof (lines 86–100) | `Papers/arxiv_2310_04872/StirlingFormula.lean` | `four_pow_mul_sq_factorial_div_eq_stirlingRatio`, `tendsto_stirlingRatio_sq_div_sqrt_two_mul`, `stirlingLimit_div_sqrt_two_eq_sqrt_pi`, `stirlingLimit_eq_sqrt_two_pi`, `tendsto_stirlingRatio_sqrt_two_pi`, `tendsto_factorial_div_sqrt_mul_pow_mul_exp_neg` |
| Corollary (lines 102–103) | `Papers/arxiv_2310_04872/StirlingFormula.lean` | `tendsto_factorial_div_stirling_one`, `factorial_isEquivalent_stirling`, `sqrt_two_pi_lt_stirlingRatio`, `sqrt_two_pi_mul_le_factorial` |
| Umbrella export | `Papers/arxiv_2310_04872/` | Re-exports `Convergence`, `WallisLimit`, and `StirlingFormula` |

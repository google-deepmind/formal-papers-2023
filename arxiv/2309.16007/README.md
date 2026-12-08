# Sums of Powers of Primes in Arithmetic Progression (`arXiv:2309.16007v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Muhammet Boran, John Byun, Zhangze Li, Steven J. Miller, and Stephanie Reyes, *Sums of Powers of Primes in Arithmetic Progression* (`arXiv:2309.16007v1`).

## Formalization Notes

Record of statement discrepancies identified in Muhammet Boran, John Byun, Zhangze Li, Steven J. Miller, and Stephanie Reyes, *Sums of Powers of Primes in Arithmetic Progression* (`arXiv:2309.16007v1`, `main.tex`).

Both main theorems of the preprint (Theorem 1.1 and Theorem 1.2), together with Theorem 2.1, Lemma 2.1, and the limit computations of Appendix 3.3, hold verbatim as stated without additional assumptions.

---

### 1. Riemann–Stieltjes Lower Endpoint at `p = 2` (Eq. (3.1), Eq. (2.3))

1. **Source location (`arXiv:2309.16007v1`)**:
   - Appendix 3.2, Eq. (3.1) (`main.tex`, lines 1074–1078), using the Riemann–Stieltjes integral definition on $[a, b]$ from lines 1046–1055.
   - Section 2.1, Eq. (2.3) (`main.tex`, line 303), citing Eq. (3.1).
2. **Mathematical discrepancy and counterexample**:
   Lines 1046–1055 define $\int_a^b f\, dg$ as the mesh-$0$ limit of Riemann–Stieltjes sums $S(f, g, P) = \sum_{i=1}^n f(x_i^*)[g(x_i) - g(x_{i-1})]$ over partitions $P = \{a = x_0 < x_1 < \dots < x_n = b\}$ of $[a, b]$, and Eq. (3.1) writes
   $$\sum_{\substack{p \le x \\ p \equiv n \pmod m}} f(p) = \int_2^x f(t)\, d\pi(t; m, n).$$
   Under the paper's standing assumptions ($m, n \in \mathbb{Z}_{>0}$ with $\gcd(m, n) = 1$, line 215), whenever $2 \equiv n \pmod m$ (for instance $m = 3$, $n = 2$), the prime $p = 2$ lies in the residue class and creates a jump of size $1$ at the left endpoint $a = 2$. Because every partition $P$ of $[2, 5]$ begins at $x_0 = 2$ and $\pi(\cdot; 3, 2)$ is right-continuous, every Riemann–Stieltjes sum for $f \equiv 1$ on $[2, 5]$ telescopes to $\pi(5; 3, 2) - \pi(2; 3, 2) = 2 - 1 = 1$, whereas $\sum_{p \le 5,\, p \equiv 2 \pmod 3} 1 = 2$ (likewise $\int_{(2, 5]} 1\, d\pi(t; 3, 2) = 1 \ne 2$).
3. **Compiling Lean counterexamples** (`Papers/arxiv_2309_16007/StieltjesAP.lean`):
   - `Papers.arxiv_2309_16007.riemannStieltjesSum`: the paper's tagged Riemann–Stieltjes sum $S(f, g, P)$.
   - `Papers.arxiv_2309_16007.riemannStieltjesSum_const_one_primeCountingAP_three_two`: verifies `0 < 3`, `0 < 2`, `Nat.Coprime 3 2`, `riemannStieltjesSum (fun _ ↦ 1) (fun u ↦ (primeCountingAP u 3 2 : ℝ)) x t = 1` for every partition of `[2, 5]`, and `(primeCountingAP 5 3 2 : ℝ) = 2 ≠ 1`.
   - `Papers.arxiv_2309_16007.setIntegral_Ioc_two_primeCountingAPStieltjes_three_two_ne`: verifies `∫ _ in Set.Ioc 2 5, 1 ∂(primeCountingAPStieltjes 3 2).measure = 1` while `(primeCountingAP 5 3 2 : ℝ) = 2`.
4. **Amended statements** (`Papers/arxiv_2309_16007/StieltjesAP.lean`):
   - `Papers.arxiv_2309_16007.setIntegral_Ioc_one_primeCountingAPStieltjes_eq_sum`: integrating over `(1, x]` (equivalently `[2, x]` in `Papers.arxiv_2309_16007.setIntegral_Icc_two_primeCountingAPStieltjes_eq_sum`) recovers `∑ p ∈ primesAP x m n, f p` for all `m, n : ℕ`, `x ≥ 2`, and `f : ℝ → ℝ`.
   - `Papers.arxiv_2309_16007.primePowerSumAP_eq_setIntegral_Ioc_one`: amended identity for Eq. (2.3) over `(1, x]`.
   - `Papers.arxiv_2309_16007.setIntegral_Ioc_two_primeCountingAPStieltjes_eq_sum_of_not_modEq`: sharp characterization showing that integration over `(2, x]` holds unconditionally whenever `¬ 2 ≡ n [MOD m]`.
   - `Papers.arxiv_2309_16007.primePowerSumAP_eq_rpow_mul_sub_integral`: exact Abel summation / integration-by-parts formula on `[2, x]` obtained by integrating from `1` and vanishing on `(1, 2)`.

---

### 2. Minor Informal Typographical Notes (Do Not Affect Any Formal Statement)

- **`main.tex`, line 331**: In integrating $\int_2^x t^k\, dE(t)$ by parts, the boundary term $-2^k E(2)$ is omitted in display (`= x^k E(x) - k \int_2^x t^{k-1} E(t)\, dt`); because $-2^k E(2)$ is independent of $x$, it is absorbed into the additive constant $C$ and into the $O(\cdot)$ error bound of Theorem 1.1. The exact identity proved in `Papers.arxiv_2309_16007.primePowerSumAP_sub_primeCountingAP_rpow_eq` retains all exact boundary terms.
- **`main.tex`, line 533**: The second integral estimate in the proof of Theorem 1.2 writes $\frac{\log\log(x^{k+1})}{(k+1)\varphi(m)}$ in place of $\frac{\log\log x}{(k+1)\varphi(m)}$; subtracting the first estimate in line 526 yields the stated difference $-\frac{\log(k+1)}{(k+1)\varphi(m)} + o(1)$ in line 536 and Theorem 1.2.
- **`main.tex`, lines 1071 and 1076–1077**: The discrete difference and integral displays print $x$ in place of the summation index $i$ and integration variable $t$; the intended meanings are clear from context and formalized in `Papers.arxiv_2309_16007.sum_primesAP_eq_sum_Icc_mul_primeCountingAP_diff`.

## Source & Attribution

- **Title**: *Sums of Powers of Primes in Arithmetic Progression*
- **Authors**: Muhammet Boran, John Byun, Zhangze Li, Steven J. Miller, Stephanie Reyes
- **Copyright**: Copyright © 2023 the authors (retained under CC BY 4.0)
- **Source**: <https://arxiv.org/abs/2309.16007v1> (`arXiv:2309.16007v1`, submitted 2023-09-27); published in *The PUMP Journal of Undergraduate Research* (2024), Volume 7, 29–50
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided without warranties as set forth in Section 5 of CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_16007/`, `Papers/arxiv_2309_16007/*.lean`, and `README.md`) is an AI-generated formalization adapted from the source preprint, translating and formalizing its mathematical definitions, cited prerequisites, statements, and proofs into Lean 4.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope and Module Structure

- **Package modules**: [`Papers/arxiv_2309_16007/`](Papers/arxiv_2309_16007/) (`Papers.arxiv_2309_16007`, declarations in `namespace Papers.arxiv_2309_16007`).
- **Scope**:
  - Formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external axioms, and zero open-conjecture assumptions:
    - All core arithmetic-progression definitions (`π(x; m, n)`, `π_k(x; m, n)`, `π_k(x)`, `Error(x, k; m, n)`).
    - All cited analytic prerequisites proved from first principles over Mathlib and TauCeti: the Prime Number Theorem in arithmetic progressions (Eq. (1.4)), uniform Siegel–Walfisz and Page exponential-saving error bounds (Eq. (2.1)), Apostol Theorem 7.3 and Mertens' second theorem in arithmetic progressions (Lemma 2.1), Abel's summation formula (Theorem 2.1), the Gerard–Washington integral bound and limit computations (Appendix 3.3), and discrete/Stieltjes integration representations (Appendix 3.2, Eq. (3.1)).
    - Both main theorems: Theorem 1.1 in both the `k > 0` and `-1 < k < 0` regimes (plus `k = 0`) and `π_k(x; m, n) ~ π(x^(k+1); m, n)`, and Theorem 1.2 in both improper-integral and Lebesgue-integral forms on `(1, ∞)` together with its net sign biases and `primeAPRelError` asymptotics (Remark 1, Appendix 3.1).
  - **Outside finite-enumeration scope**: The empirical High Performance Computing numerical tables in Appendix 3.1 (Tables 1–16 evaluating $\pi(x; m, n)$ and $\pi_k(x^{1/(k+1)}; m, n)$ at nine sample points $x \in [10^4, 10^8]$) are not brute-force enumerated in Lean; instead, `primeAPRelError`, its sign equivalences, its limit `→ 0`, and joint intended-domain satisfaction of Theorems 1.1 and 1.2 across all sixteen `(m, n, k)` benchmark parameter combinations are proved formally alongside concrete small-scale prime evaluations (`x = 2, 5, 10`).

| Module | Source section (`main.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2309_16007/Defs.lean) | Sections 1.1–1.2, 2.2.1 (Theorem 2.1), 3.1, 3.3 (Appendix 3.3) | `primesAP`, `primePowerSum`, `primeCountingAP`, `primePowerSumAP`, `primeAPRelError`, `partialSum`, `abel_summation_formula`, `integral_rpow_mul_exp_neg_isBigO`, `tendsto_rpow_mul_exp_neg_half_mul_sqrt_log`, `hasDerivAt_half_mul_sqrt_log`, `tendsto_mul_deriv_half_mul_sqrt_log` |
| [`MertensAP.lean`](Papers/arxiv_2309_16007/MertensAP.lean) | Section 2.2.1 (Apostol Thm. 7.3, Lemma 2.1) | `sum_log_div_prime_ap_isBigO`, `exists_sum_inv_prime_ap_bound`, `exists_sum_inv_prime_ap_isBigO`, `exists_tendsto_sum_inv_prime_ap_sub_log_log` |
| [`PrimeCountingAP.lean`](Papers/arxiv_2309_16007/PrimeCountingAP.lean) | Sections 1.2 & 2.1 (Eq. (1.4), Eq. (2.1), Siegel 1935) | `exists_thetaIntMod_exp_error`, `primeCountingMod_eq_card_primesLE_filter`, `exists_primeCountingMod_sub_logIntegral_exp_error`, `exists_primeCountingMod_sub_logIntegral_bound`, `exists_primeCountingMod_sub_logIntegral_isBigO`, `primeCountingMod_isEquivalent_div_log` |
| [`StieltjesAP.lean`](Papers/arxiv_2309_16007/StieltjesAP.lean) | Sections 1.2 (Page, Siegel, Eq. (1.4)), 2.1 (Eq. (2.3)), 3.2 (Appendix 3.2, Eq. (3.1)) | `primeCountingAP_eq_primeCountingMod`, `primeCountingAP_isEquivalent_primeCounting_div`, `exists_primeCountingAP_sub_logIntegral_exp_error`, `exists_page_primeCountingAP_bound`, `primeCountingAPStieltjes`, `setIntegral_Ioc_one_primeCountingAPStieltjes_eq_sum`, `riemannStieltjesSum_const_one_primeCountingAP_three_two`, `primePowerSumAP_eq_rpow_mul_sub_integral` |
| [`MainTheoremOne.lean`](Papers/arxiv_2309_16007/MainTheoremOne.lean) | Section 1.2 (Theorem 1.1), Section 2.1 (Eq. (2.4), line 397) | `hasDerivAt_logIntegral`, `rpow_mul_logIntegral_sub_integral_eq`, `integral_rpow_div_log_eq_logIntegral_sub`, `primePowerSumAP_sub_primeCountingAP_rpow_eq`, `primePowerSumAP_sub_primeCountingAP_isBigO_pos`, `primePowerSumAP_sub_primeCountingAP_isBigO_neg`, `primePowerSumAP_sub_primeCountingAP_isBigO`, `primePowerSumAP_isEquivalent_primeCountingAP` |
| [`MainTheoremTwo.lean`](Papers/arxiv_2309_16007/MainTheoremTwo.lean) | Sections 1.2 (Theorem 1.2, Remark 1), 2.2.2, 3.1 (Appendix 3.1) | `integral_one_to_primeCountingAP_rpow_div_rpow_eq`, `integral_one_to_primePowerSumAP_div_rpow_eq`, `tendsto_integral_primePowerSumAP_sub_primeCountingAP_div_rpow`, `integrableOn_Ioi_primePowerSumAP_sub_primeCountingAP_div_rpow`, `integral_Ioi_primePowerSumAP_sub_primeCountingAP_div_rpow`, `integral_Ioi_primePowerSumAP_sub_primeCountingAP_neg_of_pos`, `integral_Ioi_primePowerSumAP_sub_primeCountingAP_pos_of_neg`, `primeAPRelError_pos_iff`, `primeAPRelError_neg_iff`, `primeAPRelError_tendsto_zero`, `benchmark_examples_satisfy_theorems` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib Papers
lake exe axioms --module Papers.arxiv_2309_16007
```

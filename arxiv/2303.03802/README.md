# Gaussian Mersenne Lucas Numbers and Polynomials

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nabiha Saba and Ali Boussayoud, *Gaussian Mersenne Lucas numbers and polynomials* (`arXiv:2303.03802v1`, v1, March 2023).

## Source & Attribution

- **Title**: *Gaussian Mersenne Lucas numbers and polynomials*
- **Author(s)**: Nabiha Saba, Ali Boussayoud
- **Copyright**: Copyright © 2023 Nabiha Saba, Ali Boussayoud (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03802 (`arXiv:2303.03802v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All formalizable definitions, equations, tables, and theorems across Sections 1–3 of `arXiv:2303.03802v1` are formalized on canonical Mathlib and project types (`LinearRecurrence.lucasV`/`lucasU`/`lucasVZ`, `MvPolynomial.hsymm`/`esymm`, `Nat.waringCoeff`, `Polynomial`, `PowerSeries`, and `RatFunc`), with zero `sorry`s and zero open-conjecture assumptions.
- **Source discrepancies**: Two sign discrepancies in `Theorem 5` (Equation 2.7) and `Theorem 10` (Equations 3.10–3.11) of `arXiv:2303.03802v1` are documented with compiling Lean counterexamples and repaired formulations in [Formalization Notes](#formalization-notes).
- **Natural scope conventions**:
  - Negative-index formulas (`m_{-n}`, `Gm_{-n}`, `m_{-n}(x)`, `Gm_{-n}(x)`) are proved on the natural two-sided extensions over fields (and `RatFunc`) for all `n : ℕ`, specializing immediately to `n ≥ 1`, together with their two-sided recurrences and Binet formulas for all `k : ℤ`.
  - Girard–Waring explicit formulas (`Theorem 3`, `Theorem 11`) divide by `n - j` (and `n - 1 - j`); in Lean these hold for `1 ≤ n` (for `m_n`, `m_n(x)`) and `2 ≤ n` (for `Gm_n`, `Gm_n(x)`), while division-free `Nat.waringCoeff` versions are also provided.
  - Binet and symmetric-function evaluations for polynomials (`Theorem 7`, `Theorem 10`) are proved both for arbitrary complex roots `w^2 = 9x^2 - 8` (including the repeated-root locus `9x^2 = 8`) and in real square-root form for `8 ≤ 9x^2`.

## Section-to-Module Mapping

| Paper Section / Results | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Section 1 (`Definition 1`, Eq. 1.3, convolution, `Remark 1`, `Definition 2`), two-variable generating functions (`Eqs. 2.8–2.9, 2.15–2.17, 3.12–3.13`), binomial sums (`Eqs. 3.16–3.17`) | [`SymmetricFunctions.lean`](Papers/arxiv_2303_03802/SymmetricFunctions.lean) | `symmDiff`, `mk_symmDiff_eq_prod_mul_invOfUnit`, `symmDiff_eq_sum_range`, `mk_symmDiff_zero_singleton_eq_prod`, `symmSumTwo`, `symmSumTwo_natCast_eq_div`, `mk_symmSumTwo_neg_eq_invOfUnit`, `mk_symmSumTwo_neg_two_mul_eq`, `lucasU_succ_eq_sum_choose`, `symmSumTwo_neg_eq_sum_choose` |
| Section 1 (`m_n`, Eqs. 1.1–1.2) and Section 2 (`Definition 3`, Eqs. 2.1–2.2, `Table 1`, `Theorems 1–6`) | [`Numbers.lean`](Papers/arxiv_2303_03802/Numbers.lean) | `mersenneLucas`, `mersenneLucas_binet`, `mersenneLucasZ_neg`, `gaussianMersenneLucas`, `gaussianMersenneLucas_eq_add_I_mul`, `gaussianMersenneLucas_table_one`, `gaussianMersenneLucas_binet`, `gaussianMersenneLucasZ_neg`, `gaussianMersenneLucas_eq_sum_div`, `mk_gaussianMersenneLucas_eq`, `not_thm5_literal_at_one`, `gaussianMersenneLucas_eq_symmSumTwo`, `mk_gaussianMersenneLucas_even_eq`, `mk_gaussianMersenneLucas_odd_eq` |
| Section 3 (`Definition 4`, Eq. 3.1, `Table 2` for `m_n(x)`, `Theorems 7–9, 11` for `m_n(x)`) | [`MersenneLucasPoly.lean`](Papers/arxiv_2303_03802/MersenneLucasPoly.lean) | `mersenneLucasPoly`, `mersenneLucasPoly_table_two`, `mersenneLucasPoly_eval_binet_of_sq`, `mersenneLucasPoly_real_eval_binet`, `mersenneLucasPolyZ`, `mersenneLucasPolyZ_neg`, `mersenneLucasPolyZ_add_two`, `mersenneLucasEvalZ_binet_of_sq`, `mk_mersenneLucasPoly_eq`, `mk_eval_mersenneLucasPoly_eq`, `mersenneLucasPoly_eq_sum_div` |
| Section 3 (`Definition 5`, Eqs. 3.2–3.3, `Table 2` for `Gm_n(x)`, `Theorems 7–11` for `Gm_n(x)` and symmetric-function formulas) | [`Polynomials.lean`](Papers/arxiv_2303_03802/Polynomials.lean) | `gaussianMersenneLucasPoly`, `gaussianMersenneLucasPoly_eq_add_I_mul`, `gaussianMersenneLucasPoly_table_two`, `gaussianMersenneLucasPoly_eval_binet_of_sq`, `gaussianMersenneLucasPolyZ`, `gaussianMersenneLucasPolyZ_neg`, `gaussianMersenneLucasPolyZ_add_two`, `gaussianMersenneLucasEvalZ_binet_of_sq`, `mk_gaussianMersenneLucasPoly_eq`, `mk_eval_gaussianMersenneLucasPoly_eq`, `not_thm10_literal_mersenneLucasPoly_at_one`, `not_thm10_literal_mersenneLucasPoly_real`, `not_thm10_literal_gaussianMersenneLucasPoly_at_one`, `not_thm10_literal_gaussianMersenneLucasPoly_real`, `mersenneLucasPoly_eval_eq_symmSumTwo`, `gaussianMersenneLucasPoly_eval_eq_symmSumTwo`, `gaussianMersenneLucasPoly_eq_sum_div` |
| Package umbrella | [`Papers/arxiv_2303_03802/`](Papers/arxiv_2303_03802/) | Re-exports `SymmetricFunctions`, `Numbers`, `MersenneLucasPoly`, and `Polynomials` |

## Build Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2303_03802'
```

## Formalization Notes

Statement discrepancies identified while formalizing Nabiha Saba and Ali Boussayoud, *Gaussian Mersenne Lucas numbers and polynomials* (`arXiv:2303.03802v1`, v1, March 2023).

### 1. Sign Discrepancy in Theorem 5 (Equation 2.7) and Theorem 10 (Equations 3.10–3.11)

- **Source location**: `arXiv:2303.03802v1`, `main.tex` Theorem 5 (Equation 2.7, lines 415–471) and Theorem 10 (Equations 3.10–3.11, lines 759–825).
- **Description of discrepancy**:
  In Equation (2.8) (`main.tex` lines 433–438), the generating function for $S_n(\lambda_1 + [-\lambda_2])$ is correctly stated as
  $$\sum_{n=0}^{\infty} S_n(\lambda_1 + [-\lambda_2])\, z^n = \frac{1}{1 - (\lambda_1 - \lambda_2)z - \lambda_1 \lambda_2 z^2}.$$
  However, in Theorem 5 the characteristic roots are set to $\lambda_1 = 2$ and $\lambda_2 = 1$ (so $\lambda_1 + \lambda_2 = 3$ and $\lambda_1 \lambda_2 = 2$), while Equation (2.7) writes $S_n(\lambda_1 + [-\lambda_2])$ and the proof substitutes $\lambda_1 - \lambda_2 = 3$ and $\lambda_1 \lambda_2 = -2$ into Equation (2.8). Because $\lambda_1 - \lambda_2 = 2 - 1 = 1 \neq 3$ and $\lambda_1 \lambda_2 = 2 \cdot 1 = 2 \neq -2$ for $(\lambda_1, \lambda_2) = (2, 1)$, Equation (2.7) does not hold as written: at $n = 1$, $S_1(2 + [-1]) = 2 - 1 = 1$ and $S_0(2 + [-1]) = 1$, so the right-hand side of Equation (2.7) evaluates to $(2 + \tfrac{3i}{2}) \cdot 1 - (\tfrac{5i}{2} + 3) \cdot 1 = -1 - i$, whereas $Gm_1 = 3 + 2i$.

  The exact same substitution occurs in Theorem 10 (`main.tex` lines 759–825), where the characteristic roots are $\lambda_1, \lambda_2 = \tfrac{3x \pm \sqrt{9x^2 - 8}}{2}$ (satisfying $\lambda_1 + \lambda_2 = 3x$ and $\lambda_1 \lambda_2 = 2$), while Equations (3.10)–(3.11) write $S_n(\lambda_1 + [-\lambda_2])$ and the proof substitutes $\lambda_1 - \lambda_2 = 3x$ and $\lambda_1 \lambda_2 = -2$. At $x = 1, n = 1$ ($\lambda_1 = 2, \lambda_2 = 1$), the literal right-hand sides evaluate to $-1$ and $-1 - i$, whereas $m_1(1) = 3$ and $Gm_1(1) = 3 + 2i$. (The proof of Theorem 6 similarly writes $\lambda_1 - \lambda_2 = 3, \lambda_1\lambda_2 = -2$ in Equations 2.18–2.20, and Theorem 11 writes it in Equations 3.18–3.19.)
- **Lean counterexamples**:
  - `Papers.arxiv_2303_03802.not_thm5_literal_at_one` (`Numbers.lean`)
  - `Papers.arxiv_2303_03802.not_thm10_literal_mersenneLucasPoly_at_one` and `Papers.arxiv_2303_03802.not_thm10_literal_mersenneLucasPoly_real` (`Polynomials.lean`)
  - `Papers.arxiv_2303_03802.not_thm10_literal_gaussianMersenneLucasPoly_at_one` and `Papers.arxiv_2303_03802.not_thm10_literal_gaussianMersenneLucasPoly_real` (`Polynomials.lean`)
- **Repaired statements**:
  Replacing $[-\lambda_2]$ by $\lambda_2$ (equivalently replacing $\lambda_2$ by $-\lambda_2$ inside $S_n(\lambda_1 + [-\lambda_2])$) matches both the recurrence roots and the denominator $1 - 3z + 2z^2$ (resp. $1 - 3xz + 2z^2$), and yields the exact identities formalized in:
  - `Papers.arxiv_2303_03802.gaussianMersenneLucas_eq_symmSumTwo` and `gaussianMersenneLucas_eq_symmSumTwo_neg` (`Numbers.lean`)
  - `Papers.arxiv_2303_03802.mersenneLucasPoly_eval_eq_symmSumTwo`, `mersenneLucasPoly_eval_eq_symmSumTwo_neg`, `mersenneLucasPoly_real_eval_eq_symmSumTwo`, `gaussianMersenneLucasPoly_eval_eq_symmSumTwo`, `gaussianMersenneLucasPoly_eval_eq_symmSumTwo_neg`, and `gaussianMersenneLucasPoly_real_eval_eq_symmSumTwo` (`Polynomials.lean`).

### 2. Index Convention in Explicit Girard–Waring Formulas: Theorem 3 (Equation 2.5) and Theorem 11 (Equations 3.14–3.15)

- **Source location**: `arXiv:2303.03802v1`, `main.tex` Theorem 3 (Equation 2.5, lines 322–339) and Theorem 11 (Equations 3.14–3.15, lines 831–858).
- **Index domain and division by zero at $k = 0$**:
  Theorem 3 (Equation 2.5) and Theorem 11 (Equations 3.14–3.15) state explicit formulas without specifying a lower bound on $n$. In the Girard–Waring sum
  $$m_k(x) = \sum_{j=0}^{\lfloor k/2 \rfloor} (-1)^j \frac{k}{k - j} \binom{k - j}{j} (3x)^{k - 2j} 2^j$$
  (and its specialization $m_k = m_k(1)$), the factor $\frac{k}{k - j}$ requires $k \ge 1$: at $k = 0$ (where $j = 0$), $\frac{0}{0}$ is indeterminate (evaluating to $0$ under Lean's totalized division), whereas by definition $m_0 = 2$ and $m_0(x) = 2$. Consequently, the single-sum explicit formulas for $m_n$ and $m_n(x)$ hold for $n \ge 1$, and the two-sum formulas for $Gm_n = m_n + i m_{n-1}$ and $Gm_n(x) = m_n(x) + i m_{n-1}(x)$ (which evaluate the sum at both $n$ and $n - 1$) hold for $n \ge 2$ (with $Gm_0 = 2 + \tfrac{3i}{2}$, $Gm_1 = 3 + 2i$, $Gm_0(x) = 2 + \tfrac{3i}{2}x$, and $Gm_1(x) = 3x + 2i$ given directly by the recurrence definitions).
- **Formalized statements**:
  - Division form (`1 ≤ n` for $m_n, m_n(x)$; `2 ≤ n` for $Gm_n, Gm_n(x)$):
    - `Papers.arxiv_2303_03802.mersenneLucas_eq_sum_div` and `Papers.arxiv_2303_03802.gaussianMersenneLucas_eq_sum_div` (`Numbers.lean`)
    - `Papers.arxiv_2303_03802.mersenneLucasPoly_eq_sum_div` (`MersenneLucasPoly.lean`)
    - `Papers.arxiv_2303_03802.gaussianMersenneLucasPoly_eq_sum_div` (`Polynomials.lean`)
  - Division-free `Nat.waringCoeff` form (`1 ≤ n` for $m_n, m_n(x)$; `2 ≤ n` for $Gm_n, Gm_n(x)$):
    - `Papers.arxiv_2303_03802.mersenneLucas_eq_sum_waringCoeff` and `Papers.arxiv_2303_03802.gaussianMersenneLucas_eq_sum_waringCoeff` (`Numbers.lean`)
    - `Papers.arxiv_2303_03802.mersenneLucasPoly_eq_sum_waringCoeff` (`MersenneLucasPoly.lean`)
    - `Papers.arxiv_2303_03802.gaussianMersenneLucasPoly_eq_sum_waringCoeff` (`Polynomials.lean`)

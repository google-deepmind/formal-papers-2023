# An Alternative Approach to Computing $\beta(2k+1)$ (`arXiv:2309.13134v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record the mathematical discrepancies encountered while formalizing Naomi Tanabe and Nawapan Wattanawanichkul, *"An Alternative Approach to Computing $\beta(2k+1)$"*, `arXiv:2309.13134v1` (`main.tex`). Each discrepancy is amended in the main Lean 4 formalization and accompanied by a formal counterexample on canonical carriers in [Counterexamples.lean](Papers/arxiv_2309_13134/Counterexamples.lean).

---

### 1. Sign Prefactor in Theorem 3 and Section 4 (Eq. `(1.4)`)

- **Source location**: `main.tex` (`arXiv:2309.13134v1`), Theorem 3 (Eq. `(1.4)`, lines 124–127) and closing display of Section 4 (line 445).
- **Published statement**: For every positive integer $k \ge 1$,
  $$\beta(2k) = \frac{(-1)^{k-1}\pi^{2k}}{2(2k-1)!}\int_0^{1/2}E_{2k-1}(t)\sec(\pi t)\,\mathrm{d}t.$$
- **Note**: In Section 4, Eq. `(4.4)` correctly states
  $$\beta(2k) = \frac{(-1)^k\pi^{2k}}{(2k-1)!}\sum_{m=0}^\infty (-1)^m J(k-1,m),$$
  and Eq. `(4.6)` together with the subsequent vanishing-limit display correctly evaluates the series as
  $$\sum_{m=0}^\infty (-1)^m J(k-1,m) = +\frac{1}{2}\int_0^{1/2} E_{2k-1}(t)\sec(\pi t)\,\mathrm{d}t.$$
  Substituting the second identity into the first preserves the sign factor $(-1)^k$, rather than changing it to $(-1)^{k-1}$. At $k = 1$, $E_1(t) = t - 1/2 < 0$ and $\cos(\pi t) > 0$ for all $t \in (0, 1/2)$, so $\int_0^{1/2} E_1(t)\sec(\pi t)\,\mathrm{d}t < 0$; hence the published formula gives a strictly negative value at $k = 1$, whereas $\beta(2) = \sum_{m=0}^\infty \frac{(-1)^m}{(2m+1)^2} > 0$.
- **Formal counterexample**: In [Counterexamples.lean](Papers/arxiv_2309_13134/Counterexamples.lean), `paperBetaEvenRHS k` defines the literal right-hand side of Eq. `(1.4)`. The theorems `paperBetaEvenRHS_eq_neg_dirichletBetaReal`, `dirichletBetaReal_two_pos`, `paperBetaEvenRHS_one_lt_zero`, and `paperBetaEvenRHS_ne_dirichletBetaReal` prove in Lean that `paperBetaEvenRHS 1 < 0 < dirichletBetaReal 2` and therefore `paperBetaEvenRHS 1 ≠ dirichletBetaReal 2`.
- **Amended formalization**: In [BetaEven.lean](Papers/arxiv_2309_13134/BetaEven.lean), `dirichletBetaReal_two_mul` and `dirichletBeta_two_mul` establish the corrected identity for all $1 \le k$:
  $$\beta(2k) = \frac{(-1)^k\pi^{2k}}{2(2k-1)!}\int_0^{1/2} E_{2k-1}(t)(\cos(\pi t))^{-1}\,\mathrm{d}t.$$

---

### 2. Endpoint Vanishing in Proposition 1 `(1.4)` at $k = 0$

- **Source location**: `main.tex` (`arXiv:2309.13134v1`), Proposition 1, item `(1.4)` (lines 150–155 and proof lines 166–167).
- **Published statement**: For all $k \in \mathbb{Z}_{\ge 0}$, $E_{2k}(1) = E_{2k}(0) = 0$.
- **Note**: Evaluating `(1.3)` ($E_n(x+1) + E_n(x) = 2x^n$) at $x = 0$ yields $E_{2k}(1) + E_{2k}(0) = 2 \cdot 0^{2k}$. When $k \ge 1$ ($2k \ge 1$), $0^{2k} = 0$, so $E_{2k}(1) = E_{2k}(0) = 0$. At $k = 0$, however, $E_0(x) = 1$ identically (so $2 \cdot 0^0 = 2$), and $E_0(1) = E_0(0) = 1 \ne 0$.
- **Formal counterexample**: In [Counterexamples.lean](Papers/arxiv_2309_13134/Counterexamples.lean), `eulerFun_zero_one`, `eulerFun_zero_zero`, and `not_forall_eulerFun_two_mul_eq_zero` prove $E_0(1) = 1$, $E_0(0) = 1$, and $\neg \forall k \in \mathbb{N},\, E_{2k}(1) = 0 \land E_{2k}(0) = 0$.
- **Amended formalization**: In [EulerProperties.lean](Papers/arxiv_2309_13134/EulerProperties.lean), `eulerFun_two_mul_one_and_zero`, `eulerFun_two_mul_one`, and `eulerFun_two_mul_zero` state the vanishing with the sharp hypothesis $1 \le k$ (and all downstream uses in [BetaOdd.lean](Papers/arxiv_2309_13134/BetaOdd.lean) and [BetaEven.lean](Papers/arxiv_2309_13134/BetaEven.lean) apply it at positive indices $k + 1$).

---

### 3. Boundary Divergence of the Generating Series in Definitions 1 and 2

- **Source location**: `main.tex` (`arXiv:2309.13134v1`), Definition 1 (Eq. `(2.1)`, lines 137–138) and Definition 2 (Eq. `(2.2)`, lines 142–144).
- **Published statement**: Definition 2 states that
  $$\sum_{k=0}^\infty E_k(x)\frac{t^k}{k!} = \frac{2e^{xt}}{e^t + 1}, \qquad \text{where } |t| \le \pi,\; x \in \mathbb{R},$$
  and Definition 1 states $\sum_{k=0}^\infty E_k \frac{t^k}{k!} = \frac{2e^t}{e^{2t} + 1}$ without specifying a radius bound.
- **Note**: In the complex $t$-plane, the denominator $e^t + 1$ has simple zeros at $t = \pm i\pi$ (of modulus $|t| = \pi$), while $e^{2t} + 1$ has simple zeros at $t = \pm i\pi / 2$ (of modulus $|t| = \pi / 2$). Consequently, the radius of convergence of $\sum_{k=0}^\infty E_k(x)\frac{t^k}{k!}$ is $\pi$ for every $x \in \mathbb{R}$, and the series cannot converge (in the sense of summability) at $t = \pm\pi$: if it were summable at $t = \pi$ or $t = -\pi$, the series would converge uniformly on the closed disk $|z| \le \pi$ and remain bounded as $z \to i\pi$, contradicting $\left|\frac{2e^{xz}}{e^z + 1}\right| \to \infty$ as $z \to i\pi$. Likewise, $\sum_{k=0}^\infty E_k \frac{t^k}{k!}$ diverges at $t = \pm\pi/2$.
- **Formal counterexample**: In [Counterexamples.lean](Papers/arxiv_2309_13134/Counterexamples.lean), `not_summable_eulerFun_mul_pi_pow_div_factorial` and `not_summable_eulerFun_mul_neg_pi_pow_div_factorial` prove that for every $x \in \mathbb{R}$, neither $\sum_{k=0}^\infty E_k(x)\frac{\pi^k}{k!}$ nor $\sum_{k=0}^\infty E_k(x)\frac{(-\pi)^k}{k!}$ is summable, and `not_summable_eulerNumber_mul_pi_div_two_pow_div_factorial` and `not_summable_eulerNumber_mul_neg_pi_div_two_pow_div_factorial` prove non-summability of the Euler number generating series at $t = \pm\pi/2$.
- **Amended formalization**: In [EulerProperties.lean](Papers/arxiv_2309_13134/EulerProperties.lean), `hasSum_eulerFunC_generating` ($\|z\| < \pi$), `hasSum_eulerFun_generating` ($|t| < \pi$), and `hasSum_eulerNumber_generating` ($|t| < \pi / 2$) formalize the exact open convergence disks.

---

### Minor Notational Notes

- **Residual sign in Section 3, Eq. `(3.7)` (lines 335–337)**: After canceling the telescoping cosine differences in Eq. `(3.6)`, the remaining boundary term at $N = 0$ is $+E^*_{2k}(t)\sin(\pi t) = +\frac{E^*_{2k}(t)}{2\cos(\pi t)}\sin(2\pi t)$, so the prefactor is $(-1)^N$ rather than $(-1)^{N-1}$. Since both $(-1)^N \int_0^{1/2} g(t)\sin((2N+2)\pi t)\,\mathrm{d}t$ and $(-1)^{N-1} \int_0^{1/2} g(t)\sin((2N+2)\pi t)\,\mathrm{d}t$ converge to $0$ as $N \to \infty$, the conclusion of Section 3 is unaffected.
- **Typographical omissions in Section 3**: In Eq. `(3.5)` (line 289) and the display on line 354, $B_{2k+1,\chi_4}$ is printed as $B_{2k+1,\chi}$; in Proposition 1 `(1.5)` (line 176), $k E_{k-1}(x)$ is printed as $k E'_{k-1}(x)$. Both are harmless typographical slips in the exposition.

## Source & Attribution

- **Title**: *An Alternative Approach to Computing $\beta(2k+1)$*
- **Author(s)**: Naomi Tanabe, Nawapan Wattanawanichkul
- **Copyright**: Copyright © 2023 Naomi Tanabe, Nawapan Wattanawanichkul (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13134 (`arXiv:2309.13134v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of Naomi Tanabe and Nawapan Wattanawanichkul's preprint *"An Alternative Approach to Computing $\beta(2k+1)$"* (`arXiv:2309.13134v1`). All definitions, theorems, propositions, and counterexamples are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms.

Where `arXiv:2309.13134v1` contains minor boundary or sign discrepancies in three statements—namely, the sign prefactor $(-1)^{k-1}$ versus $(-1)^k$ in Theorem 3, the omission of the $k = 0$ case $E_0(1) = E_0(0) = 1$ in Proposition 1 `(1.4)`, and the boundary points $|t| = \pi$ and $|t| = \pi / 2$ of the generating series in Definitions 1 and 2—we formalize the sharp amended statements in the main modules and provide machine-checked counterexamples to the unamended statements in `Counterexamples.lean` (documented in detail in `## Formalization Notes`).

## Section-to-Module Mapping

| Source Section / Item | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction) & Theorem 1: $\zeta(2k)$, $L(k, \chi)$, $\chi_4$, $\beta(s)$ | [DirichletBeta.lean](Papers/arxiv_2309_13134/DirichletBeta.lean) | `euler_zeta_two_mul`, `gaussSum_stdAddChar_eq_sum_Icc`, `dirichletLFunction_nat_eq_generalizedBernoulli`, `dirichletChi4`, `dirichletChi4_isPrimitive`, `eq_dirichletChi4_of_isPrimitive`, `dirichletBeta`, `dirichletBetaReal`, `hasSum_dirichletBeta`, `tendsto_sum_dirichletBetaReal` |
| Section 2 (Euler Numbers and Polynomials): Definitions 1–2 & Proposition 1 `(1.1)`–`(1.6)` | [EulerProperties.lean](Papers/arxiv_2309_13134/EulerProperties.lean) | `eulerPoly`, `eulerFun`, `eulerNumber`, `eulerFun_one_sub`, `eulerNumber_eq`, `eulerFun_add_one`, `eulerFun_two_mul_one_and_zero`, `hasDerivAt_eulerFun`, `dirichletChi4_generalizedBernoulli_odd`, `eulerFun_two_mul_half`, `hasSum_eulerFun_generating`, `hasSum_eulerNumber_generating` |
| Telescoping trigonometric sums & smooth quotients on $[0, 1/2]$ | [SmoothQuotient.lean](Papers/arxiv_2309_13134/SmoothQuotient.lean) | `sum_neg_one_pow_sin_two_mul_add_one`, `sum_neg_one_pow_cos_two_mul_add_one`, `smoothHalfQuot`, `smoothHalfQuot_eq_div`, `hasDerivAt_smoothHalfQuot`, `tendsto_neg_one_pow_integral_mul_sin`, `tendsto_neg_one_pow_integral_mul_cos` |
| Section 3 (Computing $\beta(2k+1)$) & Theorem 2 | [BetaOdd.lean](Papers/arxiv_2309_13134/BetaOdd.lean) | `auxIntegralI`, `auxIntegralI_zero`, `auxIntegralI_succ`, `auxIntegralI_eq`, `modEulerFun`, `auxIntegralIStar`, `tendsto_sum_auxIntegralIStar_eq_zero`, `dirichletBetaReal_two_mul_add_one`, `dirichletBeta_two_mul_add_one`, `dirichletLFunction_two_mul_add_one_of_mod_four` |
| Section 4 (An Integral Representation of $\beta(2k)$) & Amended Theorem 3 | [BetaEven.lean](Papers/arxiv_2309_13134/BetaEven.lean) | `auxIntegralJ`, `auxIntegralJ_zero`, `auxIntegralJ_succ`, `auxIntegralJ_eq`, `intervalIntegrable_eulerFun_mul_cos_inv`, `sum_auxIntegralJ_eq_integral_add`, `tendsto_integral_eulerFun_mul_cos_inv`, `dirichletBetaReal_two_mul`, `dirichletBeta_two_mul` |
| Formal counterexamples to `arXiv:2309.13134v1` statement discrepancies | [Counterexamples.lean](Papers/arxiv_2309_13134/Counterexamples.lean) | `paperBetaEvenRHS`, `paperBetaEvenRHS_ne_dirichletBetaReal`, `eulerFun_zero_one`, `not_forall_eulerFun_two_mul_eq_zero`, `not_summable_eulerFun_mul_pi_pow_div_factorial`, `not_summable_eulerNumber_mul_pi_div_two_pow_div_factorial` |
| Top-level package export | [Papers/arxiv_2309_13134/](Papers/arxiv_2309_13134/) | Re-exports all six modules above under `Papers.arxiv_2309_13134` |

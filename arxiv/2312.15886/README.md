# Formalization of `arXiv:2312.15886` — *Factorial Moments of the Geometric Distribution of Order $k$*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: S. R. Mane, *Factorial Moments of the Geometric Distribution of Order $k$*
  ([arXiv:2312.15886](https://arxiv.org/abs/2312.15886), initial date `2023-12-26`; compiled
  source includes `Addendum 12/30/2023`)
- **Package modules**: [`Papers/arxiv_2312_15886/`](Papers/arxiv_2312_15886/) (`Papers.arxiv_2312_15886`)
- **Axioms**: standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
  `sorry`s and no custom axioms.

## Formalization Notes

Source document: `main.tex` (*"Factorial Moments of the Geometric
Distribution of Order $k$"*, S. R. Mane, `arXiv:2312.15886`, source dated 2023-12-26 with compiled
`Addendum 12/30/2023`).

---

### 1. Typographical Denominator Discrepancy in `\eqref{eq:pgf}`

1. **Source location**: `main.tex`, Equation `\eqref{eq:pgf}`
   (line 162).
2. **Mathematical discrepancy and counterexample**: The compiled source prints the probability
   generating function $\mathscr{P}(s)$ as
   $$\mathscr{P}(s) = \frac{p^k s^k (1 - ps)}{1 - s + q p^k s^{k+1}}
     = \frac{p^k s^k}{1 - q s (1 + p k + \dots + k^{k-1} s^{k-1})} \,.$$
   In the right-hand denominator, the finite geometric sum $\sum_{j=0}^{k-1} (ps)^j = 1 + ps +
   \dots + p^{k-1} s^{k-1}$ is misprinted as $1 + pk + \dots + k^{k-1} s^{k-1}$ (replacing
   $s$ by $k$ in the $j = 1$ term and $p^{k-1}$ by $k^{k-1}$ in the $j = k - 1$ term).

   For $k = 3$, $p = 1/2$, $q = 1 - p = 1/2$, and $s = 1/4$ (where the parenthesized sum has
   exactly the three explicit terms $j = 0, 1, 2$ with zero omitted ellipsis terms and zero index
   overlap):
   - The true probability generating function is
     $$\mathscr{P}(1/4) = \frac{(1/2)^3 (1/4)^3 (1 - 1/8)}{1 - 1/4 + (1/2)(1/2)^3 (1/4)^4}
       = \frac{7/4096}{3073/4096} = \frac{7}{3073} = \frac{1}{439}.$$
   - The printed right-hand expression evaluates at $k = 3$ to
     $$\frac{(1/2)^3 (1/4)^3}{1 - (1/2)(1/4)(1 + (1/2)\cdot 3 + 3^2 \cdot (1/4)^2)}
       = \frac{1/512}{1 - (1/8)(49/16)} = \frac{1/512}{79/128} = \frac{1}{316} \neq \frac{1}{439}.$$

3. **Compiling Lean disproofs**:
   - [`ProbabilityTheory.errata_pgf_second_equality_counterexample`](Papers/arxiv_2312_15886/Distribution.lean#L1423)
     proves that at $k = 3$, $p = 1/2$, $q = 1 - p$, $s = 1/4$ (with $0 < p < 1$), the two
     rational expressions differ ($1/439 \neq 1/316$).
   - [`ProbabilityTheory.pgf_geomOrderMeasure_ne_errata_second_form`](Papers/arxiv_2312_15886/Distribution.lean#L1436)
     verifies directly on the genuine distribution `geomOrderMeasure 3 (1 / 2)` that
     `pgf id (geomOrderMeasure 3 (1 / 2)) (1 / 4)` is not equal to the printed right-hand side.

4. **Amended Lean theorems**: Replacing `1 + pk + ... + k^(k-1) s^(k-1)` with the geometric sum
   $\sum_{j=0}^{k-1} (ps)^j$:
   - [`ProbabilityTheory.hasSum_geomOrderPMFReal_mul_pow_of_summable`](Papers/arxiv_2312_15886/Distribution.lean#L1277)
   - [`ProbabilityTheory.hasSum_geomOrderPMFReal_mul_pow_of_abs_le_one`](Papers/arxiv_2312_15886/Distribution.lean#L1292)
   - [`ProbabilityTheory.pgf_geomOrderMeasure_eq_div_sum_of_integrable`](Papers/arxiv_2312_15886/Distribution.lean#L1342)
   - [`ProbabilityTheory.pgf_firstSuccessRunTime_eq_div_sum`](Papers/arxiv_2312_15886/Distribution.lean#L1385)

---

### 2. Formalization Notes (Clarifications, Not Differences from the source text)

- **Muselli's formula `\eqref{eq:pmf_Muselli}` at $n = k$ (`main.tex` lines 257–260, 270, and
  Addendum 12/30/2023 lines 309–327)**: Line 270 initially remarked that for $m = 1$, the first
  binomial coefficient in `\eqref{eq:pmf_Muselli}` vanishes, and the author's own `Addendum
  12/30/2023` explicitly corrects that remark at $n = k$, where $m = 1$ produces
  $\binom{-1}{-1} + q\binom{-1}{0}$. Under the standard polynomial generalized binomial convention
  `ProbabilityTheory.intBinom` ($\binom{-1}{-1} = 0$, $\binom{-1}{0} = 1$), Muselli's sum at
  $n = k$ evaluates to $(1 - p) p^k \neq p^k = f_k(k)$ (`ProbabilityTheory.muselliOrderPMF_intBinom_self_ne`),
  whereas under the Addendum's convention `ProbabilityTheory.addendumBinom`
  ($\binom{-1}{-1} = 1$, $\binom{-1}{0} = 0$) the formula holds for all $n \in \mathbb{N}$
  (`ProbabilityTheory.geomOrderPMFReal_eq_muselliAddendum`). For every $n \neq k$, both conventions
  agree with `ProbabilityTheory.geomOrderPMFReal` (`ProbabilityTheory.geomOrderPMFReal_eq_muselliNat`,
  `ProbabilityTheory.geomOrderPMFReal_eq_muselliInt_of_ne`).
- **Removable singularity at $s = 1 / p$ in `\eqref{eq:pgf}`**: On the full disk of convergence
  $|s| < 1/\lambda_0$, if $p > k/(k+1)$ then $s = 1/p$ lies inside $|s| < 1/\lambda_0$ and makes
  both $1 - ps$ and $1 - s + qp^k s^{k+1}$ vanish. The repaired second form holds unconditionally
  wherever the series converges (`ProbabilityTheory.hasSum_geomOrderPMFReal_mul_pow_of_summable`),
  while the first form (`ProbabilityTheory.hasSum_geomOrderPMFReal_mul_pow_eq_div_of_summable`,
  `ProbabilityTheory.pgf_geomOrderMeasure_eq_div_of_integrable`) explicitly assumes $1 - ps \neq 0$
  (automatically satisfied throughout $|s| \le 1$ when $0 < p < 1$).
- **Critical parameter `p = k / (k + 1)` (Remark, lines 245–248) and `r ≥ 1` sharpness**: The
  proof of `\eqref{eq:facmom_pmf}` for $p = k/(k+1)$ (omitted in the remark on line 247) is
  formalized in full in [`ProbabilityTheory.factorialMoment_firstSuccessRunTime`](Papers/arxiv_2312_15886/FactorialMoments.lean#L299),
  and [`ProbabilityTheory.factorialMoment_geomOrderMeasure_zero_ne`](Papers/arxiv_2312_15886/FactorialMoments.lean#L315)
  verifies that the explicit hypothesis $r \ge 1$ is sharp.

## Source & Attribution

- **Title**: *Factorial Moments of the Geometric Distribution of Order $k$*
- **Author(s)**: S. R. Mane
- **Source**: [https://arxiv.org/abs/2312.15886](https://arxiv.org/abs/2312.15886) (`arXiv:2312.15886v2`, publication date `2023-12-26`, compiled text including `Addendum 12/30/2023`)
- **Copyright**: Copyright © 2023 S. R. Mane (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2312_15886/` and `Papers/arxiv_2312_15886/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, propositions, and proofs were translated into Lean 4 declarations with machine-checked proofs (and formalization discrepancies and notes recorded in `## Formalization Notes`). Original paper source files are not redistributed here. Nothing in this formalization implies endorsement by, or affiliation with, the original author or copyright holders.

## Overview

1. **Probabilistic construction, recurrence, and generating function (`Distribution.lean`)**:
   - Models the waiting time $N_k$ (`ProbabilityTheory.firstSuccessRunTime`) for the first run of
     $k$ consecutive successes on arbitrary independent identically distributed Bernoulli($p$)
     processes as well as the canonical infinite-product model `bernoulliTrialsMeasure` and
     pushforward distribution `geomOrderMeasure`.
   - Proves almost-sure finiteness (`ae_exists_isSuccessRunAt`), initial conditions
     ($f_k(n) = 0$ for $n < k$, $f_k(k) = p^k$, $f_k(n) = qp^k$ for $k + 1 \le n \le 2k$), the
     linear recurrence `\eqref{eq:recrel}`, exponential tail bounds and exponential moments, $L^q$
     and falling-factorial integrability, the $k = 1$ identification with Mathlib's
     `geometricMeasure` shifted by `Nat.succ`, and the probability generating function
     `\eqref{eq:pgf}` (with the repaired geometric-sum denominator and a disproof of the printed
     denominator typo).
2. **Auxiliary polynomial, root theory, and sum-over-roots PMF (`AuxiliaryPolynomial.lean`)**:
   - Constructs `geomOrderAuxPoly` ($\mathscr{A}(z) = z^k - \sum_{j=0}^{k-1} qp^{k-1-j} z^j$) and
     proves $(z - p)\mathscr{A}(z) = z^{k+1} - z^k + qp^k$, separability (distinct roots) for all
     $k \ge 1$ and $p \in (0, 1)$, strict containment $|\lambda_j| < 1$ inside the open unit disk,
     existence and uniqueness of the positive real principal root $\lambda_0 \in (0, 1)$, and
     Lagrange-interpolation derivation of `\eqref{eq:fkn_sum_coeffs}` in both regimes
     $p \ne k / (k + 1)$ and $p = k / (k + 1)$.
3. **Combinatorial PMF formulas and Addendum 12/30/2023 (`CombinatorialFormulas.lean`)**:
   - Proves Mane's zero-free alternating PMF formula `\eqref{eq:pmf_me}` (`maneOrderPMFSum` /
     `maneOrderPMF`) and verifies that all binomial coefficients in `\eqref{eq:pmf_me}` are
     strictly positive (`maneOrderPMFSum_choose_pos`).
   - Proves Muselli's PMF formula `\eqref{eq:pmf_Muselli}` for all $n \ne k$ (`intBinom` and
     natural-number form), formalizes the `Addendum 12/30/2023` subtlety at $n = k$ (`\eqref{eq:f_neqk}`),
     demonstrates failure under standard polynomial binomial coefficients `intBinom` at $n = k$, and
     proves all-$n$ agreement under Mane's Addendum convention `addendumBinom`.
4. **Factorial moments, mean, variance, and benchmarks (`FactorialMoments.lean`)**:
   - Connects directly to `ProbabilityTheory.factorialMoment` and `TauCeti.Probability.pgf`, proving
     the headline formula `\eqref{eq:facmom_pmf}` ($\mu_{(r)} = r! \, f_k((r+1)k+r)/(qp^k)^{r+1}$)
     for all $r \ge 1$, $k \ge 1$, $p \in (0, 1)$ (including the critical parameter
     $p = k / (k + 1)$ omitted in the source remark), alongside `r = 0` sharpness.
   - Derives the Muselli (`\eqref{eq:famcom_use_Muselli}`) and Mane (`\eqref{eq:famcom_use_me}`)
     combinatorial factorial-moment identities, the closed-form mean, second factorial moment, and
     variance from the concluding remark, the $k = 1$ specialization, and concrete intended-domain
     numerical benchmarks.

## Paper-to-Lean Correspondence

| Paper Item (`arXiv:2312.15886`) | Primary Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Waiting time $N_k$, i.i.d. Bernoulli($p$) trials, $f_k(n)$ | [`Distribution.lean`](Papers/arxiv_2312_15886/Distribution.lean) | `IsSuccessRunAt`, `firstSuccessRunTime`, `bernoulliTrialsMeasure`, `geomOrderMeasure`, `geomOrderPMFReal`, `hasLaw_firstSuccessRunTime`, `ae_exists_isSuccessRunAt` |
| $k = 1$ geometric distribution reduction | [`Distribution.lean`](Papers/arxiv_2312_15886/Distribution.lean) | `geomOrderMeasure_one_eq_map_succ`, `geomOrderPMFReal_one_succ` |
| Probability generating function `\eqref{eq:pgf}` (repaired) & typo disproof | [`Distribution.lean`](Papers/arxiv_2312_15886/Distribution.lean) | `hasSum_geomOrderPMFReal_mul_pow_of_abs_le_one`, `hasSum_geomOrderPMFReal_mul_pow_eq_div_of_abs_le_one`, `pgf_firstSuccessRunTime_eq_div_sum`, `pgf_firstSuccessRunTime_eq_div`, `errata_pgf_second_equality_counterexample` |
| Initial conditions & recurrence `\eqref{eq:recrel}` | [`Distribution.lean`](Papers/arxiv_2312_15886/Distribution.lean) | `geomOrderPMFReal_eq_zero_of_lt`, `geomOrderPMFReal_self`, `geomOrderPMFReal_of_mem_Icc`, `geomOrderPMFReal_recurrence` |
| Auxiliary polynomial `\eqref{eq:auxpoly}` & root properties | [`AuxiliaryPolynomial.lean`](Papers/arxiv_2312_15886/AuxiliaryPolynomial.lean) | `geomOrderAuxPoly`, `X_sub_C_mul_geomOrderAuxPoly`, `separable_geomOrderAuxPoly`, `norm_lt_one_of_isRoot_geomOrderAuxPolyC`, `existsUnique_pos_isRoot_geomOrderAuxPoly`, `geomOrderPrincipalRoot`, `geomOrderAuxRoot` |
| Sum-over-roots PMF expansion `\eqref{eq:fkn_sum_coeffs}` | [`AuxiliaryPolynomial.lean`](Papers/arxiv_2312_15886/AuxiliaryPolynomial.lean) | `geomOrderRootCoeff`, `geomOrderPMFReal_eq_sum_roots`, `geomOrderPMFReal_eq_sum_roots_of_ne`, `geomOrderPMFReal_eq_sum_roots_of_eq` |
| Muselli's PMF `\eqref{eq:pmf_Muselli}` & Addendum `\eqref{eq:f_neqk}` | [`CombinatorialFormulas.lean`](Papers/arxiv_2312_15886/CombinatorialFormulas.lean) | `intBinom`, `addendumBinom`, `muselliOrderPMF`, `geomOrderPMFReal_eq_muselliNat`, `geomOrderPMFReal_eq_muselliInt_of_ne`, `muselliOrderPMF_intBinom_self_ne`, `geomOrderPMFReal_eq_muselliAddendum` |
| Zero-free PMF formula `\eqref{eq:pmf_me}` & positivity of binomials | [`CombinatorialFormulas.lean`](Papers/arxiv_2312_15886/CombinatorialFormulas.lean) | `maneOrderPMFSum`, `maneOrderPMF`, `geomOrderPMFReal_eq_maneOrderPMFSum`, `geomOrderPMFReal_eq_maneOrderPMF`, `maneOrderPMFSum_choose_pos` |
| Proposition `\eqref{eq:facmom_pmf}`, proof `\eqref{eq:facmom_r_1}`, critical-case remark | [`FactorialMoments.lean`](Papers/arxiv_2312_15886/FactorialMoments.lean) | `factorialMoment_geomOrderMeasure`, `factorialMoment_firstSuccessRunTime`, `factorialMoment_geomOrderMeasure_zero_ne`, `iteratedDeriv_pgf_one_firstSuccessRunTime` |
| Combinatorial factorial moments `\eqref{eq:famcom_use_Muselli}`, `\eqref{eq:famcom_use_me}` | [`FactorialMoments.lean`](Papers/arxiv_2312_15886/FactorialMoments.lean) | `factorialMoment_firstSuccessRunTime_eq_muselli`, `factorialMoment_firstSuccessRunTime_eq_muselliInt`, `factorialMoment_firstSuccessRunTime_eq_mane`, `mane_factorialMoment_choose_pos`, `muselli_factorialMoment_vanishing_witness` |
| Remark: mean $\mu$, second factorial moment $\mu_{(2)}$, variance $\sigma^2$ | [`FactorialMoments.lean`](Papers/arxiv_2312_15886/FactorialMoments.lean) | `geomOrderPMFReal_two_mul_add_one`, `geomOrderPMFReal_three_mul_add_two`, `factorialMoment_firstSuccessRunTime_one`, `integral_firstSuccessRunTime`, `factorialMoment_firstSuccessRunTime_two`, `variance_firstSuccessRunTime`, `integral_firstSuccessRunTime_one`, `variance_firstSuccessRunTime_one` |

## Joint Intended-Domain Non-Vacuity Benchmarks

Verified on the genuine canonical product process `(ℕ → Bool, bernoulliTrialsMeasure p)` in
[`FactorialMoments.lean`](Papers/arxiv_2312_15886/FactorialMoments.lean):

- `benchmark_order_two_half`: $k = 2$, $p = 1/2 \ne 2/3$, giving $f_2(2) = 1/4$, $f_2(5) = 3/32$,
  $f_2(8) = 13/256$, $\mu = 6$, $\mu_{(2)} = 52$, and $\sigma^2 = 22$.
- `benchmark_order_two_critical`: critical parameter $k = 2$, $p = 2/3 = k/(k+1)$, giving
  $\mu = 15/4$, $\mu_{(2)} = 129/8$, and $\sigma^2 = 93/16$.
- `benchmark_order_one_third`: $k = 1$, $p = 1/3$, giving $\mu = 3$, $\mu_{(2)} = 12$, and
  $\sigma^2 = 6$.

## Building

```bash
lake build
```

# Two closed-form evaluations for the generalized hypergeometric function ${}_4F_3(\frac1{16})$

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Arjun K. Rathie and Mykola A. Shpot, *"Two closed-form evaluations for the generalized hypergeometric function ${}_4F_3(\frac1{16})$"* (`arXiv:2303.07664`), covering Sections 1–4 completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source: `main.tex` (`arXiv:2303.07664`, by Arjun K. Rathie and Mykola A. Shpot).

### 1. Half-integer Gamma factor in Remark 3 (`main.tex:368`)

- **Source location**: Section 4, Remark 3, displayed equation at `main.tex:368` (citing Prudnikov, Brychkov, and Marichev, *Integrals and Series*, Vol. 1, Annex 1.6).
- **Note**: The compiled source prints the displayed identity
  $$\Gamma\!\left(n + \frac{3}{2}\right) = \frac{\sqrt{\pi}}{2}\,2^{-n}\,\frac{(2n+1)!}{n!},$$
  containing the power $2^{-n}$ instead of $4^{-n}$. For $n = 0$ both formulas yield $\Gamma(3/2) = \frac{\sqrt{\pi}}{2}$, whereas for every $n \ge 1$ the expression with $2^{-n}$ differs from $\Gamma(n + 3/2)$ (since $(2n+1)! / n! = 2^{n} (2n+1)!!$ already absorbs one factor of $2^n$). Replacing $2^{-n}$ by $4^{-n}$ restores the exact identity, and using the corrected factor cancels the $4^{-n}$ in the Pelissetto–Vicari series `\eqref{PV}` (`main.tex:350`) so that the resulting inverse central-binomial harmonic sum `\eqref{IB}` (`main.tex:371-374`) holds as written.
- **Formalized counterexamples** (in [`RamanujanConnections.lean`](Papers/arxiv_2303_07664/RamanujanConnections.lean), `namespace Papers.arxiv_2303_07664`):
  - `gamma_nat_add_three_halves_paper_false_one`: explicit refutation at $n = 1$,
    $$\Gamma\!\left(1 + \frac{3}{2}\right) \ne \frac{\sqrt{\pi}}{2} \cdot 2^{-1} \cdot \frac{(2 \cdot 1 + 1)!}{1!}.$$
  - `gamma_nat_add_three_halves_paper_false`: general refutation proving inequality for all $n \ge 1$.
- **Formalized statement**:
  - `gamma_nat_add_three_halves_eq`: proves for every $n \in \mathbb{N}$ that
    $$\Gamma\!\left(n + \frac{3}{2}\right) = \frac{\sqrt{\pi}}{2}\,4^{-n}\,\frac{(2n+1)!}{n!}.$$

### Formalization Notes on Standing Hypotheses

- In Section 2 (`main.tex:165-188`), the even–odd decomposition identities `\eqref{BMP}` and `\eqref{BMM}` are formalized with explicit convergence (`‖z‖ < 1` over $\mathbb{C}$ and `|z| < 1` over $\mathbb{R}$) and denominator non-pole assumptions (`Hypergeometric.NonResonantLower b`), reflecting the standing parameter and convergence conventions of Section 1 (`main.tex:103-118`).

## Source & Attribution

- **Title**: *Two closed-form evaluations for the generalized hypergeometric function ${}_4F_3(\frac1{16})$*
- **Author(s)**: Arjun K. Rathie, Mykola A. Shpot
- **Copyright**: Copyright © 2023 Arjun K. Rathie, Mykola A. Shpot (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07664 (`arXiv:2303.07664v2`); SCIENTIA, Series A: Mathematical Sciences, Vol. 35 (2025) 27 - 35
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, identities, theorems, and remarks from `main.tex` (`arXiv:2303.07664`) inside `namespace Papers.arxiv_2303_07664`, verified entirely under standard Lean axioms:

- **Even–odd hypergeometric split (Sections 1–2)**: Gamma-ratio Pochhammer formulas, convergence on $|z| < 1$ for $p \le q + 1$, Pochhammer and factorial duplication formulas, the general even and odd decomposition identities `\eqref{BMP}` and `\eqref{BMM}` over $\mathbb{C}$ and $\mathbb{R}$, parameter permutation and common-parameter cancellation, and specialization to $q = 2$.
- **Unconditional input evaluations (`\eqref{RP1}`, `\eqref{RP2}`, `\eqref{5*}`)**: Both cited values of ${}_3F_2(1/2, 1/2, 1/2; 3/2, 3/2 \mid \pm 1/4)$ are proved from first principles using central-binomial power series (`\arcsin s / s` and `\mathrm{arsinh}\, s / s` integrals), log-sine integrals, and Landen/duplication dilogarithm identities at $\frac{\sqrt{5}-1}{2}$.
- **Main ${}_4F_3(\frac{1}{16})$ evaluations and $\pi^2$ acceleration (Section 3, Remark 2)**: Both closed-form ${}_4F_3(1/16)$ evaluations (`\eqref{T1}`, `\eqref{T2}`) in both trigamma and Clausen forms, the trigamma-free combination `\eqref{MMF}`, coefficient simplifications $c_1(n)$, $c_2(n)$, and $c(n)$, the $64^{-n}$ infinite series `\eqref{MMS}` for $\pi^2 / 10$, and the two-sided $\Theta(4^{-n})$ term-ratio speedup over `\eqref{RP1}`.
- **Ramanujan, Zucker, Pelissetto–Vicari, and harmonic connections (Section 4)**: Multiple characterizations of $\mathrm{Cl}_2(\theta)$ (`\eqref{DCL}`), Hurwitz trigamma series, Zucker's $L_{-3}(2)$ and `\eqref{CP}`, Ramanujan and Zucker binomial sums (`\eqref{BS}`, `\eqref{BZ}`, `\eqref{BZ9}`), harmonic/digamma relations (`\eqref{Hn}`), the inverse central-binomial harmonic sum (`\eqref{IB}`), Pelissetto–Vicari's Gamma–digamma identity (`\eqref{PV}`), odd harmonic numbers and Ramanujan's $\pi^2 / 20$ evaluation (`\eqref{RS}`), and chains `\eqref{R1}` and `\eqref{R2}`.

**Formalization note disclosure**: One displayed intermediate identity in Section 4 (`main.tex:368`, Remark 3) writes a factor $2^{-n}$ instead of $4^{-n}$ in the half-integer Gamma formula $\Gamma(n + 3/2) = \frac{\sqrt{\pi}}{2} 4^{-n} \frac{(2n+1)!}{n!}$. Both the disproof of the $2^{-n}$ variant for all $n \ge 1$ and the proof of the $4^{-n}$ identity are included; see `## Formalization Notes` for full details. (The downstream formula `\eqref{IB}` obtained with $4^{-n}$ holds as written.)

## Section-to-Module Mapping

| Paper Section / Topic | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sections 1–2 (`\eqref{A4}`, `\eqref{BMP}`, `\eqref{BMM}`) | [`EvenOddHypergeometric.lean`](Papers/arxiv_2303_07664/EvenOddHypergeometric.lean) | `complex_ascPochhammer_eq_gamma_div`, `ascPochhammer_two_mul`, `ascPochhammer_two_mul_add_one`, `generalized_add_neg_eq`, `generalized_sub_neg_eq`, `generalized_cons_cancel`, `threeF2_half_add_neg_eq_fourF3`, `threeF2_half_sub_neg_eq_fourF3` |
| Section 4, Remark 2–3 (`\eqref{DCL}`, `\eqref{CP}`, $L_{-3}(2)$) | [`ClausenEvaluations.lean`](Papers/arxiv_2303_07664/ClausenEvaluations.lean) | `logSine_two_eq_multipleClausen`, `multipleClausen_two_eq_tsum_sin`, `multipleClausen_two_eq_im_polylog`, `multipleClausen_two_le_pi_div_three`, `isMaxOn_multipleClausen_two_pi_div_three`, `tsum_inv_three_mul_add_one_sq`, `chiNegThree`, `LFunction_chiNegThree_two_eq_ofReal`, `zuckerLNegThreeTwo_eq_polygamma`, `clausen_two_pi_div_three_eq_polygamma` |
| Sections 3–4 (`\eqref{RP1}`, `\eqref{RP2}`, `\eqref{5*}`) | [`ThreeF2Evaluations.lean`](Papers/arxiv_2303_07664/ThreeF2Evaluations.lean) | `ascPochhammer_one_half_div_three_half`, `hasSum_threeF2_half_series`, `landen_polylog_two`, `polylog_two_inv_goldenRatio`, `threeF2_half_one_fourth_eq_clausen`, `threeF2_half_one_fourth_eq`, `threeF2_half_neg_one_fourth_eq` |
| Section 3, Remark 2 (`\eqref{T1}`, `\eqref{T2}`, `\eqref{MMF}`, `\eqref{MMS}`) | [`FourF3Evaluations.lean`](Papers/arxiv_2303_07664/FourF3Evaluations.lean) | `fourF3_quarter_eq`, `fourF3_three_quarter_eq`, `fourF3_quarter_eq_clausen`, `fourF3_three_quarter_eq_clausen`, `pi_sq_div_ten_eq_fourF3`, `piSqCombCoeff_eq_gamma`, `hasSum_pi_sq_div_ten_mms`, `mmsTerm_div_abs_rp1Term_bounds`, `mmsTerm_div_abs_rp1Term_isTheta` |
| Section 4, Remarks 3–4 (`\eqref{BC}`, `\eqref{BS}`, `\eqref{BZ}`, `\eqref{PV}`, `\eqref{Hn}`, `\eqref{IB}`, `\eqref{R1}`, `\eqref{BZ9}`, `\eqref{RS}`, `\eqref{R2}`) | [`RamanujanConnections.lean`](Papers/arxiv_2303_07664/RamanujanConnections.lean) | `centralBinomHalf_eq_doubleFactorial`, `tsum_berndt_ramanujan_sum`, `tsum_zucker_two_thirteen`, `harmonic_eq_eulerMascheroni_add_digamma`, `gamma_nat_add_three_halves_eq`, `tsum_inv_centralBinom_harmonic`, `pelissetto_vicari_eq_clausen`, `ramanujan_clausen_pi_div_three_chain`, `tsum_zucker_three_nine`, `oddHarmonicNum_eq_digamma`, `ramanujanOddHarmonicSum_inv_sqrt_five`, `ramanujan_pi_sq_div_ten_chain` |
| Full paper umbrella | [`Papers/arxiv_2303_07664/`](Papers/arxiv_2303_07664/) | Re-exports all five submodules above |
| Source discrepancies & repairs | `## Formalization Notes` | `gamma_nat_add_three_halves_paper_false_one`, `gamma_nat_add_three_halves_paper_false`, `gamma_nat_add_three_halves_eq` |

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
```

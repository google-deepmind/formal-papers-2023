# Approximating the Distribution of the $L_q$-Norm of a Random Point in a $d$-Dimensional Cube

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below refer to the compiled LaTeX source `main.tex` of Zoe Shapcott, *"Approximating the distribution of the $L_q$-norm of a random point in a $d$-dimensional cube"* (`arXiv:2312.05932`). Two local typographical/algebraic discrepancies occur in Section 2.2.2; in both cases, subsequent equations in the paper (line 321, Box 2 `eq:Approx2BoxVersion`, and the R implementation in Appendix A.4) reflect the intended standard expressions.

### 1. Standard Normal PDF Missing Square Root (§2.2.2, line 309)

- **Source location**: `main.tex`, Section 2.2.2, displayed equation at line 309.
- **Note**: Line 309 defines the standard normal density $\phi(t)$ of $\mathcal{N}(0, 1)$ as
  $$\phi(t) = \frac{1}{2\pi} e^{-t^2/2},$$
  omitting the square root around $2\pi$ (cf. line 216, which writes $\frac{1}{\sqrt{2\pi}}$ inside the definition of $\Phi(t)$, and Appendix A.4, which evaluates `dnorm`).
- **Formal disproof in Lean** ([`RegimesAndErrata.lean`](Papers/arxiv_2312_05932/RegimesAndErrata.lean)):
  - `paperPhiLine309` encodes $(2\pi)^{-1} e^{-t^2/2}$.
  - `integral_paperPhiLine309_eq` and `integral_paperPhiLine309_ne_one` prove that $\int_{\mathbb{R}} \phi_{\mathrm{line309}}(t)\,dt = (\sqrt{2\pi})^{-1} \ne 1$, so it is not a probability density.
  - `paperPhiLine309_lt_gaussianPDFReal` proves `paperPhiLine309 t < gaussianPDFReal 0 1 t` everywhere on $\mathbb{R}$.
  - `not_tendsto_sqrt_mul_abs_paperPhiLine309` proves that for every $q > 0$ with $q \ne 1$ and every $t \in \mathbb{R}$ with $|t| \ne 1$, substituting `paperPhiLine309` into the first-order Edgeworth expression prevents $\sqrt{d}$-scaled convergence to $0$ against the true distribution of $\sum_{i=1}^d z_i^q$.
- **Verified repair**: Using the canonical standard normal density `gaussianPDFReal 0 1 t = (√(2 * π))⁻¹ * exp (-(t ^ 2 / 2))` restores both the density integral $1$ and uniform/pointwise $o(d^{-1/2})$ Edgeworth convergence (`tendsto_sqrt_mul_abs_prob_sum_le_line321` and `tendsto_sqrt_mul_sSup_abs_cubeBallFraction_sub_improvedNormalApprox` in [`EdgeworthApprox.lean`](Papers/arxiv_2312_05932/EdgeworthApprox.lean)).

### 2. Third-Cumulant Exponent Typo in `eq:EdgeworthStep` (§2.2.2, line 314)

- **Source location**: `main.tex`, Section 2.2.2, equation  at line 314.
- **Note**: Line 297 (`eq:ThirdCumulant`) and line 312 correctly state
  $$\mathrm{cum}_3(z_i^q) = \frac{2q^3(q - 1)}{(3q + 1)(2q + 1)(q + 1)^3}.$$
  However, upon substituting into the first-order Edgeworth term at line 314 (`eq:EdgeworthStep`), the numerator is printed as $2q^2(q - 1)$ instead of $2q^3(q - 1)$, omitting one factor of $q$. Line 321 and Box 2 (`eq:Approx2BoxVersion`) cancel $q^3$ against $\sigma^3$ correctly to obtain $\frac{2(q - 1)\sqrt{2q + 1}}{3q + 1}$.
- **Formal disproof in Lean** ([`RegimesAndErrata.lean`](Papers/arxiv_2312_05932/RegimesAndErrata.lean)):
  - `paperEdgeworthStepRhs` encodes the literal right-hand side of line 314 with $2q^2(q - 1)$.
  - `paperEdgeworthStepRhs_gaussianPDFReal_ne_line321` proves that for every $d \ge 1$, $q > 0$ ($q \ne 1$), and $|t| \ne 1$, even when `gaussianPDFReal 0 1` is used, `paperEdgeworthStepRhs` differs from the simplified line-321 right-hand side (by the missing factor of $q$).
  - `not_tendsto_sqrt_mul_abs_paperEdgeworthStepRhs_gaussianPDFReal` disproves the $o(d^{-1/2})$ Edgeworth convergence limit for `paperEdgeworthStepRhs (gaussianPDFReal 0 1)` for all $q > 0$ ($q \ne 1$) and $|t| \ne 1$.
  - `not_tendsto_sqrt_mul_abs_paperEdgeworthStepRhs_paperPhiLine309` disproves the $o(d^{-1/2})$ Edgeworth limit for the literal combined line-314 formula `paperEdgeworthStepRhs paperPhiLine309` whenever $q > 0$, $q \ne 1$, $|t| \ne 1$, and $q\sqrt{2\pi} \ne 1$ (including all $q > 1$, e.g. $q = 2, t = 0$).
- **Verified repair**: Replacing $2q^2(q - 1)$ by $2q^3(q - 1)$ and using `gaussianPDFReal 0 1` defines `repairedEdgeworthStepRhs`, which equals the simplified line-321 expression identically (`repairedEdgeworthStepRhs_eq_line321`) and satisfies the $o(d^{-1/2})$ Edgeworth limit for all $q > 0$ and $t \in \mathbb{R}$ (`tendsto_sqrt_mul_abs_repairedEdgeworthStepRhs`).

## Source & Attribution

- **Title**: *Approximating the distribution of the $L_q$-norm of a random point in a $d$-dimensional cube*
- **Author(s)**: Zoe Shapcott
- **Copyright**: Copyright © 2023 Zoe Shapcott (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05932 (`arXiv:2312.05932v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Formalization Scope

This directory contains a Lean 4 (`v4.36.0`, `module` system) formalization of Zoe Shapcott's preprint `arXiv:2312.05932` (`main.tex`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms. All paper-specific definitions, theorems, and instances reside inside `namespace Papers.arxiv_2312_05932`.

**Scope**:
- Every formalizable mathematical definition, algebraic identity, limit theorem, approximation formula, asymptotic comparison, lower-tail negativity analysis, rectification stability bound, saturation characterization, and sub-unit non-convexity counterexample in Sections 1–4 is formalized and machine-checked.
- Section 4 and Appendix A also present Monte Carlo simulation plots and R scripts for finite parameters $(q, d)$; those empirical numerical runs and figures are computational illustrations rather than formal theorem statements and are outside the scope of the Lean proofs, while the qualitative mathematical claims deduced in Sections 4.1–4.4 (tail negativity for $(5, 25), (5, 50), (10, 50), (10, 100)$ and all sufficiently large $d$, error improvements from $\max(\cdot, 0)$ and $|\cdot|$, exact coincidence at $q = 1$, saturation threshold $r \ge d^{1/q}$, non-saturation of $q = 1/2$ on $[0, d]$, and non-subadditivity / non-convexity for $0 < q < 1$) are proved formally.
- Two typographical/algebraic discrepancies in Section 2.2.2 of `main.tex` (lines 309 and 314) are documented, disproved on genuine carriers, and repaired in `## Formalization Notes` and [`RegimesAndErrata.lean`](Papers/arxiv_2312_05932/RegimesAndErrata.lean).
- Where Section 2.2.2 recalls the first-order Edgeworth expansion from Polansky (2011) without restating regularity hypotheses, the formalization states the standard Cramér characteristic-function condition and exponential-integrability hypotheses explicitly (`tendsto_sqrt_mul_cdf_sub_edgeworthApprox_cumulant_general`) and verifies both unconditionally for $z_i^q$ with $q > 0$ (`hasCramerCondition_lqCoordPow`, `integrableExpSet_lqCoordPow`).

## Section-to-Module Mapping

| Source Section | Content | Lean Module |
|:--- |:--- |:--- |
| §§1.1, 2 (`eq:LqNorm`, `eq:LqBall`, `eq:CdqrX`, `eq:Cdqrz`) | $L_q$-norm $\|x\|_q$, ball $\mathcal{B}_{d,q}(r)$, cube $[-1, 1]^d$, covered fraction $C_{d,q,r}$, symmetry reduction to i.i.d. $\mathrm{Unif}(0, 1)$ coordinates | [`Basic.lean`](Papers/arxiv_2312_05932/Basic.lean) |
| §§2.1.1–2.1.3 (`eq:Moments`, `eq:ziqMean`, `eq:ziqVar`, `eq:CLTSn`, `eq:Approx1BoxVersion`) | Raw moments $(\alpha q + 1)^{-1}$, mean, variance, Strong Law of Large Numbers, general i.i.d. CLT, and uniform/pointwise convergence of Approximation 1 (`normalApproxFormula`) | [`Moments.lean`](Papers/arxiv_2312_05932/Moments.lean) |
| §§2.2.1–2.2.2 (`eq:CumulantSubstep`, `eq:ThirdCumulant`, `eq:Approx2BoxVersion`), §4.3 | Exponential integrability, cumulants $\kappa_1, \kappa_2, \kappa_3$, Cramér's condition for $z_i^q$ ($q > 0$), uniform and pointwise $o(d^{-1/2})$ Edgeworth expansion (`improvedNormalApprox`), and exact reduction at $q = 1$ | [`EdgeworthApprox.lean`](Papers/arxiv_2312_05932/EdgeworthApprox.lean) |
| §§3, 4.1–4.2, 4.4, §2.2.2 formalization notes | Euclidean ball volume comparisons, heuristic CLT divergence at $r = \sqrt{d/3}$ and fixed $r > 0$, tail negativity witnesses & asymptotics, clamping/absolute-value stability, saturation threshold $r \ge d^{1/q}$, $q = 1/2$ behavior, and disproofs/repairs for §2.2.2 lines 309 and 314 | [`RegimesAndErrata.lean`](Papers/arxiv_2312_05932/RegimesAndErrata.lean) |
| Umbrella | Public re-export of all four modules | [`Papers/arxiv_2312_05932/`](Papers/arxiv_2312_05932/) |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_05932'
lake exe axioms --module 'Papers.arxiv_2312_05932'
```

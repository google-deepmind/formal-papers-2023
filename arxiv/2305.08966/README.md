# On a Class of Integrals related to Wallis Integrals

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the preprint *On a Class of Integrals related to Wallis Integrals* (`arXiv:2305.08966v1`, May 2023) by Andie Burazin, Veselin Jungić, and Miroslav Lovrić.

## Formalization Notes

All notes below apply strictly to the compiled source `Wallis_May_11_BJL.tex` (`arXiv:2305.08966v1`).

### 1. Missing Prefactor and Factorial Denominator in the Maclaurin Formula for $J_{2n}$

- **Source location**: `arXiv:2305.08966v1`, Section 4 *(ii)* (`Wallis_May_11_BJL.tex`, lines 462–466, following equation (17) at lines 448–450).
- **Note**: Having established the generating series
  $$\frac{1}{\sqrt{1 - x}} = \frac{8}{\pi^2}\left(J_0 + J_2 x + J_4 x^2 + J_6 x^3 + \cdots\right),$$
  the text writes the Maclaurin coefficient formula as
  $$J_{2n} = \left.\frac{d}{dx^n}\left(\frac{1}{\sqrt{1 - x}}\right)\right|_{x=0}$$
  (with $d/dx^n$ denoting the $n$-th derivative $d^n/dx^n$). Under standard calculus conventions, for every $n \in \mathbb{N}$,
  $$\left.\frac{d^n}{dx^n}\left(\frac{1}{\sqrt{1 - x}}\right)\right|_{x=0} = n! \cdot \frac{(2n - 1)!!}{(2n)!!} = \frac{8\,n!}{\pi^2} J_{2n},$$
  so the displayed identity omits both the prefactor $\frac{\pi^2}{8}$ and the Maclaurin factorial denominator $\frac{1}{n!}$. In particular:
  - At $n = 0$, the left-hand side is $J_0 = \pi^2 / 8$ whereas the right-hand side evaluates to $1$.
  - At $n = 1$, the left-hand side is $J_2 = \pi^2 / 16$ whereas the right-hand side evaluates to $1 / 2$.
  - More generally, equality would require $\pi^2 = 8\,n!$, which is impossible since $9 < \pi^2 < 10$ while $8\,n! = 8$ for $n \in \{0, 1\}$ and $8\,n! \ge 16$ for $n \ge 2$.
- **Formalized counterexamples and repair** (in [`DoubleAngleAndPowerSeries.lean`](Papers/arxiv_2305_08966/DoubleAngleAndPowerSeries.lean), `namespace Papers.arxiv_2305_08966`):
  - `J_two_mul_ne_iteratedDeriv_inv_sqrt_one_sub`: proves $J_{2n} \neq \mathrm{iteratedDeriv}\;n\;\bigl(\lambda x \mapsto 1 / \sqrt{1 - x}\bigr)\;0$ for every $n \in \mathbb{N}$ on canonical real analysis objects.
  - `J_zero_ne_iteratedDeriv_zero` and `J_two_ne_iteratedDeriv_one`: explicit counterexamples at $n = 0$ and $n = 1$.
  - `J_two_mul_eq_pi_sq_div_eight_factorial_mul_iteratedDeriv`: proves the exact amended identity
    $$J_{2n} = \frac{\pi^2}{8\,n!}\left.\frac{d^n}{dx^n}\left(\frac{1}{\sqrt{1 - x}}\right)\right|_{x=0}$$
    for all $n \in \mathbb{N}$.

## Source & Attribution

- **Title**: *On a Class of Integrals related to Wallis Integrals*
- **Author(s)**: Andie Burazin, Veselin Jungić, Miroslav Lovrić
- **Copyright**: Copyright © 2023 Andie Burazin, Veselin Jungić, Miroslav Lovrić (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08966 (`arXiv:2305.08966v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, geometric constructions, recurrences, closed-form evaluations, and generating power series in Sections 1–4 (and the Catalan-number observation in Section 5) of `arXiv:2305.08966v1`. All declarations are placed inside `namespace Papers.arxiv_2305_08966` and are proved with zero `sorry`s.

One formula in Section 4 *(ii)* (`Wallis_May_11_BJL.tex`, lines 462–466, `arXiv:2305.08966v1`) relating $J_{2n}$ to the $n$-th Maclaurin derivative of $(1 - x)^{-1/2}$ at $x = 0$ omits the prefactor $\pi^2 / 8$ and the factorial denominator $1 / n!$. Both a universal counterexample across all $n \in \mathbb{N}$ (`Papers.arxiv_2305_08966.J_two_mul_ne_iteratedDeriv_inv_sqrt_one_sub`, together with explicit $n = 0$ and $n = 1$ counterexamples `Papers.arxiv_2305_08966.J_zero_ne_iteratedDeriv_zero` and `Papers.arxiv_2305_08966.J_two_ne_iteratedDeriv_one`) and the exact repaired Maclaurin identity (`Papers.arxiv_2305_08966.J_two_mul_eq_pi_sq_div_eight_factorial_mul_iteratedDeriv`) are proved in [`DoubleAngleAndPowerSeries.lean`](Papers/arxiv_2305_08966/DoubleAngleAndPowerSeries.lean); see `## Formalization Notes` for details.

## Module & Section Overview

| Paper Section | Lean Module | Main Contents Formalized |
|:--- |:--- |:--- |
| Umbrella re-export | [`Papers/arxiv_2305_08966/`](Papers/arxiv_2305_08966/) | Re-exports all three paper modules under `Papers.arxiv_2305_08966`. |
| Section 1 (Introduction & Fig. 1) | [`SawtoothAndWallis.lean`](Papers/arxiv_2305_08966/SawtoothAndWallis.lean) | 2D Euclidean and coordinate-free inner-product-space constructions of the modified sawtooth wave in right triangle $\Delta A_0 B_0 C$ and recursive points $(A_i, B_i)$, sector area $A_i(x) = \frac{1}{2} x \cos^2 x (1 - \cos x)^{2i}$, average value $\tilde{A}_i$ and binomial expansion in $I_{m+2}$, and Wallis integrals $W_k = \int_0^{\pi/2} \cos^k x \, dx$ with double-factorial closed forms. |
| Section 2 (Calculating $I_k$ & Sec. 1 rationality) | [`RecurrenceAndClosedForms.lean`](Papers/arxiv_2305_08966/RecurrenceAndClosedForms.lean) | Integration-by-parts recurrence $I_k = \frac{k-1}{k} I_{k-2} - \frac{1}{k^2}$, base and explicit values $I_0, \dots, I_5$, rational structure of $I_k$ and $\tilde{A}_i = \alpha_i + \beta_i \pi + \gamma_i / \pi$, unrolled recurrences, closed forms for $I_{2n}$ and even $I_k$ via double factorials and Wallis integrals, and central-binomial / Catalan simplifications. |
| Sections 3 & 4 (Investigating $I_k$, $J_k$, and power series) | [`DoubleAngleAndPowerSeries.lean`](Papers/arxiv_2305_08966/DoubleAngleAndPowerSeries.lean) | Double-angle integrals $J_k = \int_0^{\pi/2} x \cos^k(2x) \, dx$, general identity $J_k = \frac{1}{4}(I_k + (-1)^{k+1} I_k + (-1)^k \pi W_k)$, even and odd formulas, explicit values $I_6, I_8, J_0, \dots, J_8$, $[0, 2\pi]$ average interpretation, Pascal binomial expansion $I_{2n} = 2^{-n} \sum_{i=0}^n \binom{n}{i} J_i$, binomial generating series for $J_{2n}$, $W_{2n}$, and $1 / W_{2n+1}$ on $\lvert x \rvert < 1$, and the Section 4 *(ii)* Maclaurin counterexamples and repair. |

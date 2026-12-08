# Lean 4 Formalization of `arXiv:2312.02245v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete formalization in Lean 4 of Alain Lasjaunias and Jean-Paul Tran, *A note on the equality $\pi^2/6 = \sum_{n=1}^{\infty} 1/n^2$* (`arXiv:2312.02245v1`).

## Source & Attribution

- **Title**: *A note on the equality $\pi^2/6= \sum_{n\geq 1} 1/n^2$*
- **Author(s)**: Alain Lasjaunias, Jean-Paul Tran
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.02245 (`arXiv:2312.02245v1`); arXiv `math.HO` (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2312_02245/`](Papers/arxiv_2312_02245/): Public umbrella re-exporting all formalization modules.
- [`Papers/arxiv_2312_02245/Defs.lean`](Papers/arxiv_2312_02245/Defs.lean): Definitions and basic properties of the Maclaurin coefficients $u_n = \frac{2^{-2n}}{2n+1}\binom{2n}{n}$, the squared arcsine function $f(x) = (\arcsin(x))^2$, the Cauchy-product coefficients $v_n$, and the rational product factors $w_i = \frac{4i^2}{(2i+2)(2i+1)}$.
- [`Papers/arxiv_2312_02245/SeriesExpansion.lean`](Papers/arxiv_2312_02245/SeriesExpansion.lean): Maclaurin expansions `(1)` and `(2)` for $\arcsin(x)$ and $f(x)$ on $(-1, 1)$ via term-by-term integration of $(1 - x^2)^{-1/2}$ and Cauchy multiplication, together with $f(1/2) = \pi^2 / 36$.
- [`Papers/arxiv_2312_02245/DifferentialEquation.lean`](Papers/arxiv_2312_02245/DifferentialEquation.lean): First and second derivatives `(3)` of $f(x)$ and the second-order linear differential equation `(4)` $(1 - x^2) f''(x) = 2 + x f'(x)$ on $(-1, 1)$.
- [`Papers/arxiv_2312_02245/MainTheorem.lean`](Papers/arxiv_2312_02245/MainTheorem.lean): Coefficient recurrence `(5)` via power-series coefficient identification, telescoping product and factorial closed forms `(6)`, direct evaluation of Stirling's series $\sum_{n=1}^{\infty} \frac{3}{n^2 \binom{2n}{n}} = \frac{\pi^2}{6}$ and equality with Euler's series $\sum_{n=1}^{\infty} \frac{1}{n^2}$, and the central binomial convolution identity $(n+1)(2n+1)\binom{2n}{n} \sum_{i=0}^n \frac{\binom{2i}{i}\binom{2n-2i}{n-i}}{(2i+1)(2n-2i+1)} = 2^{4n}$.

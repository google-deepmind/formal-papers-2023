# Unique Special Solution for Discrete Painlevé II

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Unique special solution for discrete Painlevé II*
- **Author(s)**: Walter Van Assche
- **Copyright**: Copyright © 2023 Walter Van Assche (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07011 (`arXiv:2308.07011v1`); DOI: https://doi.org/10.1080/10236198.2023.2294919; J. Difference Equations Appl. (online 27 December 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

This formalization covers all compiled mathematical definitions, lemmas, theorems, and proofs of Walter Van Assche's `arXiv:2308.07011v1` (`main.tex`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Discrete Painlevé II Formulations & Szegő Derivative Recurrence (Sections 1–2, Lemma 1)**:
   - Unshifted recurrence $x_{n+1} + x_{n-1} = \frac{\alpha n x_n}{1 - x_n^2}$ (`IsDiscretePainleveIISol`), sign symmetry $x_n \mapsto -x_n$, shift correspondence $x_{n+1} = \pm a_n$ with $\alpha = -2/t$, shifted OPUC recurrence $a_{n+1} + a_{n-1} = \frac{-2(n+1)a_n}{t(1 - a_n^2)}$ (`IsShiftedPainleveIISol`), and cleared-denominator recurrence (`IsClearedPainleveIISol`).
   - Three-term derivative formula $\Phi_n'(z) = n\Phi_{n-1}(z) + B_n\Phi_{n-2}(z)$ for monic orthogonal polynomials on the unit circle with $B_n = \frac{t}{2}\frac{\kappa_{n-2}^2}{\kappa_n^2} = \frac{t}{2}(1 - a_{n-2}^2)(1 - a_{n-1}^2)$ (`derivative_realSzegoPoly_of_isClearedPainleveIISol`, `derivative_of_szego_recurrence`), together with its converse (`isClearedPainleveIISol_of_derivative_realSzegoPoly`).

2. **Bessel Moment Recurrence, Asymptotics & Periwal–Shevitz Measure (Sections 2–3, Lemma 2)**:
   - Three-term moment recurrence $(n - 1)\mu_{n-1} + \frac{t}{2}(\mu_n - \mu_{n-2}) = 0$ for the Fourier–Stieltjes moments of the Verblunsky measure (`moment_recurrence_of_isClearedPainleveIISol`).
   - General solution in the modified Bessel basis $\{I_n(t), (-1)^n K_n(t)\}$, fixed-$t$ large-order asymptotics, and bounded-solution uniqueness $\mu_n = I_n(t)/I_0(t)$ (`eq_besselI_div_of_isPainleveMomentSeq_one`).
   - Explicit identification with the Periwal–Shevitz unit-circle probability measure $d\nu_t(\theta) = \frac{e^{t\cos\theta}}{2\pi I_0(t)}\,d\theta$ (`periwalShevitzMeasure`, `integral_zpow_periwalShevitzMeasure`) and its circle integration-by-parts identity (`integral_derivative_mul_conj_periwalShevitzMeasure`).

3. **Existence and Uniqueness of the Special Solution (Sections 1 & 3, Theorem 1)**:
   - For every $t \ne 0$, `periwalShevitzVerblunsky t` is the unique sequence $(a_n)_{n \ge -1}$ solving $a_{n+1} + a_{n-1} = \frac{-2(n+1)a_n}{t(1 - a_n^2)}$ with $a_{-1} = -1$ and $-1 < a_n < 1$ for all $n \ge 0$, realized by $a_0 = I_1(t)/I_0(t)$ (`unique_special_solution_shifted_dPII`).
   - Unshifted uniqueness for every $\alpha \ne 0$ at both $x_0 = 1$ (`unique_special_solution_dPII_one`) and $x_0 = -1$ (`unique_special_solution_dPII_neg_one`), plus sharpness results at $t = 0$ and $\alpha = 0$.

4. **Successive-Approximation Bounds & Stirling Asymptotics (Section 4, Theorem 2)**:
   - Iterative bounds $|x_n| \le b_{n, k} = \frac{2^k}{|\alpha|^k}\frac{(n - k - 1)!!}{(n + k - 1)!!}$ for $0 \le k \le n$ (`painleveApproxBound`, `abs_le_painleveApproxBound`).
   - Setting $k = n$ yields $|x_n| \le \frac{2^n}{|\alpha|^n (2n - 1)!!} = \frac{4^n}{|\alpha|^n}\frac{n!}{(2n)!}$ (`abs_le_of_isDiscretePainleveIISol_one`, `abs_le_of_isDiscretePainleveIISol_neg_one`), together with the Stirling asymptotic equivalence $\frac{4^n}{|\alpha|^n}\frac{n!}{(2n)!} \sim \frac{1}{\sqrt{2}}\left(\frac{e}{|\alpha| n}\right)^n$ (`isEquivalent_painleveUpperBound`) and faster-than-exponential decay $C^n x_n \to 0$ (`tendsto_pow_mul_of_isDiscretePainleveIISol`).

## Module Map

- `Papers/arxiv_2308_07011/`: root export module.
- `Papers/arxiv-2308.07011/DerivativeRecurrence.lean`: discrete Painlevé II recurrences, shift bridges, and Lemma 1 (plus converse).
- `Papers/arxiv-2308.07011/BesselMoments.lean`: Bessel moment recurrence basis, large-order asymptotics, and Periwal–Shevitz unit-circle measure.
- `Papers/arxiv-2308.07011/UniqueSolution.lean`: Lemma 2, Theorem 1, unshifted $x_0 = \pm 1$ uniqueness, sharpness, and non-vacuity benchmarks.
- `Papers/arxiv-2308.07011/SolutionBounds.lean`: Theorem 2 successive-approximation upper bounds and Stirling asymptotics.
- Supporting reusable unit-circle orthogonal polynomial theory in `PaperLib/Analysis/OrthogonalPolynomials/{SzegoRecurrence,CircleOrthogonality,Verblunsky}.lean`.

## Formalization Notes

Source: Walter Van Assche, *Unique special solution for discrete Painlevé II*, `arXiv:2308.07011v1` (`main.tex`).

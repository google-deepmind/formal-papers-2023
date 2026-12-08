# Lidstone interpolation I. One variable (`arXiv:2303.04514v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Michel Waldschmidt's paper *"Lidstone interpolation I. One variable"*.

## Source & Attribution

- **Title**: *Lidstone interpolation I. One variable*
- **Author(s)**: Michel Waldschmidt
- **Copyright**: Copyright © 2023 Michel Waldschmidt (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04514 (`arXiv:2303.04514v1`); *Proceedings of the 87th Annual Conference of the Indian Mathematical Society, December 2021*, *The Mathematics Student*, Volume 91 (Nos. 1–2), February 2022.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Completeness**: Every compiled definition, lemma, proposition, theorem, and corollary across Sections 1–8 of `arXiv:2303.04514v1` (`main.tex`) is formalized and proved with zero `sorry`s.

## Formalization Notes

- **Exponential generating function of the Bernoulli polynomials (`main.tex`, lines 595–599, `arXiv:2303.04514v1`)**: Immediately after stating the Lidstone–Bernoulli identity (line 593)
  $$\Lambda_{t,1}(z) = \frac{2^{t+1}}{(t+1)!} B_{t+1}\!\left(\frac{1+z}{2}\right) \qquad (t \in 2\mathbb{N}),$$
  the source text prints the Bernoulli polynomial generating series as
  $$t\frac{\mathrm{e}^{tz}-1}{\mathrm{e}^t - 1} = \sum_{n=1}^{\infty} B_n(z)\frac{t^n}{n!}.$$
  For the standard Bernoulli polynomials $B_n(z)$ (which satisfy both line 593 and the difference equation $B_n(z+1) - B_n(z) = n z^{n-1}$ on line 606), the exponential generating function is instead $\frac{t\,\mathrm{e}^{tz}}{\mathrm{e}^t - 1} = \sum_{n=0}^{\infty} B_n(z)\frac{t^n}{n!}$ on $0 < |t| < 2\pi$, whereas subtracting $1$ from the numerator produces $\sum_{n=1}^{\infty} (B_n(z) - B_n(0)) \frac{t^n}{n!}$. In [`Expansion.lean`](Papers/arxiv_2303_04514/Expansion.lean), we formally verify the discrepancy and prove the standard generating function:
  - `Papers.arxiv_2303_04514.Lidstone.bernoulli_printed_genSeries_discrepancy_at_zero` shows that $t(\mathrm{e}^{t \cdot 0} - 1)/(\mathrm{e}^t - 1) = 0$ for all $t \in \mathbb{C}$, while $B_1(0) = -\frac{1}{2}$ and $\sum_{n=1}^{\infty} B_n(0)\frac{1^n}{n!} \ne 0$.
  - `Papers.arxiv_2303_04514.Lidstone.bernoulli_subtracted_lidstone_discrepancy` shows that $\tilde{B}_n(z) := B_n(z) - B_n(0)$ satisfies $t(\mathrm{e}^{tz}-1)/(\mathrm{e}^t-1) = \sum_{n=1}^{\infty} \tilde{B}_n(z) t^n / n!$ on $0 < |t| < 2\pi$, yet fails the Lidstone–Bernoulli identity at $t = 0, z = 0$.
  - `Papers.arxiv_2303_04514.Lidstone.hasSum_bernoulli_generating_function` proves $\frac{t\,\mathrm{e}^{tz}}{\mathrm{e}^t - 1} = \sum_{n=0}^{\infty} B_n(z)\frac{t^n}{n!}$ on $0 < |t| < 2\pi$.

## Section-to-Module Map

All paper declarations reside in `namespace Papers.arxiv_2303_04514.Lidstone` under [`Papers/arxiv_2303_04514/`](Papers/arxiv_2303_04514/).

| Paper Section | Lean Module | Key Formalized Results |
| :--- | :--- | :--- |
| Sections 2–4 | [`LidstonePoly.lean`](Papers/arxiv_2303_04514/LidstonePoly.lean) | Lidstone polynomials `lidstonePolyOne` ($\Lambda_{2n,1}$) and `lidstonePolyZero` ($\Lambda_{2n,0}$), polynomial interpolation equivalence `lidstoneEvalLinearEquiv`, polynomial expansion `lidstone_expansion_polynomial`, ODE characterization `eq_lidstonePolyOne_of_ode`, recurrence `lidstonePolyOne_recurrence`, and Bernoulli polynomial identity `lidstonePolyOne_eval_eq_bernoulli`. |
| Section 5 | [`Unicity.lean`](Papers/arxiv_2303_04514/Unicity.lean) | Poritsky's unicity theorem `eq_of_exponentialType_lt_pi_of_iteratedDeriv_even_eq`, $\sin(\pi z)$ sharpness `sin_pi_sharpness_unicity`, cofinite vanishing theorem `exists_polynomial_of_exponentialType_lt_pi_of_cofinite_iteratedDeriv_even_zero`, and uncountable order-$0$ counterexamples `uncountable_transcendental_order_zero_rat_taylor_of_infinite`. |
| Section 6 | [`GeneratingSeries.lean`](Papers/arxiv_2303_04514/GeneratingSeries.lean) | Generating series `lidstoneGenSeriesOne` ($M_1(\zeta, z)$) and `lidstoneGenSeriesZero` ($M_0(\zeta, z)$), direct hyperbolic proofs `lidstoneGenSeriesOne_eq_sinh_div` and `lidstoneGenSeriesZero_eq_cosh_sub_sinh_mul_coth`, and shift identity. |
| Section 6 | [`Expansion.lean`](Papers/arxiv_2303_04514/Expansion.lean) | Poritsky–Whittaker Lidstone expansion `lidstone_expansion_entire` via Borel–Laplace inversion, deductions of unicity and generating series, and Bernoulli generating-function verification `hasSum_bernoulli_generating_function`. |
| Section 7 | [`IntegralFormulae.lean`](Papers/arxiv_2303_04514/IntegralFormulae.lean) | Contour integral representations `lidstonePolyOne_integral_formula` and `lidstonePolyZero_integral_formula`, asymptotic bounds `norm_lidstonePolyOne_sub_mainTerm_le` and `circleMaxNorm_lidstonePolyOne_le`, and Whittaker's sufficiency and necessity theorems `whittaker_lidstone_interpolation_sufficient` and `whittaker_lidstone_interpolation_necessary`. |
| Section 8 | [`BuckKernel.lean`](Papers/arxiv_2303_04514/BuckKernel.lean) | Partial-fraction pole pairing `partialFraction_sinh_pole_pair`, regularized kernels `buckKernelG` ($G_K$), `buckKernelH` ($H_K$), and entire removable-singularity kernel `buckTrigKernel`, joint holomorphy on $|\zeta| < (K + 1)\pi$ (`differentiableOn_buckKernelG_prod`, `differentiableOn_buckKernelH_prod`), Taylor series `hasSum_buckKernelG`, and decompositions `cexp_mul_eq_buckKernelG_on_ball` and `sinh_mul_coth_eq_add_buckKernelH`. |
| Section 8 | [`FiniteExponentialType.lean`](Papers/arxiv_2303_04514/FiniteExponentialType.lean) | Buck's expansion theorem `buck_expansion` across the full range $\tau(f) < r < (K + 1)\pi$, radius independence `buckCoeff_eq_of_lt` of $C_k$, Schoenberg's representation `schoenberg_sin_expansion`, and exponential-type quantization `schoenberg_exponentialType_eq_nat_mul_pi` ($\tau(f) = m\pi$). |

## Shared Mathematical Foundations

General complex-analytic notions used across the formalization are provided in paper-independent library modules:
- [`PaperLib/Analysis/ExponentialType/OrderType.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/ExponentialType/OrderType.lean): growth order (`Complex.entireOrder`) and exponential type (`Complex.exponentialType`) of entire functions, Cauchy derivative bounds, and algebraic/differential closure properties.
- [`PaperLib/Analysis/ExponentialType/BorelTransform.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/ExponentialType/BorelTransform.lean): the Borel transform (`Complex.borelTransform`), holomorphy outside the conjugate indicator disc, and Borel–Laplace contour inversion (`Complex.borelTransform_inversion`).

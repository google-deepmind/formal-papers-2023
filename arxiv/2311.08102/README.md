# Series Representations for the Characteristic Function of the Multidimensional Markov Random Flight

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alexander D. Kolesnik, *Series representations for the characteristic function of the multidimensional Markov random flight* (`arXiv:2311.08102v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Series representations for the characteristic function of the multidimensional Markov random flight*
- **Author(s)**: Alexander D. Kolesnik
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.08102 (`arXiv:2311.08102v1`, submitted 2023-11-14); DOI: https://doi.org/10.1007/s10955-024-03290-z; *Journal of Statistical Physics*, 2024, vol. 191, no. 6, Paper No. 76, 23 pp.
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, theorems, and remarks in `main.tex` (`arXiv:2311.08102v1`) are proved in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external `megatheorem` axioms and no unproved conjecture assumptions:

1. **Markov Random Flight Construction, Distribution & Hypergeometric Laplace Transform (Section 2)**:
   - Explicit construction of the symmetric $m$-dimensional Markov random flight $\mathbf{X}(t)$ (`markovRandomFlight`) on the product sample space of i.i.d. rate-$\lambda$ exponential interarrivals and i.i.d. uniform unit-sphere directions (`markovFlightSampleMeasure`), with Poisson switching counts $N(t) \sim \mathrm{Poisson}(\lambda t)$ (`hasLaw_markovFlightPoissonCount_poissonMeasure`), continuous broken-line trajectories (`continuous_markovRandomFlight`) differentiable almost everywhere with constant speed $c$ (`ae_differentiableAt_and_norm_deriv_markovRandomFlight`), and confinement to the closed ball $\mathbf{B}_{ct}^m$ (`markovRandomFlightLaw_closedBall`).
   - Full Lebesgue decomposition of the law `markovRandomFlightLaw` into its singular component concentrated on the boundary sphere $S_{ct}^m$ with probability $e^{-\lambda t}$ and explicit $(m-1)$-dimensional Hausdorff surface density $\frac{e^{-\lambda t}\,\Gamma(m/2)}{2\pi^{m/2}(ct)^{m-1}}$ (`markovRandomFlightLaw_sphere`, `markovFlightSingularPart_eq_gamma_smul_hausdorff`), and its Lebesgue-absolutely-continuous interior component on $\mathrm{int}\,\mathbf{B}_{ct}^m$ with probability $1 - e^{-\lambda t}$ and strictly positive Radon–Nikodym density (`markovRandomFlightLaw_ball`, `exists_pos_density_markovFlightAbsContPart`, `singularPart_markovRandomFlightLaw`, `withDensity_rnDeriv_markovRandomFlightLaw`).
   - Renewal Volterra integral equation, complex right-half-plane holomorphy ($\mathrm{Re}\,s > 0$), and the Gauss hypergeometric Fourier–Laplace transform formulas (Eqs. (eq01) and (eq001): `differentiableOn_integral_cexp_neg_mul_markovFlightCharFun`, `integral_exp_neg_mul_markovFlightCharFun`), together with **Lemma 1** odd-power hypergeometric series expansions on $|d z^2| < 1$ (`hasSum_hypergeomOddCoeff_mul_pow`, `hasSum_hypergeomShiftedCoeff_mul_pow`).
2. **Bessel-Function Series Representation (Section 3, Theorem 1, Remarks 1–2)**:
   - **Theorem 1** (`hasSum_markovFlightCharFun_bessel`, `markovFlightCharFun_eq_tsum_bessel`): convergent series representation of $H(\boldsymbol{\alpha}, t)$ in terms of Bessel functions $J_{(n-1)/2}(ct\|\boldsymbol{\alpha}\|)$ for $m \ge 3$, $c > 0$, $\lambda > 0$, $t > 0$, and $\boldsymbol{\alpha} \ne \mathbf{0}$ (guarding the denominator $2c\|\boldsymbol{\alpha}\|$ in $(t / (2c\|\boldsymbol{\alpha}\|))^{(n-1)/2}$), proved via double-factorial reduction of the hypergeometric coefficients, complex right-half-plane uniform convergence (`tendstoUniformlyOn_besselSeriesCoeff_div_cpow`), termwise Bessel Laplace transforms, and Lerch's real Laplace uniqueness theorem (`eqOn_Ici_of_integral_exp_neg_mul_eq`).
   - **Remark 1** (`markovFlightCharFun_eq_five_term_bessel_add_tail`, `abs_besselSeriesTail_le`): explicit five-term Bessel and trigonometric expansion with quantitative factorial remainder bound.
   - **Remark 2** (`besselSeriesCoeff_eq_neg_one_pow_mul_det`, `det_quotientHessenbergMatrix_besselBaseCoeff_two`–`five`): $n \times n$ Toeplitz–Hessenberg determinantal formula for $\zeta_n(\boldsymbol{\alpha})$ and explicit evaluations for $n = 2, 3, 4, 5$.
3. **Time-Variable Power Series Representation (Section 4, Theorem 2, Remarks 3–6)**:
   - **Theorem 2** (`hasSum_markovFlightCharFun_timeSeries`, `markovFlightCharFun_eq_tsum_timeSeries`): globally convergent power series $H(\boldsymbol{\alpha}, t) = e^{-\lambda t} \sum_{n=0}^\infty \frac{\gamma_{n+1}(\boldsymbol{\alpha})}{n!} t^n$ proved for all $m \ge 2$, $c \in \mathbb{R}$, $\lambda > 0$, $\boldsymbol{\alpha} \in \mathbb{R}^m$, and $t \ge 0$ via Pfaff's hypergeometric transformation (`inv_sqrt_sq_add_sq_mul_ordinaryHypergeometric_eq`) and Laplace uniqueness.
   - **Remarks 3–6**: five-term small-time expansion and $o(t^4)$ asymptotic (`markovFlightCharFun_five_term_expansion`, `markovFlightCharFun_five_term_isLittleO`), Toeplitz–Hessenberg determinant representation of $\gamma_n$ (`timeSeriesCoeff_eq_neg_one_pow_mul_det`), exact polynomial degree $\lfloor (n-1)/2 \rfloor$ in $\|\boldsymbol{\alpha}\|^2$ and $2\lfloor (n-1)/2 \rfloor$ in $\|\boldsymbol{\alpha}\|$ (`degree_timeSeriesPoly`, `degree_comp_X_sq_timeSeriesPoly`), and even/odd split recurrences (`timeSeriesCoeff_two_mul`, `timeSeriesCoeff_two_mul_add_one`).
4. **Mixed Moments in Three Dimensions (Section 5, Theorem 3, Remark 7)**:
   - Multi-index mixed-moment integrability and characteristic-function differentiation identity $\mu_{\mathbf{q}}(t) = (-i)^{|\mathbf{q}|} \partial^{\mathbf{q}} H(\mathbf{0}, t)$ (`ofReal_markovFlightMixedMoment_eq`), norm-power partial derivative identity $\frac{\partial^{2m}}{\partial\alpha_1^2 \cdots \partial\alpha_m^2} (\sum_{i=1}^m \alpha_i^2)^n \big|_{\mathbf{0}} = (2m)!!\,\delta_{n,m}$ (`iteratedPartialDeriv_two_sum_sq_pow`), and odd-order radial derivative vanishing.
   - **Theorem 3** (`markovFlightMixedMoment_three_first`, `markovFlightMixedMoment_three_second_isLittleO`, `exp_mul_markovFlightMixedMoment_three_second_isLittleO`): exact vanishing $\mu_{(1,1,1)}(t) = 0$ for all $t \ge 0$ and the small-time asymptotic relation $\mu_{(2,2,2)}(t) = e^{-\lambda t} \left[\frac{1}{105}(ct)^6 + \lambda \frac{44}{11025} c^6 t^7\right] + o(t^7)$ as $t \to 0^+$.
   - **Remark 7** (`abs_secondMixedMomentApprox_remark7_lt`, `abs_markovFlightMixedMoment_three_second_remark7_le`, `intended_domain_markovFlight_mixedMoments_fin3`): eight-decimal verification of the leading approximation `0.00183921` and explicit global remainder bound at $(c, \lambda, t) = (3, 5, 0.3)$.

## Module Map

- [`Papers/arxiv_2311_08102/`](Papers/arxiv_2311_08102/): Root umbrella importing all modules of `Papers.arxiv_2311_08102`.
- [`HypergeometricRecurrence.lean`](Papers/arxiv_2311_08102/HypergeometricRecurrence.lean): Section 2 Lemma 1 odd-power hypergeometric expansions, quotient recurrence, parity split, and analytic quotient theorem.
- [`RecurrencePolynomials.lean`](Papers/arxiv_2311_08102/RecurrencePolynomials.lean): Toeplitz–Hessenberg determinant formula (Remarks 2 & 4) and polynomial degree/majorants (Remark 5).
- [`LaplaceKernel.lean`](Papers/arxiv_2311_08102/LaplaceKernel.lean): Damped spherical Fourier kernel, right-half-plane holomorphy, Volterra Laplace resolvent, and Pfaff's transformation.
- [`BesselLaplace.lean`](Papers/arxiv_2311_08102/BesselLaplace.lean): Bessel Laplace modes, closed forms for $n = 1..5$, factorial bounds, Laplace transforms, and Lerch uniqueness.
- [`MarkovFlightProcess.lean`](Papers/arxiv_2311_08102/MarkovFlightProcess.lean): Section 2 canonical probability space, Poisson count, sample-path regularity, Volterra equation, and hypergeometric Laplace transform.
- [`MarkovFlightSingularPart.lean`](Papers/arxiv_2311_08102/MarkovFlightSingularPart.lean): Section 2 ball confinement, sphere/ball probabilities, and singular Hausdorff surface component.
- [`MarkovFlightDistribution.lean`](Papers/arxiv_2311_08102/MarkovFlightDistribution.lean): Section 2 interior absolutely continuous component, positive Radon–Nikodym density, and Lebesgue decomposition.
- [`BesselSeries.lean`](Papers/arxiv_2311_08102/BesselSeries.lean): Section 3 Theorem 1 Bessel-function series representation and Remarks 1–2.
- [`TimePowerSeries.lean`](Papers/arxiv_2311_08102/TimePowerSeries.lean): Section 4 Theorem 2 time-variable power series representation and Remarks 3–6.
- [`MultiIndexMoments.lean`](Papers/arxiv_2311_08102/MultiIndexMoments.lean): Section 5 multi-index partial derivatives, characteristic-function moment formula, and radial norm-power identities.
- [`MixedMoments.lean`](Papers/arxiv_2311_08102/MixedMoments.lean): Section 5 Theorem 3 three-dimensional mixed moments, Remark 7 numerical bounds, and intended-domain verification.

## Formalization Notes

None.

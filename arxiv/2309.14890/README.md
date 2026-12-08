# New Revival Phenomena for Bidirectional Dispersive Hyperbolic Equations

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:
**George Farmakis, Jing Kang, Peter J. Olver, Changzheng Qu, and Zihan Yin**,
*New Revival Phenomena for Bidirectional Dispersive Hyperbolic Equations*,
`arXiv:2309.14890v2` ([https://arxiv.org/abs/2309.14890](https://arxiv.org/abs/2309.14890)),
*Journal of Nonlinear Science* **35**, 43 (2025),
DOI: [`10.1007/s00332-025-10136-9`](https://doi.org/10.1007/s00332-025-10136-9).

## Overview

This development formalizes the mathematical definitions, analytical estimates, rational-time revival representations, irrational-time regularity/fractalization results, classical zeta/beta series evaluations, and non-polynomial/nonlocal dispersion analyses of `arXiv:2309.14890` inside `namespace Papers.arxiv_2309_14890`, backed by a reusable Dirichlet–Jordan pointwise Fourier convergence theorem in `PaperLib`.

### Module Architecture

- **Reusable `PaperLib` module:**
  - `PaperLib.Analysis.Fourier.Summability.PeriodicDirichletJordan` — Uniform Dirichlet sine-integral and bounded-variation multiplier estimates, one-sided limits, and Dirichlet–Jordan pointwise Fourier convergence on `AddCircle T` and `ℝ`.
- **Paper modules (`Papers.arxiv_2309_14890`):**
  - [`Papers/arxiv_2309_14890/`](Papers/arxiv_2309_14890/) — Root export module importing all 14 paper modules.
  - [`Papers/arxiv-2309.14890/Defs.lean`](Papers/arxiv_2309_14890/Defs.lean) — Periodic Fourier coefficients, Dirichlet midpoint averages, symmetric Fourier partial sums, step initial data ($\sigma$, $\tilde{\sigma}$), subinterval indicator functions, integral polynomials, linear beam primitives, iterated antiderivatives, $Q_N$ kernels, and periodic convolutions.
  - [`Papers/arxiv-2309.14890/DirichletBounds.lean`](Papers/arxiv_2309_14890/DirichletBounds.lean) — Uniform Abel/Dirichlet partial-sum bounds on compact subintervals.
  - [`Papers/arxiv-2309.14890/PolynomialRevival.lean`](Papers/arxiv_2309_14890/PolynomialRevival.lean) — Unidirectional fundamental-solution revival at rational times $t^* = \pi p / q$ (Theorem 2.4).
  - [`Papers/arxiv-2309.14890/RevivalRepresentations.lean`](Papers/arxiv_2309_14890/RevivalRepresentations.lean) — Bidirectional cosine and sine revival representations (Lemma 3.2), spatial/temporal scaling remarks (Remark 2.5), and the $2q$-node witness for $P(k) = k^3$.
  - [`Papers/arxiv-2309.14890/StepSeries.lean`](Papers/arxiv_2309_14890/StepSeries.lean) — Step-function cosine and sine revival identities and uniform partial-sum bounds (Lemma 2.2).
  - [`Papers/arxiv-2309.14890/LinearBeam.lean`](Papers/arxiv_2309_14890/LinearBeam.lean) — Periodic Riemann problem for the linear beam equation $u_{tt} + u_{xxxx} = 0$ (Lemma 2.1, Theorem 2.6, and $C^1$ regularity).
  - [`Papers/arxiv-2309.14890/LinearBeamCases.lean`](Papers/arxiv_2309_14890/LinearBeamCases.lean) — Explicit beam solutions at $t^* = \pi(2k-1)/2$ and $t^* = \pi/3$, $\zeta(2) = \pi^2/6$, Remark 2.8, and unequal initial-data dichotomies.
  - [`Papers/arxiv-2309.14890/MonomialRevival.lean`](Papers/arxiv_2309_14890/MonomialRevival.lean) — Bidirectional monomial dispersion $u_{tt} + (-1)^N \partial_x^{2N} u = 0$ at rational times (Theorem 3.1).
  - [`Papers/arxiv-2309.14890/MonomialStepCorollary.lean`](Papers/arxiv_2309_14890/MonomialStepCorollary.lean) — Step-function initial-data corollary for monomial dispersion (Corollary 3.3).
  - [`Papers/arxiv-2309.14890/ZetaRecursions.lean`](Papers/arxiv_2309_14890/ZetaRecursions.lean) — Odd-harmonic zeta/beta recursions and explicit evaluations $\sigma(2) = \pi^2/8$, $\tau(3) = \pi^3/32$, $\sigma(4) = \pi^4/96$, and $\zeta(4) = \pi^4/90$.
  - [`Papers/arxiv-2309.14890/ConvolutionRevival.lean`](Papers/arxiv_2309_14890/ConvolutionRevival.lean) — Kernel $Q_N$ Fourier coefficients (Lemma 3.5), convolution representation (Lemma 3.7), general monomial revival (Theorem 3.8), and sharp $C^{N-1}(\mathbb{R})$ regularity.
  - [`Papers/arxiv-2309.14890/GeneralDispersion.lean`](Papers/arxiv_2309_14890/GeneralDispersion.lean) — General integral-polynomial dispersion approximations `(3.26)`–`(3.28)` and `fkoqy.tex:998, 1002`.
  - [`Papers/arxiv-2309.14890/NonPolynomialDispersion.lean`](Papers/arxiv_2309_14890/NonPolynomialDispersion.lean) — Asymptotically integral-polynomial dispersion `(3.29)` and linearized Boussinesq asymptotics and phase shift.
  - [`Papers/arxiv-2309.14890/FractionalDispersion.lean`](Papers/arxiv_2309_14890/FractionalDispersion.lean) — Non-integral dispersion exponents and the nonlocal three-halves equation $u_{tt} = \mathcal{H}[u_{xxx}]$.

## Source & Attribution

- **Title:** *New Revival Phenomena for Bidirectional Dispersive Hyperbolic Equations*
- **Authors:** George Farmakis, Jing Kang, Peter J. Olver, Changzheng Qu, Zihan Yin
- **Copyright:** Copyright © 2025 the author(s) (*Journal of Nonlinear Science* **35**, 43 (2025))
- **Source URL:** [https://arxiv.org/abs/2309.14890](https://arxiv.org/abs/2309.14890) (`arXiv:2309.14890`, DOI: [`10.1007/s00332-025-10136-9`](https://doi.org/10.1007/s00332-025-10136-9))
- **Source License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`, [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Formalization License:** `Apache-2.0` (see `formalization.yaml`; adapting the `CC BY 4.0` source paper)
- **Warranty Disclaimer:** The original work and this formalization are provided "as is" without warranties of any kind.
- **Adaptation Notice:** This repository contains an AI-authored Lean 4 formalization adapting the mathematical statements and proofs of the source paper into Lean 4. No endorsement by the original authors is implied.

## Formalization Notes

Every compiled claim in `fkoqy.tex` (`arXiv:2309.14890`) is formalized under standard Lean axioms. For minor typographical or algebraic discrepancies in the compiled source text, both a concrete counterexample to the literal printed formula and a sharp repaired theorem (together with all downstream results) are proved:

1. **Linear beam primitive coefficient (`fkoqy.tex:405-419`, Equation `(2.13)`):** On the $j$-th subinterval $[\pi j / q, \pi (j+1) / q]$ ($j \ge 1$), the printed linear coefficient $h_1$ reads $(\pi / q) \sum_{m=0}^{j-1} (b_m - m b_m)$ instead of $(\pi / q) ((\sum_{m=0}^{j-1} b_m) - j b_j)$. We prove concrete counterexamples to `beamHLiteral` (`beamHLiteral_ne_beamHIntegral_j1`, `beamHLiteral_ne_beamHIntegral_j2`) alongside the exact identity `beamHIntegral_eq_beamH` for the repaired primitive `beamH` and the complete proof of Theorem 2.6 (`thm_beam`, Equations `(2.14)`–`(2.15)`).
2. **Fundamental solution node count in Theorem 2.4 (`fkoqy.tex:306`):** At rational times $t^* = \pi p / q$, the fundamental solution is a linear combination of up to $2q$ periodically extended Dirac deltas at $\pi j / q$ ($0 \le j < 2q$) rather than $q$ nodes, witnessed by `unidirectionalRevivalCoeff_X_pow_three_ne_zero` ($P(k) = k^3$, $p = 1$, $q = 2$, $j = 3$) and proved over all $2q$ nodes in `thm_olv1` and `thm_olv1_of_continuousAt`.
3. **Spatial-shift commutation with iterated antiderivatives in Theorem 3.1 (`fkoqy.tex:702-712`, Equations `(3.8)`–`(3.9)`):** Commuting $\partial_x^{-N}$ past spatial shifts $x \mapsto x - \pi j / q$ produces a degree-$(N-1)$ Taylor polynomial correction evaluated at $-s = -\pi j / q$. We prove the concrete counterexample `thm_ge_eq_counterexample` on $[3\pi/2, 2\pi)$ and the exact repaired identity `thm_ge_eq_repaired`.
4. **Odd-harmonic zeta and beta recursions (`fkoqy.tex:829, 831`, unnumbered displays):** In the general even and odd recursions for $\sigma(N)$ and $\tau(N)$, the lower summation index is printed as $k = 0$ rather than $k = 1$ (which at $k = 0$ evaluates $\sigma(0) = \sum_{n=0}^\infty 1$ and $\tau(1) = \sum_{n=0}^\infty (-1)^n (2n+1)^{-1} = \pi / 4$). We prove disproofs of the printed $k = 0$ index (`not_summable_oddZetaSigma_zero`, `oddZetaSigma_printed_k0_ne_at_two`, `hasOneSidedSum_oddBetaTau_one`, `oddBetaTau_printed_k0_ne_at_three`) and the sharp $k = 1$ recursions (`oddZetaSigma_repaired_recursion`, `oddBetaTau_repaired_recursion`).
5. **Explicit $\sigma(4)$ evaluation (`fkoqy.tex:861`, unnumbered display):** The printed factor $4\pi^2 / 3!$ is disproved in `oddZetaSigma_four_printed_coeff_ne` (the exact coefficient is $(4/\pi)(2\pi)^3 / 3! = 16\pi^2 / 3$), while the exact values $\sigma(4) = \pi^4 / 96$ and $\zeta(4) = \pi^4 / 90$ are proved in `oddZetaSigma_four_eq`, `hasSum_oddZetaSigma_four`, and `hasSum_one_div_pow_four`.
6. **Convolution Lemma 3.5 factorial denominator (`fkoqy.tex:905, 910`, Equation `(3.21)`):** Integrating $y^{N+1} e^{-i k y}\,dy$ by parts yields factorial denominator $(N - \ell + 2)!$ (`(M - l + 1)!` in `integral_pow_mul_cexp_neg_two_pi`) rather than $(N - \ell)!$. We prove both the concrete counterexample `integral_pow_mul_cexp_printed_factorial_ne` at $N = 1, k = 1$ and the exact Fourier-coefficient identity `periodicFourierCoeff_polyQ`.
7. **Regularity of the convolution revival profile (`fkoqy.tex:879, 975`, Theorem 3.8):** For general bounded-variation initial velocity $g$ and $N \ge 2$, `convProfile` and `convMonomialII` belong sharply to $C^{N-1}(\mathbb{R})$ (`contDiff_convProfile`, `contDiff_convMonomialII`) rather than $C^N(\mathbb{R})$, refuted at $N = 2$, $g = \sigma$, $t = \pi / 2$ by `not_contDiff_two_convProfile_stepDatum` and `not_contDiff_two_convMonomialII_stepDatum`.
8. **General polynomial dispersion revival representation (`fkoqy.tex:998, 1002, 1006`, unnumbered displays and prose):**
   - In the unnumbered rational-time display at `fkoqy.tex:998`, commuting $\partial_x^{-N}$ past spatial shifts $x \mapsto x - \pi j / q$ omits the Taylor boundary polynomial corrections and omits the $1/c_N$ factor on the first term (`fkoqy_998_counterexample`), while the unnumbered display at `fkoqy.tex:1002` omits $i^j$ in $\bar{C}_j$ (`fkoqy_1002_counterexample`). Both are repaired in `polyLeadII_rational_eq_repaired`.
   - In `fkoqy.tex:1006`, $u(t_k^0, \cdot) \in C^{N-1}$ fails for the integral polynomial $P(k) = k^2 + 1$ ($N = 2$) with step initial data $f = g = \sigma$ at every $t_k^0 = (2k - 1)\pi / 2$, since $\cos(((2n+1)^2 + 1) t_k^0) = -1 \neq 0$ preserves jump discontinuities (`stepDatum_integralPoly_not_contDiff_one`).
9. **Non-polynomial dispersion intermediate denominator and linearized Boussinesq asymptotics (`fkoqy.tex:1030, 1042-1047`, Equation `(3.30)`):**
   - The unnumbered display at `fkoqy.tex:1030` prints $\varphi(k)$ instead of $\sqrt{\varphi(k)}$ in the denominator of $\mathrm{II}^{(1)}$ (`fkoqy_1030_intermediate_denom_note`, `nonPoly_II_part1_norm_le`).
   - For linearized Boussinesq $\omega(k) = k \sqrt{\frac{1}{3} k^2 + 1}$ ($k > 0$), $k \sqrt{\frac{1}{3} k^2 + 1} = \frac{1}{\sqrt{3}} k^2 + \frac{\sqrt{3}}{2} + O(k^{-2})$, so the remainder against $\frac{1}{\sqrt{3}} k^2$ converges to $\frac{\sqrt{3}}{2} \neq 0$ rather than $O(k^{-1})$ (`boussinesq_two_term_asymptotics`, `boussinesq_sub_leading_tendsto`, `boussinesq_not_isBigO_inv`). Comparing `boussinesqAbsFreq` against the phase-shifted quadratic $P_{\mathrm{bs}}(k) = \frac{1}{\sqrt{3}} k^2 + \frac{\sqrt{3}}{2}$ yields uniform $O((1 + |t|) \sum_{k \neq 0} k^{-2})$ cosine bounds and $O((1 + |t|) \sum_{k \neq 0} k^{-4})$ velocity bounds (`boussinesq_cos_phase_shift`, `boussinesq_case1_approximation`).
10. **Non-integral dispersion exponent comparison (`fkoqy.tex:1086`, unnumbered display):** In the unnumbered comparison display at `fkoqy.tex:1086`, $|k|^{\lfloor \alpha \rfloor + 1} - |k|^\alpha \lesssim |k|^{\alpha'} \ln |k|$ fails for every $\alpha' < \lfloor \alpha \rfloor + 1$ (`fkoqy_1086_counterexample`). We prove the direct unconditional uniform estimate `nonInt_II_diff_norm_le` ($\|\mathrm{II}_\omega(t, x) - \mathrm{II}_{\mathrm{model},\alpha}(t, x)\| \le C \sum_{k \neq 0} |k|^{-3}$) for all $\alpha \ge 2$ and every bounded-variation $g$.

## Paper Correspondence Table

| Source Item | Location (`fkoqy.tex`) | Lean Declaration(s) (`Papers.arxiv_2309_14890.*`) |
|---|---|---|
| Periodic Fourier setup & step data `(2.2)` | `234-251` | `periodicFourierCoeff`, `periodicMean`, `dirichletMidpoint`, `symmFourierPartialSum`, `HasSymmFourierSum`, `HasOneSidedSum`, `stepDatum`, `unitStepDatum`, `boxFun` (`Defs`) |
| Lemma 2.1 (`(2.3)`) | `254-259`, `341-365` | `beamTermI`, `beamTermII`, `beamII`, `beamPartialSum`, `beamDtPartialSum`, `summable_beamTermII`, `beamPartialSum_pde_periodic`, `lemma_beam_solut_initial` (`LinearBeam`) |
| Lemma 2.2 (`(2.5)`–`(2.7)`) | `265-289`, `317-365` | `stepCosCoeff`, `stepSinEvenCoeff`, `stepSinOddCoeff`, `beam_le1_cos`, `beam_le1_sin_even`, `beam_le1_sin_odd`, `exists_bound_partialSum_stepCos`, `exists_bound_partialSum_stepSinEven`, `exists_bound_partialSum_stepSinOdd` (`StepSeries`), `DirichletBounds` |
| Definition 2.3 | `293-295` | `IsIntegralPolynomial` (`Defs`) |
| Theorem 2.4 | `297-315` | `idftCoeff`, `expMultiplier`, `cosMultiplier`, `sinMultiplier`, `unidirectionalRevivalCoeff`, `fundamentalSolution_eq_dirichletComb`, `tendsto_fundamentalSolution_pairing`, `thm_olv1`, `thm_olv1_of_continuousAt` (`PolynomialRevival`) |
| Equations `(2.10)`–`(2.13)` | `373-419` | `beamFIntegral`, `beamHIntegral`, `beamH`, `beamHLiteral`, `beamSlopeC` (`Defs`), `beamTermI_pi_mul_odd_div_two`, `beamFIntegral_eq_branch`, `beamHIntegral_eq_branch`, `beamHIntegral_eq_beamH`, `beamHLiteral_ne_beamHIntegral_j1`, `beamHLiteral_ne_beamHIntegral_j2` (`LinearBeam`) |
| Theorem 2.6 (`(2.14)`–`(2.15)`) | `421-435` | `beamTermII_eq_double_integral`, `beamII_eq_sub_beamHIntegral_add_slope`, `thm_beam`, `contDiff_one_beamII`, `contDiff_one_beamHIntegral_on`, `contDiffOn_one_beamH` (`LinearBeam`) |
| Beam Case 1 (`t^* = \pi(2k-1)/2`, `(2.16)`–`(2.21)`) | `436-475` | `stepSinEvenCoeff_case_one`, `beamH_case_one`, `beamII_at_two_pi`, `beamSlopeC_case_one`, `hasSum_one_div_odd_sq`, `beam_case_one_eq`, `contDiffOn_one_beam_case_one`, `hasSum_inv_sq_eq_pi_sq_div_six`, `riemannZeta_two_eq_pi_sq_div_six` (`LinearBeamCases`) |
| Beam Case 2 (`t^* = \pi/3`, `(2.22)`–`(2.23)`) | `481-510` | `stepCosCoeff_pi_div_three`, `stepSinEvenCoeff_pi_div_three`, `beamSlopeC_pi_div_three`, `beam_case_two_eq` (`LinearBeamCases`) |
| Remark 2.7 | `512-515` | Discussion of Riemann's non-differentiable function in `(2.22)` (`beamSlopeC_pi_div_three`) |
| Remark 2.8 | `554-634` | `remark_beam_even_q_adjacent`, `remark_beam_even_q_constant_on_halves` (`LinearBeamCases`); Figures 1–5 are numerical solution plots consistent with Theorem 2.6 and Cases 1–2 |
| Unequal initial data `(f, g)` | `636-645` | `beam_solution_vanishes_f_step_g_zero`, `beam_solution_f_zero_g_step_contDiff`, `beam_unequal_unitStep_step_rational`, `beam_unequal_unitStep_step_case_one` (`LinearBeamCases`) |
| Monomial dispersion & Theorem 3.1 | `652-714` | `iteratedAntideriv`, `realIteratedAntideriv`, `periodicBlockAntideriv` (`Defs`), `iteratedAntideriv_shift_sub`, `monomialII_rational_eq_repaired`, `thm_ge_eq_repaired`, `thm_ge_eq_counterexample` (`MonomialRevival`) |
| Lemma 3.2 (`(3.10)`–`(3.11)`) | `716-748` | `unidirectionalRevivalCoeff_X_pow_three_ne_zero`, `remark_rescaled_integral_polynomial`, `remark_rescaled_space_integral_polynomial`, `cosRevivalCoeff`, `sinRevivalCoeff`, `lemma_revival_representations_cos`, `lemma_revival_representations_sin`, `lemma_revival_representations` (`RevivalRepresentations`) |
| Corollary 3.3 (`(3.14)`–`(3.15)`) | `769-795` | `monomialStepD`, `summable_monomialStepD_term`, `monomialII_stepDatum_eq_real`, `monomialII_stepDatum_eq_box_antideriv`, `cor_sol_ge_eqN_ivs` (`MonomialStepCorollary`) |
| Zeta/beta recursions `(3.16)`–`(3.18)` & values | `799-865` | `monomialStepH`, `oddPowSinSum`, `gammaSum`, `oddZetaSigma`, `oddBetaTau`, `oddZetaSigma_repaired_recursion`, `oddBetaTau_repaired_recursion`, `oddZetaSigma_two_eq`, `oddBetaTau_three_eq`, `oddZetaSigma_four_eq`, `hasSum_one_div_pow_four`, and counterexamples (`ZetaRecursions`) |
| Definition 3.4 & Lemma 3.5 | `883-921` | `polyQ` (`Defs`), `integral_pow_mul_cexp_neg_two_pi`, `integral_pow_mul_cexp_printed_factorial_ne`, `periodicFourierCoeff_polyQ` (`ConvolutionRevival`) |
| Definition 3.6 & Lemma 3.7 | `923-965` | `periodicConv` (`Defs`), `convProfile`, `convMonomialII`, `lemma_II_representation`, `hasSymmFourierSum_convMonomialII` (`ConvolutionRevival`) |
| Theorem 3.8 (`(3.25)`) | `967-990` | `thm_ge_eq_two`, `convMonomialII_rational_time`, `contDiff_convProfile`, `contDiff_convMonomialII`, `not_contDiff_two_convProfile_stepDatum`, `not_contDiff_two_convMonomialII_stepDatum` (`ConvolutionRevival`) |
| General polynomial dispersion `(3.26)`–`(3.28)` | `991-1008` | `polyII`, `polyLeadII`, `polyPartialC`, `polyLiteralPartialC`, `polyII_sub_polyLeadII_norm_le`, `polyLeadII_rational_eq_repaired`, `fkoqy_998_counterexample`, `fkoqy_1002_counterexample`, `stepDatum_integralPoly_not_contDiff_one` (`GeneralDispersion`) |
| Section 3.4 Case 1 `(3.29)` & Boussinesq (`(3.30)`) | `1009-1075` | `nonPolyCosDiffTerm`, `nonPoly_cos_diff_norm_le`, `nonPolyII`, `nonPolyMidII`, `nonPoly_II_part1_norm_le`, `fkoqy_1030_intermediate_denom_note`, `nonPoly_II_part2_norm_le`, `nonPoly_II_part3_norm_le`, `nonPoly_II_sub_polyLeadII_norm_le`, `boussinesqFreq`, `boussinesqAbsFreq`, `boussinesq_two_term_asymptotics`, `boussinesq_sub_leading_tendsto`, `boussinesq_not_isBigO_inv`, `boussinesq_cos_phase_shift`, `boussinesq_case1_approximation` (`NonPolynomialDispersion`); Figure 6 is a numerical solution plot |
| Section 3.4 Case 2 & Three-Halves Equation (`(3.31)`) | `1077-1133` | `nonIntModelII`, `summable_nonIntModelII_term`, `nonInt_II_diff_norm_le`, `fkoqy_1086_counterexample`, `threeHalvesDispersion`, `threeHalvesDispersion_sq`, `threeHalvesSymbol_mul_horizDeriv_cube`, `threeHalves_unitCircle_symbol`, `threeHalves_planeWave_relation` (`FractionalDispersion`); Figure 7 is a numerical solution plot |
| Section 4 Nonlinear Beam Simulations | `1134-1278` | Numerical RK4 + 512-point FFT experiments on $u_{tt} + u_{xxxx} + \mu u + \varepsilon |u|^2 u = 0$ (Figures 8–11 are numerical plots) |

# SNR-Adaptive Ranging Waveform Design Based on Ziv–Zakai Bound Optimization (`arXiv:2310.02963v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yifeng Xiong and Fan Liu, *"SNR-Adaptive Ranging Waveform Design Based on Ziv-Zakai Bound Optimization"* (`arXiv:2310.02963v1`, IEEE Signal Processing Letters, Early Access, 2023).

## Formalization Scope

All mathematical definitions, Propositions 1 and 2, Appendix A variational derivations, closed-form Euclidean projections, Boyle–Dykstra and outer projected-gradient algorithmic guarantees (Algorithm 1), analytical benchmarks, asymptotic Cramér–Rao ratio, monotonicity theorems (Remark 4), adaptive MSE strategy (Remark 3), and formalization notes counterexamples in `Papers.arxiv_2310_02963` (alongside the reusable library modules `PaperLib.Analysis.Fourier.DCTIV` and `PaperLib.Optimization.FirstOrder.Dykstra`) are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms. Remark 2 (`ZZB.tex:168–170`), which informally contrasts $O(KN\log N)$ FFT-accelerated DCT-IV iteration cost against $O(N^{3.5})$ interior-point solvers, and the empirical Monte Carlo simulation plots in Section IV (Figs. 2–4 at $N = 1000$, $B_{\mathrm{dis}} = 40$) represent informal computational complexity commentary and numerical simulation data rather than formal theorems.

## Module Overview

* **`Papers/arxiv_2310_02963/`**: Root module re-exporting all five paper modules.
* **`Papers/arxiv_2310_02963/Defs.lean`**:
  * Continuous-time autocorrelation `autocorr`, $L^2$ evenness and Cauchy–Schwarz peak bounds (`autocorr_zero_eq`, `autocorr_zero_nonneg`, `autocorr_neg_eq`, `autocorr_le_zero`), signal-to-noise ratio `signalSNR` (`signalSNR_eq_autocorr_zero`), and distance-rescaled normalized autocorrelation `normalizedAutocorr` (`normalizedAutocorr_autocorr_le_one`) (Section II, Eqs. (1)–(4)).
  * Mean-square bandwidth `meanSquareBandwidth`, root-mean-square bandwidth `rmsBandwidth` (`rmsBandwidth_sq`), range Cramér–Rao bound `rangingCRB`, and linear scaling `rangingCRB_scale_snr` in $\mathrm{SNR}^{-1}$ (Section II, Remark 1, Eq. (5)).
  * Scalar Ziv–Zakai bound kernel `zzbScalarKernel`, continuous ZZB objective functional `zzbFunctional`, and continuous bandlimited positive-semidefinite feasible set `continuousFeasibleSet` (Section II, Eq. (3); Section III, Eq. (6)).
  * Uniform grid discretization `samplePoint`, discretized ZZB objective `zzbDiscreteObj`, temporal feasible polyhedron `temporalFeasibleSet`, DCT-IV frequency feasible polyhedron `frequencyFeasibleSet`, and combined feasible polyhedron `discreteFeasibleSet` (Section III, Eqs. (7)–(8), (10), (12)).
* **`Papers/arxiv_2310_02963/VariationalConvexity.lean`**:
  * Upper incomplete Gamma identity `gaussianQ_sqrt_eq_upperIncompleteGamma`: $Q(\sqrt{u}) = \frac{1}{2\sqrt{\pi}}\Gamma(\frac{1}{2}, \frac{1}{2}u)$ for $u \ge 0$ (Appendix A, Eq. (16)).
  * Exact first and second derivatives `zzbScalarKernelDeriv` (`hasDerivAt_zzbScalarKernel`) and `zzbScalarKernelSecondDeriv` (`hasDerivAt_zzbScalarKernelDeriv`) of the scalar ZZB kernel on $(-\infty, 1)$ for $\mathrm{SNR}_{\mathrm{D}} > 0$, integral first and second variations `zzbFirstVariation` and `zzbSecondVariation` with Gâteaux derivatives along feasible-margin perturbations (`hasDerivAt_zzbFunctional_line`, `hasDerivAt_zzbFirstVariation_line`) and strict positivity (`zzbSecondVariation_pos`), and strict convexity `strictConvexOn_zzbScalarKernel_Iic` on $(-\infty, 1]$ (Appendix A, Eqs. (17)–(18)).
  * **Proposition 1 (`convexOn_zzbFunctional`, `strictConvexOn_zzbFunctional`)**: convexity and strict convexity of the variational ZZB objective functional (Section III, Proposition 1).
* **`Papers/arxiv_2310_02963/FeasibleACF.lean`**:
  * **Feasible-set convexity (`convex_continuousFeasibleSet`, `convexOn_zzbFunctional_continuousFeasibleSet`, `strictConvexOn_zzbFunctional_continuousFeasibleSet`)**: convexity of $\mathcal{F}_{\mathrm{c}}$ and Proposition 1 restricted to `continuousFeasibleSet`.
  * **Bandlimited squared-sinc feasibility (`sincSqACF`, `sincSqACF_mem_continuousFeasibleSet`, `nonempty_continuousFeasibleSet`)**: explicit construction via the Euclidean Fejér kernel (`Real.euclideanFejerKernel`) and joint non-vacuity witness `exists_feasible_zzb_variation_witness` satisfying every variational derivative and strict positivity hypothesis on genuine feasible autocorrelations.
  * **Formalization notes counterexamples (`errata_first_variation_factor_outside_integral_ne`, `errata_second_variation_printed_ne`)**: genuine feasible witnesses on `sincSqACF 1`, `sincSqACF (1 / 2) ∈ continuousFeasibleSet (1 / 2) 1` documenting the Appendix A Eqs. (17)–(18) display discrepancies (see `## Formalization Notes`).
* **`Papers/arxiv_2310_02963/DiscretizedOptimization.lean`**:
  * **Proposition 2 (`zzbDiscreteGrad`, `zzbDiscreteHessDiag`, `zzbDiscreteHessian`, `zzbDiscreteHessianCLM`, `zzbDiscreteHessian_of_ne`, `posSemidef_zzbDiscreteHessian`, `hasFDerivAt_zzbDiscreteObj`, `hasFDerivAt_zzbDiscreteGrad`, `fderiv_zzbDiscreteGrad_eq`, `convexOn_zzbDiscreteObj`)**: Fréchet gradient, diagonal $N \times N$ Hessian matrix and continuous linear operator with off-diagonal vanishing and positive semi-definiteness, second-order Fréchet differentiability, and convexity of the discretized ZZB objective (Section III, Proposition 2).
  * **Feasible polytope structure & global optimality (`convex_discreteFeasibleSet`, `isCompact_discreteFeasibleSet`, `exists_feasible_strict_tail_lt_one`, `exists_feasible_zzb_diff_witness`, `convexOn_zzbDiscreteObj_discreteFeasibleSet`, `strictConvexOn_zzbDiscreteObj_discreteFeasibleSet`, `exists_isMinOn_zzbDiscreteObj`, `eq_of_isMinOn_discreteFeasibleSet`, `isMinOn_discreteFeasibleSet_of_isLocalMinOn`)**: convexity, compactness, joint strict-tail non-vacuity, strict convexity on $\mathcal{S} = \mathcal{T} \cap \mathcal{F}$, existence/uniqueness of global minimizers, and local-to-global optimality.
  * **Closed-form Euclidean projections (`temporalProj_eq_metricProj`, `frequencyProj_eq_metricProj`)**: exact equivalence between the closed-form temporal clipping operator and DCT-IV spectral thresholding operator (Eq. (13)) and Hilbert-space metric projections onto $\mathcal{T}$ and $\mathcal{F}$.
  * **Dykstra's projection algorithm (`dykstraProjectionX`, `dykstraProjectionA_eq`, `dykstraProjectionP_succ`, `dykstraProjectionX_succ`, `dykstraProjectionQ_succ`, `tendsto_dykstraProjectionX`)**: alternating projection recurrences (Eqs. (11a)–(11b)) and strong Boyle–Dykstra convergence to $\mathcal{P}_{\mathcal{S}}(\mathbf{x})$.
  * **Projected-gradient method with Armijo line search (`zzbProjectedGradientStep`, `zzbArmijoCondition`, `zzbProjectedGradientStep_mem_feasible`, `inner_zzbDiscreteGrad_proj_sub_le`, `isMinOn_discreteFeasibleSet_of_proj_eq_self`, `exists_zzbArmijoCondition`, `zzbProjectedGradientStep_armijo_mem_and_lt`, `zzbAlgorithmStep`, `zzbAlgorithmIter`, `tendsto_zzbAlgorithmStep`)**: outer projected-gradient iteration (Eqs. (9a)–(9b)) and Algorithm 1, feasibility preservation, fixed-point global optimality, Armijo step-size existence with strict descent, and strong convergence of each inner-approximated step as $K \to \infty$.
* **`Papers/arxiv_2310_02963/BenchmarksAndAsymptotics.lean`**:
  * Discretized Sinc benchmark pulse `sincPulse` (Eq. (14)), unit zero-lag normalization (`sincPulse_zero_eq_one`), global upper bound (`sincPulse_le_one`), membership in $\mathcal{S}$ (`sincPulse_mem_discreteFeasibleSet`), and joint non-emptiness for all $N, B_{\mathrm{dis}} \ge 1$ including $(1000, 40)$ (`paper_numerical_setup_nonempty`).
  * CRB-optimal band-edge sinusoidal pulse `crbOptimalPulse`, unit Euclidean norm (`crbOptimalPulse_norm_sq`), frequency feasibility (`crbOptimalPulse_mem_frequencyFeasibleSet`), and temporal infeasibility for all $N \ge 2$ and $1 \le B_{\mathrm{dis}} \le N$ (`crbOptimalPulse_zero_lt_one`, `not_crbOptimalPulse_mem_temporalFeasibleSet`, `not_crbOptimalPulse_mem_temporalFeasibleSet_two`).
  * High-SNR asymptotic CRB ratio `uniformPSDSpectrum`, `meanSquareBandwidth_uniformPSDSpectrum`, `rmsBandwidth_uniformPSDSpectrum`, `uniformPSD_secondMoment_eq`, `uniform_symmetric_secondMoment_eq`, `highSNR_crb_ratio_eq_one_third`, `rangingCRB_tone_div_uniformPSD_eq_one_third`, and `rangingCRB_tone_div_uniformPSD_spectrum_eq_one_third` establishing the exact $1/3$ ratio, plus counterexamples `errata_rmsBandwidth_without_sqrt_ne` (`ZZB.tex:78`) and `errata_eq15_printed_factor_ne` (Section IV, Eq. (15); see `## Formalization Notes`).
  * ZZB objective monotonicity `zzbScalarKernel_mono_of_nonneg`, `zzbFunctional_mono_acf`, and `zzbDiscreteObj_mono_acf` with respect to the normalized autocorrelation (Section IV, Remark 4), and measure-theoretic SNR-adaptive waveform selection `estimatorMSE`, `adaptiveMinMSE`, `adaptiveWaveformSelect`, `estimatorMSE_adaptiveWaveformSelect_le`, `zzbDiscreteObj_le_estimatorMSE_adaptiveWaveformSelect`, and `exists_finiteProb_zzb_optimal_not_mse_optimal` (Section IV, Remark 3).

## Formalization Notes

The notes below record minor algebraic and typographical discrepancies identified during the formalization of Yifeng Xiong and Fan Liu, *"SNR-Adaptive Ranging Waveform Design Based on Ziv-Zakai Bound Optimization"* (`arXiv:2310.02963v1`, `ZZB.tex`). None of these discrepancies affects the main convexity theorems (Propositions 1 and 2), the projection formulas, or the optimization algorithm.

---

### 1. Root-Mean-Square Bandwidth Formula — Section II, Remark 1 (`ZZB.tex:78`)

* **Printed expression (`arXiv:2310.02963v1`, `ZZB.tex:78`, following Eq. (5))**:
  $$\beta = \int_{-\infty}^{\infty} f^2 |S(f)|^2\,{\rm d}f \Big/ \int_{-\infty}^{\infty} |S(f)|^2\,{\rm d}f.$$

* **Mathematical analysis**:
  Eq. (5) (`ZZB.tex:76`) writes $\mathbb{E}\{(d - \hat{d})^2\} \ge c^2 (8\pi^2 \beta^2 {\rm SNR})^{-1}$, and Section IV Eq. (15) (`ZZB.tex:227`) evaluates the Sinc-pulse bandwidth factor on a uniform power spectral density $|S(f)|^2 \propto B^{-1}$ over $[0, B]$ as $\int_0^B f^2 B^{-1}\,{\rm d}f = B^2/3$, which represents $\beta^2$ rather than $\beta$. Thus the printed expression at `ZZB.tex:78` omits the outer square root and defines the mean-square bandwidth $\beta^2$ rather than the root-mean-square (RMS) bandwidth $\beta = \sqrt{\beta^2}$.

* **Formalized definitions, theorems, and counterexample**:
  * `Papers.arxiv_2310_02963.meanSquareBandwidth`: formalizes the printed ratio $\beta^2$.
  * `Papers.arxiv_2310_02963.rmsBandwidth`: formalizes $\beta = \sqrt{\beta^2}$ (`meanSquareBandwidth_uniformPSDSpectrum`, `rmsBandwidth_uniformPSDSpectrum`, `rangingCRB_tone_div_uniformPSD_spectrum_eq_one_third`).
  * `Papers.arxiv_2310_02963.errata_rmsBandwidth_without_sqrt_ne`: proves at $B = 1$ for `uniformPSDSpectrum 1` that substituting `meanSquareBandwidth (uniformPSDSpectrum 1)` directly in place of $\beta$ in `rangingCRB` gives ratio $1 / 9 \ne 1 / 3$.

---

### 2. High-SNR CRB Ratio Formula — Section IV, Eq. (15) (`ZZB.tex:226–229`)

* **Printed expression (`arXiv:2310.02963v1`, `ZZB.tex:227`)**:
  $$\frac{1}{B}\Big(\int_0^B f^2 B^{-1}\,{\rm d}f\Big)^{-1} = \frac{1}{3}.$$

* **Mathematical analysis**:
  For a one-sided uniform power spectral density $|S(f)|^2 \propto B^{-1}$ supported on $[0, B]$ ($B > 0$), the spectral second moment is
  $$\beta_{\mathrm{sinc}}^2 = \int_0^B f^2 B^{-1}\,{\rm d}f = \frac{B^2}{3},$$
  whereas a single band-edge tone at frequency $B$ has $\beta_{\mathrm{tone}}^2 = B^2$. Since $\mathrm{CRB}(d) = c^2 (8\pi^2 \beta^2 \mathrm{SNR})^{-1}$ is inversely proportional to $\beta^2$, the ratio of the minimum (band-edge tone) CRB to the Sinc-pulse CRB is
  $$\frac{\mathrm{CRB}_{\mathrm{tone}}}{\mathrm{CRB}_{\mathrm{sinc}}} = \frac{\beta_{\mathrm{sinc}}^2}{\beta_{\mathrm{tone}}^2} = \frac{1}{B^2}\int_0^B f^2 B^{-1}\,{\rm d}f = \frac{1}{3}.$$
  With the printed outer factor $1/B$ and exponent $-1$ on the integral, the left-hand side instead evaluates to $(1/B)(B^2/3)^{-1} = 3 / B^3$, which agrees with $1/3$ only when $B = 3^{2/3}$.

* **Formalized theorems and counterexample**:
  * `Papers.arxiv_2310_02963.uniformPSD_secondMoment_eq`: proves $\int_0^B f^2 B^{-1}\,df = B^2 / 3$ for all $B > 0$.
  * `Papers.arxiv_2310_02963.highSNR_crb_ratio_eq_one_third` and `Papers.arxiv_2310_02963.rangingCRB_tone_div_uniformPSD_eq_one_third`: prove the exact $1/3$ CRB ratio for all $B > 0$.
  * `Papers.arxiv_2310_02963.errata_eq15_printed_factor_ne`: proves at $B = 2$ that $\frac{1}{2}\left(\int_0^2 f^2 \cdot 2^{-1}\,df\right)^{-1} = \frac{3}{8} \ne \frac{1}{3}$.

---

### 3. First and Second Variation Integrals — Appendix A, Eqs. (17)–(18) (`ZZB.tex:275, 279–280`)

* **Printed expressions (`arXiv:2310.02963v1`, `ZZB.tex:275` and `ZZB.tex:279–280`)**:
  $$\delta \zeta_{{\rm SNR}_{\rm D}} = \frac{x{\rm SNR}_{\rm D}}{8\sqrt{\pi}} \int_0^{\epsilon_{\max}} \frac{e^{-\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})}}{\sqrt{\frac{{\rm SNR}_{\rm D}}{2}(1-\widetilde{R})}}\cdot \delta \widetilde{R}\,{\rm d}x,$$
  $$\delta^2\zeta_{{\rm SNR}_{\rm D}} = \frac{x\sqrt{{\rm SNR}_{\rm D}}}{4\sqrt{2\pi}}\int_0^{\epsilon_{\max}} e^{-\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})} (\delta\widetilde{R})^2 \left(\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})^{\frac{1}{2}} +\frac{1}{2}(1-\widetilde{R})^{-\frac{3}{2}}\right) {\rm d}x.$$

* **Mathematical analysis**:
  1. **Integration variable $x$**: In both Eqs. (17) and (18), the dummy integration variable $x$ is written outside $\int_0^{\epsilon_{\max}} \cdots\,{\rm d}x$ rather than inside the integrand.
  2. **Scalar prefactor**: Using $Q(\sqrt{u}) = \frac{1}{2\sqrt{\pi}}\Gamma(\frac{1}{2}, \frac{1}{2}u)$ and $\frac{\partial}{\partial t}\Gamma(\frac{1}{2}, t) = -t^{-1/2}e^{-t}$ at $t = \frac{{\rm SNR}_{\rm D}}{4}(1 - \widetilde{R})$ with $\frac{\partial t}{\partial \widetilde{R}} = -\frac{{\rm SNR}_{\rm D}}{4}$, the first derivative of the scalar kernel $K(\widetilde{R}) = Q(\sqrt{\frac{1}{2}{\rm SNR}_{\rm D}(1 - \widetilde{R})})$ for $\widetilde{R} < 1$ is
     $$K'(\widetilde{R}) = \frac{1}{2\sqrt{\pi}}\left(\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})\right)^{-1/2} e^{-\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})} \cdot \frac{{\rm SNR}_{\rm D}}{4} = \frac{\sqrt{{\rm SNR}_{\rm D}}}{4\sqrt{\pi}} (1 - \widetilde{R})^{-1/2} e^{-\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})}.$$
     Notice that $\frac{{\rm SNR}_{\rm D}}{8\sqrt{\pi}} / \sqrt{\frac{{\rm SNR}_{\rm D}}{2}} = \frac{\sqrt{{\rm SNR}_{\rm D}}}{4\sqrt{2\pi}}$, which carries an extraneous factor of $1/\sqrt{2}$ relative to the exact prefactor $\frac{\sqrt{{\rm SNR}_{\rm D}}}{4\sqrt{\pi}}$ (stemming from $\sqrt{{\rm SNR}_{\rm D}/4} = \sqrt{{\rm SNR}_{\rm D}}/2$ rather than $\sqrt{{\rm SNR}_{\rm D}/2}$).
  3. **Exponent in the second derivative**: Differentiating $K'(\widetilde{R})$ once more with respect to $\widetilde{R}$ gives
     $$K''(\widetilde{R}) = \frac{\sqrt{{\rm SNR}_{\rm D}}}{4\sqrt{\pi}} e^{-\frac{{\rm SNR}_{\rm D}}{4}(1-\widetilde{R})} \left(\frac{{\rm SNR}_{\rm D}}{4}(1 - \widetilde{R})^{-1/2} + \frac{1}{2}(1 - \widetilde{R})^{-3/2}\right),$$
     where the first parenthesized term has exponent $-1/2$ rather than $+1/2$. Because $(1 - \widetilde{R})^{-1/2} > 0$ for $\widetilde{R} < 1$, the second derivative remains strictly positive and Proposition 1 holds without change.

* **Formalized theorems and counterexamples**:
  * `Papers.arxiv_2310_02963.zzbScalarKernelDeriv` and `Papers.arxiv_2310_02963.hasDerivAt_zzbScalarKernel`: establish the exact first derivative $K'(r)$.
  * `Papers.arxiv_2310_02963.zzbScalarKernelSecondDeriv` and `Papers.arxiv_2310_02963.hasDerivAt_zzbScalarKernelDeriv`: establish the exact second derivative $K''(r)$ and its strict positivity on $(-\infty, 1)$ for ${\rm SNR}_{\rm D} > 0$.
  * `Papers.arxiv_2310_02963.errata_first_variation_factor_outside_integral_ne` (`FeasibleACF.lean`): for ${\rm SNR}_{\rm D} = 2$, $\epsilon_{\max} = 1/2$, $B = 1$, genuine feasible autocorrelations $R_1 = \widetilde{R}_1$, $R_2 = \widetilde{R}_{1/2} \in \mathcal{F}_{\mathrm{c}}$, and admissible variation $\delta\widetilde{R} = R_2 - R_1$ (satisfying $R_1 < 1$ and $|\delta\widetilde{R}| \le M(1 - R_1)$ on $(0, 1/2]$ and the Gâteaux derivative identity), proves that the true first variation disagrees with the Eq. (17) display evaluated at $x = 1$ outside the integral, with some $x_0 \in (0, 1/2]$ for any outer factor in $(0, \epsilon_{\max}]$, and even with $x$ moved inside the integral while keeping the printed prefactor.
  * `Papers.arxiv_2310_02963.errata_second_variation_printed_ne` (`FeasibleACF.lean`): under the same genuine feasible witnesses $R_1, R_2 \in \mathcal{F}_{\mathrm{c}}$ and $\delta\widetilde{R} = R_2 - R_1$ (satisfying all standing feasibility, margin, and second Gâteaux derivative hypotheses), proves that the true second variation disagrees with the printed Eq. (18) display evaluated at $x = 1$ outside the integral, with some $x_0 \in (0, 1/2]$ when the outer factor lies in $(0, \epsilon_{\max}]$, and even with $x$ moved inside the integral while keeping the printed prefactor $\sqrt{{\rm SNR}_{\rm D}}/(4\sqrt{2\pi})$ and exponent $(1 - \widetilde{R})^{1/2}$.

## Source & Attribution

- **Title**: *SNR-Adaptive Ranging Waveform Design Based on Ziv-Zakai Bound Optimization*
- **Author(s)**: Yifeng Xiong, Fan Liu
- **Copyright**: Copyright © 2023 Yifeng Xiong, Fan Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02963 (`arXiv:2310.02963v1`); DOI: https://doi.org/10.1109/LSP.2023.3320893; IEEE Signal Processing Letters, Early Access, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

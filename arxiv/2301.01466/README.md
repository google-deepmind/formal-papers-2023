# Formalization of *A Probabilistic Perspective on Feller, Pollard and the Complete Monotonicity of the Mittag-Leffler Function* (`arXiv:2301.01466v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record formula discrepancies and omitted parameter conditions identified in `MittagLeffler.tex` (`arXiv:2301.01466v2`, Publication Date `2023-01-04`, CC BY 4.0) during formalization, together with their repaired formal statements and compiling counterexamples in `Papers/arxiv_2301_01466/`.

### 1. Omitted $\Gamma(\gamma)\,x^{\beta - 1}$ Factor in Eq. (49) (Theorem 3, Section 5)

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 5, Theorem 3, Eq. (49) (lines 1098–1105).
- **Source statement**:
  $$E_{\alpha, \beta}^\gamma(-\lambda x^\alpha) = \int_0^\infty w_{\alpha, \beta}^\gamma(x \mid t)\,t^{-1} e^{-\lambda t}\,dt = \int_0^\infty e^{-\lambda x^\alpha t}\,dP_{\alpha, \beta}^\gamma(t).$$
- **Note**: The first equality omits the prefactor $\Gamma(\gamma)\,x^{\beta - 1}$ on the left-hand side. In the proof immediately following (lines 1151–1162) and in the commutative diagram Eq. (53) (line 1196), the author correctly derives
  $$\Gamma(\gamma)\,x^{\beta - 1} E_{\alpha, \beta}^\gamma(-\lambda x^\alpha) = \int_0^\infty w_{\alpha, \beta}^\gamma(x \mid t)\,t^{-1} e^{-\lambda t}\,dt$$
  and divides by $\Gamma(\gamma)\,x^{\beta - 1}$ before substituting $u = x^{-\alpha} t$ to obtain the second equality $E_{\alpha, \beta}^\gamma(-\lambda x^\alpha) = \int_0^\infty e^{-\lambda x^\alpha u}\,dP_{\alpha, \beta}^\gamma(u)$.
- **Amended formalization & compiling counterexamples**:
  - Amended identities: `gamma_mul_rpow_mul_prabhakar_eq_integral_wThree`, `gamma_mul_rpow_mul_prabhakar_eq_integral_scale`, and `prabhakar_neg_mul_rpow_eq_laplace_pollardThreeDensity` in [`ThreeParamPollard.lean`](Papers/arxiv_2301_01466/ThreeParamPollard.lean).
  - Compiling counterexamples in [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean):
    - `erratum_eq_ML3par_counterexample_scale` ($\alpha = 1/2$, $\beta = 2$, $\gamma = 1$, $\lambda = 1$, $x = 2$, where the right-hand side equals $2 E_{1/2, 2}^1(-\sqrt{2}) \ne E_{1/2, 2}^1(-\sqrt{2})$).
    - `erratum_eq_ML3par_counterexample_gamma` ($\alpha = 1/2$, $\beta = 2$, $\gamma = 3$, $\lambda = 1$, $x = 1$, where the right-hand side equals $\Gamma(3) E_{1/2, 2}^3(-1) = 2 E_{1/2, 2}^3(-1) \ne E_{1/2, 2}^3(-1)$).

### 2. Omitted $1 / \Gamma(\gamma)$ Factor in the First Line of Eq. (50) (Theorem 3, Section 5)

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 5, Theorem 3, Eq. (50) (lines 1107–1110).
- **Source statement**:
  $$P_{\alpha, \beta}^\gamma(t) = \int_0^t w_{\alpha, \beta}^\gamma(1 \mid u)\,u^{-1}\,du \equiv \frac{1}{\Gamma(\gamma)} \int_0^t \{\rho_{\alpha, \beta}^\gamma \star f_\alpha(\cdot \mid u)\}(1)\,u^{\gamma - 1}\,du = \frac{1}{\Gamma(\gamma)} \int_0^t \{\rho_{\alpha, \beta}^\gamma \star f_\alpha\}(u^{-1/\alpha})\,u^{(\beta - 1)/\alpha - 1}\,du.$$
- **Note**: Because $w_{\alpha, \beta}^\gamma(1 \mid u) = u^\gamma \{\rho_{\alpha, \beta}^\gamma \star f_\alpha(\cdot \mid u)\}(1)$ (Proposition 3, Eq. (44)), the first integral lacks the factor $1 / \Gamma(\gamma)$ that is present in the second and third lines of Eq. (50) and in line 1165 of the proof.
- **Amended formalization & compiling counterexample**:
  - Amended identities: `pollardThreeCDF_eq_integral_wThree` and `pollardThreeCDF_eq_integral_causalConv` in [`ThreeParamPollard.lean`](Papers/arxiv_2301_01466/ThreeParamPollard.lean).
  - Compiling counterexample: `erratum_eq_PollardP3par_counterexample` ($\alpha = 1/2$, $\beta = 2$, $\gamma = 3$, $t = 1$, where the first integral equals $\Gamma(3) P_{1/2, 2}^3(1) = 2 P_{1/2, 2}^3(1) > P_{1/2, 2}^3(1)$) in [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean).

### 3. Integration-Variable Typo in Eq. (36) (Section 4.1)

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 4.1, Eq. (36) (line 902).
- **Source statement**: $P_\alpha(t) = \int_0^t w_\alpha(1 \mid t)\,u^{-1}\,du$.
- **Note**: The upper integration limit $t$ appears in place of the dummy integration variable $u$ in $w_\alpha(1 \mid u)$. Because $w_\alpha(1 \mid t) > 0$ is constant in $u$, the literal integral $\int_0^t w_\alpha(1 \mid t)\,u^{-1}\,du$ diverges to $+\infty$.
- **Amended formalization & compiling counterexamples**:
  - Amended identities: `pollardCDF_eq_integral_wOne`, `pollardCDF_eq_integral_causalConv_rhoOne`, and `pollardCDF_eq_integral_scale_causalConv_rhoOne` in [`Convolution.lean`](Papers/arxiv_2301_01466/Convolution.lean).
  - Compiling counterexamples in [`Convolution.lean`](Papers/arxiv_2301_01466/Convolution.lean): `erratum_eq_PollardP1par_not_integrableOn` and `erratum_eq_PollardP1par_lintegral_eq_top` (showing non-integrability and `∫⁻ = ⊤` at $\alpha = 1/2$, $t = 1$, independent of Bochner zero-totalization).

### 4. Divergence at $s = 0$ in Eq. (4) (Section 1.1)

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 1.1 (Definitions), Eq. (4) (lines 302–305).
- **Source statement**: $\int_0^\infty e^{-s x} E_\alpha(-\lambda x^\alpha)\,dx = s^{\alpha - 1} / (\lambda + s^\alpha)$ for $\mathrm{Re}(s) \ge 0$.
- **Note**: Because $0 < \alpha < 1$, the Laplace transform $s^{\alpha - 1} / (\lambda + s^\alpha)$ blows up as $s \to 0^+$ (and $E_\alpha(-\lambda x^\alpha) \sim (\lambda \Gamma(1 - \alpha))^{-1} x^{-\alpha}$ is not integrable on $(0, \infty)$), so the identity fails at $s = 0$ and holds strictly for $\mathrm{Re}(s) > 0$ (in particular $s > 0$ on $\mathbb{R}$).
- **Amended formalization & compiling counterexample**:
  - Repaired full-half-line Laplace identities on $s > 0$: `integral_exp_neg_mul_mittagLefflerOne_of_pos`, `integral_exp_neg_mul_rpow_mul_mittagLeffler_of_pos`, and `integral_exp_neg_mul_rpow_mul_prabhakar_of_pos` in [`ThreeParamPollard.lean`](Papers/arxiv_2301_01466/ThreeParamPollard.lean).
  - Compiling counterexample: `erratum_eq_LaplaceML_zero_not_integrableOn` (non-integrability of $x \mapsto e^{-(0 \cdot x)} E_{1/2}(-x^{1/2})$ on $(0, \infty)$) in [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean).

### 5. Omitted Parameter Bounds $\alpha \gamma \le \beta \le 1$ and $\beta < \alpha \gamma + 1$ in Section 6

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 6 (An Alternative Representation), Eqs. (55)–(57) (lines 1259–1286).
- **Source statement**: States the Laplace and Stieltjes representations and complete monotonicity of $x^{\beta - 1} E_{\alpha, \beta}^\gamma(-\lambda x^\alpha)$ without restricting $\beta \le 1$ or $\beta < \alpha \gamma + 1$.
- **Note**:
  - When $\beta > 1$, the derivative $(d/dx)\bigl(x^{\beta - 1} E_{\alpha, \beta}^\gamma(-\lambda x^\alpha)\bigr) = x^{\beta - 2} E_{\alpha, \beta - 1}^\gamma(-\lambda x^\alpha)$ is positive for small $x > 0$, so $x \mapsto x^{\beta - 1} E_{\alpha, \beta}^\gamma(-\lambda x^\alpha)$ is not completely monotone on $(0, \infty)$.
  - When $\beta \ge \alpha \gamma + 1$, the spectral density $r_{\alpha, \beta}^\gamma(u \mid \lambda)$ can be strictly negative and non-integrable near $u = 0^+$ (e.g., at $\alpha = 1/2$, $\beta = 2$, $\gamma = 1$, $\lambda = 1$, $r_{1/2, 2}^1(u \mid 1) = -\pi^{-1} u^{-3/2} / (1 + u) < 0$).
- **Amended formalization & compiling counterexamples**:
  - Amended theorems: `integral_inv_add_mul_spectralDensityR`, `rpow_mul_prabhakar_eq_laplace_spectralDensityR` ($0 < \beta < \alpha \gamma + 1$), and `isCompletelyMonotoneOnIoi_rpow_mul_prabhakar` ($\alpha \gamma \le \beta \le 1$) in [`AlternativeRep.lean`](Papers/arxiv_2301_01466/AlternativeRep.lean).
  - Compiling counterexamples in [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean): `erratum_rpow_mul_prabhakar_not_completelyMonotone_of_gt_one` and `erratum_spectralDensityR_neg_and_not_integrableOn_of_ge_add_one`.

### 6. Divergence of the Stieltjes Integral for $s_{\alpha, \beta}^\gamma(u \mid t)$ on $1 / 2 < \alpha < 1$ (Section 6)

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 6, Stieltjes integral display for $s_{\alpha, \beta}^\gamma(u \mid t)$ (lines 1306–1317).
- **Source statement**: $s^{\alpha \gamma - \beta} e^{-t s^\alpha} = \int_0^\infty (s + u)^{-1} s_{\alpha, \beta}^\gamma(u \mid t)\,du$, stated without restricting $\alpha \le 1 / 2$.
- **Note**: For $1 / 2 < \alpha < 1$, $\cos(\pi \alpha) < 0$, so $s_{\alpha, \beta}^\gamma(u \mid t) = \pi^{-1} u^{\alpha \gamma - \beta} \exp(-t u^\alpha \cos(\pi \alpha)) \sin(t u^\alpha \sin(\pi \alpha) - \pi(\alpha \gamma - \beta))$ grows exponentially as $u \to \infty$ and $(s + u)^{-1} s_{\alpha, \beta}^\gamma(u \mid t)$ is not Lebesgue integrable on $(0, \infty)$. (By contrast, the Laplace representation for $s_{\alpha, \beta}^\gamma(u \mid t)$ and the un-swapped hybrid integral in lines 1321–1328 **do** hold on the full range $0 < \alpha < 1$, because $e^{-x u}$ dominates $\exp(-t u^\alpha \cos(\pi \alpha))$ for every $x > 0$.)
- **Amended formalization & compiling counterexample**:
  - Repaired Stieltjes identity on its exact convergence regime $0 < \alpha \le 1 / 2$: `integral_inv_add_mul_spectralDensityS` in [`AlternativeRep.lean`](Papers/arxiv_2301_01466/AlternativeRep.lean).
  - Full-range $0 < \alpha < 1$ Laplace and hybrid derivation (via Fourier–Bromwich inversion and Hankel contour deformation): `causalConv_rhoThree_stableSubDensity_eq_laplace_spectralDensityS`, `hybrid_integral_spectralDensityS_eq_rpow_mul_prabhakar`, and `hybrid_integral_spectralDensityS_eq_spectralDensityR` in [`HybridSpectral.lean`](Papers/arxiv_2301_01466/HybridSpectral.lean).
  - Compiling counterexample: `erratum_eq_StieltjesSabg_not_integrableOn_of_gt_half` ($\alpha = 3 / 4$, $\beta = 1$, $\gamma = 1$, $t = 1$, $s = 1$) in [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean).

### 7. Signedness of $s_{\alpha, \beta}^\gamma(u \mid t)$ (Section 6)

- **Source location**: `MittagLeffler.tex` (`arXiv:2301.01466v2`), Section 6, lines 1299–1317.
- **Source statement**: Refers to $S_{\alpha, \beta}^\gamma(u \mid t)$ as a "distribution" with density $s_{\alpha, \beta}^\gamma(u \mid t) = \pi^{-1} \mathrm{Im}\{(u e^{-i\pi})^{\alpha \gamma - \beta} e^{-t (u e^{-i\pi})^\alpha}\}$.
- **Note**: Even for $0 < \alpha < 1 / 2$ and $\alpha \gamma < \beta < 1$, the factor $\sin(t u^\alpha \sin(\pi \alpha) - \pi(\alpha \gamma - \beta))$ oscillates infinitely often between $+1$ and $-1$ as $u \to \infty$, so $s_{\alpha, \beta}^\gamma(\cdot \mid t)$ is a signed spectral density rather than a nonnegative probability density.
- **Formalization & compiling counterexample**:
  - The formal theorems treat `spectralDensityS` directly as a real-valued (signed) density without asserting nonnegativity.
  - Compiling counterexample: `erratum_spectralDensityS_signed` (exhibiting $s_{1/3, 1/2}^1((\pi / \sin(\pi / 3))^3 \mid 1) < 0$) in [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean).

## Source & Attribution

- **Title**: *A Probabilistic Perspective on Feller, Pollard and the Complete Monotonicity of the Mittag-Leffler Function*
- **Author(s)**: Nomvelo Karabo Sibisi
- **Copyright**: Copyright © 2023 Nomvelo Karabo Sibisi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.01466 (`arXiv:2301.01466v2`, Publication Date `2023-01-04`; compiled LaTeX source `MittagLeffler.tex`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory provides a complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of all mathematical definitions, propositions, integral identities, limit theorems, and complete-monotonicity results in Nomvelo Karabo Sibisi's paper (`arXiv:2301.01466v2`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms.

All declarations live inside `namespace Papers.arxiv_2301_01466` and are stated directly on canonical shared carriers from `Mathlib`, `TauCeti`, and `PaperLib`:

- **Mittag-Leffler & Prabhakar functions**: `Real.mittagLefflerOne`, `Real.mittagLeffler`, and `Real.prabhakar` (`PaperLib.Analysis.SpecialFunctions.MittagLeffler`).
- **One-sided $\alpha$-stable subordinator & Gamma distribution**: `ProbabilityTheory.stableSubDensity` (`PaperLib.Probability.JumpDirichletHeatKernel.StableSubordinator`) and `ProbabilityTheory.gammaMeasure` (`Mathlib.Probability.Distributions.Gamma`).
- **Complete monotonicity, Bernstein functions, and Laplace representations**: `TauCeti.IsContinuousCompletelyMonotoneOnIoi`, `TauCeti.IsCompletelyMonotoneOnIoi`, `TauCeti.IsBernsteinFunction`, `TauCeti.RepresentsLaplace`, `TauCeti.RepresentsLaplaceOnIoi`, and `TauCeti.hausdorff_bernstein_widder_existsUnique` (`TauCeti.Analysis.CompletelyMonotone.*`).
- **Laplace uniqueness, Fourier inversion, and Cauchy--Goursat contour integration**: `eq_of_laplace_eq_of_continuousOn` (`PaperLib.Analysis.LaplaceTransform.LerchLaplaceUniqueness`), `MeasureTheory.Integrable.fourierInv_fourier_eq` (`Mathlib.Analysis.Fourier.Inversion`), and `Complex.integral_boundary_rect_eq_zero_of_continuousOn_of_differentiableOn` (`Mathlib.Analysis.Complex.CauchyIntegral`).

### Parameter Scope Notes

1. **Index range $0 < \alpha < 1$**: Throughout Sections 1.2–8, the continuous one-sided $\alpha$-stable density $f_\alpha(x \mid t)$ on $(0, \infty)$ requires $0 < \alpha < 1$. At $\alpha = 1$, $E_1(-x) = e^{-x}$ is represented by the Dirac mass at $1$ (`isContinuousCompletelyMonotoneOnIoi_mittagLefflerOne_neg` handles the full half-open interval $0 < \alpha \le 1$). At $\alpha = 0$, the power series `Real.mittagLefflerOne 0 (-x)` converges only for $|x| < 1$ (defaulting to $0$ outside the disc of convergence, whereas its analytic continuation $1 / (1 + x)$ is completely monotone on $[0, \infty)$).
2. **Stieltjes and hybrid spectral integral regimes (Section 6)**:
   - For $r_{\alpha, \beta}^\gamma(u \mid \lambda)$ (Section 6, Eqs. (55)–(56)), the Stieltjes and Laplace integral representations hold for $0 < \alpha < 1$, $\gamma > 0$, $0 < \beta < \alpha \gamma + 1$, and $\lambda > 0$, while nonnegativity of $r_{\alpha, \beta}^\gamma$ and complete monotonicity of $x \mapsto x^{\beta - 1} E_{\alpha, \beta}^\gamma(-\lambda x^\alpha)$ hold in the exact regime $\alpha \gamma \le \beta \le 1$.
   - For $s_{\alpha, \beta}^\gamma(u \mid t)$, the Laplace representation `causalConv_rhoThree_stableSubDensity_eq_laplace_spectralDensityS` and the hybrid Gamma-mixture integral identities `hybrid_integral_spectralDensityS_eq_rpow_mul_prabhakar` and `hybrid_integral_spectralDensityS_eq_spectralDensityR` hold across the **entire** range $0 < \alpha < 1$, $\gamma > 0$, $\alpha \gamma < \beta < \alpha \gamma + 1$, $\lambda > 0$, $x > 0$ (proved via Bromwich Fourier inversion and Hankel keyhole contour deformation in [`BromwichInversion.lean`](Papers/arxiv_2301_01466/BromwichInversion.lean) and [`HybridSpectral.lean`](Papers/arxiv_2301_01466/HybridSpectral.lean)).
   - The Stieltjes integral identity `integral_inv_add_mul_spectralDensityS` holds on its exact absolute-convergence regime $0 < \alpha \le 1 / 2$ (including the oscillatory boundary $\alpha = 1 / 2$), and diverges for $1 / 2 < \alpha < 1$ (`erratum_eq_StieltjesSabg_not_integrableOn_of_gt_half`).
3. **Statement discrepancies & boundary formalization notes**: Seven discrepancies and omitted parameter conditions in `MittagLeffler.tex` are amended in the formal theorems and accompanied by compiling counterexamples; see `## Formalization Notes`.

## Module Structure

- [`Papers/arxiv_2301_01466/`](Papers/arxiv_2301_01466/): Top-level umbrella exporting all twelve submodules.
- [`StablePollard.lean`](Papers/arxiv_2301_01466/StablePollard.lean): One-sided stable density/CDF (`stableDensity`, `stableCDF`), Pollard's one-parameter density/CDF (`pollardDensity`, `pollardCDF`, `pollardMeasure`), Feller's two-dimensional Laplace derivation (`mittagLefflerOne_eq_feller_integral`), scale mixtures (`stableMixtureCDF`, `stableGammaMixtureCDF`), exponential-prior identity (`stableExpMixtureCDF_eq_one_sub_mittagLefflerOne`), and complete monotonicity of $E_\alpha(-x)$ (`isContinuousCompletelyMonotoneOnIoi_mittagLefflerOne_neg`).
- [`Convolution.lean`](Papers/arxiv_2301_01466/Convolution.lean): Causal Laplace convolution (`causalConv`), the Laplace convolution theorem (`laplace_causalConv`), Riemann–Liouville kernels (`riemannLiouvilleKernel`, `rhoOne`, `rhoTwo`, `rhoThree`), weighted densities (`wOne`, `wTwo`, `wThree`), scaling propositions (Propositions 1–3), one-parameter Pollard convolution formulas (Eq. (36)), and non-integrability counterexamples for the integration-variable typo in Eq. (36).
- [`GammaMixture.lean`](Papers/arxiv_2301_01466/GammaMixture.lean): Gamma-mixed stable density (`stableGammaMixtureDensity`), CDF–density integral identity (`stableGammaMixtureCDF_eq_integral_density`), Laplace transform (`laplace_mul_stableGammaMixtureDensity`), and $\mu / n \to 0$ limit theorem (Theorem 1: `tendsto_mul_stableGammaMixtureDensity_eq_alpha_mul`, `tendsto_mul_stableGammaMixtureDensity_eq_alpha_mul_pollard`).
- [`ThreeParamMoments.lean`](Papers/arxiv_2301_01466/ThreeParamMoments.lean): Euler Beta-tail integral and Tonelli evaluation of negative moments of $\{\rho_{\alpha, \beta}^\gamma \star f_\alpha\}(u)$ (`integral_rpow_neg_mul_causalConv_rhoThree`).
- [`GenGammaMixture.lean`](Papers/arxiv_2301_01466/GenGammaMixture.lean): Three-parameter Gamma-mixture density (`genGammaMixtureDensity`), alternative integral forms (Eqs. (45)–(47)), Laplace transform (`laplace_genGammaMixtureDensity`), and $\mu / n \to 0$ limit (`tendsto_genGammaMixtureDensity`).
- [`ThreeParamPollard.lean`](Papers/arxiv_2301_01466/ThreeParamPollard.lean): Repaired Prabhakar integral representation (`gamma_mul_rpow_mul_prabhakar_eq_integral_wThree`), three-parameter Pollard density/CDF/measure (`pollardThreeDensity`, `pollardThreeCDF`, `pollardThreeMeasure`, `pollardThreeNNMeasure`) of total mass $\Gamma(\beta)^{-1}$, Laplace representation (`prabhakar_neg_mul_rpow_eq_laplace_pollardThreeDensity`), complete monotonicity of $E_{\alpha, \beta}^\gamma(-x)$ (`isContinuousCompletelyMonotoneOnIoi_prabhakar_neg`), and full-half-line Laplace transforms on $s > 0$ (`integral_exp_neg_mul_rpow_mul_prabhakar_of_pos`, `integral_exp_neg_mul_rpow_mul_mittagLeffler_of_pos`, `integral_exp_neg_mul_mittagLefflerOne_of_pos`).
- [`StieltjesKernel.lean`](Papers/arxiv_2301_01466/StieltjesKernel.lean) & [`AlternativeRep.lean`](Papers/arxiv_2301_01466/AlternativeRep.lean): Stieltjes spectral densities (`spectralDensityR`, `spectralDensityROne`, `spectralDensityS`), spectral measure (`spectralMeasureR`), Stieltjes and Laplace transform identities (Section 6, Eqs. (55)–(57) and `integral_inv_add_mul_spectralDensityS` on $0 < \alpha \le 1 / 2$), complete monotonicity of $x^{\beta - 1} E_{\alpha, \beta}^\gamma(-\lambda x^\alpha)$, and finite-measure representation at $\beta = 1$ (`representsLaplace_spectralMeasureR_beta_one`).
- [`BromwichInversion.lean`](Papers/arxiv_2301_01466/BromwichInversion.lean) & [`HybridSpectral.lean`](Papers/arxiv_2301_01466/HybridSpectral.lean): Fourier–Bromwich inversion along $\mathrm{Re} s = 1$ (`bromwich_integral_causalConv_rhoThree_one`) and Cauchy–Goursat Hankel contour deformation to the negative real branch cut proving `causalConv_rhoThree_stableSubDensity_eq_laplace_spectralDensityS`, `hybrid_integral_spectralDensityS_eq_rpow_mul_prabhakar`, and `hybrid_integral_spectralDensityS_eq_spectralDensityR` across the full index range $0 < \alpha < 1$.
- [`PolynomialTilting.lean`](Papers/arxiv_2301_01466/PolynomialTilting.lean): Polynomially tilted stable density (`tiltedStableDensity`), generalized Mittag-Leffler distribution $P_{\alpha, \theta}$ (`genPollardDensity`, `genPollardCDF`, `genPollardMeasure`, `genPollardNNMeasure`), tilted Laplace function $h_{\alpha, \theta}$ (`tiltedLaplaceFun`), complete monotonicity and Bernstein composition, and $\theta = 0$ reductions (`genPollardDensity_zero_eq_pollardDensity`, `genPollardCDF_zero_eq_pollardCDF`, `genPollardMeasure_zero_eq_pollardMeasure`, `tiltedLaplaceFun_zero_eq_mittagLefflerOne`).
- [`MainTheorem.lean`](Papers/arxiv_2301_01466/MainTheorem.lean): Two-parameter Pollard distribution and complete monotonicity of $E_{\alpha, \beta}(-x)$ (Theorem 2), $\beta = 1$ and $\gamma = \beta = 1$ specializations, Bernstein function composition (Theorem 4), unique existence of $Q_{\alpha, \beta}^\gamma(\cdot \mid \lambda)$ and $Q_{\alpha, 1}^\gamma = R_{\alpha, 1}^\gamma$, and compiling counterexamples for the documented formalization notes.

## Source Correspondence

| Paper Reference (`MittagLeffler.tex`) | Primary Lean Declaration(s) in `Papers.arxiv_2301_01466` |
|:--- |:--- |
| Sec. 1.1–1.2 (Eqs. (4), (6), (9)–(12)) | `pollardDensity`, `pollardCDF`, `pollardCDF_eq_one_sub_stableCDF`, `mittagLefflerOne_neg_eq_laplace_pollardDensity`, `mittagLefflerOne_neg_eq_integral_exp_neg_pollardCDF`, `alpha_mul_mittagLefflerOne_neg_rpow_eq_integral_inv_rpow`, `integral_exp_neg_mul_mittagLefflerOne_of_pos` |
| Sec. 1.3 (Eqs. (13)–(16)) | `laplace_one_sub_stableCDF_scale`, `feller_double_laplace_rhs`, `mittagLefflerOne_eq_feller_integral`, `integral_exp_neg_mul_mittagLefflerOne_of_pos` |
| Sec. 2 (Eqs. (17)–(24), (27)–(29)) | `stableDensity_scale`, `stableCDF_scale`, `stableMixtureCDF`, `stableGammaMixtureCDF`, `laplace_stableGammaMixtureCDF`, `stableExpMixtureCDF_eq_one_sub_mittagLefflerOne`, `isContinuousCompletelyMonotoneOnIoi_mittagLefflerOne_neg` |
| Sec. 3 (Theorem 1, Eqs. (30)–(33)) | `stableGammaMixtureDensity`, `stableGammaMixtureCDF_eq_integral_density`, `laplace_mul_stableGammaMixtureDensity`, `tendsto_laplace_mul_stableGammaMixtureDensity`, `tendsto_mul_stableGammaMixtureDensity`, `tendsto_mul_stableGammaMixtureDensity_eq_alpha_mul`, `tendsto_mul_stableGammaMixtureDensity_eq_alpha_mul_pollard` |
| Sec. 4.1 (Proposition 1, Eqs. (34)–(36)) | `causalConv`, `laplace_causalConv`, `rhoOne`, `wOne`, `mul_stableSubDensity_eq_causalConv`, `mul_stableSubDensity_eq_scale_causalConv`, `pollardCDF_eq_integral_wOne`, `pollardCDF_eq_integral_causalConv_rhoOne`, `pollardCDF_eq_integral_scale_causalConv_rhoOne` |
| Sec. 4.2 (Proposition 2, Theorem 2, Eqs. (38)–(41)) | `rhoTwo`, `wTwo`, `wTwo_eq_scale_causalConv`, `pollardTwoDensity`, `pollardTwoCDF`, `pollardTwoCDF_eq_integral_wTwo`, `pollardTwoCDF_eq_integral_causalConv`, `pollardTwoCDF_eq_integral_scale_causalConv`, `pollardTwoDensity_one_eq_pollardDensity`, `mittagLeffler_neg_mul_rpow_eq_laplace_pollardTwoDensity`, `isContinuousCompletelyMonotoneOnIoi_mittagLeffler_neg`, `integral_exp_neg_mul_rpow_mul_mittagLeffler_of_pos` |
| Sec. 5 (Proposition 3, Theorem 3, Eqs. (43)–(50), (53)) | `rhoThree`, `wThree`, `wThree_eq_scale_causalConv`, `integral_rpow_neg_mul_causalConv_rhoThree`, `genGammaMixtureDensity`, `mul_genGammaMixtureDensity_one_one_eq`, `laplace_genGammaMixtureDensity`, `tendsto_laplace_genGammaMixtureDensity`, `tendsto_genGammaMixtureDensity`, `gamma_mul_rpow_mul_prabhakar_eq_integral_wThree`, `pollardThreeDensity`, `pollardThreeCDF`, `pollardThreeDensity_one_one_eq_pollardDensity`, `prabhakar_neg_mul_rpow_eq_laplace_pollardThreeDensity`, `isContinuousCompletelyMonotoneOnIoi_prabhakar_neg`, `integral_exp_neg_mul_rpow_mul_prabhakar_of_pos` |
| Sec. 6 (Eqs. (55)–(57), $s_{\alpha,\beta}^\gamma$ Stieltjes/Laplace identities, hybrid derivation) | `spectralDensityR`, `spectralDensityROne`, `spectralDensityS`, `spectralMeasureR`, `integral_inv_add_mul_spectralDensityR`, `rpow_mul_prabhakar_eq_laplace_spectralDensityR`, `isCompletelyMonotoneOnIoi_rpow_mul_prabhakar`, `representsLaplace_spectralMeasureR_beta_one`, `integral_inv_add_mul_spectralDensityS`, `bromwich_integral_causalConv_rhoThree_one`, `causalConv_rhoThree_stableSubDensity_eq_laplace_spectralDensityS`, `hybrid_integral_spectralDensityS_eq_rpow_mul_prabhakar`, `hybrid_integral_spectralDensityS_eq_spectralDensityR` |
| Sec. 7 (Definition of Bernstein function, Proposition 4, Theorem 4, representing measure $Q_{\alpha,\beta}^\gamma$) | `isBernsteinFunction_mul_rpow`, `isContinuousCompletelyMonotoneOnIoi_prabhakar_neg_comp`, `isContinuousCompletelyMonotoneOnIoi_prabhakar_neg_mul_rpow`, `existsUnique_representsLaplace_prabhakar_neg_mul_rpow`, `measure_univ_of_representsLaplace_prabhakar`, `eq_spectralMeasureR_beta_one_of_representsLaplace` |
| Sec. 8 (Polynomially tilted stable density, generalized Mittag-Leffler distribution $P_{\alpha,\theta}$, items 1–3) | `tiltedStableDensity`, `integral_tiltedStableDensity_Ioi`, `genPollardDensity`, `genPollardCDF`, `genPollardMeasure`, `genPollardDensity_zero_eq_pollardDensity`, `genPollardDensity_eq_rpow_mul_pollard`, `tiltedLaplaceFun`, `mul_tiltedLaplaceFun_eq_integral_tiltedStableDensity`, `isContinuousCompletelyMonotoneOnIoi_tiltedLaplaceFun`, `tiltedLaplaceFun_zero_eq_mittagLefflerOne`, `isContinuousCompletelyMonotoneOnIoi_tiltedLaplaceFun_comp_bernstein`, `existsUnique_representsLaplace_tiltedLaplaceFun_mul_rpow` |

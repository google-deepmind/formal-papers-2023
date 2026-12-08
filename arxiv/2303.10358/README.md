# Neural Frailty Machine: Beyond proportional hazard assumption in neural survival regressions (`arXiv:2303.10358v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Neural Frailty Machine: Beyond proportional hazard assumption in neural survival regressions*
- **Author(s)**: Ruofan Wu, Jiawei Qiao, Mingzhe Wu, Wen Yu, Ming Zheng, Tengfei Liu, Tianyi Zhang, Weiqiang Wang
- **Copyright**: Copyright © 2023 Ruofan Wu, Jiawei Qiao, Mingzhe Wu, Wen Yu, Ming Zheng, Tengfei Liu, Tianyi Zhang, Weiqiang Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10358 (`arXiv:2303.10358v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of the statistical convergence theory for the **Neural Frailty Machine (NFM)** framework under right censoring (`arXiv:2303.10358v2`), covering both the Proportional Frailty (**PF**) and Fully Neural (**FN**) estimators together with all auxiliary bounds, metric-entropy estimates, frailty family verifications, and explicit counterexamples and sharp repairs documented under `## Formalization Notes` below.

## Scope

### Main Paper Modules (`Papers.arxiv_2303_10358`)

- [Papers/arxiv_2303_10358/](Papers/arxiv_2303_10358/) — top-level umbrella module exporting all paper modules.
- [Defs.lean](Papers/arxiv_2303_10358/Defs.lean) — covariate box `[-1, 1]^d` (`unitCovariateBox`), time interval `[0, τ]` (`timeInterval`), joint domain `jointBox`, right-censored dominating measure `censoredRefMeasure`, `CensoringKernel`, `FrailtyFamily`, `laplaceFrailtyTransform`, Condition 4.5 (`CondG`), concrete frailty families (`gammaFrailty`, `boxCoxFrailty`, `iggFrailty`), `CondG` verifications (Appendix A), observed log-likelihoods (`pfLogLik`, `fnLogLik`), conditional densities and probability measures (`pfCondMeasure`, `fnCondMeasure`), regularity conditions Condition 4.1 (`CondParamPF`) and Condition 4.2 (`CondParamFN`), and conditional Hellinger metrics (`pfHellingerDist`, `fnHellingerDist`).
- [LikelihoodBounds.lean](Papers/arxiv_2303_10358/LikelihoodBounds.lean) — Appendix B.2 Lemmas B.1–B.4 (`abs_pfLogLik_le`, `abs_fnLogLik_le`, `abs_pfLogLik_sub_le`, `abs_fnLogLik_sub_le`), the Step 1 KL-to-Hellinger expectation lower bounds (`pfHellingerDist_sq_le_integral_sub`, `fnHellingerDist_sq_le_integral_sub`), Step 2 second-moment/variance bounds (`integral_sq_sub_pfLogLik_le`, `integral_sq_sub_fnLogLik_le`), and Step 4 Cauchy–Schwarz bias bounds (`abs_integral_sub_pfLogLik_le`, `abs_integral_sub_fnLogLik_le`).
- [Counterexamples.lean](Papers/arxiv_2303_10358/Counterexamples.lean) — canonical-carrier counterexamples and repairs for the compiled source discrepancies documented under `## Formalization Notes`, including strict centered brackets (`not_exists_strict_centered_bracket_pfLogLik` vs. `exists_closed_centered_bracket_pfLogLik`), large-ε capacity lower bounds (`not_uniformBracketingNumber_le_div_eps_of_large`), FN domain omission (`exists_condParamFN_not_approx_by_timeOnly`), ReLU smoothness obstructions (`relu_mlp_not_memSobolevBall_two_timeInterval`, `relu_mlp_not_memSobolevBall_two_unitBox`), KL–Hellinger factor-2 failure (`exists_prob_klDiv_lt_two_mul_hellingerSq`), and `IGG(1/2)` vs. Gamma frailty distinctness (`iggFrailty_half_ne_gammaFrailty`).
- [MetricEntropy.lean](Papers/arxiv_2303_10358/MetricEntropy.lean) — repaired rectified-power neural sieve spaces `pfTimeSieve`, `pfCovSieve`, `fnSieve`, Conditions 4.3 & 4.4 (`CondSievePF`, `CondSieveFN`), open- and closed-ball covering/bracketing bridges (Lemmas B.7 & B.8), and sieve approximation rates (Lemma B.5: `exists_pfSieve_approx_rate`, Lemma B.6: `exists_fnSieve_approx_rate`).
- [SieveEntropy.lean](Papers/arxiv_2303_10358/SieveEntropy.lean) — Appendix B.2 model capacity bounds (Lemma B.9: `pf_uniformBracketingNumber_le_capacity`, Lemma B.10: `fn_uniformBracketingNumber_le_capacity`) and Step 3 logarithmic bracketing entropy bounds (`pf_log_uniformBracketingNumber_le`, `fn_log_uniformBracketingNumber_le`, and centered differences `*_sub_le`).
- [ConvergenceRates.lean](Papers/arxiv_2303_10358/ConvergenceRates.lean) — Main convergence theorems:
  - **Theorem 4.6**: `pfSieveMLE_isBigOInProbability` establishing $d_{\mathsf{PF}}(\widehat{\phi}_n, \phi_0) = O_{\mathbb{P}}(n^{-\beta / (2\beta + 2d)} \log^2(n + 2))$.
  - **Theorem 4.7**: `fnSieveMLE_isBigOInProbability` establishing $d_{\mathsf{FN}}(\widehat{\psi}_n, \psi_0) = O_{\mathbb{P}}(n^{-\beta / (2\beta + 2d + 2)} \log^2(n + 2))$.
  - **Non-vacuity witness**: `exists_nontrivial_pf_and_fn_sieve_witness`, exhibiting an unconditional joint-hypothesis model (`d = 2`, Gamma frailty, non-constant hazard functions, and nonempty PF/FN sieves for every `n ≥ 1`).

### Supporting General Modules (`PaperLib/`)

Reusable paper-independent results developed for this formalization live in:

- `PaperLib/Analysis/Sobolev/EuclidBoxSobolev.lean` — weak multi-index Sobolev balls `MemSobolevBall` on Euclidean boxes `euclidBox`.
- `PaperLib/Analysis/Sobolev/BoxL2Interpolation.lean` — multivariate $L^\infty$–$L^2$ Sobolev interpolation on Euclidean boxes.
- `PaperLib/NumericalAnalysis/NeuralNetwork/RectifiedPowerApprox.lean` — rectified-power `reluPow p` neural networks, sparse masked network classes, and Bartlett–Harvey–Liaw–Mehrabian pseudo-dimension covering bounds.
- `PaperLib/NumericalAnalysis/NeuralNetwork/RectifiedPowerSpline.lean` — cardinal B-spline and multivariate Taylor-polynomial realization via sparse rectified-power neural templates.
- `PaperLib/NumericalAnalysis/NeuralNetwork/RectifiedPowerSobolev.lean` — uniform and Sobolev-ball approximation rates for smooth functions on boxes by rectified-power networks.
- `PaperLib/Probability/EmpiricalProcess/SieveMLE.lean` — uniform/centered bracketing numbers, internal covering numbers, and the Shen–Wong logarithmic bracketing sieve extremum rate theorem (`isBigOInProbability_sieveMaximizer_of_log_bracketing`).

Empirical experiments (`Section 5` and `Appendix C–D`, synthetic/benchmark tables and plots) contain no mathematical claims and are outside the scope of the Lean 4 formalization.

## Formalization Notes

During formalization of the compiled source of `arXiv:2303.10358v2`, six localized mathematical discrepancies were identified, each formally witnessed under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in [Counterexamples.lean](Papers/arxiv_2303_10358/Counterexamples.lean) and resolved by a sharp repair used in the downstream convergence rate proofs:

1. **Non-smoothness of ReLU MLPs in $W^{\beta, \infty}$ sieves for $\beta \ge 2$ (`main.tex:346`, `main.tex:350`, `main.tex:463`, `arXiv:2303.10358v2`)**:
   Conditions 4.3 and 4.4 require the neural sieve classes $\mathcal{H}_n$, $\mathcal{M}_n$, and $\mathcal{V}_n$ to lie inside the Sobolev/Hölder ball $W^{\beta, \infty}_M$, while Section 5.2 (`main.tex:463`) specifies ReLU activations. Because $x \mapsto \max(0, x)$ has a jump discontinuity in its first weak derivative, piecewise-linear ReLU MLPs fail $C^1$ regularity and do not belong to $W^{\beta, \infty}_M$ for $\beta \ge 2$. `Papers.arxiv_2303_10358.relu_mlp_not_memSobolevBall_two_timeInterval` and `Papers.arxiv_2303_10358.relu_mlp_not_memSobolevBall_two_unitBox` witness this on `[0, 1]` and `[-1, 1]`. In [MetricEntropy.lean](Papers/arxiv_2303_10358/MetricEntropy.lean), the sieves `pfTimeSieve`, `pfCovSieve`, and `fnSieve` are instead formulated with sparse rectified-power ($\mathrm{ReLU}^p$, $p \ge \beta + 1$) networks (`maskedReluPowEuclidClass`), supplying both $W^{\beta, \infty}$ regularity and the spline/Taylor approximation and pseudo-dimension capacity bounds.

2. **Domain omission in Condition 4.4 (`main.tex:350`, `arXiv:2303.10358v2`)**:
   Condition 4.4 writes $\widehat{\nu} \in \mathcal{W}^{\beta}_{M_\nu}([0, \tau])$ rather than $[0, \tau] \times [-1, 1]^d$, which cannot approximate genuine covariate-dependent functions in `CondParamFN`. `Papers.arxiv_2303_10358.exists_condParamFN_not_approx_by_timeOnly` proves that $\nu_0(t, z) = z_0 \in \mathrm{CondParamFN}$ has uniform error at least `1` against every time-only function on $[0, 1] \times [-1, 1]$. `fnSieve` and `CondSieveFN` in [MetricEntropy.lean](Papers/arxiv_2303_10358/MetricEntropy.lean) use the full joint domain `jointBoxEuclid d τ` ($[0, \tau] \times [-1, 1]^d$), matching Condition 4.2 (`main.tex:340`).

3. **Strict bracket-width inequality in Lemma B.8 (`appendix_final.tex:161`, `arXiv:2303.10358v2`)**:
   Lemma B.8 defines centered brackets $[f - \varepsilon/2, f + \varepsilon/2]$ while requiring strict inequality $\|l - u\|_\infty < \varepsilon$, which is unsatisfiable on any nonempty domain since $u - l = \varepsilon$ identically. `Papers.arxiv_2303_10358.not_exists_strict_centered_bracket_pfLogLik` witnesses this unsatisfiability on the PF Gamma-frailty log-likelihood class, while `Papers.arxiv_2303_10358.exists_closed_centered_bracket_pfLogLik` and `uniformBracketingNumber_le_centered_eq_internal` in [MetricEntropy.lean](Papers/arxiv_2303_10358/MetricEntropy.lean) formalize the sharp closed-width ($u - l \le \varepsilon$) formulation.

4. **Missing shift in $C / \varepsilon$ capacity upper bounds at large $\varepsilon$ (`appendix_final.tex:171`, `appendix_final.tex:178`, `appendix_final.tex:511`, `appendix_final.tex:535`, `arXiv:2303.10358v2`)**:
   Lemmas B.9 and B.10 write an unshifted $O(1/\varepsilon)$ factor from covering the compact interval $\Theta$, which drops below `1` for $\varepsilon > C$ whereas any nonempty class has bracketing number at least `1`. `Papers.arxiv_2303_10358.one_le_uniformBracketingNumber_nonempty` and `Papers.arxiv_2303_10358.not_uniformBracketingNumber_le_div_eps_of_large` witness this failure; `pf_uniformBracketingNumber_le_capacity` and `fn_uniformBracketingNumber_le_capacity` in [SieveEntropy.lean](Papers/arxiv_2303_10358/SieveEntropy.lean) use the shifted factor $(C_\Theta / \varepsilon + 1)$.

5. **KL–Hellinger constant factor `2` with unscaled squared Hellinger distance (`appendix_final.tex:194`, `appendix_final.tex:280`, `arXiv:2303.10358v2`)**:
   Step 1 defines $H^2(P \parallel Q) = \int (\sqrt{dP} - \sqrt{dQ})^2 \in [0, 2]$ (`main.tex:363`, `appendix_final.tex:75,90`) and then invokes $\mathrm{KL}(P \parallel Q) \ge 2 H^2(P \parallel Q)$, whose sharp constant for unscaled $H^2$ is `1`. `Papers.arxiv_2303_10358.exists_prob_klDiv_lt_two_mul_hellingerSq` witnesses the failure of factor `2` on Bernoulli distributions; [LikelihoodBounds.lean](Papers/arxiv_2303_10358/LikelihoodBounds.lean) proves the sharp constant-`1` bound $d^2 \le \mathbb{E}[l_0 - l]$, which suffices unchanged for Step 1 of [ConvergenceRates.lean](Papers/arxiv_2303_10358/ConvergenceRates.lean).

6. **$\mathrm{IGG}(\alpha)$ parameter swap with Gamma and inverse Gaussian frailties (`main.tex:510–512`, `main.tex:560`, `arXiv:2303.10358v2`)**:
   Appendix A (`main.tex:510–512`) and Appendix C.3 (`main.tex:560`) state that $\mathrm{IGG}(\alpha)$ reduces to Gamma frailty at $\alpha = 1/2$ and to inverse Gaussian frailty as $\alpha \to 0$. In the written formula $G_\theta(x) = \frac{1-\alpha}{\alpha\theta}[(1 + \frac{\theta x}{1-\alpha})^\alpha - 1]$ (`main.tex:510`), $\alpha = 1/2$ yields the inverse Gaussian transform $(\sqrt{1 + 2\theta x} - 1)/\theta$ whereas $\alpha \to 0^+$ converges to the Gamma transform $\theta^{-1}\log(1 + \theta x)$. `Papers.arxiv_2303_10358.iggFrailty_half_ne_gammaFrailty` witnesses the distinction, while `Papers.arxiv_2303_10358.iggFrailty_half` and `Papers.arxiv_2303_10358.tendsto_iggFrailty_zero` verify the exact specialization and limit.

Minor typographical slips in the compiled text (`appendix_final.tex:34` writing $g_\theta = G'(\theta)$ for $\partial_x G_\theta(x)$; `appendix_final.tex:75` printing $d_{\mathsf{FN}}$ on the LHS of the PF metric display; `appendix_final.tex:350` omitting $e$ inside $\int_0^T e^{h_0(s)} ds$; `appendix_final.tex:250,255,264,267,327,331,340,343` omitting absolute-value bars inside $\sqrt{\cdot}$; `main.tex:363` / `appendix_final.tex:244,537,259,335,443,471` symbol typos) are handled silently with the intended mathematical definitions.

## Verification

- Built cleanly with `lake build` (zero `sorry`s, standard Lean axioms only: `propext`, `Classical.choice`, `Quot.sound`).

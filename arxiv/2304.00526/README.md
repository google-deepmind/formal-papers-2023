# Stable Densities, Fractional Integrals and the Mittag-Leffler Function

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nomvelo Karabo Sibisi, *Stable Densities, Fractional Integrals and the
Mittag-Leffler Function* (`arXiv:2304.00526v3`, 2023), verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record boundary statement discrepancies observed while formalizing Nomvelo Karabo
Sibisi, *Stable Densities, Fractional Integrals and the Mittag-Leffler Function*,
`arXiv:2304.00526v3` (`MittagLeffler-RL.tex`). Each item cites the
exact compiled location in `MittagLeffler-RL.tex`, explains the analytical boundary behavior, and
references the corresponding counterexample and amended theorem in `Papers.arxiv_2304_00526`
proved under standard Lean axioms.

---

### 1. Boundary Point $x = 0$ in Theorem 1 (`\label{thm:ML4par}`, lines 629–672) and `\label{eq:MLmixture}` (lines 854–859)

- **Source statement (`arXiv:2304.00526v3`, `MittagLeffler-RL.tex` lines 632–635)**:
  Theorem 1 states $(x \ge 0)$ for the pointwise identity
  $$M^{\beta - \alpha \gamma}_{\alpha, \gamma + \theta / \alpha}(x \mid \lambda)
    = \mathcal{E}^{\gamma + \theta / \alpha}_{\alpha, \beta + \theta}(x \mid \lambda)
    \equiv x^{\beta + \theta - 1}
      E^{\gamma + \theta / \alpha}_{\alpha, \beta + \theta}(-\lambda x^\alpha)$$
  under $0 < \alpha \le 1$, $\beta \ge \alpha \gamma$, $\theta > -\alpha \gamma$, and
  $\lambda \ge 0$, and Section 4.1 (`\label{eq:MLmixture}`, lines 854–859) specializes this to
  $\beta = \gamma = 1$, $\theta = 0$:
  $$E_\alpha(-\lambda x^\alpha)
    = \frac{x}{\alpha} \int_0^\infty f_\alpha(x \mid t)\, t^{-1}\, e^{-\lambda t}\,dt.$$
- **Boundary analysis**:
  For every $t > 0$, $0 < \alpha \le 1$, and $\nu = \beta - \alpha \gamma \ge 0$, the fractional
  integral $\{I_+^\nu f_\alpha(\cdot \mid t)\}(x)$ vanishes at $x = 0$, so the Gamma-scale mixture
  satisfies $M^{\nu}_{\alpha, \mu}(0 \mid \lambda) = 0$ (`rlMixture_zero`). As $x \to 0^+$, the
  scaling law $M^\nu_{\alpha, \mu}(x \mid \lambda) = x^{\nu + \alpha \mu - 1}
  M^\nu_{\alpha, \mu}(1 \mid \lambda x^\alpha)$ (`rlMixture_scale_x`) with
  $\nu + \alpha \mu = \beta + \theta > 0$ yields three regimes:
  1. **$\beta + \theta > 1$**: both $M^{\beta - \alpha \gamma}_{\alpha, \gamma + \theta / \alpha}
     (0 \mid \lambda)$ and $0^{\beta + \theta - 1}
     E^{\gamma + \theta / \alpha}_{\alpha, \beta + \theta}(0)$ equal $0$, and both sides are
     continuous on $[0, \infty)$ (`continuousOn_rlMixture_Ici_of_one_lt`). Pointwise equality holds
     on all of $[0, \infty)$ (`rlMixture_fourParam_eq_prabhakarKernelNeg_of_one_lt`).
  2. **$\beta + \theta = 1$** (e.g. Pollard's case $\alpha = 1/2$, $\beta = \gamma = 1$,
     $\theta = 0$, $\lambda = 1$): as $x \to 0^+$, both $M^{1 - \alpha}_{\alpha, 1}(x \mid \lambda)$
     and $E_\alpha(-\lambda x^\alpha)$ converge to $1$
     (`tendsto_rlMixture_nhdsGT_zero_of_eq_one`, `tendsto_mittagLefflerOne_rpow_nhdsGT_zero`),
     whereas at $x = 0$ the integral mixture evaluates to $0$ while $E_\alpha(0) = 1$
     (`rlMixture_half_zero_ne_mittagLefflerOne`, `not_continuousWithinAt_rlMixture_zero_of_eq_one`).
  3. **$0 < \beta + \theta < 1$** (e.g. $\alpha = 1/2$, $\beta = 1/2$, $\gamma = 1$, $\theta = 0$,
     $\lambda = 1$): both sides diverge to $+\infty$ as $x \to 0^+$
     (`tendsto_rlMixture_nhdsGT_zero_atTop_of_lt_one`,
     `tendsto_rlMixture_half_zero_order_nhdsGT_zero_atTop`), while the integral at $x = 0$ is $0$.
- **Formalization**:
  Theorem 1 and its variants are proved across the full parameter range for all $x > 0$
  (`rlMixture_fourParam_eq_prabhakarKernelNeg`) and extended to $x \ge 0$ whenever
  $1 < \beta + \theta$ (`rlMixture_fourParam_eq_prabhakarKernelNeg_of_one_lt`). Note that this
  origin boundary affects neither $L^1$/Laplace transforms on $(0, \infty)$ nor Corollaries 1.1 and
  1.2 (which evaluate at $x = 1 > 0$).

---

### 2. Boundary $\alpha = 0$ in `\label{eq:ML}` (lines 339–342)

- **Source statement (`arXiv:2304.00526v3`, `MittagLeffler-RL.tex` lines 339–342)**:
  Equation `\label{eq:ML}` writes
  $$E_\alpha(x) = \sum_{k=0}^\infty \frac{x^k}{\Gamma(\alpha k + 1)} \qquad \alpha \ge 0$$
  without restricting $|x| < 1$ at the boundary $\alpha = 0$.
- **Boundary analysis**:
  For $\alpha > 0$, the series converges for all $x \in \mathbb{R}$ (`mittagLefflerOne_eq_tsum`).
  At $\alpha = 0$, $\Gamma(0 \cdot k + 1) = \Gamma(1) = 1$, so the series reduces to the geometric
  series $\sum_{k=0}^\infty x^k$, which converges to $(1 - x)^{-1}$ for $|x| < 1$
  (`hasSum_mittagLeffler_zero_alpha_of_abs_lt_one`) and fails to be summable for all $|x| \ge 1$
  (`not_summable_mittagLeffler_zero_alpha_of_one_le_abs`, and concretely at $x = 1$ in
  `not_summable_mittagLeffler_zero_alpha_one`). Notice that the remainder of the paper restricts to
  $0 < \alpha \le 1$.

---

### 3. Boundary $\mathrm{Re}(s) = 0$ in `\label{eq:LaplaceML}` (lines 346–349)

- **Source statement (`arXiv:2304.00526v3`, `MittagLeffler-RL.tex` lines 346–349)**:
  Equation `\label{eq:LaplaceML}` writes
  $$\int_0^\infty e^{-sx} E_\alpha(-\lambda x^\alpha)\,dx
    = \frac{s^{\alpha - 1}}{\lambda + s^\alpha} \qquad \mathrm{Re}(s) \ge 0$$
  for $\lambda \ge 0$.
- **Boundary analysis**:
  At $s = 0$ ($\mathrm{Re}(s) = 0$), for every $0 < \alpha < 1$ and $\lambda \ge 0$, the function
  $x \mapsto E_\alpha(-\lambda x^\alpha)$ is strictly positive on $(0, \infty)$ and satisfies
  $\int_0^\infty E_\alpha(-\lambda x^\alpha)\,dx = +\infty$, independent of any convention for
  $0^{\alpha - 1}$ (`lintegral_mittagLefflerOneNeg_Ioi_eq_top`,
  `not_integrableOn_mittagLefflerOneNeg_Ioi`, and concretely at $\alpha = 1/2, \lambda = 1, s = 0$
  in `not_integrableOn_mittagLefflerOneNeg_half_zero_s`).
- **Formalization**:
  The unilateral Laplace transform identity is proved for all real $s > 0$
  (`laplace_mittagLefflerOneNeg`) and across the open complex right half-plane $\mathrm{Re}(s) > 0$
  (`laplace_cexp_mittagLefflerOneNeg`) for all $0 < \alpha \le 1$ and $\lambda \ge 0$.

## Source & Attribution

- **Title**: *Stable Densities, Fractional Integrals and the Mittag-Leffler Function*
- **Author(s)**: Nomvelo Karabo Sibisi
- **Copyright**: Copyright © 2023 Nomvelo Karabo Sibisi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00526 (`arXiv:2304.00526v3`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2304_00526` and depend exclusively on standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero
megatheorems, and zero open-conjecture hypotheses. Every mathematical definition, proposition,
theorem, corollary, special case, and infinite-divisibility characterization in
`MittagLeffler-RL.tex` (Sections 2–6; Section 7 is an expository
discussion reviewing Sections 2–6) is formalized on canonical `Mathlib`, `TauCeti`, and
`PaperLib` carriers:

- One-sided $\alpha$-stable laws and densities via
  `ProbabilityTheory.stableSubMeasure` / `ProbabilityTheory.stableSubDensity` and
  `TauCeti.Probability.stableMeasure` / `ProbabilityTheory.cdf`.
- Three-parameter Prabhakar and one-parameter Mittag-Leffler functions and kernels via
  `Real.prabhakar`, `Real.mittagLefflerOne`, and `Real.prabhakarKernel`.
- Riemann–Liouville fractional integrals and causal half-line convolutions via
  `MeasureTheory.riemannLiouvilleIntegral` and `MeasureTheory.halfLineConv`.
- Complete monotonicity, Laplace–Stieltjes representations, and Bernstein functions on
  $\mathbb{R}_{\ge 0}$ via `TauCeti.IsContinuousCompletelyMonotoneOnIoi`,
  `TauCeti.IsCompletelyMonotoneOnIoi`, `TauCeti.RepresentsLaplace`, and
  `TauCeti.IsBernsteinFunction`.
- Infinite divisibility via `ProbabilityTheory.IsInfinitelyDivisible` and
  `MeasureTheory.Measure.convolutionPower`.

Boundary statement discrepancies in `arXiv:2304.00526v3` (at $x = 0$ in Theorem 1 when
$\beta + \theta \le 1$, at $\alpha = 0$ for $|x| \ge 1$ in `\label{eq:ML}`, and at
$\mathrm{Re}(s) = 0$ in `\label{eq:LaplaceML}`) are documented with compiling counterexamples in
`## Formalization Notes` and `Papers/arxiv_2304_00526/ErrataCounterexamples.lean`.

## Module Map

| Module | Paper Section(s) | Key Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_00526/Defs.lean` | Section 2 | One-sided stable distribution, density, CDF, Laplace transform, and scaling (`oneSidedStableMeasure`, `oneSidedStableDensity`, `oneSidedStableCdf`); unnormalized Gamma law (`unnormGammaDensity`, `unnormGammaMeasure`); Prabhakar kernel (`prabhakarKernelNeg`, `prabhakar_eq_gamma_div_tsum`); Riemann–Liouville fractional integral for $\nu \ge 0$ and measures (`rlKernel`, `rlIntegral`, `rlIntegralMeasure`, `rlIntegral_semigroup`, `laplace_rlIntegral`); $\mathbb{R}_{\ge 0}$ Laplace bridge (`toNNRealMeasure`). |
| `Papers/arxiv_2304_00526/LaplaceUniqueness.lean` | Sections 2, 3, 6 | Unilateral Laplace-transform uniqueness on $(0, \infty)$ for continuous functions (`eqOn_Ioi_of_laplace_eq_of_nonneg`, `eqOn_Ioi_of_laplace_eq`) and differentiation under the Laplace integral (`hasDerivAt_laplace_of_nonneg`). |
| `Papers/arxiv_2304_00526/FractionalStable.lean` | Section 3 | Fractional integral of the conditional stable density (`rlStable`), Proposition 1 (`rlStable_scale`), and Proposition 2 (`rlStable_scale_threeParam`, `rlStable_scale_zero_order`, `mul_oneSidedStableDensity_eq_rlStable`, `rlStable_scale_fourParam`). |
| `Papers/arxiv_2304_00526/GammaMixture.lean` | Section 3 | Gamma-scale mixture `rlMixture`, three-parameter representing distribution (`threeParamDensity`, `threeParamMeasure`, `threeParamMeasureNNReal`), complete monotonicity (`isContinuousCompletelyMonotoneOnIoi_rlMixture_one`), and unilateral Laplace transform (`laplace_rlMixture`). |
| `Papers/arxiv_2304_00526/MainTheorem.lean` | Sections 2.2–2.3, 3 | Convolution equivalence (`rlIntegral_eq_halfLineConv`), Theorem 1 (`rlMixture_fourParam_eq_prabhakarKernelNeg`, `rlMixture_fourParam_eq_prabhakarKernelNeg_of_one_lt`, and explicit/unit-scale/boundary variants), Dirac boundary $\alpha = 1, \beta = \gamma$, and unrestricted real and complex Laplace transforms (`laplace_prabhakarKernelNeg`, `laplace_mittagLefflerOneNeg`, `laplace_cexp_mittagLefflerOneNeg`). |
| `Papers/arxiv_2304_00526/FourParamDistribution.lean` | Section 3 | Four-parameter representing and probability distributions (`fourParamMeasure`, `fourParamProbMeasure`), Corollary 1.1 (Laplace representation and complete monotonicity across the full parameter domain including the Dirac boundary), and Corollary 1.2 (normalization, power-tilted Laplace transform `laplace_rpow_fourParamProbMeasure`, fractional and integer moments `moment_fourParamProbMeasure`). |
| `Papers/arxiv_2304_00526/SpecialCases.lean` | Sections 4 & 5 | Pollard's one-parameter Mittag-Leffler distribution (`pollardMeasure`) and CDF identity $P_\alpha(t) = 1 - F_\alpha(t^{-1/\alpha}) = 1 - F_\alpha(1 \mid t)$ (`cdf_pollardMeasure_eq_one_sub_oneSidedStableCdf`), three-parameter Prabhakar distribution (`threeParamProbMeasure`), and two-parameter generalized Mittag-Leffler distribution $\mathrm{ML}(\alpha, \theta)$ (`genMLMeasure`, polynomial tilting, $\theta > 0$ Gamma-recursion coincidence with $P_{\alpha, 0, \theta}^0$, and $-\alpha < \theta < 0$ witness). |
| `Papers/arxiv_2304_00526/InfiniteDivisibility.lean` | Section 6 | Bernstein–Feller equivalence for infinitely divisible laws on $\mathbb{R}_{\ge 0}$ (`isInfinitelyDivisible_nnreal_iff_exists_bernstein`), Laplace-derivative and half-line convolution equations (`neg_deriv_laplace_eq_mul_of_infDiv`, `self_mul_eq_halfLineConv_of_laplace`), infinite divisibility of `oneSidedStableMeasure`, and specialization to `oneSidedStableDensity`. |
| `Papers/arxiv_2304_00526/ErrataCounterexamples.lean` | Sections 2.2, 3, 4.1 | Origin-boundary trichotomy ($\beta + \theta > 1$, $= 1$, $< 1$) and counterexamples at $x = 0$, $\alpha = 0$, and $s = 0$, plus intended-domain joint non-vacuity witnesses. |
| `Papers/arxiv_2304_00526/` | Umbrella | Public export of all submodules of `Papers.arxiv_2304_00526`. |

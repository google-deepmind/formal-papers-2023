# Opinion Dynamics in Communities with Major Influencers and Implicit Social Influence (`arXiv:2306.16553v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, propositions, theorems, examples, and analytical remarks in Delia Coculescu, Médéric Motte, and Huyên Pham, *"Opinion dynamics in communities with major influencers and implicit social influence via mean-field approximation"* (`arXiv:2306.16553v1`, submitted 2023-06-28; compiled source `DHM_VoterSubmitted.tex`).

## Source & Attribution

- **Title**: *Opinion dynamics in communities with major influencers and implicit social influence via mean-field approximation*
- **Author(s)**: Delia Coculescu, Médéric Motte, Huyên Pham
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.16553 (`arXiv:2306.16553`); arXiv math.PR (2023), submitted 2023-06-28 (`arXiv:2306.16553v1`)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

Exported via [`Papers/arxiv_2306_16553/`](Papers/arxiv_2306_16553/) (all declarations reside in `namespace Papers.arxiv_2306_16553`):

| Module | Paper Coverage | Key Formalized Declarations |
| :--- | :--- | :--- |
| [`Features.lean`](Papers/arxiv_2306_16553/Features.lean) | Section 2.1, Def. 2.1, Assump. 2.1, Rem. 2.1 | `opinionVal`, `communitySimplex`, `AgentFeatures`, `IsIIDFeaturesIndepInfluencers`, `interAgentWeight`, `IsNormalizedAgentWeight`, `ae_tendsto_totalWeight_one` |
| [`Dynamics.lean`](Papers/arxiv_2306_16553/Dynamics.lean) | Subsections 2.1–2.3 | `syncFullOpinion`, `IsAsyncBernoulliClocks`, `firstInfluenceTime`, `hasLaw_firstInfluenceTime`, `fullOpinion`, `approxOpinion` |
| [`Approximations.lean`](Papers/arxiv_2306_16553/Approximations.lean) | Subsection 2.3 | `commonSampleApprox`, `IsCommonUniformSample`, `indepSampleApprox`, `IsIndepUniformSample`, `influencerFiltration`, `mkvOpinion`, `mkvPublicOpinion`, `mkvApprox` |
| [`InfluenceMetrics.lean`](Papers/arxiv_2306_16553/InfluenceMetrics.lean) | Section 3, Rem. 3.1 | `localError`, `globalError`, `meanInfluence`, `empiricalInfluence`, `empiricalInfluenceSupNorm`, `IsLipschitzMeanInfluence`, `integral_l1Dist_empirical_mkvPublicOpinion_le`, `integral_l1Dist_approx_mkvPublicOpinion_le` |
| [`CanonicalModel.lean`](Papers/arxiv_2306_16553/CanonicalModel.lean) | Examples 2.1 & 2.2 | `echoChamberMatrix`, `echoChamberFeatureMeasure`, `fadsMatrix`, `fadsFeatureMeasure`, `CanonicalSpace`, `canonicalMeasure`, `IsCanonicalModelRealization`, `canonicalMeasure_realizes_all` |
| [`MkvHistory.lean`](Papers/arxiv_2306_16553/MkvHistory.lean) | Subsection 2.3 & App. A.1 | `condExp_influencerFiltration_ae_eq`, `mkvDetOpinion`, `mkvDetPublicOpinion`, `mkvOpinion_ae_eq_mkvDetOpinion`, `mkvPublicOpinion_ae_eq_mkvDetPublicOpinion` |
| [`MkvDynamics.lean`](Papers/arxiv_2306_16553/MkvDynamics.lean) | Subsection 3.3 Prop. 3.1 & Subsec. 5.1 | `mkvPublicOpinion_succ_ae_eq`, `meanInfluence_half_equilibrium`, `mkvPublicOpinion_ae_eq_half_of_const_one` |
| [`LinearSetup.lean`](Papers/arxiv_2306_16553/LinearSetup.lean) | Section 4.0 | `IsLinearMeanFieldSetup`, `linearPeerMatrix`, `linearInfluencerMatrix`, `weightedInfluencerProcess`, `frobenius_norm_linearPeerMatrix_lt_one`, `isUnit_one_sub_linearPeerMatrix`, `linearMkvProcess`, `mkvPublicOpinion_ae_eq_linearMkvProcess` |
| [`LocalError.lean`](Papers/arxiv_2306_16553/LocalError.lean) | Subsection 3.1 Thm. 3.1 & App. A.1 | `localError_commonSampleApprox_{le,le_of_two_le,one_le}`, `localError_indepSampleApprox_{le,le_of_two_le,one_le}`, `localError_mkvApprox_{le,le_of_two_le,one_le}` |
| [`EmpiricalConcentration.lean`](Papers/arxiv_2306_16553/EmpiricalConcentration.lean) | Subsection 3.2 (Glivenko–Cantelli & DKW rate) | `measurable_empiricalInfluenceSupNorm`, `integrable_empiricalInfluenceSupNorm`, `ae_tendsto_empiricalInfluenceSupNorm_zero`, `tendsto_integral_empiricalInfluenceSupNorm_zero`, `measureReal_empiricalInfluenceSupNorm_gt_le`, `integral_empiricalInfluenceSupNorm_lt_rpow` |
| [`Section3Counterexamples.lean`](Papers/arxiv_2306_16553/Section3Counterexamples.lean) | Section 3 (Thm. 3.1 & line 777) | `localError_commonSample_counterexample_gt`, `localError_indepSample_counterexample_gt`, `localError_mkv_counterexample_gt`, `empiricalInfluenceSupNorm_dkw_counterexample_gt` |
| [`GlobalError.lean`](Papers/arxiv_2306_16553/GlobalError.lean) | Subsection 3.2 Thm. 3.2, Rem. 3.1 & App. A.2 | `geomGrowthFactor`, `globalError_commonSampleApprox_{le,le_of_two_le,one_le}`, `globalError_indepSampleApprox_{le,le_of_two_le,one_le}`, `globalError_mkvApprox_{le,le_of_two_le,one_le}`, `integral_l1Dist_*_mkvPublicOpinion_le_of_lt_one` |
| [`SwitchingTimes.lean`](Papers/arxiv_2306_16553/SwitchingTimes.lean) | Section 4.0 & Ex. 4.1 | `influencerSwitchTime`, `isStoppingTime_influencerSwitchTime_weighted`, `linearMkvProcess_eq_of_influencerSwitchTime`, `ae_tendsto_mkvPublicOpinion_indicator_of_switch_eq_top`, `fads_linearMkvProcess_{early,late}_eq`, `fads_peerMatrix_pow_one_erratum`, `fads_linearMkvProcess_step_two_erratum` |
| [`MarkovConvergence.lean`](Papers/arxiv_2306_16553/MarkovConvergence.lean) | Subsection 4.1, Assump. 4.1, Thm. 4.1(1) & App. A.5 | `stationary_singleton_pos_of_isIrreducible`, `timeReversed_toMatrix_real_of_isIrreducible`, `mkvLimitOpinion`, `tendsto_law_mkvPublicOpinion_mkvLimitOpinion`, `integral_mkvLimitOpinion_eq`, `variance_mkvLimitOpinion_singleClass_eq` |
| [`BernoulliConvolutions.lean`](Papers/arxiv_2306_16553/BernoulliConvolutions.lean) | Subsection 4.1 Thm. 4.1(2), Rem. 4.1 & App. A.5 | `mgf_mkvLimitOpinion_singleClass_eq`, `cumulant_mkvLimitOpinion_singleClass_iid`, `centralMoment_mkvLimitOpinion_singleClass_{two,three}`, `canonicalModel_first_cumulant_ne_centralMoment`, `hasLaw_bernoulliTransform_mkvLimitOpinion`, `map_mkvLimitOpinion_{ac_or_mutuallySingular,half,one_third}`, `mutuallySingular_map_mkvLimitOpinion_of_lt_half`, `linearMkvProcess_singleClass_notMem_Ioo`, `ae_map_mkvLimitOpinion_ac_memLp_two_Ioo`, `mutuallySingular_map_mkvLimitOpinion_invGoldenRatio` |
| [`GeometricInfluencer.lean`](Papers/arxiv_2306_16553/GeometricInfluencer.lean) | Subsection 4.1 Ex. 4.2 (revisiting Ex. 2.1) | `twoState_variance_mkvLimitOpinion`, `twoState_variance_lt_mkvLimitOpinion`, `strictMonoOn_twoStateLimitVariance_fixedWeight`, `strictAntiOn_twoStateLimitVariance_normalized`, `twoState_variance_monotonicity_erratum`, `echoChamber_classOne_limit_moments`, `echoChamber_classOne_variance_erratum`, `echoChamber_mkvPublicOpinion_one_ae_tendsto_zero` |
| [`OptimalDiffusion.lean`](Papers/arxiv_2306_16553/OptimalDiffusion.lean) | Subsection 4.1 Ex. 4.3 | `diffusionStepDiff_case_{eq,ne}`, `diffusionNetBenefit_eq_inv_one_add_mul`, `strictAntiOn_diffusionNetBenefit`, `strictConvexOn_diffusionNetBenefit`, `optimalDiffusion_bangBang_{zero,one,tie}`, `optimalDiffusion_beta_zero_no_diffusion`, `optimalDiffusion_zeroStart_bangBang`, `optimalDiffusion_threshold_erratum` |
| [`PeriodicFluctuations.lean`](Papers/arxiv_2306_16553/PeriodicFluctuations.lean) | Subsection 4.2 Assump. 4.1, Thm. 4.2, Rem. 4.2 & App. A.4 | `eq_fadsInfluencerTrajectory_iff_influencerSwitchTime`, `periodicMkvSeq_mono_active`, `periodicMkvSeq_anti_inactive`, `liminf_periodicMkvSeq`, `limsup_periodicMkvSeq`, `ae_mkvPublicOpinion_periodic_fluctuations`, `periodicAmplitude_strictMono_period` |
| [`OptimalSwitching.lean`](Papers/arxiv_2306_16553/OptimalSwitching.lean) | Subsection 4.2 Ex. 4.4 & Subsec. 5.2 | `tendsto_cesaro_switching_gain`, `strictAntiOn_switchingGainCont`, `switchingAsymptoticGain_unique_max_one`, `switchingAsymptoticGain_erratum`, `strictMonoOn_periodicLimSup_peer`, `strictMonoOn_periodicMaxSeq_peer`, `strictAntiOn_halfCycleTransitionRatio`, `strictMonoOn_periodicLimSup_relGap`, `strictMonoOn_periodicLimInf_relGap` |

In Section 5 (*Numerical illustrations*), all analytical results—the stationary $1/2$ equilibrium of Subsection 5.1 (`meanInfluence_half_equilibrium`, `mkvPublicOpinion_ae_eq_half_of_const_one`) and the snowball-effect and social-inertia monotonicities of Subsection 5.2 (`OptimalSwitching.lean`)—are formalized as theorems; Figures 1–8 depict numerical Monte Carlo simulation trajectories rather than mathematical statements.

Reusable background on symmetric Bernoulli convolutions and $L^2$-density criteria was placed in `PaperLib/`:

- `PaperLib/MeasureTheory/Measure/L2DensityCriterion.lean`: proves the diagonal-energy criterion for $L^2(\mathbb{R})$ Lebesgue densities of compactly supported probability measures and additive convolution stability of $L^2(\mathbb{R})$ densities under standard Lean axioms.
- `PaperLib/Probability/Distributions/BernoulliConvolution.lean`: defines `ProbabilityTheory.bernoulliConvolutionSeries` and `ProbabilityTheory.bernoulliConvolution`, proves the Jessen–Wintner pure-type dichotomy, identifies `c = 1/2` (`Uniform [-1, 1]`) and `c = 1/3` (translated Cantor measure), constructs generalized Cantor sets establishing singularity for `|c| < 1/2`, and proves Erdős's singularity theorem at the reciprocal golden ratio under standard Lean axioms.
- `PaperLib/Probability/Distributions/BernoulliTransversality.lean`: proves global power-series sublevel transversality estimates (unthinned and modulo-$3$ thinned), index-partition convolution splitting, power-subsequence identities, and first-difference cylinder measures on Cantor space under standard Lean axioms.
- `PaperLib/Probability/Distributions/SolomyakBernoulli.lean`: proves Solomyak's 1995 theorem (`ProbabilityTheory.solomyak_bernoulliConvolution_ae_ac_memLp_two`), its direct consequences, and three boundary/sharpness theorems unconditionally under standard Lean axioms.

## Formalization Notes

See [Formalization Notes](#formalization-notes) for the eight compiled-source discrepancies identified and repaired during formalization, each accompanied by a compiling counterexample satisfying all standing hypotheses (directly on `CanonicalSpace` for items 1, 2, 4, 5, 6, and 7, and on the underlying feature/trajectory laws—bridged to `CanonicalSpace` in `CanonicalModel.lean` and `PeriodicFluctuations.lean`—for items 3 and 8).

All line and label references below refer to the compiled LaTeX source `DHM_VoterSubmitted.tex` of `arXiv:2306.16553v1` (submitted 2023-06-28) up to `\end{document}`, excluding commented-out blocks. Each item is accompanied by compiling counterexamples satisfying all standing assumptions of Sections 2–4 (instantiated directly on `CanonicalSpace` for items 1, 2, 4, 5, 6, and 7, and on the underlying feature/trajectory laws—bridged to `CanonicalSpace` in `CanonicalModel.lean` and `PeriodicFluctuations.lean`—for items 3 and 8) and by the corresponding repaired theorems.

### 1. Section 3, Theorem 3.1 (lines 721 & 725) and Appendix A.1–A.2 (lines 1903, 1909, 1928, 1935; 1999, 2003–2007, 2045, 2049)

- **Printed statement**: Theorem 3.1 states that the local error satisfies $\mathcal{I}^N_{\mathrm{loc}}(\tilde{\mathbf{P}}, T) \le \frac{\sqrt{K}}{2\sqrt{M}}$ for common and independent $M$-sample approximations (line 721) and $\mathcal{I}^N_{\mathrm{loc}}(\tilde{\mathbf{P}}, T) \le \frac{\sqrt{K}}{2\sqrt{N}}$ (McKean–Vlasov, line 725). Appendix A.1 equates $\sum_{k \in \mathcal{K}} \mathrm{Var}(\frac{1}{N}\sum_{i \le N} \tilde{X}_i(t)\mathbf{1}_{\kappa_i = k} \mid \mathcal{F}^0(t))$ with $\mathrm{Var}(\frac{1}{N}\sum_{i \le N}\tilde{X}_i(t) \mid \mathcal{F}^0(t))$ (line 1903) and bounds $\sum_{k=1}^K p_k(1 - p_k)$ by $1/4$ (lines 1909, 1928, 1935). Appendix A.2 carries this $1/2$ constant into its intermediate bounds (lines 1999, 2003–2007, 2045, 2049; line 2049 also prints exponent $t$ on the right-hand side for time $t + 1$ on the left-hand side, leaving Theorem 3.2's $O(\cdot)$ statement unaffected).
- **Discrepancy**: On the community sub-probability simplex $\mathcal{S}_K$, the quadratic sum $\sum_{k=1}^K p_k(1 - p_k)$ is bounded by $1/4$ only when $K = 1$; for $K \ge 2$ its sharp maximum is $(K - 1)/K > 1/4$ (attained when $p_k = 1/K$ for all $k$), so Cauchy–Schwarz over $K$ coordinates yields $\sqrt{\frac{K-1}{M}} \le \sqrt{\frac{K}{M}}$ (and $\sqrt{\frac{K-1}{N}} \le \sqrt{\frac{K}{N}}$ for McKean–Vlasov) rather than $\frac{\sqrt{K}}{2\sqrt{M}}$ or $\frac{\sqrt{K}}{2\sqrt{N}}$.
- **Counterexamples (`Section3Counterexamples.lean`)**: For $K = 3, N = 3, M = 1, T = 0$ on `CanonicalSpace 3 3 1` under uniform three-community features (`threeClassFeatureMeasure`) and initial opinion $1$:
  - `localError_commonSample_counterexample_eq` and `localError_commonSample_counterexample_gt` prove the common $M$-sample local error equals $8/9 > \sqrt{3}/(2\sqrt{1})$.
  - `localError_indepSample_counterexample_eq` and `localError_indepSample_counterexample_gt` prove the independent $M$-sample local error equals $8/9 > \sqrt{3}/(2\sqrt{1})$.
  - `localError_mkv_counterexample_eq` and `localError_mkv_counterexample_gt` prove the McKean–Vlasov local error equals $16/27 > \sqrt{3}/(2\sqrt{3}) = 1/2$.
- **Repaired bounds (`LocalError.lean`, `GlobalError.lean`)**: Exact $K = 1$ bounds with factor $1/2$ (`localError_*_one_le`, `globalError_*_one_le`), sharp $K \ge 2$ bounds with $\sqrt{K - 1}$ (`localError_*_le_of_two_le`, `globalError_*_le_of_two_le`), and general-$K$ bounds with $\sqrt{K}$ (`localError_*_le`, `globalError_*_le`).

### 2. Section 3, Multi-Community DKW Tail Inequality (line 777)

- **Printed statement**: Line 777 writes $\mathbb{P}(\|\boldsymbol{\Phi}^N - \boldsymbol{\phi}\| > \varepsilon) < 2 K e^{-2 N \varepsilon^2}$ for all $\varepsilon > 0$, where $\|\boldsymbol{\Phi}^N - \boldsymbol{\phi}\| = \sup_{\mathbf{p} \in \mathcal{S}_K, \mathbf{x}^0 \in \{0,1\}^{M_0}} \sum_{k=1}^K |\Phi^N_k(\mathbf{p}, \mathbf{x}^0) - \phi_k(\mathbf{p}, \mathbf{x}^0)|$.
- **Discrepancy**: Reducing the $\ell_1$ supremum over $K$ communities and $\{0, 1\}^{M_0}$ influencer configurations to scalar empirical cumulative distribution functions requires rescaling $\varepsilon$ by $K$ inside the exponential rate (giving $e^{-2N(\varepsilon/K)^2}$) and accounting for the $2^{M_0} K$ configurations. Without rescaling $\varepsilon$ by $K$, the inequality fails already for $K = 2, N = 2, M_0 = 1$.
- **Counterexamples (`Section3Counterexamples.lean`)**: `empiricalInfluenceSupNorm_dkw_counterexample_ge` and `empiricalInfluenceSupNorm_dkw_counterexample_gt` instantiate the linear two-community model (`twoClassLinearFeatureMeasure`, `constOneInfluencerMeasure`, $c = 0$, $c^0 \equiv 1$, uniform $[0, 1]$ thresholds, $K = 2, N = 2, M_0 = 1$) at $\varepsilon = 9/10$ and prove $\mathbb{P}(\|\boldsymbol{\Phi}^2 - \boldsymbol{\phi}\| > 9/10) \ge 1/2 > 4 e^{-81/25}$.
- **Repaired bounds (`EmpiricalConcentration.lean`)**: Universal finite-sample exponential concentration bound `measureReal_empiricalInfluenceSupNorm_gt_le` and polynomial expectation rate `integral_empiricalInfluenceSupNorm_lt_rpow` (line 781).

### 3. Section 4.0, Example 4.1 Matrix Power and Late-Adopter Trajectory (lines 995 & 1002)

- **Printed statement**: For $\mathbf{C} = \bigl(\begin{smallmatrix} a & 0 \\ b & b \end{smallmatrix}\bigr)$, line 995 writes $(\mathbf{C}^t)_{2,1} = \sum_{k=1}^t a^k b^{t-k}$, and line 1002 writes $P_2(\sigma + t) = \sum_{s=1}^t a^s b^{t-s} P_1(\sigma) + b^t P_2(\sigma) + \frac{1 - b^t}{1 - b} b X^0(\sigma)$.
- **Discrepancy**: Induction gives $(\mathbf{C}^t)_{2,1} = \sum_{s=0}^{t-1} a^s b^{t-s}$ for $t \ge 1$ (differing from $\sum_{k=1}^t a^k b^{t-k}$ whenever $a \neq b$). Furthermore, substituting $\mathbf{C}^s \mathbf{C}^0$ into the piecewise-constant influencer trajectory formula yields an indirect early-to-late cascade term $a b X^0(\sigma) \sum_{s=0}^{t-1} \sum_{r=0}^{s-1} a^r b^{s-1-r}$ in $P_2(\sigma + t)$ that is omitted on line 1002 (alongside the shifted index in the $P_1(\sigma)$ coefficient).
- **Counterexamples (`SwitchingTimes.lean`)**: On `fadsFeatureMeasure (1/2)` ($a = 1/4, b = 1/6$, realized on `CanonicalSpace` via `fadsCanonicalMeasure_realizes_all` in `CanonicalModel.lean`):
  - `fads_peerMatrix_pow_one_erratum` proves $(\mathbf{C}^1)_{2,1} = 1/6 \neq 1/4 = \sum_{k=1}^1 a^k b^{1-k}$.
  - `fads_linearMkvProcess_step_two_erratum` proves at $T = 3, \sigma = 0, t = 2$ from $P(0) = 0$ that $P_2(2) = 17/72 \neq 7/36$.
- **Repaired formulas (`SwitchingTimes.lean`)**: `linearPeerMatrix_fads_pow` and `fads_linearMkvProcess_late_eq`.

### 4. Section 4.1, Theorem 4.1(2) First Cumulant vs. First Central Moment (line 1046)

- **Printed statement**: Line 1046 states that *"for $n = 1, 2, 3$, the cumulants are the $n$-th central moments."*
- **Discrepancy**: The equality with central moments holds for $n = 2$ (variance) and $n = 3$ (third central moment), whereas for $n = 1$ the first cumulant is the mean $\varphi_1 = \mathbb{E}[P_\infty]$ (raw first moment) while the first central moment $\mathbb{E}[P_\infty - \mathbb{E}[P_\infty]]$ is always $0$.
- **Counterexample (`BernoulliConvolutions.lean`)**: `canonicalModel_first_cumulant_ne_centralMoment` constructs a single-class canonical model (`c = 1/2`, `c^0 = 1/2`, i.i.d. `Bernoulli(1/2)` influencer) satisfying all standing assumptions and Theorem 4.1(2), where $\varphi_1 = 1/2 \neq 0 = \mu_1(P_\infty)$.
- **Verified formulas (`BernoulliConvolutions.lean`)**: `cumulant_mkvLimitOpinion_singleClass_iid`, `centralMoment_mkvLimitOpinion_singleClass_two`, and `centralMoment_mkvLimitOpinion_singleClass_three`.

### 5. Section 4.1, Example 4.2 Limiting Variance Monotonicity in $c$ (line 1102)

- **Printed statement**: Under the normalization $c^0 = 1 - c$ (line 1070), line 1102 asserts that for $\alpha + \beta < 1$, $\mathrm{Var}(P_\infty)$ *"is increasing in the social influence factor $c$."*
- **Discrepancy**: For fixed $c^0 \neq 0$, $\mathrm{Var}(P_\infty)$ increases strictly with $c$ (`strictMonoOn_twoStateLimitVariance_fixedWeight`). However, under $c^0 = 1 - c$, $\mathrm{Var}(P^0_\infty) = (1 - c)^2 \pi(0)\pi(1)$ shrinks with $c$, and $\mathrm{Var}(P_\infty) = \pi(0)\pi(1)\frac{1 - c}{1 + c}\frac{1 + (1 - \alpha - \beta)c}{1 - (1 - \alpha - \beta)c}$ is strictly decreasing in $c$ on $[0, 1)$ (`strictAntiOn_twoStateLimitVariance_normalized`).
- **Counterexample (`GeometricInfluencer.lean`)**: `twoState_variance_monotonicity_erratum` instantiates $\alpha = \beta = 1/4$ on `CanonicalSpace N 1 1` and proves that $\mathrm{Var}(P_\infty)$ drops from $1/4$ at $c = 0$ to $5/36$ at $c = 1/2$.

### 6. Section 4.1, Example 4.2 Echo-Chamber Class-1 Limiting Moments (line 1106)

- **Printed statement**: Revisiting Example 2.1 (Echo-chambers), line 1106 states that for class 1, *"the limit opinion distribution has expected value $1 - \epsilon$ ... and variance $3\epsilon(1 - \epsilon)/4$."*
- **Discrepancy**: With class-1 mass $\mu_1 = p_1 \in [0, 1]$, the effective single-class coefficients are $c = p_1 / 2$ and $c^0 = p_1 / 2$, giving limiting expectation $\frac{p_1}{2 - p_1}(1 - \epsilon)$ and limiting variance $\frac{p_1^2}{4 - p_1^2}\epsilon(1 - \epsilon)$ (`echoChamber_classOne_limit_moments`). Even in the single-populated-class limit $p_1 = 1$, where the mean equals $1 - \epsilon$, dividing by $1 - (1/2)^2 = 3/4$ yields variance $\frac{1/4}{3/4}\epsilon(1 - \epsilon) = \epsilon(1 - \epsilon)/3$ rather than $3\epsilon(1 - \epsilon)/4$.
- **Counterexample (`GeometricInfluencer.lean`)**: `echoChamber_classOne_variance_erratum` at $\epsilon = 1/4, \nu = 1/2$ proves that at $p_1 = 1$ the limiting mean is $3/4$ while the variance is $1/16 \neq 9/64 = 3\epsilon(1-\epsilon)/4$, and at $p_1 = 1/2$ (both classes inhabited) the mean is $1/4$ and variance is $1/80 \neq 9/64$.

### 7. Section 4.1, Example 4.3 Optimal Diffusion Threshold Convention (lines 1118, 1177, 1182–1188)

- **Printed statement**: Line 1118 defines the discounted objective starting at $s = 1$, $f(\beta) = \sum_{s=1}^\infty \rho^s \mathbb{E}[P(s) - X^0_\beta(s) + \theta\beta] = g(\beta) + \frac{\rho}{1 - \rho}\theta\beta$, whereas line 1177 rewrites it as $f(x) = g(x) + x\frac{\theta}{1 - \rho}$ (summing $\theta\beta$ from $s = 0$), yielding the bang-bang threshold $\frac{\rho(1 - \rho)}{(1 - \rho c)(1 + \alpha\rho)}$ in lines 1177 and 1182–1188.
- **Discrepancy**: Under line 1118's $s \ge 1$ objective, the $\theta\beta$ contribution carries the factor $\frac{\rho}{1 - \rho}$ rather than $\frac{1}{1 - \rho}$, so the exact switching threshold is $\frac{1 - \rho}{(1 - \rho c)(1 + \alpha\rho)}$ (`diffusionThreshold`, larger by a factor $\rho^{-1}$).
- **Counterexample (`OptimalDiffusion.lean`)**: `optimalDiffusion_threshold_erratum` constructs canonical realizations for every $\beta \in [0, 1]$ at $\alpha = c = \rho = 1/2$ and $\theta = 3/8 > 4/15 = \frac{\rho(1-\rho)}{(1-\rho c)(1+\alpha\rho)}$, proving that the $s \ge 1$ expected objective at $\beta = 1$ equals $-19/120 < 0$ and is uniquely maximized on $[0, 1]$ at $\beta = 0$.
- **Verified results (`OptimalDiffusion.lean`)**: Both conventions are formalized—`optimalDiffusion_bangBang_{zero,one,tie}` for $s \ge 1$ and `optimalDiffusion_zeroStart_bangBang` for $s \ge 0$.

### 8. Section 4.2, Example 4.4 Asymptotic Switching Gain Factor $Q$ (lines 1274, 1278, 1295)

- **Printed statement**: Line 1258 defines $V(T) := \lim_{t \to \infty} \frac{1}{t}\sum_{s=1}^t Q |P^{\mathrm{MKV}}(s) - P^{\mathrm{MKV}}(s-1)|$ with proportionality factor $Q \in \mathbb{R}_+$, whereas lines 1274, 1278, and 1295 drop $Q$, writing $V(T) = \frac{1}{T}\frac{1 - c^T}{1 + c^T}\frac{\mathbf{c}^0}{1 - c}$, the corresponding derivative $V'(T)$, and $V^\star = V(1) = \frac{\mathbf{c}^0}{1 + c}$.
- **Discrepancy**: The proportionality constant $Q$ factors through the Cesàro limit, so the exact values are $V(T) = \frac{Q}{T}\frac{1 - c^T}{1 + c^T}\frac{c^0}{1 - c}$ and $V^\star = \frac{Q c^0}{1 + c}$.
- **Counterexample (`OptimalSwitching.lean`)**: `switchingAsymptoticGain_erratum` shows that on `scalarLinearFeatureMeasure (1/2)` (realized on `CanonicalSpace` via `scalarPeriodicCanonicalMeasure_fluctuations` in `PeriodicFluctuations.lean`) with $Q = 2, c = 1/2, c^0 = 1/2, T = 1$, the Cesàro limit converges to $2/3$ whereas the $Q$-omitted formula evaluates to $1/3$.
- **Repaired formulas (`OptimalSwitching.lean`)**: `tendsto_cesaro_switching_gain` and `switchingAsymptoticGain_unique_max_one`.

## Verification

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2306_16553'
```

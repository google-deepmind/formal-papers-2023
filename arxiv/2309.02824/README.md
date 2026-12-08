# Geometry and Wideband Performance of a Maximal Ratio Combining Beam

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Andrea Bedin** and **Andrea Zanella**, *"Geometry and Wideband
Performance of a Maximal Ratio Combining Beam"* (`arXiv:2309.02824v1`, compiled from
`MRC_arxiv.tex` with `Glossary.tex`).

## Formalization Notes

The following discrepancies were observed while formalizing Andrea Bedin and Andrea Zanella,
*"Geometry and Wideband Performance of a Maximal Ratio Combining Beam"* (`arXiv:2309.02824v1`,
compiled from `MRC_arxiv.tex`). Each item below identifies the
compiled source location, states the precise discrepancy, describes the amended formulation proved
in `Papers.arxiv_2309_02824`, and references the compiling standard-Lean-axioms counterexample.

### 1. Phase Sign in Eq. (2) (`MRC_arxiv.tex:113`)

- **Source statement (`MRC_arxiv.tex:113`)**:
  $$\phi_{n, \vec{k}} = \frac{\lvert P_{n, \vec{k}} \rvert}{\lambda}
    = \frac{A_n^T \vec{k}}{(\vec{k}^T \vec{k}) \lambda} \lvert \vec{k} \rvert
    = \frac{A_n^T \vec{k}}{\lvert \vec{k} \rvert \lambda}.$$
- **Note**: The leftmost expression $\lvert P_{n,\vec{k}}\rvert / \lambda$ is nonnegative,
  whereas the rightmost inner-product formula $A_n^T \vec{k} / (\lvert \vec{k}\rvert \lambda)$ is
  signed and strictly negative whenever $A_n^T \vec{k} < 0$. This occurs already for antenna
  position $A_n = (-2, 1, -1)$ and direction $\vec{k} = (1, 0, 1)$ shown in Figure 1
  (`figures/array.tex:9,14`), where $A_n^T \vec{k} = -3 < 0$.
- **Repair & counterexample**: `Papers.arxiv_2309_02824.antennaPhase` defines $\phi_{n,\vec{k}}$
  using the signed inner product `⟪A n, k⟫_ℝ / (‖k‖ * wl)` (required by Eq. (3) and array
  phase coherence), `Papers.arxiv_2309_02824.norm_waveProjection_div_eq_abs_antennaPhase`
  proves $\lVert P_{n,\vec{k}}\rVert / \lambda = \lvert \phi_{n,\vec{k}}\rvert$, and
  `Papers.arxiv_2309_02824.eq2_sign_discrepancy` proves the inequality between the first and
  middle/right expressions on $(A_n, \vec{k})$ from Figure 1 for any $\lambda > 0$.

### 2. Array Parameter `a` vs. `a^2` (`MRC_arxiv.tex:251-256`, Eqs. (20)–(21))

- **Source statement (`MRC_arxiv.tex:251-256`)**: Eq. (20) writes $\mathrm{Var}[X] = \bar{M} a^2$
  (and similarly `MRC_arxiv.tex:258-269`, `291-296`, `320-321`, `414`, `431-450` in
  Eqs. (22)–(25), (29), (35)–(36), (38), (42), (44)–(47)), while Eq. (21) defines
  $$a = \mathbb{E}\!\left[\left\lvert \frac{1}{N} \sum_{n=1}^{N}
    e^{-j\phi_{n,\vec{k}_m}} e^{j\phi_{n,\vec{k}_1}} \right\rvert^2\right].$$
- **Note**: Eq. (21) already defines $a$ as the expected **squared** modulus
  $\mathbb{E}[\lvert F_m(\vec{k}_1)\rvert^2]$ (matching the numerical scale in Table 2
  `tab:sigmasULA` and the theoretical curves in `figures/pineff.tex`, `figures/SNR_8ant_180deg.tex`),
  whereas Eq. (20) and `MRC_arxiv.tex:258` treat $a$ as a standard-deviation parameter and write
  $\bar{M} a^2$ instead of $\bar{M} a$ (equivalently, Eq. (21) omits a square root or exponent
  consistency between $a$ and $a^2$).
- **Repair & counterexample**: `Papers.arxiv_2309_02824.arrayParamSq` directly formalizes
  Eq. (21)'s expectation $\mathbb{E}[\lVert F_m(\vec{k}_1)\rVert^2]$,
  `Papers.arxiv_2309_02824.integral_norm_sq_sidelobeInterference_eq` proves the exact variance
  $(M - 1) \cdot \mathrm{arrayParamSq}(A, \lambda, \mu_k)$, and all downstream formulas use this
  variance parameter (`v` or `q`). `Papers.arxiv_2309_02824.eq20_arrayParam_sq_counterexample`
  constructs an explicit 2-antenna, 2-path probability space satisfying all standing assumptions
  in `MRC_arxiv.tex:230-235` with $\mathrm{arrayParamSq} = 1/2 = \mathrm{Var}[X]$, whereas
  $(2 - 1) \cdot (\mathrm{arrayParamSq})^2 = 1/4 \neq 1/2$.

### 3. Cross-Term Delay Phase in Wideband Channel Response (`MRC_arxiv.tex:278-281`, Eq. (26))

- **Source statement (`MRC_arxiv.tex:278-281`)**:
  $$H(f) = \sum_{m=1}^{M} \lvert \alpha_m\rvert^2 e^{-j 2\pi f \tau_m}
    + \sum_{m=1}^{M} \alpha_m e^{-j 2\pi f (\tau_m - \tau_{m'})}
      \sum_{m' \neq m} \frac{1}{N} \alpha_{m'}^* \sum_{n=1}^{N}
      e^{-j\phi_{n,\vec{k}_{m'}}} e^{j\phi_{n,\vec{k}_m}}.$$
- **Note**: In the second sum, the index $m'$ appears outside $\sum_{m' \neq m}$ inside
  $e^{-j 2\pi f(\tau_m - \tau_{m'})}$. Because the MRC beamforming weights
  $\beta_n = \frac{1}{N} H_n^*(0)$ are formed at $f = 0$ and contain no delay factors $\tau_{m'}$,
  substituting Eqs. (3)–(4) into $\sum_{n=1}^N \beta_n H_n(f)$ yields only $e^{-j 2\pi f \tau_m}$
  multiplying each $m$-th outer term. Downstream expectations in Eqs. (27)–(29) are unaffected
  because $\lvert e^{-j 2\pi f \tau_m}\rvert = 1$ and the phases $2\pi f \tau_m$ across distinct
  $m$ are independent and uniform modulo $2\pi$.
- **Repair & counterexample**: `Papers.arxiv_2309_02824.combinedChannelResponse_eq` proves the
  exact algebraic decomposition with phase $e^{-j 2\pi f \tau_m}$, and
  `Papers.arxiv_2309_02824.combinedChannelResponse_delay_diff_counterexample` gives a concrete
  2-antenna, 2-path evaluation ($A_1 = A_2 = 0$, $\alpha = (1, 1)$, $\tau = (0, 1/4)$, $\lambda = f = 1$)
  yielding `2 - 2i` for the true combined response versus `1 - i` for the literal delay-difference
  expression.

### 4. Minor Notational and Typographical Notes

- **`MRC_arxiv.tex:151`**: Writes $F_m(\vec{r}) \le 1$ on the complex-valued array factor component
  $F_m(\vec{r})$; formalized as the modulus bound $\lVert F_m(\vec{r})\rVert \le 1$
  (`norm_componentArrayFactor_le_one`).
- **`MRC_arxiv.tex:165` (Eq. (12))**: Prints $\vec{r}_1$ in place of $\vec{k}_h$ in the
  definition of $X_h$; `sidelobeInterference` uses $\vec{k}_h$ consistently with Eq. (10) and
  Eq. (15).
- **`MRC_arxiv.tex:188` (`tab:example_chparams`)**: Row 4 prints index `3` a second time alongside
  amplitude $\alpha_4$; `tableExampleDirections` indexes all four vectors over `Fin 4`.
- **`MRC_arxiv.tex:248` (Eq. (17))**: Prints $e^{j\phi_{n,\vec{r}}}$ inside the first line of
  $\mathrm{Var}[X]$ where Eq. (15) and Eq. (18) use $\vec{k}_1$.
- **`MRC_arxiv.tex:305` (Eq. (31))**: Writes $\mathbb{E}[\lvert \beta_n^2\rvert]$ instead of
  $\mathbb{E}[\lvert \beta_n\rvert^2]$ (the two agree in $\mathbb{C}$ since $\lvert z^2\rvert = \lvert z\rvert^2$).
- **`MRC_arxiv.tex:473` (Eq. (48))**: Omits antenna subscript $n$ on $H'(f)$ in
  $H'(f) = H(f) - \alpha_{m'} e^{j\phi_{n,\vec{k}_{m'}}} e^{-j 2\pi f \tau_{m'}}$;
  `blockedCombinedChannelResponse_eq` formalizes the per-antenna subtraction and resulting combined
  channel shift $\alpha_{m'} e^{-j 2\pi f \tau_{m'}} F(\vec{k}_{m'})$.

## Source & Attribution

- **Title**: *Geometry and Wideband Performance of a Maximal Ratio Combining Beam*
- **Author(s)**: Andrea Bedin, Andrea Zanella
- **Copyright**: Copyright © 2023 Andrea Bedin, Andrea Zanella (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02824 (`arXiv:2309.02824v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv_2309_02824/` live inside `namespace Papers.arxiv_2309_02824`
and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Formalized analytical content**: All definitions, deterministic beam-geometry decompositions,
  effectiveness conditions, sidelobe interference moments and Gaussian approximation probabilities,
  wideband MRC channel power and noise variance derivations, average-signal-to-average-noise
  ratios (`ASANR`), single-direction beamforming comparisons via maximum-of-exponential order
  statistics (`H_M` and Euler–Mascheroni asymptotics), the `M = 1` single-path `3 dB` discrepancy,
  the multipath-blockage channel shift identity, amended statements and concrete counterexamples for
  source discrepancies (`## Formalization Notes`), Figure 1 orthogonal projection checks, Table 1 unit-direction
  verifications, and a joint non-vacuity witness on a canonical product probability space.
- **Empirical tables and plots**: Table 2 (`tab:sigmasULA`) reports Monte Carlo numerical values
  of the array parameter for uniform linear arrays, and Figures 2–5 (`fig:pattern_eff_example`,
  `fig:components`, `fig:SNRs`, `fig:snr_cdf`) display numerical evaluations of theoretical formulas
  and Monte Carlo simulations rather than symbolic theorems; the analytical formulas evaluated in
  those plots (`C_eff`, `P_ineff`, `Γ`, `Γ^(Sing)`, `H'(f)`) are all proved in the modules below.
- **Source discrepancies repaired**: Three algebraic/notational discrepancies in `MRC_arxiv.tex`
  (Eq. (2) projection sign, Eqs. (20)–(21) `a` vs. `a^2` scaling, and Eq. (26) cross-term delay
  phase) are documented with compiling standard-Lean-axioms counterexamples in
  [Formalization Notes](#formalization-notes) and proved in amended form.

## Module Structure

| Module | Paper Coverage (`MRC_arxiv.tex`) | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2309_02824/SystemModel.lean`](Papers/arxiv_2309_02824/SystemModel.lean) | Sec. 2 (Eqs. (1)–(4)), Fig. 1 (`fig:array`), Sec. 3 deterministic geometry (Eqs. (5)–(14)), Table 1 (`tab:example_chparams`) | `waveProjection_eq_starProjection`, `antennaPhase`, `channelResponse`, `mrcWeight_eq_sum`, `mrcArrayFactor_eq_sum_componentArrayFactor`, `norm_componentArrayFactor_le_one`, `componentArrayFactor_self`, `sidelobeInterference`, `IsEffectiveComponent`, `componentContribution_eq`, `figArray_projections`, `eq2_sign_discrepancy`, `norm_tableExampleDirections` |
| [`Papers/arxiv_2309_02824/BeamGeometryProb.lean`](Papers/arxiv_2309_02824/BeamGeometryProb.lean) | Sec. 3 probabilistic analysis (Eqs. (15)–(25)), Sec. 5 `C_eff` | `arrayParamSq`, `arrayParamSq_le_one`, `effectiveComponentCount`, `integral_sidelobeInterference_eq_zero`, `integral_norm_sq_sidelobeInterference_eq`, `eq20_arrayParam_sq_counterexample`, `prob_norm_ge_complexScalarRayleigh`, `prob_ineffective_gaussianApprox`, `effectiveComponentCount_eq_mul_one_sub_prob_ineffective` |
| [`Papers/arxiv_2309_02824/SingleDirectionBeam.lean`](Papers/arxiv_2309_02824/SingleDirectionBeam.lean) | Sec. 4.2 (Eqs. (37)–(47)) | `singleDirWeight`, `singleDirChannelResponse_eq`, `singleDirNoiseVariance_eq`, `integral_singleDir_noise_sq`, `cdf_max_expMeasure_one`, `max_expMeasure_one_eq_withDensity`, `integral_max_expMeasure_one_eq_harmonic`, `tendsto_harmonic_sub_log_gamma`, `integral_max_add_rest_expMeasure`, `singleDirASANRApprox_div`, `tendsto_singleDirASANRApprox_div_mrc`, `tendsto_singleDirASANR_exact_div_mrc` |
| [`Papers/arxiv_2309_02824/WidebandMRC.lean`](Papers/arxiv_2309_02824/WidebandMRC.lean) | Sec. 4.1 (Eqs. (26)–(36), `M = 1` remark), Eq. (46), Sec. 5 blockage Eq. (48) | `combinedChannelResponse_eq`, `combinedChannelResponse_delay_diff_counterexample`, `blockedCombinedChannelResponse_eq`, `integral_norm_sq_combinedChannelResponse_eq_split`, `integral_norm_sq_combinedChannelResponse_eq`, `integral_norm_sq_combinedNoise_eq`, `integral_norm_sq_mrcWeight`, `integral_mrcNoiseVariance`, `mrcASANR_eq_ratio`, `mrc_instantaneous_snr_one_path`, `singleDirASANRApprox_div_mrcASANR_eq`, `joint_wideband_mrc_model_witness` |
| [`Papers/arxiv_2309_02824/WidebandComparison.lean`](Papers/arxiv_2309_02824/WidebandComparison.lean) | Sec. 4.2 end-to-end wideband power & ASANR ratio (Eqs. (38), (41)–(47)) | `maxComponentIdx`, `measurable_maxComponentIdx`, `integral_norm_sq_singleDirChannelResponse_fixed_eq`, `integral_norm_sq_singleDirChannelResponse_eq`, `singleDirASANRExact`, `singleDirASANRExact_eq_ratio`, `singleDirASANRExact_div_mrcASANR_eq_ratio`, `singleDirASANRApprox_div_mrcASANR_eq_ratio`, `tendsto_singleDirASANR_channel_ratio`, `tendsto_singleDirASANRApprox_div_mrc_of_array`, `joint_singleDir_and_wideband_mrc_witness` |
| [`Papers/arxiv_2309_02824/`](Papers/arxiv_2309_02824/) | Root export umbrella | Re-exports all five modules above |

## Canonical Library Reuse

- **Euclidean geometry**: `EuclideanSpace ℝ (Fin d)` and `Submodule.starProjection` from Mathlib.
- **Complex Gaussian & Rayleigh laws**: `ProbabilityTheory.stdComplexGaussianMeasure`,
  `ProbabilityTheory.complexScalarRayleighLaw`, and `TauCeti.Probability.properComplexGaussianMeasure`.
- **Exponential, uniform & order-statistic distributions**: `ProbabilityTheory.expMeasure`,
  `TauCeti.Probability.uniformMeasure` (including `charFun_uniformMeasure`),
  `InformationTheory.maxOrderStatMeasure`, `TauCeti.Probability.quantile_expMeasure`, and
  `InformationTheory.integral_maxOrderStatMeasure_eq_integral_quantile`.
- **Harmonic numbers & Euler–Mascheroni constant**: `harmonic`,
  `Real.eulerMascheroniConstant`, and `Real.tendsto_harmonic_sub_log`.

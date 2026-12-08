# Near-Field Beamfocusing with Polarized Antennas (`arXiv:2311.18334v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, channel Gramian decompositions, matrix rank
and spectral characterizations, continuum eigenvalue approximations, certified numerical optima,
canonical water-filling capacity asymptotics, Gaussian AWGN precoding bridge, and far-field rank
collapse results of:

> Adrian Agustin and Xavier Mestre, *"Near-Field Beamfocusing with Polarized Antennas"*,
> `arXiv:2311.18334v1` (2023).

## Source & Attribution

- **Title**: Near-Field Beamfocusing with Polarized Antennas
- **Authors**: Adrian Agustin and Xavier Mestre (Information and Signal Processing for Intelligent
  Communications (ISPIC) Research Unit, Centre Tecnològic de Telecomunicacions de Catalunya
  (CTTC/iCERCA))
- **Copyright**: Copyright © 2023 Adrian Agustin and Xavier Mestre (retained under the source
  license)
- **Source**: https://arxiv.org/abs/2311.18334 (`arXiv:2311.18334v1`, submitted 2023-11-30)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided by its authors "as-is" and without
  warranties of any kind, as set forth in Section 5 of CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_18334/` and
  `Papers/arxiv-2311.18334/*.lean`) and companion documentation (`README.md`) are an AI-generated
  formalization adapted from the source preprint `arXiv:2311.18334v1`, translating and formalizing
  its mathematical definitions, lemmas, and proofs in Lean 4. No endorsement by or affiliation with
  the original authors or copyright holders is implied.

## Mathematical Scope

All declarations live inside `namespace Papers.arxiv_2311_18334` and are proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), using no external megatheorems and no
open-conjecture hypotheses:

- **Section II (System Model)**: Formalizes the $(2M+1)$-element uniform linear array (ULA) and
  single-element user equipment (UE) geometry (`eq:distance`), linking $r_m$ to the canonical
  `EuclideanSpace ℝ (Fin 3)` norm, the Green-function dipole channel matrix $\mathbf{H}_m$,
  transverse orthogonal projection matrix
  $\mathbf{P}_m = \mathbf{I} - \hat{\mathbf{r}}_m \hat{\mathbf{r}}_m^H$, near-field reactive matrix
  $\mathbf{\Psi}_m$ (`eq:channel_matrix_dipole`) with both a quantitative $O(1/r_m)$ decay bound
  and asymptotic convergence to $\mathbf{0}$ as $D \to \infty$, the polarization-restricted
  submatrices $\bar{\mathbf{H}}_m \in \mathbb{C}^{r_{\mathrm{pol}} \times t_{\mathrm{pol}}}$, the
  stacked XL-MIMO channel matrix $\mathbf{H}_{\mathrm{eq}}$, the baseband received signal model
  (`eq:signal_model`), and the standard circularly symmetric complex normal AWGN law
  $\mathbf{w} \sim \mathcal{CN}(\mathbf{0}, \mathbf{I})$ via canonical
  `TauCeti.Probability.properComplexGaussianMeasure`.
- **Section III (Rank of the Channel)**: Formalizes the channel Gramian
  $\mathbf{W} = \mathbf{H}_{\mathrm{eq}} \mathbf{H}_{\mathrm{eq}}^H$ (`eq:W_matrix`), the distance
  sums $\beta_0, \dots, \beta_4$ (`eq:beta_0`–`eq:beta_4`), the exact diagonal Gramian matrices for
  $(3, 3)$, $(3, 2)$, and $(2, 2)$ (`eq:HH_ULA_tripole_tripole`, `eq:HH_ULA_tripole_dipole`,
  `lm:dipole_dipole`), exact `Matrix.rank` theorems for $\mathbf{H}_{\mathrm{eq}}$ and $\mathbf{W}$
  (full rank $3$ for $(3, 3)$ and $(3, 2)$ with $M \ge 1$; rank $2$ for $M = 0$ and for $(2, 2)$),
  `Matrix.charpoly` and `Matrix.IsHermitian.eigenvalues` spectral links, exact antiderivatives and
  definite integrals, and general-sequence Riemann-sum and relative-ratio convergence as
  $M \to \infty$ with $M\Delta_T(M) \to \epsilon D$ for Lemmas III.1 (`lm:tripole_tripole`), III.2
  (`lm:tripole_dipole`), and III.3 (`lm:dipole_dipole`).
- **Section IV (Optimal ULA Size)**: Formalizes MIMO water-filling capacity via the canonical
  carrier `InformationTheory.waterfillCapacity`
  (`PaperLib.InformationTheory.MimoCapacity.Waterfilling`), unit-power matched-filter precoding
  achieving `equalPowerRate` and `InformationTheory.waterfillCapacity` directly from the Gaussian
  channel covariance `1 + A * Aᴴ`, exact spatial degrees of freedom (`eq:dof`, both ratio and
  logarithmic forms) linked to the exact Hermitian spectrum of $\mathbf{W}$, the high-SNR capacity
  decomposition $C = C_0(\rho, M, D) + \alpha(\epsilon)$ and asymptotic water-filling convergence
  on both continuum approximations and exact channel Gramian eigenvalues for $(3, 3)$, $(3, 2)$, and
  $(2, 2)$ (Lemma IV.1, `lm:Capacity_highSNR`, `eq:Capacity_highSNR`, `eq:alpha_3x3`–`eq:alpha_2x2`),
  certified uniqueness and 4-decimal bounds for the global maximizers
  $\epsilon^*_{3 \times 3} \in (0.90575, 0.90585)$,
  $\alpha^{3 \times 3}(\epsilon^*) \in (-0.77945, -0.77935)$,
  $\epsilon^*_{3 \times 2} \in (0.71435, 0.71445)$, and
  $\alpha^{3 \times 2}(\epsilon^*) \in (4.63385, 4.63395)$, strict decrease of $\alpha^{2 \times 2}$
  on $[0, \infty)$ with unique global maximum and $\epsilon \to 0^+$ limit
  $\alpha^{2 \times 2}(0) = 6$, optimal antenna spacing $\Delta_T^* = \epsilon^* D / M$
  (`eq:op_sep_antenna`), and far-field rank collapse to $2$ as $D \to \infty$ (Lemma IV.2,
  `lm:eigenvalues_FF`) across $(3, 3)$, $(3, 2)$, and $(2, 2)$ including rescaled Gramian
  water-filling convergence, active water-filling mode collapse to $2$, far-field DoF $= 2$, and
  quantitative mode-cutoff theorems.
- **Section V (Numerical Validation)**: Formalizes all analytical eigenvalue properties (i)–(iii)
  in Section V-A (both continuum and exact discrete eigenvalue comparisons, monotonicity in
  $\Delta_T$, and non-trivial interior maxima of the third eigenvalue) and the optimal ULA aperture
  length relations $L_{\mathrm{ULA}} = 2M\Delta_T^* = 2\epsilon^* D$ in Section V-B. The remaining
  content of Section V consists of numerical simulation plots (Figures 3–8).

## Formalization Notes

Three minor typographical discrepancies in `arXiv:2311.18334v1`
(`conference_101719.tex`) were identified and resolved with
compiling standard-Lean-axioms counterexamples, non-vacuity witnesses, and repaired statements
throughout all downstream modules:

1. **Bottom-right entry of $\mathbf{W}^{3 \times 2}$ in equation (15) (`eq:HH_ULA_tripole_dipole`,
   `conference_101719.tex:313-321`, `arXiv:2311.18334v1`)**:
   - *Printed statement*: The $(3, 3)$ entry (0-indexed `(2, 2)`) of $\mathbf{W}^{3 \times 2}$ is
     printed as $(\eta / (2\lambda))^2 D^2 \Delta_T^2 \beta_3$ instead of
     $(\eta / (2\lambda))^2 D^2 \Delta_T^2 \beta_4$, where
     $\beta_4 = \sum_{m=-M}^M m^2 r_m^{-6}$ is defined immediately below in `eq:beta_4`
     (`conference_101719.tex:328`) and used in Lemma III.2 (`lm:tripole_dipole`, line 358).
   - *Formalized counterexample & witness*:
     `Papers.arxiv_2311_18334.channelGramianReal_three_two_apply_two_two_eq_printed_iff`,
     `Papers.arxiv_2311_18334.channelGramianReal_three_two_ne_printed`, and
     `Papers.arxiv_2311_18334.exists_params_channelGramianReal_three_two_ne_printed`
     (`Papers/arxiv-2311.18334/GramianRank.lean`) verify on the Section V parameters ($M = 1$,
     $\eta = 1$, $\lambda = 1/10$, $\Delta_T = 2$, $D = 5$) that the true $(2, 2)$ entry differs
     from `printedGramian3x2Entry22`.
   - *Repaired formalization*: `Papers.arxiv_2311_18334.channelGramianReal_three_two_eq_diagonal`
     and `Papers.arxiv_2311_18334.channelGramian_three_two_eq_diagonal` use `gramian3x2Diag`
     with $(\eta / (2\lambda))^2 D^2 \Delta_T^2 \beta_4$.

2. **Positive-part notation $[z]^+$ in Section IV (`conference_101719.tex:393-399`,
   `arXiv:2311.18334v1`)**:
   - *Printed statement*: Line 399 writes $[z]^+ = \mathrm{min}(0, z)$ rather than
     $[z]^+ = \max(0, z)$ following the water-filling achievable rate formula on line 394. With
     $\min(0, z)$, every active mode $\lambda_n \ge \gamma > 0$ receives zero power and yields
     zero achievable rate for all $\rho > 0$.
   - *Formalized counterexample & witness*:
     `Papers.arxiv_2311_18334.printedAchievableRate_eq_zero_of_le` and
     `Papers.arxiv_2311_18334.exists_pos_printedAchievableRate_eq_zero`
     (`Papers/arxiv-2311.18334/HighSnrCapacity.lean`).
   - *Repaired formalization*: `Papers.arxiv_2311_18334.posPart` ($\max(0, z)$),
     `Papers.arxiv_2311_18334.achievableRate_eq_waterfill_form`, and
     `Papers.arxiv_2311_18334.waterfillCapacity_eq_unitPower_achievableRate` connect directly to
     canonical `InformationTheory.waterfillCapacity`.

3. **$(2 \times 2)$ high-SNR aperture gain constant $\alpha(M\Delta_T^*/D)$ in Lemma IV.1
   (`lm:Capacity_highSNR`, `conference_101719.tex:424-430,453-457`, `arXiv:2311.18334v1`)**:
   - *Printed statement*: Line 428 prints the $(2 \times 2)$ branch of $\alpha(M\Delta_T^*/D)$ as
     $\approx 0$ (alongside $\Delta_T^* \approx 0$ on line 438). However, equation (29)
     (`eq:alpha_2x2`, line 454) defines
     $\alpha^{2 \times 2}(\epsilon) = \log_2(8\zeta(3\zeta + (3\epsilon^2 + 5)/(\epsilon^2 + 1)^2))$,
     which converges as $\epsilon \to 0^+$ to $\alpha^{2 \times 2}(0) = \log_2(64) = 6$ (matching
     the vertical-axis intercept in Figure 2, `fig:optimal_alpha`).
   - *Formalized counterexample & limits*:
     `Papers.arxiv_2311_18334.alpha2x2_zero`,
     `Papers.arxiv_2311_18334.alpha2x2_zero_ne_zero`,
     `Papers.arxiv_2311_18334.tendsto_alpha2x2_zero`,
     `Papers.arxiv_2311_18334.tendsto_alpha2x2_raw_nhdsWithin_zero`,
     `Papers.arxiv_2311_18334.strictAntiOn_alpha2x2`, and
     `Papers.arxiv_2311_18334.alpha2x2_lt_six_of_pos`
     (`Papers/arxiv-2311.18334/HighSnrCapacity.lean`).

## Section-to-Module Mapping

| Paper Section | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Section II & Section III setup (`eq:distance`, `eq:channel_matrix_dipole`, `eq:signal_model`, `eq:W_matrix`, `eq:beta_0`–`eq:beta_4`) | `Papers/arxiv-2311.18334/SystemModel.lean` | `posVec`, `elemDist`, `elemDist_eq_euclideanNorm`, `unitPropVec`, `projMatrix`, `reactiveMatrix`, `norm_reactiveMatrix_le`, `tendsto_reactiveMatrix_atTop`, `elemChannelMatrix`, `equivChannelMatrix`, `receivedSignal`, `channelGramian`, `channelGramian_eq_sum`, `beta0`–`beta4`, `apertureRatio` |
| Section III, Section IV & Section V-A (`approxEig*`, `alpha*`, properties (i)–(iii)) | `Papers/arxiv-2311.18334/ApproxEigenvalues.lean` | `zeta`, `approxEig3x3First`–`approxEig2x2Second`, `alpha3x3`–`alpha2x2`, `approxEig3x2Second_le_approxEig3x3Second`, `approxEig3x3_strict_order`, `approxEig3x2_strict_order`, `strictAntiOn_approxEig3x3First`, `strictAntiOn_approxEig3x3Second`, `strictAntiOn_approxEig3x2Second`, `exists_isMaxOn_approxEig3x3Third`, `exists_isMaxOn_approxEig3x2Third`, `approxEig_spacing_monotonicity_and_max` |
| Section III & Section V-A (`eq:HH_ULA_tripole_tripole`, `eq:HH_ULA_tripole_dipole`, `lm:dipole_dipole`, exact rank & spectrum, discrete properties (i)–(iii)) | `Papers/arxiv-2311.18334/GramianRank.lean` | `channelGramian_three_three_eq_diagonal`, `channelGramian_three_two_eq_diagonal`, `channelGramian_two_two_eq_diagonal`, `channelGramianReal_three_two_ne_printed`, `exists_params_channelGramianReal_three_two_ne_printed`, `rank_equivChannelMatrix_three_three_eq_three`, `rank_equivChannelMatrix_three_three_zero_eq_two`, `rank_equivChannelMatrix_three_two_eq_three`, `rank_equivChannelMatrix_two_two_eq_two`, `charpoly_channelGramian_*`, `exists_equiv_eigenvalues_channelGramian_*`, `gramian3x3Diag_zero_eq_gramian3x2Diag_zero`, `gramian3x2Diag_one_lt_gramian3x3Diag_one`, `strictAntiOn_gramian*`, `exists_isMaxOn_gramian3x3Diag_two`, `exists_isMaxOn_gramian3x2Diag_two` |
| Lemmas III.1–III.3 (`lm:tripole_tripole`, `lm:tripole_dipole`, `lm:dipole_dipole`) | `Papers/arxiv-2311.18334/ContinuumLimits.lean` | `antiderivBeta0`–`antiderivBeta4`, `approxBeta0`–`approxBeta4`, `approxEig3x3First_eq_of_approxBeta`–`approxEig2x2Second_eq_of_approxBeta`, `tendsto_riemannSum_seq`, `tendsto_gramian3x3Diag_sub_approxEig3x3Vec_seq`–`tendsto_gramian2x2Diag_sub_approxEig2x2Vec_seq`, `tendsto_gramian3x3Diag_div_approxEig3x3Vec_seq`–`tendsto_gramian2x2Diag_div_approxEig2x2Vec_seq` |
| Lemma IV.1 numerical optima (`lm:Capacity_highSNR`, `eq:op_sep_antenna`) | `Papers/arxiv-2311.18334/OptimalBounds.lean` | `existsUnique_isMaxOn_alpha3x3`, `isMaxOn_alpha3x3_bounds`, `exists_isMaxOn_alpha3x3_certified`, `existsUnique_isMaxOn_alpha3x2`, `isMaxOn_alpha3x2_bounds`, `exists_isMaxOn_alpha3x2_certified` |
| Section IV & Section V-B (`eq:dof`, `lm:Capacity_highSNR`, `eq:Capacity_highSNR`, `eq:op_sep_antenna`, `eq:alpha_3x3`–`eq:alpha_2x2`) | `Papers/arxiv-2311.18334/HighSnrCapacity.lean` | `waterfillCapacity_channelGramian_*`, `waterfillCapacity_eq_unitPower_achievableRate`, `tendsto_waterfillDoF_atTop`, `tendsto_nearFieldDoF_*_atTop`, `tendsto_nearFieldDoF_*_log_atTop`, `printedAchievableRate_eq_zero_of_le`, `exists_pos_printedAchievableRate_eq_zero`, `achievableRate_eq_waterfill_form`, `highSnrRate*_eq_baseRate*_add_alpha*`, `tendsto_waterfillCapacity*_sub_highSnr_atTop`, `tendsto_waterfillCapacity_channelGramian*_sub_highSnr_atTop`, `alpha2x2_zero`, `tendsto_alpha2x2_raw_nhdsWithin_zero`, `strictAntiOn_alpha2x2`, `optimalSpacing`, `ulaLength`, `ulaLength_optimalSpacing` |
| Section II AWGN signal model (`eq:signal_model`) & Section IV precoding | `Papers/arxiv-2311.18334/GaussianChannel.lean` | `awgnMeasure`, `receivedSignal_hasLaw`, `receivedSignal_hasLaw_of_nonneg`, `gaussianMimoRate`, `gaussianMimoRate_eq_sum_eigenvalues`, `matchedFilterPrecoder`, `trace_matchedFilterPrecoder_waterfill`, `gaussianMimoRate_matchedFilterPrecoder_equalPower`, `gaussianMimoRate_matchedFilterPrecoder_waterfill`, `gaussianMimoRate_channelGramian_three_three`, `gaussianMimoRate_channelGramian_three_two`, `gaussianMimoRate_channelGramian_two_two` |
| Lemma IV.2 (`lm:eigenvalues_FF`) | `Papers/arxiv-2311.18334/FarField.lean` | `tendsto_mul_sq_approxEig*_atTop`, `tendsto_approxEig*_div_first_atTop`, `rank_farFieldLimitMatrix*`, `tendsto_mul_sq_channelGramian*_atTop`, `tendsto_waterfillCapacity_mul_sq_channelGramian_*_atTop`, `eventually_activeModes_mul_sq_channelGramian_*_eq_two`, `tendsto_farFieldDoF_*_atTop`, `eventually_mode_cutoff_*` |
| Paper Umbrella | `Papers/arxiv_2311_18334/` | Re-exports all eight modules |

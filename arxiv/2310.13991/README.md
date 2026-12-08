# An $M$-ary Concentration Shift Keying with Common Detection Thresholds For Multitransmitter Molecular Communication

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical channel model, closed-form release-concentration and common-threshold derivations, comparative statics, time-complexity asymptotics, and Gaussian symbol error probability analysis of Shitiri and Cho (`arXiv:2310.13991v2`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record localized typographical and notation discrepancies observed in the compiled LaTeX source `main.tex` of Ethungshan Shitiri and Ho-Shin Cho, *"An $M$-ary Concentration Shift Keying with Common Detection Thresholds For Multitransmitter Molecular Communication"* (`arXiv:2310.13991v2`, DOI `10.1109/JIOT.2024.3359999`), together with how each item is handled in the Lean 4 formalization.

### 1. Display Typo ($4D - i t_{\mathrm{sym}}$ vs. $4D\,i\,t_{\mathrm{sym}}$) in Eq. (6) (`\label{eq_Nrx_ISI}`, `main.tex:241`)

- **Source statement (`main.tex:234-245`)**: In the multi-line derivation of the expected inter-symbol interference $\mathcal{E}_{\mathrm{isi}}$, line 238 writes
  $$\mathcal{E}_{\mathrm{isi}} = \bar{Q} \sum_{i=2}^{k+1} \frac{1}{y_{\max} - y_{\min}} \int_{y_{\min}}^{y_{\max}} \left(F_{\mathrm{hit}}(y, i t_{\mathrm{sym}}) - F_{\mathrm{hit}}(y, (i - 1) t_{\mathrm{sym}})\right) dy,$$
  but line 241 expands the integrand as
  $$\frac{r}{y + r}\left(\mathrm{erfc}\!\left(\frac{y}{\sqrt{4D - i t_{\mathrm{sym}}}}\right) - \mathrm{erfc}\!\left(\frac{y}{\sqrt{4D(i - 1) t_{\mathrm{sym}}}}\right)\right).$$
- **Note**: Line 241 writes $4D - i t_{\mathrm{sym}}$ (with a minus sign) in place of the product $4D\,i\,t_{\mathrm{sym}}$ required by Eq. (2) (`\label{eq_Fhitt}`, `main.tex:192`) and Eq. (3) (`\label{eq_CIR}`, `main.tex:197`). Because $F_{\mathrm{hit}}(y, t) = \frac{r}{y + r} \mathrm{erfc}(y / \sqrt{4 D t})$ is strictly increasing in $t$ (since $\mathrm{erfc}$ is strictly decreasing), the true difference in line 238 is
  $$F_{\mathrm{hit}}(y, i t_{\mathrm{sym}}) - F_{\mathrm{hit}}(y, (i - 1) t_{\mathrm{sym}}) = \frac{r}{y + r}\left(\mathrm{erfc}\!\left(\frac{y}{\sqrt{4 D i t_{\mathrm{sym}}}}\right) - \mathrm{erfc}\!\left(\frac{y}{\sqrt{4 D (i - 1) t_{\mathrm{sym}}}}\right)\right) > 0.$$
  Replacing $4D\,i\,t_{\mathrm{sym}}$ by $4D - i t_{\mathrm{sym}}$ on line 241 shrinks the first radicand below $4D(i - 1)t_{\mathrm{sym}}$ on Table I parameters (even while both radicands remain positive), making the literal displayed integrand strictly negative (`< 0`), and makes the radicand nonpositive for larger $i$.
- **Formalization resolution**:
  - `Papers.arxiv_2310_13991.eq_Nrx_ISI_display_integrand_neg_counterexample` in `Papers/arxiv_2310_13991/SignalModel.lean` formally proves (under standard Lean axioms) on valid Table I parameters ($r = 5$, $D = 79.4$, $t_{\mathrm{sym}} = 21.12$, $y = 6$, $i = 2$) that both square-root radicands $4D - i t_{\mathrm{sym}}$ and $4D(i - 1)t_{\mathrm{sym}}$ are strictly positive, the literal displayed integrand on line 241 is strictly negative (`< 0`), and `channelImpulseResponse 5 79.4 21.12 6 2 > 0`.
  - `channelImpulseResponse_eq_erfc_sub`, `channelImpulseResponse_pos` (`Papers/arxiv_2310_13991/DiffusionChannel.lean`), and `sum_integral_prod_isi_eq_expectedISI` (`Papers/arxiv_2310_13991/SignalModel.lean`) formalize the exact expression $h(y, i) = F_{\mathrm{hit}}(y, i t_{\mathrm{sym}}) - F_{\mathrm{hit}}(y, (i - 1) t_{\mathrm{sym}}) > 0$ from Eq. (3) and line 238.

### 2. Value Extrema ($\max_k$ / $\min_k$) vs. $\operatorname{argmax}_k$ / $\operatorname{argmin}_k$ in Eq. (14) (`\label{eq_ini_ConditionCSK-CT}`, `main.tex:307`)

- **Source statement (`main.tex:307`)**:
  $$\underset{k}{\operatorname{argmax}}\,\mathcal{E}_{\mathrm{tot}|Q_j, y_k} \le \tau_j \le \underset{k}{\operatorname{argmin}}\,\mathcal{E}_{\mathrm{tot}|Q_{j+1}, y_k},\ \forall k \in K.$$
- **Note**: $\operatorname{argmax}_k$ and $\operatorname{argmin}_k$ denote optimizing transmitter indices $k$, whereas $\tau_j$ and the signal-strength bounds $\mathcal{E}_{\mathrm{tot}|Q_j, y_{\min}}$, $\mathcal{E}_{\mathrm{tot}|Q_{j+1}, y_{\max}}$ in Eqs. (15a)–(15b) (`\label{eq_approx}`, `main.tex:312-313`) are real-valued molecule counts. Thus the intended extrema are the maximum and minimum signal values $\max_k \mathcal{E}_{\mathrm{tot}|Q_j, y_k}$ and $\min_k \mathcal{E}_{\mathrm{tot}|Q_{j+1}, y_k}$.
- **Formalization resolution**: `sup'_conditionalTotalSignal_eq_yMin`, `inf'_conditionalTotalSignal_eq_yMax` (`Papers/arxiv_2310_13991/ConcentrationRatio.lean`), `sup'_le_cskctThreshold_and_cskctThreshold_le_inf'`, and `sup'_le_cskctThreshold_and_cskctThreshold_le_inf'_of_limits_le` (`Papers/arxiv_2310_13991/CommonThresholds.lean`) formalize the exact finite supremum (`Finset.sup'`) and infimum (`Finset.inf'`) bounds over any nonempty finite set of transmitters with distances in $[y_{\min}, y_{\max}]$.

### 3. Threshold Index Range $j \in \{0, \ldots, M - 2\}$ vs. "$j \in M$" and "$\tau_{M-1}$" (`main.tex:403, 454`)

- **Source statement (`main.tex:403, 454`)**: Section II (`main.tex:138`) and Eq. (26) (`\label{eq_detectionrule}`, `main.tex:500-503`) define $M - 1$ thresholds $\tau_0, \ldots, \tau_{M-2}$ for $M$ symbols. Line 403 writes "$\forall j \in M$" as shorthand for $j \in \{0, \ldots, M - 2\}$, and line 454 writes "around $\tau_{M-1}$" when discussing $M = 4$ (where the highest threshold is $\tau_2 = \tau_{M-2}$).
- **Formalization resolution**: Threshold separation, ordering, and limit-matching theorems across `Papers/arxiv_2310_13991/ReleaseConcentrations.lean`, `Papers/arxiv_2310_13991/CommonThresholds.lean`, `Papers/arxiv_2310_13991/ErrorProbability.lean`, and `Papers/arxiv_2310_13991/PerformanceProperties.lean` (including `table_intendedDomain_joint_nonvacuity`) index threshold and limits-spacing bounds explicitly over $j + 1 < M$ (i.e., $0 \le j \le M - 2$).

### 4. Exact Real-Valued Release Concentrations vs. Nearest-Integer Rounding (`main.tex:361-363, 398`)

- **Source statement (`main.tex:361-363, 398`)**: Eq. (23) defines $Q_j = Q_0 (\Gamma^j)^\rho$ for $\rho \in \mathbb{R}_{\ge 1}$, while `main.tex:363` remarks that non-integer values of $Q_j$ may be rounded to the nearest integer in hardware implementations (as in the rounded integer columns of Table II).
- **Formalization resolution**: `scaledReleaseConc` (`Papers/arxiv_2310_13991/ReleaseConcentrations.lean`) and `limitsSpacing_scaledReleaseConc` (`Papers/arxiv_2310_13991/CommonThresholds.lean`) formalize the exact closed-form real expression $Q_j = Q_0 (\Gamma^j)^\rho$, under which the limit-matching identity at $\rho = 1$ (`conditionalTotalSignal_yMin_eq_yMax_of_rho_eq_one`) and the closed-form limits spacing $\Delta_j = Q_0 h(y_{\min}, 1) (\Gamma^j)^\rho (\Gamma^{\rho - 1} - 1)$ hold identically without rounding error.

## Source & Attribution

- **Title**: *An $M$-ary Concentration Shift Keying with Common Detection Thresholds For Multitransmitter Molecular Communication*
- **Author(s)**: Ethungshan Shitiri, Ho-Shin Cho
- **Copyright**: Copyright © 2023 Ethungshan Shitiri, Ho-Shin Cho (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13991 (`arXiv:2310.13991v2`); DOI: https://doi.org/10.1109/JIOT.2024.3359999; arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Module Structure

All declarations live inside `namespace Papers.arxiv_2310_13991` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **`Papers/arxiv_2310_13991/DiffusionChannel.lean`** (Section III and Section III-A, Eqs. (1)–(3)):
   - Transmitter-receiver distance modeled directly via `TauCeti.Probability.uniformMeasure` and density `TauCeti.Probability.uniformPDFReal` on $(y_{\min}, y_{\max}]$ (`intervalIntegral_uniformPDFReal`, `integral_uniformMeasure_eq_intervalIntegral`).
   - Three-dimensional free-diffusion hitting rate $f_{\mathrm{hit}}(y, t)$ and cumulative hit fraction $F_{\mathrm{hit}}(y, t) = \frac{r}{y + r} \mathrm{erfc}(y / \sqrt{4 D t})$ (`hittingRate`, `cumulativeHitFraction`), linked by differentiation (`hasDerivAt_cumulativeHitFraction`), proper Fundamental Theorem of Calculus (`intervalIntegral_hittingRate_eq_sub`), and improper Lebesgue integral derivation on $(0, t]$ (`integrableOn_hittingRate_Ioc`, `setIntegral_hittingRate_Ioc_eq_cumulativeHitFraction`).
   - Strict monotonicity in $t$, strict antitonicity in $y$, steady-state capture limit $\frac{r}{y + r}$ (`tendsto_cumulativeHitFraction_atTop`), channel impulse response $h(y, i)$ (`channelImpulseResponse`), $[0, 1]$ bounds, and telescoping cumulative sums (`sum_channelImpulseResponse_Icc_one`, `sum_channelImpulseResponse_Icc_two`).

2. **`Papers/arxiv_2310_13991/SignalModel.lean`** (Sections III-B, III-C, and III-D, Eqs. (4)–(11b)):
   - Average release concentration $\bar{Q}$ and spatially averaged CIR $\mathcal{H}[i]$, bridged directly to `ProbabilityTheory.uniformOn (Finset.range M : Set ℕ)` (`avgReleaseConc_eq_integral_uniformOn`) and `TauCeti.Probability.uniformMeasure` (`avgCIR_eq_integral_uniformMeasure`, `integrable_channelImpulseResponse_uniformMeasure`).
   - Expected received signal $\mathcal{E}_{\mathrm{sig}}$, expected inter-symbol interference $\mathcal{E}_{\mathrm{isi}}$, and total expected signal $\mathcal{E}_{\mathrm{tot}}$, derived via product-measure Bochner integration (`integrable_prod_receivedSignal`, `integral_prod_receivedSignal_eq_expectedReceivedSignal`, `integrable_prod_isi`, `sum_integral_prod_isi_eq_expectedISI`).
   - Formal counterexample proving that the literal Eq. (6) display integrand at `main.tex:241` is strictly negative on valid Table I parameters (`eq_Nrx_ISI_display_integrand_neg_counterexample`), while `channelImpulseResponse` is strictly positive.
   - Binomial absorption moments grounded in `ProbabilityTheory.binomial` (`integral_id_binomial_cir`, `variance_binomial_cir`, `integral_id_binomial_avgCIR`, `variance_binomial_avgCIR`), conditional means and variances, and the Gaussian channel measure `receivedSignalGaussianLaw` (`ProbabilityTheory.gaussianReal`, `integral_id_receivedSignalGaussianLaw`, `variance_id_receivedSignalGaussianLaw`).

3. **`Papers/arxiv_2310_13991/ConcentrationRatio.lean`** (Section IV-A, Section IV-B1, and Remark 1):
   - Transmitter-specific conditional signal strength $\mathcal{E}_{\mathrm{tot}|Q_j, y_k}$ and benchmark CSK thresholds $\tau_{k, j}$ (`conditionalTotalSignal`, `benchmarkThreshold`), with finite-network extremal identities (`sup'_conditionalTotalSignal_eq_yMin`, `inf'_conditionalTotalSignal_eq_yMax`).
   - Boundary channel impulse response ratio $\Gamma = h(y_{\min}, 1) / h(y_{\max}, 1) > 1$ (`concentrationRatio`, `one_lt_concentrationRatio`) and limit-matching equivalence (`conditionalTotalSignal_yMax_succ_eq_yMin_iff`).
   - Sharp Gaussian tail bound $\mathrm{erfc}(x) < \exp(-x^2) / (\sqrt{\pi}\,x)$ (`erfc_lt_exp_div_sqrt_pi_mul`, proved via `TauCeti.Real.erfc_lt_erfcAsympSum_odd` from `PaperLib.Analysis.SpecialFunctions.ErfcAsymptotics`) and Remark 1 comparative statics (`strictMonoOn_concentrationRatio_yMax`, `strictAntiOn_concentrationRatio_yMin`, `strictAntiOn_concentrationRatio_tSym`, `tendsto_concentrationRatio_tSym_atTop`, `steadyStateRatio_lt_concentrationRatio`).

4. **`Papers/arxiv_2310_13991/ReleaseConcentrations.lean`** (Section IV-B1, Eqs. (18a)–(23)):
   - Unscaled ($Q_j = Q_0 \Gamma^j$) and $\rho$-scaled ($Q_j = Q_0 (\Gamma^j)^\rho$) release concentrations (`unscaledReleaseConc`, `scaledReleaseConc`).
   - Structural derivations from the limit-signal inequalities `(18b) → (18a)` (`strictMono_of_limits_le`), uniqueness derivation of Eq. (22) from exact limit matching (`eq_unscaledReleaseConc_of_limit_matching`, `limit_matching_iff_eq_unscaledReleaseConc`), admissibility for $\rho \ge 1$ (`scaledReleaseConc_satisfies_Qcondition`, `conditionalTotalSignal_yMin_lt_yMax_of_one_lt_rho`), and failure of distance-independent benchmark release concentrations under Eq. (18b) (`not_limit_le_of_div_lt_concentrationRatio`, `benchmarkCSK_table_violates_Qcondition`).

5. **`Papers/arxiv_2310_13991/CommonThresholds.lean`** (Section IV-B2, Remark 2, and Section VI):
   - CSK-CT common detection thresholds $\tau_j$ (`cskctThreshold`), general-$Q$ separation and common-threshold existence (`cskctThreshold_separates_of_limits_le`, `exists_commonThreshold_of_limits_le`), uniform separation across all transmitter distances $y_m \in [y_{\min}, y_{\max}]$ for $j + 1 < M$ (`sup'_le_cskctThreshold_and_cskctThreshold_le_inf'`), closed-form ISI-free power (`cskctThreshold_isiFree_eq_rpow`), strict ordering $\tau_0 < \tau_1 < \cdots$ (`strictMono_cskctThreshold`), strict monotonicity in $\rho$ (`strictMonoOn_cskctThreshold_rho`) and $y_{\max}$ (`strictMonoOn_scaledReleaseConc_yMax`, `strictMonoOn_isiFree_cskctThreshold_yMax`), and strict growth with modulation order $M$ under ISI (`cskctThreshold_lt_of_modulation_order_lt`, `cskctThreshold_scaledReleaseConc_lt_of_modulation_order_lt`).
   - Closed-form limits spacing $\Delta_j = Q_0 h(y_{\min}, 1) (\Gamma^j)^\rho (\Gamma^{\rho - 1} - 1)$ (`limitsSpacing_scaledReleaseConc`) and Remark 2 comparative statics in $\rho$, $\Gamma$, $y_{\max}$, $y_{\min}$, and index $j$ (`strictMonoOn_limitsSpacing_rho`, `strictMonoOn_limitsSpacing_scaledReleaseConc_gamma`, `strictMonoOn_limitsSpacing_gamma_closedForm`, `strictMonoOn_limitsSpacing_yMax`, `strictAntiOn_limitsSpacing_yMin`, `strictMono_limitsSpacing_index`).

6. **`Papers/arxiv_2310_13991/TimeComplexity.lean`** (Section V-A):
   - Threshold and CIR evaluation counts (`cskctThresholdCount`, `benchmarkThresholdCount`, `cskctCIRCount`, `benchmarkCIRCount`) and $\mathcal{O}$ / $\Theta$ asymptotic complexity bounds in transmitter count $K$, modulation order $M$, and joint parameter $n$ (`isTheta_cskctThresholdCount_transmitters`, `isTheta_benchmarkThresholdCount_transmitters`, `isTheta_cskctThresholdCount_symbols`, `isTheta_cskctThresholdCount_joint`, `isTheta_benchmarkThresholdCount_joint`, `isTheta_cskctCIRCount_transmitters`, `isTheta_benchmarkCIRCount_transmitters`).

7. **`Papers/arxiv_2310_13991/ErrorProbability.lean`** (Section V-B, Eqs. (26)–(29)):
   - Measurable pairwise-disjoint symbol detection regions partitioning $\mathbb{R}$ (`detectionRegion`, `disjoint_detectionRegion`, `iUnion_detectionRegion_eq_univ`) and threshold symbol decoder (`decodeSymbol`, `decodeSymbol_eq_iff_mem_detectionRegion`).
   - Gaussian tail error and canonical `ProbabilityTheory.gaussianQ` equivalence (`gaussianTailError`, `gaussianTailError_eq_gaussianQ`), closed-form symbol error probability $P_{e, k}(S_j)$ (`symbolErrorProb`), measure-theoretic Gaussian identity (`gaussianReal_compl_detectionRegion_eq_symbolErrorProb`), and per-transmitter and total error probabilities (`transmitterErrorProb`, `totalErrorProb`).

8. **`Papers/arxiv_2310_13991/PerformanceProperties.lean`** (Section VI, Tables I–II):
   - Unit-spaced multitransmitter distance grid and exact bridge to the continuous uniform distribution mean (`avg_gridTransmitterDistance_eq_averageDistance`, `integral_id_uniformMeasure_eq_averageDistance`, `avg_gridTransmitterDistance_eq_integral_uniformMeasure`).
   - End-to-end $(0, 1)$ total error probability bounds (`cskct_totalErrorProb_mem_Ioo`) and full ISI-free ($k = 0$) strict antitonicity in $\rho \in [1, \infty)$ across all symbols $j < M$, all transmitter distances $y_m \in [y_{\min}, y_{\max}]$, per-transmitter error probabilities, and network-wide total error probabilities (`strictAntiOn_isiFree_symbolErrorProb_rho`, `strictAntiOn_isiFree_transmitterErrorProb_rho`, `strictAntiOn_isiFree_totalErrorProb_rho`).
   - Concrete Table I and Table II operating-grid verification (`table_gridTransmitterCount_eq`, `table_averageDistance_eq`, `table_isiFree_totalErrorProb_strictAntiOn_rho`, `table_intendedDomain_joint_nonvacuity`).

9. **`Papers/arxiv_2310_13991/PerformanceAsymptotics.lean`** (Sections IV-B2, V-B, and VI):
   - End-to-end Gaussian decoding-error equivalences linking `ProbabilityTheory.gaussianReal`, `decodeSymbol`, `symbolErrorProb`, and `totalErrorProb` (`cskct_gaussianReal_decodeSymbol_ne_eq_symbolErrorProb`, `cskct_totalErrorProb_eq_avg_gaussianReal`).
   - Strict decrease of worst-case lower- and upper-limit Gaussian boundary tail errors across threshold indices $\tau_0, \ldots, \tau_{M-2}$ for all $k \ge 0$ (`strictAnti_boundaryLowerTailError_index`, `strictAnti_boundaryUpperTailError_index`).
   - Long-symbol-period ($t_{\mathrm{sym}} \to \infty$) steady-state convergence for release concentrations, limits spacings, ISI-free common thresholds, symbol error probabilities, and total error probability (`tendsto_scaledReleaseConc_tSym_atTop`, `tendsto_isiFree_limitsSpacing_tSym_atTop`, `tendsto_isiFree_cskctThreshold_tSym_atTop`, `tendsto_isiFree_symbolErrorProb_tSym_atTop`, `tendsto_isiFree_totalErrorProb_tSym_atTop`).

10. **`Papers/arxiv_2310_13991/`**:
    - Root umbrella module importing and re-exporting all nine formalization modules above.

### Scope Notes

- In Section VI, the paper plots numerical quadrature / Monte Carlo curves for $P_e$ versus $\bar{d}$, $\rho$, and $t_{\mathrm{sym}}$ (Figures 9–13) and displays rounded decimal values in Table II; the analytical model, uniform-grid identities, full ISI-free monotonicity in $\rho$, and joint parameter-regime properties underlying Section VI are formalized in Lean, while Monte Carlo simulation plots and rounded floating-point table printouts are not re-implemented numerically.
- See `## Formalization Notes` for localized typographical and notation discrepancies identified in `arXiv:2310.13991v2` (including the formally verified counterexample `Papers.arxiv_2310_13991.eq_Nrx_ISI_display_integrand_neg_counterexample` for `main.tex:241`).

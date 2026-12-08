# Formalization of `arXiv:2308.04418v1`: Near-Field 6G Terahertz Bandwidth Bounds

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, Fraunhofer geometry, and far-field bandwidth limits for stationary and mobile terahertz (THz) communication links from Vitaly Petrov, Josep Miquel Jornet, and Arjun Singh, *"Near-field 6G Networks: Why Mobile Terahertz Communications MUST Operate in the Near Field"* (`arXiv:2308.04418v1`).

## Scope

All declarations live strictly inside `namespace Papers.arxiv_2308_04418` and are formally verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems or conjecture axioms.

The formalization covers all analytical results in Sections 2, 3.1, 3.2, 4, Figures 1 and 5, and Appendix A (Equations (1)–(21)) of `mobile_near_field_theory_43_arxiv.tex`, reusing `EuclideanSpace ℝ (Fin 3)` and canonical radio-propagation primitives from `PaperLib.InformationTheory.RadioPropagation.{Decibel, SlantPath}` (`wavelength`, `apertureGain`, `friisReceivedWatts`, `thermalNoiseWatts`, `toDecibel`, `fromDecibel`, `amplitudeToDecibel`, `wattsToDBm`, `dBmToWatts`). Numerical simulation figures (Figures 2, 3, and 4 / Plots 1–7) are graphical visualizations of the closed-form bandwidth and transmit-power laws; the exact equations, monotonicity properties, and key boundary values plotted in Section 4 are formalized.

## Formalization Notes

Source: Vitaly Petrov, Josep Miquel Jornet, and Arjun Singh, *Near-field 6G Networks: Why Mobile Terahertz Communications MUST Operate in the Near Field*, `arXiv:2308.04418v1` (`mobile_near_field_theory_43_arxiv.tex`).

None.

## Source & Attribution

- **Title**: *Near-field 6G Networks: Why Mobile Terahertz Communications MUST Operate in the Near Field*
- **Author(s)**: Vitaly Petrov, Josep Miquel Jornet, Arjun Singh
- **Copyright**: Copyright © 2023 Vitaly Petrov, Josep Miquel Jornet, Arjun Singh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04418 (`arXiv:2308.04418v1`); arXiv cs.NI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Coverage |
|:--- |:--- |
| `Papers/arxiv_2308_04418/` | Top-level umbrella re-exporting all submodules |
| `Papers/arxiv_2308_04418/SystemModel.lean` | Coaxial square-array sets in `EuclideanSpace ℝ (Fin 3)`, Fraunhofer thresholds, Conditions 1–2, bandwidth & power formulas |
| `Papers/arxiv_2308_04418/FraunhoferGeometry.lean` | Appendix A & Fig. 5 extremal ray lengths, $\pi/8$ phase discrepancy, exact vs. high-frequency Fraunhofer threshold, single-array reduction |
| `Papers/arxiv_2308_04418/StationaryBounds.lean` | Section 3.1 SNR monotonicity, quadratic discriminant & Vieta root positivity, frequency invariance, symmetric array uniqueness, stationary limit |
| `Papers/arxiv_2308_04418/MobileBounds.lean` | Section 3.2 fixed-$D_2^{(\max)}$ & $(M, L)$ mobile bounds, penalty factorization, power inversion, Section 4 scaling/numerical bounds, non-vacuity |

## Source-to-Lean Correspondence

- **Section 2 & Fig. 1** (`\ref{sec:system_model}`, `\ref{fig:setup}`): `txArray`, `rxArray`, `squareArrayGain`, `farFieldSNR`, `mobilityPenalty`, `antennaAsymmetryPenalty`.
- **Appendix A & Fig. 5** (`\ref{app:fraunhofer_distance_array}`, `\ref{fig:app_a_1}`, Eqs. (17)–(21)):
  - Shortest and longest ray lengths: `sInf_rayLengths_eq`, `sSup_rayLengths_eq`, `longestRay_eq_arrayDiagonal`, `longestRay_eq_sqrt`.
  - Exact $\pi/8$ phase-discrepancy criterion: `phaseDiscrepancy_le_pi_div_eight_iff_path_diff`, `fraunhofer_exact_quadratic_iff`, `fraunhofer_exact_threshold_iff`.
  - High-frequency approximation and single-array specialization: `fraunhofer_approx_excess`, `fraunhofer_approx_sufficient`, `twoArrayFraunhoferDist_eq_arrayDiagonal`, `twoArrayFraunhoferDist_single_eq`, `twoArrayFraunhoferDist_symmetric_eq`.
- **Section 3.1** (`\ref{sec:general}`, Eqs. (1)–(12)):
  - Conditions 1 and 2: `farFieldCondition_iff_sum_le`, `snrCondition_of_le_dMax`, `snrCondition_iff_prod_ge`.
  - Quadratic feasibility & Vieta root positivity (incl. Footnote 4 $d_{\min} = 0$ boundary): `quadratic_nonpos_iff_discriminant`, `quadratic_roots_pos_of_vieta`, `quadratic_infeasible_zero_linear`, `quadratic_nonpos_bounds_pos`.
  - Joint feasibility & frequency independence: `joint_feasibility_iff_bandwidth_le`, `joint_feasibility_indep_freq`.
  - Unique symmetric optimal arrays & stationary bandwidth limit: `maxBandwidth_unique_symmetric_arrays`, `generalMaxBandwidth_stationary_eq`, `stationary_feasibility_iff`.
- **Section 3.2** (`\ref{sec:general}`, Eqs. (13)–(16)):
  - Fixed receive-array regime: `fixedRx_feasibility_iff`, `fixedRx_infeasible_of_ge_half`, `fixedRxMaxBandwidth_le_general`, `fixedRxMaxBandwidth_eq_general_iff`.
  - Mobile `(M, L)` regime & penalty decomposition: `mobile_ratio_feasibility_iff`, `mobileMaxBandwidth_eq_stationary_div`, `mobilityPenalty_ge_one`, `mobilityPenalty_gt_one`, `antennaAsymmetryPenalty_ge_one`, `antennaAsymmetryPenalty_gt_one`, `mobileMaxBandwidth_le_stationary`, `mobileMaxBandwidth_lt_stationary`.
  - Transmit-power inversion & constant certification: `mobileMaxBandwidth_le_iff_requiredTxPowerDBm_le`, `mobileMaxBandwidth_eq_iff_requiredTxPowerDBm_eq`, `requiredTxPowerDBm_constant_bounds`.
- **Section 4 & Non-Vacuity** (`\ref{sec:numerical_results}`):
  - Monotonicity & scaling laws: `stationaryMaxBandwidth_strictMono_power`, `stationaryMaxBandwidth_strictAnti_snr`, `stationaryMaxBandwidth_strictAnti_nf`, `optimalAperture_strictAnti_freq`, `optimalAperture_strictMono_dist`, `mobileMaxBandwidth_strictAnti_mobility`, `mobileMaxBandwidth_strictAnti_asymmetry`, `requiredTxPowerDBm_strictMono_bandwidth`, `requiredTxPowerDBm_strictMono_asymmetry`.
  - Quantitative backhaul & XR mobile vs. stationary thresholds: `stationary_200m_300GHz_aperture_bounds`, `stationary_50mW_multi_THz`, `xr_mobile_farField_requires_gt_30_dBm`, `stationary_100GHz_txPower_lt_neg9_dBm`.
  - Concrete intended-domain joint non-vacuity witnesses: `thzLink_nonvacuity`, `mobileLink_nonvacuity`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2308_04418'
lake exe axioms --module 'Papers.arxiv_2308_04418'
```

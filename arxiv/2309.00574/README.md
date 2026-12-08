# Formalization of `arXiv:2309.00574`

> This formalization is of v8 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of A. A. Kon'kov and A. E. Shishkov, *"On blow-up conditions for nonlinear higher order evolution inequalities"*, formalized in `namespace Papers.arxiv_2309_00574` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *On blow-up conditions for nonlinear higher order evolution inequalities*
- **Author(s)**: A. A. Kon'kov, A. E. Shishkov
- **Copyright**: Copyright © 2023–2024 A. A. Kon'kov, A. E. Shishkov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00574 (`arXiv:2309.00574v8`, submitted 2023-09-01, updated 2024-10-27); DOI: https://doi.org/10.1007/s00028-024-01027-9; Journal of Evolution Equations
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

All results are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms and no `sorry`s, using canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`EuclideanSpace ℝ (Fin n)`, Lebesgue `volume`, `LocallyIntegrable`, `Real.smoothTransition`, Carathéodory superposition measurability, and Hölder equality).

- **Main theorems and corollaries**: Theorems 1–4, evolution-equation and stationary Liouville consequences, and semilinear wave Corollaries 1–2.
- **Technical lemmas**: Lemmas 1–9.
- **Examples**: Parabolic power-law and critical-logarithmic Examples 1–2.
- **Initial-trace generalizations**: Remark 3 concentric open-ball initial-trace generalizations.
- **Constructive sharpness and remark scope**: For Remark 1, heat-equation Dini blow-up without $L^\infty$ bounds is proved in full, general ODE-to-PDE lifting (`isGlobalWeakSolution_const_space_of_ode`, `isGlobalWeakSolution_const_time_of_ode`) and explicit borderline counterexamples at $q = 1$ and $q = p$ hold for all $(n, k, m, p)$, and the general-$f$ constructive ODE converse when the upper integral diverges is proved for $k = 1$ (`exists_positive_parabolic_solution_of_not_hasFiniteUpperTimeIntegral`) and $k = 2$ (`exists_positive_wave_solution_of_not_hasFiniteWaveUpperIntegral`); the cited general-$k$ Kiguradze–Kvinikadze ODE criterion (`[KK, Theorem 1.2]`) and literature upper-bound optimality citations (`[PoVe, Theorem 2]`, `[MPbook]`, `[EGKPCR]`, `[LS]`) are background references in the paper's remarks and are not axiomatized.

## Module Map

| Module | Role |
|:--- |:--- |
| [Papers/arxiv_2309_00574/](Papers/arxiv_2309_00574/) | Umbrella module re-exporting all 13 paper modules |
| [Defs.lean](Papers/arxiv_2309_00574/Defs.lean) | Half-space domains, scaled cylinders, `MemLocLpSpace`, `MemLocLpHalfSpace`, spatial/temporal partial derivatives |
| [WeakSolutions.lean](Papers/arxiv_2309_00574/WeakSolutions.lean) | Carathéodory operators, admissible nonlinearities, weak solutions, `kiguradzeTail`, `cylinderEnergy`, wave and log specializations |
| [Cutoff.lean](Papers/arxiv_2309_00574/Cutoff.lean) | Smooth radial-temporal cutoffs, Fubini ball-integral identity, Lemma 1 and its concentric open-ball initial-trace variants |
| [Nonlinearities.lean](Papers/arxiv_2309_00574/Nonlinearities.lean) | Minorant comparison, power-law and critical-log admissibility and integrals, $p$-diffusion operator, spatial cancellation, ODE/wave witnesses |
| [LayerEstimates.lean](Papers/arxiv_2309_00574/LayerEstimates.lean) | Normalized cylinder layer integrals and Lemmas 2–5 with concentric open-ball initial-trace variants |
| [AnnularEstimates.lean](Papers/arxiv_2309_00574/AnnularEstimates.lean) | Annular energy estimates and dichotomies, Lemmas 6–9 with concentric open-ball initial-trace variants |
| [SpatialLifting.lean](Papers/arxiv_2309_00574/SpatialLifting.lean) | `LocallyIntegrable`/`IntegrableOn` bridges, spatial ODE lifting, `expTaylorRemainder`, $q = p$ sharpness witness |
| [EnergySequence.lean](Papers/arxiv_2309_00574/EnergySequence.lean) | Generalized scaling exponents, balance identities, Kiguradze tail decay, dyadic energy-sequence lower-integral engine |
| [InitialTraceModels.lean](Papers/arxiv_2309_00574/InitialTraceModels.lean) | `ballIntegral` predicates, `signChangingTrace` witness, nonzero-trace blow-up, stationary lifting, $q = 1$ sharpness witness |
| [MainResults.lean](Papers/arxiv_2309_00574/MainResults.lean) | Theorems 1–3 and their concentric open-ball initial-trace generalizations |
| [StationaryLiouville.lean](Papers/arxiv_2309_00574/StationaryLiouville.lean) | Theorem 4, equation variants, nonzero/ball-positive blow-up, stationary Liouville theorems |
| [WaveBlowUp.lean](Papers/arxiv_2309_00574/WaveBlowUp.lean) | Semilinear wave Corollaries 1–2, general-$f$ 1D dichotomy, and Kato condition (20) |
| [ParabolicExamples.lean](Papers/arxiv_2309_00574/ParabolicExamples.lean) | Heat blow-up, $k = 1$ ODE converse, Examples 1–2, and joint non-vacuity suite |

## Source Correspondence (`sn-konkov-shishkov.tex`)

| Source Item | Lean Declarations | Module |
|:--- |:--- |:--- |
| Section 1 (Equations (1)–(4), (5), (6)) | `IsAdmissibleOperator`, `IsAdmissibleNonlinearity`, `IsGlobalWeakSolution`, `IsGlobalWeakEquationSolution`, `IsStationaryWeakSolution` | `WeakSolutions`, `InitialTraceModels` |
| Theorem 1 | `globalWeakSolution_trivial_low_dim` | `MainResults` |
| Theorem 2 | `globalWeakSolution_trivial_supercritical` | `MainResults` |
| Theorem 3 | `globalWeakSolution_trivial_subcritical` | `MainResults` |
| Theorem 4 | `not_isGlobalWeakSolution_of_pos_zero`, `not_exists_globalWeakSolution_of_pos_zero` | `StationaryLiouville` |
| Remark 1 | `globalWeakSolution_heat_dini_trivial`, `exists_positive_parabolic_solution_of_not_hasFiniteUpperTimeIntegral`, `exists_nontrivial_globalWeakSolution_time_borderline`, `exists_nontrivial_globalWeakSolution_rpow_self` | `ParabolicExamples`, `InitialTraceModels`, `SpatialLifting` |
| Corollary 1 | `globalWeakSolution_wave_one_dim_trivial`, `globalWeakEquationSolution_wave_one_dim_trivial` | `WaveBlowUp` |
| Corollary 2 | `globalWeakSolution_wave_high_dim_trivial`, `globalWeakEquationSolution_wave_high_dim_trivial` | `WaveBlowUp` |
| Remark 2 | `exists_positive_wave_solution_of_not_hasFiniteWaveUpperIntegral`, `wave_one_dim_trivial_iff_hasFiniteWaveUpperIntegral`, `globalWeakSolution_wave_rpow_kato_trivial`, `exists_positive_globalWeakSolution_wave_rpow_of_le_one` | `WaveBlowUp` |
| Example 1 | `globalWeakSolution_parabolic_rpow_trivial`, `globalWeakEquationSolution_parabolic_rpow_trivial`, `not_exists_globalWeakSolution_parabolic_rpow_of_ne_zero`, `globalWeakSolution_heat_fujita_trivial` | `ParabolicExamples` |
| Example 2 | `globalWeakSolution_parabolic_criticalLog_trivial`, `globalWeakEquationSolution_parabolic_criticalLog_trivial`, `not_exists_globalWeakSolution_parabolic_criticalLog_of_ne_zero` | `ParabolicExamples` |
| Lemma 1 | `cylinderEnergy_le_cutoff_layer_sum`, `cylinderEnergy_le_cutoff_layer_sum_of_ballIntegral_nonneg` | `Cutoff` |
| Lemmas 2–3 | `slow_layer_step_dichotomy`, `fast_layer_step_dichotomy` | `LayerEstimates` |
| Lemmas 4–5 | `kiguradzeTail_slow_ge_linear`, `kiguradzeTail_fast_ge_linear` | `LayerEstimates` |
| Lemmas 6–7 | `cylinderEnergy_half_le_annular_slow`, `cylinderEnergy_half_le_annular_fast` | `AnnularEstimates` |
| Lemmas 8–9 | `annular_energy_step_slow`, `annular_energy_step_fast` | `AnnularEstimates` |
| Remark 3 | `HasEventuallyNonnegBallIntegral`, `HasEventuallyMonotoneNonnegBallIntegral`, `signChangingTrace`, `*_of_eventually_ballIntegral_nonneg`, `*_of_monotone_ballIntegral` | `InitialTraceModels`, `MainResults`, `StationaryLiouville`, `WaveBlowUp`, `ParabolicExamples` |

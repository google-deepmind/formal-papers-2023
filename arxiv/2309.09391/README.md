# Metric–Curvature Bijections in General Relativity and Yang–Mills Theory (`arXiv:2309.09391v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Praveen Dennis Xavier, *Towards a dual formulation of quantum gravity via metric-curvature bijections* (`arXiv:2309.09391v2`, `main.tex`).

## Source & Attribution

- **Title**: *Towards a dual formulation of quantum gravity via metric-curvature bijections*
- **Author(s)**: Praveen Dennis Xavier
- **Copyright**: Copyright © 2023 Praveen Dennis Xavier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.09391 (`arXiv:2309.09391v2`); arXiv gr-qc (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all compiled mathematical definitions, Cartan calculus identities, Yang–Mills gauge-fixing and Durand–Mendel results, vielbein/spin-connection constructions, radial ODE integration, Theorems 1–3, and the Main Theorem bijection in `main.tex` (`arXiv:2309.09391v2`), verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 1.2 (quantum Hamiltonian/path-integral motivation and Figure 1) consists of physical commentary without formal theorem statements and is left informal.

In `CurvatureConnection.lean`, `ConnectionVielbein.lean`, `VielbeinMetric.lean`, and `MetricCurvatureBijection.lean`, the local differential-geometric bijections are formulated at two levels of precision:

- **Domain bijections** (`curvSpinConnBianchi2Equiv`, `curvSpinConnEquiv`, `spinConnVielbeinEquiv`, `vielbeinMetricEquiv`, `curvMetricEquivOn`) on any star-convex open neighborhood `U ⊆ EuclideanSpace ℝ (Fin d)` of `0` for `C^∞` Euclidean-signature metrics (`(g x).PosDef`), invertible vielbeins, and `so(d)`-valued (`IsSkewAdjointForm`) connections and curvatures.
- **Germ-at-`0` bijections** (`curvSpinConnGermEquiv`, `spinConnVielbeinGermEquiv`, `vielbeinMetricGermEquiv`, `curvMetricGermEquiv`) on `Filter.Germ (𝓝 (0 : E d))`, where invertibility of the vielbein and positive-definiteness of the metric hold automatically on a neighborhood of `0` from `e(0) = I` and `g(0) = I`.

The radial vielbein ODE in Section 7 (which cites Picard–Lindelöf) is integrated constructively on `[0, 1]` via the polar decomposition `E(x, t) = Q(x, t) √(g(t • x))` and `TauCeti.dysonSeries`, with uniqueness established via Gronwall's inequality. Non-vacuity and non-triviality are witnessed by the flat metric (`flatCurv`, `flatMetric`), a non-flat polynomial 2D normal-coordinate metric with nonzero curvature (`curvedMetric`, `curvedMetric_curv_ne_zero`), and a non-abelian `End(ℂ²)`-valued Fock–Schwinger Yang–Mills connection (`ymWitnessConn`, `ymFieldStrength_ymWitnessConn_ne_zero`).

## Module Map

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| [`CartanRadial.lean`](Papers/arxiv_2309_09391/CartanRadial.lean) | §2, §3 (`\eqref{int}`), §4.3 (`\eqref{lrm}`) | `lieDerivForm_extDeriv`, `lieDerivForm_id_eq`, `eq_zero_of_lieDerivForm_id_eq_zero`, `poincareHomotopy_extDeriv_eq_self`, `radialDoubleIntegral_eq` |
| [`YangMills.lean`](Papers/arxiv_2309_09391/YangMills.lean) | §3 (`\label{YM}`, Footnote 1) | `algBracketWedge`, `ymGaugeVariation`, `fockSchwinger_gauge_fixed`, `eq_zero_of_fockSchwinger_gauge_variation_tendsto`, `ymFieldStrength`, `ymRadialConn`, `ymBianchiHolds`, `durandMendelEquiv`, `durandMendelGlobalEquiv`, `durandMendelEuclidEndoEquiv` |
| [`VielbeinDefs.lean`](Papers/arxiv_2309_09391/VielbeinDefs.lean) | §4.1, §7 (`\eqref{me}`) | `E`, `SmoothMatrixOn`, `vielbeinCLM`, `vielbeinForm`, `dualVec`, `metricFromVielbein`, `metricFromVielbein_posDef`, `sum_wedge_vielbeinForm_curryLeft_dualVec` |
| [`SpinConnDefs.lean`](Papers/arxiv_2309_09391/SpinConnDefs.lean) | §4.1–4.2 (`\eqref{sc}`, `\eqref{tc}`, `\eqref{gc}`) | `IsSkewAdjointForm`, `IsFockSchwingerForm`, `IsTorsionlessWith`, `leviCivitaSpinConn`, `isTorsionlessWith_leviCivitaSpinConn`, `eq_leviCivitaSpinConn_of_isTorsionlessWith` |
| [`RadialRecoveryMaps.lean`](Papers/arxiv_2309_09391/RadialRecoveryMaps.lean) | §4.1–4.3 (`\eqref{c}`, `\eqref{rm}`, `\eqref{ewc}`, `\eqref{lrm}`) | `curvFromSpinConn`, `spinConnFromCurv`, `vielbeinFromSpinConn`, `vielbeinFromCurv`, `vielbeinFromSpinConn_spinConnFromCurv`, `lieDerivForm_id_vielbeinFromSpinConn_eq` |
| [`CurvatureConnection.lean`](Papers/arxiv_2309_09391/CurvatureConnection.lean) | §4.2, §5 (`\label{cl1}`, Theorem 1) | `firstBianchiHolds`, `secondBianchiHolds`, `curvSpinConnBianchi2Equiv`, `firstBianchiHolds_curvFromSpinConn_iff_isTorsionlessWith`, `curvSpinConnEquiv` |
| [`ConnectionVielbein.lean`](Papers/arxiv_2309_09391/ConnectionVielbein.lean) | §6 (`\label{cl2}`, Theorem 2) | `IsRadialVielbeinOne`, `IsRadialVielbeinTwo`, `IsRadialVielbeinThree`, `isFockSchwingerForm_leviCivitaSpinConn_iff`, `vielbeinFromSpinConn_leviCivitaSpinConn`, `spinConnVielbeinEquiv` |
| [`VielbeinMetricODE.lean`](Papers/arxiv_2309_09391/VielbeinMetricODE.lean) | §7 (`\eqref{egc}`) | `contDiffOn_dysonSeries_unit`, `rayMetricSqrt`, `rayOrthog`, `rayVielbeinMat`, `vielbeinFromMetric`, `hasDerivAt_toEuclideanCLM_rayVielbeinMat`, `eqOn_toEuclideanCLM_rayVielbeinMat_of_hasDerivWithinAt`, `contDiffOn_vielbeinFromMetric` |
| [`VielbeinMetric.lean`](Papers/arxiv_2309_09391/VielbeinMetric.lean) | §7 (`\label{cl3}`, Theorem 3) | `IsNormalCoordMetric`, `normalCoordMetric_zero_eq_one`, `isNormalCoordMetric_metricFromVielbein`, `vielbein_ray_ode_of_isRadialVielbeinThree`, `isRadialVielbeinOne_vielbeinFromMetric`, `vielbeinFromMetric_metricFromVielbein`, `vielbeinMetricEquiv` |
| [`MetricCurvatureBijection.lean`](Papers/arxiv_2309_09391/MetricCurvatureBijection.lean) | §8 (`\label{conc}`, Main Theorem, Fig. 2) | `curvMetricEquivOn`, `curvSpinConnGermEquiv`, `spinConnVielbeinGermEquiv`, `vielbeinMetricGermEquiv`, `curvMetricGermEquiv`, `flatMetric`, `curvedMetric`, `curvedMetric_curv_ne_zero`, `ymWitnessConn`, `ymFieldStrength_ymWitnessConn_ne_zero` |
| [`Papers/arxiv_2309_09391/`](Papers/arxiv_2309_09391/) | Root export | Re-exports all modules of `Papers.arxiv_2309_09391` |

## Formalization Notes

See [Formalization Notes](#formalization-notes) (`None.`).

Source: Praveen Dennis Xavier, *Towards a dual formulation of quantum gravity via metric-curvature bijections*, [`arXiv:2309.09391v2`](https://arxiv.org/abs/2309.09391) (`main.tex`).

# Formalization of `arXiv:2310.09723v1`: Achievable Rate of a MISO System under Bode-Fano Wideband Matching Constraints

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical theory, circuit-scattering models, convex duality and KKT optimality theorem (`Theorem 1`), frequency-flat box-car formulas, Bode-Fano kernel evaluations, and single-element / two-element Chu electric antenna specializations from `arXiv:2310.09723v1` (compiled source: `main_Nitish_TWC_preprint.tex`).

All theorems in `Papers/arxiv_2310_09723/` live strictly inside `namespace Papers.arxiv_2310_09723` and are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatic pillars.

## Source & Attribution

- **Title**: *A generalization of the achievable rate of a MISO system using Bode-Fano wideband matching theory*
- **Author(s)**: Nitish Deshpande, Miguel R. Castellanos, Saeed R. Khosravirad, Jinfeng Du, Harish Viswanathan, Robert W. Heath
- **Copyright**: Copyright © 2023 Nitish Deshpande, Miguel R. Castellanos, Saeed R. Khosravirad, Jinfeng Du, Harish Viswanathan, Robert W. Heath (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09723 (`arXiv:2310.09723v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (including [Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

- **Mathematical results formalized**:
  - **Multiport MISO scattering model (`Section II.B–C`, `Section III.A–B`)**: root power waves (`incidentWave`, `reflectedWave`, `noiseWave`), passband spectral symmetry (`symmetric_passband_rate_eq`), unilateral `(N+1)`-port MISO antenna/channel matrix (`unilateralChannelMatrix`) and analog beamformer cascade (`beamformerMatrix`, `miso_to_siso_cascade`), scattering passivity (`IsPassiveScattering`, `IsStrictlyPassiveScattering`), contraction bounds for the equivalent load reflection `‖S_eq‖ ≤ 1` and `< 1` (`equivalentLoadScattering_norm_le_one`, `equivalentLoadScattering_norm_lt_one_of_strict_array`), non-vanishing matching feedback denominator (`matching_denom_ne_zero_of_passive`), power loss ratio, transmission coefficient bounds `0 ≤ T ≤ 1`, unmatched/ideal SNR decompositions, and the strict/non-strict ideal Shannon rate bound (`achievableRate_le_idealRate`, `miso_achievableRate_lt_ideal_of_admissible`).
  - **Convex Bode-Fano optimization & `Theorem 1` (`Section III.B–C`, `Appendix C`)**: convex formulation of `(18a)`–`(18c)` (`BodeFanoProblem`, `admissibleSet`, `IsFeasible`, `IsOptimal`), extended-nonnegative Bode-Fano log-barrier integrability (`ae_lt_one_of_bodeFanoENNRealIntegral_lt_top`), Slater strict feasibility (`hasSlaterCondition` witnessed at `T = 0`) and Uzawa-Slater saddle-point existence (`exists_isLagrangianSaddleOn`, using `PaperLib.Optimization.Convex.FenchelRockafellar`), `Theorem 1` KKT necessity (`theorem_1_kkt_necessity`), strictly positive multiplier existence (`theorem_1_pos_multiplier`), global optimality sufficiency (`theorem_1_kkt_sufficiency`), and a.e. uniqueness (`isOptimal_ae_eq`).
  - **Frequency-flat box-car matching (`Section IV.B–C`, inline `L1515–1524`, `Eq. (25)`)**: general multi-constraint box-car coefficient `boxCarCoeff`, `[0, 1)` bounds, passband feasibility (`boxCarCoeff_feasible`), and maximality among constant in-band feasible policies (`boxCarCoeff_maximal`).
  - **Bode-Fano kernels, roots, and Table 1 repair (`Appendices A–B`, `Table 1`)**: rational Cayley transform (`rationalLoadScattering`) and passivity bounds, Bode-Fano root equation (`IsBodeFanoRoot`) and conjugation/negation symmetries, imaginary-axis (`table1ImagAxisXi`), open right half-plane (`rhpRootXi`, `integral_rhpRootXi`, `integral_rhpRootXi_Ioi = 1/2`), and infinity (`table1InfXi`) cases. A typographical subscript error in Table 1 Row 2 (`main_Nitish_TWC_preprint.tex:2054`) is formally refuted by `table1_row2_typo_counterexample` and repaired via `rhpRootXi` matching Eq. `(25)`; see [Formalization Notes](#formalization-notes).
  - **Chu electric antenna specializations (`Section IV.B–C`)**: single-element Chu RLC circuit (`chuImpedance`, `chuScattering`), multiplicity-4 root identity (`isBodeFanoRoot_chuScattering_iff`), fourth-order Bode-Fano bounds (`Eqs. (22a)`–`(22b)`), two-element mutually coupled Chu array (`chuMutualImpedance`, `chuArrayImpedance`, `chuArrayScattering`), passive even/odd analog beamforming (`isPassiveScattering_chuEvenBeamformer`, `isPassiveScattering_chuOddBeamformer`), Eq. `(24)` channel, Eq. `(25)` box-car reflection ratio, end-to-end `Theorem 1` specializations (`singleChu_kkt_pos_multiplier`, `twoElementChu_kkt_pos_multiplier`), and an explicit unit-parameter joint non-vacuity witness (`singleChu_joint_nonvacuity_witness`).
- **Source numbering & out-of-scope empirical content**:
  - In the compiled preprint `main_Nitish_TWC_preprint.tex`, `\label{thm: t and mu}` (L1272) is numbered Theorem 1 (and is the only compiled `theorem` environment), while Appendix C (L2100) is titled *"Proof of Theorem 2"* due to a commented-out earlier theorem environment (`\label{thm: BF constraints}`, L1172–1181).
  - Numerical and circuit-simulation procedures—specifically MATLAB `rationalfit` / `vpasolve` rational fitting and root solving, the heuristic coordinate-wise bisection search for $\mu_i^\star$ (`Section III.C`), 4th- and 7th-order LC ladder fitting in Keysight ADS (`Section IV.A–C`, `Fig. 2`), and numerical SNR/rate comparison plots (`Section V`, `Figs. 3–8`)—are empirical/engineering design illustrations rather than mathematical theorems and are not formalized.

## Module Map

| Module | Role |
| :--- | :--- |
| [`Papers/arxiv_2310_09723/`](Papers/arxiv_2310_09723/) | Top-level export re-exporting all eight leaf modules |
| [`NetworkModel.lean`](Papers/arxiv_2310_09723/NetworkModel.lean) | Power waves, passband symmetry, `(N+1)`-port MISO cascade, passivity, transmission bounds, SNR/rate inequalities |
| [`OptimizationDefs.lean`](Papers/arxiv_2310_09723/OptimizationDefs.lean) | `BodeFanoProblem`, ENNReal log-barrier integrability, admissible/feasible/optimal predicates, `waterfillingCoeff` |
| [`OptimizationConvexity.lean`](Papers/arxiv_2310_09723/OptimizationConvexity.lean) | Convexity of domain/objective/constraints, Slater condition, Lagrangian saddle-point existence (`PaperLib.Optimization.Convex.FenchelRockafellar`) |
| [`OptimizationKKT.lean`](Papers/arxiv_2310_09723/OptimizationKKT.lean) | `Theorem 1` KKT necessity, strictly positive Lagrange multiplier, KKT sufficiency, a.e. uniqueness |
| [`BoxCar.lean`](Papers/arxiv_2310_09723/BoxCar.lean) | Frequency-flat `boxCarCoeff` and `boxCarTransmission` bounds, feasibility, and maximality |
| [`BodeFanoKernels.lean`](Papers/arxiv_2310_09723/BodeFanoKernels.lean) | Rational Cayley transform, `IsBodeFanoRoot`, Table 1 kernels/bounds, `rhpRootXi` arctan integral, Table 1 Row 2 counterexample |
| [`ChuAntenna.lean`](Papers/arxiv_2310_09723/ChuAntenna.lean) | Single-Chu and two-element mutually coupled Chu array circuit models, even/odd beamformers, `Eqs. (22a)`–`(22b)`, `(23)`–`(25)` |
| [`MainTheorem.lean`](Papers/arxiv_2310_09723/MainTheorem.lean) | MISO-to-`BodeFanoProblem` bridge, single-Chu and two-element Chu Theorem 1 specializations, `singleChu_joint_nonvacuity_witness` |

## Source-to-Lean Correspondence

All Lean declarations reside in `namespace Papers.arxiv_2310_09723`.

| Compiled Source (`main_Nitish_TWC_preprint.tex`, `arXiv:2310.09723v1`) | Lean 4 Declaration(s) |
| :--- | :--- |
| Section II.B (`\label{subsec 2 port linear}`, Eq. `\label{eqn Pt j omega}`, L789–818) | `incidentWave`, `reflectedWave`, `noiseWave`, `normSq_incidentWave_sub_reflectedWave`, `passbandRate`, `symmetric_passband_rate_eq` |
| Section II.C (`\label{subsec ckt model MISO}`, Eqs. `(2)`–`(11)`, L876–971) | `unilateralChannelMatrix`, `beamformerMatrix`, `equivalentLoadScattering`, `arrayIncidentWave`, `matchingLoadWave`, `idealChannelGain`, `equivalentSISOChannel`, `beamformer_cascade`, `matching_cascade`, `miso_to_siso_cascade` |
| Section III.A (`\label{subsec general form of BF MC}`, Eqs. `(12)`–`(14)`, L1094–1185) | `IsPassiveScattering`, `IsStrictlyPassiveScattering`, `equivalentLoadScattering_norm_le_one`, `matching_denom_ne_zero_of_passive`, `powerLossRatio`, `transmissionCoeff`, `transmissionCoeff_nonneg`, `transmissionCoeff_le_one_of_passive` |
| Section III.B (`\label{subsec rate opt formulation}`, Eqs. `(15)`–`(18c)`, L1198–1250) | `idealSNR`, `snr_eq_idealSNR_mul_transmissionCoeff`, `achievableRate_le_idealRate`, `BodeFanoProblem`, `achievableRate`, `bodeFanoIntegral`, `bodeFanoConstraint`, `admissibleSet`, `IsFeasible`, `IsOptimal`, `misoBodeFanoProblem`, `miso_passbandRate_eq_achievableRate`, `miso_achievableRate_lt_ideal_of_admissible` |
| Section III.C (`Theorem 1`, Eqs. `(21a)`–`(21c)`, L1272–1284) & Appendix C (`\label{app: proof thm2}`, L2100–2153) | `waterfillingCoeff`, `BodeFanoProblem.optimalTransmission`, `BodeFanoProblem.hasSlaterCondition`, `BodeFanoProblem.exists_isLagrangianSaddleOn`, `BodeFanoProblem.theorem_1_kkt_necessity`, `BodeFanoProblem.exists_pos_multiplier_of_isLagrangianSaddleOn`, `BodeFanoProblem.theorem_1_pos_multiplier`, `BodeFanoProblem.theorem_1_kkt_sufficiency`, `BodeFanoProblem.isOptimal_ae_eq`, `singleChu_joint_nonvacuity_witness` |
| Section IV.B (`\label{subsec: single dipole}`, Eqs. `(22a)`–`(22b)` & inline `L1515–1524`, L1416–1557) | `chuImpedance`, `chuScattering`, `isBodeFanoRoot_chuScattering_iff`, `chuXi1`, `chuB1`, `chuXi2`, `chuB2`, `integral_chuXi1`, `integral_chuXi2`, `chuSingleChannel`, `chuSingleBoxCar`, `singleChuBodeFanoProblem`, `singleChu_boxCarCoeff_eq`, `singleChu_boxCar_feasible`, `singleChu_boxCar_maximal`, `singleChu_kkt_necessity`, `singleChu_kkt_pos_multiplier` |
| Section IV.C (`\label{subsec: two dipoles}`, Eqs. `(23)`–`(25)`, L1560–1698) | `chuMutualImpedance`, `chuArrayImpedance`, `chuArrayScattering`, `chuEvenBeamformer`, `chuOddBeamformer`, `isPassiveScattering_chuEvenBeamformer`, `isPassiveScattering_chuOddBeamformer`, `equivalentLoadScattering_chuEvenBeamformer`, `equivalentLoadScattering_chuOddBeamformer`, `chuArrayChannel`, `chuArrayBoxCarR`, `twoElementChuBodeFanoProblem`, `twoElementChu_boxCarCoeff_eq`, `twoElementChu_boxCar_feasible`, `twoElementChu_boxCar_maximal`, `twoElementChu_snrIdeal_nonneg_of_strict_array`, `twoElementChu_kkt_pos_multiplier` |
| Section V (`\mathsf{SNR}_{\text{No-match}}`, L1753–1754) | `noMatchSNR`, `noMatchSNR_eq_idealSNR_mul`, `miso_noMatchRate_eq` |
| Appendices A–B & Table 1 (`\label{app: Seq s}`, L2048–2097) | `rationalLoadScattering`, `IsBodeFanoRoot`, `table1ImagAxisXi`, `table1ImagAxisBound`, `table1RHPTypoXi`, `rhpRootXi`, `integral_rhpRootXi`, `integral_rhpRootXi_Ioi`, `table1RHPBound`, `rhpBoxCarRatio`, `table1_row2_typo_counterexample`, `table1InfXi`, `table1InfBound` |

## Building & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_09723'
```

## Formalization Notes

This section records source-statement discrepancies identified during the Lean 4 formalization of Nitish Deshpande, Miguel R. Castellanos, Saeed R. Khosravirad, Jinfeng Du, Harish Viswanathan, and Robert W. Heath Jr., *"A generalization of the achievable rate of a MISO system using Bode-Fano wideband matching theory"* (`arXiv:2310.09723v1`, compiled source `main_Nitish_TWC_preprint.tex`).

All counterexamples, repairs, and downstream proofs in `Papers/arxiv_2310_09723/` are formally verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Constant-Frequency Subscript in Table 1, Row 2 ($\Re\{s_i\} > 0$)

- **Source location**: `main_Nitish_TWC_preprint.tex:2054` (`Table 1`, Row 2: $\cR\{s_i\} > 0$), `arXiv:2310.09723v1`.
- **Printed statement**: Table 1 lists the Bode-Fano kernel for an open right half-plane root $\Re\{s_i\} > 0$ as
  $$\xi_{\mathsf{BF},i}(f) = \Re\!\left\{(s_i - \mathsf{j} 2\pi f_i)^{-1} + (s_i + \mathsf{j} 2\pi f_i)^{-1}\right\},$$
  where the frequency argument is written with the fixed subscript $f_i$ (carried over from the imaginary-axis case $s_i = \mathsf{j} 2\pi f_i$ in Row 1 at `main_Nitish_TWC_preprint.tex:2053`) rather than the integration frequency variable $f$.
- **Mathematical discrepancy**: Because the printed expression does not depend on $f$, it is a constant function of the frequency variable $f$ on $(0, \infty)$ and therefore fails to be Lebesgue integrable on $(0, \infty)$ whenever its constant value is nonzero (for instance at $s_0 = 1$, $f_i = 0$). By contrast, Section IV.C Eq. `(25)` (`main_Nitish_TWC_preprint.tex:1689–1691`) uses the integration variable $f$ in the integral $\int_{f_{\mathsf{min}}}^{f_{\mathsf{max}}} \Re\{(s_i - \mathsf{j} 2\pi f)^{-1} + (s_i + \mathsf{j} 2\pi f)^{-1}\}\,\mathrm{d}f$.
- **Formal counterexample (`Papers.arxiv_2310_09723.table1_row2_typo_counterexample` in `Papers/arxiv_2310_09723/BodeFanoKernels.lean`)**: Under standard Lean axioms, for $s_0 = 1$ ($\Re s_0 = 1 > 0$) and $f_i = 0$, the verbatim expression `table1RHPTypoXi 1 0` is identically $2$, disagrees with the frequency-dependent kernel `rhpRootXi 1` at $f = 1$, and satisfies `¬ IntegrableOn (table1RHPTypoXi 1 0) (Set.Ioi 0)`.
- **Sharp repair and downstream verification**: Replacing $f_i$ by $f$ yields `Papers.arxiv_2310_09723.rhpRootXi`:
  $$\xi_{\mathsf{BF},i}(f) = \Re\!\left\{(s_i - \mathsf{j} 2\pi f)^{-1} + (s_i + \mathsf{j} 2\pi f)^{-1}\right\},$$
  agreeing identically with Section IV.C Eq. `(25)`. With this repair, `BodeFanoKernels.lean` proves strict positivity (`rhpRootXi_pos`), continuity (`rhpRootXi_continuous`), integrability on every compact passband `[fMin, fMax]` (`integrableOn_rhpRootXi`) and on `(0, ∞)` (`integrableOn_rhpRootXi_Ioi`), the exact arctangent integral (`integral_rhpRootXi`) and positive-ray normalization `∫ f in Set.Ioi 0, rhpRootXi s_i f = 1 / 2` (`integral_rhpRootXi_Ioi`), and the box-car saturation identity (`rhpBoxCarRatio_bodeFano_eq`). These results feed directly into `ChuAntenna.lean` (`chuArrayBoxCarR_eq_rhpBoxCarRatio`, `chuArrayBoxCarR_eq_exp_neg_bound`) and `MainTheorem.lean` (`twoElementChu_boxCar_feasible`, `twoElementChu_boxCar_maximal`, `twoElementChu_kkt_pos_multiplier`).

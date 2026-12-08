# Formalization of *Existence and uniqueness of periodic pseudospherical surfaces emanating from Cauchy problems* (`arXiv:2309.06291`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Existence and uniqueness of periodic pseudospherical surfaces emanating from Cauchy problems*
- **Author(s)**: Nilay Duruk Mutlubas, Igor Leite Freire
- **Copyright**: Copyright © 2023–2024 Nilay Duruk Mutlubas, Igor Leite Freire (2023 arXiv preprint `arXiv:2309.06291v1`, submitted 2023-09-12; published 2024 in *Proceedings of the Royal Society A*, vol. 480, paper 20230670; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.06291v1 (`arXiv:2309.06291v1`, 2023-09-12); published version: *Proceedings of the Royal Society A*, vol. 480, paper 20230670 (2024), DOI: https://doi.org/10.1098/rspa.2023.0670
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview & Architecture

This directory contains a `0`-`sorry` Lean 4 (`v4.36.0`, `module` system) formalization of Mutlubas and Freire (`arXiv:2309.06291`), re-exported through the root umbrella module `Papers/arxiv_2309_06291/` inside `namespace Papers.arxiv_2309_06291`. Every sound definition, lemma, proposition, theorem, and remark of the paper is proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with `0` megatheorem axioms; see `## Axioms` for the exact dependency list and `## Formalization Notes` for verified source discrepancies and their machine-checked counterexamples.

### Paper Modules (`Papers/arxiv-2309.06291/`)

1. **`PseudosphericalForms.lean`**: Anisotropic `C^{3,1}` regularity (`IsC31On`), conservative vs. expanded Novikov PDE (`novikovResidual`, `novikovResidual_eq_conservative`), traveling exponential solutions (`expTravelingSol`), Bonnet fundamental-form and surface realizations (`coframe_fundamentalForms_of_linearIndependent`, `bonnet_surface_iff_coframe_and_structure`), Novikov one-form triads (`novikovOmega1`, `novikovOmega2`, `novikovOmega3`), exterior-derivative identities (`isPseudosphericalTriadOn_novikov_iff`, `describesPseudosphericalSurfaceOn_novikov`), generic vs. non-generic solutions (`IsNovikovGenericOn`, `IsNovikovNonGenericOn`), and periodic rigidity (`novikov_periodic_nonGeneric_iff_const`, `exists_open_coframe_of_periodic_nonconst`).
2. **`UniversalConnections.lean`**: Universal normal connection forms (`universalConnForm13`, `universalConnForm23`), Codazzi–Mainardi + Gauss ODE system (`SatisfiesUniversalSystemAt`, `isSurfaceFrameFormsOn_universal_iff`), first integral (`exists_universal_first_integral`), closed-form `μ = 0` family (`satisfiesUniversalSystemOn_muZero`), scalar ODE reduction for `μ ≠ 0` (`muNeZeroOdeCoeff_ne_zero`, `satisfiesUniversalSystemOn_of_muNeZeroOde`, using `φ = ((μ² - 1)/μ) φ₂ + (β/μ) e^{2z}` directly matching `(5.0.10)` and `(5.0.7)`), unconditional local `C^∞` existence (`exists_local_universal_connection_functions`), and local Bonnet pseudospherical immersions (`exists_local_novikov_pseudospherical_surface`).
3. **`SobolevAndKatoOps.lean`**: Unit-period Bessel–Sobolev scale `PeriodicSobolev s = H^s(𝕊)` (`CircleBesselSobolev 1 s`, using standard `1`-periodic Fourier normalization and `(1 + (2π k)²)^s` weight), Green kernel `novikovGreenKernel` (`(1.0.6)`), Lemmas 2.2–2.5 (`lemma2_2`–`lemma2_5_kato`), maximal transport realizations `transportPMap` with domain `D(A(u)) = {v ∈ H^{s-1}(𝕊) | u ∂_x v ∈ H^{s-1}(𝕊)} ⊇ H^s(𝕊)`, Novikov operators `novikovOpA`, `novikovOpAY`, `novikovForcing`, and Lemmas 3.1–3.5 (`lemma3_1_opA`, `lemma3_2_pre`, `lemma3_3_core`, `lemma3_4_adm`, `lemma3_5_taylor_comm`).
4. **`LocalWellPosedness.lean`**: Lemmas 3.6–3.9 (`lemma3_6_A_Lipschitz`, `lemma3_7_comm_and_prod`, `lemma3_8_B_estimate` establishing the global `‖u - v‖_{H^s}` Lipschitz estimate matching `(A3)`, `lemma3_9_A4`), tame Sobolev persistence (`tame_novikov_persistence_bound`), `s`-independence of the maximal lifespan `novikovMaxTime` (`novikovMaxTime_eq_of_le`), and **Theorem 1.2** (`thm1_2`).
5. **`PositivityAndConservation.lean`**: Spacetime realization `novikovSpacetime`, momentum `novikovMomentum`, classical `C^{3,1}` regularity and PDE `(1.0.1)` satisfaction (`isC31On_and_residual_novikovSpacetime`), pointwise momentum transport-Riccati evolution (`hasDerivWithinAt_novikovMomentum_eval`), periodic barrier principle, Helmholtz resolvent smoothing, **Theorem 4.1** (`thm4_1`), Green-kernel constants (`novikovGreenKernel_bounds`), and **Lemma 4.1** (`lem4_1`).
6. **`GlobalAndMainTheorems.lean`**: Finite-horizon `H^2 → H^4` a priori bound, **Theorem 1.3** (`thm1_3`), canonical smooth periodic initial datum (`canonicalInitialDatum`, `exists_initial_datum_satisfying_thm1_1`), Rolle wedge obstruction (`rolle_exists_wedge_novikovOmega_eq_zero`), Cauchy counterexample (`erratum_thm1_1_cauchy_wedge_vanishes_with_nonzero_grad_of_sol`, `erratum_thm1_1_cauchy_wedge_vanishes_with_nonzero_grad`), **Theorem 1.1** (`thm1_1`), and the Section 5 uniqueness remark (`remark_sec5_uniqueness`).

### Companion `PaperLib` Modules

- `PaperLib.Analysis.Sobolev.PeriodicBessel.{BesselSpace, Helmholtz, Commutator, FriedrichsMollifier}`: periodic real Bessel–Sobolev scale `CircleBesselSobolev T s`, Sobolev `C^m` embedding, Banach algebra, Helmholtz operator `(1 - a² ∂_x²)⁻¹` and periodic Green kernel, Kato–Ponce / Taylor commutators, and Gaussian-Fejér / Friedrichs mollifiers.
- `PaperLib.Analysis.PDE.QuasilinearEvolution.{Defs, Admissibility, BallSteklov, StepChains, LinearEvolutionX, LinearEvolutionY, LocalExistence, LocalStability, MaximalFlow, KatoPillar}`: Pazy's Hilbert-subspace admissibility theorem, Kato's `X`-norm uniqueness theorem, and the full proof under standard Lean axioms of Kato's (1975) quasilinear evolution theorem (`QuasilinearEvolution.kato_quasilinear_evolution`).
- `PaperLib.Geometry.DifferentialGeometry.MovingFrame.{Coframe, Bonnet}`: planar differential forms, Levi-Civita connection and curvature uniqueness, `𝔰𝔩(2, ℝ)` zero-curvature equivalence, coframe fundamental forms bridged to `ParametricSurface.gaussCurvature`, and Bonnet's local surface existence and rigid-motion uniqueness theorem proved via parametric linear ODE integrability.

---

## Source-to-Lean Correspondence Table

All declarations below reside in `namespace Papers.arxiv_2309_06291` (unless prefixed with `MovingFrame.` or `PeriodicBessel.`) under `Papers/arxiv_2309_06291/`.

| Source Item (`main.tex`) | Description | Lean 4 Declaration(s) | Module |
| :--- | :--- | :--- | :--- |
| **Theorem 1.1** (L161–184) | Periodic PSS 1-forms, Levi-Civita connection, local `C^∞` connection forms & Bonnet `K = -1` immersions from `(1.0.2)` | `thm1_1`, `exists_initial_datum_satisfying_thm1_1` | `GlobalAndMainTheorems` |
| **Eqs. `(1.0.1)`–`(1.0.4)`** (L148–180) | Conservative Novikov PDE, periodic Cauchy problem, planar 1-form triads & linear `dx` relation | `novikovResidual`, `novikovResidual_eq_conservative`, `novikovOmega1`–`novikovOmega3`, `novikov_dx_linear_relation` | `PseudosphericalForms` |
| **Eqs. `(1.0.5)`–`(1.0.6)`** (L191–212) | Nonlocal Cauchy problem & periodic Helmholtz Green kernel `g(x)` | `novikovOpAY`, `novikovForcing`, `novikovForcing_eq_deriv_helmholtzInv`, `novikovGreenKernel`, `novikovGreenKernel_eq_floor` | `SobolevAndKatoOps` |
| **Theorem 1.2** (L202–207) | Local well-posedness of `(1.0.5)` in `H^s(𝕊)` (`s > 3/2`), continuous dependence & `s`-independent lifespan `T` | `thm1_2`, `novikovMaxTime`, `novikovMaxTime_eq_of_le` | `LocalWellPosedness` |
| **Theorem 1.3** (L226–228) | Global existence (`T = ∞`), `C^1(ℝ × (0, ∞))` regularity & `C^3` periodic spatial slices for `u₀ ∈ H^4(𝕊)` with `u₀ - u₀'' > 0` | `thm1_3`, `isC31On_and_residual_novikovSpacetime` | `GlobalAndMainTheorems`, `PositivityAndConservation` |
| **Sec. 1.1 Family** (L238–249) | Traveling exponential family `u_c(x, t) = e^{x - c t}` sharing boundary curve `x ↦ (x, 0, e^x)` | `expTravelingSol`, `novikovResidual_expTravelingSol` | `PseudosphericalForms` |
| **Definition 2.1** (L321–324) | First & second fundamental forms `I = ω₁² + ω₂²`, `II = ω₁₃ ω₁ + ω₂₃ ω₂` of a surface coframe | `MovingFrame.coframeFirstFundForm`, `MovingFrame.coframeSecondFundForm`, `coframe_fundamentalForms_of_linearIndependent` | `PseudosphericalForms`, `Coframe` |
| **Lemma 2.1** (L331–333) | Bonnet's theorem: local `C^2` surface unique up to rigid motion iff `ω₁ ∧ ω₂ ≠ 0` and `(2.2.3)`–`(2.2.5)` hold | `bonnet_surface_iff_coframe_and_structure`, `MovingFrame.bonnet_local_surface_iff` | `PseudosphericalForms`, `Bonnet` |
| **Remark 2.1** (L337–339) | Equivalence between structure equations with `dω₁₂ = ω₁ ∧ ω₂` (`K = -1`) and local PSS immersion | `bonnet_surface_iff_coframe_and_structure`, `exists_local_novikov_pseudospherical_surface` | `PseudosphericalForms`, `UniversalConnections` |
| **Definition 2.2** (L358–360) | Differential equation describing a pseudospherical surface (`(2.3.1)`–`(2.3.5)`) | `DescribesPseudosphericalSurfaceOn`, `MovingFrame.IsPseudosphericalTriadOn`, `MovingFrame.isPseudosphericalTriadOn_iff_zero_curvature` | `PseudosphericalForms`, `Coframe` |
| **Example 2.1** (L374–414) | Novikov one-form triads `(2.3.6)`–`(2.3.10)` & equivalence with `novikovResidual u = 0` | `novikovPsi`, `extDeriv_novikovOmega1_sub_wedge`–`extDeriv_novikovOmega3_sub_wedge`, `isPseudosphericalTriadOn_novikov_iff`, `describesPseudosphericalSurfaceOn_novikov` | `PseudosphericalForms` |
| **Definition 2.3** (L418–419) | Generic (`ω₁ ∧ ω₂ ≠ 0`) vs. non-generic (`ω₁ ∧ ω₂ ≡ 0`) solutions | `IsNovikovGenericOn`, `IsNovikovNonGenericOn` | `PseudosphericalForms` |
| **Example 2.2** (L421–436) | Wedge formula `(2.3.11)`, explicit non-generic solutions & periodic rigidity (`non-generic + periodic ↔ constant`) | `novikovOmega1_wedge_novikovOmega2`, `nonGeneric_sqrt_neg_two`, `nonGeneric_sqrt_one`, `nonGeneric_exp_one`, `novikov_periodic_nonGeneric_iff_const` | `PseudosphericalForms` |
| **Lemma 2.2** (L462–466) | Continuous dense Sobolev inclusion `H^s(𝕊) ↪ H^r(𝕊)` (`s ≥ r`) | `lemma2_2` | `SobolevAndKatoOps` |
| **Lemma 2.3** (L470–472) | Sobolev embedding `H^s(𝕊) ↪ C_{\mathrm{per}}^0` (`s > 1/2`) and `H^s(𝕊) ↪ C_{\mathrm{per}}^m` (`s > 1/2 + m`) | `lemma2_3_continuous`, `lemma2_3_contDiff` | `SobolevAndKatoOps` |
| **Lemma 2.4** (L475–479) | Banach algebra property `‖f g‖_s ≤ c ‖f‖_s ‖g‖_s` for `s > 1/2` | `lemma2_4` | `SobolevAndKatoOps` |
| **Lemma 2.5** (L514–522) | Kato's quasilinear evolution theorem under `(A1)`–`(A4)` | `lemma2_5_kato` | `SobolevAndKatoOps` |
| **Lemma 3.1** (L541–547) | Quasi-`m`-accretivity of `A(u) = -2 u ∂_x` in `H^{s-1}(𝕊)` (`s > 3/2`) | `lemma3_1_opA` | `SobolevAndKatoOps` |
| **Lemma 3.2** (L551–553) | Closedness, dense domain & quasi-`m`-accretivity of `u ∂_x` in `L^2(𝕊)` | `lemma3_2_pre` | `SobolevAndKatoOps` |
| **Lemma 3.3** (L609–612) | Smooth periodic core `C_{\mathrm{per}}^\infty(𝕊)` for `A(u)` via Friedrichs mollifiers | `lemma3_3_core` | `SobolevAndKatoOps` |
| **Lemma 3.4** (L664–666) | Pazy's isometric-conjugation criterion for `T`-admissible subspaces | `lemma3_4_adm` | `SobolevAndKatoOps` |
| **Lemma 3.5** (L669–676) | Taylor's commutator estimate `‖[Λ^m, f] g‖_s ≤ C ‖f‖_σ ‖g‖_{s+m-1}` | `lemma3_5_taylor_comm` | `SobolevAndKatoOps` |
| **Lemma 3.6** & Eq. `(3.3)` (L716–722) | Domain inclusion `H^s ⊆ D(A(u))` & Lipschitz estimate `(A2)` for `A(u)|_{H^s}` | `lemma3_6_A_Lipschitz` | `LocalWellPosedness` |
| **Lemma 3.7** (L736–751) | Kato–Ponce commutator `(i)` & product estimate `(ii)` | `lemma3_7_comm_and_prod` | `LocalWellPosedness` |
| **Lemma 3.8** & Eq. `(3.4)` (L755–761) | Intertwining `Λ A(u) Λ⁻¹ = A(u) + B(u)` & Lipschitz bound `(A3)` for `B(u)` | `novikovOpB`, `lemma3_8_B_estimate` | `LocalWellPosedness` |
| **Lemma 3.9** (L786–790) | Boundedness on balls & `H^{s-1}`/`H^s` local Lipschitz estimates `(A4)` for `f(u)` | `lemma3_9_A4` | `LocalWellPosedness` |
| **Theorem 4.1** (L816–818) | Persistence of `m = u - u_{xx} ≥ 0`, `u ≥ 0` (and `m > 0, u > 0` when `m₀ > 0`) for `u₀ ∈ H^3(𝕊)` | `thm4_1` | `PositivityAndConservation` |
| **Lemma 4.1** (L825–827) | Conservation of `∫_𝕊 m(x, t) dx` & uniform `‖u_x(·, t)‖_{L^\infty} ≤ K` bound | `lem4_1`, `novikovGreenKernel_bounds` | `PositivityAndConservation` |
| **Sec. 5 Eqs. `(5.0.4)`–`(5.0.16)`** (L1020–1110) | Universal connection ODEs, `μ = 0` & `μ ≠ 0` local `C^∞` existence | `isSurfaceFrameFormsOn_universal_iff`, `exists_universal_first_integral`, `satisfiesUniversalSystemOn_muZero`, `satisfiesUniversalSystemOn_of_muNeZeroOde`, `exists_local_universal_connection_functions` | `UniversalConnections` |
| **Sec. 5 Remark** (L1111–1113) | Uniqueness of `(ω₁, ω₂, ω₃)` and intrinsic curvature `K = -1` from Cauchy uniqueness | `remark_sec5_uniqueness` | `GlobalAndMainTheorems` |

---

## Formalization Notes

During formalization of `main.tex` (`arXiv:2309.06291`), the following compiled source claims proved false under the paper's standing hypotheses; each is refuted by a public, machine-checked counterexample theorem in `Papers.arxiv_2309_06291` and repaired cleanly in the corresponding theorems:

1. **Coframe Locus `ω₁ ∧ ω₂ ≠ 0` vs. Literal `∇u ≠ (0, 0)` in Theorem 1.1 (`main.tex:181`, `1016`)**:
   - In Theorem 1.1 (`main.tex:181`), the source writes that `ω₁, ω₂, ω₃` *"define a PSS whenever `∇u ≠ (0, 0)`"*, and in Section 5 (`main.tex:1014-1016`), immediately under the heading *"Existence of connection forms defined everywhere `ω₁ ∧ ω₂ ≠ 0`"*, writes *"Henceforth we assume that the open sets under consideration are those that `∇u ≠ (0, 0)` everywhere."* (Also note the minor typo `u - u₀'' > 0` for `u₀ - u₀'' > 0` at `main.tex:162`, written `u₀(x) - u₀''(x) > 0` at `main.tex:227` and `u₀ - u₀'' > 0` at `main.tex:1004`.)
   - From `(2.3.11)` (`novikovOmega1_wedge_novikovOmega2`), `(ω₁ ∧ ω₂)_p = ε √(1 + μ²) ∂_x(2 m₁ u u_x - 2 u²) dx ∧ dt`. By Rolle's theorem on `[0, 1]`, for every `1`-periodic `C^{3,1}` function `u` and every `t > 0`, there exists `x_* ∈ (0, 1)` where `(ω₁ ∧ ω₂)_{(x_*, t)} = 0` (`Papers.arxiv_2309_06291.rolle_exists_wedge_novikovOmega_eq_zero`, standard Lean axioms), whereas `∇u(x_*, t)` need not vanish.
   - For the smooth `1`-periodic datum `u₀(x) = 100 + sin(2π x)` (`canonicalInitialDatum`, satisfying `u₀ ≠ 0`, non-constancy, and `u₀ - u₀'' > 0`), `Papers.arxiv_2309_06291.erratum_thm1_1_cauchy_wedge_vanishes_with_nonzero_grad_of_sol` (standard Lean axioms) and `Papers.arxiv_2309_06291.erratum_thm1_1_cauchy_wedge_vanishes_with_nonzero_grad` prove that any global Cauchy solution `u_st` of `(1.0.2)` has a point `p_* ∈ ℝ × (0, ∞)` with `(partialX u_st p_*, partialT u_st p_*) ≠ (0, 0)` and yet `(ω₁ p_*).wedge (ω₂ p_*) = 0`, where `I = ω₁² + ω₂²` is degenerate.
   - Accordingly, `thm1_1` proves `IsPseudosphericalTriadOn U ω₁ ω₂ ω₃` globally on `U = ℝ × (0, ∞)`, constructs a nonempty open connected domain `V_conn ⊆ U` on which both `ω₁ ∧ ω₂ ≠ 0` and `∇u_st ≠ (0, 0)` hold, and establishes the Levi-Civita characterization and local `C^∞` connection / Bonnet immersion statements around every point of the true coframe locus `{p ∈ U | (ω₁ p).wedge (ω₂ p) ≠ 0}`.

2. **Sign in the `𝔰𝔩(2, ℝ)` Connection Matrix `(2.3.4)` (`main.tex:363-366`)**:
   - Equation `(2.3.4)` prints `Ω₂₁ = (ω₁ - ω₃) / 2` (identical to `Ω₁₂`). With `Ω₂₁ = (ω₁ - ω₃) / 2`, `dΩ - Ω ∧ Ω = 0` yields `dω₃ = 0` instead of `dω₃ = ω₁ ∧ ω₂`. Using `Ω₂₁ = (ω₁ + ω₃) / 2` (`MovingFrame.pseudosphericalConnMatrix`), `isPseudosphericalTriadOn_novikov_iff` recovers the exact equivalence with `novikovResidual u = 0`, while `Papers.arxiv_2309_06291.erratum_printed_connMatrix_counterexample` (standard Lean axioms) refutes the printed `(2.3.4)` matrix on `expTravelingSol 0`.

3. **Signs and `μ` Factor in `(2.3.9)` (`main.tex:399-402`)**:
   - Equation `(2.3.9)` prints `dω₁ - ω₃ ∧ ω₂ = ℰ dx ∧ dt`, `dω₂ - ω₁ ∧ ω₃ = ℰ dx ∧ dt`, and `dω₃ - ω₁ ∧ ω₂ = ±√(1 + μ²) ℰ dx ∧ dt`. Direct exterior differentiation (`extDeriv_novikovOmega1_sub_wedge`–`extDeriv_novikovOmega3_sub_wedge`) yields `-ℰ dx ∧ dt`, `-μ ℰ dx ∧ dt`, and `-ε √(1 + μ²) ℰ dx ∧ dt`, respectively. `Papers.arxiv_2309_06291.erratum_printed_residual_counterexample` (standard Lean axioms) refutes the printed `(2.3.9)` formulas on `u(x, t) = t sin(2π x)` at `μ = 0`.

4. **Exponent and Non-Vanishing Claims in Section 5 (`main.tex:1053`, `1085`, `1107`)**:
   - In `(5.0.13)` (`main.tex:1085`), the printed numerator `β² e^{2 m₁ x} - 1` of `c(x, t)` for `μ = 0` is `β² e^{4 m₁ x} - 1` (`muZeroPhi3`, `satisfiesUniversalSystemOn_muZero`); `Papers.arxiv_2309_06291.erratum_printed_muZero_coeffC_counterexample` (standard Lean axioms) refutes `(5.0.9)` for the printed formula at `β = 1, γ = 10, m₁ = 1, x = 1/2`.
   - In `main.tex:1053`, `(5.0.6)` and `(5.0.9)` alone admit `b = φ₂ = 0` when `φ₁ φ₃ = -1` (`Papers.arxiv_2309_06291.erratum_universal_b_zero_counterexample`, standard Lean axioms); `φ₂ ≠ 0` holds iff `φ₁ φ₃ ≠ -1` (`universal_nonvanishing_iff`), and `exists_local_universal_connection_functions` selects local `C^∞` solutions with both `a c ≠ 0` and `b ≠ 0`.
   - In `main.tex:1107`, the `φ₂'` coefficient in `(5.0.16)` can vanish at `β² e^{4z} = (1 + μ²)²` (`Papers.arxiv_2309_06291.erratum_muNeZeroOdeCoeff_vanishes_at_critical_beta`, standard Lean axioms), whereas `β² e^{4z} ≠ (1 + μ²)²` (automatic when `β = 0`) ensures non-vanishing (`muNeZeroOdeCoeff_ne_zero`).

5. **Domain and Index Notes in Section 3 (`main.tex:703`, `718`, `760`)**:
   - At `main.tex:703`, the proof of Lemma 3.1 (`main.tex:541–547`) writes `s > 5 / 2`, whereas `lemma3_1_opA` establishes quasi-`m`-accretivity for all `s > 3 / 2` as stated in the lemma. Also at `main.tex:703, 718`, `A(u) = -2 u ∂_x` in `X = H^{s-1}(𝕊)` has maximal domain `{v ∈ H^{s-1}(𝕊) | u ∂_x v ∈ H^{s-1}(𝕊)}` (`transportPMap`, `novikovOpA`), which contains `Y = H^s(𝕊)` densely (`lemma3_3_core`, `lemma3_6_A_Lipschitz`) rather than equaling `H^s(𝕊)` literally.
   - At `main.tex:760`, Lemma 3.8 (Eq. `(3.4)`) prints `u, v ∈ B_r(0) ⊆ H^{s-1}` instead of `H^s` (the proof at `main.tex:782` and Kato's `(A3)` at `main.tex:509` use `u, v ∈ B_r(0) ⊆ H^s`); `lemma3_8_B_estimate` proves the global Lipschitz bound `‖B(u) - B(v)‖_{ℒ(H^{s-1})} ≤ C₂ ‖u - v‖_{H^s}` for all `u, v ∈ H^s(𝕊)`.

---

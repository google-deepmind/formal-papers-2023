# Power Tracking Control of Heterogeneous Populations of TCLs with Partially Measured States (`arXiv:2310.07906v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhenhe Zhang, Jun Zheng, and Guchuan Zhu, *Power Tracking Control of Heterogeneous Populations of TCLs with Partially Measured States* (`arXiv:2310.07906v1`, 2023; IEEE Access, 2024). All definitions, lemmas, propositions, theorems, remarks, and joint non-vacuity witnesses are formalized in `Papers.arxiv_2310_07906` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms or `megatheorem` imports.

## Source & Attribution

- **Title**: *Power Tracking Control of Heterogeneous Populations of TCLs with Partially Measured States*
- **Author(s)**: Zhenhe Zhang, Jun Zheng, Guchuan Zhu
- **Copyright**: Copyright © 2023 Zhenhe Zhang, Jun Zheng, Guchuan Zhu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07906 (`arXiv:2310.07906v1`); DOI: https://doi.org/10.1109/ACCESS.2024.3392511; IEEE Access, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Architecture

All declarations live strictly in `namespace Papers.arxiv_2310_07906` and reuse canonical shared comparison-function, derivative-test, and ODE regularity carriers from `Mathlib`, `TauCeti`, and `PaperLib` (`ODE.IsClassK`, `ODE.IsClassKInf`, `ODE.IsClassKL`, `ODE.IsClassL`, `ODE.classKInfInv`, `ODE.IsAbsolutelyContinuousOn`, `TauCeti.deriv_deriv_nonneg_of_isLocalMin`, `IsLocalMinOn.hasDerivWithinAt_Iic_nonpos`, `IsLocalMinOn.hasDerivWithinAt_Ici_nonneg`).

| Module | Contents |
|:--- |:--- |
| [Papers/arxiv_2310_07906/](Papers/arxiv_2310_07906/) | Root export umbrella re-exporting all eight modules |
| [FTISS.lean](Papers/arxiv_2310_07906/FTISS.lean) | Section 2: `GKL` class `IsGeneralClassKL`, `L^∞_loc` norms `IsLocallyEssBounded`/`essSupNorm`, Carathéodory ODEs `IsCaratheodorySol`, FTISS & FTISS Lyapunov functions (`ftiss_of_ftissLyapunov`, Lemma 2.1) |
| [Leibniz.lean](Papers/arxiv_2310_07906/Leibniz.lean) | Intrinsic moving-interval Leibniz differentiation rule and continuity on moving slabs (`movingSlab`, `movingOpen`, `hasDerivAt_moving_intervalIntegral`, `hasDerivAt_moving_intervalIntegral_Ici`) |
| [Model.lean](Papers/arxiv_2310_07906/Model.lean) | Section 3: physical bundle `TCLParams`, Table 1 bundle `table1TCLParams`, drifts, deadband admissibility `(U)`, forced-switch flux `(G1)`–`(G3)`, regularity `(F1)`–`(F3)`, PDEs, BCs, Remark 3.1 (`satisfiesFluxBCs_iff_satisfiesDerivBCs`), total power |
| [ErrorDynamics.lean](Papers/arxiv_2310_07906/ErrorDynamics.lean) | Sections 4.1–4.2: augmented output `powerOutput`, boundary feedback `controlLaw`, Theorem 1 (`error_ode_of_derivBCs`, `error_ode_of_fluxBCs`), Theorem 2 (`errorDynamics_isFTISSLyapunov`, `errorDynamics_isFTISS`) |
| [Conservation.lean](Papers/arxiv_2310_07906/Conservation.lean) | Section 4.3: OFF/ON/total probability mass (`offStateMass`, `onStateMass`, `totalMass`) and Theorem 3 (`mass_conservation_of_derivBCs`, `mass_conservation_of_fluxBCs`) |
| [Nonnegativity.lean](Papers/arxiv_2310_07906/Nonnegativity.lean) | Section 4.3 & Appendix: Theorem 4 (`nonneg_f0`, `nonneg_f1`, `boundary_sum_pos`, `nonneg_and_boundary_sum_pos`, `nonneg_and_boundary_sum_pos_of_fluxBCs`) via exponential barrier contradiction |
| [ClosedLoop.lean](Papers/arxiv_2310_07906/ClosedLoop.lean) | Remark 4.2 continuity (`continuousOn_controlLaw_Ioi`, `continuousOn_controlLaw_Ici`) and combined closed-loop synthesis (`closedLoop_trackingError_ftiss_bound`, `closedLoop_trackingError_ftiss_bound_of_fluxBCs`) |
| [Witness.lean](Papers/arxiv_2310_07906/Witness.lean) | Concrete stationary Fokker–Planck joint non-vacuity witness (`tcl_pde_joint_witness`, `witness_closedLoop_ftiss`) |

## Source Correspondence

- **Section 2 (`TCL_arxiv.tex:128-199`)**:
  - $\mathcal{GKL}$ comparison class (`line 140`): `IsGeneralClassKL`
  - $L^\infty_{\mathrm{loc}}([0,\infty))$ & finite-horizon norm (`lines 132, 175`): `IsLocallyEssBounded`, `essSupNorm`
  - Carathéodory ODE trajectories (`\label{eq: nonlinear system}`, `lines 144–151`): `IsCaratheodorySol`
  - FTISS (`\label{Def.FTISS}`, `lines 171–177`): `IsFTISS`
  - FTISS Lyapunov function (`lines 180–189`): `IsFTISSLyapunov`, `isFTISSLyapunov_real`
  - Lemma 2.1 (`\label{LemmaLyapunov}`, `lines 194–198`): `ftiss_of_ftissLyapunov` (proved directly from `ODE.classKInfInv` and the finite-time dissipation comparison ODE without additional axioms)
- **Section 3 (`TCL_arxiv.tex:201-375`)**:
  - Physical parameters and drifts (`lines 203–246`): `TCLParams`, `driftAlpha0`, `driftAlpha1`
  - Coupled Fokker–Planck PDEs (`\label{eq: pdes}`, `lines 248–256`): `SatisfiesTCL_PDEs`, `pde_expanded_f0_Ia`, `pde_expanded_f0_Ib`, `pde_expanded_f1_Ib`, `pde_expanded_f1_Ic`
  - Probability flows and flux BCs (`\label{eq: BC-pf}`, `lines 259–277`): `probFlow`, `SatisfiesFluxBCs`
  - Initial conditions & total power (`\label{eq: IC}`, `lines 287–301`): `SatisfiesICs`, `totalPower`
  - Remark 3.1(i) BC equivalence (`\label{eq: BC}`, `lines 305–322`): `SatisfiesDerivBCs`, `satisfiesFluxBCs_iff_satisfiesDerivBCs`
  - Hypotheses `(G1)`–`(G3)`, `(U)`, `(F1)`–`(F3)` (`lines 332–367`): `IsForcedSwitchFlux`, `IsDeadbandCurves`, `IsStripClassical`, `IsSolutionF0Reg`, `IsSolutionF1Reg`, `IsInitialNonneg`
- **Section 4 & Appendix (`TCL_arxiv.tex:376-664, 834-1029`)**:
  - Augmented output & error (`\label{eqn:output}`, `lines 382–395`): `powerOutput`, `trackingError`
  - Theorem 1 (`\label{Thm:error}`, `lines 399–560`): `controlLaw`, `auxControlPhi`, `errorDisturbance`, `errorRHS`, `error_ode_of_derivBCs`, `error_ode_of_fluxBCs`
  - Remark 4.2 (`lines 563–565`): `continuousOn_controlLaw_Ioi`, `continuousOn_controlLaw_Ici`
  - Theorem 2 (`\label{Them: ftiss}`, `lines 569–599`): `errorDynamics_isFTISSLyapunov`, `errorDynamics_isFTISS`, `errorDynamics_isFTISS_witness`
  - Theorem 3 (`\label{Prop. conservation}`, `lines 604–654`): `offStateMass`, `onStateMass`, `totalMass`, `mass_conservation_of_derivBCs`, `mass_conservation_of_fluxBCs`
  - Theorem 4 (`\label{Prop-nonnegative}`, `lines 655–662, 834–1029`): `nonneg_f0`, `nonneg_f1`, `f0_xUnder_pos`, `f1_xOver_pos`, `boundary_sum_pos`, `nonneg_and_boundary_sum_pos`, `nonneg_and_boundary_sum_pos_of_fluxBCs`
  - End-to-end closed-loop theorem and stationary non-vacuity witness: `closedLoop_trackingError_ftiss_bound`, `closedLoop_trackingError_ftiss_bound_of_fluxBCs`, `tcl_pde_joint_witness`, `witness_closedLoop_ftiss`

## Simulation & Experimental Section Note

Section 5 (`TCL_arxiv.tex:666-826`, *Experimental Validation*) presents finite-population Monte Carlo numerical simulations for 1,000 and 100,000 AC units (Tables 1–2 and Figures 3–6) with discrete histogram estimates and lockout timers; those empirical simulation tables and plots contain no mathematical theorems to prove, while the Table 1 physical parameters are formalized in `table1TCLParams`.

## Notation and Typographical Notes

Every theorem and proposition in `arXiv:2310.07906v1` is mathematically valid (see `## Formalization Notes`). Minor typographical and notation slips in the compiled source `TCL_arxiv.tex` are resolved transparently in the Lean definitions without altering any mathematical claim:

- **Lines 290–293 (`\eqref{eq: IC}`)**: writes `f_0(0, x)` and `f_1(0, x)` with reversed `(t, x)` arguments relative to `f_i(x, t)` used throughout the paper; formalized consistently as `f₀ x 0` and `f₁ x 0`.
- **Lines 340–341 (`S_{ab}`, `S_{bc}`)**: writes `\cup` instead of `\cap` between the two subdomain regularity spaces; both `I_a`/`I_b` (respectively `I_b`/`I_c`) regularity properties are required and formalized in `IsSolutionF0Reg` and `IsSolutionF1Reg`.
- **Line 390**: prints `\overline{x} = x_{sp} - \delta_0/2` and `\underline{x} = x_{sp} + \delta_0/2`, swapping the upper and lower deadband bounds relative to `\underline{x} < \overline{x}` used throughout Section 3, Figure 2, and `IsDeadbandCurves`.
- **Line 504**: cites `\eqref{BC6}` instead of `\eqref{BC5}` when substituting the derivative jump at `\overline{x}` between `\eqref{Step1}` and `\eqref{eq: Step2_1}`.
- **Lines 716–723 (`\eqref{eqn:curve}`–`\eqref{eqn:constraint}`, Section 5 Simulation setup)**: omits `+ y_d(t_i)` on the right-hand side of `\eqref{eqn:curve}`, duplicates `\ddot{y}_d(t_i)` in `\eqref{eqn:constraint}` (omitting `\ddot{y}_d(t_f)`), and prints positive signs on `a_1 = 420` and `a_3 = 315` instead of alternating signs (`-420`, `-315`) for the smooth transition polynomial.
- **Line 834 (`Appendix: Proof of Theorem~5`)**: headings number the appendix proof as `Theorem~5` while Section 4.3 labels the non-negativeness result `Theorem 4`.
- **Lines 965, 999, 1004–1008 (Appendix proof)**: line 965 references `(G1)` and `(G2)` where `(G1)` and `(G3)` (`|g_s| \le 1`) give the mean-value bound; line 999 writes `\partial_t \hat{f}_0(0^+, t)` instead of `\partial_y \hat{f}_0(0^+, t)` in `\eqref{hat-v-BC1}`; and Case 4 (lines 1004–1008) repeats the Case 3 Robin-boundary inequality at `0^+` even though `y_0 = 1` was already excluded at line 944 by Dirichlet condition `\eqref{hat-v-BC3}` (`\hat{f}_0(1^-, t) = 0`).

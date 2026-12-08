# Shallow Water Waves with Bottom Friction over Idealised Bottom Topographies (`arXiv:2304.14584v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Analysing the impact of bottom friction on shallow water waves over idealised bottom topographies*
- **Author(s)**: Chang Liu, Antwan D. Clark
- **Copyright**: Copyright © 2023 Chang Liu, Antwan D. Clark (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.14584 (`arXiv:2304.14584v1`); DOI: https://doi.org/10.1080/03091929.2023.2204430; arXiv physics.flu-dyn (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview & Scope

This directory contains a `sorry`-free Lean 4 formalization of all mathematical definitions,
lemmas, propositions, theorems, and corollaries in `main.tex`
(`arXiv:2304.14584v1`), with explicit counterexamples and sharp repairs for two statement
discrepancies in `eq:inertial_geostrophic_inf_time_h` (Corollary 1) and `eq:ODE_tan_v`
(Theorem 4) documented below. All declarations reside strictly inside
`namespace Papers.arxiv_2304_14584` and are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with no external axioms.

- **Formalized scope**: All governing definitions (`eq:SWE_non_dimen`, `eq:idealBottomForm`,
  `eq:SWE_initial`, `eq:ADM_iter_Linv`, `eq:ADM_An`, `eq:partial_sum`), initial condition classes
  (Conditions I–VII), Lemmas 1–4, Theorems 1–7, and Corollary 1 from Sections 2–3 and Appendices A–E
  of `main.tex`.
- **Non-theorem empirical content outside scope**: Section 4 (`sec:numerical`, parameter and error
  tables `tab:parameters_summary_friction` and `tab:residue_summary_friction`, discretized integral
  squared error evaluations `eq:E_int`, and velocity/height plots
  `SWE_uvh_ana_index_{41,53}_t_{0,1,10000}.png`) presents numerical validations and visualizations
  rather than mathematical theorems, and Section 5 (`sec:conclusion`) is prose discussion; both lie
  outside the formalization scope.

---

## Formalization Notes

Two printed equations in `main.tex` (`arXiv:2304.14584v1`) differ
from the governing shallow-water system `eq:SWE_non_dimen`; both admit explicit Lean 4
counterexamples (under standard Lean axioms) satisfying all standing hypotheses of the paper and
are accompanied by sharp repaired theorems from which all downstream results are proved (with no
downstream results omitted):

1. **Corollary 1 (`cor:linear_growing`, `eq:inertial_geostrophic_inf_time_h`, `main.tex:494,1250`, `arXiv:2304.14584v1`) —
   Transient Integral Offset in Long-Term Free-Surface Height**:
   - Under flat bottom topography ($D = 0$), constant Coriolis force $\bar{f} \neq 0$, friction
     coefficient $\bar{\tau} > 0$, and Condition I–IV initial data $u_0(x, y) = \tilde{u}_0(0)$,
     $v_0(x, y) = \tilde{v}_0(0)$, $h_0(x, y) = \tilde{h}_0(0) + \tilde{h}_x x + \tilde{h}_y y$,
     the printed equation `eq:inertial_geostrophic_inf_time_h` (`main.tex:494`, and Appendix C at
     `main.tex:1250`) writes
     $$h(x, y, t) = \frac{\bar{\tau}(\tilde{h}_x^2 + \tilde{h}_y^2) t}{F^2(\bar{f}^2 + \bar{\tau}^2)} + \tilde{h}_0(0) + \tilde{h}_x x + \tilde{h}_y y.$$
   - In Theorem 2 (`eq:ODE_sin` / `eq:solution_decaying_inertial_geostrophic`), the spatial constant
     mode satisfies $\frac{\mathrm{d}}{\mathrm{d}t}\tilde{h}_0(t) = -\tilde{h}_x\tilde{u}_0(t) - \tilde{h}_y\tilde{v}_0(t)$.
     Integrating from $0$ to $t$ adds to $\tilde{h}_0(0) + \alpha t$ (where
     $\alpha = \frac{\bar{\tau}(\tilde{h}_x^2 + \tilde{h}_y^2)}{F^2(\bar{f}^2 + \bar{\tau}^2)}$)
     the cumulative integral of the exponentially decaying transient velocity deviation
     $(\tilde{u}_0(s) - u_\infty, \tilde{v}_0(s) - v_\infty)$. As $t \to \infty$, that improper
     integral converges to the generally nonzero constant
     $$C_\infty = \int_0^\infty \bigl(-\tilde{h}_x(\tilde{u}_0(s) - u_\infty) - \tilde{h}_y(\tilde{v}_0(s) - v_\infty)\bigr)\,\mathrm{d}s = \frac{(\bar{f}\tilde{h}_y - \tilde{h}_x\bar{\tau})(u_0 - u_\infty) - (\bar{f}\tilde{h}_x + \tilde{h}_y\bar{\tau})(v_0 - v_\infty)}{\bar{f}^2 + \bar{\tau}^2},$$
     where $(u_\infty, v_\infty)$ are the asymptotic velocities
     `eq:inertial_geostrophic_inf_time_u`–`v`. Appendix C (`main.tex:1242–1251`) passes to
     $\lim_{t \to \infty} \frac{\mathrm{d}}{\mathrm{d}t}\tilde{h}_0(t)$ before integrating, omitting
     $C_\infty$.
   - **Counterexample & sharp repair**: `Papers.arxiv_2304_14584.cor1_printed_offset_counterexample`
     sets $F = 1$, $\bar{f} = 2$, $\bar{\tau} = 1$, $\tilde{h}_x = 1$, $\tilde{h}_y = 0$ under
     Condition III ($u_0 = v_0 = 0$, $h_0(x, y) = x$) and proves that the ADM series yields a
     global `IsSWESolution` with `geoTransientOffset 1 2 1 1 0 0 0 = 3 / 25 ≠ 0` and
     $h(x, y, t) - (\alpha t + x) \to 3 / 25 \neq 0$. The repaired theorem
     `Papers.arxiv_2304_14584.cor1_linear_growing` (and `cor1_condI`–`cor1_condIV`) includes
     `cInf := geoTransientOffset F fBar tauBar hx hy uInit vInit` and proves all five asymptotic
     limits (`u → u_∞`, `v → v_∞`, `dt h → α`, `h - (α t + h̃₀(0) + C_∞ + h̃x x + h̃y y) → 0`,
     and `h / t → α`), alongside `cor1_growthRate_zero_fBar` for the $\bar{f} = 0$ regime
     (`main.tex:505`).

2. **Theorem 4 (`thm:ADM_order_n_tan_v`, `eq:ODE_tan_v`, `main.tex:772`, `arXiv:2304.14584v1`) —
   Omitted Friction Term in the Reduced Height ODE**:
   - Under flat bottom topography ($D = 0$) and initial conditions $v_0(x, y) = -\bar{f} x - \bar{\tau} y$,
     $\partial_{xx} u_0 = \partial_{yy} u_0 = \partial_{xy} u_0 = 0$, $\partial_x h_0 = \partial_y h_0 = 0$,
     Theorem 4 reduces $(u, v, h)$ to $u(x, y, t) = \tilde{u}_0(t) + \tilde{u}_x(t) x + \tilde{u}_y(t) y$,
     $v(x, y, t) = -\bar{f} x - \bar{\tau} y$, $h(x, y, t) = \tilde{h}_0(t)$ and prints the fourth
     reduced ODE (`main.tex:772`) as $\frac{\mathrm{d}}{\mathrm{d}t}\tilde{h}_0(t) = -\tilde{h}_0(t)\tilde{u}_x(t)$.
   - Substituting the ansatz into the mass conservation equation
     $\partial_t h + \partial_x(u h) + \partial_y(v h) = 0$ (`eq:SWE_non_dimen` with $D = 0$) gives
     $\partial_x(u h) = \tilde{u}_x(t)\tilde{h}_0(t)$ and $\partial_y(v h) = -\bar{\tau}\tilde{h}_0(t)$,
     so the exact coefficient ODE is
     $$\frac{\mathrm{d}}{\mathrm{d}t}\tilde{h}_0(t) = -\tilde{h}_0(t)\tilde{u}_x(t) + \bar{\tau}\tilde{h}_0(t),$$
     matching the symmetric $+\bar{\tau}\tilde{h}_0(t)$ term in `eq:ODE_tan_u` (`main.tex:635`) and
     the closed-form height $h(x, y, t) = \tilde{h}_0(0)\mathrm{e}^{\bar{\tau} t}\sec(\bar{f} t)$
     in Theorem 6 (`thm:anticyclonic_finite_escape_v`, `eq:case52_exact_c`, `main.tex:849`).
   - **Counterexample & sharp repair**: `Papers.arxiv_2304_14584.thm4_printed_ode_counterexample`
     sets $F = 1$, $\bar{f} = 1$, $\bar{\tau} = 1$, $\tilde{h}_0(0) = 1$ on $T = (-\pi/2, \pi/2)$
     with $u(x, y, t) = (-x - y)\tan t$, $v(x, y, t) = -x - y$, $h(x, y, t) = \mathrm{e}^t / \cos t$,
     proving `IsSWESolutionOn` on $T$ while `HasDerivAt h̃₀ 1 0` and `-h̃₀ 0 * ũ_x 0 = 0 ≠ 1`.
     `Papers.arxiv_2304_14584.thm4_printed_ode_adm_counterexample` strengthens this directly to
     the canonical `admSeq` Adomian series satisfying all hypotheses of Lemma 4 and Theorem 4.
     `Papers.arxiv_2304_14584.swe_iff_ode_tan_v`, `thm4_adm_order_n_tan_v_on`, and
     `Papers.arxiv_2304_14584.thm4_adm_order_n_tan_v` prove the repaired ODE system, and all
     downstream Theorem 6 claims (`thm6_anticyclonic_finite_escape_v*`, `thm6_ode_unique`,
     `thm6_finite_escape_blowup`) are proved from this repaired system (no downstream results
     omitted).

---

## Module Map

| File | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_14584/` | Root umbrella re-exporting the formalization modules |
| `Papers/arxiv-2304.14584/Defs.lean` | Partial derivatives (`dx`, `dy`, `dt`, `vorticity`), Clairaut symmetry, 2D polynomial classification, `idealTopography`, `adomianPoly`, `partialSum`, `IsADMSeq`, `admSeq`, `IsSWESolutionOn`, `IsSWESolution` |
| `Papers/arxiv-2304.14584/Ansatz.lean` | Section 2 & Appendix A: `admSeq_poly_of_initial`, Lemma 1 (`lemma1_partialDeriv_coeff`, `lemma1_partialDeriv_coeff_all`), Theorem 1 (`thm1_adm_ansatz_connection_on`, `thm1_adm_ansatz_connection`), partial-sum properties (`partialSum_poly_of_initial`, `partialSum_tendsto_of_summable`), non-vacuity checks |
| `Papers/arxiv-2304.14584/GeostrophicOscillation.lean` | Section 3.1 & Appendices B–C: Conditions I–IV, `geoMatrix`, `geoForcing`, `geoExactMatrixExp`, Lemma 2 (`lemma2_partialDeriv_coeff_sin`), Theorem 2 (`thm2_admSeq_summable`, `thm2_adm_order_n_sin`, `thm2_explicit_solution_sin`, `thm2_condI`–`thm2_condIV`), Corollary 1 (`cor1_linear_growing`, `cor1_growthRate_zero_fBar`, `cor1_condI`–`cor1_condIV`, `cor1_printed_offset_counterexample`), non-vacuity check |
| `Papers/arxiv-2304.14584/PowerSeriesODE.lean` | Real power series calculus (`hasDerivAt_tsum_pow_of_isOpen`, `tsum_pow_mul_tsum_pow_of_isOpen`, `eq_zero_of_tsum_pow_eq_zero`, `eq_of_tsum_pow_eq`, `exists_powerSeries_of_differentiableOn_complex_ball`, `exists_tan_and_exp_div_cos_powerSeries`, `exists_hasSum_pow_of_analyticAt`) and `IsTanUODECoeffRec` local summability and ODE equivalence |
| `Papers/arxiv-2304.14584/AnticyclonicADM.lean` | Section 3.2 & Appendices D–E: Conditions V–VII, vorticity lemmas, Lemma 3 (`lemma3_partialDeriv_coeff_tan_u`), Theorem 3 (`swe_iff_ode_tan_u`, `TanUADMSolutionOn`, `thm3_adm_order_n_tan_u_on`, `thm3_adm_order_n_tan_u`), Lemma 4 (`lemma4_partialDeriv_coeff_tan_v`), Theorem 4 (`swe_iff_ode_tan_v`, `TanVADMSolutionOn`, `thm4_adm_order_n_tan_v_on`, `thm4_adm_order_n_tan_v`, `thm4_printed_ode_counterexample`), non-vacuity checks |
| `Papers/arxiv-2304.14584/AnticyclonicSolutions.lean` | Section 3.2: Theorem 5 (`thm5_anticyclonic_finite_escape_u*`, `thm5_ode_unique`, `thm5_finite_escape_blowup`), Theorem 6 (`thm6_anticyclonic_finite_escape_v*`, `thm6_ode_unique`, `thm6_finite_escape_blowup`), Theorem 4 ADM counterexample (`thm4_printed_ode_adm_counterexample`), Theorem 7 (`thm7_adm_components`, `thm7_exp_grow`, `thm7_exp_grow_unique`), non-vacuity checks |

---

## Source-to-Lean Correspondence

| Compiled TeX (`main.tex`) | Lean declarations (`Papers.arxiv_2304_14584`) |
| :--- | :--- |
| Governing PDE (`eq:SWE_non_dimen`, L57) | `IsSWESolutionOn`, `IsSWESolution` |
| Ideal topography (`eq:idealBottomForm`, L69) | `idealTopography`, `idealTopography_zero` |
| ADM recurrence & partial sums (`eq:ADM_iter_Linv`, `eq:ADM_An`, `eq:partial_sum`, L98–133) | `adomianPoly`, `partialSum`, `IsADMSeq`, `admSeq`, `isADMSeq_admSeq`, `eq_admSeq_of_isADMSeq` |
| Lemma 1 (`ADM:PartialDerivativeCoeffLemma`, L137–178, App. A) | `lemma1_partialDeriv_coeff_all`, `lemma1_partialDeriv_coeff`, `lemma1_nonvacuous` |
| Theorem 1 (`thm:ADM_Ansatz_Connection`, L184–254) | `admSeq_poly_of_initial`, `thm1_adm_ansatz_connection_on`, `thm1_adm_ansatz_connection`, `partialSum_poly_of_initial`, `partialSum_tendsto_of_summable`, `thm1_nonvacuous` |
| Conditions I–IV (`eq:IC_cond_I`–`eq:IC_cond_IV`, L271–292) | `condI_u₀`, `condI_v₀`, `condI_h₀`, `condII_u₀`, `condIII_h₀`, `condIV_h₀`, `cond{I,II,III,IV}_ic_partials` |
| Lemma 2 (`ADM:PartialDerivativeCoeffLemma_sin`, L298–338, App. B) | `admSeq_succ_eq`, `lemma2_partialDeriv_coeff_sin` |
| Theorem 2 (`thm:ADM_order_n_sin`, L342–485) | `geoMatrix`, `geoForcing`, `geoExactMatrixExp`, `exp_geoMatrix_eq`, `thm2_admSeq_summable`, `thm2_adm_order_n_sin`, `thm2_explicit_solution_sin`, `GeoOscSolution`, `thm2_cond{I,II,III,IV}`, `thm2_cor1_nonvacuous` |
| Corollary 1 (`cor:linear_growing`, L488–505, App. C) | `geoLimitU`, `geoLimitV`, `geoGrowthRate`, `geoTransientOffset`, `cor1_linear_growing`, `cor1_growthRate_zero_fBar`, `GeoLinearGrowth`, `cor1_cond{I,II,III,IV}`, `cor1_printed_offset_counterexample`, `thm2_cor1_nonvacuous` |
| Conditions V–VII (`eq:IC_cond_V`–`eq:IC_cond_VII`, L512–529) | `cond{V,VI,VII}_{u₀,v₀,h₀}`, `vorticity_cond{V,VI,VII}`, `cond{V,VI,VII}_satisfies_tan_{u,v}_ic` |
| Lemma 3 (`ADM:PartialDerivativeCoeffLemma_tan_u`, L534–587, App. D) | `admSeq_tan_u_coeffs`, `lemma3_partialDeriv_coeff_tan_u` |
| Theorem 3 (`thm:ADM_order_n_tan_u`, L589–664) | `swe_iff_ode_tan_u`, `TanUADMSolutionOn`, `thm3_adm_order_n_tan_u_on`, `thm3_adm_order_n_tan_u`, `thm3_nonvacuous` |
| Lemma 4 (`ADM:PartialDerivativeCoeffLemma_tan_v`, L667–722, App. E) | `admSeq_tan_v_coeffs`, `lemma4_partialDeriv_coeff_tan_v` |
| Theorem 4 (`thm:ADM_order_n_tan_v`, L724–801) | `swe_iff_ode_tan_v`, `TanVADMSolutionOn`, `thm4_adm_order_n_tan_v_on`, `thm4_adm_order_n_tan_v`, `thm4_printed_ode_counterexample`, `thm4_printed_ode_adm_counterexample`, `thm4_nonvacuous` |
| Theorem 5 (`thm:anticyclonic_finite_escape_u`, L803–833) | `thm5_anticyclonic_finite_escape_u_on`, `thm5_anticyclonic_finite_escape_u`, `thm5_ode_unique`, `thm5_anticyclonic_finite_escape_u_unique`, `thm5_anticyclonic_finite_escape_u_adm`, `thm5_finite_escape_blowup`, `thm5_nonvacuous` |
| Theorem 6 (`thm:anticyclonic_finite_escape_v`, L835–859) | `thm6_anticyclonic_finite_escape_v_on`, `thm6_anticyclonic_finite_escape_v`, `thm6_ode_unique`, `thm6_anticyclonic_finite_escape_v_unique`, `thm6_anticyclonic_finite_escape_v_adm`, `thm6_finite_escape_blowup`, `thm6_nonvacuous` |
| Theorem 7 (`thm:theorem_exp_grow`, L862–949) | `thm7_adm_components`, `thm7_exp_grow`, `thm7_exp_grow_unique`, `thm7_nonvacuous` |

---

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2304_14584'
```

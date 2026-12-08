# Formalization of *Ion Flow Dynamics with Higher-Order Permanent Charge* (`arXiv:2312.16872v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hamid Mofidi, *"Ion Flow Dynamics with Higher-Order Permanent Charge"* (`arXiv:2312.16872v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms and zero unproven conjecture hypotheses. All declarations reside in `namespace Papers.arxiv_2312_16872` under `Papers/arxiv_2312_16872/`.

## Formalization Notes

The notes below record four statement discrepancies identified while formalizing Hamid Mofidi, *"Ion Flow Dynamics with Higher-Order Permanent Charge"*, `arXiv:2312.16872v1` (`PNP-Q2_12-2023.tex`, submitted 2023-12-28, CC BY 4.0). Each item is accompanied by a compiling counterexample on regular channel geometries (`expHornChannel`), physical two-species electroneutral baths (`TwoSpeciesBoundary.IsPhysical`, `B.L ≠ B.R`), and perturbed governing solution germs (`IsGoverningSolution`, `HasGoverningExpansion`) in `Papers/arxiv_2312_16872/ErrataCounterexamples.lean` (under `namespace Papers.arxiv_2312_16872`).

---

### 1. Lemma 3.6 (`\label{LemJ2}`, `PNP-Q2_12-2023.tex` lines 527–557, `arXiv:2312.16872v1`): Cubic-Log-Denominator Term in $J_{12}$ and $J_{22}$

- **Printed statement**: Lines 530–535 and 543–548 expand the outer-interval Nernst–Planck flux identity
  $$J_k = \frac{c_k^L - c_k^{a,l}}{H(a)}\left(1 + \frac{z_k(\phi^L - \phi^{a,l})}{\ln c_k^L - \ln c_k^{a,l}}\right)$$
  to order $Q_0^2$ using $\ln c_k^{a,l} = \ln c_{k0}^a + w_{k1} Q_0 + w_{k2} Q_0^2 + O(Q_0^3)$, where $w_{k1} = c_{k1}^{a,l}/c_{k0}^a$.
- **Note**: Expanding $(\ln c_k^L - \ln c_k^{a,l})^{-1} = (D_k - w_{k1} Q_0 - w_{k2} Q_0^2 + O(Q_0^3))^{-1}$ with $D_k = \ln c_k^L - \ln c_{k0}^a$ produces both $+w_{k2}/D_k^2$ and the quadratic geometric-series term $+w_{k1}^2/D_k^3$ at order $Q_0^2$. The printed displays include the $+w_{k2}/D_k^2$ contribution (yielding the $(c_k^L + c_{k0}^a)/D_k^2$ term) while omitting $+w_{k1}^2/D_k^3$. Restoring $+w_{k1}^2/D_k^3$ adds
  $$+\frac{z_1 z_2^2 (c_1^L - c_{10}^a)(c_{11}^a + c_{21}^a)^2 (\phi^L - \phi_0^a)}{\alpha H(1)(\ln c_1^L - \ln c_{10}^a)^3 (c_{10}^a)^2 (z_1 - z_2)^2}$$
  to $J_{12}$ and
  $$+\frac{z_1^2 z_2 (c_2^L - c_{20}^a)(c_{11}^a + c_{21}^a)^2 (\phi^L - \phi_0^a)}{\alpha H(1)(\ln c_2^L - \ln c_{20}^a)^3 (c_{20}^a)^2 (z_1 - z_2)^2}$$
  to $J_{22}$ (and the symmetric cubic-log-denominator terms across $[b, 1]$). Under electroneutrality ($z_1 c_1^L = -z_2 c_2^L$ and $z_1 c_{10}^a = -z_2 c_{20}^a$), these two terms are equal and opposite, so $T_2 = J_{12} + J_{22}$ and the concentration formulas $c_{12}^a, c_{22}^a, c_{12}^b, c_{22}^b$ in Proposition 3.7 are unaffected.
- **Formalized repair & counterexample**: Proved in `second_J₁_left_eq`, `second_J₂_left_eq`, `second_J₁_right_eq`, and `second_J₂_right_eq` (`SecondOrderFluxExpansion.lean`). Theorem `counterexample_lemJ2_fluxes` (`ErrataCounterexamples.lean`) exhibits `G = expHornChannel 0 (1 / 4) (3 / 4)` and `B = { z₁ := 1, z₂ := -1, L := 2, R := 1, V := 1 }`, for which the perturbed governing solution germ satisfies `u₂.J₁ ≠ printedLemJ2_J₁₂ G B u₀ u₁ u₂` and `u₂.J₂ ≠ printedLemJ2_J₂₂ G B u₀ u₁ u₂`.

---

### 2. Proposition 3.7 (`\label{prop-cterms}`, `PNP-Q2_12-2023.tex` lines 598–602, `arXiv:2312.16872v1`): First-Order Cross-Term in $y_2$

- **Printed statement**: Lines 598–602 give the closed-form expression for the second-order middle-layer auxiliary variable $y_2$ obtained by expanding the governing relation
  $$c_1^{b,m} = e^{z_1 z_2 (J_1 + J_2) y} c_1^{a,m} - \frac{Q_0 J_1}{z_1 (J_1 + J_2)}\left(1 - e^{z_1 z_2 (J_1 + J_2) y}\right)$$
  to order $Q_0^2$.
- **Note**: In the subtracted product $-\frac{Q_0 J_1}{z_1(J_1 + J_2)}(1 - e^{z_1 z_2(J_1 + J_2)y})$, the first factor has $O(Q_0)$ term $\frac{J_{10}}{z_1 T_0} Q_0$ and $O(Q_0^2)$ term $\frac{J_{11} T_0 - J_{10} T_1}{z_1 T_0^2} Q_0^2$, while the second factor has $O(1)$ term $1 - c_{10}^b/c_{10}^a$ and $O(Q_0)$ term $-z_1 z_2 (T_0 y_1 + T_1 y_0) \frac{c_{10}^b}{c_{10}^a} Q_0$. The printed formula includes the $(Q_0^2\text{-term}) \times (Q_0^0\text{-term})$ contribution (last line of the display) while omitting the $(Q_0^1\text{-term}) \times (Q_0^1\text{-term})$ Cauchy cross-product, which contributes the additional term
  $$-\frac{J_{10}(T_0 y_1 + T_1 y_0)}{z_1 T_0^2 c_{10}^a}$$
  to $y_2$.
- **Formalized repair & counterexample**: Incorporated in `secondState` (`SecondOrderDefs.lean`) and proved in `second_y_eq` (`SecondOrderSolution.lean`). Theorems `secondState_y_ne_printedPropCterms_y₂`, `counterexample_prop_cterms_y₂`, and `counterexample_prop_cterms_y₂_germ` (`ErrataCounterexamples.lean`) verify that on `G = expHornChannel 0 (1 / 4) (3 / 4)` and `B = { z₁ := 2, z₂ := -1, L := 2, R := 1, V := 0 }`, the perturbed governing solution germ satisfies `u₂.y ≠ printedPropCterms_y₂ G B`.

---

### 3. Proposition 3.8 (`\label{prop-lastJ}`, `PNP-Q2_12-2023.tex` lines 616–679, `arXiv:2312.16872v1`): Propagation into $J_{12}$, $J_{22}$, $\mathcal{A}_2$, $\mathcal{B}_2$, $\mathcal{C}$, and $\phi_2^a$

- **Printed statement**: Lines 619–676 state closed-form expressions for $J_{12}$, $J_{22}$, $\phi_2^a$, $\phi_2^b$, and the linear-system coefficients $\mathcal{A}_1, \mathcal{B}_1, \mathcal{A}_2, \mathcal{B}_2, \mathcal{C}$.
- **Note**: Because Proposition 3.8 substitutes Lemma 3.6 and Proposition 3.7 into the outer flux relations and the middle-layer potential relation $\phi^{b,m} = \phi^{a,m} - (z_1 J_1 + z_2 J_2) y$:
  1. Item 1 contributes $+\frac{z_1 z_2^2 (c_1^L - c_{10}^a)(c_{11}^a + c_{21}^a)^2 (V - \phi_0^a)}{\alpha H(1)(\ln c_1^L - \ln c_{10}^a)^3 (c_{10}^a)^2 (z_1 - z_2)^2}$ to $J_{12}$ and $\mathcal{A}_2$, the opposite term $-\frac{z_1 z_2^2 (c_1^L - c_{10}^a)(c_{11}^a + c_{21}^a)^2 (V - \phi_0^a)}{\alpha H(1)(\ln c_1^L - \ln c_{10}^a)^3 (c_{10}^a)^2 (z_1 - z_2)^2}$ to $J_{22}$, and $+\frac{z_1 z_2^2 (c_{10}^b - c_1^R)(c_{11}^b + c_{21}^b)^2 \phi_0^b}{(1 - \beta) H(1)(\ln c_{10}^b - \ln c_1^R)^3 (c_{10}^b)^2 (z_1 - z_2)^2}$ to $\mathcal{B}_2$.
  2. Item 2 contributes $-I_0 \Delta y_2 = -\frac{z_2 J_{10} V (T_0 y_1 + T_1 y_0)}{T_0 c_{10}^a (\ln L - \ln R)}$ to $\mathcal{C}$.
  (In addition, minor typographical conventions in lines 617, 640, and 671–675 write `z_l` for $z_1$, `B_1` for $\mathcal{B}_1$, and lowercase `l, r` for $L, R$.)
- **Formalized repair & counterexample**: Incorporated in `secondCoeffA2`, `secondCoeffB2`, `secondCoeffC`, and `secondState` (`SecondOrderDefs.lean`) and proved in `second_J₁_eq_linear_a`, `second_J₁_eq_linear_b`, `second_J₂_eq_linear_a`, `second_φa_eq`, `second_φb_eq`, and `second_eq_secondState` (`SecondOrderSolution.lean`). Theorems `secondState_φa_ne_printedPropLastJ_φa`, `secondCoeffC_ne_printedPropLastJ_C`, `counterexample_prop_lastJ`, and `counterexample_prop_lastJ_germ` (`ErrataCounterexamples.lean`) establish that on `G = expHornChannel 0 (1 / 4) (3 / 4)` and `B = { z₁ := 1, z₂ := -1, L := 2, R := 1, V := -Real.log 2 }`, `secondCoeffA2 G B ≠ printedPropLastJ_A2 G B`, `secondCoeffB2 G B ≠ printedPropLastJ_B2 G B`, and `u₂.φa ≠ printedPropLastJ_φa G B`, while on `G = expHornChannel 0 (1 / 10) (9 / 10)` and `B = { z₁ := 1, z₂ := -1, L := 2, R := 1, V := Real.log 2 }`, `secondCoeffC G B ≠ printedPropLastJ_C G B`.

---

### 4. Theorem 4.1 (`\label{thm-JLZ}`, `PNP-Q2_12-2023.tex` lines 722–748, `arXiv:2312.16872v1`): Nernst Equilibrium Potentials

- **Printed statement**: Adapting Theorem 4.8 of Ji–Liu–Zhang (*SIAM J. Appl. Math.* **75** (2015), 114–135; `\cite{JLZ15}`), Theorem 4.1 asserts for $B \neq 1$ and $L \neq R$ strict product inequalities $J_{10} J_{11} \lessgtr 0$ and $J_{20} J_{21} \lessgtr 0$ (and strict flux magnitude reduction/enhancement $|J_k(Q_0)| \lessgtr |J_{k0}|$ for small $Q_0 > 0$) across all voltages $V$ in the open intervals $(-\infty, V_q^1)$, $(V_q^1, V_q^2)$, $(V_q^2, \infty)$ in Case (i) and $(-\infty, V_q^2)$, $(V_q^2, V_q^1)$, $(V_q^1, \infty)$ in Case (ii).
- **Note**: By Proposition 3.1 and Proposition 3.3, both $J_{k0}$ and $J_{k1}$ contain the Nernst factor $(z_k V + \ln L - \ln R)$, so their product contains $(z_k V + \ln L - \ln R)^2$:
  $$J_{10} J_{11} = \frac{(L - R) A}{z_1 (z_1 - z_2) H(1)^2 (\ln L - \ln R)^2}\cdot\frac{V_q^1 - V}{V_q^1}\cdot(z_1 V + \ln L - \ln R)^2.$$
  At the Nernst equilibrium potential $V_k^* = -(\ln L - \ln R)/z_k$ (which lies strictly inside one of the open voltage intervals whenever $B \neq 1$ and $B \neq 1 - z_k/z_{3-k}$), $J_{k0} = J_{k1} = 0$, so $J_{k0} J_{k1} = 0$ and $|J_k(Q_0)| \ge 0 = |J_{k0}|$.
- **Formalized repair & counterexample**: `ChannelSignAnalysis.lean` proves both the unconditional non-strict inequalities (`flux_prod_nonpos_nonneg_case_i1` through `flux_prod_nonpos_case_ii3`) on the full open intervals and the strict inequalities (`flux_prod_sign_case_i1` through `flux_prod_sign_case_ii3`, `eventually_flux_abs_case_i1` through `eventually_flux_abs_case_ii3`, and `governing_flux_abs_case_i1` through `governing_flux_abs_case_ii3` in `SecondOrderSolution.lean`) under the Nernst non-vanishing condition $z_k V + \ln L - \ln R \neq 0$. Theorem `counterexample_thm_JLZ_nernst` (`ErrataCounterexamples.lean`) exhibits `G = expHornChannel 0 (1 / 10) (2 / 10)` and `B = { z₁ := 2, z₂ := -1, L := Real.exp 2, R := 1, V := -1 }`, satisfying `V_q^1 < 0 < V_q^2` and `V_q^1 < V < V_q^2` in Case (i1), for which `J_{10} J_{11} = 0` and $|J_1(Q_0)| < |J_{10}|$ fails on the perturbed governing solution germ.

## Source & Attribution

- **Title**: *Ion Flow Dynamics with Higher-Order Permanent Charge*
- **Author(s)**: Hamid Mofidi
- **Copyright**: Copyright © 2023 Hamid Mofidi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16872 (`arXiv:2312.16872v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from `arXiv:2312.16872v1`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, intermediate lemmas, propositions, theorems, and analytical remarks in `PNP-Q2_12-2023.tex` (`arXiv:2312.16872v1`) under standard Lean axioms:

1. **Quasi-1D Poisson–Nernst–Planck Model and Singular-Limit Governing System (Section 2)**:
   - Dimensional steady $n$-species quasi-one-dimensional Poisson–Nernst–Planck ODE boundary-value system (`IsDimensionalSteadyPNP`, `HasDimensionalBoundaryValues`, `ionicCurrent`, `IsElectroneutralBath`), ideal electrochemical potential identity (`idealChemPotential`, `deriv_idealChemPotential`, `nernstPlanck_flux_idealChemPotential`), dimensionless rescaling on $[0, 1]$ (`debyeRatioSq`, `rescaledCoord`, `physicalCoord`, `permanentCharge`, `IsDimensionlessSteadyPNP`, `HasDimensionlessBoundaryValues`), and two-way equivalence under nondimensionalization (`isDimensionlessSteadyPNP_iff_rescaled`, `hasDimensionlessBoundaryValues_iff_rescaled`).
   - Regular narrow-channel geometry (`ChannelGeometry`, `ChannelGeometry.IsRegular`, cumulative inverse cross-sectional area $H(x) = \int_0^x h^{-1}(s)\,ds / \int_0^1 h^{-1}(s)\,ds \cdot H(1)$ via `ChannelGeometry.cumInvArea`, geometric ratios $\alpha = H(a)/H(1)$ and $\beta = H(b)/H(1)$), exponential horn channels (`expHornChannel`, `isRegular_expHornChannel`, `cumInvArea_expHornChannel`), physical two-species electroneutral bath boundary data (`TwoSpeciesBoundary`, `TwoSpeciesBoundary.IsPhysical`), and the 11-unknown singular-limit governing algebraic matching system (`GoverningState`, `IsGoverningSolution`, `currentCoeff`, `totalFluxCoeff`).

2. **Smooth Perturbation Germs and Asymptotic Expansions in Small Permanent Charge $Q_0$ (Section 3)**:
   - Quadratic Taylor-jet calculus $f(Q_0) = a_0 + a_1 Q_0 + a_2 Q_0^2 + O(Q_0^3)$ as $Q_0 \to 0$ (`HasQuadExpansion`, `HasPrimaryExpansion`, `HasGoverningExpansion`), smooth Implicit Function Theorem construction of the perturbed governing solution germ $u(Q_0)$ around $Q_0 = 0$ (`exists_smooth_governingSolution_germ`, `exists_smooth_governingSolution_full_expansion`), and exact nonlinear three-interval telescoping identities (`IsGoverningSolution.totalFlux_global_eq`, `current_left_eq`, `current_right_eq`).
   - **Zeroth- and First-Order Perturbation Theory (Section 3.1)**: Uniqueness and closed-form characterization of the uncharged state `u₀ = zerothState G B` (Proposition 3.1, `\label{prop-zeroth}`: `zeroth_eq_zerothState` and all layer/flux/current identities) and the linear permanent-charge response `u₁ = firstState G B` (Lemma 3.2, and Proposition 3.3, `\label{prop-first}`: `first_eq_firstState`, `paramA`, `paramB`, `paramLambda`, and all 11 component and layer formulas).
   - **Second-Order Perturbation Theory (Section 3.2)**: Second-order interface charge-balance and Donnan potential-jump expansions (Lemma 3.4, `\label{LemQuad1}`: `interface_second_order_coeffs`, `second_charge_balance_a`, `second_charge_balance_b`, `second_potential_jump_a`, `second_potential_jump_b`), boundary-layer concentration and potential 2-jets together with the Maclaurin logarithmic charge-ratio expansion (Lemma 3.5, and Remark 3.1: `hasQuadExpansion_log_chargeRatio_a`, `hasQuadExpansion_φal`, `hasQuadExpansion_φbr`, `hasQuadExpansion_c₁al`–`hasQuadExpansion_c₁bm`), second-order outer-interval Nernst–Planck species fluxes (Lemma 3.6, `\label{LemJ2}`: `hasQuadExpansion_totalFlux_mul_y`, `second_J₁_left_eq`, `second_J₂_left_eq`, `second_J₁_right_eq`, `second_J₂_right_eq`), second-order intermediate concentrations and transit variable (Proposition 3.7, `\label{prop-cterms}`: `second_c₁a_eq`–`second_c₂b_eq`, `second_y_eq`), and closed-form linear-system solution for $\phi_2^a, \phi_2^b, J_{12}, J_{22}$ with unconditional determinant negativity $\mathcal{A}_1 - \mathcal{B}_1 + (z_1 - z_2) y_0 \mathcal{A}_1 \mathcal{B}_1 < 0$ (`secondCoeffDenom_neg`, Proposition 3.8 `\label{prop-lastJ}`, Remark 3.2: `second_eq_secondState`, `governing_expansion_eq_states`).

3. **Flux-Current Asymptotics, Critical-Voltage Sign Regimes, and Quadratic Magnitude Effects (Section 4)**:
   - Diffusion-weighted species fluxes $\mathcal{J}_k(Q_0) = D_k J_k(Q_0)$ and total ionic current $\mathcal{I}(Q_0) = z_1 D_1 J_1(Q_0) + z_2 D_2 J_2(Q_0)$ (`scaledSpeciesFlux`, `scaledIonicCurrent`, `scaledCurrentCoeff`, `scaledIonicCurrent_eq_ionicCurrent`).
   - Logarithmic-mean parameter bounds (`0 < paramB G B`, `(B.L - B.R) * paramA G B < 0`, two-sided `zerothScaleA`/`zerothScaleB` bounds on `paramB`), opposite-sign critical-voltage dichotomy (`criticalVoltage_sign_dichotomy`), all six sign regimes `(i1)`–`(i3)` and `(ii1)`–`(ii3)` of Theorem 4.1 both in unconditional non-strict form and in strict form away from the Nernst equilibrium potentials $z_k V + \ln L - \ln R = 0$, eventual small-positive-$Q_0$ flux magnitude comparisons $|J_k(Q_0)| \lessgtr |J_{k0}|$ directly on governing solution germs (`governing_flux_abs_case_i1`–`governing_flux_abs_case_ii3`), concrete `expHornChannel` witnesses realizing both critical-voltage orderings (`expHornChannel_criticalVoltage_case_i`, `expHornChannel_criticalVoltage_case_ii`), and Subsection 4.2 quadratic-order magnitude comparisons (`HasQuadExpansion.isLittleO_abs_sq_sub_linear`, `eventually_abs_lt_of_zero_first_mul_neg`, `eventually_abs_gt_of_zero_first_mul_pos`).
   - Note: Figures 1–4 in Section 4 are numerical Python heatmap illustrations of the analytical formulas above rather than separate mathematical statements. Four algebraic/boundary-case adjustments to printed displays in `arXiv:2312.16872v1` are documented with compiling counterexamples in `## Formalization Notes` and `Papers/arxiv_2312_16872/ErrataCounterexamples.lean`.

## Module Structure

| Module | Source Coverage (`PNP-Q2_12-2023.tex`) | Key Declarations (`namespace Papers.arxiv_2312_16872`) |
|:--- |:--- |:--- |
| `GoverningEquations.lean` | Section 2 | `IsDimensionalSteadyPNP`, `IsDimensionlessSteadyPNP`, `isDimensionlessSteadyPNP_iff_rescaled`, `ChannelGeometry`, `expHornChannel`, `TwoSpeciesBoundary`, `GoverningState`, `IsGoverningSolution` |
| `PerturbationGerm.lean` | Section 3 (`\eqref{k0j_expan}`, smooth germ construction) | `HasQuadExpansion`, `interfacePotentialJump`, `HasPrimaryExpansion`, `HasGoverningExpansion`, `exists_smooth_governingSolution_germ` |
| `ZerothFirstDefs.lean` | Section 3.1 closed-form states & exact telescoping | `IsGoverningSolution.totalFlux_global_eq`, `current_left_eq`, `current_right_eq`, `zerothScaleA`, `zerothScaleB`, `zerothState`, `paramA`, `paramB`, `paramLambda`, `firstState` |
| `SecondOrderDefs.lean` | Sections 3.2 & 4 closed-form coefficients | `secondCoeffA1`, `secondCoeffB1`, `secondCoeffA2`, `secondCoeffB2`, `secondCoeffC`, `secondCoeffA3`, `secondCoeffB3`, `secondCoeffDenom`, `secondState`, `scaledSpeciesFlux`, `scaledIonicCurrent`, `criticalVoltage1`, `criticalVoltage2` |
| `ZerothOrder.lean` | Section 3.1, Proposition 3.1 | `zeroth_eq_zerothState`, `isGoverningSolution_zero_zerothState`, `zeroth_y_eq`, `zeroth_J₁_eq`, `zeroth_J₂_eq` |
| `FirstOrder.lean` | Section 3.1, Lemma 3.2 & Proposition 3.3 | `first_charge_balance_a`, `first_φam_eq`, `hasQuadExpansion_φal_first`, `first_eq_firstState`, `first_c₁a_eq`–`first_J₂_eq`, `exists_smooth_governingSolution_germ_zeroth_first` |
| `InterfaceSecondOrder.lean` | Section 3.2, Lemma 3.4, Remark 3.1, Lemma 3.5 | `interface_second_order_coeffs`, `second_charge_balance_a`, `second_potential_jump_a`, `hasQuadExpansion_log_chargeRatio_a`, `hasQuadExpansion_c₁al`–`hasQuadExpansion_c₁bm` |
| `SecondOrderFluxExpansion.lean` | Section 3.2, Lemma 3.5 & Lemma 3.6 | `hasQuadExpansion_φal`, `hasQuadExpansion_φbr`, `hasQuadExpansion_totalFlux_mul_y`, `second_J₁_left_eq`, `second_J₂_left_eq`, `second_J₁_right_eq`, `second_J₂_right_eq` |
| `ChannelSignAnalysis.lean` | Section 3.2 determinant & Section 4 | `secondCoeffDenom_neg`, `paramB_pos`, `sub_mul_paramA_neg`, `criticalVoltage_sign_dichotomy`, `flux_prod_sign_case_i1`–`flux_prod_sign_case_ii3`, `expHornChannel_criticalVoltage_case_i`, `expHornChannel_criticalVoltage_case_ii`, `HasQuadExpansion.isLittleO_abs_sq_sub_linear` |
| `SecondOrderSolution.lean` | Section 3.2, Propositions 3.7–3.8, Remark 3.2, & Section 4 governing corollaries | `second_totalFlux_eq`, `second_c₁a_eq`–`second_c₂b_eq`, `second_y_eq`, `second_J₁_eq_linear_a`, `second_J₁_eq_linear_b`, `second_eq_secondState`, `governing_expansion_eq_states`, `exists_smooth_governingSolution_full_expansion`, `governing_flux_abs_case_i1`–`governing_flux_abs_case_ii3` |
| `ErrataCounterexamples.lean` | Disproof witnesses for `## Formalization Notes` | `counterexample_lemJ2_fluxes`, `secondState_y_ne_printedPropCterms_y₂`, `secondCoeffC_ne_printedPropLastJ_C`, `secondState_φa_ne_printedPropLastJ_φa`, `counterexample_thm_JLZ_nernst` |

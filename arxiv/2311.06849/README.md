# Analytic Regularity for a Singularly Perturbed Fourth-Order Reaction-Diffusion BVP

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of P. Constantinou and C. Xenophontos, *Analytic regularity for a singularly perturbed fourth order reaction-diffusion boundary value problem* (`arXiv:2311.06849`).

## Formalization Notes

This log records all mathematical and typographical discrepancies identified between the compiled preprint `main.tex` (`arXiv:2311.06849`) and the formalized statements in `Papers/arxiv-2311.06849/`. All main results (`thm:main0`, `cor_BLn`, `thm:main`) remain true once the minor upstream inaccuracies below are corrected; explicit counterexamples to the literal source statements are formalized in `Papers/arxiv-2311.06849/ErrataCounterexamples.lean` under standard Lean axioms.

### 1. Proposition 1 (`prop:aux`, `main.tex:306-317`) — Missing forcing scale $C_g$

- **Literal source statement**: States that every solution $w$ of $-( \alpha w' )' + \beta w = g$ on $(0, 1)$ with $w(0) = g^-$, $w(1) = g^+$ satisfies $\|w^{(n)}\|_{\infty, I} \le C(|g^-| + |g^+|)\gamma^n n!$, omitting the right-hand side bound $C_g$ where $\|g^{(n)}\|_{\infty, I} \le C_g \gamma_g^n n!$.
- **Counterexample**: For $\alpha \equiv 1$, $\beta \equiv 0$, $g \equiv 1$ ($C_g = 1$), and $g^- = g^+ = 0$, the exact solution $w(x) = x(1 - x)/2$ satisfies $\|w\|_{\infty, I} \ge 1/8 > 0$, contradicting $C(|g^-| + |g^+|) = 0$. Formalized in `Papers.arxiv_2311_06849.prop_aux_literal_false` and `prop_aux_literal_not_forall`.
- **Formalization**: `prop_aux` and `prop_aux_uniform` in `Papers/arxiv-2311.06849/SturmLiouvilleBounds.lean` establish the sharp bound $\|w^{(n)}\|_{\infty, I} \le C (C_g + |g^-| + |g^+|) \gamma^n n!$.

### 2. Proposition 2 (`prop:MXO`, `main.tex:325-333`) — Factor $2^l$ vs. $4^l = 2^{2l}$

- **Literal source statement**: Prints $(C_1 l + \tilde{\rho})^{2l} \le 2^l (C_1 l)^{2l} + 2^l \tilde{\rho}^{2l} \le \gamma^l (l^{2l} + \tilde{\rho}^{2l})$ with $\gamma = 2 \max\{1, C_1^2\}$.
- **Counterexample**: At $C_1 = 1$, $\tilde{\rho} = 1$, and $l = 2$, $(1 \cdot 2 + 1)^4 = 81 > 68 = 2^2 \cdot 2^4 + 2^2 \cdot 1^4$. Formalized in `Papers.arxiv_2311_06849.prop_MXO_literal_false`.
- **Formalization**: Applying $(a + b)^{2l} \le (2 \max\{a, b\})^{2l} \le 2^{2l} (a^{2l} + b^{2l}) = 4^l (a^{2l} + b^{2l})$ yields factor $4^l$ and $\gamma = 4 \max\{1, C_1^2\}$, proved in `prop_MXO_ineq1_corrected` (`Papers/arxiv-2311.06849/Preliminaries.lean`). The second inequality of Proposition 2 holds verbatim (`prop_MXO_ineq2`).

### 3. Equation (`eq:Utj`, `main.tex:204-222`) — Cauchy-product truncation and right-layer Taylor signs

- **Literal source statement**: Truncates the Cauchy-product sums in $\tilde{F}_j$ and $\hat{F}_j$ at $A_j = \lfloor j/2 \rfloor$ and $B_j = \lfloor (j-2)/2 \rfloor$, and omits $(-1)^k$ in the Taylor expansion of $\alpha(1 - \varepsilon \hat{x})$ and $\beta(1 - \varepsilon \hat{x})$ around $x = 1$.
- **Counterexamples**:
  - For $\alpha(x) = 1 + x^2$, $\beta \equiv 0$, $\tilde{U}_0 = 0$, $\tilde{U}_1(z) = c e^{-z}$ ($c \ne 0$), at $j = 3$ and $z = 1$ the truncated formula `paperTruncLeftRHS` ($A_3 = 1$) gives $0$ whereas the full Cauchy product `leftLayerRHS` equals $-c e^{-1} \ne 0$ (`Papers.arxiv_2311_06849.eq_Utj_trunc_literal_false`).
  - For $\alpha(x) = 1 + x$, the unsigned right Taylor monomial `rawRightTaylorAlpha α 1 1 = 1` disagrees with $\alpha(1 - \varepsilon\hat{x}) = 2 - \varepsilon \hat{x}$, whereas `rightTaylorAlpha` includes $(-1)^k$ (`Papers.arxiv_2311_06849.rawRightTaylor_sign_false`).
- **Formalization**: `leftLayerRHS` and `rightLayerRHS` sum over the full ranges $k \in [1, j]$ and $k \in [0, j-2]$, and `rightTaylorAlpha`/`rightTaylorBeta` include $(-1)^k$ (`Papers/arxiv-2311.06849/Defs.lean`).

### 4. Matching condition (`bc_ij`, `main.tex:236`) — Sign of $\hat{U}_{j+1}'(0)$

- **Literal source statement**: Prints $\hat{U}_{j+1}'(0) = -U_j'(1)$ for the right boundary-layer matching condition.
- **Counterexample**: Under $\frac{d}{dx} = -\varepsilon^{-1}\frac{d}{d\hat{x}}$ at $x = 1$ ($\hat{x} = 0$), canceling the $O(\varepsilon^j)$ derivative of $\varepsilon^j U_j(x) + \varepsilon^{j+1} \hat{U}_{j+1}((1-x)/\varepsilon)$ requires $U_j'(1) - \mathrm{Re}\,\hat{U}_{j+1}'(0) = 0$, i.e., $\hat{U}_{j+1}'(0) = +U_j'(1)$. With the printed minus sign on $\alpha \equiv 1$, $\beta \equiv 0$, $f \equiv 1$, $U_0(x) = x(1-x)/2$, one gets $U_0'(1) - \mathrm{Re}\,\hat{U}_1'(0) = -1 \ne 0$ (`Papers.arxiv_2311_06849.bc_right_sign_literal_false`, `bc_right_sign_literal_witness`).
- **Formalization**: `IsAsymptoticTriple` enforces $\hat{U}_j'(0) = U_{j-1}'(1)$ for $j \ge 1$.

### 5. Boundary-layer sums (`utM`–`uhM`, `main.tex:277-285`) — Upper index $M$ vs. $M + 1$

- **Literal source statement**: Prints $\tilde{u}_M^{BL}(x) = \sum_{j=0}^M \varepsilon^j \tilde{U}_j(x/\varepsilon)$ and $\hat{u}_M^{BL}(x) = \sum_{j=0}^M \varepsilon^j \hat{U}_j((1-x)/\varepsilon)$ with upper limit $M$, while the remainder boundary proof (`main.tex:619`) expands up to $M + 1$.
- **Counterexample**: At $M = 0$ with $U_0(x) = x(1-x)/2$ and $\tilde{U}_0 = 0$, summing only to $M = 0$ (`rawLeftLayerExpansion`) leaves $(u_0^S + \tilde{u}_0^{BL})'(0) = 1/2 \ne 0$, whereas summing to $M + 1$ (`leftLayerExpansion`) cancels the leading derivative at $x = 0$ (`Papers.arxiv_2311_06849.rawLayerExpansion_deriv_zero_mismatch`, `leftLayerExpansion_deriv_zero_cancel`).
- **Formalization**: `leftLayerExpansion` and `rightLayerExpansion` sum over $j \in \{0, \dots, M + 1\}$ (`Finset.range (M + 2)`), while `rawLeftLayerExpansion` and `rawRightLayerExpansion` preserve the literal upper index $M$ for counterexample verification.

### 6. Lemma 4 (`lem:V`, `main.tex:367`) — Restored $(\sqrt{\alpha_0})^n$ factor

- **Literal source statement**: The displayed inequality in Lemma 4 omits the factor $(\sqrt{\alpha_0})^n$ on the right-hand side, although it appears in the proof (`main.tex:378`) from applying Cauchy's integral formula on a circle of radius $(n + 1)/\sqrt{\alpha_0}$.
- **Formalization**: `lem_V` and `lem_V_of_nonneg` in `Papers/arxiv-2311.06849/Preliminaries.lean` restore the `(Real.sqrt α₀) ^ n` factor (together with explicit $1 \le j$ and $0 < \alpha_0$ hypotheses).

### 7. Minor inline proof typos

In Section 3.3 (`main.tex:619` and surrounding remainder calculation), $-\tilde{U}_M(0)$ appears as a typo for $-\tilde{U}_{M+1}(0)$ and similar minor inline constant/notation slips occur during the paper's proof derivations. None of these affect the formalized statements or proofs of `thm_main0`, `cor_BLn`, or `thm_main`.

## Source & Attribution

- **Title**: *Analytic regularity for a singularly perturbed fourth order reaction-diffusion boundary value problem*
- **Author(s)**: P. Constantinou, C. Xenophontos
- **Copyright**: Copyright © 2023 P. Constantinou, C. Xenophontos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.06849 (`arXiv:2311.06849v2`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

All theorems, definitions, and counterexamples in `Papers.arxiv_2311_06849` are formalized `sorry`-free under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero external megatheorems. Local Cauchy–Kovalevskaya analyticity for the second-order Sturm-Liouville initial-value problem builds on `PaperLib.Analysis.ODE.AnalyticSystem`.

The formalization covers every mathematical result of the paper for the fourth-order reaction-diffusion boundary value problem
$$\varepsilon^2 u^{(4)}(x) - (\alpha(x) u'(x))' + \beta(x) u(x) = f(x), \quad x \in (0, 1),$$
with clamped boundary conditions $u(0) = u'(0) = u(1) = u'(1) = 0$, under real-analytic data $(\alpha, \beta, f)$ satisfying $\alpha(x) \ge \alpha_{\min} > 0$ and $\beta(x) \ge 0$ on $[0, 1]$ (`IsModelBVPData`):

- **A priori estimates & boundary-layer ODEs** (Section 3.1 & Appendix): uniform real-analytic bounds for second-order Sturm-Liouville BVPs (`prop_aux`, Proposition 1), algebraic/exponential estimates (`prop_MXO_ineq1_corrected`, `prop_MXO_ineq2`, Proposition 2), Appendix Green's function representation, entireness, uniqueness, and weighted decay (`prop_lem_aux2`, `prop_lem_aux2_explicit`, Proposition 3), and Cauchy derivative circles (`lem_V`, Lemma 4).
- **Asymptotic triple existence & regularity** (Section 3.2): construction and simultaneous analytic growth/decay estimates for $(U_j, \tilde{U}_j, \hat{U}_j)_{j \ge 0}$ (`thm_main0`, Theorem 5) and differentiated boundary-layer decay (`cor_BLn`, Corollary 6).
- **Main asymptotic decomposition & remainder bound** (Section 3.3): existence of $M(\varepsilon) \ge 1$ for $0 < \varepsilon \le \varepsilon_0$ giving the decomposition $u = u_M^S + \tilde{u}_M^{BL} + \hat{u}_M^{BL} + r_M$ with analytic bounds on $u_M^S$, exponential boundary-layer bounds on $\tilde{u}_M^{BL}, \hat{u}_M^{BL}$, and balanced-norm remainder estimate $\|r_M\|_{L^2(I)} + \varepsilon \|r_M'\|_{L^2(I)} \le K_{\mathrm{rem}} e^{-\sigma/\varepsilon}$ (`thm_main`, Theorem 7), plus an explicit non-vacuity witness (`modelBVP_nonvacuous`, `thm_main_nonvacuous`).
- **Formalization notes & explicit counterexamples**: minor typographical discrepancies in the preprint (missing $C_g$ in `prop:aux`, factor $2^l$ vs $4^l$ in `prop:MXO`, truncated Cauchy-product sums and omitted $(-1)^k$ right Taylor signs in `eq:Utj`, sign of $\hat{U}_{j+1}'(0)$ in `bc_ij`, upper sum index $M$ vs $M+1$ in `utM`–`uhM`, and omitted $(\sqrt{\alpha_0})^n$ in `lem:V`) are amended in the main proofs, explicitly refuted by counterexamples in `ErrataCounterexamples.lean`, and logged in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2311_06849/` — root umbrella importing all paper modules.
- `Papers/arxiv-2311.06849/Defs.lean` — norms (`supNormI`, `l2InnerI`, `l2NormI`, `boundarySupNorm`, `distBoundaryI`), operators (`FourthOrderOp`, `SturmLiouvilleOp`), analytic data and classical solution predicates (`IsAnalyticBoundOnI`, `IsModelBVPData`, `IsModelBVPSolution`), coupled system (`IsAsymptoticTriple`), and expansion terms (`smoothExpansion`, `leftLayerExpansion`, `rightLayerExpansion`, `remainderExpansion`).
- `Papers/arxiv-2311.06849/Preliminaries.lean` — corrected Proposition 2 inequalities (`prop_MXO_ineq1_corrected`, `prop_MXO_ineq2`), Lemma 4 (`lem_V`, `lem_V_of_nonneg`), Stirling/factorial bounds, and interval derivative helpers.
- `Papers/arxiv-2311.06849/BoundaryLayerGreen.lean` — Appendix Green's function operators $I_1, I_2, I_3, I_4$, integral solution `boundaryLayerGreenSol`, entireness, ODE satisfaction, boundary slope, decay at $\infty$, and explicit $\kappa$-dependent bounds.
- `Papers/arxiv-2311.06849/BoundaryLayerODE.lean` — homogeneous $j = 1$ layer solution `boundaryLayerHomSol`, uniqueness on $(0, \infty)$ (`boundaryLayerODE_unique_on_Ioi`), real-valuedness along $\mathbb{R}$ (`boundaryLayerGreenSol_im_ofReal_eq_zero`), and Proposition 3 (`prop_lem_aux2`, `prop_lem_aux2_explicit`).
- `Papers/arxiv-2311.06849/SturmLiouvilleBounds.lean` — Sturm-Liouville integration by parts (`sturmLiouville_ibp`) and corrected Proposition 1 (`prop_aux`, `prop_aux_uniform`).
- `Papers/arxiv-2311.06849/SturmLiouvilleExistence.lean` — existence of real-analytic Sturm-Liouville BVP solutions on $[0, 1]$ (`exists_sturmLiouville_sol`) via Picard–Lindelöf patching, shooting, and `PaperLib.Analysis.ODE.AnalyticSystem`.
- `Papers/arxiv-2311.06849/SturmLiouvilleRealEnergy.lean` — uniform real energy bounds for $-(\alpha w')' + \beta w = g$ and $-(\alpha w')' + \beta w = -V^{(4)}$.
- `Papers/arxiv-2311.06849/SturmLiouvilleComplexStrip.lean` — strip domains `stripDomain r`, Taylor analytic continuations `taylorStripExt`, and holomorphic linear ODE continuation `exists_complex_sturmLiouville_ext`.
- `Papers/arxiv-2311.06849/SturmLiouvilleStripBounds.lean` — strip Cauchy estimates, common strip radius setup `complex_analytic_data_strip_setup`, bounded-forcing strip bound (`exists_complex_sl_strip_bound_of_bounded`), and derivative bounds (`supNormI_iteratedDerivWithin_of_strip_weight`).
- `Papers/arxiv-2311.06849/SturmLiouvilleComplex.lean` — complex strip absorption bound for fourth-derivative forcing (`complex_sl_strip_bound_of_fourthDeriv`, `exists_complex_sl_strip_bound_of_fourthDeriv`).
- `Papers/arxiv-2311.06849/AsymptoticLayerIter.lean` — outer $V_s / H_{m,s}$ splitting chains, Cauchy-product bounds for `leftLayerRHS` / `rightLayerRHS`, and algebraic helpers.
- `Papers/arxiv-2311.06849/AsymptoticTriple.lean` — generic boundary-layer corollary (`cor_BLn_single`), inductive construction and regularity (`exists_asymptoticTriple_regularity`), Theorem 5 (`thm_main0`), and Corollary 6 (`cor_BLn`).
- `Papers/arxiv-2311.06849/FourthOrderStability.lean` — $L^2(I)$ triangle/scaling inequalities, fourth-order balanced-norm stability (`fourthOrder_stability`), and non-vacuity witness (`modelBVP_nonvacuous`).
- `Papers/arxiv-2311.06849/RemainderEstimates.lean` — rescaled boundary-layer derivatives, Taylor remainders on $[0, 1]$, remainder boundary values, and outer residual estimate.
- `Papers/arxiv-2311.06849/LayerResiduals.lean` — left and right boundary-layer fourth-order operator residual estimates (`leftLayer_residual_bound`, `rightLayer_residual_bound`).
- `Papers/arxiv-2311.06849/MainTheorem.lean` — Theorem 7 (`thm_main`) and combined non-vacuity statement (`thm_main_nonvacuous`).
- `Papers/arxiv-2311.06849/ErrataCounterexamples.lean` — genuine-carrier counterexamples refuting the literal formalization notes.

## Paper-to-Lean Correspondence

| Paper Reference | Description | Lean Declaration(s) |
|---|---|---|
| Section 2, eqs. (2.1)–(2.3) | Model BVP data, operator $L_\varepsilon$, solution | `IsModelBVPData`, `FourthOrderOp`, `IsModelBVPSolution` |
| Section 2, Table 1 (`eq:Uj`–`bc_ij`) | Coupled asymptotic triple system | `IsAsymptoticTriple`, `leftLayerRHS`, `rightLayerRHS` |
| Section 2, eqs. (`utM`)–(`rM`) | Smooth, left/right BL, and remainder expansions | `smoothExpansion`, `leftLayerExpansion`, `rightLayerExpansion`, `remainderExpansion`, `decomposition_eq` |
| Section 3.1, Proposition 1 (`prop:aux`) | Analytic bounds for Sturm-Liouville BVP (repaired) | `prop_aux`, `prop_aux_uniform`, `prop_aux_literal_false` |
| Section 3.1, Proposition 2 (`prop:MXO`) | Binomial and $\rho^n e^{-d\rho/4}$ inequalities (repaired) | `prop_MXO_ineq1_corrected`, `prop_MXO_ineq2`, `prop_MXO_literal_false` |
| Section 3.1 & Section 4, Proposition 3 (`prop:lem_aux2`) | Boundary-layer ODE entire solution & decay | `prop_lem_aux2`, `prop_lem_aux2_explicit`, `boundaryLayerODE_unique_on_Ioi` |
| Section 3.1, Lemma 4 (`lem:V`) | Cauchy derivative bound for entire BL functions | `lem_V`, `lem_V_of_nonneg` |
| Section 3.2, Theorem 5 (`thm:main0`) | Regularity of $(U_j, \tilde{U}_j, \hat{U}_j)$ | `exists_asymptoticTriple_regularity`, `thm_main0` |
| Section 3.2, Corollary 6 (`cor_BLn`) | Differentiated BL decay bounds | `cor_BLn_single`, `cor_BLn` |
| Section 3.3, Theorem 7 (`thm:main`) | Full expansion, BL decay, and $O(e^{-\sigma/\varepsilon})$ remainder | `fourthOrder_stability`, `thm_main`, `thm_main_nonvacuous` |

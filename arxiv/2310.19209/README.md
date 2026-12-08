# Formalization of `arXiv:2310.19209v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical and typographical discrepancies found in the compiled source `Parametric-Factorization-1.tex` of `arXiv:2310.19209v1`, together with compiling Lean 4 counterexamples and the amended statements proved in the formalization.

---

### 1. Derivative Bracket Sign in Eq. (25) (Section 3)

- **Compiled location**: `Parametric-Factorization-1.tex:158–161` (Eq. (25)).
- **Printed formula**: Inside the $u^{q/2}$ bracket of $\varphi_1 + \varphi_2 + \frac{u}{\mu + 1}\frac{d\varphi_1}{du}$, the numerator is printed as $q - p + (1 + m)$.
- **Note**: Differentiating $\varphi_1(u) = a_1 \frac{\sqrt{1+m}}{k} u^{(p - (1+m))/2}(1 - u^{q/2})$ with $\mu = m$ gives exponent $(q + p - (1 + m))/2$ on the second power term, so the numerator in the bracket is $q + p - (1 + m)$ rather than $q - p + (1 + m)$. Note that at $p = 1 - m$, $q + p - (1 + m) = q - 2m$ whereas $q - p + (1 + m) = q + 2m$, and the parameter selection of $a_1$ and $\omega$ in Eq. (26) uses the amended sign.
- **Counterexample and formalization**:
  - Counterexample at $m = 1/4, p = 3/4, q = 2, k = 1, a_1 = 1, u = 1/2$: [`Papers.arxiv_2310_19209.erratum_eq9_counterexample`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).
  - Repaired derivative identity and parameter selection: [`Papers.arxiv_2310_19209.fisherPhi_deriv_identity`](Papers/arxiv_2310_19209/GeneralizedFisher.lean), [`Papers.arxiv_2310_19209.fisherPhi_paramConditions`](Papers/arxiv_2310_19209/GeneralizedFisher.lean).

### 2. Denominator Power `u^(2m)` vs. `u^m` in Eqs. (27) and (28) (Section 3)

- **Compiled location**: `Parametric-Factorization-1.tex:168–174` (Eqs. (27)–(28)).
- **Printed formula**: Both factors $\varphi_1, \varphi_2$ carry $k u^{2m}$ in the denominator.
- **Note**: Substituting $p = 1 - m$ into $(p - (1 + m))/2$ yields $-m$, so the denominator factor is $k u^m$ rather than $k u^{2m}$. With $k u^{2m}$, the first-order factor does not satisfy the generalized Fisher mixed Liénard ODE.
- **Counterexample and formalization**:
  - Counterexample at $m = 1/4, p = 3/4, q = 2, k = 1$ (showing also that $u(\tau) = \tanh^2(\tau / (2\sqrt{2}))$ satisfies the literal $u^{2m}$ first-order factor on $(0, \infty)$ yet fails the mixed Liénard ODE): [`Papers.arxiv_2310_19209.erratum_eq11_eq12_counterexample`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).
  - Repaired factors and factorization/PDE theorems: [`Papers.arxiv_2310_19209.fisherPhi1Repaired`](Papers/arxiv_2310_19209/GeneralizedFisher.lean), [`Papers.arxiv_2310_19209.fisherPhi2Repaired`](Papers/arxiv_2310_19209/GeneralizedFisher.lean), [`Papers.arxiv_2310_19209.repairedFactorization_iff_isMixedLienardSolOn`](Papers/arxiv_2310_19209/GeneralizedFisher.lean), [`Papers.arxiv_2310_19209.isGenFisherPDESolOn_of_repairedFirstOrder`](Papers/arxiv_2310_19209/GeneralizedFisher.lean).

### 3. Implicit Hypergeometric Formula in Eq. (29) (Section 3)

- **Compiled location**: `Parametric-Factorization-1.tex:176–185` (Eq. (29), Figure 2).
- **Printed formula**:
  $$u^{2m}\,{}_2F_1\!\left[1, \frac{4m}{q}, 1 + \frac{4m}{q}, u^{q/2}\right] = \pm 2m \sqrt{\frac{2}{2+q}}\,(\tau - \tau_0).$$
- **Note**: Because Eq. (29) integrates literal Eq. (28) (carrying $u^{2m}$ in place of $u^m$) and drops the wave-number factor $1/k$:
  1. Whenever $k \neq 1$, Eq. (29) fails even the literal $u^{2m}$ first-order ODE in Eq. (28).
  2. At $k = 1, m = 1/4, q = 2$, the exact closed-form solution $u(\tau) = \tanh^2(\tau / (2\sqrt{2}))$ satisfies literal Eq. (29) on $(0, \infty)$ (matching the increasing curve plotted in Figure 2, whereas the caption's positive velocity $v = 3/\sqrt{2}$ corresponds to the decreasing $s = -1$ branch) and fails the generalized Fisher mixed Liénard ODE.
  3. The consistent implicit equation solving the repaired first-order factor (and generalized Fisher PDE) replaces $2m$ by $m$ in the hypergeometric primitive and multiplies the right-hand side by $1/k$: $u^m\,{}_2F_1[1, 2m/q; 1 + 2m/q; u^{q/2}] = \pm \frac{m}{k}\sqrt{\frac{2}{2+q}}\,(\tau - \tau_0)$.
- **Counterexample and formalization**:
  - Counterexamples for $k = 2$ (vs. literal Eq. (28)) and $k = 1$ (exact $\tanh^2$ profile vs. mixed Liénard ODE): [`Papers.arxiv_2310_19209.erratum_eq13_counterexample`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean), [`Papers.arxiv_2310_19209.fisherProfile_half_two_eq`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).
  - Repaired implicit hypergeometric primitive and existence theorem: [`Papers.arxiv_2310_19209.fisherProfile`](Papers/arxiv_2310_19209/GeneralizedFisher.lean), [`Papers.arxiv_2310_19209.exists_fisherTravelingWave`](Papers/arxiv_2310_19209/GeneralizedFisher.lean), [`Papers.arxiv_2310_19209.fig2_witness`](Papers/arxiv_2310_19209/GeneralizedFisher.lean).

### 4. Exponent `u^(p-m)` vs. `u^(p+m)` on the Right-Hand Side of Eq. (34) (Section 3)

- **Compiled location**: `Parametric-Factorization-1.tex:203–205` (Eq. (34)).
- **Printed formula**: $ww' - \frac{\omega}{k^2}w = -\frac{u^{p-m}}{k^2} + \frac{u^{p-m+q}}{k^2}$.
- **Note**: Substituting $G(u) = u^{p-m}(1 - u^q)/k^2$ and $\mu = m$ into $-G(u) u^{2\mu}$ multiplies by $u^{2m}$, giving $-u^{p+m}/k^2 + u^{p+m+q}/k^2$ (which simplifies at $p = 1 - m$ to $-u/k^2 + u^{1+q}/k^2$ used in Eq. (35)).
- **Counterexample and formalization**:
  - Counterexample at $m = 1/4, p = 3/4, q = 2, k = 1, u = 1/2$: [`Papers.arxiv_2310_19209.erratum_eq17_counterexample`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).
  - Repaired Abel equation specializations: [`Papers.arxiv_2310_19209.genFisher_abelEq`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean), [`Papers.arxiv_2310_19209.genFisher_abelEq_of_p_eq_one_sub`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).

### 5. Amplitude Constant `a` and `±` Branch in Eq. (36) (Section 3)

- **Compiled location**: `Parametric-Factorization-1.tex:207–213` (Eqs. (35)–(36)).
- **Printed formula**: $a = \frac{4+q}{q}\left(\frac{2}{q}\right)^{2/q}$ and $E_{1+q} = \int (1 \pm \xi^{2+q})^{-1/2}\,d\xi + C$, $R_{1+q} = \sqrt{1 \pm \xi^{2+q}}$.
- **Note**:
  1. In the Zaitsev–Polyanin parametric formula (Eqs. (35)–(36)), the ODE identity requires $\frac{1}{2} a - \frac{2}{q(4+q)}\left(\frac{q+4}{q} a\right)^{1+q} = 0$, which holds for the reciprocal amplitude $a = \frac{q}{4+q}\left(\frac{q}{2}\right)^{2/q}$ rather than the printed value $\frac{4+q}{q}\left(\frac{2}{q}\right)^{2/q}$.
  2. Of the printed $\pm$ pair $(1 \pm \xi^{2+q})$, only the $+$ branch $(1 + \xi^{2+q})$ satisfies the generalized Fisher Abel ODE for positive parameters; the $-$ branch $(1 - \xi^{2+q})$ fails even under the repaired amplitude $a$.
- **Counterexample and formalization**:
  - Counterexamples for printed $a = 3$ at $q = 2, \xi = 1, C = 1$ and for the $-$ branch $(1 - \xi^{2+q})$ at $q = 2, \xi = 1/2, C = 1$: [`Papers.arxiv_2310_19209.erratum_eq19_counterexample`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).
  - Repaired Zaitsev–Polyanin formula, derivative nondegeneracy (`0 < u'`), and local inverse ODE: [`Papers.arxiv_2310_19209.zaitsevA`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean), [`Papers.arxiv_2310_19209.zaitsev_parametric_abelSol`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean), [`Papers.arxiv_2310_19209.zaitsev_parametric_abelSol_of_comp`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean).

### 6. Integrand Denominator Sign in Eq. (53) (Section 4)

- **Compiled location**: `Parametric-Factorization-1.tex:270–272` (Eq. (53)).
- **Printed formula**: Both exponentials integrate $-\int \frac{\tau}{\tau^2 - \tau - A}\,d\tau$.
- **Note**: With denominator $\tau^2 - \tau - A$, differentiation gives $w \frac{dw}{d\eta} = w + A\eta$ rather than Eq. (52) ($w \frac{dw}{d\eta} = w - A\eta$). Replacing the denominator with $\tau^2 - \tau + A$ restores exact agreement with Eq. (52).
- **Counterexample and formalization**:
  - Counterexample at $A = 1/5, C = 1, \tau_0 = 2, \tau = 3$: [`Papers.arxiv_2310_19209.erratum_eq32_counterexample`](Papers/arxiv_2310_19209/IsraelStewart.lean).
  - Repaired parametric Abel solution on the parameter regimes avoiding roots of $\tau^2 - \tau + A$: [`Papers.arxiv_2310_19209.isParamEta`](Papers/arxiv_2310_19209/IsraelStewart.lean), [`Papers.arxiv_2310_19209.isParamW`](Papers/arxiv_2310_19209/IsraelStewart.lean), [`Papers.arxiv_2310_19209.isParam_abel_ode`](Papers/arxiv_2310_19209/IsraelStewart.lean), [`Papers.arxiv_2310_19209.isParam_abel_sol_of_comp`](Papers/arxiv_2310_19209/IsraelStewart.lean).

### 7. Missing Factor `1 / 2` in Dynamic Equation Eq. (56) (Section 4)

- **Compiled location**: `Parametric-Factorization-1.tex:283–285` (Eq. (56)).
- **Printed formula**: $\frac{d H^{1+\alpha_1}}{dt} = -(1 + \alpha_1)\left(1 \pm \sqrt{1 - \frac{4\alpha_3(2+\alpha_1)}{\alpha_2^2}}\right)\eta$.
- **Note**: Substituting `w(H) = ((1 ∓ √(1 - 4A)) / 2) * η` from Eqs. (46) and (55) into Eq. (54) introduces a factor of $1/2$ that is omitted in Eq. (56).
- **Counterexample and formalization**:
  - Counterexample on the $A = 1/5$ rational Hubble solution for both $\pm$ signs: [`Papers.arxiv_2310_19209.erratum_eq35_counterexample`](Papers/arxiv_2310_19209/IsraelStewart.lean).
  - Repaired dynamic equation: [`Papers.arxiv_2310_19209.isDynamicEq_repaired`](Papers/arxiv_2310_19209/IsraelStewart.lean), [`Papers.arxiv_2310_19209.isDynamicEq_repaired_of_pos`](Papers/arxiv_2310_19209/IsraelStewart.lean).

## Source & Attribution

- **Title**: *Parametric factorization of non linear second order differential equations*
- **Author(s)**: Gabriel Gonzalez Contreras
- **Copyright**: Copyright © 2023 Gabriel Gonzalez Contreras (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19209 (`arXiv:2310.19209v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This folder contains a formalization in Lean 4 of *Parametric factorization of non linear second order differential equations* (`arXiv:2310.19209v1`, compiled source `Parametric-Factorization-1.tex`) carried out under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.

All mathematical results from Sections 1–4 of the preprint are formalized:
- For every mathematically sound equation and theorem, the formalization proves the exact statement from `arXiv:2310.19209v1`.
- For seven printed-formula discrepancies identified in Sections 3 and 4 (detailed in `## Formalization Notes`), the formalization ships explicit compiling counterexamples disproving the literal printed expressions and proves the amended formulas and downstream results in full.
- Figures 1–4 (`iso1.pdf`, `fish1.pdf`, `isra1.pdf`, `isra2.pdf`) plot analytical solution curves already formalized as explicit functions and theorems; their physical parameter regimes and solution properties are witnessed formally by `isoSolX_fig1_m1`, `isoSolX_fig1_m2`, `fig2_witness`, `fig3_witness_params`, `fig4_rational_witness`, and `exists_fig4_omega` rather than numerical plot rendering.
- In the Israel–Stewart parametric factorization (`H^(1 + α₁)`), the parameter condition `μ ≠ -1` corresponds to `1 + α₁(ω) ≠ 0`, which holds for all `ω ∈ (0, 1)` (`one_add_isAlpha1_ne_zero_iff`); at `ω = 0`, `1 + α₁(0) = 0` (`one_add_isAlpha1_zero`), while the direct first-order Hubble solution `isHubbleSol_isIsraelStewart` remains valid for all `ω ≥ 0`.

## Module Map

- [`Papers/arxiv_2310_19209/`](Papers/arxiv_2310_19209/) — Umbrella module publicly exporting all paper submodules under `Papers.arxiv_2310_19209`.
- [`Basic.lean`](Papers/arxiv_2310_19209/Basic.lean) — Sections 1–2 framework:
  - Mixed quadratic-linear Liénard predicates (`IsMixedLienardSolOn`, `IsMixedLienardSol`) reducing to `ODE.IsLienardSolOn` at `μ = 0`.
  - Autonomous Gambier equation (`IsGambierSolOn`, `isGambierSolOn_const_iff_isMixedLienardSolOn`, `isGambierSolOn_const_zero_of_paramFactor`).
  - Real and complex factorized differential operators (`IsFirstOrderFactorSolOn`, `IsSecondOrderFactorSolOn`), standard Rosu–Cornejo-Pérez factorization (`stdFactorization_iff_isLienardSolOn`, `isLienardSolOn_of_stdFirstOrder`, `stdQuadrature_eq`), parametric factorization (`paramFactorization_iff_isMixedLienardSolOn`, `paramFactorization_oddRoot_iff_isMixedLienardSolOn`, `isMixedLienardSolOn_of_paramFirstOrder`), `μ → 0` reductions (`paramFactorization_zero_iff_stdFactorization`, `tendsto_paramFactor_expansion_zero`), and odd real root `oddRoot`.
  - Power space transformations (`isMixedLienardSolOn_rpow_of_isLienardSolOn`, `isMixedLienardSolOn_oddPow_of_isLienardSolOn`) and general Abel reduction (`paramFactor_abelElim_eq`, `abelTransform`, `abelEq_of_paramFactorConditions`, `paramFactorConditions_of_abelEq`).
- [`IsochronousOscillator.lean`](Papers/arxiv_2310_19209/IsochronousOscillator.lean) — Section 2 isochronous oscillator example:
  - Trigonometric antiderivative coefficients `oscCoeff` (`A_{m,r}`), `oscSum`, `oscDenom`, telescoping derivative `hasDerivAt_oscDenom`, and sharp threshold `oscDenom_ne_zero_iff` (`|C| > A_{m,0}`).
  - Standard Liénard periodic solutions `isoSolQ_isLienardSol`, complex standard factorization `isoSolQ_stdFactorC`, and all-`m` isochronicity (`sabatiniTau_isoLienard`, `isIsochronousCenter_isoLienard`) via `ODE.isIsochronousCenter_iff_odd_and_sabatiniTau_eq_zero`, specializing at `m = 0` to `ODE.isIsochronousCenter_eulerPoissonLienard_one`.
  - Space transformation `x(t) = q(t)^(2m + 1)` (`isoSolX_isMixedLienardSolOn`, global cleared-denominator form `isoSolX_cleared_mixedLienard`, complex parametric factorization `isoSolX_paramFactorC`), and `m = 1, 2` periodic regime witnesses (`isoSolX_fig1_m1`, `isoSolX_fig1_m2`).
- [`GeneralizedFisher.lean`](Papers/arxiv_2310_19209/GeneralizedFisher.lean) — Section 3, Part I:
  - Generalized Fisher PDE (`IsGenFisherPDESolOn`) and traveling-wave reduction (`genFisher_travelingWave_iff`).
  - Factorization ansatz (`fisherPhi1`, `fisherPhi2`), repaired derivative identity (`fisherPhi_deriv_identity`), parameter selection (`fisherPhi_paramConditions`), and speed monotonicity (`fisherSpeed`, `strictMonoOn_fisherSpeed`, `tendsto_fisherSpeed_zero_right`, `tendsto_fisherSpeed_atTop`).
  - Repaired factorization (`fisherPhi1Repaired`, `fisherPhi2Repaired`, `repairedFactorization_iff_isMixedLienardSolOn`, `isGenFisherPDESolOn_of_repairedFirstOrder`), hypergeometric primitive (`fisherProfile`, `fisherProfile_eq_integral`), existence of smooth strictly monotone traveling waves (`exists_fisherTravelingWave`), and Figure 2 witness (`fig2_witness`).
- [`GeneralizedFisherAbel.lean`](Papers/arxiv_2310_19209/GeneralizedFisherAbel.lean) — Section 3, Part II:
  - Generalized Fisher Abel reduction (`genFisher_abelEq`, `genFisher_abelEq_of_p_eq_one_sub`).
  - Repaired Zaitsev–Polyanin parametric Abel solution (`zaitsevE`, `zaitsevR`, `zaitsevA`, `zaitsev_parametric_abelSol`, `zaitsev_parametric_abelSol_of_comp`).
  - Exact `artanh`/`tanh^2` inverse identity (`fisherProfile_half_two_eq`) and compiling counterexamples to all five Section 3 discrepancies (`erratum_eq9_counterexample`, `erratum_eq11_eq12_counterexample`, `erratum_eq13_counterexample`, `erratum_eq17_counterexample`, `erratum_eq19_counterexample`).
- [`IsraelStewart.lean`](Papers/arxiv_2310_19209/IsraelStewart.lean) — Section 4 Israel–Stewart cosmological model:
  - Cosmological coefficients (`isDelta`, `isAlpha1`, `isAlpha2`, `isAlpha3`), discriminant positivity (`isDiscr_isAlpha_pos`), and mixed Liénard ODE (`IsIsraelStewartSolOn`).
  - Cruz et al. three-function factorization (`IsCruzFactorSolOn`, `cruzRoot`, `isCruzFactorSolOn_iff_isIsraelStewartSolOn`), two-function parametric factorization (`isPhi1`, `isPhi2`, `isParamFactorization_iff_isIsraelStewartSolOn`), and explicit Hubble rate solution (`isHubbleSol`, `isHubbleSol_isIsraelStewart`).
  - Canonical Abel reduction and repaired parametric Abel solutions (`isEta`, `isParamA`, `isParamEta`, `isParamW`, `abelCanonical_iff_abelEq`, `isParam_abel_ode`, `isParam_abel_sol_of_comp`), repaired dynamic equation (`isDynamicEq_repaired`, `isDynamicEq_repaired_of_pos`), Figure 3 and Figure 4 witnesses (`fig3_witness_params`, `fig4_rational_witness`, `exists_fig4_omega`), and compiling Section 4 counterexamples (`erratum_eq32_counterexample`, `erratum_eq35_counterexample`).

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):
```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2310_19209
lake exe axioms --module Papers.arxiv_2310_19209
```

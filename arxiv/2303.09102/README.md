# Symmetries and First Integrals for Variational ODEs with Delay

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: V. A. Dorodnitsyn, R. V. Kozlov, S. V. Meleshko
- **Preprint**: *Symmetries and first integrals for variational ODEs with delay*, `arXiv:2303.09102v1` (math-ph, 2023)
- **Source**: `arxiv2.tex` (`\end{document}` at line 3813; Figure 1 in `img.pdf`)

## Formalization Notes

The notes below record mathematical and typographical discrepancies identified during formalization of the compiled source `arxiv2.tex` (`arXiv:2303.09102v1`, V. A. Dorodnitsyn, R. V. Kozlov, and S. V. Meleshko, *"Symmetries and first integrals for variational ODEs with delay"*). Each entry cites the exact compiled location, summarizes the discrepancy, names the compiling Lean counterexample refuting the un-amended statement, and identifies the amended Lean formulation proved under standard Lean axioms.

1. **Difference first integral for $\ddot{u}^+ = \ddot{u}^-$ (Section 7, `arxiv2.tex:1611–1624`)**
   - **Preprint statement**: For the linear second-order DODE $\ddot{u}^+ = \ddot{u}^-$, the preprint writes $J = \ddot{u} - \ddot{u}^-$ as a difference first integral.
   - **Note**: Shifting $J$ forward gives $(S_+ - 1)(\ddot{u} - \ddot{u}^-) = \ddot{u}^+ - 2\ddot{u} + \ddot{u}^- = 2(\ddot{u}^- - \ddot{u})$, which does not vanish identically on solutions when $\ddot{u} \neq \ddot{u}^-$. The exact difference first integral is the sum $J_+ = \ddot{u} + \ddot{u}^-$, for which $(S_+ - 1) J_+ = \ddot{u}^+ - \ddot{u}^- = 0$.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/DelayUniformity.lean`):
     - Counterexample: [`not_isDifferenceFirstIntegralOn_example71_paper`](Papers/arxiv_2303_09102/DelayUniformity.lean) using `example71Counterexample` ($u(t) = \cos(\pi t / \tau)$ for $\tau > 0$), which solves $\ddot{u}^+ = \ddot{u}^-$ while violating $(S_+ - 1)(\ddot{u} - \ddot{u}^-) = 0$.
     - Amended statement: [`isDifferenceFirstIntegralOn_example71_repaired`](Papers/arxiv_2303_09102/DelayUniformity.lean) for `example71DiffceIntegralRepaired` ($J_+ = \ddot{u} + \ddot{u}^-$).

2. **Initial constants $A, B$ in the shifted IVP recurrence for Linear Oscillator 1 (Section 10.1, `arxiv2.tex:2452–2469`)**
   - **Preprint statement**: After shifting the recurrence $u^+ + u^- = A \sin t - B \cos t$ to $u(t) + u(t - 2\tau) = A \sin(t - \tau) - B \cos(t - \tau)$ with initial data $u(t) = \varphi(t)$ on $[-2\tau, 0]$, the preprint sets $A = \dot{\varphi}(0) + \dot{\varphi}(-2\tau)$ and $B = -\varphi(0) - \varphi(-2\tau)$.
   - **Note**: Those expressions match $A = I_1(0)$ and $B = I_2(0)$ only at $\tau \equiv 0 \pmod{2\pi}$ (`osc1Init_eq_paper_of_trig`). Matching $u(t) + u(t - 2\tau)$ on $[0, 2\tau]$ via $I_1(-\tau) = A$ and $I_2(-\tau) = B$ evaluates $(I_1, I_2)$ at $t_0 = -\tau$, introducing a phase rotation by $\tau$:
     $$A = \cos\tau\,(\dot{\varphi}(0) + \dot{\varphi}(-2\tau)) - \sin\tau\,(\varphi(0) + \varphi(-2\tau)),$$
     $$B = -\sin\tau\,(\dot{\varphi}(0) + \dot{\varphi}(-2\tau)) - \cos\tau\,(\varphi(0) + \varphi(-2\tau)).$$
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesOscillators.lean`):
     - Counterexample: [`osc1_unrotated_init_counterexample`](Papers/arxiv_2303_09102/ExamplesOscillators.lean) at $\tau = \pi/4$ and $u(t) = \cos t$.
     - Amended definitions & theorem: [`osc1InitA`](Papers/arxiv_2303_09102/ExamplesOscillators.lean), [`osc1InitB`](Papers/arxiv_2303_09102/ExamplesOscillators.lean), [`osc1_ivp_shifted_recurrence`](Papers/arxiv_2303_09102/ExamplesOscillators.lean), and [`osc1_ivp_step_nat`](Papers/arxiv_2303_09102/ExamplesOscillators.lean).

3. **Sign of Noether density $C_2$ vs. differential first integral $I_2$ in the time-dependent example (Section 10.2, `arxiv2.tex:2625–2630`)**
   - **Preprint statement**: For $L = (t^-)^\alpha \dot{u}\dot{u}^-$ and $X_2 = t^\alpha \partial_t$, the preprint writes $I_2 = C_2 = t^{2\alpha} \dot{u}^+\dot{u}$.
   - **Note**: Under the paper's convention $C = \xi L + (\eta - \dot{u}\xi)(\partial L / \partial\dot{u} + \partial L^+ / \partial\dot{u})$, $C_2 = t^\alpha ((t^-)^\alpha \dot{u}\dot{u}^-) - \dot{u} t^\alpha ((t^-)^\alpha \dot{u}^- + t^\alpha \dot{u}^+) = -t^{2\alpha} \dot{u}^+\dot{u} = -I_2$ for $t > 0$. The quantity $I_2 = t^{2\alpha} \dot{u}^+\dot{u}$ itself remains a genuine differential first integral (`isDifferentialFirstIntegralOn_timeDepI2`), while the equality $C_2 = I_2$ fails by sign.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean`):
     - Counterexample: [`noetherDensityC_timeDepX2_ne_timeDepI2`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).
     - Amended identity & conservation: [`noetherDensityC_timeDepX2_timeDepLag`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) and [`isDifferentialFirstIntegralOn_timeDepI2`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).

4. **Extraneous factor of $2$ in Noether fluxes $P_2, P_3$ for the nonlinear DODE (Section 10.3, `arxiv2.tex:2704–2721`)**
   - **Preprint statement**: For $L = \dot{u}\dot{u}^- / (u - u^-)^2$ and generators $X_2 = u \partial_u$, $X_3 = u^2 \partial_u$, the preprint lists
     $$P_2 = (u + u^-)\frac{2\dot{u}\dot{u}^-}{(u - u^-)^3}, \qquad P_3 = 2 u u^- \frac{2\dot{u}\dot{u}^-}{(u - u^-)^3}.$$
   - **Note**: Substituting $\eta^- = u^-$ (resp. $(u^-)^2$) and $\zeta_1^- = \dot{u}^-$ (resp. $2u^-\dot{u}^-$) into  yields $(u + u^-)\dot{u}\dot{u}^-/(u - u^-)^3$ and $2 u u^- \dot{u}\dot{u}^-/(u - u^-)^3$, each smaller by a factor of $2$. Notice that the difference constraints $(S_+ - 1) P_j = 0$ remain equivalent after scaling by $2$ (`shiftDiffLag_nonlinPaper_eq_zero_iff`), whereas the differential-difference identities $\bar{D}(C_j) = (S_+ - 1) P_j$ require the corrected fluxes without the extra factor of $2$.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean`):
     - Counterexample: [`nonlinPaper_dd_counterexamples`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) along the explicit solution $u(t) = t$ for any $\tau \neq 0$.
     - Amended identities: [`noetherFluxP_nonlin_elsgolts`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) and [`nonlin_dd_relations_elsgolts`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).

5. **Sign of Noether density $C_4$ vs. differential first integral $I_4$ in the nonlinear DODE (Section 10.3, `arxiv2.tex:2766–2778`)**
   - **Preprint statement**: For $L = \dot{u}\dot{u}^- / (u - u^-)^2$ and $X_4 = \partial_t$, the preprint writes $I_4 = C_4 = \dot{u}\dot{u}^+ / (u^+ - u)^2$.
   - **Note**: Direct evaluation of  gives $C_4 = L - \dot{u}(\partial L / \partial\dot{u} + \partial L^+ / \partial\dot{u}) = -\dot{u}\dot{u}^+ / (u^+ - u)^2 = -I_4$. Thus $I_4 = -C_4$ (not $+C_4$), while $I_4$ remains conserved along solutions of $\delta L/\delta t = 0$.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean`):
     - Counterexample: [`noetherDensityC_nonlinX4_ne_nonlinI4`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).
     - Amended identity & conservation: [`noetherDensityC_nonlinX4_nonlinLag`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) and [`nonlinI4_const_on_horiz_sol`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).

6. **Printed `+-` sign in $I_3$ for Linear Oscillator 2 (Appendix A.1, `arxiv2.tex:3531–3538`)**
   - **Preprint statement**: In the formula for $I_3$, the preprint prints `+-` before $(u + u^-)^2 / 2$:
     $$I_3 = -\dot{u}^+\dot{u} - \tfrac{3}{2}\dot{u}^2 + \tfrac{1}{2}(\dot{u}^-)^2 \pm \tfrac{1}{2}(u + u^-)^2.$$
   - **Note**: Computing $C_3$ for $X_3 = \partial_t$ yields the minus branch $I_3^- = -\dot{u}^+\dot{u} - \tfrac{3}{2}\dot{u}^2 + \tfrac{1}{2}(\dot{u}^-)^2 - \tfrac{1}{2}(u + u^-)^2$, which is a genuine differential first integral of $\delta L / \delta t = 0$; the plus branch fails conservation on solutions such as $u(t) = \cos t$ at delay $\tau = 2\pi$.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesOscillators.lean`):
     - Counterexample: [`not_isDifferentialFirstIntegralOn_osc2I3Plus`](Papers/arxiv_2303_09102/ExamplesOscillators.lean).
     - Amended identity & conservation: [`noetherDensityC_oscX3_osc2Lag_eq_osc2I3Minus`](Papers/arxiv_2303_09102/ExamplesOscillators.lean) and [`isDifferentialFirstIntegralOn_osc2I3Minus`](Papers/arxiv_2303_09102/ExamplesOscillators.lean).

7. **Derivative typo $\dot{u} - u^-$ in the horizontal equation for the degenerate Lagrangian (Appendix B, `arxiv2.tex:3561–3564, 3729–3737`)**
   - **Preprint statement**: For $L = \frac{u - u^-}{t - t^-}\dot{u}$, the horizontal variational derivative is written with $\dot{u} - u^-$ in the first numerator:
     $$\frac{\delta L}{\delta t} = -\dot{u}\frac{\dot{u} - u^-}{(t - t^-)^2} + \dot{u}^+\frac{u^+ - u}{(t^+ - t)^2},$$
     and the simplified constant-delay horizontal equation prints $(u^+ - u)\dot{u}^+ = (\dot{u} - u^-)\dot{u}$.
   - **Note**: Because $\partial L / \partial t = -\frac{u - u^-}{(t - t^-)^2}\dot{u}$ and the total-derivative term in $\delta L / \delta t$ vanishes identically ($\dot{u}(\partial L/\partial\dot{u} + \partial L^+/\partial\dot{u}) - L = 0$), the first numerator is $u - u^-$ rather than $\dot{u} - u^-$, giving the true horizontal equation $(u^+ - u)\dot{u}^+ = (u - u^-)\dot{u}$.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean`):
     - Counterexample: [`degenHorizEqPaper_counterexample`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) via $u(t) = t$ for any $\tau \neq 0$.
     - Amended identity & equivalence: [`horizVarDeriv_degenLag`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) and [`horizVarDeriv_degenLag_const_delay_iff`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).

8. **Sign discrepancy in difference first integral $J_1$ for the degenerate Lagrangian (Appendix B, `arxiv2.tex:3655–3672`)**
   - **Preprint statement**: For $X_1 = \partial_u$ on $L = \frac{u - u^-}{t - t^-}\dot{u}$, the preprint writes $\bar{D}(C_1) = (S_+ - 1)(\dot{u}^- / (t - t^-))$ and derives the difference first integrals
     $$J_1 = \frac{\dot{u} - \dot{u}^-}{t - t^-}, \qquad \tilde{J}_1 = \dot{u} - \dot{u}^-.$$
   - **Note**: Because $\bar{D}\!\left(\frac{u - u^-}{t - t^-}\right) = \frac{\dot{u} - \dot{u}^-}{t - t^-} = (S_+ - 1)\!\left(\frac{\dot{u}^-}{t - t^-}\right)$ while $P_1 = -\frac{\dot{u}}{t - t^-}$, subtracting gives $J_1 = P_1 - W_1 = -\frac{\dot{u} + \dot{u}^-}{t - t^-}$ (and reduced form $\tilde{J}_1 = \dot{u} + \dot{u}^-$), not $\frac{\dot{u} - \dot{u}^-}{t - t^-}$. On solutions of the Elsgolts equation $\dot{u}^+ = \dot{u}^-$, $(S_+ - 1)(\dot{u} + \dot{u}^-) = \dot{u}^+ - \dot{u}^- = 0$, whereas $\dot{u} - \dot{u}^-$ fails invariance on periodic solutions such as $u(t) = \sin(\pi t / \tau)$.
   - **Counterexample & repair** (`Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean`):
     - Counterexample: [`not_isDifferenceFirstIntegralOn_degenJ1Paper`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) using `degenJ1Counterexample` ($u(t) = \sin(\pi t / \tau)$ for $\tau > 0$).
     - Amended theorem: [`isDifferenceFirstIntegralOn_degenJ1Repaired`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean).

## Source & Attribution

- **Title**: *Symmetries and first integrals for variational ODEs with delay*
- **Author(s)**: V. A. Dorodnitsyn, R. V. Kozlov, S. V. Meleshko
- **Copyright**: Copyright © 2023 V. A. Dorodnitsyn, R. V. Kozlov, S. V. Meleshko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09102 (`arXiv:2303.09102v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, theorems, corollaries, and examples from the compiled preprint `arXiv:2303.09102v1` (Sections 2–10 and Appendices A–B) are formalized inside `namespace Papers.arxiv_2303_09102` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

Where singular Lagrangians or coordinate expressions in Section 10 and Appendix B divide by `(u - u⁻)`, `(t - t⁻)`, or raise `t` and `t⁻` to arbitrary real exponents `α`, theorems carry the natural open non-degeneracy domain hypotheses (`0 < t, t⁻`; `u⁺ ≠ u ∧ u ≠ u⁻`; `t⁺ ≠ t ∧ t ≠ t⁻`). Eight minor algebraic, sign, and initial-condition discrepancies found in `arXiv:2303.09102v1` are recorded alongside compiling counterexamples and proved repairs in `## Formalization Notes`. Note that Figure 1 (`img.pdf`) illustrates numerical group orbits for `X_{sin}` collapsing near `t = τ / 2`; its analytical time-scale distortion content is formalized via the `PreservesUniformDelay` / `not_preservesTimeRatio_xiSin` theorems rather than re-running numerical ODE integration.

## Module Architecture

| Module | Paper Coverage | Main Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2303_09102/`](Papers/arxiv_2303_09102/) | Root export | Re-exports all nine submodule files |
| [`Defs.lean`](Papers/arxiv_2303_09102/Defs.lean) | Sec. 2, 3, 5–8 | Jet spaces (`PtJet1`–`PtJet3`, `LagJet`, `DiffIntJet`, `DiffceIntJet`, `DODEJet`), shifts and curve lifts, two-delay explicit and implicit DODEs and IVPs, point vector field prolongations on `Manifold.PointVectorField 1`, total derivatives and shift differences, `delayActionFunctional`, `elsgoltsDeriv`, `horizVarDeriv`, `locallyExtremalExpr`, differential/difference first integrals, `noetherDensityC`, `noetherFluxP` |
| [`DelayUniformity.lean`](Papers/arxiv_2303_09102/DelayUniformity.lean) | Sec. 3, 4, 7 | Infinitesimal invariance criteria `IsDODESymmetryOn` / `IsDODESymmetry`, explicit DODE reduction, three-stage delay-preservation hierarchy (`PreservesLocalEqualDelay`, `PreservesUniformDelay`, `PreservesTimeRatio`) with affine+periodic characterizations and separating witnesses (`xiCos`, `xiSin`), Example 7.1 (`ü⁺ = ü⁻`) with repaired difference integral `ü + ü⁻` |
| [`ActionInvariance.lean`](Papers/arxiv_2303_09102/ActionInvariance.lean) | Sec. 5 | One-parameter point symmetry flows (`IsPointSymmetryFlow`), prolonged 1-jet flows, Lie derivative identity along flows, characterization of elementary-action and delay-functional invariance by `X(L) + L D_t(ξ) = 0` (`delayAction_invariant_iff`), and global smooth flow witness |
| [`ActionAndExtremals.lean`](Papers/arxiv_2303_09102/ActionAndExtremals.lean) | Sec. 6 | Directional first variation formula for simultaneous vertical and horizontal compactly supported perturbations (`hasDerivAt_perturbedDelayAction`), stationarity equivalences for Elsgolts, horizontal, locally extremal, and global extremals, operator forms, classical `TauCeti.eulerLagrange1D` / Du Bois-Reymond reductions and delay non-equivalence witnesses, linearly connected symmetry equivalence |
| [`NoetherTheorems.lean`](Papers/arxiv_2303_09102/NoetherTheorems.lean) | Sec. 8, App. A | Noether's identity (`noether_identity_jet`, `noether_identity_curve`), main Noether theorem for DODEs (`main_noether_dode`), translation-invariant `P ≡ 0` cases, divergence invariance (`divergence_noether_dode`), conversions to differential and difference first integrals, conditional first integrals under difference/differential constraints, modified invariance (`modifiedLagInvarianceExpr`) and its divergence corollary |
| [`VariationalCommutators.lean`](Papers/arxiv_2303_09102/VariationalCommutators.lean) | Sec. 9 (lemmas) | `uniformDelay_iff_affine_add_periodic`, local congruence lemmas, Fréchet-derivative commutator identities `elsgoltsDeriv_lagInvarianceExpr`, `horizVarDeriv_lagInvarianceExpr`, and `locallyExtremalExpr_lagInvarianceExpr` |
| [`VariationalInvariance.lean`](Papers/arxiv_2303_09102/VariationalInvariance.lean) | Sec. 9 (theorems) | Symmetry inheritance theorems for Elsgolts, horizontal (`η_t = 0`), and locally extremal equations, Lie algebra `L_{4.13}` example, extended second-order Elsgolts operator annihilating divergences (`extendedElsgoltsDeriv_add_divergence_eq_zero`), autonomous time-translation invariance, and divergence non-annihilation witnesses for `horizVarDeriv` |
| [`ExamplesOscillators.lean`](Papers/arxiv_2303_09102/ExamplesOscillators.lean) | Sec. 10.1, App. A.1 | Linear Oscillator 1 (`L = u̇ u̇⁻ - u u⁻`): Noether divergence identities, first integrals `I_1, I_2, I_3`, integration-free `k`-step IVP recurrence, symmetry admission/rejection (`X_1`–`X_4`), non-divergence of `2L`, and Linear Oscillator 2 (`L = (u̇ + u̇⁻)² / 2 - (u + u⁻)² / 2`) with `I_3` sign resolution |
| [`ExamplesNonlinearAndDegenerate.lean`](Papers/arxiv_2303_09102/ExamplesNonlinearAndDegenerate.lean) | Sec. 10.2, 10.3, App. B | Time-dependent Lagrangian `(t⁻)^α u̇ u̇⁻` (`α ∈ {0, 1}` delay classification, Noether identities, symmetry admission), nonlinear Lagrangian `u̇ u̇⁻ / (u - u⁻)²` (linear connectedness, Noether relations, conditional integrals, `I_4`), and degenerate Lagrangian `(u - u⁻)/(t - t⁻) u̇` (`X_1`–`X_4`, differential/difference first integrals, locally extremal reduction) |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2303_09102'
lake exe axioms --module 'Papers.arxiv_2303_09102'
```

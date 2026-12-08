# Formalization of `arXiv:2309.07512`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Title**: *Nonlinear delayed forcing drives a non-delayed Duffing oscillator*
- **Authors**: Mattia Coccolo and Miguel A. F. Sanjuán
- **Identifier**: `arXiv:2309.07512` (published DOI `10.1016/j.cnsns.2023.107635`; compiled TeX source `Coccolo_Sanjuan_review_1.tex`, lines 1–278 before `\end{document}`)

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing Mattia Coccolo and Miguel A. F. Sanjuán, *Nonlinear delayed forcing drives a non-delayed Duffing oscillator* (`arXiv:2309.07512`, DOI `10.1016/j.cnsns.2023.107635`), strictly from the compiled TeX source (`Coccolo_Sanjuan_review_1.tex`, lines 1–278 before `\end{document}`). All counterexamples are verified under standard Lean axioms in [`SourceErrata.lean`](Papers/arxiv_2309_07512/SourceErrata.lean) on the paper's standing parameter tuple $(\mu, \alpha, \gamma) = (0.01, -1, -0.5)$ and nonzero driver equilibria $x_*^{DS} = \pm\sqrt{3/2}$.

---

### 1. Sign Discrepancies in the Potentials (`eq:Pot`, lines 71–74)

#### Compiled Source Statement
Following the equations of motion (`eq:1`, lines 61–64: $\ddot{x}_1 + \mu \dot{x}_1 + \gamma x_1(t-\tau) + \alpha x_1(1 - x_1^2) = 0$ and $\ddot{x}_2 + \mu \dot{x}_2 + \alpha x_2(1 - x_2^2) = C(x_1 - x_2)$), the paper displays the potentials in `eq:Pot` (lines 71–74) as
$$V_{DS}^{\mathrm{printed}}(x) = \frac{\alpha x^2}{2} + \frac{\alpha x^4}{4} - \frac{\gamma x^2}{2}, \qquad V_{RS}^{\mathrm{printed}}(x) = \frac{\alpha x^2}{2} + \frac{\alpha x^4}{4}.$$

#### Note
With the paper's standing parameter values $\alpha = -1 < 0$ and $\gamma = -0.5 < 0$, the printed formulas invert the signs of the quartic term $\frac{\alpha x^4}{4}$ and the delay-feedback contribution $-\frac{\gamma x^2}{2}$:
1. Both $V_{DS}^{\mathrm{printed}}(x) = -x^2/4 - x^4/4$ and $V_{RS}^{\mathrm{printed}}(x) = -x^2/2 - x^4/4$ diverge to $-\infty$ as $|x| \to \infty$ rather than forming confining double-well potentials as depicted in Fig. 1.
2. Under either sign convention ($\pm V^{\mathrm{printed}}$), their derivatives vanish solely at $x = 0$ (and never at the nonzero fixed points $x_*^{DS} = \pm\sqrt{3/2}$ and $x_*^{RS} = \pm 1$).

#### Formal Witness and Amended Form
* **Disproofs (`SourceErrata.lean`)**: `Papers.arxiv_2309_07512.tendsto_printedDriverPotential_atBot`, `Papers.arxiv_2309_07512.tendsto_printedResponsePotential_atBot`, `Papers.arxiv_2309_07512.printedDriverPotential_paper_deriv_zero_iff`, `Papers.arxiv_2309_07512.printedResponsePotential_paper_deriv_zero_iff`.
* **Amended potentials (`CoupledDuffing.lean`)**:
  $$V_{DS}(x) = \frac{\alpha x^2}{2} - \frac{\alpha x^4}{4} + \frac{\gamma x^2}{2}, \qquad V_{RS}(x) = \frac{\alpha x^2}{2} - \frac{\alpha x^4}{4},$$
  formalized as `Papers.arxiv_2309_07512.driverPotential` and `Papers.arxiv_2309_07512.responsePotential`, with exact restoring derivatives (`hasDerivAt_driverPotential`, `hasDerivAt_responsePotential`), coercivity to $+\infty$ as $|x| \to \infty$ (`tendsto_driverPotential_atTop`, `tendsto_responsePotential_atTop`), and equilibrium classification at $\{0, \pm\sqrt{(\alpha+\gamma)/\alpha}\}$ and $\{0, \pm 1\}$.

---

### 2. Linearized Stiffness Sign, Delayed Exponent Sign, and Crossing Frequency (`eq:char`, lines 87–99, `eq:sqare`)

#### Compiled Source Statement
Linearizing `eq:1` around $x_*^{DS}$, the source displays the characteristic equation (`eq:char`, line 87) as
$$\lambda^2 + \mu\lambda + \alpha\bigl(1 + 3(x_*^{DS})^2\bigr) + \gamma e^{\lambda\tau} = 0,$$
separates real and imaginary parts at $\lambda = i\omega$ as $\omega^2 - \alpha(1 + 3(x_*^{DS})^2) = \gamma \cos(\omega\tau)$ and $\mu\omega = \gamma\sin(\omega\tau)$ (lines 91–92), squares and adds to give `eq:sqare` (line 96), and reports four solutions including $\omega = 2.0004$ at $(\alpha, \gamma, \mu) = (-1, -0.5, 0.01)$ (line 99).

#### Note
1. **Stiffness sign**: Differentiating $\alpha x_1(1 - x_1^2) = \alpha x_1 - \alpha x_1^3$ at $x_*^{DS}$ yields $\alpha\bigl(1 - 3(x_*^{DS})^2\bigr)$ rather than $\alpha\bigl(1 + 3(x_*^{DS})^2\bigr)$. At $\alpha = -1, (x_*^{DS})^2 = 3/2$, the printed stiffness evaluates to $-11/2 < 0$ (instead of $+7/2 > 0$), forcing the printed biquadratic in `eq:sqare` to satisfy
   $$\bigl(\omega^2 + \tfrac{11}{2}\bigr)^2 + (0.01\,\omega)^2 - \tfrac{1}{4} \ge 30 > 0 \quad \forall \omega \in \mathbb{R},$$
   so it has zero real roots rather than four.
2. **Exponent sign**: Evaluating $\gamma x_1(t - \tau)$ on $x_1(t) = e^{\lambda t}$ yields $\gamma e^{-\lambda\tau}$ rather than $\gamma e^{+\lambda\tau}$. Replacing $e^{-\lambda\tau}$ by $e^{+\lambda\tau}$ reverses the imaginary-part relation at $\lambda = i\omega$ to $\mu\omega = -\gamma\sin(\omega\tau)$ (opposing line 92) and—even when using the repaired stiffness $k = 7/2$—produces a strictly positive real characteristic root $r > 0$ for every $\tau > 0$, destroying stability for all positive delays.
3. **Crossing frequency $\omega = 2.0004$**: On the repaired crossing biquadratic $(\omega^2 - 7/2)^2 + (0.01\,\omega)^2 = 1/4$, the positive roots satisfy $\omega_- \in (1.7321, 1.7322)$ and $\omega_+ \in (1.99989, 1.99990)$, so $\omega = 2.0004 > \omega_+$ is not a root.

#### Formal Witness and Amended Form
* **Disproofs (`SourceErrata.lean`)**: `Papers.arxiv_2309_07512.printedDriverLinearStiffness_paper_eq`, `Papers.arxiv_2309_07512.printedDriverCrossBiquad_paper_ge`, `Papers.arxiv_2309_07512.printedExpPosCharPoly_purelyImag_iff`, `Papers.arxiv_2309_07512.printed_exp_pos_unstable_every_delay`, `Papers.arxiv_2309_07512.paperOmegaApprox_ne_zero_repairedCrossBiquad`.
* **Amended characteristic analysis (`StabilityBifurcation.lean`)**: `Papers.arxiv_2309_07512.driverLinearStiffness`, `Papers.arxiv_2309_07512.driverCharPoly`, `Papers.arxiv_2309_07512.driverCrossBiquad_eq_zero_iff_paper`, and `Papers.arxiv_2309_07512.paperDriverFreqBounds`.

---

### 3. Critical Hopf Delay Formula and Reported Delay (`eq:tau`, lines 99–103)

#### Compiled Source Statement
Lines 99–103 report $\tau = 1.5505$ at $\omega = 2.0004$ as the stability-loss value computed from (`eq:tau`, line 101)
$$\tau = \frac{\arccos\bigl((\omega^2 - \alpha(1 + 3(x_*^{DS})^2))/\gamma\bigr)}{\omega}.$$

#### Note
1. Evaluating the repaired ratio $(\omega^2 - 7/2)/\gamma$ at $\omega = 2.0004$ and $\gamma = -0.5$ gives $(\omega^2 - 7/2)/\gamma < -1$, outside $[-1, 1]$.
2. With amended signs ($\mu > 0$, $\gamma < 0$, $\omega_+ > 0$, $k = 7/2$), the equations $\omega_+^2 - k = \gamma\cos(\omega_+\tau)$ and $\mu\omega_+ = \gamma\sin(\omega_+\tau)$ require both $\cos(\omega_+\tau) < 0$ and $\sin(\omega_+\tau) < 0$, placing $\omega_+\tau$ in $(\pi, 3\pi/2)$ rather than $(0, \pi)$. The principal-branch formula $\arccos((\omega_+^2 - k)/\gamma)/\omega_+$ lies strictly in $(0, \pi/\omega_+)$ with $\pi/\omega_+ < 1.571 < 1.59 < \tau_{\mathrm{crit}}$ and fails the characteristic equation at $\lambda = i\omega_+$. The smallest positive critical delay is instead $\tau_{\mathrm{crit}} = \bigl(2\pi - \arccos((\omega_+^2 - k)/\gamma)\bigr)/\omega_+ \in (1.59, 1.592)$ ($\approx 1.5909$).
3. At $\tau = 1.5505$, since $1.5505 < 1.59 < \tau_{\mathrm{crit}}$, all roots of the repaired characteristic quasipolynomial still satisfy $\mathrm{Re}(\lambda) < 0$; linear stability is lost via a non-degenerate Hopf bifurcation at $\tau = \tau_{\mathrm{crit}}$ rather than at $\tau = 1.5505$.

#### Formal Witness and Amended Form
* **Disproofs (`SourceErrata.lean`)**: `Papers.arxiv_2309_07512.paperOmegaApprox_arccos_arg_lt_neg_one`, `Papers.arxiv_2309_07512.paperDriverArccosFormula_discrepancy`, `Papers.arxiv_2309_07512.paperTauApprox_strictly_subcritical`, `Papers.arxiv_2309_07512.exists_sourceErrata_witnesses`.
* **Amended Hopf bifurcation & stability (`StabilityBifurcation.lean`)**: `Papers.arxiv_2309_07512.driverCritTau`, `Papers.arxiv_2309_07512.paperDriverCritTau_bounds`, `Papers.arxiv_2309_07512.forall_re_neg_paperDriverCharPoly_sample_delays`, and `Papers.arxiv_2309_07512.driverCharPoly_hopfCrossing_and_transversality`.

## Source & Attribution

- **Title**: *Nonlinear delayed forcing drives a non-delayed Duffing oscillator*
- **Author(s)**: Mattia Coccolo, Miguel A. F. Sanjuán
- **Copyright**: Copyright © 2023 Mattia Coccolo, Miguel A. F. Sanjuán (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07512 (`arXiv:2309.07512v1`); DOI: https://doi.org/10.1016/j.cnsns.2023.107635
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All theorems in this formalization are proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or external oracles.

The formalization covers the complete analytical theory of Sections 1–3 and 6, together with formal disproofs and amended statements for three printed equation/numerical discrepancies in Section 2 (`## Formalization Notes`). **Out of scope**: numerical simulation sweeps carried out in Sections 3–5 with Matlab DDE23, fourth-order Runge–Kutta integration, and fast Fourier transforms (specifically the resonance curve around $C = 1.66$, minor peak near $C \approx 0.444$, adjustment peaks, period-doubling and aperiodic trajectories in Region III, Region IV frequency trends, and Figures 2–9) are empirical computational observations rather than analytical theorems and are not formalized here.

Clarifying numerical notes consistent with the paper:
- At $(\alpha, \gamma) = (-1, -0.5)$, the nonzero driver equilibrium $\sqrt{3/2} \approx 1.22474$ rounds to $1.225$ within $10^{-3}$ (`abs_driverEqPlus_sub_paperDecimal_lt`).
- Region I stability for $\tau < 1.53$ reflects numerical basins from constant history $(1, 1)$; local linearized stability around $\pm\sqrt{3/2}$ holds across all $\tau \in [0, \tau_{\mathrm{crit}})$ with $\tau_{\mathrm{crit}} \in (1.59, 1.592)$ (`forall_re_neg_paperDriverCharPoly_sample_delays`).

## Paper-to-Module Mapping

| Source Section / Labels | Formalized Module | Summary of Contents |
|:--- |:--- |:--- |
| Sec. 2: continuous control, `eq:1`, repaired `eq:Pot`, `eq:2`, `eq:3`, Sec. 3 equilibria | [`CoupledDuffing.lean`](Papers/arxiv_2309_07512/CoupledDuffing.lean) | Coupling matrix & response/driver fields on `EuclideanSpace ℝ (Fin 2)`, repaired coercive double-well potentials, algebraic fixed-point classifications (`±1`, `±√(3/2)`, `0`), planar stable foci & origin saddle instability, global forward existence/uniqueness with energy decay, and shifted same-well & opposite-well equilibria |
| Sec. 2: repaired `eq:char`, `eq:sqare`, repaired `eq:tau`, Region I & saddle eigenvalues | [`StabilityBifurcation.lean`](Papers/arxiv_2309_07512/StabilityBifurcation.lean) | Repaired characteristic quasipolynomial, crossing biquadratic and four roots `±ω₊, ±ω₋`, tight rational bounds `ω₊ ∈ (1.99989, 1.99990)` and `τ_crit ∈ (1.59, 1.592)`, open-left-half-plane stability for `τ ∈ [0, τ_crit)` (including `0`, `1`, `1.53`, `1.5505`), Hopf crossing transversality, first-delay minimality beyond `ω₋`, and positive real root at `x₀ = 0` for all `τ ≥ 0` |
| Sec. 1, Sec. 3 (`eq:5`), Sec. 6: state dimensions & non-synchronization | [`Synchronization.lean`](Papers/arxiv_2309_07512/Synchronization.lean) | Infinite dimensionality of `C([-τ, 0], ℝ)` and `C([-τ, 0], ℝ²)` for `τ > 0` vs `EuclideanSpace ℝ (Fin 2)` (with `τ = 0` sharpness), asymptotic & identical synchronization, non-existence of identical and asymptotic synchronization for non-origin bounded driver trajectories for every `C : ℝ`, and `0 < \lvert x_* - y_*\rvert < √(3/2)/(2C)` separation bounds |
| Sec. 2: printed `eq:Pot`, `eq:char`, `eq:sqare`, `eq:tau`, and `(2.0004, 1.5505)` | [`SourceErrata.lean`](Papers/arxiv_2309_07512/SourceErrata.lean) | Counterexamples on genuine carriers for inverted potential signs, `+3(x_*^{DS})^2` stiffness, `exp(+λ τ)` destabilization for all `τ > 0`, principal-branch `arccos` delay error, and `ω = 2.0004`, `τ = 1.5505` |
| Umbrella module | [`Papers/arxiv_2309_07512/`](Papers/arxiv_2309_07512/) | Public re-export of all four submodules |

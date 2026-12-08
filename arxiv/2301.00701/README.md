# Fast Convex Optimization via Closed-Loop Time Scaling of Gradient Dynamics (`arXiv:2301.00701`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Hedy Attouch, Radu Ioan Boț, and Dang-Khoa Nguyen, *"Fast convex optimization via closed-loop time scaling of gradient dynamics"*, `arXiv:2301.00701v2` (`rescalingclosedloop20250126.tex`).

All core convergence theorems and rates in `arXiv:2301.00701v2` hold on arbitrary real Hilbert spaces. Below we record two minor boundary-index discrepancies in the compiled preprint together with machine-checked Hilbert-space counterexamples satisfying every standing assumption of the paper and the corresponding sharp amended statements, followed by brief formalization notes on non-breaking typographical details in intermediate derivations.

---

### 1. Initial-Time Boundary $t_0 = 0$ in the Closed-Loop Time Scale (Section 2.1)

- **Compiled source location (`arXiv:2301.00701v2`)**: `rescalingclosedloop20250126.tex`, Section 2.1, Equations (18)–(19):
  > *"Given $t_0 \geq 0, \, q > 0$, and $p \geq 1$, the time scale function $\tau \colon [t_0, +\infty[ \to \mathbb{R}_{++}$ is defined by $\tau(t) - \frac{1}{q^q}\left(t_0 + \int_{t_0}^{t} [\lambda(r)]^{1/q}\,dr\right)^q = 0$"*
  and for every $t \geq t_0$,
  $$\dot{\tau}(t) = [\tau(t)]^{\frac{q-1}{q}} [\lambda(t)]^{\frac{1}{q}} > 0.$$
  (Downstream in Section 3.1, Equation (43) also evaluates $B(t) = \ln(\tau(t)/\tau(t_0))$.)
- **Note**: Evaluating the defining formula at $t = t_0$ gives $\tau(t_0) = (t_0 / q)^q$. When $t_0 = 0$ and $q > 0$, one has $\tau(0) = 0 \notin \mathbb{R}_{++}$, and for $q > 1$ the right-hand derivative at $t = 0$ is $\dot{\tau}(0) = 0$ rather than strictly positive (while for $0 < q < 1$ the factor $(t_0 + \int_0^t \lambda(r)^{1/q}\,dr)^{q-1}$ is singular at $t = 0$, and $\ln(\tau(t)/\tau(0))$ is undefined).
- **Compiled Lean counterexample** (`Papers/arxiv_2301_00701/ClosedLoopInertial.lean`):
  - `Papers.arxiv_2301_00701.erratum_timeScale_at_t0_zero`: on any nontrivial real Hilbert space `H`, for the admissible objective $f(z) = \frac{1}{2}\|z\|^2$, $y_0 \neq 0$, $t_0 = 0 \geq 0$, $q = 2 > 0$, $p = 1 \geq 1$, $\lambda \equiv 1$, $\tau(t) = (t/2)^2$, and $y(t) = e^{-\tau(t)} y_0$, the rescaled steepest descent system and closed-loop feedback relations hold on $[0, +\infty)$ with $\nabla f(y(t)) \neq 0$ everywhere, while $\tau(0) = 0$ (`¬ 0 < τ 0`) and `derivWithin τ (Set.Ici 0) 0 = 0` (`¬ 0 < derivWithin τ (Set.Ici 0) 0`).
- **Sharp amended statements** (`Papers/arxiv_2301_00701/Defs.lean`):
  - On the closed half-line $[t_0, +\infty)$ with $t_0 > 0$: `IsClosedLoopTimeScale.pos`, `IsClosedLoopTimeScale.hasDerivWithinAt_timeScale`, and `IsClosedLoopTimeScale.deriv_timeScale_pos` hold for all $t \geq t_0$ and all $q > 0$ (used throughout the continuous-time closed-loop theorems in `ClosedLoopSD.lean` and `ClosedLoopInertial.lean`).
  - On the open half-line $(t_0, +\infty)$ for arbitrary $t_0 \geq 0$: `IsClosedLoopTimeScale.pos_of_gt` and `IsClosedLoopTimeScale.hasDerivAt_timeScale_of_gt` hold for every $t > t_0$ and $q > 0$.

---

### 2. Initial Iteration Index in the Geometric Extrapolation–Relaxation Form of PEAS (Section 5.1)

- **Compiled source location (`arXiv:2301.00701v2`)**: `rescalingclosedloop20250126.tex`, Section 5.1 (Algorithm 4):
  $$x_{k+1} = \left(1 - \frac{\lambda_k}{\tau_{k+1}}\right) x_k + \frac{\lambda_k}{\tau_{k+1}} \mathrm{prox}_{\lambda_k f}\!\left(x_{k-1} + \frac{\tau_k}{\lambda_{k-1}}(x_k - x_{k-1})\right),$$
  followed by: *"Since $\frac{\tau_k}{\lambda_{k-1}} > 1$, the algorithm first involves an extrapolation step ... We set $\theta_k = \frac{\lambda_k}{\tau_{k+1}} \in \,]0, 1[$."*
- **Note**: Under the initialization $\tau_0 := 0$ and update $\tau_{k+1} := \tau_k + \lambda_k$ of Algorithm 4, one has $\tau_1 = \lambda_0$. Consequently, at $k = 0$ the relaxation weight is $\theta_0 = \lambda_0 / \tau_1 = 1 \notin (0, 1)$, and at $k = 1$ the extrapolation coefficient in the displayed formula is $\tau_1 / \lambda_0 = 1$ rather than strictly greater than $1$. Both strict inequalities hold from the next step onward ($\theta_k \in (0, 1)$ for all $k \geq 1$, and $\tau_k / \lambda_{k-1} > 1$ for all $k \geq 2$).
- **Compiled Lean counterexample** (`Papers/arxiv_2301_00701/ClosedLoopInertial.lean`):
  - `Papers.arxiv_2301_00701.erratum_proxInertial_extrapolation_at_k_one`: on any nontrivial real Hilbert space `H`, for a genuine non-terminating Algorithm 4 trajectory on $f(z) = \frac{1}{2}\|z\|^2$ at $p = 2$ (`y 0 ≠ y_prev`, `∀ k, gradient f (y k) ≠ 0`, `τ 0 = 0`, `τ (k + 1) = τ k + lam k`), proves `τ 1 / lam 0 = 1` (`¬ 1 < τ 1 / lam 0`) and `lam 0 / τ 1 = 1` (`lam 0 / τ 1 ∉ Set.Ioo 0 1`), alongside `(∀ k ≥ 2, 1 < τ k / lam (k - 1))` and `(∀ k ≥ 1, lam k / τ (k + 1) ∈ Set.Ioo 0 1)`.
- **Sharp amended statement** (`Papers/arxiv_2301_00701/ProximalAdaptive.lean`):
  - `Papers.arxiv_2301_00701.proxInertial_extrapolation_eq` proves the exact algebraic reformulation for all $k \geq 1$ together with $1 < \tau_{k+1}/\lambda_k$ and $0 < \lambda_k / \tau_{k+1} < 1$ for all $k \geq 1$ (equivalently $1 < \tau_k / \lambda_{k-1}$ for all $k \geq 2$).

---

### Proof & Notation Notes (Statements Unaffected)

The following intermediate typographical details in `arXiv:2301.00701v2` do not affect the truth of the corresponding theorem statements and require no changes to hypotheses or conclusions:

- **Proposition 1 proof (Section 2.1)**: writes $t_0 = \tau(t_0) = (t_0/q)^q$ where $s_0 = \tau(t_0) = (t_0/q)^q$ is intended; `rescaledSteepestDescent_equiv_steepestDescent` sets $s_0 := \tau(t_0)$ directly.
- **Lemma 1 proof (Section 2.2)**: writes $[A(t_0)]^{1 - 1/b}$ instead of $[A(t_0)]^{1 - a/b}$ (since $A(t_0) = 0$ and $1 - a/b > 0$, this term vanishes identically); `lower_bound_timeScale_of_integral_le` proves the exact bound.
- **Theorem 2.2(iii) (Section 2.4)**: the derivation in the proof establishes integrability with the sharper exponent $2 - \frac{p - 1}{pq}$, then writes $2 + \frac{p - 1}{pq}$ in the statement and final display of Theorem 2.2(iii). Since $\|\nabla f(y(t))\| \to 0$ as $t \to +\infty$ and $p \geq 1$, the stated integral in Theorem 2.2(iii) is also finite; `ClosedLoopSD.lean` exports both the sharp exponent (`closedLoopSDGrad_integrableOn_sharp`) and the stated Theorem 2.2(iii) conclusion (`closedLoopSDGrad_convergence`).
- **Theorem 3.3 (Section 3.3)**: states $q > 0$, whereas its proof cites Theorem 2.2 ($q \geq 1/2$) for the lower bound $\tau(t) \geq C_1 (t - t_0)^{pq}$. Because $\tau(t)\|\nabla f(y(t))\|$ is bounded on $[t_0, +\infty)$ for every rescaled steepest descent trajectory, the ODE inequality for $\tau'(t)$ yields $\tau(t) \geq C_1 (t - t_0)^{pq}$ for all $q > 0$ (`closedLoopSDGrad_tau_lower_bound`), so `closedLoopInertialGrad_convergence` holds in full generality for all $q > 0$.
- **Theorem 3.1 proof (Section 3.1) & Appendix Section 8.1**: the proof of Theorem 3.1 writes $\eta \tau(t_0)$ in place of $\eta$ in the ergodic integral bound (either constant vanishes as $\eta \to 0^+$); Section 8.1 (Theorem 8.1) differentiates $\|\nabla f(z(t))\|^2$ formally, whereas under standing assumption $(\mathcal{A})$ ($C^1$ with locally Lipschitz gradient, without assuming $C^2$) antitonicity of $t \mapsto \|\nabla f(z(t))\|$ follows rigorously from contraction of finite-difference shifts $t \mapsto \|z(t + h) - z(t)\|$ (`steepestDescent_antitoneOn_norm_gradient`) and local $C^1$ time reparametrization (`rescaledSteepestDescent_antitoneOn_norm_gradient`).
- **Theorem 4.1(v) proof (Section 4.1) & Section 4.3 ($p = 1$ case)**: the proof of Theorem 4.1(v) mentions cocoercivity of $\nabla f$ while the displayed identity uses only monotonicity of $\nabla f$ (`proxSeq_antitone_norm_gradient`); in Sections 4.2–4.3, formulas dividing by $p - 1$ apply to $p > 1$ while $p = 1$ reduces to constant unit stepsize $\lambda_k \equiv 1$, so `proxAdaptiveVel_convergence`, `proxAdaptiveGrad_convergence`, and `proxInertial_convergence` hold uniformly for all $p \geq 1$.

## Source & Attribution

- **Title**: *Fast convex optimization via closed-loop time scaling of gradient dynamics*
- **Authors**: Hedy Attouch, Radu Ioan Boț, and Dang-Khoa Nguyen
- **Copyright**: Copyright © 2023 Hedy Attouch, Radu Ioan Boț, and Dang-Khoa Nguyen (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2301.00701](https://arxiv.org/abs/2301.00701) — formalized version: `arXiv:2301.00701v2` (26 January 2025; `rescalingclosedloop20250126.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work is provided "as-is" and without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2301_00701/` (and `Papers/arxiv_2301_00701/`) together with `README.md` constitute an AI-generated formalization adapted from the preprint `arXiv:2301.00701v2`, translating its mathematical definitions, theorems, algorithms, and proofs into machine-checked Lean 4 code. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

This directory contains a complete formalization of `arXiv:2301.00701v2` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound` only; zero custom axioms and zero open-conjecture assumptions), placed strictly inside `namespace Papers.arxiv_2301_00701` and exported through [`Papers/arxiv_2301_00701/`](Papers/arxiv_2301_00701/).

All definitions and theorems are formulated on an arbitrary real Hilbert space `H` (`[NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]`) for objectives `f : H → ℝ` satisfying the standing assumption $(\mathcal{A})$ (`Papers.arxiv_2301_00701.IsAdmissibleObjective`): global convexity (`ConvexOn ℝ Set.univ f`), continuous Fréchet differentiability (`ContDiff ℝ 1 f`), nonempty global minimizer set `{x : H | IsMinOn f Set.univ x}.Nonempty`, and Lipschitz continuity of `gradient f` on every bounded subset of `H`.

Every numbered and unnumbered proposition, lemma, theorem, and algorithmic convergence result in Sections 1–5 and Section 8 (Appendix) of `arXiv:2301.00701v2` is proved in full:

1. **Closed-loop time rescaling of continuous steepest descent (Section 2)**: bijective $C^1$ time-rescaling equivalence with unperturbed steepest descent (Proposition 1), the continuous Bihari–LaSalle integral inequality for $\tau(t)$ (Lemma 1), fast $o(t^{-(1 + q - 1/p)})$ value and gradient convergence plus weighted velocity integrability and weak trajectory convergence under velocity feedback (Theorem 2.1), and fast $o(t^{-pq})$ value and gradient convergence plus weighted gradient integrability and weak trajectory convergence under gradient-norm feedback (Theorem 2.2).
2. **Autonomous damped inertial gradient dynamics via closed-loop time scaling and averaging (Section 1.2 & Section 3)**: equivalence between the second-order implicit Hessian-damped ODE and the coupled first-order rescaled-steepest-descent / averaging system, probability-measure Jensen value decay $o(1/\tau(t))$ and weak ergodic trajectory convergence for $\gamma > 1$ (Theorem 3.1), closed-loop velocity-controlled inertial convergence $o(t^{-(1 + q - 1/p)})$ (Theorem 1.1 in Section 1.2 & Theorem 3.2), closed-loop gradient-controlled inertial convergence $o(t^{-pq})$ (Theorem 3.3), quantitative comparison with the Lin–Jordan $O(t^{-(3p + 1)/2})$ value and $O(t^{-3p/2})$ gradient bounds at $q = 2$ (Section 3.4), and logarithmic rates $o(\ln \tau(t) / \tau(t))$ and $o(\ln t / t^\theta)$ at the critical damping threshold $\gamma = 1$ (Theorem 3.4 and its velocity/gradient specializations).
3. **Adaptive proximal-explicit and inertial proximal algorithms (Sections 4–5)**: general variable-stepsize proximal point summability, $o(1/\tau_{k+1})$ value rate, gradient rate, and weak iterate convergence (Theorem 4.1), the discrete two-step Bihari–LaSalle recurrence lower bound (Lemma 2), $o(k^{-(2 - 1/p)})$ value convergence and weak iterate convergence for both velocity-adaptive (Algorithm 2, Theorem 4.2) and gradient-adaptive (Algorithm 3, Theorem 4.3) proximal schemes, and $O(k^{-(2 - 1/p)})$ value convergence, weak iterate convergence, and extrapolation-proximal-relaxation reformulation for the inertial proximal algorithm PEAS (Algorithm 4, Theorem 5.1, and Section 5.1).
4. **Perturbed steepest descent & Opial's lemma (Section 8 Appendix)**: complete proof of perturbed and unperturbed continuous steepest descent asymptotics under $L^1$ and weighted-$L^2$ perturbations (Section 8.1, Theorem 8.1), trajectory uniqueness (`steepestDescent_unique`), and discrete and continuous-time Opial weak convergence lemmas in Hilbert spaces (Section 8.2, Lemma 3).
5. **Non-degenerate Hilbert-space witnesses**: explicit nonzero-perturbation steepest descent trajectory (`perturbedSteepestDescent_half_norm_sq_witness`), non-terminating discrete trajectories on $f(x) = \frac{1}{2}\|x\|^2$ for $p \ge 1$ (`proxAdaptive_half_norm_sq_witness`, `proxAdaptive_nontrivial_witness`), open-loop inertial exponential trajectories (`isInertialTimeScaled_half_norm_sq_exp_gamma_two`, `isInertialTimeScaled_half_norm_sq_exp_gamma_one`), and global rational power-law trajectories on $f(x) = \frac{1}{4}\|x\|^4$ for strictly closed-loop exponents $p > 1$ (`closedLoopInertialVel_quartic_witness` at $p = 2$, `closedLoopInertialGrad_quartic_witness` at $p = 3/2$).

Two minor boundary-index discrepancies in `arXiv:2301.00701v2` ($t_0 = 0$ in Section 2.1 and $k \in \{0, 1\}$ in Section 5.1) are documented with compiling counterexamples and sharp domain bounds in [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

| Paper Section | Module | Main Declarations |
|:--- |:--- |:--- |
| Section 1 (Assumption $(\mathcal{A})$), Section 2.1 (Equation (19)), Section 4.1 (proximal operator), Section 8.2 (Lemma 3) | [`Defs.lean`](Papers/arxiv_2301_00701/Defs.lean) | `IsAdmissibleObjective`, `proxOp`, `proxOp_spec`, `eq_proxOp_iff`, `opial_discrete`, `opial_continuous`, `IsSteepestDescent`, `IsPerturbedSteepestDescent`, `IsClosedLoopTimeScale` |
| Section 2.2 (Lemma 1), Section 3.1 (ergodic step), Section 4.1 (Lemma 2) | [`NonlinearGronwall.lean`](Papers/arxiv_2301_00701/NonlinearGronwall.lean) | `lower_bound_timeScale_of_integral_le`, `lower_bound_partialSum_of_summable`, `lower_bound_partialSum_of_summable'`, `isLittleO_inv_partialSum_of_antitone_summable`, `tendsto_weighted_cesaro_average`, `tendsto_continuous_weighted_average_zero` |
| Section 8.1 (Theorem 8.1) | [`SteepestDescent.lean`](Papers/arxiv_2301_00701/SteepestDescent.lean) | `perturbedSteepestDescent_asymptotics`, `steepestDescent_asymptotics`, `steepestDescent_antitoneOn_norm_gradient`, `steepestDescent_unique`, `perturbedSteepestDescent_half_norm_sq_witness` |
| Section 2.1 (Proposition 1), Section 2.3 (Theorem 2.1), Section 2.4 (Theorem 2.2), Section 3.4(b) | [`ClosedLoopSD.lean`](Papers/arxiv_2301_00701/ClosedLoopSD.lean) | `IsRescaledSteepestDescent`, `rescaledSteepestDescent_equiv_steepestDescent`, `rescaledSteepestDescent_eq_comp_of_isSteepestDescent`, `closedLoopSDVel_tau_lower_bound`, `closedLoopSDVel_convergence`, `closedLoopSDGrad_tau_lower_bound`, `closedLoopSDGrad_convergence`, `closedLoopSDGrad_integrableOn_sharp`, `closedLoopSDGrad_linJordan_q2` |
| Section 3.1 (Theorem 3.1), Section 3.5 (Theorem 3.4) | [`InertialAveraging.lean`](Papers/arxiv_2301_00701/InertialAveraging.lean) | `IsInertialTimeScaled`, `inertialAuxTraj`, `inertial_averaging_formula`, `IsAdmissibleObjective.jensen_weighted_intervalIntegral`, `inertialTimeScaled_convergence`, `inertialTimeScaled_gamma_one_convergence`, `inertialTimeScaled_gamma_one_poly_rate` |
| Section 1.1 (Equation (11)), Section 1.2 (Equation (14)), Section 3.1 (Remark) | [`InertialOpenLoop.lean`](Papers/arxiv_2301_00701/InertialOpenLoop.lean) | `isInertialTimeScaled_openLoop_iff`, `openLoop_implicitHessian_convergence`, `isInertialTimeScaled_openLoop_quarter_iff`, `openLoop_quarter_implicitHessian_convergence`, `isInertialTimeScaled_half_norm_sq_exp_gamma_two`, `isInertialTimeScaled_half_norm_sq_exp_gamma_one` |
| Section 1.2 (Theorem 1.1), Section 3.2 (Theorem 3.2), Section 3.3 (Theorem 3.3), Section 3.4(a), Section 3.5 (Theorem 3.4 specializations) | [`ClosedLoopInertial.lean`](Papers/arxiv_2301_00701/ClosedLoopInertial.lean) | `closedLoopInertialVel_iff_firstOrder`, `closedLoopInertialVel_convergence`, `closedLoopInertialVel_gamma_one_convergence`, `closedLoopInertialGrad_iff_firstOrder`, `closedLoopInertialGrad_convergence`, `closedLoopInertialGrad_gamma_one_convergence`, `closedLoopInertialGrad_q2_strictly_faster_than_linJordan`, `isAdmissibleObjective_quartic_norm`, `closedLoopInertialVel_quartic_witness`, `closedLoopInertialGrad_quartic_witness` |
| Section 4.1 (Theorem 4.1) | [`ProximalGeneral.lean`](Papers/arxiv_2301_00701/ProximalGeneral.lean) | `proxSeq_descent_step`, `proxSeq_fejer_step`, `proxSeq_summable_value`, `proxSeq_summable_grad`, `proxSeq_summable_vel`, `proxSeq_isLittleO_value`, `proxSeq_isLittleO_grad`, `proxSeq_weak_converges`, `proximalAlgorithm_convergence` |
| Section 4.2 (Theorem 4.2), Section 4.3 (Theorem 4.3), Section 5 (Theorem 5.1), Section 5.1 (Algorithm 4) | [`ProximalAdaptive.lean`](Papers/arxiv_2301_00701/ProximalAdaptive.lean) | `proxAdaptiveVel_tau_lower_bound`, `proxAdaptiveVel_convergence`, `proxAdaptiveGrad_tendsto_lam_atTop`, `proxAdaptiveGrad_tau_lower_bound`, `proxAdaptiveGrad_convergence`, `proxInertial_average_eq`, `proxInertial_extrapolation_eq`, `proxInertial_convergence`, `proxAdaptive_half_norm_sq_witness` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2301_00701
```

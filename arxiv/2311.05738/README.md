# On Optimal Control at the Onset of a New Viral Outbreak (`arXiv:2311.05738`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, optimality theory, alternative prevalence objective analysis, neural ODE adjoint gradient formulation, and analytical cost-function properties in Alexandra Smirnova and Xiaojing Ye, *On Optimal Control at the Onset of a New Viral Outbreak* (`arXiv:2311.05738`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Alexandra Smirnova and Xiaojing Ye, *On Optimal Control at the Onset of a New Viral Outbreak* (`control_revised.tex`, `arXiv:2311.05738`).

### 1. Marginal Cost Sign Condition at $u = 0$ (Section 2, line 144; Section 3, Theorem 3.1, line 159)

- **Source statement**: The running cost $c = c(u)$ is assumed to be twice continuously differentiable on an open domain containing $[0, 1)$, with $c''(u) > 0$, $c(0) = 0$, $c'(u) > 0$ for $u \ge 0$, $c'(u) < 0$ for $u < 0$, and $\lim_{u \to 1^-} c(u) = \infty$.
- **Note**: Because $0$ is an interior point of the open domain and $c'$ is continuous at $0$, taking the left-hand limit $u \to 0^-$ in $c'(u) < 0$ forces $c'(0) \le 0$, which contradicts $c'(0) > 0$ (the $u = 0$ case of $c'(u) > 0$ for $u \ge 0$). Moreover, the paper's own barrier cost functions $c_1(u) = -\ln(1 - u^2)$, $c_2(u) = -u \ln(1 - u)$, and $c_3(u) = -(u + \ln(1 - u))$ all satisfy $c_i'(0) = 0$, and line 178 of the proof of Theorem 3.1 explicitly uses that $c'(u(t)) = 0$ implies $u(t) = 0$.
- **Lean 4 counterexample and formalization**:
  - `Papers.arxiv_2311_05738.not_isLiteralPaperCost` in [BarrierCost.lean](Papers/arxiv_2311_05738/BarrierCost.lean) proves that no function $c : \mathbb{R} \to \mathbb{R}$ satisfies `IsLiteralPaperCost c D` on any open set $D \supseteq [0, 1)$.
  - `Papers.arxiv_2311_05738.IsBarrierCost` records the intended condition $c'(0) = 0$ with $c'(u) > 0$ for $u > 0$ and $c'(u) < 0$ for $u < 0$ (verified for $c_1, c_2, c_3$ in `isBarrierCost_costC1`, `isBarrierCost_costC2`, `isBarrierCost_costC3`), and `Papers.arxiv_2311_05738.IsNonnegMarginalBarrierCost` further generalizes Theorem 3.1 to $c'(0) \ge 0$.

### 2. Augmented Adjoint Equation for the Bolza Objective (Section 4, Eq. (4.2), , lines 243–247)

- **Source statement**: For the reduced objective $\ell(\theta) := J(\mathbf{x}, u_\theta) = S(0) - S_\theta(T) + \lambda \int_0^T c(u_\theta(t))\,dt$, Section 4 states the backward augmented adjoint system
  $$(\dot{\mathbf{p}}(t),\, \dot{\mathbf{a}}(t)) = -\bigl(\mathbf{p}(t)\,\partial_{\mathbf{x}} f(\mathbf{x}(t), u_\theta(t)),\; \mathbf{p}(t)\,\partial_u f(\mathbf{x}(t), u_\theta(t))\,\partial_\theta u_\theta(t)\bigr), \quad t \in [0, T],$$
  with terminal condition $(\mathbf{p}(T), \mathbf{x}(T)) = (-\nabla h(\mathbf{x}(T)), \mathbf{0})$, and concludes $\nabla_\theta \ell(\theta) = \mathbf{a}(0)$.
- **Note**:
  1. Because $\ell(\theta)$ is a Bolza functional containing the running penalty $\lambda \int_0^T c(u_\theta(t))\,dt$ in addition to the terminal term $h(\mathbf{x}(T)) = S(0) - S(T)$, differentiating $\ell(\theta)$ with respect to $\theta$ produces an additional running-cost gradient term in the parameter adjoint ODE:
     $$\dot{\mathbf{a}}(t) = -\bigl(\lambda c'(u_\theta(t)) + \langle \mathbf{p}(t), \partial_u f(\mathbf{x}(t), u_\theta(t))\rangle\bigr)\,\nabla_\theta u_\theta(t).$$
     Omitting $\lambda c'(u_\theta(t))\,\nabla_\theta u_\theta(t)$ yields only the gradient of the terminal Mayer part $S(0) - S_\theta(T)$ rather than $\nabla_\theta \ell(\theta)$.
  2. Line 247 prints $(\mathbf{p}(T), \mathbf{x}(T)) = (-\nabla h(\mathbf{x}(T)), \mathbf{0})$, where $\mathbf{x}(T)$ is a typographical slip for $\mathbf{a}(T) = \mathbf{0}$ (since $\mathbf{x}(T)$ is already determined by the forward ODE (4.1)), and the minus sign on $-\nabla h(\mathbf{x}(T))$ reverses the orientation of Section 3's terminal costate $\mathbf{p}(T) = [-1, 0, 0]^\top = +\nabla h(\mathbf{x}(T))$.
- **Formal counterexample and repair**:
  - `Papers.arxiv_2311_05738.literalNodeParamAdjoint_ne_gradient_nodeLoss` in [NeuralODEControl.lean](Papers/arxiv_2311_05738/NeuralODEControl.lean) constructs an explicit counterexample on the full $471$-parameter network `dnnControl` at $\beta = 3/10$, $\gamma = 1/10$ ($\mathfrak{R}_0 = 3$), $T = 1$, $\lambda = 10$, $\mathbf{x}_0 = [4/5, 1/5, 0]^\top \in \Delta^2$, $c = c_3$, and constant-bias parameter $\theta^* = \theta^*(1/2)$, proving that `literalNodeParamAdjoint` disagrees with $\nabla_\theta \ell(\theta^*)$ under both terminal costate sign conventions $\mathbf{p}(T) = \mp \nabla h(\mathbf{x}_{\theta^*}(T))$.
  - `Papers.arxiv_2311_05738.bolzaNodeParamAdjoint` incorporates the running-cost term $\lambda c'(u_\theta(t))\,\nabla_\theta u_\theta(t)$ with $\mathbf{p}_\theta(T) = \nabla h(\mathbf{x}_\theta(T)) = [-1, 0, 0]^\top$ and $\mathbf{a}_\theta(T) = \mathbf{0}$, and `gradient_nodeLoss_eq_bolzaNodeParamAdjoint_zero` / `gradient_dnnNodeLoss` prove $\nabla_\theta \ell(\theta) = \mathbf{a}(0)$.

## Source & Attribution

- **Title**: *On Optimal Control at the Onset of a New Viral Outbreak*
- **Author(s)**: Alexandra Smirnova, Xiaojing Ye
- **Copyright**: Copyright © 2023 Alexandra Smirnova, Xiaojing Ye (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.05738 (`arXiv:2311.05738v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Formalized mathematical content**:
  - **Section 2 (Controlled SIR Model and Barrier Costs)**: Unnormalized and normalized controlled SIR ODE systems (Eqs. (2.1)–(2.2)), admissible control class $\mathcal{U} = \{u \in L^1([0, T]) : 0 \le u(t) < 1\}$, Lemma 2.1 forward invariance of the probability simplex $\Delta^2$ together with global existence and uniqueness on $[0, T]$ and $[0, \infty)$ via explicit exponential/integral formulas (Eqs. (2.3)–(2.5)), basic reproduction number containment $\beta S(0)/\gamma < 1$ (Eq. (2.6)), cumulative-incidence and cumulative-prevalence objective functionals (Eqs. (2.7) and (3.11)), super-unit quadratic-cost behavior ($u > 1$, $S' > 0$), convex barrier cost analysis, and concrete cost functions $c_1, c_2, c_3, c_4$.
  - **Section 3 (Optimality Conditions, Theorem 3.1, and Remark 3.2)**: Global existence of measurable $L^1$ and continuous classical optimal controls, Karush–Kuhn–Tucker optimality conditions `(C1)–(C4)`, backward adjoint ODEs (Eqs. (3.8)–(3.9)), exact control cancellation in the switching signal derivative $[S I (p_2 - p_1)]' = \gamma p_1 S I$, Theorem 3.1 (terminal monotonic decline of $u(t)$ on $[\tau, T]$ with explicit negative derivative formula Eq. (3.10)), measurable $L^1$ continuous-representative upgrade, and the parallel existence, KKT, and terminal-decline theory for Remark 3.2's prevalence functional $\tilde{J}$ (Eq. (3.11)).
  - **Section 4 (Deep Neural Network Control and Neural ODE Adjoint)**: Four-hidden-layer width-$10$ $\tanh$ neural network parameterization ($m = 471$ parameters), open admissible parameter domain, forward ODE (Eq. (4.1)), repaired Bolza Neural ODE augmented adjoint proving $\nabla_\theta \ell(\theta) = \mathbf{a}(0)$, Algorithm 1 gradient descent updates with strict first-order objective decrease, and a formal counterexample to the literal Mayer-only adjoint in Eq. (4.2).
  - **Section 5 (Analytical Calibration, Midrange Cost Dominance, and Benchmark Instantiation)**: Semicircle-weighted $L^2(0, 1)$ calibration of $c_1, c_2, c_4$ against $c_3$, strict midrange inequalities $c_i(u) < c_4(u)$ for $i \in \{1, 2, 3\}$ on $[0.2, 0.8]$, and non-vacuous instantiation of Theorem 3.1 on the Section 5 COVID-19 parameters ($N = 10^7$, $\mathcal{I}(0) = 200$, $\mathcal{R}(0) = 0$, $T = 120$, $\beta = 0.3$, $\gamma = 0.1$, $\mathfrak{R}_0 = 3$).
- **Statement discrepancies resolved**: Two minor statement discrepancies in `control_revised.tex` are documented with Lean 4 counterexamples and amended statements in `## Formalization Notes`.
- **Non-theorem empirical elements**: Numerical tables and plots generated by Python/PyTorch 4th-order Runge–Kutta / Adam training runs in Section 5 (Tables 1–4 and Figures 1–5) are empirical simulation outputs rather than mathematical theorems; their underlying analytical cost formulas, midrange cost ordering, and epidemiological parameter regime are formalized.

## Module Map

- [Papers/arxiv_2311_05738/](Papers/arxiv_2311_05738/): Root umbrella importing all formalization modules.
- [Papers/arxiv_2311_05738/SIRModel.lean](Papers/arxiv_2311_05738/SIRModel.lean): Controlled SIR dynamics, probability-simplex invariance (Lemma 2.1), global Carathéodory and classical well-posedness, reproduction containment, objective identities, and quadratic-cost super-unit counterexample.
- [Papers/arxiv_2311_05738/BarrierCost.lean](Papers/arxiv_2311_05738/BarrierCost.lean): Barrier cost predicates (`IsBarrierCost`, `IsNonnegMarginalBarrierCost`), sign-consistency refutation at $u = 0$, inverse marginal cost operator `invMarginalCost`, penalized convex minimization, concrete costs $c_1, c_2, c_3, c_4$, weighted $L^2$ calibration, and midrange dominance inequalities.
- [Papers/arxiv_2311_05738/OptimalControl.lean](Papers/arxiv_2311_05738/OptimalControl.lean): Cumulative-incidence optimality predicates, backward costate system, switching-signal cancellation identity, and localized tent-variation sensitivity.
- [Papers/arxiv_2311_05738/OptimalControlExistence.lean](Papers/arxiv_2311_05738/OptimalControlExistence.lean): KKT conditions `(C1)–(C4)`, Theorem 3.1 (terminal decline in classical, nonnegative-marginal, strict positive-state, degenerate, and $L^1$-upgrade forms), global optimal control existence, and COVID-19 benchmark instantiation.
- [Papers/arxiv_2311_05738/PrevalenceControl.lean](Papers/arxiv_2311_05738/PrevalenceControl.lean): Remark 3.2 prevalence functional $\tilde{J}$, backward costate system, control-independent switching derivative, and tent-variation convergence.
- [Papers/arxiv_2311_05738/PrevalenceControlExistence.lean](Papers/arxiv_2311_05738/PrevalenceControlExistence.lean): Prevalence KKT characterization, global optimal prevalence control existence, and Remark 3.2 terminal decline on $[\tilde{\tau}, T]$.
- [Papers/arxiv_2311_05738/NeuralODENetwork.lean](Papers/arxiv_2311_05738/NeuralODENetwork.lean): Four-hidden-layer width-$10$ $\tanh$ network ($m = 471$), open admissible parameter domain, forward SIR trajectory, and reduced loss functional $\ell(\theta)$.
- [Papers/arxiv_2311_05738/NeuralODEControl.lean](Papers/arxiv_2311_05738/NeuralODEControl.lean): Repaired Bolza Neural ODE augmented adjoint proving $\nabla_\theta \ell(\theta) = \mathbf{a}(0)$, Algorithm 1 gradient descent step and local decrease, and formal counterexample to the literal adjoint in Eq. (4.2).

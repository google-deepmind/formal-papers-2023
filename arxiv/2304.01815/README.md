# Consolidated Control Barrier Functions (`arXiv:2304.01815v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mitchell Black and Dimitra Panagou, *"Consolidated Control Barrier Functions: Synthesis and Online Verification via Adaptation under Input Constraints"* (`arXiv:2304.01815v1`, April 2023).

## Scope & Verification

All definitions, lemmas, theorems, counterexamples, and non-vacuity witnesses are formalized inside `namespace Papers.arxiv_2304_01815` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

- **Compiled mathematical content covered**:
  - **Section 2.1 (Predictor-Corrector Interior Point Method)**: Assumption 1 (`SatisfiesBarrierStrongConvex`), amended Lemma 1 (`strictFeasible_of_predictorCorrector`, `feasible_optimization_solution`), and a counterexample showing that Assumption 1 alone on a non-convex feasible set does not ensure convergence to the global minimizer (`counterexample_lemma1_nonconvex`; see `## Formalization Notes`).
  - **Section 2.2 (Constrained Control Design)**: Definition 1 (`IsTimeVaryingCBF` on nonempty compact input sets with $C^2$ barrier functions), extended class-$\mathcal{K}$ comparison lemma (`nonneg_of_hasDerivWithinAt_ge_neg_extendedClassK`), Theorem 1 (`cbf_invariance`, `cbf_invariance_of_isTimeVaryingCBF`), and symmetric input-box supremum characterizations (`sSup_inner_inputBox_eq`, `sSup_affine_inputBox_eq`, `cbfControlSet_nonempty_iff_sup_ge`, `cbfControlSet_nonempty_of_strict_delta`).
  - **Section 2.3 & Section 3.1 (Problems 1–2 & Consolidated CBFs)**: Class-$\mathcal{LL}$ kernels (`IsClassLL`, `isClassLL_exp`, `isClassLL_reciprocal`), consolidated CBF `consolidatedCBF` solving Problem 1 (`ccbfSafeSet_subset_completeConstraintSet`, `ccbfSafeSet_pos_of_one_lt`), weight monotonicity (`consolidatedCBF_mono_weight`, `consolidatedCBF_strict_mono_weight`, `ccbfSafeSet_mono_weights`), and the control-affine C-CBF derivative expansion (`ccbfDeriv_consolidatedCBF_eq`).
  - **Section 3.2 (Online Parameter Adaptation)**: Control-affine weight adaptation law (`adaptationMu`, `adaptationNu`, `adaptationLaw`) and its predictor-corrector reformulation (`adaptationLaw_eq_predictorCorrectorRhs`), amended Assumption 2 (`SatisfiesFilterError` on nonempty compact input sets) solving Problem 2 via amended Theorem 2 (`safe_adaptation`), and a counterexample to the literal sign convention in Assumption 2 (`counterexample_assumption2_literal`; see `## Formalization Notes`). In keeping with Remark 1 (`root.tex:574-576`), `safe_adaptation` imposes no relative-degree assumption on the constituent constraints, illustrated concretely on a mixed-relative-degree 2D system in `witness_safe_adaptation_and_control`.
  - **Section 4.1 (C-CBF-QP Control Synthesis)**: C-CBF-QP constraint equivalence (`ccbfControlSet_eq_qpConstraint`), convexity and closedness of the C-CBF control set (`ccbfControlSet_convex`, `ccbfControlSet_isClosed`), existence and uniqueness of the optimal control (`existsUnique_ccbfQP_opt`), amended Theorem 3 (`safe_control`), and a counterexample to the literal lower-bound sign in eqs. (39)–(40) (`counterexample_qp_input_constraint_literal`; see `## Formalization Notes`).
  - **Section 4.2 (Discussion) & Section 5 (Numerical Case Studies)**: Section 4.2 outlines prospective future work on a continuous-time interior-point control ODE without stating formal theorems; Section 5 presents numerical simulations of a 1D nonlinear oscillator and a mobile-robot reach-avoid benchmark. The analytical equilibrium, control-singularity, and infinite potential-well escape properties of the Section 5.1 1D nonlinear system are proved in `witness_1d_potential_well`; numerical simulation plots are not theorems and are not formalized.

Three local discrepancies in the source preprint (convexity hypothesis in Lemma 1, sign order in Assumption 2, and lower-bound sign/indexing in the C-CBF-QP input constraints) are documented with formal counterexamples and repairs in [Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2304_01815/`](Papers/arxiv_2304_01815/): umbrella module re-exporting all five submodules.
- [`Papers/arxiv_2304_01815/Defs.lean`](Papers/arxiv_2304_01815/Defs.lean): matrix-vector operations, coercivity (`IsMatrixLowerBound`), gradient/Hessian operators, log-barrier optimization objects, time-varying CBF definitions, class-$\mathcal{LL}$ kernels, consolidated CBFs, weight adaptation law, filter-error predicates, and C-CBF-QP definitions.
- [`Papers/arxiv_2304_01815/InteriorPoint.lean`](Papers/arxiv_2304_01815/InteriorPoint.lean): coercivity invertibility, coercive gradient-flow decay, strong-convexity error bounds, amended Lemma 1 (`feasible_optimization_solution`), and Note 1 counterexample (`counterexample_lemma1_nonconvex`).
- [`Papers/arxiv_2304_01815/ControlBarrier.lean`](Papers/arxiv_2304_01815/ControlBarrier.lean): extended class-$\mathcal{K}$ comparison lemma, Theorem 1 (`cbf_invariance`, `cbf_invariance_of_isTimeVaryingCBF`), input-box supremum identities, Problem 1 consolidated CBF containment and weight monotonicity, and C-CBF derivative expansion.
- [`Papers/arxiv_2304_01815/AdaptationControl.lean`](Papers/arxiv_2304_01815/AdaptationControl.lean): predictor-corrector reformulation of weight adaptation, amended Theorem 2 (`safe_adaptation`), Note 2 counterexample (`counterexample_assumption2_literal`), C-CBF-QP existence and uniqueness (`existsUnique_ccbfQP_opt`), Note 3 counterexample (`counterexample_qp_input_constraint_literal`), and amended Theorem 3 (`safe_control`).
- [`Papers/arxiv_2304_01815/Witnesses.lean`](Papers/arxiv_2304_01815/Witnesses.lean): joint non-vacuity witnesses (`witness_lemma1`, `witness_theorem1`, `witness_safe_adaptation_and_control`) and Section 5.1 potential-well analysis (`witness_1d_potential_well`).

## Formalization Notes

This section records three local mathematical discrepancies identified in the compiled LaTeX source (`root.tex`) of Mitchell Black and Dimitra Panagou, *"Consolidated Control Barrier Functions: Synthesis and Online Verification via Adaptation under Input Constraints"* (`arXiv:2304.01815v1`, April 2023), together with formal counterexamples and amended statements proved under standard Lean axioms.

---

### 1. Non-Convex Feasible Domain in Lemma 1 (`root.tex:166, 173–197`)

- **Location**: Section 2.1, Assumption 1 (`root.tex:173–181`) and Lemma 1 (`root.tex:184–197`).
- **Note**: Section 2.1 allows the inequality constraints $c_i(t, \mathbf{y}) \leq 0$ to be non-convex (`root.tex:166`), and Assumption 1 requires only the pointwise Hessian lower bound $\nabla_{\mathbf{yy}}\Psi(t,\mathbf{y}) \succeq a\mathbf{I}$ on $\mathrm{Int}(\mathcal{Y}(t))$. When the strict feasible region $\mathcal{Y}^\circ(t)$ is disconnected (non-convex), a pointwise Hessian lower bound does not imply global strong convexity of $\Psi(t, \cdot)$ on $\mathcal{Y}^\circ(t)$ or uniqueness of stationary points, so the predictor-corrector trajectory $\mathbf{z}(t)$ can sit at a spurious stationary point in another connected component and fail to converge exponentially to the global minimizer $\hat{\mathbf{y}}^*(t)$.
- **Formal Counterexample**: `Papers.arxiv_2304_01815.counterexample_lemma1_nonconvex` (`Papers/arxiv_2304_01815/InteriorPoint.lean`). With $p = 1$, $q = 1$, $J(t, y) = (y + \tfrac{1}{2})^2$, $c_1(t, y) = 1 - y^2$, $s = 1$, $a = 2$, and $\mathbf{P} = \mathbf{I}$, both `SatisfiesBarrierStrongConvex J c 1 2` and `IsMatrixLowerBound P 1` hold on $\{y \in \mathbb{R} : y^2 > 1\}$, the global minimizer $\hat{y}^* < -1$ lies in $(-\infty, -1)$, and a stationary point $z_0 > 1$ yields the constant predictor-corrector solution $z(t) \equiv z_0$ satisfying $\|z(t) - \hat{y}^*\| > 2$ for all $t \geq 0$, ruling out any bound $C e^{-t}$.
- **Formalization**: Require strong convexity of $\Psi(t, \cdot)$ on the strict feasible set (`StrongConvexOn (strictFeasibleSet c t) a (logBarrierObj J c s t)`), which in particular entails convexity of the strict feasible domain (matching the convex setting of the cited reference Fazlyab et al. 2018, Lemma 2). Under this hypothesis, `Papers.arxiv_2304_01815.strictFeasible_of_predictorCorrector` and `Papers.arxiv_2304_01815.feasible_optimization_solution` establish strict forward feasibility and the exponential bound $\|\mathbf{z}(t) - \hat{\mathbf{y}}^*(t)\| \leq \frac{1}{a}\|\nabla_{\mathbf{z}}\Psi(0, \mathbf{z}(0))\| e^{-bt}$ for all $t \geq 0$.

---

### 2. Reversed Difference Order in Assumption 2 (`root.tex:487–498, 535–570`)

- **Location**: Section 3.2, Assumption 2 (eqs. (30)–(31), `root.tex:487–498`) and its application in Theorem 2 (`root.tex:535–570`).
- **Note**: Equations (30)–(31) state lower bounds on the *filtered minus true* quantities,
  $$\frac{\partial H}{\partial \mathbf{w}}\big(\boldsymbol{\mu}^f(t) - \boldsymbol{\mu}(t)\big) \geq -\eta_\mu, \qquad S^f(t) - S(t) \geq -\eta_\nu,$$
  where $S^f(t) = \sup_{\mathbf{u} \in \mathcal{U}} (\frac{\partial H}{\partial \mathbf{x}} g + \frac{\partial H}{\partial \mathbf{w}} \boldsymbol{\nu}^f)\mathbf{u}$ and $S(t) = \sup_{\mathbf{u} \in \mathcal{U}} (\frac{\partial H}{\partial \mathbf{x}} g + \frac{\partial H}{\partial \mathbf{w}} \boldsymbol{\nu})\mathbf{u}$. In the proof of Theorem 2 (`root.tex:558–568`), passing from the filtered constraint $b_{2c+1} \leq 0$ to the true C-CBF condition requires the opposite direction, i.e., lower bounds on the *true minus filtered* quantities so that $\frac{\partial H}{\partial \mathbf{w}}\boldsymbol{\mu} \geq \frac{\partial H}{\partial \mathbf{w}}\boldsymbol{\mu}^f - \eta_\mu$ and $S(t) \geq S^f(t) - \eta_\nu$. Under the literal order, an over-optimistic filtered signal $\boldsymbol{\mu}^f$ can make $b_{2c+1} < 0$ while the true C-CBF control set is empty.
- **Formal Counterexample**: `Papers.arxiv_2304_01815.counterexample_assumption2_literal` (`Papers/arxiv_2304_01815/AdaptationControl.lean`). On a 1D system ($n = m = c = 1$) with $\phi(r, s) = e^{-rs}$, $h_1(t, x) = x$, $f(x) = -100$, $g(x) = 1$, $\mathcal{U} = [-1, 1]$, $\alpha = \mathrm{id}$, $\mu^f \equiv 1000$, $\nu^f \equiv 0$, $\eta_\mu = \eta_\nu = 1$, $J(t, w, x) = \tfrac{1}{2}(w - 1)^2$, and sufficiently large $s > 0$, the state $x_0 = 1$ is safe, the weight $w_0 = 1$ is strictly feasible ($b_j < 0$ for all $j$), the barrier Hessian satisfies $\nabla_{ww}\Phi \succeq \tfrac{1}{2}\mathbf{I}$, and `SatisfiesFilterErrorLiteral` holds with the actual adaptation law $(\mu, \nu)$, yet $\sup_{u \in \mathcal{U}} \dot{H} < -\alpha(H)$ and the C-CBF control set is empty.
- **Formalization**: Reverse the subtraction order in Assumption 2 (`SatisfiesFilterError` in `Papers/arxiv_2304_01815/Defs.lean`), requiring $\frac{\partial H}{\partial \mathbf{w}}(\boldsymbol{\mu}(t) - \boldsymbol{\mu}^f(t)) \geq -\eta_\mu$ and $S(t) - S^f(t) \geq -\eta_\nu$ for all $t \geq 0$. Under `SatisfiesFilterError` (and the convex barrier domain of Note 1), `Papers.arxiv_2304_01815.safe_adaptation` and `Papers.arxiv_2304_01815.safe_control` establish Theorems 2 and 3.

---

### 3. Sign and Indexing in the C-CBF-QP Input Constraints (`root.tex:634–635`)

- **Location**: Section 4.1, eqs. (39)–(40) (`root.tex:634–635`).
- **Note**: To encode the symmetric box $\mathcal{U} = \{\mathbf{u} \in \mathbb{R}^m : -\bar{u}_k \leq u_k \leq \bar{u}_k\}$ (eq. (5), `root.tex:233`) via inequalities $d_k \leq 0$, eq. (39) writes $d_k = \bar{u}_k - u_k$ for $k \in \{1, \dots, m\}$, which imposes $u_k \geq \bar{u}_k$ rather than $u_k \geq -\bar{u}_k$ (and eq. (40) writes $u_k - \bar{u}_k$ with index $k \in \{m+1, \dots, 2m\}$ instead of $k - m$). Combined with $u_i - \bar{u}_i \leq 0$, the literal lower and upper constraints collapse the admissible input box to the single vertex $\mathbf{u} = \mathbf{u}_{\max}$, excluding $\mathbf{u} = \mathbf{0}$ and rendering feasible C-CBF-QPs infeasible.
- **Formal Counterexample**: `Papers.arxiv_2304_01815.counterexample_qp_input_constraint_literal` (`Papers/arxiv_2304_01815/AdaptationControl.lean`). For $m = 1$ with $\bar{u}_1 = 1$, `qpInputConstraintLiteral` rejects $0 \in [-1, 1]$, restricts the feasible inputs to the singleton $\{1\}$, and makes a feasible C-CBF-QP (where $u = -1$ satisfies the C-CBF constraint) infeasible.
- **Formalization**: Use $d_k(\mathbf{u}) = -\bar{u}_k - u_k$ for $k \in [m]$ and $d_{k+m}(\mathbf{u}) = u_k - \bar{u}_k$ for $k \in [m]$ (`qpConstraint` in `Papers/arxiv_2304_01815/Defs.lean`), which is proved equivalent to $\mathcal{U}_H(t, \alpha)$ in `Papers.arxiv_2304_01815.ccbfControlSet_eq_qpConstraint`.

## Source & Attribution

- **Title**: *Consolidated Control Barrier Functions: Synthesis and Online Verification via Adaptation under Input Constraints*
- **Author(s)**: Mitchell Black, Dimitra Panagou
- **Copyright**: Copyright © 2023 Mitchell Black, Dimitra Panagou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01815v1 (`arXiv:2304.01815v1`, April 2023); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

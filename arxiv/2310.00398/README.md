# Optimal Impact Angle Guidance via First-Order Optimization under Nonconvex Constraints

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gyubin Park, Jiwoo Choi, Da Hoon Jeong, and Jong-Han Kim, *"Optimal Impact Angle Guidance via First-Order Optimization under Nonconvex Constraints"* (`arXiv:2310.00398`, submitted `2023-09-30`, compiled TeX source `large-divert.tex`).

## Formalization Notes

The following mathematical discrepancies appear in the compiled LaTeX source `large-divert.tex` (`arXiv:2310.00398`, submitted `2023-09-30`):

1. **Vertical-impact tangent singularity in `\eqref{eq2a}` and `\eqref{eq3a}` (Section 2.1, lines 114, 120, and 152)**
   - **Note**: Equations `\eqref{eq2a}` and `\eqref{eq3a}` write the terminal impact-angle constraint as $v_{y,N} / v_{x,N} = \tan \theta_f$, which is undefined at $\theta_f = \pi / 2$ (the desired impact angle used in Section 4.2, line 697) and whenever $v_{x,N} = 0$.
   - **Formalization & repair**: `OptimalGuidance.terminalLinOp` and `OptimalGuidance.terminalConst` (`GuidanceProblem.lean`) formulate the constraint via the cleared-denominator linear equation $\sin \theta_f \cdot v_{x,N} - \cos \theta_f \cdot v_{y,N} = 0$, which is well-defined for all $\theta_f \in (0, \pi)$ and agrees with $v_{y,N} / v_{x,N} = \tan \theta_f$ whenever $\cos \theta_f \neq 0$ and $v_{x,N} \neq 0$ (`OptimalGuidance.terminalLinOp_sub_terminalConst_eq_zero_iff_tan`).

2. **Nonstrict terminal vertical-velocity bound $0 \le v_{y,N}$ in `\eqref{eq2c}` and `\eqref{eq3b}` (Section 2.1, lines 122 and 153)**
   - **Note**: Equations `\eqref{eq2c}` and `\eqref{eq3b}` impose $0 \le v_{y,N}$ rather than $0 < v_{y,N}$. Whenever $v_N = 0$ is reachable, $v_N = 0$ satisfies $A u - b = 0$ and $0 \le v_{y,N}$, whereas the heading angle $\angle v_N = \theta_f$ in `\eqref{eq1e}` is undefined at $v_N = 0$.
   - **Counterexample and formalization**: `OptimalGuidance.exists_isFeasibleEq2Weak_not_isFeasibleEq1` (`GuidanceProblem.lean`) exhibits an explicit trajectory satisfying `IsFeasibleEq2Weak` (`0 ≤ v_{y,N}`) that violates `IsFeasibleEq1` (`\angle v_N = \theta_f`). Replacing $0 \le v_{y,N}$ with $0 < v_{y,N}$ (`OptimalGuidance.IsFeasibleEq2`) restores exact equivalence with `\eqref{eq1}` for all $\theta_f \in (0, \pi)$ (`OptimalGuidance.isFeasibleEq1_iff_isFeasibleEq2`).

3. **Zero-denominator singularity $\gamma = 0$ in `\eqref{eq23}`–`\eqref{eq25}` (Section 3, lines 573–621)**
   - **Note**: Under the paper's stated hypotheses $\pi > \phi > \theta > 0$ and $\phi - \theta \le \pi / 2$ (with $\theta = \pi / 2$), the coefficient $\gamma = \|\alpha_t\|^2 + \|\beta_t\|^2 \cos(2(\phi - \theta))$ in `\eqref{eq23}` can equal $0$, making the ratio $\delta / \gamma$ in $\Omega = \tan^{-1}(\delta / \gamma)$ undefined.
   - **Counterexample and formalization**: `OptimalGuidance.exists_projAngleGamma_eq_zero` (`ConeProjection3D.lean`) constructs explicit positive norms $\|\alpha_t\| = 1$, $\|\beta_t\| = \sqrt{2}$, and $\eta = \phi - \theta = \pi / 3 \in (0, \pi / 2)$ with $\gamma = 0$. Defining $\psi^* = \mathrm{arg}(\gamma + i \delta) / 2$ via `Complex.arg` (`OptimalGuidance.projAngleStar` in `AngleProjection.lean`) avoids division by $\gamma$ and gives $\psi^* = \pi / 4 \in (0, \eta)$ when $\gamma = 0 < \delta$.

4. **Principal-branch $\arctan(\delta / \gamma) / 2$ yields $\psi < 0$ and maximizes $g(\psi)$ when $\gamma < 0 < \delta$ (Section 3, lines 569–622)**
   - **Note**: When $\pi > \phi > \theta > 0$ and $\phi - \theta \in (\pi / 4, \pi / 2)$ (e.g., $\theta = \pi / 2$ and $\phi \in (3\pi / 4, \pi)$) with $\|\beta_t\|$ sufficiently large, $\gamma < 0$ while $\delta > 0$. The principal-branch inverse tangent $\Omega = \arctan(\delta / \gamma) \in (-\pi / 2, 0)$ then gives $\psi = \Omega / 2 < 0 \notin [0, \phi - \theta]$, which attains the global *maximum* of $g(\psi)$ rather than the minimum claimed in `\eqref{eq25}`.
   - **Counterexample and formalization**: `OptimalGuidance.exists_arctan_neg_and_maximizes_of_gamma_neg` (`ConeProjection3D.lean`) verifies that for $\alpha_t = (1, 0)$, $\beta_t = (-\sqrt{3}, 1)$, and $\theta = \pi / 2$, one has $\phi = 5\pi / 6$, $\eta = \phi - \theta = \pi / 3 \in (0, \pi / 2)$, $\gamma = -1 < 0$, $\delta = 2\sqrt{3} > 0$, $\psi_{\mathrm{prin}} = \arctan(\delta / \gamma) / 2 < 0$, and $g(\psi^*) = (5 - \sqrt{13}) / 2 < (5 + \sqrt{13}) / 2 = g(\psi_{\mathrm{prin}})$. Using the quadrant-aware angle `Complex.arg ⟨γ, δ⟩ / 2` (`OptimalGuidance.projAngleStar`, `OptimalGuidance.projAngleStar_mem_Icc`, `OptimalGuidance.projAngleObj_projAngleStar_le`) locates the unique minimizer in $[0, \eta]$ for all $(\gamma, \delta)$.

5. **Sign convention mismatch $\phi - \theta$ vs $\theta - \phi$ for $\mathcal{C}_{\mathrm{wide}}$ between `\eqref{eq22b}`–`\eqref{eq23}` and `\eqref{eq28}` (Section 3, lines 561, 580, 587, and 663–664)**
   - **Note**: For $0 < \phi < \theta$ (projection onto $\mathcal{C}_{\mathrm{wide}}$), equation `\eqref{eq28}` (`d_wide`) parameterizes outward rotation by a nonnegative angle $\psi \in [0, \theta - \phi]$ with residual angle $\theta - \phi - \psi$, corresponding to minimizing $\|\alpha_t\|^2 \sin^2 \psi + \|\beta_t\|^2 \sin^2(\theta - \phi - \psi)$ ($\eta = \theta - \phi > 0$). By contrast, `\eqref{eq22b}` and `\eqref{eq23}` write $\phi - \theta - \psi$ and $2(\phi - \theta)$, whose minimizer has opposite sign $-\psi$ and yields a suboptimal projection if substituted directly into `\eqref{eq28}`.
   - **Counterexample and formalization**: `OptimalGuidance.exists_wide_eq22b_ne_eq28` (`ConeProjection3D.lean`) demonstrates on $\alpha_t = (1, 0)$, $\beta_t = (1, 1)$, $\theta = \pi / 2$ ($\phi = \pi / 4$) that substituting the minimizer for $\eta = \phi - \theta = -\pi / 4$ into `\eqref{eq28}` strictly increases the squared distance compared with $\eta = \theta - \phi = \pi / 4$ (`OptimalGuidance.coneProjPairWide_dist_sq`, `OptimalGuidance.projOrthoPair_eq_coneProjPairWide`).

## Source & Attribution

- **Title**: *Optimal Impact Angle Guidance via First-Order Optimization under Nonconvex Constraints*
- **Author(s)**: Gyubin Park, Jiwoo Choi, Da Hoon Jeong, Jong-Han Kim
- **Copyright**: Copyright © 2023 Gyubin Park, Jiwoo Choi, Da Hoon Jeong, Jong-Han Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00398 (`arXiv:2310.00398v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations live inside `namespace Papers.arxiv_2310_00398.OptimalGuidance` under [`Papers/arxiv_2310_00398/`](Papers/arxiv_2310_00398/):

- [`Papers/arxiv_2310_00398/GuidanceProblem.lean`](Papers/arxiv_2310_00398/GuidanceProblem.lean) — Section 2.1 (`\eqref{eq1}`–`\eqref{eq3}`) and operator splittings (`\eqref{eq7a}`–`\eqref{eq7c}`): stacked control spaces and quadratic control energy, planar heading angles, discrete-time engagement kinematics via `Dynamics.stateRollout`, closed-form affine rollout operators (`terminalLinOp`, `terminalVelYLinOp`, `losStackLinOp`), feasibility equivalences, and non-vacuity witnesses.
- [`Papers/arxiv_2310_00398/AdmmFormulation.lean`](Papers/arxiv_2310_00398/AdmmFormulation.lean) — Section 2.2 (`\eqref{eq4}`–`\eqref{eq17}`, `\eqref{eq30}`) and Section 4.1 (`\eqref{eq29}`): extended-real indicator splitting, convexity/nonconvexity of the split constraint sets, stacked ADMM augmented Lagrangian, positive-definite normal equations and closed-form `u`-, `z₁`-, and `z₂`-subproblem minimizers, primal/dual residual KKT stationarity, classical optimal guidance law (`classicalOGL`) saturation bounds, and joint ADMM non-vacuity.
- [`Papers/arxiv_2310_00398/AngleProjection.lean`](Papers/arxiv_2310_00398/AngleProjection.lean) — Section 3 (`\eqref{eq18}`–`\eqref{eq28}`): state-dependent angular cones (`angleConeEq`, `angleConeNarr`, `angleConeWide`), trigonometric squared-distance objective `g(ψ)`, exact derivative and amplitude-phase identities `\eqref{eq24}`, quadrant-aware global minimizer `projAngleStar`, Gram linear system `\eqref{eq26}` with right-hand sides `\eqref{eq27}`–`\eqref{eq28}`, and closed-form orthogonal pair projection `projOrthoPair` for `θ = π / 2` in arbitrary real inner product spaces.
- [`Papers/arxiv_2310_00398/ConeProjection3D.lean`](Papers/arxiv_2310_00398/ConeProjection3D.lean) — Section 3 global optimality (`\eqref{eq20}`, `\eqref{eq22a}`), stagewise `z₃`-projection (`\eqref{eq14}`), full five-block ADMM iteration (`\eqref{eq11}`–`\eqref{eq15}`), three-dimensional cross-product plane extension (`\alpha_t \times \beta_t`, `large-divert.tex:669`), and constructive counterexamples for the Section 3 statement discrepancies documented in `## Formalization Notes`.

## Scope & Verification

Every mathematical definition, derivation, closed-form subproblem solution, global optimality theorem, KKT fixed-point characterization, three-dimensional plane extension, and classical optimal guidance law comparison (`\eqref{eq1}`–`\eqref{eq30}`) in `large-divert.tex` is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Figures 4–10 in Section 4.2 present numerical simulation trajectories; the large-divert feasibility and classical OGL saturation phenomena illustrated there are verified constructively on an exact `N = 2`, `θ_f = π / 2` head-on engagement (`OptimalGuidance.witness_largeDivert_headOn_feasible`, `OptimalGuidance.witness_admm_largeDivert_headOn`, and `OptimalGuidance.uUb_lt_abs_classicalOGL_of_large_divert`).

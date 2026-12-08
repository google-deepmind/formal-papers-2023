# Instabilities of Explicit Finite Difference Schemes with Ghost Points on the Diffusion Equation

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Fabien Le Floc'h, *"Instabilities of explicit finite difference schemes
with ghost points on the diffusion equation"*, `arXiv:2308.04629v2` (2023), verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record discrepancies between literally printed expressions in the compiled LaTeX
source (`explicit_ghost.tex`) of Fabien Le Floc'h, *"Instabilities
of explicit finite difference schemes with ghost points on the diffusion equation"*,
`arXiv:2308.04629v2` (2023), and the mathematical statements satisfied by the numerical scheme. All
counterexamples below compile in Lean 4 under standard Lean axioms.

### 1. Missing spot factor $S$ in the drift term of Equation (1)

- **Compiled location**: Section 1, Equation (1) (`explicit_ghost.tex`, line 71).
- **Printed statement**: The Black–Scholes PDE is printed as
  $$\frac{\partial V}{\partial t} + \frac{1}{2}\sigma^2(t) S^2 \frac{\partial^2 V}{\partial S^2}
    + (r(t) - q(t))\frac{\partial V}{\partial S} - r(t) V = 0,$$
  omitting the spot multiplier $S$ in the first-order drift term $(r(t) - q(t)) S \frac{\partial V}{\partial S}$
  (which is subsequently used throughout Section 2 in Equations (2)–(3) and in the $S_0 = 0$
  boundary equation on lines 87–101).
- **Counterexample and resolution**: In `Papers.arxiv_2308_04629.BlackScholesModel`, for
  constant parameters $(r, q, \sigma)$, the prepaid-forward asset profile
  $V(S, t) = S e^{-q(T - t)}$ (`prepaidForwardPrice`) solves the standard Black–Scholes PDE
  identically (`blackScholesPDEOp_prepaidForward`), whereas the literally printed Equation (1)
  operator (`printedEq1PDEOp`) has residual $-(r - q)(S - 1) e^{-q(T - t)}$
  (`printedEq1PDEOp_prepaidForward_eq`), which is non-zero whenever $r \ne q$ and $S \ne 1$
  (`printedEq1PDEOp_prepaidForward_ne_zero`). At $r = 1/20$, $q = 0$, $\sigma = 1/5$, $T = 1$,
  $S = 100$, and $t = 0$, `printedEq1PDEOp` evaluates to $-99/20 \ne 0$
  (`printedEq1PDEOp_prepaidForward_counterexample`). Restoring the spot factor $S$ in
  `blackScholesPDEOp` aligns Equation (1) with Section 2 and with the analytical one-touch option
  price (`blackScholesPDEOp_oneTouchPrice`).

### 2. Entry $\tilde{A}_{u, u} = 1$ in the definition of $\tilde{A}$

- **Compiled location**: Section 2, definition of $\tilde{A}$ (`explicit_ghost.tex`, lines 116–117).
- **Printed statement**: Line 116 specifies $\tilde{A}_{u, u} = 1$ and
  $\tilde{A}_{u, u-1} = \tilde{A}_{u, u+1} = 0$, immediately followed on line 117 by the stability
  requirement $\lVert I + \tilde{A}\rVert_\infty \le 1$.
- **Counterexample and resolution**: In `Papers.arxiv_2308_04629.GhostPointStability`, setting
  $\tilde{A}_{u, u} = 1$ (`ghostModifiedMatrixPrintedRowU`) makes the $(u, u)$ entry of
  $I + \tilde{A}$ equal to $1 + 1 = 2$, so $2 \le \lVert I + \tilde{A}\rVert_\infty$ and
  $\lVert I + \tilde{A}\rVert_\infty \le 1$ cannot hold for any choice of parameters
  (`two_le_linfty_opNorm_one_add_printedRowU`). Because $V_i^{k + 1} = 1$ is held constant for
  $i \ge u$ (`explicit_ghost.tex`, line 105), the increment matrix $\tilde{A}$ vanishes on frozen
  rows $i \ge u$ (`ghostModifiedMatrix`), giving $(I + \tilde{A})_{i, j} = \delta_{i, j}$ for
  $i \ge u$ and yielding the stated $\ell^\infty$-norm stability characterization
  (`one_add_ghostModifiedMatrix_linfty_opNorm_le_one_iff`).

### 3. Omission of the $1 + A_{i, i} < 0$ branch for $r_k > 0$ in interior stability

- **Compiled location**: Section 2, Equations `\label{eqn:explicit_step_stab_condition2}` and
  `\label{eqn:explicit_step_stab_condition}` (`explicit_ghost.tex`, lines 121–125).
- **Printed statement**: Under non-negative off-diagonal entries and $r_k \ge 0$, lines 123–125
  state that the two-branch interior row bound `\label{eqn:explicit_step_stab_condition2}` reduces
  to $\delta t \left(r_k + \frac{\sigma_k^2 S_i^2}{\delta S^2}\right) \le 1$.
- **Counterexample and resolution**: In `Papers.arxiv_2308_04629.GhostPointStability`, Equation
  `\label{eqn:explicit_step_stab_condition}` is sufficient (`interiorRowL1_le_one_of_eq7`) and
  exact when $r_k = 0$ (`interiorRowL1_zero_rate_le_one_iff`), whereas for general $r_k \ge 0$ the
  exact equivalence for `\label{eqn:explicit_step_stab_condition2}` is
  $\delta t \left(r_k + \frac{2 \sigma_k^2 S_i^2}{\delta S^2}\right) \le 2$
  (`interiorRowL1_le_one_iff`), which retains the $1 + A_{i, i} < 0$ branch. On the 5-node
  uniform grid $M = 4$, $u = 3$, $\delta S = 1$, $L^+ = 29/10 \in (S_2, S_3]$, $\sigma = 1$,
  $r = q = 9 > 0$, and $\delta t = 1/8 > 0$, every standing assumption of Section 2 holds and
  $\lVert I + \tilde{A}\rVert_\infty \le 1$, yet at interior node $i = 1$ ($S_1 = 1 \le S_{u - 2}$)
  the row $\ell^1$ sum is $3/8 \le 1$ while $\delta t (r + \sigma^2 S_1^2 / \delta S^2) = 5/4 > 1$
  (`exists_interiorRowL1_le_one_not_eq7`).

## Source & Attribution

- **Title**: *Instabilities of explicit finite difference schemes with ghost points on the diffusion equation*
- **Author(s)**: Fabien Le Floc'h
- **Copyright**: Copyright © 2023 Fabien Le Floc'h
- **Source**: https://arxiv.org/abs/2308.04629 (`arXiv:2308.04629v2`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Map

The umbrella module `Papers.arxiv_2308_04629` (`Papers/arxiv_2308_04629/`) exports four modules
covering Sections 1–3 of `explicit_ghost.tex`:

- **`Papers.arxiv_2308_04629.BlackScholesModel`** (`Papers/arxiv_2308_04629/BlackScholesModel.lean`):
  - Time-dependent dividend-paying Black–Scholes PDE operator (`blackScholesPDEOp`), its zero-spot
    reduction (`blackScholesPDEOp_zero_spot`), and comparison with the literally printed Equation (1)
    operator (`printedEq1PDEOp`, `printedEq1PDEOp_prepaidForward_counterexample`).
  - Closed-form Reiner–Rubinstein / Shreve one-touch option valuation (`oneTouchPayoff`,
    `oneTouchSubBarrierPrice`, `oneTouchPrice`), zero-rates reduction in terms of
    `TauCeti.BlackScholes.dMinus` and `TauCeti.BlackScholes.dPlus`
    (`oneTouchSubBarrierPrice_zero_rates`), PDE satisfaction (`blackScholesPDEOp_oneTouchPrice`),
    Dirichlet barrier value (`oneTouchPrice_barrier`), and terminal payoff limit
    (`tendsto_oneTouchPrice_maturity_left`).
  - Wilmott's uniform grid setup (`wilmottSmax`, `uniformGridStep`, `uniformGridNode`,
    `barrierGridIndex`), explicit Euler tridiagonal stencils (`explicitSubDiag`, `explicitDiag`,
    `explicitSuperDiag`, `explicitEulerEq2_iff_tridiagEq3`), second-order spatial consistency
    (`tendsto_explicitSpatialDiffOp`), linear $S_0 = 0$ boundary condition (`zeroSpotBoundaryEq_iff`),
    and the Péclet off-diagonal non-negativity criterion (`explicitOffDiag_nonneg_iff`).
- **`Papers.arxiv_2308_04629.GhostPointStability`** (`Papers/arxiv_2308_04629/GhostPointStability.lean`):
  - Linear ghost-point boundary interpolation (`ghostPointValue`, `ghostLinearInterp_at_barrier`,
    Equation `\label{eqn:ghost}`) and algebraic bypass elimination at node $u - 1$
    (`bypassedSubBarrierStep`, `explicitTridiagStep_ghost_eq_bypassedSubBarrierStep`).
  - The modified $(M + 1) \times (M + 1)$ spatial increment matrix $\tilde{A}$
    (`ghostModifiedMatrix`), affine representation (`one_add_ghostModifiedMatrix_mulVec_add_source`),
    and operator $\ell^\infty$-norm stability characterizations (`linfty_opNorm_le_iff_row_sum_le`,
    `pow_one_add_ghostModifiedMatrix_mulVec_norm_le`,
    `one_add_ghostModifiedMatrix_linfty_opNorm_le_one_iff`).
  - Interior row $\ell^1$ stability bounds (`interiorRowL1_eq_branches`, `interiorRowL1_le_one_iff`,
    `interiorRowL1_le_one_of_eq7`) and the zero-rate ghost-point time-step threshold
    `ghostZeroRateThreshold` (Equation `\label{eqn:explicit_step_rates0}`).
- **`Papers.arxiv_2308_04629.GhostPointAsymptotics`** (`Papers/arxiv_2308_04629/GhostPointAsymptotics.lean`):
  - Full-matrix zero-rate $\ell^\infty$-stability reductions
    (`one_add_ghostModifiedMatrix_zero_rates_linfty_opNorm_le_one_iff_of_le_midpoint`,
    `one_add_ghostModifiedMatrix_zero_rates_linfty_opNorm_le_one_iff`).
  - Asymptotic expansion $\delta t_{\max} = \frac{4 \delta S}{\sigma^2 S_{u - 1}^2} \epsilon + \mathcal{O}(\epsilon^2)$
    as $\epsilon = L^+ - S_{u - 1} \to 0^+$ (`ghostZeroRateThreshold_sub_linear_isBigO`),
    inevitable instability for every fixed $\delta t > 0$ (`exists_eps_threshold_unstable_for_all_dt`,
    `exists_eps_threshold_linfty_opNorm_gt_one`), $\mathcal{O}(\epsilon^2)$ vs. $\mathcal{O}(\epsilon)$
    comparison against inserting a grid point at $L^+$ (`insertedPointThreshold_lt_ghostZeroRateThreshold`,
    `tendsto_insertedPointThreshold_div_ghostZeroRateThreshold`), and midpoint equality
    (`ghostZeroRateThreshold_midpoint_eq`).
  - Real spectrum and stiff negative eigenvalue blow-up of $I + \tilde{A}$
    (`exists_stiff_real_eigenvalue_one_add_ghostModifiedMatrix`, `exists_eps_stiff_eigenvalue_lt_neg`),
    together with exact integer ceiling verification of all seven theoretical step-count thresholds
    in Table 1 (`section3_table1_theoretical_thresholds`).
- **`Papers.arxiv_2308_04629.ImplicitSchemes`** (`Papers/arxiv_2308_04629/ImplicitSchemes.lean`):
  - Butcher tableau (`crankNicolsonTableau`), $A$-stability (`crankNicolsonTableau_isAStable`),
    failure of $L$-stability (`not_crankNicolsonTableau_isLStable`), stiff negative-eigenvalue sign
    alternation (`crankNicolsonTableau_stabilityFunction_pow_sign_alternation`), and 1D tridiagonal
    spatial monotonicity preservation (`monotone_crankNicolsonPropagator_mulVec_diffusion`,
    `monotone_iterate_crankNicolsonPropagator_mulVec_diffusion`) for Crank–Nicolson.
  - Three-stage ESDIRK formulation (`trbdf2Tableau`), equivalence with trapezoidal + backward-Euler
    substeps (`isStageSolution_trbdf2Tableau_iff_substeps`), $A$-stability
    (`trbdf2Tableau_isAStable`), and $L$-stability (`trbdf2Tableau_isLStable`) for TR-BDF2.

## Scope

- All mathematical definitions, stability criteria, asymptotic scalings, spectral bounds, implicit
  scheme properties, the closed-form benchmark formula, and the seven theoretical step-count
  thresholds in Table 1 are proved under standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`). Empirical floating-point simulation runs in Section 3 (observed divergence step
  counts in the "Actual Threshold" column of Table 1 and numerical trajectories in Figures 1–4) are
  experimental outputs rather than mathematical claims and are outside the formal scope.
- Three literal expression discrepancies in `explicit_ghost.tex`
  (the missing factor $S$ in Equation (1), $\tilde{A}_{u, u} = 1$ on line 116, and the dropped
  $1 + A_{i, i} < 0$ branch for $r_k > 0$ in Equation (7)) are documented with compiling
  counterexamples in `## Formalization Notes`.

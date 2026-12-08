# Domain Wall Solution Arising in Abelian Higgs Model Subject to Born-Infeld Theory of Electrodynamics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the preprint by Lei Cao and Xiao Chen (`arXiv:2307.06539v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or open-conjecture hypotheses.

## Formalization Notes

All entries below concern compiled statements in `main.tex` (`arXiv:2307.06539v1`, Lei Cao and Xiao Chen, *Domain Wall Solution Arising in Abelian Higgs Model Subject to Born-Infeld Theory of Electrodynamics*). Every discrepancy is accompanied by a compiling counterexample on genuine domain-wall solutions and a sharp repaired formalization under standard Lean axioms.

### 1. Initial value sign in equations (2.4) and (2.5)

- **Source location**: `main.tex`, lines 191–193 (`\eqref{2.4}`) and lines 201–203 (`\eqref{2.5}`), referenced by Proposition 2.1 (`\label{pro2.1}`, lines 196–198).
- **Note**: Equations (2.4) and (2.5) print $u(0) = a$ with $a > 0$, whereas equation (2.7) (line 233) writes $u(t) = -a + bt + \cdots$ and the shooting analysis requires $u(0) = -a < 0$. By the a priori nonpositivity bound $u(x) \le 0$ (lines 184–186), no solution of (2.1) with either boundary condition (2.2) or (2.3) can take a positive value.
- **Counterexample**: `errata_ivp_positive_initial_value_no_wall` (`ErrataWitnesses.lean`) proves that for every $\beta < 4$ and $a > 0$, neither a Higgs-to-magnetic nor a magnetic-to-magnetic domain wall satisfies $u(0) = a$, whereas $u(0) = -a < 0$ admits a magnetic-to-magnetic solution.
- **Amended formalization**: `shootingNeg`, `shootingZero`, `shootingPos` (`Defs.lean`), `existsUnique_shooting_slope_ivp`, and `prop_2_1_shooting_existence_uniqueness` (`Shooting.lean`) use the initial condition $u(0) = -a$, $a > 0$.

### 2. Second-derivative limit as $x \to +\infty$ in equation (2.8)

- **Source location**: `main.tex`, lines 290–292 (`\eqref{2.8}`).
- **Note**: Equation (2.8) writes $\lim_{x \to \infty} u''(x) = -\infty$. However, along any global solution of (2.1) with $\beta < 4$ and $u(x) \to -\infty$ as $x \to +\infty$, $e^{u(x)} \to 0$ and the ODE yields $\lim_{x \to +\infty} u''(x) = -2 / \sqrt{4 - \beta}$.
- **Counterexample**: `errata_second_deriv_not_tendsto_atBot` and `errata_second_deriv_witness_zero` (`ErrataWitnesses.lean`, exhibiting a magnetic-to-magnetic solution at $\beta = 0$ with $u''(x) \to -1$).
- **Amended formalization**: `tendsto_second_deriv_atTop_of_isHiggsToMagneticWall` (`Shooting.lean`) proves $\lim_{x \to +\infty} u''(x) = -2 / \sqrt{4 - \beta}$ for every Higgs-to-magnetic domain wall.

### 3. Parameter regime for comparison inequalities (2.10)–(2.14)

- **Source location**: `main.tex`, lines 304–322 (`\eqref{2.10}`–`\eqref{2.14}`).
- **Note**: Inequality (2.10) states $\frac{2(e^u - 1)}{\sqrt{4 - \beta}} < \frac{e^u - 1}{\sqrt{1 - \frac{\beta}{4}(e^u - 1)^2}} < e^u - 1$ for $u < 0$ without stating the restriction $\beta > 0$, even though Theorem 2.1 allows all $\beta < 4$. At $\beta = 0$, equality holds throughout; for $\beta < 0$, both strict inequalities reverse.
- **Counterexample**: `errata_ineq_2_10_eq_at_beta_zero`, `errata_ineq_2_10_reverses_for_neg_beta`, and `errata_ineq_2_10_witness_neg_five` (`ErrataWitnesses.lean`, showing reversal at $\beta = -5$ along a magnetic-to-magnetic domain wall).
- **Amended formalization**: `domainWallRHS_bounds_of_pos_lt_four`, `domainWallRHS_eq_of_beta_zero`, `domainWallRHS_bounds_of_neg`, `domainWallRHS_bounds_of_nonpos`, and the matching `domainWallPotential_*` bounds (`AsymptoticsPlus.lean`) separate the regimes $0 < \beta < 4$, $\beta = 0$, and $\beta < 0$.

### 4. Quadratic coefficient and linear drift in Theorem 2.1, Proposition 2.2, and (2.15)

- **Source location**: `main.tex`, lines 171–179 and lines 295–297.
- **Note**: Theorem 2.1(i)–(ii), equation (2.15), and Proposition 2.2 state $u(x) = -\frac{x^2}{2} + O(1)$ as $x \to +\infty$ (and $x \to \pm\infty$). Two refinements are needed:
  1. For $\beta \in (-\infty, 4) \setminus \{0\}$, $u''(x) \to -2 / \sqrt{4 - \beta}$ gives leading term $-x^2 / \sqrt{4 - \beta}$ rather than $-x^2 / 2$, so $u(x) / x^2 \to -1 / \sqrt{4 - \beta} \ne -1/2$.
  2. Even at $\beta = 0$, the expansion carries a linear term $c_1 x$: translation $x \mapsto x - \tau$ changes $u(x) - (-x^2/2)$ by $\tau x - \tau^2/2$, and for magnetic-to-magnetic walls centered at $x_0 = 0$ ($u'(0) = 0$) the linear drift satisfies $c_1 > 0$ strictly because $u''(x) = e^{u(x)} - 1 > -1$ everywhere.
- **Counterexamples**: `errata_quadratic_coeff_beta_nonzero`, `errata_quadratic_coeff_witness_three` ($\beta = 3$, where $u(x)/x^2 \to -1$), `errata_linear_drift_witness_beta_zero` ($\beta = 0$, $x_0 = 0$, $u_0 = -(\cosh 2)^{-1}$, proving $u(x) - (-x^2/2) \ge 2e^{-1}x + (1 - 4e^{-1})$ for $x \ge 2$), and `errata_higgsToMagnetic_shift_not_neg_half_sq_plus_O1` (`ErrataWitnesses.lean`).
- **Amended formalization**: `tendsto_asymptotic_atTop_of_isDomainWallODE`, `existsUnique_centered_shift_of_isHiggsToMagneticWall`, `existsUnique_centered_shift_zero_of_isHiggsToMagneticWall` (`AsymptoticsPlus.lean`), `prop_2_2_higgsToMagnetic_asymptotics`, `magneticToMagneticWall_asymptotics`, and `theorem_2_1` (`Main.lean`) prove the sharp expansion $u(x) = -x^2 / \sqrt{4 - \beta} + c_1 x + c_0 + o(1)$ (with $c_1 > 0$ for centered magnetic-to-magnetic walls and a unique centering shift $\tau$ for Higgs-to-magnetic walls).

### 5. Strict negativity $u(x_0) < 0$ in Theorem 2.1(ii)

- **Source location**: `main.tex`, line 177.
- **Note**: Theorem 2.1(ii) allows "any given point $x_0$ with $u(x_0) \le 0$" for a magnetic-to-magnetic solution. If a global solution attains a global maximum $u(x_0) = 0$, then $u'(x_0) = 0$ and ODE uniqueness forces $u \equiv 0$, violating $u(\pm\infty) = -\infty$.
- **Counterexample**: `errata_magneticToMagnetic_zero_max_impossible` and `errata_magneticToMagnetic_zero_max_witness` (`ErrataWitnesses.lean`).
- **Amended formalization**: `neg_of_isMagneticToMagneticWall`, `exists_globalMax_of_isMagneticToMagneticWall`, `existsUnique_isMagneticToMagneticWall_of_peak`, and `theorem_2_1` (`Main.lean`) require and establish strict negativity $u(x_0) < 0$.

### 6. Left-tail inequalities (2.16) and (2.17)

- **Source location**: `main.tex`, lines 326–332 (`\eqref{2.16}` and `\eqref{2.17}`).
- **Note**:
  1. Equation (2.16) prints $2(\mathrm{e}^{u(x)-u(x)-1})$ (omitting braces on $\mathrm{e}^{u(x)}$), which evaluates literally to $2 e^{-1}$ and exceeds $u(x)^2$ as $x \to -\infty$.
  2. Equation (2.17) prints $\frac{(4 - \beta)^{1/4}}{\sqrt{2(1 - \varepsilon)}} \ln |u/u_0| < x - x_0 < \ln |u/u_0|$ for $x < x_0$, omitting the factor $\sqrt{1 - \varepsilon}$ on the upper bound and placing $(4 - \beta)^{1/4}/\sqrt{2}$ on the wrong side. When $0 < \beta < 4$ and $\varepsilon \in (0, 1)$ satisfies $(4 - \beta)^{1/4} < \sqrt{2(1 - \varepsilon)}$ (for instance $\beta = 3$, $\varepsilon = 1/4$), the printed lower bound strictly exceeds the printed upper bound for all $x < x_0$ (since $\ln|u(x)/u(x_0)| < 0$) and also exceeds $x - x_0$ for all sufficiently negative $x < x_0$.
- **Counterexamples**: `errata_ineq_2_16_literal_fails` and `errata_ineq_2_17_fails_for_three` (`AsymptoticsMinus.lean`).
- **Amended formalization**: `exp_sub_sub_one_bounds_of_isHiggsToMagneticWall` and `log_ratio_bounds_of_pos_lt_four` (`AsymptoticsMinus.lean`) establish the sharp bounds $(1 - \varepsilon) u(x)^2 < 2(e^{u(x)} - u(x) - 1) < u(x)^2$ and $\frac{1}{\sqrt{1 - \varepsilon}} \ln |u(x)/u(x_0)| < x - x_0 < \frac{(4 - \beta)^{1/4}}{\sqrt{2}} \ln |u(x)/u(x_0)|$ for $0 < \beta < 4$, yielding the same $u(x) = O(e^{-|x|})$ tail (`isBigO_exp_neg_abs_atBot_of_isHiggsToMagneticWall` and `tendsto_div_exp_atBot_of_isHiggsToMagneticWall`).

### 7. Upper integral bound in equation (2.20) near $x = x_0$

- **Source location**: `main.tex`, lines 341–343 (`\eqref{2.20}`).
- **Note**: Equation (2.20) writes $-\frac{2x}{(4 - \beta)^{1/4}} < \int_{u_0}^{u(x)} \frac{ds}{\sqrt{e^s - s - 1}} < -\sqrt{2}\, x$ for all $x > 0$ around the maximum $u(0) = u_0$, $u'(0) = 0$. Since $u'(0) = 0$, $u(x) - u_0 = O(x^2)$ as $x \to 0^+$, so the integral on the left is $O(x^2)$ near $x = 0$ and cannot stay strictly below the linear function $-\sqrt{2}\, x$ for small $x > 0$. (In addition, comparing the Born–Infeld potential against $2(e^s - s - 1)$ uses $0 < \beta < 4$ for the lower bound.)
- **Counterexample**: `errata_ineq_2_20_rhs_fails_near_peak` (`Main.lean`) proves that at $\beta = 1$ and $u(0) = -1$, the upper inequality fails for small $x > 0$.
- **Amended formalization**: `magneticToMagneticWall_lhs_integral_bound` (`Main.lean`) proves the left-hand integral inequality for $0 < \beta < 4$ and $x > x_0$, while `magneticToMagneticWall_asymptotics` (`Main.lean`) establishes the sharp $x \to \pm\infty$ expansion for all $\beta < 4$ directly via the energy identity (2.19) and `tendsto_asymptotic_atTop_of_isDomainWallODE`.

## Source & Attribution

- **Title**: *Domain Wall Solution Arising in Abelian Higgs Model Subject to Born-Infeld Theory of Electrodynamics*
- **Author(s)**: Lei Cao, Xiao Chen
- **Copyright**: Copyright © 2023 Lei Cao, Xiao Chen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.06539 (`arXiv:2307.06539v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all compiled mathematical definitions, variational identities, lemmas, propositions, and main theorem (`Theorem 2.1`, `Proposition 2.1`, `Proposition 2.2`, `Lemmas d.1–d.5`) in `main.tex` (`arXiv:2307.06539v1`) under standard Lean axioms. The general $(n+1)$-dimensional Lorentzian Lagrangian (1.1) serves in the source preprint as physical motivation for the static two-dimensional Born–Infeld Abelian Higgs Hamiltonian (1.2) under temporal gauge $A_0 = 0$, where the formal variational derivations begin.

Several equations and side conditions in `arXiv:2307.06539v1` contain minor sign, parameter-range, or asymptotic-order discrepancies documented in `## Formalization Notes`; every such discrepancy is accompanied by a compiling genuine-carrier counterexample and a proved adjusted formulation. In particular, the nonemptiness proof for $\mathcal{B}^+$ (`nonempty_shootingPos` in `Shooting.lean`) avoids the preprint's forward reference to $u(t) = O(e^{-t})$ by establishing a uniform right-hand-side bound on $\{u \le 0\}$.

## Module Map

| Module | Contents | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2307_06539/`](Papers/arxiv_2307_06539/) | Umbrella export module | Re-exports all eight modules |
| [`Defs.lean`](Papers/arxiv_2307_06539/Defs.lean) | Radicals, 2D gauge quantities, self-dual ODE, shooting sets | `IsAdmissibleBornParam`, `bornInfeldPotential`, `IsBogomolnyiSystem`, `IsCompressedBogomolnyi`, `domainWallRHS`, `domainWallPhaseDomain`, `domainWallField`, `domainWallPotential`, `IsDomainWallODE`, `IsHiggsToMagneticWall`, `IsMagneticToMagneticWall`, `shootingNeg`, `shootingZero`, `shootingPos` |
| [`Section1.lean`](Papers/arxiv_2307_06539/Section1.lean) | Bogomol'nyi completion of squares, curl identity, virial identity, 1D ansatz | `covDeriv_norm_sq_decomp`, `bornInfeldHamiltonian_bogomolnyi_decomp`, `vorticityTerm_sub_fieldStrength_eq_curl`, `bogomolnyi_energy_lower_bound`, `bogomolnyi_energy_eq_iff_isBogomolnyiSystem`, `derrick_pohozaev_virial_identity`, `derrick_pohozaev_bornInfeld`, `isBogomolnyiSystem_iff_isCompressedBogomolnyi`, `isDomainWallODE_of_ansatz`, `isBogomolnyiSystem_of_isDomainWallODE` |
| [`Section1Variational.lean`](Papers/arxiv_2307_06539/Section1Variational.lean) | Integrated vorticity vanishing from current decay; Born–Infeld Euler–Lagrange equations | `integral_vorticityTerm_sub_fieldStrength_eq_zero`, `bogomolnyi_energy_lower_bound_of_decay`, `bogomolnyi_energy_eq_iff_isBogomolnyiSystem_of_decay`, `hasDerivAt_bornInfeldPotential`, `IsBornInfeldEulerLagrange`, `isBornInfeldEulerLagrange_of_isBogomolnyiSystem` |
| [`Shooting.lean`](Papers/arxiv_2307_06539/Shooting.lean) | A priori bounds, $\beta < 4$ necessity, energy conservation, Lemmas d.1–d.5, Prop 2.1, translation uniqueness | `nonpos_of_isHiggsToMagneticWall`, `lt_four_of_isHiggsToMagneticWall`, `neg_of_isHiggsToMagneticWall`, `deriv_neg_of_isHiggsToMagneticWall`, `shooting_union_eq_Ici`, `isOpen_shootingPos`, `nonempty_shootingPos`, `isOpen_shootingNeg_Ici`, `isClosed_shootingZero`, `nonempty_shootingZero`, `subsingleton_shootingZero`, `tendsto_fst_zero_of_mem_shootingZero`, `existsUnique_shooting_slope_ivp`, `prop_2_1_shooting_existence_uniqueness`, `existsUnique_shift_of_isHiggsToMagneticWall`, `tendsto_second_deriv_atTop_of_isHiggsToMagneticWall` |
| [`ErrataWitnesses.lean`](Papers/arxiv_2307_06539/ErrataWitnesses.lean) | Symmetric magnetic-to-magnetic walls and counterexamples for Section 2 discrepancies | `exists_even_magneticToMagneticWall`, `errata_ivp_positive_initial_value_no_wall`, `errata_second_deriv_not_tendsto_atBot`, `errata_magneticToMagnetic_zero_max_impossible`, `errata_quadratic_coeff_beta_nonzero`, `errata_linear_drift_witness_beta_zero`, `errata_ineq_2_10_reverses_for_neg_beta` |
| [`AsymptoticsPlus.lean`](Papers/arxiv_2307_06539/AsymptoticsPlus.lean) | First-integral energy identity, comparison bounds across $\beta < 4$, sharp $x \to +\infty$ asymptotics | `deriv_sq_eq_domainWallPotential_of_isHiggsToMagneticWall`, `domainWallRHS_bounds_of_pos_lt_four`, `domainWallRHS_bounds_of_neg`, `domainWallPotential_bounds_of_pos_lt_four`, `sqrt_neg_bounds_of_isHiggsToMagneticWall`, `tendsto_asymptotic_atTop_of_isDomainWallODE`, `existsUnique_centered_shift_of_isHiggsToMagneticWall` |
| [`AsymptoticsMinus.lean`](Papers/arxiv_2307_06539/AsymptoticsMinus.lean) | Left-tail exponential asymptotics as $x \to -\infty$ and counterexamples for (2.16)–(2.17) | `exp_sub_sub_one_bounds_of_isHiggsToMagneticWall`, `log_ratio_bounds_of_pos_lt_four`, `tendsto_div_exp_atBot_of_isHiggsToMagneticWall`, `isBigO_exp_neg_abs_atBot_of_isHiggsToMagneticWall`, `errata_ineq_2_16_literal_fails`, `errata_ineq_2_17_fails_for_three` |
| [`Main.lean`](Papers/arxiv_2307_06539/Main.lean) | Proposition 2.2, magnetic-to-magnetic walls (2.19)–(2.20), Theorem 2.1, $C^3$ regularity, 2D witness | `prop_2_2_higgsToMagnetic_asymptotics`, `prop_2_2_ivp_asymptotics`, `neg_of_isMagneticToMagneticWall`, `exists_globalMax_of_isMagneticToMagneticWall`, `symmetric_and_deriv_sign_of_isMagneticToMagneticWall`, `existsUnique_isMagneticToMagneticWall_of_peak`, `magneticToMagneticWall_first_order_eq`, `magneticToMagneticWall_lhs_integral_bound`, `errata_ineq_2_20_rhs_fails_near_peak`, `magneticToMagneticWall_asymptotics`, `lt_four_necessary_for_domainWalls`, `theorem_2_1`, `contDiff_three_of_isDomainWallODE`, `exists_twoDim_higgsToMagnetic_bogomolnyi_eulerLagrange` |

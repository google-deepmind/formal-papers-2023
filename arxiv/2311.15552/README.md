# Role of partial functionals in the study of variational systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Andrei Stan, *"Role of partial functionals in the study of variational systems"* (`arXiv:2311.15552v1`).

## Formalization Notes

Source: Andrei Stan, *"Role of partial functionals in the study of variational systems"*, `arXiv:2311.15552v1` (`elsarticle-template-harv.tex`).

1. **Subsection 1.2, Poincaré inequality (, line 234)**
   - **Printed statement**: From strong monotonicity $\langle A u, u\rangle \ge \theta \lvert u\rvert_{H_0^1}^2$ (, line 215), line 234 writes $\lvert u\rvert_{L^2} \le \sqrt{\theta}\,\lvert u\rvert_A$ for all $u \in H_0^1(\Omega)$, inverting the dependence on $\theta$.
   - **Amended statement & counterexample**: Rearranging $\theta \lVert u\rVert_{H_0^1}^2 \le \lvert u\rvert_A^2$ yields $\lvert u\rvert_{L^2} \le \theta^{-1/2}\lvert u\rvert_A$ (proved in `norm_value_le_one_div_sqrt_mul_operatorNorm`, and with homogeneous gradient seminorm constant $C_P \theta^{-1/2}$ in `norm_value_le_div_sqrt_mul_operatorNorm_of_gradient_mono` in `EllipticPrelims.lean`). In `EllipticPrelims.lean`, `not_forall_l2Norm_le_sqrt_mul_operatorNorm_ball3` constructs an explicit $\theta > 0$, a symmetric $\theta$-strongly monotone operator $A$ on $H_0^1(B(0, 1))$ ($B(0, 1) \subseteq \mathbb{R}^3$), and $u \in H_0^1(B(0, 1))$ violating $\lVert u\rVert_{L^2} \le \sqrt{\theta}\,\lvert u\rvert_A$.

2. **Subsection 1.4, Stokes $L^2$–energy Poincaré inequality (line 281; boundary notation on line 269)**
   - **Printed statement**: Line 281 states $\lvert \mathbf{v}\rvert_{(L^2)^N} \le \frac{1}{\lambda_1 + \mu}\lvert \mathbf{v}\rvert_V$ for all $\mathbf{v} \in V$, omitting the square root on $\lambda_1 + \mu$. (Line 269 also writes $\mathbf{v} = 0 \text{ on } \Omega'$ in place of $\partial\Omega'$, as clarified on line 283.)
   - **Amended statement & counterexample**: Since $\lvert \mathbf{v}\rvert_V^2 = \lVert\nabla\mathbf{v}\rVert_{(L^2)^{N\times N}}^2 + \mu\lVert\mathbf{v}\rVert_{(L^2)^N}^2 \ge (\lambda_1 + \mu)\lVert\mathbf{v}\rVert_{(L^2)^N}^2$, the squared inequality holds with factor $(\lambda_1 + \mu)^{-1}$ (`stokes_l2_sq_le_inv_add_mul_stokesNorm_sq`), while taking square roots gives $\lvert \mathbf{v}\rvert_{(L^2)^N} \le (\lambda_1 + \mu)^{-1/2}\lvert \mathbf{v}\rvert_V$ (`stokes_l2_le_one_div_sqrt_add_mul_stokesNorm` in `StokesPrelims.lean`). In `StokesPrelims.lean`, `not_forall_stokes_l2_le_inv_add_mul_stokesNorm_ball3` exhibits $\mu > 0$ and a nonzero solenoidal velocity field $\mathbf{v} \in V(B(0, 1))$ ($B(0, 1) \subseteq \mathbb{R}^3$) violating the un-square-rooted inequality.

3. **Subsection 3.1, Condition `(H2)` second monotonicity pairing (line 667, echoed on lines 720–721)**
   - **Printed statement**: The second inequality of `(H2)` on line 667 pairs $f_2(x, y) - f_2(\overline{x}, \overline{y})$ with $x - \overline{x}$ rather than $y - \overline{y}$, whereas abstract condition `(h2)` (line 388) pairs $N_v(u, v) - N_v(\overline{u}, \overline{v})$ with $v - \overline{v}$.
   - **Amended statement & counterexample**: `exists_criticalPoint_and_nash_energyH10` (`EllipticApplication.lean`) pairs $f_2(x, y) - f_2(x', y')$ with $y - y'$. In `EllipticCounterexamples.lean`, `not_exists_criticalPoint_nash_of_h2_fst_pairing_ball3` constructs a smooth potential $F \in C^1(\mathbb{R}^2)$ and matrix $\overline{M}$ on $H_0^1(B(0, 1))$ ($B(0, 1) \subseteq \mathbb{R}^3$, $\theta = 1$) satisfying `(H1)`, `(H3)`, and the printed $x - x'$ form of `(H2)` for which no critical point of $E$ attains $\sup_v E_2(u^*, v)$.

4. **Subsection 3.1, Conditions `(H1)` and `(H3)` scaling and variable ordering (lines 657–659, 674–680, 701, 706, 717, 723–725)**
   - **Printed statement**: Propagating the inverted Poincaré constant $\sqrt{\theta}$ from line 234 causes `(H3)` (line 675) to assume convergence to zero of $M := \theta \overline{M}$ rather than $\theta^{-1}\overline{M}$, and `(H1)` (line 658) writes $-\tau_1\lvert x\rvert^2 - C \le F(x, y) \le \tau_2\lvert y\rvert^2 + C$ with $0 \le \tau_1, \tau_2 \le \frac{1}{4\theta}$, whereas lines 700 and 705 apply bounds with $x$ and $y$ swapped.
   - **Amended statements & counterexample**: Both forms are formalized in `EllipticApplication.lean`: `exists_criticalPoint_and_nash_energyH10` uses $\theta^{-1}\overline{M}$ and $0 \le \tau_1, \tau_2 \le \theta / 4$ with $-\tau_1 y^2 - C \le F(x, y) \le \tau_2 x^2 + C$, while `exists_criticalPoint_and_nash_energyH10_printedH1` covers the printed `(H1)` variable ordering $-\tau_1 x^2 - C \le F(x, y) \le \tau_2 y^2 + C$ for arbitrary $\tau_1, \tau_2 \ge 0$. In `EllipticCounterexamples.lean`, `not_exists_criticalPoint_nash_of_mul_theta_ball3` constructs $\theta > 0$, a symmetric $\theta$-strongly monotone operator $A$ on $H_0^1(B(0, 1))$ ($B(0, 1) \subseteq \mathbb{R}^3$), a $C^1$ potential $F$, and $\overline{M}$ satisfying `(H1)`, repaired `(H2)`, and convergence to zero of $\theta \overline{M}$ for which no critical point of $E$ attains $\inf_u E_1(u, v^*)$.

5. **Subsection 3.2, Pressure-free Stokes fixed-point notation (, lines 754–755) and solution tuple subscript (line 766)**
   - **Printed statement**: Lines 754–755 write $\mathbf{u}_1 = S^{-1} F_{\mathbf{u}_1}$, $\mathbf{u}_2 = S^{-1} F_{\mathbf{u}_2}$ where $S \colon V' \to V$ was defined on line 308 as the Riesz solution operator $S(\mathbf{f}) = \mathbf{v}_{\mathbf{f}}$, and line 766 writes $((\mathbf{u}_1^\ast, p_2), (\mathbf{u}_2^\ast, p_2))$.
   - **Formalized statement**: Since $S$ maps $V' \to V$ and the second equation in  (line 743) is $-\Delta \mathbf{u}_2 + \mu\mathbf{u}_2 + \nabla p_2 = -F_{\mathbf{u}_2}(\mathbf{u}_1, \mathbf{u}_2)$, the pressure-free fixed-point system is $\mathbf{u}_1 = S(F_{\mathbf{u}_1}(\mathbf{u}_1, \mathbf{u}_2))$ and $-\mathbf{u}_2 = S(F_{\mathbf{u}_2}(\mathbf{u}_1, \mathbf{u}_2))$ (`isPartialCriticalPoint_stokesNemytskiiFunctional_iff_stokesSolutionOp` in `StokesApplication.lean`), and the velocity-pressure solution pair is $((\mathbf{u}_1^\ast, p_1), (\mathbf{u}_2^\ast, p_2))$ (`exists_coupled_stokes_weakSolution_with_pressures` in `StokesApplication.lean`).

## Source & Attribution

- **Title**: *Role of partial functionals in the study of variational systems*
- **Author(s)**: Andrei Stan
- **Copyright**: Copyright © 2023 Andrei Stan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15552 (`arXiv:2311.15552v1`, submitted 2023-11-27; arXiv math.AP)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper studies variational systems of the indefinite saddle-type form
$$
\begin{cases}
u = N_u(u, v), \\
-v = N_v(u, v),
\end{cases}
$$
on a real Hilbert space $H$, associated to the indefinite total energy
$$
E(u, v) = \tfrac{1}{2}\lvert u\rvert_H^2 - \tfrac{1}{2}\lvert v\rvert_H^2 - N(u, v)
$$
and the two partial functionals
$$
E_1(u, v) = \tfrac{1}{2}\lvert u\rvert_H^2 - N(u, v), \qquad
E_2(u, v) = -\tfrac{1}{2}\lvert v\rvert_H^2 - N(u, v).
$$
Using Ekeland's variational principle iteratively on $E_1(\cdot, v_{k-1})$ and $-E_2(u_k, \cdot)$ together with entrywise nonnegative $2 \times 2$ matrices convergent to zero, the paper establishes the existence of a partial critical point $(u^*, v^*)$ that is simultaneously a critical point of $E$ and a Nash saddle-point equilibrium ($E_1(u^*, v^*) = \inf_H E_1(\cdot, v^*)$ and $E_2(u^*, v^*) = \sup_H E_2(u^*, \cdot)$), compares these assumptions against the Ambrosetti–Rabinowitz Mountain Pass geometry `(I1)`–`(I3)`, and applies the theory to coupled Dirichlet elliptic systems on $H_0^1(\Omega)$ and coupled stationary Stokes-type systems with reaction terms.

## Scope

- **Axioms**: Every theorem and counterexample in `Papers.arxiv_2311_15552` is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Open Question**: The paper's open question asking whether hypotheses `(h1)`–`(h3)` alone imply the Palais–Smale condition on arbitrary real Hilbert spaces is formalized as the explicit `Prop` definition `OpenQuestionPalaisSmaleUnderH1H3` in `PartialCriticalPoints.lean`, while the positive result under compact gradient $K = \nabla N$ is proved unconditionally in `isPalaisSmale_energyFunctional_of_compact_grad`.
- **Statement Discrepancies & Repairs**: Where a scaling constant, pairing variable, or operator-inverse symbol in the preprint had a typographical discrepancy, both the amended theorem and explicit compiling counterexamples on $B(0, 1) \subseteq \mathbb{R}^3$ are formalized and documented in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2311_15552/`](Papers/arxiv_2311_15552/): top-level umbrella module exporting all formalization leaves.
- [`VariationalPrelims.lean`](Papers/arxiv_2311_15552/VariationalPrelims.lean): weak Ekeland variational principle (`ekeland_weak_ereal`, `ekeland_weak_real`, `exists_approxInf_and_norm_fderiv_le`, `exists_approxSup_and_norm_fderiv_le`), Berman–Plemmons characterizations of entrywise nonnegative matrices convergent to zero (`IsConvergentToZero`, `isConvergentToZero_iff_isUnit_one_sub_and_inv_nonneg`, `isConvergentToZero_iff_spectralRadius_lt_one`, `isConvergentToZero_fin_two_iff`), and parameter-uniform vector iteration (`tendstoUniformly_zero_of_le_mulVec_add_ge_one`).
- [`PartialCriticalPoints.lean`](Papers/arxiv_2311_15552/PartialCriticalPoints.lean): partial functionals and Riesz partial gradients, critical-point equivalence (`fderiv_energyFunctional_eq_zero_iff_isPartialCriticalPoint`), main existence and Nash saddle-point theorems (`exists_isPartialCriticalPoint_of_partial_coercive`, `exists_isPartialCriticalPoint_and_nashEquilibrium`), Mountain Pass `(I1)`–`(I3)` comparison (`mountainPass_I1_iff_bound`, `exists_mountainPass_I2_of_h1`, `isBounded_of_tendsto_fderiv_energyFunctional_zero`, `OpenQuestionPalaisSmaleUnderH1H3`, `isPalaisSmale_energyFunctional_of_compact_grad`), and an infinite-dimensional separation witness on $\ell^2(\mathbb{N}, \mathbb{R})$ (`exists_infiniteDim_h1_h3_not_mountainPass_I1`).
- [`Nemytskii.lean`](Papers/arxiv_2311_15552/Nemytskii.lean): `C¹` Fréchet calculus and Riesz superposition gradients for Krasnoselskii–Nemytskii integral functionals on $L^2$ (`nemytskiiFunctional`, `nemytskiiGrad₁`, `nemytskiiGrad₂`, `hasFDerivAt_nemytskiiFunctional`, `contDiff_one_nemytskiiFunctional`), automatic linear gradient growth (`exists_linear_bound_potentialGrad_of_quad_and_monotone`), and the $\ell^2$-product bridge (`piLp2LpEquivLpEuclidean`).
- [`EllipticPrelims.lean`](Papers/arxiv_2311_15552/EllipticPrelims.lean): strongly monotone symmetric operators $A \colon H_0^1(\Omega) \to H^{-1}(\Omega)$, induced energy Hilbert space `EnergyH10`, sharp $L^2$–energy Poincaré inequalities (`norm_value_le_one_div_sqrt_mul_operatorNorm`), and unit-ball counterexample (`not_forall_l2Norm_le_sqrt_mul_operatorNorm_ball3`).
- [`StokesPrelims.lean`](Papers/arxiv_2311_15552/StokesPrelims.lean): shifted stationary Stokes equation on solenoidal $H_0^1(\Omega')^N$, first Dirichlet eigenvalue positivity (`exists_dirichletFirstEigenvalue_eigenpair`, `dirichletFirstEigenvalue_pos`), sharp Stokes $L^2$–energy Poincaré bounds (`stokes_l2_le_one_div_sqrt_add_mul_stokesNorm`), unit-ball counterexample (`not_forall_stokes_l2_le_inv_add_mul_stokesNorm_ball3`), Riesz solution operator `stokesSolutionOp`, and De Rham zero-mean $L^2$ pressure recovery (`existsUnique_stokes_pressure`).
- [`EllipticApplication.lean`](Papers/arxiv_2311_15552/EllipticApplication.lean): coupled Dirichlet elliptic systems on $H_0^1(\Omega)$, weak solution equivalence (`isPartialCriticalPoint_elliptic_iff_isWeakEllipticSystemSolution`), and existence of critical points and Nash equilibria (`exists_criticalPoint_and_nash_energyH10`, `exists_criticalPoint_and_nash_energyH10_printedH1`).
- [`EllipticCounterexamples.lean`](Papers/arxiv_2311_15552/EllipticCounterexamples.lean): unit-ball counterexamples in $\mathbb{R}^3$ (`not_exists_criticalPoint_nash_of_mul_theta_ball3`, `not_exists_criticalPoint_nash_of_h2_fst_pairing_ball3`) and nontrivial elliptic solution witness (`exists_nontrivial_elliptic_solution_unitBall3`).
- [`StokesApplication.lean`](Papers/arxiv_2311_15552/StokesApplication.lean): coupled stationary Stokes-type PDE systems with reaction terms, weak velocity-pressure equivalence and De Rham pressure recovery (`existsUnique_zeroMeanPressures_of_isPartialCriticalPoint`, `exists_coupled_stokes_weakSolution_with_pressures`, `exists_coupled_stokes_weakSolution_with_pressures_printedH1`), and nontrivial coupled Stokes solution witness on $B(0, 1) \subseteq \mathbb{R}^3$ (`exists_nontrivial_coupled_stokes_solution_unitBall3`).

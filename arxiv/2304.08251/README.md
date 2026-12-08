# Stability Analysis and Optimal Control of an HIV/AIDS Epidemic Model (`arXiv:2304.08251v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains the Lean 4 formalization of **Nouar Chorfi, Salem Abdelmalek, and Samir Bendoukha**, *Stability analysis and optimal control of an HIV/AIDS epidemic model*, `arXiv:2304.08251v1` (`Corr_paper_ODE.tex`).

## Formalization Notes

This section records intermediate-formula discrepancies encountered while formalizing Nouar Chorfi,
Salem Abdelmalek, and Samir Bendoukha, *Stability analysis and optimal control of an HIV/AIDS
epidemic model*, `arXiv:2304.08251v1` (`Corr_paper_ODE.tex`).

### 1. Row-3 Cofactors of $\det(V)\,V^{-1}$ in Eq. (4.11) (`Corr_paper_ODE.tex:382-391`)

- **Source location**: Section 4, proof of Theorem 3, Eq. (4.11)
  (`Corr_paper_ODE.tex:382-391`).
- **Source display**: For the transition matrix
  \[
    V(E_0) = \begin{bmatrix}
      \theta + \delta + \mu & 0 & 0 \\
      -\theta & \delta + \mu + \pi & 0 \\
      -\delta & -(\delta + \pi) & \alpha + \mu
    \end{bmatrix}
  \]
  in Eq. (4.10) (`Corr_paper_ODE.tex:371-377`), Eq. (4.11) displays the `(3, 1)` and
  `(3, 2)` entries (0-indexed `(2, 0)` and `(2, 1)`) of $\det(V)\,V^{-1}$ as
  \[
    \theta(\delta + \pi) + \delta(\theta + \mu + \pi)
    \quad\text{and}\quad
    (\delta + \pi)(\delta + \mu + \pi).
  \]
- **Mathematical analysis**: The `(1, 3)` and `(2, 3)` cofactors of $V(E_0)$ are
  \[
    (-\theta)\bigl(-(\delta + \pi)\bigr) - (\delta + \mu + \pi)(-\delta)
      = \theta(\delta + \pi) + \delta(\delta + \mu + \pi)
  \]
  and
  \[
    -\bigl((\theta + \delta + \mu)\bigl(-(\delta + \pi)\bigr) - 0\cdot(-\delta)\bigr)
      = (\delta + \pi)(\theta + \delta + \mu).
  \]
  Multiplying $V(E_0)$ by the printed matrix `nextGenVInvPaper` leaves a `(2, 0)` entry equal to
  $\frac{\delta(\theta - \delta)}{(\theta + \delta + \mu)(\delta + \mu + \pi)}$ and a `(2, 1)`
  entry equal to $\frac{(\delta + \pi)(\pi - \theta)}{(\theta + \delta + \mu)(\delta + \mu + \pi)}$.
  Note that the paper itself uses the true `(1, 3)` cofactor
  $\theta(\delta + \pi) + \delta(\delta + \mu + \pi)$ immediately afterward on lines 394–408 to
  cancel $\delta + \mu + \pi$ and obtain
  $\zeta_4 = \frac{(1 - u_1)\beta_3 c_3 \delta}{(\theta + \delta + \mu)(\alpha + \mu)}$ in
  Eq. (4.12). Both `nextGenVInvPaper` (display formula) and `nextGenVInv` (repaired inverse) are
  defined in `Defs.lean` and compared in `Equilibria.lean`.
- **Lean formalization and counterexample**:
  - `Papers.arxiv_2304_08251.nextGenVInvPaper` (printed matrix in Eq. (4.11)) and
    `Papers.arxiv_2304_08251.nextGenVInv` (repaired inverse).
  - `Papers.arxiv_2304_08251.nextGenV_mul_nextGenVInvPaper_two_zero`,
    `Papers.arxiv_2304_08251.nextGenV_mul_nextGenVInvPaper_two_one`, and
    `Papers.arxiv_2304_08251.nextGenVInvPaper_mul_ne_one_when_theta_ne_delta` (counterexample
    showing $V(E_0)\,V_{\mathrm{paper}}^{-1} \ne I_3$ whenever $\delta \ne 0$ and $\theta \ne \delta$
    under all standing positivity assumptions, including the paper's Table 1 parameters where
    $\theta = 0.015 \ne \delta = 0.1$).
  - `Papers.arxiv_2304_08251.nextGenV_mul_nextGenVInv` and
    `Papers.arxiv_2304_08251.nextGenVInv_mul_nextGenV` (two-sided inverse verification for
    `nextGenVInv`).

### 2. Descartes' Rule of Signs Deduction in the Proof of Theorem 5 (`Corr_paper_ODE.tex:679-684`)

- **Source location**: Section 5.2, proof of Theorem 5, `Corr_paper_ODE.tex:679-684`.
- **Source statement**: After proving that the coefficients $p_1, p_2, p_3, p_4$ of the quartic
  characteristic polynomial $\lambda^4 + p_1 \lambda^3 + p_2 \lambda^2 + p_3 \lambda + p_4$ of
  $J(E_1)$ (Eq. (5.6)) are strictly positive when $R_0 > 1$, lines 679–684 state:
  *"From (5.12)–(5.14), it is clear that $p_1, p_2, p_3$ and $p_4$ are positive (no changes in
  signs). Hence, by Descarte's rule of signs as stated in lemma 1, equation (5.6) has
  four negative real roots, from which follows that $E_1$ is locally asymptotically stable."*
- **Mathematical analysis**:
  1. By Descartes' Rule of Signs (Lemma 1), $p_1, p_2, p_3, p_4 > 0$ implies
     that Eq. (5.6) has zero positive real roots, while substituting $\lambda \mapsto -\lambda$
     gives four sign changes and hence $4$, $2$, or $0$ negative real roots (counted with
     multiplicity). In particular, Eq. (5.6) can have non-real complex conjugate roots when
     $R_0 > 1$. For instance, under the valid positive parameter tuple
     $Q_0 = 100$, $u_1 = 0$, $\beta_1 = 3/4 > \beta_2 = 3/5 > \beta_3 = 3/10 > 0$,
     $c_1 = 16 > c_2 = 15 > c_3 = 10 > 0$, $\theta = 3$, $\pi = 3$, $\delta = 1$, $\alpha = 4$,
     $\mu = 2$ (where $R_0 = 3 > 1$), the characteristic polynomial of $J(E_1)$ is
     $P(\lambda) = \lambda^4 + 22\lambda^3 + 186\lambda^2 + 740\lambda + 1152$, which satisfies
     $3 p_1^2 - 8 p_2 = -36 < 0$ (so $P''(\lambda) = 12\lambda^2 + 132\lambda + 372 > 0$ for all
     $\lambda \in \mathbb{R}$) and therefore cannot factor into four real linear factors.
  2. Nevertheless, **the statement of Theorem 5 itself is completely true** for
     all positive parameters with $R_0 > 1$: substituting the endemic equilibrium relation (5.11)
     into Eqs. (5.7)–(5.10) shows that both quartic Routh–Hurwitz determinants
     $H_2 = p_1 p_2 - p_3 > 0$ and $H_3 = p_1 p_2 p_3 - p_3^2 - p_1^2 p_4 > 0$ are strictly
     positive sums of positive terms, so every eigenvalue of $J(E_1)$ has strictly negative real
     part and $E_1$ is unconditionally locally asymptotically stable when $R_0 > 1$.
- **Lean formalization and counterexample**:
  - `Papers.arxiv_2304_08251.endemic_charpoly_not_four_real_roots_counterexample` (proving on the
    above valid parameter tuple with $R_0 = 3 > 1$ and $0 < \beta_3 < \beta_2 < \beta_1$ that the
    characteristic polynomial of $J(E_1)$ does not split into four real linear factors).
  - `Papers.arxiv_2304_08251.endemic_routhHurwitz_of_R0_gt_one`,
    `Papers.arxiv_2304_08251.isHurwitzStable_jacobianEndemic_of_R0_gt_one`, and
    `Papers.arxiv_2304_08251.endemic_locallyAsymptoticallyStable_of_R0_gt_one` (proving the full
    unconditional statement of Theorem 5 via the quartic Routh–Hurwitz criterion).

## Source & Attribution

- **Title**: *Stability analysis and optimal control of an HIV/AIDS epidemic model*
- **Author(s)**: Nouar Chorfi, Salem Abdelmalek, Samir Bendoukha
- **Copyright**: Copyright © 2023 Nouar Chorfi, Salem Abdelmalek, Samir Bendoukha (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.08251 (`arXiv:2304.08251v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope and Verification Summary

All theorems, lemmas, definitions, counterexamples, and parameter table checks in `Papers.arxiv_2304_08251` are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Sections 1–2 (`Defs.lean`)**: Formulates the four-compartment HIV/AIDS differential system (2.1)–(2.2) on the canonical Euclidean state carrier `EuclideanSpace ℝ (Fin 4)` with state coordinates $(S, I_1, I_2, A)$, total population $N = S + I_1 + I_2 + A$, force of infection $\beta_m(x) = (1 - u_1)(\beta_1 c_1 I_1 + \beta_2 c_2 I_2 + \beta_3 c_3 A)/N$ (Eq. (2.3)), biologically feasible region $\Upsilon$, disease-free equilibrium $E_0 = (Q_0/\mu, 0, 0, 0)$, endemic equilibrium $E_1 = (S^*, I_1^*, I_2^*, A^*)$, basic reproduction number $R_0 = \zeta_1 + \zeta_2 + \zeta_3 + \zeta_4$, and the three-control system (6.1) with quadratic cost functional $J(u_1, u_2, u_3)$ (Eq. (6.3)) and Pontryagin Hamiltonian $H$ (Eq. (8.1)).
- **Section 3 (`Positivity.lean`)**: Formalizes Theorem 1 (non-negativity and strict positivity of state trajectories via integrating-factor lower bounds) and Theorem 2 (upper bound $N(t) \le \frac{Q_0}{\mu} + \bigl(N(0) - \frac{Q_0}{\mu}\bigr)e^{-\mu t}$, asymptotic upper bound $\limsup_{t \to \infty} N(t) \le Q_0/\mu$, and positive invariance of $\Upsilon$).
- **Section 4 (`Equilibria.lean`)**: Formalizes Theorem 3 (next-generation matrix decomposition $F(E_0)$ and $V(E_0)$, spectral derivation of $R_0 = \rho(F V^{-1})$, uniqueness of $E_0$ in the non-negative orthant when $R_0 \le 1$, and existence and uniqueness of the positive endemic equilibrium $E_1$ when $R_0 > 1$), together with a counterexample and repair for two printed row-3 cofactor typos in Eq. (4.11) (logged in `## Formalization Notes` §1).
- **Section 5.1 (`StabilityDFE.lean`)**: Formalizes Theorem 4 (Fréchet derivative at $E_0$, characteristic polynomial factorization $(\lambda + \mu)(\lambda^3 + a_1 \lambda^2 + a_2 \lambda + a_3)$, positivity of $a_1, a_2, a_3$ and the cubic Routh–Hurwitz determinant $a_1 a_2 - a_3$ when $R_0 < 1$, Hurwitz stability of $J(E_0)$, and local asymptotic stability of $E_0$).
- **Section 5.2 (`StabilityEndemic.lean`, `DFEInstability.lean`)**: Formalizes Lemma 1 (Descartes' Rule of Signs), Theorem 5 Part 1 (existence of a positive eigenvalue, Hurwitz instability of $J(E_0)$, and nonlinear Lyapunov and local asymptotic instability of $E_0$ when $R_0 > 1$), and Theorem 5 Part 2 (Fréchet derivative at $E_1$, explicit quartic characteristic polynomial $\lambda^4 + p_1 \lambda^3 + p_2 \lambda^2 + p_3 \lambda + p_4$ matching Eqs. (5.6)–(5.14), a counterexample `endemic_charpoly_not_four_real_roots_counterexample` to the intermediate prose deduction that $p_1, p_2, p_3, p_4 > 0$ implies four real roots, and a complete proof of Theorem 5 Part 2 via the quartic Routh–Hurwitz criterion `endemic_routhHurwitz_of_R0_gt_one` and `endemic_locallyAsymptoticallyStable_of_R0_gt_one`; see `## Formalization Notes` §2).
- **Sections 6–8 (`OptimalControl.lean`, `OptimalControlExistence.lean`, `OptimalControlPMP.lean`)**: Formalizes the control-affine decomposition of system (6.1), Carathéodory trajectory existence and uniqueness (`existsUnique_controlled_trajectory`), the Fleming–Rishel conditions (C1)–(C4), Lemma 2 (`exists_optimal_control` proving existence of an optimal control pair $(u^*, x^*)$), and Theorem 6 (`controlHamiltonian_eq`, `hasGradientAt_controlHamiltonian_state_eq_neg_adjointVectorField`, `existsUnique_adjoint_solution`, `optimal_control_characterization_iff`, `optimal_control_pontryagin_system`, full nonlinear Pontryagin necessary conditions `optimal_control_necessary_conditions`, and combined existence plus characterization `exists_optimal_control_with_adjoint_and_characterization`).
- **Sections 9–10 (`StabilityDFE.lean`, `StabilityEndemic.lean`)**: Section 9 illustrates Theorems 4, 5, and 6 numerically on the parameter sets of Table 1 and Table 2 (Figures 1–7); we verify the analytical equilibrium coordinates, reproduction-number thresholds $R_0 < 1$ and $R_0 > 1$, and local asymptotic stability claims for both Table 1 (`table1_dfe_locallyAsymptoticallyStable`) and Table 2 (`table2_endemic_locallyAsymptoticallyStable_u1_09` and `table2_endemic_locallyAsymptoticallyStable_u1_0`). Numerical simulation plots (Figures 1–7) and Section 10 concluding remarks are illustrative/prose and contain no additional formal claims.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2304_08251/Defs.lean` | Core compartmental state, vector field, equilibrium, $R_0$, and optimal control definitions |
| `Papers/arxiv_2304_08251/Positivity.lean` | Section 3.1 (Theorem 1) and Section 3.2 (Theorem 2) |
| `Papers/arxiv_2304_08251/Equilibria.lean` | Section 4 (Theorem 3, next-generation matrices, and Eq. (4.11) formalization note analysis) |
| `Papers/arxiv_2304_08251/StabilityDFE.lean` | Section 5.1 (Theorem 4: local asymptotic stability of $E_0$) and Section 9 Table 1 |
| `Papers/arxiv_2304_08251/StabilityEndemic.lean` | Section 5.2 (Lemma 1, Theorem 5: spectral instability of $E_0$ and local asymptotic stability of $E_1$) and Section 9 Table 2 |
| `Papers/arxiv_2304_08251/DFEInstability.lean` | Section 5.2 (Theorem 5 Part 1: nonlinear Lyapunov and local asymptotic instability of $E_0$ when $R_0 > 1$) |
| `Papers/arxiv_2304_08251/OptimalControl.lean` | Sections 6 and 8 (control-affine decomposition, invariant strip, Hamiltonian, adjoint ODE, and pointwise projection optimality) |
| `Papers/arxiv_2304_08251/OptimalControlExistence.lean` | Section 7 (controlled Carathéodory trajectory existence/uniqueness, Fleming–Rishel conditions (C1)–(C4), and Lemma 2) |
| `Papers/arxiv_2304_08251/OptimalControlPMP.lean` | Section 8 (Theorem 6 full nonlinear Pontryagin Maximum Principle necessary conditions and combined Lemma 2 + Theorem 6) |
| `Papers/arxiv_2304_08251/` | Top-level umbrella re-exporting all modules |

## Source-to-Lean Fidelity Table

| Source Item | Source Location | Informal Statement Summary | Lean Declaration | Carrier / Type | Proof Status | Notes |
|:--- |:--- |:--- |:--- |:--- |:--- |:--- |
| Eqs. (2.1), (2.2), (2.3) | `Corr_paper_ODE.tex:94-153` | Autonomous HIV/AIDS compartmental system for $(S, I_1, I_2, A)$ with force of infection $\beta_m(t)$ and total population $N = S + I_1 + I_2 + A$ | `Papers.arxiv_2304_08251.totalPop`, `Papers.arxiv_2304_08251.infectionForce`, `Papers.arxiv_2304_08251.hivVectorField` | `EuclideanSpace ℝ (Fin 4)` | Verified | Coordinates $0, 1, 2, 3$ correspond to $S, I_1, I_2, A$ |
| Theorem 1 (Section 3.1) | `Corr_paper_ODE.tex:162-205` | Non-negativity and strict positivity of solutions $(S(t), I_1(t), I_2(t), A(t))$ for $t \ge 0$ given non-negative/positive initial data | `Papers.arxiv_2304_08251.positivity_of_solutions`, `Papers.arxiv_2304_08251.strict_positivity_of_solutions` | `ℝ → EuclideanSpace ℝ (Fin 4)` | Verified | Proved via integrating-factor lower bounds (Eqs. (3.1), (3.3)–(3.4)) |
| Theorem 2 (Section 3.2) & Eqs. (3.8)–(3.10) | `Corr_paper_ODE.tex:209-268` | Total population bound $N(t) \le \frac{Q_0}{\mu} + (N(0) - \frac{Q_0}{\mu})e^{-\mu t}$, asymptotic bound $\frac{Q_0}{\mu}$, and positive invariance of $\Upsilon$ | `Papers.arxiv_2304_08251.totalPop_le_exp_bound`, `Papers.arxiv_2304_08251.tendsto_totalPop_upper_bound`, `Papers.arxiv_2304_08251.feasibleRegion_positivelyInvariant` | `Set (EuclideanSpace ℝ (Fin 4))` | Verified | Uses `TauCeti.le_mul_exp_integral_of_deriv_le_mul` |
| Eqs. (4.9)–(4.12) | `Corr_paper_ODE.tex:355-408` | Disease-free equilibrium $E_0$, next-generation matrices $F(E_0)$ and $V(E_0)$, inverse $V(E_0)^{-1}$, and basic reproduction number $R_0 = \zeta_1 + \zeta_2 + \zeta_3 + \zeta_4$ | `Papers.arxiv_2304_08251.diseaseFreeEq`, `Papers.arxiv_2304_08251.nextGenF`, `Papers.arxiv_2304_08251.nextGenV`, `Papers.arxiv_2304_08251.nextGenVInv`, `Papers.arxiv_2304_08251.basicReprodNumber`, `Papers.arxiv_2304_08251.charpoly_nextGenF_mul_nextGenVInv` | `Matrix (Fin 3) (Fin 3) ℝ` | Verified | Includes counterexample `nextGenVInvPaper_mul_ne_one_when_theta_ne_delta` for printed row-3 cofactors in Eq. (4.11); see `## Formalization Notes` §1 |
| Theorem 3 (Section 4) & Eqs. (4.1)–(4.8) | `Corr_paper_ODE.tex:275-409` | Existence/uniqueness of $E_0$ for $R_0 \le 1$ and unique positive endemic equilibrium $E_1 = (S^*, I_1^*, I_2^*, A^*)$ when $R_0 > 1$ | `Papers.arxiv_2304_08251.unique_nonneg_equilibrium_of_R0_le_one`, `Papers.arxiv_2304_08251.endemicEq_is_pos_equilibrium_of_R0_gt_one`, `Papers.arxiv_2304_08251.equilibria_classification_of_R0_gt_one` | `EuclideanSpace ℝ (Fin 4)` | Verified | Full bi-directional equilibrium classification |
| Theorem 4 & Eqs. (5.1)–(5.4) | `Corr_paper_ODE.tex:419-510` | Local asymptotic stability of the disease-free equilibrium $E_0$ when $R_0 < 1$ via cubic Routh–Hurwitz criterion | `Papers.arxiv_2304_08251.hasFDerivAt_hivVectorField_diseaseFreeEq`, `Papers.arxiv_2304_08251.jacobianDFE_charpoly_eq`, `Papers.arxiv_2304_08251.dfeCharCoeffA1_pos`, `Papers.arxiv_2304_08251.dfeCharCoeffA2_pos`, `Papers.arxiv_2304_08251.dfeCharCoeffA3_pos`, `Papers.arxiv_2304_08251.dfeCharCoeff_a1_mul_a2_sub_a3_pos`, `Papers.arxiv_2304_08251.isHurwitzStable_jacobianDFE_of_R0_lt_one`, `Papers.arxiv_2304_08251.dfe_locallyAsymptoticallyStable_of_R0_lt_one` | `ODE.IsLocallyAsymptoticallyStable` | Verified | Connects `Matrix.IsHurwitzStable` to nonlinear local asymptotic stability |
| Lemma 1 (Section 5.2) | `Corr_paper_ODE.tex:534-549` | Descartes' Rule of Signs for real polynomials | `Papers.arxiv_2304_08251.descartes_rule_of_signs`, `Papers.arxiv_2304_08251.descartes_unique_pos_root_of_signVariations_eq_one` | `Polynomial ℝ` | Verified | Derived from `Polynomial.descartes_rule_of_signs_of_isRealClosed` |
| Theorem 5 & Eqs. (5.6)–(5.14) | `Corr_paper_ODE.tex:554-684` | Instability of $E_0$ and local asymptotic stability of the endemic equilibrium $E_1$ when $R_0 > 1$ | `Papers.arxiv_2304_08251.exists_pos_eigenvalue_jacobianDFE_of_R0_gt_one`, `Papers.arxiv_2304_08251.not_isHurwitzStable_jacobianDFE_of_R0_gt_one`, `Papers.arxiv_2304_08251.dfe_not_isLyapunovStable_of_R0_gt_one`, `Papers.arxiv_2304_08251.dfe_not_isLocallyAsymptoticallyStable_of_R0_gt_one`, `Papers.arxiv_2304_08251.hasFDerivAt_hivVectorField_endemicEq`, `Papers.arxiv_2304_08251.jacobianEndemic_charpoly_eq`, `Papers.arxiv_2304_08251.endemic_routhHurwitz_of_R0_gt_one`, `Papers.arxiv_2304_08251.isHurwitzStable_jacobianEndemic_of_R0_gt_one`, `Papers.arxiv_2304_08251.endemic_locallyAsymptoticallyStable_of_R0_gt_one` | `ODE.IsLyapunovStable`, `ODE.IsLocallyAsymptoticallyStable` | Verified | Includes nonlinear Lyapunov instability of $E_0$, counterexample `endemic_charpoly_not_four_real_roots_counterexample` to the intermediate 4-real-roots deduction, and full quartic Routh–Hurwitz proof; see `## Formalization Notes` §2 |
| System (6.1) & Eqs. (6.3)–(6.4) | `Corr_paper_ODE.tex:689-737` | Three-control HIV/AIDS system, quadratic objective functional $J(u_1, u_2, u_3)$, admissible control set $U$, and control-affine decomposition | `Papers.arxiv_2304_08251.controlledHivField`, `Papers.arxiv_2304_08251.controlObjective`, `Papers.arxiv_2304_08251.admissibleControlSet`, `Papers.arxiv_2304_08251.controlledHivField_eq_controlAffine` | `EuclideanSpace ℝ (Fin 4)` | Verified | Control box $[0, 1]^3$ and Lebesgue-measurable controls |
| Lemma 2 (Section 7) & Conditions (C1)–(C4) | `Corr_paper_ODE.tex:740-805` | Controlled trajectory well-posedness, Fleming–Rishel conditions (C1)–(C4), and existence of an optimal control pair $(u^*, x^*)$ minimizing $J(u_1, u_2, u_3)$ on $U$ | `Papers.arxiv_2304_08251.existsUnique_controlled_trajectory`, `Papers.arxiv_2304_08251.flemingRishel_C1_nonempty`, `Papers.arxiv_2304_08251.flemingRishel_C2_convex_compact_closed`, `Papers.arxiv_2304_08251.flemingRishel_C3_controlAffine_bounded`, `Papers.arxiv_2304_08251.flemingRishel_C4_convex_coercive`, `Papers.arxiv_2304_08251.exists_optimal_control` | `ℝ → (Fin 3 → ℝ)` | Verified | Proved via Carathéodory ODE well-posedness and control-affine weak-$L^2$ / Arzelà–Ascoli trajectory compactness |
| Theorem 6 (Section 8) & Eqs. (8.1)–(8.6) | `Corr_paper_ODE.tex:807-874` | Pontryagin Hamiltonian $H$ (Eq. (8.1)), adjoint differential system (8.2), transversality condition $\lambda(T) = 0$ (Eq. (8.3)), and projected optimality characterization (8.4)–(8.6) | `Papers.arxiv_2304_08251.controlHamiltonian_eq`, `Papers.arxiv_2304_08251.hasGradientAt_controlHamiltonian_state_eq_neg_adjointVectorField`, `Papers.arxiv_2304_08251.existsUnique_adjoint_solution`, `Papers.arxiv_2304_08251.optimal_control_characterization_iff`, `Papers.arxiv_2304_08251.optimal_control_pontryagin_system`, `Papers.arxiv_2304_08251.optimal_control_necessary_conditions`, `Papers.arxiv_2304_08251.exists_optimal_control_with_adjoint_and_characterization` | `EuclideanSpace ℝ (Fin 4)` | Verified | Includes coordinate partial derivatives `hasDerivAt_controlHamiltonian_coord_zero`..`three` and full nonlinear PMP proof |
| Table 1 & Table 2 (Section 9) | `Corr_paper_ODE.tex:876-978` | Analytical verification of DFE stability for Table 1 parameters ($R_0 < 1$) and endemic stability for Table 2 parameters ($R_0 > 1$) | `Papers.arxiv_2304_08251.table1_dfe_locallyAsymptoticallyStable`, `Papers.arxiv_2304_08251.table2_endemic_locallyAsymptoticallyStable_u1_09`, `Papers.arxiv_2304_08251.table2_endemic_locallyAsymptoticallyStable_u1_0` | `ODE.IsLocallyAsymptoticallyStable` | Verified | Exact rational parameter evaluations matching Table 1 and Table 2 |

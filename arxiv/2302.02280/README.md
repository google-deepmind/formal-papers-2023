# Assessing the Impact of Mutations and Horizontal Gene Transfer on the AMR Control: A Mathematical Model

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, theorems, appendices, stability
regions, and *Escherichia coli* parameter regimes of `arXiv:2302.02280v2`, verified under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies and minor algebraic/typographical notes encountered
while formalizing the compiled LaTeX source `Main.tex` of `arXiv:2302.02280v2` under standard Lean
axioms. Each item cites its exact location in `Main.tex` and links to the corresponding compiling
counterexample (satisfying all standing biological positivity assumptions and $\beta_R \le \beta_S$)
and amended theorem in `namespace Papers.arxiv_2302_02280`.

---

### 1. Theorem 2 (Section 3.1, `Main.tex` line 317) — Case 2 ($h_1 = 1,\; 0 < h_2 < 1$) Upper Threshold Condition

- **Compiled source statement**: Condition 2 of Theorem 2 states that $\mathbf{P}^* = (x^*, y^*)$
  exists in $\Omega$ if $R_s > 1$, $h_1 = 1$, $0 < h_2 < 1$, and $h_{r2}(R_s - 1) + R_r - R_s > 0$.
- **Mathematical note**: When $h_1 = 1$, $h_{r1} = 0$ and $a_0 = 0$, so the quadratic equation
  $-a_2 y^2 + a_1 y + a_0 = 0$ has positive root $y^* = a_1 / a_2 > 0$ precisely when
  $a_1 = h_{r2}(R_s - 1) + R_r - R_s > 0$. However, membership $\mathbf{P}^* \in \Omega$ with
  $x^* > 0$ also requires $y^* < y_{\max}$, which by Appendix A.2 is
  equivalent to $p(y_{\max}) < 0$, i.e., $R_r(h_s + 1) < h_s + R_s$ (as included in Condition 1).
- **Counterexample and formalization**:
  - `theorem2_case2_counterexample` (`Equilibria.lean`): exhibits positive parameters satisfying
    $\beta_R \le \beta_S$ ($\beta_S = 4,\; \beta_R = 7/2,\; \bar{\alpha} = \Lambda = \bar{\gamma} =
    \bar{q} = a = K = 1,\; h_1 = 1,\; h_2 = 1/2$) for which $R_s = 2 > 1$ and
    $h_{r2}(R_s - 1) + R_r - R_s = 2 > 0$, yet $\mathbf{P}^* = (-17/2, 8) \notin \Omega$ and no
    equilibrium with $x > 0,\; y > 0$ exists in $\Omega$.
  - `eqPStar_case2_iff` (`Equilibria.lean`): proves that at $h_1 = 1,\; 0 < h_2 < 1$, $\mathbf{P}^*$
    is a strictly positive equilibrium in $\Omega$ if and only if $R_s > 1$,
    $h_{r2}(R_s - 1) + R_r - R_s > 0$, and $R_r(h_s + 1) < h_s + R_s$. (At $h_1 = 1$ with $R_s > 1$,
    the invariant $x$-axis also carries the sensitive-only boundary equilibrium
    `eqPSensitive = ((R_s - 1)/R_s, 0)`, illustrated in `four_equilibria_h1_eq_one_witness`.)

---

### 2. Theorem 2 (Section 3.1, `Main.tex` line 319) — Boundary Case $h_2 = 1$ Sign in $y^*$ and Threshold Condition

- **Compiled source statement**: The final sentence of Theorem 2 states that when $h_2 = 1$,
  $y^* = a_0 / a_1$ provides an equilibrium in $\Omega$ provided $R_s > 1$, $0 < h_1 < 1$, and
  $-h_{r1} q (R_s + h_s) + R_r - R_s > 0$.
- **Mathematical note**: At $h_2 = 1$, $h_{r2} = h_s = 0$ and $a_2 = 0$, so Eq. (13)
  ($-a_2 y^2 + a_1 y + a_0 = 0$) reduces to $a_1 y + a_0 = 0$, whose root is $y^* = -a_0 / a_1$
  rather than $a_0 / a_1$. Since $a_0 = h_{r1} q (R_s - 1) > 0$ when $0 < h_1 < 1$ and $R_s > 1$,
  positivity $y^* > 0$ requires $a_1 = -h_{r1} q (R_s + h_s) + R_r - R_s < 0$, and the upper bound
  $y^* < y_{\max} = (R_s - 1)/R_s$ simplifies algebraically to $R_r < R_s$ (which already implies
  $a_1 < 0$).
- **Counterexample and formalization**:
  - `theorem2_h2_eq_one_counterexample` (`Equilibria.lean`): exhibits positive parameters satisfying
    $\beta_R \le \beta_S$ ($\beta_S = 5,\; \beta_R = 9/2,\; \bar{\alpha} = 2,\; \Lambda =
    \bar{\gamma} = \bar{q} = a = K = 1,\; h_1 = 1/2,\; h_2 = 1$) satisfying all printed hypotheses
    where $(x(a_0/a_1), a_0/a_1)$ is not an equilibrium and no equilibrium in $\Omega$ with $x > 0$
    exists.
  - `coexistence_h2_eq_one_iff` (`Equilibria.lean`): proves that for $0 < h_1 < 1$, $h_2 = 1$, and
    $R_s > 1$, an equilibrium in $\Omega$ with $x > 0$ exists if and only if $R_r < R_s$, uniquely
    given by $y^* = -a_0 / a_1 > 0$.

---

### 3. Theorem 3(1) (Section 3.2, `Main.tex` line 411) — Boundary Regime $R_s \le 1,\; R_r \le 1$ Relative to $\Omega$

- **Compiled source statement**: Part 1 of Theorem 3 states that $\mathbf{P}_0 = (0, 0)$ is locally
  asymptotically stable (*LAS*) in $\Omega$ if and only if $R_s < 1$ and $R_r < 1$.
- **Mathematical note**: In ambient $\mathbb{R}^2$, $\mathbf{P}_0$ is indeed locally asymptotically
  stable if and only if $R_s < 1$ and $R_r < 1$ (since quadratic logistic terms allow small negative
  perturbations outside $\Omega$ to grow when $R_s = 1$ or $R_r = 1$). Restricted to trajectories
  within the positively invariant biological simplex $\Omega$, however, nonlinear logistic damping
  renders $\mathbf{P}_0$ locally asymptotically stable throughout the closed threshold rectangle
  $R_s \le 1$ and $R_r \le 1$ (proved via a cubic-linear Lyapunov function $V(x, y) = A x + y^3$).
- **Counterexample and formalization**:
  - `isLocallyAsymptoticallyStable_eqP0_iff` (`Stability.lean`): proves the ambient $\mathbb{R}^2$
    equivalence $\text{LAS}(\mathbf{P}_0) \iff R_s < 1 \land R_r < 1$.
  - `theorem3_part1_omegaRegion_counterexample` (`Stability.lean`): exhibits positive parameters
    with $\beta_R \le \beta_S$, $R_s = 2/7 < 1$, and $R_r = 1$ for which $\mathbf{P}_0$ is locally
    asymptotically stable relative to $\Omega$ (`IsLocallyAsymptoticallyStableIn ... omegaRegion
    eqP0`), though unstable in ambient $\mathbb{R}^2$.
  - `isLocallyAsymptoticallyStableIn_omegaRegion_eqP0_iff` (`Stability.lean`): proves the exact
    relative equivalence $\text{LAS}_{\Omega}(\mathbf{P}_0) \iff R_s \le 1 \land R_r \le 1$.

---

### 4. Theorem 4 (Section 4, `Main.tex` line 632) and Minor Appendix Typographical Notes

- **Terminal transversality time argument (`Main.tex` line 632 vs. Appendix A.3 lines 905–906)**:
  - Line 632 of Theorem 4 writes "with transversality condition $\lambda_i(t) = 0$ for $i = 1, 2$"
    (lowercase $t$), whereas Appendix A.3 (lines 905–906) writes the free-endpoint terminal
    condition $\lambda_1(T) = 0,\; \lambda_2(T) = 0$.
  - `theorem4_all_t_transversality_counterexample` (`OptimalControl.lean`) verifies that for any
    horizon $T > 0$ and cost weight $c > 0$, $\lambda(t) \equiv (0, 0)$ on $[0, T]$ cannot solve
    the adjoint system Eq. (21) because $\dot{\lambda}_2 = -c \ne 0$ when $\lambda_1 = \lambda_2 = 0$;
    `pontryagin_necessary_amrOptimalControl` and `exists_optimal_amrControl` establish Theorem 4
    with the terminal condition $\lambda(T) = (0, 0)$ of Appendix A.3.
- **Minor proof-prose notes (not affecting main theorem statements)**:
  - In Appendix A.3 (`Main.tex` line 907), the display writes $H = \max_{h_i \in \mathcal{U}} H$
    before solving $\partial H / \partial \mathbf{h}^\star = 0$ to obtain Eq. (22). Under the
    positive running-cost convention of Eq. (20) with $w_2, b_2 > 0$, Eq. (22) uniquely *minimizes*
    $H$ over $[0, 1]^2$ rather than maximizing it (`isUniqueMinOn_amrHamiltonian_controls`,
    `appendixA3_max_vs_min_hamiltonian_counterexample`).
  - In Section 4 (`Main.tex` line 595), the control Hessian of $(w_1 + w_2 h_1) h_1 +
    (b_1 + b_2 h_2) h_2$ is $\mathrm{diag}(2 w_2, 2 b_2)$ (`hessian_amrCostIntegrand_controls`),
    which has the same strict positivity for $w_2, b_2 > 0$ as $\mathrm{diag}(w_2, b_2)$.
  - In Appendix A.1 (`Main.tex` lines 856–857), $f_2(x, 0) = (1 - h_1) q x$ is strictly positive on
    $0 < x < 1$ when $h_1 < 1$ (`amrDimlessField_blue_snd_pos`) and vanishes so that the $x$-axis is
    invariant at $h_1 = 1$ (`xAxis_isPositivelyInvariant_of_h1_eq_one`) rather than $h_1 = 0$; Lemma
    1 itself holds unconditionally for all $h_1 \in [0, 1]$.

## Source & Attribution

- **Title**: *Assessing the Impact of Mutations and Horizontal Gene Transfer on the AMR Control: A Mathematical Model*
- **Author(s)**: Alissen Peterson, Jhoana P. Romero-Leiton, Pablo Aguirre, Kamal R. Acharya, Bouchra Nasri
- **Copyright**: Copyright © 2023 Alissen Peterson, Jhoana P. Romero-Leiton, Pablo Aguirre, Kamal R. Acharya, Bouchra Nasri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02280 (`arXiv:2302.02280v2`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical results in `arXiv:2302.02280v2` are proved unconditionally under standard Lean
axioms, with zero external megatheorem axioms and zero unproved conjecture hypotheses:

- **Section 2 & Section 3 (`ModelAndInvariance.lean`)**:
  - Dimensional sensitive–resistant bacterial ODE system (Eq. (1)), quadratic intervention cost
    functional $J[h_1, h_2]$, and Lebesgue-measurable admissible controls $\mathcal{U}$ on $[0, T]$
    taking values in $[0, 1]$ (`admissibleControls`, bridged to `ODE.IsAdmissibleControlOn`).
  - Nondimensionalization change of variables and trajectory equivalence (Eqs. (2)–(4)).
  - **Lemma 1 & Appendix A.1**: inward-pointing boundary normal analysis and global forward
    positivity/trapping of the biological simplex $\Omega = \{(x, y) \in \mathbb{R}^2: x \ge 0,\;
    y \ge 0,\; x + y \le 1\}$ (`omegaRegion_isPositivelyInvariant`,
    `existsUnique_globalForwardODESol_omegaRegion`), plus Carathéodory existence, uniqueness, and
    simplex invariance $\Delta_K$ on $[0, T]$ for measurable controls (`existsUnique_caratheodory_dimSimplex`).
- **Section 3.1 & Appendix A.2 (`Equilibria.lean`)**:
  - Epidemiological thresholds $(R_r, R_s, h_s, h_{r1}, h_{r2})$ (Eq. (5)) and equivalence of the
    threshold ODE representation Eq. (6) with Eq. (4) (`amrThresholdField_eq_amrDimlessField` for
    $h_2 \ne 1$, where $h_s \ne 0$).
  - **Theorem 2 & Appendix A.2**: trivial equilibrium $\mathbf{P}_0 = (0, 0)$, resistant-only
    equilibrium $\mathbf{P}_1 = (0, (R_r - 1)/R_r)$ ($R_r > 1$), interior coexistence equilibrium
    $\mathbf{P}^* = (x^*, y^*)$ via the quadratic $p(y) = -a_2 y^2 + a_1 y + a_0$ and identity
    $p(y_{\max}) < 0 \iff R_r(h_s + 1) < h_s + R_s$ (`eqPStar_isEquilibrium_case1`), exhaustive
    classification of equilibria in $\Omega$ (`amrDimlessField_eq_zero_mem_omegaRegion_iff`), and
    sharp boundary characterizations and counterexamples for Case 2 ($h_1 = 1$) and $h_2 = 1$ (see
    `## Formalization Notes`).
- **Section 3.2 & Section 5 (`Stability.lean`, `StabilityRegions.lean`)**:
  - **Theorem 3**: planar Jacobian matrices at $\mathbf{P}_0$, $\mathbf{P}_1$, and $\mathbf{P}^*$
    (Eqs. (15)–(21)), trace-determinant Hurwitz analysis, local asymptotic stability in ambient
    $\mathbb{R}^2$ and relative to $\Omega$ (`isLocallyAsymptoticallyStable_eqP0_iff`,
    `isLocallyAsymptoticallyStableIn_omegaRegion_eqP0_iff`, `isLocallyAsymptoticallyStable_eqP1`,
    `isLocallyAsymptoticallyStable_eqPStar`), and formalization of the five qualitative parameter
    regions $\mathbf{R}_1$–$\mathbf{R}_5$ of Table 2 together with concrete Section 5 *E. coli*
    surveillance parameter witnesses (Tables 3–6).
- **Section 4 & Appendix A.3 (`OptimalControl.lean`)**:
  - Verification of Filippov–Cesari existence hypotheses (i)–(iii), Pontryagin Hamiltonian $H$
    (Eq. (20)), backward adjoint ODE system (Eq. (21)), and unique box-clamped quadratic minimizers
    (Eq. (22)).
  - **Theorem 4 & Appendix A.3**: Pontryagin necessary conditions for arbitrary measurable optimal
    controls (`pontryagin_necessary_amrOptimalControl`) and global existence of continuous optimal
    controls $(h_1^*, h_2^*) \in \mathcal{U} \times \mathcal{U}$ with classically differentiable
    ($C^1$ on $[0, T]$) state $(S^*, R^*)$ and costate $(\lambda_1, \lambda_2)$ satisfying terminal
    transversality $\lambda(T) = (0, 0)$ and Eq. (22) at every $t \in [0, T]$
    (`exists_optimal_amrControl`), specialized to non-trivial equilibrium initial states and
    Southern Europe amoxicillin *E. coli* parameters (`witness_southEurope_amoxicillin_optimalControl`).
  - Empirical numerical trajectory plots in Section 5 (Figures 3–7) are represented analytically via
    the corresponding parameter-regime equilibrium, stability, and optimal-control theorems rather
    than floating-point numerical integration plots.

## Module Structure

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2302_02280/` | Umbrella module re-exporting all formalization modules |
| `Papers/arxiv_2302_02280/ModelAndInvariance.lean` | Section 2 model, Section 3 nondimensionalization, Lemma 1 & Appendix A.1 trapping, Carathéodory well-posedness |
| `Papers/arxiv_2302_02280/Equilibria.lean` | Thresholds, Eq. (6), Theorem 2, Appendix A.2, and boundary equilibrium characterizations & counterexamples |
| `Papers/arxiv_2302_02280/Stability.lean` | Jacobian linearization, relative stability in $\Omega$, Theorem 3, and boundary $\Omega$-stability characterization |
| `Papers/arxiv_2302_02280/StabilityRegions.lean` | Table 2 stability regions $\mathbf{R}_1$–$\mathbf{R}_5$ and Section 5 *E. coli* parameter witnesses |
| `Papers/arxiv_2302_02280/OptimalControl.lean` | Section 4 Properties (i)–(iii), Eqs. (20)–(22), Theorem 4 & Appendix A.3, and *E. coli* optimal control witness |
| `## Formalization Notes` | Statement discrepancies and formalization notes for `arXiv:2302.02280v2` |

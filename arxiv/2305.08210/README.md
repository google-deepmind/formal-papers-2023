# Mathematical Analysis of Autonomous and Nonautonomous Hepatitis B Virus Transmission Models (`arXiv:2305.08210v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization (under standard Lean axioms) of the mathematical definitions, lemmas, and theorems of **Abdallah Alsammani**, *"Mathematical Analysis of Autonomous and Nonautonomous Hepatitis B Virus Transmission Models"*, `arXiv:2305.08210v1`. All declarations are isolated inside `namespace Papers.arxiv_2305_08210.HBV`.

## Formalization Notes

The notes below record statement and algebraic discrepancies encountered while formalizing **Abdallah Alsammani**, *"Mathematical Analysis of Autonomous and Nonautonomous Hepatitis B Virus Transmission Models"*, `arXiv:2305.08210v1` (`Main.tex`), together with the corresponding Lean 4 counterexamples (all constructed on genuine positive parameter records and trajectories in $\mathbb{R}_+^3$) and amended theorems. Every Lean declaration cited below lives inside `namespace Papers.arxiv_2305_08210.HBV` (abbreviated `HBV.*` below) and is proved under standard Lean axioms.

---

### 1. Boundary vs. Strictly Positive Trajectories in Lemma 1 (`Main.tex`, lines 154–156)

- **Compiled source statement (`arXiv:2305.08210v1`, §2.1, Lemma 1)**: For any initial value $(x(t_0), y(t_0), z(t_0)) \in \mathbb{R}_+^3 = \{x \ge 0, y \ge 0, z \ge 0\}$, the solution $(x(t), y(t), z(t))$ is positive for all $t \in [t_0, t_0 + T_{\max})$.
- **Note**: On the disease-free axis $(x_0, 0, 0) \in \mathbb{R}_+^3$ (for instance at the disease-free equilibrium $(\Lambda/\mu_1, 0, 0)$), $y(t) = 0$ and $z(t) = 0$ for all $t \ge t_0$, so strict positivity of all three coordinates requires strictly positive initial data $(x_0, y_0, z_0) \in (0, \infty)^3$, whereas general initial data in $\mathbb{R}_+^3$ guarantee nonnegativity $(x(t), y(t), z(t)) \in \mathbb{R}_+^3$ (with $x(t) > 0$ for $t > t_0$ since $\Lambda > 0$). Note that §4.3 Lemma 3 (`Main.tex`, line 493) states the corresponding nonautonomous property as *non-negative*.
- **Lean counterexample & amended theorems** (`Papers/arxiv_2305_08210/LocalAndPositivity.lean`, `Papers/arxiv_2305_08210/GlobalWellPosedness.lean`):
  - Counterexample & boundary invariance witness: `HBV.counterexample_lemma1_boundary_zero` and `HBV.autoSol_dfe` (`autoSol P t₀ (mkState (P.Λ / P.μ₁) 0 0) t = mkState (P.Λ / P.μ₁) 0 0`).
  - Amended statements: `HBV.autoSol_mem_nonnegOrthant_Ico`, `HBV.autoSol_mem_nonnegOrthant` (forward invariance of `ODE.nonnegOrthant (Fin 3)` and $x(t) > 0$ for $t > t_0$), and `HBV.autoSol_pos_of_pos_init_Ico`, `HBV.autoSol_pos_of_pos_init` (strict positivity of all three coordinates when $x_0, y_0, z_0 > 0$).

---

### 2. Omitted Production Factor $p$ in the Free-Virus Upper Bound (`Main.tex`, lines 204–209)

- **Compiled source statement (`arXiv:2305.08210v1`, §2.1, Theorem 2 — Global Existence)**: States the bound
  $$0 \le z(t) \le e^{\mu_3(t - t_0)} z_0 + (1 - \varepsilon) M \left(\frac{1 - e^{-\mu_3(t - t_0)}}{\mu_3}\right), \qquad M = \max\left\{x_0 + y_0,\, \frac{\Lambda}{\min(\mu_1, \mu_2)}\right\}.$$
- **Note**: Integrating $\dot{z} = (1 - \varepsilon) p y - \mu_3 z$ with $y(t) \le M$ yields the inhomogeneous coefficient $(1 - \varepsilon) p M$ (and decaying homogeneous factor $e^{-\mu_3(t - t_0)} z_0$). Omitting $p$ allows $z(t)$ to exceed the printed right-hand side whenever $p > 1$ and $z_0 = 0, y_0 > 0$.
- **Lean counterexample & amended theorems** (`Papers/arxiv_2305_08210/GlobalWellPosedness.lean`):
  - Counterexample: `HBV.counterexample_paper_z_bound_missing_p` ($\Lambda = \mu_1 = \mu_2 = \mu_3 = \beta = q = 1$, $\eta = \varepsilon = 1/2$, $p = 10$, $u_0 = (0, 1, 0)$).
  - Amended theorems: `HBV.isAutoSolOnIco_z_le` and `HBV.autoSol_z_le` (with factor `P.effProd = (1 - P.ε) * P.p` and decaying homogeneous term `Real.exp (-P.μ₃ * (t - t₀)) * u₀ 2`).

---

### 3. Printed Endemic Equilibrium Formula (`Main.tex`, line 242 and lines 410–416, Eq. (25))

- **Compiled source statement (`arXiv:2305.08210v1`, §3.1 item 2 & §3.5 Eq. (25))**: Lists the endemic equilibrium as
  $$\bar{x} = \frac{\mu_1 \mu_3 (\mu_2 + p)}{q \beta \mu_2 (1 - \eta)(1 - \varepsilon)}, \quad \bar{y} = \frac{\Lambda}{\mu_2} - \bar{x}, \quad \bar{z} = \frac{q \Lambda (1 - \varepsilon)}{\mu_2 \mu_3} - \frac{\mu_1 (\mu_2 + p)}{\beta \mu_2 (1 - \eta)}.$$
- **Note**: Solving $\dot{x} = \dot{y} = \dot{z} = 0$ in Eq. (1) requires $(1 - \varepsilon) p \bar{y} = \mu_3 \bar{z}$, $(1 - \eta)\beta \bar{x} \bar{z} = (\mu_2 + q)\bar{y}$, and $\Lambda = \mu_1 \bar{x} + \mu_2 \bar{y}$, which uniquely determines the non-trivial equilibrium
  $$\bar{x} = \frac{\mu_3(\mu_2 + q)}{(1 - \eta)(1 - \varepsilon)\beta p}, \quad \bar{y} = \frac{\Lambda - \mu_1 \bar{x}}{\mu_2}, \quad \bar{z} = \frac{(1 - \varepsilon) p \bar{y}}{\mu_3}.$$
  The printed formula interchanges $p$ and $q$ and misplaces $\mu_1/\mu_2$, so it does not satisfy $f(\bar{x}, \bar{y}, \bar{z}) = 0$.
- **Lean counterexample & amended theorems** (`Papers/arxiv_2305_08210/Equilibria.lean`):
  - Counterexample: `HBV.counterexample_paperEndemicEq_not_equilibrium`.
  - Amended definitions & classification: `HBV.endemicEq`, `HBV.autoField_endemicEq`, `HBV.endemicEq_pos_iff` ($\bar{x}, \bar{y}, \bar{z} > 0 \iff R_0 > 1$), and `HBV.autoField_eq_zero_iff` (complete classification of equilibria in $\mathbb{R}^3$).

---

### 4. Disease-Free Jacobian Matrix and Basic Reproduction Number $R_0$ (`Main.tex`, lines 263–274 and line 397)

- **Compiled source statements (`arXiv:2305.08210v1`, §3.2.1 & §3.4)**:
  1. Eq. (7) (lines 263–269) prints $J(x_0, y_0, z_0)$ with $0$ in entries $(1, 3)$ and $(2, 3)$.
  2. Eq. (8) (line 272) defines $R_0 = \frac{(1 - \eta)\beta (\Lambda / \mu_1)}{\mu_2 + q}$, while line 397 defines $R_0 = \frac{\Lambda \beta p (1 - \varepsilon)(1 - \eta)}{\mu_1 \mu_2 (\mu_1 + (1 - \varepsilon)p)}$, and line 274 states that the disease-free equilibrium is locally asymptotically stable if $R_0 < 1$ and unstable if $R_0 > 1$.
- **Note**: Evaluating $J(x, y, z)$ from Eq. (6) (lines 250–256) at $(\Lambda/\mu_1, 0, 0)$ yields $-(1 - \eta)\beta\Lambda/\mu_1$ in entry $(1, 3)$ and $+(1 - \eta)\beta\Lambda/\mu_1$ in entry $(2, 3)$. (With zeros in column 3, the printed triangular matrix has eigenvalues $-\mu_1, -(\mu_2 + q), -\mu_3 < 0$ for all positive parameters.) For the true Jacobian at $(\Lambda/\mu_1, 0, 0)$, the characteristic polynomial factors as $(\lambda + \mu_1)(\lambda^2 + (\mu_2 + q + \mu_3)\lambda + (\mu_2 + q)\mu_3 - (1 - \eta)(1 - \varepsilon)\beta p \Lambda / \mu_1)$, giving the exact threshold
  $$R_0 = \frac{(1 - \eta)(1 - \varepsilon)\beta p \Lambda}{\mu_1 \mu_3 (\mu_2 + q)}.$$
- **Lean counterexamples & amended theorems** (`Papers/arxiv_2305_08210/Equilibria.lean`, `Papers/arxiv_2305_08210/LocalStability.lean`):
  - Counterexamples: `HBV.paperDFEJacobian_ne_jacobianMatrix_dfe`, `HBV.paperDFEJacobian_always_isHurwitzStable`, `HBV.counterexample_paperDFEJacobian_false_stability`, `HBV.counterexample_paperReprodNumOne_false_stability`, `HBV.counterexample_paperReprodNumTwo_false_stability`.
  - Amended theorems: `HBV.charpoly_jacobianMatrix_dfe`, `HBV.isHurwitzStable_jacobianMatrix_dfe_iff`, `HBV.localExpStability_dfe_of_reprod_lt_one` ($R_0 < 1$), and `HBV.unstable_dfe_of_reprod_gt_one` ($R_0 > 1$).

---

### 5. Quadratic Lyapunov Inequality (Lemma 2, Eq. (9)), Endemic Global Stability (Eq. (26)), and Tables 2 & 3 (`Main.tex`, lines 280–430, 614–643)

- **Compiled source statements (`arXiv:2305.08210v1`, §3.3 Lemma 2, §3.4 Theorem 3, §3.5 Theorem 4, & §5 Tables 2 and 3)**:
  1. Lemma 2 claims exponential stability at an equilibrium $(\bar{x}, \bar{y}, \bar{z})$ under inequalities Eq. (9), with third inequality $2\mu_3 > (1 - \varepsilon)p + \frac{(1 - \eta)\Lambda\beta}{\min(\mu_1, \mu_2)}$.
  2. §3.5 substitutes the printed formula Eq. (25) to obtain Eq. (26), whose first two inequalities carry $(1 - \varepsilon)$ without $p$, and claims exponential stability at the endemic equilibrium in Theorem 4.
  3. Table 2 (`Main.tex`, line 621) is presented as satisfying the DFE sufficient condition Eq. (24), and Table 3 (`Main.tex`, line 640) is presented as satisfying Eq. (26).
- **Note**:
  1. In passing from $\frac{1}{2}\frac{d}{dt}(|X|^2 + |Y|^2 + |Z|^2)$ (Eq. (20), line 358: $-\left[\mu_3 - \frac{1}{2}(1 - \varepsilon)p - (1 - \eta)\beta x\right]|Z|^2$) to $\frac{d}{dt}(|X|^2 + |Y|^2 + |Z|^2)$ (Eq. (22), line 373), multiplying by $2$ omits the factor of $2$ on $(1 - \eta)\beta x$, so Eq. (24) alone allows $\frac{d}{dt}\|u - u_{\mathrm{DFE}}\|^2 > 0$ on the absorbing slab. Nevertheless, by AM–GM on the second and third inequalities of Eq. (24), Eq. (24) strictly forces $\frac{(1 - \eta)(1 - \varepsilon)\beta p \Lambda}{\min(\mu_1, \mu_2)(\mu_2 + q)\mu_3} < 1$ (and thus $R_0 < 1$), so both Lemma 2 (for nonnegative equilibria) and §3.4's Theorem 3 (disease-free global exponential stability) hold via a weighted linear infected-compartment Lyapunov functional.
  2. For any nonnegative state $\bar{u} \in \mathbb{R}_+^3$, Eq. (9) forces $R_0 < 1$ and hence forces any nonnegative equilibrium satisfying Eq. (9) to equal the disease-free equilibrium $\bar{u} = (\Lambda/\mu_1, 0, 0)$, making Eq. (9) incompatible with the existence of a positive endemic equilibrium ($R_0 > 1$). Moreover, at the true endemic equilibrium ($R_0 > 1$), the $(y, z)$ block satisfies $(\mu_2 + q)\mu_3 = (1 - \eta)\beta\bar{x}(1 - \varepsilon)p$, so no positive diagonal quadratic form $w_1 X^2 + w_2 Y^2 + w_3 Z^2$ has strictly negative orbital derivative, and on $\mathbb{R}_+^3$ the disease-free equilibrium remains invariant.
  3. In §5, Table 2 (`Λ = 9.8135, μ₁ = 2, μ₂ = 3, μ₃ = 7, β = 0.2, η = 0.2, ε = 0.5, p = 0.01, q = 5`) violates the first inequality of Eq. (24) since $q = 5 > 4 = 2\mu_1$, although it satisfies $R_0 < 1$ and the sharper absorbing-rate subthreshold inequality, so the DFE is still globally exponentially stable. Table 3 violates the third inequality of Eq. (26) ($4 > 12.8$ is false), while Eq. (26) admits parameters (for instance with $p = 2 \neq 1$, $\mu_1 = 5, \mu_2 = 3, \mu_3 = 10, \beta = 1, \eta = \varepsilon = 1/2, q = 1, \Lambda = 1$) with $R_0 < 1$ whose solutions converge to the disease-free equilibrium.
- **Lean counterexamples & amended theorems** (`Papers/arxiv_2305_08210/GlobalDfeStability.lean`, `Papers/arxiv_2305_08210/EndemicAndLyapunovErrata.lean`, `Papers/arxiv_2305_08210/LocalStability.lean`):
  - Counterexamples & structural obstructions: `HBV.counterexample_dfeGlobalCond_quadraticEnergy_pos`, `HBV.equilibriumGlobalCond_implies_reprod_lt_one`, `HBV.not_equilibriumGlobalCond_of_one_le_reprod`, `HBV.no_diagonal_quadratic_lyapunov_at_endemicEq`, `HBV.endemicEq_not_globally_stable_on_nonnegOrthant`, `HBV.table2_not_dfeGlobalCond_yet_reprod_lt_one`, `HBV.table3_not_paperEndemicCond`, `HBV.counterexample_paperEndemicCond_false_and_DFE_convergent`.
  - Amended theorems: `HBV.globalExpStability_of_equilibriumGlobalCond` (direct proof of Lemma 2 showing `u_bar = dfe P` and global exponential stability), `HBV.globalExpStability_dfe_of_dfeGlobalCond` (proving §3.4 Theorem 3 under exact `HBV.DfeGlobalCond`), `HBV.quadraticExpStability_of_correctedContractingCond` (with the restored factor $2$), and `HBV.localExpStability_endemicEq_of_reprod_gt_one` (unconditional local exponential stability of the true endemic equilibrium for all $R_0 > 1$ via the $3 \times 3$ Routh–Hurwitz criterion).

---

### 6. Nonautonomous Uniform Strict Contraction Hypothesis in Theorem 5 (§4.4; `Main.tex`, lines 517–519)

- **Compiled source statement (`arXiv:2305.08210v1`, §4.4, Theorem 5)**: States that the nonautonomous system Eq. (28) (the three-component system in §4.2) satisfies the uniform strictly contracting property if $\mu_2 > (1 - \varepsilon)p$ (whereas the end of its proof, lines 595–599, and Theorem 6, lines 602–605, also require the contraction inequalities Eqs. (44)–(46)).
- **Note**: The condition $\mu_2 > (1 - \varepsilon)p$ alone allows $R_0 > 1$ (for instance with constant $\Lambda(t) = 10 \in [9, 11]$), producing two distinct constant equilibria in $\mathbb{R}_+^3$ whose mutual distance stays positive and constant for all $t \ge t_0$. Under the subthreshold condition `HBV.NonautSubthreshold` (which is implied by Eqs. (44)–(46) for any $b_1 \ge 0$), uniform strict contraction on bounded subsets of $\mathbb{R}_+^3$ and collapse of the pullback attractor to a unique bounded disease-free entire solution with explicit exponential stability rates hold. (Note also that for §5.1 Table 4 with $\Lambda(t) = \cos(2t + \pi/3) + 10 \in [9, 11]$, Eq. (44) requires choosing $b_1 > 0$, e.g. $b_1 = 15$, whereas `HBV.NonautSubthreshold` holds directly.)
- **Lean counterexample & amended theorems** (`Papers/arxiv_2305_08210/NonautWellPosedness.lean`, `Papers/arxiv_2305_08210/NonautAttractor.lean`):
  - Counterexample: `HBV.counterexample_nonaut_thm41_mu2_gt_effProd_insufficient`.
  - Amended theorems: `HBV.uniformStrictlyContracting_nonautProcess`, `HBV.uniformStrictlyContracting_of_contractingCond`, `HBV.nonaut_singleton_pullbackAttractor_and_exp_stability`, `HBV.nonaut_thm42_of_contractingCond` (including both explicit exponential decay rates), and `HBV.nonaut_thm42_example_witness`.

---

### 7. Table 5 Parameter Verification and Autonomous Blowup Remark (`Main.tex`, lines 675–698)

- **Compiled source statement (`arXiv:2305.08210v1`, §5.1, Table 5 and Figure 5)**: Table 5 ($\mu_1 = 6, \mu_2 = 7, \mu_3 = 0.1, \beta = 0.3, \eta = 0.5, \varepsilon = 0.1, p = 5, q = 10, \Lambda = 20$) is captioned as satisfying both autonomous and nonautonomous conditions, and lines 693–697 state that for the same parameters the autonomous model blows up (Figure 5: *"The free virus solution $z(t)$ blowup"*).
- **Note**: Although $\mu_2 = 7 > 4.5 = (1 - \varepsilon)p$ holds, the Table 5 parameters satisfy $R_0 > 1$ and violate the third viral contraction inequality (Eq. (24) / Eq. (46), since $2\mu_3 = 0.2 < 5 = (1 - \varepsilon)p + (1 - \eta)\beta \Lambda / \min(\mu_1, \mu_2)$), so `HBV.NonautContractingCond Q b₁` fails for every $b_1 \in \mathbb{R}$ whenever $\Lambda_M \ge 20$. Moreover, by the global existence and boundedness theorem (§2.1, Theorem 2), every autonomous solution starting in $\mathbb{R}_+^3$ exists globally for all $t \ge t_0$ and satisfies explicit uniform upper bounds on $x(t) + y(t)$ and $z(t)$ (and every corresponding nonautonomous trajectory satisfies the uniform $L^1$ bound), so no blowup occurs for either model.
- **Lean verification** (`Papers/arxiv_2305_08210/NonautAttractor.lean`):
  - `HBV.table_set2_bounded_auto_and_nonaut`.

## Source & Attribution

- **Title**: *Mathematical Analysis of Autonomous and Nonautonomous Hepatitis B Virus Transmission Models*
- **Author(s)**: Abdallah Alsammani (Department of Mathematics, Jacksonville University, Jacksonville, FL 32211, USA)
- **Copyright**: Copyright © 2023 Abdallah Alsammani, retained under the Creative Commons Attribution 4.0 International License.
- **Source**: https://arxiv.org/abs/2305.08210 (formalized version: `arXiv:2305.08210v1`, submitted 2023-05-14; published in *Computational Science and Its Applications – ICCSA 2023 Workshops*, Lecture Notes in Computer Science, vol. 14105, pp. 327–343, Springer, 2023, DOI: https://doi.org/10.1007/978-3-031-37108-0_21).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical URL: https://creativecommons.org/licenses/by/4.0/ ; legal code: https://creativecommons.org/licenses/by/4.0/legalcode .
- **Disclaimer of Warranties**: The original preprint is licensed under `CC BY 4.0` without warranties of any kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2305_08210/` and `Papers/arxiv_2305_08210/*.lean`) and companion documentation (`README.md`) are an AI-generated mathematical formalization adapted from `arXiv:2305.08210v1`. Mathematical definitions, statements, and proofs have been translated into Lean 4, with algebraic and statement discrepancies documented and accompanied by repaired formulations in `## Formalization Notes`. No endorsement by, or affiliation with, the original author or publisher is implied.

## Mathematical Scope

- **Coverage**: All analytical definitions, lemmas, and theorems in Sections 2, 3, and 4 of `arXiv:2305.08210v1` are formalized on canonical Euclidean, matrix, and ordinary differential equation types (`EuclideanSpace ℝ (Fin 3)`, `Matrix (Fin 3) (Fin 3) ℝ`, `HasDerivWithinAt`, `HasFDerivAt`, `ODE.nonnegOrthant (Fin 3)`). In Section 5 (*Numerical Results*), all four concrete parameter tables (Table 2, Table 3, Table 4 with oscillatory production $\Lambda(t) = \cos(2t + \pi/3) + 10$, and Table 5) are formally verified against the analytical conditions and global boundedness theorems, while empirical MATLAB trajectory plots are outside formal theorem scope.
- **Statement discrepancies**: Where `arXiv:2305.08210v1` contains algebraic or hypothesis discrepancies (boundary vs. interior positivity in Lemma 1, omitted viral production factor $p$ in the $z(t)$ bound, swapped parameters in the printed endemic equilibrium formula, omitted off-diagonal entries in the printed disease-free Jacobian, two distinct expressions for $R_0$, a missing factor of $2$ in a Young-inequality coefficient and Table 2/Table 3/endemic global stability discrepancies, an omitted subthreshold condition in the statement of Theorem 5 (§4.4), and the Table 5 blowup caption), each discrepancy is backed by a compiling counterexample on genuine nonnegative carriers alongside the sharp amended theorem (see `## Formalization Notes`).

## Section-to-Module Mapping

All declarations below are qualified under `Papers.arxiv_2305_08210.HBV`.

| Paper Section (`arXiv:2305.08210v1`) | Lean 4 Module | Key Formalized Contents |
|:--- |:--- |:--- |
| §2 & §4.2: Model definitions, parameters, vector fields, solution predicates (Eqs. (1)–(3), Table 1, Eq. (28)) | `Papers/arxiv_2305_08210/Defs.lean` | `HBV.State`, `HBV.mkState`, `HBV.Params`, `HBV.AutoParams`, `HBV.NonautParams`, `HBV.nonautField`, `HBV.autoField`, `HBV.boxLipConst`, `HBV.IsAutoSolOnIco`, `HBV.IsAutoSolOnIci`, `HBV.IsNonautSolOnIci` |
| §2.1 & §4.3: Regularity, local existence, blowup dichotomy, positivity & orthant invariance (Theorem 1, Lemma 1, Lemma 3(i)) | `Papers/arxiv_2305_08210/LocalAndPositivity.lean` | `HBV.lipschitzOnWith_nonautField_boxCube`, `HBV.contDiff_autoField`, `HBV.exists_maximal_autoSol`, `HBV.eqOn_Ico_of_isAutoSolOnIco`, `HBV.autoSol_mem_nonnegOrthant_Ico`, `HBV.autoSol_pos_of_pos_init`, `HBV.nonautSol_mem_nonnegOrthant_Ici` |
| §2.1: Global autonomous existence, uniqueness, sharp bounds & formalization notes (Eqs. (4)–(5), Theorem 2) | `Papers/arxiv_2305_08210/GlobalWellPosedness.lean` | `HBV.existsUnique_global_autoSol`, `HBV.autoSol`, `HBV.autoSol_sum_le`, `HBV.autoSol_z_le`, `HBV.autoSol_z_le_max`, `HBV.autoSol_semigroup`, `HBV.autoSol_dfe`, `HBV.counterexample_lemma1_boundary_zero`, `HBV.counterexample_paper_z_bound_missing_p` |
| §3.1, §3.2 & §3.5: Equilibria, basic reproduction number, Jacobian matrix & printed formula disproofs (Eqs. (6)–(8), Eq. (25)) | `Papers/arxiv_2305_08210/Equilibria.lean` | `HBV.dfe`, `HBV.basicReprodNum`, `HBV.paperReprodNumOne`, `HBV.paperReprodNumTwo`, `HBV.endemicEq`, `HBV.autoField_eq_zero_iff`, `HBV.jacobianMatrix`, `HBV.hasFDerivAt_autoField`, `HBV.paperEndemicEq`, `HBV.counterexample_paperEndemicEq_not_equilibrium`, `HBV.paperDFEJacobian_always_isHurwitzStable` |
| §3.2.1 & endemic local analysis: Routh–Hurwitz local stability and DFE instability | `Papers/arxiv_2305_08210/LocalStability.lean` | `HBV.charpoly_jacobianMatrix_dfe`, `HBV.isHurwitzStable_jacobianMatrix_dfe_iff`, `HBV.localExpStability_dfe_of_reprod_lt_one`, `HBV.unstable_dfe_of_reprod_gt_one`, `HBV.counterexample_paperReprodNumOne_false_stability`, `HBV.counterexample_paperReprodNumTwo_false_stability`, `HBV.isHurwitzStable_jacobianMatrix_endemicEq_iff`, `HBV.localExpStability_endemicEq_of_reprod_gt_one` |
| §3.3–§3.5: Sufficient condition predicates and global exponential stability of the DFE (Lemma 2, Eqs. (9), (24), (26), Theorems 3–4) | `Papers/arxiv_2305_08210/GlobalDfeStability.lean` | `HBV.DfeGlobalCond`, `HBV.EquilibriumGlobalCond`, `HBV.CorrectedContractingCond`, `HBV.PaperEndemicCond`, `HBV.reprod_lt_one_of_dfeGlobalCond`, `HBV.globalExpStability_dfe_of_subthreshold_star`, `HBV.globalExpStability_dfe_of_dfeGlobalCond`, `HBV.equilibriumGlobalCond_implies_reprod_lt_one`, `HBV.globalExpStability_of_equilibriumGlobalCond` |
| §3.3, §3.5 & §5 Tables 2 and 3: Quadratic Lyapunov dissipation, diagonal obstruction & table analyses | `Papers/arxiv_2305_08210/EndemicAndLyapunovErrata.lean` | `HBV.quadraticEnergy_deriv_le_of_bound`, `HBV.quadraticExpStability_of_correctedContractingCond`, `HBV.counterexample_dfeGlobalCond_quadraticEnergy_pos`, `HBV.no_diagonal_quadratic_lyapunov_at_endemicEq`, `HBV.endemicEq_not_globally_stable_on_nonnegOrthant`, `HBV.table2_not_dfeGlobalCond_yet_reprod_lt_one`, `HBV.table3_not_paperEndemicCond`, `HBV.counterexample_paperEndemicCond_false_and_DFE_convergent` |
| §4.2–§4.4 & §5.1: Nonautonomous global well-posedness, uniform bounds & Grönwall comparison (Eq. (28), Lemma 3, Eqs. (44)–(46), Table 4) | `Papers/arxiv_2305_08210/NonautWellPosedness.lean` | `HBV.NonautContractingCond`, `HBV.NonautSubthreshold`, `HBV.exampleNonautParams`, `HBV.nonautSol`, `HBV.nonautSol_sum_le`, `HBV.nonautSol_z_le_max`, `HBV.nonautSol_l1_le`, `HBV.nonautSol_dist_le_of_closedBall` |
| §4.1, §4.4 & §5.1: Process formulation, pullback attractor, uniform strict contraction, exponential stability & Table 5 (Theorems 5–6) | `Papers/arxiv_2305_08210/NonautAttractor.lean` | `HBV.nonautProcess`, `HBV.isSpatialProcessOn_nonautProcess`, `HBV.absorbingSet`, `HBV.exists_pullbackAttractor_nonautProcess`, `HBV.uniformStrictlyContracting_nonautProcess`, `HBV.uniformStrictlyContracting_of_contractingCond`, `HBV.nonaut_singleton_pullbackAttractor_and_exp_stability`, `HBV.nonaut_thm42_of_contractingCond`, `HBV.counterexample_nonaut_thm41_mu2_gt_effProd_insufficient`, `HBV.nonaut_thm42_example_witness`, `HBV.table_set2_bounded_auto_and_nonaut` |
| Top-level paper umbrella | `Papers/arxiv_2305_08210/` | Re-exports all nine modules for `arXiv:2305.08210v1` |

General spatially continuous nonautonomous process and pullback-attractor definitions and theorems (`Dynamics.IsSpatialProcessOn`, `Dynamics.IsEntireSolutionOn`, `Dynamics.IsPullbackAttractorOn`, `Dynamics.IsUniformlyAbsorbingOn`, `Dynamics.IsUniformlyStrictlyContractingOn`, `Dynamics.pullbackImageInter`, `Dynamics.isPullbackAttractorOn_pullbackImageInter`, and `Dynamics.exists_unique_entireSolution_of_isUniformlyStrictlyContractingOn`) are developed in `PaperLib/Dynamics/PullbackAttractor/Basic.lean` (`PaperLib.Dynamics.PullbackAttractor.Basic`).

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2305_08210
```

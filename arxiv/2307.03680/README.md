# Formalization of `arXiv:2307.03680`: *Ill-Posed Linear Inverse Problems with Box Constraints: A New Convex Optimization Approach*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record four mathematical statement discrepancies in `main.tex` (`arXiv:2307.03680v1`, submitted 2023-07-05), together with compiling counterexamples on canonical carriers satisfying all standing assumptions of the preprint and the repaired Lean 4 statements, followed by two minor typographical clarifications in Section 1.

### 1. Equality vs. Inequality in the Quadratic Bregman Lower Bound (Section 2.1)

- **Source location**: `main.tex`, Section 2.1, Theorem 2.2, Eq. (2.3) (lines 266–271).
- **Note**: In the preceding derivation (line 262), the integrand bound $(x_j - a_j)(b_j - x_j) \le \frac{(b_j - a_j)^2}{4}$ yields the lower bound
  $$\delta_\Psi^2(\boldsymbol{\xi}, \boldsymbol{\eta}) \ge 2 \sum_{j=1}^N \left(\frac{\eta_j - \xi_j}{b_j - a_j}\right)^2.$$
  In the displayed Eq. (2.3) of Theorem 2.2 immediately below, $=$ is printed in place of $\ge$.
- **Counterexample**: For $N = 1$, $[a_1, b_1] = [0, 1]$, $\xi_1 = 1/4 \in (0, 1)$, and $\eta_1 = 3/4 \in (0, 1)$,
  $$\delta_\Psi^2(\boldsymbol{\xi}, \boldsymbol{\eta}) = \frac{1}{2}\ln 3 \neq \frac{1}{2} = 2\left(\frac{3/4 - 1/4}{1 - 0}\right)^2.$$
- **Lean counterexample & amended theorem**: `Papers.arxiv_2307_03680.comp1_equality_counterexample` and `Papers.arxiv_2307_03680.two_mul_sum_sq_div_le_boxBregman` in [`BregmanComparison.lean`](Papers/arxiv_2307_03680/BregmanComparison.lean).

### 2. Sign of the Sensitivity Derivative and Multiplier Jacobian (Section 4)

- **Source location**: `main.tex`, Section 4, Eqs. (4.1) (line 368), (4.2) (line 372), and Theorem 4.1, Eq. (4.3) (lines 380–385).
- **Note**: Differentiating $x_j(\tau_j) = \frac{a_j e^{a_j \tau_j} + b_j e^{b_j \tau_j}}{e^{a_j \tau_j} + e^{b_j \tau_j}}$ with respect to $\tau_j$ gives
  $$x_j'(\tau_j) = +\left(\frac{b_j - a_j}{e^{(b_j - a_j)\tau_j / 2} + e^{-(b_j - a_j)\tau_j / 2}}\right)^2 = C_j^2 > 0,$$
  so $\frac{\partial x_j}{\partial \lambda_m} = +A_{m,j} C_j^2$ (with a positive sign and without the extraneous summation over $m$ printed in Eq. (4.1)). Differentiating $\boldsymbol{A}\boldsymbol{x}(\boldsymbol{\lambda}(\boldsymbol{y})) = \boldsymbol{y}$ therefore gives $+(\boldsymbol{A}\boldsymbol{C}\boldsymbol{A}^*)\frac{\partial \boldsymbol{\lambda}}{\partial \boldsymbol{y}} = \boldsymbol{I}$ and
  $$\frac{\partial \boldsymbol{\lambda}}{\partial \boldsymbol{y}} = +(\boldsymbol{A}\boldsymbol{C}\boldsymbol{A}^*)^{-1},$$
  rather than $-(\boldsymbol{A}\boldsymbol{C}\boldsymbol{A}^*)^{-1}$ as printed in Eq. (4.3).
- **Counterexample**: For $M = N = 1$, $\boldsymbol{A} = [1]$, $[a_1, b_1] = [0, 1]$, and $y_0 = 1/4$, the unique dual maximizer map is $\lambda^*(y) = \ln\!\left(\frac{y}{1 - y}\right)$ with $\lambda^*(1/4) = -\ln 3$. Its derivative at $y_0 = 1/4$ is $(\lambda^*)'(1/4) = \frac{16}{3} > 0$, whereas $-(\boldsymbol{A}\boldsymbol{C}(\lambda_0)\boldsymbol{A}^*)^{-1} = -\frac{16}{3}$.
- **Lean counterexample & amended theorem**: `Papers.arxiv_2307_03680.sens_neg_sign_counterexample`, `Papers.arxiv_2307_03680.hasFDerivAt_primalMap`, `Papers.arxiv_2307_03680.hasFDerivAt_forwardMap`, and `Papers.arxiv_2307_03680.exists_hasFDerivAt_multiplier_of_isUnit` in [`SensitivityAndLeChatelier.lean`](Papers/arxiv_2307_03680/SensitivityAndLeChatelier.lean).

### 3. Inequality Direction in the Le Chatelier Monotonicity Relation (Section 4)

- **Source location**: `main.tex`, Section 4, lines 390–407.
- **Note**: Continuing with the multiplier convention $\boldsymbol{\lambda}_i^*$ maximizing the dual entropy $\Sigma(\boldsymbol{y}_i, \boldsymbol{\lambda}) = \langle \boldsymbol{\lambda}, \boldsymbol{y}_i \rangle - M(\boldsymbol{A}^*\boldsymbol{\lambda})$ (so $\nabla \Psi(\boldsymbol{x}_i^*) = \boldsymbol{A}^*\boldsymbol{\lambda}_i^*$), the dual optimality inequalities $\Sigma(\boldsymbol{y}_1, \boldsymbol{\lambda}_2^*) \le \Sigma(\boldsymbol{y}_1, \boldsymbol{\lambda}_1^*)$ and $\Sigma(\boldsymbol{y}_2, \boldsymbol{\lambda}_1^*) \le \Sigma(\boldsymbol{y}_2, \boldsymbol{\lambda}_2^*)$ yield the nonnegative symmetrized Bregman identity
  $$\langle \boldsymbol{\lambda}_1^* - \boldsymbol{\lambda}_2^*, \boldsymbol{y}_1 - \boldsymbol{y}_2 \rangle = \langle \boldsymbol{A}^*\boldsymbol{\lambda}_1^* - \boldsymbol{A}^*\boldsymbol{\lambda}_2^*, \boldsymbol{x}_1^* - \boldsymbol{x}_2^* \rangle = \delta_\Psi^2(\boldsymbol{x}_1^*, \boldsymbol{x}_2^*) + \delta_\Psi^2(\boldsymbol{x}_2^*, \boldsymbol{x}_1^*) \ge 0,$$
  rather than $\le 0$ as printed on lines 403 and 407. Furthermore, for the Lagrangian $\mathcal{L}(\boldsymbol{x}, \boldsymbol{\mu}, \boldsymbol{y}) = \Psi(\boldsymbol{x}) + \boldsymbol{\mu}^t(\boldsymbol{A}\boldsymbol{x} - \boldsymbol{y})$ on line 392, the primal-dual pair $(\boldsymbol{x}_i^*, \boldsymbol{\mu}_i^*)$ with $\boldsymbol{\mu}_i^* = -\boldsymbol{\lambda}_i^*$ is a minimax saddle point (minimizing in $\boldsymbol{x}$ at fixed $\boldsymbol{\mu}_i^*$, rather than jointly minimizing in $(\boldsymbol{x}, \boldsymbol{\mu})$ as written on lines 396–397), and under that negated multiplier convention $\boldsymbol{\mu}_i^* = -\boldsymbol{\lambda}_i^*$ the nonpositive inequalities $\langle \boldsymbol{\mu}_1^* - \boldsymbol{\mu}_2^*, \boldsymbol{y}_1 - \boldsymbol{y}_2 \rangle \le 0$ and $\langle \boldsymbol{A}^*\boldsymbol{\mu}_1^* - \boldsymbol{A}^*\boldsymbol{\mu}_2^*, \boldsymbol{x}_1^* - \boldsymbol{x}_2^* \rangle \le 0$ hold.
- **Counterexample**: For $M = N = 1$, $\boldsymbol{A} = [1]$, $[a_1, b_1] = [0, 1]$, $y_1 = 1/4$, and $y_2 = 3/4$, the dual entropy maximizers are $\lambda_1^* = -\ln 3$ and $\lambda_2^* = \ln 3$, giving $(\lambda_1^* - \lambda_2^*)(y_1 - y_2) = (-2\ln 3)(-1/2) = \ln 3 > 0$.
- **Lean counterexample & amended theorems**: `Papers.arxiv_2307_03680.leChatelier_sign_counterexample`, `Papers.arxiv_2307_03680.leChatelier_symmetrized_bregman_eq`, `Papers.arxiv_2307_03680.leChatelier_quadratic_lower_bound`, and `Papers.arxiv_2307_03680.lagrangian_saddle_inequalities` in [`SensitivityAndLeChatelier.lean`](Papers/arxiv_2307_03680/SensitivityAndLeChatelier.lean).

### 4. Exponent Sign and Matrix Transpose in the Markov Observable Solution (Section 5)

- **Source location**: `main.tex`, Section 5, Eq. (5.2) (line 423).
- **Note**: Specializing Eq. (3.2) with $a_j = 0$, $b_j = b > 0$, and $\boldsymbol{A} = P$ ($M \times N$) gives
  $$f^*(j) = \frac{0 \cdot e^{0} + b \, e^{b(P^*\boldsymbol{\lambda}^*)_j}}{e^{0} + e^{b(P^*\boldsymbol{\lambda}^*)_j}} = \frac{b}{1 + e^{-b(P^*\boldsymbol{\lambda}^*)_j}},$$
  with a negative sign in the exponent and the transpose $P^*\boldsymbol{\lambda}^* \in \mathbb{R}^N$, whereas Eq. (5.2) prints $b \frac{1}{1 + e^{b(P\lambda)_j}}$.
- **Counterexample**: For $M = N = 1$, $P = [1]$ (row-stochastic), $b = 1$, and $\lambda = 1$, the actual primal representation is $\frac{e}{1 + e}$, whereas $\frac{1}{1 + e^{1 \cdot 1}} = \frac{1}{1 + e} \neq \frac{e}{1 + e}$.
- **Lean counterexample & amended theorem**: `Papers.arxiv_2307_03680.markov_repsola_counterexample` and `Papers.arxiv_2307_03680.solve_markovBoxInverse` in [`SensitivityAndLeChatelier.lean`](Papers/arxiv_2307_03680/SensitivityAndLeChatelier.lean).

### 5. Minor Typographical Clarifications in Section 1

- **Reference product measure (Section 1, Eq. (1.3))**: In the display defining the reference product measure, the second point mass in each factor is printed as $\epsilon_{a_j}(d\xi_j) + \epsilon_{a_j}(d\xi_j)$ rather than $\epsilon_{a_j}(d\xi_j) + \epsilon_{b_j}(d\xi_j)$ (as confirmed by the immediately following Laplace transform formula, Eq. (1.4)). The formalization defines `boxRefMeasure1D a b = Measure.dirac a + Measure.dirac b` in [`BoxEntropy.lean`](Papers/arxiv_2307_03680/BoxEntropy.lean).
- **Asymptotic limit directions (Section 1, remark following Lemma 1.1)**: In the prose remark immediately following Lemma 1.1, the limit directions are printed in reverse order ($\xi(\tau) \to b$ as $\tau \to -\infty$ and $\xi(\tau) \to a$ as $\tau \to +\infty$). For $a < b$, one has $\xi(\tau) \to b$ as $\tau \to +\infty$ (`Papers.arxiv_2307_03680.tendsto_mgfDeriv1D_atTop`) and $\xi(\tau) \to a$ as $\tau \to -\infty$ (`Papers.arxiv_2307_03680.tendsto_mgfDeriv1D_atBot`).

## Source & Attribution

- **Title**: *Ill-posed linear inverse problems with box constraints: A new convex optimization approach*
- **Author(s)**: Henryk Gzyl
- **Copyright**: Copyright © 2023 Henryk Gzyl (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03680 (`arXiv:2307.03680v1`, submitted 2023-07-05; arXiv `math.OC`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2307_03680/` and `Papers/arxiv_2307_03680/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint by translating and formalizing its mathematical definitions, proofs, and applications in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

This directory formalizes the mathematical content of `arXiv:2307.03680` in Lean 4 (`v4.36.0`, `module` system) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero `megatheorem` axioms, and zero open-conjecture hypotheses. All paper-specific declarations are placed in `namespace Papers.arxiv_2307_03680`.

- **Section 1 — Reference product measure, moment generating function, and Legendre–Fenchel dual ([`BoxEntropy.lean`](Papers/arxiv_2307_03680/BoxEntropy.lean))**:
  - Product Dirac reference measure `boxRefMeasure1D`, `boxRefMeasure` and its multi-dimensional Laplace transform `laplaceTransform_boxRefMeasure`.
  - Moment generating function `mgf1D`, `mgf`, gradient `mgfDeriv1D`, `mgfGrad`, inverse `mgfInv1D`, `mgfInv`, strict monotonicity, strict convexity, asymptotic limits as $\tau \to \pm\infty$, and global bijection `bijOn_mgfDeriv1D`, `bijOn_mgfGrad`.
  - Legendre–Fenchel dual `boxEntropy1D`, `boxEntropy` on $\prod_{j=1}^N [a_j, b_j]$, Fenchel–Young inequalities, exact `EReal` Fenchel conjugate evaluations (`fenchelConjugate_mgf1D_eq`, `fenchelConjugate_mgf1D_eq_top`, `fenchelConjugate_mgf_eq`, `fenchelConjugate_mgf_eq_top`), gradient inversion identities (`mgfGrad_gradient_boxEntropy`, `gradient_boxEntropy_mgfGrad`), and strict convexity on the box.
- **Section 2 — Box Bregman divergence and comparison bounds ([`BregmanComparison.lean`](Papers/arxiv_2307_03680/BregmanComparison.lean))**:
  - Bregman divergence `boxBregman1D`, `boxBregman`, closed-form logarithmic identity `boxBregman_eq_boxBregmanLog`, bridge to binary Kullback–Leibler divergence (`boxBregman1D_eq_toReal_binaryKL`), nonnegativity (`boxBregman_nonneg`), and diagonal vanishing (`boxBregman_eq_zero_iff`).
  - Quadratic Pinsker lower bound `two_mul_sum_sq_div_le_boxBregman` (repairing the printed equality to $\ge$, accompanied by `comp1_equality_counterexample`).
  - Symmetrized Jeffreys identity `boxBregman_add_symm_eq` and log-odds upper bound `boxBregman_le_sum_mul_sub_boxLogOdds`.
- **Section 3 — Variational duality for noiseless and noisy inverse problems ([`InverseDuality.lean`](Papers/arxiv_2307_03680/InverseDuality.lean))**:
  - Parametric primal surface `primalMap`, feasible set `boxFeasible`, dual entropy `dualEntropy`, exact Bregman–dual identity `boxBregman_primalMap_eq`, weak duality `dualEntropy_le_boxEntropy`, first-order optimality characterization `isMaxOn_dualEntropy_iff_forward_eq`, and strong primal-dual optimality and uniqueness `solve_boxInverse_of_isMaxOn_dualEntropy`.
  - Slater interiority existence `exists_isMaxOn_dualEntropy_of_strictFeasible` and uniqueness `eq_of_isMaxOn_dualEntropy_of_injective_transpose`.
  - Additive-noise extension (`noisyBlockMatrix`, `noisyMgf`, `noisyDualEntropy`, `noisyPrimalMap`, `noisyBoxFeasible`, `solve_noisyBoxInverse_of_isMaxOn`, `existsUnique_isMaxOn_noisyDualEntropy_of_strictFeasible`).
- **Sections 4–6 — Sensitivity Jacobian, Le Chatelier principle, Markov example, and polyhedral reduction ([`SensitivityAndLeChatelier.lean`](Papers/arxiv_2307_03680/SensitivityAndLeChatelier.lean))**:
  - Sensitivity weights `weightEntry`, `weightDiag`, forward map `forwardMap`, Fréchet derivatives `hasFDerivAt_primalMap` and `hasFDerivAt_forwardMap`, positive semidefiniteness and positive definiteness of $\boldsymbol{A}\boldsymbol{C}\boldsymbol{A}^*$, Inverse Function Theorem smooth dependence `exists_hasFDerivAt_multiplier_of_isUnit` and `exists_hasFDerivAt_multiplier_of_injective` (with repaired positive Jacobian $(\boldsymbol{A}\boldsymbol{C}\boldsymbol{A}^*)^{-1}$ and counterexample `sens_neg_sign_counterexample`), and quantitative Bregman stability `bregman_stability_of_isMaxOn`.
  - Le Chatelier symmetrized Bregman identity `leChatelier_symmetrized_bregman_eq`, quadratic lower bound `leChatelier_quadratic_lower_bound`, Lagrangian saddle-point inequalities and sign-reflected monotonicity `lagrangian_saddle_inequalities`, and counterexample `leChatelier_sign_counterexample`.
  - Discrete Markov transition matrix inverse problem (`IsRowStochastic`, `markovPrimalSol`, `solve_markovBoxInverse`, counterexample `markov_repsola_counterexample`), polyhedral box reduction (`polyhedralBoxFeasible`, `polyhedralBoxReduction`), and a concrete $2 \times 3$ underdetermined Markov witness (`intended_domain_nonvacuity_witness`).

## Module Mapping

| Source Section (`main.tex`) | Mathematical Content | Lean Module |
|:--- |:--- |:--- |
| Section 1 (Lemmas 1.1–1.2, Eqs. (1.3)–(1.9)) | Reference product measure, Laplace transform, MGF gradient bijection, Legendre–Fenchel dual | [`BoxEntropy.lean`](Papers/arxiv_2307_03680/BoxEntropy.lean) |
| Section 2 (Theorems 2.1–2.3, Eqs. (2.1)–(2.4)) | Box Bregman divergence, binary KL bridge, Pinsker lower bound, log-odds upper bound | [`BregmanComparison.lean`](Papers/arxiv_2307_03680/BregmanComparison.lean) |
| Section 3 (Theorem 3.1, Eqs. (3.1)–(3.10)) | Primal-dual optimality, strong duality, Slater existence/uniqueness, additive-noise extension | [`InverseDuality.lean`](Papers/arxiv_2307_03680/InverseDuality.lean) |
| Sections 4–6 (Theorem 4.1, Eqs. (4.1)–(4.3), (5.1)–(5.2)) | Sensitivity Jacobian, IFT smooth dependence, Le Chatelier principle, Markov & polyhedral examples | [`SensitivityAndLeChatelier.lean`](Papers/arxiv_2307_03680/SensitivityAndLeChatelier.lean) |
| Umbrella re-export | Re-exports all four modules under `namespace Papers.arxiv_2307_03680` | [`Papers/arxiv_2307_03680/`](Papers/arxiv_2307_03680/) |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2307_03680
lake exe module-system Papers.arxiv_2307_03680
```

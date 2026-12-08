# Majorization-Minimization for Sparse SVMs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Alessandro Benfenati, Emilie Chouzenoux, Giorgia Franchini, Salla Latva-Äijö, Dominik Narnhofer, Jean-Christophe Pesquet, Sebastian J. Scott, and Mahsa Yousefi, *Majorization-Minimization for sparse SVMs* (`arXiv:2308.16858v1`), in Lean 4 (`v4.36.0`, `module` system).

## Source & Attribution

- **Title**: *Majorization-Minimization for sparse SVMs*
- **Author(s)**: Alessandro Benfenati, Emilie Chouzenoux, Giorgia Franchini, Salla Latva-Äijö, Dominik Narnhofer, Jean-Christophe Pesquet, Sebastian J. Scott, Mahsa Yousefi
- **Copyright**: Copyright © 2023 Alessandro Benfenati, Emilie Chouzenoux, Giorgia Franchini, Salla Latva-Äijö, Dominik Narnhofer, Jean-Christophe Pesquet, Sebastian J. Scott, Mahsa Yousefi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16858 (`arXiv:2308.16858v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations live strictly inside `namespace Papers.arxiv_2308_16858` under [`Papers/arxiv_2308_16858/`](Papers/arxiv_2308_16858/).
- **Mathematical scope**: All mathematical definitions, propositions, theorems, remarks, and algorithms in Sections 1–4 of `arXiv:2308.16858v1` are formalized on canonical `Mathlib` and `PaperLib` carriers (`EuclideanSpace ℝ`, `Matrix`, Householder QR decompositions, Kurdyka–Łojasiewicz descent, and $\mathbb{R}_{\mathrm{an},\exp}$ o-minimal definability). Where the preprint contains literal formula, quantifier, or intermediate-argument discrepancies (see [Formalization Notes](#formalization-notes)), the formalization supplies both public Lean counterexamples refuting the literal misstatements and repaired proofs establishing all intended theorems (including Theorem 1's stationary-point and unique-minimizer convergence). Section 5 empirical dataset benchmarks (`a1a`, `cina0`, `w8a`) and plots are outside formal theorem scope.

## Module Architecture

| Module | Paper Sections | Core Contents |
| :--- | :--- | :--- |
| [`Losses.lean`](Papers/arxiv_2308_16858/Losses.lean) | Sec. 2.1 (Eq. (1), Eq. (4), Eq. (5), Remark 1) | Linear classifier, misclassification count, hinge loss minimal convex majorant, slack infimum, `sqHingeLoss` `C¹` smoothness, and literal formula counterexamples. |
| [`Regularization.lean`](Papers/arxiv_2308_16858/Regularization.lean) | Sec. 2.2 (Eq. (7), Eq. (8), Eq. (9)) | Separable potential plus quadratic regularization `regFunctional`, `IsPotential`, `hyperbolicPotential`, `welshPotential`, derivatives, and Lipschitz gradients. |
| [`ProblemFormulation.lean`](Papers/arxiv_2308_16858/ProblemFormulation.lean) | Sec. 2.2–2.3 (Eq. (10), Eq. (11), Eq. (12), Eq. (13)) | Orthogonal `(w, β)` splitting (`thetaSplitEquiv`), signed design operator `designMatrixCLM`, `svmObjective`, exact Fréchet gradient `svmGrad`, `C¹` regularity, and gradient-sign counterexample. |
| [`CurvatureInversion.lean`](Papers/arxiv_2308_16858/CurvatureInversion.lean) | Sec. 4.2.1 (Eq. (27), Eq. (29), Eq. (30), Remark 2) | Diagonal-plus-Gram Loewner majorization `diagGramMatrix ≤ isoGramMatrix`, full QR spectral inversion, and thin $K \times K$ QR spectral inversion using `PaperLib.NumericalAnalysis.LinearAlgebra.Householder`. |
| [`Majorization.lean`](Papers/arxiv_2308_16858/Majorization.lean) | Sec. 3 (Def. 1, Prop. 1, Prop. 2) | Abstract MM trajectories `IsMMTrajectory`, gradient Lipschitz bound (`svmGradLipConst`) and descent majorant, half-quadratic curvature matrix `curvMatrix`, spectral ball bounds, repaired Proposition 2 (`isTangentMajorant_curvMatrix`), and Proposition 2 zero-extension counterexamples. |
| [`KLCoercivity.lean`](Papers/arxiv_2308_16858/KLCoercivity.lean) | Sec. 4.2.3 Theorem 1 (KL, coercivity, uniqueness) | $\mathbb{R}_{\mathrm{an},\exp}$ definability and `IsSubdiffKLFun` via `PaperLib.Optimization.VariationalAnalysis.OMinimalKL`, coercivity under two nonempty classes, 1-class counterexample, strict convexity in `w`, `exists_unique_isMinOn_svmObjective_hyperbolic`, Theorem 1 `StrongConvexOn` refutation, and nonconvex Welsh multi-stationary witness. |
| [`DeterministicMM.lean`](Papers/arxiv_2308_16858/DeterministicMM.lean) | Sec. 4.1–4.2.2 (Eq. (23), Eq. (24), Eq. (31), Eq. (32), Eq. (34)) | Constant-stepsize GD, Full MM, isotropic QR / thin-QR spectral steps, 3MG subspace acceleration, Gradient-MM adaptive stepsize, `Optimization.subspaceMMUpdate` reductions, and objective monotonicity. |
| [`StochasticHybrid.lean`](Papers/arxiv_2308_16858/StochasticHybrid.lean) | Sec. 4.3–4.3.1 (Alg. 1–3, Remark 3–4) | Per-sample `sampleObjective` & `sampleGrad`, SG, minibatch SG, Momentum, Adam equivalence `adamAlgStep_eq_adamStep` to `PaperLib.Optimization.FirstOrder.Adam`, and hybrid warm-up convergence invariance. |
| [`Convergence.lean`](Papers/arxiv_2308_16858/Convergence.lean) | Sec. 4.1, Sec. 4.2.3 Theorem 1, Sec. 4.3.1 | GD stationarity and KL finite-length convergence, unified Theorem 1 convergence (bounded and coercive) for Full MM, 3MG, Gradient-MM, Isotropic MM, and GD, unique global minimizer convergence for hyperbolic potential, hybrid warm-up instantiations, and joint 2D non-vacuity witness `exists_svm_mm_joint_convergence_witness`. |

## Reused `PaperLib` Foundations

- `PaperLib.Optimization.FirstOrder.MajorizeMinimize`: `IsTangentMajorant`, `isoMajorant`, `quadMajorant`, `subspaceMMUpdate`, `tendsto_grad_zero_of_gd`, `summable_sub_and_tendsto_of_gd_kl`, `isBounded_of_tendsto_cocompact_antitone`, and `summable_sub_and_tendsto_of_subspaceMM_kl`.
- `PaperLib.Optimization.VariationalAnalysis.OMinimalKL`: `VariationalAnalysis.isSubdiffKLFun_of_isAnExpDefinableEReal_comp` (together with `Real.anExpOMinimalStructure` from `PaperLib.Analysis.AnalyticOMinimality`).
- `PaperLib.NumericalAnalysis.LinearAlgebra.Householder`: full and thin QR factorizations used in `CurvatureInversion.lean`.
- `PaperLib.Optimization.FirstOrder.Adam`: canonical `Optimization.AdamState` and `Optimization.adamStep` wired into `StochasticHybrid.lean`.

## Source Conventions and Typographical Notes

In addition to the mathematical discrepancies proved with Lean counterexamples in [Formalization Notes](#formalization-notes), the formalization normalizes several notational and index typos in `main.tex`:

- **Section 4.1 (`main.tex:373, 375`)**: Eq. (23) prints `\vtheta^{n)}` for $\boldsymbol{\theta}^{(n)}$, and line 375 writes $\boldsymbol{\theta}^{(0)} \in \mathbb{R}^N$; the parameter dimension is $N + 1$ (`EuclideanSpace ℝ (Fin (N + 1))`).
- **Section 4.2.2 (`main.tex:456`)**: The 3MG memory term $\boldsymbol{\theta}^{(n)} - \boldsymbol{\theta}^{(n-1)}$ at $n = 0$ is accompanied by the note "$\boldsymbol{\theta}^{(0)} = \mathbf{0}$"; this stands for the standard initialization convention $\boldsymbol{\theta}^{(-1)} = \boldsymbol{\theta}^{(0)}$ (`mm3MGStateIterates` starts at `(θ₀, θ₀)` so `θ^{(0)} - θ^{(-1)} = 0` at `n = 0`).
- **Section 4.3, Algorithms 1–3 (`main.tex:505, 516–522, 530–538`)**: Algorithm 1 omits bolding on `\theta^{(n+1)}` (`main.tex:505`), Algorithm 2 shifts the loop counter across lines 520–521 (`m^{(n+1)}` assigned before reading `m^{(n+1)}` to write `θ^{(n)}`), and Algorithm 3 prints unbolded `m^{(n-1)}` (`main.tex:534`) and references `(n+1)`-indexed quantities while updating `θ^{(n)}` (`main.tex:537`). `StochasticHybrid.lean` implements the standard 0-indexed transitions (`momentumStep`, `adamAlgStep`), matching Kingma–Ba Adam (`adamAlgStep_eq_adamStep`).
- **Section 5.1.2 (`main.tex:636`)**: The display equation for `Precision` writes $TP / (TP + FN)$ (duplicating `Recall` at `main.tex:637`) instead of $TP / (TP + FP)$.

## Formalization Notes

This document records mathematical statement discrepancies identified while formalizing Alessandro Benfenati, Emilie Chouzenoux, Giorgia Franchini, Salla Latva-Äijö, Dominik Narnhofer, Jean-Christophe Pesquet, Sebastian J. Scott, and Mahsa Yousefi, *Majorization-Minimization for sparse SVMs*, `arXiv:2308.16858v1` (`main.tex`). Each item below is backed by an explicit, zero-`sorry` Lean 4 counterexample theorem under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with the repaired theorem used in the formalization.

---

### 1. Boundary Discrepancy in Misclassification Count (`main.tex:142`, Section 2.1)

- **Source statement (`main.tex:140–147`, Eq. (2))**:
  $$\ell(M(\mathbf{x}_k), y_k) = \frac{1 - y_k M(\mathbf{x}_k)}{2} = \rho\big(y_k (\mathbf{w}^\top \mathbf{x}_k + \beta)\big), \qquad \rho(v) = \frac{1 - \mathrm{sign}(v)}{2},$$
  with linear classifier $M(\mathbf{x}) = \mathrm{sign}(\mathbf{w}^\top \mathbf{x} + \beta) \in \{-1, 1\}$.
- **Observation**: Off the decision hyperplane ($\mathbf{w}^\top \mathbf{x}_k + \beta \neq 0$), the two expressions coincide whenever $\mathrm{sign}$ respects sign polarity (`sampleMisclassLoss_eq_misclassRho`). On the boundary $\mathbf{w}^\top \mathbf{x}_k + \beta = 0$ with $y_k = -1$, however, $y_k(\mathbf{w}^\top \mathbf{x}_k + \beta) = 0$ whereas $M(\mathbf{x}_k) = \mathrm{sign}(0) \in \{-1, 1\}$, so $(1 - (-1)\mathrm{sign}(0))/2 \neq (1 - \mathrm{sign}(0))/2$ regardless of whether $\mathrm{sign}(0) = 1$ or $\mathrm{sign}(0) = -1$.
- **Lean counterexample**: [`Papers.arxiv_2308_16858.sampleMisclassLoss_ne_misclassRho_at_zero`](Papers/arxiv_2308_16858/Losses.lean) shows that for every binary map `s : ℝ → ℝ` with `s 0 ∈ {-1, 1}`, the two expressions disagree at `(w, β, x, y) = (0, 0, 0, -1)`.
- **Repair**: [`Papers.arxiv_2308_16858.sampleMisclassLoss_eq_misclassRho`](Papers/arxiv_2308_16858/Losses.lean) establishes equality away from the boundary (`⟪w, x⟫_ℝ + β ≠ 0`).

---

### 2. Slack-Variable Infimum Evaluates to Hinge Loss (`main.tex:184`, Section 2.1, Remark 1)

- **Source statement (`main.tex:182–185`, Remark 1)**:
  $$\ell(M(\mathbf{x}_k), y_k) = \min_{\xi_k \in [0, +\infty]} \xi_k \quad \text{s.t.}\quad y_k(\mathbf{w}^\top \mathbf{x}_k + \beta) \ge 1 - \xi_k.$$
- **Observation**: The constrained infimum $\inf\{\xi_k \ge 0 : y_k(\mathbf{w}^\top \mathbf{x}_k + \beta) \ge 1 - \xi_k\}$ equals the hinge loss $\rho_{\mathrm{hinge}}(v) = \max(1 - v, 0)$, not the zero-one misclassification count $\ell(M(\mathbf{x}_k), y_k) \in \{0, 1\}$. For example, on a correctly classified point inside the margin ($0 < y_k(\mathbf{w}^\top \mathbf{x}_k + \beta) < 1$), $\ell = 0$ while the slack infimum equals $1 - y_k(\mathbf{w}^\top \mathbf{x}_k + \beta) > 0$.
- **Lean counterexample**: [`Papers.arxiv_2308_16858.remark1_slack_ne_sampleMisclassLoss`](Papers/arxiv_2308_16858/Losses.lean) exhibits `N = 1`, `w = !₂[1]`, `β = 0`, `x = !₂[1/2]`, `y = 1`, where `sampleMisclassLoss = 0` and `slackLoss = 1/2`.
- **Exact identity**: [`Papers.arxiv_2308_16858.slackLoss_eq_hingeLoss`](Papers/arxiv_2308_16858/Losses.lean) proves `slackLoss v = hingeLoss v` for all `v : ℝ`.

---

### 3. Parenthesization of Squared Hinge Loss (`main.tex:191`, Section 2.1)

- **Source statement (`main.tex:191`, Eq. (5))**: $\rho_{\mathrm{hinge}}^2(v) = \max\{(1 - v)^2, 0\}$.
- **Observation**: Because $(1 - v)^2 \ge 0$ everywhere on $\mathbb{R}$, $\max\{(1 - v)^2, 0\} = (1 - v)^2$ unconditionally and does not vanish for $v \ge 1$. The squared hinge loss used throughout the paper is $(\rho_{\mathrm{hinge}}(v))^2 = (\max(1 - v, 0))^2$.
- **Lean counterexample**: [`Papers.arxiv_2308_16858.source_sqHingeLoss_ne_sqHingeLoss`](Papers/arxiv_2308_16858/Losses.lean) proves `∀ v, max ((1 - v) ^ 2) 0 = (1 - v) ^ 2` and `max ((1 - 2) ^ 2) 0 ≠ sqHingeLoss 2` (`1 ≠ 0`).
- **Definition used**: [`Papers.arxiv_2308_16858.sqHingeLoss`](Papers/arxiv_2308_16858/Losses.lean) defines `sqHingeLoss v := (hingeLoss v) ^ 2`.

---

### 4. Sign Error in Gradients of Squared Hinge Loss (`main.tex:276`, Sec. 2.3; `main.tex:494`, Sec. 4.3)

- **Source statements**:
  - `main.tex:276`: $\nabla g(\mathbf{v}) = \big(\max(2(v_k - 1), 0)\big)_{1 \le k \le K}$.
  - `main.tex:494`: $\nabla \Phi_k(\boldsymbol{\theta}) = \mathbf{L}_k \max(2(\mathbf{L}_k^\top \boldsymbol{\theta} - 1), 0) + \nabla \widetilde{f}(\boldsymbol{\theta})$.
- **Observation**: Since $\rho_{\mathrm{hinge}}^2(v) = (1 - v)^2$ for $v \le 1$ and $0$ for $v \ge 1$, its derivative is $\min(2(v - 1), 0) = -2 \rho_{\mathrm{hinge}}(v) \le 0$ rather than $\max(2(v - 1), 0) \ge 0$.
- **Lean counterexamples**:
  - [`Papers.arxiv_2308_16858.source_grad_dataFidelity_ne_grad`](Papers/arxiv_2308_16858/ProblemFormulation.lean) proves that `v ↦ (max (2 * (v k - 1)) 0)_k` is not the gradient of `dataFidelity` at `v = 0` (`K = 1`).
  - [`Papers.arxiv_2308_16858.source_grad_sampleObjective_ne_grad`](Papers/arxiv_2308_16858/StochasticHybrid.lean) proves the analogous failure for the per-sample gradient at `θ = 0` (`K = 1, N = 1`).
- **Repaired gradients**: [`Papers.arxiv_2308_16858.hasGradientAt_dataFidelity`](Papers/arxiv_2308_16858/ProblemFormulation.lean), [`Papers.arxiv_2308_16858.hasGradientAt_svmObjective`](Papers/arxiv_2308_16858/ProblemFormulation.lean), and [`Papers.arxiv_2308_16858.hasGradientAt_sampleObjective`](Papers/arxiv_2308_16858/StochasticHybrid.lean) establish the exact Fréchet derivatives using `-2 * hingeLoss`.

---

### 5. Proposition 2 Half-Quadratic Weights at $w = 0$ (`main.tex:336–350`, Section 3.2)

- **Source statement (`main.tex:349`, `\label{prp:sHingeMM}`)**:
  Proposition 2 constructs the majorizing curvature matrix $\mathbf{A}(\boldsymbol{\theta})$ using $\psi : w \mapsto \varphi'(w) / w$ for any potential $\varphi$ satisfying the requirements in Section 2.2 (`IsPotential`).
- **Observation**:
  1. At $w = 0$, $\varphi'(0) = 0$, so the literal formula $\varphi'(0)/0$ is undefined (and evaluates to $0$ in totalized arithmetic), causing `quadMajorant` with `curvMatrix` to fail `IsTangentMajorant` at $\boldsymbol{\theta}' = \mathbf{0}$ even for the hyperbolic potential (`lam = 1, δ = 1, η = 0`).
  2. More fundamentally, the three requirements of Section 2.2 (`IsPotential`: even, globally differentiable, $\varphi(\sqrt{\cdot})$ concave on $[0, +\infty)$) do *not* guarantee that any finite value $\psi(0) = c \in \mathbb{R}$ yields a quadratic tangent majorant at $w' = 0$: for $\varphi(w) = |w|^{3/2}$, $\varphi$ satisfies all three requirements of `IsPotential`, yet grows as $|w|^{3/2} \gg \frac{c}{2} w^2$ near $0$, refuting quadratic majorization for every $c \in \mathbb{R}$.
- **Lean counterexamples**:
  - [`Papers.arxiv_2308_16858.prop2_literal_quotient_false_at_zero`](Papers/arxiv_2308_16858/Majorization.lean) refutes `IsTangentMajorant` at `θ' = 0` for `ψ w := deriv (hyperbolicPotential 1 1) w / w`.
  - [`Papers.arxiv_2308_16858.isPotential_absRpowThreeHalves`](Papers/arxiv_2308_16858/Majorization.lean) and [`Papers.arxiv_2308_16858.prop2_no_extension_for_abs_rpow`](Papers/arxiv_2308_16858/Majorization.lean) prove that `absRpowThreeHalves (w) = |w| ^ (3/2)` satisfies `IsPotential` while failing `IsTangentMajorant` at `θ' = 0` for every `c : ℝ`.
- **Sharp repair**: Requiring `∀ w ≠ 0, ψ w = deriv φ w / w` together with `∀ w, φ w ≤ φ 0 + (ψ 0 / 2) * w ^ 2` repairs Proposition 2 cleanly in [`Papers.arxiv_2308_16858.isTangentMajorant_curvMatrix`](Papers/arxiv_2308_16858/Majorization.lean) and [`Papers.arxiv_2308_16858.isTangentMajorant_isoCurvMatrix`](Papers/arxiv_2308_16858/Majorization.lean), and both conditions are verified for `hyperbolicPsi`, `welshPsi`, and `0` in `Majorization.lean`.

---

### 6. Theorem 1: Joint Strong Convexity vs. Strict $w$-Convexity and Two-Class Requirement (`main.tex:473–482`, Section 4.2.3)

- **Source statement (`main.tex:475`)**:
  > *"Moreover, if $\eta > 0$ and $\varphi$ is given by (8) [hyperbolic potential], $\Phi$ is strongly convex, and $(\boldsymbol{\theta}^{(n)})_{n \in \mathbb{N}}$ converges to its unique minimizer."*
- **Observation**:
  1. **Lack of joint strong convexity in $\boldsymbol{\theta} = (\mathbf{w}, \beta)$**: Even on linearly separable two-class datasets with strictly positive $\lambda, \delta, \eta > 0$, $\Phi$ is *not* strongly convex in $\boldsymbol{\theta} = (\mathbf{w}, \beta)$. The regularization term depends only on $\mathbf{w}$, and on any interior feasible strip where $y_k(\mathbf{w}^\top \mathbf{x}_k + \beta) \ge 1$ for all $k$, the squared-hinge fidelity vanishes identically, making $\beta \mapsto \Phi(\mathbf{w}, \beta)$ locally constant.
  2. **Tacit two-class assumption for coercivity and uniqueness**: When only a single label class appears in the training set (e.g. $y_k = 1$ for all $k$), shifting $\beta \to +\infty$ leaves the data fidelity at $0$ for large $\beta$, so $\Phi$ is neither coercive nor uniquely minimized even when $\lambda, \delta, \eta > 0$ (whereas Section 2.1 Remark 1 already noted the setting where both classes are nonempty).
  3. **Coercivity for the bounded nonconvex Welsh potential (`0 < η` vs. `Bornology.IsBounded`)**: Because the Welsh potential `welshPotential` in Eq. (9) is bounded above by $\lambda$, global coercivity of $\Phi$ (`tendsto_cocompact_svmObjective_welsh`) requires $0 < \eta$ in addition to both label classes being nonempty. Accordingly, the coercive global convergence theorems without an explicit trajectory boundedness hypothesis (`thm1_fullMM_welsh`, `thm1_mm3MG_welsh`, `thm1_gradMM_welsh`, `thm1_isoFullMM_welsh`, `thm1_gd_welsh`) assume `0 < η`, whereas the `0 ≤ η` case (`0 < lam ∨ 0 < η`) is covered under an explicit `Bornology.IsBounded` trajectory hypothesis in `thm1_*_welsh_of_isBounded` (`Convergence.lean`).
- **Lean counterexamples**:
  - [`Papers.arxiv_2308_16858.not_strongConvexOn_svmObjective_hyperbolic`](Papers/arxiv_2308_16858/KLCoercivity.lean) constructs a linearly separable two-class dataset (`K = 2, N = 1`, `x = ![!₂[1], !₂[-1]]`, `y = ![1, -1]`, `lam = δ = η = 1`) where `svmObjective` is constant in `β ∈ [-1/2, 1/2]` at `w = !₂[2]` and violates `StrongConvexOn Set.univ c` for every `c > 0`.
  - [`Papers.arxiv_2308_16858.exists_not_tendsto_cocompact_and_not_unique_min_one_class`](Papers/arxiv_2308_16858/KLCoercivity.lean) constructs a one-class example (`K = 1, N = 1, lam = δ = η = 1`) that fails cocompact coercivity and admits distinct global minimizers `!₂[0, 1] ≠ !₂[0, 2]`.
- **Repaired global uniqueness and Theorem 1 convergence**: Assuming both classes are nonempty (`(∃ kPos, y kPos = 1) ∧ (∃ kNeg, y kNeg = -1)`), coercivity (`tendsto_cocompact_svmObjective_hyperbolic`), strict convexity in `w` (`strictConvexOn_regFunctional_hyperbolic`), and margin-strict midpoint analysis yield the unique global minimizer theorem [`Papers.arxiv_2308_16858.exists_unique_isMinOn_svmObjective_hyperbolic`](Papers/arxiv_2308_16858/KLCoercivity.lean), from which all conclusions of Theorem 1 (finite-length convergence to the unique global minimizer for Full MM, 3MG, Gradient-MM, Isotropic MM, GD, and hybrid warm-up variants) follow in [`Papers.arxiv_2308_16858.Convergence`](Papers/arxiv_2308_16858/Convergence.lean).

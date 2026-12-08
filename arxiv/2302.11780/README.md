# Improving the Generalization via Coupled Tensor Norm Regularization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, variational-analysis preliminaries,
regularized classification models, smoothness and Lipschitz-gradient theorems, convergence proofs,
and formalization errata for:

> Ying Gao, Yunfei Qu, Chunfeng Cui, and Deren Han, *"Improving the generalization via coupled
> tensor norm regularization"*, `arXiv:2302.11780v1` (`math.OC`, 2023).

## Formalization Notes

The notes below record compiled-source statement discrepancies encountered while formalizing Ying
Gao, Yunfei Qu, Chunfeng Cui, and Deren Han, *"Improving the generalization via coupled tensor norm
regularization"*, `arXiv:2302.11780v1` (`Manuscript.tex`). Each item pairs a compiling
counterexample on canonical domain carriers with the corresponding amended statement proved under
standard Lean axioms.

---

### 1. Section 3, Theorem 3.1 (`Manuscript.tex`, lines 385–391, )

- **Compiled statement**: For $X \in \mathbb{R}^{n \times m}$ and $\xi \in \mathbb{R}^{n \times c}$,
  Theorem 3.1 states without rank or non-vanishing hypotheses on $X$ that the horizontal matrix
  concatenation function $g(\xi) = \|X, \xi\|_*$ is not a norm and is a convex, nonsmooth function
  of $\xi$.
- **Note**:
  1. When $X = 0$, $g(\xi) = \|0, \xi\|_* = \|\xi\|_*$ coincides with the nuclear norm; $g$ fails
     to be a seminorm (or norm) if and only if $X \ne 0$.
  2. Whenever $X$ has full row rank ($\mathrm{rank}(X) = n$, which holds generically in the
     small-sample regime $n \le m$ studied in Subsection 3.1), $X X^\top$ is strictly positive
     definite, so $X X^\top + \xi \xi^\top \succ 0$ for all $\xi \in \mathbb{R}^{n \times c}$ and
     $g(\xi) = \mathrm{tr}\bigl((X X^\top + \xi \xi^\top)^{1/2}\bigr)$ is globally $C^\infty$
     smooth everywhere on $\mathbb{R}^{n \times c}$.
- **Counterexample**: `Papers.arxiv_2302_11780.erratum_thm31_counterexample`
  (`LinearSmoothness.lean`) exhibits the $2 \times 3$ matrix
  $X_0 = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \end{pmatrix}$ of rank $2$, for which
  `concatNuclearFun X₀ : Matrix (Fin 2) (Fin 2) ℝ → ℝ` is globally $C^\infty$ and everywhere
  Fréchet differentiable.
- **Amended statements**:
  - `not_exists_seminorm_eq_concatNuclearFun` (`CoupledNorm.lean`): `concatNuclearFun X` admits no
    seminorm representation iff $X \ne 0$.
  - `not_differentiableAt_concatNuclearFun_zero_of_rank_lt` (`CoupledNorm.lean`) and
    `differentiable_concatNuclearFun_iff` / `contDiff_concatNuclearFun_iff`
    (`LinearSmoothness.lean`): for nonempty $c$, `concatNuclearFun X` is everywhere differentiable
    (equivalently $C^\infty$) on $\mathbb{R}^{n \times c}$ if and only if $\mathrm{rank}(X) = n$,
    and is not differentiable at $\xi = 0$ whenever $\mathrm{rank}(X) < n$.

---

### 2. Section 3, Theorem 3.2(ii) (`Manuscript.tex`, lines 419–420, )

- **Compiled statement**: Theorem 3.2(ii) states that if $f_\theta(\mathcal{X})$ is a general
  nonconvex and nonsmooth function with respect to $\theta$, then the coupled regularizer
  $R(\theta) = \|X_{(1)}, f_\theta(\mathcal{X})\|_*$ is nonconvex and nonsmooth.
- **Note**: Because $\|X_{(1)}, B\|_* = \mathrm{tr}\bigl((X_{(1)} X_{(1)}^\top + B B^\top)^{1/2}\bigr)$
  is invariant under right multiplication of $B$ by orthogonal matrices, rotational kinks and
  oscillations in $f_\theta(\mathcal{X})$ can cancel completely in $f_\theta(\mathcal{X}) f_\theta(\mathcal{X})^\top$,
  producing a globally convex and $C^\infty$ smooth composite regularizer $R(\theta)$.
- **Counterexample**: `Papers.arxiv_2302_11780.erratum_thm32ii_counterexample`
  (`CoupledNorm.lean`) sets $X_{(1)} = I_2$ and
  $f_t = \begin{pmatrix} |t|\cos t & |t|\sin t \\ 0 & 0 \end{pmatrix}$ for $t \in \mathbb{R}$: $f$
  is not differentiable at $t = 0$ and its $(0, 0)$ entry is neither convex nor concave on
  $\mathbb{R}$, whereas $R(t) = \sqrt{1 + t^2} + 1$ is globally convex and $C^\infty$ smooth on
  $\mathbb{R}$.
- **Amended statements**: On concrete two-layer ReLU neural networks (`reluTwoLayerFeature`),
  `not_convexOn_coupledReg_reluTwoLayerFeature` and
  `exists_not_differentiableAt_coupledReg_reluTwoLayerFeature` (`CoupledNorm.lean`) establish that
  $R(\theta)$ is genuinely nonconvex and not everywhere Fréchet differentiable.

---

### 3. Subsection 3.1, Lemma 3.1(ii), Equation `\eqref{GDL}`, and Theorem 3.3 (`Manuscript.tex`, lines 469, 500, 518, 526–529)

- **Compiled statements**:
  1. Equation `\eqref{GDL}` (line 518) prints the weight iteration as
     $W^{k+1} = W^k + \alpha_k \nabla G(W^k)$ with a $+$ sign, while lines 513, 520–521, and 533
     describe gradient descent with Wolfe–Powell sufficient decrease (`\cite{more1994line}`,
     `\cite[Theorem 2.5.7]{sun2006optimization}`).
  2. Lemma 3.1(ii) (line 469; proof line 500: *"Under the assumption that all singular values of
     $X W^\top$ is nonzero for all $W$"*) and Theorem 3.3 (line 527) assume nonvanishing singular
     values of $X W^\top$, and line 506 bounds $\|\nabla R(W) - \nabla R(\hat W)\|_F$ via the
     pair-dependent ratio $\lambda_{\max}(X^\top X) / \sigma_{\min}([W X^\top, \hat W X^\top])$.
- **Discrepancies**:
  1. At any nonstationary iterate $\nabla G(W^k) \ne 0$ of the convex objective $G$, stepping along
     $+\alpha_k \nabla G(W^k)$ with $\alpha_k > 0$ strictly increases $G$ and violates Armijo
     sufficient decrease.
  2. Whenever $n, c \ge 1$, the matrix $X W^\top$ vanishes at $W = 0$ (which is also the paper's
     initialization $W^0 = 0$ on line 893), so all of its singular values are zero there and no
     matrix $X$ satisfies the universal nonvanishing singular-value condition across
     $W \in \mathbb{R}^{c \times m}$. Moreover, $\nabla R(W)$ is globally Lipschitz with constant
     $\|X\|_2$ unconditionally for every $X \in \mathbb{R}^{n \times m}$.
- **Counterexamples**:
  - `strictIncrease_of_ascent_step`, `not_armijo_of_ascent_step`, and
    `erratum_gdl_plus_sign_counterexample` (`LogisticRegression.lean`): on the one-hot $2 \times 2$
    MLR problem $X = I_2$, $Y = I_2$, $\lambda = 1$, $W^0 = 0$, $\alpha_k = 1$, the literal $+$
    iteration strictly increases $G(W^k)$ at every step with $\|W^k\|_F \to +\infty$ and admits no
    accumulation point.
  - `not_forall_singularValues_mul_transpose_ne_zero` (`LogisticRegression.lean`): disproves
    universal nonvanishing singular values of $X W^\top$ whenever $n, c$ are nonempty.
- **Amended statements**:
  - `norm_coupledRegMulTransposeGrad_sub_le`, `hasLipschitzGrad_coupledReg_mulTranspose`, and
    `contDiff_one_coupledReg_mulTranspose` (`LipschitzGrad.lean`): $\nabla R$ is unconditionally
    globally $\|X\|_2$-Lipschitz and $R$ is globally $C^1$ for arbitrary $X \in \mathbb{R}^{n \times m}$.
  - `exists_wolfeGDIterates_mlrObjective`, `mlrObjective_wolfe_convergence`, and
    `exists_smallSample_mlr_wolfe_clusterPt_minimizer` (`LogisticRegression.lean`): for the descent
    update $W^{k+1} = W^k - \alpha_k \nabla G(W^k)$ under Wolfe–Powell line search, valid iterate
    sequences exist unconditionally from every $W^0$ (including $W^0 = 0$), satisfy
    $\|\nabla G(W^k)\|_F \to 0$, and have every accumulation point $W^*$ a global minimizer of $G$.

---

### 4. Subsection 3.2, Theorem 3.4 (`Manuscript.tex`, lines 604–609, )

- **Compiled statement**: Theorem 3.4 asserts that under Assumption 3.1 (epigraphical Clarke
  regularity and KŁ property of $\mathcal{L}(\theta, \xi)$, plus a uniform bound $\|g_f\| \le \rho$
  on $\partial f_\theta(\mathcal{X})$), for any sequence $\{(\theta^k, \xi^k)\}_{k \ge 0}$
  generated by Algorithm 1, $\{\xi^k\}_{k \ge 0}$ has finite length and converges globally to a
  point $\xi^*$, and every limit point $\theta^*$ of $\{\theta^k\}_{k \ge 0}$ forms a critical
  point $(\theta^*, \xi^*)$ of $\mathcal{L}$.
- **Note**: Line 609 of the proof explicitly invokes the conditions for a *bounded*
  approximate gradient-like descent sequence from Gur, Sabach, and Shtern (2022, Definition 2 &
  Theorem 1), whereas boundedness of $\{\theta^k\}_{k \ge 0}$ is omitted from the hypothesis list
  of Theorem 3.4. Without boundedness of $\{\theta^k\}_{k \ge 0}$, the KŁ constants along escaping
  parameter iterates can degenerate so that $\{\xi^k\}_{k \ge 0}$ winds with harmonic angular steps
  of infinite total length and fails to converge.
- **Counterexample**: `Papers.arxiv_2302_11780.erratum_thm34_unbounded_theta_counterexample`
  (`ReLURegularity.lean`) constructs a globally real-analytic $1 \times 2$ model ($X_1 = (1)$,
  $\lambda = 1$, $\mu = 1$, nonnegative smooth loss $\ell(Z) = \frac{1}{2}\|Z\|_F^2$, bounded-slope
  real-analytic spiral feature map $f : \mathbb{R} \to \mathbb{R}^{1 \times 2}$) satisfying
  `SatisfiesDnnAssumptions` globally and `IsDnnAltMinSeq` (initialized at $\xi^0 = 0$ with exact
  global $\xi$-minimizers) for which $\|\theta^k\| \to +\infty$,
  $\sum_{k=0}^\infty \|\xi^{k+1} - \xi^k\|_F = +\infty$, and $\{\xi^k\}_{k \ge 0}$ has no limit.
- **Amended statements**: `isBounded_range_xi_of_isBounded_range_theta`,
  `dnnAltMin_kl_convergence_on`, `dnnAltMin_kl_convergence`, and `inexact_dnnAltMin_kl_convergence`
  (`AlternatingConvergence.lean`) prove that adding boundedness of $\{\theta^k\}_{k \ge 0}$
  automatically forces $\{\xi^k\}_{k \ge 0}$ to be bounded, yields finite length
  $\sum_{k=0}^\infty \|\xi^{k+1} - \xi^k\|_F < \infty$ and global convergence $\xi^k \to \xi^*$,
  guarantees existence of parameter cluster points $\theta^*$, and ensures every cluster point
  $(\theta^*, \xi^*)$ satisfies $0 \in \partial \mathcal{L}(\theta^*, \xi^*)$.

## Source & Attribution

- **Title**: *Improving the generalization via coupled tensor norm regularization*
- **Author(s)**: Ying Gao, Yunfei Qu, Chunfeng Cui, Deren Han
- **Copyright**: Copyright © 2023 Ying Gao, Yunfei Qu, Chunfeng Cui, Deren Han (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11780 (`arXiv:2302.11780v1`); arXiv `math.OC` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live inside `namespace Papers.arxiv_2302_11780` (exported via
`Papers/arxiv_2302_11780/`) and are proved under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero external megatheorems and zero open-conjecture
hypotheses.

- **Formalized mathematical content (Sections 2 and 3)**: Every mathematical definition,
  assumption, lemma, theorem, algorithm update model, and remark in Sections 2 and 3 of
  `arXiv:2302.11780v1` (`Manuscript.tex`, lines 265–753) is formalized on canonical tensor,
  matrix, functional-calculus, and nonsmooth variational-analysis carriers. Where a printed
  statement in `arXiv:2302.11780v1` omits a rank/boundedness hypothesis, overstates a universal
  implication, or contains a sign typo, both a compiling counterexample on genuine domain carriers
  and the sharp amended theorem are proved (see `## Formalization Notes`).
- **Empirical benchmark boundary (Section 4 & Appendix)**: Section 4 (`Manuscript.tex`, lines
  757–1061) and the Appendix (`Manuscript.tex`, lines 1411–1495) report empirical classification
  accuracies and hyperparameter tables on external datasets (ORL, Yale, AR10P, Lung, TOX-171,
  Lymphoma, Fashion-MNIST, CIFAR-10, Brain Tumor) without additional mathematical theorems; those
  empirical benchmark tables are outside theorem scope.

## Module Map

| Module | Contents | Source correspondence (`Manuscript.tex`) |
|:--- |:--- |:--- |
| `CoupledNorm.lean` | Mode-$k$ unfoldings, multilinear rank, Tucker unfolding identity, overlapped coupled tensor-matrix norm `coupledTensorNorm`, epigraphical Clarke regularity `IsClarkeRegularFunAt` and finite-sum subdifferential calculus, empirical risk `empiricalLoss`, horizontal concatenation nuclear function `concatNuclearFun` and exact subdifferential `concatNuclearSubdiff`, rank-deficient nonsmoothness at $0$, affine/linear convexity and compact-SVD gradients of `coupledReg`, rotational counterexample to unqualified Theorem 3.2(ii), and nonconvexity/nonsmoothness on two-layer ReLU networks `reluTwoLayerFeature`. | §2, §3, Theorem 3.1, Theorem 3.2 |
| `LinearSmoothness.lean` | Positive-semidefinite square root `psdSqrt`, nuclear-norm trace identity, Löwner–Heinz square-root and inverse square-root monotonicity, full-row-rank $C^\infty$ smoothness (`contDiff_concatNuclearFun_of_rank_eq`), exact global differentiability and $C^\infty$ characterizations (`differentiable_concatNuclearFun_iff`, `contDiff_concatNuclearFun_iff`), and the $2 \times 3$ full-row-rank counterexample (`erratum_thm31_counterexample`). | §3, Theorem 3.1 & §3.1 spectral prerequisites |
| `LipschitzGrad.lean` | Frobenius gradient maps `coupledRegMulTransposeGrad` and `coupledRegMulGrad`, compact-SVD closed forms, and unconditional global $\|X\|_2$-Lipschitz gradient bounds (`norm_coupledRegMulTransposeGrad_sub_le`, `hasLipschitzGrad_coupledReg_mulTranspose`, `contDiff_one_coupledReg_mulTranspose`, and $X M$ counterparts) with zero singular-value hypotheses. | §3, Theorem 3.2(i) & §3.1, Lemma 3.1(i)–(ii) |
| `LogisticRegression.lean` | Softmax probabilities `mlrProb`, one-hot/simplex labels `IsOneHot`, cross-entropy loss `crossEntropyLoss`, regularized MLR objective `mlrObjective`, convexity, nonnegativity, $C^\infty$ loss smoothness, unconditional global Lipschitz gradient of $G(W)$, counterexamples to universal nonvanishing singular values of $X W^\top$ and the $+$ sign in `\eqref{GDL}`, and unconditional Wolfe–Powell gradient-descent existence and global convergence (`exists_wolfeGDIterates_mlrObjective`, `mlrObjective_wolfe_convergence`, `exists_smallSample_mlr_wolfe_clusterPt_minimizer`). | §3.1 (, , , Theorem 3.3) |
| `DeepNeuralNetwork.lean` | Regularized DNN objective `dnnRegularizedObj`, quadratic-penalty splitting objective `dnnPenaltyObj`, sample-separable $\theta$-subproblem (`dnnThetaSubproblem_eq_sum_samples`), strongly convex $\xi$-subproblem (`strictConvexOn_dnnXiSubproblem`, `existsUnique_isMinOn_dnnXiSubproblem`, `dnnXiExactUpdate`), real-analytic multi-class cross-entropy loss `crossEntropyMatrixLoss`, regularity/KŁ/bounded-Jacobian conditions (`SatisfiesDnnAssumptionsOn`, `SatisfiesDnnAssumptions`), alternating-minimization iterate predicate `IsDnnAltMinSeq`, sufficient decrease `dnnAltMin_sufficient_decrease`, and relative subgradient bound `dnnAltMin_subgradient_bound`. | §3.2 (–, Algorithm 1 , Assumption 3.1 , , ) |
| `AlternatingConvergence.lean` | Continuity and subsequence `limsup` inequality (`continuous_dnnPenaltyObj`, `limsup_dnnPenaltyObj_le`), approximate gradient-like descent sequences `IsApproxGradLikeDescentSeq` and inexact stopping criteria (`isApproxGradLikeDescentSeq_of_inexact_criteria`, `approxGradLikeDescentSeq_stationarity`), automatic boundedness of $\{\xi^k\}$ from bounded $\{\theta^k\}$ (`isBounded_range_xi_of_isBounded_range_theta`), inexact and exact KŁ finite-length global convergence (`inexact_dnnAltMin_kl_convergence`, `dnnAltMin_kl_convergence_on`, `dnnAltMin_kl_convergence`), and a non-degenerate $2 \times 2$ one-hot cross-entropy sinusoidal network witness (`exists_dnnAltMin_kl_convergence_witness`). | §3.2, Theorem 3.4 & Remark 3.1 |
| `ReLURegularity.lean` | Local invariance of epigraphical Clarke regularity (`IsClarkeRegularFunAt.congr_nhds`), Hilbert parameter carrier `ReLUTwoLayerParam` and evaluation `reluTwoLayerNet`, local epigraphical Clarke regularity of `dnnPenaltyObj` on open non-zero pre-activation chambers (`eventually_isClarkeRegularFunAt_dnnPenaltyObj_reluTwoLayerNet`, `exists_reluTwoLayerNet_nonsmooth_clarkeRegular_nhds`), and the unbounded-parameter counterexample to Theorem 3.4 (`erratum_thm34_unbounded_theta_counterexample`). | §3.2, Remark 3.2 & Theorem 3.4 |

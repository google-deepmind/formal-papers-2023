# MGProx: A Nonsmooth Multigrid Proximal Gradient Method with Adaptive Restriction for Strongly Convex Optimization (`arXiv:2302.04077v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algorithms, intermediate lemmas, propositions,
theorems, corollaries, and counterexamples of `arXiv:2302.04077v3` inside
`namespace Papers.arxiv_2302_04077`, verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies encountered while formalizing
Andersen Ang, Hans De Sterck, and Stephen Vavasis, *"MGProx: A Nonsmooth Multigrid Proximal Gradient
Method with Adaptive Restriction for Strongly Convex Optimization"* (`arXiv:2302.04077v3`,
DOI `10.1137/23m1552140`, *SIAM Journal on Optimization*). All referenced counterexamples and
amended theorems are proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) inside `namespace Papers.arxiv_2302_04077`.

---

### 1. Derivative Lipschitz Constant in Remark 1 (`1intro.tex:180`)

- **Compiled statement**: In Remark 1 (`1intro.tex`, lines
  169–201), for $f(x) = x^2 e^{-x^2}$ with $f'(x) = 2 e^{-x^2} x (1 - x^2)$, line 180 writes that
  $f'(x)$ has a global Lipschitz constant of about $0.58$, using $\alpha = 1 < 1 / 0.58$ to justify
  monotone descent of the unit-step gradient map $\rho(x) = x - f'(x)$.
- **Note**: Differentiating $f'(x)$ gives
  $f''(x) = 2 e^{-x^2}(1 - 5 x^2 + 2 x^4)$, so $f''(0) = 2$ (whereas $\approx 0.58$ is only a local
  extremal magnitude on $|x| \ge 1$). Consequently $f'$ is not $K$-Lipschitz on $\mathbb{R}$ for any
  $K < 2$; concretely, between $x = 1/4$ and $y = 0$, the secant slope $|f'(1/4) - f'(0)| / (1/4)$
  already exceeds $1.76 > 0.58$.
- **Counterexamples & adjusted formulation (`Papers/arxiv_2302_04077/NashCounterexample.lean`)**:
  - Disproofs: `not_lipschitzWith_nashDeriv_of_lt_two`, `not_lipschitzWith_nashDeriv_point58`,
    `nashDeriv_slope_zero_quarter_gt_point58`, `exists_nashDeriv_slope_gt_point58`.
  - Amended theorems: `abs_nashSecondDeriv_le_two`, `lipschitzWith_two_nashDeriv`, and
    `hasLipschitzGrad_two_nashObj` establish the sharp global Lipschitz constant $L = 2$;
    `nashObj_nashGradStep_le` proves directly via exponential bounds that $f(x - f'(x)) \le f(x)$
    nonetheless holds globally for all $x \in \mathbb{R}$, so the interlaced 2-cycle
    counterexample (`exists_nash_mgopt_counterexample`) remains valid.

---

### 2. Coarse Composition Direction and Kernel Obstruction in Definition 2.1, Section 2.3, and Lemma 2.2 (`2mgprox.tex:27, 130, 158, 164, 171–209`)

- **Compiled statement**: Definition 2.1 (`2mgprox.tex:25–32`) writes
  $f_{\ell+1}(x_{\ell+1}) \coloneqq f_\ell(R x_\ell)$ with a fine-to-coarse restriction operator
  $R : \mathbb{R}^{n_\ell} \to \mathbb{R}^{n_{\ell+1}}$ ($n_{\ell+1} < n_\ell$), and Section 2.3
  (`2mgprox.tex:130, 158, 164`) writes $F_{\ell+1} \coloneqq F_\ell \circ R$ and
  $\partial(F_\ell \circ R)(x) = R^\top \partial F_\ell(R x)$. In Lemma 2.2 (`2mgprox.tex:171–209`),
  the statement reads: *"Given a function
  $F : \mathbb{R}^n \to \overline{\mathbb{R}}$ that is $\mu$-strongly convex and a rank-$n$
  matrix $R \in \mathbb{R}^{m \times n}$, the function $F \circ R$ is $\mu \sigma_n^2$-strongly
  convex, where $\sigma_n$ is the $n$th singular value of $R$."*
- **Note**: Precomposing a fine function $F_\ell$ to obtain a coarse objective
  $F_{\ell+1} = F_\ell \circ M$ on $\mathbb{R}^{n_{\ell+1}}$ requires a coarse-to-fine
  prolongation/embedding $M : \mathbb{R}^{n_{\ell+1}} \to \mathbb{R}^{n_\ell}$ ($n_\ell \ge n_{\ell+1}$)
  that is bounded below ($\sigma \|u\| \le \|M u\|$ with $\sigma > 0$, i.e., trivial kernel;
  correspondingly, Lemma 2.2 has $F : \mathbb{R}^m \to \overline{\mathbb{R}}$ rather than
  $\mathbb{R}^n \to \overline{\mathbb{R}}$ for $R \in \mathbb{R}^{m \times n}$ of rank $n \le m$).
  Whenever a linear map $M : H_1 \to_L H_0$ has $\ker M \neq \{0\}$ — and in particular for every
  fine-to-coarse map $\mathbb{R}^{n_0} \to \mathbb{R}^{n_1}$ with $n_1 < n_0$, such as
  $\mathbb{R}^2 \to \mathbb{R}^1$ — $F \circ M$ is constant along $\ker M$ and cannot be
  $\mu'$-strongly convex for any $\mu' > 0$.
- **Counterexamples & adjusted formulation (`Papers/arxiv_2302_04077/Basic.lean`)**:
  - Disproofs: `not_strongConvexOn_mgproxCoarseObj_of_ker_ne_bot` and
    `not_exists_strongConvexOn_comp_fin2_to_fin1`.
  - Amended theorem: `strongConvexOn_mgproxCoarseObj` proves $(\mu \sigma^2)$-strong convexity of
    $F \circ M$ for any continuous linear coarse-to-fine map $M : H_1 \to_L H_0$ satisfying
    $\sigma \|u\| \le \|M u\|$ ($\sigma > 0$).

---

### 3. Quadratic Model Curvature, Auxiliary Step (iv), and Rate Denominator in Section 3 and Appendix B (`3NesterovMGProx.tex:36, 55–70`; `appendix_FMGProx.tex:16, 23, 43, 447–631`)

- **Compiled statements**:
  1. In Appendix B (`appendix_FMGProx.tex:14–44`), the quadratic model definitions for $f$ and $F$
     use curvature $\frac{1}{2L}\|x - y^k\|_2^2$, the auxiliary gradient-mapping definition sets
     $g^k \coloneqq (y^k - x^*_k(y^k)) / L$, and Algorithm 3 Step (iv)
     (`3NesterovMGProx.tex:36`) updates
     $z^{k+1} = z^k - \frac{\alpha^k}{\gamma^{k+1}} \frac{y^k - x^{k+1}}{L_0}$.
  2. Theorem 3.1 (`3NesterovMGProx.tex:52–81`), Theorem 7.4
     (`appendix_FMGProx.tex:442–606`), and Corollary 7.5
     (`appendix_FMGProx.tex:610–631`) state the
     denominator
     $(2\sqrt{L_0} - \sqrt{\gamma^0})^2 + 2\gamma^0(2\sqrt{L_0} - 1)k + \gamma^0 k^2$.
- **Mathematical discrepancies**:
  1. For an $L$-smooth function $f$, the quadratic over-estimator has curvature
     $\frac{L}{2}\|x - y^k\|_2^2$ (not $\frac{1}{2L}\|x - y^k\|_2^2$), its composite minimizer is
     the proximal-gradient iterate $\tilde{x}^{k+1} = \mathrm{prox}_{g/L}(y^k - \frac{1}{L}\nabla f(y^k))$,
     and the associated gradient mapping matching `(A7)` (`appendix_FMGProx.tex:141–144, 225–230`)
     is $g^k = G_L(y^k) = L(y^k - \tilde{x}^{k+1})$ (evaluated at $\tilde{x}^{k+1}$ prior to the
     monotone `MGProx` improvement step $x^{k+1}$ satisfying $F_0(x^{k+1}) \le F_0(\tilde{x}^{k+1})$).
     With $\frac{1}{2L}$, condition `(A0)` fails for $L > 1$ (e.g. $f(x) = 2x^2$, $L = 4$, $y = 1$),
     and dividing by $L_0$ in Step (iv) violates the $\mathcal{O}(1/k^2)$ Nesterov bound.
  2. In the proof of Theorem 7.4 (`appendix_FMGProx.tex:567, 588–603`), $\theta^k = 1/\sqrt{\lambda^k}$
     accumulates $k$ steps from $\theta^0 = 1$ ($\theta^k \ge 1 + \frac{k}{2}\sqrt{\gamma^0 / L_0}$,
     strict for $k \ge 1$, giving denominator $(2\sqrt{L_0} + \sqrt{\gamma^0} k)^2$); moreover, when
     expanding the shifted $(k - 1)$ expression on lines 599–600, $(4\sqrt{L_0 \gamma^0} - 2\gamma^0)k$
     was factored as $2(2\sqrt{L_0}\sqrt{\gamma^0} - \sqrt{\gamma^0})\sqrt{\gamma^0}k =
     2\gamma^0(2\sqrt{L_0} - 1)k$ instead of $2\sqrt{\gamma^0}(2\sqrt{L_0} - \sqrt{\gamma^0})k$. At
     $(L_0, \gamma^0, k) = (1, 4, 0)$ the stated denominator vanishes while $\lambda^0 = 1$, and at
     $(L_0, \gamma^0, k) = (100, 100, 1)$ both Theorem 7.4 ($\lambda^1 = \frac{3 - \sqrt{5}}{2} >
     0.1$) and Theorem 3.1 / Corollary 7.5 (on two-level strongly convex + $\ell_1$ `FastMGProx` on
     $\mathbb{R}^2 \to \mathbb{R}^1$, where $F_0(x^1) - F_0^* > 7.595 > 7.05$) fail.
- **Counterexamples & adjusted formulations (`Papers/arxiv_2302_04077/EstimateSequence.lean`, `Papers/arxiv_2302_04077/FastMGProx.lean`)**:
  - Disproofs: `literal_quadModel_counterexample`, `literal_lambda_rate_counterexample`,
    `fastMgprox_literal_z_step_counterexample`, and `fastMgprox_literal_denominator_counterexample`.
  - Amended theorems: `compositeObj_proxGradStep_le_compositeQuadOverestimator`,
    `compositeObj_proxGradStep_add_gradMapping_le`, `estimateLambda_fastAlphaSeq_le`,
    `estimateLambda_fastAlphaSeq_lt`, `estimateLambda_fastAlphaSeq_lt_shifted`,
    `IsFastMGProxSeq.compositeObj_sub_le`, `IsFastMGProxSeq.compositeObj_sub_le_shifted`,
    `compositeObj_fastMgproxTwoLevelIter_sub_le`, and
    `compositeObj_fastMgproxTwoLevelIter_sub_le_shifted`.

---

### 4. Intermediate-Level FAS Tilt Term in Multilevel Algorithm 4 (`4multilevel.tex:35, 77–80`)

- **Compiled statement**: In Algorithm 4 (`4multilevel.tex:13–61`),
  while pre-smoothing and post-smoothing (lines 28 and 52) subtract the incoming FAS linear tilt
  $\tau_{\ell-1 \to \ell}^{k+1}$, line 35 writes
  $\tau_{\ell \to \ell+1}^{k+1} \in \partial F_{\ell+1}(x_{\ell+1}^k) -
  R_{\ell \to \ell+1}(y_\ell^{k+1})\,\partial F_\ell(y_\ell^{k+1})$, and Remark 8
  (`4multilevel.tex:77–80`) states that the coarse-correction angle condition (Theorem 2.5) extends
  across levels of the $L$-level V-cycle.
- **Note**: At the finest level $\ell = 0$, $\tau_{-1 \to 0}^{k+1} = 0$ so
  $\partial F_0^{\tau} = \partial F_0$. For intermediate levels $\ell \ge 1$ ($L \ge 2$), however,
  level $\ell$ minimizes the tilted FAS objective
  $F_\ell^{\tau_{\ell-1 \to \ell}}(\xi) = F_\ell(\xi) - \langle \tau_{\ell-1 \to \ell}^{k+1}, \xi \rangle$,
  whose subdifferential at $y_\ell^{k+1}$ is $\partial F_\ell(y_\ell^{k+1}) - \tau_{\ell-1 \to \ell}^{k+1}$.
  Omitting $-\tau_{\ell-1 \to \ell}^{k+1}$ in line 35 destroys both multi-level fixed-point
  stationarity at the global minimizer $x_0^*$ and the coarse-correction descent-angle condition on
  $F_1^{\tau_{0 \to 1}}$ at $\ell = 1$ (producing a strict ascent direction on a 3-level smooth
  strongly convex Galerkin tower $\mathbb{R}^3 \to \mathbb{R}^2 \to \mathbb{R}^1$).
- **Counterexample & adjusted formulations (`Papers/arxiv_2302_04077/Multilevel.lean`)**:
  - Disproof: `multilevel_untitled_tau_counterexample` (exhibiting both fixed-point failure at
    $x_0^* = (2, 2, 2)$ and positive directional slope $39 / 800 > 0$ on $F_1^{\tau_{0 \to 1}}$).
  - Amended theorems: `exists_pos_forall_Ioo_tilted_inexact_coarse_descent`,
    `mgproxVCycleStep_eq_self_of_isMinOn`, `compositeObj_mgproxVCycleIter_sub_le_max_div_succ`, and
    `linear_convergence_mgproxVCycleIter`.

---

### 5. Smoothness Constant in Proposition 5.1 and Domain of Strong Convexity (`5exp.tex:106–108, 202–208, 232–233, 258, 387`)

- **Compiled statement**: Proposition 5.1 (`5exp.tex:206–248`) states that
  *"For $\mathbf{u}$ on a bounded domain, the function $f_0$ in `(1)` is $L_0$-smooth ... and
  strongly convex, with $L_0$ provided below"*, where
  $f_0(\mathbf{u}) = \sum_{i=1}^N \sum_{j=1}^N \sqrt{1 + \|\mathbf{F}_{(i,j),:} \mathbf{u}\|_2^2}$
  in (`EOP-1`) (`5exp.tex:106–108, 222`) and line 233 writes $L_0 = \sqrt{3} N^2 / h$ (reused at
  line 387 as $\hat{L} = \sqrt{3} n^2 / h$). Meanwhile, the surrounding text (`5exp.tex:202–204, 258`)
  treats $f_0$ as $\mu_0$-strongly convex when invoking the global `MGProx` convergence framework.
- **Note**: In `5exp.tex:232–233`, the proof bounds each 2-row stencil block by
  $\|\mathbf{F}_{(i,j),:}\|_2 = \sqrt{3} / h$ and bounds the Lipschitz constant of $\nabla f_0$ by
  $\sum_{i,j} \|\mathbf{F}_{(i,j),:}^\top \mathbf{F}_{(i,j),:}\|_2$, omitting the square in
  $\|\mathbf{F}_{(i,j),:}^\top \mathbf{F}_{(i,j),:}\|_2 = \|\mathbf{F}_{(i,j),:}\|_2^2 = 3 / h^2$ and
  thus writing $\sqrt{3} N^2 / h$ instead of $3 N^2 / h^2$ (or the sparse mesh-optimal bound
  $8 / h^2$). Concretely, for $N = 1$ and $h = 1 / 2$, $\nabla^2 f_0(0) = 8 I$ while
  $\sqrt{3} N^2 / h = 2\sqrt{3} < 4 < 8$, so $\nabla f_0$ is not $(2\sqrt{3})$-Lipschitz on any
  neighborhood of $0$. Moreover, because $(1 + \|w\|_2^2)^{-3/2} \to 0$ as $\|w\|_2 \to \infty$,
  strong convexity holds on bounded convex subsets (as proved in Proposition 5.1) rather than
  globally on $\mathbb{R}^{N^2}$, though global coercivity ensures that every initial sublevel set
  of $F_0$ is bounded.
- **Counterexamples & adjusted formulations (`Papers/arxiv_2302_04077/ElasticObstacle.lean`)**:
  - Disproofs: `eop_erratum_smoothness_constant_counterexample`,
    `not_exists_strongConvexOn_univ_eopAreaDensity`, and
    `not_exists_strongConvexOn_univ_eopSmoothObj`.
  - Amended theorems: `hasLipschitzGrad_eopSmoothObj_three` ($3 N^2 / h^2$),
    `hasLipschitzGrad_eopSmoothObj_eight` ($8 / h^2$),
    `strongConvexOn_eopSmoothObj_of_isBounded`, and
    `compositeObj_mgproxTwoLevelIter_eop_sub_le`.

## Source & Attribution

- **Title**: *MGProx: A Nonsmooth Multigrid Proximal Gradient Method with Adaptive Restriction for Strongly Convex Optimization*
- **Author(s)**: Andersen Ang, Hans De Sterck, Stephen Vavasis
- **Copyright**: Copyright © 2024 Andersen Ang, Hans De Sterck, Stephen Vavasis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04077v3 (`arXiv:2302.04077v3`); DOI: https://doi.org/10.1137/23m1552140; SIAM Journal on Optimization
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

- **Axiomatic foundation**: Every declaration in `Papers/arxiv_2302_04077/` is proved strictly under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external
  megatheorems and zero unproved conjecture or preprint hypotheses.
- **Mathematical coverage**: Covers Sections 1–5 and Appendices A–B of `arXiv:2302.04077v3`, including:
  - Remark 1 (`1intro.tex`, interlacing counterexample to Nash's `MGOPT` convergence claim);
  - Section 2 and Appendix A (`2mgprox.tex`, `appendix_MGProx.tex`: coarse restriction/prolongation,
    Hilbert-space Moreau–Rockafellar subdifferential sum and chain rules, adaptive restriction
    operator $R(x)$ and singleton collapse of the FAS $\tau$-set, fixed-point property, coarse
    descent-angle theorem for strongly convex, convex, and inexact coarse updates, positive
    stepsize existence, compact composite subdifferentials, safeguarded backtracking line search,
    global $\mathcal{O}(1 / k)$ sublinear convergence, and Proximal Polyak–Łojasiewicz
    $(1 - \mu_0 / L_0)^k$ linear objective and iterate convergence);
  - Section 3 and Appendix B (`3NesterovMGProx.tex`, `appendix_FMGProx.tex`: composite Nesterov
    estimate sequences, canonical quadratic closed forms, and `FastMGProx` $\mathcal{O}(1 / k^2)$
    accelerated convergence);
  - Section 4 (`4multilevel.tex`: recursive $L$-level V-cycle `MGProx`, multi-level fixed-point
    preservation, recursive coarse-angle transfer, $\mathcal{O}(1 / k)$ and $(1 - \mu_0 / L_0)^k$
    finest-level convergence, and geometric V-cycle per-iteration smoothing complexity);
  - Section 5.1–5.2.1 (`5exp.tex`: discretized 2D minimal-surface Elastic Obstacle Problem `EOP-1`,
    Proposition 5.1 smoothness and local strong convexity, closed-form max-penalty subdifferentials
    and Moreau–Yosida proximal operators, 2D full-weighting restriction, and end-to-end two-level
    `MGProx` convergence).
- **Non-theorem empirical plots**: Section 5.2.2 (`5exp.tex:355–501`, including Figure 1 runtime
  and convergence plots `r4.pdf` and `r6.pdf`) reports numerical MATLAB experiments and contains no
  additional theorem statements.
- **Statement discrepancies**: Five mathematical discrepancies in the compiled source (together with
  compiling counterexamples on genuine carriers and sharp amended theorems) are documented in
  `## Formalization Notes`.

## Module Map

| Module | Source Section(s) | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2302_04077/` | All | Umbrella re-exporting all ten paper modules. |
| `Papers/arxiv_2302_04077/NashCounterexample.lean` | §1 (Remark 1) | Scalar test function $f(x) = x^2 e^{-x^2}$, sharp global derivative Lipschitz constant $2$ (refuting $0.58$), global descent of $x \mapsto x - f'(x)$, and 2-cycle interlacing counterexample. |
| `Papers/arxiv_2302_04077/Basic.lean` | §1, §2.1–2.3, §2.5.3 (Definition 2.1, Lemma 2.2, compact subdifferential remark) | Galerkin prolongation $P = c R^\ast$, coarse composition, Hilbert-space Moreau–Rockafellar sum/chain rules, strong convexity under boundedly-below embeddings vs. kernel counterexample, and compact composite subdifferentials. |
| `Papers/arxiv_2302_04077/AdaptiveRestriction.lean` | §2.4 (adaptive restriction definition and $\ell_1$ example) | Adaptive restriction operator $R(x)$ on `EuclideanSpace ℝ ι`, singleton collapse of $R(x)\,\partial F_0(x)$ and the FAS $\tau$-set, kink-at-zero invariance $R(x)x = \overline{R}x$, and $\ell_1$/ReLU/orthant-indicator instances. |
| `Papers/arxiv_2302_04077/CoarseDescent.lean` | §1.2, §2.5.1–2.5.4, §2.5.7 (Theorems 2.4–2.5, Lemma 2.6, naive line search) | Tilted coarse Fermat optimality, fixed-point preservation, coarse-correction descent angle, positive stepsize existence, smoother sufficient descent, safeguarded halving line search, and $\tau$-choice invariance. |
| `Papers/arxiv_2302_04077/SublinearConvergence.lean` | §2.5.5, §7 / App. A (Theorem 2.8, Lemmas 2.9–2.12) | Three-point descent, quadratic underestimator, sublevel-set diameter bounds, Karimi–Vavasis monotone sequence lemma, global $\mathcal{O}(1 / k)$ convergence, and executable two-level `MGProx`. |
| `Papers/arxiv_2302_04077/LinearConvergence.lean` | §2.5.6 (Theorem 2.13) | Proximal-gradient dominance $\mathcal{D}_g(x, \alpha)$, Prox-PL inequality, Karimi–Nutini–Schmidt theorem from strong convexity, and global $(1 - \mu_0 / L_0)^k$ objective and iterate convergence. |
| `Papers/arxiv_2302_04077/EstimateSequence.lean` | §7 / App. B (Lemmas 7.1–7.3, Theorem 7.4) | Composite quadratic over-estimators, Nesterov estimate sequences, canonical quadratic closed forms, and sharp $\mathcal{O}(1 / k^2)$ upper bounds on $\lambda^k$. |
| `Papers/arxiv_2302_04077/FastMGProx.lean` | §3, §7 / App. B (Algorithm 3, Theorem 3.1, Corollary 7.5) | Abstract and executable two-level `FastMGProx` (`MGProx ∘ prox` inside Nesterov acceleration) and end-to-end $\mathcal{O}(1 / k^2)$ convergence. |
| `Papers/arxiv_2302_04077/Multilevel.lean` | §4 (Algorithm 4, Remark 8) | Recursive $L$-level V-cycle `MGProx`, multi-level fixed-point preservation, recursive coarse-angle transfer, $\mathcal{O}(1 / k)$ and $(1 - \mu_0 / L_0)^k$ finest-level convergence, and V-cycle per-iteration cost bounds. |
| `Papers/arxiv_2302_04077/ElasticObstacle.lean` | §5 (Proposition 5.1) | Minimal-surface area density $\sqrt{1 + \|w\|^2}$, 2D Dirichlet finite-difference stencils, repaired $3 N^2 / h^2$ and $8 / h^2$ smoothness bounds, max-penalty subdifferential/proximal formulas, 2D full-weighting restriction, and `MGProx` convergence on `EOP-1`. |

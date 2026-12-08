# Formalization of *On Lagrange Multipliers of Constrained Optimization in Hilbert Spaces* (`arXiv:2306.03261v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *"On Lagrange multipliers of constrained optimization in Hilbert
spaces"*, `arXiv:2306.03261v2` (`KKT_Tan.tex`), by Zhiyu Tan.

## Formalization Notes

The notes below record statement discrepancies and formalization notes observed while formalizing the
pinned LaTeX source `KKT_Tan.tex` (`arXiv:2306.03261v2`) of Zhiyu Tan, *"On Lagrange multipliers of
constrained optimization in Hilbert spaces"*, together with formalized extensions drawn from
commented-out material in `KKT_Tan.tex` (explicitly marked below). Each statement discrepancy is
accompanied in `Papers.arxiv_2306_03261` by both a compiling counterexample on genuine Hilbert-space
carriers satisfying the paper's standing assumptions and the corresponding sharp amended statement.

### 1. Unclosed Radial Linearizing Cone in Theorem 1.1 (`thm:sm_e`) and Equation (2.14) (`eq:L_sub_T`)

- **Pinned location**: `KKT_Tan.tex` (`arXiv:2306.03261v2`), Section 1 Theorem 1.1 (`thm:sm_e`),
  Section 2.1 Eq. `(2.3)` (`eq:LC`), and Section 2.3–2.4 Eq. `(2.14)` (`eq:L_sub_T`) and Proof of
  Theorem 1.1.
- **Observation**: Equation `(2.3)` (`eq:LC`) defines the linearizing cone
  $L(\mathcal{K}, \bar{u}) = \{t v \in \mathcal{U} : G(\bar{u}) + G'(\bar{u})v \in \mathcal{K},\ t > 0\}$
  as the preimage under $G'(\bar{u})$ of the unclosed radial cone
  $\mathrm{cone}(\mathcal{K} - G(\bar{u}))$. At Eq. `(2.14)` (`eq:L_sub_T`), Lemma 4.2 of Gould and
  Tolle (1975) is cited for the polar inclusion $L^\circ(\mathcal{K}, u^*) \subseteq T_w^\circ(M, u^*)$,
  which is then combined with $T_w^\circ(M, u^*) \subseteq L^\circ(\mathcal{K}, u^*)$ to conclude
  equality $T_w^\circ(M, u^*) = L^\circ(\mathcal{K}, u^*)$ in Theorem 1.1. In Gould and Tolle
  (1975, Lemma 4.2), however, the linearizing cone is defined as the preimage of the *closed*
  tangent cone $\overline{\mathrm{cone}(\mathcal{K} - G(u^*))}$. When $\mathrm{cone}(\mathcal{K} - G(u^*))$
  is not closed, $G'(u^*)^{-1}(\overline{\mathrm{cone}(\mathcal{K} - G(u^*))})$ can be strictly
  larger than $\overline{L(\mathcal{K}, u^*)}$. For instance, taking $\mathcal{U} = \mathbb{R}$,
  $\mathcal{X} = \mathbb{R}^2$, the closed convex disk
  $K_1 = \{(\zeta_1, \zeta_2) \in \mathbb{R}^2 : \zeta_1^2 + (\zeta_2 - 1)^2 \le 1\}$,
  $G(u) = (u, u^2)$, and $u^* = 0$ (the global minimizer of $f_0(u) = \frac{1}{2}u^2$ on
  $M = G^{-1}(K_1) = [-1, 1]$), every $f \in \mathcal{F}(0)$ satisfies $D_u f(0) = 0$ so the
  surrogate model `(2.8)` (`eq:sm`) exists at $u^* = 0$ for all $f \in \mathcal{F}(0)$, whereas
  $T_w^\circ(M, 0) = \{0\} \neq \mathbb{R} = L^\circ(K_1, 0)$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2306_03261.counterexample_guignard_unclosed_radial_cone`
    (`SurrogateModel.lean`).
  - Sharp unconditional characterization ($T_w^\circ(M, u^*) \subseteq L^\circ(\mathcal{K}, u^*)$):
    `Papers.arxiv_2306_03261.forall_isSurrogateModel_iff_polarCone_subset` (`SurrogateModel.lean`).
  - Closed-target polar inclusion and Guignard equality under cone closure:
    `Papers.arxiv_2306_03261.polarCone_closedLinearizingCone_subset` (`SurrogateCones.lean`) and
    `Papers.arxiv_2306_03261.forall_isSurrogateModel_iff_isGuignardCondition` (`SurrogateModel.lean`).

### 2. Cut-Disk Definition and Normal-Cone Sign in Example 3.9 (`exm:Ex1`)

- **Pinned location**: `KKT_Tan.tex` (`arXiv:2306.03261v2`), Section 3.2, Example 3.9 (`exm:Ex1`,
  second bullet) and Figure 1.
- **Observation**: The text of Example 3.9 (`exm:Ex1`) writes
  $K_2 = \{(\zeta_1, \zeta_2)^T \in \mathbb{R}^2 : \zeta_1^2 + (\zeta_2 - 1)^2 \le 1\} \setminus \{(\zeta_1, \zeta_2)^T \in \mathbb{R}^2 : \zeta_1 - \zeta_2 \le 0\}$,
  which omits $(0, 0)$, is not closed, and yields an empty feasible set $S^{-1}(K_2) = \emptyset$,
  whereas TikZ Figure 1 depicts the closed convex intersection
  $K_1 \cap \{(\zeta_1, \zeta_2)^T \in \mathbb{R}^2 : \zeta_1 - \zeta_2 \le 0\}$. On this closed
  convex Figure 1 set, testing $-\langle \lambda, \zeta - 0\rangle \ge 0$ along the boundary segment
  $\zeta = (t, t)$ ($0 < t \le 1$) gives $\lambda_1 + \lambda_2 \le 0$ (together with
  $\lambda_1 \ge 0$), rather than $\lambda_2 \le 0,\ \lambda_1 + \lambda_2 \ge 0$; hence
  for $\alpha > 0$, $(\alpha, \bar{\lambda}_2)^T$ is a proper Lagrange multiplier if and only if
  $\bar{\lambda}_2 \le -\alpha$ rather than $\bar{\lambda}_2 \in [-\alpha, 0]$.
- **Formalization**:
  - Counterexamples: `Papers.arxiv_2306_03261.not_isClosed_ex1SetK2Literal` and
    `Papers.arxiv_2306_03261.not_isProperLagrangeMultiplier_ex1SetK2_one_zero` (`ExamplesKKT.lean`).
  - Repaired normal cone and proper multiplier characterization on the Figure 1 set:
    `Papers.arxiv_2306_03261.normalConeAt_zero_ex1SetK2`,
    `Papers.arxiv_2306_03261.not_exists_isProperLagrangeMultiplier_ex1SetK2`, and
    `Papers.arxiv_2306_03261.isProperLagrangeMultiplier_ex1SetK2_iff` (`ExamplesKKT.lean`).

### 3. Degenerate Radius $r = 0$ in Commented-Out Example (`exm:Ex2`)

- **Pinned location**: `KKT_Tan.tex` (`arXiv:2306.03261v2`), Section 3.2, commented-out Example
  `exm:Ex2` (first bullet) and Figure 2 (formalized as an extension from commented-out manuscript
  material).
- **Observation**: The commented-out text of `exm:Ex2` allows $r = 0$ via $0 \le 2r < \alpha$.
  When $r = 0$, the disk
  $K_3 = \{(\zeta_1, \zeta_2)^T \in \mathbb{R}^2 : (\zeta_1 - r)^2 + \zeta_2^2 \le r^2\}$ reduces to
  the singleton $\{(0, 0)^T\}$, so every $(\alpha, \lambda_2)^T \in \mathbb{R}^2$ satisfies the
  proper Lagrange multiplier conditions and Robinson's condition `(4.2)` (`eq:RCQ`) fails
  ($S(\mathbb{R}^2) - \mathcal{K}_{K_3, 0} = \mathbb{R} \times \{0\} \neq \mathbb{R}^2$). Under
  $0 < r$ and $2r < \alpha$, $(\alpha - 2r, 0)^T$ is the unique proper Lagrange multiplier and
  Robinson's condition holds on $K_3$.
- **Formalization**:
  - Boundary counterexample ($r = 0$):
    `Papers.arxiv_2306_03261.boundary_counterexample_ex2SetK3_zero` (`ExamplesKKT.lean`).
  - Repaired $0 < r$ statements: `Papers.arxiv_2306_03261.isProperLagrangeMultiplier_ex2SetK3_iff`
    and `Papers.arxiv_2306_03261.isRobinsonCondition_ex2SetK3` (`ExamplesKKT.lean`).

### 4. Determinant and Multiplier Boundedness in Example 3.11 (`Exm:ALM`)

- **Pinned location**: `KKT_Tan.tex` (`arXiv:2306.03261v2`), Section 3.3, Example 3.11 (`Exm:ALM`).
- **Observation**: For the $2 \times 2$ ALM update matrix
  $J = \frac{1}{1 + 5\beta}\begin{pmatrix} 1 + 4\beta & -2\beta \\ -2\beta & 1 + \beta \end{pmatrix}$
  with $\beta > 0$, scaling a $2 \times 2$ matrix by $\frac{1}{1 + 5\beta}$ multiplies the
  determinant by $(1 + 5\beta)^{-2}$, yielding
  $\det J = \frac{(1 + 4\beta)(1 + \beta) - 4\beta^2}{(1 + 5\beta)^2} = \frac{1}{1 + 5\beta} < 1$
  (with eigenvalues $\frac{1}{1 + 5\beta} \in (0, 1)$ along $R(S)$ and $1$ along $R(S)^\perp$)
  rather than $\det J = 1$ and $\rho(J) > 1$. Consequently, for every initial multiplier
  $\lambda^1 \in \mathbb{R}^2$, the ALM multiplier sequence $\{\lambda^k\}_{k=1}^{+\infty}$ is
  bounded and converges in $\mathbb{R}^2$ to a proper Lagrange multiplier in $\Lambda$, rather than
  being unbounded.
- **Formalization**:
  - Matrix determinant and bounded multiplier convergence:
    `Papers.arxiv_2306_03261.isSymm_posDef_det_exALMMatrix` and
    `Papers.arxiv_2306_03261.alm_convergence_and_bounded_multipliers_exALM` (`ExamplesALM.lean`).

### 5. Proper Multiplier Existence Implies ALM Weak Convergence (Remark 4.2)

- **Pinned location**: `KKT_Tan.tex` (`arXiv:2306.03261v2`), Section 4, Remark 4.2 (second remark
  after Theorem 4.3 `thm:R_KKT`, citing Example 3.11 `Exm:ALM`).
- **Observation**: Remark 4.2 states that *"the existence of proper Lagrange multipliers can
  not guarantee the convergence of the multipliers generated by the classical ALM in $\mathcal{X}$,
  see e.g., Example 3.11 (`Exm:ALM`) in this paper."* As noted in Section 4 above for Example 3.11
  (`Exm:ALM`), the update matrix in that example in fact satisfies $\det J = (1 + 5\beta)^{-1}
  < 1$ and converges. More generally, for the strongly convex model problem ($c_0 > 0$) in real
  Hilbert spaces, whenever any proper Lagrange multiplier $\bar{\lambda} \in \mathcal{X}$ exists
  at $u^*$, the classical ALM multiplier iterates $\{\lambda^k\}_{k=1}^{+\infty}$ satisfy Fejér
  monotonicity ($\|\lambda^{k+1} - \bar{\lambda}\|^2 + \beta^2 \|S u^{k+1} - \zeta^{k+1}\|^2 +
  2 \beta c_0 \|u^{k+1} - u^*\|^2 \le \|\lambda^k - \bar{\lambda}\|^2$), remain norm-bounded,
  and converge weakly in $\mathcal{X}$ to a proper Lagrange multiplier (hence converge in norm when
  $\mathcal{X}$ is finite-dimensional).
- **Formalization**:
  - General Hilbert-space weak-convergence theorem and equivalence:
    `Papers.arxiv_2306_03261.alm_proper_multiplier_fejer_step`,
    `Papers.arxiv_2306_03261.alm_isBounded_of_isProperLagrangeMultiplier`,
    `Papers.arxiv_2306_03261.alm_exists_weak_limit_of_isProperLagrangeMultiplier`,
    `Papers.arxiv_2306_03261.alm_weak_tendsto_iff_exists_isProperLagrangeMultiplier`, and
    `Papers.arxiv_2306_03261.alm_tendsto_iff_exists_isProperLagrangeMultiplier_of_finiteDimensional`
    (`WeakAKKTApplications.lean`).
  - Concrete `Exm:ALM` convergence:
    `Papers.arxiv_2306_03261.alm_convergence_and_bounded_multipliers_exALM` (`ExamplesALM.lean`).

### 6. Stacked Operator $Su = (\mathcal{L}u, u)$ vs. Unstacked State Constraint in Commented-Out Section 5.2

- **Pinned location**: `KKT_Tan.tex` (`arXiv:2306.03261v2`), commented-out Section 5.2 (`sec:OCP`,
  formalized as an extension from commented-out manuscript material).
- **Observation**: Commented-out Section 5.2 defines the stacked operator $Su = (\mathcal{L}u, u)$
  into $\mathcal{X} = \mathcal{W} \times \mathcal{U}$, and specializes $\mathcal{W} =
  \mathcal{H} = \mathcal{U} = L^2(\Omega)$, $\mathcal{L} = \Delta^{-1}$, $\mathcal{Y}_{ad} =
  Y_{ad,2}$, $\mathcal{U}_{ad} = \mathcal{U}$, stating that $S^* = (\Delta^{-1}, I_d)$ and
  concluding from Theorem 3.2 (`thm:ELM_exist_iff`) that *"in general we can not obtain an
  essential Lagrange multiplier (which is also a proper Lagrange multiplier) in $L^2(\Omega)$ for
  the state constraints in this case."* For the stacked operator $Su = (\mathcal{L}u, u)$, however,
  the adjoint $S^*(p_1, p_2) = \mathcal{L}^* p_1 + p_2$ satisfies $S^*(0, u) = u$, so $S^*$ is
  always surjective and $R(S) \subseteq \mathcal{W} \times \mathcal{U}$ is always closed.
  Consequently, the stacked formulation *always* admits a unique essential Lagrange multiplier
  $(p_1^*, p_2^*) \in L^2(\Omega) \times L^2(\Omega)$, even when no stacked proper multiplier
  exists. The multiplier non-existence applies rather to the unstacked pure-state operator
  $S_1 u = \Delta^{-1} u$ (which has dense non-closed range in $L^2(\Omega)$, so its proper and
  essential multipliers coincide and fail to exist in general) and equivalently to stacked *proper*
  multipliers (where $p_2 = 0$ is forced and $p_1$ must be a proper multiplier for $\Delta^{-1}$).
- **Formalization**:
  - Stacked operator adjoint surjectivity, closed range, unique essential multiplier existence, and
    pure-state proper-multiplier reduction:
    `Papers.arxiv_2306_03261.adjoint_ocpConstraintOp`,
    `Papers.arxiv_2306_03261.surjective_adjoint_ocpConstraintOp`,
    `Papers.arxiv_2306_03261.isClosed_range_ocpConstraintOp`,
    `Papers.arxiv_2306_03261.existsUnique_isEssentialLagrangeMultiplier_ocpConstraintOp`, and
    `Papers.arxiv_2306_03261.isProperLagrangeMultiplier_ocpConstraintOp_stateOnly_iff`
    (`OptimalControl.lean`).
  - PDE state-constrained counterexample simultaneously establishing unstacked $L^2(\Omega)$
    essential/proper multiplier non-existence, stacked proper multiplier non-existence, and unique
    stacked essential multiplier existence on any nonempty bounded convex planar $\Omega \subseteq
    \mathbb{R}^2$ (and `unitSquare2D`):
    `Papers.arxiv_2306_03261.exists_stateConstrained_poisson_wakkt_without_multiplier` and
    `Papers.arxiv_2306_03261.exists_stateConstrained_poisson_wakkt_without_multiplier_unitSquare2D`
    (`EllipticStateConstraint.lean`), together with `adjoint_ocpConstraintOp_poissonSolutionOp` and
    `not_isClosed_range_poissonSolutionOp` (`PoissonOperator.lean`).

### 7. Additional Formalization Notes

- **Dense non-closed range in Remark 3.7 (`KKT_Tan.tex`, Section 3.2)**: As noted by the
  parenthetical "(if exists)" in Remark 3.7, when $\overline{R(S)} = \mathcal{X}$ ($\mathrm{Ker}(S^*)
  = \{0\}$), every proper Lagrange multiplier coincides with the essential Lagrange multiplier and is
  therefore unique (`isEssentialLagrangeMultiplier_of_isProperLagrangeMultiplier_of_ker_adjoint_eq_bot`,
  `isProperLagrangeMultiplier_unique_of_ker_adjoint_eq_bot`). When $R(S)$ is dense but not closed in
  infinite dimensions, however, $\overline{K \cap R(S)}$ can be strictly smaller than $K$, so an
  essential Lagrange multiplier can exist without being a proper Lagrange multiplier; see
  `exists_isEssentialLagrangeMultiplier_not_isProperLagrangeMultiplier_of_ker_adjoint_eq_bot` and
  the sharp equivalence `isProperLagrangeMultiplier_iff_isEssentialLagrangeMultiplier_of_ker_adjoint_eq_bot`
  (`ProperMultiplier.lean`).
- **Telescoping endpoint index in Equation (A.10) (`eq:Breg_pre`, `KKT_Tan.tex`, Appendix A)**:
  Summing $\mathcal{D}_k - \mathcal{D}_{k+1}$ from $k = n$ to $m$ leaves $-\mathcal{D}_{m+1}$
  rather than $-\mathcal{D}_m$ on the right-hand side (`almBregman_telescope` in
  `AugmentedLagrangian.lean`); since $\mathcal{D}_{m+1} \ge 0$, the subsequent series bound
  and all convergence conclusions are unaffected.

## Source & Attribution

- **Title**: *On Lagrange multipliers of constrained optimization in Hilbert spaces*
- **Author(s)**: Zhiyu Tan
- **Copyright**: Copyright © 2026 Zhiyu Tan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03261 (`arXiv:2306.03261v2`); arXiv math.OC (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, lemma, theorem, corollary, and worked example in the pinned preprint
`arXiv:2306.03261v2` (`KKT_Tan.tex`), together with formalized extensions from commented-out
sections (`exm:Ex2`, the Rayleigh-quotient sphere example, quotient-space duality, `thm:R_KKT_o`,
and Section 5 `sec:OCP`), is formalized inside `namespace Papers.arxiv_2306_03261` on canonical
`Mathlib`, `TauCeti`, and `PaperLib`
Hilbert-space, Banach-space, quotient-space, Sobolev (`TauCeti.W1p0`), `L²(Ω)`, continuous,
regular Borel measure, and graph Hilbert space carriers **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero external megatheorems and zero open-conjecture
hypotheses:

1. **General nonlinear optimization & linearized quadratic surrogate model (Section 1 `thm:sm_e` and
   Section 2)**: sequential tangent cone $T(M, \bar{u})$, weak sequential tangent cone
   $T_w(M, \bar{u})$, and linearizing cone $L(\mathcal{K}, \bar{u})$ coincidences for bounded linear
   operators (`lem:TL_L`); first-order necessary optimality conditions (`eq:GO_FO`, `eq:VI`);
   equivalence of classical KKT multipliers between the general problem and its quadratic surrogate
   model (`lem:so_KKT`); Hilbert-space identity $D\mathcal{F}(u^*) = T_w^\circ(M, u^*)$; sharp
   polar-inclusion and closed-cone Guignard characterizations of universal surrogate model existence
   (`thm:sm_e`, alongside a planar disk counterexample when the radial cone of $\mathcal{K} - G(u^*)$
   is not closed; see `## Formalization Notes`); and nonsmooth generalized-derivative extensions.
2. **Classical augmented Lagrangian method & weak form asymptotic KKT system (Section 1 `thm:w-akkt`
   and Appendix A)**: unique subproblem attainment, first-order optimality conditions (`eq:FOD_ALM`),
   residual Fejér monotonicity (`eq:Fejer_m`), generalized Bregman three-point and telescoping
   estimates, square-summability of primal residuals, strong convergence $(u^k, \zeta^k) \to
   (u^*, Su^*)$ without assuming existence of Lagrange multipliers, and equivalence between global
   optimality of the strongly convex model problem and existence of a W-AKKT multiplier sequence.
3. **Essential and proper Lagrange multipliers (Section 3)**: uniqueness (`thm:ELM_unique`),
   adjoint-range characterization $-D_u\theta(u^*) \in R(S^*)$ (`thm:ELM_exist_iff`), closed-range
   equivalence via the Closed Range Theorem (`thm:ELM_exist_aiff`), finite-dimensional corollaries
   (`cor:finite`, `cor:finite-d`), optimality sufficiency (`thm:optimality`), classical ALM
   multiplier weak convergence (`thm:ALM-ELM`), compatibility and consistency criteria for
   existence and uniqueness of proper Lagrange multipliers (`thm:pLM_exist`, `thm:pLM_unique`),
   worked examples (`exm:Ex1`, `Exm:ALM`), and formalized extensions from commented-out Section 3.2
   material (isometric quotient-dual theory $[\mathcal{X}]' \cong \mathcal{X}_Y$, `exm:Ex2`, and
   the Rayleigh-quotient sphere eigenvalue problem).
4. **Embedded Banach-space multipliers & Robinson's condition (Section 4)**: unique Banach-dual
   essential multipliers on $(R(S), \|\cdot\|_*)$ (`thm:Rcl`), single-`limsup` W-AKKT equivalence
   (`lem:wakkt-eq`), Banach-embedded generalized Robinson cone proper multiplier existence via the
   Uniform Boundedness Principle and Banach–Alaoglu compactness (`thm:R_KKT`), classical Robinson
   constraint qualification (`eq:RCQ`), weak-cluster-point proper multiplier results, and the
   commented-out difference-cone extension (`thm:R_KKT_o`).
5. **Optimal control with pointwise constraints & elliptic PDE applications (formalized extension from commented-out Section 5 `sec:OCP`)**:
   - *General reformulation & `L²` box constraints (`OptimalControl.lean`)*: reduction of
     state/control-constrained tracking problems to the strongly convex model problem (`c₀ = α`),
     stacked constraint operator $Su = (\mathcal{L}u, u)$ closed-range essential multiplier
     existence and proper-multiplier reduction, empty interior of $L^\infty$-bounded `L²(μ)` box
     sets over atomless measures, and control-only unique multiplier existence;
   - *Dirichlet Poisson operator & control constraints (`PoissonOperator.lean`)*: weak and `L²(Ω)`
     Dirichlet Poisson operators $(-\Delta)^{-1}$ on bounded open $\Omega \subseteq \mathbb{R}^{n+1}$,
     compactness, self-adjointness, injectivity, dense non-closed range ($1 \notin R((-\Delta)^{-1})$),
     empty interior of $Y_{ad,2} \subseteq L^2(\Omega)$, and unique Poisson control-only multipliers;
   - *Elliptic regularity & continuous-setting measures (`EllipticRegularity.lean`,
     `EllipticContinuousMultiplier.lean`)*: uniform $C(\overline{\Omega})$ regularity for 2D bounded
     convex domains, solution and optimal-value coincidence between $Y_{ad,1} \subseteq
     C(\overline{\Omega})$ and $Y_{ad,2} \subseteq L^2(\Omega)$, Slater-to-Robinson constraint
     qualification, Hahn–Banach existence of a dual multiplier in `StrongDual ℝ C(closure Ω, ℝ)`,
     and Jordan-type Riesz–Markov–Kakutani representation by finite regular Borel measures
     $\mu^+, \mu^-$ forming a regular signed Borel measure;
   - *State-constrained `L²(Ω)` non-existence (`EllipticStateConstraint.lean`)*: explicit PDE
     counterexamples on any nonempty bounded convex domain $\Omega \subseteq \mathbb{R}^2$ and
     concretely on `(0, 1)²` admitting W-AKKT sequences and unique stacked essential multipliers
     while admitting no essential or proper multiplier in $L^2(\Omega)$ and no stacked proper
     multiplier;
   - *Graph Hilbert space synthesis (Remark 5.1, `DirichletGraphSpace.lean`)*: graph Hilbert space
     $W = \{y \in H_0^1(\Omega) : \Delta y \in L^2(\Omega)\}$ with squared norm
     $\|y\|_{H^1}^2 + \|\Delta y\|_{L^2}^2$, surjectivity of $(-\Delta)^{-1} : L^2(\Omega) \to W$,
     continuous embedding $W \hookrightarrow C(\overline{\Omega})$, full three-space coincidence
     ($Y_{ad,1}, Y_{ad,2}, Y_{ad,3}$), and unique essential/proper multipliers in $W$ and dual
     multiplier in $W'$.

See `## Formalization Notes` for statement discrepancies and formalization notes accompanied by
compiling counterexamples and adjusted formulations.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_03261/` | Root umbrella module re-exporting all formalization modules |
| `Papers/arxiv_2306_03261/Defs.lean` | Core optimality, cone, multiplier, quotient, Robinson, and ALM definitions |
| `Papers/arxiv_2306_03261/StrongConvexity.lean` | Quadratic lower bounds, variational optimality, and unique Hilbert-space attainment |
| `Papers/arxiv_2306_03261/SurrogateCones.lean` | Section 2.1–2.2 tangent/linearizing cone coincidences (`lem:TL_L`) and first-order conditions |
| `Papers/arxiv_2306_03261/SurrogateModel.lean` | Section 2.3–2.5 surrogate model, `lem:so_KKT`, `thm:sm_e`, and planar disk counterexample |
| `Papers/arxiv_2306_03261/ALMSubproblem.lean` | Appendix A.1–A.2.1 ALM subproblem attainment, `eq:FOD_ALM`, and residual Fejér monotonicity |
| `Papers/arxiv_2306_03261/AugmentedLagrangian.lean` | Appendix A.2–A.3 Bregman convergence and Theorem `thm:w-akkt` |
| `Papers/arxiv_2306_03261/EssentialMultiplier.lean` | Sections 3.1 & 3.3 essential Lagrange multiplier existence, uniqueness, closed range, and ALM convergence |
| `Papers/arxiv_2306_03261/ProperMultiplier.lean` | Section 3.2 proper Lagrange multiplier compatibility and consistency characterizations |
| `Papers/arxiv_2306_03261/QuotientMultiplier.lean` | Commented-out Section 3.2 quotient space $\mathcal{X}/Y$ isometric duality and proper multiplier criteria |
| `Papers/arxiv_2306_03261/WeakAKKTApplications.lean` | Section 4 embedded Banach-space essential/proper multipliers and Robinson's condition |
| `Papers/arxiv_2306_03261/ExamplesKKT.lean` | Section 3.2 planar worked examples `exm:Ex1` (Example 3.9) and commented-out `exm:Ex2` |
| `Papers/arxiv_2306_03261/ExamplesALM.lean` | Commented-out Section 3.2 Rayleigh-quotient sphere KKT example and Section 3.3 `Exm:ALM` (Example 3.11) dynamics |
| `Papers/arxiv_2306_03261/OptimalControl.lean` | Commented-out Section 5 general optimal control model reformulation, `L²` boxes, and control-only multipliers |
| `Papers/arxiv_2306_03261/PoissonOperator.lean` | Commented-out Section 5 Dirichlet Poisson operator `(-Δ)⁻¹` on `L²(Ω)`, empty `Y_{ad,2}` interior, control constraints |
| `Papers/arxiv_2306_03261/EllipticRegularity.lean` | Commented-out Section 5.1 `C(closure Ω)` elliptic regularity on 2D convex domains and `Y_{ad,1}`/`Y_{ad,2}` coincidence |
| `Papers/arxiv_2306_03261/EllipticContinuousMultiplier.lean` | Commented-out Section 5.1 Slater/Robinson condition, Hahn–Banach dual, and regular Borel measure multipliers |
| `Papers/arxiv_2306_03261/EllipticStateConstraint.lean` | Commented-out Section 5.1–5.2 state-constrained Poisson `L²(Ω)` multiplier non-existence counterexamples |
| `Papers/arxiv_2306_03261/DirichletGraphSpace.lean` | Commented-out Remark 5.1 graph Hilbert space `W`, surjectivity of `(-Δ)⁻¹`, three-space coincidence, multipliers in `W'` |

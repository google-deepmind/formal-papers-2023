# The Quasi-Newton Method for the Composite Multiobjective Optimization Problems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Jian-Wen Peng and Jen-Chih Yao**, *"The Quasi-Newton Method for the
Composite Multiobjective Optimization Problems"*, `arXiv:2309.04966v1` (`math.OC`, 2023), verified
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies and proof notes identified while formalizing
Jian-Wen Peng and Jen-Chih Yao, *"The Quasi-Newton Method for the Composite Multiobjective
Optimization Problems"*, `arXiv:2309.04966v1` (`main.tex`).

---

### 1. Omitted Quadratic Factor and Positivity in Condition 3.1 (`main.tex`, lines 191–195)

#### Compiled Source Statement
In Section 3 (`main.tex`, lines 191–195), Condition 3.1 and Remark 3.1(i) are written as:

> **Condition 3.1**: For any fixed $x \in \mathbb{R}^n$ and for each $i \in \{1, 2, \dots, m\}$,
> there exists a constant $\sigma_i$ such that $z^T B_i(x) z \ge \sigma_i, \forall z \in \mathbb{R}^n$.

The text immediately below (`main.tex`, lines 209–210 and Remark 3.2(i), lines 219–221) deduces
that $d \mapsto \theta_i(x, d)$ is $\sigma_i$-strongly convex, $d \mapsto \theta(x, d)$ is
$\sigma$-strongly convex with $\sigma = \min_{i=1,\dots,m} \sigma_i$, and the subproblem $\Phi(x)$
admits a unique global minimizer $d(x)$ satisfying $\alpha(x) \le -\frac{\sigma}{2}\|d(x)\|^2$
(Theorem 3.1(i), line 368). In addition, Equation (8) (`main.tex`, line 250) differentiates
$d \mapsto \frac{1}{2} d^T B_j(x) d$ as $B_j(x) d$, implicitly treating $B_j(x)$ as symmetric (as
made explicit in Algorithm 3.1, Step 1, line 473).

#### Analysis and Counterexample
Evaluating the literal inequality $z^T B_i(x) z \ge \sigma_i$ at $z = 0 \in \mathbb{R}^n$ forces
$\sigma_i \le 0$ for every matrix $B_i(x)$. In particular, for $n = 1, m = 1$, taking
$g_1(x) = \frac{1}{2}\|x\|^2$ ($C^\infty$ and $1$-strongly convex on $\mathbb{R}$), $h_1(x) = 0$
(convex on $\mathbb{R}$), $B_1(x) = 0$ (symmetric), and $\sigma_1 = 0$ satisfies all standing
problem assumptions and the literal inequality $z^T B_1(x) z = 0 \ge \sigma_1$, yet at $x = 1$ the
subproblem objective $\theta(1, d) = d$ is unbounded below on $\mathbb{R}$ and admits no global
minimizer, contrary to Remark 3.2(i). Compare Condition 4.1 (`main.tex`, line 514), which writes
$z^T B_j(x^k) z \ge \sigma \|z\|^2$.

- **Lean counterexamples** (`Papers/arxiv_2309_04966/Subproblem.lean`):
  - `Papers.arxiv_2309_04966.literalCondition31_nonpos`
  - `Papers.arxiv_2309_04966.counterexample_literal_condition31_no_minimizer`

#### Amended Statement
`Papers.arxiv_2309_04966.HasPosDefModuli` and
`Papers.arxiv_2309_04966.IsUniformlyPosDefApprox` formulate Condition 3.1 with symmetric
$B_i(x)$, strictly positive moduli $\sigma_i > 0$, and the homogeneous quadratic bound
$z^T B_i(x) z \ge \sigma_i \|z\|^2$ for all $z \in \mathbb{R}^n$ (shown equivalent on
$\mathbb{R}^n$ to `(B i x).PosDef` in
`Papers.arxiv_2309_04966.isUniformlyPosDefApprox_iff_forall_posDef`). Under this formulation,
Remark 3.1, Remark 3.2, Lemmas 3.3–3.4, Theorem 3.1, and Lemma 3.6 hold unconditionally.

---

### 2. Unstated Continuity of $x \mapsto B_i(x)$ in Lemma 3.5 and Corollary 3.1 (`main.tex`, lines 343–359)

#### Compiled Source Statement
In Section 3 (`main.tex`, lines 343–359), Lemma 3.5 states that the optimal search-direction map
$x \mapsto d(x)$ and optimal value map $x \mapsto \alpha(x)$ defined in Equations (4) and (6) are
continuous on $\mathbb{R}^n$, and Corollary 3.1(i)–(ii) concludes that $x_k \to x^*$ together with
$d(x_k) \to d^*$ (respectively $\alpha(x_k) \to \alpha^*$) implies $d^* = d(x^*)$ (respectively
$\alpha^* = \alpha(x^*)$). The proof of Lemma 3.5 (`main.tex`, lines 346–348) begins by asserting
that $(x, d) \mapsto \theta(x, d)$ is jointly continuous in $x$ and $d$.

#### Analysis and Counterexample
In the Newton method where $B_i(x) = \nabla^2 g_i(x)$ (`main.tex`, Remark 3.3(ii)), $x \mapsto B_i(x)$
is continuous because $g_i$ is twice continuously differentiable. For general Hessian approximations
$B_i : \mathbb{R}^n \to \mathbb{R}^{n \times n}$ in Section 3, however, Condition 3.1 imposes only
pointwise positive definiteness and does not require $x \mapsto B_i(x)$ to be continuous.

For $n = 1, m = 1$, let $g_1(x) = \frac{1}{2}(x_0 - 1)^2$ ($C^\infty$ and $1$-strongly convex on
$\mathbb{R}$), $h_1(x) = 0$ (convex on $\mathbb{R}$), and
$$B_1(x) = \begin{cases} 1 & \text{if } x_0 \le 0, \\ 2 & \text{if } x_0 > 0. \end{cases}$$
Then $B_1(x)$ is symmetric and satisfies $z^T B_1(x) z \ge 1 \cdot \|z\|^2$ uniformly for all
$x, z \in \mathbb{R}$. At $x = 0$, $d(0) = 1$ and $\alpha(0) = -\frac{1}{2}$, whereas for $x_0 > 0$,
$d(x) = \frac{1 - x_0}{2}$ and $\alpha(x) = -\frac{(1 - x_0)^2}{4}$. Along $x_k = \frac{1}{k+1} \to 0$,
$d(x_k) \to \frac{1}{2} \ne 1 = d(0)$ and $\alpha(x_k) \to -\frac{1}{4} \ne -\frac{1}{2} = \alpha(0)$,
so neither $d(\cdot)$ nor $\alpha(\cdot)$ is continuous at $0$ and both parts of Corollary 3.1 fail.

- **Lean counterexample** (`Papers/arxiv_2309_04966/SubproblemContinuity.lean`):
  - `Papers.arxiv_2309_04966.counterexample_discontinuous_quasiNewtonDir_and_val`

#### Amended Statement
Adding the continuity assumption `∀ i, Continuous (B i)` restores joint continuity of
$(x, d) \mapsto \theta(x, d)$, continuity of both $x \mapsto d(x)$ and $x \mapsto \alpha(x)$ on
$\mathbb{R}^n$, and sequential closedness in Corollary 3.1(i)–(ii):

- `Papers.arxiv_2309_04966.continuous_quasiNewtonDir`
- `Papers.arxiv_2309_04966.continuous_quasiNewtonVal`
- `Papers.arxiv_2309_04966.quasiNewtonDir_eq_of_tendsto`
- `Papers.arxiv_2309_04966.quasiNewtonVal_eq_of_tendsto`

---

### 3. Proof Note on Theorem 4.1(i) and Minor Typographical Notes

- **Proof of Theorem 4.1(i) (`main.tex`, lines 565–615)**: The proof in the preprint writes
  $d^{k_j} \to d(\bar{x})$ along a convergent subsequence $x^{k_j} \to \bar{x}$ by appealing to
  continuity of $d(\cdot)$, whereas in Algorithm 3.1 the matrices $B_i^k$ are updated recursively
  along the iteration index $k$ via the BFGS formula (Equation (21)) rather than given as a
  continuous function of $x \in \mathbb{R}^n$. Nevertheless, **the statement of Theorem 4.1(i)–(ii)
  holds as stated with no additional hypotheses**: under the standing composite multiobjective
  assumptions ($C^2$ strongly convex $g_i$, convex $h_i$, positive-definite $B_i^0$, and Condition
  4.1 with $\sigma > 0$), all iterates remain in the compact initial sublevel set, $\|d^k\|$ is
  uniformly bounded above, the Armijo step sizes $\lambda_k$ admit a uniform positive lower bound,
  and the BFGS matrix traces grow at most linearly ($\mathrm{tr}(B_i^k) \le C_0 + C_1 k$), ruling
  out nonstationary cluster points via divergence of the harmonic series
  (`Papers.arxiv_2309_04966.isParetoStationary_and_isParetoOptimum_of_mapClusterPt`,
  `Papers.arxiv_2309_04966.exists_mapClusterPt_and_all_paretoOptimum_of_bounded_sublevel`).
- **Minor typographical notes**:
  - In Lemma 3.4(2) (`main.tex`, line 290), $\beta(x) < 0$ is a typographical slip for
    $\alpha(x) < 0$.
  - In Algorithm 3.1, Step 1 (`main.tex`, line 473), $\omega > 0$ is an unused parameter carried
    over from a proximal-regularized family specialized to $\omega = 0$ in Remark 3.3(i), and Step 4
    (`main.tex`, lines 426 and 479–480) begins the Armijo backtracking trial powers $\zeta^j$ at unit
    step length $\zeta^0 = 1$ ($j \in \mathbb{N}_0$).
  - In the proof of Theorem 4.1(ii) (`main.tex`, line 618), `Remark 4.1(1)` refers to
    `Remark 3.6(1)`.

## Source & Attribution

- **Title**: *The Quasi-Newton Method for the Composite Multiobjective Optimization Problems*
- **Author(s)**: Jian-Wen Peng, Jen-Chih Yao
- **Copyright**: Copyright © 2023 Jian-Wen Peng, Jen-Chih Yao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04966 (`arXiv:2309.04966v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Mathematical Scope

This formalization covers all mathematical definitions, conditions, remarks, lemmas, corollaries,
algorithms, and convergence theorems in the compiled manuscript `arXiv:2309.04966v1`
(`main.tex`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) and zero external megatheorems. All declarations live inside
`namespace Papers.arxiv_2309_04966` over the Euclidean space carrier `EuclideanSpace ℝ (Fin n)`.

Note on manuscript contents: although the abstract and introduction of `arXiv:2309.04966v1` mention
self-scaling BFGS, Huang BFGS, and numerical experiments, the compiled LaTeX manuscript introduces
and analyzes **Algorithm 3.1** (the multiobjective BFGS quasi-Newton method with Armijo
backtracking line search) in Sections 3–4 and concludes with Section 5 without defining additional
update formulas or reporting numerical tables.

---

## Section-to-Module Mapping

| Preprint Section (`arXiv:2309.04966v1`) | Lean Module | Main Formalized Content |
|:--- |:--- |:--- |
| Section 1 (Equations (1)–(2)), Section 2 (Definitions 2.1–2.2, Lemma 2.1(1)–(3)), Section 3 (Lemma 3.1) | `Papers/arxiv_2309_04966/Preliminaries.lean` | Composite objective $f_i = g_i + h_i$ (`cmopComp`, `cmopObj`), Euclidean Hessian `hessianMatrix` and $C^2$ strong convexity equivalence (`strongConvexOn_univ_iff_hessianMatrix_ge`), right directional derivatives (`HasDirectionalDerivAt`, `directionalDeriv`), Pareto optimality, weak Pareto optimality, Pareto frontier, Pareto stationarity, Lemma 2.1(1)–(3), convex subdifferentials (`convexSubdiff`) with Moreau–Rockafellar sum rules, and Lemma 3.1 (`isParetoStationary_cmop_of_zero_mem_convexHull_iUnion_subdiff`). |
| Section 3 (Condition 3.1, Remarks 3.1–3.5, Equations (3)–(16), Lemmas 3.2–3.4, Theorem 3.1(i)–(ii), Lemma 3.6) | `Papers/arxiv_2309_04966/Subproblem.lean` | Pointwise positive-definite curvature (`HasPosDefModuli`, `IsUniformlyPosDefApprox`), subproblem objective $\theta(x, d)$ (`subproblemComp`, `subproblemObj`), unique direction $d(x)$ (`quasiNewtonDir`) and optimal value $\alpha(x)$ (`quasiNewtonVal`), Lemma 3.2 (`directionalDeriv_subproblemObj_zero`), active-set and full KKT conditions (Lemma 3.3(i)–(ii)), Pareto stationarity characterizations (Lemma 3.4(1)–(2), Remark 3.4(i)), quadratic sufficient decrease (Theorem 3.1(i)), and Armijo interval feasibility (Theorem 3.1(ii), Lemma 3.6). |
| Section 3 (Lemma 3.5, Corollary 3.1(i)–(ii)) | `Papers/arxiv_2309_04966/SubproblemContinuity.lean` | Joint continuity of $(x, d) \mapsto \theta(x, d)$ and parametric continuity of $d(\cdot)$ and $\alpha(\cdot)$ under continuous Hessian approximations (`continuous_quasiNewtonDir`, `continuous_quasiNewtonVal`), sequential closedness (`quasiNewtonDir_eq_of_tendsto`, `quasiNewtonVal_eq_of_tendsto`), discontinuity counterexample (`counterexample_discontinuous_quasiNewtonDir_and_val`), and non-degenerate composite subproblem witness (`exists_nontrivial_subproblem_witness`). |
| Section 3 (Equation (20), Algorithm 3.1, Equation (21), Remark 3.6(1)–(2)), Section 4 (Condition 4.1, Lemma 4.1, Theorem 4.1(i)–(ii)) | `Papers/arxiv_2309_04966/Convergence.lean` | Armijo step-size selector (`armijoStepSize`, `isGreatest_armijoStepSet`), multiobjective BFGS iteration (`BFGSState`, `bfgsNextState`, `bfgsTrajectory`, `bfgsUpdate_eq_paper_formula`), hereditary positive definiteness (`posDef_bfgsIterB`) and finite-termination vs. strict-descent dichotomy (`bfgsTrajectory_stops_or_strictly_decreases`), Condition 4.1 (`HasUniformIterCurvature`, `SatisfiesCondition41`), Lemma 4.1 (`summable_stepSize_mul_norm_dir_sq`, `tendsto_stepSize_mul_norm_dir_sq_zero`), Theorem 4.1(i)–(ii) (`isParetoStationary_and_isParetoOptimum_of_mapClusterPt`, `exists_mapClusterPt_and_all_paretoOptimum_of_bounded_sublevel`), and an $n = 2, m = 2$ nonsmooth $\ell_1$-regularized composite BFGS convergence witness (`exists_intended_domain_bfgs_convergence_witness`). |
| Paper Umbrella | `Papers/arxiv_2309_04966/` | Top-level re-export of all modules for `arXiv:2309.04966v1`. |

---

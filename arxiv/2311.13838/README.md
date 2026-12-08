# Primal Subgradient Methods with Predefined Stepsizes (`arXiv:2311.13838v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yurii Nesterov, *Primal subgradient methods with predefined stepsizes*
(`arXiv:2311.13838v1`), covering Sections 1–9 (Definitions, Examples 1–5, Lemmas 1–6, and Theorems
1–7) inside `namespace Papers.arxiv_2311_13838`.

All definitions, intermediate lemmas, theorems, examples, and counterexamples are proved **under
standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom or
megatheorem axioms and zero unproved conjecture hypotheses. Minor statement discrepancies in the
preprint (such as the $r_0 = \beta_d(x_0, x_*)$ vs. $\sqrt{2 r_0}$ scaling in Theorem 1 and the
$y_k$ vs. $x_k$ evaluation / $i = 0$ subgradient bound in Theorem 7) are documented with compiling
counterexamples in `## Formalization Notes`.

## Formalization Notes

The notes below record minor statement discrepancies observed while formalizing `arXiv:2311.13838v1`
(`main.tex`, Yurii Nesterov, *Primal subgradient methods with
predefined stepsizes*) in Lean 4 under standard Lean axioms. Each item below cites the compiled
LaTeX source location, describes both the refined hypothesis or constant used in the theorem
statement and any unconditional companion statement proved alongside it, and points to a compiling
counterexample on standard mathematical carriers in `namespace Papers.arxiv_2311_13838`.

---

### 1. Sign of Directional Proximity at Flat-Bottom Optimal Points (Section 2, Lemma 1 & Lemma 3)

- **Source location**: `arXiv:2311.13838v1`, `main.tex` lines 263–304 (`\label{def-Grad}`, Lemma 1) and lines 420–450 (`\label{lm-Sum}`, Lemma 3).
- **Observation**: Condition `(2.3)` requires $f_0'(x) \neq 0$ and the
  quasiconvex sublevel implication $\langle f_0'(x), y - x \rangle \ge 0 \implies f_0(y) \ge
  f_0(x)$ for $y \in \mathrm{dom}\, f_0$. Whenever $f_0(x) > f_0(x^*)$, contraposition immediately
  gives $\langle f_0'(x), x - x^* \rangle > 0$ (`IsQuasiGradOracle.apply_sub_pos_of_lt`), and the
  nonnegativity $\langle f_0'(x), x - x^* \rangle \ge 0$ also holds everywhere on $Q$ when $f_0'(x)$
  is a convex subgradient (`IsSubgradOn.apply_sub_nonneg_of_isMinOn`) or the Fréchet derivative of a
  quasiconvex function (`nonneg_apply_sub_of_quasiconvexOn_hasFDerivWithinAt`). However, if $f_0$
  has a flat-bottom optimal plateau containing $x \neq x^*$ with $f_0(x) = f_0(x^*)$, any nonzero
  functional $g$ takes $f_0(y) \ge f_0(x)$ vacuously for all $y$, so $g$ can satisfy `(2.3)` while
  $\langle g, x - x^* \rangle < 0$, making $\delta_d(x) < 0$.
- **Formalization**:
  - `sub_le_growthModulus_dirProximity` proves Lemma 1 under `0 ≤ g (x - xStar)`, and
    `sub_le_growthModulus_dirProximity_of_lt` proves it unconditionally whenever `f0 xStar < f0 x`.
  - `sum_mul_dirProximity_le` proves the cumulative sum bound of Lemma 3 under
    `∀ k ≤ N, 0 ≤ (g k) (x k - xStar)`, while the best-iterate directional proximity bound
    `exists_le_N_dirProximity_le` and function-value convergence bounds
    (`exists_le_N_sub_le_growthModulus`, `exists_le_N_sub_le_taylor_const_step`) hold
    **unconditionally** without any extra sign hypothesis (since if $\langle g_k, x_k - x^* \rangle
    \le 0$ for some $k \le N$, then $\delta_{d_k}(x_k) \le 0$ and $f_0(x_k) = f_0(x^*)$ already
    satisfy the best-iterate bound).
  - Compiling counterexamples: `exists_quasiGradOracle_dirProximity_neg_counterexample` and
    `exists_basicSubgradTraj_sum_gt_counterexample` in
    `Papers/arxiv_2311_13838/QuasiConvex.lean`.

---

### 2. Boundary Attainment in the Univariate Composite Dual Step Rule (Section 3, `(3.9)` & Lemma 5)

- **Source location**: `arXiv:2311.13838v1`, `main.tex` lines 579–606 (`\label{eq-Size2}` `(3.9)`,
  `\label{lm-Inter}` Lemma 5, `\label{def-THat}` `(3.10)`).
- **Observation**: On compact convex $\mathrm{dom}\,\psi$, Sion's minimax theorem yields the exact
  infimum identity
  $$\inf_{\lambda \ge 0} \bigl\{ \hat\varphi_{x_k}(\lambda) - \lambda (F(x_k) - F_*) \bigr\}
    = -\min_{x \in \mathrm{dom}\,\psi} \bigl\{ \beta_d(x_k, x) : \ell_{x_k}(x) + \psi(x) \le F_* \bigr\},$$
  and whenever a finite minimizer $\lambda_k \ge 0$ exists in `(3.9)`, $\hat T_{x_k}(\lambda_k)$
  coincides with the primal linearized-sublevel Bregman projection `(3.10)`. However, when the
  nonempty sublevel set $\{\ell_{x_k}(x) + \psi(x) \le F_*\} \cap \mathrm{dom}\,\psi$ touches
  $\mathrm{dom}\,\psi$ only tangentially on the boundary without a strict linearized Slater point,
  the univariate infimum over $\lambda \ge 0$ need not be attained at any finite $\lambda_k \in
  [0, \infty)$.
- **Formalization**:
  - `sInf_compStepVal_sub_eq_neg_nesterovBregman` proves the Sion minimax value identity
    unconditionally whenever the linearized sublevel set is nonempty.
  - `compStepPoint_eq_sublevelBregmanProj_of_isMinOn` proves Lemma 5 whenever `lam_k ∈ Set.Ici 0`
    minimizes the dual step objective, and `exists_isMinOn_compStepRule_of_slater` proves attainment
    under `compositeObj f ψ x_k ≤ F_star` or existence of a strict linearized Slater point.
  - The primal projection `sublevelBregmanProj` (`(3.10)`) is always attained on compact convex
    `dom_ψ` (`exists_isMinOn_sublevelBregman`) and satisfies `(3.11)`–`(3.12)` directly.
  - Compiling counterexample: `exists_compStepRule_no_minimizer_counterexample` in
    `Papers/arxiv_2311_13838/CompositeMax.lean` (on the closed unit disk in $\mathbb{R}^2$ with
    $f_1(x) = 1 - x^{(1)}$, $d(x) = \tfrac{1}{2}\|x\|^2$, $F_* = 0$, and $x_0 = (0, 1)$, the dual
    objective equals $\sqrt{\lambda^2 + 1} - \lambda - 1$, strictly decreasing toward $-1$).

---

### 3. Initial Bregman Scale $r_0 = \beta_d(x_0, x_*)$ in `(3.13)`, Theorem 1 `(3.15)`, and `(3.16)`

- **Source location**: `arXiv:2311.13838v1`, `main.tex` lines 620–660 (`\label{eq-RateR}` `(3.13)`,
  `\label{th-RateF}` Theorem 1, `\label{eq-RateF}` `(3.15)`, `\label{eq-UniBound}` `(3.16)`).
- **Observation**: Line 627 defines $r_0 = \beta_d(x_0, x_*)$. Telescoping `(3.11)` yields
  $\min_{0 \le i \le k} \beta_d(x_i, x_{i+1}) \le \frac{r_0}{k+1}$, and combining this with
  $\frac{1}{2}\|x_i - x_{i+1}\|^2 \le \beta_d(x_i, x_{i+1})$ gives
  $$\rho_k = \min_{0 \le i \le k} \|x_i - x_{i+1}\| \le \frac{\sqrt{2 r_0}}{\sqrt{k + 1}}$$
  rather than the printed $\frac{r_0}{\sqrt{k + 1}}$ (which treats $r_0$ as a norm radius rather
  than a Bregman divergence). Propagating $\sqrt{2 r_0}$ through lines 647–659 replaces
  $r_0^{1 + \nu}$ in `(3.15)` by $(2 r_0)^{(1 + \nu) / 2}$ and $r_0^2$ in `(3.16)` by $2 r_0$.
  (In addition, in Example 2 on line 665, for $f(x) = \frac{1}{2}(x^{(1)})^2 + \frac{1}{2}(x^{(2)}
  - 1)^2$ on $Q = \{x \in \mathbb{R}^2 : x^{(2)} \le 0\}$, $f_* = 0$ is the unconstrained minimum
  at $(0, 1) \notin Q$, whereas the constrained optimal value actually substituted in lines 668 and
  676–679 is $F_* = \frac{1}{2}$ at $x_* = (0, 0)$.)
- **Formalization**:
  - `exists_step_norm_le`, `exists_compositeObj_le_of_holder`, and
    `exists_compositeObj_le_add_eps_of_holder` establish `(3.13)`, Theorem 1 `(3.15)`, and `(3.16)`
    with the $\sqrt{2 r_0}$ / $2 r_0$ scaling; `exOptStep_isMinOn`, `exOptStep_polyak_step`,
    `exOptStep_polyak_lower_bound`, and `exOptStep_sublevelProj_geom` formalize Example 2 with
    $F_* = \frac{1}{2}$.
  - Compiling counterexample: `exists_th_RateF_unscaled_r0_counterexample` in
    `Papers/arxiv_2311_13838/CompositeSmoothRate.lean` (on $\mathbb{R}$ with $d(x) = f_1(x) =
    \frac{1}{2} x^2$, $\psi = 0$, $\nu = 1$, $L_1 = 1$, $x_* = 0$, and $x_0 = \frac{1}{2}$, we have
    $r_0 = \frac{1}{8}$ and $x_1 = \frac{1}{4}$, so $\|x_0 - x_1\| = \frac{1}{4} > \frac{1}{8} =
    r_0 / \sqrt{1}$ at $k = 0$ and $\min(F(x_0), F(x_1)) = \frac{1}{32} > \frac{1}{128} =
    \frac{L_1 r_0^2}{2} \cdot 1$ at $k = 1$).

---

### 4. Test-Point Evaluation $y_k$ vs. $x_k$ and Objective Subgradient Bound in Section 9 (Theorem 7)

- **Source location**: `arXiv:2311.13838v1`, `main.tex` lines 1471–1489 (`\label{met-SGM5}` `(9.3)`,
  Step 2 at line 1482), lines 1568–1573 (`\label{eq-FFeas}` `(9.8)`), and lines 1585–1670
  (`\label{th-Main4}` Theorem 7, `\label{eq-UGBound}` `(9.9)`, `\label{eq-SGap}` `(9.12)`, inline
  bound at line 1644, and `\label{eq-SigmaN}` `(9.14)` at lines 1645–1649).
- **Observation**:
  1. Step 2 of method `(9.3)` (line 1482) tests feasibility and computes subgradients at the convex
     combination $y_k = (1 - \frac{\gamma_k}{\gamma_{k+1}}) x_0 + \frac{\gamma_k}{\gamma_{k+1}} x_k$,
     setting $i_k = 0$ when $f_i(y_k) < \epsilon$ for all $1 \le i \le m$, and the proof of Theorem 7
     (lines 1616–1621) uses $\langle f_0'(y_k), y_k - x \rangle \ge f_0(y_k) - f_0(x) \ge f_0^*(N)
     - f_0(x)$. In lines 1568–1573, however, `(9.8)` and $f_0^*(N)$ are printed with $x_k$ in place
     of $y_k$.
  2. Inequality `(9.9)` prints $\|f_i'(x)\|_* \le M$ for $i = 1, \dots, m$,
     whereas line 1644 and `(9.14)` (`\label{eq-SigmaN}`, lines 1645–1649) apply
     $M a_k \ge \sqrt{2 \gamma_{k+1} (\gamma_{k+1} - \gamma_k) D_0}$ to **all** iterations
     $0 \le k \le N - 1$, including productive steps $k \in S_0(N)$ where $a_k$ scales inversely
     with $\|f_0'(y_k)\|_*$; hence $i = 0$ ($\|f_0'(y_k)\|_* \le M$) is also required.
- **Formalization**:
  - `IsMethodSGM5Traj.constraint_lt_of_mem_activeObjSet`, `bestTestObjVal`,
    `unboundedActiveObjSet_nonempty_and_pos`, `bestTestObjVal_sub_restrictedDualFunc_le`, and
    `bestTestObjVal_sub_sInf_feasible_le` state `(9.8)` and Theorem 7 at the test points $y_k$ with
    subgradient norm bound $M$ covering both $f_0'$ and $f_1', \dots, f_m'$. (Similarly, in the
    unconstrained quadratic specialization `(9.17)` `\label{met-SGM6}` at lines 1693–1709,
    `sgm5_univ_quadProx_sqrtGammaSeq_step` and `sqrt_step_factor_bounds` give the exact update from
    $y_k$ together with the two-sided step-factor bounds $\sqrt{D_0 / (k + 1)} \le
    \sqrt{2(1 - \sqrt{k / (k + 1)}) D_0} \le \sqrt{2 D_0 / (k + 1)}$.)
  - Compiling counterexamples: `exists_th_Main4_xk_eval_counterexample` (showing both constraint
    $\epsilon$-feasibility and objective $\epsilon$-optimality can fail when evaluated at $x_k$
    instead of $y_k$) and `exists_th_Main4_unbounded_f0_subgrad_counterexample` (showing
    $f_0^*(N) - f_0(x^*) > \epsilon$ when $\|f_i'\|_* \le M$ holds for $i \ge 1$ without
    $\|f_0'\|_* \le M$) in `Papers/arxiv_2311_13838/UnboundedFeasible.lean`.

## Source & Attribution

- **Title**: *Primal subgradient methods with predefined stepsizes*
- **Author(s)**: Yurii Nesterov
- **Copyright**: Copyright © 2023 Yurii Nesterov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13838 (`arXiv:2311.13838v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope & Shared Carriers

Every problem class and algorithm in `arXiv:2311.13838v1` is formalized over general real normed
vector spaces `(E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]` with continuous dual
`StrongDual ℝ E`:

- **Proximal Bregman geometry**: Built on `Optimization.bregmanDivergence`,
  `Optimization.bregmanProxObj`, and `Optimization.bregmanProx` from
  `PaperLib.Optimization.FirstOrder.BregmanProximal` (wrapping Nesterov's anchor-first argument
  order $\beta_d(x, y) = d(y) - d(x) - \langle \nabla d(x), y - x \rangle$ as `nesterovBregman`),
  together with self-adjoint positive-definite operator equivalences
  `SelfAdjointPosDefOp : E ≃L[ℝ] StrongDual ℝ E`.
- **Subgradients & minimax duality**: Domain-restricted subgradients `IsSubgradOn` are bridged
  directly to `TauCeti.subdifferential` (`TauCeti.Analysis.Convex.Subdifferential`), and Lagrangian
  zero-duality-gap / minimax step-equivalence results use Sion's minimax theorem from
  `PaperLib.Optimization.Minimax.SionMinimax`.
- **Smoothness & higher-order calculus**: Hölder-smooth gradient bounds connect to Mathlib's
  `HolderOnWith`, and higher-order Taylor growth bounds for quasi-convex minimization use Mathlib's
  `ContDiff` and `iteratedFDeriv`.

## Module Architecture

| Module | Sections | Highlights |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_13838/Defs.lean` | §1, §9 (Ex. 5.1) | Dual norm unit-ball supremum `norm_strongDual_eq_sSup_closedBall`, `SelfAdjointPosDefOp`, `nesterovBregman`, quadratic Bregman joint convexity |
| `Papers/arxiv_2311_13838/DualStep.lean` | §2, §6–9 | `dualStepPoint`, `dualStepVal`, envelope derivative `hasDerivAt_dualStepVal`, Lemma 2 `nesterovBregman_dualStepPoint_le`, indirect step equations `(2.13)`–`(2.15)`, Example 1 |
| `Papers/arxiv_2311_13838/DivergenceDelay.lean` | §1, §5 | `IsSubgradOn` (`TauCeti.subdifferential` bridge), `IsSecondOrderDivergent`, Definition 1 `divDelay`, `windowStart`, Example 3 (`constTauSeq`, `harmonicSqrtTauSeq`) |
| `Papers/arxiv_2311_13838/QuasiConvex.lean` | §2 | `IsQuasiGradOracle`, `growthModulus`, Lemma 1 `sub_le_growthModulus_dirProximity`, `IsBasicSubgradTraj`, Lemma 3 `sum_mul_dirProximity_le` & unconditional `exists_le_N_dirProximity_le`, $C^p$ Taylor rate `exists_le_N_sub_le_taylor_const_step` |
| `Papers/arxiv_2311_13838/CompositeMax.lean` | §3 (Part 1) | `maxCompObj`, `compositeObj`, `maxLinearModel`, `compStepPoint`, `compStepVal`, Lemma 4 `nesterovBregman_compStepPoint_le_of_exists`, `sublevelBregmanProj`, Sion minimax `sInf_compStepVal_sub_eq_neg_nesterovBregman`, Lemma 5 `compStepPoint_eq_sublevelBregmanProj_of_isMinOn` |
| `Papers/arxiv_2311_13838/CompositeSmoothRate.lean` | §3 (Part 2), §4 | `IsCompSublevelTraj`, Theorem 1 `exists_compositeObj_le_of_holder` & universal complexity `exists_compositeObj_le_add_eps_of_holder`, Example 2 (`exOptStep_*`), Theorem 2 ergodic & linear rates (`ergodic_compositeObj_sub_le_of_relSmooth`, `norm_sq_le_pow_of_relSmooth_relStrongConvex`) |
| `Papers/arxiv_2311_13838/SemiComposite.lean` | §5 | `IsMethodSGM2Traj`, Theorem 3 (`semiActiveSet_nonempty`, `exists_mem_semiActiveSet_dirProximity_lt`, `compositeObj_le_of_mem_semiActiveSet`), growth-modulus rate `exists_mem_semiActiveSet_sub_le_growthModulus`, `harmonicSqrtTauSeq` specialization |
| `Papers/arxiv_2311_13838/LagrangeMultipliers.lean` | §6, §7 | Sion zero duality gap `sSup_dualFunc_eq_sInf_feasibleSet`, single-constraint KKT `IsSingleConstKKT`, `IsMethodSGM3Traj` & Theorem 4 `methodSGM3_main`, `IsMethodSGM4Traj` & Theorem 5 `methodSGM4_main` |
| `Papers/arxiv_2311_13838/DualAccuracy.lean` | §8 | Primal-dual gap bounds `methodSGM3_primal_dual_gap` / `methodSGM4_primal_dual_gap`, Example 4 `example4_noSlater`, Theorem 6 `methodSGM3_dual_rate` / `methodSGM4_dual_rate`, Slater bounds `methodSGM3_slater_dual_rate` / `methodSGM4_slater_dual_rate` |
| `Papers/arxiv_2311_13838/UnboundedBregman.lean` | §9 (Part 1) | `IsIncreasingNonnegSeq`, `IsMethodSGM5Traj`, `IsFirstArgBregmanConvex`, Example 5 simplex KL convexity `isFirstArgBregmanConvex_posSimplex_negEntropy`, Lemma 6 `bregmanDiffSeq_succ_le`, `bregman_sum_le` |
| `Papers/arxiv_2311_13838/UnboundedFeasible.lean` | §9 (Part 2) | `unboundedApproxDual`, `restrictedDualFunc`, Theorem 7 (`unboundedActiveObjSet_nonempty_and_pos`, `bestTestObjVal_sub_restrictedDualFunc_le`, `bestTestObjVal_sub_sInf_feasible_le`), `sqrtGammaSeq` schedule, unconstrained Euclidean update `sgm5_univ_quadProx_sqrtGammaSeq_step` |
| `Papers/arxiv_2311_13838/` | All | Top-level umbrella module exporting `Papers.arxiv_2311_13838` |

## Verification

Build, lint, and audit the formalization under standard Lean axioms with:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2311_13838'
lake exe axioms --module 'Papers.arxiv_2311_13838'
```

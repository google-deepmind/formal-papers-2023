# Formalization of `arXiv:2305.01055v2` in Lean 4

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations refer to `main.tex` (`arXiv:2305.01055v2`). The items below document the genuine mathematical repairs needed against `arXiv:2305.01055v2`, together with historical notes on `v1`-only items already resolved or removed in `v2`. Every item is accompanied by a compiling Lean 4 counterexample in [`Counterexamples.lean`](Papers/arxiv_2305_01055/Counterexamples.lean), [`ErrataCounterexamples.lean`](Papers/arxiv_2305_01055/ErrataCounterexamples.lean), or [`Subgaussian.lean`](Papers/arxiv_2305_01055/Subgaussian.lean) under all standing hypotheses of the paper.

---

### 1. Stale Estimator $\bar{M}^t$ (and $\beta_{t+1}$) in the $x$-Subproblem

- **Source location**: Section 3 (eq. (8)) and Section 5 (Lemma 5.1, part 3).
- **Paper statement**: In eq. (8), the $x$-update objective $g^{t+1}(x)$ is written as
  $$g^{t+1}(x) = h(x) - \langle z_t, \bar{M}^t x \rangle + \frac{\beta_t}{2}\|\bar{M}^{t+1} x - y_{t+1}\|^2 + D_\phi(x, x_t),$$
  using $\bar{M}^t$ rather than $\bar{M}^{t+1}$ in the linear term $-\langle z_t, \cdot \rangle$. Likewise, Lemma 5.1 part 3 prints $(\bar{M}^t)^T z_t$ and $\beta_{t+1}$ in place of $(\bar{M}^{t+1})^T z_t$ and $\beta_t$.
- **Discrepancy under standing assumptions**: Whenever $\bar{M}^{t+1} \ne \bar{M}^t$ and $z_t \ne 0$, replacing $\bar{M}^{t+1}$ by $\bar{M}^t$ in the linear coupling term alters both:
  1. the Augmented Lagrangian difference identity $(\mathcal{L}_{\beta_t}(x_{t+1}, y_{t+1}, z_t; \bar{M}^{t+1}) + D_\phi(x_{t+1}, x_t)) - (\mathcal{L}_{\beta_t}(x_t, y_{t+1}, z_t; \bar{M}^{t+1}) + D_\phi(x_t, x_t)) = g^{t+1}(x_{t+1}) - g^{t+1}(x_t)$ (used in Section 7, Theorem 5, Milestone 3), which differs by $\langle z_t, (\bar{M}^{t+1} - \bar{M}^t)(x_{t+1} - x_t)\rangle$, and
  2. the primal stationarity identity $\nabla h(x_{t+1}) - (\bar{M}^{t+1})^T z_{t+1} = -\nabla \phi(x_{t+1}) + \nabla \phi(x_t)$ in Lemma 7.1 part 2.
- **Lean counterexample**: `Papers.arxiv_2305_01055.staleXSubproblemObj` and `Papers.arxiv_2305_01055.erratum_stale_matrix_counterexample` (`Counterexamples.lean`), constructing an explicit 2D bounded-Hessian instance (`witnessH`, `witnessP`) along a sample path of `witnessMSeq` under `samplingSchedule true 1 1` with $\bar{M}^1 = \frac{1}{2} I_2 \ne \frac{5}{4} I_2 = \bar{M}^2$, $x_0 = 0$, $y_1 = 0$, $z_0 = e_0$, $\beta_0 = 1$, where $y_1$ minimizes the $y$-subproblem and $x_1 = \frac{8}{41} e_0$ is the unique global minimizer and critical point of `staleXSubproblemObj`, yet both identities fail.
- **Formalization**: `xSubproblemObj` (`Algorithms.lean`) uses $\bar{M}^{t+1}$ and $\beta_t$ uniformly, restoring `augLagrangianSmoothPart_sub_add_bregman_eq_xSubproblemObj_sub`, the closed-form solution `mem_criticalSetReal_xSubproblemObj_boundedHessianPhi_iff_eq` (`BoundedHessian.lean`), and `IsMetaISADStep.step_optimality` (`Convergence.lean`).

---

### 2. Section 7 (Theorem 5) Proof Discrepancies in Milestones 2, 3, and 4

- **Source location**: Section 7 (Theorem 5, Milestones 2, 3, and 4).
- **Discrepancies under standing assumptions**:
  1. *Milestone 3 matrix-drift bound*: Drops the factor `2` on $\|\mathbb{E}[M]x_t\|$, writing $(\frac{3\bar{\beta}}{2} + 1)$ instead of $(2\bar{\beta} + 1)$, and inserts an extraneous factor $s_{t+1}$ before $\frac{\bar{\beta}}{2} B^2 \|\delta_{t+1}\|^2$. On an explicit step satisfying all standing assumptions ($A = I_2$, $s = 1/2$, $B = 1$, $\bar{\beta} = 4$), $e_{t+1} = 11$ exceeds both printed `8` and `(2β̄+1)`-with-$s_{t+1}$ `10`, while the repaired `|e_{t+1}|` inequality gives `11 ≤ 11`.
  2. *Milestone 3 summability inference*: Infers $\sum_{t=1}^\infty e_t < \infty$ solely from a one-sided bound $e_{t+1} \le O(t^{-(1 + 0.25\epsilon)})$, which fails for signed sequences (e.g., $e_t \equiv -1$ satisfies $e_{t+1} \le t^{-(1+0.25\epsilon)}$ for all $\epsilon > 0, t \ge 1$ yet diverges to $-\infty$).
  3. *Milestone 4 telescoping bound*: Multiplies $\sum d_{t+1}$ by an extra factor `1/2` (and writes $\sum_{t=p}^q d_{t+1}$ instead of $\sum_{t=p}^{q-1} d_{t+1}$). Whenever $\sum d_{t+1} > 0$, halving the positive error sum means the upper bound need not hold (e.g., $L_1(2) - L_1(1) = 7 > 4 = \frac{1}{2} d_2 = \frac{1}{2}(d_2 + d_3)$ on a valid bounded `IsMetaISADRun` with strongly convex quadratic $h$, proper l.s.c. $P$, $\bar{M}^t \to A$, and `IsAdaptivePenaltySeq`, whereas the amended bound $7 \le 8$ holds).
  4. *(Typo note)* Milestone 2 writes $\|\delta_{t+1}^T x_{t+1}\| + \|\delta_t^T x_t\|$ where the preceding line gives $\|\delta_{t+1} x_{t+1}\| + \|\delta_t x_t\|$.
- **Lean counterexample**: `Papers.arxiv_2305_01055.erratum_milestone3_and_4_counterexamples` (`ErrataCounterexamples.lean`).
- **Formalization**: [`Convergence.lean`](Papers/arxiv_2305_01055/Convergence.lean) proves `abs_augLagrangianErrorSeq_succ_le` with $(2\bar{\beta} + 1)$, unscaled $\|\delta_{t+1}\|^2 + \|\delta_t\|^2$, and absolute summability `Summable (fun t ↦ |d (t + 1)|)`, proves `milestone4_augLagrangian_telescope_bound` with exact sum `∑ i ∈ Finset.Ico (K_stable + 1) t, d (i + 1)` without `1/2`, and establishes finiteness of `augLagrangian` directly from `P (y (K_stable + 1)) ≠ ⊤` (`isMetaISADRun_y_ne_top`).

---

### 3. `v1`-Only Items Already Resolved or Removed in `v2`

The repository also preserves compiling Lean counterexamples in [`Counterexamples.lean`](Papers/arxiv_2305_01055/Counterexamples.lean), [`ErrataCounterexamples.lean`](Papers/arxiv_2305_01055/ErrataCounterexamples.lean), and [`Subgaussian.lean`](Papers/arxiv_2305_01055/Subgaussian.lean) for discrepancies that appeared in `arXiv:2305.01055v1` and were already repaired or commented out in `arXiv:2305.01055v2`:

1. **Sub-Gaussian tail prefactor `2`** (commented out in `v2` Section 4): `HasSubgaussianTail` (`Subgaussian.lean`) includes the prefactor `2`, $\mathbb{P}(|X| \ge t) \le 2\exp(-t^2 / K_1)$, matching Vershynin Proposition 2.5.2(i); `rademacher_not_unscaled_subgaussian_tail` and `erratum_subgaussian_unscaled_tail_counterexample` document why `2` is necessary.
2. **Unsquared vs. squared empirical Lipschitz constants** (already repaired in `v2` Definition 3.1, Algorithm 3 `APO_B`, Theorem 2, Theorem 3, and Section 7): `v2` already uses squared empirical Lipschitz constants and `40 γ^2` / `160 γ^2` thresholds, matching `IsAdaptivePenaltySeq`, `apoBounded`, `GeneralOracle.lean`, and `Convergence.lean`; `apoBoundedUnsquared` and `erratum_unsquared_empiricalLipschitz_counterexample` record the `v1` counterexample.
3. **Section 5 Example 2 ($\frac{1}{2} d_C^2$ regularity)** (commented out in `v2` Section 5): [`BoundedHessian.lean`](Papers/arxiv_2305_01055/BoundedHessian.lean) formalizes the sharp true statement of `[B17]` Example 5.5 (`contDiff_one_halfInfDistSq_of_isClosed_convex`, `lipschitzWith_one_gradient_halfInfDistSq_of_isClosed_convex`), while `erratum_sq_dist_not_c2_counterexample` (`ErrataCounterexamples.lean`) records that $\frac{1}{2} d_C^2$ is $C^1$ rather than $C^2$.
4. **`General APO` stationary-step `0/0` guard** (already guarded in `v2` Algorithm 4): `v2` Algorithm 4 (`General APO`) already includes the `if x_{t+1} = x_t` stationary guard matching `generalAPO` (`Algorithms.lean`), and Remark 3 states a one-way "only if" necessary condition; `generalAPOUnguarded` and `erratum_generalAPO_stationary_counterexample` (`ErrataCounterexamples.lean`) record the `v1` unguarded counterexample.
5. **Milestone 4 mismatched-argument Augmented Lagrangian comparison** (already removed in `v2` Section 7): `Convergence.lean` establishes finiteness of `augLagrangian` directly from `P (y (K_stable + 1)) ≠ ⊤` (`isMetaISADRun_y_ne_top`).

## Source & Attribution

- **Title**: *An Augmented Lagrangian Approach to Composite Problems with a Random Linear Operator*
- **Author(s)**: Dan Greenstein, Nadav Hallak
- **Copyright**: Copyright © 2023 Dan Greenstein, Nadav Hallak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01055 (`arXiv:2305.01055`, formalized version `arXiv:2305.01055v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory formalizes Dan Greenstein and Nadav Hallak's paper on the nonconvex nonsmooth random-operator composite optimization problem

$$\min_{x \in \mathbb{R}^n} h(x) + P(\mathbb{E}[M]x)$$

and the Iterative Sampling Alternating Directions (`Meta-ISAD`, `ISAD - Bounded Hessian`, and `ISAD - General Case`) framework from `main.tex` (`arXiv:2305.01055v2`).

All declarations live strictly inside `namespace Papers.arxiv_2305_01055` and are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero non-standard axioms:

- **Full deductive coverage**: Every assumption, definition, cited probability/concentration theorem (Vershynin Proposition 2.5.2, General Hoeffding, Bounded Hoeffding, Borel–Cantelli, Strong Law of Large Numbers, uniform-sphere subspace nullity), algorithm (`Meta-ISAD`, `ISAD - Bounded Hessian`, `ISAD - General Case`, `APO_B`, `General APO`), lemma, theorem, and Appendix A proof in the compiled `v2` paper is formalized directly in Lean 4 on canonical `Mathlib`, `TauCeti`, and `PaperLib` types (with the sharp `C^1` / `1`-Lipschitz-gradient theorem from `[B17]` Example 5.5 proved in [`BoundedHessian.lean`](Papers/arxiv_2305_01055/BoundedHessian.lean)).
- **Discrepancy repairs**: The remaining `v2` statement/proof discrepancies (stale $\bar{M}^t$ / $\beta_{t+1}$ in eq. (8) and Lemma 5.1 part 3, and Milestone 3–4 bound/index slips in Theorem 5) are documented and disproved with compiling Lean counterexamples in `## Formalization Notes`, [`Counterexamples.lean`](Papers/arxiv_2305_01055/Counterexamples.lean), and [`ErrataCounterexamples.lean`](Papers/arxiv_2305_01055/ErrataCounterexamples.lean), while the main convergence theorems use the mathematically amended conditions.
- **Section 1.2 prose motivations & proof indexing**: The inverse reinforcement learning and Tikhonov blind image deconvolution formulations in Section 1.2 are prose motivations rather than numbered claims. In Section 5, quadratic and binary logistic regression models are proved $C^2$ (`ContDiff ℝ 2`) with bounded Hessian in [`BoundedHessian.lean`](Papers/arxiv_2305_01055/BoundedHessian.lean), while $\frac{1}{2} d_C^2$ is formalized at its sharp true regularity ($C^1$ with $1$-Lipschitz gradient for nonempty closed convex $C$). In [`Convergence.lean`](Papers/arxiv_2305_01055/Convergence.lean), Milestone 3 establishes the exact step bound without dropping the $\delta_t$ term or inserting an extraneous $s_{t+1} \in (0, 1]$ factor before $\|\delta_{t+1}\|^2$, and Milestone 4 indexes the telescoping error sum cleanly by `Finset.Ico (K_stable + 1) t`.
- **Joint non-vacuity**: All standing, analytical, probabilistic, and algorithmic hypotheses are simultaneously verified on a concrete non-stationary 2D stochastic Rademacher composite model (`witness_joint_nonvacuity` and `witness_endToEnd_convergence`).

## Canonical Upstream Foundations

The formalization builds directly on canonical shared types and theorems:
- `EuclideanSpace ℝ (Fin n)`, `Matrix (Fin m) (Fin n) ℝ`, `Matrix.Norms.L2Operator`, and `TauCeti.Analysis.Matrix.{Eigenvalues.OperatorNorm,L2OpNorm,EuclideanLin,Spectrum}`, plus `PaperLib.Analysis.Matrix.HermitianInverse` for Gram spectrum and inverse operator bounds.
- `VariationalAnalysis.innerLimitingSubdiff`, `VariationalAnalysis.halfInfDistSq`, `Metric.nearestPointProj`, `PaperLib.Optimization.VariationalAnalysis.{HorizonClarke,HilbertClarke,LimitingSubdiff}`, `PaperLib.Optimization.FirstOrder.BregmanProximal` (`bregmanDivergence`), `PaperLib.Optimization.NonlinearProgramming.SecondOrder` (`Optimization.hessianMatrix`), `PaperLib.Analysis.Optimization.ConvexGradient`, and `TauCeti.Analysis.Calculus.Gradient`.
- `Mathlib.Probability.{StrongLaw,Moments.SubGaussian,ProductMeasure}`, `PaperLib.Probability.{Moments.OrliczPsiNorm,AntiConcentration.Subgaussian,Independence.BorelCantelli}`, and `TauCeti.Probability.{Distributions.Uniform.Sphere.Basic,Distributions.Rademacher.Basic,Independence.InfinitePi}`.

## Module Map

| Module | Source sections & items | Key formalized declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2305_01055/`](Papers/arxiv_2305_01055/) | Root export umbrella (`arXiv:2305.01055v2`) | Re-exports all 10 modules in `Papers.arxiv_2305_01055` |
| [`Defs.lean`](Papers/arxiv_2305_01055/Defs.lean) | Sec. 1–4.1: Problem (P), eqs. (6)–(10), Assumptions 2, 3, 4, 7, Definitions 2.3, 2.5 | `compositeObj`, `augLagrangian`, `criticalSet`, `expected_augLagrangian_sub_eq`, `eEmpiricalLipschitz`, `empiricalLipschitz`, `HasSurjectiveBoundedVar`, `HasFullRankExpectation`, `IsBoundedTrajectory`, `IsSubgaussianRV`, `HasSubgaussianEntries`, `HasBoundedHessian` |
| [`Algorithms.lean`](Papers/arxiv_2305_01055/Algorithms.lean) | Sec. 3–6: Algorithms 2–4, eqs. (8), (13), Definitions 2.4, 3.1 | `sampleMeanMatrix`, `batchMeanMatrix`, `samplingSchedule`, `xSubproblemObj`, `IsMetaISADStep`, `IsMetaISADRun`, `IsAdaptivePenaltySeq`, `boundedHessianPhi`, `apoBounded`, `IsBoundedHessianISADRun`, `generalAPO`, `IsGeneralISADRun` |
| [`LinearExtension.lean`](Papers/arxiv_2305_01055/LinearExtension.lean) | Sec. 2.1–2.3: Lemma 2.1, Assumption 3, Lemma 2.3 | `surjective_toEuclideanLin_iff_rank_eq`, `uniformSphereMeasure_submodule_eq_zero`, `extendMatrixSquare`, `expectedMatrix_extendMatrixSquare_fullRank_ae`, `criticalSet_compositeObj_extendMatrixSquare_eq`, `eEmpiricalLipschitz_le_eGlobalLipschitz` |
| [`Subgaussian.lean`](Papers/arxiv_2305_01055/Subgaussian.lean) | Sec. 4.1: Definition 2.3, Lemma 2.2, eqs. (11)–(12), General/Bounded Hoeffding, Borel–Cantelli | `subgaussian_tfae`, `subgaussian_centered_tfae`, `isSubgaussianRV_iff_memOrliczPsi_two`, `infinitelyOften`, `ae_summable_norm_sq_of_measure_infinitelyOften_eq_zero`, `general_hoeffding_ineq`, `bounded_hoeffding_ineq`, `borel_cantelli_infinitelyOften` |
| [`BoundedHessian.lean`](Papers/arxiv_2305_01055/BoundedHessian.lean) | Sec. 4.2 Lemma 4.4, Sec. 5 Lemmas 5.1–5.2, Theorem 2, Appendix A | `gramMinEig_eventually_sandwich_of_tendsto`, `convexOn_boundedHessianPhi`, `strongConvexOn_xSubproblemObj_boundedHessianPhi`, `mem_criticalSetReal_xSubproblemObj_boundedHessianPhi_iff_eq`, `boundedHessianISAD_isAdaptivePenaltySeq_ae`, `contDiff_two_quadraticObj`, `hasBoundedHessian_quadraticObj`, `contDiff_one_halfInfDistSq_of_isClosed_convex`, `lipschitzWith_one_gradient_halfInfDistSq_of_isClosed_convex`, `contDiff_two_logisticNegLogLikelihood`, `hasBoundedHessian_logisticNegLogLikelihood` |
| [`Sampling.lean`](Papers/arxiv_2305_01055/Sampling.lean) | Sec. 4.2 Lemmas 4.2–4.4, Definition 2.4; Sec. 7 Milestone 3 rate bounds | `matrixEntryL1Norm`, `opNorm_le_matrixEntryL1Norm`, `tendsto_sampleMeanMatrix_ae`, `boundedVar_estimatorError_infinitelyOften_eq_zero`, `subgaussian_estimatorError_infinitelyOften_eq_zero`, `gramMinEig_eventually_sandwich_ae`, `samplingRegime_summary` |
| [`GeneralOracle.lean`](Papers/arxiv_2305_01055/GeneralOracle.lean) | Sec. 6: Remark 3, Theorem 3 | `IsGeneralISADRun.beta_eq_two_pow_mul`, `IsGeneralISADRun.tendsto_zeta_empiricalLipschitz_sq`, `IsGeneralISADRun.tendsto_xi_empiricalLipschitz_sq`, `strongConvexOn_xSubproblemObj_closedBall`, `generalISAD_isAdaptivePenaltySeq_of_tendsto`, `generalISAD_isAdaptivePenaltySeq_ae` |
| [`Counterexamples.lean`](Papers/arxiv_2305_01055/Counterexamples.lean) | Discrepancy disproofs (§1, §3) & joint stochastic witness | `rademacherSeqMeasure`, `witnessMSeq`, `erratum_subgaussian_unscaled_tail_counterexample`, `erratum_stale_matrix_counterexample`, `erratum_unsquared_empiricalLipschitz_counterexample`, `witness_joint_nonvacuity` |
| [`Convergence.lean`](Papers/arxiv_2305_01055/Convergence.lean) | Sec. 3 Theorem 1 & Sec. 7 Lemma 7.1, Theorem 4, Theorem 5 (Milestones 1–4) | `IsMetaISADRun.step_optimality`, `metaISAD_clusterPt_kkt_ae`, `milestone1_dual_step_sq_le`, `milestone2_all_steps_tendsto_zero`, `milestone3_augLagrangian_step_bound`, `milestone4_augLagrangian_telescope_bound`, `metaISAD_clusterPt_critical_ae`, `boundedHessianISAD_clusterPt_critical_ae`, `generalISAD_clusterPt_critical_ae`, `rectangular_compositeObj_critical_bridge`, `witness_endToEnd_convergence` |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2305_01055/ErrataCounterexamples.lean) | Discrepancy disproofs (§2–§3) for Sec. 5 Ex. 2, Sec. 6 `General APO`, and Sec. 7 Milestones 3–4 | `erratum_sq_dist_not_c2_counterexample`, `generalAPOUnguarded`, `erratum_generalAPO_stationary_counterexample`, `erratum_milestone3_and_4_counterexamples` |

## Verification

Run the scoped verification suite from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_01055'
lake exe axioms --module 'Papers.arxiv_2305_01055'
```

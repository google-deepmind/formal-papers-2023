# Optimal inexactness schedules for Tunable Oracle based Methods (`arXiv:2309.07787v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the mathematical theory of optimal inexactness schedules for
Tunable Oracle based Methods (TOM) from `arXiv:2309.07787v1`.

## Source & Attribution

- **Title**: *Optimal inexactness schedules for Tunable Oracle based Methods*
- **Author(s)**: Guillaume Van Dessel, François Glineur
- **Copyright**: Copyright © 2023 Guillaume Van Dessel, François Glineur (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07787 (`arXiv:2309.07787v1`, pinned version `arXiv:2309.07787v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv_2309_07787/` reside strictly inside `namespace Papers.arxiv_2309_07787`, contain zero `sorry`s, and depend solely on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). Upstream mathematical structures reused include sorted finite permutations (`Mathlib.Data.Fin.Tuple.Sort`), convex and differential calculus (`Mathlib.Analysis.Convex.Deriv`), the principal Lambert $W_0$ branch (`PaperLib.Analysis.SpecialFunctions.LambertW`), Fenchel conjugates (`TauCeti.Analysis.Convex.Conjugate`), standard simplices (`Mathlib.Geometry.Convex.ConvexSpace.CompactSpaceStdSimplex`), and finite-dimensional Euclidean spaces (`Mathlib.Analysis.InnerProductSpace.PiL2`).

- **Formalized mathematical scope**: All compiled definitions, standing framework assumptions (`Assumption A` and `Assumption B`), propositions, theorems, corollaries, analytical remarks, and mathematical examples across Sections 1–3 and Appendix A of `TOM.tex` (`arXiv:2309.07787v1`), together with the deterministic convergence/duality bounds, convex-hull/simplex equivalence (`\eqref{eq:synthetic_true}`), regularized quadratic outer minorant (`\eqref{eq:lower_bound_opt}`), and adaptive stepsize certificate recursion (`\eqref{eq:recursion_impact}`) appearing in Section 4.
- **Outside formal scope**: Section 4 empirical benchmarks (`Experiments 1–3`), random Gaussian/uniform scenario and noise generation, numerical FISTA/FGM solver runs, and empirical plots (`Figures 1–10`, whose `.pdf` plot assets are absent from the staged LaTeX source bundle) are experimental evaluations rather than mathematical theorems and are not formalized.
- **Verified source discrepancies**: Four literal statement or formula discrepancies in `arXiv:2309.07787v1` are documented in [Formalization Notes](#formalization-notes), each accompanied by a compiling Lean counterexample satisfying all standing assumptions of the source paper together with the repaired theorem.

## Module Map

| File | Summary of Formalized Content | Source Correspondence (`TOM.tex`, `arXiv:2309.07787v1`) |
| :--- | :--- | :--- |
| [`Papers/arxiv_2309_07787/`](Papers/arxiv_2309_07787/) | Umbrella module re-exporting all paper leaves | Full paper |
| [`Defs.lean`](Papers/arxiv_2309_07787/Defs.lean) | Dominance relations, `IsDescendingRank`, `descendingRank`, cutoff sets ($\oplus, \mathcal{T}, \ominus$), separable allocation | Sec. 1.4, Sec. 3.2.1 |
| [`MasterProblem.lean`](Papers/arxiv_2309_07787/MasterProblem.lean) | `IsMonotoneLinearBound`, `IsTunableOracleCost`, `invOracleDeriv`, `accuracyFeasibleSet`, `piecewiseAccuracySchedule` | Sec. 3.1, Sec. 3.2.1 |
| [`PowerCost.lean`](Papers/arxiv_2309_07787/PowerCost.lean) | Power/log family $h_r$ ($r \ge 0$), inverse $h_r^{-1}$, `polyLogOracleCost` & Lambert $W_0$ inverse derivative, work master problem & constant-distortion equivalence | Sec. 3.2.1–3.3.1 & App. A.4 |
| [`Consistency.lean`](Papers/arxiv_2309_07787/Consistency.lean) | Consistency of separable resource allocation, `StrictMonoOn` counterexample, cubic-linear example, master-problem monotonicity & equal-ratio equality | Sec. 3.2.1 & App. A.1 |
| [`ScheduleExistence.lean`](Papers/arxiv_2309_07787/ScheduleExistence.lean) | Compactness of `accuracyFeasibleSet`, global existence & uniqueness, boundary schedule exclusions, convex relaxation, `IsMasterKKTPoint` sufficiency | Sec. 3.2.1 & App. A.2–A.3 |
| [`GeneralSchedule.lean`](Papers/arxiv_2309_07787/GeneralSchedule.lean) | Joint rank uniqueness, active-gradient linear independence (LICQ), KKT necessity, general piecewise cutoff theorem, scaling invariance, 80-step toy example | Sec. 3.2.1 & App. A.2–A.3 |
| [`AccuracyClosedForm.lean`](Papers/arxiv_2309_07787/AccuracyClosedForm.lean) | Clamped KKT characterization, closed-form unclamped schedules ($r > 0$ and $r = 0$), $r \to 0^+$ and $r \to +\infty$ asymptotics, $O((k+1)^{-1})$ decay | Sec. 3.2.2 |
| [`AccuracyCutoff.lean`](Papers/arxiv_2309_07787/AccuracyCutoff.lean) | Closed-form cutoff schedules & multipliers for $h_r$ ($r \ge 0$), online accuracy recursion, boundary counterexample, two-sided cutoff witness | Sec. 3.3.2 & App. A.4 |
| [`WorkSchedule.lean`](Papers/arxiv_2309_07787/WorkSchedule.lean) | Work schedule existence & uniqueness, clamped KKT characterization, unclamped & cutoff work schedules, asymptotics, online work recursion & counterexample | Sec. 3.3.1–3.3.2 & App. A.4 |
| [`Applications.lean`](Papers/arxiv_2309_07787/Applications.lean) | Error-free convergence, error accumulation, saddle-point GM, iAFB Fenchel gap, iPL, robust convex hull FGM minorants, `m = 0` refinement, $\lambda = 27.5757$ check, work-to-accuracy converse | Sec. 1–4 (`\label{introductory_example}`, `\eqref{eq:lower_bound_opt}`) |
| [Formalization Notes](#formalization-notes) | Statement and formula discrepancies in `arXiv:2309.07787v1` with counterexamples and repairs | Sec. 3.2.1, Sec. 3.3.2, App. A.1 |

## Formalization Notes

This document records verified mathematical statement and formula discrepancies observed while formalizing Guillaume Van Dessel and François Glineur, *Optimal inexactness schedules for Tunable Oracle based Methods*, `arXiv:2309.07787v1` (`TOM.tex`). Each entry below satisfies all standing hypotheses of the paper as literally stated and is accompanied by a compiling Lean 4 counterexample (proved under standard Lean axioms) together with the corresponding repaired theorem.

### 1. Sign/Monotonicity Direction of Marginal Ratios in Theorem 3.1

- **Source location**: Section 3.2.1, Theorem `\label{consistency}` (`TOM.tex` line 358) and Appendix A.1, `\label{proof_theorem1}` (`TOM.tex` line 807), `arXiv:2309.07787v1`.
- **Literal source statement**: The theorem assumes that for every $k \in [N]$, the marginal ratio $\mathcal{I}_k = n_k' / d_k'$ is strictly increasing and strictly negative on $\Xi = [l, u]$.
- **Discrepancy**: In the paper's master-problem specialization ($n_k(\sigma) = a_k \sigma$ with $a_k > 0$, $d_k(\sigma) = b_k h(\sigma)$ with $b_k > 0$ and $h' < 0$ strictly increasing), the ratio $\mathcal{I}_k(\sigma) = a_k / (b_k h'(\sigma)) < 0$ has *increasing* magnitude $|\mathcal{I}_k(\sigma)|$ and therefore is **strictly decreasing** (`StrictAntiOn`), not strictly increasing (`StrictMonoOn`). In the Appendix A.1 proof (`TOM.tex` lines 805–808), establishing $\mathcal{I}_{k_1}(\sigma_{k_1}^*) / \mathcal{I}_{k_2}(\sigma_{k_2}^*) < 1$ for negative ratios requires $\mathcal{I}_{k_2}(\sigma_{k_2}^*) < \mathcal{I}_{k_2}(\sigma_{k_1}^*)$ when $\sigma_{k_1}^* < \sigma_{k_2}^*$; under literal strict increase ($\mathcal{I}_{k_2}(\sigma_{k_1}^*) < \mathcal{I}_{k_2}(\sigma_{k_2}^*) < 0$), the inequality reverses.
- **Compiling counterexample**: `Papers.arxiv_2309_07787.exists_counterexample_strictMonoOn_marginalRatio` in [`Consistency.lean`](Papers/arxiv_2309_07787/Consistency.lean), with $N = 2$, $\Xi = [3, 4]$, $D = 25$, $n_k(\sigma) = \sigma$, $d_k(\sigma) = 25 - \sigma^2$, $\mathcal{I}_k(\sigma) = -1 / (2\sigma) < 0$ (strictly increasing on $[3, 4]$), and global minimizer $\sigma^* = (3, 4)$ violating $\sigma^*_0 \ge \sigma^*_1$.
- **Repaired theorems**: `le_of_isOptimalAlloc`, `lt_of_isOptimalAlloc`, `isOptimalAlloc_consistency`, and `strictAntiOn_master_marginalRatio_Ioo` in [`Consistency.lean`](Papers/arxiv_2309_07787/Consistency.lean), using `StrictAntiOn`.

### 2. Function Label and Exponent Sign in Example 5

- **Source location**: Section 3.2.1, Example `\label{general_alloc_refined}` (`TOM.tex` lines 379–380), `arXiv:2309.07787v1`.
- **Literal source formula**: Line 379 writes $\sigma \to n_k(\sigma) = (k+1)^3 \sigma$, $\sigma \to n_k(\sigma) = -\log(\sigma)$ on $[1, 10^5]$ and states
  $$\mathcal{I}_k(\sigma) = \frac{n_k'(\sigma)}{d_k'(\sigma)} = \frac{(k+1)^3}{-\sigma^{-1}} = -(k+1)^3 \sigma^{-1}.$$
- **Discrepancy**: First, $-\log(\sigma)$ is the constraint cost $d_k(\sigma)$ rather than a second objective term $n_k(\sigma)$. Second, $(k+1)^3 / (-\sigma^{-1}) = -(k+1)^3 \sigma$, not $-(k+1)^3 \sigma^{-1}$. Notice that $-(k+1)^3 \sigma$ is strictly decreasing (`StrictAntiOn`) on $[1, 10^5]$, consistent with the repaired monotonicity condition in Item 1 (whereas $-(k+1)^3 \sigma^{-1}$ would be strictly increasing).
- **Verified Lean results**: `marginalRatio_cubicLinearObjective_negLogBudgetCost`, `marginalRatio_cubicLinearObjective_ne_inv` (proving `-(k+1)^3 * σ ≠ -(k+1)^3 * σ⁻¹` for all $\sigma \in (1, 10^5]$), `strictAntiOn_marginalRatio_cubicLinearObjective`, and `funDomGe_marginalRatio_cubicLinearObjective` in [`Consistency.lean`](Papers/arxiv_2309_07787/Consistency.lean).

### 3. Numerical Cutoff and Multiplier Fit in the 80-Iteration Toy Example

- **Source location**: Section 3.2.1, Example `\label{toy}`, equation `\eqref{eq:general_optimal_schedule_effective}` (`TOM.tex` lines 428–434), `arXiv:2309.07787v1`.
- **Literal source specification**: For $N = 80$, $a_k = k + 1$, $b_k \in \{3/420, 2/420, 8/420\}$, $h(\delta) = \log^2(\delta^{-1})$, $\bar{\delta} = 10^{-4}$, $m = 0$, $M = 2$, the example reports $N_\oplus = 10$ ($\oplus = \{0, \dots, 9\}$), $\mathcal{T} = \{10, \dots, 79\}$, and $\lambda = -\lambda^* \simeq 27.5757$, evaluating $\delta_{10}^*$ by the transient Lambert $W_0$ formula
  $$\delta_{10}^* = \frac{2 b_{10}}{(10 + 1)\lambda} \mathcal{W}_0\!\left(\frac{(10 + 1)\lambda}{2 b_{10}}\right).$$
- **Discrepancy**: At $k = 10$ ($b_{10} = 3/420$) and $\lambda = 27.5757$, the transient Lambert $W_0$ expression strictly exceeds the upper box bound $M \bar{\delta} = 2 \cdot 10^{-4}$ (evaluating to approximately $3.72 \cdot 10^{-4}$), so the pair $(N_\oplus = 10, \lambda = 27.5757)$ does not yield a feasible upper-bounded schedule at index $k = 10$.
- **Verified Lean results**: `Papers.arxiv_2309_07787.toy_lam_27_5757_exceeds_upper_bound` in [`Applications.lean`](Papers/arxiv_2309_07787/Applications.lean), alongside `exists_cutoff_toy_zero_lower` proving existence and global uniqueness of the optimal schedule on $(0, 2\cdot 10^{-4}]^{80}$ with $N_\ominus = 0$ and an existential cutoff `(Nplus, lamStar)`.

### 4. Closed Endpoints in the Online Accuracy and Work Recursions

- **Source location**: Section 3.3.2, equations `\eqref{eq:delta_optimal_simplified_contd}` and `\eqref{eq:work_optimal_simplified_contd}` (`TOM.tex` lines 562–570), `arXiv:2309.07787v1`.
- **Literal source statements**: Line 562 states the accuracy recursion for any anchor $\delta_k^* \in [m \bar{\delta}, M \bar{\delta}]$, and line 567 states the work recursion for any anchor $\omega_k^* \in [\omega_M, \omega_m]$ (written $[\omega_{\min}, \omega_{\max}]$ in the formalization).
- **Discrepancy**: When the anchor index $k$ lies on an active clamp boundary ($\delta_k^* = m \bar{\delta}$ or $M \bar{\delta}$, respectively $\omega_k^* = \omega_{\min}$ or $\omega_{\max}$), $\delta_k^*$ or $\omega_k^*$ need not equal the unclamped KKT value at $k$, so extrapolating from $\delta_k^*$ (resp. $\omega_k^*$) can violate the optimal schedule at other indices $\hat{k}$.
- **Compiling counterexamples**:
  - `Papers.arxiv_2309_07787.exists_counterexample_boundary_accuracy_recursion` in [`AccuracyCutoff.lean`](Papers/arxiv_2309_07787/AccuracyCutoff.lean): $N = 3$, $r = 1$, $\bar{\delta} = 1$, $m = 1/2$, $M = 3$, $a = (1/16, 4/9, 16)$, $b = (1, 1, 1)$, optimal schedule $\delta^* = (3, 3/2, 1/2)$, where anchoring at $k = 2$ ($\delta_2^* = 1/2 = m \bar{\delta}$) predicts $3$ at $\hat{k} = 1$ instead of $\delta_1^* = 3/2$.
  - `Papers.arxiv_2309_07787.exists_counterexample_boundary_work_recursion` in [`WorkSchedule.lean`](Papers/arxiv_2309_07787/WorkSchedule.lean): $N = 3$, $r = 1$, $\bar{\omega} = 3$, $\omega_{\min} = 1/2$, $\omega_{\max} = 2$, $a = (1/16, 1, 9/4)$, $b = (1, 1, 1)$, optimal work schedule $\omega^* = (1/2, 1, 3/2)$, where anchoring at $k = 0$ ($\omega_0^* = 1/2 = \omega_{\min}$) predicts $2$ at $\hat{k} = 1$ instead of $\omega_1^* = 1$.
- **Repaired theorems**: `optimalAccuracySchedule_online_recursion` in [`AccuracyCutoff.lean`](Papers/arxiv_2309_07787/AccuracyCutoff.lean) under $\delta_k^* \in (m \bar{\delta}, M \bar{\delta})$, and `optimalWorkSchedule_online_recursion` in [`WorkSchedule.lean`](Papers/arxiv_2309_07787/WorkSchedule.lean) under $\omega_k^* \in (\omega_{\min}, \omega_{\max})$.

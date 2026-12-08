# Decentralized Projected Riemannian Gradient Method for Smooth Optimization on Compact Submanifolds (`arXiv:2304.08241v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This folder contains a complete Lean 4 formalization of every compiled assumption, definition, proposition, lemma, algorithm, and theorem in **arXiv:2304.08241v4** (`math.OC`, compiled from `arXiv-article.tex`), built on `Mathlib`, `TauCeti`, and the paper-independent geometry leaf `PaperLib.Geometry.Euclidean.SubmanifoldReach` inside `namespace Papers.arxiv_2304_08241`.

## Source & Attribution

- **Title:** Decentralized projected Riemannian gradient method for smooth optimization on compact submanifolds
- **Authors:** Kangkang Deng, Jiang Hu
- **Source:** [arXiv:2304.08241v4](https://arxiv.org/abs/2304.08241) (`arXiv:2304.08241v4`, `math.OC`, 2023-04-17)
- **Copyright & License:** Original paper copyright © 2023 Kangkang Deng and Jiang Hu, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Warranty Disclaimer (CC BY 4.0 §5):** The adapted material is provided as-is without warranties of any kind.
- **Adaptation Note:** This directory is an AI-generated Lean 4 formalization and translation of the mathematical definitions, statements, and proofs from the source paper, including the domain and step-size repairs and compiling counterexamples documented under `## Formalization Notes`. No endorsement by the original authors is implied.

## Module Overview

- `Papers/arxiv_2304_08241/`: umbrella module re-exporting all 10 submodules in `Papers.arxiv_2304_08241`.
- `Papers/arxiv_2304_08241/Network.lean`: doubly stochastic communication network, spectral bounds in `(-1, 1]`, Kronecker and total-variation estimates, and logarithmic mixing round conversions.
- `Papers/arxiv_2304_08241/Defs.lean`: `CompactSubmanifoldContext`, nearest-point and tangent projections, induced arithmetic mean, consensus neighborhood, `SmoothDecentralizedProblem`, `IsEpsStationary`, `consensusPGSeq`, `dprgdSeq`, and `dprgtSeq` / `dprgtX` / `dprgtS` / `dprgtV`.
- `Papers/arxiv_2304_08241/Consensus.lean`: proximal-smoothness projection inequalities, neighborhood invariance, pure projected consensus linear convergence, and scalar linear-recurrence telescoping inequalities.
- `Papers/arxiv_2304_08241/SubmanifoldInequalities.lean`: quadratic retraction bounds, Riemannian quadratic upper bound and Lipschitz Riemannian gradient, projection second-order Taylor estimate, manifold-mean vs. Euclidean-mean discrepancy, consensus gradient sum bound, and consecutive mean drift.
- `Papers/arxiv_2304_08241/DPRGD.lean`: DPRGD consensus contraction, $O(\alpha_k^2)$ consensus rate, sufficient decrease, and $O(1/K)$ consensus / $O(1/\sqrt{K+1})$ stationarity convergence.
- `Papers/arxiv_2304_08241/DPRGT.lean`: gradient-tracking mean invariance, tracking error recurrence, uniform tracker bound `‖s_{i,k}‖ ≤ 4 L`, and consensus bounds.
- `Papers/arxiv_2304_08241/DPRGTMajorized.lean`: majorized one-step descent inequalities for DPRGT.
- `Papers/arxiv_2304_08241/DPRGTConvergence.lean`: DPRGT telescoping bounds and $O(1/(\alpha K))$ stationarity / $O(1/K)$ consensus convergence.
- `Papers/arxiv_2304_08241/Witnesses.lean`: non-degenerate intended-domain unit-circle instance `(sphereCtx, witnessTwoNodeNet, 6, sphereProblem, sphereInit)` and compiling source counterexamples.
- `Papers/arxiv_2304_08241/ConvergenceWitnesses.lean`: concrete instantiations of `dprgd_convergence`, `dprgd_isEpsStationary`, `dprgt_convergence`, and `dprgt_isEpsStationary` on the sphere witness.

## Correspondence Table (Compiled TeX → Lean 4)

All 22 compiled mathematical items in `arXiv-article.tex` (with empirical Section 6 experiment plots `fig:num-*` omitted as non-mathematical figures) are formalized as follows:

| Compiled TeX Item | Location | Lean 4 Declaration(s) |
| :--- | :--- | :--- |
| Proposition | L379–383 | `CompactSubmanifoldContext.projRetraction_quad_bound`, `CompactSubmanifoldContext.smoothAmbientRetraction_quad_bound` |
| Definition | L394–397 | `SmoothDecentralizedProblem.IsEpsStationary`, `isEpsStationary_iff_projMean` |
| Assumption 1 | L407–409 | `DoublyStochasticNetwork`, `secondLargestSV`, `spectrum_weights_subset_Ioc` |
| Lemma | L439–445 | `stay_neighborhood_of_bound`, `stay_neighborhood` |
| Theorem | L475–481 | `consensusPGSeq_linear_convergence_of_bound`, `consensusPGSeq_dist_le_pow`, `consensusPGSeq_tendsto_zero`, `consensusPGSeq_linear_convergence` |
| Assumption 2 | L509–515 | `SmoothDecentralizedProblem`, `egrad_quad_upper` |
| Lemma | L523–537 | `riemannian_quad_upper`, `riemannian_obj_quad_upper`, `norm_riemGrad_sub_le`, `norm_avgRiemGrad_sub_le`, `norm_gradVec_sub_le` |
| Lemma | L567–585 | `CompactSubmanifoldContext.norm_proj_taylor_le` |
| Lemma | L631–637 | `CompactSubmanifoldContext.norm_projMean_sub_eucMean_le`, `norm_projMean_sub_eucMean_le_of_mem_neighborhood` |
| Algorithm 1 | L680–690 | `SmoothDecentralizedProblem.dprgdAlpha`, `dprgdSeq` |
| Algorithm 2 | L703–719 | `dprgtSeq`, `dprgtX`, `dprgtS`, `dprgtV` |
| Theorem | L739–746 | `dprgd_convergence_of_bound`, `dprgd_convergence`, `dprgd_isEpsStationary_of_bound`, `dprgd_isEpsStationary` |
| Theorem | L751–765 | `dprgt_convergence_of_bound`, `dprgt_convergence`, `dprgt_isEpsStationary_of_bound`, `dprgt_isEpsStationary` |
| Lemma | L773–777 | `CompactSubmanifoldContext.norm_sum_consensusRiemGrad_le` |
| Lemma | L792–799 | `CompactSubmanifoldContext.norm_projMean_generalPGStep_sub_le_of_tube`, `norm_projMean_generalPGStep_sub_le` |
| Lemma | L830–838 | `dprgdSeq_stay_and_consensus_of_bound`, `dprgdSeq_stay_and_consensus_of_log` |
| Lemma | L861–867 | `dprgd_consensus_rate`, `dprgd_consensus_rate_of_ge`, `dprgd_consensus_rate_minAlpha`, `dprgd_consensus_rate_of_log` |
| Lemma | L886–903 | `dprgdG1`, `dprgdG2`, `dprgd_descent_of_consensus` |
| Lemma | L1024–1030 | `dprgt_grad_diff_le`, `dprgt_tracker_consensus_rec` |
| Lemma | L1058–1063 | `dprgt_stay_and_tracker_bound_of_bound`, `dprgt_stay_and_tracker_bound` |
| Lemma | L1087–1099 | `dprgt_consensus_rec`, `dprgt_consensus_decay`, `dprgt_consensus_const_of_consensus`, `dprgt_consensus_exists_const` |
| Lemma | L1119–1135 | `dprgtC1`, `dprgtC2`, `dprgtC3`, `dprgt_majorized_of_consensus_bound`, `dprgt_direct_descent` |

The reusable smooth-submanifold Federer-reach and projection regularity theory (`PaperLib.Geometry.Euclidean.SubmanifoldReach`) is placed in `PaperLib/` in paper-independent form.

## Formalization Notes

Every discrepancy observed in `arXiv-article.tex` (`arXiv:2304.08241v4`) is minor and repairable, with explicit real-carrier counterexamples and repaired downstream proofs provided:

1. **Convex-hull vs. reach-tube domain in `\label{lemma:quadratic}` (L636) and `\label{lem:grad-consensus}` (L774):**
   The source defines `M₂ = max_{x ∈ conv(M)} ‖D² P_M(x)‖_{op}` and `L₂ = 2 max_{x ∈ conv(M)} ‖D² P_{T_x M}‖_{op}`. On the unit circle `S¹ ⊆ ℝ²`, the center `0` lies in `conv(S¹)`, yet `P_{S¹}` is discontinuous and nondifferentiable at `0` (`Papers.arxiv_2304_08241.sphere_nearestPointProj_zero_mem_convexHull` in `Witnesses.lean`). We repair these constants using `ctx.secondDerivBound` on the closed `γ`-reach tube `{z | infDist z M ≤ γ}` and `ctx.tangentLipConst = 2 * ctx.projLipConst` on `M`, and note the index typo `x_{i,k}` for `x_{j,k}` in `\label{lem:diff-avg-x}` (L793).
2. **Step-size constant dependence in `\label{lem:consensus}` (L861–867) and `\label{them:dpg}` (L886–987):**
   In `\label{lem:consensus}` (L866), the bound `n⁻¹ ‖\bar{x}_k - x_k‖² ≤ C L² α_k²` cannot hold with an `(L, n)`-independent constant `C` at `k = 0` when `0 < L < γ / 24` and `x₀` is non-consensual (`Papers.arxiv_2304_08241.lem_consensus_uniform_C_counterexample` in `Witnesses.lean`), and `0 < L` and `2 * σ₂^t < 1` (`t > log_{σ₂}(1/2)`) are needed. We prove an `(L, n)`-independent constant `C` whenever `γ / (24 L) ≤ 1` or `x₀` is consensual (`dprgd_consensus_rate_of_ge`), and `∃ C ≥ 32` for all `0 < L` (`dprgd_consensus_rate`), handling both `dprgdAlpha` and `min(γ/(24L), 1/√(k+1))`. In `\label{them:dpg}` (L979), `α_k ≤ 1 / (4 L)` can fail at small `k` if `1 / (4 L) < γ / (24 L)`; our proof absorbs the excess cleanly whenever `16 ≤ C`.
3. **Uniform constant `D` in `\label{lemma:dpgta:consensus}` (L1087–1115) and `\label{lemma:dgta:majorized}` (L1119–1232):**
   In `\label{lemma:dpgta:consensus}` (L1095–1115), an `(L, n, α)`-independent constant `D` fails at `k = 0` for non-consensual `x₀ ∈ N` (`Papers.arxiv_2304_08241.lemma_dpgta_consensus_uniform_D_counterexample` in `Witnesses.lean`). We prove the closed-form decaying bound `dprgt_consensus_decay` for arbitrary `x₀ ∈ N`, the uniform `D₀ = 128 / (1 - 2 σ₂^t)²` bound `dprgt_consensus_const_of_consensus` for consensual `x₀`, and the per-`α` existential bound `dprgt_consensus_exists_const`. In `\label{lemma:dgta:majorized}`, `dprgt_majorized_of_consensus_bound` proves the paper's exact `dprgtC1`, `dprgtC2`, `dprgtC3` under a uniform consensus bound (including heterogeneous `f_i` and `L < 1`), while `dprgt_direct_descent` isolates the geometrically decaying initial consensus transient so that `thm:dprgt` holds unconditionally for every `x₀ ∈ N` with `D₀` inside the step-size threshold.
4. **Step-size condition in `\label{thm:dprgt}` (L756):**
   `\label{thm:dprgt}` writes `α < γ / (32 L)`, whereas `\label{lemma:neibohood}` (L1059) requires `α < γ / (96 L)` (and `\label{lemma:dgta:majorized}` L1120 uses `γ / (192 L)`). We include the explicit neighborhood bound `hα_nbhd : α < ctx.γ / (96 * prob.L)` alongside the paper's `hα_step` condition. For `prob.L = 0`, `dprgd_convergence_of_bound` and `dprgd_isEpsStationary_of_bound` handle `prob.L = 0` unconditionally via `dprgd_L_zero_bounds`, while `dprgt_convergence` / `dprgt_isEpsStationary` assume `0 < prob.L` because `γ / (96 L)` and `1 / (24 L)` require nonzero `L`.

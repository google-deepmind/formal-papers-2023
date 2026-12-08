# Accelerating Value Iteration with Anchoring (`arXiv:2305.16569v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jongmin Lee and Ernest K. Ryu, *Accelerating Value Iteration with
Anchoring*, `arXiv:2305.16569v2` (NeurIPS 2023), verified without `sorry` under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Accelerating Value Iteration with Anchoring*
- **Author(s)**: Jongmin Lee, Ernest K. Ryu
- **Copyright**: Copyright © 2023 Jongmin Lee, Ernest K. Ryu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16569 (`arXiv:2305.16569v2`); Neural Information Processing System 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification Status

- **Compiled source**: `AnchoredVI.tex` (`arXiv:2305.16569v2`,
  lines `1–2001`; `Appendix.tex` and `defs.tex` in the tarball are uncompiled orphans and are not
  part of the compiled paper). The manuscript contains no figures.
- **Formalization scope**: All 32 compiled facts, lemmas, and theorems—together with the
  accompanying definitions, Taylor $O(\epsilon^2)$ expansions, rate comparisons, distance-to-solution
  bounds, factor-$4$ optimality comparisons, nonnegative-reward initialization remark, non-degeneracy
  witnesses `‖U₀ - Ustar‖ = 1` (`‖Q₀ - Qstar‖ = 1`) and standard VI/`Anc-VI` span-condition
  witnesses for Theorem 5, and Bellman consistency extensions for approximate and Gauss--Seidel
  Anchored Value Iteration—are formalized in `Papers.arxiv_2305_16569` under standard Lean
  axioms.
- **Source notes and repairs**: Two literal discrepancies in `AnchoredVI.tex` are disproved on
  genuine MDP/scalar carriers and repaired cleanly to complete all downstream results; see
  [Formalization Notes](#formalization-notes). Minor inline display typos that do not affect
  any theorem statement (the omitted $\gamma$ in `U^0 - P^\pi U^0` at `AnchoredVI.tex:1484`,
  `\beta^k` for `\beta_k` at `AnchoredVI.tex:1696, 1730`, and `U^\star, \mathcal{P}^1` for
  `\hat{U}^\star, \hat{\mathcal{P}}^1` at `AnchoredVI.tex:1741–1742`) are corrected directly in
  the corresponding formal statements.

## Module Map

| File | Content |
| :--- | :--- |
| [`Papers/arxiv_2305_16569/`](Papers/arxiv_2305_16569/) | Root entrypoint re-exporting all eight modules |
| [`Defs.lean`](Papers/arxiv_2305_16569/Defs.lean) | Anchor sequence $\beta_k$, products, rate/error coefficients, Taylor expansions, rate comparisons, `ancVI`/`apxAncVI`/`apxVI`, distance bound, `revCompLM` |
| [`BellmanConsistency.lean`](Papers/arxiv_2305_16569/BellmanConsistency.lean) | Monotonicity/nonexpansiveness, monotone chains, `lem::Anc-VIE-{1,2-1,2-2}`, `thm::Anc-VIE` ($V$ and $Q$) |
| [`BellmanOptimalityBounds.lean`](Papers/arxiv_2305_16569/BellmanOptimalityBounds.lean) | `lem::anti-fixed-point`, `lem::Anc-VIC-1-1-H1`, literal disproof & sharp repair of `lem::Anc-VIC-1-1-H2`, finite-action greedy witnesses |
| [`BellmanOptimality.lean`](Papers/arxiv_2305_16569/BellmanOptimality.lean) | Nonlinear sandwich induction (`lem::Anc-VIC-{1-1,1-2,2-1,2-2}`), monotone chains, `thm::Anc-VIC`, distance bounds ($V$ and $Q$) |
| [`UndiscountedConvergence.lean`](Papers/arxiv_2305_16569/UndiscountedConvergence.lean) | `lem::boundedness_Anc-VI`, monotone supremum interchange, `thm::nonexp_infinite`, `thm::nonexp_finite`, finite `PMF`-MDP bridges |
| [`ComplexityLowerBound.lean`](Papers/arxiv_2305_16569/ComplexityLowerBound.lean) | Worst-case MDP, span-support lemma (with VI/`Anc-VI` span witnesses), `thm::complexity_contractive` ($0 < \gamma \le 1$, $V$/$Q$, witnessing `‖U₀ - Ustar‖ = 1`), factor-$4$ optimality |
| [`ApproximateVI.lean`](Papers/arxiv_2305_16569/ApproximateVI.lean) | Classical Approximate VI (`fact_apxVI`), `lem::Apx-Anc-VI`, `lem::Apx-Anc-VI-2`, `thm::Apx-Anc-VI`, Bellman consistency analog |
| [`GaussSeidelVI.lean`](Papers/arxiv_2305_16569/GaussSeidelVI.lean) | Gauss--Seidel contraction (`lem::GS`), `lem::GS-Anc-VIC-{H1,H2}`, `lem::GS-Anc-VIC`, `lem::Inital_cond_2`, `thm::GS-Anc-VI`, consistency analog |

Shared canonical carriers imported from `PaperLib`:
- `PaperLib.MeasureTheory.Function.BoundedBorelKernel` (`BoundedBorelMap`, Markov kernel
  continuous linear operators, monotone convergence and supremum interchange)
- `PaperLib.Probability.Decision.MarkovDecisionProcess.Measurable` (`MeasurableMDP`, $V$- and
  $Q$-space Bellman consistency, optimality, and anti-optimality operators, plus `ofFinite` bridge)
- `PaperLib.Probability.Decision.MarkovDecisionProcess.{Basic,ActionValue,GaussSeidel}`
  (finite `PMF`-based MDP operators and Gauss--Seidel coordinate sweeps)

## Paper-to-Lean Correspondence

| Paper Reference (`AnchoredVI.tex`) | Lean Declarations (`Papers.arxiv_2305_16569`) |
| :--- | :--- |
| Eq. `(eq:anc-vi)` (`L249–252`) | `ancBeta`, `ancVI` |
| `thm::Anc-VIE` (`L270–289`, `L848–858`, `L929–947`) | `thm_Anc_VIE_rate1_{V,Q}`, `thm_Anc_VIE_rate1_taylor*`, `thm_Anc_VIE_rate2_{V,Q}`, `thm_Anc_VIE_rate2_taylor*` |
| VI comparison (`L291–298`) | `rateCoeff₁_zero_eq_vi`, `not_rateCoeff₁_lt_vi_at_zero`, `rateCoeff₁_le_vi`, `rateCoeff₁_lt_vi`, `rateCoeff₂_lt_vi`, `thm_Anc_VIE_lt_vi_{V,Q}` |
| `thm::Anc-VIC` (`L348–370`, `L1212–1232`, `L1374–1385`) | `thm_Anc_VIC_rate1_{V,Q}`, `thm_Anc_VIC_rate2_{up,down}_{V,Q}` |
| Distance-to-solution bound (`L427–431`) | `distCoeff`, `norm_ancVI_sub_fixedPoint_le`, `rateCoeff₁_div_one_sub_eq`, `thm_Anc_VIE_dist_le_{V,Q}`, `thm_Anc_VIC_dist_le_{V,Q}` |
| `thm::nonexp_finite` (`L464–476`, `L1401–1416`) | `thm_nonexp_finite_{policyV,policyQ,optV,optQ}`, `thm_nonexp_finite_pmf_*` |
| Nonnegative-reward remark (`L496`) | `nonneg_reward_init_le_*`, `nonneg_reward_init_le_finite_*` |
| `thm::nonexp_infinite` (`L507–517`, `L1419–1451`) | `thm_nonexp_infinite_{policyV,policyQ,optV,optQ}` |
| `thm::complexity_contractive` (`L551–580`, `L1455–1502`) | `complexity_lower_bound`, `complexity_lower_bound_undiscounted`, `complexity_lower_bound_q` |
| Factor-$4$ optimality (`L584–589`) | `lowerBoundCoeff`, `lowerBoundCoeff_le_rateCoeff₂`, `rateCoeff₂_le_four_mul_lowerBound`, `complexity_lower_bound_rateCoeff₂_optimality` |
| Eq. `(eq:Apx-Anc-VI)`, `(eq:Apx-VI)` (`L627–644`) | `apxAncVI`, `apxVI`, `apxErrCoeff` |
| Classical Approx. VI Fact (`L651–660`) | `fact_apxVI_dist_le`, `fact_apxVI_abstract`, `fact_apxVI_{V,Q}` |
| `thm::Apx-Anc-VI` (`L661–678`, `L1657–1782`) & consistency (`L681`) | `thm_Apx_Anc_VI_{rate1,rate2}_{V,Q}`, `thm_Apx_Anc_VIE_{rate1,rate2}_{V,Q}` |
| `Fact lem::GS` (`L699–701`, `L1793–1795`) | `fact_GS_{opt,antiOpt}_{V,Q}`, `fact_GS_{opt,antiOpt}_V_fin` |
| `thm::GS-Anc-VI` (`L710–727`, `L1935–1981`) & consistency (`L730`) | `thm_GS_Anc_VI_{rate1,rate2_up,rate2_down}_{V,Q}`, `thm_GS_Anc_VI_*_fin`, `thm_GS_Anc_VIE_*` |
| `lem::monotonicity` (`L769–771`) | `bellman_monotonicity_{V,Q}`, `optBellman_monotonicity_{V,Q}` |
| `lem::nonexp_prob_kernel` (`L772–789`) | `policyVTransition_nonexp_mono`, `policyQTransition_nonexp_mono` |
| `lem::anti-fixed-point` (`L790–796`) | `antiOptVValue_le_optVValue`, `antiOptQValue_le_optQValue` |
| `lem::Anc-VIE-{1,2-1,2-2}` (`L800–833`, `L892–925`) | `ancVIE_identity_abstract`, `lem_Anc_VIE_1_{V,Q}`, `lem_Anc_VIE_2_1_{V,Q}`, `lem_Anc_VIE_2_2_{V,Q}` |
| `lem::Inital_cond` (`L862–889`) | `ancVI_monotone_chain_{up,down}`, `bellmanConsistency_{V,Q}_init_{le,ge}`, `optBellman_{V,Q}_init_{le,ge}` |
| `lem::Anc-VIC-1-1-H1`, `H2` (`L997–1123`) | `lem_Anc_VIC_1_1_H1_{V,Q}`, `lem_Anc_VIC_1_1_H2_{V,Q}`, `refutation_lem_Anc_VIC_1_1_H2_swapped_alpha`, `exists_policyTransition_*` |
| `lem::Anc-VIC-{1-1,1-2,2-1,2-2}` (`L1125–1371`) | `lem_Anc_VIC_1_1_{V,Q}`, `lem_Anc_VIC_1_2_{V,Q}`, `lem_Anc_VIC_2_1_{V,Q}`, `lem_Anc_VIC_2_2_{V,Q}` |
| `lem::boundedness_Anc-VI` (`L1389–1398`) & sup lemma (`L1432–1437`) | `lem_boundedness_Anc_VI`, `tendsto_iSup_of_monotone_bdd`, `tendsto_iSup_bb_of_monotone` |
| Span condition & support lemma (`L595`, `L1461–1467`) | `SatisfiesSpanCondition`, `iterate_satisfiesSpanCondition`, `ancVI_satisfiesSpanCondition`, `span_support_lemma` |
| `lem::Apx-Anc-VI`, `lem::Apx-Anc-VI-2` (`L1575–1765`) | `lem_Apx_Anc_VI_{V,Q}`, `lem_Apx_Anc_VI_2_{V,Q}`, `lem_Apx_Anc_VIE_{V,Q}` |
| `lem::GS-Anc-VIC-{H1,H2}`, `lem::GS-Anc-VIC`, `lem::Inital_cond_2` (`L1799–1962`) | `lem_GS_Anc_VIC_H1_{V,Q}`, `lem_GS_Anc_VIC_H2_{V,Q}`, `lem_GS_Anc_VIC_{V,Q}`, `lem_Inital_cond_2_{V,Q}` |

## Formalization Notes

This document records mathematical discrepancies found in the compiled source manuscript
`AnchoredVI.tex` (`arXiv:2305.16569v2`, *Accelerating Value
Iteration with Anchoring* by Jongmin Lee and Ernest K. Ryu) where the compiled claim is literally
false under all stated hypotheses, together with verified standard-Lean-axioms counterexamples
and repairs in `Papers.arxiv_2305_16569`.

### 1. Swapped convex weights in Lemma `lem::Anc-VIC-1-1-H2` (repaired)

- **Source location**: `AnchoredVI.tex:1002–1006` (and lines
  `1098, 1111` in the $Q$-space proof), `arXiv:2305.16569v2`.
- **Literal source statement**: For $0 < \gamma < 1$ and $0 \le \alpha \le 1$, assuming
  $\bar{U} \le U - (1 - \alpha)\tilde{U} - \alpha \hat{U}^\star$, the lemma asserts the existence
  of a nonexpansive linear operator $\hat{\mathcal{P}}_H$ such that
  $$\gamma \hat{\mathcal{P}}_H(\bar{U}) \le T^\star U - \alpha T^\star \tilde{U} - (1 - \alpha)\hat{T}^\star \hat{U}^\star.$$
- **Discrepancy**: The weights $\alpha$ and $1 - \alpha$ on $T^\star \tilde{U}$ and
  $\hat{T}^\star \hat{U}^\star$ are swapped relative to the hypothesis.
- **Verified counterexample (`Papers.arxiv_2305_16569.refutation_lem_Anc_VIC_1_1_H2_swapped_alpha`)**:
  In `Papers/arxiv_2305_16569/BellmanOptimalityBounds.lean`, on the non-degenerate two-state,
  two-action `Bool` MDP with deterministic transition $(s, a) \mapsto a$, non-constant rewards
  $r(\mathrm{true}, \mathrm{true}) = 2$, $r(\mathrm{true}, \mathrm{false}) = 0$,
  $r(\mathrm{false}, \mathrm{true}) = 4$, $r(\mathrm{false}, \mathrm{false}) = 1$, discount
  factor $\gamma = 1/2$, weight $\alpha = 1/4$ (where $\hat{V}^\star(\mathrm{false}) = 2$,
  $\hat{V}^\star(\mathrm{true}) = 1$, $V^\star(\mathrm{false}) = 6$,
  $V^\star(\mathrm{true}) = 4$), $\tilde{U} \equiv -40$, $\bar{U}(\mathrm{false}) = 2$,
  $\bar{U}(\mathrm{true}) = 1$, and $U = (1 - \alpha)\tilde{U} + \alpha \hat{V}^\star + \bar{U}$,
  the hypothesis holds everywhere while at $\mathrm{true}$ the swapped right-hand side evaluates
  to $-69/8$ whereas any linear operator $\hat{\mathcal{P}}_H$ with $\|\hat{\mathcal{P}}_H\| \le 1$
  satisfies $(\gamma \hat{\mathcal{P}}_H \bar{U})(\mathrm{true}) \ge -1$.
- **Sharp repair (`Papers.arxiv_2305_16569.lem_Anc_VIC_1_1_H2_V`, `lem_Anc_VIC_1_1_H2_Q`)**:
  Restoring the intended weights $(1 - \alpha) T^\star \tilde{U}$ and
  $\alpha \hat{T}^\star \hat{U}^\star$ (matching the rest of the paper's proof at
  `AnchoredVI.tex:1066, 1087, 1115`) makes the lemma hold for all $0 \le \gamma \le 1$ and arbitrary
  $W, \hat{W}$ with $W \ge \hat{W}$ (`BellmanOptimalityBounds.lean`), and completes all downstream
  theorems (`lem::Anc-VIC-1-2`, `lem::Anc-VIC-2-2`, `thm::Anc-VIC`, `thm::Apx-Anc-VI`).

### 2. Strict inequality at $k = 0$ in the comparison with standard Value Iteration (repaired)

- **Source location**: `AnchoredVI.tex:291–295`, `arXiv:2305.16569v2`.
- **Literal source statement**: Immediately after Theorem `thm::Anc-VIE` (stated for
  $k = 0, 1, \dots$), the manuscript asserts that if $\gamma \ge 1/2$, both rates of Theorem 1
  are strictly faster than the standard Value Iteration bound $\gamma^k(1+\gamma)$, writing
  $$\gamma^k \frac{(1-\gamma^2)(1+2\gamma-\gamma^{k+1})}{1-\gamma^{2k+2}} < \gamma^k(1+\gamma).$$
- **Discrepancy**: At $k = 0$, the left-hand side simplifies to
  $\frac{(1-\gamma^2)(1+\gamma)}{1-\gamma^2} = 1+\gamma = \gamma^0(1+\gamma)$, so equality holds
  rather than strict inequality.
- **Verified counterexample (`Papers.arxiv_2305_16569.not_rateCoeff₁_lt_vi_at_zero`)**:
  In `Papers/arxiv_2305_16569/Defs.lean`, `rateCoeff₁ (1 / 2) 0 = (1 / 2)^0 * (1 + 1 / 2)`, so
  strict `<` fails at $k = 0, \gamma = 1/2$ (`rateCoeff₁_zero_eq_vi`).
- **Sharp repair (`Papers.arxiv_2305_16569.rateCoeff₁_le_vi`, `rateCoeff₁_lt_vi`, `thm_Anc_VIE_lt_vi_V`, `thm_Anc_VIE_lt_vi_Q`)**:
  Non-strict inequality $\mathrm{rateCoeff}_1(\gamma, k) \le \gamma^k(1+\gamma)$ holds for all
  $k \ge 0$ when $1/2 \le \gamma < 1$, and strict inequality holds for all $k \ge 1$.

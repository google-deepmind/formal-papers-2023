# On the Implicit Bias of Adam (`arXiv:2309.00079v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Three minor, repairable discrepancies in `arXiv:2309.00079v4` (`main.tex`: Assumptions B.2 and
D.2, Lemma F.3, and Lemma G.4) are formally witnessed under standard Lean axioms in
`Papers/arxiv-2309-00079/Errata.lean` and repaired with full downstream proofs; see
[Formalization Notes](#formalization-notes) for details.

This file records three minor, repairable discrepancies found in the compiled source of
*On the Implicit Bias of Adam* (`arXiv:2309.00079v4`, Matias D. Cattaneo, Jason M. Klusowski,
and Boris Shigida, 2024). Each item is witnessed by a public counterexample theorem proved under
standard Lean axioms in `Papers/arxiv-2309-00079/Errata.lean`, and every downstream theorem in
the formalization is proved using the sharp amended statement.

### 1. Discrete-grid denominator lower bound in Assumptions B.2 and D.2 (`main.tex`)

- **Location**: `main.tex`, Appendix B Assumption B.2(2) (`ass:bounds`, RMSProp with
  $\varepsilon$ outside) and Appendix D Assumption D.2(2) (`ass:adam-bounds`, Adam with
  $\varepsilon$ outside), applied continuously on $[t_m, t_{m+1}]$ in Appendix F
  (`sec:technical-bounding-lemmas`), `arXiv:2309.00079v4`.
- **Note**: Condition (2) of Assumptions B.2 and D.2 states the denominator lower
  bound $R_j^{(n)}(\tilde{\theta}(t_n)) \ge R$ only at the discrete grid points $t_n = n h$
  (alongside discrete-grid squared-gradient lower bounds). However, the Appendix F calculus
  proofs differentiate $(R_j^{(l)}(\tilde{\theta}(t)))^{-1}$ and apply $R_j^{(l)}(\tilde{\theta}(t)) \ge R$
  at all interior times $t \in [t_m, t_{m+1}]$ along the trajectory.
- **Counterexample**: `Papers.arxiv_2309_00079.erratum_discrete_grid_r_lower_insufficient`
  constructs a smooth 1D mini-batch loss $E_0(\theta) = \sin(\theta_0)$, $E_k(\theta) = -100\theta_0$
  ($k \ge 1$) and a genuine piecewise modified ODE trajectory $\tilde{\theta}$ on $[0, 1]$
  ($T = h = 1/2$, $N = 1$, $\rho = 1/2$, $\varepsilon = 10$, $R = 1/20$) satisfying all literal
  discrete-grid lower bounds at $n \in \{0, 1\}$ (for $R_j^{(n)}(\tilde{\theta}(t_n))$,
  trajectory squared gradients, and discrete RMSProp iterates), yet attaining
  $R_0^{(0)}(\tilde{\theta}(t^*)) = 0$ at an interior point $t^* \in [1/2, 1]$ so that
  $t \mapsto (R_0^{(0)}(\tilde{\theta}(t)))^{-1}$ is not continuous on $[1/2, 1]$.
- **Formalization**: `RMSPropOutsideAssumptions.r_lower` and `AdamOutsideAssumptions.r_lower` in
  `UnifiedEngine.lean` require $R_j^{(l)}(\tilde{\theta}(t)) \ge R$ for all
  $l \le \lfloor T/h \rfloor$ and all $t \in [0, (\lfloor T/h \rfloor + 1) h]$ along the
  finite-horizon trajectory $\tilde{\theta}$, matching how the assumption is used in Appendix F
  and preserving all local and global error theorems.

### 2. Missing $R^2$ factor in the second denominator of $C_{16}$ (`main.tex`)

- **Location**: `main.tex`, Appendix F, Lemma F.3 (`lem:first-derivatives`, definition of
  $C_{16}$ and derivative bound), `arXiv:2309.00079v4`.
- **Note**: Differentiating $(R_j^{(n)}(\tilde{\theta}(t)) + \varepsilon)^{-2} (R_j^{(n)}(\tilde{\theta}(t)))^{-1}$
  yields
  $$-\frac{2 (R_j^{(n)})'}{(R_j^{(n)} + \varepsilon)^3 R_j^{(n)}} - \frac{(R_j^{(n)})'}{(R_j^{(n)} + \varepsilon)^2 (R_j^{(n)})^2}.$$
  In Lemma F.3, the second denominator of $C_{16}$ is printed as $(R + \varepsilon)^4$ instead
  of $R^2 (R + \varepsilon)^2$, which underestimates the second term whenever $R < R + \varepsilon$.
- **Counterexample**: `Papers.arxiv_2309_00079.erratum_constC16_bound_false` constructs the
  smooth 1D full-batch loss $E(\theta) = 2\theta_0 + \frac{1}{2}\sin(\theta_0)$ with
  $\rho = 1/2$, $\varepsilon = 100$, $T = 1$, $h = 1/1000$, $R = 1$, and a genuine piecewise
  modified ODE solution satisfying all hypotheses of `RMSPropOutsideAssumptions`, where the
  actual derivative magnitude at $t = 0$ strictly exceeds `paperConstC16` (the literal formula in
  Lemma F.3).
- **Formalization**: `Papers.arxiv_2309_00079.constC16` in `UnifiedEngine.lean` replaces the second
  denominator $(R + \varepsilon)^4$ with $R^2 (R + \varepsilon)^2$, restoring Lemma F.3 and
  all downstream Appendix F/G and local/global error bounds.

### 3. Dropped $K^2 h^2$ term and unstated $h < 1$ step in Lemma G.4 (`main.tex`)

- **Location**: `main.tex`, Appendix G, Lemma G.4 (`cor:grad-e-squared-to-the-nth-point`),
  `arXiv:2309.00079v4`.
- **Note**: In expanding $a^2 - b^2 - 2 b K h = 2 b (a - b - K h) + ((a - b - K h) + K h)^2$,
  the display in Lemma G.4 drops the $+ K^2 h^2$ term from the square, asserting
  $|a^2 - b^2 - 2 b K h| \le 2|b||a - b - K h| + 2|K| h |a - b - K h| + (a - b - K h)^2$.
  Additionally, the subsequent assembly in the proof uses $h^2 < h$ without stating $h < 1$
  as an assumption.
- **Counterexample**: `Papers.arxiv_2309_00079.erratum_sq_diff_ineq_false` refutes the printed
  inequality in Lemma G.4 with $a = 1$, $b = 0$, $K = 1$, $h = 1$ (giving $1 \le 0$).
- **Formalization**: `LocalError.lean` proves `gen_grad_e_squared_second_order` and
  `lem_grad_e_squared_second_order` via the exact algebraic identity
  $a^2 - b^2 - 2 b K h = 2 b (a - b - K h) + (a - b)^2$, bounding $(a - b)^2$ directly by the
  first-order gradient-difference bound (`constFirstOrderDiff`) with $h$-dependent polynomial
  factors bounded uniformly by $T$ via `constSecondOrderDiff`. This preserves the $O(h^2)$ rate
  in Lemma G.4 and all downstream $O(h^3)$ local and $O(h^2)$ global error theorems for every
  $h \in (0, T]$ without requiring $h < 1$.

## Source & Attribution

- **Title**: *On the Implicit Bias of Adam*
- **Author(s)**: Matias D. Cattaneo, Jason M. Klusowski, Boris Shigida
- **Copyright**: Copyright © 2023 Matias D. Cattaneo, Jason M. Klusowski, Boris Shigida (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00079 (`arXiv:2309.00079v4`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a Lean 4 formalization of the mathematical definitions, lemmas, propositions, examples, and theorems of *On the Implicit Bias of Adam* (`arXiv:2309.00079v4`) by Matias D. Cattaneo, Jason M. Klusowski, and Boris Shigida, built in `namespace Papers.arxiv_2309_00079` on top of canonical `Mathlib` and `PaperLib` carriers (`EuclideanSpace ℝ (Fin p)`, `Optimization.adamRollout`, `Optimization.heavyBallIter`, and `IsPicardLindelof.of_time_independent`).

- **Axioms**: Every theorem is proved under standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no conjecture axioms.
- **Mathematical coverage**: Formalizes all theoretical results in `main.tex` (main text and Appendices A–G):
  - Core parameter space, iterated coordinate partial derivatives, Taylor remainder bounds, fourth-order smoothness assumptions, perturbed one-norm, and Remark 1.2 (`main.tex`).
  - Discrete updates, modified ODE vector fields, and piecewise ODE solutions for RMSProp ($\varepsilon$ outside/inside) and Adam ($\varepsilon$ outside/inside), together with exact trajectory equivalences to `Optimization.adamRollout` and `Optimization.heavyBallIter`.
  - Full-batch simplifications, asymptotic $n \to \infty$ implicit-bias ODEs, small-$\varepsilon$ and large-$\varepsilon$ regimes, Heavy-ball momentum and gradient-descent reductions (Example 2.1), qualitative analysis of the 1D penalization potential (Figure 1 / Table 1), and the 2D bilinear benchmark model (Section 4).
  - Appendix F first-, second-, and third-order trajectory calculus bounds ($C_5$–$C_{24}$, $D_1$–$D_3$, Lemmas F.1–F.6) and Appendix G trajectory gradient-difference and inverse-root perturbation lemmas (Lemmas G.1–G.5).
  - All four $O(h^3)$ local truncation error theorems (Theorems B.3, C.3, D.3, E.3), all four $O(h^2)$ global error theorems (Theorems B.4, C.4, D.4, E.4), and the main mini-batch Adam backward error analysis theorem (Theorem 3.1).
  - General piecewise modified ODE existence via Picard–Lindelöf (`exists_isAdamInsideODESolution`, `exists_isRMSPropInsideODESolution`, `exists_isAdamOutsideODESolution`, `exists_isRMSPropOutsideODESolution`, plus finite-horizon ball existence `exists_isRMSPropOutsideODESolutionOn_ball` / `exists_isAdamOutsideODESolutionOn_ball`) and concrete non-degenerate mini-batch joint non-vacuity witnesses.
  - Public standard-Lean-axioms counterexample theorems in `Errata.lean` witnessing three minor repairable discrepancies in `arXiv:2309.00079v4` (detailed in `## Formalization Notes`), together with adjusted formulations and complete proofs of all downstream results.
- **Empirical content**: Numerical experiments (ResNet-50/101 training on CIFAR-10/100 in Section 5 and Appendix H, and trajectory plots in Figures 2–5) and speculative discussion remarks (Section 6) are empirical or informal commentary and are not formalized as theorems.

## Module Map

| File | Role |
|:--- |:--- |
| `Papers/arxiv_2309_00079/` | Umbrella module re-exporting all submodules. |
| `Papers/arxiv-2309-00079/Defs.lean` | `ParamSpace p`, `partial1`–`partial4`, chain rules, Taylor remainder bounds (`taylor2_right_bound`, `taylor2_left_bound`, `taylor3_right_bound`), `HasBoundedFourDerivatives`, `HasUniformSmoothnessBound`, `oneNorm`, `perturbedOneNorm`, and `remark_inv_sqrt_deriv_bound` (Remark 1.2). |
| `Papers/arxiv-2309-00079/ExpAvg.lean` | `rawExpAvg`, `expAvg`, geometric moment bounds (orders 0–4), lag bounds, and exponential growth bounds. |
| `Papers/arxiv-2309-00079/Algorithms.lean` | Discrete iterations, auxiliary functions ($R, M, L, \bar{L}, P, \bar{P}$), modified ODE vector fields, piecewise ODE predicates (`Is*ODESolution`, `Is*OutsideODESolutionOn`), and bridge `adamOutsideState_eq_adamRollout`. |
| `Papers/arxiv-2309-00079/FullBatchBias.lean` | Full-batch simplifications, asymptotic bias ODE limits (`tendsto_adamInsideODEVec_fullBatch`, `tendsto_rmspropInsideODEVec_fullBatch`, `tendsto_rmspropOutsideODEVec_fullBatch_zero`), small-$\varepsilon$ and large-$\varepsilon$ limits, `heavyBall_example_reduction` (Example 2.1), 1D penalization potential analysis (`penalizationPotential1D*`), and 2D bilinear model (`bilinearLoss*`, Section 4). |
| `Papers/arxiv-2309-00079/UnifiedEngine.lean` | Standing assumptions (Assumptions B.2, C.2, D.2, E.2), explicit uniform constants $C_5$–$C_{24}$ and $D_1$–$D_3$, unified auxiliary engine, uniform $D_1$ and auxiliary bounds (Lemmas F.1–F.2), and `StepCalculusSummary`. |
| `Papers/arxiv-2309-00079/CalculusBounds.lean` | First-, second-, and third-order trajectory derivative bounds (Lemmas F.3–F.6) producing `StepCalculusSummary` for all four algorithms. |
| `Papers/arxiv-2309-00079/LocalError.lean` | Appendix G lemmas (`lem_grad_e_to_nth_point_n_k`, `lem_c1_c2_n_l_1_bound`, `lem_grad_e_to_nth_point`, `lem_grad_e_squared_first_order`, `lem_grad_e_squared_second_order`, `lem_roots_in_denominators_first_order`) and all four $O(h^3)$ local error theorems (`rmsprop_outside_local_error_bound`, `rmsprop_inside_local_error_bound`, `adam_outside_local_error_bound`, `adam_inside_local_error_bound`). |
| `Papers/arxiv-2309-00079/GlobalError.lean` | All four $O(h^2)$ global error theorems (`rmsprop_outside_global_error_bound`, `rmsprop_inside_global_error_bound`, `adam_outside_global_error_bound`, `adam_inside_global_error_bound`), main theorem `backward_error_analysis_modified_adam`, Picard–Lindelöf piecewise ODE existence (`exists_is*ODESolution`, `exists_is*OutsideODESolutionOn_ball`), and concrete mini-batch non-vacuity witnesses (`adam_inside_nonvacuous_witness`, `outside_assumptions_nonvacuous_witness`). |
| `Papers/arxiv-2309-00079/Errata.lean` | Public standard-Lean-axioms counterexample theorems (`erratum_constC16_bound_false`, `erratum_sq_diff_ineq_false`, `erratum_discrete_grid_r_lower_insufficient`, plus historical v1 sign-convention check `erratum_heavyBall_missing_minus_sign`) witnessing three minor repairable source discrepancies in `arXiv:2309.00079v4`. |

## Key Formalized Results

| Source Label (`arXiv:2309.00079v4`) | Lean Declaration (`Papers.arxiv_2309_00079`) |
|:--- |:--- |
| Remark 1.2 (`main.tex`) | `remark_inv_sqrt_deriv_bound` |
| Full-batch Adam / RMSProp asymptotic bias (`main.tex`, Section 2; Appendices B.1, C.1) | `tendsto_adamInsideODEVec_fullBatch`, `tendsto_rmspropInsideODEVec_fullBatch`, `tendsto_rmspropOutsideODEVec_fullBatch_zero` |
| Small-$\varepsilon$ & large-$\varepsilon$ limits (`main.tex`, Section 2) | `tendsto_fullBatchAdamAsymptoticODEVec_nhdsWithin_zero`, `tendsto_sqrt_mul_fullBatchAdamBias_atTop` |
| Example 2.1 (Heavy-ball / GD reduction, `ex:heavy-ball`, `main.tex`) | `heavyBallODEVec_eq_rescaled_largeEpsModifiedODEVec`, `heavyBall_example_reduction`, `heavyBallODEVec_zero_eq_gdModifiedLoss_negGrad` |
| Theorem 3.1 (`th:backward-error-analysis-modified-adam`, `main.tex`) | `backward_error_analysis_modified_adam` |
| Theorems B.3 & B.4 (`th:local-error-bound`, `th:global-error-bound`, `main.tex`) | `rmsprop_outside_local_error_bound`, `rmsprop_outside_global_error_bound` |
| Theorems C.3 & C.4 (`th:mod-rmsprop-local-error-bound`, `th:mod-rmsprop-global-error-bound`, `main.tex`) | `rmsprop_inside_local_error_bound`, `rmsprop_inside_global_error_bound` |
| Theorems D.3 & D.4 (`th:adam-local-error-bound`, `th:adam-global-error-bound`, `main.tex`) | `adam_outside_local_error_bound`, `adam_outside_global_error_bound` |
| Theorems E.3 & E.4 (`th:adam-inside-local-error-bound`, `th:mod-adam-inside-global-error-bound`, `main.tex`) | `adam_inside_local_error_bound`, `adam_inside_global_error_bound` |
| Appendix F Lemmas F.1–F.6 (`lem:trivial-p-bounds`, `lem:first-derivatives`, `lem:second-derivatives`, `main.tex`) | `abs_rmspropOutsideP_le`–`abs_adamInsideODEVec_le`, `rmspropOutside_stepCalculusSummary`–`adamInside_stepCalculusSummary` |
| Appendix G Lemmas G.1–G.5 (`lem:grad-e-to-the-nth-point-n-k`–`lem:roots-in-denominators-first-order`, `main.tex`) | `lem_grad_e_to_nth_point_n_k`, `lem_c1_c2_n_l_1_bound`, `lem_grad_e_to_nth_point`, `lem_grad_e_squared_first_order`, `lem_grad_e_squared_second_order`, `lem_roots_in_denominators_first_order` |

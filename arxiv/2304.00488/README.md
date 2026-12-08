# Saddle-to-Saddle Dynamics in Diagonal Linear Networks (`arXiv:2304.00488v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Saddle-to-Saddle Dynamics in Diagonal Linear Networks*
- **Author(s)**: Scott Pesme, Nicolas Flammarion
- **Copyright**: Copyright © 2023 Scott Pesme, Nicolas Flammarion (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00488 (`arXiv:2304.00488v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the mathematical definitions, constructions, algorithms, intermediate lemmas, propositions, and main convergence theorems of Scott Pesme and Nicolas Flammarion, *Saddle-to-Saddle Dynamics in Diagonal Linear Networks* (`arXiv:2304.00488v2`), in Lean 4 (`namespace Papers.arxiv_2304_00488`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no extra axioms, no `sorry`s, and canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib`.

## Scope Notes

- **Subsequential graph convergence (`cor:graph_convergence`)**: In `Sections/rescaled.tex` (lines 47–52), Proposition 1 / Corollary 1 writes `α → 0` without indexing the extracted subsequence `α_k` along which the rescaled limit `(tHat, betaHat)` exists. The formalization proves the subsequential Hausdorff graph convergence established in `Appendix/appendix.tex` (lines 748–765): along every `RescaledSubseqLimit X y α φ tHat betaHat`, `Metric.hausdorffDist (accelBeta X y (α (φ k)) '' Set.Icc 0 T) (betaHat '' Set.Ici 0) → 0` for all `T > t_p` (`hausdorffDist_accelBeta_image`, `exists_hausdorffDist_accelBeta_image`).
- **Empirical figures and plots**: Section A of `Appendix/appendix.tex` and the numerical plots (`fig1`, `app:fig`, `app:fig1`, `Illustrations/for_neurips4.pdf`, `Illustrations/for_neurips2.pdf`, `Illustrations/for_neurips_connections.pdf`) depict numerical simulations and schematic illustrations rather than theorem statements; all mathematical objects illustrated there (including the Section 2.1 2D system and heteroclinic connections) are formalized analytically.
- **Compiled source discrepancies**: Four minor repairable statement or proof discrepancies in `arXiv:2304.00488v2` are documented with machine-checked counterexamples and repaired theorems under `## Formalization Notes` below.

## Formalization Notes

The following four minor repairable statement or proof discrepancies in the compiled LaTeX source of `arXiv:2304.00488v2` were identified during formalization, verified with machine-checked counterexamples under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and paired with sharp repaired statements and all downstream proofs:

1. **Non-positive-semidefinite Gram matrix in the 2D illustrative example (`Sections/intuition.tex:72`, `arXiv:2304.00488v2`)**:
   - *Compiled statement*: Sets $n = d = 2$ and a real matrix $X \in \mathbb{R}^{2 \times 2}$ with $X^\top X = \begin{pmatrix} 1 & 0.2 \\ 0.2 & -0.2 \end{pmatrix}$, $\beta^\star = (-0.2, 2)$, and $y = X\beta^\star$, reporting saddle iterates $\beta_{c,0} = (0,0)$, $\beta_{c,1} = (0.2,0)$, and $\beta_{c,2} = (0, 1.6)$.
   - *Counterexample*: No real matrix $X \in \mathbb{R}^{2 \times 2}$ satisfies $(X^\top X)_{2,2} = -0.2 < 0$, since $(X^\top X)_{2,2} = X_{1,2}^2 + X_{2,2}^2 \ge 0$ (`Papers.arxiv_2304_00488.erratum_2d_example_not_psd` in `Algorithm.lean`).
   - *Repair*: Setting $(X^\top X)_{2,2} = 0.1$ yields a positive-definite Gram matrix $\begin{pmatrix} 1 & 0.2 \\ 0.2 & 0.1 \end{pmatrix}$ in general position whose constrained minimizers match the stated saddle points $\beta_1 = (0.2, 0)$ and $\beta_2 = (0, 1.6)$ at jump times $t_1 = 10$, $t_2 = 40/3$, and $t_3 = 140/3$ (`example2dMatrix`, `example2dMatrix_gram`, `generalPosition_example2dMatrix`, `s2sState_example2d`).

2. **Upper endpoint typo in the RIP coordinate interval (`Sections/intuition.tex:215`, `app:cor:RIP`, `arXiv:2304.00488v2`)**:
   - *Compiled statement*: Under the RIP and gap setting, states $\beta_1[1] \in [\beta^\star_1 - \varepsilon \|\beta^\star\|, \beta^\star_2 + \varepsilon \|\beta^\star\|]$, printing $\beta^\star_2$ instead of $\beta^\star_1$ at the upper endpoint.
   - *Counterexample*: Whenever $\beta^\star_2 + \varepsilon \|\beta^\star\| < \beta^\star_1 - \varepsilon \|\beta^\star\|$, the printed interval is empty (`Papers.arxiv_2304_00488.erratum_rip_interval_empty_counterexample` on `ripCounterexampleSetting` with $n = d = r = 2$, $X = \sqrt{2}\,I_2$, $\beta^\star = (10, 1)$, $\tilde{\varepsilon} = 0.005$, $\varepsilon = 0.025$ in `RIP.lean`).
   - *Repair*: Replacing the upper endpoint by $\beta^\star_1 + \varepsilon \|\beta^\star\|$ (and, for general signs, $|\beta_k[i] - \beta^\star_i| \le \varepsilon \|\beta^\star\|$ matching the induction in `Appendix/appendix.tex` §D.2) yields `s2s_rip_props` and its positive-entry specialization `s2s_rip_pos`.

3. **Strict vs. non-strict column-subset size in `app:addit_lemma` (`Appendix/appendix.tex:143`, `arXiv:2304.00488v2`)**:
   - *Compiled statement*: Assumes every subset of columns of size *strictly smaller* than $\min(n, d)$ is linearly independent and concludes that $\arg\min_{\beta_i = 0,\, i \notin \mathrm{supp}(\beta_c)} L(\beta)$ has a unique minimum whenever $L(\beta_c) > 0$.
   - *Counterexample*: For $n = d = 2$, the rank-$1$ matrix $X = \begin{pmatrix} 1 & 2 \\ 0 & 0 \end{pmatrix}$ and $y = (1, 1)$ satisfy both `GeneralPosition X` and linear independence of subsets of size $< 2$, yet admit distinct full-support minimizers with positive loss (`Papers.arxiv_2304_00488.erratum_strict_lt_min_counterexample` in `CriticalPoints.lean`).
   - *Repair*: Requiring linear independence of every column subset of size $\le \min(n, d)$ yields zero-loss interpolation when $n \le d$ (`quadLoss_eq_zero_of_isMinOn_of_linIndep_le`), strict support bound $|\mathrm{supp}(\beta_c)| < n$ when $L(\beta_c) > 0$ (`support_card_lt_of_isMinOn_of_pos_loss`), uniqueness in both regimes (`unique_subspaceMin_of_linIndep_le`, `unique_subspaceMin_of_pos_loss_of_linIndep_le`, `unique_subspaceMin_of_dim_le_of_linIndep_le`), and finiteness of positive-loss saddles (`finite_pos_loss_subspaceMin_of_linIndep_le`, `finite_pos_loss_critical_beta_of_linIndep_le`).

4. **Supremum vs. infimum departure time in the proof of Theorem 2 (`Appendix/appendix.tex:642`, `th:rescaled_time`, `arXiv:2304.00488v2`)**:
   - *Compiled proof step*: Defines the departure time from saddle $\beta_{k-1}$ as $\tau_k := \sup\{\tau \mid \hat{t}_\tau \le t_k\}$ and asserts that $\hat{\beta}_\tau$ cannot remain constant on $(\tau_k, \tau_k + \varepsilon)$ for any $\varepsilon > 0$.
   - *Counterexample*: Because $\hat{t}_\tau = t_k$ across the entire non-degenerate heteroclinic orbit interval $[\tau^{\mathrm{leave}}_k, \tau'_k]$ with $\tau^{\mathrm{leave}}_k < \tau'_k$, $\sup\{\tau \ge 0 \mid \hat{t}_\tau \le t_k\}$ equals the *arrival* time $\tau'_k$ at the next saddle $\beta_k$, on whose right-neighborhood $[\tau'_k, \tau'_k + \delta_0]$ ($\delta_0 > 0$) $\hat{\beta}_\tau$ is constant equal to $\beta_k$ (`Papers.arxiv_2304_00488.erratum_thm2_proof_sup_eq_arrival_gt_leave` and concrete 2D instantiation `Papers.arxiv_2304_00488.erratum_thm2_proof_example2d` in `RescaledConvergence.lean`).
   - *Repair*: Defining the departure time as $\tau^{\mathrm{leave}}_k := \inf\{\tau \ge 0 \mid \hat{t}_\tau = t_k\}$ (equivalently $\tau'_{k-1} + \Delta_{k-1}$ along the unit-speed plateau) completes the induction cleanly (`rescaled_time_convergence`, `exists_rescaled_time_convergence`).

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_00488/` | Root umbrella re-exporting all 16 leaf modules. |
| `Papers/arxiv_2304_00488/Setup.lean` | Euclidean carriers (`WeightSpace d`), quadratic loss `quadLoss`, DLN loss `dlnLoss`, `GeneralPosition`, hyperbolic entropy `hypEntropy` / `rescaledHypEntropy`, convexity, and Bregman divergence `bregmanDiv`. |
| `Papers/arxiv_2304_00488/CriticalPoints.lean` | Inverse reparameterization `dlnInverseReparam`, Proposition 1 (`criticalPoint_dlnLoss_saddle_and_constrained_min`), repaired subspace-uniqueness, interpolation, `< n` support, and finiteness theorems (`unique_subspaceMin_of_linIndep_le`, `quadLoss_eq_zero_of_isMinOn_of_linIndep_le`, `support_card_lt_of_isMinOn_of_pos_loss`, `unique_subspaceMin_of_pos_loss_of_linIndep_le`, `unique_subspaceMin_of_dim_le_of_linIndep_le`, `finite_pos_loss_subspaceMin_of_linIndep_le`, `finite_pos_loss_critical_beta_of_linIndep_le`), and `< min(n, d)` counterexample (`erratum_strict_lt_min_counterexample`). |
| `Papers/arxiv_2304_00488/ConstrainedMin.lean` | Sign-constrained cone `algConstraintSet`, equicorrelation set `equicorrSet`, KKT optimality (`isMinOn_algConstraintSet_iff_kkt`), `ℓ₁` subdifferential characterization, row-span invariance, and `constrainedQuadMin`. |
| `Papers/arxiv_2304_00488/SaddleAlgorithm.lean` | Active set `activeSet`, step gap `stepGap`, Algorithm 1 recursion (`S2SState`, `s2sState`, `s2sNumSteps`), invariants, strict loss decrease, and Proposition 6 (`s2s_terminates_and_props`). |
| `Papers/arxiv_2304_00488/Algorithm.lean` | Limiting process `s2sProcess`, key equation `eq:key_equation` (`s2sProcess_satisfies_key_equation`) and `(K1)`–`(K4)`, uniqueness among piecewise-constant solutions, repaired 2D example (`s2sState_example2d`), and `-0.2` non-PSD counterexample (`erratum_2d_example_not_psd`). |
| `Papers/arxiv_2304_00488/GradientFlowMirror.lean` | Global gradient flow `dlnFlow`, conservation law, Lemma 2 (`dlnFlow_eq_dlnInverseReparam`), fixed-time collapse (`tendsto_dlnFlow_zero`, `tendsto_dlnBeta_zero`), accelerated mirror ODE `accelBeta`, and Proposition 3 (`quadLoss_accelBeta_sub_le`, `quadLoss_avg_accelBeta_sub_le`). |
| `Papers/arxiv_2304_00488/MirrorFlowBounds.lean` | Uniqueness of minimum `ℓ₁`-norm solution (`betaStarL1`, `existsUnique_isMinOn_l1Norm_of_generalPosition`), asymptotic bounds on `rescaledHypEntropy`, and Proposition 4 (`l1Norm_accelBeta_le`, `pi_norm_accelBeta_le`, `norm_accelBeta_le`). |
| `Papers/arxiv_2304_00488/PathLengthBound.lean` | Uniform weight norm bound (`norm_dlnFlow_le`), uniform real-analytic Kurdyka–Łojasiewicz path-length theorem (`analytic_gradientFlow_uniform_length_bound`), and Proposition 5 (`exists_bound_integral_norm_deriv_{dlnFlow,dlnBeta,accelBeta}`). |
| `Papers/arxiv_2304_00488/RIPSetting.lean` | `RIPSetting` (`2r`-RIP on `Matrix.IsScaledRestrictedIsometry` and gap condition), Candès `ℓ₁`/`ℓ₀` exact recovery lemmas, and RIP subspace/gradient error bounds. |
| `Papers/arxiv_2304_00488/RIP.lean` | Orthogonal design special case (`s2sState_orthogonal_strict`), repaired Proposition 7 (`s2s_rip_props`, `s2s_rip_pos`), and empty-interval counterexample (`erratum_rip_interval_empty_counterexample`). |
| `Papers/arxiv_2304_00488/ArcLength.lean` | Arc-length bijection `arcTime`, inverse clock `slowTime`, slowed iterates `slowBeta`, speed conservation, integral mirror equation, uniform time/path bounds, and Lemma 3 (`tendsto_gradRescaledHypEntropy_{pos,neg,subdifferential}`). |
| `Papers/arxiv_2304_00488/ArcLengthLimit.lean` | Diagonal Arzelà–Ascoli subsequence extraction (`RescaledSubseqLimit`, `exists_rescaledSubseqLimit`), `1`-Lipschitz bounds, and weak-`*`/weak derivative convergence. |
| `Papers/arxiv_2304_00488/HeteroclinicLimit.lean` | Limiting dual process `limitDual`, subdifferential inclusion (`limitDual_mem_subdifferential`), normalized Hadamard gradient flow (`hasDerivAt_heteroclinic_of_ne_zero`), and Lemma 4 (`sub_le_tHat`, `tendsto_tHat_atTop`, `rescaled_limit_props`). |
| `Papers/arxiv_2304_00488/SaddlePlateaus.lean` | Lemma 5 (`finite_visited_saddles`, `quadLoss_betaHat_lt_of_ne`, `ordConnected_levelSet_betaHat`), constant-plateau unit-speed theorem (`tHat_sub_eq_of_const_betaHat`), and binary-entropy binomial bound (`sum_choose_le_rpow_binEntropy`). |
| `Papers/arxiv_2304_00488/RescaledConvergence.lean` | Theorem 2 (`RescaledTrajectoryDecomposition`, `rescaled_time_convergence`, `exists_rescaled_time_convergence`) and `sup` vs. `inf` proof counterexamples (`erratum_thm2_proof_sup_eq_arrival_gt_leave`, `erratum_thm2_proof_example2d`). |
| `Papers/arxiv_2304_00488/MainTheorems.lean` | Theorem 1 (`tendstoUniformlyOn_accelBeta`), accelerated weight convergence (`accelFlow`, `tendstoUniformlyOn_accelFlow`), Corollary 1 (`hausdorffDist_accelBeta_image`, `exists_hausdorffDist_accelBeta_image`), and joint 2D non-vacuity witness (`example2d_main_theorems_witness`). |

## Source Correspondence

| Source Result (`arXiv:2304.00488v2`) | Lean Declaration(s) |
| :--- | :--- |
| `Sections/setup.tex`: Assumption 1 (`ass:general_pos`) | `GeneralPosition` (`Setup.lean`) |
| `Sections/setup.tex`, `Appendix/appendix.tex` §B: Proposition 1 (`prop:function_F`) | `criticalPoint_dlnLoss_saddle_and_constrained_min` (`CriticalPoints.lean`) |
| `Appendix/appendix.tex` §B: Remark (`app:addit_lemma`, repaired) | `unique_subspaceMin_of_linIndep_le`, `quadLoss_eq_zero_of_isMinOn_of_linIndep_le`, `support_card_lt_of_isMinOn_of_pos_loss`, `unique_subspaceMin_of_pos_loss_of_linIndep_le`, `unique_subspaceMin_of_dim_le_of_linIndep_le`, `finite_pos_loss_subspaceMin_of_linIndep_le`, `finite_pos_loss_critical_beta_of_linIndep_le`, `erratum_strict_lt_min_counterexample` (`CriticalPoints.lean`) |
| `Sections/setup.tex`: Uniqueness of $\beta^\star_{\ell_1}$ | `betaStarL1`, `existsUnique_isMinOn_l1Norm_of_generalPosition` (`MirrorFlowBounds.lean`) |
| `Sections/setup.tex`: Fixed-time collapse | `tendsto_dlnFlow_zero`, `tendsto_dlnBeta_zero` (`GradientFlowMirror.lean`) |
| `Appendix/appendix.tex` §C: Lemma 2 (`app:lemma:bijection`) | `dlnFlow_eq_dlnInverseReparam` (`GradientFlowMirror.lean`) |
| `Appendix/appendix.tex` §C: Proposition 3 (`app:prop:convergence_rates`) | `antitoneOn_quadLoss_accelBeta`, `antitoneOn_bregmanDiv_accelBeta`, `quadLoss_accelBeta_sub_le`, `quadLoss_avg_accelBeta_sub_le` (`GradientFlowMirror.lean`) |
| `Appendix/appendix.tex` §C: Proposition 4 (`app:prop:bounded_iterates`) | `l1Norm_accelBeta_le`, `pi_norm_accelBeta_le`, `norm_accelBeta_le` (`MirrorFlowBounds.lean`) |
| `Appendix/appendix.tex` §C: Proposition 5 (`app:prop:bounded_path_length`) | `exists_bound_integral_norm_deriv_dlnFlow`, `exists_bound_integral_norm_deriv_dlnBeta`, `exists_bound_integral_norm_deriv_accelBeta` (`PathLengthBound.lean`) |
| `Sections/intuition.tex`: Key equation (`eq:key_equation`), `(K1)`–`(K4)`, uniqueness | `s2sProcess_satisfies_key_equation`, `s2sProcess_satisfies_K1_K4`, `unique_piecewiseConst_key_equation` (`Algorithm.lean`) |
| `Sections/intuition.tex` §2.1: 2D illustrative example (repaired) | `example2dMatrix`, `generalPosition_example2dMatrix`, `s2sState_example2d`, `erratum_2d_example_not_psd` (`Algorithm.lean`) |
| `Sections/intuition.tex`: Algorithm 1 (`alg:algo`), Proposition 6 (`lemma:alg_defined`) | `s2sState`, `s2sNumSteps`, `s2s_terminates_and_props` (`SaddleAlgorithm.lean`), `sum_choose_le_rpow_binEntropy` (`SaddlePlateaus.lean`) |
| `Sections/intuition.tex`, `Appendix/appendix.tex` §D.2: `RIPSetting` & Proposition 7 (`app:cor:RIP`, repaired) | `RIPSetting`, `s2sState_orthogonal_strict`, `s2s_rip_props`, `s2s_rip_pos`, `erratum_rip_interval_empty_counterexample` (`RIPSetting.lean`, `RIP.lean`) |
| `Appendix/appendix.tex` §F: Lemma 3 (`app:lemma:behaviour_nablaphia`) | `tendsto_gradRescaledHypEntropy_{pos,neg,subdifferential}` (`ArcLength.lean`) |
| `Appendix/appendix.tex` §E: Proposition 2 (`prop:rescaled_limit`) | `exists_rescaledSubseqLimit` (`ArcLengthLimit.lean`), `limitDual_mem_subdifferential`, `hasDerivAt_heteroclinic_of_ne_zero`, `rescaled_limit_props` (`HeteroclinicLimit.lean`) |
| `Appendix/appendix.tex` §F: Lemma 4 (`app:lemma:diverging_time`) | `sub_le_tHat`, `tendsto_tHat_atTop` (`HeteroclinicLimit.lean`) |
| `Appendix/appendix.tex` §F: Lemma 5 (`app:lemma:finite_saddles`) | `finite_visited_saddles`, `quadLoss_betaHat_lt_of_ne` (`SaddlePlateaus.lean`) |
| `Appendix/appendix.tex` §E: Theorem 2 (`th:rescaled_time`) | `rescaled_time_convergence`, `exists_rescaled_time_convergence`, `erratum_thm2_proof_sup_eq_arrival_gt_leave` (`RescaledConvergence.lean`) |
| `Sections/main_result_v3.tex`: Theorem 1 (`thm:main_theorem`), `thm:intro_thm`, weight convergence | `tendstoUniformlyOn_accelBeta`, `tendstoUniformlyOn_accelFlow` (`MainTheorems.lean`) |
| `Sections/rescaled.tex`: Proposition 1 / Corollary 1 (`cor:graph_convergence`) | `hausdorffDist_accelBeta_image`, `exists_hausdorffDist_accelBeta_image` (`MainTheorems.lean`) |

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2304_00488
```

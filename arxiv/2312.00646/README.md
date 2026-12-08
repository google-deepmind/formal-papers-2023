# Formalization of `arXiv:2312.00646v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gabriel Behrendt, Matthew Longmire, Zachary I. Bell, and Matthew Hale, *Distributed Asynchronous Discrete-Time Feedback Optimization* (`arXiv:2312.00646v1`).

All declarations live in `namespace Papers.arxiv_2312_00646`, live under `Papers/arxiv_2312_00646/`, and are proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external axioms.

## Source & Attribution

- **Title**: *Distributed Asynchronous Discrete-Time Feedback Optimization*
- **Author(s)**: Gabriel Behrendt, Matthew Longmire, Zachary I. Bell, Matthew Hale
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.00646 (`arXiv:2312.00646v1`); arXiv math.OC (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` and `formalization.yaml` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Notes

- **Theoretical results covered**: Every mathematical definition, assumption, algorithm specification, technical lemma (Lemmas 1–13), main theorem (Theorems 1–4), and corollary (Corollary 1) in `arXiv:2312.00646v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Numerical simulations vs. verified instantiation**: Section 6 (`6-Simulation.tex`) presents empirical numerical simulation plots (a 10-agent randomly generated time-varying QP and an 8-agent F-16XL aircraft altitude-tracking simulation), which are empirical plots rather than mathematical claims. To verify joint satisfiability of all hypotheses on a genuine non-degenerate system, `Examples.lean` constructs an explicit coupled 2-agent asynchronous time-varying quadratic system ($B = 3$, $C \neq 0$, non-synchronous delays, moving minimizer) and instantiates Theorems 1–4 and Corollary 1 simultaneously.

## Formalization Notes

Five localized discrepancies, one timestamp-offset detail, and two formalization clarifications in `arXiv:2312.00646v1` were identified and resolved in Lean 4 without changing any downstream theorem statements (Lemmas 10–13, Theorems 1–4, and Corollary 1 all hold verbatim with the paper's exact constants):

1. **Uncoupled quantification in Lemma 1 (Section 3, `3-Problem.tex:157-168`, `arXiv:2312.00646v1`)**: The printed statement quantifies independently over $x \in \mathcal{X}$ and $y \in \mathcal{Y}$ without imposing the plant coupling $y = C x$. `Papers.arxiv_2312_00646.lemma1_unrepaired_counterexample` (`ErrorBound.lean`) exhibits a $1$-agent, $1$-dimensional strongly convex quadratic system on $\mathcal{X} = [-1, 1]$ satisfying Assumptions 1 and 2 where $(x, y) = (\frac{1}{2}, -\frac{1}{2})$ yields zero projected-gradient residual while $\lVert x - x^*(t_0) \rVert = \frac{1}{2} > 0$. Under the plant coupling $y = C x$ (the only case invoked in Lemmas 10–11), `Papers.arxiv_2312_00646.lemma1_error_bound_unit`, `lemma1_error_bound_global`, and `lemma1_error_bound` prove the global error bound with $\lambda_\ell = (1 + K_\ell) / p$.
2. **Overlapping delay windows in $B$-step descent of Lemma 6 (Appendix A, `Lemmas/Lemma6.tex:4-9`, `arXiv:2312.00646v1`)**: Summing the one-step descent inequality (`Lemmas/Lemma6.tex:205-209`) over $t \in \{k, \dots, k + B - 1\}$ accumulates delayed step-norm windows $\sum_{\tau = t - B}^{t - 1} \lVert s(\tau) \rVert^2$ that overlap $[k, k + B)$ up to $B - 1$ times, adding $+\frac{B - 1}{B} E_\ell \beta(k + B)$ to the right-hand side. `Papers.arxiv_2312_00646.lemma6_unrepaired_counterexample` (`Lemma6Counterexample.lean`) constructs a $512$-agent strongly convex quadratic system with $B = 2$, $C = 0$, and a Sylvester–Hadamard cross-coupling satisfying Assumptions 1, 2, 3, and 5 on which the printed $B$-step inequality fails strictly for every $0 < \gamma_0 < \gamma_{\max, 0}$ (and every $0 < \gamma_0 \le 1/5$). Retaining the exact overlap via `FeedbackProblem.DAtRepaired` ($D^{\mathrm{rep}}_\ell = D_\ell - \gamma_\ell \frac{B - 1}{B} E_\ell$, `lemma6_cost_descent_repaired` in `DescentLemmas.lean`), together with $\gamma_\ell E_\ell / D_\ell < 1/14$ (`gamma_mul_E_div_D_lt_one_fourteenth` in `EpochConstants.lean`) and the scaled sharp Lemma 11 bound with $(\frac{2}{3} F_\ell, \frac{1}{2} G_\ell)$ (`lemma11_more_bound_scaled` in `CostBounds.lean`), recovers Theorems 1–4 and Corollary 1 verbatim with the paper's exact constants.
3. **Uncoupled $(x, y)$ in Lemma 8 (Appendix A, `Lemmas/Lemma8.tex:3-12`, `arXiv:2312.00646v1`)**: The printed statement quantifies over arbitrary $x \in \mathbb{R}^n$ and $y \in \mathbb{R}^m$ without assuming $y = C x$, $x, x^j \in \mathcal{X}$, or $y^j \in \mathrm{hull}(\mathcal{Y})$. `Papers.arxiv_2312_00646.lemma8_unrepaired_counterexample` (`UpdateLemmas.lean`) gives a $1$-agent quadratic system on $\mathcal{X}_0 = [-1000, 1000]$ satisfying Assumptions 1–3 where uncoupled $(x, y)$ strictly violates the bound ($999 > 17/2$). Imposing $y = C x$, $x, x^j \in \mathcal{X}$, and $y^j \in \mathrm{hull}(\mathcal{Y})$ (`P.yBox`, matching Lemma 10's invocation) yields the printed inequality verbatim (`lemma8_technical`, `lemma8_technical_localUpdate`).
4. **Single-window bound in Lemma 9 (Appendix A, `Lemmas/Lemma9.tex:1-6`, `arXiv:2312.00646v1`)**: The printed bound $\delta(k) \le B^2 m \lVert C \rVert^2 \beta(k)$ fails for $B \ge 2$ because a measurement tick $\tau \in [k - B, k) \cap \mathcal{M}^j$ compares $y_j(\tau)$ against $y_j(\mu^j_j(\tau))$ where $\mu^j_j(\tau) \ge \tau - B \ge k - 2 B$ can lie in $[k - 2 B, k - B)$. `Papers.arxiv_2312_00646.lemma9_unrepaired_counterexample` (`AsyncBounds.lean`) constructs a $1$-agent quadratic system on $\mathcal{X}_0 = [0, 1]$ with $C = I$ and $B = 2$ satisfying Assumptions 1, 2, 3, and 5 (under `synchronousSchedule`) where $\beta(3) = 0 < \delta(3)$ for every positive stepsize sequence. Disjointness of $[\mu^j_j(\tau), \tau)$ yields the sharp two-window bound $\delta(k) \le B N \lVert C \rVert^2 (\beta(k - B) + \beta(k))$ (`lemma9_q_bound_sharp`, `lemma9_q_bound_two_window`, and `lemma9_q_bound_one` for $B = 1$), giving the exact $\delta$-decay inequalities of Theorems 1 and 2 (`delta_bound_from_beta` in `EpochContraction.lean`).
5. **Typesetting omission of `+` in the display equation defining $a_\ell$ (Section 5, `5-Convergence.tex:171`, `arXiv:2312.00646v1`)**: In the display defining $a_\ell$ ahead of Theorem 2 (`5-Convergence.tex:171`), the `+` operator is omitted between $L_{J,\ell} \sigma_\ell (1 + \lVert C \rVert)$ and $(M_{x,\ell} + M_{y,\ell} \lVert C \rVert) B \mathrm{diam}(\mathcal{X})$, whereas the definition of $V_\ell$ in Theorem 3 (`5-Convergence.tex:301`) and the proof of Theorem 2 in Appendix C (`Lemmas/Thm2.tex:443-445, 924-925`) include `+`. `FeedbackProblem.aSeq` (`AlgorithmConstants.lean`) uses `VConst` with `+`.
6. **Assumption 5 plant-sample timestamp offset (Section 4, `4-Update.tex:123, 170`, and Appendix A, `Lemmas/Lemma5.tex:36`, `Lemmas/Lemma9.tex:30`, `arXiv:2312.00646v1`)**: `4-Update.tex:123` writes $\max\{0, k - B + 1\} \le \mu^i_j(k) \le k$, while the measurement update $y^j_j(k + 1) = y_j(k)$ (`4-Update.tex:170`) introduces a one-step lag so that $\max\{0, k - B\} \le \mu^i_j(k) \le k$ (for example, synchronous execution $B = 1$ gives $\mu^j_j(1) = 0 = 1 - B$, and `Lemmas/Lemma5.tex:36` and `Lemmas/Lemma9.tex:30` both use $k - B \le \mu^i_j(k)$). Accordingly, `IsPartiallyAsynchronous` (`Algorithm.lean`) requires $k \le \mu^i_j(k) + B$ alongside $k \le \tau^i_j(k) + (B - 1)$. Both counterexamples (`lemma6_unrepaired_counterexample` and `lemma9_unrepaired_counterexample`) use $\mu^i_j(k) = k - 1$ with $B = 2$, and thus satisfy the tighter condition $\max\{0, k - B + 1\} \le \mu^i_j(k) \le k$ as well.
7. **Non-degeneracy of the constraint set (`P.xSet.Nontrivial`, Section 3, `3-Problem.tex:100`)**: The step-size threshold $\gamma_{\max,\ell}$ divides by $b_\ell = B\,\mathrm{diam}(\mathcal{X})^2$ (and $a_0, b_0$ scale with $\mathrm{diam}(\mathcal{X})$), which implicitly requires $\mathrm{diam}(\mathcal{X}) > 0$ so that $a_\ell / b_\ell$ avoids $0/0$. Accordingly, `FeedbackProblem.HasPolyhedralConstraints` (`Defs.lean`) includes `P.xSet.Nontrivial`, ensuring `0 < P.diam_xSet` (`EpochConstants.lean`).
8. **Literal statement vs. centralized-step residual in Lemma 7 (Appendix A, `Lemmas/Lemma7.tex:1`)**: The printed statement of Lemma 7 bounds $\lVert x(k + 1) - x(k) \rVert^2$ where its proof bounds the centralized projected-gradient residual $\lVert \bar{a}(k) - x(k) \rVert^2$. The formalization provides both the literal statement (`lemma7_update`) and the substantive centralized-step residual bounds (`norm_centralUpdateMap_sub_sq_le` in `UpdateLemmas.lean` and `local_proj_residual_ki_bound` in `CostBoundsHelpers.lean`) actually used downstream in Lemma 10.

## Module Map

| File | Role |
| :--- | :--- |
| `Papers/arxiv_2312_00646/` | Umbrella re-exporting all 17 modules of `Papers.arxiv_2312_00646` |
| `Papers/arxiv_2312_00646/Defs.lean` | Block Euclidean spaces (`PiLp 2`, `WithLp 2`), plant decompositions `colBlock`/`rowBlock`, `FeedbackProblem` (Problem 1), Assumptions 1–3, smoothness constants `Lx`, `Ly`, `Mx`, `My`, `LJ`, `Lt`, `KConst`, `errBoundLam` |
| `Papers/arxiv_2312_00646/AlgorithmConstants.lean` | Convergence constants (`DConst`–`GConst`, `cConst`, `rhoConst`, `aZero`, `bZero`, `bConst`, `dConst`, `VConst`, `aSeq`, `gammaMax`) and `FeedbackProblem` specializations |
| `Papers/arxiv_2312_00646/Algorithm.lean` | Assumptions 4–5 (`HasTimescaleSeparation`, `AsyncSchedule`, `IsPartiallyAsynchronous`), Algorithm 1 trajectories (`trueX`, `trueY`, `onboardX`, `onboardY`, `stepX`, `stepY`), metrics (`alphaMetric`, `betaMetric`, `deltaMetric`) |
| `Papers/arxiv_2312_00646/ErrorBound.lean` | Compactness, $C^2$/strong convexity of reduced objective, minimizer existence/uniqueness, Lemma 2 (`lemma2_descent`), Lemma 1 counterexample (`lemma1_unrepaired_counterexample`) and coupled global error bound (`lemma1_error_bound_unit`, `lemma1_error_bound_global`, `lemma1_error_bound`) |
| `Papers/arxiv_2312_00646/AsyncTrajectory.lean` | Epoch-tick monotonicity, `packetAsyncSchedule`, `synchronousSchedule`, Algorithm 1 feasibility invariants, step decompositions |
| `Papers/arxiv_2312_00646/AsyncBounds.lean` | Lemmas 3–5 (`lemma3_projection`, `lemma4_out_of_date`, `lemma5_measurement`), Lemma 9 counterexample (`lemma9_unrepaired_counterexample`) and sharp two-window repairs (`lemma9_q_bound_sharp`, `lemma9_q_bound_two_window`, `lemma9_q_bound_one`), Lemma 13 (`lemma13_beta_bound`) |
| `Papers/arxiv_2312_00646/UpdateLemmas.lean` | Lemma 7 (`lemma7_update`, `norm_centralUpdateMap_sub_sq_le`), Lemma 8 counterexample (`lemma8_unrepaired_counterexample`) and coupled repair (`lemma8_technical`, `lemma8_technical_localUpdate`) |
| `Papers/arxiv_2312_00646/DescentLemmas.lean` | Lemma 12 (`lemma12_alpha_bound`), Lemma 6 one-step descent (`lemma6_one_step_descent`), and repaired $B$-step descent (`FeedbackProblem.DAtRepaired`, `lemma6_cost_descent_repaired`, `alphaMetric_add_B_le`) |
| `Papers/arxiv_2312_00646/Lemma6Counterexample.lean` | 512-agent Sylvester–Hadamard counterexample to the unrepaired $B$-step descent inequality (`lemma6_unrepaired_counterexample`) |
| `Papers/arxiv_2312_00646/CostConstants.lean` | Intermediate constants $M_\ell, A_1, \dots, A_6, Z_1, \dots, Z_4, Q_\ell, R_\ell$, exact polynomial identities `QConst_eq_FConst` and `RConst_eq_GConst`, and anchor-descent bound `obj_k_add_B_sub_anchor_le` |
| `Papers/arxiv_2312_00646/CostBoundsHelpers.lean` | Auxiliary delay-perturbation, projection-residual, and convex anchor bounds supporting Lemmas 10 and 11 |
| `Papers/arxiv_2312_00646/CostBounds.lean` | Sharp block-window suboptimality bound (`alphaMetric_add_B_le_sharp`), Lemma 10 (`lemma10_together`), and Lemma 11 (`lemma11_more_bound_QR`, `lemma11_more_bound`, `lemma11_more_bound_scaled`) |
| `Papers/arxiv_2312_00646/EpochConstants.lean` | Constant positivity/bounds, `gammaMax` unpacking, quadratic root inequality (`gamma_quad_le`), and overlap-margin bound (`gamma_mul_E_div_D_lt_one_fourteenth`) |
| `Papers/arxiv_2312_00646/EpochContraction.lean` | Generic $\alpha/\beta/\delta$ contraction engine (`alpha_step_contract`, `beta_step_contract`, `beta_step_contract_extra`, `delta_bound_from_beta`) and stepsize admissibility (`exists_admissible_gamma_zero`, `exists_admissible_gamma_seq`) |
| `Papers/arxiv_2312_00646/Convergence.lean` | Theorems 1 and 2 (`theorem1_static_convergence`, `theorem2_time_varying_convergence`) |
| `Papers/arxiv_2312_00646/AsymptoticConvergence.lean` | Unrolled recurrence (`FeedbackProblem.aSeq_unroll`), Theorem 3 (`theorem3_asymptotic_tracking`), Theorem 4 (`theorem4_finite_horizon_operations`), and Corollary 1 (`corollary1_infinite_horizon_operations`) |
| `Papers/arxiv_2312_00646/Examples.lean` | Coupled 2-agent asynchronous time-varying quadratic system ($B = 3$) verifying joint satisfiability of Assumptions 1–5 and instantiating Theorems 1–4 and Corollary 1 |

## Paper-to-Lean Correspondence

| Paper Item (`arXiv:2312.00646v1`) | Lean Declaration (`Papers.arxiv_2312_00646.*`) | Module |
| :--- | :--- | :--- |
| Problem 1 (`3-Problem.tex:54`) | `FeedbackProblem`, `FeedbackProblem.obj`, `FeedbackProblem.xStar`, `FeedbackProblem.yStar` | `Defs.lean` |
| Assumption 1 (`3-Problem.tex:95`) | `FeedbackProblem.HasConvexObjectives`, `FeedbackProblem.HasConvexObjectivesInf` | `Defs.lean` |
| Assumption 2 (`3-Problem.tex:100`) | `FeedbackProblem.HasPolyhedralConstraints` | `Defs.lean` |
| Assumption 3 (`3-Problem.tex:182`) | `FeedbackProblem.HasBoundedTimeVariation`, `FeedbackProblem.HasBoundedTimeVariationInf` | `Defs.lean` |
| Assumption 4 (`4-Update.tex:21`) | `HasTimescaleSeparation`, `HasTimescaleSeparationInf`, `eta`, `activeEpoch` | `Algorithm.lean` |
| Assumption 5 (`4-Update.tex:105`) | `AsyncSchedule`, `IsPartiallyAsynchronous` | `Algorithm.lean` |
| Algorithm 1 (`4-Update.tex:189`) | `trueX`, `trueY`, `onboardX`, `onboardY`, `stepX`, `stepY`, `alphaMetric`, `betaMetric`, `deltaMetric` | `Algorithm.lean` |
| Lemma 1 (`3-Problem.tex:157`) | `lemma1_error_bound`, `lemma1_error_bound_global`, `lemma1_unrepaired_counterexample` | `ErrorBound.lean` |
| Lemma 2 (`main.tex:80`) | `lemma2_descent`, `descent_on_convex` | `ErrorBound.lean` |
| Lemma 3 (`Lemmas/Lemma3.tex:1`) | `lemma3_projection` | `AsyncBounds.lean` |
| Lemma 4 (`Lemmas/Lemma4.tex:1`) | `lemma4_out_of_date` | `AsyncBounds.lean` |
| Lemma 5 (`Lemmas/Lemma5.tex:1`) | `lemma5_measurement` | `AsyncBounds.lean` |
| Lemma 6 (`Lemmas/Lemma6.tex:1`) | `lemma6_one_step_descent`, `lemma6_cost_descent_repaired`; `lemma6_unrepaired_counterexample` | `DescentLemmas.lean`, `Lemma6Counterexample.lean` |
| Lemma 7 (`Lemmas/Lemma7.tex:1`) | `lemma7_update`, `norm_centralUpdateMap_sub_sq_le` | `UpdateLemmas.lean` |
| Lemma 8 (`Lemmas/Lemma8.tex:1`) | `lemma8_technical`, `lemma8_technical_localUpdate`, `lemma8_unrepaired_counterexample` | `UpdateLemmas.lean` |
| Lemma 9 (`Lemmas/Lemma9.tex:1`) | `lemma9_q_bound_sharp`, `lemma9_q_bound_two_window`, `lemma9_q_bound_one`, `lemma9_unrepaired_counterexample` | `AsyncBounds.lean` |
| Lemma 10 (`Lemmas/Lemma10.tex:1`) | `lemma10_together`, `alphaMetric_add_B_le_sharp` | `CostBounds.lean` |
| Lemma 11 (`Lemmas/Lemma11.tex:1`) | `lemma11_more_bound`, `lemma11_more_bound_QR`, `lemma11_more_bound_scaled` | `CostBounds.lean` |
| Lemma 12 (`Lemmas/Lemma12.tex:3`) | `lemma12_alpha_bound` | `DescentLemmas.lean` |
| Lemma 13 (`Lemmas/Lemma13.tex:1`) | `lemma13_beta_bound` | `AsyncBounds.lean` |
| Theorem 1 (`5-Convergence.tex:67`) | `theorem1_static_convergence`, `theorem1_static_convergence_of_epochOf` | `Convergence.lean` |
| Theorem 2 (`5-Convergence.tex:202`) | `theorem2_time_varying_convergence`, `theorem2_time_varying_convergence_blocks` | `Convergence.lean` |
| Theorem 3 (`5-Convergence.tex:298`) | `theorem3_asymptotic_tracking` | `AsymptoticConvergence.lean` |
| Theorem 4 (`5-Convergence.tex:365`) | `theorem4_finite_horizon_operations` | `AsymptoticConvergence.lean` |
| Corollary 1 (`5-Convergence.tex:409`) | `corollary1_infinite_horizon_operations` | `AsymptoticConvergence.lean` |

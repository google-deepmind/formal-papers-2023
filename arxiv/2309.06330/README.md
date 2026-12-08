# Formalization of `arXiv:2309.06330`: *Decentralized Constraint-Coupled Optimization with Inexact Oracle*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Decentralized Constraint-Coupled Optimization with Inexact Oracle*
- **Author(s)**: Jingwang Li, Housheng Su
- **Copyright**: Copyright © 2023 Jingwang Li, Housheng Su (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.06330 (`arXiv:2309.06330`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Verification Scope

This directory provides a `sorry`-free Lean 4 formalization of the mathematical definitions, assumptions, algorithms (Algorithm 1 for iDDGT and Algorithm 2 for Nesterov's AGD), Lemmas 1–8, and main linear-convergence theorem (Theorem 1) of `iDDGT.tex` (`arXiv:2309.06330v3`), strictly inside `namespace Papers.arxiv_2309_06330`.

All declarations are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems, zero conjecture axioms, and zero `sorry`s. In accordance with `iDDGT.tex`, the non-mathematical empirical plot section (Section V, Numerical Experiments; `figures/expt1.pdf` and `figures/expt2.pdf` are absent from the arXiv TeX source bundle) and Section VI (Conclusion) are not part of the mathematical theorem inventory.

Several mathematical discrepancies in `arXiv:2309.06330v3` were detected during formalization; for each one, `Papers.arxiv_2309_06330` includes both an explicit counterexample theorem against the literal text and a sharp repaired theorem. See [Formalization Notes](#formalization-notes) for details:

- Spectral-gap equation (labeled `sigma` in `iDDGT.tex:670-672`, referenced as `eq:sigma` in Lean declaration names): repaired from `(0, 1)` to `[0, 1)` (`consensusCoeff_mem_Ico`, `consensusCoeff_mem_Ioo`), with counterexample `eq_sigma_open_interval_counterexample`.
- Lemma 4 (`contraction`): repaired from `(0, 1)` to `[0, 1)` (`contraction`), with counterexample `contraction_open_interval_counterexample`.
- Lemma 7 (`key_lemma`): repaired to include `‖x^0 - x^*(λ^0)‖ ≤ δ^0` (`λ^{-1} := λ^0 = 0`) and the unique column-space dual optimum `λ^*_c = dualOptCol f A b` (`key_lemma`), with counterexamples `key_lemma_missing_init_error_counterexample` and `key_lemma_arbitrary_dual_opt_counterexample`.
- Remark & Lemma 8 (`inner_iteration`): repaired to include `+ A_i^⊤ λ_i^k` (`innerSubGrad`) and formulated as a sufficient iteration bound covering both `μ_i < l_i` and `μ_i = l_i` (`grad_norm_stopping_sufficient`, `inner_iteration`, `inner_iteration_stacked`), with counterexamples `inner_iteration_missing_dual_term_counterexample` and `inner_iteration_false_necessity_counterexample`.
- Theorem 1 (`main_theorem`): repaired the step-size condition from $\max$ to $\min$ (`main_theorem`, `main_theorem_agd`), proved without assuming irreducibility of `M` (`perronRoot_iddgtMatrix_lt`), with counterexamples `main_theorem_max_divergence_counterexample` and `iddgtMatrix_not_isIrreducible_completeConsensus`, plus the joint non-vacuity witness `main_theorem_nonvacuity_witness` over the non-symmetric directed graph `Matrix.lazyDirectedCycleFin3` with heterogeneous `μ ≠ l`, rank-deficient `A`, nonzero `b`, and `Nat.ceil` AGD schedules.

Tacit regularity hypotheses from the problem setup (`globalCouplingCLM A ≠ 0` matching nonzero coupling, `IsCoupledProblemFeasible A b` stated at `iDDGT.tex:517`, and `∀ i, NeZero (d i)` so `ℝ^{d_i}` is nontrivial) are explicit parameters where required.

## Module Map

- [`Papers/arxiv_2309_06330/`](Papers/arxiv_2309_06330/) — root export importing all paper modules.
- [`Prelims.lean`](Papers/arxiv_2309_06330/Prelims.lean) — stacked Hilbert spaces (`StackedX`, `StackedZ`), operators (`localCLM`, `globalCouplingCLM`, `blockDiagCLM`), singular-value quantities (`sigmaMaxA`, `sigmaMinA`, `sigmaMaxBoldA`), Lemma 1 (`convex_property`), Lemma 2 (`average_vec`/`average_frobenius`/`average_spectral`), Assumption 2 (`IsValidMixingMatrix`), `consensusCoeff`, the spectral-gap equation labeled `sigma` (`consensusCoeff_mem_Ico`, `consensusCoeff_mem_Ioo`, `eq_sigma_open_interval_counterexample`), and Lemma 5 (`consensus`/`consensus_lifted`).
- [`DualProblem.lean`](Papers/arxiv_2309_06330/DualProblem.lean) — formulation `(P1)-(P3)`, Assumption 1 (`AgentSmoothStrongConvex`), `muMin`, `lMax`, dual objective `dualObj`/`localDualObj`, primal recoveries `primalBlockOpt`/`primalFullOpt`/`primalOptOfLam`, Lemma 3 (`dual_property`), unique column-space dual solution `dualOptCol`, `primalOpt`, and `starProjection_eq_dualOptCol`.
- [`DualAscent.lean`](Papers/arxiv_2309_06330/DualAscent.lean) — Dual Ascent (`dualAscentStep`, `dualAscentIter`, `dualAscentRate`), Bubeck Lemma 3.11 coercivity identity, Lemma 4 (`contraction_step`, `contraction`), and `contraction_open_interval_counterexample`.
- [`KeyLMI.lean`](Papers/arxiv_2309_06330/KeyLMI.lean) — iDDGT updates (Algorithm 1: `iddgtZUpdate`, `iddgtLamUpdate`, `IsIDDGTSeq`), Lemma 6 (`average_z`), gain matrices `iddgtMatrix` (`M`) and `iddgtInputMatrix` (`H`), error vectors `iddgtErrorVec` (`ζ^k`) and `iddgtInexactVec` (`ξ^k`), Lemma 7 (`key_lemma_step`, `key_lemma`), and counterexamples `key_lemma_missing_init_error_counterexample` and `key_lemma_arbitrary_dual_opt_counterexample`.
- [`AlgorithmAndAGD.lean`](Papers/arxiv_2309_06330/AlgorithmAndAGD.lean) — local inner subproblem (`innerSubObj`, `innerSubGrad`), `inner_error_i_implies_inner_error`, `grad_norm_stopping_sufficient`, Nesterov AGD (Algorithm 2: `agdBeta`, `agdIter`, `agdExtrap`, `agdIter_recurrence`), Lemma 8 (`inner_iteration`, `inner_iteration_stacked`), and counterexamples `inner_iteration_missing_dual_term_counterexample` and `inner_iteration_false_necessity_counterexample`.
- [`MainConvergence.lean`](Papers/arxiv_2309_06330/MainConvergence.lean) — Perron-root bound `perronRoot_iddgtMatrix_lt` via explicit positive sub-eigenvector `M v < iddgtRate • v`, repaired Theorem 1 (`main_theorem`), and end-to-end AGD-coupled convergence (`main_theorem_agd`).
- [`CounterexamplesAndWitness.lean`](Papers/arxiv_2309_06330/CounterexamplesAndWitness.lean) — `iddgtMatrix_not_isIrreducible_completeConsensus`, `main_theorem_max_divergence_counterexample`, and joint non-vacuity witness `main_theorem_nonvacuity_witness`.

## Formalization Notes

This section logs mathematical discrepancies in the compiled source `iDDGT.tex` (`arXiv:2309.06330v3`, Jingwang Li and Housheng Su, *Decentralized Constraint-Coupled Optimization with Inexact Oracle*) together with their verified Lean 4 counterexamples and sharp mathematical repairs in `Papers.arxiv_2309_06330`.

1. **Consensus contraction coefficient range in the spectral-gap equation (labeled `sigma` in `iDDGT.tex:670-672`, referenced as `eq:sigma` in Lean declaration names; `arXiv:2309.06330v3`)**
   - **Original claim**: Under Assumption 2, $\sigma = \|W - \frac{1}{n}\mathbf{1}\mathbf{1}^\top\|_2 \in (0, 1)$.
   - **Discrepancy**: For any $n \ge 1$, the complete-consensus mixing matrix $W = \frac{1}{n}\mathbf{1}\mathbf{1}^\top$ is primitive, doubly stochastic, and has positive diagonal entries $1/n > 0$, yet $\sigma = 0 \notin (0, 1)$.
   - **Formalized counterexample and repair**: `Papers.arxiv_2309_06330.eq_sigma_open_interval_counterexample` (`Papers/arxiv_2309_06330/Prelims.lean`) gives $n = 2$, $W = \frac{1}{2}\mathbf{1}\mathbf{1}^\top$ with `consensusCoeff W = 0`. The sharp statement `consensusCoeff_mem_Ico` proves $\sigma \in [0, 1)$, and `consensusCoeff_mem_Ioo` proves $\sigma \in (0, 1)$ whenever $W \neq \frac{1}{n}\mathbf{1}\mathbf{1}^\top$.

2. **Contraction factor interval in Lemma 4 (`iDDGT.tex:610-616`, `arXiv:2309.06330v3`)**
   - **Original claim**: Under Assumption 1, $\lambda^0 = 0$, and $0 < \alpha < 2\mu/\overline{\sigma}^2(A)$, the dual ascent contraction rate $\eta = \max\{|1 - \alpha\overline{\sigma}^2(A)/\mu|, |1 - \alpha\underline{\sigma}^2(A)/l|\}$ satisfies $\eta \in (0, 1)$.
   - **Discrepancy**: At exact step size $\alpha = 1$ with $n = 1$, $p = 1$, $f_0(x) = \|x\|^2/2$ ($\mu_0 = l_0 = 1$), $A_0 = I_1$, and $b = 0$, all hypotheses hold ($0 < \alpha = 1 < 2$), yet $\eta = 0 \notin (0, 1)$. In addition, `iDDGT.tex:978-980` omits the square on $\|\nabla\phi(\lambda^k) - \nabla\phi(\lambda^*_c)\|$ in display lines of the proof.
   - **Formalized counterexample and repair**: `Papers.arxiv_2309_06330.contraction_open_interval_counterexample` and repaired `Papers.arxiv_2309_06330.contraction` (`Papers/arxiv_2309_06330/DualAscent.lean`) with $\eta \in [0, 1)$.

3. **Initial error bound and dual optimum selection in Lemma 7 (`iDDGT.tex:697-732`, `arXiv:2309.06330v3`)**
   - **Original claim**: Assuming Assumptions 1 and 2, $\boldsymbol{\lambda}^0 = 0$, $0 < \beta < 2n\mu/\overline{\sigma}^2(A)$, and $\|x^{k+1} - x^*(\boldsymbol{\lambda}^k)\| \le \delta^{k+1}$ for all $k \ge 0$, the LMI $\zeta^k \le M^k \zeta^0 + \sum_{i=0}^{k-1} M^{k-1-i} H \xi^i$ holds for all $k \ge 1$ with $\zeta^k_3 = \sqrt{n}\|\bar{\lambda}^k - \lambda^*\|$.
   - **Discrepancies**:
     1. *Missing initial error bound*: At $k = 0$ (`iDDGT.tex:1012-1017`), bounding $\|x^1 - x^0\|$ requires $\|x^0 - x^*(\boldsymbol{\lambda}^{-1})\| \le \delta^0$ (with $\boldsymbol{\lambda}^{-1} := \boldsymbol{\lambda}^0 = 0$), which is not implied by $\|x^{k+1} - x^*(\boldsymbol{\lambda}^k)\| \le \delta^{k+1}$ for $k \ge 0$.
     2. *Arbitrary $\lambda^*$ vs. unique column-space optimum $\lambda^*_c$*: When $A$ does not have full row rank, a global dual maximizer $\lambda^*$ need not lie in $\operatorname{Col}(A)$, so $\bar{\lambda}^k - \lambda^*$ has a non-contracting component in $\operatorname{ker}(A^\top)$ and violates row $3$ of the LMI.
   - **Formalized counterexamples and repair**: `Papers.arxiv_2309_06330.key_lemma_missing_init_error_counterexample` ($n = 2$, $x^0 = ([1], [-1])$, $x^{k+1} = 0$, $\delta^k = 0$ yields $\zeta^1_0 = \sqrt{2} > 0 = (M\zeta^0 + H\xi^0)_0$) and `Papers.arxiv_2309_06330.key_lemma_arbitrary_dual_opt_counterexample` ($A_0 = [[1], [0]]$, $\lambda^* = (0, 1) \in \operatorname{ker}(A^\top)$ yields $1 = \zeta^1_3 > 1/2 = (M\zeta^0 + H\xi^0)_3$). The repaired theorem `Papers.arxiv_2309_06330.key_lemma` (`Papers/arxiv_2309_06330/KeyLMI.lean`) adds $\|x^0 - x^*(\boldsymbol{\lambda}^0)\| \le \delta^0$ and uses `dualOptCol f A b` ($\lambda^*_c$).

4. **Missing dual gradient term and false necessity direction in the Remark (`iDDGT.tex:767, 771`) and Lemma 8 (`iDDGT.tex:776-778`, `arXiv:2309.06330v3`)**
   - **Original claims**: The stopping rule (`iDDGT.tex:771`) writes $\|\nabla f(x_i^{k+1}) + A_i^\top \lambda_i^k\| \le \mu \delta^{k+1}/\sqrt{n}$ (with $\nabla f$ for $\nabla f_i$), while Lemma 8 (`iDDGT.tex:777`) states that AGD *requires at least* $\sqrt{l_i/\mu_i}\ln\bigl(n(l_i+\mu_i)\|\nabla f_i(x_i^{k+1,0})\|^2 / ((\delta^{k+1})^2\mu^3)\bigr)$ inner iterations to guarantee $\|x^{k+1} - x^*(\boldsymbol{\lambda}^k)\| \le \delta^{k+1}$.
   - **Discrepancies**:
     1. *Missing dual term*: The local objective is $F_i^k(x_i) = f_i(x_i) + (\lambda_i^k)^\top(A_i x_i - \frac{1}{n}b)$, whose gradient at $x_i^{k+1,0}$ is $\nabla F_i^k(x_i^{k+1,0}) = \nabla f_i(x_i^{k+1,0}) + A_i^\top \lambda_i^k$, not $\nabla f_i(x_i^{k+1,0})$. When $\nabla f_i(x_i^{k+1,0}) \neq 0$ is small compared to $A_i^\top \lambda_i^k$ (e.g., $x_0^{k+1,0} = [1]$, $\lambda_0^k = [100]$, $\mu_0 = 1$, $l_0 = 2$, $\delta^{k+1} = 1$), the literal formula gives $\sqrt{2}\ln 3 < 2$, yet $T = 2$ inner AGD iterations still leave $\|x_0^2 - x_0^*(\lambda_0^k)\| > 20 > 1$.
     2. *Sufficiency vs. necessity*: The logarithmic count is an upper bound on the *sufficient* number of AGD iterations, not a lower bound on the *required* iterations. When $\mu_i = l_i$ (e.g., isotropic quadratic $f_0(x) = \|x\|^2/2$), AGD finds the exact minimizer in $T = 1$ step even when the logarithmic threshold exceeds $1$.
   - **Formalized counterexamples and repair**: `Papers.arxiv_2309_06330.inner_iteration_missing_dual_term_counterexample` and `Papers.arxiv_2309_06330.inner_iteration_false_necessity_counterexample`, together with repaired sufficient theorems `grad_norm_stopping_sufficient`, `inner_iteration`, and `inner_iteration_stacked` (`Papers/arxiv_2309_06330/AlgorithmAndAGD.lean`).

5. **Step-size condition $\max$ vs. $\min$ in Theorem 1 (`iDDGT.tex:784-786`, `arXiv:2309.06330v3`)**
   - **Original claim**: Convergence holds under
     $$0 < \beta < \max\left\{\frac{\mu}{\overline{\sigma}^2(\mathbf{A})},\ \frac{(1-\sigma)^2\underline{\sigma}^2(A)\mu^2}{16\overline{\sigma}^4(\mathbf{A})nl}\right\}.$$
   - **Discrepancy**: The proof (`iDDGT.tex:832, 851-870`) requires **both** bounds simultaneously, so the step-size condition must use **$\min$** rather than $\max$. Under the literal $\max$ bound with $n = 2$, $f_i(x) = \|x\|^2/2$, $A_i = I_1$, $b = 0$, $W = \begin{pmatrix}0.01 & 0.99\\ 0.99 & 0.01\end{pmatrix}$ ($\sigma = 0.98$), $\delta^k = 4 \cdot 2^{-k}$, and $\beta = 0.99 < \max(1, 0.000025) = 1$, the iDDGT iterates diverge unboundedly ($\|x^k - x^*\| \to \infty$), with $Q(q_{k+2}, q_{k+1}) = 1.9306^k Q(q_2, q_1)$ for $Q(u, v) = u^2 + 0.9898\,uv + 1.9306\,v^2$.
   - **Formalized counterexample and repair**: `Papers.arxiv_2309_06330.main_theorem_max_divergence_counterexample` (`Papers/arxiv_2309_06330/CounterexamplesAndWitness.lean`) and repaired `Papers.arxiv_2309_06330.main_theorem` (`Papers/arxiv_2309_06330/MainConvergence.lean`).

6. **False irreducibility claim and minor proof typos in the proof of Theorem 1 (`iDDGT.tex:798, 812-813`, `arXiv:2309.06330v3`)**
   - **Original claims**: Line `798` asserts that the $4 \times 4$ matrix $M$ is nonnegative and irreducible under Assumption 2; lines `812-813` write $\mathcal{O}(\max(\rho(M), \beta)^k)$ for the dual consensus and tracking errors.
   - **Discrepancies**:
     1. When $W = \frac{1}{n}\mathbf{1}\mathbf{1}^\top$, $\sigma = 0$ and the second row of $M$ is identically zero, so $M$ is reducible. The Perron-root upper bound $\rho(M) < \hat{x}$ remains true without irreducibility because $M$ is entrywise nonnegative and admits a strictly positive sub-eigenvector $M v < \hat{x} v$.
     2. Lines `812-813` have a typo $\max(\rho(M), \beta)^k$ where $\gamma$ (from $\xi^i = \gamma^i \xi^0$), not $\beta$, is the forcing decay factor, as written correctly at line `821`.
   - **Formalized counterexample and repair**: `Papers.arxiv_2309_06330.iddgtMatrix_not_isIrreducible_completeConsensus` (`Papers/arxiv_2309_06330/CounterexamplesAndWitness.lean`) and the irreducibility-free Perron-root bound `perronRoot_iddgtMatrix_lt` via `Matrix.perronRoot_lt_of_exists_pos_mulVec_lt` (`Papers/arxiv_2309_06330/MainConvergence.lean`).

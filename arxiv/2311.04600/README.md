# ALCOR: Deep Learning Resource Allocator with Dynamic User Utility Demands (`arXiv:2311.04600v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, Lipschitz analysis, stochastic non-monotone variational inclusion convergence theorem, and asymptotic rate analysis from:

> Pourya Behmandpoor, Mark Eisen, Panagiotis Patrinos, Marc Moonen, *"A Deep Learning Based Resource Allocator for Communication Networks with Dynamic User Utility Demands"*, `arXiv:2311.04600v3` (accepted / published in *IEEE Transactions on Wireless Communications*, DOI: `10.1109/TWC.2025.3592774`).

## Formalization Notes

All discrepancies listed below refer strictly to the compiled TeX of `arXiv:2311.04600v3` (*"A Deep Learning Based Resource Allocator for Communication Networks with Dynamic User Utility Demands"* by Pourya Behmandpoor, Mark Eisen, Panagiotis Patrinos, and Marc Moonen, stopping at `\end{document}` in `alcor.tex`). Every statement discrepancy is accompanied by a verified counterexample under standard Lean axioms in [`ErrataCounterexamples.lean`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) and a repaired formalization across the main modules.

### 1. Indicator Value Outside $\mathbb{R}_+^N$ and Inclusion Operator Sign
- **Source location**: `TeX/Text/appendix/notation.tex:45,48` (`eq:timesharing:inclusion`); `TeX/Text/appendix/conv.tex:180`.
- **Compiled statement**: Defines $\varphi(\bm{\lambda}) = 0$ if $\bm{\lambda} \in \mathbb{R}_+^N$ and $\varphi(\bm{\lambda}) = -\infty$ otherwise, sets $A(\bm{\lambda}) \coloneqq \partial\varphi(\bm{\lambda})$, and defines the inclusion $0 \in T(\bm{\lambda}) \coloneqq F(\bm{\lambda}) + A(\bm{\lambda})$.
- **Note**:
  1. Setting $\varphi = -\infty$ outside $\mathbb{R}_+^N$ makes the convex subdifferential $\partial\varphi(\bm{\lambda})$ empty at every $\bm{\lambda} \in \mathbb{R}_+^N$ for $N \ge 1$ (`erealSubdifferential_literalNegIndicator_empty`).
  2. Even with the intended normal cone $A = N_{\mathbb{R}_+^N}$, the sum $0 \in F(\bm{\lambda}) + N_{\mathbb{R}_+^N}(\bm{\lambda})$ characterizes $F(\bm{\lambda}) \ge \bm{0}$ rather than $F(\bm{\lambda}) \le \bm{0}$ (`zero_mem_literalInclusionOp_iff`), reversing the inequality of (`eq:timesharing`) and contradicting $H(\bm{x}) = \bm{x} + \gamma F(\bm{x})$ in (`eq:H`), the update $\bm{h}^k \in \bm{\lambda}^k + \gamma A(\bm{\lambda}^k)$, and Algorithm 1 (`alg:step:lambda_update`).
- **Counterexamples**: [`erealSubdifferential_literalNegIndicator_empty`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) and [`erratum_literalInclusionOp_counterexample`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) give explicit witnesses showing emptiness of the $-\infty$ subdifferential and showing that on $N = 1$, $F \equiv 1$ belongs to $0 \in F(0) + N_{\mathbb{R}_+^1}(0)$ despite violating $F(0) \le 0$, whereas $F' \equiv -1$ satisfies feasibility and complementarity at $0$ yet has $0 \notin F'(0) + N_{\mathbb{R}_+^1}(0)$.
- **Formalization**: Formalized with the standard convex indicator $\varphi = \iota_{\mathbb{R}_+^N}$ ($0$ on $\mathbb{R}_+^N$ and $+\infty$ outside) so $A = N_{\mathbb{R}_+^N}$, and $T(\bm{\lambda}) \coloneqq -F(\bm{\lambda}) + N_{\mathbb{R}_+^N}(\bm{\lambda})$ (`inclusionOp`), matching `zero_mem_inclusionOp_iff` and `resolvent_mem_inclusionOp`.

### 2. Sign of the Initial Residual in Theorem `thm:conv` (`eq:conv`)
- **Source location**: `TeX/Text/appendix/conv.tex:14,173,185` (`eq:conv`, `eq:descent:proof`).
- **Compiled statement**: The initial Lyapunov residual term in the numerator of (`eq:conv`) is written as $\mathcal{A}\|\bm{h}^{-1} - \bar{\bm{\lambda}}^{-1} + \gamma F(\bar{\bm{\lambda}}^{-1})\|^2$.
- **Note**: In (`eq:lyapunov`), $\mathcal{U}_0 = \|\bar{\bm{\lambda}}^0 - \bm{\lambda}^\star\|^2 + \mathcal{A}_0 \|\bm{h}^{-1} - H(\bar{\bm{\lambda}}^{-1})\|^2 + \mathcal{B}_0 \|\bar{\bm{\lambda}}^0 - \bar{\bm{\lambda}}^{-1}\|^2$. Since $H(\bm{x}) = \bm{x} + \gamma F(\bm{x})$ (`eq:H`), the residual is $\bm{h}^{-1} - H(\bar{\bm{\lambda}}^{-1}) = \bm{h}^{-1} - \bar{\bm{\lambda}}^{-1} - \gamma F(\bar{\bm{\lambda}}^{-1})$ (with a minus sign before $\gamma F$).
- **Counterexample**: [`erratum_initial_residual_sign_counterexample`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) constructs an $N = 1$ deterministic instance ($K = 0$, $\bar{\lambda}^0 = 0$, $h^0 = 1$, $F \equiv -1$, $\gamma = 1$, $\alpha = 1/4$, $\sigma = 0$, $\rho = 0$) satisfying all theorem hypotheses where the literal $+\gamma F$ right-hand side evaluates to $0$ while $\min_{k \le 0} \mathbb{E}[\mathrm{dist}(0, T(\lambda^k))^2] = 1$.
- **Formalization**: `alcor_subsequential_convergence` and `alcor_subsequential_convergence_detInit` use $\|\bm{h}^{-1} - \bar{\bm{\lambda}}^{-1} - \gamma F(\bar{\bm{\lambda}}^{-1})\|^2$.
- **Initialization indexing note**: `TeX/Alg/algCentralized_pro.tex:7` prints $\bm{h}^0$ in `Initialize` even though Step 3 (`alg:step:2`) defines $\bm{h}^0$ using $\bm{h}^{-1}$; `TeX/Text/appendix/conv.tex:173-176` uses $\bm{h}^{-1}$ and $\bar{\bm{\lambda}}^{-1} = \bar{\bm{\lambda}}^0$. Our recursion takes initial iterates `(barLamInit, hInit)` matching $\bar{\bm{\lambda}}^0 = \bar{\bm{\lambda}}^{-1}$ and $\bm{h}^{-1}$.

### 3. Orthant-Only Hypotheses for `ass:mappings:1` and `ass:mappings:4`
- **Source location**: `TeX/Text/appendix/notation.tex:60,68` (`ass:mappings:1`, `ass:mappings:4`).
- **Compiled statement**: Assumption `ass:mappings:1` restricts Lipschitzness of $F$ to $\bm{\lambda}, \bm{\lambda}' \in \mathbb{R}_+^N$, and Assumption `ass:mappings:4` restricts the bounded-variance condition to $\bm{\lambda} \in \mathbb{R}_+^N$.
- **Note**: The base iterate update $\bar{\bm{\lambda}}^{k+1} = \bar{\bm{\lambda}}^k - \alpha_k (\bm{h}^k - \bm{\lambda}^k - \gamma \hat{\bar{F}}(\mathbb{H}_\xi^k))$ (`alg:step:lambda_update`) is unprojected and can leave $\mathbb{R}_+^N$ (as noted in `TeX/Text/algorithm.tex:11`), and the convergence proof applies both Lipschitz continuity (`eq:u:2`) and the stochastic oracle properties (`eq:u:1`–`eq:u:2`, `eq:minibatchvar`) at $\bar{\bm{\lambda}}^k$.
- **Counterexample**: [`erratum_orthant_only_lipschitz_counterexample`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) constructs an $N = 1$ deterministic system ($\sigma = 0$ everywhere, $\gamma = 1$, $\alpha = 1/16$, $\bar{\lambda}^0 = 0$, $h^0 = 40$) where $F$ is $(1/20)$-Lipschitz on $\mathbb{R}_+^1$ and satisfies WMVI with $\rho = 0$ at $\lambda^\star = 1$, yet $\bar{\lambda}^1 = -1/16 \notin \mathbb{R}_+^1$ and (`eq:conv`) fails at $K = 10^7$.
- **Formalization**: The convergence theorems require Lipschitzness of $F$ on $\mathbb{R}^N$ together with conditional unbiasedness and bounded variance along both $\bar{\bm{\lambda}}^k$ and $\bm{\lambda}^k$. Notably, using clamped probabilities $\bm{\kappa}(\max\{\bm{0}, \bm{\lambda}\})$ (`clampedKappaMap`, implementing the clamping note in `TeX/Text/algorithm.tex:11`) yields a globally Lipschitz operator $F(\max\{\bm{0}, \bm{\lambda}\})$ on all of $\mathbb{R}^N$ (`timeSharingOp_clamped_lipschitz`).

### 4. Asymptotic Convergence Rate in Scenario 2 of Remark `rem:rate`
- **Source location**: `TeX/Text/appendix/conv.tex:198-212` (`rem:rate`, second bullet).
- **Compiled statement**: Claims $\min_{k \in \{0,\dots,K\}} \mathbb{E}[\mathrm{dist}(0, T(\bm{\lambda}^k))^2] \le \mathcal{O}(1 / \sqrt{K})$ for diminishing stepsize $\alpha_k = \alpha_0 / \sqrt{1 + \tilde{\alpha} k}$ and increasing batch size $B_k = 1 + \sqrt{k}$.
- **Note**: In (`eq:conv`), the third numerator term carries $\alpha_k$ linearly ($2 \bar{\alpha} \alpha_k \gamma^4 L_F^2 \mathcal{A} \sigma^2 / B_k$, because the stochastic oracle depends on $\bar{\bm{\lambda}}^k$ and its difference against $F(\bar{\bm{\lambda}}^{k-1})$ incurs $L_F$), rather than $\alpha_k^2$. For $\alpha_k = \Theta((k+1)^{-1/2})$ and $B_k = 1 + \sqrt{k} = \Theta((k+1)^{1/2})$, we have $\alpha_k / B_k = \Theta((k+1)^{-1})$, whose sum up to $K$ is $\Theta(\log K)$, while $\sum_{\ell=0}^K \alpha_\ell = \Theta(\sqrt{K})$. Therefore, whenever $L_F > 0$ and $\sigma > 0$ (and $\bar{\alpha}, A, \gamma, \bar{\mu}, \alpha_0, \tilde{\alpha} > 0$), the (`eq:conv`) bound decays as $\Theta(\log K / \sqrt{K})$ rather than $\mathcal{O}(1 / \sqrt{K})$.
- **Counterexamples**: [`alcorConvRHS_diminishing_not_isBigO_inv_sqrt`](Papers/arxiv_2311_04600/ConvergenceRates.lean) proves this generally for arbitrary positive parameters, and [`erratum_diminishing_sqrtBatch_rate_counterexample`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) gives a concrete parameter instantiation satisfying $\bar{\mu} > 0$ where the (`eq:conv`) bound is $\mathcal{O}(\log(K+2)/\sqrt{K+1})$ yet strictly not $\mathcal{O}(1/\sqrt{K+1})$.
- **Repairs / Sharp Characterization**:
  - Under $B_k = 1 + \sqrt{k}$, [`alcor_diminishing_sqrtBatch_convergence_log_sqrt_isBigO`](Papers/arxiv_2311_04600/ConvergenceRates.lean) establishes the sharp $\mathcal{O}(\log(K+2)/\sqrt{K+1})$ bound, and [`alcorConvRHS_diminishing_sqrt_of_zero_lip_or_noise`](Papers/arxiv_2311_04600/ConvergenceRates.lean) recovers $\mathcal{O}(1/\sqrt{K+1})$ when $L_F = 0$ or $\sigma = 0$.
  - Increasing the batch growth slightly to $B_k \ge (1 + k)^{(1 + \delta)/2}$ for any $\delta > 0$ (for example $B_k = 1 + k$) restores the exact $\mathcal{O}(1 / \sqrt{K})$ convergence rate (`alcor_diminishing_powerBatch_convergence_isBigO`, `alcorConvRHS_diminishing_linear_batch_isBigO`).
  - Minor integral-batch note for Scenario 1 (`rem:rate`, line 205): literal $B_k = \sqrt{K}$ vanishes at $K = 0$; taking $B_k = \lceil \sqrt{K + 1} \rceil$ ensures $B_k \in \mathbb{N}_{\ge 1}$ while preserving $\mathcal{O}(1 / \sqrt{K})$ (`alcor_fixed_stepsize_convergence_isBigO`).

### Minor Notation Notes
- **`Q` expression in `TeX/Text/appendix/conv.tex:17` vs `158`**: Line 17 defines $Q \coloneqq \gamma^2 \mathcal{A} + \gamma^2 \alpha^{\max}(\mathcal{A}/3 + \gamma^2)$, whereas line 158 defines $Q \coloneqq \gamma^2 \mathcal{A} + \gamma^2 \alpha^{\max}(\epsilon_1 + \Delta / \epsilon_2) + \gamma^2$. With $\epsilon_1 = 1 / (\sqrt{\alpha^{\max}}(1-\gamma L_F)^2)$ and $\epsilon_2 = \sqrt{\alpha^{\max}}$, line 158 evaluates directly to $\gamma^2 \mathcal{A} + \gamma^2 \alpha^{\max}(\mathcal{A}/3 + \gamma^2)$, so both expressions are equal (`alcorQ`).
- **Probability clamping in `TeX/Text/algorithm.tex:11`**: Assigning $\bar{\kappa}_i^{k+1} = 0$ only when $\bar{\kappa}_i^{k+1} < 0$ can fail if negative $\bar{\lambda}_\ell^{k+1}$ makes the denominator $\max_\ell \{1 + \bar{\lambda}_\ell^{k+1}\} \le 0$ or allows ratios $> 1$ when signs are mixed; clamping $\bar{\lambda}$ coordinatewise at $0$ via `clampedKappaMap` (`\kappa_i(\max\{\bm{0}, \bar{\bm{\lambda}}\})`) keeps all probabilities in $(0, 1]$ (`clampedKappaMap_mem_Icc`).

## Source & Attribution

- **Title**: *A Deep Learning Based Resource Allocator for Communication Networks with Dynamic User Utility Demands*
- **Author(s)**: Pourya Behmandpoor, Mark Eisen, Panagiotis Patrinos, Marc Moonen
- **Copyright**: Copyright © 2023 IEEE / the author(s) (see `TeX/Preamble.tex`, lines 127–128)
- **Source**: https://arxiv.org/abs/2311.04600 (`arXiv:2311.04600v3`); DOI: https://doi.org/10.1109/TWC.2025.3592774; arXiv eess.SP (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. Mathematical statements and proofs were translated and formalized in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live strictly in `namespace Papers.arxiv_2311_04600` and compile with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorem axioms or conjecture assumptions.

Four statement discrepancies in the compiled TeX of `arXiv:2311.04600v3` (indicator/inclusion sign, initial residual sign in `eq:conv`, orthant-only restriction of Lipschitz/bounded-variance assumptions despite unprojected iterates, and the $\Theta(\log K / \sqrt{K})$ vs $\mathcal{O}(1/\sqrt{K})$ rate in Scenario 2 of Remark `rem:rate`) are proved via explicit counterexamples in [`ErrataCounterexamples.lean`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean), repaired in the main theorems, and documented in [Formalization Notes](#formalization-notes). Experimental plots, DNN architectures/training heuristics, and qualitative wireless simulation discussions in Sections IV–V are empirical/narrative content outside formal theorem scope (while the Shannon data-rate utility `eq:data_rate` is formalized and verified in [`NonVacuity.lean`](Papers/arxiv_2311_04600/NonVacuity.lean)).

## Module Map

| Module | Summary |
|:--- |:--- |
| [`Papers/arxiv_2311_04600/`](Papers/arxiv_2311_04600/) | Top-level umbrella importing all 8 submodules |
| [`Defs.lean`](Papers/arxiv_2311_04600/Defs.lean) | USV embedding, `shannonDataRate`, `usvMeasure`, `kappaMap`, `clampedKappaMap`, `timeSharingOp`, `inclusionOp`, `SatisfiesWMVI`, `alcorTuple`, `alcor_coordinatewise_decoupling`, and constants `alcorA`, `alcorMuBar`, `alcorQ` |
| [`WassersteinLipschitz.lean`](Papers/arxiv_2311_04600/WassersteinLipschitz.lean) | Product Bernoulli measure properties (`usvMeasure_eq_map_pi_bernoulli`, `integral_usvMeasure_coord`), 1-Wasserstein Lipschitz bound (`wassersteinEDist_usvMeasure_le`), `kappaMap_lipschitzOn`, and Lemma `lem:sufficientAss` (`timeSharingOp_lipschitzOn`, `exists_c_timeSharingOp_lipschitzOn`, `timeSharingOp_clamped_lipschitz`) |
| [`OneStepBounds.lean`](Papers/arxiv_2311_04600/OneStepBounds.lean) | Young's inequality (`norm_sub_sq_le_young`), pointwise and conditional one-step inner product bounds (`lem:onestep_bounding`), `L²` closure and filtration adaptedness (`alcor_stronglyMeasurable_and_memLp`), minibatch variance reduction (`minibatch_variance_bound`, `eq:minibatchvar`), and intermediate bounds (`eq:onestep`, `eq:u:1`, `eq:u:2`, `eq:onestep_lastterm`, `eq:lyapunov_lastterm`) |
| [`RateSums.lean`](Papers/arxiv_2311_04600/RateSums.lean) | Convergence bound right-hand side `alcorConvRHS`/`alcorConvBound` (`eq:conv`) and discrete summation bounds for fixed, diminishing `1/√(1 + α̃k)`, `1 + √k`, and `(1 + k)^((1+δ)/2)` schedules |
| [`Convergence.lean`](Papers/arxiv_2311_04600/Convergence.lean) | Exact coordinate formula `infDist_zero_inclusionOp_sq_eq`, expected Lyapunov descent (`eq:lyapunov`, `eq:descent:final`), telescoping (`eq:descent:proof`), and main subsequential convergence theorems (`alcor_subsequential_convergence`, `alcor_subsequential_convergence_detInit`, `alcor_subsequential_convergence_minibatch`) |
| [`ConvergenceRates.lean`](Papers/arxiv_2311_04600/ConvergenceRates.lean) | Scenario 1 $\mathcal{O}(1/\sqrt{K})$ bounds (`alcor_fixed_stepsize_convergence_isBigO`), Scenario 2 sharp $\mathcal{O}(\log K / \sqrt{K})$ bound (`alcor_diminishing_sqrtBatch_convergence_log_sqrt_isBigO`), zero-noise/Lipschitz $\mathcal{O}(1/\sqrt{K})$ special case, non-$\mathcal{O}(1/\sqrt{K})$ lower bound (`alcorConvRHS_diminishing_not_isBigO_inv_sqrt`), and repaired power-batch $\mathcal{O}(1/\sqrt{K})$ rate (`alcor_diminishing_powerBatch_convergence_isBigO`) |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2311_04600/ErrataCounterexamples.lean) | Explicit counterexamples under standard Lean axioms for all four discrepancies in `## Formalization Notes` |
| [`NonVacuity.lean`](Papers/arxiv_2311_04600/NonVacuity.lean) | Concrete `N = 2` joint non-vacuity witnesses: `wireless_N2_nonvacuity` (Shannon interference channel) and `stochastic_nonmonotone_N2_nonvacuity` (`ρ = -1/20 < 0`, `L_F = 1/25 > 0`, `σ = 1 > 0`, `B = 2` on a 256-point probability space) |

## Source-to-Lean Correspondence

| Compiled TeX Source | Lean Declaration(s) |
|:--- |:--- |
| Definition `def:TSV`, Eq. `eq:kappa` (`problemFormulation.tex:4-13`) | `usvVec`, `bernoulliWeight`, `usvMeasure`, `integral_usvMeasure_coord`, `usvMeasure_eq_map_pi_bernoulli` |
| Eq. `eq:URA`, Eq. `eq:data_rate` (`URA.tex:7,22-25`, `simulation.tex:4-7`) | `activeChannel`, `uraResource`, `shannonDataRate`, `shannonDataRate_activeChannel_eq_uraResource` |
| Eq. `eq:F`, Eq. `eq:timesharing`, Eq. `eq:meanF` (`timeSharing.tex:3-27`) | `hatF`, `kappaMap`, `clampedKappaMap`, `timeSharingOp`, `sampleAvgF`, `zero_mem_inclusionOp_iff` |
| Algorithm 1 `alg:centralized` (`TeX/Alg/algCentralized_pro.tex`, `algorithm.tex`) | `alcorTuple`, `alcorBarLam`, `alcorBarLamPrev`, `alcorHPrev`, `alcorH`, `alcorLam` |
| Distributed ALCOR `rem:distributed` (`distributedALCOR.tex:4-7`) | `alcorH_apply`, `alcorLam_apply`, `alcorBarLam_succ_apply`, `alcor_coordinatewise_decoupling` |
| Eq. `eq:distance`, Young's inequality (`appendix/notation.tex:8-14`) | `TauCeti.wassersteinEDist 1`, `norm_sub_sq_le_young` |
| Eq. `eq:timesharing:inclusion` (`appendix/notation.tex:44-54`) | `orthantIndicator`, `orthantSubdiff`, `inclusionOp`, `zero_mem_inclusionOp_iff` (see Note 1) |
| Assumptions `ass:feasibility`, `ass:utility`, `ass:mappings` (`appendix/notation.tex:23-70`) | `SatisfiesWMVI`, hypotheses of `timeSharingOp_lipschitzOn` and `alcor_subsequential_convergence` (see Note 3) |
| Lemma `lem:sufficientAss`, Eq. `eq:distance:xi` (`appendix/notation.tex:75-108`) | `wassersteinEDist_usvMeasure_le`, `kappaMap_lipschitzOn`, `wassersteinEDist_usvMeasure_kappaMap_le`, `timeSharingOp_lipschitzOn`, `timeSharingOp_one_lipschitzOn`, `exists_c_timeSharingOp_lipschitzOn`, `timeSharingOp_clamped_lipschitz` |
| Eq. `eq:H`, `eq:lyapunov`, `eq:onestep`, `eq:u:1`, `eq:u:2`, `eq:minibatchvar`, `eq:onestep_lastterm`, `eq:lyapunov_lastterm`, `eq:descent`, `eq:barmu`, `eq:descent:final`, `eq:descent:proof` (`appendix/conv.tex:21-175`) | `operatorH`, `expectedLyapunov`, `integral_onestep_expand`, `integral_h_sub_H_barLam_bound`, `minibatch_variance_bound`, `integral_h_sub_barH_lam_bound`, `expectedLyapunov_step_descent`, `alcor_weighted_residual_bound` |
| Lemma `lem:onestep_bounding` (`appendix/conv.tex:99-107`) | `onestep_inner_bound_pointwise`, `integral_onestep_inner_bound` |
| Theorem `thm:conv`, Eq. `eq:conv` (`appendix/conv.tex:2-18`) | `alcorA`, `alcorMuBar`, `alcorQ`, `alcor_subsequential_convergence`, `alcor_subsequential_convergence_detInit`, `alcor_subsequential_convergence_minibatch` (see Note 2) |
| Informal Theorem (`convergence.tex:3-5`), Remark `rem:rate` (`appendix/conv.tex:198-212`) | `alcor_fixed_stepsize_convergence_isBigO`, `alcorConvRHS_fixed_stepsize_sqrt_K_isBigO`, `alcor_diminishing_sqrtBatch_convergence_log_sqrt_isBigO`, `alcor_diminishing_powerBatch_convergence_isBigO`, `alcorConvRHS_diminishing_not_isBigO_inv_sqrt` (see Note 4) |

## Verification

Verified on a single frozen commit under Lean `v4.36.0` (`--Werror`):

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2311_04600'
lake exe axioms --module 'Papers.arxiv_2311_04600'
```

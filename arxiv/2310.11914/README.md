# A Connection Between Tempering and Entropic Mirror Descent (`arXiv:2310.11914v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Nicolas Chopin, Francesca R. Crucinio, and Anna Korba,
*A connection between Tempering and Entropic Mirror Descent* (`arXiv:2310.11914v3`), built on
canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers.

## Formalization Notes

All references below are to the compiled LaTeX source `main_arxiv.tex`
of Nicolas Chopin, Francesca R. Crucinio, and Anna Korba, *A connection between Tempering and
Entropic Mirror Descent* (`arXiv:2310.11914v3`).

### 1. Product Index Placement in Proposition 1 (`eq:rate_md`, `main_arxiv.tex:193`)

- **Source statement**: Display `eq:rate_md` (`main_arxiv.tex:193`) writes
  $$C_n^{-1} = \sum_{k=1}^n \prod_{i=1}^k \frac{\gamma_k / \gamma_1}{1 - \gamma_i},$$
  placing $\gamma_k / \gamma_1$ inside $\prod_{i=1}^k$.
- **Note**: Placing $\gamma_k / \gamma_1$ inside the inner product yields
  $\sum_{k=1}^n (\gamma_k / \gamma_1)^k \prod_{i=1}^k (1 - \gamma_i)^{-1}$, which violates the
  claimed upper bound $C_n \le \prod_{k=1}^n (1 - \gamma_k)$ (`main_arxiv.tex:196, 763`) whenever
  $\gamma_k < \gamma_1$.
- **Counterexample**: [`exists_product_index_typo_violation`](Papers/arxiv_2310_11914/MirrorDescentRate.lean) exhibits
  `n = 2`, `γ 1 = 1 / 2`, `γ 2 = 1 / 8`, where the inverse of the literal formula is
  `7 / 15 > 7 / 16 = (1 - γ 1) * (1 - γ 2)`.
- **Formalization**: [`rateCoeffGeneral`](Papers/arxiv_2310_11914/Defs.lean), [`rateCoeffGeneral_le_prod`](Papers/arxiv_2310_11914/MirrorDescentRate.lean),
  and [`prop_rate_md`](Papers/arxiv_2310_11914/MirrorDescentRate.lean) place $\gamma_k / \gamma_1$ outside the product as
  $\sum_{k=1}^n \frac{\gamma_k}{\gamma_1} \prod_{i=1}^k (1 - \gamma_i)^{-1}$, matching Appendix A.2
  (`main_arxiv.tex:724`) and Appendix A.3 (`main_arxiv.tex:763`).

### 2. Missing Step-Size Divergence Hypothesis in Proposition 1 Limit (`main_arxiv.tex:196, 210`)

- **Source statement**: Lines `196` and `210` state that $C_n \le \prod_{k=1}^n (1 - \gamma_k) \to 0$
  and $C_n^{-1} \to \infty$ as $n \to \infty$ for any step-size sequence with $\gamma_n \le 1$ and
  $\mathrm{KL}(\pi \mid \mu_0) < \infty$.
- **Note**: Without the divergence hypothesis $\sum_{k=1}^\infty \gamma_k = \infty$,
  summable step sizes $0 < \gamma_k < 1$ keep $\prod_{k=1}^n (1 - \gamma_k)$ and $C_n$ strictly
  bounded away from $0$, and the entropic mirror descent iterates need not converge to $\pi$.
- **Counterexample**: [`not_tendsto_prod_one_sub_zero_geometric`](Papers/arxiv_2310_11914/TemperingConnections.lean) uses
  $\gamma_k = (1/2)^{k+1} \in (0, 1)$, $\mu_0 = \mathcal{N}(0, 1)$, and $\pi = \mathcal{N}(1, 1)$
  and proves $\prod_{k=1}^n (1 - \gamma_k) \ge 1/2$, `rateCoeffGeneral 1 γ n ≥ 1/4`, and
  $\mathrm{KL}(\mu_n \mid \pi) \ge 1/8$ for every $n \ge 1$.
- **Formalization**: [`tendsto_prod_one_sub_zero_of_not_summable`](Papers/arxiv_2310_11914/TemperingConnections.lean)
  and [`tendsto_rateCoeffGeneral_zero_of_not_summable`](Papers/arxiv_2310_11914/TemperingConnections.lean) assume
  `Tendsto (fun n ↦ ∑ k ∈ Finset.Icc 1 n, γ k) atTop atTop`.

### 3. Missing Scaling Prefactor in Gaussian Variance ODE Solutions (`main_arxiv.tex:327–337`)

- **Source statement**: Section 3.2 (`main_arxiv.tex:327–337`) writes the ODE
  $\dot{\lambda} = c(1 + \alpha \lambda)$ with $\alpha = \tau^{-2} - 1$ and states that the
  solution is $\lambda(t) = 1 - \exp(\alpha t)$ when $\tau > 1$ ($\alpha < 0$) and
  $\lambda(t) = \exp(\alpha t) - 1$ when $\tau < 1$ ($\alpha > 0$).
- **Note**: Differentiating $1 - \exp(\alpha t)$ gives $-\alpha \exp(\alpha t)$, whereas
  $c(1 + \alpha(1 - \exp(\alpha t))) = c(1 + \alpha) - c\alpha \exp(\alpha t)$ has constant term
  $c\tau^{-2} \ne 0$ for all $c \ne 0$; hence no $c \in \mathbb{R}$ makes $1 - \exp(\alpha t)$ a
  solution for any $\tau > 1$. Similarly, $\exp(\alpha t) - 1$ solves $\dot{\lambda} = c(1 + \alpha \lambda)$
  only when $\alpha = 1$ ($\tau^2 = 1/2$) and $c = 1$; for general $\tau$, the solution to
  $\dot{\lambda} = c(1 + \alpha \lambda)$ with $\lambda(0) = 0$ is $\alpha^{-1}(\exp(c\alpha t) - 1)$.
- **Counterexamples**: [`not_hasDerivAt_neg_exp_ode`](Papers/arxiv_2310_11914/ExamplesAndAlgorithms.lean) (for every
  $\tau > 1$ and every $c \in \mathbb{R}$) and [`not_hasDerivAt_pos_exp_ode`](Papers/arxiv_2310_11914/ExamplesAndAlgorithms.lean)
  (for every $0 < \tau < 1$ with $\tau^2 \ne 1/2$ and every $c \in \mathbb{R}$).
- **Formalization**: [`hasDerivAt_gaussian_var_ode`](Papers/arxiv_2310_11914/ExamplesAndAlgorithms.lean) proves the
  exact ODE solution $\lambda(t) = \alpha^{-1}(\exp(c' \alpha t) - 1)$ with $c' = c\sqrt{2}/|\alpha|$
  for all $\tau > 0, \tau \ne 1$, and [`hasDerivAt_gaussian_var_ode_canonical`](Papers/arxiv_2310_11914/ExamplesAndAlgorithms.lean)
  handles the normalized choice $c = |\alpha|/\sqrt{2}$ giving $\lambda(t) = \alpha^{-1}(\exp(\alpha t) - 1)$
  and $\dot{\lambda} = 1 + \alpha \lambda(t)$.

### 4. Sign Reversal in the Section 5 KL-Integral Identity (`main_arxiv.tex:531–532`)

- **Source statement**: Display `eq:kl_integration` in Section 5 (`main_arxiv.tex:531–532`) writes
  $$\mathrm{KL}(\mu_\lambda \mid \mu_{\lambda'}) = \int_\lambda^{\lambda'} (\lambda - u)\mathrm{I}(u)\,du.$$
- **Note**: For $\lambda < \lambda'$, $(\lambda - u)\mathrm{I}(u) \le 0$ on $[\lambda, \lambda']$,
  giving a nonpositive integral in general, whereas $\mathrm{KL}(\mu_\lambda \mid \mu_{\lambda'}) \ge 0$.
  The integrand must be $(\lambda' - u)\mathrm{I}(u)$, as correctly written in Appendix E
  (`main_arxiv.tex:1039–1040`).
- **Counterexample**: [`klDiv_gaussian_neq_reversed_integral`](Papers/arxiv_2310_11914/TemperingConnections.lean) shows
  that for $\mu_0 = \mathcal{N}(0, 1)$, $\pi = \mathcal{N}(1, 1)$, $\lambda = 0$, and $\lambda' = 1$,
  $\mathrm{KL}(\mu_0 \mid \mu_1) = 1/2 \ne -1/2 = \int_0^1 (0 - u)\mathrm{I}(u)\,du$.
- **Formalization**: [`klDiv_temperedMeasure_eq_intervalIntegral`](Papers/arxiv_2310_11914/TemperingFDivergence.lean)
  proves $\mathrm{KL}(\mu_{\lambda_1} \mid \mu_{\lambda_2}) = \int_{\lambda_1}^{\lambda_2} (\lambda_2 - u)\mathrm{I}(u)\,du$.

### 5. Unrestricted Monotonicity Claim in Appendix A.1 (`main_arxiv.tex:710`)

- **Source statement**: Appendix A.1 (`main_arxiv.tex:710`) asserts that $s \mapsto s^{-1}(1 - s)^{-n}$
  is a monotone increasing function on the step-size domain (written $s^{-1}(1 - sl)^{-n}$ in the
  general $l$-strongly convex setting) for decreasing $(\gamma_n)_{n \ge 1}$.
- **Note**: On $(0, 1/l)$, $s \mapsto s^{-1}(1 - sl)^{-n}$ decreases on $(0, \frac{1}{(n+1)l})$
  and is monotone increasing only on $[\frac{1}{(n+1)l}, \frac{1}{l})$.
- **Counterexample**: [`not_antitone_stepWeight_unitInterval`](Papers/arxiv_2310_11914/MirrorDescentRate.lean) exhibits
  `n = 1`, `l = 1`, `γ₂ = 1 / 10 ≤ 1 / 5 = γ₁`, where `25 / 4 < 100 / 9`.
- **Formalization**: [`stepWeight_mono_of_ge`](Papers/arxiv_2310_11914/MirrorDescentRate.lean) proves monotonicity on
  $[\frac{1}{(n+1)l}, \frac{1}{l})$, and [`mirrorDescent_rate_decreasing_step`](Papers/arxiv_2310_11914/MirrorDescentRate.lean)
  proves the Appendix A.1 rate bound under the sharp lower condition $\frac{1}{(k+1)l} \le \gamma_{k+1}$.

### 6. Omitted Minus Sign in Appendix E Lower-Limit Derivative (`main_arxiv.tex:1045–1048`)

- **Source statement**: Appendix E (`main_arxiv.tex:1045–1048`) differentiates
  $\int_{\lambda(t)}^{\lambda_n} (\lambda_n - \lambda)\mathrm{I}(\lambda)\,d\lambda$ with respect
  to $t$ and writes $+\frac{d\lambda(t)}{dt}(\lambda_n - \lambda(t))\mathrm{I}(\lambda(t)) = c$.
- **Note**: Differentiating with respect to the lower limit of integration introduces a minus
  sign by the Fundamental Theorem of Calculus, giving
  $-\lambda'(t)(\lambda_n - \lambda(t))\mathrm{I}(\lambda(t))$.
- **Counterexample**: [`not_hasDerivAt_klDiv_gaussian_pos_sign`](Papers/arxiv_2310_11914/TemperingConnections.lean) shows
  that for $\mu_0 = \mathcal{N}(0, 1)$, $\pi = \mathcal{N}(1, 1)$, $\lambda(t) = t$, and
  $\lambda_n = 1$ at $t = 0$, the derivative of $s \mapsto \mathrm{KL}(\mu_s \mid \mu_1)$ at $0$ is
  $-1$, not $+1$.
- **Formalization**: [`hasDerivAt_klDiv_temperedMeasure_comp`](Papers/arxiv_2310_11914/TemperingFDivergence.lean) and
  [`hasDerivAt_klDiv_temperedMeasure_target_comp`](Papers/arxiv_2310_11914/TemperingFDivergence.lean) prove the exact
  derivative $-\lambda'(t)(\lambda_n - \lambda(t))\mathrm{I}(\lambda(t))$.

### 7. Third-Order Regularity for the Cubic Remainder in Proposition 2

- **Source statement**: Proposition 2 states that, provided $f$ is twice differentiable,
  $$D_f(\lambda' \mid \lambda) = \frac{f''(1)\mathrm{I}(\lambda)}{2}(\lambda' - \lambda)^2 + \mathcal{O}\bigl((\lambda' - \lambda)^3\bigr).$$
- **Note**: Twice differentiability of $f$ (together with standard exponential-family integrability
  and dominated-convergence hypotheses) yields the sharp second-order Peano expansion with
  remainder $o((\lambda' - \lambda)^2)$, but does not in general imply a cubic
  $\mathcal{O}((\lambda' - \lambda)^3)$ remainder (for example, $f(t) = (t - 1)^2 + |t - 1|^{5/2}$
  is $C^2$ on $(0, \infty)$ with $f(1) = 0$ and $f''(1) = 2$, yet lacks a cubic remainder).
  Obtaining the $\mathcal{O}((\lambda' - \lambda)^3)$ error bound requires third-order
  differentiability of $f$ and a corresponding third-derivative dominating bound.
- **Formalization**: [`tendsto_fDiv_temperedMeasure_sub_quadratic`](Papers/arxiv_2310_11914/TemperingFDivergence.lean)
  proves the $o((\lambda' - \lambda)^2)$ expansion under twice differentiability, while
  [`isBigO_fDiv_temperedMeasure_sub_quadratic`](Papers/arxiv_2310_11914/TemperingFDivergence.lean) proves the
  $\mathcal{O}((\lambda' - \lambda)^3)$ remainder by adding third-order differentiability
  (`hfdiff₃`) and a third-derivative dominated-convergence bound (`bound₃`).

## Source & Attribution

- **Title**: *A connection between Tempering and Entropic Mirror Descent*
- **Author(s)**: Nicolas Chopin, Francesca R. Crucinio, Anna Korba
- **Copyright**: Copyright © 2023 Nicolas Chopin, Francesca R. Crucinio, Anna Korba (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.11914 (`arXiv:2310.11914v3`); arXiv stat.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical scope**:
  - **Mirror descent on measures & convergence rates** (`Section 2`, `Appendices A & C`): first-variation uniqueness, negative-entropy Bregman divergence equal to KL (`bregmanDivOn_negEntropy_eq_toReal_klDiv`), `1`-smoothness and `1`-strong convexity of reverse KL relative to negative entropy, dual-to-primal mirror descent equivalence (`isMirrorDescentStep_of_dual_iter`, `dual_iter_kl_rnDeriv_toReal_ae`), one-step KL descent (`klDiv_decrease_of_mirrorDescent`, `klDiv_decrease_of_kl_step`), Fisher–Rao log-flow and forward Euler discretization (`fisherRao_log_deriv`, `fisherRao_euler_iff`), Lemma 1 three-point inequality (`three_point_ineq`), Appendix A.1–A.3 rate recursions (`mirrorDescent_rate_const_step`, `mirrorDescent_rate_decreasing_step`, `mirrorDescent_rate_general`), Proposition 1 (`prop_rate_md`, `prop_rate_md_upper_bound`, `prop_rate_md_const_step`), Pinsker total-variation corollary (`tvDist_sq_le_two_mul_rate_bound`), and asymptotic convergence under divergent step sums (`tendsto_prod_one_sub_zero_of_not_summable`).
  - **Tempering path, `f`-divergence expansion & KL identities** (`Sections 3.1 & 5`, `Proposition 2`, `Appendices B & E`): exponential-family tempering identities, schedule–step-size bijection (`stepSizeOfSchedule_scheduleOfStepSize`, `scheduleOfStepSize_stepSizeOfSchedule`), tempering KL rate via Proposition 1 (`klDiv_temperedMeasure_target_le_via_prop_rate_md`, `klDiv_temperedMeasure_target_le_schedule`), Fisher information differentiation (`hasDerivAt_logPartition`, `hasDerivAt_deriv_logPartition`, `temperingFisherInfo_eq_neg_integral_deriv_scoreAt`), Proposition 2 `f`-divergence quadratic Taylor asymptotic and cubic `BigO` remainder (`tendsto_fDiv_temperedMeasure_sub_quadratic`, `isBigO_fDiv_temperedMeasure_sub_quadratic`) plus specialization checks for KL, reverse KL, `α`-divergences, and `χ²`-divergence, `n = 0` variational optimality (`weighted_klDiv_eq_mirrorDescentStep_zero`, `temperedMeasure_unique_minimizer_weighted_klDiv`), KL Fisher-information integral and derivative identities (`klDiv_temperedMeasure_eq_intervalIntegral`, `hasDerivAt_klDiv_temperedMeasure_comp`), and the log-normalizing bias telescoping law (`logPartition_sub_sum_integral_log_smcWeight`).
  - **Gaussian examples, dimension scaling, SMC & adaptive importance sampling** (`Sections 3.2, 4 & 5`, `Appendix D`): product-measure Fisher scaling (`temperingFisherInfo_pi`), discrete `Θ(d^{1/2})` adaptive step-count bounds (`adaptiveSchedule_step_bounds`), closed-form 1D and `d`-dimensional Gaussian tempering laws and continuous ODEs (`hasDerivAt_gaussian_var_ode`, `hasDerivAt_gaussian_mean_ode`), SMC mirror-weight proportionality (`smcWeight_eq_mirror_weight_ae`), ESS bounds and empirical `χ²` identity (`one_le_effectiveSampleSize`, `effectiveSampleSize_le_card`, `card_div_effectiveSampleSize_sub_one`), empirical KL and Fisher estimators (`empiricalKL_nonneg`, `empiricalFisherInfo_eq_variance`), particle and KDE measure normalization (`isProbabilityMeasure_empiricalParticleMeasure`, `integral_kdeEstimate`, `integral_kdeEstimate_varying`, `tendsto_pmd_weight_of_tendsto_density`), safe SRAIS proposal normalization (`safeProposal_integral_eq_one`, `tendsto_safeProposal`), and non-differentiability of total variation's generator `|t - 1|` at `1`.
  - **Intended-domain non-vacuity witnesses**: explicit non-degenerate Gaussian and `[0, 1]` continuous-density witnesses verifying joint hypothesis satisfiability for Proposition 1 (`exists_prop_rate_md_gaussian_witness`), Proposition 2 (`exists_prop_fdiv_gaussian_witness`), and first variation / one-step KL descent (`exists_klDiv_decrease_mirrorDescent_witness`).
- **Non-theorem elements outside formal scope**: Figures 1–3 simulation plots, empirical runtime comparisons, informal algorithmic pseudocode (Algorithms 1–3), and heuristic citations of external Markov-kernel particle $L^1$ Monte Carlo constants (`Del Moral 2004, Theorem 7.4.3`; `Dai et al. 2016, Theorem 5`, whose kernel regularity hypotheses are not stated in the preprint) are not formalized as theorems; the Figure 1 analytical rate bound `rateCoeffGeneral_le_one_sub_scheduleOfStepSize` and all deterministic structural identities of SMC, PMD, and SRAIS are proved.
- **Discrepancies**: Seven compiled-source notes and statement adjustments in `arXiv:2310.11914v3` are recorded in `## Formalization Notes` with verified repairs (and compiling counterexamples where applicable).

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2310_11914/`](Papers/arxiv_2310_11914/) | Root export module importing all submodules |
| [`Defs.lean`](Papers/arxiv_2310_11914/Defs.lean) | Core definitions and `@[simp]` / `_def` APIs |
| [`MirrorDescentRate.lean`](Papers/arxiv_2310_11914/MirrorDescentRate.lean) | Mirror descent geometry, Lemma 1, Appendix A.1–A.3, Appendix C, Proposition 1 |
| [`TemperingFDivergence.lean`](Papers/arxiv_2310_11914/TemperingFDivergence.lean) | Tempering exponential family, schedule bijection, Proposition 2, Section 5 & Appendix B/E KL identities |
| [`ExamplesAndAlgorithms.lean`](Papers/arxiv_2310_11914/ExamplesAndAlgorithms.lean) | Product & Gaussian scaling/ODEs, SMC weights, ESS, empirical estimators, particle/KDE identities |
| [`TemperingConnections.lean`](Papers/arxiv_2310_11914/TemperingConnections.lean) | Cross-module bridges, KL descent theorems, Pinsker/asymptotic/scaling corollaries, formalization notes counterexamples |
| [`JointWitnesses.lean`](Papers/arxiv_2310_11914/JointWitnesses.lean) | Joint Gaussian and continuous `[0, 1]` non-vacuity witnesses for Propositions 1–2 and KL descent |

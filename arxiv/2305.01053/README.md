# Robust and Reliable Stochastic Resource Allocation via Tail Waterfilling

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Gokberk Yaylali** and **Dionysios S. Kalogerias**, *"Robust and Reliable Stochastic Resource Allocation via Tail Waterfilling"*, `arXiv:2305.01053v1` (IEEE SPAWC 2023).

## Formalization Notes

Source: Gokberk Yaylali and Dionysios S. Kalogerias, *"Robust and Reliable Stochastic Resource Allocation via Tail Waterfilling"*, `arXiv:2305.01053v1`.

### 1. Nonnegative Projection on the Channel-Inversion Branch for Negative Thresholds $t_i < 0$

- **Location in compiled source**: Section IV-A, Theorem 1 (Equation 13, `main.tex:261-275`), solving the per-user policy subproblem Equation 12 (`main.tex:255-258`).
- **Source statement**: Subproblem (12) maximizes $-\mu p_i - \frac{\lambda_i}{\alpha_i}\left(t_i - \log\left(1 + \frac{h_i p_i}{\sigma_i^2}\right)\right)_+$ over $p_i \ge 0$, where the auxiliary threshold vector $\boldsymbol{t} \in \mathbb{R}^n$ is unconstrained in Equations (5), (7), and (11) (and updated without projection in Equation 17, `main.tex:393`). Theorem 1 writes the second branch of $p_i^*(h_i, \cdot)$ as
  $$\frac{\sigma_i^2 \left(e^{t_i} - 1\right)}{h_i} \quad \text{if } \frac{\lambda_i}{\mu \alpha_i e^{t_i}} - \frac{\sigma_i^2}{h_i} \ge 0$$
  without a nonnegative projection $[\cdot]_+$.
- **Boundary behavior when $t_i < 0$**: While an optimal CVaR threshold for nonnegative channel rates satisfies $t_i \ge 0$, evaluating Equation (13) at a negative threshold $t_i < 0$ under positive system and dual parameters ($\sigma_i^2 = 1$, $h_i = 1$, $\alpha_i = 1/2 \in (0, 1]$, $\mu = 1$, $\lambda_i = 1$, $t_i = -\log 2$) satisfies the second-branch condition $\frac{\lambda_i}{\mu \alpha_i e^{t_i}} - \frac{\sigma_i^2}{h_i} = 3 \ge 0$ while yielding $\frac{\sigma_i^2(e^{t_i} - 1)}{h_i} = -1/2 < 0$, outside the feasible region $p_i \ge 0$ of Equation (12).
- **Lean counterexample and resolution**:
  - `Papers.arxiv_2305_01053.optimalResourcePolicy` (`Papers/arxiv_2305_01053/OptimalPolicy.lean`) formalizes the verbatim formula of Equation (13), and `Papers.arxiv_2305_01053.isGreatest_policySubproblemObj_optimalResourcePolicy` proves that it attains the global maximum over $p_i \in [0, \infty)$ for all $t_i \ge 0$ (with $\sigma_i^2 > 0$, $h_i > 0$, $\alpha_i > 0$, $\mu \ge 0$, $\lambda_i \ge 0$).
  - `Papers.arxiv_2305_01053.optimalResourcePolicy_neg_of_neg_target` certifies the concrete evaluation at $\sigma_i^2 = h_i = \mu = \lambda_i = 1$, $\alpha_i = 1/2$, and $t_i = -\log 2$, where the unclamped branch evaluates to $-1/2 < 0$ while the global maximizer on $[0, \infty)$ is $0$.
  - `Papers.arxiv_2305_01053.clampedOptimalResourcePolicy` projects the channel-inversion branch to $\left[\sigma_i^2 (e^{t_i} - 1) / h_i\right]_+$ (and sets power to $0$ at $h_i = 0$), agreeing identically with `optimalResourcePolicy` whenever $h_i > 0$ and $t_i \ge 0$ (`clampedOptimalResourcePolicy_eq_optimalResourcePolicy`) while attaining the global maximum on $[0, \infty)$ for all $t_i \in \mathbb{R}$ (`isGreatest_policySubproblemObj_clampedOptimalResourcePolicy`).

## Source & Attribution

- **Title**: *Robust and Reliable Stochastic Resource Allocation via Tail Waterfilling*
- **Author(s)**: Gokberk Yaylali, Dionysios S. Kalogerias
- **Copyright**: Copyright © 2023 Gokberk Yaylali, Dionysios S. Kalogerias (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01053 (`arXiv:2305.01053v1`); DOI: https://doi.org/10.1109/SPAWC53906.2023.10304463; arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Scope

Every mathematical definition, optimization formulation, analytical claim, theorem, primal-dual update rule, and utility derivation in Sections II–V of `arXiv:2305.01053v1` is formalized inside `namespace Papers.arxiv_2305_01053` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero open-conjecture hypotheses.

- **Formalized mathematical content**:
  - Multi-user parallel fading channel rates, admissible power allocation policies, $\ell^1$ mean power constraint via `PiLp 1`, ergodic risk-neutral program (Equations 1–2), Conditional Value-at-Risk (`cvar`) and reflected lower-tail reward CVaR (`rewardCVaR`), bridge to `ProbabilityTheory.rvExpectedShortfall`, coherence and convexity on $L^1(\mathbb{P})$, expectation endpoint ($\alpha = 1$), confidence monotonicity, minimax essential-supremum right-limit ($\alpha \downarrow 0$), and equivalence of the original and auxiliary-$t$ risk-aware programs (Equations 3–7).
  - Unconditional weak Lagrangian duality for both the original and auxiliary-$t$ risk-aware programs across $\alpha_i \in (0, 1]$, epigraph convexity of the dual function, Slater strong duality ($P^* = D^*$ together with existence of optimal dual multipliers $(\Lambda^*, \mu^*) \succeq \boldsymbol{0}$) proved from geometric Hahn–Banach separation, and interchangeability of policy maximization with expectation yielding the separated dual formulation (Equations 8–11).
  - Closed-form optimal risk-aware resource allocation policy (Theorem 1, Equations 12–13) and its universally feasible clamped form across unconstrained thresholds $t_i \in \mathbb{R}$ (see `## Formalization Notes`), Borel measurability, integrability for $\mu > 0$, qualitative monotonicity comparisons in $\alpha_i$, $t_i$, and $h_i$ against classical waterfilling, and asymptotic reduction to classical risk-neutral waterfilling at $\alpha_i = 1$ as $t_i \to +\infty$ (Equation 14).
  - Joint concavity and partial-maximization concavity of the CVaR target subproblem, the set-valued Heaviside step multifunction, explicit saddle-compatible stochastic supergradient selection (proving the expected supergradient property directly), primal supergradient ascent, projected dual subgradient descent updates with convex subdifferential justification, single-sample unbiasedness, end-to-end expected constraint-gap dual subdifferential membership, and the recursive Tail Waterfilling primal-dual iteration (Equations 15–20, Algorithm 1).
  - Weighted sumrate and proportional fairness utility derivations and dual variable elimination (Equation 21), user rate outage cumulative distribution function $P_{\mathrm{out}}(r_o) = \mathbb{P}\{r \le r_o\}$, strict unit-scale Rayleigh CVaR tail ordering $0 < -\mathrm{CV@R}^{3/5}[-Z] < \mathbb{E}[Z] < \mathrm{CV@R}^{3/5}[Z]$ (Figure 2), and concrete joint non-vacuity and strong duality on the 3-user Exponential fading network of Section V ($P_0 = 10$, $\sigma^2 = (1.0, 2.0, 1.5)$) for both weighted sumrate ($\alpha = 0.53$) and proportional fairness ($\alpha = 0.51$).
- **Empirical figures**: Numerical Monte Carlo histograms and finite-horizon sample-path plots in Figures 3–7 (`Data/*.txt` in Section V) are empirical simulation plots; their underlying analytical objects (closed-form RA/RN policies, outage probability CDF, and the 3-user network model) are formalized directly.

## Module Structure

| Module | Paper Section(s) | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_01053/Defs.lean` | Sec. II–IV (Eqs. 1–10, 18, Alg. 1) | Channel rate, admissible policies, $\ell^1$ power norm, risk-neutral & risk-aware primal/dual programs, Slater conditions, `IsRateSubproblemMaximizer`, `PrimalDualIterate` |
| `Papers/arxiv_2305_01053/OptimalPolicy.lean` | Sec. IV-A (Eqs. 12–14, Thm. 1) | Policy subproblem concavity, `optimalResourcePolicy`, `clampedOptimalResourcePolicy`, global optimality on $[0, \infty)$, $t < 0$ boundary witness, qualitative monotonicity comparisons, risk-neutral waterfilling limit |
| `Papers/arxiv_2305_01053/CVaRProperties.lean` | Sec. II (Eqs. 3–7) | Bridge to `rvExpectedShortfall`, coherence on `Lp ℝ 1 ℙ`, $\alpha = 1$ and $\alpha \downarrow 0$ limits, reward-CVaR variational formula, positivity for a.e.-positive rewards, Problem (6) $\leftrightarrow$ Problem (7) equivalence |
| `Papers/arxiv_2305_01053/LagrangianDuality.lean` | Sec. III & IV (Eqs. 8–11) | Unconditional weak duality (original & auxiliary-$t$), dual epigraph convexity, Hahn–Banach Slater strong duality ($P^* = D^*$ + dual multiplier attainment), interchangeability & separated dual representation |
| `Papers/arxiv_2305_01053/PrimalAscent.lean` | Sec. IV-B (Eqs. 15–18) | Joint & partial-maximization concavity, Heaviside multifunction, explicit stochastic supergradient theorem, primal ascent step, separated dual subproblem bridges |
| `Papers/arxiv_2305_01053/TailWaterfilling.lean` | Sec. IV-C (Eqs. 19–20, Alg. 1) | Projected dual $\mu$ and $\Lambda$ updates, `TauCeti.subdifferential` membership, single-sample unbiasedness & expected constraint-gap subdifferential theorem, recursive `tailWaterfillingStep` & `tailWaterfillingSeq` |
| `Papers/arxiv_2305_01053/CommonUtilities.lean` | Sec. IV-D, Fig. 2, Sec. V (Eq. 21) | Weighted sumrate & proportional fairness conjugate analysis and dual variable elimination, outage probability CDF, strict unit-scale Rayleigh CVaR ordering, 3-user network joint non-vacuity & strong duality |
| `Papers/arxiv_2305_01053/` | All | Top-level umbrella re-exporting all modules |

## Verification

Build and check axioms from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2305_01053
```

# On Non-Negative Auto-Correlated Integer Demand Processes (`arXiv:2312.11273v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, constructions, lemmas, theorems, and
inventory-theoretic results in **Lotte van Hezewijk, Nico Dellaert, and Willem van Jaarsveld**,
*"On non-negative auto-correlated integer demand processes"* (`arXiv:2312.11273v2`, 2023).

## Formalization Notes

Notes on boundary conditions and formula adjustments identified while formalizing
Lotte van Hezewijk, Nico Dellaert, and Willem van Jaarsveld,
*"On non-negative auto-correlated integer demand processes"* (`arXiv:2312.11273v2`, 2023).
Every item below refers to the compiled preprint and is paired with both a verified
counterexample and the corresponding amended statement under standard Lean axioms.

1. **Zero-mean boundary in Lemma 3.1 (Section 3.3, Lemma 3.1, Eq. (5))**:
   - **Compiled claim**: For any pair of non-negative real numbers $(\mu, \sigma^2)$, there exists
     a random variable $X$ on $\mathbb{N}$ with mean $\mu$ and variance $\sigma^2$ if and only if
     $\sigma^2 \ge (\mu - \lfloor\mu\rfloor)(1 - \mu + \lfloor\mu\rfloor)$.
   - **Boundary discrepancy**: In Eq. (6), multiplying through by $\mu^2$
     introduces the solution $(\mu, \sigma^2) = (0, \sigma^2)$ with $\sigma^2 > 0$ (Adan, van
     Eenige, and Resing, 1995, Lemma 2.1 assume $\mu > 0$). At $(\mu, \sigma^2) = (0, 1)$, both
     parameters are non-negative and $(0 - \lfloor 0 \rfloor)(1 - 0 + \lfloor 0 \rfloor) = 0 \le 1$,
     yet every $\mathbb{N}$-valued random variable with mean $0$ vanishes almost surely and thus
     has variance $0$.
   - **Counterexample and formalization**:
     `Papers.arxiv_2312_11273.not_exists_nat_rv_zero_one` and
     `Papers.arxiv_2312_11273.lemma_simple_counterexample_zero_one` (`Feasibility.lean`);
     repaired for all $(\mu, \sigma^2)$ via `ProbabilityTheory.IsNatMomentFeasible` (which includes
     $\mu = 0 \to \sigma^2 = 0$) in `Papers.arxiv_2312_11273.exists_nat_rv_mean_var_iff` and for
     $\mu > 0$ in `Papers.arxiv_2312_11273.exists_nat_rv_mean_var_iff_of_pos`.

2. **Upper smoothing boundary $\alpha = \beta = 1$ in Theorem 3.2 (Section 3.3, Theorem 3.2)**:
   - **Compiled claim**: Under Section 3.1's standing domain $\alpha, \beta \in [0, 1]$, if
     $(\mu_1, \sigma_1^2)$ is feasible and $\beta = \alpha$, then the SES-updated pair
     $(\mu_t, \sigma_t^2)$ satisfies Eq. (5) and can be used to fit a
     non-negative integer distribution.
   - **Boundary discrepancy**: While the polynomial lower-bound inequality Eq. (5)
     is preserved for all $\alpha \in [0, 1]$ (`ses_step_natMomentLowerBound_le`), at the boundary
     $\alpha = \beta = 1$ starting from the $\mathrm{Bin}(1, 1/2)$ moments
     $(\mu_1, \sigma_1^2) = (1/2, 1/4)$ and observing $d_1 = 0$ produces
     $(\mu_2, \sigma_2^2) = (0, 1/4)$, which admits no $\mathbb{N}$-valued distribution and rules
     out any SES-consistent $\mathbb{N}$-valued process from $(1/2, 1/4)$.
   - **Counterexample and formalization**:
     `Papers.arxiv_2312_11273.not_isNatMomentFeasible_ses_step_at_one` and
     `Papers.arxiv_2312_11273.not_exists_sesConsistent_at_alpha_one` (`Feasibility.lean`);
     full distributional feasibility preservation and DGP existence hold for all
     $\alpha \in [0, 1)$ in `Papers.arxiv_2312_11273.ses_step_isNatMomentFeasible`,
     `Papers.arxiv_2312_11273.ses_isNatMomentFeasible`, and
     `Papers.arxiv_2312_11273.isSESConsistent_adanSESMeasure`.

3. **Sign in Case 2c algebraic expansion in the proof of Theorem 3.2 (Section 3.3, Case 2c, Eq. (23))**:
   - **Compiled step**: For $\delta_{t+1} = \alpha n + (1 - \alpha)\delta_t - 1$ (Eq. (22)), Eq. (23)
     in Case 2c of the proof of Theorem 3.2 rewrites $1 - \delta_{t+1}$ as
     $1 - (\alpha n + (1 - \alpha)\delta_t) - 1 = -\alpha n - (1 - \alpha)\delta_t$ instead of
     $1 - (\alpha n + (1 - \alpha)\delta_t - 1) = 2 - \alpha n - (1 - \alpha)\delta_t$.
   - **Concrete discrepancy**: In the valid Case 2c instance $\mu_t = 1/2$ ($k_t = 0$,
     $\delta_t = 1/2$), $d_t = 2$ ($n = 2$), and $\alpha = 1/2$, one has $\mu_{t+1} = 5/4$,
     $k_{t+1} = 1 = k_t + 1$, and $\delta_{t+1}(1 - \delta_{t+1}) = 3/16$, whereas the
     unparenthesized product evaluates to $-5/16$.
   - **Counterexample and formalization**:
     `Papers.arxiv_2312_11273.case2c_paper_rhs_ne_example` (`Feasibility.lean`); repaired in
     `Papers.arxiv_2312_11273.ses_above_case2c_identity`, which expresses the variance excess as
     $\alpha(n - 1)(n - 2) + 2(1 - \alpha)(1 - \delta_t) + \alpha^2(n - \delta_t)^2 \ge 0$ for all
     integer $n \ge 1$, $\alpha \in [0, 1]$, and $\delta_t \in [0, 1)$.

4. **Feasibility-preserving region $\alpha(1 - \alpha) \le \beta \le \alpha$ in Theorem 3.3 (Section 3.3, Theorem 3.3)**:
   - **Compiled claim**: Theorem 3.3 and the concluding remark of Section 3.3 state that whenever
     $\alpha, \beta \in [0, 1]$ satisfy $\beta \neq \alpha$, feasibility of $(\mu_t, \sigma_t^2)$
     cannot be guaranteed and fails with positive probability (using the $\mathrm{Bin}(1, p)$
     zero-draw gap $(\alpha p)^2 + (\alpha - \beta)(p - 2p^2)$ in the proof of Theorem 3.3).
   - **Parameter-region discrepancy**: When $0 \le \alpha < 1$ and
     $\alpha(1 - \alpha) \le \beta < \alpha$ (for example $\alpha = 1/2$ and $\beta = 2/5$, where
     $\alpha \neq \beta$), the quadratic $(\alpha p)^2 + (\alpha - \beta)(p - 2p^2)$ is
     non-negative for all $p \in [0, 1]$; more generally, every feasible pair $(\mu_1, \sigma_1^2)$
     and every demand sequence $d : \mathbb{N} \to \mathbb{N}$ remains feasible at all times and
     admits an SES-consistent $\mathbb{N}$-valued DGP.
   - **Counterexample and formalization**:
     `Papers.arxiv_2312_11273.ses_step_isNatMomentFeasible_half_twoFifths`,
     `Papers.arxiv_2312_11273.exists_alpha_gt_beta_always_feasible` (`Feasibility.lean`), and
     `Papers.arxiv_2312_11273.isSESConsistent_adanSESMeasure_of_bounds` (`DGP.lean`). Conversely,
     infeasibility occurs with positive probability (and process-level non-existence holds) if and
     only if $\beta < \alpha(1 - \alpha) \lor \alpha < \beta \lor \alpha = 1$, giving the exact
     characterizations `Papers.arxiv_2312_11273.exists_infeasible_ses_step_of_ne`,
     `Papers.arxiv_2312_11273.exists_infeasible_ses_prob_of_ne`,
     `Papers.arxiv_2312_11273.forall_ses_step_isNatMomentFeasible_iff`,
     `Papers.arxiv_2312_11273.forall_ses_isNatMomentFeasible_iff`, and
     `Papers.arxiv_2312_11273.forall_exists_sesConsistent_iff`.

5. **Non-negativity of satisfied demand under prior backorders (Section 4, satisfied-demand equation)**:
   - **Compiled equation**: Table 1 specifies $d_t^s \in \mathbb{N}$
     and Section 4 states that existing backorders are fulfilled first followed by new demand in
     period $t$, whereas the satisfied-demand equation in Section 4 writes
     $d_t^s = \min(I_{t-1} - b_{t-1} + q_t, d_t)$.
   - **Sign discrepancy**: Whenever prior backorders exceed available supply
     ($b_{t-1} > I_{t-1} + q_t$), $\min(I_{t-1} - b_{t-1} + q_t, d_t) < 0$.
   - **Counterexample and formalization**:
     `Papers.arxiv_2312_11273.raw_satisfiedDemand_neg_of_backorders_gt` (`Inventory.lean`);
     repaired in `Papers.arxiv_2312_11273.satisfiedDemand` and
     `Papers.arxiv_2312_11273.coe_satisfiedDemand`, fulfilling backorders first so that
     $(d_t^s : \mathbb{Z}) = \max(0, \min(I_{t-1} - b_{t-1} + q_t, d_t)) \ge 0$.

6. **Normalization of multi-period fill rate (Section 4.1, fill-rate equation)**:
   - **Compiled equation**: Section 4.1 defines the fill rate ($P_2$-service level) in prose as the
     proportion of demand met from stock, whereas the fill-rate equation in Section 4.1 writes
     $\hat{P}_2 = \sum_{t \in T} d_t^s / d_t$.
   - **Normalization discrepancy**: Even with strictly positive demand in every period ($I_0 = 2$,
     $b_0 = 0$, $q \equiv 0$, $d \equiv 1$, $T = 2$), the unnormalized sum $\sum_{t < 2} d_t^s / d_t$
     equals $2 > 1$.
   - **Counterexample and formalization**:
     `Papers.arxiv_2312_11273.raw_fillRate_sum_gt_one` (`Inventory.lean`); repaired in
     `Papers.arxiv_2312_11273.fillRate`, `Papers.arxiv_2312_11273.fillRate_nonneg`, and
     `Papers.arxiv_2312_11273.fillRate_le_one` as the cumulative ratio
     $(\sum_{t < T} d_t^s) / (\sum_{t < T} d_t) \in [0, 1]$ (with value $1$ when total demand is $0$).

## Source & Attribution

- **Title**: *On non-negative auto-correlated integer demand processes*
- **Author(s)**: Lotte van Hezewijk, Nico Dellaert, Willem van Jaarsveld
- **Copyright**: Copyright © 2023 Lotte van Hezewijk, Nico Dellaert, Willem van Jaarsveld (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11273 (`arXiv:2312.11273v2`); arXiv stat.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical declarations in `Papers.arxiv_2312_11273` and in the companion library module
`PaperLib.Probability.Distributions.DiscreteTwoMoment` are proved under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero unproved
conjecture hypotheses.

- **Formalized mathematical content**:
  - Simple exponential smoothing (SES) point and mean-squared-error recurrences, filtration-based
    and finite-history conditional SES consistency (Definition 3.1), long-term mean and MSE
    unbiasedness, unconditional demand variance growth, lag autocovariance, and positive
    truncation bias of Gaussian / ARIMA innovations (Sections 3.1, 3.2, and 3.4).
  - Necessary and sufficient two-moment feasibility conditions for random variables and probability
    measures on `ℕ` via Adan–van Eenige–Resing mixtures of binomial, Poisson, negative-binomial,
    and geometric laws (Section 3.2 and Lemma 3.1).
  - Preservation of discrete two-moment feasibility under SES updates (Theorem 3.2 and all six
    subcases in its proof), one-step and positive-probability counterexamples for
    mismatched smoothing constants (Theorem 3.3), and the exact smoothing-parameter wedge
    `α < 1 ∧ α * (1 - α) ≤ β ∧ β ≤ α` characterizing universal feasibility preservation.
  - Explicit Ionescu–Tulcea construction (`Kernel.trajMeasure`) of the non-negative integer
    autoregressive demand generating process `adanSESMeasure` on `ℕ → ℕ`, proof that it satisfies
    `IsSESConsistent`, dispersion evolution `a_t = σ_t^2 / μ_t^2 - 1 / μ_t`, and distribution-class
    regime switching (Sections 3.2–3.4).
  - Periodic-review backorder inventory transitions, inventory position and order-up-to base-stock
    replenishment, in-stock and fill-rate service metrics, Graves' lead-time forecast-error
    variance inflation factor derived from `IsSESConsistent`, empirical CDF / quantile base-stock
    coverage and minimality, and verification of the Table 2 spare-parts parameter setting
    (Sections 4.1–4.2).
- **Empirical simulation boundary**: Monte Carlo cost bar charts and simulated efficiency curves in
  Section 4.3 report numerical experiments rather than mathematical
  theorems; all underlying inventory equations, service metrics, base-stock policies, and Table 2
  experimental parameters are formalized in `Inventory.lean` and `DGP.lean`.

## Module Map

| Module | Contents | Source Sections |
|:--- |:--- |:--- |
| `PaperLib/Probability/Distributions/DiscreteTwoMoment.lean` | Discrete two-moment lower bound `natMomentLowerBound`, feasibility predicate `IsNatMomentFeasible`, Adan dispersion `adanDispersion`, four-regime discrete mixture law `adanTwoMomentMeasure`, and exact `ℕ` moment-realization characterization | Section 3.2, Lemma 3.1 (Adan–van Eenige–Resing 1995) |
| `Papers/arxiv_2312_11273/SES.lean` | `sesMean`, `sesVar`, `demandFiltration`, `IsSESConsistent`, conditional cylinder identities, long-term mean/MSE expectations, demand variance and autocovariance, Gaussian moment matching and truncation bias | Sections 3.1, 3.2, 3.4 (Eqs. (1)–(4) and long-term expectation equations) |
| `Papers/arxiv_2312_11273/Feasibility.lean` | Rewritten floor lower bound (Lemma 3.1), six-subcase SES feasibility proof (Theorem 3.2, Eqs. (7)–(24)), `Bin(1, p)` zero-draw moment gap and counterexamples (Theorem 3.3, Eqs. (25)–(26)), and exact `α < 1 ∧ α * (1 - α) ≤ β ∧ β ≤ α` characterization | Section 3.3 (Lemma 3.1, Theorems 3.2–3.3, and the proof of Theorem 3.2) |
| `Papers/arxiv_2312_11273/Inventory.lean` | `netInventory`, `endingInventory`, `endingBackorders`, `satisfiedDemand`, `periodCost`, `inventoryPosition`, `baseStockOrder`, `inStockRate`, `inStockProb`, `fillRate`, `newsvendorCriticalFractile`, `leadTimeDemand`, `gravesInflationFactor`, `stationaryBaseStock`, `gravesBaseStock`, `empiricalBaseStock` | Sections 4, 4.1, 4.2 (inventory transition, service-level, and base-stock equations; Tables 1–2) |
| `Papers/arxiv_2312_11273/DGP.lean` | `sesHistoryMean`, `sesHistoryVar`, `adanSESTrajKernel`, `adanSESMeasure`, `isSESConsistent_adanSESMeasure_of_bounds`, `forall_exists_sesConsistent_iff`, unconditional moments and positive autocorrelation of `adanSESMeasure`, Monte Carlo empirical lead-time demand CDF unbiasedness and variance, `sesDispersion` regime switching, `spareParts_benchmark_dgp` | Sections 3.2–3.4, 4.1–4.2 (Figures 1–2, Table 2) |
| `Papers/arxiv_2312_11273/` | Top-level umbrella exporting `SES`, `Feasibility`, `DGP`, and `Inventory` | Entire paper |

See `## Formalization Notes` for boundary refinements and algebraic corrections noted
during formalization.

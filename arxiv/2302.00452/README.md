# f-Betas and Portfolio Optimization with f-Divergence induced Risk Measures

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2302.00452v3` (*"f-Betas and Portfolio Optimization with f-Divergence
induced Risk Measures"*, Rui Ding), verified end-to-end under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero `megatheorem` axioms.

## Formalization Notes

This document records formalization notes and exact statement discrepancies encountered while
formalizing `arXiv:2302.00452v3` (*"f-Betas and Portfolio Optimization with f-Divergence induced
Risk Measures"*, Rui Ding, `main_revised.tex`) in Lean 4 under
standard Lean axioms. Each item cites the exact compiled location in `main_revised.tex` and links to
the compiling Lean 4 counterexample or sharpness witness verifying the boundary condition on
canonical carriers.

---

### 1. Affine-Shift Conjugate Sign in Section 2 (`main_revised.tex`, L81)

- **Compiled statement (`arXiv:2302.00452v3`, Section 2, L81)**: For $\tilde{\phi}(z) = \phi(z) +
  C(z - 1)$ with $C \in \mathbb{R}$, the remark writes the convex conjugate $\tilde{\psi}(x) =
  \sup_{z \in \mathbb{R}} \{xz - \tilde{\phi}(z)\}$ as $\tilde{\psi}(x) = \psi(x + C) - C$.
- **Exact identity and formalization**: Substituting $\tilde{\phi}(z) = \phi(z) + C z - C$ into the
  supremum yields
  $$\tilde{\psi}(x) = \sup_{z} \{(x - C) z - \phi(z)\} + C = \psi(x - C) + C,$$
  which still leaves the primal risk objective $t(\delta + \mu + \mathbb{E}[\tilde{\psi}(X/t - \mu)])$
  invariant via the shift $\mu \mapsto \mu - C$.
- **Lean declarations**:
  - Exact shift identity: `ProbabilityTheory.divConjugate_add_linear` and primal risk invariance
    `ProbabilityTheory.fDivRisk_add_linear_eq` in
    `PaperLib/Probability/Decision/DivergenceRisk.lean`.
  - Concrete discrepancy witness ($C = 1$, $x = 1$, $\phi = \phi_{\mathrm{KL}}$):
    `Papers.arxiv_2302_00452.klGen_shift_conjugate_discrepancy` in
    `Papers/arxiv_2302_00452/DivergenceFamilies.lean`, proving
    `divConjugate φTilde 1 = exp (-1) + 1 ≠ exp 1 - 1`.

---

### 2. Table 1 $P \leftrightarrow Q$ Orientation, Row 7 Normalization, and Row 8 $\alpha$-Convention (`main_revised.tex`, L92--L108)

- **Compiled statement (`arXiv:2302.00452v3`, Section 2, L68--L72 & Table 1 L92--L108)**: Eq. (1)
  defines $D_\phi(Q \| P) = \int \phi(q(x)/p(x)) p(x)\,dx$. In Table 1:
  - Rows 2--5 (KL, Reverse KL, Pearson $\chi^2$, Neyman $\chi^2$) list integral formulas with
    $u = p/q$ (evaluating $D(P \| Q)$) alongside generator formulas $\phi(u)$ matching $u = q/p$
    in `discreteFDiv` (so under support containment $Q \ll P$, `discreteFDiv klGen q p = klDiv Q P`,
    `discreteFDiv revKlGen q p = klDiv P Q`, `discreteFDiv pearsonChiSqGen q p = chiSqDiv Q P`,
    and `discreteFDiv neymanChiSqGen q p = chiSqDiv P Q`).
  - Row 7 (Jensen--Shannon): Column 2 writes the $1/2$-normalized sum
    $\frac{1}{2}\int \bigl(p\log\frac{2p}{p+q} + q\log\frac{2q}{p+q}\bigr)\,dx =
    \frac{1}{2}(D_{\mathrm{KL}}(Q \| M) + D_{\mathrm{KL}}(P \| M))$ ($M = \frac{1}{2}(P+Q)$),
    whereas Column 3 writes $\phi_{\mathrm{JS}}(u) = -(u + 1)\log\frac{1+u}{2} + u\log u$ without
    the factor $1/2$, generating $D_{\mathrm{KL}}(Q \| M) + D_{\mathrm{KL}}(P \| M)$ directly
    under $Q \ll P$ (twice Column 2; and `⊤` when $\neg(Q \ll P)$ under the paper's L69--L71 rule).
  - Row 8 ($\alpha$-divergence, $\alpha \notin \{0, 1\}$): Column 2 integrates
    $p(x)(q(x)/p(x))^\alpha - \alpha q(x) - (1-\alpha)p(x)$ divided by $\alpha(\alpha-1)$ (matching
    `discreteFDiv (alphaDivGen α) q p`), whereas Section 5 Eq. (22) writes Amari's
    $\alpha$-divergence $D_A^\alpha(P \| Q) = \frac{1}{\alpha(1-\alpha)}(1 - \int (q/p)^{1-\alpha}
    p\,dx)$, corresponding to $\alpha \mapsto 1 - \alpha$ under $P \leftrightarrow Q$ swap.
- **Lean declarations** (`Papers/arxiv_2302_00452/DivergenceBounds.lean`):
  - Bridges for all 8 rows: `discreteFDiv_tvGen_eq_tvDist`, `discreteFDiv_klGen_eq_klDiv`,
    `discreteFDiv_revKlGen_eq_klDiv`, `discreteFDiv_pearsonChiSqGen_eq_chiSqDiv`,
    `discreteFDiv_neymanChiSqGen_eq_chiSqDiv`,
    `discreteFDiv_hellingerTableGen_eq_two_mul_ehellingerSq`,
    `discreteFDiv_jensenShannonGen_eq_klDiv_midpoint`, `discreteFDiv_alphaDivGen_swap`, and
    `discreteFDiv_alphaDivGen_eq_one_sub_hellingerIntegral`.
  - Compiling Row 7 factor-of-2 witness (`Bool`, $p = (1/2, 1/2)$, $q = (1, 0)$):
    `Papers.arxiv_2302_00452.jensenShannonGen_table1_factor_discrepancy`, proving
    `discreteFDiv jensenShannonGen q p = (3/2) log (4/3) = klDiv Q M + klDiv P M`, strictly
    differing from `(klDiv Q M + klDiv P M) / 2`.

---

### 3. $[0, \infty)$-Domain Clamping in Table 2 and Hellinger Normalization (`main_revised.tex`, L68, L104, L120--L140, L379)

- **Compiled statements (`arXiv:2302.00452v3`, Section 2, L68 & Table 2 L120--L140; Section 5,
  Eq. (19) L379)**: Section 2 specifies $\mathrm{dom}(\phi) = [0, \infty)$ ($\phi(z) = +\infty$
  for $z < 0$) and $\psi(t) = \sup_{z \in \mathbb{R}} \{t z - \phi(z)\} = \sup_{z \ge 0} \{t z -
  \phi(z)\}$. Table 2 (adapted from Namkoong & Duchi 2016) lists unconstrained Legendre-transform
  domains and formulas:
  - Total Variation: Table 2 restricts to $-1/2 \le t \le 1/2$ with $\psi(t) = t$, whereas on
    $\mathrm{dom}(\phi) = [0, \infty)$ the supremum for $t < -1/2$ is attained at $z = 0$ and equals
    $-1/2$ (`max t (-1/2)` for $t \le 1/2$).
  - Pearson $\chi^2$: Table 2 lists $\psi(t) = \frac{1}{4} t^2 + t$ on all of $\mathbb{R}$, whereas
    for $t < -2$ the unconstrained maximizer $z^\star = 1 + t/2$ is negative, so the
    $[0, \infty)$-constrained supremum clamps at $z = 0$ with value $-1 < \frac{1}{4}(-4)^2 - 4 = 0$
    at $t = -4$.
  - Neyman $\chi^2$: Table 2 lists strict $t < 1$, whereas at the boundary $t = 1$,
    $\sup_{z > 0} (z - (z - 1)^2 / z) = \sup_{z > 0} (2 - 1/z) = 2 < +\infty$.
  - $\alpha$-Divergence ($\alpha < 1, \alpha \ne 0$): Table 2 lists strict $t < \frac{1}{1-\alpha}$,
    whereas at $t = \frac{1}{1-\alpha}$, when $\alpha < 0$ the $[0, \infty)$-supremum is finite
    (`-1 / α`), while for $0 < \alpha < 1$ it is `⊤`.
  - $\alpha$-Divergence ($\alpha > 1$): Table 2 lists $\mathbb{R}$ with
    $\frac{1}{\alpha}((t(\alpha - 1) + 1)^{\alpha/(\alpha - 1)} - 1)$, whereas for
    $t < -\frac{1}{\alpha - 1}$ the base $t(\alpha - 1) + 1$ is negative and the $[0, \infty)$
    supremum clamps at $z = 0$ with value $-1/\alpha$.
  - Squared Hellinger normalization: Table 1 (`L104`) defines the un-halved generator
    $\phi_{\mathrm{tab}}(u) = (\sqrt{u} - 1)^2$ (whose conjugate is $t / (1 - t)$ for $t < 1$ in
    Table 2 `L132`), whereas Section 5 Eq. (19) (`L379`) defines
    $D_{H^2}(Q \| P) = \frac{1}{2} \int (\sqrt{q} - \sqrt{p})^2\,dx$, generated by
    $\phi_{H^2}(u) = \frac{1}{2}(\sqrt{u} - 1)^2$ with conjugate $t / (1 - 2t)$ for $t < 1/2$.
- **Lean declarations**: Both `hellingerTableGen` and `hellingerHalfGen` are formalized, exact
  extended-real conjugates over $\mathrm{dom}(\phi) \subseteq [0, \infty)$ across all `t : ℝ` are
  proved in `Papers/arxiv_2302_00452/DivergenceFamilies.lean` (`divConjugate_tvGen`,
  `divConjugate_pearsonChiSqGen`, `divConjugate_neymanChiSqGen`, `divConjugate_hellingerTableGen`,
  `divConjugate_hellingerHalfGen`, `divConjugate_jensenShannonGen`,
  `divConjugate_alphaDivGen_of_lt_one`, `divConjugate_alphaDivGen_of_one_lt`), and their exact
  factor-2 `discreteFDiv` relationship is `discreteFDiv_hellingerTableGen_eq_two_mul_half` in
  `Papers/arxiv_2302_00452/DivergenceBounds.lean`.

---

### 4. Positivity of Target Return and Risk Budget in Efficient-Frontier Equivalence (`main_revised.tex`, L233--L252)

- **Compiled statement (`arXiv:2302.00452v3`, Section 3, Eqs. (8)--(9),
  L233--L252)**: States that the risk-minimization problem (8) ($\min_x
  \rho_{\phi,\delta}(l(x))$ s.t. $\mathbb{E}[r(x)] \ge \bar{r}$) and the return-maximization problem
  (9) ($\max_x \mathbb{E}[r(x)]$ s.t. $\rho_{\phi,\delta}(l(x)) \le v$) have coinciding
  efficient frontiers without stating explicit sign conditions on $\bar{r}$ and $v$.
- **Boundary behavior and formalization**: Because $x \mapsto \rho_{\phi,\delta}(l(x))$ and $x
  \mapsto \mathbb{E}[r(x)]$ are positively homogeneous on the unconstrained cone $\mathbb{R}^I$,
  coincidence of optimal solutions at $v = \rho_{\phi,\delta}(l(x^\star))$ and $\bar{r} =
  \mathbb{E}[r(x^\star)]$ requires $\bar{r} > 0$ and $v > 0$. When $v = 0$ and a ray of positive-return
  portfolios achieves zero worst-case loss, Eq. (8) attains its minimum at $\bar{r} = 1$
  while Eq. (9) at $v = 0$ is unbounded above along $c x^\star$ as $c \to +\infty$.
- **Lean declarations**:
  - Repaired equivalence under `0 < rBar` and `0 < v`:
    `Papers.arxiv_2302_00452.isFDRMinOptimal_iff_isFDRMaxOptimal` in
    `Papers/arxiv_2302_00452/PortfolioOptimization.lean`.
  - Compiling boundary witness ($S = 1, T = 2, I = 1$, total-variation generator, $\delta = 1/6$,
    $r = (-1, 2)$, $\bar{r} = 1$, $v = 0$, $x^\star = 2$):
    `Papers.arxiv_2302_00452.fdrMin_not_fdrMax_at_zero_budget` in
    `Papers/arxiv_2302_00452/PortfolioOptimization.lean`.

---

### 5. Existential Selection of $q^\star$ and Positive Market Risk/Return in Theorem 1 (`main_revised.tex`, L271--L369)

- **Compiled statement (`arXiv:2302.00452v3`, Section 4, Theorem 1 & Proof, L271--L369)**: Theorem 1
  writes the CAPM equations (10)--(13) in terms of "optimal perturbed
  measure $q^\star \in \mathcal{Q}_{\phi,\delta}$ which maximizes the perturbed market expected loss"
  and divides in (12) and (18) by $\rho_{\phi,\delta}(l^M)$ and
  $\frac{1}{T}\sum_{s=1}^S p_s \sum_{t=1}^T r_{st}(x^\star)$. Moreover, Eq. (16) (`L348`)
  states $g(q^\star) \in \partial_x \rho_{\phi,\delta}(l(x^\star))$ and Eq. (17) (`L354`)
  equates $g(q^\star) = \lambda^\star \nabla_x \mathbb{E}[r(x^\star)]$.
- **Boundary behavior and formalization**:
  1. Division in (12) and (18) and binding of the target-return constraint
     require strictly positive market return ($\bar{r} > 0$) and strictly positive optimal market
     risk ($\rho_{\phi,\delta}(l(x^\star)) > 0$). Under $\bar{r} > 0$, $2 x^\star$ automatically
     satisfies Slater's strict inequality $\mathbb{E}[r(2 x^\star)] = 2 \mathbb{E}[r(x^\star)] \ge
     2 \bar{r} > \bar{r}$, so no external constraint qualification is needed.
  2. By Danskin's theorem for compact convex parameter sets (`subdifferential_multiPathPortfolioRisk_eq`),
     $\partial_x \rho_{\phi,\delta}(l(x^\star)) = \{g(q) \mid q \in \arg\max_{q \in
     \mathcal{Q}_{\phi,\delta}} \langle x^\star, g(q)\rangle\}$ (without needing an outer `convexHull`
     because the active maximizer set is already convex and $q \mapsto g(q)$ is linear). However,
     when the dual inner maximization has multiple maximizers (for polyhedral generators such as
     total variation or tied market-loss periods), KKT optimality guarantees that **there exists**
     an active maximizer $q^\star$ satisfying Eq. (10), not that **every** active maximizer
     satisfies Eq. (10).
- **Lean declarations**:
  - Exact subdifferential identity and CAPM theorems:
    `Papers.arxiv_2302_00452.subdifferential_multiPathPortfolioRisk_eq`,
    `Papers.arxiv_2302_00452.thm1_multiPath_capm`,
    `Papers.arxiv_2302_00452.fdrmax_multiPath_capm`,
    `Papers.arxiv_2302_00452.thm1_singlePath_capm`, and
    `Papers.arxiv_2302_00452.hellingerBeta_capm` in `Papers/arxiv_2302_00452/CAPMTheorem.lean`.
  - Compiling non-uniqueness counterexample ($I = 2, T = 3$, total-variation generator,
    $\delta = 1/3$, $\bar{r} = 2/3$, $x^\star = (1, 1)$):
    `Papers.arxiv_2302_00452.capm_nonunique_qStar_counterexample` in
    `Papers/arxiv_2302_00452/CAPMTheorem.lean`, exhibiting two optimal perturbations
    $q_{\mathrm{sym}} = (1/6, 1/6, 2/3)$ and $q_{\mathrm{asym}} = (0, 1/3, 2/3)$ both attaining
    market risk $5/3 > 0$, where $q_{\mathrm{asym}}$ yields $\beta^1 = 0$ even though asset $1$ has
    expected return $1/3 \ne 0$.

---

### 6. Inclusive Peak Summation and Tied-Peak Subdifferentials in Section 7 Drawdown CAPM (`main_revised.tex`, L715--L732)

- **Compiled statement (`arXiv:2302.00452v3`, Section 7, Eqs. (27)--(29),
  L715--L732)**: Defines uncompounded cumulative market return $w_t^M = \sum_{\tau=1}^t r_\tau^M$,
  market drawdown $dd_t^M = \max_{1 \le \tau \le t} w_\tau^M - w_t^M$, peak time $\tau(t)$ via
  $w_{\tau(t)}^M = \max_{1 \le \tau \le t} w_\tau^M$, individual asset drawdown in Eq. (28)
  (`L721`) as the inclusive sum
  $$dd_t^i = -\sum_{\tau(t) \le \tau \le t} r_\tau^i,$$
  and Drawdown CAPM in terms of a single selected peak time $\tau(t)$.
- **Boundary behavior and formalization**:
  1. **Inclusive peak-index shift**: Since $w_{\tau(t)}^M - w_t^M = \sum_{\tau=1}^{\tau(t)} r_\tau^M
     - \sum_{\tau=1}^t r_\tau^M = -\sum_{\tau(t) < \tau \le t} r_\tau^M$, the cumulative-return
     drop from the historic peak $\tau(t)$ to period $t$ excludes the return $r_{\tau(t)}^i$ realized
     at the peak step $\tau(t)$ itself. Summing over the inclusive range $\tau(t) \le \tau \le t$
     shifts $\sum_{i=1}^I dd_t^i x_i^\star$ away from $dd_t^M$ by $-r_{\tau(t)}^M$
     (`sum_paperAssetDrawdown_mul_eq`), breaking both portfolio drawdown aggregation and the CAPM
     Beta normalization $\sum_{i=1}^I x_i^\star \beta_{\phi,\delta}^{i,\mathrm{DD}} = 1$.
  2. **Tied running peaks (`activePeakSet`)**: When the optimal portfolio's cumulative return
     $w^M$ attains its running maximum at multiple times $\tau \in \mathrm{activePeakSet}(x^\star,
     t) \subseteq \{0,\dots,t\}$, the subdifferential $\partial_x dd_t^M(x^\star)$ equals the
     convex hull of post-peak drawdown vectors over `activePeakSet r xStar t`
     (`subdifferential_portfolioDrawdown_eq`). General optimality (`drawdown_capm`) therefore yields
     active-peak convex weights $w_{t\tau} \ge 0$ ($\sum_\tau w_{t\tau} = 1$) without any uniqueness
     assumption; specialization to single-selector `drawdownFBeta` holds whenever the running peak
     is uniquely attained (`drawdown_capm_of_unique_peak`), and fails on tied-peak markets even when
     every other CAPM hypothesis holds.
- **Lean declarations** (`Papers/arxiv_2302_00452/DrawdownCAPM.lean`):
  - Verbatim inclusive definition, shift identity, and discrepancy counterexample ($T = 2, I = 1$,
    $x^\star = (1)$, $r = (2, -1)$): `Papers.arxiv_2302_00452.paperAssetDrawdown`,
    `Papers.arxiv_2302_00452.paperDrawdownFBeta`,
    `Papers.arxiv_2302_00452.sum_paperAssetDrawdown_mul_eq`, and
    `Papers.arxiv_2302_00452.paperAssetDrawdown_aggregation_discrepancy`.
  - Repaired strict post-peak drawdown, convex-hull subdifferential, unconditional multi-peak
    Drawdown CAPM, unique-peak corollary, and tied-peak sharpness counterexample ($T = 3, I = 2$,
    $w^M = (3, 3, 2)$): `Papers.arxiv_2302_00452.postPeakAssetDrawdown`,
    `Papers.arxiv_2302_00452.sum_postPeakAssetDrawdown_mul_eq_marketDrawdown`,
    `Papers.arxiv_2302_00452.subdifferential_portfolioDrawdown_eq`,
    `Papers.arxiv_2302_00452.weightedDrawdownFBeta`, `Papers.arxiv_2302_00452.drawdown_capm`,
    `Papers.arxiv_2302_00452.drawdown_capm_of_unique_peak`,
    `Papers.arxiv_2302_00452.drawdown_capm_tied_peak_counterexample`, and
    `Papers.arxiv_2302_00452.drawdown_capm_two_asset_witness`.

## Source & Attribution

- **Title**: *f-Betas and Portfolio Optimization with f-Divergence induced Risk Measures*
- **Author(s)**: Rui Ding
- **Copyright**: Copyright © 2023 Rui Ding (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00452 (`arXiv:2302.00452v3`); arXiv q-fin.PM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Summary

- **Formalized version**: `arXiv:2302.00452v3` (`main_revised.tex`).
- **Axiom profile**: Proved strictly under standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`), with zero `megatheorem` axioms and zero open-conjecture hypotheses.
- **Coverage**: Every mathematical definition, table entry, equation, remark, lemma, proposition,
  theorem, and corollary in Sections 2, 3, 4, 5, and 7 of `main_revised.tex` is formalized. Empirical
  DOW 30 / S&P 500 backtest tables and plots in Sections 5, 6, and 7 (Tables 3--8 of numerical data
  and Figures 1--4) are empirical illustrations; the theoretical properties illustrated by Figure 1
  (smooth risk-identifier transitions and monotonicity in loss severity) are proved in
  `Papers/arxiv_2302_00452/EmpiricalRiskIdentifiers.lean`.
- **Statement boundary notes**: Six boundary/normalization nuances in the compiled preprint (Section 2
  affine-shift conjugate sign, Table 1 $P \leftrightarrow Q$ / Row 7 factor-of-2 / Row 8 convention,
  Table 2 $[0, \infty)$-domain clamping and Hellinger $1/2$ normalization, Section 3 positive
  budget/return conditions for efficient-frontier equivalence, Section 4 existential selection of
  optimal risk identifiers $q^\star$, and Section 7 inclusive peak-index shift and tied-peak
  subdifferentials) are documented with compiling sharpness counterexamples in
  `## Formalization Notes`.

## Module Structure

### Shared `PaperLib` Foundations (`PaperLib/Probability/Decision/`)

- `DivergenceRisk.lean`: General measure-theoretic $f$-divergence coherent risk functional
  `ProbabilityTheory.fDivRisk` (guarded on `Integrable X P`) and $[0, \infty)$-restricted Fenchel
  conjugate `ProbabilityTheory.divConjugate`, proving Fenchel--Young inequality
  (`mul_le_add_divConjugate`), expectation lower bound (`integral_le_fDivRisk`), bounded-continuous
  coherence (`isCoherentRiskMeasure_bcfFDivRisk`), radius monotonicity and scaling bounds
  (`fDivRisk_mono_delta`, `fDivRisk_le_div_mul_of_nonneg`), weak duality (`integral_mul_le_fDivRisk`),
  and CVaR domination (`rvExpectedShortfall_le_fDivRisk`).
- `DivergenceDuality.lean`: Discrete $f$-divergence `ProbabilityTheory.discreteFDiv`, compact
  convex perturbation balls `ProbabilityTheory.fDivProbBall`, bridge to `InformationTheory.fDiv`
  (`discreteFDiv_fDivExtension_eq`), reuse of `ProbabilityTheory.uniformDist` /
  `isProbDist_uniformDist`, and finite-state Fenchel--Rockafellar strong duality
  (`fDivRisk_toMeasure_eq_supEnvelope`, `exists_isMaxOn_fDivProbBall`) proved via Uzawa--Slater
  Lagrangian saddle points.
- `DivergenceOrlicz.lean`: Orlicz class `ProbabilityTheory.MemDivOrlicz`, `l1FDivRisk` on `Lp ℝ 1 P`,
  `lInftyFDivRisk` coherent risk measure (`isCoherentRiskMeasure_lInftyFDivRisk`), and Radon--Nikodym
  density ball `ProbabilityTheory.fDivDensityBall`.
- `DivergenceGeneralDuality.lean`, `DivergenceL1Regularity.lean`, `DivergenceStrongDuality.lean`,
  `DivergenceOrliczDuality.lean`: Epigraph convexity/LSC of `fDivExtension`, $L^1(P)$ lower
  semicontinuity (`lowerSemicontinuous_l1FDivRisk`), and general-space strong duality Eqs. (3)--(4)
  (`fDivRisk_eq_iSup_density_of_memDivOrlicz`, `fDivRisk_eq_iSup_fDiv_le`).
- `DivergenceOptimality.lean`, `DivergenceAttainment.lean`: Generalized Jensen inequality, strict
  essential-supremum risk gap (`fDivRisk_lt_essSup_of_prob_lt`), primal attainment
  (`exists_isMin_fDivRiskObj_of_prob_essSup_lt`), and Dommel--Pichler characterizing equations
  Eq. (7) (`fDivRisk_eq_dual_of_characterizingEq`,
  `fDivRisk_eq_primal_formula_of_characterizingEq`).
- `DivergenceSpectralCoherence.lean`, `DivergenceSpectral.lean`: Spectral coherence
  `isCoherentRiskMeasure_l1SpectralRiskMeasure` (`l1SpectralRiskMeasure`,
  `l1SpectralRiskMeasure_cvarSpectrum`), Kusuoka / spectral representation Eq. (6)
  (`spectralBall`, `fDivRisk_eq_iSup_spectralRiskMeasure`), and spectral CVaR bound
  (`cvarSpectrum_mem_spectralBall`, `rvExpectedShortfall_le_fDivRisk_of_spectralBall`).

### Paper Formalization (`Papers/arxiv_2302_00452/`, `namespace Papers.arxiv_2302_00452`)

- `Papers/arxiv_2302_00452/`: Root entrypoint module re-exporting all seven paper modules.
- `Papers/arxiv_2302_00452/DivergenceFamilies.lean`: Section 2 Tables 1 & 2 generators (`tvGen`,
  `klGen`, `revKlGen`, `pearsonChiSqGen`, `neymanChiSqGen`, `hellingerTableGen`, `hellingerHalfGen`,
  `jensenShannonGen`, `alphaDivGen`), exact $[0, \infty)$-restricted Fenchel conjugates across all
  `t : ℝ`, and the shift-conjugate sign witness (`klGen_shift_conjugate_discrepancy`).
- `Papers/arxiv_2302_00452/DivergenceEVaR.lean`: Section 2 law invariance (`fDivRisk_eq_of_map_eq`,
  `fDivRisk_eq_of_identDistrib`), $L^1(P)$ unboundedness witness
  (`exists_integrable_fDivRisk_klGen_eq_top`), full Eq. (7) primal--dual optimality package
  (`characterizingEq_optimal_dual_primal`), Entropic Value-at-Risk (`evarRisk`, domain-guarded on
  `0 < α ∧ α ≤ 1` via `entropicRisk`), unbounded MGF-finite equivalence with `fDivRisk P klGen
  (-Real.log α)` (`evarRisk_eq_fDivRisk_klGen`), KL distributionally robust representation
  Eq. (5) (`evarRisk_eq_iSup_klDiv`), analytical Gaussian formula (`evarRisk_gaussianReal`),
  analytic Uniform formulas (`evarRisk_uniformMeasure`, `evarRisk_uniformMeasure_mem_Icc`,
  `evarRisk_uniformMeasure_one` via `TauCeti.Probability.uniformMeasure`), and Section 2 recalls
  for Fenchel--Young (`fenchelYoung_divConjugate`), expectation bound (`integral_le_fDivRisk_paper`),
  shift invariance (`fDivRisk_add_linear_invariant`), coherence (`fDivRisk_coherent_bcf`,
  `fDivRisk_coherent_lInfty`), radius scaling (`fDivRisk_mono_delta_paper`,
  `fDivRisk_le_div_mul_of_nonneg_paper`), dual representations (`fDivRisk_dual_orlicz`,
  `fDivRisk_dual_measure`), primal attainment (`fDivRisk_primal_attainment`), Kusuoka spectral
  representation (`fDivRisk_kusuoka_spectral`), and CVaR domination (`cvar_le_fDivRisk`).
- `Papers/arxiv_2302_00452/DivergenceBounds.lean`: Table 1 Rows 1--8 bridges via `discreteFDiv` to
  `InformationTheory.{fDiv, klDiv, chiSqDiv, ehellingerSq, hellingerIntegral}` and `tvDist`, Table 1
  Row 7 factor-of-2 witness (`jensenShannonGen_table1_factor_discrepancy`), and Section 5
  Hellinger--TV--KL bounds (`section5_hellinger_tv_kl_bounds`), Amari $\alpha$-divergence
  identities (`discreteFDiv_alphaDiv_amari_eq_of_lt_one`, `discreteFDiv_alphaDiv_amari_eq_of_ne`,
  `discreteFDiv_alphaDivGen_two_eq_half_chiSqDiv`,
  `discreteFDiv_alphaDivGen_neg_one_eq_half_chiSqDiv`,
  `discreteFDiv_alphaDiv_half_eq_four_mul_hellinger`), and empirical squared Hellinger range
  $[0, 1 - \sqrt{1/T}]$ (`empirical_hellingerSq_mem_Icc`, `empirical_hellingerSq_dirac`).
- `Papers/arxiv_2302_00452/PortfolioOptimization.lean`: Section 3 multi-scenario portfolio return and
  loss operators on `EuclideanSpace ℝ (Fin I)`, multi-scenario ambiguity set `multiPathPerturbSet`
  and its bijection onto `fDivProbBall`, compact dual attainment and convexity of
  `multiPathPortfolioRisk`, efficient-frontier equivalence (`isFDRMinOptimal_iff_isFDRMaxOptimal`)
  plus zero-budget counterexample (`fdrMin_not_fdrMax_at_zero_budget`), and `fBeta`,
  `singlePathFBeta`, and `hellingerBeta` definitions.
- `Papers/arxiv_2302_00452/CAPMTheorem.lean`: Section 4 Danskin subdifferential identity
  (`subdifferential_multiPathPortfolioRisk_eq`), Slater--Uzawa KKT multiplier derivation
  (`multiPath_capm_kkt_multiplier`), Theorem 1 (`thm1_multiPath_capm`, `fdrmax_multiPath_capm`,
  `thm1_singlePath_capm`, `hellingerBeta_capm`), non-trivial two-asset market witness
  (`capm_two_asset_tv_witness`), and non-unique $q^\star$ sharpness counterexample
  (`capm_nonunique_qStar_counterexample`).
- `Papers/arxiv_2302_00452/EmpiricalRiskIdentifiers.lean`: Section 5 Lemma 2 empirical
  risk-identifier monotonicity (`increasing_q_empirical_risk_identifier`) and mean-to-maximum
  sandwich bounds (`empirical_singlePathFDivRisk_sandwich`), deviation-based $f$-Betas and Deviation
  CAPM (`deviation_capm`, `deviationHellingerBeta_capm`), and two-asset Deviation CAPM witness
  (`deviation_capm_two_asset_witness`).
- `Papers/arxiv_2302_00452/DrawdownCAPM.lean`: Section 7 $f$-Drawdown Betas including the inclusive
  peak-index discrepancy (`paperAssetDrawdown`, `paperAssetDrawdown_aggregation_discrepancy`),
  repaired strict post-peak drawdown (`postPeakAssetDrawdown`, `drawdownFBeta`,
  `weightedDrawdownFBeta`, `hellingerDrawdownBeta`), convex-hull subdifferential
  (`subdifferential_portfolioDrawdown_eq`), unconditional multi-peak Drawdown CAPM (`drawdown_capm`),
  unique-peak corollaries (`drawdown_capm_of_unique_peak`, `hellingerDrawdownBeta_capm`), tied-peak
  sharpness counterexample (`drawdown_capm_tied_peak_counterexample`), and two-asset witness
  (`drawdown_capm_two_asset_witness`).

## Source-to-Lean Fidelity Map

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
|:--- |:--- |:--- |:--- |:--- |:--- |:--- |
| Section 2 primal risk, Fenchel--Young, expectation bound, law invariance & $L^1$ unboundedness (`main_revised.tex:68-82`, Eq. (2)) | `ProbabilityTheory.divConjugate`, `ProbabilityTheory.fDivRisk`, `Papers.arxiv_2302_00452.fenchelYoung_divConjugate`, `integral_le_fDivRisk_paper`, `fDivRisk_add_linear_invariant`, `klGen_shift_conjugate_discrepancy`, `fDivRisk_eq_of_map_eq`, `fDivRisk_eq_of_identDistrib`, `exists_integrable_fDivRisk_klGen_eq_top` | Arbitrary measurable spaces `(Ω₁ Ω₂ : Type*)`, `[IsProbabilityMeasure P]`, generator `φ : ℝ → EReal` with `φ 1 = 0`, `0 ≤ δ`, and `Integrable X P`; domain-totalization guard `⊤` off `Integrable X P` | Proves `z * y ≤ φ z + divConjugate φ y`, `∫ X ∂P ≤ fDivRisk P φ δ X`, law invariance across spaces, an explicit geometric `L^1(ℕ, P)` loss with `fDivRisk = ⊤`, and exact shift conjugate `divConjugate φ̃ y = divConjugate φ (y - C) + C` | `MeasureTheory.Measure`, `MeasureTheory.Integrable`, `ProbabilityTheory.IdentDistrib`, `PMF`, `EReal` | Checked universe polymorphism, `EReal` `⊥ + ⊤` totalization guards via `fDivRiskObj_eq_mul_add_integral`, and compiling sign counterexample at `C = 1, y = 1` | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Section 2 Tables 1 & 2 generators, conjugates & divergence bridges (`main_revised.tex:85-142`) | `Papers.arxiv_2302_00452.tvGen`, `klGen`, `revKlGen`, `pearsonChiSqGen`, `neymanChiSqGen`, `hellingerTableGen`, `hellingerHalfGen`, `jensenShannonGen`, `alphaDivGen`, `table1_generators_at_one`, `divConjugate_*`, `discreteFDiv_*_eq_*`, `jensenShannonGen_table1_factor_discrepancy` | Real `t : ℝ` (plus `α ≠ 0`, `α ≠ 1` for `alphaDivGen`); generators set to `⊤` outside `[0, ∞)`; `Q ≪ P` where required by asymmetric Table 1 integral forms (`tvDist`, `revKlGen`, `neymanChiSqGen`, `jensenShannonGen`, `hellingerIntegral`) | Evaluates every generator at `1` to `0`, proves exact extended-real `[0, ∞)`-constrained conjugates on all `t : ℝ`, bridges all 8 rows to `InformationTheory.fDiv`/`klDiv`/`chiSqDiv`/`ehellingerSq`/`tvDist`/`hellingerIntegral`, and exhibits Row 7 factor-of-2 witness on `Bool` | `ProbabilityTheory.divConjugate`, `ProbabilityTheory.discreteFDiv`, `InformationTheory.fDiv`, `InformationTheory.klDiv`, `InformationTheory.chiSqDiv`, `MeasureTheory.tvDist`, `InformationTheory.hellingerIntegral` | Verified both interior domains and clamped `[0, ∞)` endpoints (`## Formalization Notes` §3), Table 1 $P \leftrightarrow Q$ / Row 7 / Row 8 conventions (`## Formalization Notes` §2), and `α ∉ {0, 1}` guard | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Section 2 coherence & radius scaling (`main_revised.tex:144-157`) | `Papers.arxiv_2302_00452.fDivRisk_coherent_bcf`, `fDivRisk_coherent_lInfty`, `fDivRisk_mono_delta_paper`, `fDivRisk_le_div_mul_of_nonneg_paper`, `ProbabilityTheory.l1FDivRisk_mono`, `_add_const`, `_const_smul_of_nonneg`, `_add_le` | Arbitrary `(Ω : Type*) [MeasurableSpace Ω]`, `[IsProbabilityMeasure P]`, `φ 1 = 0`, `0 ≤ δ` (`φ ≥ 0` and `0 < δ₁ ≤ δ₂`, `0 ≤ᵐ[P] X` for upper radius scaling); coherence proven on `BoundedContinuousFunction`, `Lp ℝ ∞ P`, and `Lp ℝ 1 P` | Instantiates canonical `ProbabilityTheory.IsCoherentRiskMeasure` on both `Ω →ᵇ ℝ` and `Lp ℝ ∞ P`, proves monotonicity, translation equivariance, nonnegative positive homogeneity (`0 ≤ c`), and subadditivity on `Lp ℝ 1 P`, and proves `fDivRisk P φ δ₁ X ≤ fDivRisk P φ δ₂ X ≤ (δ₂ / δ₁) * fDivRisk P φ δ₁ X` | `ProbabilityTheory.IsCoherentRiskMeasure`, `MeasureTheory.Lp`, `BoundedContinuousFunction` | Reuses upstream `IsCoherentRiskMeasure` directly; verified non-vacuity and totalization guards on `Integrable X P` | `GENERALIZES` |
| Section 2 dual representation, attainment & characterizing equations (`main_revised.tex:158-168, 183-196`, Eqs. (3), (4), (7)) | `Papers.arxiv_2302_00452.fDivRisk_dual_orlicz`, `fDivRisk_dual_measure`, `fDivRisk_primal_attainment`, `characterizingEq_optimal_dual_primal`, `ProbabilityTheory.fDivRisk_toMeasure_eq_supEnvelope` | Arbitrary measurable space for Orlicz strong duality (`MemDivOrlicz P φ X`, `0 ≤ δ`, convex `f` on `(0, ∞)`, `f 1 = 0`), primal attainment under `P {ω | X ω = essSup X P} < 1 - αBar` (`δ > 0`), and finite `Fintype Ω` Slater strong duality; Eq. (7) under `HasDerivAt` and `∀ z < 0, φ z = ⊤` | Proves Eqs. (3) and (4) on arbitrary probability spaces, infimum attainment when top-tail mass is below `1 - αBar`, and `characterizingEq_optimal_dual_primal` deriving `ZStar ∈ fDivDensityBall P φ δ` plus `fDivRisk = sup_{M_{φ,δ}} E[XZ] = E[XZ*] = t*(δ + μ* + E[ψ(X/t* - μ*)])` | `ProbabilityTheory.MemDivOrlicz`, `ProbabilityTheory.fDivDensityBall`, `ProbabilityTheory.fDivProbBall`, `Optimization.supEnvelope` | Verified exact Orlicz & `L^1` hypotheses (`1 ∈ interior (dom φ)`, `δ > 0`), `ZStar ≥ 0` a.e. via `hneg`, and finite-state Slater attainment | `FAITHFUL` |
| Section 2 EVaR & analytic Gaussian / Uniform formulas (`main_revised.tex:168-173`, Eq. (5)) | `Papers.arxiv_2302_00452.evarRisk`, `evarRisk_eq_fDivRisk_klGen`, `evarRisk_eq_iSup_klDiv`, `evarRisk_eq_iSup_klDiv_of_bdd`, `evarRisk_gaussianReal`, `evarRisk_uniformMeasure`, `evarRisk_uniformMeasure_mem_Icc`, `evarRisk_uniformMeasure_one` | `0 < α ∧ α ≤ 1` (`⊤` outside `(0, 1]`), unbounded integrable loss with finite MGF (`∀ s, Integrable (fun ω ↦ Real.exp (s * X ω)) P`); `HasLaw X (gaussianReal μ ⟨σ^2, _⟩) P` (`0 ≤ σ`); `HasLaw X (TauCeti.Probability.uniformMeasure a b) P` (`a < b`) | Proves `evarRisk = fDivRisk P klGen (-Real.log α) = sup_{D_KL(Q‖P) ≤ -log α} E_Q[X]`, Gaussian formula `μ + σ √(-2 log α)`, Uniform variational reduction with sharp range `[(a+b)/2, b]`, and `α = 1` mean `(a+b)/2` | `ProbabilityTheory.entropicRisk`, `ProbabilityTheory.gaussianReal`, `TauCeti.Probability.uniformMeasure`, `ProbabilityTheory.HasLaw` | Domain-guarded outside `(0, 1]`; handles unbounded MGF-finite losses as well as `σ = 0` and `α = 1` edge cases cleanly | `FAITHFUL` |
| Section 2 Kusuoka / spectral representation & CVaR bound (`main_revised.tex:174-182`, Eq. (6)) | `Papers.arxiv_2302_00452.fDivRisk_kusuoka_spectral`, `cvar_le_fDivRisk`, `ProbabilityTheory.l1SpectralRiskMeasure`, `isCoherentRiskMeasure_l1SpectralRiskMeasure`, `spectralBall`, `cvarSpectrum_mem_spectralBall`, `rvExpectedShortfall_le_fDivRisk_of_spectralBall` | Arbitrary `[IsProbabilityMeasure P]`, `[IsRiskSpectrum σ]` for spectral coherence, `MemDivOrlicz` / bounded `X` with `0 ≤ δ` for Eq. (6), and `α ∈ (0, 1)` with `α φ(0) + (1 - α) φ(1/(1-α)) ≤ δ` for CVaR domination | Proves `l1SpectralRiskMeasure` coherence (`IsCoherentRiskMeasure`), `fDivRisk P φ δ X = sup_{σ ∈ spectralBall φ δ} l1SpectralRiskMeasure P σ X`, `cvarSpectrum ∈ spectralBall`, and `rvExpectedShortfall P α X ≤ fDivRisk P φ δ X` | `ProbabilityTheory.IsRiskSpectrum`, `ProbabilityTheory.l1SpectralRiskMeasure`, `ProbabilityTheory.rvExpectedShortfall` | Reuses upstream spectral risk measure & CVaR API directly; proves both general Orlicz and direct CVaR domination | `FAITHFUL` |
| Section 3 multi-scenario portfolio optimization & efficient frontier (`main_revised.tex:206-253`, Eqs. (8), (9)) | `Papers.arxiv_2302_00452.portfolioReturn`, `portfolioLoss`, `expectedAssetReturn`, `expectedPortfolioReturn`, `multiPathPerturbSet`, `multiPathPortfolioRisk`, `convexOn_multiPathPortfolioRisk`, `fdrMinFeasible`, `IsFDRMinOptimal`, `fdrMaxFeasible`, `IsFDRMaxOptimal`, `isFDRMinOptimal_iff_isFDRMaxOptimal`, `fdrMin_not_fdrMax_at_zero_budget` | Scenario distribution `hp : IsProbDist p` on `Fin S`, `hT : 0 < T`, proper LSC convex `φ` on `[0, ∞)` with `φ 1 = 0`, `0 ≤ δ`, plus explicit `0 < rBar` and `0 < v` for efficient-frontier equivalence | Establishes exact bijection between `multiPathPerturbSet` and `fDivProbBall`, convexity and positive homogeneity of `multiPathPortfolioRisk`, and `IsFDRMinOptimal ↔ IsFDRMaxOptimal` at `(rBar, v)` with `0`-budget counterexample | `EuclideanSpace ℝ (Fin I)`, `ProbabilityTheory.IsProbDist`, `ProbabilityTheory.fDivProbBall`, `Optimization.supEnvelope` | Verified `rBar > 0, v > 0` necessity via compiling `v = 0` counterexample `fdrMin_not_fdrMax_at_zero_budget` (`## Formalization Notes` §4); zero custom carrier structs | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Section 4 Theorem 1: multi-scenario & single-path $f$-Beta CAPM (`main_revised.tex:255-369`, Eqs. (10)--(18)) | `Papers.arxiv_2302_00452.expectedReturnVec`, `perturbLossVec`, `subdifferential_multiPathPortfolioRisk_eq`, `multiPath_capm_kkt_multiplier`, `thm1_multiPath_capm`, `fdrmax_multiPath_capm`, `thm1_singlePath_capm`, `capm_two_asset_tv_witness`, `capm_nonunique_qStar_counterexample` | Proper LSC convex `φ` on `[0, ∞)` with `φ 1 = 0`, `0 ≤ δ`, optimal portfolio `xStar` (`IsFDRMinOptimal` or `IsFDRMaxOptimal`), and positive market return/risk (`0 < rBar`, `0 < multiPathPortfolioRisk ... xStar` or `0 < v`, `0 < expectedPortfolioReturn ... xStar`); zero smuggled Slater or attainment hypotheses | Proves exact subdifferential Eq. (16), KKT multiplier Eqs. (14)--(18), binding constraint, and existence of optimal perturbation `qStar` satisfying Eq. (10) for every asset `i` and `∑ i, xStar_i * fBeta_i = 1` | `TauCeti.subdifferential`, `Optimization.activeSupSet`, `EuclideanSpace ℝ (Fin I)` | Proves Slater regularity internally at `2 • xStar`; verifies joint satisfiability on distinct-asset `capm_two_asset_tv_witness` and proves existential `∃ qStar` sharpness via `capm_nonunique_qStar_counterexample` (`## Formalization Notes` §5) | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Section 5 Hellinger--TV--KL bounds, $\alpha$-divergence & Hellinger-Beta (`main_revised.tex:377-413`, Eqs. (19)--(23)) | `Papers.arxiv_2302_00452.discreteFDiv_hellingerHalfGen_eq_ehellingerSq`, `section5_hellinger_tv_kl_bounds`, `alphaDivGen_two_eq_half_pearsonChiSq`, `alphaDivGen_neg_one_eq_half_neymanChiSq`, `discreteFDiv_alphaDivGen_two_eq_half_chiSqDiv`, `discreteFDiv_alphaDivGen_neg_one_eq_half_chiSqDiv`, `discreteFDiv_alphaDiv_amari_eq_of_lt_one`, `discreteFDiv_alphaDiv_amari_eq_of_ne`, `discreteFDiv_alphaDiv_amari_eq`, `discreteFDiv_alphaDiv_half_eq_four_mul_hellinger`, `empirical_hellingerSq_mem_Icc`, `empirical_hellingerSq_dirac`, `hellingerBeta`, `hellingerBeta_capm` | Arbitrary probability measures `[IsProbabilityMeasure P] [IsProbabilityMeasure Q]` for Hellinger--TV--KL bounds; `α ≠ 0, α < 1` (`p > 0`) and `α ∉ {0, 1}` (`p, q > 0`) for Amari Eq. (22); `0 < T` and `IsProbDist q` for empirical Hellinger range `[0, 1 - √(1/T)]`; single-path CAPM hypotheses for `hellingerBeta_capm` | Proves `H² ≤ D_TV ≤ √2 H`, `2 H² ≤ D_KL`, Amari `α`-divergence formulas across all `α ∉ {0, 1}` plus `α = -1, 2` Pearson/Neyman `χ²` bridges, empirical Hellinger range `[0, 1 - √(1/T)]` with Dirac attainment, and Hellinger-Beta CAPM pricing | `InformationTheory.ehellingerSq`, `InformationTheory.chiSqDiv`, `MeasureTheory.etvDist`, `InformationTheory.klDiv`, `ProbabilityTheory.uniformDist` | Bridges `discreteFDiv hellingerHalfGen` directly to `PaperLib`'s `InformationTheory.ehellingerSq`, `etvDist`, and `klDiv`; handles all `α ∉ {0, 1}` including `α < 0` and `α > 1`; zero regularity callbacks on `hellingerBeta_capm` | `FAITHFUL` |
| Section 5 Lemma 2: empirical risk-identifier monotonicity & sandwich bounds (`main_revised.tex:428-442`, Eq. (24)) | `Papers.arxiv_2302_00452.discreteFDiv_comp_equiv_uniformDist`, `mem_fDivProbBall_comp_equiv_uniformDist`, `sum_comp_swap_mul_eq`, `increasing_q_empirical_risk_identifier`, `empirical_singlePathFDivRisk_sandwich` | Empirical dual maximizer `qStar ∈ fDivProbBall (uniformDist (Fin T)) φ δ` for any `φ : ℝ → EReal` and `δ : ℝ` (Lemma 2 requires not even convexity or `δ > 0`, generalizing the source); proper LSC convex `φ` with `φ 1 = 0`, `0 ≤ δ` for mean-to-max sandwich | Proves permutation invariance of `fDivProbBall`, the exact swap identity $\sum_t q_{\sigma_{ij}(t)} l_t = \sum_t q_t l_t + (q_j - q_i)(l_i - l_j)$, `l j < l i → qStar j ≤ qStar i`, and `(1/T) ∑ l_t ≤ singlePathFDivRisk φ δ l ≤ max_t l_t` | `Equiv.Perm (Fin T)`, `Equiv.swap`, `ProbabilityTheory.fDivProbBall`, `ProbabilityTheory.uniformDist` | Follows the exact two-coordinate transposition proof of `main_revised.tex:436-440` and proves both endpoints of the empirical sandwich `L441` | `GENERALIZES` |
| Section 5 deviation-based $f$-Betas & Deviation CAPM (`main_revised.tex:443-448`, Eq. (25)) | `Papers.arxiv_2302_00452.assetDeviation`, `portfolioDeviation`, `singlePathFDivRisk_portfolioDeviation_nonneg`, `deviationFBeta`, `deviationHellingerBeta`, `sum_mul_deviationFBeta_eq_one`, `deviation_capm_excess`, `deviation_capm`, `deviationHellingerBeta_capm`, `deviation_capm_two_asset_witness` | Proper LSC convex `φ` on `[0, ∞)` with `φ 1 = 0`, `0 ≤ δ`, budget-constrained portfolio `∑ i, xStar_i = 1` minimizing deviation risk over excess return `E[r(x)] - r_f ≥ rBar > 0` with Slater witness and positive optimal deviation risk | Proves `E[r^i] - r_f = deviationFBeta_i * (E[r(xStar)] - r_f)` for every asset `i` and `∑ i, xStar_i * deviationFBeta_i = 1` | `EuclideanSpace ℝ (Fin I)`, `ProbabilityTheory.fDivProbBall` | Formalizes both Eq. (25) and the full Rockafellar--Uryasev--Zabarankin (2006) Deviation CAPM Security Market Line; jointly inhabited by `deviation_capm_two_asset_witness` (`δ = 1/3 > 0`) | `FAITHFUL` |
| Section 7 $f$-Drawdown Betas & Drawdown CAPM (`main_revised.tex:707-732`, Eqs. (26)--(29)) | `Papers.arxiv_2302_00452.cumReturn`, `marketDrawdown`, `IsPeakSelector`, `peakTime`, `paperAssetDrawdown`, `paperAssetDrawdown_aggregation_discrepancy`, `postPeakAssetDrawdown`, `sum_postPeakAssetDrawdown_mul_eq_marketDrawdown`, `portfolioDrawdown`, `subdifferential_portfolioDrawdown_eq`, `weightedDrawdownFBeta`, `drawdownFBeta`, `hellingerDrawdownBeta`, `sum_mul_drawdownFBeta_eq_one`, `drawdown_capm`, `drawdown_capm_of_unique_peak`, `hellingerDrawdownBeta_capm`, `drawdown_capm_tied_peak_counterexample`, `drawdown_capm_two_asset_witness` | `[NeZero T]`, cumulative return series; for `drawdown_capm`, proper LSC convex `φ` on `[0, ∞)` with `φ 1 = 0`, `0 ≤ δ`, `0 < rBar`, and positive drawdown risk (no unique-peak hypothesis required; `drawdown_capm_of_unique_peak` specializes to unique running peaks) | Formalizes verbatim inclusive `paperAssetDrawdown` with `T=2, I=1` discrepancy witness, repaired strict post-peak `postPeakAssetDrawdown` with convex-hull Danskin subdifferential, multi-peak `drawdown_capm` over active-peak weights, unique-peak reduction, and tied-peak counterexample | `Finset.Iic`, `Finset.Icc`, `Finset.Ioc`, `convexHull ℝ`, `EuclideanSpace ℝ (Fin I)` | Verified peak-endpoint shift & tied-peak counterexample (`## Formalization Notes` §6) and joint satisfiability (`δ = 1/3 > 0`, distinct Betas `1/3, 5/3`) on `drawdown_capm_two_asset_witness` | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |

# Dynamic Programs on Partially Ordered Sets (`arXiv:2308.02148`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of John Stachurski and Thomas J. Sargent, *Dynamic Programs on Partially
Ordered Sets* (`arXiv:2308.02148`, published in *SIAM Journal on Control and Optimization*, 2025,
DOI `10.1137/24m1696159`).

## Formalization Notes

The notes below record four mathematical statement discrepancies identified while formalizing
John Stachurski and Thomas J. Sargent, *Dynamic Programs on Partially Ordered Sets*
(`arXiv:2308.02148`, `adps_3.tex`; published in *SIAM Journal on
Control and Optimization*, 2025, DOI `10.1137/24m1696159`). Each item cites the exact compiled
source location in `adps_3.tex` (`arXiv:2308.02148`), explains the mathematical discrepancy, links
the compiling Lean counterexample on genuine domain carriers satisfying all standing assumptions,
and states the amended theorem proved under standard Lean axioms.

---

### 1. Lemma 4.1 (`adps_3.tex`, lines 954–970, `arXiv:2308.02148`)

- **Compiled statement**: In Subsection 4.1, Lemma 4.1
  states: *"If $(V, \mathcal{T})$ is order continuous and $V$ is countably chain complete, then the
  Bellman operator is order continuous on $V$."* (Note: in Section 4, regularity of $(V, \mathcal{T})$
  is not yet a standing assumption; regularity is adopted as a standing assumption only at the start
  of Section 5, line 1081.)
- **Note**: In Section 3 (Eq. (1), lines 520–524), the Bellman operator
  $T v := \bigvee_{\sigma \in \Sigma} T_\sigma v$ is defined only on the subset $V_G \subseteq V$ of
  points admitting a greedy policy (or, more generally, where the supremum
  $\bigvee_{\sigma \in \Sigma} T_\sigma v$ exists in $V$). Countable chain completeness (even
  together with a bounded order on $V$) guarantees suprema of countable chains, not suprema of
  arbitrary policy-indexed families $\{T_\sigma v\}_{\sigma \in \Sigma}$. Without assuming that the
  Bellman supremum exists at every $v \in V$ (`HasBellmanSup T`, which follows from `IsRegular T`
  by Lemma 3.1), $T$ need not be defined as a self-map $V \to V$ even when every policy operator
  $T_\sigma$ is constant (and hence $\omega$-order continuous, well-posed, and order stable).
- **Lean counterexample**:
  `Papers.arxiv_2308_02148.exists_omegaContinuous_countablyChainComplete_not_hasBellmanSup` in
  `Papers/arxiv_2308_02148/Basic.lean` constructs a nontrivial bounded countably chain-complete
  poset $V$ (subsets of $\mathbb{R}$ that are either countable, $\mathbb{R} \setminus \{2\}$,
  $\mathbb{R} \setminus \{3\}$, or $\mathbb{R}$, ordered by inclusion) and an uncountable policy
  family $\Sigma = (0, 1)$ of constant ($\omega$-order continuous) operators
  $T_s(v) := \{s\}$ for which $\{T_s(\bot) : s \in (0, 1)\}$ has two minimal upper bounds
  $\mathbb{R} \setminus \{2\}$ and $\mathbb{R} \setminus \{3\}$ and hence no least upper bound in
  $V$ (`¬ HasBellmanSup T`).
- **Amended statements**:
  - `Papers.arxiv_2308_02148.isOmegaContinuous_bellmanOp` (`Basic.lean`): under `HasBellmanSup T`,
    if $(V, \mathcal{T})$ is $\omega$-order continuous, then `bellmanOp T` is $\omega$-order
    continuous on $V$ (valid on any partial order $V$, without even requiring countable chain
    completeness).
  - `Papers.arxiv_2308_02148.isOmegaContinuous_bellmanOp_of_isRegular` (`Basic.lean`): specialization
    under `IsRegular T` (matching the standing assumption under which Lemma 4.1 is invoked in
    Section 6.2 to prove Theorem 5.3).

---

### 2. Subsection 3.6 (`adps_3.tex`, lines 835–875, Eq. (10) vs. Eq. (11), `arXiv:2308.02148`)

- **Compiled statement**: In Subsection 3.6 (*Example: Structural Estimation*), Eq. (10)
  (lines 849–854) writes the expected post-action value Bellman equation for Rust-style discrete
  choice as
  $$g(x, a) = \sum_{x'} \left( \int \max_{a' \in \mathsf{A}} \{ r(x', a', e') + \beta g(x', a') \} \, \nu(\mathrm{d}e') \right) P(x, a, x'),$$
  with $\max_{a' \in \mathsf{A}}$ inside the shock integral $\int \cdots \nu(\mathrm{d}e')$. Lines
  856–875 then set the policy space to state-only maps $\Sigma = \mathsf{A}^{\mathsf{X}}$ and define
  $$(T_\sigma g)(x, a) = \sum_{x'} \left( \int \{ r(x', \sigma(x'), e') + \beta g(x', \sigma(x')) \} \, \nu(\mathrm{d}e') \right) P(x, a, x') \qquad (\text{Eq. (11)}),$$
  stating (lines 870–871) that $g = \bigvee_{\sigma \in \Sigma} T_\sigma g$ is equivalent to
  Eq. (10).
- **Note**: Because $\sigma \in \mathsf{A}^{\mathsf{X}}$ depends only on the next state $x'$
  and not on the shock realization $e'$, taking the pointwise supremum over
  $\sigma \in \mathsf{A}^{\mathsf{X}}$ in Eq. (11) places $\max_{a' \in \mathsf{A}}$
  *outside* the integral $\int \cdots \nu(\mathrm{d}e')$:
  $$(T g)(x, a) = \sum_{x'} \max_{a' \in \mathsf{A}} \left( \int r(x', a', e') \, \nu(\mathrm{d}e') + \beta g(x', a') \right) P(x, a, x').$$
  By Jensen's inequality, $\max_{a'} \int \le \int \max_{a'}$, and the inequality is strict whenever
  the optimal action varies across positive-probability shock realizations $e'$.
- **Lean counterexample**:
  `Papers.arxiv_2308_02148.exists_rustPolicyOp_not_eq_stbe` in
  `Papers/arxiv_2308_02148/EmpiricalStructural.lean` exhibits finite spaces
  $\mathsf{X} = \mathsf{A} = \mathsf{E} = \mathrm{Bool}$, a uniform probability measure $\nu$ on
  $\mathsf{E}$, bounded measurable rewards $r(x', a', e') = \mathbf{1}_{a' = e'}$, $\beta = 1/2$,
  and a Markov transition kernel $P$ for which the unique Bellman fixed point of `rustPolicyOp` over
  $\Sigma = \mathsf{A}^{\mathsf{X}}$ satisfies $g \equiv 1$ whereas the right-hand side of
  Eq. (10) evaluates to $3/2 \ne 1$.
- **Amended statements**:
  - `Papers.arxiv_2308_02148.satisfiesBellman_rustPolicyOp_iff` (`EmpiricalStructural.lean`): exact
    Bellman equation characterized by Eq. (11) over state-only policies
    $\Sigma = \mathsf{A}^{\mathsf{X}}$ (with $\max_{a' \in \mathsf{A}}$ outside the integral; Example
    4.3 also holds verbatim on this ADP via
    `isADPOrderStable_rustBoundedPolicyOp`).
  - `Papers.arxiv_2308_02148.satisfiesBellman_rustPolicyOp_iff_stbe_of_addSeparable`
    (`EmpiricalStructural.lean`): when shock differences $r(x', a', e') - r(x', a'', e')$ are
    independent of $e'$ (e.g., shock-independent or state-only additive shocks), `SatisfiesBellman`
    for `rustPolicyOp` agrees with Eq. (10).
  - `Papers.arxiv_2308_02148.satisfiesBellman_rustShockPolicyOp_iff` and
    `Papers.arxiv_2308_02148.isRegular_rustShockPolicyOp` (`EmpiricalStructural.lean`): replacing
    $\mathsf{A}^{\mathsf{X}}$ by measurable shock-contingent policies
    `RustShockPolicy X A E` (`x' ↦ e' ↦ a'` with measurable action fibers) yields a regular ADP
    `rustShockPolicyOp` whose Bellman equation is equivalent to Eq. (10) verbatim for
    all bounded measurable rewards (including standard Rust additive action-specific shocks
    $r(x', a', e') = u(x', a') + e'(a')$).

---

### 3. Proposition 7.3 (`adps_3.tex`, lines 1534–1545 and 1603–1626, `arXiv:2308.02148`)

- **Compiled statement**: In Subsection 7.2 (*Firm Valuation*), lines 1534–1538
  introduce the ambient firm-exit ADP $(L_1, \mathcal{T})$ with policy operators
  $T_\sigma v = \pi + K(\sigma q + (1 - \sigma) v)$ (Eq. (18), $\pi, q \in L_1^+$,
  $K \ge 0$), and lines 1541–1545 invoke Assumption 7.1 ($\rho(K) < 1$) to define
  $\bar v := (I - K)^{-1}(\pi + K q)$ and restrict the value space to the order interval
  $V = [0, \bar v]$. Proposition 7.3 (lines 1603–1607) then states: *"Let
  $\pi$ be nonzero and let $K$ be weakly compact and irreducible on $L_1$. In this setting, if
  $(V, \mathcal{T})$ is well-posed, then Assumption 7.1 holds."* Its proof (lines 1615–1618) takes
  the fixed point $v \in V$ of $T_0 v = \pi + K v$ and uses $v = \pi + K v \ge \pi \ge 0$ to pair
  with a strictly positive Krein–Rutman dual eigenvector $e \in L_\infty^+$.
- **Note**: Defining $V = [0, \bar v]$ via $\bar v = (I - K)^{-1}(\pi + K q)$ already
  presupposes $\rho(K) < 1$ (or existence of a positive Neumann inverse), making a literal statement
  on $V = [0, \bar v]$ circular, whereas if $(V, \mathcal{T})$ is interpreted as the $\rho(K)$-free
  ambient ADP $(L_1, \mathcal{T})$ introduced at line 1538, a fixed point $v \in L_1$ of
  $T_0 v = \pi + K v$ need not be nonnegative ($v = \pi + K v \ge \pi$ holds only when $K v \ge 0$,
  as holds on $L_1^+$). When $\rho(K) > 1$ and $1 \notin \sigma(K)$, $(I - K)$ is invertible on
  signed $L_1$, so every $T_\sigma$ can admit a unique fixed point in signed $L_1$ while
  $\rho(K) > 1$.
- **Lean counterexample**:
  `Papers.arxiv_2308_02148.exists_isWellPosed_firmAmbientOp_not_gelfandRadius_lt_one` in
  `Papers/arxiv_2308_02148/FirmValuation.lean` constructs on $X = \mathrm{Bool}$ with counting
  measure $\varphi = \mathrm{count}$, nonzero $\pi \equiv 1 \in L^1_+(\varphi)$, $q = 0$, and the
  weakly compact ideal-irreducible positive swap operator $(K w)(b) := 2 w(\neg b)$ (built via
  `firmKernelDiscountCLM` at $\beta \equiv 2$) that the signed ambient ADP `firmAmbientOp` on
  `Lp ℝ 1 φ` is well-posed — its four `{0, 1}` policies have unique fixed points $(1, 1)$, $(3, 1)$,
  $(1, 3)$, and $(-1, -1)$ — while $\rho(K) = 2 \not< 1$.
- **Amended statements**:
  - `Papers.arxiv_2308_02148.gelfandRadius_lt_one_of_isWellPosed_firmNonnegOp`
    (`FirmValuation.lean`): on the $\rho(K)$-independent nonnegative cone $L^1_+(\varphi)$
    (`FirmNonnegSpace φ`), if $\pi \ge 0$ is nonzero, $q \ge 0$, $K \ge 0$ is weakly compact and
    ideal-irreducible on `Lp ℝ 1 φ`, and `firmNonnegOp` is well-posed, then `gelfandRadius ℝ K < 1`
    (Assumption 7.1 holds).
  - `Papers.arxiv_2308_02148.gelfandRadius_lt_one_of_isWellPosed_firmSubspace`
    (`FirmValuation.lean`): more generally, for any $\mathcal{T}$-invariant subset
    $S \subseteq L^1_+(\varphi)$, well-posedness of the restricted ADP on $S$ implies
    `gelfandRadius ℝ K < 1`.

---

### 4. Subsection 7.1 (`adps_3.tex`, lines 1432–1440, `arXiv:2308.02148`)

- **Compiled statement**: In the risk-sensitive Markov-kernel illustration of Subsection 7.1
  (*Non-EU Discrete Choice*), lines 1416–1440 let $P$ be an arbitrary stochastic
  kernel from $\mathsf{G} = \mathsf{X} \times \mathsf{A}$ to $\mathsf{X}$, $\theta \ne 0$, and
  $(\mathcal{E} h)(x, a) = \frac{1}{\theta} \ln \int \exp(\theta h(x')) \, P(x, a, \mathrm{d}x')$,
  and state (lines 1434–1438) that $\sigma \in \Sigma$ is optimal if and only if
  $\sigma(x') \in \arg\max_{a' \in \mathsf{A}} \{ r(x', a') + \beta g^*(x', a') \}$ for all
  $x' \in \mathsf{X}$.
- **Note**: In the post-action value formulation
  $(T_\sigma g)(x, a) = \frac{1}{\theta} \ln \int \exp(\theta [r(x', \sigma(x')) + \beta g(x', \sigma(x'))]) \, P(x, a, \mathrm{d}x')$,
  the policy choice $\sigma(x')$ enters $T_\sigma$ only through integration against $P(x, a, \cdot)$.
  Consequently, while pointwise maximization at all $x' \in \mathsf{X}$ is unconditionally sufficient
  for optimality (`isOptimalPolicy_riskSensitivePolicyOp_of_forall_le`), the `only if` direction holds
  at a state $x'_0 \in \mathsf{X}$ only when $x'_0$ has positive incoming transition mass
  ($\exists (x, a) \in \mathsf{G},\, P(x, a, \{x'_0\}) \ne 0$). If $P(x, a, \{x'_0\}) = 0$ for every
  $(x, a) \in \mathsf{G}$, altering $\sigma(x'_0)$ leaves the operator $T_\sigma$ and its fixed point
  $v_\sigma$ unchanged, so an optimal policy need not maximize $a' \mapsto r(x'_0, a') + \beta g^*(x'_0, a')$
  at $x'_0$.
- **Lean counterexample**:
  `Papers.arxiv_2308_02148.exists_isOptimalPolicy_riskSensitivePolicyOp_not_forall_le` in
  `Papers/arxiv_2308_02148/DiscreteChoice.lean` constructs on finite spaces
  $\mathsf{X} = \mathsf{A} = \mathrm{Bool}$ with Markov kernel $P(x, a) = \delta_{\mathrm{false}}$,
  $\theta = 1 \ne 0$, $\beta = 1/2 \in [0, 1)$, and deterministic reward
  $r(\mathrm{true}, \mathrm{true}) = 1$ ($0$ otherwise) that $g^* \equiv 0$ and $\sigma \equiv \mathrm{false}$
  is optimal (`IsOptimalPolicy`), yet at the unreachable state $x' = \mathrm{true}$,
  $r(\mathrm{true}, \mathrm{true}) + \beta g^*(\mathrm{true}, \mathrm{true}) = 1 > 0 =
  r(\mathrm{true}, \sigma(\mathrm{true})) + \beta g^*(\mathrm{true}, \sigma(\mathrm{true}))$.
- **Amended statements**:
  - `Papers.arxiv_2308_02148.isOptimalPolicy_riskSensitivePolicyOp_iff_forall_reachable_le`
    (`DiscreteChoice.lean`): unconditional equivalence characterizing `IsOptimalPolicy` for any
    Markov kernel $P$ and $\theta \ne 0$ by pointwise maximization at all post-transition states $x'$
    satisfying $\exists p \in \mathsf{X} \times \mathsf{A},\, P(p, \{x'\}) \ne 0$.
  - `Papers.arxiv_2308_02148.isOptimalPolicy_riskSensitivePolicyOp_iff_forall_le`
    (`DiscreteChoice.lean`): under state reachability `∀ x', ∃ p, P p {x'} ≠ 0`, `IsOptimalPolicy`
    is equivalent to pointwise maximization at every $x' \in \mathsf{X}$.

## Source & Attribution

- **Title**: *Dynamic Programs on Partially Ordered Sets*
- **Author(s)**: John Stachurski, Thomas J. Sargent
- **Copyright**: Copyright © 2023 John Stachurski, Thomas J. Sargent (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02148 (`arXiv:2308.02148v4`, `adps_3.tex`); DOI: https://doi.org/10.1137/24m1696159; *SIAM Journal on Control and Optimization* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, lemma, proposition, theorem, corollary, and concrete mathematical
example in the compiled source (`adps_3.tex`) is formalized and
proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
megatheorems and zero open-conjecture hypotheses. Figure 1 (`firm_exit.pdf`, lines 1577–1596) is an
illustrative numerical VFI plot and involves no additional mathematical claims beyond Subsection
7.2. Four minor statement discrepancies in `adps_3.tex` (Lemma 4.1, Subsection
3.6 Eq. (10) vs. Eq. (11), Proposition 7.3, and
Subsection 7.1 post-action risk-sensitive optimality on unreachable states) are documented in
`## Formalization Notes` alongside machine-checked counterexamples and sharp amended theorems.

## Module & Section Mapping

All paper-specific declarations live inside `namespace Papers.arxiv_2308_02148` and are exported by
[`Papers/arxiv_2308_02148/`](Papers/arxiv_2308_02148/):

| Source section (`adps_3.tex`) | Module | Key declarations |
|:--- |:--- |:--- |
| Section 2: Posets, chain completeness, $\omega$-order continuity, order stability (Theorem 2.1, Example 2.1, Lemma 2.2) | [`PaperLib/Order/Domain/FixedPoint.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Order/Domain/FixedPoint.lean), [`Basic.lean`](Papers/arxiv_2308_02148/Basic.lean) | `Order.MonotoneTendsto`, `Order.IsChainComplete`, `Order.IsOmegaChainComplete`, `Order.IsCountablyDedekindComplete`, `Order.IsOmegaContinuous`, `Order.IsOrderStable`, `Order.nonempty_fixedPoints_of_isChainComplete`, `Order.isOrderStable_of_subsingleton_fixedPoints_of_isChainComplete` |
| Section 3: Abstract dynamic programs, greedy policies, Bellman operator, subsolutions (Lemmas 3.1–3.2) | [`Basic.lean`](Papers/arxiv_2308_02148/Basic.lean) | `IsGreedy`, `IsRegular`, `greedyDom`, `lifetimeValues`, `SatisfiesBellman`, `HasBellmanSup`, `bellmanSubsol`, `bellmanOn`, `bellmanOp`, `apply_eq_bellmanOp_iff_isGreedy`, `lifetimeValues_subset_bellmanSubsol` |
| Subsections 3.1–3.3 & Examples 4.1–4.2, 4.4–4.5: Finite MDPs, risk-sensitive Q-learning, distributional DP on $(\mathcal{P}(\mathbb{R}), \preceq_{\mathrm{sd}})$ | [`MDPExamples.lean`](Papers/arxiv_2308_02148/MDPExamples.lean) | `mdpPolicyOp`, `isADPOrderStable_mdpPolicyOp`, `isOptimalPolicy_mdpPolicyOp_iff`, `bellmanOptimalityPrinciple_mdpPolicyOp`, `fundamentalOptimalityHolds_mdpPolicyOp`, `riskSensitiveQOp`, `satisfiesBellman_riskSensitiveQOp_iff`, `StochDomLaw`, `distributionalPolicyOp`, `isWellPosed_distributionalPolicyOp` |
| Subsections 3.4–3.6 & Example 4.3: Empirical DP, approximate DP, dynamic structural estimation | [`EmpiricalStructural.lean`](Papers/arxiv_2308_02148/EmpiricalStructural.lean) | `empiricalPolicyOp`, `approxADP`, `rustPolicyOp`, `rustBoundedPolicyOp`, `isADPOrderStable_rustBoundedPolicyOp`, `RustShockPolicy`, `rustShockPolicyOp`, `satisfiesBellman_rustShockPolicyOp_iff`, `exists_rustPolicyOp_not_eq_stbe` |
| Subsections 4.1–4.2: ADP stability, $\omega$-order continuity, optimality, Bellman's principle (Lemmas 4.1–4.2) | [`Basic.lean`](Papers/arxiv_2308_02148/Basic.lean), [`Algorithms.lean`](Papers/arxiv_2308_02148/Algorithms.lean) | `IsFiniteADP`, `IsWellPosed`, `policyValue`, `IsADPOrderStable`, `IsADPOmegaContinuous`, `isOmegaContinuous_bellmanOp`, `IsOptimalPolicy`, `BellmanOptimalityPrinciple`, `FundamentalOptimalityHolds`, `satisfiesBellman_iff_bellmanOptimalityPrinciple`, `unboundedShiftADP`, `shiftOneADP`, `expandingADP` |
| Subsection 4.3 & Section 6.1: VFI, HPI, OPI, ranking inequalities, convergence transfer (Lemmas 6.1–6.2, Corollary 6.3) | [`Algorithms.lean`](Papers/arxiv_2308_02148/Algorithms.lean) | `howardOp`, `optimisticOp`, `VFIConverges`, `HPIConverges`, `HPIConvergesFinitely`, `OPIConverges`, `le_bellmanOp_le_optimisticOp_le_howardOp`, `iterate_bellmanOp_le_and_monotone_of_upwardStable`, `opiConverges_and_hpiConverges_of_exists_isOptimalPolicy_of_vfiConverges` |
| Section 5 & Subsection 6.2: Main optimality and algorithmic convergence theorems (Theorems 5.1–5.5) | [`Optimality.lean`](Papers/arxiv_2308_02148/Optimality.lean) | `fundamentalOptimalityHolds_of_downwardStable`, `fundamentalOptimalityHolds_of_isChainComplete`, `fundamentalOptimality_and_convergence_of_isOmegaContinuous`, `fundamentalOptimalityHolds_and_hpiConvergesFinitely_of_isFiniteADP`, `fundamentalOptimality_and_convergence_of_isCountablyDedekindComplete` |
| Subsection 7.1: Non-expected utility discrete choice & risk-sensitive Markov kernels (Proposition 7.1) | [`DiscreteChoice.lean`](Papers/arxiv_2308_02148/DiscreteChoice.lean) | `IsCertaintyEquivalent`, `IsConstantSubadditive`, `nonEUPolicyOp`, `contractingWith_nonEUPolicyOp`, `fundamentalOptimality_and_hpi_of_isCertaintyEquivalent`, `riskSensitiveKernelCE`, `riskSensitivePolicyOp`, `isOptimalPolicy_riskSensitivePolicyOp_iff_forall_reachable_le`, `exists_isOptimalPolicy_riskSensitivePolicyOp_not_forall_le`, `boolRiskSensitive_witness` |
| Subsection 7.2: Firm valuation with endogenous exit in $L^1(\varphi)$ (Assumption 7.1, Propositions 7.2–7.3) | [`PaperLib/MeasureTheory/Function/L1DunfordPettis.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/MeasureTheory/Function/L1DunfordPettis.lean), [`PaperLib/Analysis/Normed/KreinRutman/Irreducible.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Normed/KreinRutman/Irreducible.lean), [`FirmValuation.lean`](Papers/arxiv_2308_02148/FirmValuation.lean) | `FirmExitPolicy`, `firmKernelDiscountCLM`, `firmAmbientOp`, `firmNonnegOp`, `FirmValueSpace`, `firmPolicyOp`, `fundamentalOptimality_and_convergence_firmPolicyOp`, `gelfandRadius_lt_one_of_isWellPosed_firmNonnegOp`, `exists_isWellPosed_firmAmbientOp_not_gelfandRadius_lt_one`, `firmValuation_joint_witness` |

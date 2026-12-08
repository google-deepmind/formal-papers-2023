# Power of $k$ Choices in the Semi-Random Graph Process (`arXiv:2302.13330`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Power of $k$ Choices in the Semi-Random Graph Process* by Paweł Prałat and Harjas Singh (`arXiv:2302.13330`, *The Electronic Journal of Combinatorics*, 2024, DOI: https://doi.org/10.37236/11909).

## Source & Attribution

- **Title**: *Power of $k$ Choices in the Semi-Random Graph Process*
- **Author(s)**: Paweł Prałat, Harjas Singh
- **Copyright**: Copyright © 2024 Paweł Prałat, Harjas Singh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13330 (`arXiv:2302.13330v2`); DOI: https://doi.org/10.37236/11909; *The Electronic Journal of Combinatorics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Overview

All definitions, strategies, differential-equation systems, cleanup algorithms, counterexamples, and theorems in `Papers/arxiv_2302_13330/` are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

The paper generalizes the semi-random multigraph process to $k \ge 1$ uniform random square choices per round on $n$ vertices (`SemiRandomStrategy n k` on canonical `TauCeti` multigraphs `Graph (Fin n) ℕ`) and establishes thresholds and asymptotic bounds for three monotone graph properties:

1. **Preliminaries & Differential Equation Method (Section 2)**: Binomial/Bernoulli Chernoff bounds (`ConcentrationAndODE.lean`), Picard–Lindelöf maximal ODE solutions (`ConcentrationAndODE.lean`), and Warnke's stopping-time Differential Equation Method (`differential_equation_method` and `differential_equation_method_maximal` in `DifferentialEquationMethod.lean`), together with a counterexample (`erratum1_counterexample` in `DifferentialEquationErratum.lean`) showing why $\gamma > 0$ requires truncating the conditional drift to step-bounded increments.
2. **Minimum Degree at Least $\ell$ (Section 3)**: Coupling optimality of the greedy minimum-degree strategy $\mathcal{S}_0$ (`greedyMinDegStrategy_dominates` in `GreedyOptimality.lean`), exact multi-phase ODE threshold $\tau_{\mathcal{P}_\ell}(k) = c_{\ell,k} \ge \ell/2$ (`semiRandomTau_minDegreeProp_eq` and `minDegThreshold_ge` in `MinDegreeThreshold.lean`), and sharp asymptotics $\frac{\ell}{2} \le \tau_{\mathcal{P}_\ell}(k) \le \frac{\ell}{2}(1 + \mathcal{O}(\sqrt{\log \ell / \ell}))$ as $\ell \to \infty$ and $\frac{\ell}{2} \le \tau_{\mathcal{P}_\ell}(k) \le \frac{\ell}{2}(1 + \mathcal{O}(\log k / k))$ as $k \to \infty$ (`MinDegreeLarge.lean`).
3. **Perfect Matchings (Section 4)**: Deferred-exposure analysis of the adaptive augmenting-path strategy and ODE system (5), two-stage augmenting-path cleanup saturating $\le \varepsilon n$ remaining vertices in $\le 100 \sqrt{\varepsilon}\, n$ steps (`MatchingCleanup.lean`), upper bound $\tau_{\mathtt{PM}}(k) \le u_k + 10^{-5}$ with $u_k \ge 1/2$ (`evenSemiRandomTau_perfectMatchingProp_le` and `semiRandomTau_nearPerfectMatchingProp_le` in `PerfectMatching.lean`), and large-$k$ asymptotics $\frac{1}{2} \le \tau_{\mathtt{PM}}(k) \le \frac{1}{2}(1 + \mathcal{O}(\sqrt{\log k / k}))$ (`MatchingLarge.lean`). Both even-order perfect matchings and all-order near-perfect matchings ($\lfloor n/2 \rfloor$ edges) are formalized alongside the odd-$n$ parity impossibility proof (`semiRandomTau_perfectMatchingProp_eq_top` in `Properties.lean`).
4. **Hamiltonian Cycles (Section 5)**: Deferred-exposure analysis of the $5$-case adaptive path/matching/red-green-useless-permissible strategy (`HamiltonianStrategy.lean`, `HamiltonianDeferred.lean`), ODE system (12) blowup threshold $u_k \in [1, 3)$ via a rational-barrier Lyapunov function (`HamiltonianODECore.lean`, `HamiltonianODE.lean`), path-splicing and cycle-closing cleanup absorbing $\le \varepsilon n$ vertices in $O(\sqrt{\varepsilon}\, n + n^{3/4}\log^2 n)$ rounds (`PathCleanup.lean`, `PathSplicingBatch.lean`, `PathAbsorption.lean`), upper bound $\tau_{\mathtt{HAM}}(k) \le u_k$ with $u_k \in [1, 3)$ (`semiRandomTau_hamiltonianProp_le` in `HamiltonianCycle.lean`), and large-$k$ asymptotics $1 \le \tau_{\mathtt{HAM}}(k) \le 1 + \mathcal{O}(\sqrt{\log k / k})$ (`HamiltonianLarge.lean`).

*Note on Tables 1–3*: As noted in `main.tex:175`, the decimal entries in Tables 1, 2, and 3 were computed externally via Maple numerical integration of the ODE systems (4), (5), and (12). The Lean development formalizes the exact ODE systems, maximal solutions, blowup thresholds $c_{\ell,k} \ge \ell/2$, $u_k^{\mathtt{PM}} \in [1/2, 2)$, and $u_k^{\mathtt{HAM}} \in [1, 3)$, and all analytical bounds and theorems of the paper.

## Source-to-Lean Correspondence

| Source Item (`main.tex`) | Mathematical Content | Primary Lean Declarations (`Papers.arxiv_2302_13330`) | Module |
| :--- | :--- | :--- | :--- |
| Sec. 1.1 (`L144–164`) | $k$-process, strategies, $\hat{\tau}_{\mathcal{P}}$, $\tau_{\mathcal{P}}(k)$, monotonicity in $q$ and $k$ | `SemiRandomStrategy`, `strategyHatTau`, `hatTau`, `semiRandomTau`, `evenSemiRandomTau`, `semiRandomTau_anti_choices` | `Defs.lean` |
| Sec. 1.2, 3–5 (`L165–176`) | Monotone properties $\mathcal{P}_\ell$, `PM`, `HAM`, handshaking & degree lower bounds | `minDegreeProp`, `perfectMatchingProp`, `nearPerfectMatchingProp`, `hamiltonianProp`, `hamiltonianProp_iff_toSimpleGraph_isHamiltonian` | `Properties.lean` |
| Sec. 2.2 (`L191–201`) | Upper/lower Chernoff bounds (1)–(2) for independent Bernoulli sums | `prob_sum_bernoulli_ge_add_le`, `prob_sum_bernoulli_le_sub_le` | `ConcentrationAndODE.lean` |
| Thm. 2.1 (`L210–239`) | Differential Equation Method (repaired truncated trend + $\gamma = 0$ corollary + $\gamma > 0$ counterexample) | `differential_equation_method`, `differential_equation_method_maximal`, `differential_equation_method_zero_gamma`, `erratum1_counterexample` | `DifferentialEquationMethod.lean`, `DifferentialEquationErratum.lean` |
| Lem. 3.1 (`L280–282`) | Greedy minimum-degree strategy $\mathcal{S}_0$ dominates any strategy $\mathcal{S}$ | `greedyMinDegStrategy_dominates`, `SemiRandomStrategy.IsMinDegGreedy.dominates`, `hatTau_minDegreeProp_eq_greedyMinDegStrategy` | `GreedyOptimality.lean` |
| Thm. 3.2 (`L304–306`) | Exact threshold $\tau_{\mathcal{P}_\ell}(k) = c_{\ell,k}$ with $c_{\ell,k} \ge \ell/2$ from ODE system (4) | `minDegThreshold`, `semiRandomTau_minDegreeProp_eq`, `minDegThreshold_ge` | `MinDegreeAnalysis.lean`, `MinDegreeThreshold.lean` |
| Thm. 3.3 (`L351–356`) | Fixed $k \ge 1$: $\frac{\ell}{2} \le \tau_{\mathcal{P}_\ell}(k) \le \frac{\ell}{2}(1 + \mathcal{O}(\sqrt{\log \ell / \ell}))$ | `semiRandomTau_minDegreeProp_large_degree_bounds`, `isBigO_semiRandomTau_minDegreeProp_large_degree`, `tendsto_semiRandomTau_minDegreeProp_div_large_degree` | `MinDegreeLarge.lean` |
| Thm. 3.4 (`L378–383`) | Fixed $\ell$: $\frac{\ell}{2} \le \tau_{\mathcal{P}_\ell}(k) \le \frac{\ell}{2}(1 + \mathcal{O}(\log k / k))$ | `semiRandomTau_minDegreeProp_large_choices_bounds`, `isBigO_semiRandomTau_minDegreeProp_large_choices`, `tendsto_semiRandomTau_minDegreeProp_large_choices` | `MinDegreeLarge.lean` |
| Thm. 4.1 (`L446–449`) | Perfect matching upper bound $\tau_{\mathtt{PM}}(k) \le u_k + 10^{-5}$ with $u_k \ge 1/2$ | `pmThreshold`, `one_half_le_pmThreshold`, `pmThreshold_lt_two`, `evenSemiRandomTau_perfectMatchingProp_le`, `semiRandomTau_nearPerfectMatchingProp_le` | `PerfectMatchingODE.lean`, `PerfectMatching.lean` |
| Thm. 4.2 (`L504–509`) | Large $k$: $\frac{1}{2} \le \tau_{\mathtt{PM}}(k) \le \frac{1}{2}(1 + \mathcal{O}(\sqrt{\log k / k}))$ | `evenSemiRandomTau_perfectMatchingProp_large_choices_bounds`, `semiRandomTau_nearPerfectMatchingProp_large_choices_bounds`, `isBigO_evenSemiRandomTau_perfectMatchingProp_large_choices`, `isBigO_semiRandomTau_nearPerfectMatchingProp_large_choices` | `MatchingLarge.lean` |
| Thm. 5.1 (`L584–586`) | Hamiltonian cycle upper bound $\tau_{\mathtt{HAM}}(k) \le u_k$ with $u_k \in [1, 3)$ | `hamThreshold`, `one_le_hamThreshold_lt_three`, `semiRandomTau_hamiltonianProp_le`, `evenSemiRandomTau_hamiltonianProp_le` | `HamiltonianODE.lean`, `HamiltonianCycle.lean` |
| Thm. 5.2 (`L664–669`) | Large $k$: $1 \le \tau_{\mathtt{HAM}}(k) \le 1 + \mathcal{O}(\sqrt{\log k / k})$ | `semiRandomTau_hamiltonianProp_large_choices_bounds`, `isBigO_semiRandomTau_hamiltonianProp_large_choices`, `tendsto_semiRandomTau_hamiltonianProp_large_choices` | `HamiltonianLarge.lean` |

## Formalization Notes

Two repairable source discrepancies were identified during formalization. Each is accompanied by a counterexample theorem on genuine mathematical carriers proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with a sharp repaired formulation under which all downstream results of the paper are proved in full:

1. **Theorem 2.1 ($\gamma > 0$ untruncated trend hypothesis, `main.tex:210–239`)**: Disproved in the literal untruncated form for $\gamma > 0$ by `Papers.arxiv_2302_13330.erratum1_counterexample` (`DifferentialEquationErratum.lean`) and repaired via step-bounded indicator conditioning in `Papers.arxiv_2302_13330.differential_equation_method` (`DifferentialEquationMethod.lean`).
2. **Section 4 (odd-$n$ parity in $\tau_{\mathtt{PM}}(k)$, `main.tex:161, 408–413, 446–449, 504–509`)**: Unrestricted $\limsup_{n \to \infty}$ yields $\tau_{\mathtt{PM}}(k) = \infty$ due to odd $n$ (`Papers.arxiv_2302_13330.semiRandomTau_perfectMatchingProp_eq_top` in `Properties.lean`); repaired and proved both along even vertex orders (`evenSemiRandomTau perfectMatchingProp k`) and across all orders for matchings of size $\lfloor n/2 \rfloor$ (`semiRandomTau nearPerfectMatchingProp k`).

### Note 1: Untruncated Trend Hypothesis in Theorem 2.1 when $\gamma > 0$

- **Source location**: `main.tex`, Section 2.3, Theorem 2.1 (Differential Equation Method, lines 210–239; specifically `Trend Hypothesis` at lines 221–222 and `Boundedness Hypothesis` at lines 223–225).
- **Statement in source**: Theorem 2.1 assumes:
  - *(ii) Trend Hypothesis*: $|\mathbb{E}[Y_k(t+1) - Y_k(t) \mid \mathcal{F}_t] - F_k(t/n, Y_1(t)/n, \dots, Y_a(t)/n)| \le \delta$ for $t \le \min\{T, T_{\mathcal{D}} - 1\}$, and
  - *(iii) Boundedness Hypothesis*: with probability at least $1 - \gamma$, $|Y_k(t+1) - Y_k(t)| \le \beta$ for all $k \in [a]$ and $t \le \min\{T, T_{\mathcal{D}} - 1\}$,
  and concludes that with probability at least $1 - 2a \exp(-n \lambda^2 / (8 S \beta^2)) - \gamma$, $\max_{0 \le t \le \min\{T, \sigma n\}} \max_{1 \le k \le a} |Y_k(t) - y_k(t/n) n| < 3 \lambda \exp(LS) n$.
- **Mathematical discrepancy**: When $\gamma = 0$, the literal statement holds verbatim. When $\gamma > 0$, however, the `Boundedness Hypothesis` permits rare large jumps outside the bounded-step event of total probability at most $\gamma$. Rare large negative jumps of probability $\le \gamma / n$ per step can exactly balance a steady positive drift on the bounded-step event so that the *untruncated* conditional expectation satisfies $\mathbb{E}[Y_k(t+1) - Y_k(t) \mid \mathcal{F}_t] = 0 = F_k$ ($\delta = 0$), while every trajectory inside the bounded-step event deterministically drifts out of the $3 \lambda \exp(LS) n$ tube. In Warnke's extension (*On Wormald's differential equation method*, Lemma 9, cited at `main.tex:206`), the trend hypothesis is instead imposed on the step-bounded indicator increment $(Y_k(t+1) - Y_k(t)) \cdot \mathbf{1}_{\mathcal{B}_t}$ (or equivalently coupled with an integrable bad-step tail bound).
- **Formalized counterexample**: `Papers.arxiv_2302_13330.erratum1_counterexample` (`Papers/arxiv_2302_13330/DifferentialEquationErratum.lean`), proved under standard Lean axioms. It constructs an explicit finite probability space ($a = 1$, $n = 1024$, $L = 0$, $R = 1$, $S = \sigma_0 = 1$, $\delta = 0$, $\beta = 1/256$, $\gamma = 1/8$, $\lambda = 1/1024$, $F \equiv 0$ on $\mathcal{D} = (-2, 2) \times (-5, 5)$) satisfying every literal hypothesis of Theorem 2.1 while the concentration event has probability at most $1/8 < 111/128 \le 1 - 2a \exp(-n \lambda^2 / (8 S \beta^2)) - \gamma$.
- **Repaired formulation and downstream proofs**: `Papers.arxiv_2302_13330.differential_equation_method` and `Papers.arxiv_2302_13330.differential_equation_method_maximal` (`Papers/arxiv_2302_13330/DifferentialEquationMethod.lean`) state the trend bound on the indicator-truncated increment $\mathbb{E}[\mathbf{1}_{\mathcal{B}_t} (Y_k(t+1) - Y_k(t)) \mid \mathcal{F}_t]$, where $\mathcal{B}_t \in \mathcal{F}_{t+1}$ enforces $|Y_k(t+1) - Y_k(t)| \le \beta$ and $\mathbb{P}(\mathrm{Good}^c) \le \gamma$ on an event $\mathrm{Good} \subseteq \bigcap_{t < T_{\mathcal{D}}} \mathcal{B}_t$. For $\gamma = 0$, `Papers.arxiv_2302_13330.differential_equation_method_zero_gamma` recovers the exact untruncated statement used in Section 3.2. For $\gamma > 0$ in Sections 4.1 and 5.1, uniform boundedness $|Y_j(t+1) - Y_j(t)| \le n$ combined with the Chernoff red/green load tail $O(n^{-6})$ per step yields the truncated trend hypothesis with $\delta = O(1/n)$ (`pm_condExp_trend_bound` in `PerfectMatching.lean` and `ham_condExp_trend_bound` in `HamiltonianCycle.lean`), establishing Theorems 4.1 and 5.1 in full.

### Note 2: Vertex-Count Parity in the Perfect Matching Threshold $\tau_{\mathtt{PM}}(k)$

- **Source location**: `main.tex`, Section 1.1 line 161 and Section 4 lines 408–413, Theorem 4.1 (lines 446–449), and Theorem 4.2 (large-$k$ perfect matching bounds, lines 504–509).
- **Statement in source**: Line 161 defines the normalized threshold
  $$\tau_{\mathcal{P}}(k) := \lim_{q \to 1^-} \limsup_{n \to \infty} \frac{\hat{\tau}_{\mathcal{P}}(q, n, k)}{n}$$
  over all integers $n \ge 1$, and Section 4 states finite upper bounds $\tau_{\mathtt{PM}}(k) \le u_k + 10^{-5}$ (Theorem 4.1) and $\frac{1}{2} \le \tau_{\mathtt{PM}}(k) \le \frac{1}{2}(1 + \mathcal{O}(\sqrt{\log k / k}))$ (Theorem 4.2) for the property `PM` of having a perfect matching.
- **Mathematical discrepancy**: A perfect matching partitions the vertex set $[n]$ into disjoint $2$-element edges and therefore exists only when $n$ is even. For every odd $n = 2m + 1$ and every $q > 0$, no strategy can achieve a perfect matching on $[n]$, so $\hat{\tau}_{\mathtt{PM}}(q, 2m + 1, k) = \infty$ and the unrestricted $\limsup_{n \to \infty}$ in line 161 evaluates to $\infty$. As is standard in random graph literature (including Gao, MacRury, and Prałat, cited at `main.tex:410, 444`), perfect matching thresholds implicitly restrict $n$ to even integers (or equivalently ask for a matching saturating at least $n - 1$ vertices, i.e., of size $\lfloor n / 2 \rfloor$, across all $n$).
- **Formalized counterexample**: `Papers.arxiv_2302_13330.not_perfectMatchingProp_of_odd`, `Papers.arxiv_2302_13330.hatTau_perfectMatchingProp_odd_eq_top`, and `Papers.arxiv_2302_13330.semiRandomTau_perfectMatchingProp_eq_top` (`Papers/arxiv_2302_13330/Properties.lean`), proved under standard Lean axioms.
- **Repaired formulations and downstream proofs**: Both standard conventions are formalized and proved under standard Lean axioms:
  1. **Even-order perfect matchings (`evenSemiRandomTau perfectMatchingProp k`)**: restricting $\limsup_{m \to \infty} \hat{\tau}_{\mathtt{PM}}(q, 2m, k) / (2m)$ to even orders (`le_evenSemiRandomTau_perfectMatchingProp` in `Properties.lean`, Theorem 4.1 as `evenSemiRandomTau_perfectMatchingProp_le` in `PerfectMatching.lean`, and Theorem 4.2 as `evenSemiRandomTau_perfectMatchingProp_large_choices_bounds` and `isBigO_evenSemiRandomTau_perfectMatchingProp_large_choices` in `MatchingLarge.lean`).
  2. **All-order near-perfect matchings (`semiRandomTau nearPerfectMatchingProp k`)**: requiring a matching of cardinality $\lfloor n / 2 \rfloor$ across all $n \ge 1$, which coincides with `perfectMatchingProp` on all even orders (`nearPerfectMatchingProp_iff_perfectMatchingProp_of_even` and `evenSemiRandomTau_nearPerfectMatchingProp_eq` in `Properties.lean`, Theorem 4.1 as `semiRandomTau_nearPerfectMatchingProp_le` in `PerfectMatching.lean`, and Theorem 4.2 as `semiRandomTau_nearPerfectMatchingProp_large_choices_bounds` and `isBigO_semiRandomTau_nearPerfectMatchingProp_large_choices` in `MatchingLarge.lean`).

## Module Architecture

The formalization is organized into the umbrella file `Papers/arxiv_2302_13330/` and 28 submodules in `Papers/arxiv_2302_13330/`:

| Module | Lines | Role |
| :--- | ---: | :--- |
| `Defs.lean` | 948 | $k$-semi-random graph process, product trajectory measure, filtrations, $\hat{\tau}_{\mathcal{P}}$ and $\tau_{\mathcal{P}}(k)$ |
| `Properties.lean` | 611 | Monotone properties $\mathcal{P}_\ell$, `PM`, near-`PM`, `HAM`, deterministic lower bounds, odd-$n$ `PM` parity analysis |
| `ConcentrationAndODE.lean` | 911 | Binomial/Bernoulli Chernoff bounds (1)–(2) and maximal Picard–Lindelöf ODE solutions on bounded open domains |
| `DifferentialEquationMethod.lean` | 1,180 | Freedman-type supermartingale inequality and stopping-time Differential Equation Method (Theorem 2.1) |
| `DifferentialEquationErratum.lean` | 456 | Explicit finite-space counterexample (`erratum1_counterexample`) to untruncated Theorem 2.1 for $\gamma > 0$ |
| `DifferentialEquationStrategy.lean` | 385 | One-step conditional expectations and strategy switching along `SemiRandomStrategy` filtrations |
| `GreedyOptimality.lean` | 733 | Relabeling coupling proof that greedy minimum-degree strategy $\mathcal{S}_0$ dominates any strategy (Lemma 3.1) |
| `MinDegreeAnalysis.lean` | 1,487 | Phase-$q$ ODE system (4), positivity/extinction analysis, and phase constants defining $c_{\ell,k}$ |
| `MinDegreeThreshold.lean` | 1,391 | Inductive multi-phase DE concentration and exact threshold $\tau_{\mathcal{P}_\ell}(k) = c_{\ell,k} \ge \ell/2$ (Theorem 3.2) |
| `MinDegreeLarge.lean` | 1,421 | Large-$\ell$ and large-$k$ minimum-degree asymptotics (Theorems 3.3 and 3.4) |
| `MatchingCleanupCore.lean` | 821 | Two-step augmenting-path combinatorics and success lower bounds for sparse unsaturated sets |
| `MatchingCleanup.lean` | 1,432 | Two-phase $O(\sqrt{\varepsilon}\, n)$ matching cleanup algorithm saturating $\le \varepsilon n$ remaining vertices |
| `MatchingLarge.lean` | 557 | Greedy Phase-1 matching + cleanup yielding $\frac{1}{2} \le \tau_{\mathtt{PM}}(k) \le \frac{1}{2}(1 + \mathcal{O}(\sqrt{\log k / k}))$ (Theorem 4.2) |
| `PerfectMatchingStrategy.lean` | 1,489 | Adaptive 4-case augmenting-path matching state machine and deferred green-target equivalence |
| `PerfectMatchingCore.lean` | 1,056 | Deferred $\sigma$-algebra filtration, uniform fiber bijection, Chernoff bin-load bound, and ODE (5) vector field |
| `PerfectMatchingODE.lean` | 653 | ODE (5) invariants, rational Lyapunov exit bound $< 2$, and threshold $u_k \in [1/2, 2)$ |
| `PerfectMatching.lean` | 1,081 | Fiber-averaged trends (6)–(7), truncated conditional drift, and Theorem 4.1 ($\tau_{\mathtt{PM}}(k) \le u_k + 10^{-5}$) |
| `PathCleanup.lean` | 1,013 | Pósa-style two-step rotation/extension combinatorics for long paths |
| `PathSplicingBatch.lean` | 1,347 | Sublinear $O(n^{3/4}\log^2 n)$ path-splicing and Hamiltonian cycle closure |
| `PathAbsorption.lean` | 751 | $O(\sqrt{\varepsilon}\, n)$ path-absorption cleanup reducing Hamiltonian threshold bounds to $(1 - \varepsilon)n$-paths |
| `HamiltonianLarge.lean` | 509 | Greedy path extension + absorption yielding $1 \le \tau_{\mathtt{HAM}}(k) \le 1 + \mathcal{O}(\sqrt{\log k / k})$ (Theorem 5.2) |
| `HamiltonianStrategyCore.lean` | 790 | 6-set partition (`R`, `G`, `Useless`, `Permissible`, `Matched`, `Unsat`), $3$-spaced red invariant, Cases (a)–(e) |
| `HamiltonianStrategy.lean` | 1,196 | Exact step transitions for $(X, Y, R)$, color-count identities $2R + O(1)$, and adaptive strategy `hamAdaptiveStrategy` |
| `HamiltonianDeferred.lean` | 1,405 | Deferred red-target equivalence, fiber uniformity over `R → Out`, and conditional expectation projection |
| `HamiltonianODECore.lean` | 1,439 | ODE (12) vector field, Lipschitz/uniform bounds on $\mathcal{D}_\varepsilon$, and invariants $0 \le x, y, r$, $5r \le x$, $x + y < 1$ |
| `HamiltonianODE.lean` | 714 | Rational-barrier Lyapunov bound `hamMaxTime k ε ≤ 297/100 < 3` and blowup threshold $u_k \in [1, 3)$ |
| `HamiltonianCycleCore.lean` | 1,007 | Guarded state process `hamTrajY`, Chernoff red-load tail bound, and exact per-tuple fiber step expectations |
| `HamiltonianCycle.lean` | 847 | Fiber-averaged trends (9)–(11), DE concentration, and Theorem 5.1 ($\tau_{\mathtt{HAM}}(k) \le u_k$, $u_k \in [1, 3)$) |

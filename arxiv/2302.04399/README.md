# Balanced Allocations in Batches: The Tower of Two Choices

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dimitrios Los and Thomas Sauerwald, *Balanced Allocations in Batches:
The Tower of Two Choices* (`arXiv:2302.04399v2`, SPAA 2023).

## Formalization Notes

This file records minor compiled mathematical discrepancies encountered in Dimitrios Los and
Thomas Sauerwald, *Balanced Allocations in Batches: The Tower of Two Choices*
(`arXiv:2302.04399v2`, `main.tex`), together with Lean 4
counterexample theorems and adjusted formulations proved under standard Lean axioms. All main theorems
and downstream results of the paper remain valid and are formalized in full.

### 1. Chernoff Bound for Unrestricted $\delta \ge 0$ (Lemma A.4, `main.tex:1458–1463`)

* **Source claim (`arXiv:2302.04399v2`, `main.tex:1458–1463`, Lemma A.4)**: For
  independent $\{0, 1\}$-valued random variables $X^1, \ldots, X^n$ with $X = \sum_{i=1}^n X^i$,
  $\mu = \mathbf{E}[X]$, any $\mu_H \ge \mu$, and arbitrary $\delta \ge 0$,
  $$\mathbf{Pr}[X \ge (1 + \delta)\mu_H] \le e^{-\delta^2 \mu_H / 3}.$$
* **Note**: The exponent $-\delta^2 \mu_H / 3$ requires the standard upper restriction
  $\delta \le 1$, since the Bennett rate $(1 + \delta)\log(1 + \delta) - \delta$ grows like
  $(1 + \delta)\log(1 + \delta)$ rather than $\delta^2 / 3$ as $\delta \to \infty$.
* **Formalized counterexample**:
  `Papers.arxiv_2302_04399.chernoff_div_three_counterexample_of_one_lt_delta`
  (`Papers/arxiv-2302.04399/Tools.lean`) constructs a single Bernoulli random variable
  $X \sim \mathrm{Ber}(1/12)$ on `Fin 1 → ℕ` with $\mu_H = \mu = 1/12$ and $\delta = 11 \ge 0$,
  showing $\mathbf{Pr}[X \ge (1 + \delta)\mu_H] = 1/12 > e^{-121/36} = e^{-\delta^2 \mu_H / 3}$.
* **Repair and downstream impact**: In the paper's only application (Theorem 5.2,
  `main.tex:1189`), $\delta = C\sqrt{(n/b)\log n} \le 1$. We prove
  `Papers.arxiv_2302_04399.chernoff_upper_mean_div_three` (and its binomial specialization
  `binomial_chernoff_upper_mean_div_three`) for $\delta \in [0, 1]$, as well as the universally
  valid bounds `chernoff_upper_mean_bennettRate` and `chernoff_upper_mean_rational`
  ($\exp(-\delta^2 \mu_H / (2 + \delta))$) for all $\delta \ge 0$.

### 2. Intermediate Lower Bound $p_i \ge 1 / n^2$ in Proof of Lemma 3.4 (`main.tex:515`, `556`)

* **Source claim (`arXiv:2302.04399v2`, `main.tex:515` and `main.tex:556`, proof of
  Lemma 3.4)**: In step $(d)$ of bounding the single-batch overload
  and underload factors, the proof justifies $(1 - p_i)/n^2 \le p_i$ by asserting that
  $p_i \ge 1/n^2$ follows from Condition $\mathcal{C}_3$ with $C \in (1, 1.9)$.
* **Note**: Condition $\mathcal{C}_3(C)$ requires $|p_i - 1/n| \le (C - 1)/n$, i.e.,
  $p_i \ge (2 - C)/n$, which can be strictly less than $1/n^2$ for small $n$ (when
  $n < 1/(2 - C)$).
* **Formalized counterexample**:
  `Papers.arxiv_2302_04399.satisfiesC3_min_prob_lt_inv_sq_counterexample`
  (`Papers/arxiv-2302.04399/WeakGap.lean`) exhibits $n = 2$, $C = 9/5 \in (1, 1.9)$, and
  $p = (1/10, 9/10)$, which is a valid probability vector satisfying $\mathcal{C}_3(9/5)$ while
  $p_0 = 1/10 < 1/4 = 1/2^2$.
* **Repair and downstream impact**: Lemma 3.4 itself remains unconditionally true. In
  `Papers.arxiv_2302_04399.lem_herd_batching_pot_changes`, we bound
  $p_i + (1 - p_i)/n^2 \le C/n + 1/n^2 \le 2C/n$ directly, avoiding step $(d)$ and proving
  Lemma 3.4 for all $n \ge 1$ and all $C > 1$.

### 3. Small-$n$ Threshold in Observation 5.1 (`main.tex:1150–1155`)

* **Source claim (`arXiv:2302.04399v2`, `main.tex:1150–1155`, Observation 5.1)**: For
  unit weights, any $b \ge n \log n$, and any process using a fixed probability allocation vector
  within each batch with random tie-breaking,
  $$\mathbf{Pr}\!\left[\mathrm{Gap}(b) \ge \tfrac{1}{10}\sqrt{(b/n)\cdot \log n}\right] \ge 1 - n^{-2}.$$
* **Note**: Stated without a sufficiently-large-$n$ threshold, the fixed constant $1/10$
  and probability $1 - n^{-2}$ fail for small $n$.
* **Formalized counterexample**:
  `Papers.arxiv_2302_04399.obs_simple_lower_counterexample_n_eq_two`
  (`Papers/arxiv-2302.04399/LowerBounds.lean`) shows at $n = 2$, $b = 2$ (which satisfies
  $2 \ge 2 \log 2$) for `One-Choice` under unit weights that the event
  $\mathrm{Gap}(2) \ge \frac{1}{10}\sqrt{\log 2}$ has probability $1/2 < 3/4 = 1 - 2^{-2}$.
* **Repair and downstream impact**: `Papers.arxiv_2302_04399.obs_simple_lower` proves the
  exact bound for all sufficiently large $n \ge N_0 + 1$, all $b \ge n \log n$, and every
  probability vector with random tie-breaking. Theorem 5.2 (`thm_lower`, `thm_lower_of_dvd`)
  holds for all $n \ge 1$.

### 4. Small-$n$ Threshold in Binomial Anti-Concentration (Lemma A.3, `main.tex:1392–1397`)

* **Source claim (`arXiv:2302.04399v2`, `main.tex:1392–1397`, Lemma A.3)**: For
  integers $m, n$ with $m \ge n \log n$, $p \in [1/(2n), 1/2]$, $X \sim \mathrm{Bin}(m, p)$, and
  any constant $\xi \in (0, 1)$, there exists $\kappa \ge 0$ such that
  $$\mathbf{Pr}\!\left[X \ge m p + \kappa \sqrt{m p \log n}\right] \ge n^{-\xi/2}.$$
* **Note**: Stated without a sufficiently-large-$n$ hypothesis, the inequality fails for
  small $n$ even when $m p \in \mathbb{Z}$ and $\log n > 0$ (as implicitly assumed at line 1447
  of the paper's proof, where the asymptotic lower bound
  $\frac{3}{8}\cdot\frac{\xi}{100}\sqrt{\log n}\, n^{-16\xi^2/2500} \ge n^{-\xi/2}$ is invoked).
* **Formalized counterexample**:
  `Papers.arxiv_2302_04399.lem_binomial_counterexample_n_eq_two`
  (`Papers/arxiv-2302.04399/LowerBounds.lean`) shows that at $n = 2$, $m = 2$, $p = 1/2$ (which
  satisfies $2 \ge 2 \log 2$ and $1/(2\cdot 2) \le 1/2 \le 1/2$, with integer mean $m p = 1$),
  for every $\xi \in (0, 4/5]$ and every $\kappa \ge 0$,
  $$\mathbf{Pr}\!\left[X \ge 2 \cdot \tfrac{1}{2} + \kappa \sqrt{2 \cdot \tfrac{1}{2} \log 2}\right] \le \mathbf{Pr}[X \ge 1] = \tfrac{3}{4} < 2^{-\xi/2}.$$
* **Repair and downstream impact**: `Papers.arxiv_2302_04399.binomial_anti_concentration_explicit`
  proves the bound with $\kappa = \xi / 100$ under explicit thresholds on $\log n$ and $n^{\xi/4}$,
  and `Papers.arxiv_2302_04399.binomial_anti_concentration_pos` / `lem_binomial` proves the
  statement for all sufficiently large $n \ge N_0$. Section 5 uses the explicit mode-tail
  bound `binomial_tail_lower_scaled` (`LowerBounds.lean`) for large $n$ and handles small $n$
  directly (`AdaptiveLowerBound.lean`).

### 5. Missing Filtration / Markov-Nesting Hypothesis in Lemma A.1 (`main.tex:1356–1379`)

* **Source claim (`arXiv:2302.04399v2`, `main.tex:1356–1366`, Lemma A.1)**:
  For a sequence of random variables $(X^i)_{i \in \mathbb{N}}$ and constants $a \in (0, 1)$,
  $b > 0$ satisfying $\mathbf{E}[X^i \mid X^{i-1}] \le X^{i-1} \cdot a + b$ for every $i \ge 1$,
  $$\mathbf{E}[X^i \mid X^0] \le X^0 \cdot a^i + \frac{b}{1 - a}.$$
* **Note**: Line 1374 of the paper's proof applies the tower identity
  $\mathbf{E}[X^{i+1} \mid X^0] = \mathbf{E}[\mathbf{E}[X^{i+1} \mid X^i] \mid X^0]$, which
  requires a filtration or $\sigma$-algebra nesting assumption (such as
  $\sigma(X^0) \subseteq \mathfrak{F}^i$ or $\sigma(X^0) \subseteq \sigma(X^i)$). Without
  such an assumption, conditioning only on $X^{i-1}$ allows $X^1$ to forget $X^0$ and then
  restore $X^2 = X^0$.
* **Formalized counterexample**:
  `Papers.arxiv_2302_04399.lem_geometric_arithmetic_nonMarkov_counterexample`
  (`Papers/arxiv-2302.04399/Tools.lean`) constructs $(X^i)_{i \in \mathbb{N}}$ on
  $(\mathbb{N}, \mathrm{Ber}(1/10))$ with $a = 1/2 \in (0, 1)$, $b = 1 > 0$,
  $X^0 = X^2 = 10 \cdot \mathbf{1}_{\{1\}}$, and $X^i \equiv 0$ for $i \notin \{0, 2\}$. Then
  $\mathbf{E}[X^{i+1} \mid X^i] \le X^i a + b$ holds everywhere for all $i \in \mathbb{N}$ (at
  $i = 1$, $\sigma(X^1) = \perp$ gives $\mathbf{E}[X^2 \mid X^1] = \mathbf{E}[X^2] = 1$), yet
  at $\omega = 1$ (probability $1/10 > 0$), $\mathbf{E}[X^2 \mid X^0](1) = 10 > 4.5 =
  X^0(1) a^2 + b/(1 - a)$.
* **Repair and downstream impact**: `Papers.arxiv_2302_04399.lem_geometric_arithmetic` (and
  `lem_geometric_arithmetic_fin`, `geometric_arithmetic_condExp`, plus the nested-$\sigma$-algebra
  corollary `lem_geometric_arithmetic_of_comap_le`) proves the conditional-expectation recurrence
  for any filtration $(\mathfrak{F}^i)_{i \in \mathbb{N}}$ with $\mathfrak{F}^0 \subseteq
  \mathfrak{F}^i$ (matching the paper's filtration application in Theorem 4.1, `main.tex:1116`).
  All downstream theorems remain valid in full.

## Source & Attribution

- **Title**: *Balanced Allocations in Batches: The Tower of Two Choices*
- **Author(s)**: Dimitrios Los, Thomas Sauerwald
- **Copyright**: Copyright © 2023 Dimitrios Los, Thomas Sauerwald (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04399 (`arXiv:2302.04399v2`); DOI:
  https://doi.org/10.1145/3558481.3591088; Proceedings of the 35th ACM Symposium on Parallelism
  in Algorithms and Architectures (SPAA 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion
  [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the
  source preprint. No endorsement by or affiliation with the original authors or copyright holders
  is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2302_04399`, exported through the umbrella
module `Papers/arxiv_2302_04399/`. Every definition, lemma, proposition, observation,
remark, theorem, and corollary in Sections 2–5 and Appendix A of `arXiv:2302.04399v2` is
formalized and proved directly under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

Five minor repairable source discrepancies (non-filtered conditioning in Lemma A.1, small-$n$
behavior in Lemma A.3, unrestricted $\delta \ge 0$ in Lemma A.4, an intermediate step in the
proof of Lemma 3.4, and small-$n$ behavior in Observation 5.1) are documented with formalized
counterexamples and repairs in `## Formalization Notes`.
Intermediate high-probability lemmas whose proofs use asymptotic thresholds in the paper
(`lem_binomial`, `lem_many_h_i`, `lem_batched_gamma_1_poly_implies`,
`lem_large_gamma_exponential_drop`, `lem_gamma_continuous`,
`lem_batched_gamma_1_poly_n_implies_gamma_2_linear_whp`, `lem_batching_gamma_linear_whp`,
`rem_load_vector_shape`, and `obs_simple_lower`) carry an explicit threshold `N₀ : ℕ`, while all
main theorems (`thm_herd_weak_gap_bound`, `cor_weak_bound`, `thm_hyperbolic_cosine_expectation`,
`thm_batching_strong_gap_bound`, `onePlusBeta_strong_gap_bound`,
`mixedQuantileHalf_strong_gap_bound`, `thm_lower`, and `thm_lower_of_dvd`) hold for all `n ≥ 1`
(or all even `n ≥ 2` for mixed `Quantile(1/2)`).

Section 6 (`Experimental Results`, `main.tex:1265–1328`) presents empirical simulation plots
and Section 7 (`Conclusions`, `main.tex:1330–1339`) summarizes the paper's findings; neither
contains mathematical theorems or proofs.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2302_04399/` | Top-level umbrella importing all modules below |
| `Papers/arxiv-2302.04399/Defs.lean` | Section 2: normalized/sorted load vectors, `gap`, probability vectors (`oneChoiceVec`, `twoChoiceVec`, `onePlusBetaVec`, `quantileVec`, `mixedQuantileHalfVec`), Conditions `C₁`/`C₂`/`C₃`, Lemma 2.1 (`one_plus_beta_c123`), Observation 2.2 (`satisfiesC1/2/3_mixedQuantileHalfVec`), `Finite-MGF` weights, Lemma 2.3 (`bounded_weight_moment`), random tie-breaking |
| `Papers/arxiv-2302.04399/Tools.lean` | Appendix A.1–A.2: Lemma A.1 (`lem_geometric_arithmetic`, `lem_geometric_arithmetic_fin`, `lem_geometric_arithmetic_of_comap_le`, `lem_geometric_arithmetic_nonMarkov_counterexample`, `geometric_arithmetic_condExp`, `geometric_arithmetic`, `geometric_arithmetic_integral`), Lemma A.2 (`quasilem2`), Lemma A.3 (`lem_binomial`), Lemma A.4 (`chernoff_upper_mean_div_three`, `chernoff_upper_mean_rational`, `chernoff_div_three_counterexample_of_one_lt_delta`) |
| `Papers/arxiv-2302.04399/KutinBoundedDifferences.lean` | Appendix A.2: Definition A.5 (`IsStronglyDifferenceBounded`) and Theorem A.6 (`kutin_3_3`, `measureReal_ge_add_le_of_isStronglyDifferenceBounded`) |
| `Papers/arxiv-2302.04399/BatchedProcess.lean` | Canonical product probability space `(ℕ → ℝ × ℝ)`, natural filtration `allocFiltration`, inverse-CDF bin sampling `sampleBin`, binomial bin-count laws, adaptive batch policies `IsAdaptiveBatchPolicy`, load trajectories, and random tie-breaking policy `tieBrokenPolicy` |
| `Papers/arxiv-2302.04399/BatchedDisintegration.lean` | Filtration measurability of load processes and Markov/tie-broken policies, independence and Fubini disintegration over upcoming batch draws, single-batch exponential moment factorization, and exponential integrability |
| `Papers/arxiv-2302.04399/Potentials.lean` | Hyperbolic cosine potentials `phiPotential`, `psiPotential`, `gammaPotential`, monotonicity, load/gap extraction, and integrability |
| `Papers/arxiv-2302.04399/HyperbolicDriftCore.lean` | Deterministic drift core under Condition `C₁` and explicit drift constant `hyperbolic_cosine_drift_const` (`c(δ) = 16 / (1 - δ)`) |
| `Papers/arxiv-2302.04399/HyperbolicPotential.lean` | Theorem 3.3 (`thm_hyperbolic_cosine_expectation`, conditional drift and uniform expectation bound) plus one-step sharpness witness (`hyperbolic_cosine_one_step_unbounded_R_counterexample`) |
| `Papers/arxiv-2302.04399/WeakGap.lean` | Section 3: Lemma 3.4 (`lem_herd_batching_pot_changes`), Theorem 3.1 (`thm_herd_weak_gap_bound`), Corollary 3.2 (`cor_weak_bound`), Remark 3.5 (`thm_herd_weak_gap_bound_tieBroken`, `cor_weak_bound_tieBroken`), and `satisfiesC3_min_prob_lt_inv_sq_counterexample` |
| `Papers/arxiv-2302.04399/StrongGapStep1A.lean` | Section 4.1 preliminaries: smoothing parameters `gamma1Param`, `gamma2Param`, weight good events, Lemma 4.4 (`lem_many_h_i`), and Lemma 4.5 (`lem_batched_gamma_1_poly_implies`) |
| `Papers/arxiv-2302.04399/StrongGapStep1ADrop.lean` | Section 4.1 supermartingale drop and continuity: Lemma 4.6 (`lem_large_gamma_exponential_drop`) and Lemma 4.7 (`lem_gamma_continuous`) |
| `Papers/arxiv-2302.04399/StrongGapStep1B.lean` | Section 4.1 recovery and concentration: Lemma 4.8 (`lem_batched_gamma_1_poly_n_implies_gamma_2_linear_whp`), Lemma 4.2 (`lem_batching_gamma_linear_whp`, `lem_batching_gamma_linear_whp_step`), and Remark 4.3 (`rem_load_vector_shape`, `rem_load_vector_shape_step`) |
| `Papers/arxiv-2302.04399/StrongGapStep2.lean` | Section 4.2 and main upper bound: overloaded-bin potential `lambdaPotential`, Lemma 4.9 (`lem_lambda_drops`), Theorem 4.1 (`thm_batching_strong_gap_bound`), and concrete instantiations (`onePlusBeta_strong_gap_bound`, `onePlusBeta_strong_gap_bound_tieBroken`, `mixedQuantileHalf_strong_gap_bound`, `mixedQuantileHalf_strong_gap_bound_tieBroken`) |
| `Papers/arxiv-2302.04399/LowerBounds.lean` | Section 5.1: scaled binomial anti-concentration, Lemma A.3 counterexample (`lem_binomial_counterexample_n_eq_two`), Observation 5.1 (`obs_simple_lower`), and small-$n$ counterexample (`obs_simple_lower_counterexample_n_eq_two`) |
| `Papers/arxiv-2302.04399/AdaptiveLowerBound.lean` | Section 5.2: Theorem 5.2 (`thm_lower_condExp`, `thm_lower`, `thm_lower_of_dvd`) proving the matching $\Omega(\sqrt{(b/n)\log n})$ lower bound for arbitrary adaptive batch policies |

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2302_04399.*`) |
|:--- |:--- |
| Lemma 2.1 (`lem:one_plus_beta_c123`, L306) | `one_plus_beta_c123` (`Defs.lean`) |
| Observation 2.2 (L350) | `satisfiesC1_mixedQuantileHalfVec`, `satisfiesC2_mixedQuantileHalfVec`, `satisfiesC3_mixedQuantileHalfVec` (`Defs.lean`) |
| Lemma 2.3 (`lem:bounded_weight_moment`, L367) | `bounded_weight_moment` (`Defs.lean`) |
| Theorem 3.1 (`thm:herd_weak_gap_bound`, L427) | `thm_herd_weak_gap_bound` (`WeakGap.lean`) |
| Corollary 3.2 (`cor:weak_bound`, L438) | `cor_weak_bound` (`WeakGap.lean`) |
| Theorem 3.3 (`thm:hyperbolic_cosine_expectation`, L475) | `thm_hyperbolic_cosine_expectation` (`HyperbolicPotential.lean`) |
| Lemma 3.4 (`lem:herd_batching_pot_changes`, L481) | `lem_herd_batching_pot_changes` (`WeakGap.lean`) |
| Remark 3.5 (L581) | `thm_herd_weak_gap_bound_tieBroken`, `cor_weak_bound_tieBroken` (`WeakGap.lean`) |
| Theorem 4.1 (`thm:batching_strong_gap_bound`, L618) | `thm_batching_strong_gap_bound`, `onePlusBeta_strong_gap_bound`, `mixedQuantileHalf_strong_gap_bound` (`StrongGapStep2.lean`) |
| Lemma 4.2 (`lem:batching_gamma_linear_whp`, L637/659) | `lem_batching_gamma_linear_whp`, `lem_batching_gamma_linear_whp_step` (`StrongGapStep1B.lean`) |
| Remark 4.3 (`rem:load_vector_shape`, L664) | `rem_load_vector_shape`, `rem_load_vector_shape_step` (`StrongGapStep1B.lean`) |
| Lemma 4.4 (`lem:many_h_i`, L680) | `lem_many_h_i` (`StrongGapStep1A.lean`) |
| Lemma 4.5 (`lem:batched_gamma_1_poly_implies`, L689) | `lem_batched_gamma_1_poly_implies` (`StrongGapStep1A.lean`) |
| Lemma 4.6 (`lem:large_gamma_exponential_drop`, L774) | `lem_large_gamma_exponential_drop` (`StrongGapStep1ADrop.lean`) |
| Lemma 4.7 (`lem:gamma_continuous`, L840) | `lem_gamma_continuous` (`StrongGapStep1ADrop.lean`) |
| Lemma 4.8 (`lem:batched_gamma_1_poly_n_implies_gamma_2_linear_whp`, L893) | `lem_batched_gamma_1_poly_n_implies_gamma_2_linear_whp` (`StrongGapStep1B.lean`) |
| Lemma 4.9 (`lem:lambda_drops`, L1044) | `lem_lambda_drops` (`StrongGapStep2.lean`) |
| Observation 5.1 (`obs:simple_lower`, L1150) | `obs_simple_lower` (`LowerBounds.lean`) |
| Theorem 5.2 (`thm:lower`, L1163) | `thm_lower_condExp`, `thm_lower`, `thm_lower_of_dvd` (`AdaptiveLowerBound.lean`) |
| Lemma A.1 (`lem:geometric_arithmetic`, L1356) | `lem_geometric_arithmetic`, `lem_geometric_arithmetic_fin`, `lem_geometric_arithmetic_of_comap_le`, `lem_geometric_arithmetic_nonMarkov_counterexample`, `geometric_arithmetic_condExp`, `geometric_arithmetic`, `geometric_arithmetic_integral` (`Tools.lean`) |
| Lemma A.2 (`lem:quasilem2`, L1384) | `quasilem2` (`Tools.lean`) |
| Lemma A.3 (`lem:binomial`, L1392) | `lem_binomial`, `binomial_anti_concentration_explicit` (`Tools.lean`), `lem_binomial_counterexample_n_eq_two` (`LowerBounds.lean`) |
| Lemma A.4 (`lem:chernoff`, L1458) | `chernoff_upper_mean_div_three`, `chernoff_upper_mean_rational` (`Tools.lean`) |
| Definition A.5 (`def:strongly_dif_bounded`, L1468) | `IsStronglyDifferenceBounded` (`KutinBoundedDifferences.lean`) |
| Theorem A.6 (`lem:kutlin_3_3`, L1478) | `kutin_3_3` (`KutinBoundedDifferences.lean`) |

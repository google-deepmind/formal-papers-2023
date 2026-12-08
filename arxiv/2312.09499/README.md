# Formalization of Li and Tan (`arXiv:2312.09499`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Gaoyu Li and Zhongquan Tan, *The limit theorems on extreme order statistics and partial sums of i.i.d. random variables*, `arXiv:2312.09499` (`math.PR`, 2023-12-14).

## Source & Attribution

- **Title**: *The limit theorems on extreme order statistics and partial sums of i.i.d. random variables*
- **Author(s)**: Gaoyu Li, Zhongquan Tan
- **Copyright**: Copyright © 2023 Gaoyu Li, Zhongquan Tan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09499v1 (`arXiv:2312.09499v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations reside inside `namespace Papers.arxiv_2312_09499`, re-exported via `Papers/arxiv_2312_09499/`, and are proved strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.

This formalization covers every definition, weak limit theorem (Theorems 2.1, 2.3, 2.4, 2.5, repaired Corollary 2.6, and Lemmas 2.7–2.9), almost-sure logarithmic limit theorem (Theorem 3.1 and Lemmas 3.2–3.3), and standing-hypothesis non-vacuity witness in `main.tex` (`arXiv:2312.09499v1`). As documented in [Formalization Notes](#formalization-notes), Corollary 2.6 (eq. 2.4, `main.tex:189–195`) omits the threshold ordering condition $x_2 \le x_1$; we prove the repaired theorem under $x_2 \le x_1$, the complementary limit under $x_1 \le x_2$, and an explicit counterexample on `Uniform(-√3, √3)` for $x_1 < x_2$.

## Formalized Results

| Source reference (`main.tex`) | Lean declaration (`Papers.arxiv_2312_09499.*`) | Notes |
| :--- | :--- | :--- |
| Section 1 / 2 (`eq1.1`, `eq2.1`) | `IsAdmissibleEVD`, `IsStandardIIDMaxDomain` | Gumbel `Λ`, Fréchet `Φ_α` (`α > 2`), Weibull `Ψ_α` (`α > 0`); finite variance |
| Section 2 (`eq2.1`, lines 120–129) | `partialSum`, `kthMax`, `threshold`, `exceedanceMeasure`, `exceedanceProcess`, `poissonIntervalLaw` | Exceedance point process `N_n^X` and Poisson limit law on `(0, 1]` |
| Section 2 (`eqt2.1`, lines 155–168) | `multilevelExceedanceProcess`, `levelIncrementIntensity`, `multilevelThinningLift`, `thinnedMultilevelPoissonLaw`, `jointOrderStatLimit` | Thinned multilevel Poisson point process `\widetilde{N}` on `(0, 1] × ℝ` |
| Fact (lines 234–238) | `tendsto_mul_one_sub_cdf_threshold` | `n (1 - F(u_n(x))) → -log G(x)` for `0 < cdf G x` |
| Lemma 2.7 (lines 204–211) | `lemma_2_7_single_exceedance_swap` | Single-exceedance coupling swap with independent copy `Y` (`0 < cdf G x`) |
| Lemma 2.8 (lines 285–293) | `lemma_2_8_disjoint_interval_max_sum` | Joint independence of disjoint interval maxima `M_n^X(a_i, b_i]` and `S_n / √n` |
| Lemma 2.9 (`eq2.9.1`, lines 302–315) | `tendsto_poissonIntervalLaw_of_interval_avoidance`, `lemma_2_9_coupled_exceedance_process` | Simple point process convergence of `N_n^Z` (`0 < cdf G x`) |
| Theorem 2.1 (`eq2.1`, lines 133–141) | `theorem_2_1_exceedance_process_indep_sum`, `theorem_2_1_exceedance_process_fidi` | Joint convergence of `(N_n^X, S_n / √n)` (`0 < cdf G x`) and boundary witness `exists_exceedance_not_tendsto_when_cdf_eq_zero` |
| Theorem 2.3 (`eq2.2`, lines 147–152) | `theorem_2_3_kth_max_sum` | Joint limit for `(a_n(M_n^{(k)} - b_n), S_n / √n)` for all `x, y : ℝ`, `1 ≤ k` |
| Theorem 2.4 (lines 169–173) | `theorem_2_4_multilevel_exceedance_process_indep_sum`, `theorem_2_4_multilevel_exceedance_process` | Joint convergence of `(\widetilde{N}_n^X, S_n / √n)` for antitone `x` with `0 < cdf G (x_{s-1})` |
| Theorem 2.5 (`eq2.5`, lines 177–184) | `theorem_2_5_k_largest_sum`, `theorem_2_5_k_largest_sum_of_antitone`, `tendsto_k_largest` | Joint convergence of top `k` order statistics and `S_n / √n` for all `x : Fin k → ℝ` |
| Corollary 2.6 (`eq2.4`, lines 189–195) | `corollary_2_6_two_order_stats_sum`, `corollary_2_6_when_lt`, `corollary_2_6_counterexample` | Repaired under `x₂ ≤ x₁`; complementary limit for `x₁ ≤ x₂`; counterexample when `x₁ < x₂` |
| Lemma 3.2 (lines 478–494) | `lemma_3_2_csaki_gonchigdanzan` | Csáki–Gonchigdanzan logarithmic LLN from `L²` variance growth bound |
| Lemma 3.3 (lines 496–500) | `kthMaxRange_lt_kthMax_prob_le`, `lemma_3_3_kth_max_block_prob` | Block comparison bound `P(M_m^{(k)} > M_{m,n}^{(k)}) ≤ k m / n` |
| Theorem 3.1 (`eq2.3`, lines 456–464) | `theorem_3_1_almost_sure_kth_max_sum` | Almost-sure logarithmic Cesàro limit for `(M_n^{(k)}, S_n / √n)` |
| Theorem 3.1 (`eq2.4`, lines 465–472) | `theorem_3_1_almost_sure_k_largest_sum`, `theorem_3_1_almost_sure_k_largest_sum_of_antitone` | Almost-sure logarithmic Cesàro limit for top `k` order statistics and `S_n / √n` |
| Non-vacuity & boundary witnesses | `exists_isStandardIIDMaxDomain_uniform`, `exists_isStandardIIDMaxDomain_pareto_cdf_zero` | Concrete `Uniform(-√3, √3)` (`Ψ₁`) and standardized `Pareto(3)` (`Φ₃`, `cdf G 0 = 0`) witnesses |

## Module Structure

- `Papers/arxiv_2312_09499/` — Top-level public entry point re-exporting all twelve paper modules.
- `Papers/arxiv_2312_09499/Defs.lean` — Extreme-value admissibility, `IsStandardIIDMaxDomain`, block sums, `k`-th largest order statistics, exceedance point processes, thinned multilevel Poisson laws, and coupling sequence `Z_i`.
- `Papers/arxiv_2312_09499/WeakCoupling.lean` — Tail limit (Fact), threshold growth bounds (`|u_n|^{1+ε} / √n → 0`) via de Haan / regular-variation estimates, shifted partial-sum CLTs, and Lemma 2.7.
- `Papers/arxiv_2312_09499/IntervalMaximaCoupling.lean` — Disjoint interval index partitions and Lemma 2.8.
- `Papers/arxiv_2312_09499/PointProcessCoupling.lean` — Interval-avoidance Poisson convergence criterion on `(0, 1]` and Lemma 2.9.
- `Papers/arxiv_2312_09499/PointProcessSumBridge.lean` — Joint Laplace–Fourier weak-convergence factorization bridge to `(poissonIntervalLaw lam).prod (gaussianReal 0 1)`.
- `Papers/arxiv_2312_09499/SingleLevelWeakLimits.lean` — `Uniform(-√3, √3)` witness, Theorems 2.1 and 2.3, and boundary sharpness when `cdf G x = 0`.
- `Papers/arxiv_2312_09499/LevelBandProcess.lean` — Disjoint threshold bands, exact thinning-lift identities, vague continuity of `multilevelThinningLift`, and product-Laplace uniqueness.
- `Papers/arxiv_2312_09499/MultiLevelCoupling.lean` — Joint Laplace–Fourier and Prokhorov tightness convergence of level-band processes and `S_n / √n`.
- `Papers/arxiv_2312_09499/MultiLevelWeakLimits.lean` — `antitoneEnvelope`, Theorems 2.4 and 2.5, repaired Corollary 2.6 with counterexample, and standardized `Pareto(3)` witness.
- `Papers/arxiv_2312_09499/AlmostSureAux.lean` — Lemmas 3.2 and 3.3 and a general `L²` partial-sum anti-concentration bound via symmetrization, truncation conditioning, and Berry–Esseen.
- `Papers/arxiv_2312_09499/AlmostSureLimits.lean` — Deterministic logarithmic Cesàro convergence, single- and multi-level covariance bounds `R₁ + R₂ + R₃`, and variance growth control.
- `Papers/arxiv_2312_09499/AlmostSureOrderStatLimits.lean` — Theorem 3.1 (eqs. 2.3 and 2.4).

## Mathematical and Formalization Notes

1. **Positive-CDF regime for point-process intensities (`0 < cdf G x`)**: In Theorem 2.1, Theorem 2.4, Lemma 2.7, and Lemma 2.9, the limiting Poisson intensity `-log G(x)` is finite only when `0 < cdf G x` (for example, `G = Φ_α` has `G(x) = 0` for `x ≤ 0`). Theorem `exists_exceedance_not_tendsto_when_cdf_eq_zero` and the standardized `Pareto(3)` witness `exists_isStandardIIDMaxDomain_pareto_cdf_zero` confirm that `N_n^X` fails to converge to a finite-intensity Poisson process when `cdf G x = 0`. By contrast, the order-statistic limit theorems (`theorem_2_3_kth_max_sum`, `theorem_2_5_k_largest_sum`, `corollary_2_6_two_order_stats_sum`, and Theorem 3.1) hold for all `x ∈ ℝ` (`Fin k → ℝ`) without a `0 < cdf G x` assumption, because both sides vanish when `cdf G (min_j x_j) = 0`.
2. **Threshold ordering and Corollary 2.6**: The multilevel point-process construction (`main.tex:156–167`) assumes nested levels `x 0 ≥ x 1 ≥ ... ≥ x (s - 1)`. For arbitrary `x : Fin k → ℝ` in Theorem 2.5 and Theorem 3.1 (eq. 2.4), `antitoneEnvelope` reduces `{∀ j, a_n(M_n^{(j+1)} - b_n) ≤ x_j}` to its suffix/prefix minimum without changing the event. For Corollary 2.6 (`main.tex:189–195`), the published formula requires `x₂ ≤ x₁`; see [Formalization Notes](#formalization-notes).
3. **Section 3 proof refinements (`Theorem 3.1`)**: In the proof of Theorem 3.1 (`main.tex:548–559`), the formalization avoids two informal estimates in the source argument:
   - At `main.tex:550`, `{M_{m,n}^{(k)} ≤ u_n < M_n^{(k)}} ⊆ {M_m^{(k)} > M_{m,n}^{(k)}}` fails for `k ≥ 2`; instead we use the exact inclusion `{M_{m,n}^{(j)} ≤ u_n < M_n^{(j)}} ⊆ {M_{m,n}^{(j)} < M_m^{(1)}}` (`kthMaxRange_lt_kthMax_one_of_le_of_not_le`) together with the permutation bound `P(M_{m,n}^{(j)} < M_m^{(1)}) ≤ j m / n`.
   - At `main.tex:556`, `E|1_{S_n/√n ≤ y} - 1_{S_{m,n}/√n ≤ y}|` is controlled via the small-ball estimate `{|S_{m,n} - y √n| ≤ |S_m|}` proved by symmetrization, truncation conditioning, and Berry–Esseen (`prob_abs_partialSumRange_sub_le`), yielding decay `O((m/n)^{1/6} + n^{-1/4})`, which suffices for the double harmonic sum bound `L_{N,2} ≪ log N`.
4. **Canonical upstream carriers**: The formalization builds directly on `Mathlib`, `TauCeti`, and `PaperLib` carriers for extreme-value domains of attraction (`MaxStability`, `DomainsOfAttraction`, `GumbelScaling`, `VonMises`), vague and Poisson point-process convergence (`LocallyFiniteMeasure`, `FactorialPoissonConvergence`, `VagueConvergence`, `ContinuousMapping`), order statistics (`TauCeti.orderStatistic`), distributions (`gaussianReal`, `uniformMeasure`, `paretoMeasure`), central limit theorems (`centralLimitTheorem`, `PolyaSlutsky`), and Berry–Esseen bounds (`pi_interval_prob_le_berryEsseen`).

## Formalization Notes

This section documents mathematical statement discrepancies found while formalizing `main.tex` (`arXiv:2312.09499v1`, *The limit theorems on extreme order statistics and partial sums of i.i.d. random variables* by Gaoyu Li and Zhongquan Tan) under standard Lean axioms inside `namespace Papers.arxiv_2312_09499`.

### 1. Missing threshold-ordering hypothesis in Corollary 2.6

- **Source reference**: Corollary 2.6 (eq. 2.4, `main.tex`, lines 189–195; proof lines 431–447, `arXiv:2312.09499v1`).
- **Published statement**: For any fixed $l > k \ge 1$ and any $x_1, x_2, y \in \mathbb{R}$,
  $$\lim_{n \to \infty} P\left(a_n(M_n^{(k)} - b_n) \le x_1,\ a_n(M_n^{(l)} - b_n) \le x_2,\ \frac{S_n}{\sqrt{n}} \le y\right) = \sum_{i=0}^{k-1} \sum_{j=i}^{l-1} G(x_2) \frac{(\log G^{-1}(x_1))^i (\log G^{-1}(x_2) - \log G^{-1}(x_1))^{j-i}}{i!(j-i)!} \Phi(y).$$
- **Discrepancy**: The proof invokes the thinned multilevel Poisson process of Theorem 2.4 (`main.tex:156–167`), which requires nested levels $u_n^{(1)} \ge u_n^{(2)}$, i.e., $x_2 \le x_1$ ($x_1 \ge x_2$), so that the deletion intensity $\log G^{-1}(x_2) - \log G^{-1}(x_1)$ is nonnegative. When $x_1 < x_2$ and $G(x_1) < G(x_2)$, the factor $\log G^{-1}(x_2) - \log G^{-1}(x_1)$ becomes strictly negative, causing the unguarded right-hand side to disagree with the limit (and even take negative values). Meanwhile, because $M_n^{(l)} \le M_n^{(k)}$ pointwise, whenever $x_1 \le x_2$ the bound on $M_n^{(l)}$ is redundant and the left-hand side reduces to Theorem 2.3 at $(k, x_1, y)$.
- **Non-vacuity witness**: `Papers.arxiv_2312_09499.exists_isStandardIIDMaxDomain_uniform` (`Papers/arxiv_2312_09499/SingleLevelWeakLimits.lean`) constructs standardized i.i.d. `Uniform(-√3, √3)` random variables satisfying all hypotheses of `IsStandardIIDMaxDomain` with limit law $G = \Psi_1$ (`reversedWeibullMeasure 1`), $a_n = n / (2\sqrt{3})$, and $b_n = \sqrt{3}$.
- **Formal counterexample**: `Papers.arxiv_2312_09499.corollary_2_6_counterexample` (`Papers/arxiv_2312_09499/MultiLevelWeakLimits.lean`) proves under standard Lean axioms that on this `Uniform(-√3, √3)` sequence with $k = 1$, $l = 2$, $x_1 = -3$, $x_2 = -1$, and $y = 0$, the probability converges to $\frac{1}{2} e^{-3} > 0$, whereas the unguarded formula evaluates to $-\frac{1}{2} e^{-1} < 0$.
- **Sharp repair**:
  - `Papers.arxiv_2312_09499.corollary_2_6_two_order_stats_sum` (`Papers/arxiv_2312_09499/MultiLevelWeakLimits.lean`) proves the exact formula of Corollary 2.6 under the added hypothesis `hx : x₂ ≤ x₁` (for all $1 \le k < l$ and $y \in \mathbb{R}$, including the boundary case $G(x_2) = 0$).
  - `Papers.arxiv_2312_09499.corollary_2_6_when_lt` (`Papers/arxiv_2312_09499/MultiLevelWeakLimits.lean`) establishes the complementary limit $G(x_1) \sum_{i=0}^{k-1} \frac{(-\log G(x_1))^i}{i!} \Phi(y)$ when `hx : x₁ ≤ x₂`.

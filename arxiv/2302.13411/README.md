# Newton-Type Algorithms for Inverse Optimization I (`arXiv:2302.13411v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Kristóf Bérczi, Lydia Mirabel Mendoza-Cadena, and Kitti Varga, *Newton-type algorithms for inverse optimization I: weighted bottleneck Hamming distance and $\ell_\infty$-norm objectives* (`arXiv:2302.13411v2`, `main_part_1.tex`).

## Formalization Notes

All references below are to the compiled LaTeX source `main_part_1.tex` (`arXiv:2302.13411v2`, Kristóf Bérczi, Lydia Mirabel Mendoza-Cadena, and Kitti Varga, *Newton-type algorithms for inverse optimization I: weighted bottleneck Hamming distance and $\ell_\infty$-norm objectives*).

### 1. Box-bound compatibility of the infinite-bound replacement constant $m$ in Section 2.1 (`lem:inv_min_cost_bottleneck_delta`)

- **Source location**: `main_part_1.tex`, Section 2.1, lines 195–214.
- **Note**: The paper defines
  $$m \coloneqq \max\left\{0, \max_{F \in \mathcal{F}} \left(c(F^*) - c(F) - \sum_{s \in F^* \setminus F,\, u(s) < 0} u(s) + \sum_{s \in F \setminus F^*,\, \ell(s) > 0} \ell(s)\right)\right\},$$
  and sets $p_{[\delta|\ell,u|w]}(s) \coloneqq m$ when $s \in F^*$, $u(s) = +\infty$, $w(s) \le \delta$ (and $-m$ when $s \in S \setminus F^*$, $\ell(s) = -\infty$, $w(s) \le \delta$), then asserts in the proof of Lemma 1 that $\ell \le p_{[\delta|\ell,u|w]} \le u$ holds by definition. However, when a coordinate $s \in F^*$ has $u(s) = +\infty$ and a finite positive lower bound $\ell(s) > m$ (or symmetrically $s \in S \setminus F^*$ has $\ell(s) = -\infty$ and a finite negative upper bound $u(s) < -m$), setting $p_{[\delta|\ell,u|w]}(s) = m$ violates $\ell(s) \le p_{[\delta|\ell,u|w]}(s)$.
- **Counterexample**: `Papers.arxiv_2302_13411.bottleneck_lemma1_box_counterexample` in [`BottleneckAlgo.lean`](Papers/arxiv_2302_13411/BottleneckAlgo.lean). On `S = Fin 2` with $\mathcal{F} = \{\{0\}, \{1\}\}$, $F^* = \{0\}$, $c \equiv 0$, $w \equiv 1$ ($1/w \equiv 1 \in \mathbb{N}$), $\ell = (2, 0)$, $u = (+\infty, 0)$, the instance satisfies all standing assumptions ($\ell \le u$, $w > 0$, $1/w(s) \in \mathbb{N}$, $F^* \in \mathcal{F}$) and has optimal deviation $p = (2, 0)$ with $\mathrm{H}_{\infty, w}(p) = 1$, yet $m = 0 < 2 = \ell(0)$ so the literal $p_{[1|\ell,u|w]}(0) = 0$ is infeasible.
- **Formalization**: Extending $m$ to
  $$m' \coloneqq \max\Big(\{m\} \cup \{\ell(s) \mid s \in F^*,\, u(s) = +\infty,\, \ell(s) \ne -\infty\} \cup \{-u(s) \mid s \in S \setminus F^*,\, \ell(s) = -\infty,\, u(s) \ne +\infty\}\Big)$$
  (`Papers.arxiv_2302_13411.bottleneckBoundMExtended`) preserves $m' \ge m \ge 0$, preserves integrality when $c, \ell, u$ are integral, and restores box feasibility unconditionally. Lemma 1 is proved unconditionally with $m'$ in `Papers.arxiv_2302_13411.bottleneckDev_isBottleneckOptimal`, and also for the unextended $m$ under the explicit compatibility condition in `Papers.arxiv_2302_13411.bottleneckDevRaw_isBottleneckOptimal`.

### 2. Zero-threshold boundary case in Lemma 2(i) (`lem:inv_min_cost_bottleneck_observation_on_delta`)

- **Source location**: `main_part_1.tex`, Section 2.1, lines 263–271.
- **Note**: Lemma 2(i) states that for any $\delta \ge 0$ such that $p_{[\delta|\ell,u|w]}$ is feasible, there exists $s \in S$ with $w(s) \le \delta$ such that $p_{[w(s)|\ell,u|w]}$ is feasible. Because $w \in \mathbb{R}_+^S$ is strictly positive, the set $\{s' \in S \mid w(s') \le \delta\}$ is empty whenever $0 \le \delta < \min_{s \in S} w(s)$ (for instance, $\delta = 0$ when $F^*$ is already minimum-cost under $c$ and $\ell \le 0 \le u$). In that regime $p_{[\delta|\ell,u|w]} = p_{[0|\ell,u|w]} = 0$, and no element $s \in S$ satisfies $w(s) \le \delta$.
- **Counterexample**: `Papers.arxiv_2302_13411.bottleneck_lemma2_i_counterexample` in [`BottleneckAlgo.lean`](Papers/arxiv_2302_13411/BottleneckAlgo.lean), on `S = Fin 2` with $\mathcal{F} = \{\{0\}, \{1\}\}$, $F^* = \{0\}$, $c = (0, 1)$, $w \equiv 1$ ($1/w \equiv 1 \in \mathbb{N}$), $\ell \equiv -\infty$, $u \equiv +\infty$, and $\delta = 0$.
- **Formalization**: `Papers.arxiv_2302_13411.bottleneckDev_exists_weight_or_zero` records the exact disjunction: either $\delta < w(s)$ for all $s \in S$ (in which case $p_{[0|\ell,u|w]} = 0$ is feasible), or there exists $s \in S$ with $w(s) \le \delta$ such that $p_{[w(s)|\ell,u|w]}$ is feasible.

### 3. Sign omission in the active-set definition $S_i$ of Algorithm 2 (`algo:inv_min_cost_infinity`)

- **Source location**: `main_part_1.tex`, Section 3.3, line 535.
- **Note**: Line 535 of Algorithm 2 defines
  $$S_i \gets \{s \in F^* \mid d_i < w(s) \cdot u(s)\} \cup \{s \in S \setminus F^* \mid d_i > w(s) \cdot \ell(s)\}.$$
  For $s \in S \setminus F^*$, the special-form vector $p_{[d_i|\ell,u|w]}(s)$ moves in the *negative* direction $-d_i / w(s)$ and becomes saturated at the lower bound $\ell(s)$ once $-d_i / w(s) \le \ell(s)$, i.e., $-d_i \le w(s) \cdot \ell(s)$. As written without the minus sign on $d_i$, whenever $\ell(s) < 0$ and $d_i \ge 0$ the inequality $d_i > w(s) \cdot \ell(s)$ holds permanently—even after $-d_i / w(s)$ reaches $\ell(s)$—preventing saturated coordinates from leaving $S_i$ and preventing infeasibility detection.
- **Counterexample**: `Papers.arxiv_2302_13411.lInf_algo2_active_set_sign_counterexample` (paired with `Papers.arxiv_2302_13411.lInf_algo2_active_set_sign_reached_at_step1`) in [`Examples.lean`](Papers/arxiv_2302_13411/Examples.lean). On `S = Fin 2` with $\mathcal{F} = \{\{0\}, \{1\}\}$, $F^* = \{0\}$, $c = (0, -2)$, $w \equiv 1$ ($1/w \equiv 1 \in \mathbb{N}$), $\ell = (-\infty, -1)$, $u = (0, +\infty)$, the instance satisfies all standing assumptions and is infeasible, $d = 1$ is reached at iteration 1 from $d_0 = 0$, and at $d = 1$ coordinate $1 \notin F^*$ is already saturated at $p_1(1) = -1 = \ell(1)$ with $c_1(F^*) > c_1(\{1\})$, yet the literal condition $d > w(1) \cdot \ell(1)$ evaluates to $1 > -1$ (true) while the intended condition $-d > w(1) \cdot \ell(1)$ is false (`(F* \triangle \{1\}) \cap S_1 = \emptyset`).
- **Formalization**: `Papers.arxiv_2302_13411.lInfActiveSet` uses the intended condition $\ell(s) < -d / w(s)$ (equivalently $-d > w(s) \cdot \ell(s)$) for $s \in S \setminus F^*$.

### 4. Non-termination assumption in Lemma 11 (`lemma:inv_min_cost_infinity_for_poly_time`)

- **Source location**: `main_part_1.tex`, Section 3.3, lines 574–597.
- **Note**: Lemma 11 states that whenever $F^*$ is not a minimum $c_i$-cost member of $\mathcal{F}$, either
  $$\tfrac{1}{w}((F_i \setminus F^*) \cap S_i) - \tfrac{1}{w}((F_i \cap F^*) \cap S_i) > \tfrac{1}{w}((F_{i+1} \setminus F^*) \cap S_{i+1}) - \tfrac{1}{w}((F_{i+1} \cap F^*) \cap S_{i+1}),$$
  or $S_{i+1} \subsetneq S_i$, or Algorithm 2 declares the problem infeasible. However, the proof (line 586) relies on $0 < c_{i+1}(F^*) - c_{i+1}(F_{i+1})$, which requires the algorithm not to terminate at iteration $i + 1$. When $F^*$ becomes minimum $c_{i+1}$-cost at step $i + 1$ with $S_{i+1} = S_i$, Lemma 10 gives $c_{i+1}(F_i) = c_{i+1}(F^*)$, so $F_i$ is also a valid minimum $c_{i+1}$-cost solution that the oracle $\mathcal{O}$ may return as $F_{i+1} = F_i$; in that terminating step both sides of the strict potential inequality are equal.
- **Counterexample**: `Papers.arxiv_2302_13411.lInf_lemma11_termination_counterexample` in [`Examples.lean`](Papers/arxiv_2302_13411/Examples.lean). On `S = Fin 2` with $\mathcal{F} = \{\{0\}, \{1\}\}$, $F^* = \{0\}$, $c = (2, 0)$, $w \equiv 1$ ($1/w \equiv 1 \in \mathbb{N}$), $\ell \equiv -\infty$, $u \equiv +\infty$, and the valid minimum-cost oracle $\mathcal{O}(c')$ returning $\{1\}$ whenever $c'(\{1\}) \le c'(\{0\})$, at $d_0 = 0$ we have $F_0 = \{1\}$ strictly beating $F^*$, $(F^* \triangle F_0) \cap S_0 \ne \emptyset$, $\delta_1 = 1$, $d_1 = 1$, $S_1 = S_0 = S$, and $F_1 = \{1\}$ (`c_1(\{1\}) = 1 = c_1(\{0\})`), so the potential at $(S_1, F_1)$ equals $1 = \text{potential at } (S_0, F_0)$.
- **Formalization**: `Papers.arxiv_2302_13411.lInfStep_potential_strict_decrease` makes the non-termination hypothesis `hgt_next : setCost c_{d_next} F_next < setCost c_{d_next} F*` explicit (which holds at every continuing iteration of `lInfLoop`, leaving Theorem 12 and Corollary 13 intact).

### Additional Formalization Notes (Benign Under Standing Assumptions)

- **Step-size weight scaling in Algorithm 2 (`algo:inv_min_cost_infinity`, line 537)**: Line 537 writes $\min_{s \in F^* \cap S_i}\{u(s) - d_i/w(s)\}$ and $\min_{s \in S_i \setminus F^*}\{d_i/w(s) - \ell(s)\}$, omitting the weight factor $w(s)$ (and minus sign on $d_i/w(s)$) relative to the saturation increments $w(s) u(s) - d_i$ and $-w(s) \ell(s) - d_i$. Under Section 1's standing rescaling assumption $1/w(s) \in \mathbb{Z}_+$ (which implies $w(s) \le 1$, formalized in `Papers.arxiv_2302_13411.le_one_of_inv_eq_nat`), once Item 3's sign in $S_i$ is fixed, `Papers.arxiv_2302_13411.lInfStepDelta_le_literal_of_inv_eq_nat` and `Papers.arxiv_2302_13411.lInfStepDeltaLiteral_le_ratio` in [`LInfAlgo.lean`](Papers/arxiv_2302_13411/LInfAlgo.lean) prove `lInfStepDelta ≤ lInfStepDeltaLiteral ≤ ratio`, so Lemmas 9–11 (with Item 4's non-termination guard) and Theorem 12 hold under that scaling. For general unscaled positive weights with $w(s) > 1$ (such as $w \equiv 2$ on `Fin 2`), omitting $w(s)$ causes Lemma 10 to fail (`Papers.arxiv_2302_13411.lInf_algo2_step_scaling_counterexample` in [`Examples.lean`](Papers/arxiv_2302_13411/Examples.lean)); therefore `Papers.arxiv_2302_13411.lInfStepDelta` uses the dimensionally consistent scaled increments $w(s) u(s) - d_i$ and $-w(s) \ell(s) - d_i$ so Lemmas 9–11 hold for all $w \in \mathbb{R}_+^S$.
- **Minor proof-text typos**: In Lemma 7's proof display (lines 439 and 443), the last summation prints $\ell(s)$ where $u(s)$ is intended; in Lemma 9's proof (line 556), the self-citation to Lemma 9 is a typo; and in Theorem 12's proof (lines 615, 617, 637), the index displays write $F$ in place of $F^*$ and write $c_{q+1}(F^*) - c_{q+1}(F_q) = 0$ where only $\ge 0$ is guaranteed if $S_{q+1} \subsetneq S_q$ (still yielding the desired contradiction $0 > c_{q+1}(F^*) - c_{q+1}(F_q) \ge 0$). None of these affect theorem statements.

## Source & Attribution

- **Title**: *Newton-type algorithms for inverse optimization I: weighted bottleneck Hamming distance and $\ell_\infty$-norm objectives*
- **Authors**: Kristóf Bérczi, Lydia Mirabel Mendoza-Cadena, and Kitti Varga
- **Copyright**: Copyright © 2023 the authors (retained under the Creative Commons Attribution 4.0 International license).
- **Source**: [arXiv:2302.13411v2](https://arxiv.org/abs/2302.13411) (`arXiv:2302.13411v2`, submitted 2023-02-26).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The source preprint and this formalization are provided "as is", without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_13411/`, `Papers/arxiv_2302_13411/*.lean`, and `README.md`) is an AI-generated adaptation translated from the source preprint into Lean 4 (`v4.36.0`), including repaired hypotheses and pseudocode details documented in [Formalization Notes](#formalization-notes).
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes the complete mathematical content of Sections 1–4 of `main_part_1.tex` (`arXiv:2302.13411v2`) over finite ground sets `S` (`[Fintype S]`), feasible solution families `ℱ : Finset (Finset S)`, extended-real box bounds `ℓ : S → WithBot ℝ` and `u : S → WithTop ℝ`, positive weights `w : S → ℝ`, and arbitrary minimum-cost optimization oracles `𝒪 : (S → ℝ) → Finset S` (`IsMinCostOracle ℱ 𝒪`):
  - Weighted bottleneck Hamming distance structural lemmas (Lemmas 1–3), Newton-type Algorithm 1 and its `O(n)` oracle-call complexity (Theorem 4), multiple-cost extension in `O(k · n)` calls (Corollary 5), and Section 4 integrality.
  - Weighted $\ell_\infty$-norm structural lemmas (Lemmas 6–8), Newton-type Algorithm 2 and its step invariants (Lemmas 9–11), `O(n · ‖w‖₋₁)` oracle-call complexity for integer-reciprocal weights and `O(n²)` strongly polynomial unit-weight specialization (Theorem 12), multiple-cost extension in `O(k · n · ‖w‖₋₁)` calls (Corollary 13), unconstrained multi-cost min-max theorem (Theorem 14), and Section 4 unweighted integrality.
- **Statement & pseudocode discrepancies**: Four compiled-source discrepancies (plus a scaling note on the step-size formula of Algorithm 2) are repaired and backed by compiling `Fin 2` counterexamples in [Formalization Notes](#formalization-notes).

## Module Map

- Package modules: [`Papers/arxiv_2302_13411/`](Papers/arxiv_2302_13411/) (`'Papers.arxiv_2302_13411'`, namespace `Papers.arxiv_2302_13411`).

| Module | Source section (`main_part_1.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2302_13411/Defs.lean) | Section 1 (lines 137–158) | `setCost`, `invWeightSum`, `invWeightNorm`, `BoundsOrdered`, `IsWithinBounds`, `IsMinCostSolution`, `IsFeasibleDeviation`, `IsMultiFeasibleDeviation`, `IsMinCostOracle`, `exists_isMinCostOracle`, `bottleneckHamming`, `bottleneckHamming_le_bottleneckHamming_iff`, `weightedLInfNorm`, `weightedLInfNorm_eq_sup'`, `IsBottleneckOptimal`, `IsMultiBottleneckOptimal`, `IsLInfOptimal`, `IsMultiLInfOptimal`, `AlgoRun`, `le_one_of_inv_eq_nat` |
| [`Bottleneck.lean`](Papers/arxiv_2302_13411/Bottleneck.lean) | Sections 2.1–2.2 (lines 183–317) | `bottleneckBoundM`, `bottleneckBoundMExtended`, `bottleneckDev`, `bottleneckDev_isBottleneckOptimal`, `bottleneckDevRaw_isBottleneckOptimal`, `bottleneckDev_exists_weight_or_zero`, `bottleneckDev_feasible_of_le`, `maxWeight`, `bottleneck_feasible_iff_maxWeight` |
| [`BottleneckAlgo.lean`](Papers/arxiv_2302_13411/BottleneckAlgo.lean) | Sections 2.3–2.4 & 4 (lines 318–373, 715) | `bottleneckInitDelta`, `heavierSet`, `bottleneckAlgo`, `bottleneckAlgo_correct_and_complexity`, `multiBottleneckBoundM`, `multiBottleneckAlgo`, `multiBottleneckAlgo_correct_and_complexity`, `bottleneckDev_integrality`, `bottleneck_fractional_eq_integral_optimal`, `bottleneck_lemma1_box_counterexample`, `bottleneck_lemma2_i_counterexample` |
| [`LInf.lean`](Papers/arxiv_2302_13411/LInf.lean) | Sections 3.1, 3.2, 3.5 & 4 (lines 382–510, 656–715) | `lInfClamp`, `lInfDev`, `lInfDev_isLInfOptimal`, `lInfDev_feasible_of_le`, `lInfInvWeight`, `lInfFeasGapTerm`, `lInfFeasThreshold`, `lInf_feasible_iff_threshold`, `lInfMinMaxValue`, `lInf_minmax_theorem`, `lInfDev_unweighted_ceil_integral_optimal` |
| [`LInfAlgo.lean`](Papers/arxiv_2302_13411/LInfAlgo.lean) | Sections 3.3–3.4 (lines 513–654) | `lInfInitD`, `lInfActiveSet`, `lInfStepDelta`, `lInfStepDeltaLiteral`, `lInfStepDelta_le_literal_of_inv_eq_nat`, `lInfStepDeltaLiteral_le_ratio`, `lInfStepDelta_pos_and_subset`, `lInfStep_cost_eq_or_ssubset`, `lInfPotential`, `lInfStep_potential_strict_decrease`, `lInfNatPotential`, `lInfMeasure`, `lInfAlgo`, `lInfAlgo_correct_and_complexity`, `lInfAlgo_unitWeight_complexity`, `multiLInfAlgo`, `multiLInfAlgo_correct_and_complexity` |
| [`Examples.lean`](Papers/arxiv_2302_13411/Examples.lean) | Section 3.3 formalization notes & sanity witnesses | `lInf_algo2_active_set_sign_counterexample`, `lInf_algo2_active_set_sign_reached_at_step1`, `lInf_lemma11_termination_counterexample`, `lInf_algo2_step_scaling_counterexample`, `inverseOpt_concrete_fin3_sanity`, `inverseOpt_concrete_fin3_multi_sanity` |
| [Formalization Notes](#formalization-notes) | Formalization notes | Four discrepancy notes with `Fin 2` counterexamples and amended theorems |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2302_13411'
```

# Sorting from Crowdsourced Comparisons using Expert Verifications (`arXiv:2310.14113`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ellen Vitercik, Manolis Zampetakis, and David Zhang,
*Sorting from Crowdsourced Comparisons using Expert Verifications* (`arXiv:2310.14113v1`).

All definitions, algorithms, main theorems, repaired upper bounds, lower bounds, and
counterexamples to literal statements are formalized and verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *Sorting from Crowdsourced Comparisons using Expert Verifications*
- **Author(s)**: Ellen Vitercik, Manolis Zampetakis, David Zhang
- **Copyright**: Copyright © 2023 Ellen Vitercik, Manolis Zampetakis, David Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14113v1 (`arXiv:2310.14113v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Layout

Every declaration lives in `namespace Papers.arxiv_2310_14113` and is exported through
[Papers/arxiv_2310_14113/](Papers/arxiv_2310_14113/), reusing canonical upstream carriers
`Digraph` (`Mathlib.Combinatorics.Digraph.Basic`), `ProbabilityTheory.binomial`
(`Mathlib.Probability.Distributions.Binomial`), and `Cslib.DecisionTree`
(`CslibFrontier.Computability.DecisionTree.Basic`).

| Module | Contents |
| :--- | :--- |
| [Defs.lean](Papers/arxiv_2310_14113/Defs.lean) | Complete tournaments with two-cycles, simple degrees (Def. 2.1), $\vec{\nu}$-ambiguous graphs (Def. 2.2), $k$-ambiguous simple edges (Def. 2.3), double-counting symmetry `min ν₊ (n-1) = min ν₋ (n-1)`, and canonical $(\nu, \nu)$-ambiguous graph |
| [Appendix.lean](Papers/arxiv_2310_14113/Appendix.lean) | Lemma A.1 (`deltaClosePairs` count), Lemma A.2 (sharp and repaired $1/8$ log-binomial expectation, $p \le 4/5 \lor p = 1$ recovery, $p = 9/10$ counterexample to $1/7$, and Jensen bound), and Lemma A.3 (uniform log-sum bound) |
| [CandidateSort.lean](Papers/arxiv_2310_14113/CandidateSort.lean) | Executable oracle-based `CandidateSort` (Alg. 1) and `subroutine` (Alg. 2) for both `StepPolicy.literal` and repaired `StepPolicy.guarded`, appearance counters, universal heap-insertion lower bound, and exact accounting identities |
| [Analysis.lean](Papers/arxiv_2310_14113/Analysis.lean) | Theorem 3.1 (correctness for both policies), heap-size invariant, Lemma 3.3 (zero verifications on $\vec{\nu}$-ambiguous graphs for both policies), and repaired Lemma 3.4, Proposition 3.5, and Theorem 3.6 for `StepPolicy.guarded` |
| [LowerBound.lean](Papers/arxiv_2310_14113/LowerBound.lean) | Theorem 3.9 ($\Omega(k)$ decision-tree lower bound on `Cslib.DecisionTree`) for $1 \le \gamma < (n - 2)/2$, plus $\gamma = 0$ boundary witness |
| [Counterexamples.lean](Papers/arxiv_2310_14113/Counterexamples.lean) | Parametric single-edge explosion of `StepPolicy.literal` refuting literal Prop. 3.5 and Thm. 3.6, plus necessity of $\nu_+ + \nu_- < n$ in Thm. 3.6 for both policies |
| [FiniteCounterexamples.lean](Papers/arxiv_2310_14113/FiniteCounterexamples.lean) | Concrete $n = 6, \nu = 2$ counterexamples to literal Lemma 3.4 and to pairwise non-decreasingness / pairwise $+2$ increments in Proposition 3.5 |
| [JND.lean](Papers/arxiv_2310_14113/JND.lean) | Finite product JND sample space, exact `ProbabilityTheory.binomial` law, repaired Theorem 3.7 and Corollary 3.8 for `StepPolicy.guarded`, and quantitative JND disproof of Theorem 3.7 and Corollary 3.8(3) for `StepPolicy.literal` |

## Correspondence with `arXiv:2310.14113v1`

| Paper Item (`main.tex`) | Lean Declaration(s) | Status |
| :--- | :--- | :--- |
| Def. 2.1 (`main.tex:209-211`) | `simpleInDeg`, `simpleOutDeg` | Faithful |
| Def. 2.2 (`def:ambiguous`, `main.tex:214-222`) | `IsNuAmbiguous`, `IsNuAmbiguous.min_nu_eq` | Faithful |
| Def. 2.3 (`main.tex:225-228`) | `ObtainedBySwitching`, `HasKAmbiguousSimpleEdges` | Faithful |
| Alg. 1–2 (`alg:candidatesort`, `alg:subroutine`, `main.tex:244-283`) | `StepPolicy`, `runSubroutine`, `chooseProcess`, `candidateSortState`, `candidateSortOutput` | Both literal and repaired guarded variants formalized (see Notes) |
| Thm. 3.1 (`algo-correct`, `main.tex:322-335`) | `candidateSort_correct`, `candidateSort_correct_of_isNuAmbiguous` | Faithful (holds for both `.literal` and `.guarded`) |
| Def. 3.2 (`main.tex:338-340`) | `vertexAppearances`, `totalAppearances` | Faithful |
| Lemma 3.3 (`min-appearances-verifications`, `main.tex:342-363`) | `candidateSort_nuAmbiguous_appearances_and_verifications` | Faithful (holds for both `.literal` and `.guarded` under $\nu_+ + \nu_- < n$) |
| Lemma 3.4 (`deg=>verif`, `main.tex:366-373`) | `guardedCandidateSort_vertexAppearances_le`, `lemma_deg_to_verif_counterexample` | Repaired with counterexample (see Notes) |
| Prop. 3.5 (`monotonicity-appearances`, `main.tex:377-383`) | `guardedCandidateSort_totalAppearances_bounds`, `prop_monotonicity_upper_counterexample_literal`, `prop_monotonicity_nondecreasing_counterexample`, `prop_monotonicity_guarded_step_counterexample` | Repaired (anchored at $\vec{\nu}$-ambiguous $H$) with counterexamples (see Notes) |
| Thm. 3.6 (`thm:general-result`, `main.tex:388-396`) | `guardedCandidateSort_verifications_le`, `thm_general_result_counterexample_literal`, `thm_general_result_nu_boundary_counterexample` | Repaired (`.guarded`, $\nu_+ + \nu_- < n$) with counterexamples (see Notes) |
| Thm. 3.7 (`expected-verifications-discrete`, `main.tex:406-414,515-528`) | `jnd_ambiguousCount_law`, `guardedCandidateSort_expected_verifications_jnd`, `literalCandidateSort_expected_verifications_jnd_lower_bound`, `literalCandidateSort_expected_verifications_jnd_counterexample` | Repaired (`.guarded`, $2\delta < n$, $r \ge 1$) with counterexample for `.literal` (see Notes) |
| Cor. 3.8 (`main.tex:416-423`) | `cor_jnd_regimes`, `literalCandidateSort_expected_verifications_jnd_counterexample` | Repaired (`.guarded`, all 3 regimes via `Real.logb 2`) with counterexample for `.literal` (see Notes) |
| Thm. 3.9 (`thm:lb`, `main.tex:429-450`) | `lower_bound_verifications`, `lower_bound_zero_counterexample` | Repaired ($1 \le \gamma$) with $\gamma = 0$ counterexample (see Notes) |
| Lemma A.1 (`discrete-num-delta-pairs`, `main.tex:468-474`) | `card_deltaClosePairs`, `two_mul_card_deltaClosePairs`, `card_deltaClosePairs_real` | Faithful ($\delta \le n$) |
| Lemma A.2 (`log-binomial-expectation`, `main.tex:478-490`) | `log_binomial_expectation_sharp`, `log_binomial_expectation_repaired`, `log_binomial_expectation_seven_of_le`, `log_binomial_expectation_seven_counterexample`, `log_binomial_expectation_jensen` | Repaired ($1/8$ and sharp $1/(2(1+p)^2)$) with $p = 9/10$ counterexample to $1/7$ (see Notes) |
| Lemma A.3 (`uniform-upper-bound-verifications`, `main.tex:494-513`) | `sum_log_le_mul_log_div`, `list_sum_log_le_mul_log_div` | Faithful ($n \ge 1$, $c_i \ge 1$) |

## Formalization Notes

During formalization of `arXiv:2310.14113v1` (`main.tex`), we
identified several points where the literal statements or pseudocode require minor refinements or
boundary conditions. Each point below is backed by a compiling counterexample theorem and a
repaired theorem under standard Lean axioms.

### 1. Zero-threshold round in literal `CandidateSort` (`main.tex:244-274,311-318`)

In Algorithm 1 (`main.tex:257-270`) and its prose walkthrough (`main.tex:311-318`), when neither
process has a singleton candidate pool ($|S_\rho| + |C_\rho| \ne 1$), literal `CandidateSort`
(`StepPolicy.literal`) executes `subroutine` on the current process $\rho$ even if $\rho$'s degree
threshold has already reached $0$ while the opposite process still has a positive threshold.
Running a zero-threshold round immediately inserts every remaining unsorted vertex into $C_\rho$ in
a single step.

- **Counterexamples (`StepPolicy.literal`):** For any $\delta \ge 3$, $n = 2\delta + 1$,
  $\nu_+ = \nu_- = \delta$, and any single ($k = 1$) switched two-cycle $\{u, v\}$ with
  $1 \le v \le \delta - 2$ and $\delta + 1 \le u \le v + \delta$ (even oriented in the correct
  ground-truth direction $u \to v$), `Papers.arxiv_2310_14113.literalCandidateSort_singleEdge_explosion`
  shows that `StepPolicy.literal` incurs at least $\delta + 2 - v$ exact verifications, at least
  $\delta + 2 - v$ universal comparison-based heap-insertion comparisons (`minHeapInsertVerifs`),
  at least $(2\delta + 1) + (\delta + 2 - v)$ total appearances, and log-heap cost at least
  $\log(\delta + 2 - v)$. This yields:
  - `Papers.arxiv_2310_14113.prop_monotonicity_upper_counterexample_literal`:
    $\mathrm{app}(G) \ge \mathrm{app}(H) + \delta + 1 > \mathrm{app}(H) + 2$ for $k = 1$,
    contrasting with literal Proposition 3.5 (`main.tex:377-383`);
  - `Papers.arxiv_2310_14113.thm_general_result_counterexample_literal`: unbounded
    verifications, heap-insertion comparisons, and $\sum_t \log c_t$ for $k = 1$, contrasting with
    literal Theorem 3.6 (`main.tex:388-396`);
  - `Papers.arxiv_2310_14113.literalCandidateSort_expected_verifications_jnd_lower_bound` and
    `Papers.arxiv_2310_14113.literalCandidateSort_expected_verifications_jnd_counterexample`:
    summing over disjoint single-edge JND events gives $\mathbb{E}[\mathrm{verifications}] \ge
    \frac{(\delta - 2)^3}{12} 2^{-r}$ and $\mathbb{E}[\sum_t \log c_t] = \Omega(\delta^2 \log \delta \cdot 2^{-r})$,
    refuting both the $O(n\delta 2^{-r})$ bound of Theorem 3.7 (`main.tex:406-414`) and the $O(1)$
    bound of Corollary 3.8(3) (`main.tex:421`) for `StepPolicy.literal`.
- **One-line repair (`StepPolicy.guarded`):** When neither process has pool size $1$, if one
  process has threshold $0$ and the other still has a strictly positive threshold, select the
  positive-threshold process instead of entering a zero-threshold round. Under
  `StepPolicy.guarded`, Theorem 3.1 (`candidateSort_correct`), Lemma 3.3
  (`candidateSort_nuAmbiguous_appearances_and_verifications`), repaired Lemma 3.4
  (`guardedCandidateSort_vertexAppearances_le`), anchored Proposition 3.5
  (`guardedCandidateSort_totalAppearances_bounds`), Theorem 3.6
  (`guardedCandidateSort_verifications_le`: $\le 2k$ exact verifications and
  $\sum_t \log c_t \le n \log(1 + 2k/n) \le 2k$), Theorem 3.7
  (`guardedCandidateSort_expected_verifications_jnd`: $\le 4 n \delta 2^{-r}$), and all three
  regimes of Corollary 3.8 (`cor_jnd_regimes`) all hold unconditionally for $\nu_+ + \nu_- < n$.

*(Note on minor pseudocode typos in Algorithm 1–2, `main.tex:255-283`, already clarified by the
surrounding prose in `main.tex:288-317,332`: `\min{..., 0}` is interpreted as $\max(\cdot, 0)$,
the descending threshold for $r_D$ counting up from $1$ is $\max(n - r_D - \nu_-, 0)$, and
`subroutine` removes the determined element from both heaps. Also, double-counting two-cycles in
`IsNuAmbiguous.min_nu_eq` proves $\min(\nu_+, n - 1) = \min(\nu_-, n - 1)$, reconciling the
swapped $\nu_+$ and $\nu_-$ indices between `main.tex:353` and `main.tex:354`.)*

### 2. Missing $\nu_+, \nu_-$ offsets in Lemma 3.4 (`main.tex:366-373`)

Lemma 3.4 (`deg=>verif`, `main.tex:366-373`) writes $d_{\mathrm{in}}(x) = n - k_1 + k_2$ and
$d_{\mathrm{out}}(x) = k_1 - 1 + k_3$ (omitting $-\nu_+$ and $-\nu_-$ from the baseline degrees of
a $\vec{\nu}$-ambiguous graph) and states an appearance bound of $2 k_2 + k_3$ (missing `+` in the
statement, written $2 + k_2 + k_3$ in the proof).

- **Counterexample:** `Papers.arxiv_2310_14113.lemma_deg_to_verif_counterexample` constructs a
  graph on $n = 6, \nu_+ = \nu_- = 2, k = 4$ and vertex $x = 2$ (rank $k_1 = 3$) with
  $d_{\mathrm{in}}(x) = 3 = 6 - 3 + 0$ ($k_2 = 0$) and $d_{\mathrm{out}}(x) = 2 = 3 - 1 + 0$
  ($k_3 = 0$), yet $\mathrm{app}(x) \ge 3 > 2 + 0 + 0$ under both `StepPolicy.literal` and
  `StepPolicy.guarded`.
- **Sharp repair:** Measuring degree excesses relative to the underlying $\vec{\nu}$-ambiguous
  graph $H$, `Papers.arxiv_2310_14113.guardedCandidateSort_vertexAppearances_le` proves
  $\mathrm{app}(x) \le 1 + (d_{\mathrm{in}}^G(x) - d_{\mathrm{in}}^H(x)) +
  (d_{\mathrm{out}}^G(x) - d_{\mathrm{out}}^H(x))$ for every vertex $x$ under `StepPolicy.guarded`
  whenever $\nu_+ + \nu_- < n$.

### 3. Pairwise vs. anchored formulation of Proposition 3.5 (`main.tex:377-383`)

Proposition 3.5 (`monotonicity-appearances`, `main.tex:377-383`) states that for any two graphs
$G, H$ where $H$ is obtained from $G$ by switching $k$ two-cycles to simple edges,
$\mathrm{app}(G) \le \mathrm{app}(H) \le \mathrm{app}(G) + 2k$. For general intermediate graphs
(where $G$ already has switched simple edges), both inequalities can fail even at $k = 1$:

- **Non-decreasingness counterexample:**
  `Papers.arxiv_2310_14113.prop_monotonicity_nondecreasing_counterexample` gives $G_1, G_2$ on
  $n = 6, \nu_+ = \nu_- = 2$ with `ObtainedBySwitching G₁ G₂ 1` such that
  $\mathrm{app}(G_2) = 8 < 9 = \mathrm{app}(G_1)$ under both `.literal` and `.guarded`.
- **Pairwise $+2$ counterexample under `.guarded`:**
  `Papers.arxiv_2310_14113.prop_monotonicity_guarded_step_counterexample` gives $G_1, G_2$ on
  $n = 6, \nu_+ = \nu_- = 2$ with `ObtainedBySwitching G₁ G₂ 1` such that
  $\mathrm{app}(G_2) = 12 > 11 = \mathrm{app}(G_1) + 2$ under `.guarded`.
- **Anchored repair:** Anchoring the base graph at a $\vec{\nu}$-ambiguous graph $H$ (which is
  all that Theorems 3.6 and 3.7 use), `Papers.arxiv_2310_14113.guardedCandidateSort_totalAppearances_bounds`
  proves $n = \mathrm{app}(H) \le \mathrm{app}(G) \le n + 2k = \mathrm{app}(H) + 2k$ under
  `StepPolicy.guarded` whenever $\nu_+ + \nu_- < n$.

### 4. Boundary condition $\nu_+ + \nu_- < n$ in Theorem 3.6 (`main.tex:388-396`)

Lemma 3.3 (`main.tex:342`) assumes $\nu_+ + \nu_- < n$, whereas Theorem 3.6 (`main.tex:388-396`)
and Theorem 3.7 (`main.tex:406-414`, where $\nu_+ + \nu_- = 2\delta$) omit this hypothesis from
their statements. Without it, the $O(k)$ bound fails even at $k = 0$:

- **Counterexample:** `Papers.arxiv_2310_14113.thm_general_result_nu_boundary_counterexample`
  shows that for every $n \ge 2$ and both policies (`.literal` and `.guarded`),
  `canonicalNuAmbiguousGraph n (n - 1)` has $k = 0$ ambiguous simple edges yet incurs at least
  $n - 1$ verifications, $n - 1$ heap-insertion comparisons, and $\log n$ log-heap cost.
- **Repair:** Restoring $\nu_+ + \nu_- < n$ (and $2\delta < n$ in the JND model) yields
  `guardedCandidateSort_verifications_le` and `guardedCandidateSort_expected_verifications_jnd`.

### 5. Positive lower bound $1 \le \gamma$ in Theorem 3.9 (`main.tex:429-450`)

Theorem 3.9 (`thm:lb`, `main.tex:429-450`) states the lower bound for
$\nu_+ = \nu_- < \lfloor (n - 2) / 2 \rfloor$ with $k = \lfloor n / (\nu_- + \nu_+ + 2) \rfloor$,
and `main.tex:435` reverses the edge arrow $v_{i - \gamma} \to v_i$ relative to the paper's
convention (`main.tex:192`, larger points to smaller) alongside an index typo $3\gamma + 2$ for
$3\gamma + 3$. At $\gamma = \nu_+ = \nu_- = 0$, a $(0, 0)$-ambiguous graph has no two-cycles at
all, so no graph can have $2k > 0$ ambiguous simple edges:

- **Counterexample:** `Papers.arxiv_2310_14113.lower_bound_zero_counterexample` proves that at
  $n = 4, \gamma = 0$, the literal condition $0 < (4 - 2) / 2$ holds with $k = 2$, yet no graph on
  `Fin 4` satisfies `HasKAmbiguousSimpleEdges G (canonicalVal 4) 0 0 4`.
- **Repair:** Adding $1 \le \gamma$ (with the corrected orientation and block step $2\gamma + 2$),
  `Papers.arxiv_2310_14113.lower_bound_verifications` establishes that any adaptive
  verification decision tree (`Cslib.DecisionTree`) that correctly sorts every tournament graph
  with $2k$ ambiguous simple edges has depth at least $k$.

### 6. Second-order constant in Lemma A.2 (`main.tex:478-490`)

In the proof of Lemma A.2 (`log-binomial-expectation`, `main.tex:478-490`), the factor $1/2$ in
the second-order Taylor term $-\mathrm{Var}(X) / (2(np + n)^2)$ is dropped, and the stated bound
subtracts $p(1 - p) / (7n)$ instead of using $2(1 + p)^2 \le 8$. For $p$ near $1$,
$2(1 + p)^2 > 7$, so the literal $1/7$ constant fails:

- **Counterexample:** `Papers.arxiv_2310_14113.log_binomial_expectation_seven_counterexample`
  shows that at $p = 9/10$ ($2(1 + p)^2 = 7.22 > 7$), for every $C \in \mathbb{R}$ there exists
  $n \ge 1$ where the literal $1/7$ upper bound with $C / n^2$ remainder is strictly violated.
- **Repairs:** `Papers.arxiv_2310_14113.log_binomial_expectation_sharp` proves the sharp bound
  with denominator $2(1 + p)^2 n$, `Papers.arxiv_2310_14113.log_binomial_expectation_repaired`
  proves the uniform bound with constant $1/8$ for all $p \in [0, 1]$, and
  `Papers.arxiv_2310_14113.log_binomial_expectation_seven_of_le` recovers the original $1/7$
  constant whenever $p \le 4/5$ or $p = 1$ (covering every JND probability $p = 2^{1 - r}$ for
  $r \ge 1$).

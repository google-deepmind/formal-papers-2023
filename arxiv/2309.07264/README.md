# Small Error Algorithms for Tropical Group Testing (`arXiv:2309.07264v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the mathematical definitions, algorithms,
examples, lemmas, remarks, and theorems of *Small Error Algorithms for Tropical Group Testing* by
Vivekanand Paligadu, Oliver Johnson, and Matthew Aldridge (`arXiv:2309.07264v2`), verified **under
standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms or
external megatheorems.

## Formalization Notes

The notes below record localized statement discrepancies and formalization notes encountered while
formalizing `revised.tex` (*Small Error Algorithms for Tropical Group
Testing* by Vivekanand Paligadu, Oliver Johnson, and Matthew Aldridge, `arXiv:2309.07264v2` /
`arXiv:2309.07264v2`, DOI: `https://doi.org/10.1109/tit.2024.3445271`) in Lean 4 under standard Lean
axioms. Each of the four statement discrepancies in Sections 1–4 below is accompanied by a compiling
counterexample on the paper's canonical carriers together with the amended statement proved in
`namespace Papers.arxiv_2309_07264`; Section 5 records asymptotic-regime and proof-step
formalization notes.

---

### 1. Untested Lowest-Level Items in Definition 2.4(2)

- **Source location**: `revised.tex`, lines 194, 215, and 613
  (`arXiv:2309.07264v2`, Definition 2.2 `\label{def:mudef}`, Definition 2.4(2) `\label{it:intmas}`,
  and proof of Lemma 5.3 `\label{lem:COMP bound}`).
- **Source statement**: Definition 2.4(2) defines an item $i$ of defectivity level $U_i = r$ to be
  *intruding* if it never appears in a test of outcome $r$, adding parenthetically: *"(in which case
  strict inequality $U_i > \mu_i$ holds in Lemma 2.3)."*
- **Observation**: By the convention $\mu_i \coloneqq 1$ (`⊥` in `DefectivityLevel d`) for untested
  items in Definition 2.2 (line 194), an untested item at the strongest defectivity level $U_i = 1$
  (`⊥`) vacuously never appears in a test of outcome $1$, so it satisfies the literal definition of
  intruding while having $\mu_i = 1 = U_i$ rather than $U_i > \mu_i$. In Section 5 (line 613),
  Tropical COMP sets $\widehat{U}_i^{\mathrm{COMP}} = \mu_i = 1 = U_i$ for such an item, so its
  per-item misclassification probability at $r = 1$ is $0 \le (1 - p)^T$ rather than $(1 - p)^T$.
- **Counterexample & formalization**:
  - Counterexample: `exists_isIntruding_itemMaxOutcome_eq_bot` (`Model.lean`) exhibits an untested
    item with `u i = ⊥` that satisfies `IsIntruding x u i` and `itemMaxOutcome x u i = ⊥ = u i`.
  - Exact characterization and COMP bound: `itemMaxOutcome_lt_of_isIntruding_of_tested` and
    `itemMaxOutcome_lt_of_isIntruding_of_ne_bot` (`Model.lean`) establish strict inequality whenever
    item `i` is tested or `u i ≠ ⊥`; `compEstimate_errorProb_item_eq_zero_of_eq_bot` and
    `compEstimate_errorProb_item_le` (`COMPAnalysis.lean`) prove that `\eqref{eq:COMPind}` and
    Lemma 5.3 (`comp_decoderErrorProb_le_compBound`) hold unconditionally.

---

### 2. Tropical SCOMP Test Retrieval and Set-vs-Vector Recovery (Section 3.5)

- **Source location**: `revised.tex`, lines 447 and 461–463
  (`arXiv:2309.07264v2`, Section 3.5 `\label{sec:tropSCOMP}`).
- **Source statements**:
  1. Line 447 of the Tropical SCOMP pseudocode states: *"Retrieve all the tests with outcome $r$;
     Find the $\mathrm{PD}(r)$ item $i$ that occurs the most times in those tests ... Set
     $\widehat{U}_i = r$ and update the list of unexplained tests."*
  2. Lines 461–463 state that recovering the defectivity vector $\mathbf{U}$ and recovering the
     defective support $\mathcal{K}$ are equivalent for Tropical SCOMP ($\widehat{\mathbf{U}} =
     \mathbf{U} \iff \widehat{\mathcal{K}} = \mathcal{K}$).
- **Observation**:
  1. As indicated in the surrounding prose on line 436 (*"possible defective items which appear in
     many unexplained tests"*), the greedy score must count occurrences in *unexplained* tests of
     outcome $r$. Counting occurrences across *all* tests of outcome $r$ (including already
     explained tests) can repeatedly re-select an item $i$ that already has $\widehat{U}_i = r$,
     leaving the set of unexplained tests unchanged and preventing termination.
  2. For $d = 1$ (classical binary group testing), $\widehat{\mathbf{U}} = \mathbf{U} \iff
     \widehat{\mathcal{K}} = \mathcal{K}$ holds because there is only one defective level. For
     $d \ge 2$, however, Tropical SCOMP can promote a true defective item $i \in \mathcal{K}$ with
     true level $U_i = 2$ and $\mu_i = 1$ to estimated level $\widehat{U}_i = 1 < U_i$ while still
     recovering the exact support $\widehat{\mathcal{K}} = \mathcal{K}$.
- **Counterexamples & formalization**:
  - Pseudocode step counterexample: `exists_scompLiteralAllStep_fixed_unexplained`
    (`Algorithms.lean`) gives a `3 × 4` instance at `d = 1` where `scompLiteralAllStep` fixes the
    DD estimate under every tie-breaking priority while an unexplained test remains. The formalized
    algorithm `scompEstimateWith` / `scompEstimate` counts unexplained tests of outcome `r` and
    terminates with a satisfying estimate (`scompEstimateWith_isSatisfying`).
  - Support-equivalence counterexample & repair: `exists_scompEstimate_defectiveSet_eq_and_ne`
    (`Algorithms.lean`) gives a `10 × 7` instance at `d = 2` (`u = ![0, 0, 1, ⊤, ⊤, ⊤, ⊤]`) where,
    for every tie-breaking priority `prio`, `scompEstimateWith` outputs `![0, 0, 0, ⊤, ⊤, ⊤, ⊤]`,
    so `defectiveSet` is recovered exactly while `scompEstimateWith prio x y ≠ u`. The exact `d = 1`
    equivalence (`scompEstimateWith_eq_iff_defectiveSet_eq`) and the general `d ≥ 1`
    characterization adding absence of within-$\mathcal{K}$ level promotions
    (`scompEstimateWith_eq_iff_defectiveSet_eq_and_no_defective_falsePos`) are both proved.

---

### 3. Negative Dependence Between $M_{r,s}$ and $G_r$ in Lemma 6.7

- **Source location**: `revised.tex`, lines 729–733 and 797–820
  (`arXiv:2309.07264v2`, Lemma 6.7 `\label{lem:PerrDDubfull}`).
- **Source statement**: Lemma 6.7 states that for any $g_r^*$,
  $\mathbb{P}(L_{r,s} = 0 \mid G_r \le g_r^*) \le \exp\bigl(-q_{r,1}(1 - p g_r^*) T\bigr)$, writing
  at line 811:
  $\mathbb{P}(L_{r,s} = 0 \mid G_r = g_r) = \sum_{m=0}^T \mathbb{P}(M_{r,s} = m)\,
  \mathbb{P}(L_{r,s} = 0 \mid G_r = g_r, M_{r,s} = m)$.
- **Observation**: Line 811 uses the marginal probability $\mathbb{P}(M_{r,s} = m)$ in place of the
  conditional probability $\mathbb{P}(M_{r,s} = m \mid G_r = g_r)$. However, $M_{r,s}$ and $G_r$ are
  not independent: a small realization of $G_r$ favors tests with outcomes strictly above $r$ (such
  as negative tests $\infty$), which reduces the number of tests available to have outcome $r$ and
  thereby increases $\mathbb{P}(L_{r,s} = 0 \mid G_r \le g_r^*)$. In Equation `\eqref{eq:firstpart}`
  (lines 728–732), however, the proof of Theorem 6.1 only needs the *unconditional joint* probability
  $\mathbb{P}(L_{r,s} = 0 \wedge G_r \le g_r^*)$, because
  $\mathbb{P}\bigl(\bigcup_s \{L_{r,s} = 0\}\bigr) \le \sum_s \mathbb{P}(L_{r,s} = 0 \wedge G_r \le
  g_r^*) + \mathbb{P}(G_r > g_r^*)$. On the joint event, replacing $G_r \le g_r^*$ inside the
  conditional Binomial law $(1 - (1 - p)^{G_r})^{M_{r,s}} \le (1 - (1 - p)^{g_r^*})^{M_{r,s}}$
  before averaging over $M_{r,s} \sim \mathrm{Bin}(T, q_{r,1})$ avoids conditioning on $G_r$ and
  yields the exact right-hand side $\exp\bigl(-q_{r,1}(1 - p g_r^*) T\bigr)$.
- **Counterexample & formalization**:
  - Counterexample: `exists_not_cond_ddWitnessCount_eq_zero_le_exp` (`DDAchievability.lean`) shows
    that at $d = 1, T = 1, N = 2, \mathbf{K} = (1), \mathbf{u}_0 = (1, \infty), p = 1/2, g_0^* = 0$,
    the event $\{G_0 \le 0\}$ has probability $1/2 > 0$, yet forcing $G_0 = 0$ forces the single
    test to be negative ($M_{1,1} = 0$), giving
    $\mathbb{P}(L_{1,1} = 0 \mid G_0 \le 0) = 1 > \mathrm{e}^{-1/2}$.
  - Amended lemma & main theorem: `bernoulliDesignMeasure_real_ddWitnessCount_eq_zero_and_intruding_le`
    (`DDAchievability.lean`) proves
    $\mathbb{P}(L_{r,s} = 0 \wedge G_r \le g_r^*) \le \exp\bigl(-q_{r,1}(1 - p g_r^*) T\bigr)$ for
    all parameters, from which Theorem 6.1 (`dd_decoderErrorProb_le_of_thresholds`,
    `tendsto_dd_decoderErrorProb`, `dd_decoderErrorProb_section2_scaling`) follows without any extra
    hypotheses.

---

### 4. Binomial Upper-Tail Rate in Appendix B.2, Lemma B.5

- **Source location**: `revised.tex`, lines 1090 and 1431–1449
  (`arXiv:2309.07264v2`, proof of Theorem 7.4 and Appendix B.2, Lemma B.5 `\label{lem:gbd}`).
- **Source statement**: With $m_\ell^* = T \psi_\ell (1 + \delta)$, Lemma B.5 states
  $\mathbb{P}(G_\ell = 0) \le \bigl(1 - (1 - p)^{m_\ell^*}\bigr)^{N - K} +
  \exp\bigl(-\delta^2 T \psi_\ell / 2\bigr)$ by applying a multiplicative Chernoff bound to the
  upper tail $\mathbb{P}(\overline{M}_\ell > (1 + \delta) T \psi_\ell)$ of
  $\overline{M}_\ell \sim \mathrm{Bin}(T, \psi_\ell)$.
- **Observation**: For $\mathrm{Bin}(T, \psi_\ell)$, the Gaussian exponent $-\delta^2 \mu / 2$
  bounds the *lower* tail $\mathbb{P}(\overline{M}_\ell \le (1 - \delta) \mu)$, whereas the
  multiplicative *upper* tail $\mathbb{P}(\overline{M}_\ell \ge (1 + \delta) \mu)$ is governed by
  the Bennett rate $((1 + \delta) \ln(1 + \delta) - \delta) \mu \ge \frac{\delta^2}{2 + 2\delta/3}
  \mu$ (which is at least $\delta^2 \mu / 3$ for $\delta \in [0, 1]$, and strictly smaller than
  $\delta^2 \mu / 2$ for every $\delta > 0$). In Theorem 7.4, only a fixed
  $\delta \in (0, 1)$ is needed, so the Bernstein/Bennett exponent still tends to $-\infty$ as
  $T \psi_{r^*} \to \infty$ and leaves the main converse conclusion intact.
- **Counterexample & formalization**:
  - Counterexample: `exists_not_intruding_eq_zero_le_chernoff_half` (`OptimalConverse.lean`)
    evaluates $d = 1, T = 2, N = 2001, \mathbf{K} = (1), p = 99/100, \delta = 49$ (where
    $\psi_1 = 1/100$ and $m_1^* = 1$), showing that $\mathbb{P}(G_1 = 0) \ge 8 \times 10^{-5}$
    strictly exceeds $\bigl(1 - (1 - p)^{m_1^*}\bigr)^{N - K} + \exp(-\delta^2 T \psi_1 / 2) <
    2 \times 10^{-5}$.
  - Amended bounds: `bernoulliDesignMeasure_real_intruding_eq_zero_le_bennett`,
    `bernoulliDesignMeasure_real_intruding_eq_zero_le_chernoff` (rate $\delta^2 / (2 + 2\delta/3)$
    for all $\delta \ge 0$), and `bernoulliDesignMeasure_real_intruding_eq_zero_le_chernoff_div_three`
    (rate $\delta^2 / 3$ for $0 \le \delta \le 1$) are proved in `OptimalConverse.lean`.

---

### 5. Formalization Notes and Proof-Step Adjustments

These asymptotic-regime conventions and localized proof-step details are made explicit in the Lean
formalization (`arXiv:2309.07264v2`):

- **Asymptotic rate interpretation in Theorem 5.1 (`\label{thm:COMPtests}`, `COMPAnalysis.lean`)**:
  Lines 588–592 and 631–635 write $N \exp\bigl(-(1 + \delta)\mathrm{e}^\nu (1 - \nu / K)^K \ln
  N\bigr) \simeq N^{-\delta}$ as $K \to \infty$. Because $\mathrm{e}^\nu (1 - \nu / K)^K = 1 -
  O(\nu^2 / K)$, under $K \to \infty$ and $N \to \infty$ alone the error probability is bounded
  above by $N^{-(\delta - \varepsilon)}$ for every $\varepsilon > 0$ and vanishes
  (`comp_decoderErrorProb_eventually_le_rpow_sub`, `tendsto_comp_decoderErrorProb`); under
  $(\ln N) / K \to 0$ — which holds automatically in Section 2's power-law regime $K \simeq
  N^\alpha$ ($\alpha \in (0, 1)$, line 171) — the sharp $(1 + o(1)) N^{-\delta}$ ratio bound holds
  (`comp_decoderErrorProb_eventually_le_one_add_mul_rpow_neg`,
  `limsup_comp_decoderErrorProb_div_rpow_neg_le_one`, `comp_decoderErrorProb_section2_scaling`).
- **Standing sublinear/non-defective regime in Theorems 6.1 & 7.4 (`DDAchievability.lean`,
  `OptimalConverse.lean`)**: Section 2 (line 171) specifies the sparse group-testing regime
  $K \simeq N^\alpha$ ($\alpha \in (0, 1)$). Theorem 6.1 formalizes this as $N / K \to \infty$
  (`tendsto_dd_decoderErrorProb`) alongside the Section 2 power-law specialization
  (`dd_decoderErrorProb_section2_scaling`). Similarly, Theorem 7.4 (`\label{thm:genconv}`, lines
  1074–1101) swaps an undetected level-$r^*$ defective item with an intruding non-defective item in
  $H_{r^*}$ (*"in the regime of interest for $K$ sufficiently large"*, line 1082), formalized under
  the non-defective margin $(1 + c) K \le N$ ($c > 0$) in `eventually_eta_le_optDecoderErrorProb`
  and `eventually_le_optDecoderErrorProb`, under $K / N \to 0$ in
  `eventually_le_optDecoderErrorProb_of_div_tendsto_zero`, and under $K / N^\alpha \to c > 0$
  ($\alpha \in (0, 1)$) in `genconv_section2_scaling` (with the $N = K, d = 1$ singleton-prior
  boundary recorded in `optDecoderErrorProb_eq_zero_of_all_defective`). Note also that while the
  informal overview in Section 1.3 (lines 156–158) mentions error tending to $1$, Theorem 7.4 itself
  states and proves that the optimal error is bounded away from zero ($\liminf \ge 1/2$, hence
  eventually $\ge 1/4$).
- **Appendix A, line 1304 (`CountingBound.lean`)**: Line 1304 writes the pointwise inequality
  $\mathbb{P}(\mathrm{suc} \mid \mathcal{U} = \mathbf{u}) \le 1 / |\mathcal{A}_{\mathbf{y}}|$ inside
  the sum over $\mathbf{u} \in \Sigma_{N, \mathbf{K}}$; for a deterministic decoder that outputs a
  specific $\mathbf{u}_0 \in \mathcal{A}_{\mathbf{y}}$, the conditional success probability at
  $\mathbf{u}_0$ is $1$, while the fiber sum satisfies
  $\sum_{\mathbf{u} \in \mathcal{A}_{\mathbf{y}}} \mathbb{P}(\mathrm{suc} \mid \mathcal{U} =
  \mathbf{u}) \le 1$ (`countingBound_fiber_sum_le`), yielding the same counting bound
  (`countingBound_jointTestMeasure_le`, `countingBound_prod_measure_randomized_le`) for both
  deterministic and randomized decoders.
- **Section 6.1, lines 717–720 (`WitnessCounts.lean`)**: Definition 6.3 (`IsDDWitnessTest`) excludes
  defectives of level $t \le r$ and non-defectives in $\mathrm{PD}(r)$, without excluding defectives
  of weaker level $t > r$. Thus $L_{r,s} \ge 1$ for a single item $(r, s)$ in isolation does not by
  itself imply $\widehat{U}_{i(r,s)}^{\mathrm{DD}} = r$ if a weaker defective $j$ ($U_j > r$) had
  $\mu_j = r$, whereas the global condition $\forall (r, s),\; L_{r,s} \ge 1$ inductively forces
  every weaker defective to have $\mu_j = U_j > r$ and is therefore equivalent to full DD recovery
  (`ddEstimate_eq_iff_forall_one_le_ddWitnessCount`).
- **Section 7.1, lines 1031, 1042, 1046, and 1051 (`DDConverse.lean`)**: Line 1031 writes $P$ for
  $K$; line 1042 states $\log(1 - q) \ge -q / (1 + q)$ while applying the valid bound $\log(1 - q)
  \ge -q / (1 - q)$ for $q \in [0, 1)$ in `\eqref{eq:Krbd}`; line 1046 writes $K$ for $K_{r^*}$ in
  the denominator; and line 1051 specializes $q_{r^*,1} = p \psi_{r^*} / (1 - p)$ to
  $\psi_{r^*} / (K - 1)$ ($\nu = 1$), whereas the proof in `tendsto_dd_decoderErrorProb_one` retains
  arbitrary $\nu > 0$.
- **Appendix B.1, lines 1331–1356 (`MultinomialOccupancy.lean`, `DDConverse.lean`)**: Lemmas B.1–B.2
  and Lemma 7.3 use the simplex condition $0 \le q$ and $K q \le 1$ (which holds automatically at
  $q = q_{r^*,1}$ via `soleDefectiveProb_mul_le_one`, since $K_r q_{r,1} \le q_r \le 1$); outside
  $K q \le 1$, the alternating polynomial $\phi_K(q, T)$ can exceed $1$ and violate monotonicity
  (`exists_not_multinomialAllOccupiedProb_succ_le`, `exists_not_multinomialAllOccupiedProb_le_exp`).
- **Appendix B.2, lines 1422 and 1441 (`OptimalConverse.lean`)**: Line 1422 writes $M_\ell = \ell$
  for $M_\ell = m_\ell$, and line 1441 writes $\mathbb{P}(\overline{M}_\ell = m_\ell^*)$ for
  $\mathbb{P}(\overline{M}_\ell \le m_\ell^*)$ before bounding both factors by $1$ on line 1443.

## Source & Attribution

- **Title**: *Small Error Algorithms for Tropical Group Testing*
- **Author(s)**: Vivekanand Paligadu, Oliver Johnson, Matthew Aldridge
- **Copyright**: Copyright © 2024 Vivekanand Paligadu, Oliver Johnson, Matthew Aldridge (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07264 (`arXiv:2309.07264v2` / `arXiv:2309.07264v2`, formalized from `revised.tex`); DOI: https://doi.org/10.1109/tit.2024.3445271; *IEEE Transactions on Information Theory*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Coverage of `revised.tex` (`arXiv:2309.07264v2`)**:
  - **Section 2 (Notation and tropical model)**: Tropical defectivity levels
    `DefectivityLevel d := WithTop (Fin d)` (representing $\{1, \dots, d, \infty\}$ with $0 < \dots
    < d - 1 < \top$), binary test designs `TestMatrix T N`, tropical min-outcomes `testOutcome`
    (Definition 2.1), per-item upper bounds `itemMaxOutcome` (Definition 2.2) and deduction
    $U_i \ge \mu_i$ (Lemma 2.3), possibly-defective and intruding item predicates and non-defective
    counters $H_r, H_0, G_r$ (Definition 2.4), combinatorial prior support $\Sigma_{N, \mathbf{K}}$
    counted by `Nat.deficientMultinomial N K`, uniform combinatorial prior
    `combinatorialPriorMeasure`, i.i.d. Bernoulli test designs `bernoulliDesignMeasure`, and joint
    product measure `jointTestMeasure`.
  - **Section 3 (Description of tropical algorithms & counting bound) & Appendix A**:
    Decoding framework and error definitions (Definition 3.1), information-theoretic counting bound
    $P(\mathrm{suc}) \le (d + 1)^T / \binom{N}{\mathbf{K}}$ for both deterministic and randomized
    decoders (Theorem 3.2 & Appendix A) together with the Shannon-entropy multinomial expansion
    `\eqref{eq:tropmag}`, explained tests and satisfying vectors (Definition 3.3), deterministic
    properties of Tropical COMP (Lemma 3.4, Lemma 3.5, Example 3.6), Tropical DD (Lemma 3.7,
    set-vs-vector equivalence), and Tropical SCOMP (well-founded greedy loop, satisfying output,
    Remark 3.8 domination of DD, comparison-table witnesses, and worked Ct-level Example 3.9).
  - **Section 5 (Analysis of Tropical COMP)**: Finite-sample union bound (Lemma 5.3), non-asymptotic
    and asymptotic achievability bounds for $T \ge (1 + \delta)\frac{\mathrm{e}^\nu}{\nu} K \ln N$
    (Theorem 5.1), optimality of $\nu = 1$ (Remark 5.2), $(1 - K/N)$ dominance of the $r = \infty$
    non-defective error term and doubly-exponential decay in the uniform case (Section 5.2), and
    monotonicity of the COMP bound under the sorted lower-count partial order $\mathbf{K}^{(1)}
    \preceq \mathbf{K}^{(2)}$ (Lemma 5.4) with extremal $(K)$ and $(1, \dots, 1)$ configurations
    (Section 5.3).
  - **Section 6 (Analysis of Tropical DD: achievability)**: DD witness counts $L_{r,s}$ and global
    recovery equivalence (Definition 6.3, Section 6.1), test-outcome count vector $\mathbf{M}$ and
    exact multinomial and Binomial marginal distributions (Definition 6.4, Lemma 6.5, Lemma 6.8),
    conditional Binomial distributions of $L_{r,s}$ and $G_r$ (Lemma 6.6, Lemma 6.8), unconditional
    joint repair of Lemma 6.7, expectation and Markov tail bounds for $G_r$ (Lemmas 6.9–6.10),
    Tropical DD achievability above $(1 + \delta) \max\{T_\infty(\nu), T_d(\nu), \dots, T_1(\nu)\}$
    (Theorem 6.1), and uniform-level threshold collapse with optimal $\nu = K / (K + 1)$ yielding
    the asymptotic $\mathrm{e} K \ln(K / d)$ bound (Remark 6.2).
  - **Section 7 & Appendix B (Converse results)**: Inclusion--exclusion occupancy representation
    $P(\mathrm{err}) \ge 1 - \phi_{K_{r^*}}(q_{r^*,1}, T)$ (Lemma 7.2, `\eqref{eq:fullbdphi}`),
    monotonicity and sharp exponential upper bounds for the multinomial all-occupied probability
    $\phi_K(q, T)$ (Lemma 7.3, Appendix B.1 Lemmas B.1–B.2), Tropical DD converse
    $P(\mathrm{err}) \to 1$ below $(1 - \delta) T_{\mathrm{fin}}(\nu)$ (Theorem 7.1), conditional
    law of $H_\ell$ (Appendix B.2 Lemma B.3), conditional expectation and generating-function bounds
    (Lemmas B.4–B.6), and the algorithm-independent converse bounding
    $\inf_{\widehat{\mathbf{U}}} P(\mathrm{err})$ away from zero below
    $(1 - \delta) T_{\mathrm{fin}}(\nu)$ (Theorem 7.4).
  - **Empirical simulation plots (Section 4)**: Section 4 consists purely of Monte Carlo simulation
    figures (`Figures 2–6`) illustrating the theoretical bounds proved in Sections 3 and 5–7 and
    contains no formalizable mathematical statements.
- **Statement discrepancies and formalization notes**: Four localized statement discrepancies in
  `revised.tex` (untested level-$1$ items in Definition 2.4(2), SCOMP test-retrieval and $d \ge 2$
  support equivalence in Section 3.5, negative dependence between $M_{r,s}$ and $G_r$ in Lemma 6.7,
  and the Binomial upper-tail rate in Appendix B.2 Lemma B.5) are documented with compiling
  counterexamples and repairs alongside asymptotic-regime and proof-step formalization notes in
  `## Formalization Notes`.

## Module Guide

All paper declarations reside in `namespace Papers.arxiv_2309_07264` and are re-exported by
`Papers/arxiv_2309_07264/`:

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2309_07264/Model.lean` | Section 2 carriers (`TestMatrix`, `DefectivityLevel`), `testOutcome`, `itemMaxOutcome`, `IsPossiblyDefectiveAt`, `IsIntruding`, $H_r, H_0, G_r$, $\Sigma_{N, \mathbf{K}}$, `combinatorialPriorMeasure`, `bernoulliDesignMeasure`, `jointTestMeasure`, permutation invariance |
| `Papers/arxiv_2309_07264/CountingBound.lean` | Section 3.2 & Appendix A `classicalMagicNumber`, `tropicalMagicNumber`, `\eqref{eq:tropmag}` Shannon-entropy asymptotics, deterministic and randomized counting bounds (Theorem 3.2) |
| `Papers/arxiv_2309_07264/Algorithms.lean` | Sections 3.1 & 3.3–3.6 `Decoder`, `decoderErrorProb`, `IsSatisfying`, `compEstimate`, `ddEstimate`, `scompEstimateWith` / `scompEstimate`, structural lemmas, worked Example 3.9 (`example_algorithms_witness`) |
| `Papers/arxiv_2309_07264/COMPAnalysis.lean` | Section 5 `compBound`, Lemma 5.3 (`comp_decoderErrorProb_le_compBound`), Theorem 5.1 (`comp_decoderErrorProb_eventually_le_rpow_sub`, `tendsto_comp_decoderErrorProb`, `comp_decoderErrorProb_section2_scaling`), optimal $\nu = 1$ (Remark 5.2), Section 5.2–5.3 dominance and `DefectivitySeqLe` (Lemma 5.4) |
| `Papers/arxiv_2309_07264/WitnessCounts.lean` | Section 6.1 `IsDDWitnessTest`, `ddWitnessCount` ($L_{r,s}$, Definition 6.3), exact DD recovery equivalence, union bound `\eqref{eq:DDPerrbd2}`, same-level identical distribution |
| `Papers/arxiv_2309_07264/TestCounts.lean` | Sections 6.2 & 7.1 test-outcome counts $\mathbf{M}$ (Definition 6.4), simplex `mVectorSimplex`, multinomial law (`hasLaw_mVectorCounts`, Lemma 6.5), Binomial marginals, and Lemma 7.2 `\eqref{eq:fullbdphi}` (`le_decoderErrorProb_ddEstimate`) |
| `Papers/arxiv_2309_07264/Distributions.lean` | Section 6.3 & Appendix B.2 conditional Binomial laws for $G_r$ (`hasLaw_intrudingNondefCount_cond_mVectorCounts`, Lemma 6.8), $L_{r,s}$ (`hasLaw_ddWitnessCount_cond_soleDefective_and_intruding`, Lemma 6.6), and $H_\ell$ (`hasLaw_testedNondefCount_cond_levelTest_and_intruding`, Lemma B.3) |
| `Papers/arxiv_2309_07264/Thresholds.lean` | Sections 6.4 & 7 `ddPsi`, `ddTInf`, `ddTLevel`, `ddTFin`, `ddTAchieve`, and maximizing-level $r^*$ growth (`tendsto_dd_max_level_atTop`, `tendsto_dd_max_level_mul_log_div_atTop`) |
| `Papers/arxiv_2309_07264/DDAchievability.lean` | Section 6 joint repair for Lemma 6.7 (`bernoulliDesignMeasure_real_ddWitnessCount_eq_zero_and_intruding_le`), Lemmas 6.9–6.10 (`integral_intrudingNondefCount_le`, `bernoulliDesignMeasure_real_intruding_gt_le`), Theorem 6.1 (`tendsto_dd_decoderErrorProb`), and Remark 6.2 (`tendsto_uniform_ddTLevel_top_div`) |
| `Papers/arxiv_2309_07264/DDConverse.lean` | Section 7.1 & Appendix B.1 paper-level occupancy bridges (`multinomialAllOccupiedProb_soleDefectiveProb_*`, Lemma 7.3 & Lemmas B.1–B.2) and Theorem 7.1 (`tendsto_dd_decoderErrorProb_one`) |
| `Papers/arxiv_2309_07264/OptimalConverse.lean` | Section 7.2 & Appendix B.2 `optDecoderErrorProb`, test-padding monotonicity, item-swap `1/2` lower bound, Lemmas B.4–B.6 (`bernoulliDesignMeasure_real_testedNondef_eq_zero_le`, Bennett/Bernstein bounds for $G_\ell = 0$, `integral_one_sub_pow_levelTestCount_le`), and Theorem 7.4 (`eventually_le_optDecoderErrorProb`, `genconv_section2_scaling`) |

Reusable paper-independent multinomial occupancy results ($\phi_K(q, T)$, simplex measure bridge to
`TauCeti.Probability.multinomialMeasure`, differential/step identities, monotonicity, and
integral-free exponential upper bounds) live in
`PaperLib/Probability/Distributions/MultinomialOccupancy.lean`.

## Verification

```bash
lake build PaperLib.Probability.Distributions.MultinomialOccupancy
lake exe runLinter --no-build PaperLib.Probability.Distributions.MultinomialOccupancy
lake exe module-system 'Papers.arxiv_2309_07264' PaperLib.Probability.Distributions.MultinomialOccupancy
lake exe axioms --module 'Papers.arxiv_2309_07264'
lake exe axioms --module PaperLib.Probability.Distributions.MultinomialOccupancy
```

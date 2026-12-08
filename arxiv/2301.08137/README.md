# Correct Approximation of Stationary Distributions (`arXiv:2301.08137v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Tobias Meggendorfer, *Correct Approximation of Stationary
Distributions* (`arXiv:2301.08137v1`), proving every compiled definition, fixpoint equation,
decomposition identity, algorithm soundness/termination theorem, remark, worked example, source
formalization notes counterexample, and concrete non-vacuity producer witness under standard Lean axioms.

## Module Architecture & Paper Correspondence

All declarations reside in `namespace Papers.arxiv_2301_08137` and are re-exported by the root
umbrella module `Papers/arxiv_2301_08137/`.

| Paper Section / Result | Submodule (`Papers/arxiv_2301_08137/`) | Key Public Declarations (`Papers.arxiv_2301_08137.*`) |
|:--- |:--- |:--- |
| **Sec. 2 & App. A.2** — Transitions, reachability Eq. (1), lower/upper VI (`eq:value_iteration`) | `Reachability.lean` | `transProb`, `transMatrix`, `stepProb`, `reachProb`, `cannotReachSet`, `reachBellmanOp`, `reachProb_is_unique_fixpoint`, `reachValueIter`, `tendsto_reachValueIter`, `reachUpperValueIter`, `tendsto_reachUpperValueIter` |
| **Sec. 2 & App. A.1** — SCCs/BSCCs, Lemma 1 (`stm:mc_bscc_properties`), Def. 1 (`def:stationary`), Eq. (2) (`eq:steady_state_decomposition`), lazy transformation | `StationaryDecomposition.lean` | `IsSCC`, `IsBSCC`, `bsccs`, `mc_bscc_eventually_forever`, `mc_bscc_reach_singleton_eq_one`, `mc_bscc_infinite_visits`, `sum_bsccs_reachProb_eq_one`, `stationaryDist`, `bsccStationary`, `stationaryDist_eq_sum_bsccs`, `isAperiodic_lazyKernel`, `stationaryDist_lazyKernel`, `tendsto_stepProb_lazyKernel_bscc` |
| **Sec. 2, Sec. 3.1 & App. A.3** — Mean payoff, Eq. (3) (`eq:mean_payoff_through_steady_state`), Puterman span bounds, Algorithm 1 (`alg:approx_bscc`), Theorem 1, Remark 1 (`rem:space`) | `MeanPayoff.lean` | `meanPayoffPath`, `meanPayoff`, `meanPayoff_eq_sum_stationaryDist`, `meanPayoffVI`, `minDelta`, `maxDelta`, `minDelta_le_meanPayoff`, `meanPayoff_le_maxDelta`, `tendsto_maxDelta_sub_minDelta_zero_bscc`, `approxBscc`, `approxBscc_correct`, `approxBscc_eps_termination_and_precision`, `approxBsccMemorySaving_correct`, `twoStateBSCC_approxBscc_witness` |
| **Sec. 3.2** — Combined stationary bounds, Algorithm 2 (`alg:approx_reach`), Theorem 2, fair-sampling convergence | `ReachSampling.lean` | `stationaryDist_bounds_of_bscc_and_reach`, `approxReachStep`, `approxReachRun`, `approxReach_correct`, `approxReach_correct_single_bscc`, `tendsto_approxReachRun`, `tendsto_approxReachRun_threeStateKernel_concrete` |
| **Sec. 2, Sec. 5 & App. A.1** — Worked examples: Figure 1 (`fig:steady_state_example`), Figure 2 (`fig:power_method_error`), Figure 3 (`fig:periodic`) | `Examples.lean` | `fig1Kernel`, `bsccs_fig1Kernel`, `stationaryDist_fig1Kernel_s1`, `fig2Kernel`, `stationaryDist_fig2Kernel`, `prism_power_method_residual_and_error`, `fig2_stationary_errata3`, `fig2_claimed_quasi_not_fixed`, `not_exists_tendsto_stepProb_cycleKernel_two`, `tendsto_stepProb_lazyKernel_cycleKernel_two` |
| **Sec. 4.1 & App. B.1–B.2** — Algorithm 3 (`alg:framework`), classical instantiation, Theorem 3 (`stm:framework_correct`), Remark, Theorem 4 (`stm:framework_termination`) | `Framework.lean` | `FrameworkState`, `FrameworkCallbacks`, `frameworkRun`, `frameworkLoopGap`, `frameworkOutput`, `frameworkOutputLiteral`, `frameworkOutputNoUpperReach`, `framework_correct`, `frameworkLiteral_correct_of_all_bsccs`, `frameworkNoUpperReach_correct`, `frameworkOutputLiteral_not_sound`, `classicalCallbacks_terminates_in_one_step`, `framework_termination`, `framework_termination_ae` |
| **Sec. 4.2 & App. B.3 Preliminaries** — Closed-set BSCC existence, $\delta$-core reachability lower bounds, concrete intra-BSCC error halving | `CoreHalving.lean` | `exists_bscc_subset_of_isClosedSet`, `IsEpsCore`, `bsccsInCore`, `coreAbsorbKernel`, `sum_coreAbsorb_reachProb_add_compl_eq_one`, `sum_bsccs_subset_core_reachProb`, `approxBsccHalve`, `approxBsccHalve_sound_and_halves` |
| **Sec. 4.2 & App. B.3** — Sampling-based instantiation of Algorithm 3, Theorem 5 (`stm:sampling`) under printed & successor `(S.iii)` | `Sampling.lean` | `exploredUpTo`, `sampledSupport`, `samplingCallbacksGated`, `samplingGatedRefineReach_not_terminating`, `samplingCallbacks`, `samplingCallbacksApproxBscc`, `isSoundFrameworkCallbacks_sampling`, `sampling_correct_and_terminates_printed`, `sampling_correct_and_terminates_succ`, `sampling_correct_and_terminates_printed_ae`, `sampling_correct_and_terminates_succ_ae`, `sampling_partialCore_witness` |
| **App. C** — Naive sampling, BSCC guidance weights, $\mathsf{err}^{\Diamond ?}_n$ exploration bound, reverse-order backpropagation, Algorithm 4 | `GuidedSampling.lean` | `naiveSampling_terminates_and_correct`, `bsccTargetWeight`, `reachErr_add_bsccDistErr_eq_zero_iff`, `bsccTargetWeight_eq_zero_iff`, `unknownErrRun`, `reachProb_unexplored_le_unknownErrRun`, `isEpsCore_of_unknownErrRun_lt`, `reachesFinset_subset_of_unknownErrRun_eq_zero`, `unknownErrRun_eq_zero_not_univ_witness`, `reversePathBackprop_eq_iterated_frameworkSteps`, `alg4Run`, `alg4Run_sound_and_correct`, `alg4_concrete_witness` |

## Formalization Notes

Three statement discrepancies in the source paper are documented in full detail in
[Formalization Notes](#formalization-notes), each accompanied by both a formal counterexample to the literal text and
a complete proof of the amended statement:

1. **Algorithm 3 unexplored-state output (`4_sampling.tex:62`, `9_appendix.tex:136`):** Setting
   $u(s) \gets 0$ on $S \setminus B_n$ can violate $\pi^\infty_{\mathsf{M}, s_0}(s) \le u(s)$ when
   undiscovered BSCCs have small positive reachability probability
   (`Papers.arxiv_2301_08137.frameworkOutputLiteral_not_sound`); setting $u(s) \gets 1 - L$ on
   $S \setminus B_n$ repairs Theorem 3 (`Papers.arxiv_2301_08137.framework_correct`), while the
   literal rule holds whenever $\mathcal{B}_n = \mathrm{BSCC}(\mathsf{M})$
   (`Papers.arxiv_2301_08137.frameworkLiteral_correct_of_all_bsccs`).
2. **Sampling reachability refinement & Theorem 5 (`4_sampling.tex:133`, `4_sampling.tex:149`,
   `9_appendix.tex:228`):** Gating `RefineReach` strictly on paths terminating inside a BSCC fails
   to propagate reachability across paths stopped on transient state repetition
   (`Papers.arxiv_2301_08137.samplingGatedRefineReach_not_terminating`); backpropagating along
   $P_n$ across discovered BSCCs as in Algorithm 4 (`9_appendix.tex:361`) satisfies Theorem 5 under
   both printed and successor-indexed `(S.iii)`
   (`Papers.arxiv_2301_08137.sampling_correct_and_terminates_printed`,
   `Papers.arxiv_2301_08137.sampling_correct_and_terminates_succ`).
3. **Figure 2 coordinate ordering (`5_experiments.tex:79`, `5_experiments.tex:80`):** On the
   left-to-right states $(s_1, s_2, s_3, s_4)$ of Figure 2, the exact limit as $e \to 0^+$ is
   $(\frac{4}{9}, \frac{2}{9}, \frac{1}{9}, \frac{2}{9})$ and the small-residual quasi-stationary
   vector is $(\frac{1}{3}, \frac{1}{6}, \frac{1}{6}, \frac{1}{3})$
   (`Papers.arxiv_2301_08137.stationaryDist_fig2Kernel`,
   `Papers.arxiv_2301_08137.fig2_stationary_errata3`,
   `Papers.arxiv_2301_08137.prism_power_method_residual_and_error`).

This document records statement discrepancies and typographical notes identified while formalizing
Tobias Meggendorfer, *Correct Approximation of Stationary Distributions* (`arXiv:2301.08137v1`),
together with both the formal counterexamples to the literal formulations and the amended theorems
proved in `Papers/arxiv_2301_08137/`.

---

### 1. Algorithm 3 Unexplored-State Upper Bound (`4_sampling.tex:62`, `9_appendix.tex:136`)

- **Source text (`4_sampling.tex:62` and `9_appendix.tex:136`):** Line 21 of Algorithm 3 sets
  $l(s) \gets 0$ and $u(s) \gets 0$ for every state $s \in S \setminus B_n$ outside the union
  $B_n = \bigcup_{R \in \mathcal{B}_n} R$ of currently discovered BSCCs. In the proof of Theorem 3
  (`9_appendix.tex:136`), for a state $s$ belonging to an undiscovered BSCC
  $R \in \mathrm{BSCC}(\mathsf{M}) \setminus \mathcal{B}_n$, the proof shows
  $\pi^\infty_{\mathsf{M}, s_0}(s) \le 1 - L \le \varepsilon$, which guarantees the width bound
  $|u(s) - \pi^\infty(s)| \le \varepsilon$ when $u(s) = 0$, but violates the upper-enclosure
  invariant $\pi^\infty_{\mathsf{M}, s_0}(s) \le u(s)$ whenever $\Pr_{\mathsf{M}, s_0}[\Diamond R] > 0$.
- **Formal counterexample:** `Papers.arxiv_2301_08137.frameworkOutputLiteral_not_sound` (on the
  parameterized 3-state Markov chain `Papers.arxiv_2301_08137.errata1Kernel` in
  `Papers/arxiv_2301_08137/Framework.lean`) proves that for every $\varepsilon > 0$, there exist
  valid callbacks satisfying `Papers.arxiv_2301_08137.IsSoundFrameworkCallbacks` such that the
  termination gap at step $1$ is strictly below $\varepsilon$, yet
  `Papers.arxiv_2301_08137.frameworkOutputLiteral` fails to upper-bound `stationaryDist`.
- **Amended formulation and full-BSCC specialization:**
  - Setting $u(s) \gets 1 - L$ (with $L = \sum_{R \in \mathcal{B}_n} l^{\Diamond R}_n(s_0)$) for
    $s \in S \setminus B_n$ (`Papers.arxiv_2301_08137.frameworkOutput`) restores both
    $0 \le l(s) \le \pi^\infty_{\mathsf{M}, s_0}(s) \le u(s) \le 1$ and $u(s) - l(s) \le \varepsilon$
    for all $s \in S$, proved in `Papers.arxiv_2301_08137.framework_correct` (and without
    explicit upper reachability bounds in `Papers.arxiv_2301_08137.frameworkNoUpperReach_correct`).
  - Whenever all BSCCs have been discovered ($\mathcal{B}_n = \mathrm{BSCC}(\mathsf{M})$), the
    literal rule $u(s) \gets 0$ on $S \setminus B_n$ is also sound and $\varepsilon$-precise,
    proved in `Papers.arxiv_2301_08137.frameworkLiteral_correct_of_all_bsccs`.

---

### 2. Sampling Reachability Backpropagation & Theorem 5 (`4_sampling.tex:133`, `4_sampling.tex:149`, `9_appendix.tex:228`)

- **Source text:**
  1. In Section 4.2 (`4_sampling.tex:133`), `RefineReach` is described prose-wise as
     backpropagating reachability bounds only *"If we stopped sampling due to entering a BSCC"*,
     whereas the concrete implementation in Algorithm 4 (`9_appendix.tex:361`) unconditionally
     backpropagates reachability bounds along the sampled path $\rho$ after every sampling run
     (including runs stopped due to state repetition outside $B_n$).
  2. In Theorem 5 condition `(S.iii)` (`4_sampling.tex:149`), the step-error expression is written
     $E_n(s') \coloneqq \max_{R \in \mathcal{B}_n} u^{\Diamond R}_n(s') \cdot \mathsf{err}^R_n +
     \max_{R \in \mathcal{B}_n} \mathsf{err}^{\Diamond R}_n(s)$, evaluating the second term at the
     predecessor $s$ while indexing $E_n(s')$ by the successor $s'$ (compare `9_appendix.tex:223`
     and `9_appendix.tex:304`, which evaluate both terms at the successor $s'$).
  3. In Appendix B.3 (`9_appendix.tex:228`), the proof of Theorem 5 appeals to condition `(T.v)` of
     Theorem 4 ($\mathsf{err}^{\Diamond R}_n(s_0) \to 0$ for every repeatedly selected BSCC $R$),
     which need not hold when `(S.i)` provides a proper $(\varepsilon / 4)$-core $P \subsetneq S$
     whose complement is reachable with small positive probability $0 < \Pr[\Diamond P^c] < \varepsilon / 4$.
- **Formal counterexample to gated `RefineReach`:**
  `Papers.arxiv_2301_08137.samplingGatedRefineReach_not_terminating` (on the 3-state chain
  `Papers.arxiv_2301_08137.errata2Kernel` in `Papers/arxiv_2301_08137/Sampling.lean`) proves that
  when `SelectReachUpdates` is gated on entering a BSCC (`Papers.arxiv_2301_08137.samplingCallbacksGated`),
  there exists a sample sequence satisfying `IsSoundFrameworkCallbacks`, `(S.i)` ($P = S$), `(S.ii)`,
  and **both** versions of `(S.iii)`, yet `lReach {2} 0` remains $0$ forever and the loop gap stays
  $1 > 1/2$ for all $n \in \mathbb{N}$.
- **Amended formulation (matching Algorithm 4, `9_appendix.tex:361`):**
  Updating `RefineReach` on the sampled states $P_n$ across all discovered BSCCs
  (`Papers.arxiv_2301_08137.samplingCallbacksApproxBscc`) satisfies Theorem 5 in full generality
  for arbitrary $(\varepsilon / 4)$-cores $P \subseteq S$ — proved directly via restricted
  absorption (`Papers.arxiv_2301_08137.coreAbsorbKernel`) under **both** the printed `(S.iii)`
  condition (`Papers.arxiv_2301_08137.sampling_correct_and_terminates_printed` and
  `Papers.arxiv_2301_08137.sampling_correct_and_terminates_printed_ae`) and the successor-indexed
  `(S.iii)` condition (`Papers.arxiv_2301_08137.sampling_correct_and_terminates_succ` and
  `Papers.arxiv_2301_08137.sampling_correct_and_terminates_succ_ae`), with strict partial-core
  instantiation verified in `Papers.arxiv_2301_08137.sampling_partialCore_witness`.

---

### 3. Figure 2 Stationary & Quasi-Stationary Coordinates (`5_experiments.tex:79`, `5_experiments.tex:80`)

- **Source text (`5_experiments.tex:79` and `5_experiments.tex:80`):** On the 4-state Markov chain
  of Figure 2 (`5_experiments.tex:44`–`73`, states $(s_1, s_2, s_3, s_4)$ from left to right with
  transitions $s_1 \leftrightarrow s_2$ via $\frac{1}{2}$ vs. $1-e$, $s_2 \leftrightarrow s_3$ via
  $e$ vs. $2e$, and $s_3 \leftrightarrow s_4$ via $1-2e$ vs. $\frac{1}{2}$), the prose writes that
  PRISM prints $\approx (\frac{1}{6}, \frac{1}{6}, \frac{1}{3}, \frac{1}{3})$ whereas the true
  stationary distribution is $\approx (\frac{1}{9}, \frac{2}{9}, \frac{4}{9}, \frac{2}{9})$ (from
  left to right).
- **Exact coordinates and formal verification (`Papers/arxiv_2301_08137/Examples.lean`):**
  - `Papers.arxiv_2301_08137.stationaryDist_fig2Kernel` proves that for all $0 < e < \frac{1}{2}$,
    the exact stationary distribution on $(s_1, s_2, s_3, s_4)$ is
    $$\pi^\infty = \left(\frac{4(1-e)}{9-8e},\; \frac{2}{9-8e},\; \frac{1}{9-8e},\; \frac{2(1-2e)}{9-8e}\right) \to \left(\frac{4}{9},\; \frac{2}{9},\; \frac{1}{9},\; \frac{2}{9}\right) \quad (e \to 0^+),$$
    swapping the 1st and 3rd entries of $(\frac{1}{9}, \frac{2}{9}, \frac{4}{9}, \frac{2}{9})$.
  - `Papers.arxiv_2301_08137.fig2_stationary_errata3` and
    `Papers.arxiv_2301_08137.fig2_errata3_at_ten_neg_seven` prove that for all
    $0 < e \le 10^{-7}$, $|\pi^\infty(s_1) - \frac{1}{9}| > \frac{3}{10}$ and
    $|\pi^\infty(s_3) - \frac{4}{9}| > \frac{3}{10}$.
  - `Papers.arxiv_2301_08137.fig2_claimed_quasi_not_fixed` proves that the printed tuple
    $(\frac{1}{6}, \frac{1}{6}, \frac{1}{3}, \frac{1}{3})$ has one-step residual exceeding
    $\frac{1}{13}$ at $s_1$, whereas on the symmetrically ordered quasi-stationary vector
    $\nu = (\frac{1}{3}, \frac{1}{6}, \frac{1}{6}, \frac{1}{3})$
    (`Papers.arxiv_2301_08137.fig2QuasiDist`),
    `Papers.arxiv_2301_08137.prism_power_method_residual_and_error` confirms the paper's core
    phenomenon: the one-step power-iteration residual is at most $e/3 \le \frac{1}{3} \cdot 10^{-7}$
    at every coordinate while $\|\nu - \pi^\infty\|_\infty > \frac{1}{10}$.

---

### 4. Minor Typographical & Formalization Notes

1. **Algorithm 2 tightening superscripts (`3_mean_payoff.tex:157`, `3_mean_payoff.tex:158`) and
   Theorem 2 scope (`3_mean_payoff.tex:176`):** Lines 157–158 omit the $\Diamond$ superscript in
   $u^{R'}_n(s)$ / $l^{R'}_n(s)$ (meaning $u^{\Diamond R'}_n(s)$ / $l^{\Diamond R'}_n(s)$), and
   Theorem 2 writes $\mathrm{BSCC}(\mathsf{M}) = \{S\}$ (copied from Theorem 1, although Algorithm 2
   approximates multi-BSCC reachability). `Papers/arxiv_2301_08137/ReachSampling.lean` proves both
   general multi-BSCC correctness (`Papers.arxiv_2301_08137.approxReach_correct`) and the literal
   single-BSCC specialization (`Papers.arxiv_2301_08137.approxReach_correct_single_bscc`).
2. **Zero unknown-error reachability scope (`9_appendix.tex:300`):** The sentence
   *"$\mathsf{err}^{\Diamond ?}_n(s_0) = 0$ implies that all states (and BSCCs) have been discovered,
   i.e. $P = S$ and $\mathcal{B}_n = \mathrm{BSCC}(\mathsf{M})$"* holds for all states and BSCCs
   **reachable from $s_0$** (`Papers.arxiv_2301_08137.reachesFinset_subset_of_unknownErrRun_eq_zero`,
   which also proves $E = S$ under full reachability from $s_0$), whereas unreachable components need
   not be visited (`Papers.arxiv_2301_08137.unknownErrRun_eq_zero_not_univ_witness`).
3. **Algorithm 4 guidance weight (`9_appendix.tex:335`, `9_appendix.tex:341`):** Lines 335–336 define
   $f(s') = \delta(s, s') \cdot \mathsf{err}^{\Diamond ?}(s')$ (resp. $\delta(s, s') \cdot u^{\Diamond R}(s')$),
   and line 341 writes $\mathrm{SampleWeighted}(s' \mapsto \delta(s, s') \cdot f(s'))$, repeating the
   factor $\delta(s, s')$; `Papers.arxiv_2301_08137.alg4GuidanceWeight` formalizes the intended
   single-factor weight matching `9_appendix.tex:284` and `9_appendix.tex:298`.

## Empirical Evaluation (Not Re-Executed)

All mathematical models and theoretical claims in Section 5 — including the parameterized Figure 2
Markov chain (`fig:power_method_error`), its exact stationary distribution, and the analytical
bounds on PRISM's power-iteration residual vs. true stationary error — are formalized in
`Papers/arxiv_2301_08137/Examples.lean`. External Java/PRISM benchmark execution-time tables
(`tbl:results` in Section 5 and the benchmark runtime tables in Appendix D) report wall-clock
empirical measurements and are not re-executed.

## Source & Attribution

- **Source paper:** Tobias Meggendorfer, *"Correct Approximation of Stationary Distributions"*,
  arXiv:2301.08137v1 (v1, 2023), https://arxiv.org/abs/2301.08137.
- **Copyright:** Original paper copyright (c) 2023 Tobias Meggendorfer.
- **License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`,
  https://creativecommons.org/licenses/by/4.0/; full legal code at
  https://creativecommons.org/licenses/by/4.0/legalcode). The original work is provided without
  warranties of any kind.
- **Modifications:** Adapted into a machine-checked Lean 4 formalization in
  `Papers/arxiv_2301_08137/` and `Papers/arxiv_2301_08137/*.lean` (including repaired
  formulations and counterexample witnesses documented in `## Formalization Notes`);
  no endorsement by the original author is implied.

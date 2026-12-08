# Identifiability of Total Effects from Abstractions of Time Series Causal Graphs (`arXiv:2310.14691`)

> This formalization is of v8 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Charles K. Assaad, Emilie Devijver, Eric Gaussier, Gregor Gössler, and
Anouar Meynaoui, *"Identifiability of total effects from abstractions of time series causal
graphs"* (`arXiv:2310.14691`, UAI 2024 camera-ready LaTeX sources
`Identification_Summary_UAI24_Camera_Ready.tex`, `figure0.tex`–`figure6.tex`, and
`supplement_Camera_Ready.tex`).

All definitions, lemmas, propositions, theorems, corollaries, non-identifiable examples, and
real-world case studies are verified **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no `sorry`s and no additional axioms. Two statement discrepancies identified in
the compiled source are documented with compiling counterexamples and sharp repairs under
[`## Formalization Notes`](#formalization-notes).

## Source & Attribution

- **Title**: *Identifiability of total effects from abstractions of time series causal graphs*
- **Author(s)**: Charles K. Assaad, Emilie Devijver, Eric Gaussier, Gregor Gössler, Anouar Meynaoui
- **Copyright**: Copyright © 2023 Charles K. Assaad, Emilie Devijver, Eric Gaussier, Gregor Gössler, Anouar Meynaoui (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14691 (`arXiv:2310.14691v8`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

- **Canonical foundation**: Causal intervention surgery, induced/subdigraph $d$-separation,
  non-ancestor interventional invariance, and Pearl's back-door adjustment formula are imported
  from `PaperLib.Statistics.Causal.BackdoorAdjustment`, together with
  `PaperLib.Statistics.Causal.DSeparation`, `PaperLib.Probability.GraphicalModel.BayesianNetwork`,
  and `PaperLib.Combinatorics.Digraph.DirectedPathCycle`.
- **Finite-horizon probabilistic model**: Interventional and observational distributions are modeled
  on arbitrary finite positive causal Bayesian networks over finite time windows
  $S \subseteq V \times \mathbb{Z}$ with arbitrary nonempty finite variable alphabets
  $\alpha : V \to \mathrm{Type}\ u$.
- **Source discrepancies**: Two claims in the compiled source do not hold as literally stated
  (`Property \label{property:compatible_paths}` and the arbitrary-lag thermoregulation claim in
  Section `\label{sec:real_app}`). Both are refuted on genuine graphs satisfying all standing
  hypotheses, and sharp repairs are proved under standard Lean axioms (see `## Formalization Notes`
  below).

## Module Structure

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2310_14691/`](Papers/arxiv_2310_14691/) | Top-level export module (`Papers.arxiv_2310_14691`) |
| [`TimeSeriesGraphs.lean`](Papers/arxiv_2310_14691/TimeSeriesGraphs.lean) | Digraph cycle/path/$\sigma$-separation notions, `FTCG`, `derivedESCG`, `derivedSCG`, candidate predicates |
| [`ProblemSetup.lean`](Papers/arxiv_2310_14691/ProblemSetup.lean) | Adjustment formula `backdoorAdjustmentSum`, `IsDoFreeIdentifiable`, `IsValidAdjustmentSetOver`, `IsBackdoorOverCandidates`, universal backdoor soundness |
| [`ESCGIdentifiability.lean`](Papers/arxiv_2310_14691/ESCGIdentifiability.lean) | ESCG adjustment set `adjustmentSetB`, `escg_identifiable`, `densestCandidateFTCG`, `escg_backdoor_of_densest_sound` |
| [`SCGPaths.lean`](Papers/arxiv_2310_14691/SCGPaths.lean) | Simple active walk bridge, `adjustmentSetA`, `adjustmentSetA'`, ambiguity/compatibility predicates, compatibility counterexamples, active-walk structure & repairs |
| [`SCGIdentifiability.lean`](Papers/arxiv_2310_14691/SCGIdentifiability.lean) | Non-ancestor and cycle-free lemmas, `IsSCGIdentifiableCond`, `IsSCGIdentifiableCondV2`, `scg_identifiable`, `scg_adjustmentSetA'_sound`, 4-vertex witnesses, non-identifiability helpers |
| [`Applications.lean`](Papers/arxiv_2310_14691/Applications.lean) | Nephrology, Finance, System Monitoring, and Thermoregulation SCGs + lag-`1` refutation and lag-`0` repair |
| [`NonIdentifiableExamples.lean`](Papers/arxiv_2310_14691/NonIdentifiableExamples.lean) | Abstraction non-injectivity witnesses, 4 non-identifiable SCG examples, walk contrast, and self-loop removal |

## Paper-to-Lean Correspondence

All declarations live in `namespace Papers.arxiv_2310_14691`.

| Compiled Source Item | Lean Declaration(s) |
| :--- | :--- |
| Section `\label{sec:notions}`: graph preliminaries, cycles, $\sigma$-blocking | `parSet`, `ancSet`, `descSet`, `IsBidirected`, `IsDirectedCycleThrough`, `HasCycleThrough`, `HasCycleGtThrough`, `HasCycleThroughNonPair`, `IsVertexPath`, `IsBackdoorPath`, `IsSigmaBlockedEmpty`, `IsSigmaActiveEmpty` |
| Definition of FTCG & Assumptions `\label{ass:cs}`, `\label{ass:Consistency_Time}` | `FTCG`, `exampleTwoSeriesFTCG`, `exampleTwoSeriesFTCG_properties` |
| Definition `\label{Ext_Summary_G}` (ESCG) & acyclicity | `derivedESCG`, `derivedESCG_isAcyclic`, `IsCandidateFTCGOfESCG` |
| Definition `\label{Summary_G}` (SCG) & abstraction link | `derivedSCG`, `derivedSCGOfESCG`, `derivedSCGOfESCG_derivedESCG`, `IsCandidateFTCGOfSCG` |
| Figure `\label{fig:example}` (`figure0.tex`) | `fig0FTCG1`–`fig0FTCG3`, `fig0ESCG1`–`fig0ESCG3`, `fig0SCG`, `fig0_properties` |
| Equation `\label{eq:adjustment_formula}` | `singletonConfig`, `backdoorAdjustmentSum`, `interventional_eq_backdoorAdjustmentSum_of_isBackDoorSet` |
| Definition (Identifiability of total effects) | `IsDoFreeIdentifiable` |
| Definition (Backdoor criterion over all candidate FTCGs) | `IsBackdoorOverCandidates` |
| Corollary (Universal backdoor soundness) | `IsValidAdjustmentSetOver`, `isDoFreeIdentifiable_of_isValidAdjustmentSetOver`, `backdoor_over_candidates_sound`, `exampleTwoSeriesFTCG_backdoor_witness` |
| Theorem `\label{Identification_Ges}` (ESCG identifiability) | `adjustmentSetB`, `escg_adjustmentSetB_isBackdoorOverCandidates`, `escg_identifiable`, `escg_nonAncestor_interventional_eq`, `exampleTwoSeriesESCG_identifiability_witness` |
| Proposition `\label{backdoor_Ges}` (Densest candidate FTCG) | `densestCandidateFTCG`, `densestCandidateFTCG_isCandidate`, `graph_le_densestCandidateFTCG`, `escg_backdoor_of_densest_sound`, `adjustmentSetB_isBackDoorSet_densest` |
| Theorem `\label{Thm:identification_summary}` & Version 2 | `IsSCGIdentifiableCond`, `IsSCGIdentifiableCondV2`, `isSCGIdentifiableCond_iff_v2`, `scg_adjustmentSetA_isBackdoorOverCandidates`, `scg_identifiable`, `scg_identifiable_v2` |
| Equations `\label{AgammaSCG}` & `\mathcal{A}'_\gamma` | `adjustmentSetA`, `adjustmentSetA'` |
| Definitions `\label{def:ambiguous_vertices}`, `\label{def:ambiguous_paths}` | `IsAmbiguousVertex`, `IsAmbiguousPath` |
| Property `\label{property:non_ambiguous_identif}` & contrast example | `property_one_non_ambiguous_blocked`, `property1_example_walk` |
| Definition (Compatible path) & Property `\label{property:compatible_paths}` | `IsCompatiblePath`, `property_two_standing_nonvacuous`, `property_two_literal_false_lag_one`, `property_two_literal_false_lag_zero`, `property_two_repaired_of_isActive` |
| Lemmas `\label{lemma:1}`, `\label{lemma:3}` | `scg_nonAncestor_*`, `no_active_ambiguous_walk_of_lemma2`, `scg_lemma2_*`, `no_active_ambiguous_walk_of_lemma3`, `scg_lemma3_*` |
| Proposition (Smaller adjustment set $\mathcal{A}'_\gamma$) | `scg_adjustmentSetA'_isBackdoorOverCandidates`, `scg_adjustmentSetA'_sound` |
| Figure `\label{fig:example_identifiable}` (`figure5.tex`) | `fig5aSCG`–`fig5cSCG`, `fig5a_identifiable`–`fig5c_identifiable` |
| Examples `\label{example:1}`–`\label{example:4}` (`figure1.tex`–`figure4.tex`) | `fig1SCG`–`fig4SCG`, `fig1FTCG1`–`fig4FTCG2`, `fig1_not_identifiableCond`–`fig4_no_validAdjustmentSet` |
| Outcome self-loop removal remark | `fig4NoYLoopSCG`, `fig4NoYLoop_identifiable` |
| Section `\label{sec:real_app}`: Nephrology, Finance, System Monitoring | `nephrologySCG`, `nephrology_01_identifiable`, `nephrology_10_identifiable`, `financeSCG`, `finance_01_identifiable`, `finance_10_cond_fails`, `finance_10_lag_one_not_identifiable`, `systemMonitoringSCG`, `systemMonitoring_all_pairs_identifiable`, `systemMonitoring_netIn_cpu_identifiable` |
| Section `\label{sec:real_app}`: Thermoregulation | `Room`, `thermoregulationSCG`, `thermoregulation_hasCycleGt`, `thermoregulation_cond_fails_pos`, `thermoregulation_lag_one_not_identifiable`, `thermoregulation_lag_zero_identifiable` |

## Formalization Notes

Each item below documents a statement discrepancy in the compiled `arXiv:2310.14691` sources
(`Identification_Summary_UAI24_Camera_Ready.tex`, `figure6.tex`, and `supplement_Camera_Ready.tex`)
with a compiling counterexample under all standing hypotheses and a sharp repair verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Compatibility Property for Ambiguous Backdoor Paths

- **Source location**: Property `\label{property:compatible_paths}`,
  `Identification_Summary_UAI24_Camera_Ready.tex:460` (lines 460–469; proof sketch at
  `supplement_Camera_Ready.tex:40`).
- **Source statement**: Consider an SCG $\mathcal{G}^s$ with $X \in \mathrm{Anc}(Y, \mathcal{G}^s)$
  and the total effect $P(y_t \mid \mathrm{do}(x_{t-\gamma}))$ for $\gamma \geq 0$. Under hypothesis
  (i)—namely ($\gamma = 0$ or $\mathrm{Cycles}^>(X, \mathcal{G}^s \setminus \{Y\}) = \emptyset$)
  and there exists no $\sigma$-active backdoor path $\pi^s = \langle V^1 = X, \dots, V^n = Y \rangle$
  in $\mathcal{G}^s$ with $\langle V^2, \dots, V^{n-1} \rangle \subseteq \mathrm{Desc}(X, \mathcal{G}^s)$—the
  literal text concludes (ii) that in every candidate FTCG $\mathcal{G}^f$ there is no backdoor
  path $\pi^f \in \Pi^f_\gamma$ that fails to be compatible with any backdoor path in $\mathcal{G}^s$.
- **Discrepancy**: The standing hypotheses are jointly consistent
  (`Papers.arxiv_2310_14691.property_two_standing_nonvacuous`), yet literal (i) $\Rightarrow$ (ii)
  does not hold for arbitrary ambiguous backdoor paths in $\Pi^f_\gamma$:
  - **Lag $\gamma = 1$** (`Papers.arxiv_2310_14691.property_two_literal_false_lag_one` in
    [`SCGPaths.lean`](Papers/arxiv_2310_14691/SCGPaths.lean)): on the 3-vertex acyclic SCG $0 \to 1 \to 2$ (`chainThreeSCG`,
    intervention at $X = 1$, outcome $Y = 2$), there is no backdoor path between $1$ and $2$ in the
    SCG and $\mathrm{Cycles}^>(1, \mathcal{G}^s \setminus \{2\}) = \emptyset$. In the candidate FTCG
    `chainThreeFTCG`, the walk $\pi^f = \langle (1, t-1), (0, t-1), (1, t), (2, t) \rangle$ is a
    $\sigma$-active backdoor path whose vertices all have time index $\geq t - 1$, so
    $\pi^f \in \Pi^f_1$; yet no compatible SCG backdoor path exists. Here $(0, t-1)$ lies in
    $\mathcal{A}_1$ (`0 ∉ Desc(1)`), so $\pi^f$ is already blocked by $\mathcal{A}_1$ even though it
    is $\emptyset$-active.
  - **Lag $\gamma = 0$** (`Papers.arxiv_2310_14691.property_two_literal_false_lag_zero` in
    [`SCGPaths.lean`](Papers/arxiv_2310_14691/SCGPaths.lean)): on the 3-vertex SCG $0 \to 1 \to 2$ with self-loop $2 \to 2$
    (`loopSinkSCG`, $X = 1$, $Y = 2$, $\gamma = 0$), the candidate FTCG `loopSinkFTCG` contains the
    backdoor path $\langle (1, t), (0, t), (1, t+1), (2, t+1), (2, t) \rangle \in \Pi^f_0$, while
    no backdoor path between $1$ and $2$ exists in the SCG.
- **Sharp repair**: Restricting (ii) to backdoor paths $\pi^f \in \Pi^f_\gamma$ that are **active
  given $\mathcal{A}_\gamma$** (`w.IsActive (adjustmentSetA Gs γmax x t γ)`) restores the claim: in
  fact, under (i) no $\mathcal{A}_\gamma$-active ambiguous backdoor walk exists in any candidate
  FTCG (`Papers.arxiv_2310_14691.no_active_ambiguous_walk_of_lemma2` and
  `Papers.arxiv_2310_14691.property_two_repaired_of_isActive`). This repaired version suffices
  directly for all downstream proofs (Lemmas `\label{lemma:2}`–`\label{lemma:3}` and Theorem
  `\label{Thm:identification_summary}`).

### 2. Thermoregulation Lag Identifiability Claim

- **Source location**: Section `\label{sec:real_app}`,
  `Identification_Summary_UAI24_Camera_Ready.tex:628` (lines 622–628) and Figure
  `\label{fig:real_thermoregulation}`, `figure6.tex:114` (lines 114–153).
- **Source statement**: Line `628` states that the total effect of `Living Room` on `Office` in the
  thermoregulation SCG is identifiable *for any lag* because
  $\mathrm{Cycles}(\text{Living Room}, \mathcal{G} \setminus \{\text{Office}\}) = \emptyset$ and
  there is no $\sigma$-active backdoor path between `Living Room` and `Office`.
- **Discrepancy**: In `figure6.tex:119`–`150`, `thermoregulationSCG` contains `Outside → {LivingRoom,
  Kitchen, Bathroom}`, `LivingRoom → Office`, bidirectional edges `LivingRoom ↔ Kitchen` and
  `LivingRoom ↔ Bathroom`, and self-loops on all five nodes. Consequently:
  1. `[LivingRoom, Kitchen]` is a directed $2$-cycle through `LivingRoom` in
     `thermoregulationSCG \ {Office}` (`Papers.arxiv_2310_14691.thermoregulation_hasCycleGt` in
     [`Applications.lean`](Papers/arxiv_2310_14691/Applications.lean)).
  2. The sufficient SCG condition `IsSCGIdentifiableCond` fails for `(LivingRoom, Office)` for every
     positive lag $\gamma \neq 0$ (`Papers.arxiv_2310_14691.thermoregulation_cond_fails_pos`).
  3. At lag $\gamma = 1$ (with maximal lag $\gamma_{\max} = 1$), no universal backdoor adjustment
     set exists over all candidate FTCGs and $P(\text{Office}_t \mid \mathrm{do}(\text{LivingRoom}_{t-1}))$
     is not do-free identifiable (`Papers.arxiv_2310_14691.thermoregulation_lag_one_not_identifiable`,
     witnessed by distinct candidate FTCGs `thermoCandFTCG1` and `thermoCandFTCG2`).
- **Sharp repair**: At lag $\gamma = 0$, `IsSCGIdentifiableCond` holds for `(LivingRoom, Office)`,
  so `adjustmentSetA` is a valid universal adjustment set and $P(\text{Office}_t \mid \mathrm{do}(\text{LivingRoom}_t))$
  is do-free identifiable (`Papers.arxiv_2310_14691.thermoregulation_lag_zero_identifiable`).

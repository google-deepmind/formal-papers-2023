# When Should the FDA Inspect Pharmaceutical Manufacturing Facilities to Better Mitigate Drug Shortages?

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, closed-form value representations, optimal-stopping
structural theorems, penalty-parameter sensitivity inequalities, inspection-outcome extensions, and
deterministic benchmark hitting-time and optimal-inspection results of `arXiv:2310.15146v1` under
standard Lean axioms.

## Formalization Notes

The notes below record two minor discrepancies identified while formalizing
Daniel Kosmas and Özlem Ergun, *When Should the FDA Inspect Pharmaceutical Manufacturing Facilities
to Better Mitigate Drug Shortages?* (`arXiv:2310.15146v1`), together with compiling counterexamples
on genuine POMDP carriers and the corresponding sharp amended statements proved under standard Lean
axioms.

### 1. Inline Operational Row-Sum Sign Typo in Section 3 (`main.tex`, line 174)

- **Source location**: `main.tex`, Section 3,
  line 174 (`arXiv:2310.15146v1`).
- **Note**: In the inline prose derivation preceding the definition of $k_S$, the row-sum
  identity for state $N$ is written with a $+$ sign before $p_{NC}$:
  $$p_{NO} + p_{NV} + p_{NN} = 1 - p_{ND} + p_{NC},$$
  whereas the rows of $P(ni)$ sum to $1$ with $p_{NI} = 0$, giving $1 - p_{ND} - p_{NC}$ (matching
  the adjacent identities $p_{VO} + p_{VV} = 1 - p_{VD} - p_{VC}$ and $p_{OO} = 1 - p_{OD} - p_{OC}$,
  as well as the immediately following expansion of $V^{T-1}(b^{T-1}, (ni, i))$ and definition
  $k_S = 1 - (d + 1) p_{SD} - (c + 1) p_{SC}$ on the same line).
- **Lean counterexample**: `Papers.arxiv_2310_15146.counterexample_row_N_sign_typo` in
  `Papers/arxiv-2310.15146/ConditionalPlans.lean` verifies on the genuine row-stochastic degradation
  matrix `monotoneDegradationMatrix` (where $p_{NC} = 1/8 > 0$) that
  $p_{NO} + p_{NV} + p_{NN} \neq 1 - p_{ND} + p_{NC}$.
- **Sharp amended statement**: `Papers.arxiv_2310_15146.IsDegradationMatrix.row_N_eq` in
  `Papers/arxiv-2310.15146/Model.lean` proves
  $p_{NN} + p_{NV} + p_{NO} = 1 - p_{ND} - p_{NC}$ for every `IsDegradationMatrix P`.

### 2. Observation-Probability Index Alignment in Lemma 2, Theorem 4, and Corollary 3 (`main.tex`, lines 295–312 and 1037–1041)

- **Source location**: `main.tex`, Section 5,
  Lemma 2 (lines 295–298), Theorem 4 (lines 302–305),
  Corollary 3 (lines 309–312), and Appendix B, proof of
  Lemma 2 (lines 1035–1043) in `arXiv:2310.15146v1`.
- **Note**: In Section 3 (lines 164–166), the disruptive-event observation probabilities for
  the transition out of belief $b^{t-1}$ into period $t$ are indexed at $t$:
  $$P[(dr)]^t = p_{ND} b^{t-1}_N + p_{VD} b^{t-1}_V + p_{OD} b^{t-1}_O, \qquad
    P[(cr)]^t = p_{NC} b^{t-1}_N + p_{VC} b^{t-1}_V + p_{OC} b^{t-1}_O.$$
  In Section 5 (line 293), by contrast, the conditional inspection-closure probability at belief
  $b^t$ is indexed directly at $t$:
  $$P[(cr)|(i)]^t = p_{NIC} b^t_N + p_{VIC} b^t_V + p_{OIC} b^t_O.$$
  In the Appendix B proof of Lemma 2 (line 1037), expanding
  $V^t(b^t, (ni, i)) - V^{t+1}(b^{t+1}, (ni, i))$ yields the exact penalty increment
  $$(P[(dr)]^{t+2} - P[(dr)]^{t+1}) d + (P[(cr)]^{t+2} - P[(cr)]^{t+1}) c
    + (P[(nr)]^{t+1} - P[(nr)]^{t+2})
    + \left(P[(nr)]^{t+2} P[(cr)|(i)]^{t+2} - P[(nr)]^{t+1} P[(cr)|(i)]^{t+1}\right)\tilde{c}.$$
  At line 1040, the proof replaces $(P[(dr)]^{t+2} - P[(dr)]^{t+1})$ and
  $(P[(cr)]^{t+2} - P[(cr)]^{t+1})$ by $(P[(dr)]^{t+1} - P[(dr)]^t)$ and
  $(P[(cr)]^{t+1} - P[(cr)]^t)$ without assuming concavity/antitonicity of the increments of
  $P[(dr)]$ and $P[(cr)]$, and Lemma 2, Theorem 4, and Corollary 3 state the unshifted rate
  inequality
  $$\alpha_d (P[(dr)]^{t+1} - P[(dr)]^t) + \alpha_c (P[(cr)]^{t+1} - P[(cr)]^t)
    \ge P[(cr)|(i)]^{t+1} - P[(cr)|(i)]^t.$$
  Because $(P[(dr)]^{t+1} - P[(dr)]^t)$ measures the disruption-rate change from $b^{t-1}$ to $b^t$
  while $(P[(cr)|(i)]^{t+1} - P[(cr)|(i)]^t)$ measures the inspection-closure change from $b^t$ to
  $b^{t+1}$, a larger jump in $P[(dr)]$ between $b^1$ and $b^2$ followed by a smaller jump between
  $b^2$ and $b^3$ can satisfy the literal $(t + 1, t)$ inequality for every period while
  $V^t(b^t, (i)) - V^t(b^t, (ni, i))$ changes sign back to negative at $t + 1$.
- **Lean counterexamples**: In `Papers/arxiv-2310.15146/InspectionOutcomes.lean`, on the genuine
  7-state POMDP defined by `errataMatrix` ($p_{NV} = 1$, $p_{VV} = 9/20$, $p_{VO} = 1/2$,
  $p_{VD} = 1/20$, $p_{OO} = 23/25$, $p_{OD} = 2/25$), `errataPIC` $= (0, 9/10, 1)$, initial belief
  $b^1 = (1, 0, 0)$, and penalties $\tilde{c} = 10 \le c = 10 \le d = 20$ ($\alpha_d = 2 \ge 1$,
  $\alpha_c = 1 \ge 1$), every standing POMDP assumption, strict positivity $P[(nr)]^s > 0$, global
  monotonicity of $(P[(dr)]^s)$, $(P[(cr)]^s)$, $(P[(cr)|(i)]^s)$, and
  $(P[(nr)]^s P[(cr)|(i)]^s)$, global antitonicity of $(P[(nr)]^s)$, and the literal unshifted rate
  inequality hold for all periods, yet at $t = 2$ (for every horizon $T \ge 4$):
  - `Papers.arxiv_2310_15146.counterexample_lemma_timeincAlt_literal`:
    $V^2(b^2, (i)) = -8 \ge -81/10 = V^2(b^2, (ni, i))$, whereas
    $V^3(b^3, (i)) = -162/19 < -1617/190 = V^3(b^3, (ni, i))$;
  - `Papers.arxiv_2310_15146.counterexample_theorem_niiAlt_literal`:
    $V^2(b^2, (i)) \ge V^2(b^2, (ni, i))$, whereas
    $V^2(b^2, (ni, i)) = -81/10 < -1617/200 = V^2(b^2, (ni, ni, i))$; and
  - `Papers.arxiv_2310_15146.counterexample_corollary_niiAlt_literal`:
    $V^2(b^2, \sigma^2_2) > V^2(b^2, (ni, i))$ at $j = 2$.
- **Sharp amended statements**: Aligning both sides to the transition from $b^s$ to $b^{s+1}$,
  $$\alpha_d (P[(dr)]^{s+2} - P[(dr)]^{s+1}) + \alpha_c (P[(cr)]^{s+2} - P[(cr)]^{s+1})
    \ge P[(cr)|(i)]^{s+1} - P[(cr)|(i)]^s,$$
  matches line 1037 of Appendix B directly and yields the sharp amended theorems
  `Papers.arxiv_2310_15146.lemma_timeincAlt`, `Papers.arxiv_2310_15146.theorem_niiAlt`, and
  `Papers.arxiv_2310_15146.corollary_niiAlt` in `Papers/arxiv-2310.15146/InspectionOutcomes.lean`
  (verified globally on the paper's benchmark matrix $P^1(ni)$ for all $s \ge 1$ and $d \ge 14$ in
  `Papers.arxiv_2310_15146.benchmarkP1_repaired_rate_cond`). Note also that Theorem 4 states the
  upper bound $1 \le j \le T - t$, where $\sigma^t_{j+1}$ requires $j + 1 \le T - t$ (matching
  Theorem 2's $1 \le j < T - t$).

## Source & Attribution

- **Title**: *When Should the FDA Inspect Pharmaceutical Manufacturing Facilities to Better Mitigate Drug Shortages?*
- **Author(s)**: Daniel Kosmas, Özlem Ergun
- **Copyright**: Copyright © 2023 Daniel Kosmas, Özlem Ergun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.15146 (`arXiv:2310.15146v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live inside `namespace Papers.arxiv_2310_15146` and depend solely on standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorem axioms or
open-conjecture assumptions:

- **Formalized in full**:
  - Section 3 and Appendix A: 6-state facility
    degradation Markov chain on `Matrix.rowStochastic`, Bayesian belief filtering on
    `ProbabilityTheory.IsProbDist`, conditional plans $\sigma^t_j$, recursive dynamic programming
    value functions (Eq. (1)), monotone operational path enumerations $\Theta^m_{SS'}$ and
    closed-form path weights $f_\theta$, $k^m_{SS'}$ (Eq. (2)), and Theorem 1.
  - Section 4 and Appendix C: Site Selection Model (SSM)
    one-step urgency score, Lemma 1, Theorem 2,
    Corollary 1, Corollary 2, and exact linear
    inequalities defining the penalty-perturbation half-space and the $(d, c)$ optimality polytope.
  - Section 5: 7-state Markov chain incorporating mandatory post-inspection
    closures (`IC`), closed-form inspection-closure path penalties $\tilde{c}^m_{SS'IC}$
    (Eq. (3)), Theorem 3, compiling 7-state POMDP
    counterexamples to the unshifted rate-increment index convention, and sharp amended versions of
    Lemma 2, Theorem 4, and Corollary 3.
  - Section 6: Expected-time-to-disruption (ETD) hitting-time linear system
    $\mu_S = 1 + \sum_{S'} p_{SS'} \mu_{S'}$ and baseline rule $t_E = \lceil \mu_N \rceil - 1$,
    infinite survival-probability series identity $\sum_{k=0}^\infty \mathbb{P}(\tau > k) = \mu_N =
    138/7$ on $P^1(ni)$, global analytical verification of all Section 4 and repaired Section 5
    monotonicity and rate-increment assumptions on $P^1(ni)$ across all periods $t \ge 1$ and
    penalties $d \ge 14$, and exact optimality proofs for every entry $(t_V, t_{VC}, t_E)$ of
    Table 1.
- **Outside analytical scope**: Empirical 100,000-trial Monte Carlo simulation averages and
  randomly perturbed matrix histograms in Section 6 and Appendix D.

## Module Mapping

| Source section | Lean module | Main results |
|:--- |:--- |:--- |
| Section 3, Appendix A, Appendix B | `Papers/arxiv-2310.15146/Model.lean` | `OpState`, `FacilityState`, `IsDegradationMatrix`, `beliefUpdate`, `beliefAt`, `horizonBaseValue`, `baseValueClosed`, `theorem_equiv` |
| Section 4, Appendix B, Appendix C | `Papers/arxiv-2310.15146/ConditionalPlans.lean` | `baseSSMScore`, `lemma_timeinc_forward`, `lemma_timeinc_backward`, `theorem_nii`, `corollary_nii`, `corollary_structure_horizon`, `InSensitivityPolytope`, `inSensitivityPolytope_iff_optimal` |
| Section 5, Appendix B | `Papers/arxiv-2310.15146/InspectionOutcomes.lean` | `OutcomeState`, `IsInspectionClosureProb`, `horizonOutcomeValue`, `outcomeValueClosed`, `theorem_equivAlt`, `counterexample_lemma_timeincAlt_literal`, `lemma_timeincAlt`, `theorem_niiAlt`, `corollary_niiAlt` |
| Section 6 | `Papers/arxiv-2310.15146/Benchmarks.lean` | `IsHittingTimeVector`, `expectedDisruptionTime`, `etdInspectionTime`, `hasSum_survivalProb_benchmarkMatrixP1`, `benchmarkP1_repaired_rate_cond`, `table_inspect_p1` |
| Umbrella export | `Papers/arxiv_2310_15146/` | Re-exports all four paper modules |

See `## Formalization Notes` for details on statement discrepancies and formalization
notes.

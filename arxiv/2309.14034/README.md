# `arxiv-2309.14034` — Unified Worst Case for Simplex and Policy Iteration

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every definition, observation, lemma, proposition, theorem, and corollary in Yann Disser and Nils Mosis, *"A unified worst case for classical simplex and policy iteration pivot rules"* (`arXiv:2309.14034v2`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

This note documents statement discrepancies identified during formalization of Yann Disser and Nils Mosis, *"A unified worst case for classical simplex and policy iteration pivot rules"* (`arXiv:2309.14034v2`, `main_arXiv.tex`), together with the corresponding counterexample and amended theorem proved under standard Lean axioms.

### 1. Literal Hypothesis Gap in Lemma 25 (`main_arXiv.tex:1747-1772`, `arXiv:2309.14034v2`)

#### Note

In `main_arXiv.tex:1747-1754` (`arXiv:2309.14034v2`), Lemma 25 states that `PolicyIteration(D_n, pi_0')` performs $\Omega(2^n)$ improving switches provided the pivot rule satisfies:

- **(a)** For every improving switch $(v, w) \in E_{\mathcal{B}_n}$ that `Bland(B_n, pi_0, N_{B_n})` applies to a policy $\pi$, `PolicyIteration` applies $(x_{v,w}, y_{v,w})$ and $(v, x_{v,w})$ to the twin policy $\pi'$ of $\pi$.
- **(b)** While an edge $(x_{v,\cdot}, v)$ is improving for some $v \in V_{\mathcal{B}_n}$, `PolicyIteration` does not apply an improving switch of the form $(x_{u,\cdot}, y_{u,\cdot})$ with $\mathcal{N}_V(u) > \mathcal{N}_V(v)$.

The literal statement has two subtle gaps relative to the proof on lines `1755-1772`:

1. Condition **(a)** only constrains steps at *exact* twin policies $\pi'$ (`trace[i] = twinPolicy blandTrace[j]`), rather than at intermediate quasi-twin policies where pending cleanup switches $(x_{v,\pi(v)}, v)$ remain active.
2. Condition **(b)** prohibits initiating $(x_{u,\cdot}, y_{u,\cdot})$ strictly *above* $v$ in the vertex numbering $\mathcal{N}_V$, but does not prohibit initiating $(x_{u,\cdot}, y_{u,\cdot})$ at a vertex $u$ with $\mathcal{N}_V(u) < \mathcal{N}_V(v)$ (or revisiting vertices) while $(x_{v,\cdot}, v)$ is still pending.

#### Verified polynomial counterexample (`Papers/arxiv_2309_14034/Errata.lean`)

For every $n \ge 2$ and every valid transition-probability assignment $p_v \in (0, 1]$, `Papers/arxiv_2309_14034/Errata.lean` constructs an explicit `9 * n - 3`-switch PolicyIteration execution `Papers.arxiv_2309_14034.errataTrace` realized by a total deterministic pivot rule `Papers.arxiv_2309_14034.errataStep`:

- `Papers.arxiv_2309_14034.SatisfiesLiteralPRConditions` encodes the literal wording of **(a)** and **(b)** (`main_arXiv.tex:1748-1752`).
- `Papers.arxiv_2309_14034.exists_literalPRConditions_counterexample` proves under standard Lean axioms that for every $n \ge 2$ and every valid $p$:
  - `errataTrace` is a complete terminating `IsPIRun` under `errataStep` from `twinPolicy π₀` to `twinPolicy optBlandPolicy`;
  - `errataTrace` satisfies `SatisfiesLiteralPRConditions` relative to the exponential Bland run `blandTrace` on $\mathcal{B}_n$;
  - `errataTrace` uses exactly `9 * n - 3` switches (strictly fewer than `3 * (2^n - 1)` for `n ≥ 5`, and strictly fewer than `2^n - 1` for `n ≥ 6`).
- `Papers.arxiv_2309_14034.errataTrace_counterexample_n2` explicitly checks the `15`-switch run at `n = 2`.

Concretely, for each bit $k \in \{1, \dots, n - 1\}$, a 9-switch gadget transitions from $\pi'_{2^k - 1}$ to $\pi'_{2^{k+1} - 1}$ by switching $\mathrm{stay}(k-1)$ (`b_{k-1}`) and $\mathrm{enter}(k)$ (`a_k`) before completing their pending cleanup edges, then switching $\mathrm{leave}(k-1)$ at `b_{k-1}` (since $\mathcal{N}_V(b_{k-1}) < \mathcal{N}_V(a_k)$, permitted by literal **(b)**), and finally finishing the two remaining cleanups to land directly on $\pi'_{2^{k+1} - 1}$ without visiting intermediate twin policies.

#### Adjusted formulation (`Papers/arxiv_2309_14034/DantzigInvariant.lean`, `Papers/arxiv_2309_14034/MainTheorems.lean`)

`Papers.arxiv_2309_14034.SatisfiesRepairedPRConditions` gives the sharp strengthened conditions capturing the intended invariant:

1. **(Quasi-twin condition (a))**: For every step $\pi \to \pi'$ along `blandFullTrace` via edge $e$ and every *quasi-twin* policy $\sigma$ projecting to $\pi$ (`IsQuasiTwin σ π`), any admissible step from $\sigma$ either resolves a pending edge $(x_{e_p}, e_p.\mathrm{src})$ or executes $(x_e, y_e)$; moreover, when all pending edges in $\sigma$ lie strictly above $e.\mathrm{src}$ in $\mathcal{N}_V$, any admissible step from $\sigma_{\mathrm{half}}$ either resolves a pending edge $(x_{e_p}, e_p.\mathrm{src})$ or executes $(e.\mathrm{src}, x_e)$.
2. **(Condition (b) on visited policies)**: At any weak unichain policy $\sigma$ with nonnegative base values, whenever $(x_{e_u}, y_{e_u})$ is chosen while $(x_{e_v}, e_v.\mathrm{src})$ is improving, $\mathcal{N}_V(e_u.\mathrm{src}) \le \mathcal{N}_V(e_v.\mathrm{src})$.

Under these conditions:
- `Papers.arxiv_2309_14034.repaired_pr_conditions` proves that every terminating PolicyIteration run on `dantzigMDP` starting from `twinPolicy π₀` executes exactly `3 * (blandFullSwitches n hn).length` improving switches (hence `≥ 3 * 2 ^ n`).
- `Papers.arxiv_2309_14034.bland_satisfiesRepairedPRConditions`, `Papers.arxiv_2309_14034.dantzig_satisfiesRepairedPRConditions`, `Papers.arxiv_2309_14034.largestIncrease_satisfiesRepairedPRConditions`, and `Papers.arxiv_2309_14034.combined_refine_satisfiesRepairedPRConditions` verify `SatisfiesRepairedPRConditions` for Bland's rule, Dantzig's rule, the Largest Increase rule, and any combination thereof, completing Proposition 26, Theorem 27, Theorem 28, Theorem 1, Corollary 2, and Corollary 3 as stated.

## Source & Attribution

- **Title**: *A unified worst case for classical simplex and policy iteration pivot rules*
- **Author(s)**: Yann Disser, Nils Mosis
- **Copyright**: Yann Disser and Nils Mosis
- **Source**: https://arxiv.org/abs/2309.14034 (`arXiv:2309.14034v2`); arXiv cs.DM (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Context

- **Axioms**: Every declaration in `Papers.arxiv_2309_14034` (and the supporting linear-programming module `PaperLib.Optimization.LinearProgramming.SimplexMethod`) is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Formalization notes**: The literal wording of Lemma 25 (`main_arXiv.tex:1747-1772`, `arXiv:2309.14034v2`) admits a linear `9n - 3`-switch counterexample (`Papers.arxiv_2309_14034.exists_literalPRConditions_counterexample` in `Papers/arxiv_2309_14034/Errata.lean`). A sharp amended hypothesis (`SatisfiesRepairedPRConditions`, `repaired_pr_conditions` in `Papers/arxiv_2309_14034/DantzigInvariant.lean`) captures the intended quasi-twin invariant and is proved in `Papers/arxiv_2309_14034/MainTheorems.lean` for Bland's rule, Dantzig's rule, the Largest Increase rule, and arbitrary combinations of them, yielding Theorem 1, Corollary 2, and Corollary 3 in full. See [Formalization Notes](#formalization-notes).

## Module Map

- [Papers/arxiv_2309_14034/](Papers/arxiv_2309_14034/): Root module re-exporting all paper declarations.
- [Papers/arxiv_2309_14034/MDPDefs.lean](Papers/arxiv_2309_14034/MDPDefs.lean): Finite bipartite-graph MDPs (`MDP`), deterministic stationary policies (`Policy`), induced Markov transition matrices, weak unichain policies (`MDP.IsWeakUnichain`), and absorbing-block characterization.
- [Papers/arxiv_2309_14034/MDPValue.lean](Papers/arxiv_2309_14034/MDPValue.lean): Expected total reward (`MDP.expectedTotalReward`), Bellman policy-value system (`MDP.policyValue`, `MDP.SatisfiesBellman`), reduced costs (`MDP.reducedCost`), and single-switch monotonicity (`MDP.applySwitch`).
- [Papers/arxiv_2309_14034/PolicyIteration.lean](Papers/arxiv_2309_14034/PolicyIteration.lean): Single-switch PolicyIteration (`MDP.IsPIStep`, `MDP.IsPIRun`), Theorem 4 (`MDP.policyIteration_visits_weakUnichain_and_optimal`), and Bland, Dantzig, Largest Increase, and Combined pivot rules (`MDP.IsBlandStep`, `MDP.IsDantzigStep`, `MDP.IsLargestIncreaseStep`, `MDP.IsCombinedStep`).
- [Papers/arxiv_2309_14034/SimplexConnection.lean](Papers/arxiv_2309_14034/SimplexConnection.lean): Standard-form LP formulation of MDPs (`mdpMatrix`, `mdpRhs`, `mdpCost`), nondegeneracy of all feasible bases, reduced-cost and objective correspondence, and Theorem 5 (`mdp_piRun_to_simplexRun`, `simplexRun_to_mdp_piRun`, `mdp_piRun_combined_to_simplexRun`), built over `PaperLib.Optimization.LinearProgramming.SimplexMethod`.
- [Papers/arxiv_2309_14034/BlandMDP.lean](Papers/arxiv_2309_14034/BlandMDP.lean): Section 2 bit operations (`bitOf`, `msb`, `lsb`, `luz`, `prevSetBit`), Section 3 MDP family `blandMDP`, Bland edge order `blandOrder`, vertex order `blandVertexOrder`, Definition 6 (`canonicalPolicy`), Observation 7 (`pi0_isWeakUnichain`), and Lemma 8 (`optBlandPolicy_isWeakUnichain`, `optBlandPolicy_isOptimalPolicy`).
- [Papers/arxiv_2309_14034/BlandEvenPhases.lean](Papers/arxiv_2309_14034/BlandEvenPhases.lean): Canonical policy values, Lemma 9 (`no_pointer_improving`), and Lemma 10 (`bland_applies_even_can_phases`).
- [Papers/arxiv_2309_14034/BlandOddPhases.lean](Papers/arxiv_2309_14034/BlandOddPhases.lean): Definition 11 (`oddCanonicalSwitches`) and Lemma 12 (`oddPhases_result_in_next_canonical`).
- [Papers/arxiv_2309_14034/BlandBound.lean](Papers/arxiv_2309_14034/BlandBound.lean) & [Papers/arxiv_2309_14034/BlandOddBound.lean](Papers/arxiv_2309_14034/BlandOddBound.lean): Bland-step verification for Odd Canonical Phases 1–7, completing Lemma 13 (`bland_applies_odd_can_phases`).
- [Papers/arxiv_2309_14034/BlandExpBound.lean](Papers/arxiv_2309_14034/BlandExpBound.lean): Full switch sequence (`blandFullSwitches`, `blandFullTrace`), Theorem 14 (`bland_exp_on_B`), Observation 15 (`obs_red_costs_in_ai`), and Observation 16 (`obs_only_one_travel_improving`).
- [Papers/arxiv_2309_14034/BlandStability.lean](Papers/arxiv_2309_14034/BlandStability.lean), [Papers/arxiv_2309_14034/BlandPostSwitchBase.lean](Papers/arxiv_2309_14034/BlandPostSwitchBase.lean), & [Papers/arxiv_2309_14034/BlandPostSwitch.lean](Papers/arxiv_2309_14034/BlandPostSwitch.lean): Post-switch reduced-cost negativity (`blandPostSwitch_reducedCost_neg`) and higher-vertex revisit property (`blandFullSwitches_revisit_higher_vertex`).
- [Papers/arxiv_2309_14034/DantzigMDP.lean](Papers/arxiv_2309_14034/DantzigMDP.lean): Section 4 MDP family `dantzigMDP`, size counts, Bland numbering `dantzigOrder`, twin policies (`IsTwinPolicy`, `twinPolicy`), Observations 17–19, Lemmas 20–21, Definition 22 (`belongsTo`), and Lemma 23 (`reducedCost_bounded_in_D`).
- [Papers/arxiv_2309_14034/ErrataGadgets.lean](Papers/arxiv_2309_14034/ErrataGadgets.lean) & [Papers/arxiv_2309_14034/Errata.lean](Papers/arxiv_2309_14034/Errata.lean): Projection invariants (`ProjectsTo`), literal conditions (`SatisfiesLiteralPRConditions`), `9n - 3`-switch counterexample (`errataTrace`, `errataStep`, `exists_literalPRConditions_counterexample`, `errataTrace_counterexample_n2`).
- [Papers/arxiv_2309_14034/DantzigLemma24.lean](Papers/arxiv_2309_14034/DantzigLemma24.lean): Split lemmas, weak-unichain nonnegativity along `dantzigMDP` runs, and Lemma 24 (`xv_before_succeeding`).
- [Papers/arxiv_2309_14034/DantzigInvariant.lean](Papers/arxiv_2309_14034/DantzigInvariant.lean): Quasi-twin invariant (`IsQuasiTwin`), pending-origin invariant (`PendingOriginInv`), and amended Lemma 25 (`SatisfiesRepairedPRConditions`, `repaired_pr_conditions`).
- [Papers/arxiv_2309_14034/MainTheorems.lean](Papers/arxiv_2309_14034/MainTheorems.lean): Exponential lower bounds on `dantzigMDP` for Bland (`bland_exp_on_D`, Proposition 26), Dantzig (`dantzig_exp_on_D`, Theorem 27), Largest Increase (`largestIncrease_exp_on_D`, Theorem 28), Theorem 1 (`unified_worst_case_mdp`), Corollary 2 (`combined_pivot_exp_mdp`), and Corollary 3 (`simplex_combined_exp_on_L`).

## Correspondence with `main_arXiv.tex` (`arXiv:2309.14034v2`)

| Source item | `main_arXiv.tex` lines | Lean 4 declaration(s) |
|:--- |:--- |:--- |
| Theorem 1 | 117–119, 1894 | `unified_worst_case_mdp` (`MainTheorems.lean`) |
| Corollary 2 | 124–126, 1895–1896 | `combined_pivot_exp_mdp` (`MainTheorems.lean`) |
| Corollary 3 | 132–134, 1896–1897 | `simplex_combined_exp_on_L` (`MainTheorems.lean`) |
| Section 2 MDPs & Algorithm 1 | 170–221 | `MDP`, `Policy`, `MDP.IsWeakUnichain`, `MDP.policyValue`, `MDP.reducedCost`, `MDP.IsPIStep`, `MDP.IsPIRun` |
| Theorem 4 | 224–226 | `MDP.policyIteration_visits_weakUnichain_and_optimal` (`PolicyIteration.lean`) |
| Theorem 5 | 244–246 | `mdp_piRun_to_simplexRun`, `simplexRun_to_mdp_piRun`, `mdp_piRun_combined_to_simplexRun` (`SimplexConnection.lean`) |
| Section 3 ($\mathcal{B}_n$) & Algorithm 2 | 269–472 | `blandMDP`, `blandOrder`, `MDP.IsBlandStep` (`BlandMDP.lean`, `PolicyIteration.lean`) |
| Definition 6 | 476–494 | `IsCanonicalPolicy`, `canonicalPolicy` (`BlandMDP.lean`) |
| Observation 7 | 503–505 | `pi0_isWeakUnichain` (`BlandMDP.lean`) |
| Lemma 8 | 509–521 | `optBlandPolicy_isWeakUnichain`, `optBlandPolicy_isOptimalPolicy` (`BlandMDP.lean`) |
| Lemma 9 | 525–541 | `no_pointer_improving` (`BlandEvenPhases.lean`) |
| Lemma 10 | 546–573 | `bland_applies_even_can_phases` (`BlandEvenPhases.lean`) |
| Definition 11 | 578–591 | `oddCanonicalSwitches` (`BlandOddPhases.lean`) |
| Lemma 12 | 869–950 | `oddPhases_result_in_next_canonical` (`BlandOddPhases.lean`) |
| Lemma 13 | 954–1400 | `bland_applies_odd_can_phases` (`BlandOddBound.lean`) |
| Theorem 14 | 1406–1408 | `bland_exp_on_B` (`BlandExpBound.lean`) |
| Observation 15 | 1412–1440 | `obs_red_costs_in_ai` (`BlandExpBound.lean`) |
| Observation 16 | 1442–1453 | `obs_only_one_travel_improving` (`BlandExpBound.lean`) |
| Section 4 ($\mathcal{D}_n$, twin policies, $\mathcal{N}_{\mathcal{D}_n}$) | 1455–1509 | `dantzigMDP`, `dantzigOrder`, `IsOriented`, `IsTwinPolicy`, `twinPolicy` (`DantzigMDP.lean`) |
| Observation 17 | 1519–1522 | `twinPolicy_policyValue_base` (`DantzigMDP.lean`) |
| Observation 18 | 1526–1529 | `twinPolicy_isWeakUnichain`, `twinPolicy_optBlandPolicy_isOptimalPolicy` (`DantzigMDP.lean`) |
| Observation 19 | 1536–1543 | `only_xy_improving_for_twin` (`DantzigMDP.lean`) |
| Lemma 20 | 1548–1569 | `reducedCost_twinPolicy_xy`, `isImprovingSwitch_twinPolicy_xy_iff` (`DantzigMDP.lean`) |
| Lemma 21 | 1574–1619 | `reducedCost_three_step_chain` (`DantzigMDP.lean`) |
| Definition 22 & Algorithm 3 | 1624–1644 | `belongsTo`, `MDP.IsDantzigStep` (`DantzigMDP.lean`, `PolicyIteration.lean`) |
| Lemma 23 | 1648–1684 | `reducedCost_bounded_in_D` (`DantzigMDP.lean`) |
| Lemma 24 | 1693–1743 | `xv_before_succeeding` (`DantzigLemma24.lean`) |
| Lemma 25 (literal counterexample + repair) | 1747–1772 | `exists_literalPRConditions_counterexample` (`Errata.lean`); `repaired_pr_conditions` (`DantzigInvariant.lean`) |
| Proposition 26 | 1776–1794 | `bland_exp_on_D` (`MainTheorems.lean`) |
| Theorem 27 | 1798–1845 | `dantzig_exp_on_D` (`MainTheorems.lean`) |
| Algorithm 4 & Theorem 28 | 1847–1892 | `MDP.IsLargestIncreaseStep`, `largestIncrease_exp_on_D` (`MainTheorems.lean`) |

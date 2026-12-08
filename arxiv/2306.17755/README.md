# An Improved Deterministic Algorithm for the Online Min-Sum Set Cover Problem (`arXiv:2306.17755`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all definitions, algorithms, lemmas, theorems, and appendix results from *An Improved Deterministic Algorithm for the Online Min-Sum Set Cover Problem* (`arXiv:2306.17755`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *An Improved Deterministic Algorithm for the Online Min-Sum Set Cover Problem*
- **Author(s)**: Mateusz Basiak, Marcin Bienkowski, Agnieszka Tatarczuk
- **Copyright**: Copyright © 2023 Mateusz Basiak, Marcin Bienkowski, Agnieszka Tatarczuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17755 (`arXiv:2306.17755v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Reuse

This formalization builds directly on the online competitive-analysis and list-update framework in `CslibFrontier`:

- `CslibFrontier.DataStructure.Online.Basic`: `Cslib.DataStructure.Online.Problem`, `DetStrategy`, `ValidSchedule`, `scheduleCost`, `IsCompetitive`, and `adaptiveRequestsFrom`.
- `CslibFrontier.DataStructure.ListUpdate.Basic`: `Cslib.DataStructure.ListUpdate.IsArrangement`, `inversionSet`, `inversions`, `inversions_self`, `inversions_triangle`, and `two_mul_inversions_le`.
- `CslibFrontier.DataStructure.ListUpdate.MoveToFront`: `Cslib.DataStructure.ListUpdate.moveToFront`, `isArrangement_moveToFront`, `inversions_moveToFront`, and Sleator–Tarjan's amortized inequality `inversions_moveToFront_le` (used directly in the proof of Lemma `lem:mtf_opt`).

## Module Structure

- `Papers/arxiv_2306_17755/`: Root export module.
- `Papers/arxiv_2306_17755/Defs.lean`: Online MSSC problem (`msscProblem`), requests (`MSSCRequest`), 1-based positions (`pos`), access cost (`accessCostStep`, `firstElem`), static and learning benchmarks (`staticCost`, `IsStaticCompetitive`, `learningCost`, `IsLearningCompetitive`), and MTF-based schedules (`IsMTFBasedSchedule`).
- `Papers/arxiv_2306_17755/Algorithm.lean`: Routine 1 (`dlmFetch`), Algorithm 2 (`dlmWith`, `dlm`), parameterized `\DLM_c` (`dlmC`), termination (Lemma 1), and post-/mid-reordering budget invariants (Observation 2).
- `Papers/arxiv_2306_17755/Potential.lean`: Dyadic position split (`binExp`, `binRem`), parameter constraints and canonical parameters (Fact 1), potentials `Φ` and `Ψ`, non-negativity (Lemma 4), and single-element position-increment bounds (Lemmas 5 and 6).
- `Papers/arxiv_2306_17755/Static.lean`: Amortized cost of `\fetch` and the `while` loop (Lemmas 7–8), Stage 1 amortized cost (Lemma 9), and `O(r)`-competitiveness in the static and learning scenarios (Theorem 10).
- `Papers/arxiv_2306_17755/Dynamic.lean`: `4`-approximation of any offline schedule by an MTF-based schedule (Lemma 11), Stage 2 amortized potential bound (Lemma 12), and strict `O(r^2)`-competitiveness in the dynamic scenario (Theorem 13).
- `Papers/arxiv_2306_17755/Phase.lean`: Adversarial phase evolution for `\DLM_c` (Lemma 15).
- `Papers/arxiv_2306_17755/LowerBound.lean`: Matching `Ω(r^2)` dynamic competitive-ratio lower bound for every `c ≥ 1` (Theorem 14), and joint non-vacuity witness (`headline_nonvacuity`).

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2306_17755`) |
| :--- | :--- |
| Routine 1 (`alg:fetch`, L384–391) | `dlmFetch` |
| Algorithm 2 (`alg:dlma`, L407–420) | `dlmStepWith`, `dlmWith`, `dlm` |
| Lemma 1 (`lem:budgets_controlled`, L430–433) | `eligible_dlmFetch_ssubset`, `dlmWhileRel_wellFounded` |
| Observation 2 (`obs:budget_invariant`, L445–450) | `budgetLtThreeHalvesPos_dlmPreWhile`, `budgetLtThreeHalvesPos_dlmFetch`, `budgetLtPos_dlmStepWith` |
| Fact 1 (`fact:constants`, L520–527) | `PotentialParams`, `canonicalParams` |
| Lemma 4 (`lem:non_negative`, L548–551) | `phiElem_nonneg`, `psiElem_nonneg`, `phi_nonneg`, `psi_nonneg` |
| Lemma 5 (`lem:elem_back_change`, L576–581) | `elem_back_change_safe`, `elem_back_change_unsafe` |
| Lemma 6 (`lem:opt_increments_elems`, L633–637) | `opt_increments_phiVal`, `opt_increments_psiVal`, `opt_increments_elems` |
| Lemma 7 (`lem:fetch_cost`, L674–678) | `fetch_cost_amortized` |
| Lemma 8 (`lem:amortized_cost_56`, L715–719) | `while_fetch_amortized_nonpos`, `dlmWhile_amortized_nonpos` |
| Lemma 9 (`lem:amortized_cost`, L737–745) | `stage1_amortized_cost` |
| Theorem 10 (`thm:DLMSO`, L832–834) | `dlmWith_isStaticCompetitive_explicit`, `dlmWith_isStaticCompetitive`, `dlm_static_competitive` |
| Learning corollary (Section 1.4, L343–345) | `dlm_learning_competitive` |
| Lemma 11 (`lem:mtf_opt`, L878–882, L1139–1161) | `exists_mtfBased_le_four_mul` |
| Lemma 12 (`lem:delta_phi_when_opt_moves`, L887–893) | `stage2_amortized_cost` |
| Theorem 13 (`thm:DLMDO`, L965–967) | `dlmWith_isCompetitive_explicit`, `dlmWith_isCompetitive`, `dlm_dynamic_competitive` |
| Lemma 15 (`lem:lower_bound`, L1055–1068) | `dlmC_phase_spec` |
| Theorem 14 (`thm:lower_bound`, L1044–1048) | `dlmC_dynamic_lower_bound`, `dlmC_isCompetitive_lower_bound` |
| Joint non-vacuity witness | `headline_nonvacuity` |

## Formalization Notes

- Every compiled statement in `arXiv:2306.17755` (`main.tex`) holds faithfully as stated under standard Lean axioms.
- All upper-bound results (`stage1_amortized_cost`, `dlmWith_isStaticCompetitive`, `dlmWith_isCompetitive`) are proved for an arbitrary deterministic tie-breaking rule `TieBreaker` in the `while` loop of Algorithm 2; the canonical instance `dlm` (and `dlmC`) uses `rightmostTieBreaker` (fetching the rightmost eligible element first), which automatically satisfies Appendix A's relative-order-preserving assumption when multiple elements simultaneously become eligible.
- In the proof of Theorem 14 (`thm:lower_bound`, `main.tex:1104–1108`), the hitting set `hitSet r c` selects every `(r - 1)`-th element of each block starting at index `0` (so `⌈(c + r) / (r - 1)⌉` elements per block rather than `⌊(c + r) / (r - 1)⌋`, ensuring every cyclic window of length `r - 1` is hit while still satisfying `|A*| ≤ 2c + 2r ≤ 2c + 3r` for all `r ≥ 2`). This yields the paper's exact lower bound `ρ ≥ r^2 / 3` unconditionally for all `c ≥ 1` and `r ≥ 1`.

# Formalization of *A 1.5-approximation algorithm for activating 2 disjoint $st$-paths* (`arXiv:2307.12646`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A 1.5-approximation algorithm for activating 2 disjoint $st$-paths*
- **Author(s)**: Zeev Nutov, Dawod Kahba
- **Copyright**: © Zeev Nutov and Dawod Kahba
- **Source**: https://arxiv.org/abs/2307.12646 (`arXiv:2307.12646v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes all results of Zeev Nutov and Dawod Kahba's paper *"A 1.5-approximation algorithm for activating 2 disjoint $st$-paths"* (`arXiv:2307.12646v1`) in Lean 4 (`v4.36.0`) under standard Lean axioms. Multigraphs and paths are modeled directly on Mathlib's `Graph α β` and `TauCeti`'s walk connectivity library, and polynomial-time computability is certified via `CslibFrontier`'s multi-tape Turing machine complexity predicate `ComputableInPolyTime`.

The main theorem (`Papers.arxiv_2307_12646.theorem_1`) establishes that:

1. **Activation 2-DP Augmentation** admits an exact polynomial-time algorithm (`admitsPolyTimeExactAug`).
2. **Activation 2-DP** admits a polynomial-time `1.5`-approximation (`3/2`) algorithm (`admitsPolyTimeApproxTwoDP_of_aug`).
3. **Activation 2-EDP** admits a polynomial-time `1.5`-approximation (`3/2`) algorithm (`admitsPolyTimeApproxTwoEDP_of_twoDP`).

In addition, the package formalizes the Section 2 analysis of the Alqahtani–Erlebach algorithm: exact correctness of Algorithm 1 (`alg1_correct`) for *Hamiltonian Min-Cost 2-EDP Augmentation*, and the 9-vertex bad example of Figure 2 (`aeBadExample_ratio_two`) showing that the Alqahtani–Erlebach reduction has approximation ratio at least `2`.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2307_12646/Defs.lean` | Multigraph activation carriers (`ActivationInstance`, `AugInstance`, `ThreeCostInstance`), `enc_structure` encodings, level-assignment equivalence, problem solvability/approximation specs, and poly-time cost/normalization certificates |
| `Papers/arxiv_2307_12646/Connectivity.lean` | $k = 2$ Vertex-Menger and Edge-Menger characterizations on `Graph α β` |
| `Papers/arxiv_2307_12646/PathDecomp.lean` | Uncrossing decomposition of 2-EDP into a well-separated `TwoDPChain` and splitting a simple path at `S` into an `AttachmentChain` |
| `Papers/arxiv_2307_12646/BellmanFord.lean` | Weighted digraphs, polynomial-time Bellman–Ford shortest-path solver `bfSolve`, and simple `st`-path extraction `findSimplePath` |
| `Papers/arxiv_2307_12646/ActivationPath.lean` | Polynomial-time levels-reduction exact solver `solveActivationPath` for *Activation `st`-Path* |
| `Papers/arxiv_2307_12646/BadExampleAE.lean` | §2 Algorithm 1 correctness and the 9-vertex Fig. 2 Alqahtani–Erlebach bad example (`aeBadExample_ratio_two`) |
| `Papers/arxiv_2307_12646/ThreeCostTheory.lean` | §3 DP theory: `FamilyF`, Lemma 3, ordered-sequence consequence, Corollary 2, Lemma 4, Lemma 5, Lemma 6, DP recurrence (Eq. (2)), and `j = n - 1, n - 2` base equations |
| `Papers/arxiv_2307_12646/ThreeCostAlgo.lean` | Row-level bottom-up DP primitives (`allLevels`, `dpGCell`, `dpHCell`, `dpCell`, `dpRow`), row-invariant proofs (`dpTableInv_step`), and slice polynomial-time/bit-length bounds |
| `Papers/arxiv_2307_12646/ThreeCostPolyTime.lean` | Top-level DP solver `solveThreeCostDP`, exactness/optimality (`solveThreeCostDP_spec`), and polynomial-time certificate (`computableInPolyTime_solveThreeCostDP`) yielding `admitsPolyTimeExactThreeCost` |
| `Papers/arxiv_2307_12646/HamiltonianReductionDefs.lean` | Attachment-path preprocessing `A ↦ Î`, per-edge forward/backward structural lemmas, `AttachmentChain` utilities, and preprocessing poly-time certificate `computableInPolyTime_buildThreeCostPairs` |
| `Papers/arxiv_2307_12646/HamiltonianReduction.lean` | Exactness, optimality, and polynomial-time certificate for §3 Corollary 1 (`admitsPolyTimeExactAug_of_threeCost`) and Theorem 1 part 1 (`admitsPolyTimeExactAug`) |
| `Papers/arxiv_2307_12646/ApproxTwoDP.lean` | Reusable endpoint-zeroing reduction and §1 Lemma 1 (`admitsPolyTimeApproxTwoDP_of_aug`) |
| `Papers/arxiv_2307_12646/ApproxTwoEDP.lean` | §1 Lemma 2 (`admitsPolyTimeApproxTwoEDP_of_twoDP`), Theorem 1 (`theorem_1`), and non-degenerate joint-hypothesis non-vacuity witnesses |
| `Papers/arxiv_2307_12646/` | Top-level package entry point re-exporting all submodules |

## Formalized Results Correspondence

| Source Reference (`arXiv:2307.12646v1`) | Lean Declaration (`Papers.arxiv_2307_12646.*`) |
| :--- | :--- |
| §1 Level-assignment / edge-set equivalence (lines 105–110) | `ActivationInstance.activates_iff_levelAt_le`, `ActivationInstance.min_levelAssignment_eq_actCost` |
| §1 Node-weighted & power-cost special cases (lines 118–126) | `ActivationInstance.IsNodeWeighted`, `ActivationInstance.IsPowerCost` |
| §1 *Activation `st`-Path* levels reduction (lines 151–154) | `solveActivationPath_spec`, `computableInPolyTime_solveActivationPath` |
| §1 Lemma 1 (lines 184–199) | `admitsPolyTimeApproxTwoDP_of_aug` |
| §1 Lemma 2 (lines 216–218) | `admitsPolyTimeApproxTwoEDP_of_twoDP` |
| §1 Theorem 1 (lines 232–234) | `theorem_1` |
| §2 Algorithm 1 (lines 250–256) | `alg1_correct` |
| §2 Alqahtani–Erlebach bad example (Fig. 2, lines 328–370) | `aeBadExample_ratio_two` |
| §3 Attachment-path preprocessing & Corollary 1 (lines 385–425) | `solveAugFromThreeCost_spec`, `admitsPolyTimeExactAug_of_threeCost` |
| §3 Definition of $\mathcal{F}_{i,j}$ (lines 438–447) | `ThreeCostInstance.FamilyF` |
| §3 Lemma 3 (lines 451–470) | `ThreeCostInstance.familyF_iff` |
| §3 Ordered-sequence consequence of Lemma 3 (lines 480–488) | `ThreeCostInstance.familyF_exists_ordered_seq` |
| §3 Forced cost $\alpha_F(l_i, l_j)$ & Corollary 2 (lines 493–514) | `ThreeCostInstance.forcedCost`, `ThreeCostInstance.totalCost_le_forcedCost`, `ThreeCostInstance.forcedCost_eq_totalCost_iff` |
| §3 Lemma 4 (`opt = min f(l_0, l_1)`, lines 527–543) | `ThreeCostInstance.optVal_eq_iInf_dpVal` |
| §3 Lemma 5 (lines 567–587) | `ThreeCostInstance.forcedCost_eq_of_first_edge` |
| §3 Lemma 6 (lines 593–619) | `ThreeCostInstance.dpH_eq_iInf_nonSingleton` |
| §3 DP Recurrence (Eq. (2), lines 629–635) | `ThreeCostInstance.dpVal_eq_min`, `ThreeCostInstance.dpVal_of_j_eq_n_sub_one`, `ThreeCostInstance.dpH_of_j_eq_n_sub_two` |
| §3 Polynomial-time 3-Cost DP solver (lines 632–666) | `solveThreeCostDP_spec`, `computableInPolyTime_solveThreeCostDP`, `admitsPolyTimeExactThreeCost` |
| Non-degenerate joint-hypothesis non-vacuity witnesses | `nonvacuity_activation_diamond`, `aeBadSolB_feasible`, `nonvacuity_threeCost_n3` |

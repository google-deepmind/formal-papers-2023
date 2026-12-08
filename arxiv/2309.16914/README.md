# Formalization of `arXiv:2309.16914`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Bounding the Price-of-Fair-Sharing using Knapsack-Cover Constraints to
guide Near-Optimal Cost-Recovery Algorithms* (`arXiv:2309.16914`) by Sander Aarts, Jacob Dentes,
Manxi Wu, and David Shmoys. All formal mathematical results in the paper (Sections 2–5, Section 7,
and Appendix A; Section 6 is an empirical Brooklyn LoRaWAN benchmark with no formal theorem
statements) are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) on top of `Mathlib` and `CslibFrontier.GameTheory.Cooperative`.

## Source & Attribution

- **Title**: *Bounding the Price-of-Fair-Sharing using Knapsack-Cover Constraints to guide Near-Optimal Cost-Recovery Algorithms*
- **Author(s)**: Sander Aarts, Jacob Dentes, Manxi Wu, David Shmoys
- **Copyright**: Copyright © 2023 Sander Aarts, Jacob Dentes, Manxi Wu, David Shmoys (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.16914 (`arXiv:2309.16914v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

Every declaration lives inside `namespace Papers.arxiv_2309_16914`, exported via
`Papers/arxiv_2309_16914/`. Cooperative cost-sharing games, core feasibility, approximate
cores, cross-monotonic cost-sharing schemes, and Moulin's group-strategyproof mechanism reuse
`CslibFrontier.GameTheory.Cooperative.Basic` (`Cslib.GameTheory.CostSharingGame`, `IsCoreFeasible`,
`InApproxCore`) and `CslibFrontier.GameTheory.Cooperative.MoulinCostSharing`
(`Cslib.GameTheory.CostSharingScheme`, `IsCrossMonotone`, `IsBudgetBalanced`, `moulinMechanism`,
`moulinMechanism_isGroupStrategyproof`).

- `Papers/arxiv_2309_16914/Defs.lean`: Covering integer programs (`CIPInstance`), feasibility and
  optimal coalition cost `minCost`, canonical `toCostSharingGame`, residual requirements
  `residualReq` and contributions `residualContrib`, validity and equivalence of knapsack-cover
  inequalities (`isFeasibleFor_iff_kc`), strengthened `(KC-LP)` / `(KC-DP)` formulations and weak
  duality (`kcDualObj_le_primalObj`), and sparsity parameters `colSparsityOn`, `colSparsity` (`Δ`),
  and `rowSparsity` (`Γ`).
- `Papers/arxiv_2309_16914/CoreCostShares.lean`: **Theorem 1** (`thm:dual_cost_shares`),
  **Corollary 1** (price-of-fair-sharing and `(1 / α)`-core recovery), the Carr et al. unbounded
  natural-LP integrality gap instance (`carrGapInstance`), the binary-input Set Cover LP/dual
  reduction (`binaryCIP_isKCPrimalFeasible_iff`, `binaryCIP_kcDual_reduces_to_setCoverDP`,
  `binaryCIP_setCoverDP_lifts_to_kcDual`), and the Appendix A LoRaWAN log-probability reduction
  (`lorawan_packet_error_iff_cip_cover`).
- `Papers/arxiv_2309_16914/MinCostKnapsack.lean`: **Algorithm 2** (`alg:primal-dual-ks`,
  `minCostKnapsackPD`), relational specification `KnapsackPDReach` covering every valid
  tie-breaking rule, **Theorem 3** (`thm:carnes_shmoys`, Carnes and Shmoys 2008 factor-`2`
  guarantee proved directly under standard Lean axioms), and exactness for binary contributions with
  natural-number requirements (`minCostKnapsackPD_exact_of_binary_nat`).
- `Papers/arxiv_2309_16914/CrossMonotone.lean`: **Algorithm 1** (`alg:cross-monotone`,
  `crossMonotoneFacilities`, `crossMonotoneDual`, `crossMonotoneScheme`), **Theorem 2**
  (`crossMonotone_theorem2`), Moulin group-strategyproofness (`crossMonotoneMoulin_properties`),
  factor-`2` refinement remarks (`crossMonotoneScheme_costRecovery_binary_nat`,
  `crossMonotoneScheme_costRecovery_doubleSelected`), non-degenerate 3-facility 2-user witness
  (`witnessCIP_joint_nonvacuity`), and formalization-note counterexamples.

## Main Results

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2309_16914.*`) |
| :--- | :--- |
| CIP `(1)` (`main.tex:158-162`) & core game (`main.tex:171-184`) | `CIPInstance`, `CIPInstance.minCost`, `CIPInstance.toCostSharingGame` |
| Carr et al. natural-LP gap (`main.tex:203`) | `carrGapInstance`, `carrGapInstance_minCost`, `carrGapInstance_naturalLP`, `carrGapInstance_kcLP_ge_one` |
| KC inequalities, `(KC-LP)`, `(KC-DP)` (`main.tex:206-228`) | `CIPInstance.isFeasibleFor_iff_kc`, `CIPInstance.IsKCPrimalFeasible`, `CIPInstance.IsKCDualFeasible`, `CIPInstance.kcDualObj_le_primalObj` |
| **Theorem 1** (`thm:dual_cost_shares`, `main.tex:242-250`) | `CIPInstance.dualFeasible_inducedCostShares_core` |
| **Corollary 1** (`main.tex:252-258`) | `CIPInstance.kcApprox_costRecovery`, `CIPInstance.kcApprox_inApproxCore` |
| Binary CIP / Set Cover LP reduction (`main.tex:295`) | `CIPInstance.binaryCIP_isKCPrimalFeasible_iff`, `CIPInstance.binaryCIP_kcDual_reduces_to_setCoverDP`, `CIPInstance.binaryCIP_setCoverDP_lifts_to_kcDual` |
| **Algorithm 1** (`alg:cross-monotone`, `main.tex:440-453`) | `CIPInstance.crossMonotoneFacilities`, `CIPInstance.crossMonotoneDual`, `CIPInstance.crossMonotoneScheme` |
| **Theorem 2** (`main.tex:433-435`) & Moulin GSP (`main.tex:422`) | `CIPInstance.crossMonotone_theorem2`, `CIPInstance.crossMonotoneScheme_isBudgetBalanced`, `CIPInstance.crossMonotoneMoulin_properties` |
| **Algorithm 2** (`alg:primal-dual-ks`, `main.tex:469-483`) & **Theorem 3** (`thm:carnes_shmoys`, `main.tex:458-464`) | `CIPInstance.KnapsackPDReach`, `CIPInstance.KnapsackPDReach.carnes_shmoys_two_approx`, `CIPInstance.minCostKnapsackPD`, `CIPInstance.minCostKnapsackPD_two_approx` |
| Factor-`2` refinement remarks (`main.tex:506-508`) | `CIPInstance.crossMonotoneScheme_costRecovery_binary_nat`, `CIPInstance.crossMonotoneScheme_costRecovery_doubleSelected` |
| Appendix A LoRaWAN log reduction (`main.tex:600-608`) | `lorawan_packet_error_iff_cip_cover` |

## Formalization Notes

All references below cite the staged source `main.tex`
(`arXiv:2309.16914`).

1. **Cost-share assignment in Algorithm 1 (`main.tex:450`)**: Line 450 of Algorithm 1 prints
   `ξ_j(U) ← (1 / (2 Δ)) ∑_{S ⊆ F} y^S_j` after line 447 already sets `y_j ← y'_j / Δ`. By
   contrast, Theorem 1 (`eq:cost-shares`, `main.tex:247`) and the proof of Theorem 2
   (`main.tex:488-504`) define the induced cost-shares as
   `ξ_j(U) = ∑_{S ⊆ F} r^S_j y^S_j = (1 / Δ(U)) ∑_{S ⊆ F} r^S_j y'^S_j`. Evaluating the literal
   line 450 formula (`CIPInstance.alg1LiteralShare`) omits the residual requirements `r^S_j` and
   divides by `2 Δ` a second time, which can violate both cost recovery and the core property:
   - `Papers.arxiv_2309_16914.counterexample_alg1_literal_line450_costRecovery` shows on a
     1-facility, 1-user CIP (`c_0 = r_0 = a_{0,0} = 10`, `Δ = 1`) that the literal line 450
     expression gives `1 / 2 < 5 = (1 / (2 Δ)) c(X)`.
   - `Papers.arxiv_2309_16914.counterexample_alg1_literal_line450_core` shows on a 1-facility,
     1-user CIP (`c_0 = 1`, `r_0 = a_{0,0} = 1 / 10`, `Δ = 1`) that the literal line 450
     expression gives `5 > 1 = c*_{0}`, violating the core property.
   Our formalization implements Algorithm 1 with the proof's intended induced cost-share formula
   `ξ_j(S) = ∑_{T ⊆ F} r^T_j y^T_j = (1 / Δ(S)) ∑_{T ⊆ F} r^T_j y'^T_j` (matching `main.tex:247`
   and `main.tex:488-504`), for which Theorem 2 (`crossMonotone_theorem2`) and Moulin
   group-strategyproofness (`crossMonotoneMoulin_properties`) hold in full.

2. **Notational conventions in Algorithm 1, Algorithm 2, and Theorem 2**:
   - In Algorithm 2 (`main.tex:477`), the tightness sum `∑_{S ⊆ F - {i}} a^X_{ij} y^X_j = c_i`
     refers to the single-user `(KC-DP)` constraint `∑_{S ⊆ F \ {i}} a^S_{ij} y^S_j = c_i`
     (`main.tex:226`), with `S` as the summation index.
   - In Theorem 2 (`main.tex:434`), Algorithm 1 (`main.tex:444, 449`), and the proof
     (`main.tex:493, 499`), the symbols `U`, `J`, and `𝒰` are used interchangeably for the active
     coalition; our formalization parameterizes Algorithm 1 explicitly by an arbitrary coalition
     `S : Finset U` with coalition column sparsity `Δ(S) = I.colSparsityOn S` (as used in the
     cross-monotonicity argument at `main.tex:488`) and derives both the sharper `1 / (2 Δ(S))`
     bound and the global `1 / (2 Δ)` bound.

3. **Integrality of requirements in the binary-contribution exactness remark (`main.tex:506`)**:
   The closing remark notes that when contributions `A` are binary, Algorithm 2 is exact and yields
   cost-recovery ratio `1 / Δ` (referencing the integer multi-set multi-cover setting). This
   exactness holds when requirements are natural numbers (`minCostKnapsackPD_exact_of_binary_nat`
   and `crossMonotoneScheme_costRecovery_binary_nat`), but can fail for non-integer requirements:
   `Papers.arxiv_2309_16914.counterexample_binary_fractional_req_not_exact` exhibits a
   2-facility, 1-user instance with `a_{0,0} = a_{1,0} = 1`, `c_0 = c_1 = 1`, and `r_0 = 3 / 2`
   where Algorithm 2 incurs cost `2` while its `(KC-DP)` dual objective is `3 / 2 < 2`.

# Minimum Weight Random Graphs with Edge Constraints (`arXiv:2301.04800`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Minimum Weight Random Graphs with Edge Constraints* (`arXiv:2301.04800`) by Ghurumuruhan Ganesan, formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s.

## Source & Attribution

- **Title**: *Minimum Weight Random Graphs with Edge Constraints*
- **Author(s)**: Ghurumuruhan Ganesan
- **Copyright**: Copyright © 2023 Ghurumuruhan Ganesan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04800 (`arXiv:2301.04800v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` and `formalization.yaml` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Scope & Intended-Domain Witnesses

All definitions, lemmas, propositions, theorems, corollaries, and remarks from Sections 2 and 3 of `main.tex` (`arXiv:2301.04800`) are formalized inside `namespace Papers.arxiv_2301_04800` using canonical `Mathlib`, `TauCeti`, and `PaperLib` types (`SimpleGraph`, `SimpleGraph.intLatticeGraph`, `MeasureTheory.Measure.pi`, `MeasureTheory.Measure.infinitePi`, `ProbabilityTheory.variance`, `ProbabilityTheory.cdf`, `ProbabilityTheory.iIndepFun`). Uniform square integrability in Section 3 is formulated via extended-real Lebesgue integration (`∫⁻` and `⨆` in `ℝ≥0∞`) so the supremum and integrability conditions are completely free of real-valued totalization degeneracies.

Non-vacuity and joint hypothesis consistency are verified in Lean on concrete intended-domain models:
- **Section 2 (Complete graph $K_n$)**: `powerLawProductMeasure n` and `powerLawEdgeWeight α` (`u ↦ u ^ α` on independent `Uniform[0, 1]` edge weights) jointly satisfy every hypothesis of the power-law tree theorems (`exists_powerLawEdgeWeight_minWeightTree_bounds` and `exists_powerLawEdgeWeight_minWeightTree_concrete_witness`).
- **Section 3 (Integer lattice $\mathbb{Z}^d$)**: `nonIidLatticeMeasure d hd` and `nonIidPassageTime d` (an infinite product measure with inhomogeneous marginals `Uniform[2, 3]` on `horizEdge d hd 0` and `Uniform[1, 2]` elsewhere, proven `¬ IdentDistrib` in `not_identDistrib_nonIidPassageTime`) jointly satisfy all standing, uniform square integrability, and $L^3$ moment hypotheses of Theorem 1 (`nonIidLattice_thm1_bounds`).

## Module Structure & Source Correspondence

| Module | Source Section / Labels | Key Declarations (`Papers.arxiv_2301_04800.*`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2301_04800/` | Umbrella export | Publicly re-exports all 8 modules |
| `PivotalVariance.lean` | `std_dev_up`, Kesten pivotal-edge variance, `var_xy` | `variance_le_sum_integral_posPart_update_sub_pi`, `minWeightSum`, `argMinWeightSum`, `variance_minWeightSum_le_of_iIndepFun`, `variance_minWeightSum_le_card`, `measureReal_sum_gt_mul_one_add_le_exp_of_iIndepFun`, `variance_add_le_two_mul` |
| `Trees.lean` | Section 2 (`sec_mst`), `min_weight_tree`, `yj_def`, `mst_z`, `yj_exp_one` | `completeTreeEdgeSets`, `treeWeight`, `minWeightTree`, `le_minWeightTree_of_card_lt`, `minWeightOutside`, `greedyStepWeight`, `minWeightTree_le_sum_greedyStepWeight`, `greedyPrefixFactor` |
| `TreeDeviation.lean` | Section 2: Lemma `yj_lem` (`eyj_est_lem`, `eyj_est_lem2`), Theorem `mst_thm` (`mst_dev`) | `exists_integral_minWeightOutside_bounds`, `exists_integral_exp_mul_minWeightOutside_le`, `variance_minWeightTree_le`, `exists_minWeightTree_deviation_bounds`, `powerLawProductMeasure`, `exists_powerLawEdgeWeight_minWeightTree_bounds` |
| `TreeConcentration.lean` | Section 2: scaled variance & convergence in probability for $\alpha < 1/2$ | `variance_minWeightTree_div_le`, `tendsto_measureReal_minWeightTree_sub_expectation_div`, `exists_powerLawEdgeWeight_minWeightTree_concrete_witness` |
| `LatticePaths.lean` | Section 3 (`sec_cons_path`): paths, $T_n(k)$, $T_n$, $T_{m,n}$, $(2d)^r$ bound, subadditivity | `axisTarget`, `horizEdge`, `walkPassageTime`, `rootedPathFinset`, `card_rootedPathFinset_le`, `constrainedPassageTime`, `unconstrainedPassageTime`, `axisPassageTime`, `tendsto_constrainedPassageTime_atTop`, `abs_unconstrainedPassageTime_sub_le` |
| `LatticePassage.lean` | Section 3: Theorem `thm1`(a) (`bama`, `thmoo_one`, `thmoo_two`) & `thm1`(b) part 1 | `ae_forall_pos_of_tendsto_iSup_le`, `exists_walkPassageTime_le_exp_dim`, `exists_rootedPath_lower_tail_le_exp`, `measureReal_horizSum_ge_two_mul_le`, `exists_variance_constrainedPassageTime_le`, `exists_passageTime_linear_bounds`, `exists_measureReal_unconstrained_ne_constrained_le` |
| `LatticeAsymptotics.lean` | Section 3: Theorem `thm1`(b) part 2 | `tendsto_constrainedPassageTime_sub_expectation_div_ae`, `tendsto_integral_abs_constrainedPassageTime_sub_div`, `tendsto_constrainedPassageTime_sub_unconstrainedPassageTime_div_ae`, `tendsto_unconstrainedPassageTime_sub_expectation_div_ae_of_constraint`, `tendsto_unconstrainedPassageTime_sub_expectation_div_ae` |
| `LatticeVariance.lean` | Section 3: Theorem `thm1`(c) (`var_t`, `etu`, `eq_zn3`, `ondra`, `renda`), Remark | `bddAbove_sq_of_usi`, `tendsto_variance_unconstrainedPassageTime_div`, `exists_variance_unconstrainedPassageTime_le`, `usi_of_memLp_rpow_bddAbove`, `tendsto_iSup_le_iff_ae_pos_of_identDistrib`, `usi_and_pos_of_identDistrib`, `nonIidLatticeMeasure`, `not_identDistrib_nonIidPassageTime`, `nonIidLattice_thm1_bounds` |

# Formalization of `arxiv-2312.00994` — *A New Upper Bound For the Growth Factor in Gaussian Elimination with Complete Pivoting*

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Ankit Bisain, Alan Edelman, and John Urschel, *A New Upper Bound For the Growth Factor in Gaussian Elimination with Complete Pivoting* ([arXiv:2312.00994](https://arxiv.org/abs/2312.00994))
- **Source**: `main.tex`
- **Package modules**: [`Papers/arxiv_2312_00994/`](Papers/arxiv_2312_00994/) (`Papers.arxiv_2312_00994`)
- **Dependencies & axiom disclosure**:
  - Built over `Mathlib`, `TauCeti`, and `PaperLib.Analysis.Matrix.SingularValueDet` (no cross-paper imports).
  - **Megatheorems used (`0`)**: None.
  - **Open conjectures assumed (`0`)**: None.
  - **Foundation**: standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); zero `sorry`s and zero custom axioms.

## Formalization Notes

None.

## Source & Attribution

- **Title**: *A New Upper Bound For the Growth Factor in Gaussian Elimination with Complete Pivoting*
- **Author(s)**: Ankit Bisain, Alan Edelman, and John Urschel
- **Source**: [https://arxiv.org/abs/2312.00994](https://arxiv.org/abs/2312.00994) (latest arXiv record: [`arXiv:2312.00994v4`](https://arxiv.org/abs/2312.00994v4), 2025-02-01); DOI: [10.1112/blms.70034](https://doi.org/10.1112/blms.70034); Journal reference: *Bulletin of the London Mathematical Society* (published 2025-02-26)
- **Copyright**: Copyright © 2023–2025 Ankit Bisain, Alan Edelman, and John Urschel (retained by the original authors under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2312_00994/` and `Papers/arxiv-2312.00994/**/*.lean`) and accompanying `README.md` files are a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Architectural Highlights

1. **Reusable Matrix Analysis (`PaperLib.Analysis.Matrix.SingularValueDet`)**:
   - Proves the multiplicative rearrangement inequality (`Matrix.prod_add_perm_le_prod_add_rev`), the Li–Mathias / Bhatia singular-value determinant inequality `‖(A + B).det‖ ≤ ∏ i, (σ_i(A) + σ_{i.rev}(B))` (`Matrix.norm_det_add_le_prod_singularValues_add_rev`) via unitary-group compactness and Jacobi's determinant derivative, the generalized Hadamard inequality for low-rank perturbations (`Matrix.norm_det_add_le_of_frobenius_norm_le_of_rank_le`), and both classical Hadamard determinant corollaries (`Matrix.norm_det_le_frobenius_div_sqrt_pow`, `Matrix.norm_det_le_rpow_mul_pow_of_norm_apply_le`).
2. **Exact Complete-Pivoting Gaussian Elimination & Day–Peterson Reduction (`CompletePivoting.lean`)**:
   - Models `Papers.arxiv_2312_00994.geIterate` (`A^{(k)}`), `Papers.arxiv_2312_00994.IsCompletelyPivoted`, `Papers.arxiv_2312_00994.geGrowthFactor` (`g(A)`), and `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor` (`g_n(𝕜)` for `[RCLike 𝕜]`, covering both `ℝ` and `ℂ`), proves complete-pivoting permutation existence (`Papers.arxiv_2312_00994.exists_perm_isCompletelyPivoted`), the pivot-product determinant identity (`Papers.arxiv_2312_00994.IsCompletelyPivoted.norm_det_geIterate_eq_prod_pivotMag`), the Schur-complement semigroup law (`Papers.arxiv_2312_00994.geIterate_eq_schurComplement_geIterate`), and Day–Peterson reduction (`Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_le_of_firstPivot_max_le`), together with the concrete `2 × 2` witness `Papers.arxiv_2312_00994.growthTwoWitness` attaining growth factor `2`.
3. **Optimization Hierarchy, Continuous Duality, and Main Bound (`WilkinsonLP.lean`, `AsymptoticBound.lean`, `Main.lean`)**:
   - Formalizes Wilkinson's optimization problem and LP (`IsWilkinsonOptFeasible`, `IsWilkinsonLPFeasible`, `wilkinson_lp_le`, `exists_isWilkinsonLPFeasible_eq`), geometric-mean growth (`geomMean_lp_le`, `geomMeanLPBound_le`), the improved optimization problem and LP relaxation (`IsImprovedOptFeasible`, `IsImprovedLPFeasible`, `improvedOpt_relaxed_bound`, `improvedOptVal_mem_Icc`), the continuous duality analysis (`lpInterpFun`, `lpAvgFun`, base case on `(100, 1700]` and inductive contradiction on `(1700, n]`), Wilkinson's 1961 bounds, and the main theorem `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_le` (`g_n(ℂ) ≤ n ^ (log n / (2 * (2 + (2 - √2) * log 2)) + 91 / 100)` for all `n : ℕ`, plus `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_real_le` and `Papers.arxiv_2312_00994.growthTwoWitness_nonvacuity`).

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Primary Lean Module(s) | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1, Eq. (1.1) (`eqn:block_def`), $g(A)$, $g_n(\mathbb{R})$, $g_n(\mathbb{C})$ | `CompletePivoting.lean` | `Papers.arxiv_2312_00994.maxEntryNorm`, `Papers.arxiv_2312_00994.geIterate`, `Papers.arxiv_2312_00994.IsCompletelyPivoted`, `Papers.arxiv_2312_00994.geGrowthFactor`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor`, `Papers.arxiv_2312_00994.exists_perm_isCompletelyPivoted`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_real_le_complex` |
| Sec. 1.1, Eq. (1.2) (`eqn:wilk`) | `WilkinsonLP.lean`, `Main.lean` | `Papers.arxiv_2312_00994.exp_wilkinsonLPBound_eq`, `Papers.arxiv_2312_00994.exp_wilkinsonLPBound_le`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_le_wilkinson_exact`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_le_wilkinson`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_real_le_wilkinson` |
| Sec. 1.2, Theorem 1.1 (`thm:main`) | `Main.lean` | `Papers.arxiv_2312_00994.IsCompletelyPivoted.geGrowthFactor_le`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_le`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_real_le`, `Papers.arxiv_2312_00994.growthTwoWitness_nonvacuity` |
| Sec. 1.3, Day–Peterson reduction | `CompletePivoting.lean` | `Papers.arxiv_2312_00994.IsCompletelyPivoted.leadingBlock`, `Papers.arxiv_2312_00994.IsCompletelyPivoted.exists_leadingBlock_max_first_pivot`, `Papers.arxiv_2312_00994.maxCompletePivotingGrowthFactor_le_of_firstPivot_max_le` |
| Sec. 2, `ineq:wilk_const`, `prog:wilko`, `prog:wilkl` | `CompletePivoting.lean`, `WilkinsonLP.lean`, `Main.lean` | `Papers.arxiv_2312_00994.IsCompletelyPivoted.norm_det_geIterate_eq_prod_pivotMag`, `Papers.arxiv_2312_00994.IsWilkinsonOptFeasible`, `Papers.arxiv_2312_00994.IsWilkinsonLPFeasible`, `Papers.arxiv_2312_00994.wilkinson_lp_le`, `Papers.arxiv_2312_00994.exists_isWilkinsonLPFeasible_eq`, `Papers.arxiv_2312_00994.IsCompletelyPivoted.pivotSeq_isWilkinsonOptFeasible` |
| Sec. 2, `prog:geomean`, `ineq:avg_bound` | `WilkinsonLP.lean` | `Papers.arxiv_2312_00994.geomMeanLPBound`, `Papers.arxiv_2312_00994.geomMean_lp_le`, `Papers.arxiv_2312_00994.geomMeanLPBound_le`, `Papers.arxiv_2312_00994.prod_div_rpow_inv_le_of_isWilkinsonOptFeasible` |
| Sec. 3.1, Prop. 3.1 (`prop:sing_bound`) & Lemma 3.2 (`lm:det_bound`) | `PaperLib/Analysis/Matrix/SingularValueDet.lean` | `Matrix.prod_add_perm_le_prod_add_rev`, `Matrix.norm_det_add_le_prod_singularValues_add_rev`, `Matrix.norm_det_add_le_of_frobenius_norm_le_of_rank_le`, `Matrix.norm_det_le_rpow_mul_pow_of_norm_apply_le` |
| Sec. 3.2, `eqn:split`, `ineq:nl`, `prog:improvedo` | `CompletePivoting.lean`, `WilkinsonLP.lean`, `Main.lean` | `Papers.arxiv_2312_00994.geIterate_eq_schurComplement_geIterate`, `Papers.arxiv_2312_00994.exists_orth_split_frobenius_le`, `Papers.arxiv_2312_00994.IsCompletelyPivoted.pivotSeq_improved_ineq`, `Papers.arxiv_2312_00994.IsImprovedOptFeasible`, `Papers.arxiv_2312_00994.IsCompletelyPivoted.pivotSeq_isImprovedOptFeasible` |
| Sec. 3.3, `ineq:r`, `prog:lin`, Prop. 3.3 | `WilkinsonLP.lean` | `Papers.arxiv_2312_00994.rpow_inv_mul_rpow_inv_le_sqrt_two`, `Papers.arxiv_2312_00994.one_add_two_div_sqrt_eleven_rpow_le`, `Papers.arxiv_2312_00994.improvedOpt_relaxed_bound`, `Papers.arxiv_2312_00994.IsImprovedLPFeasible`, `Papers.arxiv_2312_00994.isImprovedLPFeasible_log_of_isImprovedOptFeasible`, `Papers.arxiv_2312_00994.improvedOptVal_mem_Icc` |
| Sec. 4.1 (`sub:tight`) | `WilkinsonLP.lean` | `Papers.arxiv_2312_00994.asymptotic_const_at_sqrt_two_sub_one` |
| Sec. 4.2–4.4, `ineq:f`, Lemma 4.1 (`claim`), `sec:lpbound` | `AsymptoticBound.lean`, `Main.lean` | `Papers.arxiv_2312_00994.improvedAlpha`, `Papers.arxiv_2312_00994.improvedBeta`, `Papers.arxiv_2312_00994.lpInterpFun`, `Papers.arxiv_2312_00994.lpAvgFun`, `Papers.arxiv_2312_00994.lpAvgFun_ceil_le_of_isImprovedLPFeasible`, `Papers.arxiv_2312_00994.lpAvgFun_gt_of_mem_Ioc_base`, `Papers.arxiv_2312_00994.lpAvgFun_gt_of_mem_Ioc`, `Papers.arxiv_2312_00994.claim_of_forall_isImprovedLPFeasible`, `Papers.arxiv_2312_00994.improvedLP_diff_le_of_le_first`, `Papers.arxiv_2312_00994.improvedLP_diff_le`, `Papers.arxiv_2312_00994.improvedLPVal_le` |

## Module Breakdown

| Scope | Module |
|:--- |:--- |
| Reusable library | `PaperLib/Analysis/Matrix/SingularValueDet.lean` |
| Paper formalization | `Papers/arxiv-2312.00994/CompletePivoting.lean` |
| Paper formalization | `Papers/arxiv-2312.00994/WilkinsonLP.lean` |
| Paper formalization | `Papers/arxiv-2312.00994/AsymptoticBound.lean` |
| Paper formalization | `Papers/arxiv-2312.00994/Main.lean` |
| Paper umbrella | `Papers/arxiv_2312_00994/` |

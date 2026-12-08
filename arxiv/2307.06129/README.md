# Channel Estimation for Beyond Diagonal Reconfigurable Intelligent Surfaces with Group-Connected Architectures

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hongyu Li, Yumeng Zhang, and Bruno Clerckx, *Channel Estimation for Beyond Diagonal Reconfigurable Intelligent Surfaces with Group-Connected Architectures* (`arXiv:2307.06129v3`).

## Formalization Notes

None.

All compiled definitions, equations `(1)`–`(13)`, Remark 1, Lemma 1, Lemma 2, and Theorem 1 in `V5.tex` (`arXiv:2307.06129v3`) hold as stated under the standing system model assumptions (`N ≥ 1`, `G ≥ 1`, `\bar{M} ≥ 1`, `P_\mathrm{u} > 0`, `\widehat{\sigma}^2 ≥ 0`, full row rank `\mathsf{rank}(\widehat{\mathbf{\Phi}}) = G \bar{M}^2`).

## Source & Attribution

- **Title**: *Channel Estimation for Beyond Diagonal Reconfigurable Intelligent Surfaces with Group-Connected Architectures*
- **Author(s)**: Hongyu Li, Yumeng Zhang, Bruno Clerckx
- **Copyright**: Copyright © 2023 Hongyu Li, Yumeng Zhang, Bruno Clerckx (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.06129 (`arXiv:2307.06129v3`); arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2307_06129` and are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

- **Covered**: All analytical constructions, signal models, estimators, optimization problems, lemmas, theorems, concrete DFT/Hadamard instantiations, and scaling analyses in Sections I–III (`V5.tex`, equations `(1)`–`(13)`, Remark 1, Lemma 1, Lemma 2, and Theorem 1), together with the analytical MSE monotonicity properties noted in Section IV.
- **Boundary**: The numerical Monte Carlo simulation plots in Section IV (`Fig. 2`) are empirical figures rather than formal theorems; their underlying analytical guarantees (DFT/Hadamard MSE optimality and monotonicity in group size $\bar{M}$ and transmit power $P_\mathrm{u}$) are formalized in `OptimalPattern.lean`.

## Module Map

- [`Papers/arxiv_2307_06129/`](Papers/arxiv_2307_06129/): Umbrella module re-exporting all formalization leaves.
- [`SystemModel.lean`](Papers/arxiv_2307_06129/SystemModel.lean): Column-stacking vectorization (`vecFin`) and inverse reshaping (`unvecFin`), group-connected BD-RIS block-diagonal scattering matrix (`groupBlockDiag`, `IsGroupUnitary`), Kronecker cascaded channel decomposition `(1)` (`cascadedChannelBlock`, `cascadedChannel`, `uplinkChannel_eq_cascadedChannel_mulVec`), Phase 2 downlink beamforming objective `(2)` (`downlinkPowerObjective`), TDD channel reciprocity (Remark 1, `downlinkChannel_eq_cascadedChannel_reciprocity`), and training pattern block extraction (`extractTimeGroupBlock`, `assembleTrainingPattern`, `IsGroupUnitaryCols`).
- [`LeastSquaresMSE.lean`](Papers/arxiv_2307_06129/LeastSquaresMSE.lean): Uplink pilot reception model `(3)` (`uplinkReceivedSlot`, `uplinkReceivedMatrix`), invariance of Gram matrix, rank, and groupwise unitarity under unit-modulus pilot symbols $|x_t| = 1$ (`scaleTrainingCols`), full row rank and closed-form Moore–Penrose pseudoinverse `(4)` (`lsChannelEstimate`, `lsChannelEstimate_eq_pinv`), i.i.d. proper complex Gaussian noise model $\mathbf{n}_t \sim \mathcal{CN}(\mathbf{0}, \widehat{\sigma}^2 \mathbf{I}_N)$ (`uplinkNoiseMeasure`) and exact expected squared Frobenius error `(5)` (`expected_lsEstimationErrorSq`), and feasibility/objective of Problem `(6)` (`IsTrainingFeasible`, `lsMSE`).
- [`LowerBoundAndDecoupling.lean`](Papers/arxiv_2307_06129/LowerBoundAndDecoupling.lean): Positive-definiteness of $\widehat{\mathbf{\Phi}}\widehat{\mathbf{\Phi}}^H$, Schur-complement inverse-diagonal bound `(7)` (`sum_inv_re_diag_le_re_trace_inv`), harmonic–arithmetic mean inequality `(8)` (`card_sq_div_sum_le_sum_inv`), **Lemma 1** trace-inverse lower bound $\mathsf{tr}((\widehat{\mathbf{\Phi}}\widehat{\mathbf{\Phi}}^H)^{-1}) \ge \bar{M}$ and equality characterization $\widehat{\mathbf{\Phi}}\widehat{\mathbf{\Phi}}^H = \widehat{\mathbf{\Phi}}^H\widehat{\mathbf{\Phi}} = M\mathbf{I}$ (`lemma_one_trace_inv_lower_bound`, `lemma_one_equality_achieved`), feasibility problems `(9)`, `(11)`, `(12)` (`IsOptimalTrainingMatrix`, `IsGroupFactor`, `IsInnerPattern`), equivalence of `(11)` with complex Hadamard matrices (`isGroupFactor_iff_isHadamard`), and **Lemma 2** Kronecker decoupling $\widehat{\mathbf{\Phi}} = \mathbf{X} \otimes \bar{\mathbf{\Phi}}$ (`kroneckerTrainingDesign`, `lemma_two_kronecker_decoupling`).
- [`OptimalPattern.lean`](Papers/arxiv_2307_06129/OptimalPattern.lean): Circular vector shift (`circShiftVec`), **Theorem 1** intra-group pattern construction `(13)` and orthogonality/unitarity proof (`theoremOneCol`, `theoremOnePattern`, `theorem_one_inner_pattern`), end-to-end optimality and inverse-free pseudoinverse simplification $\widehat{\mathbf{\Phi}}^\dagger = \frac{1}{M}\widehat{\mathbf{\Phi}}^H$ (`optimalTrainingDesign_of_groupFactor_and_bases`), explicit DFT and Hadamard instantiations (`dftTrainingDesign`, `hadamardTrainingDesign`), Section III-C pilot overhead $T^\mathrm{min} = G\bar{M}^2$ and minimum MSE $\mathrm{e}_{\widehat{\mathbf{Q}}}^\mathrm{min} = \frac{N\widehat{\sigma}^2}{P_\mathrm{u}}\bar{M}$ scaling and monotonicity (`minPilotOverhead_le_of_eq_total`, `minLsMSE_mono_groupSize`, `minLsMSE_anti_power`), and a concrete non-degenerate intended-domain witness (`exists_optimal_groupConnected_bdRis_design_witness`).
- `## Formalization Notes`: Formalization formalization notes (`None.`).

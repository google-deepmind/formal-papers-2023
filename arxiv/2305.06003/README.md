# On Riccati Contraction in Time-Varying Linear-Quadratic Control (`arXiv:2305.06003v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jintao Sun and Michael Cantoni, *"On Riccati contraction in time-varying linear-quadratic control"* (`arXiv:2305.06003v2`, `root.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All declarations live in `namespace Papers.arxiv_2305_06003` under [`Papers/arxiv_2305_06003/`](Papers/arxiv_2305_06003/).

## Source & Attribution

- **Title**: *On Riccati contraction in time-varying linear-quadratic control*
- **Author(s)**: Jintao Sun, Michael Cantoni
- **Copyright**: Copyright © 2023 Jintao Sun, Michael Cantoni (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.06003 (`arXiv:2305.06003v2`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All mathematical definitions, assumptions, lemmas, propositions, and theorems in Sections 1–4 and Appendices A–D of `root.tex` are formalized without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- In Section 3 (`LiftedSystem`, `LiftedContraction`), both finite-horizon and infinite-horizon (`ENNReal` series and `⨅` optimal value) lifted cost/problem equivalences (Lemmas 3–4) are proved on canonical `Matrix.ltvTrajectory`, `Matrix.ltvLqrCost`, `Matrix.ltvRiccatiValue`, and `Matrix.ltvStateTransition` carriers, together with exact matrix-rank characterizations (`rank_eq_card_iff_surjective_mulVec`, `rank_eq_card_iff_injective_mulVec`, `isUniformlyControllableObservable_iff_rank`), spectral minimum-eigenvalue equivalence (`minEig_eq_inf'_eigenvalues` for `Matrix.minEig`), explicit Woodbury rate formulas (`riccatiContractionRate_eq`, `liftedRiccatiZeta_eq`, `liftedRiccatiEps_eq`), and $d$-step composed strict contraction (`riccatiCompose_strict_contraction`).
- In Section 4 (`NumericalExample`), uniform positive definiteness of $Q_k$ and $R_k$, non-singularity of $A_k$ for all $k \in \mathbb{N}_0$ (`exampleA_isStateMatrixInvertible`), uniform $2$-step controllability and observability for all $t \in \mathbb{N}_0$ (`example_isUniformlyControllableObservable`), lifted and $2$-step composed strict contraction for all $t \in \mathbb{N}_0$ (`example_lifted_strict_contraction`, `example_riccatiCompose_strict_contraction`), $T = 20$ trajectory contraction (`example_trajectory_contraction`), and induced Euclidean $2$-norm non-contraction of $\mathcal{R}_{19}$ (`example_l2_opNorm_noncontraction`) are proved analytically; floating-point simulation plots (Figure 1) are outside symbolic proof scope.

## Section-to-Module Mapping

| Source Section (`root.tex`) | Lean Module | Key Declarations |
|---|---|---|
| Section 1–2: Riemannian metric on $\mathbb{S}_{++}^n$, triangle inequality, weighted geometric mean, invariance under addition | [`RiemannianMetric.lean`](Papers/arxiv_2305_06003/RiemannianMetric.lean) | `riemannianDist`, `riemannianDist_eq_sqrt_sum_sq_log_eigenvalues_mul_inv`, `riemannianDist_triangle`, `riemannianDist_weightedGeometricMean_sub`, `riemannianDist_add_le_of_posSemidef`, `riemannianDist_add_le_of_le_of_smul_le` |
| Section 1–2: Time-varying LQ problem (finite & infinite horizon on `Matrix.ltvTrajectory` / `Matrix.ltvLqrCost`), Riccati operator $\mathcal{R}_k$ (`Matrix.ltvRiccatiValue`), LFT representation (Lemma 1), Bougerol contraction (Proposition 1), 1-step strict contraction (Proposition 2) | [`RiccatiContraction.lean`](Papers/arxiv_2305_06003/RiccatiContraction.lean) | `lqrTimeVaryingInfiniteCost`, `lqrTimeVaryingInfiniteCost_eq_iSup_finiteCost`, `riccatiOp`, `riccatiCompose`, `riccatiOp_eq_lft`, `minEig_eq_inf'_eigenvalues`, `bougerol_riccati_nonexpansive`, `bougerol_riccati_strict_contraction`, `riccatiContractionRate_eq`, `riccatiOp_strict_contraction_of_posDef_surjective`, `example_prop2_strict_contraction_fin_two` |
| Section 3: $d$-step lifted dynamics on `Matrix.ltvStateTransition` (Lemma 2), lifted cost (Lemma 3, finite & infinite horizon), LDU diagonalization and equivalence to standard LQR (Lemma 4, finite & infinite horizon) | [`LiftedSystem.lean`](Papers/arxiv_2305_06003/LiftedSystem.lean) | `isUnit_ltvStateTransition`, `liftedPhi`, `liftedPhi_eq_ltvStateTransition`, `liftedGamma`, `liftedTrajectory_succ`, `liftedXi`, `liftedDelta`, `lqrTimeVaryingFiniteCost_mul_eq_cross`, `lqrTimeVaryingInfiniteCost_eq_cross`, `liftedR`, `liftedQ`, `liftedA`, `liftedB`, `liftedInputEquiv`, `lqrTimeVaryingFiniteCost_mul_eq_lifted`, `lqrTimeVaryingInfiniteCost_eq_lifted`, `iInf_lqrTimeVaryingInfiniteCost_eq_lifted` |
| Section 3: Uniform $d$-step controllability/observability (Assumption 2), $\tilde{Q}_t \succ 0$ (Lemma 5), $\tilde{A}_t$ non-singular (Lemma 6), lifted strict contraction (Theorem 1), composition equivalence (Proposition 3) | [`LiftedContraction.lean`](Papers/arxiv_2305_06003/LiftedContraction.lean) | `IsUniformlyControllableObservable`, `isUniformlyControllableObservable_iff_rank`, `posDef_liftedQ`, `isUnit_liftedA`, `liftedRiccatiOp`, `liftedRiccatiZeta_eq`, `liftedRiccatiEps_eq`, `liftedRiccatiRate`, `liftedRiccatiOp_strict_contraction`, `liftedRiccatiOp_eq_comp`, `riccatiCompose_strict_contraction` |
| Section 4: $2$-state, $1$-input time-varying example ($\alpha = 0.9$, $\omega = 1$), all-$k$ invertibility, all-$t$ $2$-step lifted contraction, $T = 20$ trajectory contraction, and $2$-norm non-contraction at $k = 19$ | [`NumericalExample.lean`](Papers/arxiv_2305_06003/NumericalExample.lean) | `exampleSignal`, `exampleQ`, `exampleR`, `exampleA`, `exampleB`, `exampleQ_posDef`, `exampleR_posDef`, `exampleA_isStateMatrixInvertible`, `example_isUniformlyControllableObservable`, `example_lifted_strict_contraction`, `example_riccatiCompose_strict_contraction`, `example_trajectory_contraction`, `example_l2_opNorm_noncontraction` |

## Formalization Notes

None.

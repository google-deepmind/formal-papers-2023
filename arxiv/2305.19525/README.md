# Lean 4 Formalization: *Discovering New Interpretable Conservation Laws as Sparse Invariants*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Ziming Liu, Patrick Obin Sturm, Saketh Bharadwaj, Sam J. Silva, and Max Tegmark, *Discovering New Interpretable Conservation Laws as Sparse Invariants* (`arXiv:2305.19525v3`, `poincare_application.tex`).

## Source & Attribution

- **Title**: *Discovering New Interpretable Conservation Laws as Sparse Invariants*
- **Author(s)**: Ziming Liu, Patrick Obin Sturm, Saketh Bharadwaj, Sam J. Silva, Max Tegmark
- **Copyright**: Copyright © 2023 Ziming Liu, Patrick Obin Sturm, Saketh Bharadwaj, Sam J. Silva, Max Tegmark (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19525 (`arXiv:2305.19525v3`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv_2305_19525/` and `Papers/arxiv_2305_19525/*.lean` reside inside `namespace Papers.arxiv_2305_19525` and are proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), reusing canonical carriers from `Mathlib` together with:

- `PaperLib.Analysis.Matrix.CompactSVD` (`Matrix.FullSVD`, `Matrix.canonicalFullSVD`, `IsOrderedThinSVD.card_pos_eq_rank`)
- `PaperLib.Dynamics.LotkaVolterra.Basic` (`Dynamics.lotkaVolterraField`)
- `PaperLib.Analysis.ODE.MassAction` (`ODE.MassActionNetwork`, `IsStoichiometricFirstIntegral`, `stoichiometricRank`, `massActionDrift`, `nonneg_along_trajectory_on_Ici`)

The formalization covers all analytical definitions, mathematical claims, conservation proofs, algebraic syzygies, and functional-rank results across Section 2 (`Method`), Section 3 (`Results`), and Appendices A–C (Lotka–Volterra degree sweeps, atmospheric ozone photochemistry, and 2D/3D ideal incompressible fluid-element mechanics). Four compiled-source typographical/algebraic discrepancies (Eq. (6) exponent, Eq. (9) `OH` coefficient, the 2D syzygy sign, and three 3D auxiliary index typos) are refuted with concrete counterexamples and given sharp repairs in [Formalization Notes](#formalization-notes) (`Papers/arxiv_2305_19525/Errata.lean`). Numerical singular-value/simulation plots (Figures 2–10), empirical trajectory variation statistics in Section 3.3 / Appendix B.2, and the heuristic continuum Euler integral glossaries in Appendix C.3 (Eqs. (27) and (32)) reflect empirical experiments or physical analogies rather than formal PDE theorems.

## Module Overview

| Module | Paper Sections | Key Formalized Results |
| :--- | :--- | :--- |
| [`Basic.lean`](Papers/arxiv_2305_19525/Basic.lean) | Section 2 (Eqs. (1)–(5), (7)) | `IsConservedAt`, `IsConservedAlong`, `conserved_along_trajectory`, `hamiltonian_isConservedAlong`, `gradProjMatrix_mulVec_eq_zero_iff`, `finrank_ker_gradProjMatrix_add_rank`, `orthTransform_range_eq`, `exists_min_matL1Norm_orthogonal`, `rank_gradMatrix_cons_comp_le`, `shannonEntropy_nonneg`, `shannonEntropy_le_log`, `shannonEntropy_eq_zero_iff` |
| [`MethodExtensions.lean`](Papers/arxiv_2305_19525/MethodExtensions.lean) | Section 2 (lines 268, 279, 321, 334, 346) | `higherOrderState`, `higherOrderVectorField`, `higherOrderODE_conserved_along_trajectory`, `orthTransform_rank_eq`, `rank_gradMatrix_eq_finrank_span_gradients`, `fderiv_eq_zero_of_eventuallyEq_comp_of_rank_eq`, `greedySortedIndepList_length_eq_rank`, `greedyBasisSelection_isConservedAt` |
| [`LotkaVolterra.lean`](Papers/arxiv_2305_19525/LotkaVolterra.lean) | Sections 2.2, 2.4, 3.1, App. A (Eq. (8)) | `gradProjMatrix_svd_ker_eq_span`, `gradProjMatrix_svd_nullity`, `secondOrderReduction_isConservedAt`, 1D harmonic oscillator (`hoH1`, `hoH2`, `hoTheta_linearIndependent`, `rank_gradMatrix_ho_eq_one_of_ne_zero`), 3-species Lotka–Volterra (`lvField_eq_lotkaVolterraField`, `lvH1_isConservedAlong`, `lvH2_isConservedAlong`, `rank_gradMatrix_lv_eq_two`), explicit sweep `n = 1, 2, 3` (`K = 3, 9, 19`; `M = 1, 2, 4`) |
| [`LotkaVolterraSweep.lean`](Papers/arxiv_2305_19525/LotkaVolterraSweep.lean) | Section 3.1, App. A (`n = 1..6`, `n ≥ 1`) | `lvPolyDeriv_eq_zero_iff_mem_span`, `lvNonConstPolySubspace_finrank` (`K(n) = C(n+3,3) - 1`; `3, 9, 19, 34, 55, 83`), `lvConservedPolySubspace_finrank` (`M(n) = ∑ d ∈ 1..n, (d/3 + 1)`; `1, 2, 4, 6, 8, 11`), `rank_gradMatrix_lvConservedPolySubspace_eq_one` (`n = 1, 2`), `rank_gradMatrix_lvConservedPolySubspace_eq_two` (`n ≥ 3`) |
| [`AtmosphericChemistry.lean`](Papers/arxiv_2305_19525/AtmosphericChemistry.lean) | Section 3.3, App. B (Eqs. (9)–(17)) | `ozoneNetwork`, `ozoneNetwork_massActionDrift_eq`, `ozoneNetwork_stoichiometricRank_eq_nine`, `ker_transpose_ozoneStoichMatrixRing_eq_span` (`{c_C, c_N}`, dim `2`), `cq3Weights_reaction_balance` (8/10 reactions), `cq3Weights_dotProduct_massActionDrift`, `cq3Weights_exact_conservation_of_rate_ratio`, `not_isStoichiometricFirstIntegral_cq3Weights`, `rank_gradMatrix_c_C_c_N_cq3Weights` (`3`), `ozoneH2ONetwork` (`H_H`, `rank_gradMatrix_12` = `4`) |
| [`Fluid2D.lean`](Papers/arxiv_2305_19525/Fluid2D.lean) | Section 3.2, App. C.1.1, C.3.1 (Eqs. (18)–(22), (26)) | `fluid2DField`, `fluid2DA`–`fluid2DG`, `fluid2D_syzygy` (`I * K = -(E * A - L * ω - D * G)`), conservation laws `isConservedAt_fluid2D*`, `inner_gradient_fluid2DE_field`, `fluid2DWitness` (`A = 1, Q = -2, D = 0`), `gradMatrix_fluid2D_rank_eight`, `gradMatrix_fluid2D_with_IK_rank_eight` |
| [`Fluid3DDefs.lean`](Papers/arxiv_2305_19525/Fluid3DDefs.lean) | App. C.1.2, C.3.2 (Eqs. (23)–(25), (28)–(31)) | Phase-space accessors (`p3x`–`p3w`, `pos3D`, `vel3D`), `faceAreaVec`, `velCrossVec`, `fluid3DLambda`, `fluid3DField`, all 16 conserved quantities and auxiliary quantities with `_def`/`_apply` API |
| [`Fluid3D.lean`](Papers/arxiv_2305_19525/Fluid3D.lean) | Section 3.2, App. C.1.2, C.3.2 | Cross/determinant identities (`fluid3DV_eq_matrix_det`, `sum_faceAreaVec_eq_zero`), gradient syzygies (`gradient_fluid3DC4_eq_neg_sum`, `gradient_fluid3D_lcm_syzygy`), conservation of all 16 quantities along `fluid3DField` |
| [`Fluid3DRank.lean`](Papers/arxiv_2305_19525/Fluid3DRank.lean) | Section 3.2, App. C.2.2, C.3.2 (line 865) | `fluid3DAll16`, `fluid3DBasis14`, global rank bound `rank_gradMatrix_fluid3D_all16_le` (`≤ 14`), `fluid3DWitness` (`V = 1, Q = 6, D = 0, w_{cm} = 1/4`), `gradMatrix_fluid3D_rank_fourteen`, `gradMatrix_fluid3D_all16_rank_fourteen` |
| [`Errata.lean`](Papers/arxiv_2305_19525/Errata.lean) | Eqs. (6), (9), App. C.3.1–C.3.2 | Counterexamples (`hoH2Literal_ne_hoH2`, `not_isConservedAt_hoH2Literal`, `cq3LiteralWeights_fails_five_of_last_five`, `not_isConservedAlong_cq3Literal_socal`, `fluid2D_literal_syzygy_false`, `fluid3DOmegaXLiteral_ne_fluid3DOmegaX`, `fluid3DOmegaYLiteral_ne_fluid3DOmegaY`, `fluid3DKzyLiteral_ne_fluid3DKzy`) and sharp repairs |

Package modules: [`Papers/arxiv_2305_19525/`](Papers/arxiv_2305_19525/).

## Verification

Build the full formalization from the repository root with:

```bash
lake build
```

## Formalization Notes

All compiled mathematical statement discrepancies in `poincare_application.tex` (`arXiv:2305.19525v3`) encountered during formalization are documented below, together with verified counterexamples and sharp repairs in `Papers/arxiv_2305_19525/Errata.lean` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Exponent discrepancy in the 1D harmonic oscillator quartic invariant (`poincare_application.tex`, line 331, Eq. (6))

- **Compiled statement**: In Section 2.4 (`Independence`), the expanded form of $H_{\boldsymbol\theta_2} = H_{\boldsymbol\theta_1}^2 = (x^2 + p^2)^2$ is printed as $x^4 + 2x^2p^2 + p^2$ (exponent $2$ instead of $4$ on the last term).
- **Discrepancy & counterexample**: The literal printed expression (`Papers.arxiv_2305_19525.hoH2Literal`) differs from $(x^2 + p^2)^2$ (`Papers.arxiv_2305_19525.hoH2`), as witnessed at $(0, 2)$ by `Papers.arxiv_2305_19525.hoH2Literal_ne_hoH2` ($4 \ne 16$), and is not conserved along the harmonic oscillator vector field `hoVectorField` (`Papers.arxiv_2305_19525.not_isConservedAt_hoH2Literal` at $(1, 1)$, where the directional derivative equals $2 \ne 0$, and `Papers.arxiv_2305_19525.not_isConservedAlong_hoH2Literal`).
- **Repair**: Using the true expansion $x^4 + 2x^2p^2 + p^4$ (`Papers.arxiv_2305_19525.hoH2`), global conservation holds (`Papers.arxiv_2305_19525.hoH2_repaired_isConservedAlong`).

### 2. `OH` coefficient discrepancy in $CQ_3$ (`poincare_application.tex`, lines 432–434, Eq. (9))

- **Compiled statement**: Section 3.3 displays $CQ_3 \approx 6C_{O_3} - 5C_{NO} + C_{NO_2} + 3C_{HCHO} + 9C_{HO_2} + 6C_{HO_2H} + 2C_{OH} + 6C_O + 4C_{HNO_3} - 3C_{CO} - 2.21C_{H_2}$, printing coefficient $2$ on $C_{OH}$ instead of $3$ (compare $\mathbf{B}'$ in Eq. (16), line 553).
- **Discrepancy & counterexample**: With coefficient $2$ on $C_{OH}$ (`Papers.arxiv_2305_19525.cq3LiteralWeights`, `Papers.arxiv_2305_19525.cq3Literal`), reaction balance holds only on reactions `R1`–`R3` (`Papers.arxiv_2305_19525.cq3LiteralWeights_R1_R3_balance`) and fails on all five reactions `R6`–`R10` (`Papers.arxiv_2305_19525.cq3LiteralWeights_fails_five_of_last_five`), contradicting the 8-of-10 reaction balance property stated in Appendix B.3 (line 562). Consequently, `cq3Literal` fails exact conservation whenever $k_9 \ne 0$ (`Papers.arxiv_2305_19525.not_isConservedAt_cq3Literal_of_rate_ne_zero`) and in particular under the Appendix B table rates `socalRates` (`Papers.arxiv_2305_19525.not_isConservedAlong_cq3Literal_socal`, with strict rate positivity verified in `Papers.arxiv_2305_19525.socalRates_hasPosRates`).
- **Repair**: Using coefficient $3$ on $C_{OH}$ (`Papers.arxiv_2305_19525.cq3Weights`, `Papers.arxiv_2305_19525.CQ3`), 8 of 10 reactions balance identically (`Papers.arxiv_2305_19525.cq3Weights_reaction_balance`) and exact dynamical conservation holds whenever $k_5 \ne 0$ and $c_{H_2} = 6 - 12 k_4 / k_5$ (`Papers.arxiv_2305_19525.cq3_repaired_reaction_balance_and_conservation`). (Here 0-based `k 3, k 4, k 8` correspond to 1-based $k_4, k_5, k_9$.)

### 3. Sign discrepancy in the 2D fluid-element algebraic syzygy (`poincare_application.tex`, line 749)

- **Compiled statement**: In Appendix C.3.1, the unnumbered display relates the 9 conserved quantities in Eq. (26) (`lines 730–744`) by $IK = EA - L\omega - DG$.
- **Discrepancy & counterexample**: Under the definitions of $A, D, \omega, L, E, I, K, G$ in Eq. (26), the identity carries the opposite sign on the right-hand side. At the non-degenerate incompressible triangle configuration `Papers.arxiv_2305_19525.fluid2DWitness` ($A = 1 \ne 0$, $Q = -2 \ne 0$, $D = 0$, verified in `Papers.arxiv_2305_19525.fluid2DWitness_nondegenerate_incompressible`), `Papers.arxiv_2305_19525.fluid2D_literal_syzygy_false` proves $IK \ne EA - L\omega - DG$ ($4/3 \ne -4/3$).
- **Repair**: `Papers.arxiv_2305_19525.fluid2D_syzygy` and `Papers.arxiv_2305_19525.fluid2D_repaired_syzygy` establish $IK = -(EA - L\omega - DG)$ everywhere on phase space, preserving functional rank $8$ when $D = 0$ (`Papers.arxiv_2305_19525.rank_gradMatrix_fluid2D_with_IK_le`).

### 4. Index discrepancies in 3D fluid auxiliary definitions (`poincare_application.tex`, lines 835, 836, 851, Eqs. (30)–(31))

- **Compiled statement**: In Appendix C.3.2, line 835 prints $-w_2 A^y_1$ instead of $-w_2 A^y_2$ in $\omega_x$; line 836 prints $-u_2 A^z_1$ instead of $-u_2 A^z_2$ in $\omega_y$; and line 851 prints $K_{zy} = y_1 B^z_1 + y_2 B^z_2 + y_3 B^z_3 + y_4 B^z_4$ (duplicating $K_{yz}$) instead of $\sum_{i=1}^4 z_i B^y_i$.
- **Discrepancy & counterexample**: On the non-degenerate incompressible tetrahedral configuration `Papers.arxiv_2305_19525.fluid3DErrataWitness` ($V = 1 \ne 0$, $Q = 6 \ne 0$, $D = 0$, verified in `Papers.arxiv_2305_19525.fluid3DErrataWitness_nondegenerate_incompressible`), `Papers.arxiv_2305_19525.fluid3DOmegaXLiteral_ne_fluid3DOmegaX` ($2 \ne 1$), `Papers.arxiv_2305_19525.fluid3DOmegaYLiteral_ne_fluid3DOmegaY` ($1 \ne 0$), and `Papers.arxiv_2305_19525.fluid3DKzyLiteral_ne_fluid3DKzy` ($-3 \ne -2$, with `fluid3DKzyLiteral_eq_fluid3DKyz`) show that the literal printed formulas differ from the cyclic definitions.
- **Repair**: `Papers.arxiv_2305_19525.fluid3DOmegaX`, `Papers.arxiv_2305_19525.fluid3DOmegaY`, and `Papers.arxiv_2305_19525.fluid3DKzy` in `Papers/arxiv_2305_19525/Fluid3DDefs.lean` use the cyclic formulas $-w_2 A^y_2$, $-u_2 A^z_2$, and $\sum_{i=1}^4 z_i B^y_i$. None of these three auxiliary quantities enters the 16 conserved quantities or their rank-14 independence.

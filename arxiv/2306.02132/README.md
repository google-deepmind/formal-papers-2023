# Formalization of arXiv:2306.02132v1 — *Formation Control with Unknown Directions and General Coupling Coefficients*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Zhen Li, Yang Tang, Yongqing Fan, and
Tingwen Huang, *Formation Control with Unknown Directions and General Coupling Coefficients*
(`arXiv:2306.02132v1`), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero custom axioms. All Section II, Section III-A, and
appendix results hold as stated, while the unamended large-angle claims of Lemma 6 and Theorem 1 in Section III-B are refuted by explicit
six-agent counterexamples (see `## Formalization Notes`), alongside
repaired small-angle and aligned (`θ = 0`) versions.

## Source & Attribution

- **Title**: Formation Control with Unknown Directions and General Coupling Coefficients
- **Authors**: Zhen Li, Yang Tang, Yongqing Fan, and Tingwen Huang
- **Copyright**: Copyright © 2023 Zhen Li, Yang Tang, Yongqing Fan, and Tingwen Huang (retained under
  the Creative Commons Attribution 4.0 International license)
- **Source**: [arXiv:2306.02132v1](https://arxiv.org/abs/2306.02132) (`arXiv:2306.02132v1`,
  `P2a.tex`, submitted 2023-06-03)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source paper is licensed without warranties of any kind (see
  Section 5 of the CC BY 4.0 legal code at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (including all files in
  `Papers/arxiv_2306_02132/`, `Papers/arxiv_2306_02132/`, and `README.md`) is an
  AI-generated formalization adapted from the source preprint, translating and formalizing its
  mathematical definitions, statements, and proofs in Lean 4, with explicit formalization notes
  and counterexamples documented below. No endorsement by or affiliation with the original authors
  or copyright holders is implied.

## Scope & Reused Foundations

- **Package modules**: [`Papers/arxiv_2306_02132/`](Papers/arxiv_2306_02132/)
  (`Papers.arxiv_2306_02132`)
- **Reused library infrastructure**:
  - `TauCeti.Analysis.Convex.Combination`
  - `PaperLib.Combinatorics.Digraph.WeightedLaplacian`
  - `PaperLib.Geometry.Convex.Polar`
  - `PaperLib.Geometry.Convex.Zonotope`
  - `PaperLib.LinearAlgebra.Matrix.ConsensusProjection`
  - `PaperLib.LinearAlgebra.Matrix.DobrushinSpan`
  - `PaperLib.NumericalAnalysis.MatrixPhi.OneNorm`
- **Scope**: Every definition, proposition, and lemma of Section II, Section III-A, and the
  appendices holds as stated (generalized slightly where extra hypotheses are unnecessary). In
  Section III-B, the unamended large-angle claims of Lemma 6 and Theorem 1 fail for angles near `±π / 2` in `(-π / 2, π / 2]`, as demonstrated by the
  six-agent counterexamples in [`Counterexamples.lean`](Papers/arxiv_2306_02132/Counterexamples.lean);
  [`Convergence.lean`](Papers/arxiv_2306_02132/Convergence.lean) formalizes both the repaired theorems with explicit
  misalignment-distortion rate `Papers.arxiv_2306_02132.effectiveErgodicRate α β ρ` and the
  exact unperturbed theorems for aligned frames (`θ = 0`). Section IV (`s1.eps`, `t1.eps`,
  `t2.eps`, `e1.eps`, `f1.eps` are absent from `arXiv:2306.02132v1`, and the
  simulation angle formula in `P2a.tex:329` tends to `±π / 2`) is witnessed in the repaired
  small-angle regime via the four-agent switching signed-graph square formation witness
  `Papers.arxiv_2306_02132.squareFormation_achieves_desired_shape`.

## Formalization Notes

1. **Large-angle intertwining and convergence (`\label{lemma6}` at `P2a.tex:245` and `\label{theorem1}` at `P2a.tex:263`,
   `P2a.tex:245–301`, `arXiv:2306.02132v1`)**:
   - `\label{lemma6}` states that under the conditions of `\label{lemma5}` (including
     `h_k ∈ (0, 1 / (2N)]` and arbitrary unknown agent rotation angles
     `θ_k^i ∈ (-π / 2, π / 2]`), the step-operator identity
     `(I_{2N} - h_k (L_k^T ⊗ I_2) R_k) E_N = E_N M_k` admits a nonnegative matrix `M_k` with
     `‖M_k‖_1 ≤ 1 - (1 - η) h_k` for `η = 1 - α + 2β < 1` (and phrases the existence of `M_k` as
     an antecedent although `\label{theorem1}` invokes it as a conclusion). In the proof of
     `\label{lemma6}`, the decomposition
     `I_{2N} - h_k (L_k^T ⊗ I_2) R_k = I_{2N} - h_k Λ R_k + h_k Λ S_k^T R_k` applies the aligned
     contraction estimate on `S_k^T P_{\overline{\mathcal{V}}}` without accounting for the
     rotation deviation `R_k - I_{2N}`. When `θ_k ≠ 0`, `R_k - I_{2N}` introduces a nonzero
     off-hyperplane perturbation bounded in `ℓ_1` operator norm by
     `‖L_k^T ⊗ I_2‖_1 ‖R_k - I_{2N}‖_1 ≤ 2(1 - α + β) ρ`, where
     `ρ ≥ max_i (1 - cos θ_k^i + |sin θ_k^i|)`. Without restricting `θ_k` so that the effective
     ergodic rate `(1 - α + 2β) + 2(1 - α + β) ρ` remains below `1`, neither the `ℓ_1`
     contraction bound of `\label{lemma6}` nor the formation convergence of `\label{theorem1}`
     holds across all angles in `(-π / 2, π / 2]`.
   - **Six-agent counterexample (`Counterexamples.lean`)**: For `N = 6` on `Fin 6`, let
     `Papers.arxiv_2306_02132.circulantSixAgentMatrix` have zero diagonal, four cooperative
     weights `1 / 6` per row, and one competitive weight `-1 / 24` per row (`j = i + 5`). With
     `α = 1 / 6` and `β = 1 / 24`, this matrix satisfies
     `Papers.arxiv_2306_02132.IsGeneralCouplingMatrix (1 / 6) (1 / 24)`, both
     `Papers.arxiv_2306_02132.IsStrictNeighborShared` and
     `Papers.arxiv_2306_02132.IsNeighborShared`, cooperative row sums equal to `2 / 3`,
     competitive row sums equal to `-1 / 24`, and
     `1 - outLaplacian ∈ Papers.arxiv_2306_02132.generalStochasticBeta (Fin 6) (1 / 24)`
     (`Papers.arxiv_2306_02132.circulantSixAgentMatrix_standing_assumptions`). Setting
     `θ_k^i = arccos (200 / 10001) ∈ (-π / 2, π / 2)`
     (`Papers.arxiv_2306_02132.pythagoreanMisalignmentAngle`) and `h_k = 1 / 12 = 1 / (2N)`:
     - `Papers.arxiv_2306_02132.unamended_lemma6_counterexample` proves that all hypotheses and
       conclusions of `\label{lemma5}` hold, yet
       `(I_{12} - h_k (L_k^T ⊗ I_2) R_k) *ᵥ Papers.arxiv_2306_02132.liftedDiffHalfVec 0 1 0`
       has exact `ℓ_1` norm `3067469 / 2880288 > 1`, so every intertwining matrix `M` satisfies
       `1 < Matrix.maxColL1Norm M`, refuting the existence of a nonnegative `M_k` with
       `‖M_k‖_1 ≤ 1 - (1 - η) h_k`.
     - `Papers.arxiv_2306_02132.unamended_theorem1_counterexample` initializes
       `p_0^i = (-1)^i • ![1, 0]` with `d = 0`, `hm = hM = 1 / 12`, and `δ = 1 / 144 ∈ (0, 1)`
       satisfying `δ / (1 - η) ≤ hm`. The closed-loop iterates evolve via
       `Papers.arxiv_2306_02132.stepMat = 1 - (7 / 144) • (Papers.arxiv_2306_02132.planarRot θ)ᵀ`
       with per-step squared Euclidean amplification
       `Papers.arxiv_2306_02132.counterexampleGrowthSq = 1 - 14 * (200 / 10001) / 144 + 49 / 144 ^ 2 > 1`,
       so `‖p_k^0 - p_k^1 - d^0 + d^1‖` diverges to `+∞` and fails to converge to `0`.
   - **Repaired and aligned statements (`Convergence.lean`)**:
     `Papers.arxiv_2306_02132.exists_nonneg_matrix_step_intertwining` and
     `Papers.arxiv_2306_02132.formation_exponential_convergence` replace `η` by
     `Papers.arxiv_2306_02132.effectiveErgodicRate α β ρ = (1 - α + 2β) + 2(1 - α + β) ρ`
     under `Papers.arxiv_2306_02132.misalignmentDistortion (θ k) ≤ ρ` (with
     `Papers.arxiv_2306_02132.effectiveErgodicRate α β ρ < 1` in Theorem 1), while
     `Papers.arxiv_2306_02132.exists_nonneg_matrix_step_intertwining_aligned` and
     `Papers.arxiv_2306_02132.formation_exponential_convergence_aligned` establish the
     unperturbed rate `1 - α + 2β` when `θ_k = 0` (`ρ = 0`). The unamended large-angle statements of `\label{lemma6}` and `\label{theorem1}` across arbitrary `θ_k^i ∈ (-π / 2, π / 2]` are omitted (no conditional wrapper theorems are emitted).
2. **Out-Laplacian diagonal sign and in-neighbor orientation (`\label{S21}`,
   `P2a.tex:69`, `arXiv:2306.02132v1`)**:
   Subsection II-A defines `a^{ij} ≠ 0` when `(j, i) ∈ E`, then prints `N^i = {j ∈ V_G | (i, j) ∈ E}`
   and `ℓ^{ii} = -∑_{j ∈ N^i} a^{ij}` alongside `ℓ^{ij} = -a^{ij}` for `i ≠ j`. With `ℓ^{ii} =
   -∑_j a^{ij}`, row sums of `L` would be `-2 ∑_j a^{ij}` rather than `0`, contradicting
   `L_k 1_N = 0_N` (line 127), `I_N - L_k ∈ S_β` (line 131), and `\label{eq5}`–`\label{eq7}`.
   `Preliminaries.lean` follows Subsection II-B consistently via `Matrix.outLaplacian`
   (`ℓ^{ii} = ∑_{j ≠ i} a^{ij}`) and `Papers.arxiv_2306_02132.inNeighborSet`
   (`{j | (j, i) ∈ A.signedEdgeSet}`).
3. **Neighbor sharing (`\label{S21}`, `P2a.tex:69`)**:
   Line 69 defines neighbor sharing with `p ≠ i` and `q ≠ i`
   (`Papers.arxiv_2306_02132.IsStrictNeighborShared`), which would exclude two-agent graphs;
   `Preliminaries.lean` formalizes both `IsStrictNeighborShared` and the standard closed-neighborhood
   condition `Papers.arxiv_2306_02132.IsNeighborShared` (bridged by
   `Papers.arxiv_2306_02132.isNeighborShared_of_strict`), so positive theorems hold even more
   generally while `circulantSixAgentMatrix` satisfies both.
4. **Minor notation discrepancies (`\label{S22}` and `\label{theorem1}`,
   `P2a.tex:119, 264`)**:
   - Line 119 writes `∑_{j ∈ N_k^i} a_k^{ij} ∈ [-β, 0)` for negative weights `a_k^{ij} < 0`, which
     is vacuous when a row has no negative incoming edges (including `β = 0` on line 76 and nodes
     without negative incoming arcs in Section IV).
     `Papers.arxiv_2306_02132.IsGeneralCouplingMatrix` uses `-β ≤ ∑_{j : A i j < 0} A i j`,
     while `Papers.arxiv_2306_02132.IsGeneralCouplingMatrix.sum_neg_mem_Ico` recovers `[-β, 0)`
     whenever `∃ j, A i j < 0`.
   - Line 264 states "$h^m$ and $h^M$ stand for the upper and lower bounds of $h_k$, respectively",
     with the words "upper" and "lower" transposed relative to `h_k ∈ [h^m, h^M]`,
     `h^M ≤ 1 / (2N)`, and `h^m ≥ δ / (1 - η)`.
5. **Section IV example figures and small-angle witness (`P2a.tex:308–341`)**:
   The external `.eps` figures (`s1.eps`, `t1.eps`, `t2.eps`, `e1.eps`, `f1.eps`) are not included
   in `arXiv:2306.02132v1`. Moreover, the simulation angles in `P2a.tex:329`
   (`θ_k^1 → π / 2`) exceed the small-angle regime `effectiveErgodicRate α β ρ < 1` of the repaired
   Theorem 1; accordingly, `Papers.arxiv_2306_02132.squareFormation_achieves_desired_shape`
   instantiates the Section IV square formation (`d`, `p_0`, `h_k = 0.125`, weights `0.2` and
   `-0.08`) with the nonzero time-varying switching topology `switchingFourAgentMatrix` and
   small-angle profile `squareFormationAngles` to provide an intended-domain witness for
   `Papers.arxiv_2306_02132.formation_exponential_convergence`.

## Mathematical Overview

1. **Signed Digraphs, General Stochastic Matrices, and Operator Norms (`Preliminaries.lean`)**:
   - Models signed directed graphs on `Matrix ι ι ℝ` via
     `Papers.arxiv_2306_02132.posEdgeSet`, `Papers.arxiv_2306_02132.negEdgeSet`,
     `Papers.arxiv_2306_02132.signedEdgeSet`, `Papers.arxiv_2306_02132.inNeighborSet`,
     `Papers.arxiv_2306_02132.IsNeighborShared`,
     `Papers.arxiv_2306_02132.IsStrictNeighborShared`, and preconnectedness of the positive
     underlying simple graph `Papers.arxiv_2306_02132.posUndirectedGraph`.
   - Defines `Papers.arxiv_2306_02132.generalStochastic`, the ergodic coefficient
     `Papers.arxiv_2306_02132.ergodicCoeff` (proved equal to `Matrix.dobrushinCoeff`), the
     bounded-negative-part class `Papers.arxiv_2306_02132.generalStochasticBeta` (with
     `Papers.arxiv_2306_02132.generalStochasticBeta ι 0 = rowStochastic ℝ ι`), Dobrushin
     contraction for `1 - A.outLaplacian`
     (`Papers.arxiv_2306_02132.ergodicCoeff_one_sub_outLaplacian_le`), and induced `ℓ_∞` / `ℓ_1`
     operator norms `maxRowL1Norm` and `maxColL1Norm`.
2. **Planar Misalignments, Centering Projection, and Error Dynamics (`Dynamics.lean`)**:
   - Formalizes `SO(2)` misalignment rotations `Papers.arxiv_2306_02132.planarRot`,
     block-diagonal rotation `Papers.arxiv_2306_02132.agentRotBlock`, centering projection
     `Papers.arxiv_2306_02132.formationProj`, and discrete-time error dynamics equations
     `\label{eq1}`–`\label{eq7}` (`Papers.arxiv_2306_02132.formationError_succ_eq`,
     `Papers.arxiv_2306_02132.formationErrorVec_succ_eq`,
     `Papers.arxiv_2306_02132.formationErrorVec_succ_eq_outLaplacian`).
3. **Crosspolytopes and Zero-Sum Hyperplane Sections (`Crosspolytope.lean`)**:
   - Defines `Papers.arxiv_2306_02132.crosspolytope ι` in both `ℓ_1`-norm (`vecNormL1`) and
     `2^N`-halfspace intersection forms (`\label{eq8}`–`\label{eq9}`) and identifies its extreme
     points as `{±e_i}` (`Papers.arxiv_2306_02132.extremePoints_crosspolytope`).
   - Characterizes the zero-sum hyperplane section
     `Papers.arxiv_2306_02132.zeroSumCrosspolytope ι` as the convex hull of half-difference
     vertices `Papers.arxiv_2306_02132.diffHalfVertices ι`, proving its exact extreme-point set
     (`\label{lemma1}`, `Papers.arxiv_2306_02132.extremePoints_zeroSumCrosspolytope`).
4. **Lifted Zero-Sum Crosspolytopes and Polar Duality (`LiftedPolytope.lean`)**:
   - Characterizes the lifted zero-sum section
     `Papers.arxiv_2306_02132.liftedZeroSumCrosspolytope ι` as the convex hull of
     `Papers.arxiv_2306_02132.liftedDiffHalfVertices ι`, proving its exact extreme-point set
     (`\label{lemma2}`, `Papers.arxiv_2306_02132.extremePoints_liftedZeroSumCrosspolytope`)
     and nonnegative dilation membership criteria
     (`Papers.arxiv_2306_02132.mem_smul_liftedZeroSumCrosspolytope_iff`).
   - Defines `Papers.arxiv_2306_02132.dotProductPolar`, establishes
     `Papers.arxiv_2306_02132.dotProductPolar (Papers.arxiv_2306_02132.crosspolytope α) =
     [-1, 1]^α`, and proves `h • P_{2N}^∘ ⊆ P_{2N}` for `h ∈ (0, 1 / (2N)]`
     (`Papers.arxiv_2306_02132.smul_dotProductPolar_crosspolytope_fin_subset`).
5. **Operator-Polytope Contractions and Polar Enclosures (`Contraction.lean`)**:
   - Proves `S^T ⊗ I_2`-invariance of `Papers.arxiv_2306_02132.liftedZeroSumHyperplane`, the
     ergodic `ℓ_1` contraction bound, strict proper inclusion
     `(S_k^T ⊗ I_2) P_{\overline{V}} ⊂ P_{\overline{V}}` under neighbor sharing, and the inclined section identity.
   - Establishes the polar enclosures `R_k P_{\overline{V}} ⊆ R_k P_{2N} ⊆ P_{2N}^∘`, `Λ R_k P_{\overline{V}} ⊆ P_{2N}^∘ ∩ \overline{H}`, and step-size return inclusions `h_k Λ R_k P_{\overline{V}} ⊆
     P_{\overline{V}}` and `h_k Λ S_k^T R_k P_{\overline{V}} ⊆ P_{\overline{V}}`.
6. **Vertex Matrices, Nonnegative Factorizations, and Telescoping Bounds (`VertexMatrix.lean`)**:
   - Formalizes `Papers.arxiv_2306_02132.diffVertexMatrix` (`E_N`) and
     `Papers.arxiv_2306_02132.liftedDiffVertexMatrix` (`\mathcal{E}_N`), pairwise relative error
     extraction (`Papers.arxiv_2306_02132.norm_sub_formationError_le_two_mul`), convex-hull
     nonnegative matrix factorization
     (`Papers.arxiv_2306_02132.exists_nonneg_matrix_mul_liftedDiffVertexMatrix_eq`), and the
     left-product error decay bounds `\label{eq10}`–`\label{eq11}`.
7. **Repaired/Aligned Convergence, Switching Example, and Counterexamples (`Convergence.lean`,
   `Counterexamples.lean`)**:
   - Proves the repaired intertwining factorization
     (`Papers.arxiv_2306_02132.exists_nonneg_matrix_step_intertwining`) and exponential
     convergence (`Papers.arxiv_2306_02132.formation_exponential_convergence`) under
     `Papers.arxiv_2306_02132.misalignmentDistortion` bounds, along with the aligned
     specializations (`θ = 0`) and the four-agent two-mode switching square-formation theorem
     (`Papers.arxiv_2306_02132.squareFormation_achieves_desired_shape`).
   - Exhibits the six-agent circulant signed-graph counterexamples refuting the unamended
     large-angle versions of Lemma 6
     (`Papers.arxiv_2306_02132.unamended_lemma6_counterexample`) and Theorem 1
     (`Papers.arxiv_2306_02132.unamended_theorem1_counterexample`).

## Source-to-Lean Correspondence

| Paper Item (`P2a.tex`) | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Sec. II-A (`\label{S21}`, signed graphs, $\mathbb{S}_\beta$, $\eta(S)$, polar) | `Preliminaries.lean`, `LiftedPolytope.lean` | `Papers.arxiv_2306_02132.posEdgeSet`, `Papers.arxiv_2306_02132.negEdgeSet`, `Papers.arxiv_2306_02132.IsNeighborShared`, `Papers.arxiv_2306_02132.generalStochastic`, `Papers.arxiv_2306_02132.ergodicCoeff`, `Papers.arxiv_2306_02132.generalStochasticBeta`, `Papers.arxiv_2306_02132.dotProductPolar` |
| Sec. II-B (`\label{S22}`, `\label{eq1}`–`\label{eq7}`) | `Dynamics.lean` | `Papers.arxiv_2306_02132.IsGeneralCouplingMatrix`, `Papers.arxiv_2306_02132.planarRot`, `Papers.arxiv_2306_02132.agentRotBlock`, `Papers.arxiv_2306_02132.formationProj`, `Papers.arxiv_2306_02132.forwardDiff`, `Papers.arxiv_2306_02132.sensedMeasurement`, `Papers.arxiv_2306_02132.formationControlInput`, `Papers.arxiv_2306_02132.formationError_succ_eq`, `Papers.arxiv_2306_02132.formationErrorVec_succ_eq` |
| Sec. III-A (`\label{eq8}`–`\label{eq9}`, Prop. 1) | `Crosspolytope.lean` | `vecNormL1`, `Papers.arxiv_2306_02132.crosspolytope`, `Papers.arxiv_2306_02132.signVectors`, `Papers.arxiv_2306_02132.crosspolytope_eq_iInter_signHalfspaces`, `Papers.arxiv_2306_02132.crosspolytope_eq_convexHull`, `Papers.arxiv_2306_02132.extremePoints_crosspolytope` |
| Sec. III-A & App. A–B (Lemmas 1–2) | `Crosspolytope.lean`, `LiftedPolytope.lean` | `Papers.arxiv_2306_02132.zeroSumCrosspolytope`, `Papers.arxiv_2306_02132.diffHalfVertices`, `Papers.arxiv_2306_02132.zeroSumCrosspolytope_eq_convexHull`, `Papers.arxiv_2306_02132.extremePoints_zeroSumCrosspolytope`, `Papers.arxiv_2306_02132.liftedZeroSumCrosspolytope`, `Papers.arxiv_2306_02132.liftedDiffHalfVertices`, `Papers.arxiv_2306_02132.liftedZeroSumCrosspolytope_eq_convexHull`, `Papers.arxiv_2306_02132.extremePoints_liftedZeroSumCrosspolytope` |
| Sec. III-A & App. C–D (Lemmas 3–4) | `Contraction.lean`, `Preliminaries.lean` | `Papers.arxiv_2306_02132.ergodicCoeff_one_sub_outLaplacian_le`, `Papers.arxiv_2306_02132.kroneckerTranspose_image_subset_smul_liftedPolytope`, `Papers.arxiv_2306_02132.kroneckerTranspose_image_liftedPolytope_ssubset`, `Papers.arxiv_2306_02132.vecNormL1_kroneckerTranspose_mulVec_le_one_add_two_mul`, `Papers.arxiv_2306_02132.kroneckerTranspose_image_outLaplacian_eq_inter` |
| Sec. III-A & App. E–G (Props. 2–4 & Lemma 5) | `LiftedPolytope.lean`, `Contraction.lean` | `Papers.arxiv_2306_02132.agentRotBlock_image_subset_polar`, `Papers.arxiv_2306_02132.smul_dotProductPolar_crosspolytope_subset`, `Papers.arxiv_2306_02132.formationProj_mul_agentRotBlock_image_subset`, `Papers.arxiv_2306_02132.smul_formationProj_images_subset_liftedPolytope` |
| Sec. III-B (Vertex matrices & `\label{eq10}`–`\label{eq11}`) | `VertexMatrix.lean` | `Papers.arxiv_2306_02132.OffDiagPair`, `Papers.arxiv_2306_02132.diffVertexMatrix`, `Papers.arxiv_2306_02132.liftedDiffVertexMatrix`, `Papers.arxiv_2306_02132.exists_nonneg_matrix_mul_liftedDiffVertexMatrix_eq`, `Papers.arxiv_2306_02132.leftStepProd`, `Papers.arxiv_2306_02132.formationErrorVec_eq_leftStepProd`, `Papers.arxiv_2306_02132.norm_liftedDiffVertexMatrix_transpose_formationErrorVec_le_prod`, `Papers.arxiv_2306_02132.norm_sub_formationError_le_two_mul` |
| Sec. III-B (Lemma 6 & Thm. 1, repaired & aligned) | `Convergence.lean` | `Papers.arxiv_2306_02132.misalignmentDistortion`, `Papers.arxiv_2306_02132.effectiveErgodicRate`, `Papers.arxiv_2306_02132.exists_nonneg_matrix_step_intertwining`, `Papers.arxiv_2306_02132.exists_nonneg_matrix_step_intertwining_aligned`, `Papers.arxiv_2306_02132.formation_exponential_convergence`, `Papers.arxiv_2306_02132.formation_exponential_convergence_aligned` |
| Sec. III-B (Counterexamples to unamended Lemma 6 & Thm. 1) | `Counterexamples.lean` | `Papers.arxiv_2306_02132.circulantSixAgentMatrix`, `Papers.arxiv_2306_02132.circulantSixAgentMatrix_standing_assumptions`, `Papers.arxiv_2306_02132.pythagoreanMisalignmentAngle`, `Papers.arxiv_2306_02132.unamended_lemma6_counterexample`, `Papers.arxiv_2306_02132.unamended_theorem1_counterexample` |
| Sec. IV (`4`-agent switching square formation, `\label{fig:1}`–`\label{fig:4}`) | `Convergence.lean` | `Papers.arxiv_2306_02132.squareFormationDesired`, `Papers.arxiv_2306_02132.squareFormationInitial`, `Papers.arxiv_2306_02132.switchingFourAgentMatrix`, `Papers.arxiv_2306_02132.squareFormationAngles`, `Papers.arxiv_2306_02132.squareFormationTrajectory`, `Papers.arxiv_2306_02132.squareFormation_achieves_desired_shape` |

## Module Breakdown

| Module | Responsibilities |
| :--- | :--- |
| `Papers/arxiv_2306_02132/Preliminaries.lean` | Signed directed graph sets, neighbor-sharing predicates, coupling-matrix bounds, general stochastic matrices $\mathbb{S}_\beta$, ergodic coefficients, and induced `ℓ_1` / `ℓ_∞` norm bounds |
| `Papers/arxiv_2306_02132/Dynamics.lean` | Planar $\mathrm{SO}(2)$ misalignment rotations, block-diagonal agent rotations, centering projection `formationProj`, and discrete-time formation error dynamics (`\label{eq1}`–`\label{eq7}`) |
| `Papers/arxiv_2306_02132/Crosspolytope.lean` | `ℓ_1` crosspolytope halfspace/convex-hull equivalence (`\label{eq8}`–`\label{eq9}`, Prop. 1) and zero-sum hyperplane section extreme points |
| `Papers/arxiv_2306_02132/LiftedPolytope.lean` | Lifted 2D zero-sum crosspolytope extreme points, dilation membership criteria, and dot-product polar duality |
| `Papers/arxiv_2306_02132/Contraction.lean` | Kronecker ergodic contraction, inclined section identity, polar enclosures, and step-size return inclusions |
| `Papers/arxiv_2306_02132/VertexMatrix.lean` | Vertex difference matrices `E_N` / `\mathcal{E}_N`, nonnegative convex-hull matrix factorizations, and telescoping left-product error bounds (`\label{eq10}`–`\label{eq11}`) |
| `Papers/arxiv_2306_02132/Convergence.lean` | Repaired large-angle and aligned intertwining, exponential formation convergence, and Section IV four-agent switching square formation (`\label{fig:1}`–`\label{fig:4}`) |
| `Papers/arxiv_2306_02132/Counterexamples.lean` | Six-agent circulant signed-graph counterexamples refuting unamended large-angle Lemma 6 and Theorem 1 |
| `Papers/arxiv_2306_02132/` | Root umbrella module re-exporting all eight submodules under `Papers.arxiv_2306_02132` |

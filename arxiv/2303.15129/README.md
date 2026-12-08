# On the Relation of the Frame-Related Operators of Fusion Frame Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2303.15129v1` by Lukas Köhldorfer and Peter Balazs.

## Formalization Notes

Source version formalized: Lukas Köhldorfer and Peter Balazs, *On the relation of the frame-related operators of fusion frame systems*, `arXiv:2303.15129v1` (`main_arxiv.tex`).

### 1. Range Compression vs. Vanishing on $\mathcal{R}(C_V)$ in Corollary 4.12

- **Source location**: Section 4.2, Corollary 4.12 (`\label{structuresB}`, items (1), (2), and (3), `main_arxiv.tex`, lines 861–877).
- **Source statement and proof step**: For a fusion frame system $(V_i, v_i, \varphi^{(i)})_{i \in I}$ with common local frame bounds $A, B > 0$:
  1. Item (1) states in its first sentence that if $S_{v\varphi} = S_V$, then $\bigoplus_{i \in I} (\mathcal{I}_{V_i} - S_{\varphi^{(i)}}) = 0$ on $\mathcal{R}(C_V)$ (and in its second sentence that if $V$ is a fusion Riesz basis, then every $\varphi^{(i)}$ is a Parseval frame).
  2. Item (2) states analogously for $S_{v\varphi} = A \cdot S_V$ that $\bigoplus_{i \in I} (A \cdot \mathcal{I}_{V_i} - S_{\varphi^{(i)}}) = 0$ on $\mathcal{R}(C_V)$ (and if $V$ is a fusion Riesz basis, then every $\varphi^{(i)}$ is $A$-tight).
  3. Item (3) states analogously for positive constants $(A_i)_{i \in I}$ with $W = (V_i, \sqrt{A_i}\,v_i)_{i \in I}$ and $S_{v\varphi} = S_W$ that $\bigoplus_{i \in I} (A_i \cdot \mathcal{I}_{V_i} - S_{\varphi^{(i)}}) = 0$ on $\mathcal{R}(C_V)$ (and if $V$ is a fusion Riesz basis, then every $\varphi^{(i)}$ is $A_i$-tight).

  In lines 870–876, the proof rewrites $S_V - S_{v\varphi} = 0$ as
  $$\left\langle \bigoplus_{i \in I} (\mathcal{I}_{V_i} - S_{\varphi^{(i)}})\, C_V f,\, C_V f \right\rangle = 0 \qquad (\forall f \in \mathcal{H})$$
  and invokes self-adjointness of $T = \bigoplus_{i \in I} (\mathcal{I}_{V_i} - S_{\varphi^{(i)}})$ on the ambient Hilbert direct sum $(\bigoplus_{i \in I} V_i)_{\ell^2}$ to conclude $T = 0$ on $\mathcal{R}(C_V)$.
- **Mathematical note**: A bounded self-adjoint operator $T$ on a Hilbert space $\mathcal{K}$ whose quadratic form vanishes on a closed subspace $M = \mathcal{R}(C_V) \subseteq \mathcal{K}$ satisfies $P_M T|_M = 0$, i.e., $T(M) \subseteq M^\perp = \mathcal{N}(D_V)$, rather than $T|_M = 0$, unless $M$ is invariant under $T$ (for instance when $M = \mathcal{K}$, which occurs precisely when $V$ is a fusion Riesz basis) or $T$ is positive or negative semidefinite. When $\mathcal{R}(C_V)$ is a proper subspace of $(\bigoplus_{i \in I} V_i)_{\ell^2}$ and the local operators $\mathcal{I}_{V_i} - S_{\varphi^{(i)}}$ (or $A_i \mathcal{I}_{V_i} - S_{\varphi^{(i)}}$, or $c \mathcal{I}_{V_i} - S_{\varphi^{(i)}}$ for $c \in (A, B)$) have mixed signs across $i \in I$, $T$ need not vanish on $\mathcal{R}(C_V)$.
- **Counterexample (`Papers.arxiv_2303_15129.exists_fusionFrameSystem_frameOperator_eq_not_zero_on_range`)**: On $\mathcal{H} = \mathbb{C}^2$ (`EuclideanSpace ℂ (Fin 2)`), let $I = \mathrm{Fin}\,2$, $V_0 = V_1 = \top$, $v_0 = v_1 = 1$, $\varphi^{(0)}_j = \sqrt{3/2}\,e_j$ (a $(3/2)$-tight frame on $V_0$), and $\varphi^{(1)}_j = \sqrt{1/2}\,e_j$ (a $(1/2)$-tight frame on $V_1$), where $(e_0, e_1)$ is the standard orthonormal basis of $\mathbb{C}^2$. Then $(V_i, v_i, \varphi^{(i)})_{i \in \mathrm{Fin}\,2}$ is a fusion frame system with common local frame bounds $A = 1/2$ and $B = 3/2$, and $S_{v\varphi} = (3/2 + 1/2)\mathcal{I} = 2\mathcal{I} = S_V = 1 \cdot S_V$. However, for $y = C_V e_0 = (e_0, e_0) \in \mathcal{R}(C_V)$,
  $$\bigoplus_{i \in \mathrm{Fin}\,2} (\mathcal{I}_{V_i} - S_{\varphi^{(i)}})(y) = \left(-\tfrac{1}{2} e_0,\, \tfrac{1}{2} e_0\right) \neq 0.$$
  Likewise, for $A_0 = 5/4 > 0$ and $A_1 = 3/4 > 0$, $W = (V_i, \sqrt{A_i}\,v_i)$ satisfies $S_W = (5/4 + 3/4)\mathcal{I} = 2\mathcal{I} = S_{v\varphi}$, while
  $$\bigoplus_{i \in \mathrm{Fin}\,2} (A_i \mathcal{I}_{V_i} - S_{\varphi^{(i)}})(y) = \left(-\tfrac{1}{4} e_0,\, \tfrac{1}{4} e_0\right) \neq 0.$$
- **Formalized results (`Papers/arxiv_2303_15129/TightnessConverses.lean`)**:
  1. **Unconditional fusion Riesz basis converses** (`isParsevalFrame_of_isFusionRieszBasis_of_frameOperator_eq`, `isTightFrame_of_isFusionRieszBasis_of_frameOperator_eq_smul`, `isTightFrame_per_index_of_isFusionRieszBasis_of_frameOperator_eq`): when $(V, v)$ is a fusion Riesz basis ($\mathcal{R}(C_V) = (\bigoplus_{i \in I} V_i)_{\ell^2}$), the second sentence of items (1), (2), and (3) — together with vanishing of the block diagonal difference operator — holds unconditionally.
  2. **Unconditional extremal common-bound converses** (`blockDiag_smul_id_sub_localFrame_eq_zero_of_lowerBound`, `blockDiag_smul_id_sub_localFrame_eq_zero_of_upperBound`): in item (2), when the scalar $A$ (or $B$) is the common lower (or upper) local frame bound of the fusion frame system (`main_arxiv.tex`, line 824), each summand $S_{\varphi^{(i)}} - A \mathcal{I}_{V_i} \ge 0$ (respectively $B \mathcal{I}_{V_i} - S_{\varphi^{(i)}} \ge 0$) is positive semidefinite, so $S_{v\varphi} = A \cdot S_V$ (respectively $S_{v\varphi} = B \cdot S_V$) forces $\bigoplus_{i \in I} (A \mathcal{I}_{V_i} - S_{\varphi^{(i)}}) = 0$ everywhere and $A$-tightness of every $\varphi^{(i)}$ even without assuming $(V, v)$ is a fusion Riesz basis.
  3. **Sharp general range-orthogonality identities** (`mapsTo_id_sub_localFrame_range_orthogonal`, `mapsTo_smul_id_sub_localFrame_range_orthogonal`, `mapsTo_per_index_id_sub_localFrame_range_orthogonal`): for an arbitrary fusion frame system, the block diagonal difference operator maps $\mathcal{R}(C_V)$ into $\mathcal{R}(C_V)^\perp = \mathcal{N}(D_V)$ (equivalently, its compression to $\mathcal{R}(C_V)$ vanishes).

## Source & Attribution

- **Title**: *On the relation of the frame-related operators of fusion frame systems*
- **Author(s)**: Lukas Köhldorfer, Peter Balazs
- **Copyright**: Copyright © 2023 Lukas Köhldorfer, Peter Balazs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15129 (`arXiv:2303.15129v1`); DOI: https://doi.org/10.1007/s43670-023-00049-7; *Sampling Theory, Signal Processing, and Data Analysis* 21(9), 2023.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2303.15129v1`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, construction, lemma, proposition, theorem, corollary, and mathematical example in `main_arxiv.tex` (`arXiv:2303.15129v1`) is formalized inside `namespace Papers.arxiv_2303_15129` and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero `megatheorem` declarations, and zero unproved hypotheses.

All results are formulated universe-polymorphically over an arbitrary `RCLike` scalar field `𝕜` (`ℝ` or `ℂ`), an arbitrary ambient Hilbert space `H`, and arbitrary (not necessarily countable or finite) fusion and local index types `ι` and `J : ι → Type*` without separability restrictions.

One statement nuance in the first sentence of Corollary 4.12 (`\label{structuresB}`, `main_arxiv.tex`, lines 861–877) when $\mathrm{ran}(C_V)$ is a proper subspace of $(\bigoplus_{i \in I} V_i)_{\ell^2}$ is documented in `## Formalization Notes`, accompanied in `Papers/arxiv_2303_15129/TightnessConverses.lean` by a concrete counterexample on `EuclideanSpace ℂ (Fin 2)`, unconditional converses for fusion Riesz bases and extremal common system bounds, and sharp range-orthogonality repairs.

## Shared Mathematical Foundations

The formalization states all results on shared carriers from `Mathlib`, `TauCeti`, and `PaperLib`:

- **Hilbert spaces, orthogonal projections, direct sums, and RKHS** (`Mathlib`, `TauCeti`): `[RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [CompleteSpace H]`, closed subspaces `V : ι → Submodule 𝕜 H` with `(V i).orthogonalProjectionOnto` and `(V i).starProjection`, $\ell^2$-direct sums `lp V 2` (`TauCeti.Analysis.InnerProductSpace.HilbertSum`), and scalar reproducing kernel Hilbert spaces `[RKHS 𝕜 H X 𝕜]` (`Mathlib.Analysis.InnerProductSpace.Reproducing`).
- **Moore–Penrose pseudoinverses and generalized frames** (`PaperLib`): `ContinuousLinearMap.moorePenrose` (`PaperLib.Analysis.InnerProductSpace.MoorePenrose`), classical Hilbert frames and Riesz bases (`PaperLib.Analysis.SeipSamplingInterpolation.HilbertFrame`), and Sun's generalized frames (`PaperLib.Analysis.GeneralizedFrame.Defs`, `PaperLib.Analysis.GeneralizedFrame.Operators`, `PaperLib.Analysis.GeneralizedFrame.Pseudoinverse`).
- **Fusion frames and local-to-global frame theory** (`PaperLib.Analysis.InnerProductSpace.FusionFrame.{Defs,Painless,Operators,LocalGlobal}`): Bessel fusion sequences, fusion frames, tight and Parseval fusion frames, fusion Riesz bases, orthonormal fusion bases, fusion synthesis/analysis/frame operators, painless RKHS multiplication operators, Moore–Penrose pseudoinverses, projection biorthogonality, and the Casazza–Kutyniok local-to-global frame theorem (`globalFrame`, `IsFusionFrameSystemWithBounds`, `IsFusionFrameSystem`).

## Module Map & Source Correspondence (`arXiv:2303.15129v1`)

- `Papers/arxiv_2303_15129/`: Root export module for `Papers.arxiv_2303_15129`.
- `Papers/arxiv_2303_15129/Basic.lean` — **Section 2 (Preliminaries)**:
  - Classical frame reconstruction, canonical dual bounds, tight frames, and painless RKHS multiplier bounds (`hasSum_frame_reconstruction_left`, `hasSum_frame_reconstruction_right`, `canonicalDualFrame_bounds`, `frameOperator_canonicalDualFrame`, `IsDualFrame`, `painlessFrame_exists_real_multiplier`).
  - Theorem 2.1: `hilbertFrame_char_tfae`, `rieszBasis_char_tfae`, `moorePenrose_frameSynthesis`, `moorePenrose_frameAnalysis`, `rieszBasis_synthesis_inv`, `rieszBasis_analysis_inv`.
  - Theorem 2.2 & painless RKHS fusion frames: `hasSum_fusionFrame_reconstruction_left`, `hasSum_fusionFrame_reconstruction_right`, `painlessFusionFrame_exists_real_multiplier`, `fusionFrame_char_tfae`, `fusionRieszBasis_char_tfae`, `moorePenrose_fusionSynthesis`, `moorePenrose_fusionAnalysis`, `fusionRieszBasis_synthesis_inv`, `fusionRieszBasis_analysis_inv`.
  - Lemma 2.3: `coordSubspace`, `fusionSynthesisEquiv_symm_coe_eq_single`, `mapsTo_fusionSynthesisEquiv_symm_coordSubspace`.
  - Theorem 2.4 & Definition 2.5: `fusionFrame_iff_globalFrame_iInf_iSup`, `globalFrame_bounds_of_fusionFrame_iInf_iSup`, `fusionFrame_bounds_of_globalFrame_iInf_iSup`, `hasSum_centralized_reconstruction`, `tsum_centralized_reconstruction`, `hasSum_distributed_reconstruction_local`, `hasSum_distributed_reconstruction_outer`, `tsum_distributed_reconstruction`.
- `Papers/arxiv_2303_15129/BlockDiagonal.lean` — **Section 3 (Bounded Block Diagonal Operators)**:
  - Completeness (`completeSpace_lp_iff`), Corollary 3.1 (`\label{complete2}`, `directSumSubmodule`, `isClosed_directSumSubmodule_iff`), and Lemma 3.2 (`\label{complete3}`, `orthogonal_directSumSubmodule`).
  - Lemma 3.3: `IsCompletelyBounded`, `IsComponentPreserving`, `blockDiagCLM`, `norm_blockDiagCLM`, `exists_blockDiagCLM_iff_isCompletelyBounded`, `memℓp_apply_iff_isCompletelyBounded`.
  - Lemma 3.4: `adjoint_blockDiagCLM`, `isSelfAdjoint_blockDiagCLM_iff`, `blockDiagCLM_comp`, `boundedBelow_blockDiagCLM_iff`, `boundedBelow_blockDiagCLM_iff_of_pos`.
  - Lemma 3.5 & Proposition 3.6: `ker_blockDiagCLM`, `range_blockDiagCLM_le`, `range_blockDiagCLM_eq_of_finite`, `range_blockDiagCLM_of_isClosed`, `isClosed_range_of_isClosed_range_blockDiagCLM`.
  - Proposition 3.7 & Proposition 3.8: `moorePenrose_blockDiagCLM`, `isClosed_range_blockDiagCLM_moorePenrose`, `injective_blockDiagCLM_iff`, `surjective_of_surjective_blockDiagCLM`, `surjective_blockDiagCLM_of_surjective`, `bijective_of_bijective_blockDiagCLM`, `blockDiagCLE`, `bijective_blockDiagCLM_of_bijective`.
  - Example 3.9: `invSqrtScale`, `isCompletelyBounded_invSqrtScale`, `bijective_invSqrtScale`, `exists_mem_directSumSubmodule_range_not_mem_range_invSqrtScale`, `not_surjective_blockDiagCLM_invSqrtScale`, `norm_moorePenrose_invSqrtScale`, `not_isCompletelyBounded_moorePenrose_invSqrtScale`.
- `Papers/arxiv_2303_15129/OperatorIdentities.lean` — **Section 4.1 (Operator Identities for Fusion Frame Systems)**:
  - Proposition 4.1: `sigmaL2Equiv` and coordinate/single-vector lemmas.
  - Block diagonal local frame operators & Proposition 4.2: `localSynthesisBlockCLM`, `localAnalysisBlockCLM`, `localFrameBlockCLM`, `localFrameInvBlockCLM`, `localDualAnalysisBlockCLM`, `localDualSynthesisBlockCLM`, `frameSynthesisCLM_globalFrame`, `frameAnalysisCLM_globalFrame`, `frameOperatorCLM_globalFrame`.
  - Proposition 4.3, Proposition 4.4, & Example 4.5: `ringInverse_frameOperatorCLM_globalFrame_of_isFusionRieszBasis`, `orthogonalProjectionOnto_comm_iff_starProjection_comm`, `ringInverse_frameOperatorCLM_globalFrame_of_comm`, `comm_assumption_of_isFusionRieszBasis`, `comm_assumption_of_isTightFrame`, `exists_fusionFrameSystem_comm_not_isFusionRieszBasis_euclideanFinTwo`.
  - Lemma 4.6 & Proposition 4.7: `moorePenrose_localSynthesisBlockCLM_eq_blockDiagCLM`, `moorePenrose_localSynthesisBlockCLM`, `moorePenrose_localSynthesisBlockCLM_eq_canonicalDual`, `localSynthesisBlockCLE`, `fusionSynthesisCLM_eq_globalFrame`, `fusionAnalysisCLM_eq_globalFrame`, `fusionFrameCLM_eq_globalFrame`.
- `Papers/arxiv_2303_15129/PreservedProperties.lean` — **Section 4.2 (Preserved Properties)**:
  - Theorem 4.8: `isRieszBasis_globalFrame_iff`, `isRieszBasis_globalFrame_of_isFusionRieszBasisWithBounds`, `isFusionRieszBasisWithBounds_of_isRieszBasis_globalFrame`, `isRieszBasis_local_of_isRieszBasis_globalFrame`.
  - Theorem 4.9: `distributedDualFamily`, `canonicalDualFrame_globalFrame_eq_distributedDualFamily`, `canonicalDualFrame_globalFrame_apply_eq`, `canonicalDualFrame_globalFrame_of_isOrthonormalFusionBasis`.
  - Corollary 4.10 & Corollary 4.11: `frameOperatorCLM_globalFrame_of_isParsevalFrame`, `frameOperatorCLM_globalFrame_of_isTightFrame` (in `OperatorIdentities`), `isFusionFrame_sqrtTightWeight`, `frameOperatorCLM_globalFrame_of_isTightFrame_per_index`, `isParsevalFusionFrame_iff_isParsevalFrame_globalFrame`, `isTightFusionFrameWithBound_iff_isTightFrame_globalFrame`, `isTightFusionFrame_iff_exists_isTightFrame_globalFrame`, `isPainlessFusionFrame_iff_isPainlessFrame_globalFrame_of_isParsevalFrame`, `isPainlessFusionFrame_iff_isPainlessFrame_globalFrame_of_isTightFrame`, plus the concrete 3D witness `exists_nontrivial_fusionFrameSystem_euclideanFinThree`.
- `Papers/arxiv_2303_15129/TightnessConverses.lean` — **Section 4.2 (Corollary 4.12)**:
  - Unconditional fusion Riesz basis converses (`isParsevalFrame_of_isFusionRieszBasis_of_frameOperator_eq`, `isTightFrame_of_isFusionRieszBasis_of_frameOperator_eq_smul`, `isTightFrame_per_index_of_isFusionRieszBasis_of_frameOperator_eq`), unconditional extremal common-bound converses (`blockDiag_smul_id_sub_localFrame_eq_zero_of_lowerBound`, `blockDiag_smul_id_sub_localFrame_eq_zero_of_upperBound`), sharp range-orthogonality repairs (`mapsTo_id_sub_localFrame_range_orthogonal`, `mapsTo_smul_id_sub_localFrame_range_orthogonal`, `mapsTo_per_index_id_sub_localFrame_range_orthogonal`), and the counterexample `exists_fusionFrameSystem_frameOperator_eq_not_zero_on_range`.

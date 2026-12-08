# Adaptive Choice of Near-Optimal Expansion Points for Interpolation-Based Structure-Preserving Model Reduction

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, theorems, algorithms, and model structures in Quirin Aumann and Steffen W. R. Werner (`arXiv:2305.10806v1`).

## Source & Attribution

- **Title**: *Adaptive choice of near-optimal expansion points for interpolation-based structure-preserving model reduction*
- **Author(s)**: Quirin Aumann, Steffen W. R. Werner
- **Copyright**: Copyright © 2023 Quirin Aumann, Steffen W. R. Werner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.10806v1 (`arXiv:2305.10806v1`); DOI: https://doi.org/10.1007/s10444-024-10166-z; Adv. Comput. Math., 50(4):79, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All formalized definitions, algebraic/analytic interpolation theorems, realification theorems, algorithm step invariants, benchmark model properties, and statement-discrepancy counterexamples are proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.
- Section 4 (Numerical experiments) empirical MATLAB benchmark plots, tables, runtimes, and finite-precision numerical experiments on large external matrix datasets are outside theorem-proving scope; the underlying mathematical system families (first-order ISS, second-order, time-delayed heated rod, fractional viscoelastic beam, radio-frequency gun), pointwise/local $\mathcal{L}_\infty$ error metrics, and an end-to-end `Fin 2` `StrAIKA` witness on a real time-delay system are formalized in full.
- Four mathematical statement discrepancies identified in `main.tex` (`arXiv:2305.10806v1`) are proved false by concrete standard-Lean-axioms counterexample theorems and repaired in [Formalization Notes](#formalization-notes).
- Minor typographical notation slips (Equations (10)–(11) omitting `${}^{\mathsf{H}}$` on $\boldsymbol{v}_j, \boldsymbol{\ell}_j$ relative to `main.tex:640-643`; subscript $\sigma_i$ in `main.tex:831,864`; $\lvert\mathrm{Im}(\lambda_j)\rvert \subset \Omega$ in `main.tex:1100` for $\in$) are rendered in their unambiguous mathematical forms (`Matrix.tangentialLoewner`, `tfirka_hermite_interp`, `regionFilterFinset`).

## Modules

### Paper Formalization (`Papers/arxiv_2305_10806/`)

1. [`Papers/arxiv_2305_10806/`](Papers/arxiv_2305_10806/) — Root module re-exporting all four paper modules.
2. [`StructuredProjection.lean`](Papers/arxiv_2305_10806/StructuredProjection.lean) — Sections 1 & 2.1:
   - Structured transfer functions `structuredTransfer`, frequency-affine decomposition `freqAffineMatrix`, Petrov–Galerkin projected matrices `projectedK`, `projectedB`, `projectedC`, and affine structure preservation (`projectedK_freqAffineMatrix`, `projectedB_freqAffineMatrix`, `projectedC_freqAffineMatrix`).
   - Proposition 1: algebraic right/left resolvent recovery and subspace interpolation (`structuredTransfer_eq_projected_right`, `structuredTransfer_eq_projected_left`), basis-change gauge invariance (`structuredTransfer_projected_basis_invariant`), complex analyticity and Hermite derivative matching (`structuredTransfer_analyticAt`, `hasDerivAt_structuredTransfer`, `structuredTransfer_hermite_interp_of_ranges`), tangential/bitangential variants (`structuredTransfer_mulVec_eq_projected`, `vecMul_structuredTransfer_eq_projected`, `dotProduct_deriv_structuredTransfer_mulVec_eq_projected`), and `Fin 2` positive/negative sharpness witnesses.
3. [`LoewnerRealization.lean`](Papers/arxiv_2305_10806/LoewnerRealization.lean) — Sections 2.2 & 2.3:
   - Partitioned tangential Loewner realizations (`loewnerRightData`, `loewnerLeftData`, `loewnerE`, `loewnerA`, `loewnerB`, `loewnerC`, `loewnerTransfer`), square interpolation (`loewnerTransfer_interp_right`, `loewnerTransfer_interp_left`), minimal-order SVD truncation (`loewner_svd_truncation_rank`, `loewner_svd_truncation_interp`, `loewner_svd_truncation_witness_fin_three_to_two`), conjugate-pair realification (`loewnerRealify_real_and_interp`), and swapped-realification refutation (`erratum_loewnerRealify_swapped_VW_disproof`).
   - `TF-IRKA` (`tfirkaE`, `tfirkaA`, `tfirkaB`, `tfirkaC`, `tfirkaTransfer`, `tfirkaA_diag_eq_deriv_smul`, `tfirka_hermite_interp`), `IRKA`/`TF-IRKA` first-order Petrov–Galerkin equivalence (`tfirka_eq_petrovGalerkin_firstOrder`), Meier–Luenberger interpolatory $\mathcal{H}_2$-optimality fixed-point theorem (`IsInterpolatoryH2Optimal`, `isInterpolatoryH2Optimal_of_tfirka_fixedPoint`), conjugate-pair realness (`tfirka_realify_real_and_transfer`), and mirror-update refutation (`erratum_mirror_update_neg_vs_neg_star`).
4. [`StructuredSystems.lean`](Papers/arxiv_2305_10806/StructuredSystems.lean) — Sections 1, 2.2 & 4:
   - Reflection principle (`HasReflectionPrincipleOn`, `HasReflectionPrinciple`) preserved under `structuredTransfer` and real-matrix Petrov–Galerkin projection.
   - Frequency-affine decompositions, projection preservation, complex analyticity, and reflection properties for first-order (`firstOrderK`, plus discrepancy refutation `erratum_firstOrderK_mismatch`), second-order (`secondOrderK`, `secondOrderC`, `secondOrderTransfer`), time-delay (`timeDelayK`, `timeDelayTransfer`, `timeDelay_witness_fin_two`), fractional viscoelastic (`viscoelasticCoeff`, `viscoelasticK`, `viscoelasticTransfer`), and RF-gun square-root (`rfGunSqrt`, `rfGunK`, `rfGunTransfer`, `rfGun_mul_sqrt_im_axis`) models.
   - Error metrics `pointwiseRelErr` and `localLInfRelErr`, interpolation vanishing, and guarded upper/lower bounds.
5. [`Algorithms.lean`](Papers/arxiv_2305_10806/Algorithms.lean) — Sections 3.1, 3.2 & 4:
   - Thin-QR orthogonal Krylov bases `orth` (`rightKrylovBasis`, `leftKrylovBasis`, `exists_unitaryCols_eq_range`, `exists_orthKrylovBases`, `projection_bitangential_hermite_interp`).
   - `SPTF-IRKA` (`sptfirkaStep`, `sptfirka_step_preserves_structure_and_interp`, `sptfirka_fixedPoint_interpolates`) and `[Re V, Im V]` conjugate-pair realification (`realifyPairMatrix`, `sptfirka_realify_real_and_interp`, `exists_real_orthKrylovBases`).
   - `StrAIKA` (`unionClosedIntervals`, `regionFilter`, `regionFilterFinset`, true `poleDominance`, `poleDominance_eq_zero_iff`, swapped-eigenvector refutation `erratum_poleDominance_swapped_eigenvectors_disproof`, adaptive selection `straikaSelectIndices`, `straikaSurrogateTransfer`, `straika_step_soundness`, `straika_realify_step_soundness`), and end-to-end `Fin 2` time-delay pipeline witness `straika_timeDelay_joint_witness_fin_two`.

### Reusable Foundations Added in `PaperLib/`

1. [`PaperLib/NumericalAnalysis/ModelReduction/Loewner/Tangential.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/ModelReduction/Loewner/Tangential.lean) — Partitioned tangential Loewner realizations, Sylvester displacement equations, rank-preserving unitary SVD truncation, and conjugate-pair realification.
2. [`PaperLib/NumericalAnalysis/ModelReduction/Loewner/Hermite.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/ModelReduction/Loewner/Hermite.lean) — Coalescent Hermite tangential Loewner realizations, `L2Operator` complex derivative interpolation, first-order Petrov–Galerkin equivalence, and rank-one spectral operator norms.

## Verification

The formalization builds cleanly and passes Lean linter, module-system, and axiom checks under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references below cite compiled lines in `main.tex` (`arXiv:2305.10806v1`). Each discrepancy is verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) by a concrete counterexample theorem in `namespace Papers.arxiv_2305_10806`, paired with its repaired formulation.

---

### 1. First-order system dynamic matrix `K(s)` (`main.tex:375-379`, Section 1)

- **Compiled statement**: Having defined the structured transfer function $\mathbf{H}(s) = \boldsymbol{\mathcal{C}}(s)\boldsymbol{\mathcal{K}}(s)^{-1}\boldsymbol{\mathcal{B}}(s)$ (Equation (2), `main.tex:356-358`), the text writes for the first-order descriptor system (3):
  $$\boldsymbol{\mathcal{K}}(s) = (s\mathbf{E} - \mathbf{A})^{-1}, \quad \boldsymbol{\mathcal{B}}(s) = \mathbf{B}, \quad \boldsymbol{\mathcal{C}}(s) = \mathbf{C},$$
  and immediately states $\mathbf{H}(s) = \mathbf{C}(s\mathbf{E} - \mathbf{A})^{-1}\mathbf{B}$ (`main.tex:375-379`).
- **Discrepancy**: Substituting $\boldsymbol{\mathcal{K}}(s) = (s\mathbf{E} - \mathbf{A})^{-1}$ into $\boldsymbol{\mathcal{C}}(s)\boldsymbol{\mathcal{K}}(s)^{-1}\boldsymbol{\mathcal{B}}(s)$ gives $\mathbf{C}(s\mathbf{E} - \mathbf{A})\mathbf{B}$ rather than $\mathbf{C}(s\mathbf{E} - \mathbf{A})^{-1}\mathbf{B}$.
- **Repair & Formal Disproof**:
  - Repaired definition: `Papers.arxiv_2305_10806.firstOrderK` ($\boldsymbol{\mathcal{K}}(s) = s\mathbf{E} - \mathbf{A}$) and `Papers.arxiv_2305_10806.structuredTransfer_firstOrderK` ([`StructuredSystems.lean`](Papers/arxiv_2305_10806/StructuredSystems.lean)).
  - Disproof theorem: `Papers.arxiv_2305_10806.erratum_firstOrderK_mismatch` ([`StructuredSystems.lean`](Papers/arxiv_2305_10806/StructuredSystems.lean)), instantiated at $s = 2$ on $\mathbf{E} = \mathbf{B} = \mathbf{C} = \mathbf{I}_2, \mathbf{A} = 0$ where both $s\mathbf{E} - \mathbf{A}$ and $(s\mathbf{E} - \mathbf{A})^{-1}$ are invertible.

---

### 2. Loewner realification transformation and swapped `W_L`, `V_L` (`main.tex:749-755`, Section 2.2)

- **Compiled statement**: With the Loewner realization (13) defined as $(\mathbf{E}_{\mathbb{L}}, \mathbf{A}_{\mathbb{L}}, \mathbf{B}_{\mathbb{L}}, \mathbf{C}_{\mathbb{L}}) = (-\mathbb{L}, -\mathbb{L}_\sigma, \mathbf{V}_{\mathbb{L}}, \mathbf{W}_{\mathbb{L}})$ where $\mathbf{W}_{\mathbb{L}} \in \mathbb{C}^{p \times q}$ and $\mathbf{V}_{\mathbb{L}} \in \mathbb{C}^{q \times m}$ (Equation (12), `main.tex:694-712`), the realification step writes
  $$\mathbf{J} = \mathbf{I}_q \otimes \left(\frac{1}{\sqrt{2}}\begin{bmatrix} 1 & -\mathfrak{i} \\ 1 & \mathfrak{i} \end{bmatrix}\right)$$
  (`main.tex:749-751`) and states that the transformed system
  $$(-\mathbf{J}^{\mathsf{H}}\mathbb{L}\mathbf{J},\ -\mathbf{J}^{\mathsf{H}}\mathbb{L}_\sigma\mathbf{J},\ \mathbf{J}^{\mathsf{H}}\mathbf{W}_{\mathbb{L}},\ \mathbf{V}_{\mathbb{L}}\mathbf{J})$$
  (`main.tex:753`) has real-valued matrices and satisfies the same interpolation conditions as (13).
- **Discrepancy**:
  1. For $\mathbb{L}, \mathbb{L}_\sigma \in \mathbb{C}^{q \times q}$ built from $k = q/2$ complex-conjugate sample pairs, $\mathbf{I}_q \otimes \mathbf{J}_2$ has size $2q \times 2q$ instead of $q \times q$; the intended unitary transformation is $\mathbf{I}_{q/2} \otimes \mathbf{J}_2$ (cf. [AntLI17]).
  2. Even for a single pair ($k = 1$, $q = 2$, $m = p = 2$) where dimensions match, `main.tex:753` swaps the input matrix $\mathbf{V}_{\mathbb{L}}$ and output matrix $\mathbf{W}_{\mathbb{L}}$. In general $\mathbf{J}^{\mathsf{H}}\mathbf{W}_{\mathbb{L}}$ and $\mathbf{V}_{\mathbb{L}}\mathbf{J}$ are neither conformable when $m \neq p$, nor real-valued, nor transfer-function-equivalent to $\mathbf{H}_{\mathbb{L}}(s)$ (under either $(\mathbf{E},\mathbf{A},\mathbf{B},\mathbf{C})$ or $(\mathbf{E},\mathbf{A},\mathbf{C},\mathbf{B})$ conventions).
- **Repair & Formal Disproof**:
  - Repaired realization: $(-\mathbf{J}^{\mathsf{H}}\mathbb{L}\mathbf{J},\ -\mathbf{J}^{\mathsf{H}}\mathbb{L}_\sigma\mathbf{J},\ \mathbf{J}^{\mathsf{H}}\mathbf{V}_{\mathbb{L}},\ \mathbf{W}_{\mathbb{L}}\mathbf{J})$ with $\mathbf{J} = \mathrm{Matrix.loewnerRealifyMatrix}\;k$ (`Matrix.tangentialLoewner_realify_eq_map_ofReal`, `Papers.arxiv_2305_10806.loewnerRealify_real_and_interp` in [`LoewnerRealization.lean`](Papers/arxiv_2305_10806/LoewnerRealization.lean)).
  - Disproof theorem: `Papers.arxiv_2305_10806.erratum_loewnerRealify_swapped_VW_disproof` ([`LoewnerRealization.lean`](Papers/arxiv_2305_10806/LoewnerRealization.lean)), constructing a concrete $k = 1, m = p = 2$ conjugate-closed sample set from a real descriptor system with regular Loewner pencil where the repaired tuple is entrywise real and matches $\mathbf{H}_{\mathbb{L}}(s)$ identically while both $\mathbf{J}^{\mathsf{H}}\mathbf{W}_{\mathbb{L}}$ and $\mathbf{V}_{\mathbb{L}}\mathbf{J}$ have non-zero imaginary parts and fail transfer-function invariance at $s = 0$.

---

### 3. Mirror reflection point `-λ_j` vs `-conj(λ_j)` (`main.tex:792, 961, 1117`, Algorithms 1–3)

- **Compiled statement**: Algorithms 1 (`main.tex:792`), 2 (`main.tex:961`), and 3 (`main.tex:1117`) update the interpolation data via
  $$\sigma_j \leftarrow -\lambda_j, \quad \mathbf{b}_j^{\mathsf{H}} \leftarrow \mathbf{y}_j^{\mathsf{H}}\mathbf{B}_{\mathbb{L}}, \quad \mathbf{c}_j \leftarrow \mathbf{C}_{\mathbb{L}}\mathbf{x}_j,$$
  while `main.tex:869-875`, `1251`, `1262-1263`, and `graphics/region_spectrum.tikz:26` state that the next interpolation points are mirror images of $\lambda_j$ with respect to the imaginary axis ($-\overline{\lambda_j}$) and satisfy the interpolatory $\mathcal{H}_2$-optimality conditions at convergence.
- **Discrepancy**: For any non-real eigenvalue ($\operatorname{Im}(\lambda_j) \neq 0$), $-\lambda_j \neq -\overline{\lambda_j}$. Pairing $\sigma_j = -\lambda_j$ with the unconjugated eigenvector directions $(\mathbf{y}_j^{\mathsf{H}}\mathbf{B}_{\mathbb{L}}, \mathbf{C}_{\mathbb{L}}\mathbf{x}_j)$ fails the imaginary-axis mirror-image tangential Hermite interpolation (Meier–Luenberger $\mathcal{H}_2$-stationarity) conditions even for real MIMO realizations unless $\sigma_j \leftarrow -\overline{\lambda_j}$ (or the tangential vectors are conjugated alongside $-\lambda_j$).
- **Repair & Formal Disproof**:
  - Repaired updates & fixed-point optimality: `Papers.arxiv_2305_10806.tfirkaUpdate`, `Papers.arxiv_2305_10806.isInterpolatoryH2Optimal_of_tfirka_fixedPoint` ([`LoewnerRealization.lean`](Papers/arxiv_2305_10806/LoewnerRealization.lean)), `Papers.arxiv_2305_10806.sptfirkaStep`, `Papers.arxiv_2305_10806.sptfirka_fixedPoint_interpolates` ([`Algorithms.lean`](Papers/arxiv_2305_10806/Algorithms.lean)).
  - Disproof theorem: `Papers.arxiv_2305_10806.erratum_mirror_update_neg_vs_neg_star` ([`LoewnerRealization.lean`](Papers/arxiv_2305_10806/LoewnerRealization.lean)), proving $-\lambda \neq -\overline{\lambda}$ whenever $\operatorname{Im}(\lambda) \neq 0$ and constructing a concrete $2\times 2$ real MIMO descriptor realization with eigenvalues $-1 \pm \mathfrak{i}$ whose literal `tfirkaUpdateLiteral` fixed point fails mirror-image interpolation and `IsInterpolatoryH2Optimal`.

---

### 4. Swapped left and right eigenvectors in pole dominance (Equation (17), `main.tex:1314-1315`, Section 3.2)

- **Compiled statement**: For generalized right and left eigenvectors $\mathbf{A}_{\mathbb{L}}\mathbf{x}_j = \lambda_j\mathbf{E}_{\mathbb{L}}\mathbf{x}_j$ and $\mathbf{y}_j^{\mathsf{H}}\mathbf{A}_{\mathbb{L}} = \lambda_j\mathbf{y}_j^{\mathsf{H}}\mathbf{E}_{\mathbb{L}}$ (Algorithm 3, `main.tex:1090-1091`), Equation (17) (`main.tex:1314-1315`) defines the dominance of pole $\lambda_j$ as
  $$d_j = \frac{\left\lVert \lambda_j (\mathbf{C}_{\mathbb{L}}\mathbf{y}_j)(\mathbf{x}_j^{\mathsf{H}}\mathbf{B}_{\mathbb{L}}) \right\rVert_2}{\lvert \operatorname{Re}(\lambda_j) \rvert}.$$
- **Discrepancy**: The eigenvectors $\mathbf{x}_j$ and $\mathbf{y}_j$ are swapped relative to the modal residue $\mathbf{R}_j = (\mathbf{C}_{\mathbb{L}}\mathbf{x}_j)(\mathbf{y}_j^{\mathsf{H}}\mathbf{B}_{\mathbb{L}})$ in the partial-fraction expansion $\mathbf{C}_{\mathbb{L}}(s\mathbf{E}_{\mathbb{L}} - \mathbf{A}_{\mathbb{L}})^{-1}\mathbf{B}_{\mathbb{L}} = \sum_j (s - \lambda_j)^{-1}(\mathbf{C}_{\mathbb{L}}\mathbf{x}_j)(\mathbf{y}_j^{\mathsf{H}}\mathbf{B}_{\mathbb{L}})$ (cf. [MarLP96] and `main.tex:1118-1119`). On non-normal systems where $\mathbf{x}_j \neq \mathbf{y}_j$, the swapped expression can vanish for an active pole and invert the dominance selection order.
- **Repair & Formal Disproof**:
  - Repaired dominance: `Papers.arxiv_2305_10806.poleDominance` ($d_j = \lVert \lambda_j (\mathbf{C}_{\mathbb{L}}\mathbf{x}_j)(\mathbf{y}_j^{\mathsf{H}}\mathbf{B}_{\mathbb{L}}) \rVert_2 / \lvert\operatorname{Re}(\lambda_j)\rvert$) and `Papers.arxiv_2305_10806.poleDominance_eq` ([`Algorithms.lean`](Papers/arxiv_2305_10806/Algorithms.lean)).
  - Disproof theorem: `Papers.arxiv_2305_10806.erratum_poleDominance_swapped_eigenvectors_disproof` ([`Algorithms.lean`](Papers/arxiv_2305_10806/Algorithms.lean)), constructing a non-normal real Hurwitz $2\times 2$ biorthogonal realization where pole $0$ has strictly nonzero residue and strictly dominates pole $1$ under `poleDominance`, whereas `poleDominanceSwapped` assigns pole $0$ dominance $0$ and flips `straikaSelectIndices` from `{0}` to `{1}`.

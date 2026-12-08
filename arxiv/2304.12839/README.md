# Formalization of `arXiv:2304.12839`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Mohammad N. Ivaki and Emanuel Milman,
*Uniqueness of solutions to a class of isotropic curvature problems*
(`main.tex`, `arXiv:2304.12839v1`).

## Source & Attribution

- **Title**: *Uniqueness of solutions to a class of isotropic curvature problems*
- **Author(s)**: Mohammad N. Ivaki, Emanuel Milman
- **Copyright**: Copyright © 2023 Mohammad N. Ivaki, Emanuel Milman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12839 (`arXiv:2304.12839`); DOI: https://doi.org/10.1016/j.aim.2023.109350
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture

### Supporting `PaperLib` Modules (`PaperLib/Geometry/Convex/`)
Reusable finite-dimensional convex geometry & local Aleksandrov–Fenchel machinery in `PaperLib`:

- `CentroaffineSupport/PolarDuality.lean`: canonical `ConvexBody.gaussCurvature`, `ConvexBody.IsC2Plus.gaussCurvature_pos`, and `ConvexBody.IsC2Plus.gaussCurvature_ne_zero`.
- `MixedVolume/NewtonTensor.lean`: coordinate-free elementary symmetric functions `LinearMap.elemSymm` ($\sigma_k$), Newton tensors `LinearMap.newtonTensor` ($S_k$), Hilbert–Schmidt mixed-discriminant pairing, trace/Euler identities, and strict positivity on SPD operators.
- `MixedVolume/MixedDiscriminantHyperbolicity.lean`: Aleksandrov's mixed-discriminant hyperbolicity theorem and equality characterization (`Matrix.mixedDiscriminant_mdTuple_mul_eq_sq_iff`).
- `MixedVolume/SmoothBilinear.lean`: smooth spherical curvature integral representation of `ConvexBody.mixedC2BilinForm`, curvature self-adjointness, hyperbolicity, and radial inverse-Gauss-map change of variables (`ConvexBody.IsC2Plus.setIntegral_eq_radial_sphere_integral`, `ConvexBody.IsC2Plus.integral_gradient_coneVolume_eq`).
- `MixedVolume/LocalAleksandrovFenchel.lean`: sharp infinitesimal Aleksandrov–Fenchel inequality (`ConvexBody.local_aleksandrovFenchel_le`) and exact `iff` equality characterization (`ConvexBody.local_aleksandrovFenchel_eq_iff`).
- `MixedVolume/WeightedPoincare.lean`: sharp $C^2$ weighted curvature Poincaré inequality (`ConvexBody.weighted_poincare_le`, `ConvexBody.weighted_poincare_eq_iff`), sharp $C^2$ spherical Poincaré (`ConvexBody.poincare_sphere_sub_avg_eq_iff`), and squared-support Newton-tensor identity (`ConvexBody.neg_mul_integral_innerSupportFun_sq_elemSymm_succ_eq`).

### Paper Formalization (`Papers/arxiv-2304.12839/`)
All paper declarations are isolated inside `namespace Papers.arxiv_2304_12839`:

- `Papers/arxiv_2304_12839/`: top-level umbrella re-exporting all six paper modules.
- `Background.lean` (1,152 LOC): $\sigma_k = \mathrm{principalRadiiSymm}$, reciprocal identity with canonical `ConvexBody.gaussCurvature` ($\mathcal{K} = 1/\sigma_n$), ambient/spherical gradient & Hessian calculus, $\sigma_1 = \bar{\Delta} h + n h$, `.toSphere` integration by parts, ball characterizations, and cone-volume centroid identity (`Remark 3.3`, distinct from `Eq. (3.3)`).
- `Ellipsoid.lean` (730 LOC): `ellipsoidOfPosDef` from SPD operators (bridged to `Convex.IsEllipsoid` and `ConvexBody.IsOriginEllipsoid`), exact $\mathcal{K} = h^{n+2}/\det S$, gradient rigidity characterizing centered and unimodular ellipsoids, and non-spherical unimodular ellipsoid witness.
- `LuWangIdentity.lean` (1,164 LOC): projective vector fields `sphericalProjectiveField` ($\xi_M$), first-variation moment identity, and Lu–Wang centro-affine orthogonality (`Remark 3.4`, `lines 250`–`259`).
- `SpectralEstimate.lean`: Section 3 (`Lemma 3.1`, `Lemma 3.2`, `Remark 3.4` comparison) — weighted Poincaré in `principalRadiiSymm` notation, general-`k` and `k = n` spectral inequalities, zero-centroid equality characterizations, `Eq. (3.3)` for all `n : ℕ`, centered-ball/ellipsoid equality witnesses, and strict `<` witness.
- `GaussCurvatureUniqueness.lean`: `Theorem 1.1`, `Theorem 4.1` (including `Eq. (4.4)`, `Eq. (4.5)`, line `304`, and $\mathcal{K}^\alpha = h$ for $\alpha \in (\frac{1}{n+2}, \frac{1}{2}]$), and `Theorem 1.2`, all for every `n : ℕ`, with positive and critical-exponent sharpness witnesses.
- `NonlinearMinkowskiUniqueness.lean`: `Theorem 1.3` (all `n : ℕ` with pointwise $\partial_1\varphi > 0 \lor \partial_2\varphi > 0$), `Corollary 1.4` & `Corollary 1.5` (generalized from `n ≥ 2` to all `n : ℕ`), repaired `Theorem 1.6` (with `1 ≤ k < n`), compiling $k = 0$ counterexample (`Papers.arxiv_2304_12839.sigma_k_soliton_zero_counterexample`), and concrete `[Nontrivial]` active positive witnesses.

## Source Correspondence

| Source Label / Location | Paper Result | Lean Declaration(s) |
| :--- | :--- | :--- |
| `Theorem 1.1` (`lines 77`–`80`, `266`–`285`) | Self-similar GCF uniqueness ($\mathcal{K} = h$) | `Papers.arxiv_2304_12839.mul_integral_norm_sq_mgradient_le_of_gaussCurvature_eq_innerSupportFun`, `Papers.arxiv_2304_12839.eq_unitBall_of_gaussCurvature_eq_innerSupportFun` |
| `line 81` | Power GCF solitons ($\mathcal{K}^\alpha = h$) | `Papers.arxiv_2304_12839.eq_unitBall_of_gaussCurvature_rpow_eq_innerSupportFun` |
| `Theorem 1.2` (`lines 83`–`85`, `308`–`320`) | Jörgens–Calabi–Pogorelov ($\mathcal{K} = h^{n+2}$) | `Papers.arxiv_2304_12839.isEllipsoid_of_gaussCurvature_eq_innerSupportFun_pow`, `Papers.arxiv_2304_12839.isOriginEllipsoid_of_gaussCurvature_eq_innerSupportFun_pow` |
| `Theorem 1.3` (`lines 89`–`91`, `322`–`338`) | Nonlinear Minkowski uniqueness | `Papers.arxiv_2304_12839.eq_closedBall_of_mul_gaussCurvature_eq_pow` |
| `Corollary 1.4` (`lines 95`–`97`) | Isotropic Gaussian Minkowski uniqueness | `Papers.arxiv_2304_12839.eq_closedBall_of_exp_mul_gaussCurvature_eq_one` |
| `Corollary 1.5` (`lines 108`–`110`) | Isotropic $L_{p,q}$ Minkowski uniqueness | `Papers.arxiv_2304_12839.eq_closedBall_of_rpow_mul_gaussCurvature_eq` |
| `Theorem 1.6` (`lines 115`–`117`, `345`–`371`) | Nonlinear $\sigma_k$ uniqueness (`1 ≤ k < n`) & `k = 0` counterexample | `Papers.arxiv_2304_12839.eq_closedBall_of_mul_principalRadiiSymm_eq`, `Papers.arxiv_2304_12839.sigma_k_soliton_zero_counterexample` |
| `Section 2` (`lines 119`–`172`) | Curvature operators, AF inequality, mixed volume integrals | `Papers.arxiv_2304_12839.principalRadiiSymm`, `ConvexBody.gaussCurvature`, `ConvexBody.local_aleksandrovFenchel_le` |
| `Lemma 3.1`, `Eq. (3.1)` (`lines 178`–`201`) | Weighted curvature Poincaré inequality & ellipsoid saturation | `Papers.arxiv_2304_12839.principalRadiiSymm_weighted_poincare_le`, `_eq_iff`, `Papers.arxiv_2304_12839.ellipsoidOfPosDef_weighted_poincare_eq` |
| `Lemma 3.2`, `Eq. (3.2)`, `Eq. (3.3)` (`lines 203`–`239`) | Main spectral estimate & centro-affine form | `Papers.arxiv_2304_12839.mul_integral_norm_sq_gradient_principalRadiiSymm_le`, `mul_integral_norm_sq_gradient_coneVolume_k_le`, `mul_integral_norm_sq_gradient_coneVolume_le`, `integral_sub_mul_laplaceBeltrami_le`, `forall_exists_inner_gradient_eq_of_affine_eq_zero` |
| `Remark 3.3` (`lines 241`–`248`) | Cone-volume centroid formula | `Papers.arxiv_2304_12839.integral_coneVolume_gradient_eq_barycenter`, `integral_coneVolume_gradient_eq_zero_iff_barycenter_eq_zero` |
| `Remark 3.4` (`lines 250`–`262`) | Lu–Wang orthogonality & squared-support comparison | `Papers.arxiv_2304_12839.integral_inner_mgradient_log_sphericalProjectiveField_eq_zero`, `integral_inner_mgradient_log_ellipsoidOfPosDef_sq_eq_zero`, `integral_inner_mgradient_log_mgradient_sq_nonpos` |
| `Theorem 4.1`, `Eq. (4.4)`, `Eq. (4.5)` (`lines 289`–`306`) | Isotropic $L^p$-Minkowski ($\mathcal{K} = h^{1-p}$) | `Papers.arxiv_2304_12839.integral_rpow_innerSupportFun_smul_gradient_eq`, `mul_integral_norm_sq_mgradient_le_of_gaussCurvature_eq_rpow`, `integral_norm_sq_sub_avg_le_of_gaussCurvature_eq_rpow`, `eq_closedBall_of_gaussCurvature_eq_rpow`, `eq_unitBall_of_gaussCurvature_eq_rpow` |

## Formalization Notes

1. **Lower bound `1 ≤ k` in `Theorem 1.6` (`main.tex:115`, `lines 115`–`117`, proof `lines 345`–`371`, specifically `line 368`, `arXiv:2304.12839v1`)**:
   - The formal statement on `line 116` writes only *"Let $k < n$"* without explicitly stating $1 \le k$ (although the preceding prose on `line 113` writes $1 \le k < n$ and `line 161` defines $\sigma_k$ for $1 \le k \le n$). At $k = 0$, $\sigma_0 \equiv 1$, and $\varphi(x, y) = x$ is $C^\infty$ positive with $0 - 1 + x\,\partial_1(\log \varphi)(x, y) = 0 \ge 0$ and $\partial_2 \varphi(x, y) = 0 \ge 0$, so $h\sigma_0 = h = \varphi(h, |Dh|)$ holds on every smooth, strictly convex, origin-symmetric hypersurface including non-spherical unimodular ellipsoids in $\mathbb{R}^{n+1}$ ($1 \le n$). The final strict sign step in the proof (`line 368`) requires $A[h] \circ S_k(A[h]) > 0$, which vanishes at $k = 0$ since $S_0 = 0$.
   - The Lean formalization commits the compiling `k = 0` counterexample `Papers.arxiv_2304_12839.sigma_k_soliton_zero_counterexample` (`Papers/arxiv-2304.12839/NonlinearMinkowskiUniqueness.lean`) and proves the sharp repaired theorem `Papers.arxiv_2304_12839.eq_closedBall_of_mul_principalRadiiSymm_eq` under `(hk1 : 1 ≤ k)` and `(hkn : k < n)` (with positive witness `Papers.arxiv_2304_12839.unitBall_mul_principalRadiiSymm_eq_witness`).
2. **Endpoint note on informal summary prose (`main.tex:81`, `arXiv:2304.12839v1`)**:
   - The summary sentence on `line 81` writes $\alpha \in [\frac{1}{n+2}, \frac{1}{2}]$ when previewing $\mathcal{K}^\alpha = h$ prior to `Theorem 1.2` (`lines 83`–`85`, where $\alpha = \frac{1}{n+2}$ characterizes centered unimodular ellipsoids rather than balls) and `Theorem 4.1` (`line 290`, which requires strict $p > -(n+1)$, i.e., $\alpha > \frac{1}{n+2}$). Both regimes are formalized: open-range spherical uniqueness in `Papers.arxiv_2304_12839.eq_unitBall_of_gaussCurvature_rpow_eq_innerSupportFun` (`1 / (n + 2 : ℝ) < α ≤ 1 / 2`) and the $\alpha = \frac{1}{n+2}$ non-ball ellipsoid family in `Papers.arxiv_2304_12839.isEllipsoid_of_gaussCurvature_eq_innerSupportFun_pow` and `Papers.arxiv_2304_12839.exists_not_ball_gaussCurvature_eq_rpow_boundary_witness`.

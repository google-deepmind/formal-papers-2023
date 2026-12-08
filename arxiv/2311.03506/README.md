# Formalization of `arXiv:2311.03506`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### 1. Proposition 3.2: Adjoint and Unitarity of the Spherical Cup Density Operator $U$

- **Source location**: `main.tex` (`arXiv:2311.03506`), Section 3 ("Spherical cups and associated transforms"), Proposition 3.2 (lines 586–636).
- **Description**: Proposition 3.2 states that the spherical cup density averaging operator
  $$(U f)(u, v) = \frac{2}{\pi} \int_0^{\pi/2} f(u \cos t - v \sin t,\, u \sin t + v \cos t)\,dt$$
  represents a unitary operator on $L^2(\mathbb{R}^n \times \mathbb{R}^n)$ (and in the proof, lines 617–633, writes $\langle U f, g \rangle_{L^2} = \langle f, U g \rangle_{L^2}$). On line 610, the proof writes $T_t^{-1}(x, y) = U_t(x, y) = R(T_t(y, x)) = R(T_t(R(x, y)))$, where $R(x, y) = (y, x)$ is the coordinate swap on $\mathbb{R}^n \times \mathbb{R}^n$. Substituting this into $\langle U f, g \rangle_{L^2}$ on line 626 yields $\int f(x, y)\,\overline{g}(R(T_t(y, x)))\,dx\,dy$, and the change of variables $(x, y) \mapsto R(x, y) = (y, x)$ on line 629 drops the outer reflection $R$ on $\overline{g}$, omitting the conjugation by $R$ that yields $U^* = R U R$.
  Consequently:
  1. The exact $L^2(\mathbb{R}^n \times \mathbb{R}^n)$-adjoint of $U$ is $U^* = R U R$, rather than $U^* = U$.
  2. $U$ is a contraction ($\|U\| \le 1$) on $L^2(\mathbb{R}^n \times \mathbb{R}^n)$, but is not an isometry or unitary operator. In particular, for $n = 1$ and $f(u, v) = u \exp(-(u^2 + v^2)/2) \in L^2(\mathbb{R} \times \mathbb{R}; \mathbb{C})$, direct integration gives $(U f)(u, v) = \frac{2}{\pi}(u - v)\exp(-(u^2 + v^2)/2)$ and
     $$\|U f\|_{L^2}^2 = \frac{8}{\pi^2} \|f\|_{L^2}^2 < \|f\|_{L^2}^2.$$
- **Lean 4 formalization**:
  - Exact $L^2$-adjoint $U^* = R U R$: `Papers.arxiv_2311_03506.adjoint_sphericalCupDensityOp` in [`SphericalCupOperator.lean`](Papers/arxiv_2311_03506/SphericalCupOperator.lean).
  - Contraction bound $\|U\| \le 1$: `Papers.arxiv_2311_03506.norm_sphericalCupDensityOp_le_one` in [`SphericalCupOperator.lean`](Papers/arxiv_2311_03506/SphericalCupOperator.lean).
  - Concrete $n = 1$ counterexample to isometry/unitarity: `Papers.arxiv_2311_03506.sphericalCupDensityOp_not_isometry_one` in [`SphericalCupOperator.lean`](Papers/arxiv_2311_03506/SphericalCupOperator.lean).

### 2. Corollary 2.4: Algebraic Steps in the Proof on Lines 1728–1735

- **Source location**: `main.tex` (`arXiv:2311.03506`), Section 2, Corollary 2.4 (lines 448–455) and Section 9, Proof of Corollary 2.4 (lines 1720–1736).
- **Description**: Setting $\alpha = \beta^* = \beta + \frac{n+1}{2}$ for $\beta \ge \frac{n+1}{2}$, combining Corollary 9.1 and Lemma 9.2 on line 1726 yields the Cheeger-type bound
  $$\mathfrak{m}_{n,\beta}^+(A) \ge \frac{2d}{\sqrt{\pi}}\sqrt{\alpha - n}\,\mathfrak{m}_{n,\alpha}(A)(1 - \mathfrak{m}_{n,\alpha}(A)), \qquad \alpha - n = \beta - \frac{n-1}{2},$$
  for all $n \ge 1$ and $\beta \ge \frac{n+1}{2}$. Two subsequent algebraic steps in lines 1728–1735 require adjustment:
  1. Line 1728 deduces the constant $c = \frac{d}{\sqrt{\pi}}\sqrt{2\beta}$ from $\alpha - n = \beta - \frac{n-1}{2} \ge \frac{1}{2}\beta$. The inequality $\beta - \frac{n-1}{2} \ge \frac{1}{2}\beta$ is equivalent to $\beta \ge n - 1$, which holds for all $\beta \ge \frac{n+1}{2}$ when $n \le 3$ (and throughout $\beta \ge n^2$ for all $n \ge 1$), whereas for $n \ge 4$ and $\frac{n+1}{2} \le \beta < n - 1$ (e.g. $n = 4, \beta = \frac{5}{2}$, where $\beta - \frac{n-1}{2} = 1 < \frac{5}{4} = \frac{\beta}{2}$) the unsimplified bound with $\frac{2d}{\sqrt{\pi}}\sqrt{\alpha - n}$ applies instead.
  2. Line 1735 writes $\frac{2d}{\sqrt{\pi}}\sqrt{\alpha - n} \ge \frac{1}{\sqrt{\pi}}\sqrt{\beta/2} > \frac{1}{2}\sqrt{\beta}$ for $\beta \ge n^2$. Since $\frac{1}{\sqrt{2\pi}} < \frac{1}{2}$, the final strict inequality goes in the opposite direction, while $\frac{1}{\sqrt{\pi}}\sqrt{\beta/2} = \frac{1}{\sqrt{2\pi}}\sqrt{\beta}$ already matches the valid constant stated in Corollary 2.4 on line 454.
- **Lean 4 formalization**:
  - Unsimplified Cauchy isoperimetric bound valid for all $n \ge 1$ and $\beta \ge \frac{n+1}{2}$: `Papers.arxiv_2311_03506.isoperimetric_cauchy_exact` in [`CauchyIsoperimetry.lean`](Papers/arxiv_2311_03506/CauchyIsoperimetry.lean).
  - Simplified constant $c = \frac{d}{\sqrt{\pi}}\sqrt{2\beta}$ for $\beta \ge \max(\frac{n+1}{2}, n - 1)$ and large-$\beta$ bound $c \ge \frac{1}{\sqrt{2\pi}}\sqrt{\beta}$ for all $\beta \ge n^2$: `Papers.arxiv_2311_03506.isoperimetric_cauchy`, `Papers.arxiv_2311_03506.cauchyIsoperimetricConst_ge`, and `Papers.arxiv_2311_03506.isoperimetric_cauchy_of_sq` in [`CauchyIsoperimetry.lean`](Papers/arxiv_2311_03506/CauchyIsoperimetry.lean).
  - Parameter characterization and disproofs of lines 1728 and 1735: `Papers.arxiv_2311_03506.cauchy_alpha_sub_n_ge_half_beta_iff`, `Papers.arxiv_2311_03506.not_cauchy_alpha_sub_n_ge_half_beta`, and `Papers.arxiv_2311_03506.not_cauchy_large_beta_const_gt_half_sqrt` in [`CauchyIsoperimetry.lean`](Papers/arxiv_2311_03506/CauchyIsoperimetry.lean).

## Source & Attribution

- **Title**: *On Gilles Pisier’s approach to Gaussian concentration, isoperimetry, and Poincaré-type inequalities*
- **Author(s)**: Sergey G. Bobkov, Bruno Volzone
- **Copyright**: Copyright © 2023–2024 Sergey G. Bobkov, Bruno Volzone (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03506 (`arXiv:2311.03506v1`, 2023); published version: *Electronic Journal of Probability* (2024), DOI: https://doi.org/10.1214/24-ejp1104
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes the mathematical definitions, lemmas, propositions, theorems, and corollaries of Bobkov and Volzone (`arXiv:2311.03506`) in Lean 4 inside `namespace Papers.arxiv_2311_03506` under standard Lean axioms:

1. **Pisier's Gaussian inequalities (Section 1)**: Rotational invariance of $\gamma_{2n} = \gamma_n \otimes \gamma_n$ under $U_t(x, y) = (x \cos t + y \sin t, -x \sin t + y \cos t)$, Theorem 1.1, $L^p$ Poincaré-type inequalities, and exponential concentration.
2. **Spherical cups and density averaging operators (Sections 2–3)**: Definition 2.1 ($\hat{\mu} = \frac{2}{\pi}\int_0^{\pi/2} \mu_t\,dt$), Theorem 2.2, Proposition 3.1 ($L^p$ contraction of the density spherical cup $U f$), and Proposition 3.2 (exact $L^2$-adjoint $U^* = R U R$ and $n = 1$ non-unitarity analysis; see `## Formalization Notes`).
3. **Isotropic and rotationally invariant measures (Sections 4–5)**: Definition 4.1 (isotropy along the first coordinate), Propositions 4.2 and 4.3 (quadratic and $L^1$ Poincaré inequalities), Theorem 5.1 (rotationally invariant measures), and Corollary 5.2 (marginal distribution and $L^p$ / Lipschitz Poincaré inequalities on the Euclidean sphere $S^{n-1}$).
4. **Multidimensional Cauchy distributions and $L^p$ Poincaré inequalities (Sections 6–7, Theorem 2.3)**: Definition 6.1 ($\mathfrak{m}_{n,\alpha}$), $\chi_d$-quotient representation, coordinate projections, Euclidean moments, Gaussian rescaling limits, directional spherical averages (Lemma 7.1), and Theorem 2.3.
5. **$L^1$ Poincaré inequalities, Cheeger-type isoperimetry, large deviations, and convexity (Sections 8–11, Corollaries 2.4–2.5)**: Corollary 8.1 ($p = 1$), outer Minkowski perimeter $\nu^+(A)$, outer-Minkowski coarea inequality, and full two-way equivalences (Lemmas 8.2–8.3), Corollary 9.1, Lemma 9.2 ($\mathfrak{m}_{2n,\alpha} \ge d_{n,\alpha}(\mathfrak{m}_{n,\alpha} \otimes \mathfrak{m}_{n,\alpha})$), Corollary 2.4 (Cheeger-type isoperimetric inequalities for Cauchy measures; see `## Formalization Notes`), Corollary 10.1 ($1$-Lipschitz moment bounds via Batir's inequality), Corollary 2.5 (subgaussian deviation bounds), and Section 11 (convexity of $\sqrt{1 + \|x\|^2}$).

## Module Map

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Auxiliary Gamma & sphere volume bounds | [`GammaBounds.lean`](Papers/arxiv_2311_03506/GammaBounds.lean) | `unitBallVolume`, `wendel_gamma_le`, `gautschi_gamma_ratio`, `batir_gamma_bounds`, `cauchy_gamma_ratio_ge_half` |
| Section 2–3: Spherical cups & $L^p$ contraction | [`SphericalCup.lean`](Papers/arxiv_2311_03506/SphericalCup.lean) | `sphericalRotation`, `sphericalCup`, `pisier_sphericalCup_ineq`, `sphericalCupDensity`, `sphericalCupDensity_Lp_norm_le` |
| Section 1: Pisier's Gaussian inequalities | [`GaussianPisier.lean`](Papers/arxiv_2311_03506/GaussianPisier.lean) | `sphericalCup_stdGaussian_prod`, `pisier_gaussian_ineq`, `gaussian_lp_poincare`, `gaussian_exp_concentration` |
| Section 3: $L^2$ operator $U$, adjoint & Proposition 3.2 | [`SphericalCupOperator.lean`](Papers/arxiv_2311_03506/SphericalCupOperator.lean) | `sphericalCupDensityOp`, `norm_sphericalCupDensityOp_le_one`, `adjoint_sphericalCupDensityOp`, `sphericalCupDensityOp_not_isometry_one` |
| Section 4–5: Isotropy & rotational invariance | [`IsotropyAndSphere.lean`](Papers/arxiv_2311_03506/IsotropyAndSphere.lean) | `IsIsotropicMeasure`, `IsIsotropicAlongFirstCoord`, `poincare_isotropic_firstCoord_sq`, `pisier_rotationallyInvariant_ineq` |
| Section 5: Uniform sphere $\sigma_{2n-1}$ & Corollary 5.2 | [`UniformSpherePoincare.lean`](Papers/arxiv_2311_03506/UniformSpherePoincare.lean) | `sphereAmbientMeasure`, `sphereAmbientMeasure_map_fst`, `poincare_uniformSphere`, `poincare_uniformSphere_lip_le` |
| Section 6: Cauchy measures $\mathfrak{m}_{n,\alpha}$ | [`CauchyMeasures.lean`](Papers/arxiv_2311_03506/CauchyMeasures.lean) | `cauchyNormalizingConst`, `cauchyDensity`, `cauchyMeasure`, `cauchyMeasure_eq_map_stdGaussian_div_chi`, `cauchyMeasure_map_proj` |
| Section 7 & Theorem 2.3: Cauchy $L^p$ Poincaré | [`CauchyPoincare.lean`](Papers/arxiv_2311_03506/CauchyPoincare.lean) | `cauchyProdMeasure`, `cauchyDirectionalIntegral_eq`, `cauchyPoincareConst`, `poincare_cauchy`, `rescaledCauchy_const_tendsto` |
| Section 8: $L^1$ Poincaré, outer perimeter & coarea | [`IsoperimetryAndDeviations.lean`](Papers/arxiv_2311_03506/IsoperimetryAndDeviations.lean) | `poincare_cauchy_abs`, `outerPerimeter`, `outerPerimeter_coarea_le`, `isoperimetric_productMeasure_eq`, `gaussianMollify` |
| Section 8: Equivalence of $L^1$ Poincaré & outer perimeter | [`PerimeterEquivalence.lean`](Papers/arxiv_2311_03506/PerimeterEquivalence.lean) | `isoperimetric_of_poincare`, `poincare_of_isoperimetric`, `isoperimetric_iff_poincare`, `poincare_product_of_isoperimetric`, `isoperimetric_product_iff_poincare` |
| Section 9 & Corollary 2.4: Cauchy isoperimetry | [`CauchyIsoperimetry.lean`](Papers/arxiv_2311_03506/CauchyIsoperimetry.lean) | `isoperimetric_cauchy_prod`, `cauchyProdMeasure_ge_mul_prod`, `isoperimetric_cauchy_exact`, `isoperimetric_cauchy`, `not_cauchy_alpha_sub_n_ge_half_beta` |
| Section 10–11 & Corollary 2.5: Large deviations & convexity | [`CauchyDeviationsAndConvexity.lean`](Papers/arxiv_2311_03506/CauchyDeviationsAndConvexity.lean) | `cauchyPoincareConst_le_batir`, `cauchyProdMeasure_lip_moment_le`, `cauchyProdMeasure_large_deviation`, `cauchyMeasure_prod_large_deviation`, `convexOn_sqrt_one_add_norm_sq` |
| Root re-export | [`Papers/arxiv_2311_03506/`](Papers/arxiv_2311_03506/) | Re-exports all modules above |

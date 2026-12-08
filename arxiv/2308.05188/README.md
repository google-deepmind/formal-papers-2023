# On Mahler's Inequality and Small Integral Generators of Totally Complex Number Fields

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

- In Section 2 (`main.tex`, line 628), the proof of sharpness of the exponent $2d - 3$ places $d - 2$ distinct fixed points on the $(k - 1)$-sphere of radius $r$ centred at the origin together with an antipodal pair $\pm \boldsymbol{\alpha}_1$ of arbitrarily large Euclidean distance. For $k \ge 2$ this sphere construction holds verbatim (`EuclideanConfig.exponent_two_mul_sub_three_sharp_on_sphere`). In dimension $k = 1$ with $d \ge 5$, the $0$-sphere $\{-r, r\}$ contains only two points (`EuclideanConfig.not_exists_injective_fin_sub_two_sphere_dim_one`), whereas placing the $d - 2$ distinct points inside the closed ball of radius $r$ establishes sharpness of $2d - 3$ for all $k \ge 1$ and $d \ge 2$ (`EuclideanConfig.exponent_two_mul_sub_three_sharp`).
- In Section 1 (`main.tex`, line 347), the prose introduces $f = x^2 + bx + c$ with "$a, b \in \mathbb{R}$" (a typographical slip for $b, c \in \mathbb{R}$), formalized over $b, c \in \mathbb{R}$ in `ComplexPoly.mahlerMeasure_quadratic_of_no_real_root`.

Authors: Murray Child, Martin Widmer

None.

## Source & Attribution

- **Title**: *On Mahler's inequality and small integral generators of totally complex number fields*
- **Author(s)**: Murray Child, Martin Widmer
- **Copyright**: Copyright © 2024 Murray Child, Martin Widmer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05188 (`arXiv:2308.05188v2`); DOI: https://doi.org/10.4064/aa230601-18-9; Acta Arithmetica
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory formalizes Murray Child and Martin Widmer, *On Mahler's inequality and small integral generators of totally complex number fields* (`arXiv:2308.05188`, *Acta Arithmetica*, DOI: `10.4064/aa230601-18-9`).

Every definition, theorem, proposition, corollary, and numbered inequality in `main.tex` is proved constructively in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) over canonical `Mathlib` and `TauCeti` carriers (`NumberField`, `NumberField.IsTotallyComplex`, `𝓞 K`, `NumberField.discr`, `NumberField.mixedEmbedding`, `Polynomial.mahlerMeasure`, `Polynomial.discr`, `Polynomial.l1Norm`, `TauCeti.primitiveMinpoly`, `TauCeti.mahlerMeasure`, and `EuclideanSpace ℝ (Fin k)`).

## Module Map

- `Papers/arxiv_2308_05188/`: Root umbrella module re-exporting all nine paper modules.
- `Papers/arxiv_2308_05188/PointConfigurationBasic.lean`: Configuration Mahler measure $\mathfrak{M}(\boldsymbol{\alpha})$ and discriminant magnitude $|\Delta_{\boldsymbol{\alpha}}|$ on `Fin d → EuclideanSpace ℝ (Fin k)`, permutation invariance, inductive cons formula, and closed-ball bound $(2r)^{q(q-1)}$.
- `Papers/arxiv_2308_05188/PointConfiguration.lean`: Section 2's discrete logarithmic energy inequality $\mathfrak{M}(\boldsymbol{\alpha})^{2d - 3} \ge (2r)^{d(1 - d)} |\Delta_{\boldsymbol{\alpha}}|$ for Euclidean point configurations whose points outside the closed ball of radius $r \ge 1$ occur in equal-norm pairs.
- `Papers/arxiv_2308_05188/PointConfigurationSharpness.lean`: Sharpness of the exponent $2d - 3$ for Euclidean point configurations (`\label{thm:mainresultforvecs}`, `main.tex` line 628).
- `Papers/arxiv_2308_05188/QuadraticAndWitnesses.lean`: Ruppert's quadratic formula and lower bound together with concrete binomial and quadratic sharpness witnesses (`main.tex`, Section 1).
- `Papers/arxiv_2308_05188/ComplexPolynomials.lean`: Section 1's polynomial results: Mahler's classical 1964 inequality, Mahler's $\ell^1$-norm inequalities, the improved exponent $2d - 3$ for monic complex polynomials with equal-modulus large roots and real polynomials without real roots, and the $\ell^1$-norm discriminant bound.
- `Papers/arxiv_2308_05188/NumberFieldGenerators.lean`: Minimal generator Mahler measures $M(K)$ and $M(\mathcal{O}_K)$, Northcott attainment of both minima, the index-discriminant identity $\Delta_{f_{\alpha,\mathbb{Z}}} = \Delta_K [\mathcal{O}_K : \mathbb{Z}[\alpha]]^2$, Mahler's bound, Ruppert's imaginary quadratic bound, Corollary 1 for totally complex number fields, and a concrete equality witness on $K = \mathbb{Q}(\zeta_4)$.
- `Papers/arxiv_2308_05188/MixedSpaceBox.lean`: Minkowski mixed-space lattice box existence lemma and complex-embedding product identities for minimal polynomials of integral generators (`main.tex`, Section 3).
- `Papers/arxiv_2308_05188/RealEmbeddingGeneratorBounds.lean`: Section 3's real-embedding companion theorem with exponent $2d - 2$ (`main.tex`, lines 378–380 and 731–736).
- `Papers/arxiv_2308_05188/IntegralGeneratorBounds.lean`: Section 3's Minkowski mixed-space lattice box constructions proving Proposition 1 / Proposition 2 and the $\ell^1$-norm generator bound (`main.tex`, lines 479–485).

## Source-to-Lean Correspondence

| Source Item (`main.tex`) | Lean 4 Declarations (`namespace Papers.arxiv_2308_05188`) |
|:--- |:--- |
| Theorem 1 (`\label{thm:mahleroriginal}`, Mahler 1964) | `ComplexPoly.rpow_mul_norm_discr_le_mahlerMeasure_pow_mahler`, `ComplexPoly.norm_discr_le_pow_mul_mahlerMeasure_pow` |
| Binomial sharpness formula (lines 330–332) | `ComplexPoly.mahlerMeasure_and_discr_binomial_witness` |
| Ruppert's quadratic formula | `ComplexPoly.mahlerMeasure_quadratic_of_no_real_root`, `ComplexPoly.mahlerMeasure_monic_quadratic_of_no_real_root` |
| Theorem 2 | `ComplexPoly.rpow_mul_norm_discr_le_mahlerMeasure_pow_of_even`, `ComplexPoly.norm_discr_le_mul_mahlerMeasure_pow_of_even`, `ComplexPoly.rpow_mul_norm_discr_le_mahlerMeasure_pow`, `ComplexPoly.abs_discr_le_mul_mahlerMeasure_pow_of_no_real_root` |
| Integrality iff $f_{\alpha,\mathbb{Z}}$ monic (line 370) | `NumberFieldGen.isIntegral_iff_monic_primitiveMinpoly`, `NumberFieldGen.mem_integralClosure_iff_monic_primitiveMinpoly` |
| Proposition 1 & Proposition 2 | `IntegralGenBounds.exists_infinite_integral_generators_mahlerMeasure_pow_le_discr`, `IntegralGenBounds.exists_infinite_integral_generators_mahlerMeasure_pow_le_discr_of_nrComplex`, `IntegralGenBounds.exists_infinite_integral_generators_of_not_isTotallyReal` |
| Real-embedding companion (lines 378–380, 731–736) | `IntegralGenBounds.exists_infinite_integral_generators_mahlerMeasure_pow_le_discr_of_real` |
| Definitions & attainment of $M(K)$ and $M(\mathcal{O}_K)$ (lines 398–411) | `NumberFieldGen.minGeneratorMahlerMeasure`, `NumberFieldGen.minIntegralGeneratorMahlerMeasure`, `NumberFieldGen.isLeast_minGeneratorMahlerMeasure`, `NumberFieldGen.isLeast_minIntegralGeneratorMahlerMeasure` |
| Mahler's $\ell^1$-norm bounds | `ComplexPoly.two_pow_neg_natDegree_mul_l1Norm_le_mahlerMeasure`, `ComplexPoly.mahlerMeasure_le_l1Norm` |
| Index-discriminant formula & Eq. | `NumberFieldGen.discr_primitiveMinpoly_eq_discr_mul_index_sq`, `NumberFieldGen.rpow_mul_abs_discr_rpow_le_minIntegralGeneratorMahlerMeasure_mahler` |
| Ruppert's imaginary quadratic bound | `NumberFieldGen.quarter_mul_abs_discr_le_minIntegralGeneratorMahlerMeasure` |
| Corollary 1 | `NumberFieldGen.two_rpow_mul_abs_discr_rpow_le_minIntegralGeneratorMahlerMeasure`, `NumberFieldGen.two_rpow_mul_abs_discr_le_minIntegralGeneratorMahlerMeasure_pow` |
| Mahler's $\ell^1$ discriminant bound | `ComplexPoly.norm_discr_le_pow_mul_l1Norm_pow` |
| Corollary 2 | `ComplexPoly.norm_discr_le_mul_l1Norm_pow_of_even`, `ComplexPoly.norm_discr_le_mul_l1Norm_pow`, `ComplexPoly.norm_discr_le_mul_l1Norm_pow_of_prod` |
| Generator $\ell^1$-norm bound (lines 479–485) | `IntegralGenBounds.exists_infinite_integral_generators_l1Norm_pow_le_discr` |
| Point-configuration invariants (lines 505–510) | `EuclideanConfig.mahlerMeasure`, `EuclideanConfig.discrAbs` |
| Theorem 3 & sharpness | `EuclideanConfig.rpow_mul_discrAbs_le_mahlerMeasure_pow`, `EuclideanConfig.discrAbs_le_mul_mahlerMeasure_pow`, `EuclideanConfig.exponent_two_mul_sub_three_sharp`, `EuclideanConfig.exponent_two_mul_sub_three_sharp_on_sphere` |

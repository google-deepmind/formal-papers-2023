# A Short Proof of the Lagrange–Good Formula Using the Dirac Delta Function (`arXiv:2311.05654v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A short proof of Lagrange-Good formula using Dirac delta function*
- **Author(s)**: Minh-Toan Nguyen
- **Copyright**: Copyright © 2023 Minh-Toan Nguyen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.05654v1 (`arXiv:2311.05654v1`, submitted 2023-11-08); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, analytic steps, and main results of `lagrange-good.tex` (`arXiv:2311.05654v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms or `sorry`s:

- **Section 1 (Formal power series & Theorem 1.1)**: Existence and uniqueness of the formal solution $g_i = X_i f_i(g)$ (`existsUnique_lagrangeGoodSol`), invertibility of $\det(\delta_{ij} - X_i \partial_j f_i(g))$ (`isUnit_det_lagrangeGoodJac`), universal transfer from real polynomials to arbitrary commutative rings `[CommRing R]` (`lagrangeGood_of_real_poly`), and the multivariate Lagrange–Good formula (`lagrangeGood_formula`, `lagrangeGood_formula_unique`, plus explicit `ℝ` and `ℂ` specializations `lagrangeGood_formula_real` and `lagrangeGood_formula_complex`).
- **Section 1–2 (Class $\mathcal{C}$, Dirac delta, and Fourier calculus)**: Smooth compactly supported functions analytic at $0$ (`ClassCFun`), smooth polynomial cutoffs (`ClassCFun.cutoffOfMvPolynomial`), Dirac delta evaluation (`delta_zero_apply`), approximate-identity and global diffeomorphism Dirac delta pullbacks (`tendsto_integral_mul_deltaApprox_comp`, `integral_fourier_diffeomorph_eq`), Fourier inversion on test functions (`fourier_inversion_testFunction`), and Fourier representation of polynomial differential operators (`coordinateDeriv_fourier_eq`, `polyDiffOp_zero_fourier_eq`).
- **Section 3 (Contraction diffeomorphism, Fourier integral $I(x)$, and proof)**: Global $C^\infty$ diffeomorphism property and Jacobian positivity of $u \mapsto u - \mathrm{Diag}(x) f(u)$ for small $x$ (`isContDiffDiffeomorph_lagrangeMap`, `det_fderiv_lagrangeMap_pos`), real-analyticity of the implicit solution $g(x)$ (`analyticAt_lagrangeAnalyticSol_zero`), identification of formal Taylor series (`taylorMvPowerSeries_lagrangeAnalyticSol`, `taylorMvPowerSeries_lagrangeRatio`), equality of the Jacobian ratio and Fourier integral $I(x)$ (`lagrangeRatio_eq_lagrangeFourierIntegral`), uniform rapid Fourier decay (`exists_unif_bound_lagrangeInnerIntegral`), dominated differentiation under the integral sign (`coordinateDeriv_lagrangeFourierIntegral_eqOn`), and the class $\mathcal{C}$ Lagrange–Good identity (`lagrangeGood_classCFun`), together with a coupled two-variable non-vacuity verification (`coupled_two_var_nonvacuity`).

## Module Structure

| Module | Source Coverage | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_05654/` | Umbrella export | Re-exports all paper modules under `Papers.arxiv_2311_05654` |
| `FormalPowerSeries.lean` | Section 1, Theorem 1.1 (Eqs. (1)–(2)) & polynomial transfer | `lagrangeGoodJac`, `lagrangeGoodLHS`, `lagrangeGoodSol`, `existsUnique_lagrangeGoodSol`, `lagrangeGood_of_real_poly` |
| `DiracFourier.lean` | Section 1 Class $\mathcal{C}$; Section 2 (Eqs. (3)–(7)) | `ClassCFun`, `ClassCFun.cutoffOfMvPolynomial`, `delta_zero_apply`, `tendsto_integral_mul_deltaApprox_comp`, `integral_fourier_diffeomorph_eq`, `fourier_inversion_testFunction`, `polyDiffOp_zero_fourier_eq` |
| `TaylorBridge.lean` | Section 1 & Section 3 Taylor germ bridge | `taylorMvPowerSeries`, `norm_sub_truncTotal_taylorMvPowerSeries_le`, `truncTotal_taylorMvPowerSeries_eq_of_norm_sub_le`, `taylorMvPowerSeries_comp`, `taylorMvPowerSeries_pderiv`, `taylorMvPowerSeries_det`, `taylorMvPowerSeries_div` |
| `LagrangeMap.lean` | Section 3 contraction & Jacobian sign | `diagMul`, `fVec`, `lagrangeMap`, `isContDiffDiffeomorph_lagrangeMap`, `det_fderiv_lagrangeMap_pos` |
| `ImplicitDiffeo.lean` | Section 3 implicit solution $g(x)$ & Taylor match | `lagrangeInv`, `lagrangeAnalyticSol`, `existsUnique_lagrangeMap_eq_zero`, `analyticAt_lagrangeAnalyticSol_zero`, `lagrangeRatio`, `taylorMvPowerSeries_lagrangeRatio` |
| `FourierIntegral.lean` | Section 3 Fourier integral $I(x)$ & decay | `classCFunMulProd`, `lagrangeInnerIntegral`, `lagrangeFourierIntegral`, `lagrangeRatio_eq_lagrangeFourierIntegral`, `exists_unif_bound_lagrangeInnerIntegral` |
| `LagrangeGood.lean` | Section 3 proof & Section 1 Theorem 1.1 | `coordinateDeriv_lagrangeFourierIntegral_eqOn`, `lagrangeGood_classCFun`, `lagrangeGood_mvPolynomial_real`, `lagrangeGood_formula`, `lagrangeGood_formula_unique`, `coupled_two_var_nonvacuity` |

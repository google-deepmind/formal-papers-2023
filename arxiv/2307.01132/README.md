# Formalization of *On a characterization theorem in the space $\mathbb{R}^n$* (`arXiv:2307.01132`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization of G.M. Feldman's characterization of independent random vectors in $\mathbb{R}^n$ via conditional symmetry of linear forms, verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

No mathematical discrepancies or statement discrepancies were identified in G.M. Feldman, *On a characterization theorem in the space $\mathbb{R}^n$* (`arXiv:2307.01132`, `main.tex`). All theorems, lemmas, corollaries, remarks, and spectral classification cases in the source paper hold as stated and are formalized directly under standard Lean axioms.

### Formalization Notes

1. **Regular conditional distributions (`IsCondDistribSymmetric`)**: On any finite-dimensional real inner-product space $E$ equipped with its Borel $\sigma$-algebra, `ProbabilityTheory.condDistrib` provides a canonical regular conditional probability kernel of $L_2 = \xi_1 + \alpha \xi_2$ given $L_1 = \xi_1 + \xi_2$. Conditional symmetry is formalized by invariance of `condDistrib L₂ L₁ P` under pushforward by negation (`Measure.map (-id)`), matching the paper's analytic formulation via characteristic functions (`isCondDistribSymmetric_iff_satisfiesHeydeEq`, Lemma 2.2).
2. **Coordinate-free real inner-product space formulation**: Where the paper states results on $\mathbb{R}^n$ equipped with the standard Euclidean inner product $\langle x, y \rangle = \sum_{i=1}^n x_i y_i$ and transpose $\alpha^*$, the formalization states the general theorems over any finite-dimensional real inner-product space $E$ (`[NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]`) using `LinearMap.adjoint`, and specializes to `EuclideanSpace ℝ (Fin n)` for the explicit Jordan block and $\mathbb{R}^2$ normal-form analyses.
3. **Shift normalization in Theorem 2.1**: In Theorem 2.1, Feldman states $\mu_j = (\gamma_j * \omega) * \delta_{x_j}$ with $x_1, x_2 \in \mathbb{R}^n$ arbitrary (and notes in the sharpness converse that if $x_1 + \alpha x_2 = 0$, the convolution belongs to the solution class). Both the necessity direction (`heyde_characterization_rn`, producing unconstrained shifts $x_1, x_2 \in E$) and the sufficiency converse (`heyde_characterization_rn_converse`, assuming $x_1 + \alpha x_2 = 0$) are formalized explicitly.

## Source & Attribution

- **Title**: *On a characterization theorem in the space Rn*
- **Author(s)**: G.M. Feldman
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2307.01132 (`arXiv:2307.01132v1`); DOI: https://doi.org/10.1016/j.jmaa.2023.127583; Journal of Mathematical Analysis and Applications
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

Let $E$ be a finite-dimensional real inner-product space (in particular $E = \mathbb{R}^n$, modeled by `EuclideanSpace ℝ (Fin n)`), let $\alpha \in \operatorname{Aut}(E)$ be an invertible linear operator, and let $\xi_1, \xi_2$ be independent $E$-valued random vectors with distributions $\mu_1, \mu_2$. Heyde's conditional symmetry condition states that the conditional distribution of $L_2 = \xi_1 + \alpha \xi_2$ given $L_1 = \xi_1 + \xi_2$ is symmetric.

Feldman proves that if $K = \operatorname{Ker}(I + \alpha)$, then there exist an $\alpha$-invariant subspace $G \subseteq E$ with $K \cap G = \{0\}$, symmetric Gaussian distributions $\gamma_1, \gamma_2$ supported in $G$, a probability measure $\omega$ supported in $K$, and shifts $x_1, x_2 \in E$ such that

$$\mu_j = (\gamma_j * \omega) * \delta_{x_j} \qquad (j = 1, 2).$$

Moreover, the theorem is sharp: every pair of distributions of this form (with $\gamma_1, \gamma_2$ solving Heyde's equation on $G$ and $x_1 + \alpha x_2 = 0$) satisfies Heyde's conditional symmetry condition. In $\mathbb{R}^2$, Feldman further classifies all possible regimes of $(\mu_1, \mu_2)$ according to the real normal form and eigenvalues of $\alpha$ (Cases 1A, 1B, 2A(i), 2A(ii), and 2B).

## Source-to-Lean Correspondence

| Paper Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_01132`) | Module |
|:--- |:--- |:--- |
| Conditional symmetry & Heyde equation | `IsCondDistribSymmetric`, `SatisfiesHeydeEq` | `Basic.lean` |
| Lemma 2.2 | `isCondDistribSymmetric_iff_satisfiesHeydeEq` | `Basic.lean` |
| Lemma 2.4 ($\alpha = -I$) | `isCondDistribSymmetric_sub_iff_eq` | `Basic.lean` |
| Lemma 2.3 (entire extension & polydisc bound) | `sliceEntireCharFun`, `differentiable_sliceEntireCharFun`, `norm_sliceEntireCharFun_le_zero_slice` | `EntireExtension.lean` |
| Lemma 2.5 Step 1 (3rd-order finite differences on $\operatorname{Range}(I + \widetilde{\alpha})$) | `finDiff`, `finDiff_three_eq_zero_on_range_one_add_adjoint`, `eq_const_mul_sq_of_finDiff_three_eq_zero` | `FiniteDifferences.lean` |
| Lemma 2.5 Step 2 ($2 \times 2$ Jordan block) | `jordanNegOneOp`, `jordanNegOneEquiv`, `twoVarJordan_charFun_second_axis` | `JordanBlock.lean` |
| Lemma 2.5 ($n \times n$ Jordan block & sharpness) | `exists_shift_supported_in_ker_jordanNegOneOp`, `jordanNegOneOp_sharpness` | `JordanInduction.lean` |
| Theorem B ($-1 \notin \operatorname{Spec}(\alpha)$ in $\mathbb{R}^n$) | `isGaussian_of_satisfiesHeydeEq_of_bijective_one_add`, `heyde_theorem_B_dual`, `heyde_theorem_B` | `InvertibleCase.lean` |
| Theorem A (scalar Heyde theorem in $\mathbb{R}$) | `heyde_theorem_A` | `InvertibleCase.lean` |
| Corollary 2.6 (invariant complement $G$) | `exists_invariant_complement_supported_in_ker_add_complement` | `MainTheorem.lean` |
| Remark 2.7 (singularity when $K \subsetneq V_{-1}$) | `singular_of_ker_lt_rootSubspace` | `MainTheorem.lean` |
| Theorem 2.1 (main characterization & converse) | `heyde_characterization_rn`, `heyde_characterization_rn_converse` | `MainTheorem.lean` |
| Section 2 $\mathbb{R}^2$ operators & covariance equation | `diagOp₂`, `jordanOp₂`, `rotScaleOp₂`, `heyde_symmetricGaussian_operator_eq` | `PlaneOperators.lean` |
| Section 2 $\mathbb{R}^2$ Case 1A ($\operatorname{diag}(-1, \lambda_0)$) | `plane_case1A_pos`, `plane_case1A_neg` | `PlaneCases.lean` |
| Section 2 $\mathbb{R}^2$ Case 1B (Jordan cell & $-I$) | `plane_case1B_jordan`, `plane_case1B_scalar` | `PlaneCases.lean` |
| Section 2 $\mathbb{R}^2$ Case 2A(i) ($\operatorname{diag}(\lambda_1, \lambda_2)$) | `plane_case2Ai_pos`, `plane_case2Ai_mixed`, `plane_case2Ai_mixed_right`, `plane_case2Ai_neg` | `PlaneCases.lean` |
| Section 2 $\mathbb{R}^2$ Case 2A(ii) ($[[\lambda_0, 1], [0, \lambda_0]]$ & $\lambda_0 I$) | `plane_case2Aii_jordan_pos`, `plane_case2Aii_jordan_neg`, `plane_case2Aii_scalar_pos`, `plane_case2Aii_scalar_neg` | `PlaneCases.lean` |
| Section 2 $\mathbb{R}^2$ Case 2B ($x_0 \pm i y_0$) | `plane_case2B_complex` | `PlaneCases.lean` |
| Section 2 $\mathbb{R}^2$ basis-free classification & witness | `exists_real_normal_form_two`, `plane_spectral_classification`, `exists_plane_case1A_nondegenerate_witness` | `PlaneClassification.lean` |

## Module Structure

- `Papers/arxiv_2307_01132/` — Top-level export module re-exporting all formalization components.
- `Papers/arxiv_2307_01132/Basic.lean` — Conditional distribution symmetry, Heyde's characteristic-function equation (Lemma 2.2), and the $\alpha = -I$ case (Lemma 2.4).
- `Papers/arxiv_2307_01132/EntireExtension.lean` — Partial entire extension of characteristic functions along invariant subspaces supporting shifted Gaussians and the polydisc ridge bound (Lemma 2.3).
- `Papers/arxiv_2307_01132/FiniteDifferences.lean` — Third-order finite-difference elimination on $\operatorname{Range}(I + \widetilde{\alpha})$ for quadratic polynomials.
- `Papers/arxiv_2307_01132/JordanBlock.lean` — Jordan block operator $\alpha_n$ for eigenvalue $-1$ and the $2 \times 2$ base analysis.
- `Papers/arxiv_2307_01132/JordanInduction.lean` — Inductive dimension reduction for $\alpha_n$ ($n \ge 2$) and sharpness converse (Lemma 2.5).
- `Papers/arxiv_2307_01132/InvertibleCase.lean` — Heyde's theorem when $I + \alpha$ is invertible (Theorem B and scalar Theorem A).
- `Papers/arxiv_2307_01132/MainTheorem.lean` — Fitting and Jordan chain decomposition (Corollary 2.6, Remark 2.7), main characterization theorem in $\mathbb{R}^n$ (Theorem 2.1), and sharpness converse.
- `Papers/arxiv_2307_01132/PlaneOperators.lean` — Canonical $2 \times 2$ normal-form operators and symmetric Gaussian covariance equation.
- `Papers/arxiv_2307_01132/PlaneCases.lean` — Complete case-by-case classification in $\mathbb{R}^2$ (Cases 1A, 1B, 2A(i), 2A(ii), 2B).
- `Papers/arxiv_2307_01132/PlaneClassification.lean` — Real normal-form similarity, basis-free classification in $\mathbb{R}^2$, and concrete non-vacuity witness.

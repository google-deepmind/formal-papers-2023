# An Elementary Formal Proof of the Group Law on Weierstrass Elliptic Curves in any Characteristic (`arXiv:2302.10640v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of all definitions, constructions, intermediate lemmas, propositions, remarks, and theorems from David Kurniadi Angdinata and Junyan Xu (`arXiv:2302.10640v2`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *An Elementary Formal Proof of the Group Law on Weierstrass Elliptic Curves in any Characteristic*
- **Author(s)**: David Kurniadi Angdinata, Junyan Xu
- **Copyright**: Copyright © 2023 David Kurniadi Angdinata and Junyan Xu
- **Source**: <https://arxiv.org/abs/2302.10640> (`arXiv:2302.10640v2`); arXiv `cs.LO` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>, legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

1. **Sign in intermediate polynomial identity in the proof of Lemma 10 (`main.tex` line 447, `arXiv:2302.10640v2`)**:
   - **Compiled statement**: Following the definition $W_X(X, Y) := a_1 Y - (3X^2 + 2a_2 X + a_4)$ (`main.tex` line 181), the proof of Lemma 10 (`main.tex` line 447) displays the polynomial combination
     $$W_X(x, y) = -(X + 2x + a_2)(X - x) + a_1(Y - y) + (X^2 + (x + a_2)X + (x^2 + a_2 x + a_4) - a_1 Y)$$
     in $F[X, Y]$.
   - **Note**: Expanding the right-hand side yields $3x^2 + 2a_2 x + a_4 - a_1 y = -W_X(x, y)$ rather than $+W_X(x, y)$.
   - **Counterexample**: [`Papers.arxiv_2302_10640.polynomialX_identity_sign_counterexample`](Papers/arxiv_2302_10640/ClassGroupHom.lean) exhibits the nonsingular elliptic curve $W : Y^2 + Y = X^3 - X$ over $\mathbb{Q}$ ($\Delta_W = 37 \ne 0$) and the nonsingular point $(x, y) = (0, 0) \in W(\mathbb{Q})$, where $W_X(0, 0) = 1$ whereas the displayed right-hand side evaluates to $-1$.
   - **Repair & downstream impact**: [`Papers.arxiv_2302_10640.neg_C_C_evalEval_polynomialX_eq`](Papers/arxiv_2302_10640/ClassGroupHom.lean) proves the exact identity for $-W_X(x, y)$ and [`Papers.arxiv_2302_10640.C_C_evalEval_polynomialX_eq`](Papers/arxiv_2302_10640/ClassGroupHom.lean) gives the negated right-hand side equal to $+W_X(x, y)$. Because any ideal $I \subseteq F[X, Y]$ is closed under negation, $-W_X(x, y) \in I$ still yields $W_X(x, y) \in I$; thus $I = F[X, Y]$ (`span_neg_mul_poly_eq_top`), Lemma 10 (`XYIdeal_neg_mul_eq`), and all downstream theorems hold without modification.

## Formalization Scope & Structure

All declarations live strictly inside `namespace Papers.arxiv_2302_10640` and are stated directly on canonical shared carriers (`WeierstrassCurve`, `WeierstrassCurve.VariableChange`, `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.CoordinateRing`, `WeierstrassCurve.Affine.FunctionField`, `FractionalIdeal`, `ClassGroup`, `AlgebraicGeometry.Scheme`, `AlgebraicGeometry.Proj`, and `WeierstrassCurve.projModel`).

1. **[`Papers/arxiv_2302_10640/PointAddition.lean`](Papers/arxiv_2302_10640/PointAddition.lean)** — Subsection 2.3 (`main.tex` lines 217–350):
   - Negation polynomial `σ_X(Y) = -Y - (a₁X + a₃)` (`evalEval_negPolynomial`, `negY_involutive`, `equation_negY_iff`, `evalEval_polynomialY_negY_eq_sub`) and **Lemma 5** (`nonsingular_neg_of_nonsingular`, `nonsingular_neg_iff`).
   - Line polynomial `λ(X)`, addition polynomial `W(X, λ(X))`, chord-and-tangent `slope` across all three cases (`slope_of_y_eq`, `slope_of_y_ne`, `slope_of_y_ne_eq_neg_div`, `slope_of_x_ne`), **Equation (1)** (`addPolynomial_slope_eq_neg_mul`), and formal chain-rule derivative (`derivative_addPolynomial_eq`, `eval_polynomialX_add_C_slope_mul_eval_polynomialY`).
   - **Lemma 6** (`nonsingular_negAdd_of_nonsingular`, `nonsingular_add_of_nonsingular`) and all point-addition branches (`point_zero_add`, `point_add_zero`, `point_add_of_x_eq_of_y_eq`, `point_add_some_of_ne`, `point_add_of_y_ne`, `point_add_self_of_y_ne`, `point_add_of_x_ne`, `point_add_neg_self`, `point_neg_add_self`).

2. **[`Papers/arxiv_2302_10640/WeierstrassEquations.lean`](Papers/arxiv_2302_10640/WeierstrassEquations.lean)** — Subsections 2.1–2.2 (`main.tex` lines 107–109, 121–214):
   - Standard quantities `b₂, b₄, b₆, b₈`, syzygy `4 b₈ = b₂ b₆ - b₄²` (`four_mul_b₈_eq`), discriminant `Δ` (`Δ_eq`, `Δ_eq_expanded`), and elliptic-curve unit-discriminant characterization (`isElliptic_iff_exists_unit_Δ`, `isElliptic_iff_Δ_ne_zero`).
   - Admissible linear variable changes `(X, Y) ↦ (u²X + r, u³Y + u²sX + t)` (`variableChange_mk_a₁`–`a₆`, `variableChange_mk_b₂`–`b₈`, `variableChange_Δ_eq`), completing the square (`completeSquareVariableChange_spec`) when `2 ≠ 0`, and completing the cube (`completeSquareAndCubeVariableChange_spec`) when `2 ≠ 0` and `3 ≠ 0`.
   - Formal `Y`-derivative identity (`polynomialY_eq_derivative`), elementary translation proof that `Δ ≠ 0` implies affine nonsingularity (`nonsingular_zero_iff`, `nonsingular_zero_of_Δ_ne_zero`, `nonsingular_iff_variableChange`, `nonsingular_of_Δ_ne_zero`), and the converse equivalence over `AlgebraicClosure F` (`exists_singular_of_Δ_eq_zero`, `nonsingular_algebraicClosure_iff_Δ_ne_zero`).

3. **[`Papers/arxiv_2302_10640/CoordinateRingNorm.lean`](Papers/arxiv_2302_10640/CoordinateRingNorm.lean)** — Subsections 3.1 and 3.3 (`main.tex` lines 389–415, 520–575):
   - Monicity and `Y`-degree `2` of `W(X, Y)` (`monic_weierstrassPolynomial`, `degree_weierstrassPolynomial`, `natDegree_weierstrassPolynomial`), irreducibility via monic linear factorization `(Y - p(X))(Y - q(X))` (`exists_monic_linear_factors_of_mul_eq`, `irreducible_weierstrassPolynomial`), and **Lemma 8** (`isDomain_coordinateRing`).
   - Explicit `{1, Y}`-basis coordinates and `2 × 2` multiplication matrix (`eq_smul_basis_repr`, `basis_repr_smul`, `leftMulMatrix_smul_basis_eq`, `norm_smul_basis_eq`), **Lemma 14** (`degree_norm_smul_basis_eq`), `degree_norm_ne_one`, and `natDegree_norm_ne_one`.
   - **Lemma 16** (`exists_smithNormalForm_leftMulMatrix`, `quotientSpanEquivProd`, `finiteDimensional_quotient_span`, `not_finiteDimensional_quotient_span_zero`, `finrank_quotient_span_eq_natDegree_norm_of_ne_zero`, `degree_norm_eq_finrank_quotient_span_of_ne_zero`).

4. **[`Papers/arxiv_2302_10640/ClassGroupHom.lean`](Papers/arxiv_2302_10640/ClassGroupHom.lean)** — Subsection 3.2 (`main.tex` lines 423–512):
   - Coordinate-ring generators `X - x`, `Y - y(X)` and non-vanishing (`XClass_ne_zero`, `YClass_ne_zero`), **Lemma 10** (`span_neg_mul_poly_eq_top`, `span_neg_mul_aux_eq_top`, `XYIdeal_neg_mul_eq`), and invertible fractional ideals (`XYIdeal_coe_mul_inv_eq_one`, `nonsingularXYIdealUnit`, `nonsingularXYIdealUnit_eq_XYIdeal'`).
   - **Lemma 12** (`span_XClass_XClass_Y_sub_negPolynomial_eq_top`, `XYIdeal_mul_XYIdeal_eq`, `XIdeal_mul_XYIdeal_mul_XYIdeal_eq`), **Remark 13, Equation (2)** (`XYIdeal_mul_three_eq_YIdeal`), and the additive class-group homomorphism `pointToClass : W.toAffine.Point →+ Additive (ClassGroup W.toAffine.CoordinateRing)` (`classGroup_mk_neg_mul_eq_one`, `classGroup_mk_mul_eq`, `pointToClassFun`, `pointToClass`, `pointToClass_eq_toClass`).

5. **[`Papers/arxiv_2302_10640/GroupLaw.lean`](Papers/arxiv_2302_10640/GroupLaw.lean)** — Section 3 and Subsection 3.3 (`main.tex` lines 353–364, 515–607):
   - Cancellation equivalences (`point_add_eq_zero_iff`, `point_neg_add_eq_zero_iff`), explicit polynomial division and `R[W] ⧸ ⟨X - x, Y - y⟩ ≃ₐ[R] R` (`weierstrassPolynomial_eq_linear_comb`, `evalXYAlgHom`, `ker_evalXYAlgHom`, `quotientXYIdealAlgEquiv`, `finrank_quotient_XYIdeal_eq_one`).
   - **Lemma 17** (`not_span_singleton_eq_XYIdeal`, `not_isPrincipal_XYIdeal`, `mk_XYIdeal'_ne_one`, `pointToClass_injective`, `toClass_injective`), together with the Smith-free ideal-norm proof (`xyNormIdeal`, `xyNormIdeal_eq_XIdeal`, `xyNormIdeal_eq_span_range_norm`, `not_span_singleton_eq_XYIdeal_via_idealNorm`).
   - **Proposition 7** (`point_add_comm`, `point_add_assoc`, `pointAddCommGroup`, `pointAddCommGroup_add_eq`) and concrete non-trivial group-law witnesses in characteristics `2`, `3`, and `0` (`charTwo_groupLaw_witness`, `charThree_groupLaw_witness`, `rational_groupLaw_witness`).

6. **[`Papers/arxiv_2302_10640/ProjectiveModel.lean`](Papers/arxiv_2302_10640/ProjectiveModel.lean)** — Section 2 (`main.tex` lines 96–120):
   - Closed immersion of the projective Weierstrass cubic `W.projModel` into `ℙ²_R` (`projModelGradedHom`, `ker_projModelGradedHom`, `projModelClosedImmersion`), geometric elliptic-curve predicate `IsEllipticCurveOver`, **Proposition 1** (`prop_weierstrass_forward`, `prop_weierstrass_converse`, `prop_weierstrass`), discriminant smoothness criterion `isEllipticCurveOver_projModel_iff_Δ_ne_zero`, and witnesses in characteristics `2`, `3`, and `0`.

7. **[`Papers/arxiv_2302_10640/`](Papers/arxiv_2302_10640/)** — root re-export module `Papers.arxiv_2302_10640`.

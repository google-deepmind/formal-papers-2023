# Warped Product Quasi Bi-Slant Submanifolds of Kähler Manifolds (`arXiv:2309.07603`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified during the formalization of *Warped product Quasi Bi-slant Submanifolds of Kaehler Manifolds* by Mehraj Ahmad Lone and Prince Majeed (`arXiv:2309.07603v1`, submitted 2023-09-14, `quasi_bislant.tex`), together with compiling genuine-carrier counterexamples in [`Counterexamples.lean`](Papers/arxiv_2309_07603/Counterexamples.lean) and amended statements in `Papers.arxiv_2309_07603`.

### 1. Section 2, Equation (2.9): Undefined Symbol `T` and Sign of Skew-Adjointness

- **Source location**: `quasi_bislant.tex`, lines 148–152 (`arXiv:2309.07603v1`, submitted 2023-09-14).
- **Source statement**: After decomposing $JX = \phi X + \omega X$ in Equation (2.7) and $JN = BN + CN$ in Equation (2.8), Equation (2.9) states
  $$g(TX, Y) = g(X, TY)$$
  for any $X, Y \in \Gamma(TM)$.
- **Note**: The operator $T$ is undefined in the paper (a typographical substitution for the tangential endomorphism $\phi$), and $\phi$ is skew-adjoint rather than self-adjoint because $g(JX, JY) = g(X, Y)$ and $J^2 = -I$ imply
  $$g(\phi X, Y) = g(JX, Y) = -g(X, JY) = -g(X, \phi Y).$$
- **Compiling Lean counterexample**: [`Papers.arxiv_2309_07603.erratum_eq29_not_selfAdjoint`](Papers/arxiv_2309_07603/Counterexamples.lean) evaluates $M = \bar M = \mathbb{C}^1 \cong \mathbb{R}^2$ (where $\phi = J$) on the orthonormal basis vectors $e_1, e_2$, showing $g(\phi e_1, e_2) = 1 \neq -1 = g(e_1, \phi e_2)$.
- **Amended formalization**: [`Papers.arxiv_2309_07603.inner_tanAlmostComplex_left`](Papers/arxiv_2309_07603/Preliminaries.lean) and [`inner_tanAlmostComplex_right`](Papers/arxiv_2309_07603/Preliminaries.lean) prove $g(\phi_x u, v) = -g(u, \phi_x v)$.

### 2. Section 4, Proposition 4.1 (Equation (4.2)): Omitted Directional Derivative Term

- **Source location**: `quasi_bislant.tex`, lines 258–307 (`arXiv:2309.07603v1`, submitted 2023-09-14).
- **Source statement**: For $X \in \Gamma(D_1)$ and $Y, Z \in \Gamma(D_1 \oplus D_2)$ on a proper quasi bi-slant submanifold of a Kähler manifold, Equation (4.2) asserts
  $$\begin{aligned}
  g(\nabla_X Y, \phi Z)
  &= (\cos^2\theta_1)\, g(\nabla_X QY, \phi Z) + g(A_{\omega\phi QY}\phi Z, X) - (\sin^2\theta_1)\, g(A_{\omega Z}X, QY) \\
  &\quad + (\cos^2\theta_2)\, g(\nabla_X RY, \phi Z) + g(A_{\omega\phi RY}\phi Z, X) - (\sin^2\theta_2)\, g(A_{\omega Z}X, RY) \\
  &\quad + g(\nabla^\perp_X \omega Z, \omega\phi QY) + g(\nabla^\perp_X \omega Z, \omega\phi RY) + g(A_{\omega QY}Z, X) + g(A_{\omega RY}Z, X).
  \end{aligned}$$
- **Note**: In the derivation step between lines 291 and 297, the normal-bundle metric compatibility identity
  $$-g(\bar\nabla_X(\omega\phi QY), \omega Z) = -X\, g(\omega\phi QY, \omega Z) + g(\omega\phi QY, \nabla^\perp_X \omega Z)$$
  is applied without keeping the directional derivative term $-X\, g(\omega\phi QY, \omega Z) - X\, g(\omega\phi RY, \omega Z)$ (which vanishes only when $g(\omega\phi QY + \omega\phi RY, \omega Z)$ is constant along $X$).
- **Compiling Lean counterexample**: [`Papers.arxiv_2309_07603.erratum_prop41_counterexample`](Papers/arxiv_2309_07603/Counterexamples.lean) constructs the proper quasi bi-slant linear isometric immersion `example1ProdImmersion` ($\mathbb{R}^2 \times \mathbb{R}^4 \to \mathbb{C}^7$, $\theta_1 = \theta_2 = \arccos(1/3)$) and evaluates smooth sections $X(p) = (0, e_0) \in \Gamma(D_1)$, $Y(p) = (0, u e_0) \in \Gamma(D_1)$, and $Z(p) = \phi_p(Y(p)) \in \Gamma(D_1)$ at $p_0 = (0, e_0)$, where the omitted derivative term equals $-16/81 \neq 0$, strictly refuting Equation (4.2).
- **Amended formalization**: [`Papers.arxiv_2309_07603.IsQuasiBiSlant.inner_leviCivita_tanAlmostComplex_eq`](Papers/arxiv_2309_07603/CovariantIdentities.lean) establishes the exact identity for arbitrary $X \in \Gamma(TM)$ and $Y, Z \in \Gamma(D_1 \oplus D_2)$ with the directional derivative term $-X(g(\omega\phi QY, \omega Z) + g(\omega\phi RY, \omega Z))$ restored.

### 3. Section 4, Proposition 4.2 (Equation (4.3)): Distribution Hypothesis and Omitted Bracket Terms

- **Source location**: `quasi_bislant.tex`, lines 308–333 (`arXiv:2309.07603v1`, submitted 2023-09-14).
- **Source statement**: On a proper quasi bi-slant submanifold of a Kähler manifold, for $X \in \Gamma(D_1)$ and $Y, Z \in \Gamma(D_1 \oplus D_2)$, Equation (4.3) states
  $$\begin{aligned}
  g([Y, Z], \phi X)
  &= g(A_{\omega\phi Z}\phi X, Y) - g(A_{\omega\phi Y}\phi X, Z) + g(\nabla^\perp_Y \omega X, \omega\phi Z) \\
  &\quad - g(\nabla^\perp_Z \omega X, \omega\phi Y) + g(A_{\omega Z}X, Y) - g(A_{\omega Y}X, Z).
  \end{aligned}$$
- **Note**:
  1. The literal statement (line 315) takes $X \in \Gamma(D_1)$ rather than $X \in \Gamma(D)$ (which the proof uses at line 324 so that $\omega X = 0$ and $\phi X \in \Gamma(D)$). Even on a totally geodesic proper quasi bi-slant submanifold (where $A = 0$ identically and $\nabla^\perp \omega X = 0$ for constant $X$), $g([Y, Z], \phi X)$ can be nonzero when $Y, Z \in \Gamma(D_1)$ are non-commuting (e.g., $g([Y, Z], \phi X) = -1/3 \neq 0$ while the right-hand side is $0$).
  2. Even after restricting to $X \in \Gamma(D)$ (where $\omega X = 0$), subtracting Equation (4.4) from Equation (4.5) retains the Levi-Civita bracket terms
     $$(\cos^2\theta_1)\, g(\nabla_{QY}QZ - \nabla_{QZ}QY, \phi X) + (\cos^2\theta_2)\, g(\nabla_{RY}RZ - \nabla_{RZ}RY, \phi X),$$
     which vanish only under the additional assumption that $D_1$ and $D_2$ are integrable (involutive).
- **Compiling Lean counterexamples**:
  - [`Papers.arxiv_2309_07603.erratum_prop42_literal_counterexample`](Papers/arxiv_2309_07603/Counterexamples.lean) provides a counterexample to the literal statement under `IsProperQuasiBiSlant` ($\theta_1 = \theta_2 = \arccos(1/3)$) and $X, Y, Z \in \Gamma(D_1)$ on `example1ProdImmersion` ($A = 0$, $\nabla^\perp \omega X = 0$), where $g([Y, Z]_{p_0}, \phi_{p_0} X_{p_0}) = -1/3 \neq 0$ while the entire right-hand side is $0$.
  - [`Papers.arxiv_2309_07603.erratum_prop42_counterexample`](Papers/arxiv_2309_07603/Counterexamples.lean) refutes Equation (4.3) even when $X \in \Gamma(D)$: on $M = \bar M = \mathbb{C}^2 \cong \mathbb{R}^4$ ($A = 0$, $\omega = 0$) with $D(x) = \mathrm{span}\{e_1 + x_3 e_3 + x_4 e_4,\; e_2 - x_4 e_3 + x_3 e_4\}$ and $D_1(x) = \mathrm{span}\{Y(x), Z(x)\}$ ($\theta_1 = 0$, $D_2 = \{0\}$), $[Y, Z]_0 = -2 e_2 \in D_0$ gives $g([Y, Z]_0, \phi_0 X_0) = -2 \neq 0$ while the right-hand side vanishes identically.
- **Amended formalization**: [`Papers.arxiv_2309_07603.IsQuasiBiSlant.inner_mlieBracket_tanAlmostComplex_eq`](Papers/arxiv_2309_07603/CovariantIdentities.lean) proves the exact identity for $X \in \Gamma(D)$ and $Y, Z \in \Gamma(D_1 \oplus D_2)$ with the $(\cos^2\theta_1)$ and $(\cos^2\theta_2)$ Levi-Civita difference terms explicitly present.

### 4. Section 7, Example 1: Non-Orthogonality of $D_1$ and $D_2$ in $\mathbb{C}^6$

- **Source location**: `quasi_bislant.tex`, lines 450–502 (`arXiv:2309.07603v1`, submitted 2023-09-14).
- **Source statement**: Example 1 defines $\chi : \mathbb{R}^6 \to \mathbb{C}^6$ by
  $$\chi(u,v,w,r,s,t) = (u\cos\theta_1, v\cos\theta_1, u\sin\theta_1, v\sin\theta_1, w\cos\theta_2, r\cos\theta_2, w\sin\theta_2, r\sin\theta_2, -u-w+v+r, u+w+v+r, s, t)$$
  and states that $D = \mathrm{span}\{Z_5, Z_6\}$, $D_1 = \mathrm{span}\{Z_1, Z_2\}$, and $D_2 = \mathrm{span}\{Z_3, Z_4\}$ give a proper quasi bi-slant submanifold of $\mathbb{C}^6$ with induced metric $ds^2 = ds^2 + dt^2 + 3(du^2 + dv^2) + 3(dw^2 + dr^2)$ (and writes $g_{M_2} = 3(du^2 + dv^2) + dw^2 + dr^2$ on line 498).
- **Note**: Because $(u, v)$ and $(w, r)$ share the same $(x_5, y_5)$ coordinates $(-u-w+v+r, u+w+v+r)$, the basis vectors of $D_1$ and $D_2$ fail to be orthogonal:
  $$g(Z_1, Z_3) = (-1)(-1) + 1\cdot 1 = 2 \neq 0, \qquad g(Z_2, Z_4) = 1\cdot 1 + 1\cdot 1 = 2 \neq 0$$
  (producing cross terms $4\,du\,dw + 4\,dv\,dr$ in the induced metric of $\chi$ in $\mathbb{C}^6$, in addition to the omitted coefficient $3$ before $dw^2 + dr^2$ on line 498).
- **Compiling Lean counterexample & repaired realization**:
  - [`Papers.arxiv_2309_07603.example1_Z1_Z3_inner_ne_zero`](Papers/arxiv_2309_07603/Counterexamples.lean) proves $g(Z_1, Z_3) = 2$ and $g(Z_2, Z_4) = 2$ for the $\mathbb{C}^6$ immersion `example1Immersion`.
  - [`Papers.arxiv_2309_07603.example1RepairedImmersion`](Papers/arxiv_2309_07603/Examples.lean) and [`example1Repaired_orthogonal`](Papers/arxiv_2309_07603/Examples.lean) place $(-u+v, u+v)$ in $(x_5, y_5)$ and $(-w+r, w+r)$ in $(x_6, y_6)$ inside $\mathbb{C}^7 \cong \mathbb{R}^{14}$, preserving the slant angles $\theta_1 = \theta_2 = \arccos(1/3)$ while making $D, D_1, D_2$ and $J(D_1), D_2$ strictly orthogonal with induced metric $ds^2 + dt^2 + 3(du^2 + dv^2 + dw^2 + dr^2)$, and [`isWarpedProductQuasiBiSlant_example1Prod`](Papers/arxiv_2309_07603/Examples.lean) instantiates `IsProperQuasiBiSlant` and `IsWarpedProductQuasiBiSlant` on this immersion.

### 5. Section 7, Example 2: Warped Product Factorization of the Induced Metric

- **Source location**: `quasi_bislant.tex`, lines 503–549 (`arXiv:2309.07603v1`, submitted 2023-09-14).
- **Source statement**: Example 2 defines $\chi : \mathbb{R}^5 \to \mathbb{C}^5$ with tangent distributions $D = \mathrm{span}\{v_4, v_5\}$, $D_1 = \mathrm{span}\{v_2, v_3\}$ ($\theta_1 = \arccos(1/3)$), $D_2 = \mathrm{span}\{v_1\}$ ($\theta_2 = \pi/2$), and induced metric
  $$ds^2 = ds^2 + dt^2 + 3(dv^2 + dw^2) + (v^2 + w^2)\,du^2,$$
  and writes (lines 546–548) $g_{M_T} = ds^2 + dt^2$, $g_{M_2} = 3(dv^2 + dw^2) + du^2$, $M_2 = M_{\theta_1} \times M_\perp$, and warping function $f = \sqrt{v^2 + w^2}$ as a realization of Case (2) of Theorem 6.1 (a warped product $M_T \times_f M_2$ where $f \in C^\infty(M_1)$).
- **Note**: In the induced metric $ds^2 + dt^2 + 3(dv^2 + dw^2) + (v^2 + w^2)\,du^2$, the warping factor $f = \sqrt{v^2 + w^2}$ depends on the $M_{\theta_1}$ coordinates $(v, w)$ rather than the $M_T$ coordinates $(s, t)$, and scales only the anti-invariant factor $du^2$ (not $3(dv^2 + dw^2)$). Thus $\chi$ actually realizes the warped product $(M_T \times M_{\theta_1}) \times_f M_\perp$ rather than $M_T \times_f (M_{\theta_1} \times M_\perp)$: writing $g_{M_T} + f^2 g_{M_2}$ with $g_{M_2} = 3(dv^2 + dw^2) + du^2$ produces a $dv^2$ coefficient of $3(v^2 + w^2)$ instead of $3$.
- **Compiling Lean counterexample**: [`Papers.arxiv_2309_07603.erratum_example2_metric_mismatch`](Papers/arxiv_2309_07603/Counterexamples.lean) evaluates $\chi$ at $(u, v, w, s, t) = (0, 2, 0, 0, 0)$ in $\partial/\partial v$, proving $g(\chi_* e_v, \chi_* e_v) = 3 \neq 12 = (v^2 + w^2)\cdot 3$.
- **Verified positive content**: [`Papers.arxiv_2309_07603.example2Immersion_fderiv_basis`](Papers/arxiv_2309_07603/Examples.lean), [`example2_metric_coeffs`](Papers/arxiv_2309_07603/Examples.lean), [`example2_quasiBiSlant_identities`](Papers/arxiv_2309_07603/Examples.lean), and [`example2_warping_nonconstant`](Papers/arxiv_2309_07603/Examples.lean) verify the coordinate differentials $v_1,\dots,v_5$, the true induced metric coefficients $\|v_1\|^2 = v^2+w^2$, $\|v_2\|^2 = \|v_3\|^2 = 3$, pairwise orthogonality, the slant angle $\theta_1 = \arccos(1/3)$, anti-invariance $\theta_2 = \pi/2$, and non-constancy of $f = \sqrt{v^2 + w^2}$.

## Source & Attribution

- **Title**: *Warped product Quasi Bi-slant Submanifolds of Kaehler Manifolds*
- **Author(s)**: Mehraj Ahmad Lone, Prince Majeed
- **Copyright**: Copyright © 2023 Mehraj Ahmad Lone, Prince Majeed (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07603 (`arXiv:2309.07603v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers *Warped product Quasi Bi-slant Submanifolds of Kaehler Manifolds* by Mehraj Ahmad Lone and Prince Majeed (`arXiv:2309.07603v1`, submitted 2023-09-14, source file `quasi_bislant.tex`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

The formalization models almost-Hermitian and Kähler manifolds, isometric immersions, pullback and normal connections, shape operators, second fundamental forms, and warped product Riemannian manifolds on canonical Riemannian manifold and vector-bundle carriers (`TauCeti.SmoothAlmostComplexStructure`, `IsKahlerStructure`, `TauCeti.IsIsometricImmersion`, `pullbackCovDeriv`, `normalCovDeriv`, `immersionShapeOperator`, `manifoldSecondFundamentalForm`, and `IsWarpedProduct`). All declarations are isolated inside `namespace Papers.arxiv_2309_07603`.

Where statements in `arXiv:2309.07603v1` contain missing derivative or bracket terms, undefined/mis-signed symbols, or non-orthogonal or mis-factorized example coordinates, we prove the sharp amended statements, include explicit genuine-carrier compiling counterexamples for the unedited statements, and document all five discrepancies in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section (`quasi_bislant.tex`) | Lean Module | Key Declarations (`Papers.arxiv_2309_07603.*`) |
| --- | --- | --- |
| Top-level export | [`Papers/arxiv_2309_07603/`](Papers/arxiv_2309_07603/) | Re-exports all paper submodules |
| Section 2, Eqs. (2.1)–(2.9) | [`Preliminaries.lean`](Papers/arxiv_2309_07603/Preliminaries.lean) | `pullbackCovDeriv_apply_J`, `inner_pullbackCovDeriv_mfderiv_eq_inner_leviCivita`, `inner_pullbackCovDeriv_mfderiv_normal_eq`, `inner_pullbackCovDeriv_normal_eq_normalCovDeriv`, `tanAlmostComplex` ($\phi$), `norAlmostComplex` ($\omega$), `norTanAlmostComplex` ($B$), `norNorAlmostComplex` ($C$), `mfderiv_tanAlmostComplex_add_norAlmostComplex`, `mfderiv_norTanAlmostComplex_add_norNorAlmostComplex`, `inner_tanAlmostComplex_left` |
| Section 2, classes (1)–(6) & Definition 2.1 | [`SubmanifoldClasses.lean`](Papers/arxiv_2309_07603/SubmanifoldClasses.lean) | `stdComplexStructure`, `isKahlerStructure_stdComplexStructure`, `IsSlantSubmanifold`, `IsProperSlantSubmanifold`, `IsInvariantSubmanifold`, `IsAntiInvariantSubmanifold`, `IsSemiInvariantSubmanifold`, `IsSemiSlantSubmanifold`, `IsHemiSlantSubmanifold`, `IsBiSlantSubmanifold`, `IsProperBiSlantSubmanifold` |
| Section 3, Definition 3.1, Eqs. (3.1)–(3.5) & Lemmas 3.3–3.4; Section 4, Eq. (4.1) | [`QuasiBiSlant.lean`](Papers/arxiv_2309_07603/QuasiBiSlant.lean) | `IsOrthogonalDecomp₃`, `IsQuasiBiSlant`, `IsProperQuasiBiSlant`, `IsQuasiBiSlant.J_mfderiv_decomp`, `muSubmodule`, `normal_sup_muSubmodule`, `IsQuasiBiSlant.tanAlmostComplex_sq_of_mem_D₁`, `IsQuasiBiSlant.inner_tanAlmostComplex_of_mem_D₁`, `IsQuasiBiSlant.inner_norAlmostComplex_of_mem_D₁`, `IsQuasiBiSlant.tanAlmostComplex_sq_of_mem_D₂`, `IsQuasiBiSlant.inner_tanAlmostComplex_of_mem_D₂`, `IsQuasiBiSlant.inner_norAlmostComplex_of_mem_D₂` |
| Section 4, Propositions 4.1 & 4.2 (Eqs. (4.2)–(4.5)) | [`CovariantIdentities.lean`](Papers/arxiv_2309_07603/CovariantIdentities.lean) | `IsQuasiBiSlant.inner_leviCivita_tanAlmostComplex_eq`, `IsQuasiBiSlant.inner_mlieBracket_tanAlmostComplex_eq`, `IsQuasiBiSlant.sin_sq_mul_inner_mlieBracket_of_mem_D₁`, `IsQuasiBiSlant.sin_sq_mul_inner_mlieBracket_of_mem_D₂` |
| Section 5, Eq. (5.1) & Lemma 5.1 | [`WarpedProductBase.lean`](Papers/arxiv_2309_07603/WarpedProductBase.lean) | `horizSubmodule`, `vertSubmodule`, `leviCivita_prodVectorField_horiz_vert`, `leviCivita_prodVectorField_vert_horiz`, `IsWarpedProductQuasiBiSlant`, `IsWarpedProductQuasiBiSlant.inner_secondFundamentalForm_horiz_norAlmostComplex_vert`, `IsWarpedProductQuasiBiSlant.inner_secondFundamentalForm_horiz_norAlmostComplex_vert_stmt` |
| Section 5, Lemma 5.2; Section 6, Eqs. (6.1)–(6.4) & Theorem 6.1 | [`WarpedProduct.lean`](Papers/arxiv_2309_07603/WarpedProduct.lean) | `IsWarpedProductQuasiBiSlant.inner_secondFundamentalForm_norAlmostComplex_symm`, `IsWarpedProductQuasiBiSlant.warpedProduct_quasiBiSlant_dichotomy`, `IsWarpedProductQuasiBiSlant.warpedProduct_quasiBiSlant_const_or_antiInvariant` |
| Section 7, Examples 1 & 2, concrete Theorem 6.1 witness | [`Examples.lean`](Papers/arxiv_2309_07603/Examples.lean) | `example1Immersion`, `example1RepairedImmersion`, `example1ProdImmersion`, `isWarpedProductQuasiBiSlant_example1Prod`, `example2Immersion`, `example2Immersion_fderiv_basis`, `example2_metric_coeffs`, `example2_quasiBiSlant_identities`, `example2_warping_nonconstant` |
| `## Formalization Notes` genuine-carrier counterexamples | [`Counterexamples.lean`](Papers/arxiv_2309_07603/Counterexamples.lean) | `erratum_eq29_not_selfAdjoint`, `erratum_prop41_counterexample`, `erratum_prop42_literal_counterexample`, `erratum_prop42_counterexample`, `example1_Z1_Z3_inner_ne_zero`, `erratum_example2_metric_mismatch` |

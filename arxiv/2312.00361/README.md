# Formalization of `arXiv:2312.00361`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title:** *Matrix representations of linear transformations on bicomplex space*
**Authors:** Anjali, Fahed Zulfeqarr, Akhil Prakash, Prabhat Kumar (2023)
**Source:** [arXiv:2312.00361](https://arxiv.org/abs/2312.00361) (`arXiv:2312.00361v1`, 2023-12-01)
**Umbrella module:** `Papers.arxiv_2312_00361` (`Papers/arxiv_2312_00361/`)

## Formalization Notes

Paper: Anjali, Fahed Zulfeqarr, Akhil Prakash, and Prabhat Kumar, *"Matrix representations of
linear transformations on bicomplex space"*, [arXiv:2312.00361](https://arxiv.org/abs/2312.00361)
(`arXiv:2312.00361v1`, 2023-12-01).

All main theorems, propositions, corollaries, and examples in Sections 1, 3, and 4 hold as stated.
Two minor statement discrepancies in Section 2 of `arXiv:2312.00361v1` surfaced during
formalization and are recorded below together with machine-checked counterexamples and sharp
characterizations.

---

### 1. Unprojected Equality in Section 2, Remark 2.4, Equation (5)

#### Source Location

* **Section 2, Remark 2.4, Equation (5) (`main.tex`, lines 253–263 of `arXiv:2312.00361v1`):**
  For a bicomplex-linear transformation $T \colon \mathbb{C}_2^n \to \mathbb{C}_2^m$ (Definition
  2.2) and $(\xi_1, \dots, \xi_n) \in \mathbb{C}_2^n$ with
  $T(\xi_1, \dots, \xi_n) = (\eta_1, \dots, \eta_m)$, from the valid decomposition
  $$e_1 T(\xi_1^-, \dots, \xi_n^-) + e_2 T(\xi_1^+, \dots, \xi_n^+)
    = e_1 (\eta_1^-, \dots, \eta_m^-) + e_2 (\eta_1^+, \dots, \eta_m^+)$$
  Equation (5) writes
  $$\Rightarrow T(\xi_1^-, \xi_2^-, \dots, \xi_n^-) = (\eta_1^-, \eta_2^-, \dots, \eta_m^-).$$

#### Mathematical Analysis

Uniqueness of the idempotent decomposition $e_1 A + e_2 B = e_1 C + e_2 D \implies A = C$ requires
both $A, B$ and $C, D$ to have complex ($\mathbb{C}_1$) entries, whereas
$T(\xi_1^-, \dots, \xi_n^-) \in \mathbb{C}_2^m$ is a bicomplex vector whose $e_1$- and
$e_2$-components need not coincide. For instance, at $n = m = 1$, the map
$$T \colon \mathbb{C}_2^1 \to \mathbb{C}_2^1, \qquad T(\zeta) = (e_1 + 2 e_2)\,\zeta$$
is a $\mathbb{C}_2$-linear transformation in the sense of Definition 2.2. At $\xi = (1)$, one has
$\xi^- = (1)$ and $\eta = T(1) = (e_1 + 2 e_2)$ with $\eta^- = (1)$, so
$$T(\xi^-) = (e_1 + 2 e_2) \neq (1) = \eta^-.$$

Multiplying $e_1 T(\xi^-) + e_2 T(\xi^+) = e_1 \eta^- + e_2 \eta^+$ by $e_1$ (respectively $e_2$)
instead gives the projected identity $(T(\xi^-))^- = \eta^-$ (respectively $(T(\xi^+))^+ = \eta^+$),
equivalently $e_1 T(\xi^-) = e_1 \eta^-$ — which is Equation (6) immediately following on line 268
of `main.tex`. Consequently, Equations (6)–(9) and both five-step equality chains in Remark 2.4
(`main.tex`, lines 268–300) hold unconditionally for every $\mathbb{C}_2$-linear transformation $T$.
Moreover, the unprojected equality $T(\xi^-) = \eta^-$ holds for all $\xi \in \mathbb{C}_2^n$ if and
only if $T$ maps $\mathbb{C}_1^n$ into $\mathbb{C}_1^m$.

#### Lean Declarations (`Papers/arxiv_2312_00361/LinearOperators.lean`)

* Counterexamples: `Bicomplex.counterexampleRemark24_ne`,
  `Bicomplex.exists_bicomplex_linearMap_apply_embedVec_vecMinus_ne`.
* Projected identities and Remark 2.4 chains: `Bicomplex.vecMinus_apply_embedVec_vecMinus`,
  `Bicomplex.vecPlus_apply_embedVec_vecPlus`, `Bicomplex.e₁_smul_apply_embedVec_vecMinus`,
  `Bicomplex.apply_e₁_smul_embedVec_vecMinus`,
  `Bicomplex.peirceMap₁_vec_eq_e₁_smul_embedVec_vecMinus` (and companions).
* Necessary and sufficient condition for the unprojected equality:
  `Bicomplex.forall_apply_embedVec_vecMinus_eq_iff`,
  `Bicomplex.forall_apply_embedVec_vecMinus_eq_iff_vecMinus_eq_vecPlus`.

---

### 2. Bicomplex-Linearity of Maps in $L_1^{nm} \times_e L_1^{nm}$

#### Source Location

* **Section 2, closing paragraph (`main.tex`, lines 303–304 of `arXiv:2312.00361v1`):**
  > Furthermore, we have defined another map in definition $3.2$ for which this notion is not true
  > because the map define in there is not linear with respect to bicomplex numbers.
* **Section 4, Definition 4.1 (`main.tex`, lines 434–435 of `arXiv:2312.00361v1`).**

#### Mathematical Analysis

In Definition 3.2 (`main.tex`, lines 334–343), given $\mathbb{C}_1$-linear maps
$T_1, T_2 \in L_1^{nm} = \mathrm{Hom}_{\mathbb{C}_1}(\mathbb{C}_1^n, \mathbb{C}_1^m)$, the map
$f = e_1 T_1 + e_2 T_2 \colon \mathbb{C}_2^n \to \mathbb{C}_2^m$ is defined by
$$f(\xi) = e_1 \cdot T_1(\xi^-) + e_2 \cdot T_2(\xi^+).$$
For any bicomplex scalar $\alpha = \alpha^- e_1 + \alpha^+ e_2 \in \mathbb{C}_2$ and any
$\xi \in \mathbb{C}_2^n$, Remark 1.1 implies $(\alpha \xi)^- = \alpha^- \xi^-$ and
$(\alpha \xi)^+ = \alpha^+ \xi^+$ with $\alpha^-, \alpha^+ \in \mathbb{C}_1$. By
$\mathbb{C}_1$-linearity of $T_1, T_2$ and $e_1^2 = e_1$, $e_2^2 = e_2$, $e_1 e_2 = 0$,
$$f(\alpha \xi)
  = e_1 T_1(\alpha^- \xi^-) + e_2 T_2(\alpha^+ \xi^+)
  = \alpha^- e_1 T_1(\xi^-) + \alpha^+ e_2 T_2(\xi^+)
  = (\alpha^- e_1 + \alpha^+ e_2)\bigl(e_1 T_1(\xi^-) + e_2 T_2(\xi^+)\bigr)
  = \alpha f(\xi).$$
Hence every element $f \in L_1^{nm} \times_e L_1^{nm}$ (including when $T_1 \neq T_2$) is in fact
linear over $\mathbb{C}_2$ in the sense of Definition 2.2. More sharply, inside the
$4mn$-dimensional $\mathbb{C}_1$-vector space $L_2^{nm} = \mathrm{Hom}_{\mathbb{C}_1}(\mathbb{C}_2^n,
\mathbb{C}_2^m)$, a $\mathbb{C}_1$-linear map belongs to $L_1^{nm} \times_e L_1^{nm}$ if and only if
it is $\mathbb{C}_2$-linear, yielding a canonical $\mathbb{C}_1$-linear isomorphism
$$L_1^{nm} \times_e L_1^{nm} \simeq_{\mathbb{C}_1} \mathrm{Hom}_{\mathbb{C}_2}(\mathbb{C}_2^n,
  \mathbb{C}_2^m).$$
By contrast, $L_2^{nm}$ for $m, n \ge 1$ genuinely contains $\mathbb{C}_1$-linear maps outside
$L_1^{nm} \times_e L_1^{nm}$ (such as componentwise bicomplex conjugation
$z_1 + i_2 z_2 \mapsto z_1 - i_2 z_2$ when $m = n \ge 1$, which exchanges $e_1$ and $e_2$), in
agreement with Remark 3.6 ($\dim_{\mathbb{C}_1}(L_1^{nm} \times_e L_1^{nm}) = 2mn < 4mn =
\dim_{\mathbb{C}_1} L_2^{nm}$).

#### Lean Declarations (`Papers/arxiv_2312_00361/IdempotentProductMaps.lean`)

* Bicomplex-linearity of `idemLinMap` (including for $T_1 \neq T_2$):
  `Bicomplex.idemLinMap_map_smul_bicomplex`,
  `Bicomplex.exists_idemLinMap_ne_components_bicomplex_linear`.
* Exact characterization and isomorphism inside $L_2^{nm}$:
  `Bicomplex.mem_idemLinSubspace_iff_bicomplex_smul`,
  `Bicomplex.idemLinSubspaceEquivBicomplexHom`.
* Separating $\mathbb{C}_1$-linear witness in $L_2^{nn} \setminus (L_1^{nn} \times_e L_1^{nn})$:
  `Bicomplex.conjVecMap`, `Bicomplex.conjVecMap_not_mem_idemLinSubspace`.

---

### 3. Positive-Dimension Hypothesis in Section 3, Remark 3.1 and Remark 3.6

In Section 3, Remark 3.1 (`main.tex`, lines 322–332) and Remark 3.6 (`main.tex`, lines 416–419),
the non-isomorphism $L_2^{nm} \not\cong \mathbb{C}_2^{m \times n}$ and the strict subspace
inclusion $L_1^{nm} \times_e L_1^{nm} \subsetneq L_2^{nm}$ implicitly assume positive dimensions
$m > 0$ and $n > 0$ (for $m = 0$ or $n = 0$, all spaces have dimension $0$).
`Papers/arxiv_2312_00361/IdempotentProductMaps.lean` formalizes both the positive-dimension
theorems (`Bicomplex.isEmpty_bicomplexVecComplexHom_linearEquiv_matrix`,
`Bicomplex.idemLinSubspace_lt_top`) and the exact biconditional characterizations
(`Bicomplex.nonempty_bicomplexVecComplexHom_linearEquiv_matrix_iff`,
`Bicomplex.idemLinSubspace_lt_top_iff`).

---

### Formalization Note on Single-Basis Notation in the Final Theorem of Section 4

In the final theorem of Section 4 (`main.tex`, line 668 of `arXiv:2312.00361v1`), the hypothesis is
printed as $T \in L_1^{nm} \times_e L_1^{nm}$ together with a single basis $\mathcal{B}$ of
$\mathbb{C}_1^n$ and the single-basis square matrix notation $[T]_{\mathcal{B}}$ from Remark 4.2
(defined for $m = n$). `MatrixRepresentation.lean` formalizes both the
single-basis endomorphism equivalence
(`Bicomplex.isInvertibleLinearMap_iff_isInvertibleMatrix_idemEndoToMatrix`) and the rectangular
two-basis equivalence (`Bicomplex.isInvertibleLinearMap_iff_exists_matrix_mul_eq_one`).

## Source & Attribution

- **Title**: *Matrix representations of linear transformations on bicomplex space*
- **Author(s)**: Anjali, Fahed Zulfeqarr, Akhil Prakash, Prabhat Kumar
- **Source**: [https://arxiv.org/abs/2312.00361](https://arxiv.org/abs/2312.00361) (formalized version: [`arXiv:2312.00361v1`](https://arxiv.org/abs/2312.00361v1), 2023-12-01)
- **Copyright**: Copyright © 2023 Anjali, Fahed Zulfeqarr, Akhil Prakash, Prabhat Kumar (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2312_00361/` and `Papers/arxiv_2312_00361/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, remarks, examples, propositions, theorems, and corollaries were translated into Lean 4 declarations with machine-checked proofs (and formalization notes recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Overview

This directory contains a complete, `sorry`-free, unconditional Lean 4 formalization of all four sections of `arXiv:2312.00361v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems or conditional conjecture hypotheses.

The bicomplex algebra $\mathbb{C}_2$ is modeled canonically as `Bicomplex := QuadraticAlgebra ℂ (-1 : ℂ) (0 : ℂ)` atop `Mathlib`'s `QuadraticAlgebra`, `Matrix`, `LinearMap`, `Module.Basis`, `Submodule`, and `Module.finrank` infrastructure:

- **Bicomplex space and idempotent splitting**: commuting imaginary units $i_1, i_2$ with $i_1^2 = i_2^2 = -1$, real four-basis $\{1, i_1, i_2, i_1 i_2\}$ over $\mathbb{R}$ and complex two-basis $\{1, i_2\}$ over $\mathbb{C}$, complementary orthogonal idempotents $e_1 = \tfrac{1}{2}(1 + i_1 i_2)$ and $e_2 = \tfrac{1}{2}(1 - i_1 i_2)$, complete classification $\{0, 1, e_1, e_2\}$ of idempotent elements, idempotent components $\xi^- = z_1 - i_1 z_2$ and $\xi^+ = z_1 + i_1 z_2$, $\mathbb{C}$-algebra isomorphism $\mathbb{C}_2 \simeq_{\mathbb{C}} \mathbb{C} \times \mathbb{C}$, unit / non-zero-divisor characterization $\xi^- \ne 0 \land \xi^+ \ne 0$, and Cartesian idempotent products $\times_e$ on vectors, submodules, matrices, and linear map spaces.
- **Peirce decomposition of bicomplex modules and linear transformations**: for arbitrary $\mathbb{C}_2$-modules $V, V'$, complementary submodules $V_1 = e_1 V$ and $V_2 = e_2 V$ yielding $V \simeq_{\mathbb{C}_2} V_1 \times V_2$, component maps $T_1 = e_1 T$ and $T_2 = e_2 T$, module isomorphism $\mathrm{Hom}_{\mathbb{C}_2}(V, V') \simeq_{\mathbb{C}_2} \mathrm{Hom}_{\mathbb{C}_2}(V_1, V'_1) \times \mathrm{Hom}_{\mathbb{C}_2}(V_2, V'_2)$, and coordinate specialization to $\mathbb{C}_2^n \to \mathbb{C}_2^m$.
- **Idempotent-product linear maps $L_1^{nm} \times_e L_1^{nm}$**: complex dimension formulas $\dim_{\mathbb{C}} L_1^{nm} = mn$, $\dim_{\mathbb{C}} L_2^{nm} = 4mn$, $\dim_{\mathbb{C}} \mathbb{C}_2^{m \times n} = 2mn$, non-isomorphism of $L_2^{nm}$ with $\mathbb{C}_2^{m \times n}$ for $m, n > 0$, choice-free component projections on $L_1^{nm} \times_e L_1^{nm}$, basis lift and dimension formula $\dim_{\mathbb{C}}(L_1^{nm} \times_e L_1^{nm}) = 2mn$, strict proper inclusion in $L_2^{nm}$ for $m, n > 0$, and identification of $L_1^{nm} \times_e L_1^{nm}$ with $\mathrm{Hom}_{\mathbb{C}_2}(\mathbb{C}_2^n, \mathbb{C}_2^m)$.
- **Idempotent matrix representation, kernel/range/rank/nullity, and invertibility**: matrix representation $[T]_{\mathcal{B}_2}^{\mathcal{B}_1} = e_1 [T_1]_{\mathcal{B}_2}^{\mathcal{B}_1} + e_2 [T_2]_{\mathcal{B}_2}^{\mathcal{B}_1}$ with coordinate-vector action, machine-checked $3 \times 2$ worked example, $\mathbb{C}$-linear isomorphism $L_1^{nm} \times_e L_1^{nm} \simeq_{\mathbb{C}} \mathbb{C}_2^{m \times n}$ and $\mathbb{C}$-algebra isomorphism for $m = n$, kernel and range idempotent-product identities, rank and nullity additivity, invertibility / non-singularity criteria and explicit inverse $(e_1 T_1 + e_2 T_2)^{-1} = e_1 T_1^{-1} + e_2 T_2^{-1}$, composition multiplicativity $[S \circ T]_{\mathcal{B}_3}^{\mathcal{B}_1} = [S]_{\mathcal{B}_3}^{\mathcal{B}_2} \cdot [T]_{\mathcal{B}_2}^{\mathcal{B}_1}$, determinant splitting $\det(e_1 A_1 + e_2 A_2) = (\det A_1) e_1 + (\det A_2) e_2$, and operator-versus-matrix invertibility equivalences.

## Build

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2312_00361
```

## Module Layout

| File | Scope |
|:--- |:--- |
| `Papers/arxiv_2312_00361/Preliminaries.lean` | Section 1: `Bicomplex`, imaginary units `i₁`, `i₂`, real and complex bases and dimensions, zero-divisors and non-field proofs, orthogonal idempotents `e₁`, `e₂`, four-element classification of idempotents, idempotent components `idemMinus`, `idemPlus`, `idemAlgEquiv`, units and non-zero-divisors, Cartesian vector space `Fin n → Bicomplex`, matrix idempotent splittings `matLinearEquivProd` / `matAlgEquivProd`, and idempotent products `idemProdVec`, `idemProdSubmodule`, `idemProdMat`, `idemProdComplexMat`. |
| `Papers/arxiv_2312_00361/LinearOperators.lean` | Section 2: Peirce submodules `peirceSubmodule₁`, `peirceSubmodule₂` and direct-sum splitting `peirceProdEquiv` on general `Bicomplex`-modules, bicomplex linear operators and transformations (`peirceMap₁`, `peirceMap₂`, `peirceHomEquiv`, `peirceEndAlgEquiv`), coordinate specialization to `Fin n → Bicomplex`, and projected repair / counterexample for Remark 2.4 Eq. (5). |
| `Papers/arxiv_2312_00361/IdempotentProductMaps.lean` | Section 3 (and Section 1 Eq. (3)): `ComplexVecHom`, `BicomplexVecComplexHom`, dimension formulas and non-isomorphism with $\mathbb{C}_2^{m \times n}$, `idemLinMap`, `idemProdHom`, `idemLinSubspace`, choice-free projections `idemFst` and `idemSnd`, operations, uniqueness, composition, basis lift `idemLinSubspaceBasis` and dimension $2mn$, proper-subspace characterization and conjugation witness `conjVecMap`, and equivalence `idemLinSubspaceEquivBicomplexHom` with $\mathbb{C}_2$-linear maps. |
| `Papers/arxiv_2312_00361/MatrixRepresentation.lean` | Section 4: `idemLinMapToMatrix`, `idemToMatrix`, `idemEndoToMatrix`, coordinate bridge `bicomplexCoord_idemToMatrix`, Example 4.3, linearity and isomorphism `idemToMatrixLinearEquiv`, kernel/range/rank/nullity splitting, `IsInvertibleLinearMap` and `IsNonsingularLinearMap`, inverse formula `linearMapInv_idemLinMap`, composition law `idemToMatrix_comp` and `idemEndoToMatrixAlgEquiv`, `IsInvertibleMatrix` and `IsNonsingularBicomplexMatrix`, determinant splitting, operator-matrix invertibility equivalence, and $2 \times 2$ benchmarks. |
| `Papers/arxiv_2312_00361/` | Top-level umbrella module re-exporting all four section modules. |
| `## Formalization Notes` | Formalization notes and counterexamples for the two minor discrepancies in Section 2 of `arXiv:2312.00361v1`. |

## Paper-to-Lean Correspondence

| Paper item (`arXiv:2312.00361v1`) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Section 1: $\mathbb{C}_2$, $i_1, i_2$, real & complex representations | `Bicomplex`, `Bicomplex.i₁`, `Bicomplex.i₂`, `Bicomplex.eq_real_four`, `Bicomplex.realBasis`, `Bicomplex.finrank_real`, `Bicomplex.eq_algebraMap_add_i₂_mul`, `Bicomplex.complexBasis`, `Bicomplex.finrank_complex` | `Preliminaries.lean` |
| Section 1: zero-divisors, non-field, and the four idempotents $\{0, 1, e_1, e_2\}$ | `Bicomplex.e₁`, `Bicomplex.e₂`, `Bicomplex.exists_zero_divisors`, `Bicomplex.not_isDomain`, `Bicomplex.not_isField`, `Bicomplex.isIdempotentElem_iff`, `Bicomplex.idempotents_eq_four_set`, `Bicomplex.ncard_idempotents`, `Bicomplex.idemBasis` | `Preliminaries.lean` |
| Section 1 & Remark 1.1: idempotent components $\xi^-, \xi^+$ and product rule | `Bicomplex.idemMinus`, `Bicomplex.idemPlus`, `Bicomplex.eq_idemMinus_smul_add_idemPlus_smul`, `Bicomplex.smul_e₁_add_smul_e₂_eq_iff`, `Bicomplex.mul_eq_idem`, `Bicomplex.idemAlgEquiv` | `Preliminaries.lean` |
| Section 1 & Remark 1.2 (1)–(3): $\mathbb{C}_2^n$, equality, $\dim_{\mathbb{C}} \mathbb{C}_2^n = 2n$, module & algebra structure | `Bicomplex.embedVec`, `Bicomplex.vecMinus`, `Bicomplex.vecPlus`, `Bicomplex.vec_eq_e₁_smul_add_e₂_smul`, `Bicomplex.vec_eq_iff_idem`, `Bicomplex.finrank_complex_vec`, `Bicomplex.finrank_complex_vec_eq_two_mul`, `Bicomplex.e₁_smul_vec`, `Bicomplex.e₂_smul_vec`, `Bicomplex.vecAlgEquivProd` | `Preliminaries.lean` |
| Section 1, Eqs. (1)–(3): Cartesian idempotent products | `Bicomplex.idemProdVec`, `Bicomplex.idemProdVec_univ`, `Bicomplex.idemProdSubmodule`, `Bicomplex.idemProdMat`, `Bicomplex.idemProdComplexMat`, `Bicomplex.idemProdComplexMat_univ`, `Bicomplex.idemProdHom` | `Preliminaries.lean`, `IdempotentProductMaps.lean` |
| Section 2, Remark 2.1, Definition 2.2, Remark 2.3: $V = V_1 \oplus V_2$, $T = e_1 T_1 + e_2 T_2$ | `Bicomplex.peirceSubmodule₁`, `Bicomplex.peirceSubmodule₂`, `Bicomplex.isCompl_peirceSubmodule`, `Bicomplex.peirceProdEquiv`, `Bicomplex.peirceMap₁`, `Bicomplex.peirceMap₂`, `Bicomplex.e₁_smul_peirceMap₁_add_e₂_smul_peirceMap₂`, `Bicomplex.apply_e₁_smul_add_e₂_smul`, `Bicomplex.peirceHomEquiv`, `Bicomplex.peirceEndAlgEquiv` | `LinearOperators.lean` |
| Section 2, Remark 2.4 (Eqs. (4)–(9) & component chains) | `Bicomplex.coe_peirceSubmodule₁_vec`, `Bicomplex.coe_peirceSubmodule₂_vec`, `Bicomplex.e₁_smul_apply_embedVec_vecMinus`, `Bicomplex.apply_e₁_smul_embedVec_vecMinus`, `Bicomplex.peirceMap₁_vec_eq_e₁_smul_embedVec_vecMinus` (and full 5-step chains), `Bicomplex.vecMinus_apply_embedVec_vecMinus`, `Bicomplex.counterexampleRemark24_ne`, `Bicomplex.forall_apply_embedVec_vecMinus_eq_iff` | `LinearOperators.lean` |
| Section 3, Eqs. (11)–(13) and Remark 3.1: $\mathbb{C}_2^{m \times n}$, $L_1^{nm}$, $L_2^{nm}$, dimensions & non-isomorphism | `Bicomplex.mat_eq_e₁_smul_add_e₂_smul`, `Bicomplex.finrank_complex_mat`, `Bicomplex.finrank_complexVecHom`, `Bicomplex.finrank_bicomplexVecComplexHom`, `Bicomplex.isEmpty_bicomplexVecComplexHom_linearEquiv_matrix`, `Bicomplex.nonempty_bicomplexVecComplexHom_linearEquiv_matrix_iff` | `Preliminaries.lean`, `IdempotentProductMaps.lean` |
| Section 3, Definition 3.2, Proposition 3.3, Theorem 3.4 | `Bicomplex.idemLinMap`, `Bicomplex.idemLinSubspace`, `Bicomplex.idemFst`, `Bicomplex.idemSnd`, `Bicomplex.idemLinMap_add`, `Bicomplex.smul_idemLinMap`, `Bicomplex.idemLinMap_eq_zero_iff`, `Bicomplex.idemLinMap_eq_iff`, `Bicomplex.idemLinMap_comp`, `Bicomplex.idemLinProdEquiv` | `IdempotentProductMaps.lean` |
| Section 3, Theorem 3.5 & Remark 3.6: basis lift, $\dim = 2 \dim L_1^{nm}$, proper inclusion | `Bicomplex.finrank_idemLinSubspace_eq_two_mul`, `Bicomplex.finrank_idemLinSubspace`, `Bicomplex.idemLinSubspaceBasis`, `Bicomplex.idemLinSubspace_lt_top`, `Bicomplex.idemLinSubspace_lt_top_iff`, `Bicomplex.conjVecMap_not_mem_idemLinSubspace`, `Bicomplex.idemLinMap_map_smul_bicomplex`, `Bicomplex.idemLinSubspaceEquivBicomplexHom` | `IdempotentProductMaps.lean` |
| Section 4, Definition 4.1, Remark 4.2, Example 4.3 | `Bicomplex.idemLinMapToMatrix`, `Bicomplex.idemToMatrix`, `Bicomplex.idemEndoToMatrix`, `Bicomplex.bicomplexCoord_idemToMatrix`, `Bicomplex.toMatrix_exampleMap₁`, `Bicomplex.toMatrix_exampleMap₂`, `Bicomplex.idemLinMapToMatrix_example` | `MatrixRepresentation.lean` |
| Section 4, Theorems 4.4 & 4.5: linearity of $[T]_{\mathcal{B}_2}^{\mathcal{B}_1}$ and $L_1^{nm} \times_e L_1^{nm} \simeq_{\mathbb{C}} \mathbb{C}_2^{m \times n}$ | `Bicomplex.idemToMatrix_add`, `Bicomplex.idemToMatrix_smul`, `Bicomplex.idemToMatrixLinearEquiv`, `Bicomplex.nonempty_idemLinSubspace_linearEquiv_matrix` | `MatrixRepresentation.lean` |
| Section 4, Theorems 4.6, 4.7, Corollary 4.8: kernel, range, rank & nullity | `Bicomplex.ker_idemLinMap_eq_idemProdSubmodule`, `Bicomplex.coe_ker_idemLinMap`, `Bicomplex.range_idemLinMap_eq_idemProdSubmodule`, `Bicomplex.coe_range_idemLinMap`, `Bicomplex.rangeIdemLinMapBasis`, `Bicomplex.finrank_range_idemLinMap`, `Bicomplex.finrank_ker_idemLinMap` | `MatrixRepresentation.lean` |
| Section 4, Definition 4.9, Remark 4.10, Theorem 4.11: invertible & non-singular maps, $(e_1 T_1 + e_2 T_2)^{-1}$ | `Bicomplex.IsInvertibleLinearMap`, `Bicomplex.IsNonsingularLinearMap`, `Bicomplex.isInvertibleLinearMap_iff_bijective`, `Bicomplex.isNonsingularLinearMap_iff_injective`, `Bicomplex.existsUnique_linearMap_inv_of_isInvertibleLinearMap`, `Bicomplex.finrank_eq_of_isInvertibleLinearMap`, `Bicomplex.isInvertibleLinearMap_idemLinMap_iff`, `Bicomplex.linearMapInv_idemLinMap`, `Bicomplex.isNonsingularLinearMap_idemLinMap_iff` | `MatrixRepresentation.lean` |
| Section 4, Theorem 4.12 & Remark 4.13: matrix of composition | `Bicomplex.idemLinMapToMatrix_comp`, `Bicomplex.idemToMatrix_comp`, `Bicomplex.idemEndoToMatrix_comp`, `Bicomplex.idemEndoSubalgebra`, `Bicomplex.idemEndoToMatrixAlgEquiv` | `MatrixRepresentation.lean` |
| Section 4, Definition 4.14, Remark 4.15, Theorem 4.16: invertible & non-singular bicomplex matrices | `Bicomplex.IsInvertibleMatrix`, `Bicomplex.IsNonsingularBicomplexMatrix`, `Bicomplex.det_bicomplex_eq_idem`, `Bicomplex.isInvertibleMatrix_bicomplex_iff`, `Bicomplex.bicomplex_matrix_inv_eq_idem`, `Bicomplex.isNonsingularBicomplexMatrix_iff`, `Bicomplex.isInvertibleLinearMap_iff_isInvertibleMatrix_idemEndoToMatrix`, `Bicomplex.isInvertibleLinearMap_iff_exists_matrix_mul_eq_one` | `MatrixRepresentation.lean` |

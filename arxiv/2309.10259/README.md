# Formalization of arXiv:2309.10259v1 — *Rational deformations of the set of multiple zeta-star values*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Jiangtao Li, *Rational deformations of the set of multiple zeta-star values* ([arXiv:2309.10259v1](https://arxiv.org/abs/2309.10259v1))
- **Source**: `main.tex` (arXiv:2309.10259v1)
- **Package modules**: `Papers/arxiv_2309_10259/` (`Papers.arxiv_2309_10259`)
- **`PaperLib` foundations reused**:
  - `PaperLib.NumberTheory.MultipleZeta.Basic` (multiple zeta-star values $\zeta^\star$)
  - `PaperLib.Analysis.Calculus.QuantitativeSard.SharpExamples` (self-similar Cantor sets)
  - `PaperLib.Dynamics.ConformalIFS.HausdorffDim` (countable conformal iterated function systems and Hausdorff dimension)
  - `PaperLib.MeasureTheory.Geometric.OneLipschitzContent` (Hausdorff content and bi-Lipschitz dimension transfer)
- **Verification**: `0` errors, `0` warnings, `0` `sorry`s.

## Formalization Notes

Minor source typos and standing conventions in `main.tex` (*Rational deformations of the set of
multiple zeta-star values*, Jiangtao Li, arXiv:2309.10259v1) encountered during formalization are
documented below.

---

### 1. Codomain of $H_n$ in Theorem 1.2 (`(1, +\infty)` vs. `(0, +\infty)`)

1. **Source location**: `main.tex`, Section 1, Theorem 1.2,
   line 158 (*"Here $G_n, H_n : (0, 1] \to (1, +\infty)$ are strictly increasing functions"*),
   compared with Section 4, lines 642–645 (*"Define $H_n : (0, 1] \to (0, +\infty)$,
   $x \mapsto \sum_{y < x,\, y \in \tau(\widehat{\mathcal{T}}^R)} h_n(y)$"*).
2. **Clarification**: For the canonical jump function
   $H_n(x) = \sum_{y < x,\, y \in \tau(\widehat{\mathcal{T}}^R)} h_n(y)$ constructed in Section 4
   (line 642) and used in Theorem 4.5 (line 731, $G_n = F_n + H_n$), absolute convergence
   of $\sum_{y \in \tau(\widehat{\mathcal{T}}^R)} h_n(y)$ (Lemma 4.3) implies
   $\lim_{x \to 0^+} H_n(x) = 0$. Consequently, the intended codomain of $H_n$ is $(0, +\infty)$
   for $n \ge 1$ (as written at line 642), while $G_n = F_n + H_n$ maps $(0, 1]$ into
   $(1, +\infty)$, making $(1, +\infty)$ at line 158 a minor typographical slip for $(0, +\infty)$.
   (Note that if one instead translates both functions by $+1$, $\tilde{G}_n = G_n + 1$ and
   $\tilde{H}_n = H_n + 1$ both map into $(1, +\infty)$ with the same difference
   $F_n = \tilde{G}_n - \tilde{H}_n$, regularity, and bi-Lipschitz image.)
3. **Lean 4 witness for the canonical $H_n$** (`Papers/arxiv_2309_10259/JumpFunction.lean`):
   - `Papers.arxiv_2309_10259.MultipleZeta.RationalDeformation.not_mapsTo_jumpFn_Ioi_one`
4. **Formalized decomposition** (`Papers/arxiv_2309_10259/FunctionDecomposition.lean`,
   `Papers/arxiv_2309_10259/JumpFunction.lean`):
   - `Papers.arxiv_2309_10259.MultipleZeta.RationalDeformation.jumpFn_pos_of_mem_Ioi`
   - `Papers.arxiv_2309_10259.MultipleZeta.RationalDeformation.rationalDeformFn_decomposition`

---

### Notes on Proof-Level Slips & Standing Conventions (No Theorem Statement Altered)

- **Standing parameter $n \ge 1$**: Throughout `main.tex`, $n$ is a positive integer (line 114
  $1 + x + \dots + x^n$, line 148 *"(i) For $n \ge 1$"*, and the paper's convention
  $\mathbb{N} = \{1, 2, \dots\}$ on lines 124 and 139). Because Lean's `ℕ` starts at `0`, theorems
  for $\eta_n$, $\Delta_n$, $h_n$, $H_n$, and $G_n$ carry the explicit binder `(hn : 1 ≤ n)` where
  required (for $n = 0$, `eta_zero` gives $\eta_0 \equiv 1$ and `jumpFn_zero` gives $H_0 \equiv 0$).
- **Intermediate constant in the proof of Theorem 1.1(iii)** (`main.tex` lines 516–522):
  Line 516 omits $+ k_{r_0}$ in the integral dimension and lines 520–522 report upper constant
  $c_2 = n e^{2n}$. The formalized proof in `LimitingIntegrals.lean`
  (`eta_tailConstSeq_constTwo_sub_rationalDeform_le`) and `OrderStructure.lean`
  (`eta_sub_eta_bounds_ge_two`) establishes the rigorous two-sided gap bound with upper constant
  $8 e^{2n}$, proving the exact stated Theorem 1.1(iii) without altering its statement.
- **Strict monotonicity of $G_n$ on dyadic rationals** (`main.tex` line 991): Line 991 invokes an
  inequality $G_n(y_3^{(l)}) \ge G_n(x_2)$ before monotonicity of $G_n$ has been proved.
  `FunctionDecomposition.lean` proves `strictMonoOn_contDeformFn` directly via first-disagreement
  reduction and `rationalDeform_le_of_length_eq_le`, yielding the exact stated Theorem 4.5.

## Source & Attribution

- **Title**: *Rational deformations of the set of multiple zeta-star values*
- **Author(s)**: Jiangtao Li
- **Copyright**: Copyright © 2023 Jiangtao Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10259v1 (`arXiv:2309.10259v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Highlights

1. **Binary Encoding & Multiple Cube Integrals (`BinaryEncoding.lean`, `MultipleCubeIntegrals.lean`)**:
   - Formalizes $\widehat{\mathcal{T}}$, $\widehat{\mathcal{T}}_p$, $\widehat{\mathcal{T}}^R$, $\mathcal{T}$, reverse-lexicographic order $\succ$ (`RevLexGt`), and the order-reversing bijection $\tau : \widehat{\mathcal{T}} \to (0, 1]$ (`tau_bijOn`, `tau_lt_tau_iff`), characterizing $\tau(\widehat{\mathcal{T}}^R)$ as the countable dense dyadic subset of $(0, 1)$ (`tau_image_dyadicIndexSet`, `dense_tau_dyadicIndexSet`).
   - Proves the multiple-cube integral representation of $\zeta^\star(k_1, \dots, k_r)$ (`multipleZetaStar_eq_integral`), rationality of $T_n(k_1, \dots, k_r)$ (`rationalDeformRat`), convergence $\lim_{n \to \infty} T_n = \zeta^\star$ (`tendsto_rationalDeform_eq_multipleZetaStar`), the cube-integral bound Lemma 3.1 (`boxIntegral_subProd_prod_lt`), and existence of the limiting map $\eta_n(\mathbf{k}) = \lim_{r \to \infty} T_n(k_1, \dots, k_r)$ (`tendsto_rationalDeform_eta`).
2. **Analytic Generating Functions & Limiting Integrals (`AnalyticBounds.lean`, `LimitingIntegrals.lean`)**:
   - Proves Lemma 4.1 (`deltaFn_bounds`), Lemma 3.2 (`fFn_eq_eFn`: $f_n(u) = e_n(u)$ for all $u \in \mathbb{R}$), Remark 3.3 ($\int_0^1 (1 + t_n(ux)) e_n(ux)\,dx = e_n(u)$, `integral_one_add_geomTailSum_mul_eFn`), Lemma 3.4 (`gFn_eq_split`, `one_add_geomTailSum_mul_gFn`, `integral_one_add_geomTailSum_mul_gFn`, `gCoeff_pos`, `gCoeff_le_diff`), and Remark 3.6 (`eta_lt_eFn_one_of_ne`, `eta_strictAnti_of_le_ne`).
3. **Hausdorff Dimension & Cantor Sets (`CantorSetProperties.lean`)**:
   - Formalizes Section 2 Hausdorff content/dimension (`dimH_eq_iInf_hausdorffContent`), countable Euclidean sets (`dimH_countable_euclidean`), the Euclidean unit cube $[0, 1]^m$ (`dimH_unitCube_euclidean`), generalized Cantor sets $C_{1/m}$ (`cantorSetGen`, `isClosed_cantorSetGen`, `isTotallyDisconnected_cantorSetGen`, `dimH_cantorSetGen`) and $C_{1/m}^b$ (`cantorSetGenFinite`, `dimH_cantorSetGen_sdiff_finite`).
   - Proves Lemma 3.5 (`dimH_cantorSetE2`: $\dim_{\mathrm{H}} E_2 = \log((1 + \sqrt{5})/2) / \log 2$) by constructing the countable conformal IFS `cantorE2Branch` on $E_2$ and applying `PaperLib.Dynamics.ConformalIFS.HausdorffDim`.
4. **Order Structure & Golden-Ratio Dimension (`OrderStructure.lean`)**:
   - Establishes the MZV-star limit set $\{\lim_{n \to \infty} \eta_n(\mathbf{k}) \mid \mathbf{k} \in \widehat{\mathcal{T}}^R \cap \mathcal{T}\} = \mathcal{Z}^\star$ (`tendsto_eta_set_eq_multipleZetaStarSet`, `limUnder_eta_image_dyadic_inter_admissible_eq`).
   - Proves Theorem 1.1(ii) (`eta_lt_eta_iff_revLexGt_ge_two`), constructive failure of order preservation on the full set $\widehat{\mathcal{T}}$ (`exists_revLexGt_and_eta_lt`), strict two-sided $2^{-(k_1 + \dots + k_{r_0})}$ gap bounds (`eta_sub_eta_bounds_ge_two`), and Theorem 1.1(iii) via the bi-Lipschitz bijection `cantorE2ToEta` (`biLipschitzOnWith_cantorE2ToEta`, `cantorE2ToEta_bijOn`, `dimH_eta_infIndexSetGe_two`).
5. **Jump Function, Function Decomposition & Full Surjectivity (`JumpFunction.lean`, `FunctionDecomposition.lean`)**:
   - Proves Lemma 4.2 (`jumpWeight_bounds`), Lemma 4.3 (`summable_abs_jumpWeight`, `tsum_jumpWeight_le`), and Lemma 4.4 (`cantorToJumpFn`, `biLipschitzOnWith_cantorToJumpFn`, `bijOn_cantorToJumpFn`, `dimH_image_jumpFn`: $\dim_{\mathrm{H}} \mathrm{Im}(H_n) = \log 2 / \log(n + 2)$).
   - Proves Theorem 4.5 (`continuousOn_contDeformFn`, `strictMonoOn_contDeformFn`), Theorem 1.2 (`boundedVariationOn_deformFn`, `rationalDeformFn_decomposition`), and the completion of Theorem 1.1(i) (`eta_image_sdiff_dyadicIndexSet`, `eta_image_infIndexSet`, packaged in `rationalDeform_main_theorem`).

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Module(s) | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1, $\zeta^\star$ cube integral, $T_n$, $\lim_{n \to \infty} T_n = \zeta^\star$ (lines 103–120) | `MultipleCubeIntegrals.lean` | `rationalDeform`, `rationalDeformRat`, `multipleZetaStar_eq_integral`, `tendsto_rationalDeform_eq_multipleZetaStar` |
| Sec. 1, $\widehat{\mathcal{T}}, \widehat{\mathcal{T}}_p, \widehat{\mathcal{T}}^R, \mathcal{T}, \succ, \tau$, dyadic density (lines 122–140) | `BinaryEncoding.lean` | `infIndexSet`, `infIndexSetGe`, `dyadicIndexSet`, `admissibleInfIndexSet`, `RevLexGt`, `tau`, `tau_bijOn`, `tau_lt_tau_iff`, `tau_image_dyadicIndexSet`, `dense_tau_dyadicIndexSet` |
| Sec. 1, $\{\lim_{n \to \infty} \eta_n(\mathbf{k}) \mid \mathbf{k} \in \widehat{\mathcal{T}}^R \cap \mathcal{T}\} = \mathcal{Z}^\star$ (lines 140–144) | `OrderStructure.lean` | `multipleZetaStarSet`, `tendsto_eta_set_eq_multipleZetaStarSet`, `limUnder_eta_image_dyadic_inter_admissible_eq` |
| Sec. 1 & 3–4, Thm. 1.1(i)–(iii) & non-order remark (lines 145–153, 410–554, 1001–1046) | `OrderStructure.lean`, `FunctionDecomposition.lean` | `eta_image_sdiff_dyadicIndexSet`, `eta_image_dyadicIndexSet_subset_Ioo`, `eta_constOneSeq_eq_exp_sum`, `eta_lt_eta_iff_revLexGt_ge_two`, `exists_revLexGt_and_eta_lt`, `biLipschitzOnWith_cantorE2ToEta`, `dimH_eta_infIndexSetGe_two`, `rationalDeform_main_theorem` |
| Sec. 1 & 4, Thm. 1.2 (lines 157–158, 642–999) | `JumpFunction.lean`, `FunctionDecomposition.lean` | `deformFn`, `jumpFn`, `contDeformFn`, `boundedVariationOn_deformFn`, `not_mapsTo_jumpFn_Ioi_one`, `rationalDeformFn_decomposition` |
| Sec. 2, Hausdorff content/dimension, Ex. 1–2, $C_{1/m}, C_{1/m}^b$ (lines 160–190) | `CantorSetProperties.lean` | `dimH_eq_iInf_hausdorffContent`, `dimH_countable_euclidean`, `dimH_unitCube_euclidean`, `cantorSetGen`, `isClosed_cantorSetGen`, `isTotallyDisconnected_cantorSetGen`, `dimH_cantorSetGen`, `cantorSetGenFinite`, `dimH_cantorSetGen_sdiff_finite` |
| Sec. 3, Lem. 3.1 (lines 193–216) | `MultipleCubeIntegrals.lean` | `boxIntegral_subProd_prod_lt` |
| Sec. 3, Lem. 3.2 & Rem. 3.3 (lines 218–277) | `LimitingIntegrals.lean` | `fFn`, `fFn_eq_eFn`, `integral_one_add_geomTailSum_mul_eFn` |
| Sec. 3, Lem. 3.4 (lines 279–384) | `AnalyticBounds.lean`, `LimitingIntegrals.lean` | `gCoeff`, `gCoeff_pos`, `gCoeff_le_diff`, `gFn`, `gFn_eq_split`, `one_add_geomTailSum_mul_gFn`, `integral_one_add_geomTailSum_mul_gFn` |
| Sec. 3, Lem. 3.5 (lines 386–407) | `CantorSetProperties.lean` | `cantorSetE2`, `cantorE2Branch`, `isConformalIFS_cantorE2`, `dimH_cantorSetE2` |
| Sec. 3, Rem. 3.6 (lines 555–561) | `LimitingIntegrals.lean` | `eta_lt_eFn_one_of_ne`, `eta_strictAnti_of_le_ne` |
| Sec. 4, Lem. 4.1 (lines 566–601) | `AnalyticBounds.lean` | `deltaFn`, `deltaFn_bounds` |
| Sec. 4, Lem. 4.2 (lines 603–640) | `JumpFunction.lean` | `jumpWeight`, `jumpWeight_bounds` |
| Sec. 4, Lem. 4.3 (lines 647–660) | `JumpFunction.lean` | `summable_abs_jumpWeight`, `tsum_jumpWeight_le` |
| Sec. 4, Lem. 4.4 (lines 663–722) | `JumpFunction.lean` | `cantorToJumpFn`, `biLipschitzOnWith_cantorToJumpFn`, `bijOn_cantorToJumpFn`, `dimH_image_jumpFn` |
| Sec. 4, Thm. 4.5 (lines 725–999) | `FunctionDecomposition.lean` | `contDeformFn`, `continuousOn_contDeformFn`, `strictMonoOn_contDeformFn` |

## Module Breakdown

| Module | Lines |
|:--- | ---: |
| `Papers/arxiv_2309_10259/AnalyticBounds.lean` | 1,332 |
| `Papers/arxiv_2309_10259/BinaryEncoding.lean` | 1,225 |
| `Papers/arxiv_2309_10259/MultipleCubeIntegrals.lean` | 1,471 |
| `Papers/arxiv_2309_10259/CantorSetProperties.lean` | 1,376 |
| `Papers/arxiv_2309_10259/LimitingIntegrals.lean` | 1,490 |
| `Papers/arxiv_2309_10259/OrderStructure.lean` | 901 |
| `Papers/arxiv_2309_10259/JumpFunction.lean` | 1,497 |
| `Papers/arxiv_2309_10259/FunctionDecomposition.lean` | 1,256 |
| `Papers/arxiv_2309_10259/` | 116 |
| **Total** | **10,664** |

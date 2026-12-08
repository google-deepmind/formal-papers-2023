# Centrosymmetric and Reverse Matrices in Bivariate Orthogonal Polynomials (`arXiv:2310.08239`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the results in *Centrosymmetric and reverse matrices in bivariate
orthogonal polynomials* by Cleonice F. Bracciali, Glalco S. Costa, and Teresa E. Pérez
(`arXiv:2310.08239v1`, 2023; *Linear Algebra and its Applications*, 2024, DOI `10.1016/j.laa.2024.03.037`).

## Source & Attribution

- **Title**: *Centrosymmetric and reverse matrices in bivariate orthogonal polynomials*
- **Author(s)**: Cleonice F. Bracciali, Glalco S. Costa, Teresa E. Pérez
- **Copyright**: Copyright © 2023–2024 Cleonice F. Bracciali, Glalco S. Costa, Teresa E. Pérez (2023 arXiv preprint; 2024 published version in *Linear Algebra and its Applications*; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08239 (`arXiv:2310.08239v1`, 2023); published in *Linear Algebra and its Applications* (2024), DOI: https://doi.org/10.1016/j.laa.2024.03.037
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical results from Sections 1–6 of
`main.tex` are
formalized across [`Papers.arxiv_2310_08239`](Papers/arxiv_2310_08239/) and the supporting
centrosymmetric matrix modules
[`PaperLib.LinearAlgebra.Matrix.ReverseMatrix`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/Matrix/ReverseMatrix.lean)
and
[`PaperLib.LinearAlgebra.Matrix.CentrosymmetricSpectral`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/Matrix/CentrosymmetricSpectral.lean).
Five statement discrepancies discovered in the compiled source (repeated-eigenvalue
eigenvectors in Proposition 2.10, difference of mutual reverse matrices in Proposition
2.11, Dunkl–Xu parameter shifts in Section 6.2, point-mass scaling in the Section
6.4 Uvarov degree-`1` example, and the converse Christoffel $\lambda(x,y)$ formula and
compatibility hypotheses in Section 6.5) are documented in [Formalization Notes](#formalization-notes), with
explicit Lean counterexamples and repaired theorems.

## Module Map

### Supporting Reusable Matrix Theory (`PaperLib`)

- [`PaperLib/LinearAlgebra/Matrix/ReverseMatrix.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/Matrix/ReverseMatrix.lean):
  extends [`PaperLib/LinearAlgebra/Matrix/Centrosymmetric.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/Matrix/Centrosymmetric.lean)
  with rectangular and square entry reversal (`Matrix.rectReverse`), mutual reverse relation
  (`Matrix.IsReverse`), row/column swap factorization (`Matrix.RowColSwap`,
  `Matrix.rectReverse_eq_foldl_rowColSwaps`), determinant invariance, rectangular and skew
  centrosymmetry (`Matrix.IsRectCentrosymmetric`, `Matrix.IsSkewCentrosymmetric`), subring/subalgebra
  and cancellation laws on `Matrix.IsCentrosymmetric`, parity vectors (`Matrix.IsRevSymmVec`,
  `Matrix.IsRevSkewSymmVec`), and `2 × 2` block-diagonal centrosymmetry criteria
  (`Matrix.twoBlockDiag`, `Matrix.twoBlockDiagMul`).
- [`PaperLib/LinearAlgebra/Matrix/CentrosymmetricSpectral.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/Matrix/CentrosymmetricSpectral.lean):
  parity projectors (`Matrix.parityProjPos`, `Matrix.parityProjNeg`), invariant parity submodules,
  Weaver's parity-adapted orthonormal eigenbasis and orthogonal diagonalization theorems
  (`Matrix.IsCentrosymmetric.exists_orthonormalBasis_eigenvector_parity`,
  `Matrix.IsCentrosymmetric.exists_orthogonal_diagonal_parity`), simple-eigenspace parity and
  repeated-eigenvalue counterexamples, and centrosymmetry of `CFC.sqrt A` and `hA.invSqrt`.

### Paper Formalization (`Papers.arxiv_2310_08239`)

- [`Papers/arxiv_2310_08239/`](Papers/arxiv_2310_08239/): top-level umbrella importing all
  modules below.
- [`Defs.lean`](Papers/arxiv_2310_08239/Defs.lean): bivariate polynomials `MvPolynomial (Fin 2) ℝ`, variable swap
  `swapVars`, canonical basis `canonicalBasisVec`, reflexive polynomial vectors and systems
  (`IsReflexivePolyVec`, `IsReflexivePS`), monicity (`IsMonicBivPoly`, `IsMonicPS`), Gram matrices,
  `IsOPS`, `IsMOPS`, `IsOrthonormalPS`, positive-definite / reflexive / centrally symmetric moment
  functionals, shift matrices `L1Matrix` / `L2Matrix`, and three-term relations
  (`SatisfiesGeneral3TR`, `SatisfiesM3TR`, `SatisfiesO3TR`).
- [`WeightFunctional.lean`](Papers/arxiv_2310_08239/WeightFunctional.lean): symmetric regions (`IsSymmetricRegion`),
  reflexive weight functions (`IsReflexiveWeight`), finite moments (`HasFiniteMoments`), integral
  moment functionals (`weightMomentFunctional`), reflexivity preservation
  (`weightMomentFunctional_isReflexive`), and positive definiteness on open subsets
  (`weightMomentFunctional_isPosDef_of_open`).
- [`MomentMatrix.lean`](Papers/arxiv_2310_08239/MomentMatrix.lean): graded-lexicographic moment matrices `momentMatrix`,
  bordered moment matrices `borderedMomentMatrix`, determinantal MOPS construction
  (`detConstructedPoly`, `prop_construction_of_pol`), and direct row/column permutation proof of
  reflexivity (`isReflexivePS_detConstructedPoly`).
- [`Section2AndBasis.lean`](Papers/arxiv_2310_08239/Section2AndBasis.lean): Section 2 reverse/centrosymmetric theorems,
  Weaver eigenbasis/counterexamples (`erratum_prop_scpd_counterexample_fin_two`,
  `erratum_prop_scpd_counterexample_fin_three`, `erratum_prop_junType2_sub_counterexample`),
  canonical basis expansions (`coeffMatrixOfPolyVec`, `prop_change_of_basis_reflexive`), OPS
  spanning and MOPS uniqueness, monic/orthonormal three-term relations, and central symmetry
  characterization (`isCentrallySymmetricFunctional_iff_M3TR_C_eq_zero`).
- [`ReflexiveMain.lean`](Papers/arxiv_2310_08239/ReflexiveMain.lean): Section 1 general OPS central symmetry
  (`IsOPS.exists_general3TR`, `isCentrallySymmetricFunctional_iff_general3TR_Gamma_eq_zero`),
  Section 4 (`thm_prop_sim_pol`, `cor_Hn_isCentrosymmetric`,
  `cor_ops_weight_reflexive_iff_leading_centrosymmetric`, `cor_ops_reflexive_iff_G_centrosymmetric`),
  and Section 5 (`thm_sobre_E1_E2`, `thm_mops_isReflexive_of_M3TR_isReverse`,
  `isReflexiveFunctional_iff_M3TR_isReverse`, `thm_En_centrosymmetric_matrix`,
  `lemma_sqrt_posDef_isCentrosymmetric`, `thm_self_rev`,
  `cor_orthonormalSystem_weight_isReflexivePS`, `cor_orthonormalSystem_weight_O3TR_isReverse`).
- [`TensorAndFreud.lean`](Papers/arxiv_2310_08239/TensorAndFreud.lean): Section 6.1 tensor products of univariate OPSs
  (`tensorProductWeight`, `tensorPolySystem`, induced three-term relations and mutual reverse
  pairs) and Section 6.3 symmetric bivariate Freud weights (`freudWeight`, sharp quartic
  coercivity `0 < a` and `-2 * a < b`, positive definiteness, central symmetry, and even reflexive
  three-term relations `freud_any_mops_satisfies_even_reflexive_3TR`).
- [`SimplexCase.lean`](Papers/arxiv_2310_08239/SimplexCase.lean): Section 6.2 two-simplex weight
  `W_{α, α, γ}(x, y) = (x y)^α (1 - x - y)^γ`, Beta-function moments (`simplexMoment_eq_beta`),
  Dunkl–Xu parameter-shift analysis (`erratum_simplexV1_not_ortho_unshifted`, `simplexV1`,
  `simplexV2`), and reverse pairs `simplexC1_isReverse_simplexC2`, `simplexBandedD_isReverse`.
- [`UvarovModification.lean`](Papers/arxiv_2310_08239/UvarovModification.lean): Section 6.4 Uvarov inner products
  (`uvarovInner`), diagonal point-mass moment functionals (`uvarovDiagFunctional`), reflexivity and
  positive-definiteness preservation, and the simplex numerical example (`uvarovSimplexFunctional`,
  `erratum_uvarovExampleQ1_not_ortho_half`, `paperUvarovExampleQ1_ortho_unit`,
  `uvarovExampleQ1_eq_mops`, `uvarovExampleQ2_eq_mops`).
- [`ChristoffelForward.lean`](Papers/arxiv_2310_08239/ChristoffelForward.lean): Section 6.5 forward quadratic Christoffel
  modification (`christoffelQuadPoly`, `christoffelFunctional`), reflexivity preservation,
  `christoffel_forward_expansion`, non-vanishing `christoffel_forward_S2_ne_zero`, and
  centrosymmetry `christoffel_Rn_Sn_isCentrosymmetric`.
- [`ChristoffelConverse.lean`](Papers/arxiv_2310_08239/ChristoffelConverse.lean): Section 6.5 converse Christoffel system
  (`christoffelConverseSystem`), reflexivity under centrosymmetric `R_n, S_n`, repaired recursive
  functional identity (`christoffel_converse_recursive_functional_eq`), repaired quadratic modifier
  (`v_Qtilde2_ortho_Q0_repaired`), and both explicit simplex counterexamples
  (`erratum_paperChristoffelLambda_not_ortho`, `erratum_christoffelConverse_unconstrained_not_ops`).

## Formalization Notes

Source checked: `main.tex`
(`arXiv:2310.08239v1`, 2023; published version DOI
[`10.1016/j.laa.2024.03.037`](https://doi.org/10.1016/j.laa.2024.03.037), 2024).

All items below concern statements in the compiled TeX source that require side conditions,
parameter/constant adjustments, or parity corrections under the paper's standing hypotheses. Each
item is accompanied in the Lean formalization by both a compiling counterexample on genuine objects
and the corresponding repaired theorem proved under standard Lean axioms.

---

### 1. Repeated-eigenvalue eigenvectors of symmetric centrosymmetric PD matrices (Section 2)

- **Source location**: Section 2, Proposition 2.10 (`main.tex` lines 364–368), cited
  in the proof of Lemma 5.4 (`main.tex` lines 1013–1032).
- **Discrepancy**: The proposition states unconditionally that every eigenvector $V$ of a symmetric
  centrosymmetric positive-definite matrix is either symmetric ($J V = V$) or skew-symmetric
  ($J V = -V$), even when an eigenspace has dimension $\ge 2$. In fact, [We85, Th. 11] guarantees
  definite parity for every eigenvector of a *simple* (one-dimensional) eigenspace and guarantees the
  existence of an orthonormal parity-adapted *eigenbasis*, not that arbitrary eigenvectors in
  repeated eigenspaces have definite parity.
- **Counterexamples**:
  - `erratum_prop_scpd_counterexample_fin_two` in
    [`Section2AndBasis.lean`](Papers/arxiv_2310_08239/Section2AndBasis.lean) (backed by
    `Matrix.exists_posDef_centrosymmetric_eigenvector_not_parity_fin_two`): $I_2$ is real symmetric,
    centrosymmetric, and positive definite, with eigenvector $(1, 0)^T$ neither symmetric nor
    skew-symmetric.
  - `erratum_prop_scpd_counterexample_fin_three` in
    [`Section2AndBasis.lean`](Papers/arxiv_2310_08239/Section2AndBasis.lean) (backed by
    `Matrix.exists_nonscalar_posDef_centrosymmetric_eigenvector_not_parity_fin_three`): the
    non-scalar diagonal matrix $\mathrm{diag}(1, 2, 1)$ is real symmetric, centrosymmetric, and
    positive definite, with eigenvector $(1, 0, 2)^T$ for eigenvalue $1$ (multiplicity $2$) neither
    symmetric nor skew-symmetric.
- **Repaired statements**:
  - `prop_scpd_simple_eigenspace` (`Matrix.IsCentrosymmetric.mem_revSymm_or_revSkewSymm_of_finrank_eigenspace_eq_one`):
    every eigenvector in a one-dimensional eigenspace of a centrosymmetric matrix over any field is
    symmetric or skew-symmetric.
  - `prop_scpd_weaver_eigenbasis` and `prop_scpd_weaver_diag`
    (`Matrix.IsCentrosymmetric.exists_orthonormalBasis_eigenvector_parity`,
    `Matrix.IsCentrosymmetric.exists_orthogonal_diagonal_parity`): every real symmetric
    centrosymmetric matrix admits an orthonormal eigenbasis whose elements are all symmetric or
    skew-symmetric. This unconditionally justifies Lemma 5.4 (`lemma_sqrt_weaver_diag`,
    `lemma_sqrt_posDef_isCentrosymmetric` in [`ReflexiveMain.lean`](Papers/arxiv_2310_08239/ReflexiveMain.lean)).

---

### 2. Difference of mutual reverse matrices (Section 2)

- **Source location**: Section 2, Proposition 2.11 item 2 (`main.tex` line 388).
- **Discrepancy**: The statement claims that if $T_1 \leftrightharpoons T_2$, then both $T_1 + T_2$
  and $T_1 - T_2$ are centrosymmetric matrices. Under entry reversal,
  $(T_1 - T_2)^R = T_1^R - T_2^R = T_2 - T_1 = -(T_1 - T_2)$, so $T_1 - T_2$ is in general
  *skew-centrosymmetric* rather than centrosymmetric. Over $\mathbb{R}$, $T_1 - T_2$ is
  centrosymmetric if and only if $T_1 = T_2$.
- **Counterexample**: `erratum_prop_junType2_sub_counterexample` in
  [`Section2AndBasis.lean`](Papers/arxiv_2310_08239/Section2AndBasis.lean), using the paper's own Example 2.2 pair
  $T_1 = \begin{pmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \end{pmatrix}$ and
  $T_2 = \begin{pmatrix} 6 & 5 & 4 \\ 3 & 2 & 1 \end{pmatrix}$ (`example_reverse_two_by_three`).
- **Repaired statements**:
  - `prop_reverse_add_centrosymmetric`: $T_1 + T_2$ is centrosymmetric.
  - `prop_reverse_sub_skewCentrosymmetric`: $T_1 - T_2$ is skew-centrosymmetric.
  - `prop_reverse_sub_centrosymmetric_iff_eq`: over $\mathbb{R}$, $(T_1 - T_2)$ is centrosymmetric
    if and only if $T_1 = T_2$.

---

### 3. Parameter shift in explicit low-degree simplex MOPS formulas (Section 6.2)

- **Source location**: Section 6.2, equation (6.1) and explicit vectors
  $\mathbb{V}_1^{(\alpha,\gamma)}, \mathbb{V}_2^{(\alpha,\gamma)}$ (`main.tex` lines 1242–1264).
- **Discrepancy**: Line 1242 defines $W_{\alpha,\alpha,\gamma}(x,y) = (xy)^\alpha (1 - x - y)^\gamma$
  with $\alpha, \gamma > -1$, while the displayed formulas for $\mathbb{V}_1^{(\alpha,\gamma)}$
  and $\mathbb{V}_2^{(\alpha,\gamma)}$ (`main.tex` lines 1250–1263) use the shifted parameter
  convention $(xy)^{\alpha - 1/2}(1 - x - y)^{\gamma - 1/2}$ from `[DX14, p. 36]`, i.e.,
  `(α - 1/2, γ - 1/2)` relative to `simplexWeight α γ` (`paperSimplexV1_eq_shifted`,
  `paperSimplexV2_eq_shifted` in [`SimplexCase.lean`](Papers/arxiv_2310_08239/SimplexCase.lean)). By contrast, the
  explicit entries of $C_{n,i}^{(\alpha,\gamma)}$ on lines 1309–1315 match the unshifted weight
  `simplexWeight α γ`.
- **Counterexample**: `erratum_simplexV1_not_ortho_unshifted` in
  [`SimplexCase.lean`](Papers/arxiv_2310_08239/SimplexCase.lean) proves that at $(\alpha, \gamma) = (1, 0)$ (valid since
  $-1 < 1, 0$), the printed vector `paperSimplexV1 1 0 0 = x - 3/7` is not orthogonal to $1$ with
  respect to `simplexFunctional`.
- **Repaired statements**:
  - `simplexV1`, `simplexV2` and `simplexV1_ortho_lt_deg`, `simplexV2_ortho_lt_deg` give and verify
    the exact low-degree MOPS vectors for $W_{\alpha,\alpha,\gamma}(x,y) = (xy)^\alpha(1-x-y)^\gamma$
    (e.g. $x - \frac{\alpha+1}{2\alpha+\gamma+3}$ at degree $1$).
  - `paperSimplexV1_ortho_lt_deg_shifted` and `paperSimplexV2_ortho_lt_deg_shifted` prove
    orthogonality of the printed formulas under the shifted weight $(\alpha - 1/2, \gamma - 1/2)$.

---

### 4. Point-mass scaling in the Uvarov simplex degree-`1` example (Section 6.4)

- **Source location**: Section 6.4 (`main.tex` lines 1394–1405).
- **Discrepancy**: The example sets $\Lambda = \frac{1}{2} I_3$ on the simplex with weight
  $W_{1,1,1/2}(x,y) = xy\sqrt{1 - x - y}$ and mass points $((1,0),(0,0),(0,1))$ (lines 1395–1399).
  The printed degree-$1$ vector
  $\mathbb{Q}_1 = (x - \frac{10459}{31361},\, y - \frac{10459}{31361})^T$ (`paperUvarovExampleQ1`,
  lines 1402–1405) actually corresponds to $\Lambda = I_3$ (`c = 1`) rather than
  $\Lambda = \frac{1}{2} I_3$ (`c = 1/2`), whereas the printed degree-$2$ vector $\mathbb{Q}_2$
  (`uvarovExampleQ2`, lines 1408–1412) matches $\Lambda = \frac{1}{2} I_3$.
- **Counterexample**: `erratum_uvarovExampleQ1_not_ortho_half` in
  [`UvarovModification.lean`](Papers/arxiv_2310_08239/UvarovModification.lean) proves
  `uvarovSimplexFunctional (1 / 2) (paperUvarovExampleQ1 0 * 1) ≠ 0`.
- **Repaired statements**:
  - `paperUvarovExampleQ1_ortho_unit` verifies that `paperUvarovExampleQ1` is the degree-$1$ MOPS
    vector for `uvarovSimplexFunctional 1` ($\Lambda = I_3$).
  - `uvarovExampleQ1` ($\frac{10523}{31537}$) and `uvarovExampleQ0_eq_mops`,
    `uvarovExampleQ1_eq_mops`, `uvarovExampleQ2_eq_mops` prove that `(uvarovExampleQ0,
    uvarovExampleQ1, uvarovExampleQ2)` matches the exact MOPS of `uvarovSimplexFunctional (1 / 2)`
    through degree $2$.

---

### 5. Converse Christoffel modifying polynomial and compatibility hypotheses (Section 6.5)

- **Source location**: Section 6.5 (`main.tex` lines 1446–1495).
- **Discrepancy A ($S_2$ vs. $S_2 + R_2 R_1$ in $\lambda(x,y)$ under the converse ansatz)**:
  Lines 1484–1493 define $\widetilde{\mathbb{Q}}_n$ recursively with $\mathbb{Q}$ on the
  right-hand side ($\widetilde{\mathbb{Q}}_1 = \mathbb{Q}_1 - R_1 \mathbb{Q}_0$ and
  $\widetilde{\mathbb{Q}}_n = \mathbb{Q}_n - R_n \mathbb{Q}_{n-1} - S_n \mathbb{Q}_{n-2}$ for
  $n \ge 2$) and write $\lambda(x,y) = S_2^T H_2^{-1} \mathbb{Q}_2 + M_1^T H_1^{-1} \mathbb{Q}_1 +
  H_0^{-1} \mathbb{Q}_0$. Eliminating $\widetilde{\mathbb{Q}}_1$ gives
  $\mathbb{Q}_2 = \widetilde{\mathbb{Q}}_2 + R_2 \widetilde{\mathbb{Q}}_1 + (S_2 + R_2 R_1)
  \widetilde{\mathbb{Q}}_0$, so orthogonality $\langle \mathbf{v}, \widetilde{\mathbb{Q}}_2
  \widetilde{\mathbb{Q}}_0^T \rangle = 0$ requires $S_2 + R_2 R_1$ in the quadratic term of
  $\lambda$ (`repairedChristoffelLambda`) whenever $R_2 R_1 \neq 0$; using $S_2$ directly applies
  instead when the forward ansatz $\mathbb{Q}_n = \widetilde{\mathbb{Q}}_n + R_n \widetilde{\mathbb{Q}}_{n-1} +
  S_n \widetilde{\mathbb{Q}}_{n-2}$ is assumed (`christoffel_converse_recursive_functional_eq`).
- **Counterexample A**: `v_Qtilde2_ortho_Q0_repaired` and
  `erratum_paperChristoffelLambda_not_ortho` in
  [`ChristoffelConverse.lean`](Papers/arxiv_2310_08239/ChristoffelConverse.lean) exhibit an explicit example on the uniform
  two-simplex (`W = 1`, $\lambda = 3(x^2 + y^2) + 1$) with centrosymmetric $R_n, S_n$ and
  $S_2 \neq 0$ where `repairedChristoffelLambda` yields a positive-definite functional whose MOPS
  agrees with `christoffelConverseSystem Q R S` through degree $2$, while `paperChristoffelLambda`
  fails degree-$(2,0)$ orthogonality (`gramMatrix v_pap Qt 2 0 ≠ 0`, `¬ IsOPS v_pap Qt`).
- **Discrepancy B (omitted `[DFPP16, Th. 4.3]` compatibility conditions)**:
  Lines 1484–1490 assert that $\widetilde{\mathbb{Q}}_n$ is a MOPS for $\mathbf{v} = \lambda
  \mathbf{u}$ solely under $S_2 \neq \mathtt{0}$, omitting the `[DFPP16, Th. 4.3]` algebraic
  compatibility and positive-definiteness conditions relating $\{R_n\}_{n \ge 1}$ and
  $\{S_n\}_{n \ge 2}$.
- **Counterexample B**: `erratum_christoffelConverse_unconstrained_not_ops` in
  [`ChristoffelConverse.lean`](Papers/arxiv_2310_08239/ChristoffelConverse.lean) constructs an explicit example on the
  uniform two-simplex with $R_n = 0$ for all $n$ (so `repairedChristoffelLambda =
  paperChristoffelLambda`) and centrosymmetric $S_2 \neq 0$ where $\mathbf{v} = \lambda \mathbf{u}$
  is positive definite and reflexive, yet `gramMatrix v Qt 2 1 ≠ 0` and `¬ IsOPS v Qt`.
- **Minor notation/indexing notes in Section 6.5**:
  1. Line 1446 writes size $n \times (n - 1)$ for $S_n$; it is $(n + 1) \times (n - 1)$, matching line
     1453 ($S_n = (s^{(n)}_{ij})_{i,j=0}^{n,n-2}$) and line 1484.
  2. Lines 1464 and 1468 exchange the $k$ vs. $n - k$ row indexing in the entrywise sum for $R_n$ and
     $S_n$; `christoffel_Rn_Sn_isCentrosymmetric` verifies the full matrix centrosymmetry proof cleanly.
  3. Line 1490 writes $\mathbf{v} = \lambda(x,y) \mathbf{v}$ (intended: $\mathbf{v} = \lambda(x,y)
     \mathbf{u}$, as written on line 1498).
  4. Line 1492 writes $M_1^T H_1^{-1} \mathbb{Q}_1$ where $M_1$ is undefined in the paper (intended:
     $R_1$).

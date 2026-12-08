# Locally Optimal Eigenvectors of Regular Simplex Tensors

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lei Wang, *"Locally Optimal Eigenvectors of Regular Simplex Tensors"*,
`arXiv:2303.00274v2`.

## Formalization Notes

The notes below record statement discrepancies encountered when formalizing the compiled TeX source of
Lei Wang, *"Locally Optimal Eigenvectors of Regular Simplex Tensors"* (`arXiv:2303.00274v2`),
together with compiling counterexamples on genuine carriers and the corresponding sharp repaired
statements proved in `Papers/arxiv_2303_00274/`.

### 1. Lemma 1(iv): Projective Stationary-Point Count for Even Tensor Order `m`

- **Source location**: `HOS_tri.tex:1106-1115` (`\label{Theorem_structureofall}`, part
  `iv`), with proof at `HOS_tri.tex:1291-1319` in `arXiv:2303.00274v2`.
- **Source statement**: For even $m \ge 3$ and $n \ge 3$ (with $(n, m) = (3, 4)$ excluded per
  Remark 1, `HOS_tri.tex:402-427`), Lemma 1(iv) states that the number $K_{m,n}$ of stationary
  points of the reformulated problem (counted up to global sign $\pm\mathbf{u}$, matching the
  $2^{n-1} - 1$ convention of part `iii` at `HOS_tri.tex:1264-1288`) equals:
  $$K_{m,n} = \begin{cases} \dfrac{3^{n-1} - 1}{2}, & n \ge 3,\; m \ge 4, \\[6pt] 6, & n = 3,\; m \ge 6. \end{cases}$$
- **Mathematical analysis**:
  1. *Branch overlap at $n = 3, m \ge 6$*: Both case conditions hold simultaneously when $n = 3$
     and $m \ge 6$ is even, giving $\frac{3^{3-1} - 1}{2} = 4$ in the first branch versus $6$ in
     the second branch. As explained in the proof (`HOS_tri.tex:1299-1306`), the intended count for
     $n = 3$ and even $m \ge 6$ is $6$ ($3$ two-valued classes plus $3$ three-valued classes with
     $(c, d, e) = (1/\sqrt{2}, 0, -1/\sqrt{2})$).
  2. *Order $m = 4$ when $3 \mid n$ ($n \ge 6$)*: For $m = 4$, any three distinct real roots
     $e < d < c$ of the depressed cubic $t^3 - \alpha t - \beta = 0$ satisfy Vieta's relation
     $c + d + e = 0$. When $3 \mid n$ and the block sizes are equal ($p = q = s = n/3$), the
     zero-sum constraint $p c + q d + s e = 0$ reduces to $(n/3)(c + d + e) = 0$ and becomes
     redundant with $c + d + e = 0$. Consequently, the system admits a one-parameter continuum of
     distinct unit-norm three-valued stationary vectors rather than a finite set of size
     $\frac{3^{n-1} - 1}{2}$.
  3. *Higher even orders $m \ge 6$ with $n \ge 4$*: When $m = 4$ and $3 \nmid n$, for each of the
     $S(n, 3) = \frac{3^n - 3 \cdot 2^n + 3}{6} = \frac{3^{n-1} - 2^n + 1}{2}$ unordered
     $3$-partitions $\{B_0, B_1, B_2\}$ of $\{1, \dots, n\}$ (with block sizes $n_0, n_1, n_2$ not
     all equal), Vieta's relation $x_0 + x_1 + x_2 = 0$ together with the zero-sum constraint
     $n_0 x_0 + n_1 x_1 + n_2 x_2 = 0$ spans the one-dimensional line
     $\mathbb{R} \cdot (n_2 - n_1,\, n_0 - n_2,\, n_1 - n_0)$, uniquely fixing $\pm\mathbf{u}$ on
     the unit sphere and producing $(2^{n-1} - 1) + S(n, 3) = \frac{3^{n-1} - 1}{2}$ projective
     stationary classes in total. For even $m \ge 6$ with $n \ge 4$, however, three distinct real
     roots of $t^{m-1} - \alpha t - \beta = 0$ need not sum to zero, so a single unordered
     $3$-partition can admit multiple projective three-valued stationary classes, causing the finite
     projective count to exceed $(2^{n-1} - 1) + S(n, 3) = \frac{3^{n-1} - 1}{2}$.
  4. *Impact on downstream results*: Section 5's local-optimality classification relies only on the
     structural decomposition Lemma 1(i)–(ii) (`isReformulatedStationary_iff_exists_twoBlockVec_of_odd`
     and `isReformulatedStationary_even_structure`) and does not invoke the cardinality formula of
     Lemma 1(iv).
- **Compiling counterexamples (`Papers/arxiv_2303_00274/StationaryCounting.lean`)**:
  - `Papers.arxiv_2303_00274.infinite_projectiveStationary_six_four`: proves that for
    $(n, m) = (6, 4)$, `{q : ProjectiveVec 6 | IsProjectiveStationary 4 q}.Infinite`.
  - `Papers.arxiv_2303_00274.infinite_zEigenpair_regularSimplexTensor_six_four`: proves directly
    on any regular simplex frame `W` (`IsRegularSimplexFrame 6 W`) that the set of projective
    classes of unit real E-eigenvectors
    `{q : ProjectiveVec 5 | ∃ lam v, q = toProjectiveVec v ∧ (regularSimplexTensor 4 W).IsZEigenpair lam v}`
    is infinite.
  - `Papers.arxiv_2303_00274.finite_projectiveStationary_six_six` and
    `Papers.arxiv_2303_00274.lt_ncard_projectiveStationary_six_six`: prove that for
    $(n, m) = (6, 6)$, the projective stationary set is finite and satisfies
    `121 < Set.ncard {q : ProjectiveVec 6 | IsProjectiveStationary 6 q}` (where
    $(3^{6-1} - 1)/2 = 121$; the proof exhibits $136$ distinct projective classes).
- **Sharp amended statements (`Papers/arxiv_2303_00274/StationaryCounting.lean`)**:
  - `Papers.arxiv_2303_00274.finite_projectiveStationary_three_of_even_six_le` and
    `Papers.arxiv_2303_00274.ncard_projectiveStationary_three_of_even_six_le`: for $n = 3$ and
    even $m \ge 6$, the projective stationary set is finite with exact cardinality $6$.
  - `Papers.arxiv_2303_00274.finite_projectiveStationary_four_of_not_dvd` and
    `Papers.arxiv_2303_00274.ncard_projectiveStationary_four_of_not_dvd`: for $m = 4$, $n \ge 3$,
    and $\neg (3 \mid n)$, the projective stationary set is finite with exact cardinality
    `(3 ^ (n - 1) - 1) / 2`.

### 2. Theorem 1 (First Paragraph): Converse Phrasing of the Second-Order Necessary Condition

- **Source location**: `local.tex:763-793` (`\label{second_order_necessary}`, first
  paragraph), in the Appendix of `arXiv:2303.00274v2`.
- **Source statement**: Under the theorem title *"Second-order necessary condition"* (citing
  Nocedal and Wright, *Numerical Optimization*, p. 332), the first paragraph states: if for every
  tangent vector $\mathbf{w} \in \mathbb{V} = \{\mathbf{w} \in \mathbb{R}^d \mid \mathbf{v}^\top \mathbf{w} = 0\}$
  the weak inequality $\mathbf{w}^\top \mathbf{H}(\mathbf{v}) \mathbf{w} \le 0$ holds, then
  $\mathbf{v}$ is a local maximum solution of $\max_{\|\mathbf{v}\|_2 = 1} \mathcal{S}\mathbf{v}^m$.
  The second paragraph (`local.tex:795-802`) states that if the strict inequality
  $\mathbf{w}^\top \mathbf{H}(\mathbf{v}) \mathbf{w} < 0$ holds for nonzero tangent vectors, then
  $\mathbf{v}$ is a strict local maximum solution.
- **Mathematical analysis**: In constrained optimization (Nocedal and Wright, Theorem 12.5, p. 332),
  $\mathbf{w}^\top \mathbf{H}(\mathbf{v}) \mathbf{w} \le 0$ on the critical/tangent subspace at a
  KKT point is a *necessary* condition for $\mathbf{v}$ to be a local maximizer, whereas *strict*
  negativity $\mathbf{w}^\top \mathbf{H}(\mathbf{v}) \mathbf{w} < 0$ for all nonzero tangent
  vectors $\mathbf{w} \ne \mathbf{0}$ (Theorem 12.6, p. 333) is a *sufficient* condition for a
  strict local maximizer. Even when $(\lambda, \mathbf{v})$ is a genuine unit real E-eigenpair of a
  symmetric tensor $\mathcal{S}$, weak tangent nonpositivity allows a zero tangent eigenvalue along
  which odd higher-order terms create a constrained saddle point. In Section 5 of the paper, every
  local-maximizer proof for $(n, m) \ne (3, 4)$ establishes strict negativity of all non-trivial
  tangent eigenvalues and therefore uses only the valid strict second-order sufficient condition.
- **Compiling counterexample (`Papers/arxiv_2303_00274/Appendix.lean`)**:
  - `Papers.arxiv_2303_00274.exists_symmetric_zEigenpair_sphereHessian_nonpos_isSaddlePointOn`:
    constructs a symmetric order-$3$ tensor `S : CubicTensor 3 2 ℝ` (`S.IsSymmetric`, with
    homogeneous form $x_0^3 + \frac{3}{2} x_0 x_1^2 + x_1^3$) and unit vector `v = ![1, 0]`
    satisfying `S.IsZEigenpair 1 v` and `∀ w, v ⬝ᵥ w = 0 → w ⬝ᵥ (sphereHessian S 1 v *ᵥ w) ≤ 0`,
    while proving `IsSaddlePointOn S.homogForm (CubicTensor.l2UnitSphere 2) v`.
- **Sharp amended statements (`Papers/arxiv_2303_00274/Appendix.lean`)**:
  - Second-order necessary conditions:
    `Papers.arxiv_2303_00274.isZEigenpair_and_sphereHessian_nonpos_of_isLocalMaxOn`,
    `Papers.arxiv_2303_00274.isReformulatedKKT_and_hessian_nonpos_of_isLocalMaxOn`, and
    `Papers.arxiv_2303_00274.isReformulatedKKT_and_hessian_nonneg_of_isLocalMinOn`.
  - Strict second-order sufficient conditions:
    `Papers.arxiv_2303_00274.isStrictLocalMaxOn_of_sphereHessian_neg`,
    `Papers.arxiv_2303_00274.isStrictLocalMaxOn_of_reformulatedHessian_neg`, and
    `Papers.arxiv_2303_00274.isStrictLocalMinOn_of_reformulatedHessian_pos`.

### 3. Remark 2: Sign of the KKT Multiplier `\alpha` for Odd `m`

- **Source location**: `HOS_tri.tex:997-1003` in `arXiv:2303.00274v2`.
- **Source statement**: Remark 2 notes that when $m$ is odd, since
  $\alpha(-\mathbf{u}) = -\alpha(\mathbf{u})$, one can always select the sign of $\mathbf{u}$ so
  that $\alpha > 0$, while $\beta > 0$ holds unconditionally.
- **Mathematical analysis**: By `IsReformulatedKKT.alpha_eq`, $\alpha(\mathbf{u}) = \sum_{i=1}^n u_i^m$.
  When $m \ge 3$ is odd, $n \ge 4$ is even, and $k = n / 2$, the balanced two-valued stationary
  vector has $n / 2$ entries equal to $1 / \sqrt{n}$ and $n / 2$ entries equal to $-1 / \sqrt{n}$,
  so $\alpha(\mathbf{u}) = \alpha(-\mathbf{u}) = 0$, and neither sign choice yields strict
  positivity $\alpha > 0$. Notice that the polynomial root bound for odd $m$ (`odd_kktPoly_atMostTwoRoots`)
  holds for arbitrary real $(\alpha, \beta)$ without requiring $\alpha > 0$.
- **Compiling counterexample (`Papers/arxiv_2303_00274/StationaryPoints.lean`)**:
  - `Papers.arxiv_2303_00274.exists_odd_kkt_alpha_zero`: exhibits `u = ![1/2, 1/2, -1/2, -1/2]`
    for $(n, m) = (4, 3)$ satisfying `IsReformulatedKKT 3 u 0 (1 / 4)` with
    `reformulatedObj 3 u = 0` and `reformulatedObj 3 (-u) = 0` (hence $\alpha = 0$ for both `u` and
    `-u` by `IsReformulatedKKT.alpha_eq`).
- **Sharp amended statements (`Papers/arxiv_2303_00274/StationaryPoints.lean`)**:
  - `Papers.arxiv_2303_00274.isReformulatedStationary_and_obj_nonneg_iff_of_odd`: up to sign,
    every odd-order stationary point achieves nonnegativity $\alpha = \sum_i u_i^m \ge 0$, which
    characterizes the canonical block-size range $1 \le k \le n / 2$.
  - `Papers.arxiv_2303_00274.IsReformulatedKKT.beta_pos_of_odd` and
    `Papers.arxiv_2303_00274.IsReformulatedKKT.alpha_pos_of_even`: $\beta > 0$ holds
    unconditionally for all odd $m \ge 3$, and $\alpha > 0$ holds unconditionally for all even
    $m \ge 2$.

## Source & Attribution

- **Title**: *Locally Optimal Eigenvectors of Regular Simplex Tensors*
- **Author(s)**: Lei Wang
- **Copyright**: Copyright © 2023 Lei Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00274 (`arXiv:2303.00274v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, theorems, and corollaries in `Papers/arxiv_2303_00274/`
and `PaperLib/LinearAlgebra/StructuredTensor/RobustEigenvector.lean` are proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems.

- **Formalized version and compiled TeX graph**: `arXiv:2303.00274v2`, following the compiled
  `\input` graph `local.tex` → `HOS_tri.tex` → `Even3.tex`.
- **Open Conjecture 1 (`local.tex:595-598`)**: In Section 6, the
  paper states Conjecture 4.7 of T. Müller, E. Robeva, and K. Usevich (*"Robust eigenvectors of
  symmetric tensors"*, *SIAM J. Matrix Anal. Appl.* 43(4), 2022, pp. 1784–1808; `arXiv:2111.06880`)
  as an open conjecture for future work: whether the robust eigenvectors of an order-$m$ regular
  simplex tensor in $\mathbb{R}^{n-1}$ ($n \ge 3$, $m \ge 3$, $(n, m) \ne (3, 4)$) are up to sign
  precisely the frame vectors. This open conjecture is formalized as the canonical `Prop` predicate
  `CubicTensor.RegularSimplexRobustEigenvectorConjecture` in
  `PaperLib/LinearAlgebra/StructuredTensor/RobustEigenvector.lean` and is assumed only via
  explicit `(hConj : CubicTensor.RegularSimplexRobustEigenvectorConjecture)` hypothesis binders in
  the conditional bridge theorems (`isRobustEigenvector_regularSimplexTensor_frameCol_of_conjecture`,
  `isRobustEigenvector_regularSimplexTensor_iff_of_conjecture`, and
  `isRobustEigenvector_iff_isStrictLocalMaxOn_of_conjecture`).
- **Statement discrepancies (`## Formalization Notes`)**: Statement discrepancies in Lemma 1(iv)
  (`HOS_tri.tex:1106-1115`, projective stationary point counts for even $m$), Theorem 1
  (`local.tex:763-793`, converse weak-inequality phrasing of the second-order necessary condition),
  and Remark 2 (`HOS_tri.tex:997-1003`, sign of the multiplier $\alpha$ at balanced odd-$m$
  stationary points) are documented in `## Formalization Notes` together with compiling
  counterexamples on genuine carriers and sharp amended theorems.

## Canonical Carriers & Shared Prerequisites

The formalization states its definitions and theorems on shared mathematical carriers from
`Mathlib`, `TauCeti`, and `PaperLib`:

- `Mathlib.LinearAlgebra.Matrix.Permutation`: canonical permutation matrices `Equiv.Perm.permMatrix`
  (`π.permMatrix ℝ`).
- `PaperLib/LinearAlgebra/StructuredTensor/Eigenvalue.lean`: order-$m$ tensors
  `CubicTensor m d R`, symmetry `CubicTensor.IsSymmetric`, homogeneous polynomial evaluation
  `CubicTensor.homogForm`, vector and matrix contractions `CubicTensor.vecContract` and
  `CubicTensor.matContract`, unit sphere `CubicTensor.l2UnitSphere`, and real Z-/E-eigenpairs
  `CubicTensor.IsZEigenpair`.
- `PaperLib/LinearAlgebra/StructuredTensor/RobustEigenvector.lean`: symmetric rank-one outer
  powers `CubicTensor.rankOnePow`, frame-generated symmetric tensors `CubicTensor.frameTensor`,
  normalized higher-order tensor power-method dynamics `CubicTensor.powerStep` and attracting fixed
  points `CubicTensor.IsRobustEigenvector`, the `(3, 4)` spherical isotropy identity
  `CubicTensor.homogForm_frameTensor_three_four`, and the open conjecture predicate
  `CubicTensor.RegularSimplexRobustEigenvectorConjecture`.
- `PaperLib/LinearAlgebra/TensorProduct/OuterProduct.lean`: multi-vector outer product
  `Matrix.outerProd`.
- `PaperLib/Analysis/EquiangularTightFrame/Basic.lean`: equiangular tight frames
  `Matrix.IsETF`, `Matrix.IsSimplexETF`, `Matrix.IsRegularSimplexETF`, frame columns
  `Matrix.frameCol`, and all-ones matrices `Matrix.allOnesMatrix`.
- `PaperLib/Optimization/NonlinearProgramming/SecondOrder.lean`: strict constrained local
  minima `Optimization.IsStrictLocalMinOn`.
- `TauCeti.Analysis.Matrix.Eigenvalues.Basic`: Hermitian additive Weyl eigenvalue inequalities.

## Section-to-Module Mapping

All paper-specific declarations reside inside `namespace Papers.arxiv_2303_00274` and are
re-exported by `Papers/arxiv_2303_00274/`:

| Paper section (`arXiv:2303.00274v2`) | Module | Main declarations |
|:--- |:--- |:--- |
| Section 2 (`local.tex:431-516`, `HOS_tri.tex:127-427`): notations, tensor eigenpair optimization, regular simplex frames & tensors, Property 1, Remark 1 | `Papers/arxiv_2303_00274/Defs.lean` | `allOnesMatrix_eq_vecMulVec_onesVec`, `rankOnePow_eq_outerProd_const`, `matrixDirectSum`, `IsComplexEEigenpair`, `isComplexEEigenpair_ofReal_iff_isZEigenpair`, `sphereLagrangian`, `sphereHessian`, `projectedSphereHessian`, `IsRegularSimplexFrame`, `exists_isRegularSimplexFrame`, `gram_eq_regularSimplexFrame`, `mulVec_eq_zero_iff_mem_span_onesVec`, `regularSimplexTensor`, `matContract_regularSimplexTensor_two`, `homogForm_regularSimplexTensor_three_four` |
| Section 3 (`HOS_tri.tex:432-676`): coordinate transformation $\mathbf{u} = \sqrt{\frac{n-1}{n}} \mathbf{W}^\top \mathbf{v}$, separable reformulated model, KKT and optimality equivalences | `Papers/arxiv_2303_00274/Reformulation.lean` | `simplexCoordMap`, `simplexCoordInv`, `simplexCoordHomeomorph`, `reformulatedObj`, `reformulatedFeasibleSet`, `homogForm_regularSimplexTensor_eq_scale_mul_reformulatedObj`, `IsReformulatedKKT`, `IsReformulatedStationary`, `isZEigenpair_regularSimplexTensor_iff`, `reformulatedProjHessian`, `isLocalMaxOn_regularSimplexTensor_iff`, `isStrictLocalMaxOn_regularSimplexTensor_iff`, `isSaddlePointOn_regularSimplexTensor_iff` |
| Section 4 (`HOS_tri.tex:897-1399`): KKT multiplier formulas, polynomial root bounds, Lemma 1(i)–(ii) stationary structure, Lemma 2 frame column eigenpairs | `Papers/arxiv_2303_00274/StationaryPoints.lean` | `IsReformulatedKKT.alpha_eq`, `IsReformulatedKKT.beta_eq`, `IsReformulatedKKT.beta_pos_of_odd`, `IsReformulatedKKT.alpha_pos_of_even`, `odd_kktPoly_atMostTwoRoots`, `even_kktPoly_atMostThreeRoots`, `isReformulatedStationary_iff_exists_twoBlockVec_of_odd`, `isReformulatedStationary_even_structure`, `isReformulatedStationary_even_projective_structure`, `simplexCoordMap_frameCol_eq`, `isZEigenpair_regularSimplexTensor_frameCol` |
| Section 4 (`HOS_tri.tex:1104-1117, 1255-1319`): projective stationary classes modulo $\pm 1$, Lemma 1(iii) odd count, amended Lemma 1(iv) even counts & counterexamples | `Papers/arxiv_2303_00274/StationaryCounting.lean` | `ProjectiveVec`, `IsProjectiveStationary`, `ncard_projectiveStationary_of_odd`, `ncard_projectiveStationary_three_of_even_six_le`, `ncard_projectiveStationary_four_of_not_dvd`, `infinite_projectiveStationary_six_four`, `infinite_zEigenpair_regularSimplexTensor_six_four`, `lt_ncard_projectiveStationary_six_six` |
| Sections 5.1 & 5.2 (`HOS_tri.tex:1676-2334`): centering-matrix and 2-block projected-Hessian spectra, Lemma 3, Lemma 4, Corollary 1 | `Papers/arxiv_2303_00274/TwoValueOptimality.lean` | `centeringMatrix`, `charpoly_reformulatedProjHessian_twoBlockVec`, `isStrictLocalMaxOn_twoBlockVec_one_of_odd`, `isSaddlePointOn_twoBlockVec_le_half_of_odd`, `sigma_b_twoBlockVec_even_eq`, `evenSignPoly_one_neg`, `isStrictLocalMaxOn_twoBlockVec_one_of_even`, `isStrictLocalMinOn_twoBlockVec_of_even_pos`, `isSaddlePointOn_twoBlockVec_of_even_neg`, `isStrictLocalMaxOn_regularSimplexTensor_frameCol`, `isLocalMaxOn_regularSimplexTensor_frameCol` |
| Section 5.3 (`Even3.tex:1-1151`): orthogonal tangent reduction, rank-2 perturbation matrix $\mathbf{G}$, Schur characteristic polynomial, $(1, q, 1)$ binomial uniqueness, tangent sign witnesses | `Papers/arxiv_2303_00274/EvenThreeSpectrum.lean` | `exists_orthBasis_reformulatedFeasibleSet`, `evenThreePerturbG`, `charpoly_evenThreePerturbG`, `trace_evenThreePerturbG_neg`, `threeVal_diag_hessian_signs`, `threeBlockVec_one_q_one_eq_zero_symm`, `exists_pos_tangent_quad_threeBlockVec`, `exists_neg_tangent_quad_threeBlockVec_of_two_le_q` |
| Sections 5.3 & 6 (`Even3.tex:116-124`, `local.tex:595-598`): Lemma 5, full necessary-and-sufficient local-maximizer classification, Conjecture 1 bridge, tetrahedron non-vacuity | `Papers/arxiv_2303_00274/ThreeValueOptimality.lean` | `isSaddlePointOn_threeBlockVec_of_even_two_le_q`, `not_isLocalMaxOn_threeBlockVec_of_even`, `isStrictLocalMinOn_three_six_q_one`, `isLocalMaxOn_regularSimplexTensor_iff_odd`, `isStrictLocalMaxOn_regularSimplexTensor_iff_odd`, `isLocalMaxOn_regularSimplexTensor_iff_even`, `isStrictLocalMaxOn_regularSimplexTensor_iff_even`, `isRobustEigenvector_regularSimplexTensor_iff_of_conjecture`, `exists_tetrahedron_regularSimplexTensor_landscape` |
| Appendix (`local.tex:645-909`): Lemmas 6–9 and Theorem 1 constrained second-order optimality conditions | `Papers/arxiv_2303_00274/Appendix.lean` | `charpoly_matrixDirectSum`, `det_fromBlocks_eq_det_mul_schur`, `le_ascendingEigenvalues_add`, `ascendingEigenvalues_add_le`, `charpoly_mul_comm_pad_two`, `isZEigenpair_and_sphereHessian_nonpos_of_isLocalMaxOn`, `isStrictLocalMaxOn_of_sphereHessian_neg`, `isReformulatedKKT_and_hessian_nonpos_of_isLocalMaxOn`, `isStrictLocalMaxOn_of_reformulatedHessian_neg`, `isSaddlePointOn_of_reformulatedHessian_indefinite` |

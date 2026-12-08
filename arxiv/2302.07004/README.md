# On Global Solvability of a Class of Possibly Nonconvex QCQP Problems in Hilbert Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ewa M. Bednarczuk and Giovanni Bruccola, *"On global solvability of a class
of possibly nonconvex QCQP problems in Hilbert spaces"* (`arXiv:2302.07004`, formalized version
`arXiv:2302.07004v1`, 2023-02-14).

## Formalization Notes

The notes below record three mathematical statement discrepancies identified while formalizing
Ewa M. Bednarczuk and Giovanni Bruccola, *"On global solvability of a class of possibly nonconvex
QCQP problems in Hilbert spaces"*, `arXiv:2302.07004` (`arXiv:2302.07004v1`, 2023-02-14,
`BedBrucArx.tex`). In each case we cite the compiled LaTeX location, explain the discrepancy, link
the compiling Lean 4 counterexample on canonical Hilbert-space carriers satisfying the paper's
standing assumptions, and reference the amended theorem proved under standard Lean axioms.

---

### 1. Adjoint Orthogonal Complements and Direct-Sum Decompositions (Section 2.2, Theorem 6 and Equation (2.4))

- **Source location**: `BedBrucArx.tex`, lines 413–421 (Section 2.2, Theorem 6, Equation (2.3)) and
  lines 444–449 (Equation (2.4)), in `arXiv:2302.07004v1`.
- **Note**:
  1. For a continuous linear operator $A : H_1 \to H_2$ between Hilbert spaces, the second identity
     of Equation (2.3) is printed as $\ker A = (\mathrm{range}\,A)^\perp$. When $H_1 \neq H_2$,
     $\ker A \subseteq H_1$ whereas $(\mathrm{range}\,A)^\perp \subseteq H_2$ (which equals
     $\ker A^*$); even when $H_1 = H_2 = \mathbb{R}^2$, for a non-normal operator such as
     $A(x_0, x_1) = (0, x_0)$ one has $\ker A = \{0\} \times \mathbb{R}$ while
     $(\mathrm{range}\,A)^\perp = \mathbb{R} \times \{0\}$. As the proof on lines 439–442 notes
     ("apply the first part to $A^*$ instead of $A$, use $A^{**} = A$ and take the orthogonal
     complement"), the intended identity is $\ker A = (\mathrm{range}\,A^*)^\perp$.
  2. In Equation (2.4) (line 448), the second direct-sum decomposition is written
     $H_1 = \ker A \oplus \mathrm{range}\,A^*$ without taking the topological closure of
     $\mathrm{range}\,A^*$. On infinite-dimensional Hilbert spaces such as
     $\ell^2(\mathbb{N}, \mathbb{R})$, the bounded self-adjoint diagonal operator
     $(A x)_n = x_n / (n + 1)$ satisfies $\ker A = \{0\}$ while $\mathrm{range}\,A^*$ is dense and
     properly contained in $\ell^2(\mathbb{N}, \mathbb{R})$, so
     $\ker A \oplus \mathrm{range}\,A^* \subsetneq H_1$. When $H_2$ is finite-dimensional (the exact
     case $\mathcal{B} : H \to \mathbb{R}^{\bar{m}}$ where Section 4 applies Equation (2.4) on line
     859), $\mathrm{range}\,A^*$ is finite-dimensional and therefore closed, so the unclosed direct
     sum holds in that setting.
- **Lean counterexamples**:
  - `Papers.arxiv_2302_07004.exists_ker_ne_orthogonal_range` (`HilbertSeparation.lean`) on
    `EuclideanSpace ℝ (Fin 2)`.
  - `Papers.arxiv_2302_07004.exists_not_isCompl_ker_range_adjoint` (`HilbertSeparation.lean`) on
    `lp (fun _ : ℕ ↦ ℝ) 2`.
- **Amended Lean statements**:
  - `Papers.arxiv_2302_07004.ker_eq_orthogonal_range_adjoint` ($\ker A = (\mathrm{range}\,A^*)^\perp$)
    and `Papers.arxiv_2302_07004.ker_adjoint_eq_orthogonal_range` ($\ker A^* = (\mathrm{range}\,A)^\perp$).
  - `Papers.arxiv_2302_07004.isCompl_ker_closure_range_adjoint`
    ($H_1 = \ker A \oplus \overline{\mathrm{range}}\,A^*$) and
    `Papers.arxiv_2302_07004.isCompl_ker_range_adjoint_of_finiteDimensional`
    ($H_1 = \ker A \oplus \mathrm{range}\,A^*$ when `FiniteDimensional ℝ H₂`).

---

### 2. Allowing Zero Lagrange Multipliers in KKT Conditions for Strictly Feasible Unconstrained Minimizers (Section 3, Theorem 8, Example 9, Example 10, Remark 2; Section 4, Theorem 12)

- **Source location**: `BedBrucArx.tex`, lines 573–583 (Section 3, Theorem 8, general `(KKT)`
  display), line 668 (Example 9), line 675 (Example 10), line 683 (Remark 2), and lines 978–988
  (Section 4, Theorem 12, scalar `(KKT)` display), in `arXiv:2302.07004v1`.
- **Note**:
  In Section 1 (lines 158–167, the introductory `(KKT)` display), KKT multipliers are introduced
  with $\gamma = (\gamma_1, \dots, \gamma_m) \in \mathbb{R}^m_+$ ($\gamma_k \ge 0$), permitting
  $\gamma = 0$. In Section 3 (Theorem 8's general `(KKT)` display, Example 9, Example 10
  ($\gamma_1 > 0$), Remark 2) and Section 4 (Theorem 12's scalar `(KKT)` display), however, the KKT
  multiplier vector is restricted to $\gamma \in \mathbb{R}^m_+ \setminus \{0\}$.
  In the proof of Theorem 8 (lines 588–615), dividing a nonzero Fritz-John vector
  $(\gamma_0, \gamma_1, \dots, \gamma_m) \in \mathbb{R}^{m+1}_+ \setminus \{0\}$ by $\gamma_0 > 0$
  yields $\tilde{\gamma}_k = \gamma_k / \gamma_0 \ge 0$, which equals $0 \in \mathbb{R}^m_+$
  whenever the local or global minimizer $x^*$ is strictly feasible ($f_k(x^*) < 0$ for every
  $k = 1, \dots, m$, so complementarity $\tilde{\gamma}_k f_k(x^*) = 0$ forces
  $\tilde{\gamma}_k = 0$). For instance, on $H = \mathbb{R}^3$ with $m = 1$,
  $J(x) = \|x\|^2$, and either $f_1(x) = \|x\|^2 + 2 x_0 - 4 \le 0$ (quadratic constraint) or
  $f_1(x) = 2 x_0 - 4 \le 0$ (linear constraint, Convex QP), Assumption 1, Assumption 2, positivity
  of $A_J$, the rank bound $\bar{m} = 1 < 3 = \dim H$, convexity of $\Omega_0$, and Slater's
  condition ($f_1(0) = -4 < 0$) all hold at the unique global minimizer $x^* = 0$, yet
  $\gamma = 0$ is the sole KKT multiplier.
- **Lean counterexamples**:
  - `Papers.arxiv_2302_07004.exists_qcqp_globalMin_slater_no_nonzero_kkt` (`GeneralQCQP.lean`) on
    `EuclideanSpace ℝ (Fin 3)`.
  - `Papers.arxiv_2302_07004.exists_convex_qp_globalMin_no_nonzero_kkt` (`GeneralQCQP.lean`) on
    `EuclideanSpace ℝ (Fin 3)`.
- **Amended Lean statements**:
  - `Papers.arxiv_2302_07004.QCQPProblem.isKKTPoint_of_isGlobalMin`,
    `Papers.arxiv_2302_07004.QCQPProblem.isGlobalMin_iff_isKKTPoint`,
    `Papers.arxiv_2302_07004.QCQPProblem.convex_qp_isKKTPoint_of_isLocalMinOn`, and
    `Papers.arxiv_2302_07004.QCQPProblem.convex_qp_isGlobalMin_iff_isKKTPoint`
    (`GeneralQCQP.lean`), and
    `Papers.arxiv_2302_07004.ScalarQCQPProblem.isGlobalMin_iff_isScalarKKTPoint`
    (`ScalarQCQP.lean`), using $\gamma \in \mathbb{R}^m_+$ as in the Section 1 `(KKT)` definition.
  - Moreover, `Papers.arxiv_2302_07004.QCQPProblem.ne_zero_of_isKKTMultiplier_of_not_isNonnegQuadForm`
    and `Papers.arxiv_2302_07004.ScalarQCQPProblem.ne_zero_of_isScalarKKTMultiplier_of_quadCoeffObj_neg`
    confirm that $\gamma \neq 0$ holds automatically whenever the objective quadratic form is
    nonconvex.

---

### 3. Stationarity Formula in Scalar KKT Conditions (Section 4, Theorem 12, scalar `(KKT)` condition (i))

- **Source location**: `BedBrucArx.tex`, line 984 (Section 4, Theorem 12, condition (i) of the
  scalar `(KKT)` display), in `arXiv:2302.07004v1`.
- **Note**:
  For the scalar problem `(S-QCQP)` with $J(x) = a_J \|x\|^2 + 2 \langle b_J, x \rangle + c_J$ and
  $f_k(x) = a_k \|x\|^2 + 2 \langle b_k, x \rangle + c_k$ (lines 139–140), line 984 prints the
  stationarity condition $\nabla(J + \sum_{k=1}^m \gamma_k f_k)(x^*) = 0$ as
  $$2 a_J x^* + b_J + 2 \sum_{k=1}^m 2 a_k x^* + b_k = 0,$$
  omitting the Lagrange multipliers $\gamma_k$ inside the sum and misplacing the factors of $2$ on
  the linear terms. Differentiating $x \mapsto a \|x\|^2 + 2 \langle b, x \rangle + c$ yields
  $\nabla(J + \sum_{k=1}^m \gamma_k f_k)(x^*) = 2(a_J x^* + b_J) + \sum_{k=1}^m \gamma_k \cdot
  2(a_k x^* + b_k) = 0$. On $H = \mathbb{R}^3$ with $m = 1$, $J(x) = 2 \langle e_0, x \rangle$, and
  $f_1(x) = \|x\|^2 - 1 \le 0$, all hypotheses of Theorem 12 hold at the unique global minimizer
  $x^* = -e_0$ (with nonzero multiplier $\gamma_1 = 1 > 0$), whereas the expression printed on line
  984 evaluates to $-3 e_0 \neq 0$.
- **Lean counterexample**:
  - `Papers.arxiv_2302_07004.exists_sqcqp_globalMin_violating_literal_kkt2_stationarity`
    (`ScalarQCQP.lean`) on `EuclideanSpace ℝ (Fin 3)`.
- **Amended Lean statements**:
  - `Papers.arxiv_2302_07004.ScalarQCQPProblem.isScalarKKTMultiplier_iff_isKKTMultiplier` and
    `Papers.arxiv_2302_07004.ScalarQCQPProblem.isGlobalMin_iff_isScalarKKTPoint`
    (`ScalarQCQP.lean`), using the exact Lagrangian gradient
    $(2 a_J) x^* + 2 b_J + \sum_{k=1}^m \gamma_k ((2 a_k) x^* + 2 b_k) = 0$.

## Source & Attribution

- **Title**: *On global solvability of a class of possibly nonconvex QCQP problems in Hilbert spaces*
- **Author(s)**: Ewa M. Bednarczuk, Giovanni Bruccola
- **Copyright**: Copyright © 2023 Ewa M. Bednarczuk, Giovanni Bruccola (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07004 (`arXiv:2302.07004`, version `arXiv:2302.07004v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

All definitions, lemmas, and theorems across Sections 1–4 of `arXiv:2302.07004v1` are formalized
and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
`sorry`s and zero external axiomatic pillars, inside `namespace Papers.arxiv_2302_07004`.

- **Carriers**: Arbitrary real Hilbert spaces `H` (`[NormedAddCommGroup H]`,
  `[InnerProductSpace ℝ H]`, `[CompleteSpace H]`), bundled self-adjoint continuous linear operators
  `selfAdjoint (H →L[ℝ] H)`, finite-dimensional Euclidean spaces `EuclideanSpace ℝ (Fin n)` with
  Euclidean inner product and norm, and sequence space `lp (fun _ : ℕ ↦ ℝ) 2`
  ($\ell^2(\mathbb{N}, \mathbb{R})$) for infinite-dimensional witnesses and counterexamples.
- **Statement discrepancies**: Three minor statement discrepancies in `arXiv:2302.07004v1` (in
  Equations (2.3)–(2.4), the KKT multiplier nonnegativity domain in Section 3 Theorem 8 and Section 4
  Theorem 12 when an unconstrained minimizer is strictly feasible, and the scalar stationarity
  formula in Section 4 Theorem 12, scalar `(KKT)` condition (i)) are documented with compiling Lean
  counterexamples and amended statements in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section | Lean Module | Mathematical Contents |
|:--- |:--- |:--- |
| Section 1 (Introduction & Problem Setup) | [`Defs.lean`](Papers/arxiv_2302_07004/Defs.lean) | Self-adjoint quadratic forms (`IsNonnegQuadForm`, `IsPosQuadForm`, `IsPosDefQuadForm`), quadratic functionals (`quadFunctional`, `quadFunctionalRaw`), Fréchet gradients and convexity equivalence (`convexOn_univ_quadFunctional_iff`), positive orthant and generalized image set `(GIS)` (`generalizedImageSet`), and problem structures `QCQPProblem`, `ScalarQCQPProblem`, and `WeightedScalarQCQPProblem` with Fritz-John and KKT predicates. |
| Section 2.1 (Fermat Rule & Proper Hyperplane Separation) | [`HilbertSeparation.lean`](Papers/arxiv_2302_07004/HilbertSeparation.lean), [`GeneralQCQP.lean`](Papers/arxiv_2302_07004/GeneralQCQP.lean) | Extended-real subdifferentials and Fermat's optimality condition (`fermat_optimality`), relative interior closed-ball characterization (`mem_intrinsicInterior_iff_closedBall`), Rockafellar's proper hyperplane separation via relative interiors and interiors (`existsProperSeparatingHyperplane_iff_disjoint_intrinsicInterior`, `existsProperSeparatingHyperplane_iff_disjoint_interior`), Dines' two-quadratic convexity theorem (`convex_range_pair_bilinear_diag`), and Jakubovich's S-lemma (`jakubovich_s_lemma_hilbert`, `jakubovich_s_lemma`). |
| Section 2.2 (Hilbert Direct Sums, Codimension & Adjoints) | [`HilbertSeparation.lean`](Papers/arxiv_2302_07004/HilbertSeparation.lean) | Finite codimension of closed subspaces (`HasCodim`, `hasCodim_iff_eq_iInter_orthogonal`), adjoint range/kernel orthogonal complements (`closure_range_eq_orthogonal_ker_adjoint`, `ker_eq_orthogonal_range_adjoint`), and direct-sum decompositions (`isCompl_closure_range_ker_adjoint`, `isCompl_ker_closure_range_adjoint`, `isCompl_ker_range_adjoint_of_finiteDimensional`). |
| Section 3 (General `(QCQP)` Global Minima Characterization) | [`GeneralQCQP.lean`](Papers/arxiv_2302_07004/GeneralQCQP.lean) | Generalized S-lemma in Hilbert spaces under `(GIS)` convexity (`generalized_s_lemma_of_convex_gis`, `generalized_s_lemma_hilbert`), Fritz-John necessity (`QCQPProblem.isFritzJohnPoint_of_isGlobalMin`), KKT necessity and sufficiency under Slater's condition (`QCQPProblem.isGlobalMin_iff_isKKTPoint`, `QCQPProblem.exists_isGlobalMin_and_isKKTPoint`), nonzero multipliers for nonconvex objectives (`QCQPProblem.ne_zero_of_isKKTMultiplier_of_not_isNonnegQuadForm`), convex `(QCQP)` (`QCQPProblem.convex_qcqp_isGlobalMin_iff_isKKTPoint`), single-constraint `(QCQP)` (`QCQPProblem.one_constraint_isGlobalMin_iff_isKKTPoint`), and Slater-free KKT necessity and global optimality equivalence for convex QP with linear constraints (`QCQPProblem.convex_qp_isKKTPoint_of_isLocalMinOn`, `QCQPProblem.convex_qp_isGlobalMin_iff_isKKTPoint`). |
| Section 4 (Convexity of `Ω₀` & `(S-QCQP)` Global Optimality) | [`ScalarConvexity.lean`](Papers/arxiv_2302_07004/ScalarConvexity.lean), [`ScalarQCQP.lean`](Papers/arxiv_2302_07004/ScalarQCQP.lean) | Equivalence of span `finrank` and maximal linearly independent subset cardinality (`ScalarQCQPProblem.rankCondition_iff_maximal_linIndep`), evaluation operator $\mathcal{B}$ and sphere–kernel intersection (`exists_mem_orthogonal_and_norm_sq_eq`), convexity of `Ω₀` (`ScalarQCQPProblem.convex_omega0`, `WeightedScalarQCQPProblem.convex_omega0`), full-rank sharpness counterexample (`exists_not_convex_omega0_of_rank_eq_finrank`), positive-definite operator norm properties (`normOp_add_le`), explicit scalar and weighted-scalar KKT characterizations (`ScalarQCQPProblem.isGlobalMin_iff_isScalarKKTPoint`, `WeightedScalarQCQPProblem.isGlobalMin_iff_isWeightedKKTPoint`), and nonconvex global-minima witnesses on $\ell^2(\mathbb{N}, \mathbb{R})$ (`exists_infiniteDim_nonconvex_sqcqp_globalMin_and_kkt`) and $\mathbb{R}^3$ (`exists_finiteDim_nonconvex_sqcqp_globalMin_and_kkt`, `exists_weighted_nonconvex_sqcqp_globalMin_and_kkt`). |
| Paper Umbrella | [`Papers/arxiv_2302_07004/`](Papers/arxiv_2302_07004/) | Re-exports all five modules of the formalization. |

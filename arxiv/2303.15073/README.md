# Polyhedral Properties of RLT Relaxations of Nonconvex Quadratic Programs and Their Implications on Exact Relaxations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2303.15073v1`, proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies identified during the formalization of Yuzhou Qiu and E. Alper Yıldırım, *"Polyhedral Properties of RLT Relaxations of Nonconvex Quadratic Programs and Their Implications on Exact Relaxations"* (`arXiv:2303.15073v1`).

### 1. Recession Cone vs. Active Cone in Lemma 2.1(v)

- **Source location**: `General-QP-RLT-Polyhedral.tex`, Section 2, Lemma 2.1, item (v) (lines 208–217) in `arXiv:2303.15073v1`.
- **Note**: For a nonempty polyhedron $F = \{x \in \mathbb{R}^n : G^\top x \le g,\, H^\top x = h\}$ and a fixed point $\hat x \in F$, Lemma 2.1 states that $\hat x$ is a vertex of $F$ if and only if `(v)` $0 \in \mathbb{R}^n$ is a vertex of the recession cone $F_\infty = \{d \in \mathbb{R}^n : G^\top d \le 0,\, H^\top d = 0\}$. Because $F_\infty$ does not depend on $\hat x$, condition `(v)` holds if and only if $F$ has at least one vertex (`Papers.arxiv_2303_15073.zero_mem_extremePoints_qpRecession_iff_nonempty_extremePoints`), regardless of whether $\hat x$ itself is a vertex.
- **Counterexample**: Formalized and verified in `Papers/arxiv_2303_15073/FacesAndVertices.lean` as `Papers.arxiv_2303_15073.exists_counterexample_vertex_chars_v_fin2` on the unit box $F = [0, 1]^2 \subseteq \mathbb{R}^2$ with $\hat x = (\frac{1}{2}, \frac{1}{2}) \in F$, where $F_\infty = \{0\}$ has $0$ as a vertex while $\hat x$ is not a vertex of $F$.
- **Formalized statement**: Replacing the recession cone $F_\infty$ in `(v)` by the active-inequality cone $\{d \in \mathbb{R}^n : (G^0)^\top d \le 0,\, H^\top d = 0\}$ at $\hat x$ (`activeCone`) restores the exact equivalence with $\hat x$ being a vertex of $F$, proved in `Papers/arxiv_2303_15073/FacesAndVertices.lean` as `Papers.arxiv_2303_15073.mem_extremePoints_qpFeasible_iff_zero_mem_extremePoints_activeCone` (with the forward implication `(i) → (v)` for $F_\infty$ recorded in `Papers.arxiv_2303_15073.zero_mem_extremePoints_qpRecession_of_mem_extremePoints`).

### 2. Entrywise Nonnegativity of $\hat S$ in Proposition 4.2

- **Source location**: `General-QP-RLT-Polyhedral.tex`, Section 4, Proposition 4.2, Eq. (49) (lines 893–896) in `arXiv:2303.15073v1`.
- **Note**: Eq. (49) of Proposition 4.2 and the surrounding text state $\hat S \in \mathcal{S}^m$ (the space of $m \times m$ real symmetric matrices) rather than $\hat S \in \mathcal{N}^m$ (the cone of entrywise nonnegative $m \times m$ real symmetric matrices, as required in `(RLT-D)` and Lemma 4.1). Specifically, while the strict positivity hypothesis in the uniqueness clause constrains $\hat S^{00}, \hat S^{01}, \hat S^{02}, \hat S^{11}, \hat S^{22}$, the block $\hat S^{03} \in \mathbb{R}^{m_0 \times m_3}$ is left unconstrained in sign when only $\hat S \in \mathcal{S}^m$ is assumed. At the midpoint cross lift $\hat z = (\frac{1}{2}(v^1 + v^2), \frac{1}{2}(v^1 (v^2)^\top + v^2 (v^1)^\top))$, the $(0, 3)$ and $(3, 0)$ blocks of $G^\top \hat X G - G^\top \hat x g^\top - g \hat x^\top G + g g^\top$ vanish identically (line 903), whereas at other RLT-feasible points those blocks take strictly positive values; consequently, choosing a negative entry in $\hat S^{03}$ preserves the stationarity equations (44) and (45) of Lemma 4.1 without preserving dual feasibility, so sufficiency of the optimality condition requires $\hat S \in \mathcal{N}^m$.
- **Counterexample**: Formalized and verified in `Papers/arxiv_2303_15073/MidpointOptimality.lean` as `Papers.arxiv_2303_15073.exists_counterexample_type2vertices_not_nonneg_fin2` on the unit box $F = [0, 1]^2 \subseteq \mathbb{R}^2$ with distinct vertices $v^1 = (1, 0)$ and $v^2 = (0, 1)$, where all standing assumptions of Proposition 4.2 and strict positivity of $\hat u^0, \hat S^{00}, \hat S^{01}, \hat S^{02}, \hat S^{11}, \hat S^{22}$ hold, $\hat S^{03}$ has a negative entry, and the midpoint cross lift is not a minimizer of `(RLT)`.
- **Amended statements**: Requiring entrywise nonnegativity ($\hat S \in \mathcal{N}^m$, encoded via `IsRLTDualFeasible`) restores both the necessary and sufficient optimality characterization and the uniqueness theorem, proved in `Papers/arxiv_2303_15073/MidpointOptimality.lean` as:
  - `Papers.arxiv_2303_15073.isMinOn_symmCross_rltFeasible_iff` and `Papers.arxiv_2303_15073.isMinOn_symmCross_block_iff` (necessary and sufficient optimality conditions),
  - `Papers.arxiv_2303_15073.eq_symmCross_of_isMinOn_of_pos` and `Papers.arxiv_2303_15073.eq_symmCross_block_of_isMinOn_of_pos` (uniqueness under strict positivity of $\hat u^0, \hat S^{00}, \hat S^{01}, \hat S^{02}, \hat S^{11}, \hat S^{22}$).
- **Minor notation typos in Proposition 4.2**: On line 892, $(G^1)^\top v^2 < g^2$ and $(G^2)^\top v^1 < g^1$ are written for $(G^1)^\top v^2 < g^1$ and $(G^2)^\top v^1 < g^2$ (matching $g^1 \in \mathbb{R}^{m_1}$, $g^2 \in \mathbb{R}^{m_2}$, and lines 470–471), and on line 924 $(G^1)^\top (v^1 + v^2)$ appears in the formula for $r^2$ in place of $(G^2)^\top (v^1 + v^2)$.

## Source & Attribution

- **Title**: *Polyhedral Properties of RLT Relaxations of Nonconvex Quadratic Programs and Their Implications on Exact Relaxations*
- **Author(s)**: Yuzhou Qiu, E. Alper Yıldırım
- **Copyright**: Copyright © 2023–2024 Yuzhou Qiu, E. Alper Yıldırım (2023 arXiv preprint; subsequently published 2024 in *Mathematical Programming*, retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15073v1 (`arXiv:2303.15073v1`, submitted 27 March 2023); published version in *Mathematical Programming* (2024), DOI: https://doi.org/10.1007/s10107-024-02070-7
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, lemmas, propositions, corollaries, and illustrative examples across Sections 1–6 of `arXiv:2303.15073v1`:

- **Foundations & Polyhedral Preliminaries (Sections 1–2)**: Nonconvex quadratic programs `(QP)` with objective $q(x) = \frac{1}{2} x^\top Q x + c^\top x$ over general polyhedra $F = \{x \in \mathbb{R}^n : G^\top x \le g,\, H^\top x = h\}$, extended-real optimal values $\ell^*, \ell_R^* \in \mathrm{EReal}$, constraint block rank $\rho = \mathrm{rank}([G \; H])$, faces and minimal faces ($\dim(F_0) = n - \rho$), five-way vertex characterizations (Lemma 2.1), vertex-absence equivalences (Lemma 2.2), Farkas boundedness criteria (Lemma 2.3), and minimal-face Minkowski decompositions (Lemma 2.4).
- **Polyhedral Properties of RLT Relaxations (Section 3)**: Lifted RLT feasible polyhedron $\mathcal{F} \subseteq \mathbb{R}^n \times \mathbb{S}^n$, recession-cone lifting (Lemma 3.1), boundedness equivalence between $F$ and $\mathcal{F}$ (Lemma 3.2), preservation of vertex absence (Lemma 3.3), solvability and uniqueness of $A^\top W A = Z$ (Lemma 3.4), rank-one lifted vertices $(v, v v^\top)$ (Proposition 3.1), vertex existence equivalence (Corollary 3.1), midpoint cross-product vertices $(\frac{1}{2}(v^1 + v^2), \frac{1}{2}(v^1 (v^2)^\top + v^2 (v^1)^\top))$ (Proposition 3.2), extra RLT vertices on the unit square (Example 3.1), complete vertex characterization and closed-form RLT bound on simplex slices and standard quadratic programs (Proposition 3.3, Corollaries 3.2–3.3), and the Minkowski–Weyl simplex-slice reformulation `(QPA)` / `(RLTA)` with $\ell_R^* \le \ell_{RA}^* \le \ell^*$ (Proposition 3.4, Example 3.2, Corollary 3.4).
- **Duality and Optimality Conditions (Section 4)**: RLT linear programming dual `(RLT-D)`, weak and strong duality via affine Farkas duality, complementary slackness optimality conditions (Lemma 4.1), and necessary and sufficient optimality and uniqueness conditions at rank-one vertices (Proposition 4.1) and midpoint cross vertices (Proposition 4.2, including the entrywise nonnegativity repair documented in `## Formalization Notes`).
- **Exact RLT Relaxations (Section 5)**: Parametric RLT fiber $\mathcal{F}(\hat x)$, convex underestimator $\ell_R(\hat x)$, uniform unboundedness when $\ell_R(\hat x_0) = -\infty$ (Lemma 5.1), piecewise-linear convexity via finite polyhedral envelopes (Lemma 5.2), Frank–Wolfe quadratic attainment on nonempty polyhedra, and the minimal-face exactness criterion $\ell_R^* = \ell^*$ (Proposition 5.1).
- **Algorithmic Constructions (Section 6)**: Constructions and characterizations of QP instances with unbounded RLT relaxations (Section 6.1), exact RLT relaxations (Section 6.2), and finite inexact RLT relaxations from two distinct vertices or minimal faces (Section 6.3, Lemma 6.1, Example 6.1), together with consequences of a unique minimal face or unique vertex (Section 6.4, Lemma 6.2, Corollary 6.1).

All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms.

## Module Map

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_15073/` | Umbrella | Re-exports all 12 formalization modules in `Papers.arxiv_2303_15073` |
| `Papers/arxiv_2303_15073/Defs.lean` | Sections 1–2 | `symmOuter`, `symmCross`, `qpObj`, `rltObj`, `qpFeasible`, `qpRecession`, `qpOptVal`, `rltOptVal`, `IsRLTExact` |
| `Papers/arxiv_2303_15073/RLTFeasible.lean` | Sections 3.1–3.2, 4 | `rltQuadLin`, `rltQuadMat`, `rltFeasible`, `rltRecession`, `symmOuter_mem_rltFeasible`, `symmCross_mem_rltFeasible`, `rltOptVal_le_qpOptVal` |
| `Papers/arxiv_2303_15073/FacesAndVertices.lean` | Section 2 (Lemma 2.1) | `qpConstraintRank`, `IsFace`, `IsMinimalFace`, `finrank_direction_affineSpan_of_isMinimalFace`, `mem_extremePoints_qpFeasible_iff_*` |
| `Papers/arxiv_2303_15073/PolyhedralDecomp.lean` | Sections 2, 3.2 (Lemmas 2.2–2.4, 3.1–3.2) | `qpFeasible_no_vertices_tfae`, `isBounded_qpFeasible_iff_*`, `exists_minimalFace_reps_qpFeasible_decomp`, `recessionLift_mem_rltRecession`, `nonempty_and_isBounded_qpFeasible_iff_rltFeasible` |
| `Papers/arxiv_2303_15073/MatrixAndVertices.lean` | Section 3.3 (Lemmas 3.3–3.4, Props 3.1–3.2, Cor 3.1, Ex 3.1) | `exists_symmFrobenius_transpose_mul_mul_eq_iff`, `symmOuter_mem_extremePoints_rltFeasible_iff`, `nonempty_extremePoints_qpFeasible_iff_rltFeasible`, `symmCross_mem_extremePoints_rltFeasible`, `example1_mem_extremePoints_rltFeasible` |
| `Papers/arxiv_2303_15073/SimplexSlice.lean` | Section 3.3.1 (Prop 3.3, Cors 3.2–3.3) | `mem_extremePoints_rltSimplexSliceFeasible_iff`, `rltOptVal_simplexSlice_eq`, `mem_extremePoints_rltStandardQPFeasible_iff`, `rltOptVal_standardQP_eq` |
| `Papers/arxiv_2303_15073/Reformulation.lean` | Section 3.3.2 (Prop 3.4, Ex 3.2, Cor 3.4) | `reformulatedQ`, `reformulatedC`, `reformulatedA`, `reformulatedLift`, `exists_reformulation_rltOptVal_bounds`, `example2_strict_gap`, `rltOptVal_le_of_minimalFace_reps` |
| `Papers/arxiv_2303_15073/DualityFarkas.lean` | Section 4 (Farkas step) | `farkas_dual_of_rlt_lower_bound` |
| `Papers/arxiv_2303_15073/Duality.lean` | Section 4 (Lemma 4.1, Prop 4.1) | `IsRLTDualFeasible`, `rltDualObj`, `rltDualOptVal`, `rltOptVal_eq_rltDualOptVal`, `isMinOn_rltFeasible_iff_exists_dual`, `isMinOn_symmOuter_rltFeasible_iff`, `eq_symmOuter_of_isMinOn_of_pos` |
| `Papers/arxiv_2303_15073/MidpointOptimality.lean` | Section 4 (Prop 4.2) | `isMinOn_symmCross_rltFeasible_iff`, `eq_symmCross_of_isMinOn_of_pos`, `isMinOn_symmCross_block_iff`, `eq_symmCross_block_of_isMinOn_of_pos`, `exists_counterexample_type2vertices_not_nonneg_fin2` |
| `Papers/arxiv_2303_15073/Exactness.lean` | Section 5 (Lemmas 5.1–5.2, Prop 5.1) | `rltFiber`, `rltUnderestimator`, `rltUnderestimator_eq_bot_of_exists_eq_bot`, `convexOn_rltUnderestimator`, `exists_isMinOn_qpObj_of_bddBelow`, `rltOptVal_eq_qpOptVal_iff_exists_minimalFace_isMinOn` |
| `Papers/arxiv_2303_15073/Constructions.lean` | Section 6 (Lemmas 6.1–6.2, Cor 6.1, Ex 6.1) | `rltOptVal_eq_bot_iff_exists_rltRecession_neg`, `exists_exact_rlt_obj_of_mem_minimalFace`, `inexact_rlt_of_two_minimalFaces`, `example_min_face_rlt_inexact`, `rltOptVal_eq_qpOptVal_or_eq_bot_of_unique_minimalFace`, `extremePoints_rltFeasible_eq_singleton_of_unique_extremePoint` |

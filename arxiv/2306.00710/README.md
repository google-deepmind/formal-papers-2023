# Set-Valued Analysis of Generalized Barycentric Coordinates and Their Geometric Properties

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Fabio V. Difonzo**, *Set-Valued Analysis of Generalized Barycentric
Coordinates and Their Geometric Properties* (`arXiv:2306.00710v2`).

## Formalization Notes

This document records statement discrepancies, implicit geometric hypotheses, and proof-level notes
encountered when formalizing Fabio V. Difonzo, *Set-Valued Analysis of Generalized Barycentric
Coordinates and Their Geometric Properties* (`arXiv:2306.00710v2`,
`setValuedAnalysisBC_3.tex`). Every statement-level discrepancy is
accompanied by a machine-checked counterexample in Lean 4 on genuine polytope carriers satisfying
the paper's standing assumptions ($d < n$, $\dim \ker \begin{bmatrix} V \\ \mathbf{1}^\top
\end{bmatrix} = n - d - 1$, $P := \mathrm{conv}\,V$) together with a sharp amended theorem.

---

### 1. Statement-Level Discrepancies and Adjusted formulations

### 1.1 Dependence of the reduced coordinate set $\Gamma(p)$ on the chosen feasible $\tau(p)$

- **Source location**: `setValuedAnalysisBC_3.tex`, Section 2, lines 156–160
  (`arXiv:2306.00710v2`).
- **Source statement**: After defining $\Gamma(p):= \{c \in \mathbb{R}^{n - d - 1}: \tau(p) + N c
  \ge 0\}$ (eq. (2.3)) and $\Lambda(p) := \tau(p) + N \Gamma(p)$ (eq. (2.4)),
  the text states that both $\Lambda(p)$ and $\Gamma(p)$ do not depend on the particular feasible
  vector $\tau(p)$ chosen, writing $\tau'(p) + N c' + N \Gamma(p) = \tau'(p) + N \Gamma(p)$ when
  $\tau(p) = \tau'(p) + N c'$.
- **Note**: While the full coordinate set $\Lambda(p) = \tau(p) + N
  \Gamma_\tau(p)$ is independent of the choice of feasible $\tau(p)$, the reduced set
  $\Gamma_\tau(p)$ translates by the unique shift $c'$ satisfying $\tau(p) = \tau'(p) + N c'$:
  $$\Gamma_{\tau'}(p) = c' + \Gamma_\tau(p).$$
  Because $\Gamma_\tau(p)$ is nonempty and bounded whenever $\dim \ker \begin{bmatrix} V \\
  \mathbf{1}^\top \end{bmatrix} = n - d - 1$ and $\langle N \rangle = \ker \begin{bmatrix} V \\
  \mathbf{1}^\top \end{bmatrix}$, $\Gamma_\tau(p) = \Gamma_{\tau'}(p)$ holds if and only if $c' =
  0$, i.e., $\tau(p) = \tau'(p)$.
- **Lean counterexample**: On the canonical unit square $[0, 1]^2 \subseteq \mathbb{R}^2$ ($d = 2,
  n = 4$, `Papers.arxiv_2306_00710.unitSquareMatrix`, $\dim \ker \begin{bmatrix} V \\ \mathbf{1}^\top \end{bmatrix}
  = 1$, `Papers.arxiv_2306_00710.unitSquareNullMatrix`), `Papers.arxiv_2306_00710.reducedGbcSet_unitSquare_ne`
  (`Papers/arxiv_2306_00710/Setting.lean`) exhibits two smooth feasible coordinate maps
  `Papers.arxiv_2306_00710.unitSquareBilinearCoords` and `Papers.arxiv_2306_00710.unitSquareShiftedCoords` at the interior center
  $p = (1/2, 1/2) \in \mathrm{int}(P)$ with
  $$\Gamma_\tau(p) = [-1/4, 1/4] \ne [-5/16, 3/16] = \Gamma_{\tau'}(p),$$
  while `Papers.arxiv_2306_00710.affineGbcSet_unitSquare_eq_gbcSet` confirms $\tau(p) + N \Gamma_\tau(p) =
  \tau'(p) + N \Gamma_{\tau'}(p) = \Lambda(p)$.
- **Sharp amended theorems**: `Papers.arxiv_2306_00710.affineGbcSet_congr_tau`,
  `Papers.arxiv_2306_00710.existsUnique_nullspace_shift`, `Papers.arxiv_2306_00710.reducedGbcSet_eq_image_add_of_shift`, and
  `Papers.arxiv_2306_00710.reducedGbcSet_eq_iff_eq` (`Papers/arxiv_2306_00710/Setting.lean`).

---

### 1.2 Boundary dimension of $\Lambda(p)$ on non-simplicial facets in dimension $d \ge 3$

- **Source location**: `setValuedAnalysisBC_3.tex`, Section 3, Remark 3.2
  (line 196, `arXiv:2306.00710v2`).
- **Source statement**: "If $p \in \partial P$ and since facet reducing property is shared by all
  feasible barycentric coordinates, then $\dim \Lambda(p) = 0$."
- **Note**: By the facet-reducing property, any feasible weight vector for a
  boundary point $p$ supported by a proper face $F \subsetneq P$ vanishes on vertices outside $F$,
  identifying $\Lambda(p)$ with the feasible barycentric coordinates of $p$ relative to the
  vertices in $F$. In dimension $d = 2$, every proper face of a convex polygon is a vertex or an
  edge ($1$-simplex), so $\dim \Lambda(p) = 0$ holds across all of $\partial P$ (assuming the
  columns of $V$ are distinct extreme points). For $d \ge 3$, however, a $(d - 1)$-dimensional
  facet $F$ can have more than $d$ vertices (i.e., be non-simplicial), giving $\dim \Lambda(p) \ge
  1$ at interior points of $F$.
- **Lean counterexample**: On the 3D square pyramid $P \subseteq \mathbb{R}^3$ ($d = 3, n = 5$,
  `Papers.arxiv_2306_00710.pyramidMatrix`, with distinct extreme-point columns and $\dim \ker \begin{bmatrix} V \\
  \mathbf{1}^\top \end{bmatrix} = 1$), `Papers.arxiv_2306_00710.pyramidBaseCenter_mem_frontier_vertexPolytope` and
  `Papers.arxiv_2306_00710.finrank_vectorSpan_gbcSet_pyramidBaseCenter`
  (`Papers/arxiv_2306_00710/PolytopeStructure.lean`) prove that $p = (1/2, 1/2, 0) \in \partial P$
  satisfies $\dim \Lambda(p) = 1 \ne 0$.
- **Sharp amended theorems**: `Papers.arxiv_2306_00710.facet_reducing_of_supporting_functional`
  (the facet-reducing property referenced in Remark 3.2),
  `Papers.arxiv_2306_00710.gbcSet_subsingleton_of_supporting_functional` (general
  affinely independent supporting-face criterion in arbitrary dimension $d$) and
  `Papers.arxiv_2306_00710.finrank_vectorSpan_gbcSet_eq_zero_of_frontier_fin_two` ($\dim \Lambda(p) = 0$ at every
  boundary point $p \in \partial P$ of any planar convex polygon with distinct extreme-point
  columns) in `Papers/arxiv_2306_00710/PolytopeStructure.lean`.

---

### 1.3 Invertibility and strict-support hypotheses for stacked simplicial systems

- **Source location**: `setValuedAnalysisBC_3.tex`, Section 3, lines 224–228 and
  eq. (3.1) (lines 213–223, `arXiv:2306.00710v2`).
- **Source statement**: Line 224 states that $\dim \ker \begin{bmatrix} V \\ \mathbf{1}^\top
  \end{bmatrix} = n - d - 1$ alone implies invertibility of $\begin{bmatrix} V \\ \mathbf{1}^\top
  \\ I_i \end{bmatrix}$ for every $i = 1, \dots, n$, and lines 226–227 state $\sigma^i_j(p) \ne 0$
  for all $j \notin \mathcal{I}_i$.
- **Note**:
  1. Deleting the $n - d - 1$ columns indexed by $Z = \mathcal{I}_i$ leaves $d + 1$ columns
     $\{v_j : j \notin Z\}$. The square system is uniquely solvable if and only if those $d + 1$
     remaining vertices are affinely independent in $\mathbb{R}^d$; full rank of $\begin{bmatrix} V
     \\ \mathbf{1}^\top \end{bmatrix}$ requires only that *some* $(d + 1)$-tuple is affinely
     independent, not *every* circularly contiguous complement.
  2. Even when $\{v_j : j \notin Z\}$ is affinely independent, $\sigma^Z_j(p)$ vanishes on facet
     hyperplanes of the simplex $\mathrm{conv}\{v_j : j \notin Z\}$; strict positivity on $Z^c$
     characterizes membership of $p$ in the relative interior of that simplex.
- **Lean counterexample**: On `Papers.arxiv_2306_00710.pyramidMatrix` ($d = 3, n = 5$, $\dim \ker = 1$), for $i = 4$
  (`cyclicZeroSet 5 3 4 = {4}`), deleting the apex leaves the $4$ coplanar base vertices, and
  `Papers.arxiv_2306_00710.exists_not_existsUnique_isSimplicialSol_pyramidMatrix`
  (`Papers/arxiv_2306_00710/PolytopeStructure.lean`) proves non-uniqueness of solutions to
  `Papers.arxiv_2306_00710.IsSimplicialSol` at `Papers.arxiv_2306_00710.pyramidBaseCenter`.
- **Sharp amended theorems**: `Papers.arxiv_2306_00710.tfae_simplicialSquareMatrix` (four-way equivalence between
  affine independence of $\{v_j : j \notin Z\}$, unique solvability for every $p$, bijectivity, and
  trivial kernel) and `Papers.arxiv_2306_00710.pos_simplicialCoords_iff_mem_intrinsicInterior`
  (`Papers/arxiv_2306_00710/PolytopeStructure.lean`).

---

### 1.4 Circular zero-set indexing and vertex count of $\Lambda(p)$ (Theorem 3.4 & Abstract)

- **Source location**: `setValuedAnalysisBC_3.tex`, Abstract (line 109) and Section 3,
  Theorem 3.4 (lines 230–252, `arXiv:2306.00710v2`).
- **Source statement**: The abstract states that $\Lambda(p)$ has at most $n - d - 1$ vertices;
  Theorem 3.4 states that for every $p \in P$, there exists $I(p) \subseteq \{1, \dots, n\}$ with
  $|I(p)| = n - d$ such that the circularly contiguous simplicial vectors $\sigma^i(p) \ge 0$
  ($i \in I(p)$) are vertices of $\Lambda(p)$ and $\Lambda(p) = \mathrm{conv}\{\sigma^i(p): i \in
  I(p)\}$.
- **Note**:
  1. Circularly contiguous zero-index sets $\mathcal{I}_i$ of size $n - d - 1$ omit $d + 1$
     cyclically adjacent vertices ("ear" simplices). For $n - d - 1 \ge 2$ (such as a convex
     pentagon in $\mathbb{R}^2$, $d = 2, n = 5$), the ear triangles need not cover $\mathrm{int}(P)$:
     interior points near the center lie only in diagonal triangles whose zero-index sets are
     non-contiguous.
  2. A polytope $\Lambda(p)$ of affine dimension $k \le n - d - 1$ can have strictly more than
     $k + 1 = n - d$ extreme points: Carathéodory's theorem guarantees that each individual
     $w \in \Lambda(p)$ is a convex combination of at most $n - d$ extreme points (varying with
     $w$), whereas Krein–Milman expresses the entire set $\Lambda(p)$ as the convex hull of *all*
     feasible affinely independent simplicial coordinate vectors. When $n = d + 2$ ($n - d - 1 =
     1$), singleton subsets are automatically circularly contiguous and $\dim \Lambda(p) \le 1$, so
     $\Lambda(p)$ has $1$ or $2$ vertices and Theorem 3.4's circular representation holds in general
     position.
- **Lean counterexample**: On the rational general-position convex pentagon `Papers.arxiv_2306_00710.pentagonMatrix`
  ($d = 2, n = 5$, all $\binom{5}{3} = 10$ vertex triples affinely independent, $\dim \ker = 2$) at
  $p = (0, 0) \in \mathrm{int}(P)$ (`Papers.arxiv_2306_00710.zero_mem_interior_vertexPolytope_pentagonMatrix`):
  - `Papers.arxiv_2306_00710.forall_not_nonneg_cyclicSimplicialCoords_pentagon_zero` proves that *none* of the $5$
    circularly contiguous vectors $\sigma^i(0)$ is nonnegative;
  - `Papers.arxiv_2306_00710.ncard_extremePoints_gbcSet_pentagon_zero` proves that $\Lambda(0)$ has $5$ extreme
    points ($5 > 3 = n - d$ and $5 > 2 = n - d - 1$);
  - `Papers.arxiv_2306_00710.not_exists_card_le_three_convexHull_eq_gbcSet_pentagon_zero` proves that no subset of
    cardinality $\le 3$ has convex hull equal to $\Lambda(0)$;
  - `Papers.arxiv_2306_00710.disproof_thm_LambdaConvVertices` packages the full standing-hypotheses
    disproof in `Papers/arxiv_2306_00710/PolytopeStructure.lean`.
- **Sharp amended theorems**: `Papers.arxiv_2306_00710.mem_extremePoints_gbcSet_iff_exists_simplicialCoords`,
  `Papers.arxiv_2306_00710.gbcSet_eq_convexHull_feasible_simplicialCoords`,
  `Papers.arxiv_2306_00710.exists_simplicial_finset_card_le_sub_mem_convexHull`, and
  `Papers.arxiv_2306_00710.exists_cyclic_finset_gbcSet_eq_convexHull_of_codim_one`
  (`Papers/arxiv_2306_00710/PolytopeStructure.lean`).

---

### 1.5 Vertex-ordering assumption in Example 3.5 and prism vertex set in Example 3.7

- **Compiled source locations**:
  - Example 3.5 (lines 254–271, `arXiv:2306.00710v2`).
  - Example 3.7 (lines 303–308, `arXiv:2306.00710v2`).
- **Note**:
  1. **Example 3.5 (quadrilateral)**: Assuming only that $v_1, v_2, v_3, v_4 \in \mathbb{R}^2$ are
     in general position and $p \in \mathrm{conv}\{v_1, v_2, v_3\} \cap \mathrm{conv}\{v_1, v_2,
     v_4\}$, if $[v_1, v_2]$ is an *interior diagonal* of $Q$ rather than a boundary edge, then for
     $p$ on the open diagonal $(v_1, v_2) \subseteq \mathrm{int}(Q)$ one has $\tau^3(p) =
     \tau^4(p)$ while $\dim \Lambda(p) = 1$, so $\mathrm{conv}\{\tau^3(p), \tau^4(p)\} \subsetneq
     \Lambda(p)$. When $[v_1, v_2] \subseteq \partial Q$ (standard cyclic boundary numbering) or
     $p \notin \mathrm{conv}\{v_1, v_2\}$, $\Lambda(p) = \mathrm{conv}\{\tau^3(p), \tau^4(p)\}$
     holds unconditionally.
  2. **Example 3.7 (8-vertex 3D prism)**: For a prism $P = \mathrm{conv}\{v_1, \dots, v_8\}
     \subseteq \mathbb{R}^3$ with $\dim \ker \begin{bmatrix} V \\ \mathbf{1}^\top \end{bmatrix} =
     4$, the $5$-element family $I = \{1235, 1236, 1237, 1238, 1245\}$ indeed yields $4$ linearly
     independent differences spanning $\ker \begin{bmatrix} V \\ \mathbf{1}^\top \end{bmatrix}$ at
     interior points of the five tetrahedra. However, because indices $3$ and $5$ appear in
     multiple tuples of $I$, coordinate nonnegativity of $\lambda(p) = \sum_{s \in I} \alpha_s
     \sigma_s(p)$ does not force $\alpha_{1235} \ge 0$: the feasible tetrahedral coordinate
     $\sigma_{1246}(p) = -\sigma_{1235}(p) + \sigma_{1236}(p) + \sigma_{1245}(p)$ is an additional
     extreme point of $\Lambda(p)$ outside $\mathrm{conv}\{\sigma_{ijkl}(p) : ijkl \in I\}$.
- **Lean counterexamples and amended theorems** (`Papers/arxiv_2306_00710/PlanarExamples.lean` and `Papers/arxiv_2306_00710/SpatialExamples.lean`):
  - **Example 3.5**: `Papers.arxiv_2306_00710.gbcSet_diagQuadMatrix_center_ne_convexHull` (interior-diagonal
    counterexample on `Papers.arxiv_2306_00710.diagQuadMatrix`), paired with
    `Papers.arxiv_2306_00710.gbcSet_quad_eq_convexHull_of_ne`,
    `Papers.arxiv_2306_00710.gbcSet_quad_eq_convexHull_of_edge_subset_frontier`,
    `Papers.arxiv_2306_00710.gbcSet_unitSquareMatrix_eq_convexHull`, `Papers.arxiv_2306_00710.mem_reducedGbcSet_fin_one_iff`, and
    `Papers.arxiv_2306_00710.lowerNullBound_eq_zero_or_upperNullBound_eq_zero_simplicialCoords`.
  - **Example 3.7**: `Papers.arxiv_2306_00710.span_prismPaperZeroSet_diff_eq_ker` (confirming the kernel-span claim
    for $I$ on `Papers.arxiv_2306_00710.prismMatrix` at `Papers.arxiv_2306_00710.prismTestPoint`),
    `Papers.arxiv_2306_00710.gbcSet_prismMatrix_prismTestPoint_ne_convexHull_paper` (proving $\Lambda(p) \ne
    \mathrm{conv}\{\sigma_{ijkl}(p): ijkl \in I\}$ via $\sigma_{1246}(p)$), and
    `Papers.arxiv_2306_00710.gbcSet_prismMatrix_prismTestPoint_eq_convexHull_eight` (proving $\Lambda(p)$ is the
    convex hull of the $8$ feasible tetrahedral extreme points
    $\{1235, 1236, 1237, 1238, 1245, 1246, 1247, 1248\}$).

---

### 1.6 Ambient vs. domain-relative Kuratowski–Painlevé semidifferentiability on $\partial P$

- **Source location**: `setValuedAnalysisBC_3.tex`, Section 4, Definition 4.4 and
  Theorem 4.5 (lines 357–398, `arXiv:2306.00710v2`).
- **Source statement**: Definition 4.4 defines semidifferentiability of $F: X \rightrightarrows
  \mathbb{R}^n$ at $(\bar{x}, \bar{y}) \in \mathrm{Graph}(F)$ on a normed space $X$ by requiring
  existence of the Kuratowski–Painlevé limit of $t_n^{-1}[F(\bar{x} + t_n h_n) - \bar{y}]$ for all
  $h_0 \in X$ and all $t_n \to 0^+$, $h_n \to h_0$. Theorem 4.5 states that $\Lambda: P
  \rightrightarrows [0, 1]^n$ is semidifferentiable at every $(p, \lambda(p))$ where $\lambda$ is
  differentiable (and line 387 of the proof uses $B_\varepsilon(0) \subseteq t_n^{-1} N \Gamma(p +
  t_n h_n)$).
- **Note**: At a boundary point $p \in \partial P$ and a tangent direction
  $h_0$ along $\partial P$, one sequence $h_n \to h_0$ can keep $p + t_n h_n \in P$ (giving a
  nonempty difference-quotient limit) while another sequence $h_n \to h_0$ exits $P$ so
  $\Lambda(p + t_n h_n) = \emptyset$ (giving an empty upper limit), preventing existence of the
  unrestricted ambient Kuratowski–Painlevé limit. Moreover, at interior points $p \in
  \mathrm{int}(P)$, $\Gamma(p)$ need not contain a ball around $0$ when $\tau(p)$ has a zero entry,
  so the proof of Theorem 4.5 is completed directly via Hoffman's Lipschitz bound and linearized
  tangent cones without requiring $0 \in \mathrm{int}(\Gamma(p))$.
- **Lean counterexample**: At $p = (0, 0) \in \partial([0, 1]^2)$ with the smooth bilinear
  coordinate map $\tau(q) = ((1 - q_0)(1 - q_1), q_0(1 - q_1), q_0 q_1, (1 - q_0) q_1)$,
  `Papers.arxiv_2306_00710.not_isKPSemidifferentiableAt_unitSquare_zero`,
  `Papers.arxiv_2306_00710.not_isSemidifferentiableAt_unitSquare_zero`, and
  `Papers.arxiv_2306_00710.disproof_thm_semidiff_ambient_boundary`
  (`Papers/arxiv_2306_00710/AnalyticalProperties.lean`) disprove unrestricted ambient
  semidifferentiability along $h_0 = (1, 0)$.
- **Sharp amended theorems**: `Papers.arxiv_2306_00710.isKPSemidifferentiableWithinAt_gbcSet` (domain-relative
  Kuratowski–Painlevé semidifferentiability within $P$ at every $(p, y) \in \mathrm{Graph}(\Lambda)$,
  including $\partial P$), `Papers.arxiv_2306_00710.isKPSemidifferentiableAt_gbcSet_of_mem_interior` and
  `Papers.arxiv_2306_00710.isSemidifferentiableAt_gbcSet_of_mem_interior` (unrestricted ambient semidifferentiability
  at every $p \in \mathrm{int}(P)$ and $y \in \Lambda(p)$),
  `Papers.arxiv_2306_00710.isSemidifferentiableAt_gbcSet_selection_of_differentiableAt`, and
  `Papers.arxiv_2306_00710.isSemidifferentiableAt_reducedGbcSet_of_mem_interior` /
  `Papers.arxiv_2306_00710.isKPSemidifferentiableAt_reducedGbcSet_of_mem_interior`
  (`Papers/arxiv_2306_00710/AnalyticalProperties.lean`, with interior witness
  `Papers.arxiv_2306_00710.unitSquare_interior_reduced_semidiff_witness`).

---

### 2. Proof-Level and Typographical Formalization Notes

- **Matrix dimensions of $V$ (Section 2, line 126)**: Written as $V:= \begin{bmatrix} v_1 & \cdots
  & v_n \end{bmatrix} \in \mathbb{R}^{n \times d}$ for column vectors $v_i \in \mathbb{R}^d$; the
  stacked system $\begin{bmatrix} V \\ \mathbf{1}^\top \end{bmatrix} \lambda = \begin{bmatrix} p \\
  1 \end{bmatrix}$ (eq. (2.2)) confirms $V \in \mathbb{R}^{d \times n}$, modeled as
  `Matrix (Fin d) (Fin n) ℝ`.
- **Circular index notation (Section 3, line 212)**: Written parenthetically as $n + 1 \equiv n$
  for circular indexing on $\{1, \dots, n\}$; modeled modulo $n$ in `Papers.arxiv_2306_00710.cyclicZeroSet` ($0$-based
  `(i + k) % n`), which satisfies $|\mathcal{I}_i| = n - d - 1$ (`Papers.arxiv_2306_00710.card_cyclicZeroSet`).
- **Pentagon example notation and boundary linear-independence guard (Section 3, Example 3.6, lines
  280–295)**: Line 280 writes $\mathcal{P}_{124} \cap \mathcal{P}_{125}$ for $\mathcal{T}_{124}
  \cap \mathcal{T}_{125}$ and line 294 writes $\tau_{123}, \tau_{234}, \tau_{345}$ for
  $\tau_{123}, \tau_{124}, \tau_{125}$. For $p \in \mathcal{T}_{123} \cap \mathcal{T}_{124} \cap
  \mathcal{T}_{125} \setminus \mathrm{aff}\{v_1, v_2\}$,
  `Papers.arxiv_2306_00710.gbcSet_pentagon_eq_convexHull_three_triangles` confirms linear independence and
  $\Lambda(p) = \mathrm{conv}\{\tau_{123}(p), \tau_{124}(p), \tau_{125}(p)\}$ via nonnegativity at
  indices $3, 4, 5$ (`Papers.arxiv_2306_00710.existsUnique_pentagon_blending_coeffs`); on the boundary edge
  $[v_1, v_2]$ itself, $\Lambda(p) = \mathrm{conv}\{\tau_{123}(p), \tau_{124}(p), \tau_{125}(p)\}$
  remains true as a singleton while linear independence degenerates
  (`Papers.arxiv_2306_00710.pentagonMatrix_vertex_zero_collapse`).
- **Lower semicontinuity proof in Proposition 4.2 (Section 4, lines 338–345) and continuous
  selection for Corollary 4.3 (lines 311, 348–354)**: The statement of Proposition 4.2
  holds unconditionally for every $V \in \mathbb{R}^{d \times n}$,
  though the text's proof asserts $V$ has full column rank (impossible when $n > d$);
  `Papers.arxiv_2306_00710.exists_lipschitz_gbcSet` and `Papers.arxiv_2306_00710.isLowerSemicontinuousSetValuedOn_gbcSet` prove
  Proposition 4.2 via Hoffman's polyhedral Lipschitz theorem. For Corollary 4.3, `Papers.arxiv_2306_00710.minNormGbc`
  constructs an explicit globally defined feasible selection continuous on $P$
  (`Papers.arxiv_2306_00710.continuousOn_minNormGbc`), and `Papers.arxiv_2306_00710.isContinuousSetValuedOn_reducedGbcSet` proves
  continuity of $\Gamma$ for every continuous feasible map $\tau$.

## Source & Attribution

- **Title**: *Set-Valued Analysis of Generalized Barycentric Coordinates and Their Geometric
  Properties*
- **Author**: Fabio V. Difonzo (Istituto per le Applicazioni del Calcolo "Mauro Picone", Consiglio
  Nazionale delle Ricerche, Via G. Amendola 122/I, 70126 Bari, Italy)
- **Copyright**: Copyright © 2023 Fabio V. Difonzo, retained under the source paper license.
- **Source**: https://arxiv.org/abs/2306.00710 (`arXiv:2306.00710v2`, `math.MG`, 2023-05-05)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  https://creativecommons.org/licenses/by/4.0/ (legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided without warranties of any kind, as
  set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License
  (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 files (`Papers/arxiv_2306_00710/` and
  `Papers/arxiv_2306_00710/*.lean`), together with `Papers/arxiv_2306_00710/README.md` and
  `## Formalization Notes`, are an AI-generated Lean 4 formalization adapted from
  `arXiv:2306.00710v2` that translates and formalizes the paper's definitions, theorems, worked
  polytope examples, and proofs (alongside counterexamples and sharp repairs for statement
  discrepancies documented in `## Formalization Notes`). No endorsement by or affiliation with the original
  author or copyright holder is implied.

## Scope

- **Formalized version**: `arXiv:2306.00710v2` (`setValuedAnalysisBC_3.tex`, Sections 1–5).
- **Coverage**: Every definition, proposition, theorem, corollary, remark, and worked example in
  Sections 2, 3, and 4 is formalized on genuine matrix, convex-polytope, topological, and
  variational-analytic carriers under standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`), with zero custom axioms, zero `megatheorem` imports, and zero unproved conjecture
  hypotheses.
- **Discrepancies and adjusted formulations**: Source statement discrepancies in `arXiv:2306.00710v2`
  (regarding $\tau$-dependence of $\Gamma(p)$, boundary dimension on non-simplicial facets in
  $d \ge 3$, simplicial-system invertibility, circular vertex indexing and extreme-point counts of
  $\Lambda(p)$, worked quadrilateral/prism examples, and boundary vs. interior
  Kuratowski–Painlevé semidifferentiability) are paired with machine-checked disproofs
  (`Papers.arxiv_2306_00710.reducedGbcSet_unitSquare_ne`,
  `Papers.arxiv_2306_00710.finrank_vectorSpan_gbcSet_pyramidBaseCenter`,
  `Papers.arxiv_2306_00710.exists_not_existsUnique_isSimplicialSol_pyramidMatrix`,
  `Papers.arxiv_2306_00710.disproof_thm_LambdaConvVertices`,
  `Papers.arxiv_2306_00710.gbcSet_diagQuadMatrix_center_ne_convexHull`,
  `Papers.arxiv_2306_00710.gbcSet_prismMatrix_prismTestPoint_ne_convexHull_paper`,
  `Papers.arxiv_2306_00710.disproof_thm_semidiff_ambient_boundary`) and sharp amended theorems;
  see [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

| Paper section (`arXiv:2306.00710v2`) | Lean module | Main mathematical content |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2306_00710/` | Re-exports all five modules for `arXiv:2306.00710v2`. |
| Section 2 (`Setting`, lines 122–171) | `Papers/arxiv_2306_00710/Setting.lean` | Stacked system $\begin{bmatrix} V \\ \mathbf{1}^\top \end{bmatrix} w = \begin{bmatrix} p \\ 1 \end{bmatrix}$, vertex polytope $P := \mathrm{conv}\,V$, full-rank equivalences ($\mathrm{aff}\,V = \mathbb{R}^d$, $\mathrm{int}(P) \ne \emptyset$), nullspace matrix $N$, feasible coordinate sets $\Lambda(p) \subseteq [0, 1]^n$ (`Papers.arxiv_2306_00710.gbcSet`) and $\Gamma(p) \subseteq \mathbb{R}^{n - d - 1}$ (`Papers.arxiv_2306_00710.reducedGbcSet`), $\tau$-invariance of $\Lambda(p)$, homeomorphism $\Gamma(p) \simeq_t \Lambda(p)$, exact shift law $\Gamma_{\tau'}(p) = c' + \Gamma_\tau(p)$, and unit-square benchmark. |
| Section 3 (`Geometric structure of Λ(p) and Γ(p)`, lines 172–253) | `Papers/arxiv_2306_00710/PolytopeStructure.lean` | Polytopality and affine dimension bounds $\le n - d - 1$ for $\Lambda(p)$ and $\Gamma(p)$ (Proposition 3.1, Corollary 3.3), $(n - d)$-vertex Carathéodory representations, facet-reducing property (`Papers.arxiv_2306_00710.facet_reducing_of_supporting_functional`) and boundary zero-dimension theorems vs. 3D pyramid counterexample (Remark 3.2), stacked simplicial systems and four-way invertibility equivalence, extreme-point characterization of $\Lambda(p)$, general-position pentagon disproof (`Papers.arxiv_2306_00710.disproof_thm_LambdaConvVertices`), and repaired simplicial convex-hull theorems (Theorem 3.4). |
| Section 3 (Examples 3.5–3.6 & lines 254–295, 310–311) | `Papers/arxiv_2306_00710/PlanarExamples.lean` | Affinity, $C^\infty$ smoothness, and shared-face agreement of simplicial coordinates; codimension-one interval formula $\Gamma_\tau(p) = [a, b]$ with $a = 0 \vee b = 0$ at simplicial $\tau$; planar quadrilaterals (Example 3.5); planar pentagon triangular blending (Example 3.6). |
| Section 3 (Example 3.7, lines 297–308) | `Papers/arxiv_2306_00710/SpatialExamples.lean` | 3D square pyramid and 8-vertex 3D rectangular prism (Example 3.7). |
| Section 4 (`Analytical Properties of Λ(p) and Γ(p)`, lines 313–399) & Section 5 (line 407) | `Papers/arxiv_2306_00710/AnalyticalProperties.lean` | Closed graph and upper semicontinuity of $\Lambda$ (Proposition 4.1), global Hoffman Lipschitz stability and lower semicontinuity of $\Lambda$ (Proposition 4.2), continuity of $\Lambda$, continuous minimum-norm feasible selection `Papers.arxiv_2306_00710.minNormGbc`, continuity of $\Gamma$ (Corollary 4.3), boundary ambient semidifferentiability disproof (`Papers.arxiv_2306_00710.disproof_thm_semidiff_ambient_boundary`), domain-relative Kuratowski–Painlevé semidifferentiability on $P$ and ambient semidifferentiability / Aubin property of $\Lambda$ and $\Gamma$ on $\mathrm{int}(P)$ (Definition 4.4, Theorem 4.5), Euclidean $\ell_2$ transfers, and unit-square boundary/interior witnesses. |

# Formalization of *A Class of Algorithms for Quadratic Minimization* (`arXiv:2302.09139v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marc Stromberg, *A Class of Algorithms for Quadratic Minimization* (`arXiv:2302.09139v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

### Source Statement Notes (`arXiv:2302.09139v1`)

1. **Section 1, line 353 (following Algorithm 1.1) — Terminal optimality requires $p$-visibility or an ambient escape check**:
   - **Compiled source statement** (`main.tex`, `arXiv:2302.09139v1`, line 353):
     > "If none is found in either (\ref{eq:qm1p2}) or (\ref{eq:qm1p4}) then the current value of $e_0$ is the point of ${\Cal P}$ minimizing the distance to $p$."
   - **Note**:
     By Theorem 1.1 (`\label{th:qm1p1}`, lines 197–200), in the full-dimensional case $p \in \mathcal{A}(\mathcal{P}) \setminus \mathcal{P}$, a point $e_0 \in \mathcal{P}$ minimizes $\|e_0 - p\|$ if and only if **$e_0$ is $p$-visible** and has no escape toward $p$ along any proper face $F$ containing $e_0$. While Algorithm 1.1 begins at a $p$-visible point, neither (\ref{eq:qm1p2}) nor (\ref{eq:qm1p4}) checks for an escape along $\mathcal{P}$ itself (`I = ∅`); thus, if an iterate $e_0$ lies on a non-$p$-visible boundary face (or if `algStep` is evaluated at a non-$p$-visible point $e_0 \in \mathcal{P}$), the inner loops terminate (`algStep A b ℰ p e₀ = none`) even though $e_0$ does not minimize $\|x - p\|$ over $\mathcal{P}$.
   - **Compiling counterexamples**:
     `Papers.arxiv_2302_09139.not_isNearestPoint_algStep_eq_none_without_isVisibleFrom` in `Papers/arxiv_2302_09139/EscapeWitnesses.lean` constructs the full-dimensional unit square $\mathcal{P} = [0, 1]^2 \subset \mathbb{R}^2$ cut out by the four irredundant facet inequalities $x_0 \le 1$, $-x_0 \le 0$, $x_1 \le 1$, $-x_1 \le 0$, together with $p = (-1, 1/2) \notin \mathcal{P}$ and $e_0 = (1, 1/2) \in \mathcal{P}$. At $e_0$, the minimal face $K_{e_0} = \{1\} \times [0, 1]$ is a facet ($\mathrm{rank}(\hat{A}) = 1$) whose orthogonal projection of $p$ is $\pi_{K_{e_0}}(p) = (1, 1/2) = e_0$, so `algStep` returns `none` for every codimension-$1$ enumeration scheme $\mathcal{E}$, while $(0, 1/2) \in \mathcal{P}$ satisfies $\|(0, 1/2) - p\| = 1 < 2 = \|e_0 - p\|$. Moreover, `Papers.arxiv_2302_09139.exists_isAlgTrace_terminates_not_isNearestPoint` (in `Papers/arxiv_2302_09139/EscapePolytopeWitnesses.lean`) constructs a 2-step `IsAlgTrace` from a $p$-visible starting vertex on the 2D triangle $\{(x, y) \in \mathbb{R}^2 \mid y \le 0,\, -x - y \le 0,\, x \le 2\}$ with $p = (2, 1) \notin \mathcal{P}$ that ascends to the non-$p$-visible facet point $e_1 = (1/2, -1/2)$ and terminates (`= none`) while $(2, 0) \in \mathcal{P}$ is closer to $p$.
   - **Formalization resolution**:
     `Papers.arxiv_2302_09139.isNearestPoint_of_algStep_eq_none` includes the explicit $p$-visibility hypothesis `IsVisibleFrom (polyhedronOfMatrix A b) p e₀`, and `Papers.arxiv_2302_09139.repairedAlgStep` / `isNearestPoint_of_repairedAlgStep_eq_none` augment termination with the ambient-polyhedron escape check `escStep A b ∅ e₀ p = e₀` from Theorem 1.2.

## Source & Attribution

- **Title**: *A Class of Algorithms for Quadratic Minimization*
- **Author(s)**: Marc Stromberg
- **Copyright**: Copyright © 2023 Marc Stromberg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09139 (`arXiv:2302.09139v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All mathematical definitions, lemmas, propositions, claims, theorems, and algorithms of `arXiv:2302.09139v1` (Sections 1–2; Appendix 1 consists solely of Table `ta:qm8` of numerical sample data) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 1 (Polyhedral Escape Geometry & Algorithm 1.1)**: escape directions along faces, $p$-visibility and facet containment, $p$-visible paths and continuity/strict monotonicity of the distance $\delta_{x,\nu}(t)$, path collapse when $p \notin \mathcal{A}(\mathcal{P})$, implicit-equality orthonormal affine-isometry reductions, full-dimensional and general nearest-point optimality, codimension-$1$ superface escape reduction, active-constraint face representations (Claim at line 274), codimension-$1$ enumeration schemes including simple, rank-refined, proper simple (`r = 1` empty), and face-consistent efficient C1E enumerators (covering redundant systems), compact rank-factorization projection $\hat{A}^+ \hat{A} = U^{\mathsf{T}}(U U^{\mathsf{T}})^{-1} U$, procedure `ESC`, Algorithm 1.1, descent/projection/ascent transitions, non-revisitation of ascended faces, visit-count recursion, finite termination, and non-vacuity/sharpness witnesses on $[0, 1]^2$, $[0, 1]^3$, and a 2D triangle.
- **Section 2 (Linear Images of Polyhedra & Constrained Least Squares)**: right/left coranks, invertible linear images, permuted rank factorizations $P^{\mathsf{T}} L U$, unit-echelon back-substitution and suspension $\tilde{U}$, corank-reduced Fourier–Motzkin constraints for $U\mathcal{P}$ (`\label{th:qm2p1}`, including the unconstrained empty-system reduction), complete half-space constraints for $\Lambda\mathcal{P}$, Cholesky and positive semidefinite quadratic least-squares reductions (`\label{eq:qm2p3}`–`\label{eq:qm2p4}`), back-substitution fiber polyhedra in $\mathbb{R}^{\rho_m(A)}$ and complete solution characterizations for rank-deficient constrained least squares (Section 2.1, Singular Cases 1 and 2), and compactness and irredundancy of the unit cube and unit simplex polytope families (Section 2.2).
- **Numerical tables and machine-trial benchmarks**: Tables `ta:qm1`–`ta:qm7` (Sections 2.1–2.2) and Table `ta:qm8` (Appendix 1) report rounded $C^{\#}$ floating-point runs, pseudorandom sample data, and timing/iteration counts with no additional theorem statements; all corresponding exact algebraic reductions, fiber characterizations, and polytope properties are formalized in `LinearImage` and `LeastSquaresFiber`.
- **Source statement note**: Line 353 of `main.tex` states terminal optimality without an explicit $p$-visibility hypothesis; see `## Formalization Notes` for details, compiling counterexamples, and the amended formulation.

## Module Map

### Supporting Polyhedral Geometry (`PaperLib`)

- `PaperLib.Geometry.Convex.Polyhedron.FaceLattice` (`PaperLib/Geometry/Convex/Polyhedron/FaceLattice.lean`): exposed/extreme/active-row characterizations of polyhedral faces, minimal faces and relative interiors, facet intersections, and codimension interpolation for convex polyhedra.
- `PaperLib.Geometry.Convex.Polyhedron.FourierMotzkin` (`PaperLib/Geometry/Convex/Polyhedron/FourierMotzkin.lean`): constructive single-step and multi-step Fourier–Motzkin variable elimination over linearly ordered fields, uniform-sign unconstrained reductions, and closure of convex polyhedra under linear and affine maps.

### Paper Formalization (`Papers.arxiv_2302_09139`)

- `Papers.arxiv_2302_09139` (`Papers/arxiv_2302_09139/`): root module exporting all thirteen paper modules below.
- `Papers.arxiv_2302_09139.EscapeGeometry` (`Papers/arxiv_2302_09139/EscapeGeometry.lean`): polyhedral faces, nearest points, affine-hull projections, escape directions, $p$-visibility, and visible-path distance monotonicity.
- `Papers.arxiv_2302_09139.NearestPointOptimality` (`Papers/arxiv_2302_09139/NearestPointOptimality.lean`): implicit-equality affine-isometry reductions, nearest-point optimality, and codimension-$1$ superface escape reduction.
- `Papers.arxiv_2302_09139.EscapeProcedure` (`Papers/arxiv_2302_09139/EscapeProcedure.lean`): active-row face representations (Claim at line 274), C1E schemes (`\label{de:qm1p11}`, including `properSimpleEnumerator` and `efficientC1EScheme`), and procedure `ESC`.
- `Papers.arxiv_2302_09139.EscapeRankIdentity` (`Papers/arxiv_2302_09139/EscapeRankIdentity.lean`): compact rank-factorization projection identity (line 298).
- `Papers.arxiv_2302_09139.EscapeAlgorithm` (`Papers/arxiv_2302_09139/EscapeAlgorithm.lean`): Algorithm 1.1, termination optimality and ambient repair, step classification, and non-revisitation.
- `Papers.arxiv_2302_09139.EscapeVisitSetup` (`Papers/arxiv_2302_09139/EscapeVisitSetup.lean`): codimension-$k$ face strata, visit counts, vertex visit bound, face-consistent C1E schemes, and proper ascent schemes.
- `Papers.arxiv_2302_09139.EscapeVisitPartitions` (`Papers/arxiv_2302_09139/EscapeVisitPartitions.lean`): visit-time index partitions, no-proper-face visit bound, and descent-step fiber bound.
- `Papers.arxiv_2302_09139.EscapeVisitBounds` (`Papers/arxiv_2302_09139/EscapeVisitBounds.lean`): face visit-count recursion and facet visit-count bound $i_F \le 2$.
- `Papers.arxiv_2302_09139.EscapeTermination` (`Papers/arxiv_2302_09139/EscapeTermination.lean`): finite termination of Algorithm 1.1 and uniform execution-trace length bound.
- `Papers.arxiv_2302_09139.EscapeWitnesses` (`Papers/arxiv_2302_09139/EscapeWitnesses.lean`): concrete 2D unit-square counterexample without $p$-visibility (`line 353`) and non-vacuity/sharpness witness for `IsFaceConsistentScheme` and `visitCount_le_two_of_isFacet` on $[0, 1]^2$.
- `Papers.arxiv_2302_09139.EscapePolytopeWitnesses` (`Papers/arxiv_2302_09139/EscapePolytopeWitnesses.lean`): 3D unit-cube witness for `\label{eq:qm1p7}` on $[0, 1]^3$ and 2-step `IsAlgTrace` counterexample on a 2D triangle.
- `Papers.arxiv_2302_09139.LinearImage` (`Papers/arxiv_2302_09139/LinearImage.lean`): coranks, permuted rank decompositions, back-substitution, suspension, image polyhedron constraints, Cholesky/PSD reductions, and unit cube/simplex polytopes.
- `Papers.arxiv_2302_09139.LeastSquaresFiber` (`Papers/arxiv_2302_09139/LeastSquaresFiber.lean`): back-substitution nullspace/pivot decomposition, free-parameter fiber polyhedra, and singular constrained least-squares characterizations (Section 2.1).

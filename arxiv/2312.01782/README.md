# Extremals of Determinants for Laplacians on Discrete Surfaces (`arXiv:2312.01782`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Paul Hafemann and Boris Vertman**, *"Extremals of determinants for
Laplacians on discrete surfaces"*, `arXiv:2312.01782` (`math.DG`, submitted 2023-12-04).

All declarations live in `namespace Papers.arxiv_2312_01782`, are exported by
`Papers/arxiv_2312_01782/`, and compile without `sorry` under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems or unproved
conjecture hypotheses.

## Mathematical Summary & Module Map

The paper studies a discrete counterpart of the Osgood--Phillips--Sarnak theorem for closed
triangulated surfaces $(V, E, T)$ endowed with a discrete edge-length metric $l : E \to (0, \infty)$.
For both the unnormalized cotangent Laplacian $\Delta_{\mathrm{cot}}$ and the barycentric
local-area-normalized cotangent Laplacian $\Delta'_{\mathrm{cot}}$, the paper proves that any
equilateral discrete metric (inducing interior angles $\pi / 3$ in every triangle) is a stationary
point of the nonzero-eigenvalue spectral determinant $\det'$ (under first-order total-area
preservation for $\Delta'_{\mathrm{cot}}$) whenever the 1-skeleton is complete or strongly
symmetric.

| Module | Contents | Source Correspondence |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_01782/PseudoDet.lean` | Pseudo-determinant `pseudoDet` ($\det'$), similarity/reindexing invariance, congruence reduction, trace-vanishing product lemma, and closed-form inverse of constant-diagonal / constant-off-diagonal matrices | Section 2 Def. 2.4 (Eq. (2.1)); Section 3 Lemmas 3.2, 3.3 |
| `Papers/arxiv_2312_01782/MatrixCalculus.lean` | Principal-minor derivative of $\log \det' L(t)$ without eigenvalue-crossing assumptions, and left-diagonal-inverse commutator reduction for $D(t)^{-1} L(t)$ | Section 3 Lemma 3.1 |
| `Papers/arxiv_2312_01782/StronglySymmetricGraph.lean` | Neighbor-sphere intersection numbers $\alpha_s(\ell)$, strongly symmetric finite connected graphs (`IsStronglySymmetric`), degree regularity and diameter identities, and bridges from distance-regular graphs, $K_n$, and $C_6$ | Section 4 Def. 4.1, Eqs. (4.1)–(4.3) |
| `Papers/arxiv_2312_01782/StronglySymmetricPaths.lean` | Walk counts (`pathCount`), one-step recurrence, walk-count equivalence (`isStronglySymmetric_iff_pathCount`), and matrix-polynomial distance invariance | Section 4 Prop. 4.2 |
| `Papers/arxiv_2312_01782/StronglySymmetricResolvent.lean` | Cayley--Hamilton walk proof and recursive polynomial system `(4.4)`–`(4.9)` for resolvent distance-invariance, plus leading-coefficient witness on $K_3$ | Section 4 Lemma 4.3, Eq. (4.9) |
| `Papers/arxiv_2312_01782/DiscreteGeometry.lean` | Discrete metrics (`IsDiscreteMetric`), Heron area and Euclidean cosine-law angles bridged to `DiscreteConformal.euclidAngle`, angle variations, discrete Gaussian curvature, and discrete Gauss--Bonnet | Section 2 Defs. 2.1–2.2; Section 5 Eq. (5.2) |
| `Papers/arxiv_2312_01782/CotanLaplacian.lean` | `cotWeight`, `faceArea`, `localArea`, `totalArea`, `cotanLaplacian`, `normCotanLaplacian`, positive semidefiniteness and rank $|V| - 1$, unconditional dual-connectedness (`isDualConnected`), and equilateral edge rigidity | Section 2 Def. 2.3, Eq. (2.1) |
| `Papers/arxiv_2312_01782/CotanVariations.lean` | Differentiability of cotangent weights, areas, and Laplacians, equilateral local-area constancy, and Section 5 first-variation trace and off-diagonal vanishing identities | Section 5 Eqs. (5.3)–(5.8) |
| `Papers/arxiv_2312_01782/ResolventCriterion.lean` | General resolvent-constancy criteria for $\log \det'$ and $\det'$ of $\Delta_{\mathrm{cot}}$ and $\Delta'_{\mathrm{cot}}$, including off-discrete resolvent constancy | Section 6 Remark 6.2 |
| `Papers/arxiv_2312_01782/ExtremalDeterminants.lean` | Discrete Gaussian curvature constancy at equilateral metrics and main stationarity theorems for $\log \det' \Delta_{\mathrm{cot}}$, $\det' \Delta_{\mathrm{cot}}$, $\log \det' \Delta'_{\mathrm{cot}}$, and $\det' \Delta'_{\mathrm{cot}}$ on complete and strongly symmetric triangulations | Theorems 1.2 (fn. 1) & 5.1; Theorems 1.3 & 6.1 |
| `Papers/arxiv_2312_01782/CompleteSurfaces.lean` | Complete triangulations `DiscreteConformal.tetrahedronSurface` ($K_4$ on $S^2$) and `DiscreteConformal.csaszarTorus` ($K_7$ on $T^2$), Theorem 5.1 instantiations, and `tetrahedronOppositeEdgePerturb` witness | Section 1.1, Figures 1–2 |
| `Papers/arxiv_2312_01782/SymmetricSurfaces.lean` | Incomplete strongly symmetric surfaces `octahedronSurface` ($S^2$), `torus9Surface` ($T^2$), and `icosahedronSurface` (`Fin 12`, $S^2$), Theorem 6.1 instantiations, and opposite-edge perturbation witnesses | Section 1.2, Figures 3–4 |
| `Papers/arxiv_2312_01782/CayleyMengerRealizability.lean` | Wirth--Dreiding / Menger Euclidean 3-simplex realizability equivalence, closed-form bordered Cayley--Menger evaluation, `tetraCayleyMengerDet_const_one`, and local realizability near unit edge lengths | Section 7 Cayley--Menger realizability |
| `Papers/arxiv_2312_01782/SourceErrata.lean` | Machine-checked counterexamples for compiled-source slips in Def. 2.2, Lemma 4.3, and the Section 7 Cayley--Menger display | `## Formalization Notes` |

## Scope Notes

- **Axiomatic footprint**: Verified under standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`).
- **Background smooth motivation & numerical plots**: Theorem 1.1 (Osgood--Phillips--Sarnak
  1988 for smooth Riemann surfaces), Possible Explanation 1.4 (heuristic discussion of asymptotic
  expansions), the MATLAB surface plots in Figure 6 (`pyramide.jpg`, `torus.jpg`), and Section 8
  open questions are motivational or numerical context rather than discrete theorems proved in the
  paper; all mathematical claims in Section 7 (Cayley--Menger determinant evaluation at $l \equiv 1$,
  necessary and sufficient Euclidean tetrahedron realizability, and local realizability under small
  edge-length perturbations) are formalized in `CayleyMengerRealizability.lean`.
- **Topological dual-connectedness**: Following Section 2 (`[Lee11, Theorem 5.36]`), closed
  surface triangulations without pinch-point singularities have edge-connected dual face graphs
  (`IsDualConnected T`); this property is proved unconditionally from the connected 1-skeleton and
  connected vertex links in `CotanLaplacian.lean` (`isDualConnected`), so the area-normalized
  main theorems require no auxiliary dual-connectedness hypothesis.
- **Formalization notes**: Minor mathematical slips and typographical formulas in the compiled source (together
  with compiling counterexamples) are documented in `## Formalization Notes`.

## Formalization Notes

Notes below record mathematical discrepancies in the compiled preprint
`HafVer-final.tex` (`arXiv:2312.01782`, submitted 2023-12-04)
together with the corresponding machine-checked counterexamples and corrected statements in
`Papers.arxiv_2312_01782`.

1. **Section 2, Definition 2.2 (`HafVer-final.tex`, lines 500–505) — Missing factor of $2$ in the
   discrete Gaussian curvature angle defect**:
   - *Compiled text*: Defines the discrete Gaussian curvature at vertex $i \in V$ of a closed
     triangulation without boundary as $K_i = \pi - \sum_{t \in T_i} \alpha_i(t)$.
   - *Analysis*: On an interior vertex of a closed surface triangulation without boundary, the full
     planar angle around a vertex is $2\pi$, so the discrete Gaussian curvature angle defect is
     $K_i = 2\pi - \sum_{t \in T_i} \alpha_i(t)$ (the formula with $\pi$ is the geodesic curvature
     defect at a boundary vertex). On the regular unit tetrahedron (`DiscreteConformal.tetrahedronSurface`,
     Euler characteristic $\chi = 2$), three equilateral triangles of corner angle $\pi / 3$ meet
     at each of the $4$ vertices, so $\pi - \sum_{t \in T_i} \alpha_i(t) = 0$ at every vertex and
     sums to $0 \neq 2\pi \chi = 4\pi$.
   - *Formalization*: `Papers.arxiv_2312_01782.discreteGaussianCurvature` uses
     $2\pi - \sum_{t \in T_i} \alpha_i(t)$, proved to satisfy discrete Gauss--Bonnet in
     `Papers.arxiv_2312_01782.sum_discreteGaussianCurvature_eq_two_pi_eulerChar`. The
     counterexample on the regular unit tetrahedron is verified in
     `Papers.arxiv_2312_01782.erratum_def2_2_gaussBonnet_counterexample`.

2. **Section 4, Lemma 4.3 (`HafVer-final.tex`, lines 777–792) —
   Codomain of $x_0(x, y), x_1(x, y)$ stated as real-valued for complex $x, y \in \mathbb{C}$**:
   - *Compiled text*: Takes arbitrary $x, y \in \mathbb{C}$ and $B = x I + y A \in \mathbb{C}^{n \times n}$,
     and states that "there exist real-valued functions $x_0(x, y)$ and $x_1(x, y)$ such that
     $\forall i \in V: c_{ii} = x_0(x, y)$, $\forall (i, j) \in E: c_{ij} = x_1(x, y)$."
   - *Analysis*: When $x, y \in \mathbb{C}$ are non-real, the diagonal and edge entries of
     $B^{-1}$ are complex-valued in general (and are real-valued when $x, y \in \mathbb{R}$, which
     is the case used in Section 6). On $G = K_2$ (`Fin 2`) with $x = i$ and $y = 1$, $B$ is
     invertible with $\det B = -2 \neq 0$, while $(B^{-1})_{00} = -i / 2 \notin \mathbb{R}$.
   - *Formalization*: Lemma 4.3 is proved polymorphically over any field $\mathbb{K}$ with
     $\mathbb{K}$-valued functions $x_0, x_1$ in
     `Papers.arxiv_2312_01782.exists_functions_inv_eq`, together with specializations to
     $\mathbb{R}$ (`exists_functions_inv_eq_real`) and $\mathbb{C}$
     (`exists_functions_inv_eq_complex`). The $K_2$ counterexample over $\mathbb{C}$ is verified in
     `Papers.arxiv_2312_01782.erratum_lemma4_3_complex_counterexample`.

3. **Section 4, Alternative Proof of Lemma 4.3 (Eq. (4.9), `HafVer-final.tex`,
   lines 866–881) — Upper product index $k = \ell$ vs. $k = \ell - 1$ in the leading coefficient
   of $p'_\ell(x)$**:
   - *Compiled text*: Writes the leading coefficient of the degree-$\ell$ polynomial $p'_\ell(x)$
     as $(-1)^\ell y^{-\ell} \bigl(\prod_{k=0}^\ell \alpha_{k+1}(k)\bigr)^{-1}$, and invokes this
     formula at $\ell = L$ for the degree-$(L + 1)$ denominator polynomial $q_{L+1}(x)$.
   - *Analysis*: Each recursive step from $p'_k$ to $p'_{k+1}$ divides by $-\alpha_{k+1}(k) y$, so
     after $\ell$ steps the product runs over $0 \le k \le \ell - 1$:
     $(-1)^\ell y^{-\ell} \bigl(\prod_{k=0}^{\ell-1} \alpha_{k+1}(k)\bigr)^{-1}$. Including the
     $k = \ell$ factor gives $\alpha_1(0)^{-1} \neq 1$ at $\ell = 0$ whenever $\alpha_1(0) > 1$
     (whereas $p'_0(x) = 1$ has leading coefficient $1$), and introduces the factor
     $\alpha_{L+1}(L) = 0$ at $\ell = L$.
   - *Formalization*: The exact degree and leading-coefficient formulas with product over
     `Finset.range ℓ` ($0 \le k \le \ell - 1$) are proved for all $0 \le \ell \le L$ in
     `Papers.arxiv_2312_01782.natDegree_recurPolyP'`,
     `Papers.arxiv_2312_01782.leadingCoeff_recurPolyP'`,
     `Papers.arxiv_2312_01782.natDegree_recurDenomPoly`, and
     `Papers.arxiv_2312_01782.leadingCoeff_recurDenomPoly`, with a concrete witness on $K_3$ in
     `Papers.arxiv_2312_01782.recurPolyP'_completeGraph_three_witness`.

4. **Section 7 (`HafVer-final.tex`, lines 1155–1163) — Unsquared edge lengths in the displayed
   Cayley--Menger matrix**:
   - *Compiled text*: Displays the $5 \times 5$ Cayley--Menger matrix of a tetrahedron with entries
     $l_{ij}$ instead of squared edge lengths $l_{ij}^2$, and remarks that for $l_{ij} \equiv 1$
     its determinant equals $4$.
   - *Analysis*: At $l_{ij} \equiv 1$, $l_{ij} = l_{ij}^2 = 1$, so both determinants equal $4$.
     Away from uniform unit lengths, however, Euclidean realizability of a tetrahedron (citing
     Wirth--Dreiding `[WD09]`) requires positivity of the Cayley--Menger determinant with squared
     edge lengths $l_{ij}^2$. For base edge lengths $1$ and apex edge lengths $57 / 100$ on
     `DiscreteConformal.tetrahedronSurface`, all face strict triangle inequalities hold and the
     unsquared matrix has positive determinant $71 / 50 > 0$, whereas the squared Cayley--Menger
     matrix has negative determinant $-253 / 5000 < 0$ (the apex cannot reach height $\ge 0$ above
     the circumradius $1 / \sqrt{3} \approx 0.57735$ of the unit equilateral base), so no Euclidean
     tetrahedron realizes $l$.
   - *Formalization*: `Papers.arxiv_2312_01782.tetraCayleyMengerMatrix` uses squared edge lengths
     $l_{ij}^2$, full Euclidean realizability equivalence is proved in
     `Papers.arxiv_2312_01782.exists_tetrahedronSimplex_iff_cayleyMengerDet_pos`, local
     realizability near $l \equiv 1$ is proved in
     `Papers.arxiv_2312_01782.realizable_tetrahedronSimplex_near_one`, and the $57 / 100$
     counterexample is verified in
     `Papers.arxiv_2312_01782.erratum_sec7_cayleyMenger_unsquared_counterexample`.

## Source & Attribution

- **Title**: *Extremals of determinants for Laplacians on discrete surfaces*
- **Author(s)**: Paul Hafemann, Boris Vertman
- **Copyright**: Copyright © 2023 Paul Hafemann, Boris Vertman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.01782 (`arXiv:2312.01782v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors is implied.

# Algebraic Characterization of the Voronoi Cell Structure of the $A_n$ Lattice (`arXiv:2304.10186v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Minho Kim's paper *"Algebraic Characterization of the Voronoi Cell
Structure of the $A_n$ Lattice"* (`arXiv:2304.10186v1`), proved entirely under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms or
postulates.

## Source & Attribution

- **Title**: *Algebraic Characterization of the Voronoi Cell Structure of the $A_n$ Lattice*
- **Author(s)**: Minho Kim
- **Copyright**: Copyright © 2023 Minho Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10186 (`arXiv:2304.10186v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Faithfulness

- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`). Zero custom
  axioms, external theorems, or `sorry`s.
- **Canonical carriers**: Uses `EuclideanSpace ℝ (Fin d)`, `EuclideanSpace.zeroSumHyperplane`,
  `EuclideanSpace.unitCube`, `EuclideanSpace.kuhnSimplex`, `Metric.voronoiCell`, `Convex.zonotope`,
  `Convex.IsPolytope`, `Convex.IsFace`, `Convex.IsKFace`, `Convex.IsFacet`, `Convex.supportFaceSet`,
  `Set.AreCongruent`, `parallelepiped`, `EuclideanGeometry.hyperplaneReflection`,
  `Equiv.Perm.permMatrix`, `Matrix.swap`, and `finRotate`.
- **Errata**: Four formula or proof-level discrepancies present in `arXiv:2304.10186v1` are
  formally disproved on genuine carriers in [`Errata.lean`](Papers/arxiv_2304_10186/Errata.lean) and resolved cleanly in
  the main formalization; see [Formalization Notes](#formalization-notes) for details.

## Module Map

- **Shared mathematical library**:
  - [`PaperLib/Geometry/Convex/Polytope/KuhnTriangulation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Convex/Polytope/KuhnTriangulation.lean):
    Kuhn simplex decomposition of `EuclideanSpace.unitCube n`, pairwise disjointness of simplex
    interiors, injectivity, diagonal intersection `[0, 𝟏]`, `1 / n!` volume, and linear-equiv
    pushforward theorem.
- **Paper modules (`Papers.arxiv_2304_10186`)**:
  - [`Papers/arxiv_2304_10186/`](Papers/arxiv_2304_10186/): root export module.
  - [`Defs.lean`](Papers/arxiv_2304_10186/Defs.lean): permutation and circular-shift matrices, unit-cube faces, root and
    checkerboard lattices $A_n, A_n^*, D_m$, projections $\Xi$ and $P_n$, fundamental simplex and
    roof, recursive hyper-rhombus predicate `IsHyperRhombus`, `rhombCell`, and subgroups
    $G_1, G_2, G_3$.
  - [`KuhnAndRootGroup.lean`](Papers/arxiv_2304_10186/KuhnAndRootGroup.lean): Kuhn triangulation (`lem:kuhn`, `cor:kuhn`),
    $A_n$ and $A_n^*$ lattice characterizations, idempotence/symmetry/Gram properties of $\Xi$,
    orthogonal isometry $P_n$ and FCC/BCC reductions, and Weyl reflection group isomorphism
    `W(A_n) ≃* S_{n+1}`.
  - [`SimplexDecomp.lean`](Papers/arxiv_2304_10186/SimplexDecomp.lean): coordinate characterization of $V(0)$, simplex
    decomposition (`lem:V.decomp.simplex`), roof hyperplane characterization, and vertex count
    $2^{n+1} - 2$ (plus explicit $n = 2, 3$ vertex sets).
  - [`HyperRhombusDecomp.lean`](Papers/arxiv_2304_10186/HyperRhombusDecomp.lean): `lem:rhombi`, `cor:Xi.rhomb`, primal and
    dual decompositions of $V(0)$ into $n + 1$ congruent hyper-rhombi (`lem:V.decomp.rhombi`), and
    the $\sqrt{n + 1}$ volume corollary.
  - [`VoronoiFaces.lean`](Papers/arxiv_2304_10186/VoronoiFaces.lean): vertex-first unit-cube projection and zonotope
    identities, hyper-rhombus property for all $k$-faces ($2 \le k \le n - 1$), roof facets
    (`lem:rhomb.face`), vertex neighborhood (`lem:rhomb.vert`), $n(n + 1)$ boundary facets, and
    group factorization $S_{n+1} = C_{n+1} G_3 G_2$.
  - [`DnSection.lean`](Papers/arxiv_2304_10186/DnSection.lean): $D_{n+1}$ pyramidal cube, exact dimension threshold
    $n \in \{1, 2, 3\}$ for $V_{A_n}(p) = V_{D_{n+1}}(p) \cap \mathbb{H}_{\mathbf{1}}$, explicit
    $n = 2, 3$ sections, and `projMatrix 3` rhombic dodecahedron projection.
  - [`Errata.lean`](Papers/arxiv_2304_10186/Errata.lean): formal counterexamples for the four source discrepancies in
    `arXiv:2304.10186v1`.

## Main Formalized Results

| Paper Section | Key Declarations | Mathematical Content |
| :--- | :--- | :--- |
| Sec. 3 (`lem:kuhn`, `cor:kuhn`) | `kuhn_unitCube_decomp`, `cor_kuhn` | Kuhn triangulation of `[0, 1]^n` and `(αI + βJ)[0, 1]^n` |
| Sec. 4 ($A_n$, $A_n^*$, $W(A_n)$) | `anLattice_eq_range_anGenMatrix`, `anDualLattice_eq_dual`, `projLinearIsometry`, `weylGroupAnMulEquivSymmMatrixGroup` | Lattice generators, isometric projection $P_n$, FCC/BCC models, Weyl group `≃* S_{n+1}` |
| Sec. 5 (`lem:V.decomp.simplex`) | `voronoiCellAn_zero_eq_iUnion_fundSimplex`, `disjoint_interior_subspace_fundSimplex`, `ncard_extremePoints_voronoiCellAn_zero` | $(n + 1)!$ simplex tiling of $V(0)$ and $2^{n+1} - 2$ extreme points |
| Sec. 6.1 (`lem:rhombi`, `lem:V.decomp.rhombi`) | `isHyperRhombus_rhombCell_singleton`, `isHyperRhombus_rhombCell_of_two_le`, `voronoiCellAn_zero_eq_iUnion_rhombCell`, `volume_subspacePreimage_voronoiCellAn_zero` | Primal/dual tilings into $n + 1$ congruent hyper-rhombi and volume $\sqrt{n + 1}$ |
| Sec. 6.2 (`lem:rhomb.face`, `lem:rhomb.vert`) | `isHyperRhombus_of_isKFace_voronoiCellAn_zero`, `xiVec_zero_vadd_rhombCell_zero_last_eq_iUnion_groupG2`, `groupG3_image_zero_last_facet_eq`, `frontier_subspacePreimage_voronoiCellAn_zero`, `symmMatrixGroup_eq_mul_circularShiftGroup_groupG3_groupG2` | All $k$-faces ($2 \le k \le n - 1$) are hyper-rhombi; $n(n + 1)$ boundary facets; $S_{n+1} = C_{n+1} G_3 G_2$ |
| Cube projection | `voronoiCellAn_zero_eq_xiMatrix_image_unitCube`, `voronoiCellAn_zero_eq_zonotope`, `rhombCell_eq_xiMatrix_image_unitCubeFace` | Vertex-first projection of `[0, 1]^{n+1}` and its cubic cells via $\Xi$ |
| $D_{n+1}$ section | `voronoiCellDn_eq_vadd_convexHull_pyramidalCube`, `voronoiCellAn_eq_voronoiCellDn_inter_iff`, `voronoiCellDn_three_section`, `projMatrix_three_image_voronoiCellDn_four_section` | Pyramidal cube, $n \le 3$ threshold iff, $n = 2$ hexagon, $n = 3$ rhombic dodecahedron |

## Formalization Notes

During formalization of Minho Kim, *"Algebraic Characterization of the Voronoi Cell Structure of
the $A_n$ Lattice"* (`arXiv:2304.10186v1`, `p.tex`), four literal
formulas or proof-level assertions in the compiled preprint were found to be false as written. Each
discrepancy below is disproved on genuine carriers in
[`Papers/arxiv_2304_10186/Errata.lean`](Papers/arxiv_2304_10186/Errata.lean) under standard Lean axioms, and its natural
repaired form is proved in the corresponding main module.

### 1. Unit-cube face indexing ($\square^n_{\mathcal{J}}$, `p.tex:220-235` vs `p.tex:1570`)

- **Compiled source**: `p.tex:220-226` displays
  $$\square^n_{\mathcal{J}} := \left\{\sum_{i \in \mathcal{J}} t_i \boldsymbol{e}_i : 0 \le t_i \le 1\right\},$$
  while the accompanying prose at `p.tex:230-235` describes it as the $(n - \#\mathcal{J})$-dimensional
  face spanned by the unit vectors *excluding* indices in $\mathcal{J}$, and `p.tex:1570, 1585`
  asserts $\Diamond_j = \boldsymbol{\Xi}\square^{n+1}_j$ using the complement indexing $i \notin \{j\}$.
- **Disproof (`Errata.lean`)**: Using the literal displayed formula `unitCubeFaceLiteral` ($i \in \mathcal{J}$),
  `erratum_unitCubeFaceLiteral_ne_rhombCell` proves
  `matrixLinearMap (xiMatrix 2) '' unitCubeFaceLiteral 3 {0} ≠ rhombCell 2 {0}`,
  `erratum_affineDim_unitCubeFaceLiteral` proves the image has affine dimension `1` while
  `rhombCell 2 {0}` has affine dimension `2`, and `erratum_unitCubeFaceLiteral_forall_false`
  deduces `False` from the universal identity `rhombCell n {j} = matrixLinearMap (xiMatrix n) '' unitCubeFaceLiteral (n + 1) {j}`.
- **Repair (`Defs.lean`, `VoronoiFaces.lean`)**: `unitCubeFace n J` takes $0 \le x_i \le 1$ for
  $i \notin J$ and $x_i = 0$ for $i \in J$, under which `rhombCell_eq_xiMatrix_image_unitCubeFace`
  holds in full generality.

### 2. Facet shift exponent $i - j - 1$ (`p.tex:1388-1396, 1433-1444`)

- **Compiled source**: In the boundary-facet lemma (`p.tex:1388-1396`, proof `p.tex:1433-1444`),
  the shift mapping $\boldsymbol{\xi}_1 + \Diamond_{1, n+1}$ to $\boldsymbol{\xi}_i + \Diamond_{i, j}$
  ($1 \le i \ne j \le n + 1$) is written with upper-block exponent $i - j - 1$ modulo $n$, and
  the intermediate expression at `p.tex:1441` is written $\boldsymbol{\xi}_{i-j} + \Diamond_{i-j, n+1}$.
- **Disproof (`Errata.lean`)**: Whenever $i < j$, $i - j$ taken modulo $n$ differs from $(i - j) \bmod (n + 1)$.
  Taking $n = 3$, $i = 1$, $j = 2$ (0-based `i = 0`, `j = 1`) gives literal exponent $1 - 2 - 1 = -2$:
  `erratum_literal_facetShift_ne` proves the literal transformation maps
  `xiVec 3 0 +ᵥ rhombCell 3 {0, Fin.last 3}` to a cell containing `xiVec 3 3` (which satisfies
  `x 0 - x 1 = 0 ≠ 1`), and `erratum_literal_facetShift_forall_false` deduces `False` from the
  universal claim.
- **Repair (`VoronoiFaces.lean`)**: `facetShiftPerm n i j` uses the cyclic-difference exponent
  `((i - j) mod (n + 1)) - 1`, which maps `0 ↦ i` and `Fin.last n ↦ j` for every `i ≠ j`
  (`facetShiftPerm_image_zero_last_facet`).

### 3. Prefactor $\frac{2}{3}$ in the $D_3$ section hexagon (`p.tex:1763-1769`)

- **Compiled source**: `p.tex:1763-1769` states that the section of $V_{\mathcal{D}_3}(\mathbf{0})$
  with $\mathbb{H}_{\mathbf{1}}$ is the regular hexagon
  $\mathcal{CH}\{\pm \frac{2}{3} \pi(2, -1, -1)\}$.
- **Disproof (`Errata.lean`)**: `erratum_dnThree_twoThirds_notMem` proves that
  `v := (2 / 3 : ℝ) • (2, -1, -1)` lies in `EuclideanSpace.zeroSumHyperplane 3` yet outside
  both `voronoiCellDn 3 0` and `voronoiCellAn 2 0`, because the lattice point `q = e₀ - e₁`
  satisfies `dist v q < dist v 0`. `erratum_dnThree_twoThirds_section_false` deduces `False` from
  the printed convex-hull equality.
- **Repair (`DnSection.lean`)**: `voronoiCellDn_three_section` replaces $\frac{2}{3}$ with
  $\frac{1}{3}$, matching `voronoiCellAn 2 0` and $\boldsymbol{\xi}_1 = \frac{1}{3}(2, -1, -1)$.

### 4. Proof-internal last-row $\mathbf{1}^T$ and hyperplane embeddings (`p.tex:1058-1072, 1273-1292`)

- **Compiled source**: In the proof of `lem:V.decomp.rhombi` (`p.tex:1058-1072`), $\boldsymbol{\Xi}_{n+1}$
  is displayed with bottom row $\mathbf{1}^T$ and $\Diamond_{n+1}$ is stated to be embedded in
  $\{\boldsymbol{x} \cdot \boldsymbol{e}_{n+1} = 1\}$. Similarly, in the proof of `lem:rhomb.face`
  (`p.tex:1273-1292`), $\boldsymbol{\Xi}_{1,n+1}$ is displayed with top and bottom rows $\mathbf{1}^T$
  and $\Diamond_{1,n+1}$ is stated to be embedded in
  $\{\boldsymbol{x} \cdot \boldsymbol{e}_1 = 1\} \cap \{\boldsymbol{x} \cdot \boldsymbol{e}_{n+1} = 1\}$.
- **Disproof (`Errata.lean`)**:
  - `erratum_xiMatrix_last_row_ne_one` and `erratum_xiMatrix_first_row_ne_one` show the printed off-diagonal
    entries equal `-1 / 3 ≠ 1` for `n = 2`.
  - `erratum_rhombCell_last_not_in_eLast_hyperplane` and
    `erratum_rhombCell_zero_last_not_in_hyperplanes` show `0` lies in both `rhombCell 2 {Fin.last 2}`
    and `rhombCell 2 {0, Fin.last 2}`, violating `x · eₖ = 1`.
  - `erratum_vadd_rhombCell_zero_last_not_in_hyperplanes` shows that even for the shifted cell
    `xiVec 2 0 +ᵥ rhombCell 2 {0, Fin.last 2}`, the vertex `xiVec 2 0` has `x 0 = 2 / 3 ≠ 1` and
    `x 2 = -1 / 3 ≠ 1`.
- **Repair (`VoronoiFaces.lean`)**: Both `rhombCell n {j}` and `xiVec n i +ᵥ rhombCell n {i, j}` lie in
  `EuclideanSpace.zeroSumHyperplane (n + 1)` (`rhombCell_subset_zeroSumHyperplane`), and the facet
  `xiVec n i +ᵥ rhombCell n {i, j}` lies on the bisecting hyperplane
  `{x | ⟪x, eᵢ - eⱼ⟫ = 1}` (`facet_eq_inter_bisector`), which suffices for the main lemmas
  `lem:V.decomp.rhombi` and `lem:rhomb.face`.

# Formalization of *Eccentric graph of trees and their Cartesian products* (`arXiv:2309.06338`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Anita Arora and Rajiv Mishra, *Eccentric graph of trees and their
Cartesian products*, pinned to the latest arXiv TeX source `arXiv:2309.06338v1`
(`Verson2.tex`).

## Formalization Notes

### Source Notes and Formalized Repairs (`arXiv:2309.06338v1`)

This section documents minor hypothesis omissions and typographical/boundary discrepancies encountered
while formalizing `Verson2.tex` (`arXiv:2309.06338v1`, Anita Arora
and Rajiv Mishra, *Eccentric graph of trees and their Cartesian products*, *Discrete Mathematics*
2024, DOI `https://doi.org/10.1016/j.disc.2024.114062`), together with the corresponding
machine-checked counterexamples to the literal text and the sharp repaired statements proved from
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All five items below are local boundary or indexing refinements; every main structural theorem of
the paper (Theorems 1–6, Propositions 1–2, Lemma 1, Corollary 1, and Lemma 3) holds in full
generality.

---

### 1. Distinctness Hypotheses in Lemma 2 (`Verson2.tex:1402-1404`)

- **Source text (`Verson2.tex:1402-1404`)**: For `G = G₁ □ G₂ □ ⋯ □ G_k`, Lemma 2 states that if
  there exists a factor `G_s` (`1 ≤ s ≤ k`) with vertices `u_s ~_{E(G_s)} v_s ~_{E(G_s)} w_s`
  satisfying `max{e(u_s), e(w_s)} ≤ e(v_s)` and a factor `G_t` (`1 ≤ t ≤ k`) with vertices
  `u_t ~_{E(G_t)} v_t ~_{E(G_t)} w_t` satisfying `e(v_t) ≤ min{e(u_t), e(w_t)}`, then `E(G)`
  contains a cycle of length `4`.
- **Implicit conditions**: The proof immediately writes *"Without loss of generality, assume
  `s = 1` and `t = 2`"* (`Verson2.tex:1406`) and exhibits a `4`-vertex cycle whose opposite
  corners differ in coordinate `1` (`u₁` vs. `w₁`) and coordinate `2` (`u₂` vs. `w₂`)
  (`Verson2.tex:1413-1467`). Thus the argument implicitly uses `s ≠ t`, `u_s ≠ w_s`, and
  `u_t ≠ w_t`:
  1. Without `s ≠ t`, taking `G₀ = C₅`, `G₁ = P₂`, `s = t = 0`, and `(u₀, v₀, w₀) = (0, 2, 4)`
     satisfies all literal conditions (including `u₀ ≠ w₀`), whereas `E(C₅ □ P₂)` is isomorphic
     to `C₁₀` and has no `4`-cycle.
  2. Without `u_s ≠ w_s` and `u_t ≠ w_t`, taking `s = 0 ≠ 1 = t`, `G₀ = G₁ = P₂`, and
     `u_i = w_i = 0, v_i = 1` satisfies all literal conditions, whereas `E(P₂ □ P₂) ≅ 2 K₂` is
     acyclic.
- **Formalized counterexamples and sharp repair** (`Papers/arxiv_2309_06338/CartesianProducts.lean`):
  - Counterexample (`s = t`): `Papers.arxiv_2309_06338.counterexample_lemma2_same_factor`
  - Counterexample (`u_s = w_s`, `u_t = w_t`):
    `Papers.arxiv_2309_06338.counterexample_lemma2_equal_endpoints`
  - Repaired Lemma 2 (adding `s ≠ t`, `u_s ≠ w_s`, `u_t ≠ w_t`):
    `Papers.arxiv_2309_06338.exists_four_cycle_eccentricGraph_piBoxProd`

---

### 2. Corner Eccentricity of Grid Graphs `P_m □ P_n` (`Verson2.tex:1681`)

- **Source text (`Verson2.tex:1681`)**: After displaying the four-quadrant eccentricity formulas for
  `P_m □ P_n` (`1 ≤ i₁ ≤ m`, `1 ≤ j₁ ≤ n`), the prose remarks that the corner vertices
  `{(1, 1), (1, n), (m, 1), (m, n)}` have maximum eccentricity equal to `m + n`.
- **Refinement**: By Equation (3) (`e_{P_m □ P_n}(u, v) = e_{P_m}(u) + e_{P_n}(v)`) and the
  preceding quadrant formulas (`Verson2.tex:1675-1680`), each endpoint of `P_m` has eccentricity
  `m - 1` and each endpoint of `P_n` has eccentricity `n - 1`, so the four corner vertices achieve
  maximum eccentricity `(m - 1) + (n - 1) = m + n - 2`.
- **Formalized counterexample and sharp repair** (`Papers/arxiv_2309_06338/GridsAndCycles.lean`):
  - Literal discrepancy (`e(0, 0) = m + n - 2 ≠ m + n` for all `m, n ≥ 2`):
    `Papers.arxiv_2309_06338.natEccent_boxProd_pathGraph_corner_ne_add`
  - Sharp corner maximum-eccentricity theorem:
    `Papers.arxiv_2309_06338.natEccent_boxProd_pathGraph_corners_and_le`

---

### 3. Mixed-Parity Boundary `m = 2` or `n = 2` for `girth(E(P_m □ P_n))` (`Verson2.tex:1690`)

- **Source text (`Verson2.tex:1690`)**: Section 4.2 states that for `G = P_m □ P_n`, the girth of
  `E(G)` is `0` if both `m` and `n` are even, `3` if both `m` and `n` are odd, and `4` if one of
  `m` and `n` is even and the other is odd.
- **Refinement**: Under the paper's standing assumption `|V| ≥ 2` (`m, n ≥ 2`), when one parameter
  is odd (`≥ 3`) and the other equals `2` (for instance `P₃ □ P₂`), `E(P_{2t+1}) ≅ H_t` is
  `C₄`-free of girth `3` while the second factor is `P₂`, so the paper's own **Theorem 5**
  (`Verson2.tex:1569-1578`) places `P_{2t+1} □ P₂` in the girth-`6` regime (`E(P₃ □ P₂) ≅ C₆`).
  The `3`-branch rule holds verbatim whenever `m, n ≥ 4`, while for all `m, n ≥ 2` there is an
  explicit fourth branch of girth `6` when `(m = 2 ∧ Odd n) ∨ (Odd m ∧ n = 2)`.
- **Formalized counterexample and sharp repairs** (`Papers/arxiv_2309_06338/GridsAndCycles.lean`):
  - Boundary counterexample (`(pathGraph 3 □ pathGraph 2).eccentricGraph.girth = 6 ≠ 4`):
    `Papers.arxiv_2309_06338.counterexample_grid_eccentricGraph_girth_three_two`
  - General odd-by-`P₂` family (`girth(E(P_m □ P₂)) = 6` for odd `m ≥ 3`):
    `Papers.arxiv_2309_06338.girth_eccentricGraph_pathGraph_odd_boxProd_two`
  - Sharp `4`-branch classification for all `m, n ≥ 2`:
    `Papers.arxiv_2309_06338.girth_eccentricGraph_boxProd_pathGraph`
  - Exact `3`-branch rule for `m, n ≥ 4`:
    `Papers.arxiv_2309_06338.girth_eccentricGraph_boxProd_pathGraph_of_four_le`

---

### 4. Cycle Step in `E(C_n □ C_m)` for Even `n` and Odd `m` (`Verson2.tex:2006-2012`)

- **Source text (`Verson2.tex:2004-2013`)**: For `C_n □ C_m` with `n` even and `m` odd, Section 4.3
  correctly identifies `E(C_n □ C_m)` as the union of `n / 2` vertex-disjoint cycles of length
  `2m`, and writes each cycle (`1 ≤ i ≤ n / 2`) in 1-indexed form as
  `(i, 1) - (n/2 + i, 2) - (i, 3) - ⋯ - (n/2 + i, m) - (i, m) - ⋯`, stepping by `+1 (mod m)` in
  the second coordinate (which coincides with `⌊m / 2⌋` for `m = 3`, as drawn in Figure 12 for
  `C₄ □ C₃`).
- **Refinement**: By Corollary 1 (`E(C_n □ C_m) = E(C_n) × E(C_m)`), adjacency in `E(C_m)` for odd
  `m = 2b + 1` occurs at distance `⌊m / 2⌋ = b` in `C_m` rather than distance `1` whenever `m ≥ 5`.
  Stepping by `+a (mod 2a)` in `C_{2a}` and `+b (mod 2b + 1)` in `C_{2b+1}` (since `gcd(b, 2b + 1)
  = 1`) traces the `a = n / 2` vertex-disjoint cycles of length `2m = 2(2b + 1)`.
- **Formalized counterexample and sharp repair** (`Papers/arxiv_2309_06338/GridsAndCycles.lean`):
  - Step-`1` non-adjacency for `m = 5` (`¬ Adj (0, 0) (2, 1)` in `E(C₄ □ C₅)`):
    `Papers.arxiv_2309_06338.counterexample_cycle_even_odd_step_one_not_adj`
  - Explicit graph isomorphism `E(C_{2a} □ C_{2b+1}) ≃g a C_{2(2b+1)}`:
    `Papers.arxiv_2309_06338.eccentricGraphBoxProdCycleEvenOddIso`
  - Consecutive step adjacency along each `2(2b + 1)`-cycle:
    `Papers.arxiv_2309_06338.eccentricGraph_boxProd_cycleEvenOdd_adj_succ`

---

### 5. Symmetric `Odd n ∧ Even m` Branch in `girth(E(C_n □ C_m))` (`Verson2.tex:2120-2125`)

- **Source text (`Verson2.tex:2120-2125`)**: The displayed piecewise formula for
  `girth(E(C_n □ C_m))` lists four clauses: `0` if both `n` and `m` are even, `3` if `n = m = 3`,
  `2m` if `n` is even and `m` is odd, and `4` otherwise.
- **Refinement**: Earlier in Section 4.3 (`Verson2.tex:2004`), the case "`n` even and `m` odd" was
  discussed up to commutativity of `C_n □ C_m ≅ C_m □ C_n`. In the displayed summary for general
  ordered `(n, m)` (`n, m ≥ 3`), when `n` is odd and `m` is even (e.g. `C₃ □ C₄`), `E(C_n □ C_m)
  ≅ (m / 2) C_{2n}` has girth `2n` rather than falling into the `otherwise = 4` clause. Note that
  the prose consequence immediately above the display (`Verson2.tex:2118`: the girth of
  `E(C_n □ C_m)` is always even except for `n = m = 3`) holds for all `n, m ≥ 3`.
- **Formalized counterexample and sharp repairs** (`Papers/arxiv_2309_06338/GridsAndCycles.lean`):
  - Ordered-pair counterexample (`(cycleGraph 3 □ cycleGraph 4).eccentricGraph.girth = 6 ≠ 4`):
    `Papers.arxiv_2309_06338.counterexample_cycle_odd_even_eccentricGraph_girth`
  - Sharp symmetric `5`-branch classification (`{0, 3, 2 * m, 2 * n, 4}` for all `n, m ≥ 3`):
    `Papers.arxiv_2309_06338.girth_eccentricGraph_boxProd_cycleGraph`
  - Prose even-girth characterization (`Even girth ↔ ¬ (n = 3 ∧ m = 3)`):
    `Papers.arxiv_2309_06338.even_girth_eccentricGraph_boxProd_cycleGraph_iff`

## Source & Attribution

- **Title**: *Eccentric graph of trees and their Cartesian products*
- **Author(s)**: Anita Arora, Rajiv Mishra
- **Copyright**: Copyright © 2024 Anita Arora, Rajiv Mishra (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.06338 (`arXiv:2309.06338v1`, `Verson2.tex`); DOI:
  https://doi.org/10.1016/j.disc.2024.114062; *Discrete Mathematics* (2024), 114062.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  documentation are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Summary

- **Axioms**: Every declaration in `Papers.arxiv_2309_06338` and its companion `PaperLib`
  libraries compiles with zero `sorry` and zero custom axioms, depending solely on the standard
  Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Even external background facts cited
  in the paper—such as the invertibility of the eccentricity matrix of a star or `P₄` and the
  singularity of all other trees (Mahato et al. [8], cited in Section 1 and Section 5)—are proved
  from first principles rather than assumed.
- **Standing graph conventions (`Verson2.tex:132`)**: All graphs in the paper are simple,
  undirected, finite graphs on `|V| ≥ 2` vertices (`SimpleGraph V` with `[Finite V]` /
  `[Fintype V]` and `[Nontrivial V]`). Paths `P_n` and cycles `C_n` are formalized on canonical
  Mathlib/TauCeti `pathGraph n` and `cycleGraph n` (`Fin n`), binary Cartesian products on `G₁ □ G₂`
  (`SimpleGraph.boxProd`), `k`-fold Cartesian products on `SimpleGraph.piBoxProd`, Kronecker graph
  products on `SimpleGraph.tensorProd`, and matrix Kronecker products on `Matrix.kroneckerMap`
  (`⊗ₖ`).

## Module Architecture

### Reusable `PaperLib` Graph-Theory Libraries

- `PaperLib/Combinatorics/SimpleGraph/EccentricGraph.lean` (`.tex`):
  General theory of `SimpleGraph.natEccent`, `SimpleGraph.IsEccentricTo`,
  `SimpleGraph.eccentricGraph`, `SimpleGraph.eccentMatrix`, graph-isomorphism transport, Cartesian
  (`boxProd` / `piBoxProd`) and Kronecker (`tensorProd`) product eccentricity, Theorem 3 (`girth =
  3` product criterion), and the explicit `E(P_n)` and `E(C_n)` classifications.
- `PaperLib/Combinatorics/SimpleGraph/EccentricGraphTree.lean` (`.tex`):
  Eccentricity structure on finite trees (`SimpleGraph.IsTree`): endpoint maximization along
  diametrical paths (`natEccent_eq_max_dist_of_dist_eq_diam`), leaf necessity for eccentric
  targets (`isLeaf_of_isEccentricTo`), strict eccentricity-chain impossibility (Proposition 1),
  non-empty intersection of diametrical paths in trees, odd-diameter bipartiteness, and the
  `{0, 3, 4}` eccentric-girth trichotomy for trees.

### Paper Modules (`Papers/arxiv_2309_06338*`)

- `Papers/arxiv_2309_06338/`: Umbrella module re-exporting all seven paper modules.
- `Papers/arxiv_2309_06338/Defs.lean`: Section 1 definitions (`distanceMatrix`, `eccentMatrix`,
  Equation (1), `IsEccentricPath`, `IsDiametricalPath`, `HasUniqueDiametricalPath`, `IsC4Free`,
  `oddPathEccentricModel`, `disjointEdgesGraph`, `disjointCyclesGraph`) and the `E(P_n)` and
  `E(C_n)` classifications.
- `Papers/arxiv_2309_06338/TreeStructure.lean`: Section 2 definitions (`IsBranchVertex`,
  `IsStemAt`, `stemInterior`, `diamPathInducedSubgraph`, `diamPathInducedTree`), **Theorem 1**
  (eccentric graph of a tree as union over diametrical-path induced subtrees), **Example 2**
  (12-vertex tree `exampleTree12`), and **Proposition 1**.
- `Papers/arxiv_2309_06338/TreeGirth.lean`: Section 3 tree diametrical-path intersection, the
  Figure 8 non-tree counterexample, and **Theorem 2** (`girth(E(T)) ∈ {0, 3, 4}` with exact
  branch criteria).
- `Papers/arxiv_2309_06338/CartesianProducts.lean`: Sections 4.0 and 4.1 — Definitions 4–5,
  Equations (2)–(3), **Lemma 1**, Figure 10 counterexample (`P₄ □ P₄`), **Corollary 1**,
  **Lemma 2** (counterexamples + sharp repair), **Theorem 3**, **Theorem 4**, and **Theorem 5**
  (`girth(E(T₁ □ ⋯ □ T_k)) ∈ {0, 3, 4, 6}`).
- `Papers/arxiv_2309_06338/GridsAndCycles.lean`: Sections 4.2 and 4.3 — grid `P_m □ P_n`
  four-quadrant eccentricity/adjacency and eccentric girth, cycle product `C_n □ C_m` components
  and eccentric girth, and **Proposition 2** (`E(C_n □ C_n) ≅ C_n □ C_n` for odd `n`).
- `Papers/arxiv_2309_06338/MatrixInvertibility.lean`: Section 5A — **Definition 6** (Kronecker
  product and determinant formula), hypercube antidiagonal Kronecker factorization of
  `ℰ(G □ P₂^m)`, invertibility of shifted star and `P₄` eccentricity matrices, and **Lemma 3**.
- `Papers/arxiv_2309_06338/ProductInvertibility.lean`: Section 5B — **Theorem 6** (invertibility
  of `ℰ(T₁ □ ⋯ □ T_k)` over characteristic-zero fields `K` and over `ℝ`) and the unconditional
  multi-regime witness theorem `witness_nonvacuity_regimes`.

## Claim-by-Claim Correspondence (`Verson2.tex` ↔ Lean 4)

| Source Location (`Verson2.tex`) | Mathematical Content | Lean Declaration(s) in `Papers.arxiv_2309_06338` |
| :--- | :--- | :--- |
| Sec. 1, L133–149, Eq. (1) | Distance matrix `D(G)`, eccentricity `e(u)`, `IsEccentricTo`, eccentric graph `E(G)`, eccentricity matrix `ℰ(G)` | `distanceMatrix`, `distanceMatrix_apply`, `isEccentricTo_iff_dist_eq_natEccent`, `eccentricGraph_adj_iff_dist_eq_min`, `eccentMatrix_apply_eq_ite_distanceMatrix`, `adjMatrix_eccentricGraph_eq_indicator_eccentMatrix` |
| Sec. 1, Def. 1 (L151–153) | Eccentric path & diametrical path (`L154–158`), unique diametrical path | `IsEccentricPath`, `IsDiametricalPath`, `IsDiametricalPath.isEccentricPath`, `HasUniqueDiametricalPath` |
| Sec. 1, L160–179 | `E(P_n)` for `n ∈ {2, 3}`, even `n ≥ 4`, and odd `n ≥ 5` (`H_t`) | `eccentricGraph_pathGraph_eq_top_of_le_three`, `eccentricGraphPathGraphEvenIso`, `eccentricGraphPathGraphEvenOfGtThreeIso`, `oddPathEccentricModel`, `eccentricGraphPathGraphOddIso` |
| Sec. 1, L181–194 | `E(C_n) ≅ (n/2) K₂` (even `n`) and `E(C_n) ≅ C_n` (odd `n`) | `eccentricGraphCycleGraphEvenIso`, `eccentricGraphCycleGraphOddIso` |
| Sec. 2, Def. 2 (L468–470) | Branch vertex (`deg ≥ 3`) & non-leaf property | `IsBranchVertex`, `isBranchVertex_iff_two_lt_degree`, `not_isLeaf_of_isBranchVertex` |
| Sec. 2, Def. 3 (L471–473) | Stem in a tree & nearest-branch characterization | `IsStemAt`, `not_exists_isStemAt_pathGraph`, `isStemAt_iff_nearest_isBranchVertex` |
| Sec. 2, L375–380 (induced tree from diametrical path) | Subtree `T_i` obtained from a diametrical path `P_i` by deleting opposite stems (`d(T_i) = d(T)`, unique diametrical path) | `stemInterior`, `diamPathInducedSubgraph`, `diamPathInducedTree`, `isTree_diamPathInducedTree`, `diam_diamPathInducedTree`, `hasUniqueDiametricalPath_diamPathInducedTree` |
| Sec. 2, **Theorem 1** (L645–648) | `E(T) = ⋃_i E(T_i)` over all diametrical-path induced subtrees `T_i` | `eccentricGraph_eq_iSup_diamPathInducedTree`, `eccentricGraph_eq_iSup_indexed_diamPathInducedTree` |
| Sec. 2, **Example 2** (L659–722) | Concrete 12-vertex tree decomposition | `exampleTree12`, `isTree_exampleTree12` |
| Sec. 2, **Proposition 1** (L877–880) | No `u ~_{E(T)} v ~_{E(T)} w` with `e(u) < e(v) < e(w)` in a tree | `not_exists_adj_eccentricGraph_strictMono_natEccent`, `natEccent_le_or_ge_of_adj_eccentricGraph` |
| Sec. 3, L905 & Fig. 8 (L907–1028) | Every two diametrical paths in a tree intersect; non-tree counterexample | `diametricalPaths_intersect_of_isTree`, `exists_connected_disjoint_diametricalPaths` |
| Sec. 3, **Theorem 2** (L1030–1038) | `girth(E(T))` equals `3` (even `d`), `0` (odd `d`, unique diametrical path), or `4` (otherwise) | `girth_eccentricGraph_eq_of_isTree`, `girth_eccentricGraph_mem_of_isTree`, `girth_eccentricGraph_eq_three_iff_of_isTree`, `girth_eccentricGraph_eq_zero_iff_of_isTree`, `girth_eccentricGraph_eq_four_iff_of_isTree` |
| Sec. 4.0, Def. 4 (L1214), Eqs. (2)–(3) | Cartesian product distance and eccentricity additivity | `dist_boxProd_eq_add`, `natEccent_boxProd_eq_add`, `dist_piBoxProd_eq_sum`, `natEccent_piBoxProd_eq_sum` |
| Sec. 4.0, **Lemma 1** (L1244–1247) & Fig. 10 | Coordinatewise `IsEccentricTo` in `piBoxProd`; projection & `P₄ □ P₄` non-converse | `isEccentricTo_piBoxProd_iff_forall`, `ne_and_eccentricGraph_adj_coord_of_piBoxProd_adj`, `exists_coord_eccentricGraph_adj_not_boxProd_adj_pathGraph_four` |
| Sec. 4.0, Def. 5 (L1390) & **Corollary 1** (L1398–1400) | `E(G₁ □ G₂) = E(G₁) × E(G₂)` under constant factor eccentricities | `eccentricGraph_boxProd_eq_tensorProd_of_const_natEccent`, `eccentricGraphBoxProdIsoTensorProdOfConstNatEccent` |
| Sec. 4.0, **Lemma 2** (L1402–1404) | Sufficient condition for a `4`-cycle in `E(G₁ □ ⋯ □ G_k)` (with counterexamples & repair) | `counterexample_lemma2_same_factor`, `counterexample_lemma2_equal_endpoints`, `exists_four_cycle_eccentricGraph_piBoxProd` |
| Sec. 4.0, **Theorem 3** (L1471–1473) | `girth(E(G₁ □ ⋯ □ G_k)) = 3 ↔ ∀ i, girth(E(G_i)) = 3` | `girth_eccentricGraph_piBoxProd_eq_three_iff` |
| Sec. 4.0, **Theorem 4** (L1483–1486) | Two factors with eccentric girth `> 2` (not all `3`) give girth `4` | `girth_eccentricGraph_piBoxProd_eq_four`, `girth_eccentricGraph_piBoxProd_mem_three_four` |
| Sec. 4.1, **Theorem 5** (L1569–1578) | `{0, 3, 6, 4}` eccentric-girth classification for `T₁ □ ⋯ □ T_k` | `girth_eccentricGraph_piBoxProd_trees`, `girth_eccentricGraph_piBoxProd_trees_mem` |
| Sec. 4.2, L1675–1690 | `P_m □ P_n` quadrant eccentricities, corner adjacencies, and eccentric girth | `natEccent_boxProd_pathGraph_quadrants`, `natEccent_boxProd_pathGraph_eq_ite`, `natEccent_boxProd_pathGraph_corner_ne_add`, `natEccent_boxProd_pathGraph_corners_and_le`, `eccentricGraph_boxProd_pathGraph_adj_corners`, `counterexample_grid_eccentricGraph_girth_three_two`, `girth_eccentricGraph_boxProd_pathGraph`, `girth_eccentricGraph_boxProd_pathGraph_of_four_le` |
| Sec. 4.3, L2000–2125 | `E(C_n □ C_m)` structure (even–even, even–odd, `C₃ □ C₃`) and eccentric girth | `eccentricGraphBoxProdCycleEvenEvenIso`, `counterexample_cycle_even_odd_step_one_not_adj`, `eccentricGraphBoxProdCycleEvenOddIso`, `eccentricGraph_boxProd_cycleEvenOdd_adj_succ`, `girth_eccentricGraph_boxProd_cycleGraph_three`, `counterexample_cycle_odd_even_eccentricGraph_girth`, `girth_eccentricGraph_boxProd_cycleGraph`, `even_girth_eccentricGraph_boxProd_cycleGraph_iff` |
| Sec. 4.3, **Proposition 2** (L2131–2133) | `E(C_n □ C_n) ≅ C_n □ C_n` for odd `n` | `eccentricGraphBoxProdCycleGraphOddSelfIso`, `nonempty_eccentricGraph_boxProd_cycleGraph_iso_self_of_odd` |
| Sec. 5, Def. 6 (L2153–2164) & L2203–2230 | Matrix Kronecker product `⊗ₖ`, determinant formula, and hypercube antidiagonal decomposition | `kronecker_apply_eq`, `det_kronecker_eq`, `shiftedEccentMatrix`, `hypercubeAntidiag`, `hypercubeAntidiag_mul_self`, `eccentMatrix_boxProd_boxPower_pathGraph_two_eq_kronecker` |
| Sec. 5, **Lemma 3** (L2166–2169) | Non-invertibility of `ℰ(T □ P₂^m)` when `T` is neither a star nor `P₄` | `det_eccentMatrix_boxProd_boxPower_pathGraph_two_eq_zero`, `not_isUnit_eccentMatrix_boxProd_boxPower_pathGraph_two` |
| Sec. 5, **Theorem 6** (L2194–2197) | Necessary and sufficient criterion for invertibility of `ℰ(T₁ □ ⋯ □ T_k)` | `isUnit_eccentMatrix_piBoxProd_trees_iff`, `isUnit_eccentMatrix_piBoxProd_trees_real_iff` |
| Multi-regime witness | Concrete trees & products jointly inhabiting girths `0, 3, 4, 6` and invertible/singular matrices | `witness_nonvacuity_regimes` |

## Proof Note on Section 5 (Theorem 6 Converse)

In the converse proof of **Theorem 6** (`Verson2.tex:2249`), when at least two trees in
`T₁ □ ⋯ □ T_k` are non-isomorphic to `P₂`, the prose writes *"Without loss of generality, let `T₁`
be a tree which is neither a star nor `P₄`"*. When every non-`P₂` factor IS a star or `P₄` (for
example, a product of two stars `S_a □ S_b` with `a, b ≥ 2`, such as `P₃ □ P₃`, or `P₄ □ P₄`),
that reduction does not apply directly, although the statement of Theorem 6 remains completely
valid. In `Papers/arxiv_2309_06338/ProductInvertibility.lean`
(`det_eccentMatrix_piBoxProd_eq_zero_of_two_non_p2`), we prove directly that whenever two distinct
tree factors `T_s, T_t` (`s ≠ t`) are not isomorphic to `P₂`, fixing a non-leaf vertex `m_t` on a
diametrical path of `T_t` forces `¬ IsEccentricTo m_t y_t` for every `y_t`, which produces an
explicit rational row-dependence across `V_s` both when `diam(T_s) = 2` (star factor) and when
`diam(T_s) ≥ 3` (including `P₄`).

See [Formalization Notes](#formalization-notes) for the five minor boundary/indexing discrepancies in the source text
and their formalized counterexamples and repairs.

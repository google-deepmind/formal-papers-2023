# Formalization of Laky & Zavala (`arXiv:2311.11740`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daniel J. Laky and Victor M. Zavala, *"A Fast and Scalable Computational Topology Framework for the Euler Characteristic"* (`arXiv:2311.11740`, DOI `10.1039/D3DD00226H`).

## Source & Attribution

- **Title**: *A Fast and Scalable Computational Topology Framework for the Euler Characteristic*
- **Author(s)**: Daniel J. Laky, Victor M. Zavala
- **Copyright**: Copyright © 2023 Daniel J. Laky, Victor M. Zavala (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11740 (`arXiv:2311.11740v1`); DOI: https://doi.org/10.1039/D3DD00226H
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization verifies the complete mathematical and algorithmic framework of Section 2 and the Appendix of Laky and Zavala (`arXiv:2311.11740`): computing Euler characteristic (EC) curves and complementary geometric descriptors (area, perimeter, volume, surface area, and 3D boundary dihedral crease length) for 2D and 3D scalar fields in a single pass over grid vertices via local symmetry-classified bitmaps and incremental birth/death histograms. All theorems live under `namespace Papers.arxiv_2311_11740` and are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Structure

- `Papers/arxiv_2311_11740/`: Root module exporting all submodules.
- `Papers/arxiv_2311_11740/CubicalComplex.lean`: 2D and 3D cubical complexes, Equations (2.1)–(2.3), 8-C / 4-C / dual 4-C connectivity, and global geometric descriptors (`area2D`, `perimeter2D`, `volume3D`, `surfaceArea3D`, `perimeter3D`).
- `Papers/arxiv_2311_11740/Bitmap2D.lean`: 16 binary $2 \times 2$ vertex neighborhoods, $D_4$ symmetry action (`DihedralGroup 4`), bijection onto the 6 Table 1 classes, verification of all Table 1 columns, global vertex-sum decompositions, and primal/dual 4-C equivalence.
- `Papers/arxiv_2311_11740/Algorithms2D.lean`: Algorithms 1 and 2 (`alg:2D_contributions_serial`, `alg:2D_contributions_parallel`), tie-tolerant birth/death histogram telescoping, exact 2D descriptor curve recovery, parallel and low-memory equivalence, 8-bit 2D storage (`10280` bytes), and the `ELSIF` discrepancy witness.
- `Papers/arxiv_2311_11740/OctahedralOrbits3D.lean`: 256 binary $2 \times 2 \times 2$ vertex neighborhoods, full octahedral group $O_h$ (order 48) acting by Euclidean isometries on `{0, 1}³ ⊂ EuclideanSpace ℝ (Fin 3)`, Equation (2.4) pairwise Euclidean distance sum $f_{\mathrm{adj}}$, exact symbolic separation in $\mathbb{Z}[\sqrt{2}, \sqrt{3}]$, and bijection onto the 22 Table 2 classes.
- `Papers/arxiv_2311_11740/Bitmap3D.lean`: Genuine local 3D cell contributions, $O_h$-invariance, exact verification of Table 2, local face-incidence parity obstruction, and the Table 2 Row 10 area discrepancy witness.
- `Papers/arxiv_2311_11740/Bitmap3DGlobal.lean`: Global 3D vertex-sum decompositions and Table 2 weighted-sum identities for 26-C EC, surface area, volume, and 3D perimeter.
- `Papers/arxiv_2311_11740/Algorithms3D.lean`: Algorithms 3 and 4 (`alg:3D_contributions_serial`, `alg:fill_data_3D`), tie-tolerant 3D histogram telescoping, exact 3D descriptor curve recovery, parallel and low-memory 3D equivalence, 8-bit 3D storage (`43176` bytes), and the Algorithm 3 3-voxel branch discrepancy proof.
- `Papers/arxiv_2311_11740/Witnesses.lean`: Non-degenerate 2D and 3D filtration witnesses (`ringField2D`, `checker2D`, `shellField3D`, and the global Table 2 Row 10 counterexample `clawField3D`).

## Formalized Results

| Source Item (`main.tex`) | Lean 4 Declarations (`Papers.arxiv_2311_11740.*`) |
| --- | --- |
| Eq. (2.1) EC formula (`eqn:EC_formula`, `main.tex:160`) | `CubicalComplex2D.eulerChar`, `CubicalComplex3D.eulerChar` |
| Eq. (2.2) Sublevel filtration (`eqn:sublevel_set`, `main.tex:175`) | `sublevelSet2D`, `sublevelComplex2D`, `sublevelSet2D_mono`, `sublevelSet3D`, `sublevelComplex3D`, `sublevelSet3D_mono` |
| Eq. (2.3) Inclusion-exclusion (`eqn:inclusion_exclusion`, `main.tex:186`) | `CubicalComplex2D.eulerChar_union`, `CubicalComplex3D.eulerChar_union` |
| 2D $2^4 = 16$ neighborhoods & 6 $D_4$-orbits (`main.tex:215`) | `card_neighborhood2D`, `orbit2DEquivPattern2D`, `card_orbits2D` |
| Table 1 (`tab:2D_bitmap_contributions`, `main.tex:228-242`) | `localV8_eq_table1`, `localV4_eq_table1`, `localE_eq_table1`, `localF_eq_table1`, `localEC8_eq_table1`, `localEC4_eq_table1`, `localPerimeter2D_eq_table1`, `localArea2D_eq_table1` |
| 2D global decompositions & 4-C primal/dual duality (`main.tex:225, 245`) | `sum_localEC8_eq`, `sum_localEC4_eq_primal`, `sum_localEC4_eq_dual`, `eulerChar4C_eq_dualEulerChar4C`, `eulerChar8C_eq_weighted_patternCount2D`, `eulerChar4C_eq_weighted_patternCount2D`, `perimeter2D_eq_weighted_patternCount2D`, `area2D_eq_weighted_patternCount2D`, `sum_patternCount2D_eq_total_vertices` |
| Algorithm 1 (`alg:2D_contributions_serial`, `main.tex:255-289`) | `fillData2D_le_iff`, `sum_vertexNet2D_eq_indicator`, `serialCount2D_eq_patternCount2D`, `serialBackCalcQ0_2D_eq_patternCount2D`, `serialEC8Curve_eq`, `serialEC4Curve_eq`, `serialPerimeterCurve2D_eq`, `serialAreaCurve2D_eq` |
| Algorithm 2 (`alg:2D_contributions_parallel`, `main.tex:298-336`), Low-memory (§2.3), 8-bit 2D storage (`main.tex:295`) | `parallelIn2D_eq_serial`, `parallelOut2D_eq_serial`, `fillData2DLowMem_eq`, `storage_8bit_2D` |
| 3D $2^8 = 256$ neighborhoods, $O_h$ (order 48) & 22 orbits (`main.tex:340`) | `card_neighborhood3D`, `card_octahedralGroup`, `dist_cubePoint_actCube`, `orbit3DEquivPattern3D`, `card_orbits3D` |
| Eq. (2.4) $f_{\mathrm{adj}}$ & complete orbit separation (`main.tex:383-387`) | `fAdj`, `fAdj_eq_sum_lt`, `fAdj_map_actCube`, `fAdj_eq_pairCounts`, `effectiveFAdj_eq_table2`, `table2FAdj_strict_separation`, `table2FAdj_injective_on_voxelCount`, `same_orbit3D_iff_card_and_fAdj_eq` |
| Table 2 (`tab:3D_bitmap_contributions`, `main.tex:352-374`) | `localV3D_eq_table2`, `localE3D_eq_table2`, `localF3D_eq_table2`, `localVox3D_eq_table2`, `localEC3D_eq_table2`, `localArea3D_eq_table2`, `localVolume3D_eq_table2`, `localPerimeter3D_eq_table2` |
| 3D global decompositions & empty-type back-calculation (`main.tex:340`) | `sum_localV3D_eq`, `sum_localE3D_eq`, `sum_localF3D_eq`, `sum_localVox3D_eq`, `sum_localEC3D_eq`, `sum_localArea3D_eq`, `sum_localVolume3D_eq`, `sum_localPerimeter3D_eq`, `sum_patternCount3D_eq_total_vertices`, `eulerChar26C_eq_weighted_sum`, `surfaceArea3D_eq_weighted_sum`, `volume3D_eq_weighted_sum`, `perimeter3D_eq_weighted_sum` |
| Algorithm 3 (`alg:3D_contributions_serial`, `main.tex:901-940`) & Algorithm 4 (`alg:fill_data_3D`, `main.tex:942-972`), Parallel/Low-memory 3D, 8-bit 3D storage (`main.tex:340`) | `fillData3D_le_iff`, `stagePattern3D_eq_classify3D`, `sum_vertexNet3D_eq_indicator`, `serialCount3D_eq_patternCount3D`, `serialBackCalcQ0_3D_eq_patternCount3D`, `serialEC26Curve_eq`, `serialSurfaceAreaCurve3D_eq`, `serialVolumeCurve3D_eq`, `serialPerimeterCurve3D_eq`, `parallelIn3D_eq_serial`, `parallelOut3D_eq_serial`, `fillData3DLowMem_eq`, `storage_8bit_3D` |
| Concrete 2D & 3D filtration witnesses | `witness_2D_ring_filtration`, `witness_2D_diagonal_8C_vs_4C`, `witness_3D_hollow_shell_filtration`, `witness_3D_claw_table2_row10_global` |

## Formalization Notes

During formal verification of `main.tex` (`arXiv:2311.11740`), three minor typographical discrepancies in the pseudocode and Table 2 were identified, witnessed by compiling counterexamples, and repaired in the formalized theorems:

1. **Algorithms 1 and 2 (`main.tex:266-275`, `main.tex:309-318`) — `ELSIF` instead of independent `IF` guards**:
   The 2D neighborhood-fill pseudocode writes `IF i > 0 ∧ j > 0 ... ELSIF i > 0 ∧ j < w ...` and `IF i < h ∧ j > 0 ... ELSIF i < h ∧ j < w ...`. At any interior grid vertex ($0 < i < h$, $0 < j < w$), the `ELSIF` branches do not execute, leaving `data[1]` and `data[3]` at the sentinel value `M + 1` (by contrast, Algorithm 4 `fill_data_3D` at `main.tex:947-970` uses eight independent `IF` statements). `Papers.arxiv_2311_11740.alg2D_elsif_fill_discrepancy` exhibits an explicit $2 \times 2$ witness comparing the literal `fillData2DLiteral` against the repaired independent-`IF` fill `fillData2D`, under which Algorithm 1 (`serialCount2D_eq_patternCount2D`) and Algorithm 2 (`parallelIn2D_eq_serial`, `parallelOut2D_eq_serial`) are exact for all thresholds $c \le M$. (Note also standard pseudocode shorthand in Algorithms 1–3 where `data[k]` denotes the sorted value `data[pos[k]]`.)

2. **Table 2, Row 10 (`main.tex:361`, 4-voxel corner-star `q4_1`, $f_{\mathrm{adj}} = 3 + 3\sqrt{2} \approx 7.243$) — `Area` printed as `1.75` instead of `1.5`**:
   The 4-voxel corner-star neighborhood has `F = 9 * (0.25)` consisting of 3 shared interior quarter-faces and 6 exterior boundary quarter-faces, giving a true local boundary surface area contribution of $6 \times 0.25 = 1.5$ rather than `1.75`. More generally, `Papers.arxiv_2311_11740.localArea3D_add_two_mul_interior` proves the exact local incidence identity $4 \cdot \mathrm{Area}(N) + 2 \cdot (4 \cdot F_{\mathrm{int}}(N)) = 3 \cdot |\mathcal{V}(N)|$, and `Papers.arxiv_2311_11740.localArea3D_ne_seven_fourths_of_even` shows that no configuration with an even number of active voxels can have local area $7/4 = 1.75$. `Papers.arxiv_2311_11740.table2_row10_area_discrepancy` documents the local discrepancy on `Pattern3D.q4_1.rep`, and `Papers.arxiv_2311_11740.witness_3D_claw_table2_row10_global` gives a $2 \times 2 \times 2$ global counterexample whose true surface area is `18`, matching repaired `table2Area`, while literal `table2AreaLiteral` sums to `73 / 4 = 18.25`. All other 21 rows and all other columns of Table 2 agree identically with the geometric definitions (`local*_eq_table2`).

3. **Algorithm 3, 3-voxel branch (`main.tex:926-928`) — checks `adjacency[0]` and `< √3` instead of `adjacency[1]` and `< 3√2`**:
   Lines 926–928 compare `adjacency[0]` ($= f_{\mathrm{adj}}(\mathrm{pos}[0, 1]) \le \sqrt{3}$) against `1 + √2 + √3` and then `< √3`. Because `adjacency[0] ≤ √3 < 1 + √2 + √3` holds for every ordering of the 8 voxels, the first branch always triggers and the `ELSIF`/`ELSE` branches are unreachable. `Papers.arxiv_2311_11740.alg3D_three_voxel_branch_discrepancy` proves universally that `classify3VoxelLiteral pos = .q3_0` for every `pos : Equiv.Perm (Fin 8)` and gives concrete permutations for `q3_1` and `q3_2` misclassified as `q3_0`, whereas the repaired `stagePattern3D` (evaluating `adjacency[1] = fAdj (prefixSet pos 3)` against `1 + √2 + √3` and `3√2`, together with the exact Table 2 thresholds for 4-, 5-, and 6-voxel stages) is proved exact in `stagePattern3D_eq_classify3D` and `serialCount3D_eq_patternCount3D`.

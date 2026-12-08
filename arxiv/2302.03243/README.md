# The Extension of the Desargues Theorem, the Converse, Symmetry and Enumeration (`arXiv:2302.03243v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Aiden A. Bruen, *"The Extension of the Desargues Theorem, the Converse, Symmetry and Enumeration"* (`arXiv:2302.03243v1`), covering all definitions, constructions, intermediate lemmas, propositions, theorems, examples, and remarks across Sections 2–12 of `BruenDesarguesExtension.tex`.

**Scope & Axioms**: All formalizations, non-vacuity witnesses, and boundary counterexamples are proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, using canonical projective-geometry types from `Mathlib` and `PaperLib` (`ℙ K V`, `Projectivization.Subspace`, `Projectivization.Independent`, `Projectivization.joinLine`, `Projectivization.InGeneralPosition`, `Projectivization.IsProjectiveFrame`, `Projectivization.Subspace.dualAnnihilator`, and `PaperLib.LinearAlgebra.Projectivization.{Subspace,Frame,Collineation.Lattice}`).

## Formalization Notes

The following discrepancies were identified while formalizing Aiden A. Bruen, *"The Extension of the Desargues Theorem, the Converse, Symmetry and Enumeration"* (`arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`). All counterexamples, witnesses, and amended statements below are formally verified in Lean 4 under standard Lean axioms.

---

### 1. Theorem 3.1 & Theorem 3.5: Missing `n ≥ 3` Dimension Hypothesis (`Erratum #1`)

* **Source location**: `arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`, Section 3, Theorem 3.1 (, lines 399–407) and Theorem 3.5 (lines 578–585).
* **Note**: Theorem 3.1 and Theorem 3.5 state that for any two `n`-simplexes `A, B` in `Σ_n` that share no point or face, if all corresponding edges `A_i A_j` and `B_i B_j` intersect, then `A` and `B` are in perspective from a point `V` (and Theorem 3.5 adds that the edge meets span a hyperplane). At `n = 2` (planar triangles in `Σ_2`), every pair of distinct lines in a plane intersects, so two vertex- and side-disjoint triangles need not be in perspective from a point.
* **Counterexample**: [`erratum_one_counterexample`](Papers/arxiv_2302_03243/DesarguesCounterexamples.lean) constructs over every division ring `K` two vertex- and edge-disjoint triangles `A, B : Fin 3 → ℙ K (Fin 3 → K)` (`A` the coordinate basis and `B` given by `[1, 1, 0], [0, 1, 1], [1, 1, 1]`) whose corresponding sides intersect pairwise (`joinLine (A i) (A j) ⊓ joinLine (B i) (B j)` nonempty for all `i ≠ j`), yet no `V₀ : ℙ K (Fin 3 → K)` satisfies `InPerspectiveFromPoint A B V₀`.
* **Formalized resolution**: `existsUnique_inPerspectiveFromPoint_of_edge_meets`, `exists_inPerspectiveFromPoint_of_edge_meets`, and `exists_inPerspectiveFromPoint_and_hyperplane_of_edge_meets` in [`SimplexDesargues.lean`](Papers/arxiv_2302_03243/SimplexDesargues.lean) require `3 ≤ n`; at `n = 2`, `existsUnique_inPerspectiveFromPoint_fin_three_of_isCollinear` proves the converse when the three edge-intersection points are collinear.

---

### 2. Theorem 3.4(a), Theorem 3.5, & Theorem 7.1: Center on a Vertex of `A` or `B` (`Erratum #2`)

* **Source location**: `arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`, Section 3, Theorem 3.4(a) (, lines 523–543) & Theorem 3.5 (lines 578–585); Section 7, Theorem 7.1 (, lines 885–903).
* **Note**: Theorem 3.4(a) states that when two disjoint `n`-simplexes `A, B` (sharing no points or faces) are in perspective from `V₀`, no intersection `P_{ij}` of corresponding edges lies in `A`, `B`, or `{V₀}`. Similarly, Theorem 7.1 claims equivalence between `A` and `B` sharing no common face and `V₀` avoiding all faces of `A` and `B`, and embeds `(A, B, V₀)` as an `(n + 3)`-arc section. Both fail when `V₀ ∈ Set.range A ∪ Set.range B`: if `V₀ = B 0`, then `DisjointSimplexes A B` can still hold, while `B 0` lies in `simplexFace B 1`, the edge meet `joinLine (A 0) (A 1) ⊓ joinLine (B 0) (B 1)` can equal `A 1`, and no `(n + 3)`-arc section can realize `(A, B, V₀)`.
* **Counterexample**:
  * [`erratum_two_counterexample`](Papers/arxiv_2302_03243/DesarguesCounterexamples.lean) constructs two `3`-simplexes `A, B` in `ℙ ℚ (Fin 4 → ℚ)` satisfying `IsSimplex A`, `IsSimplex B`, `DisjointSimplexes A B`, and `InPerspectiveFromPoint A B (B 0)`, for which `A 1 ∈ joinLine (A 0) (A 1) ⊓ joinLine (B 0) (B 1)` and `B 0 ∈ simplexFace B 1`.
  * [`not_exists_arc_section_of_mem_range`](Papers/arxiv_2302_03243/ExtendedDesargues.lean) proves in general (`1 ≤ n`, arbitrary field `F`) that whenever `V₀ ∈ Set.range A ∪ Set.range B`, no `(n + 3)`-arc `Γ` and hyperplane `H` can realize `(A, B, V₀)` as `(1, k+2), (2, k+2), (1, 2)`.
* **Formalized resolution**: Parts (b), (c), and (d) of Theorem 3.4 hold unconditionally (`SimplexDesargues.lean`), while `edge_meets_disjoint_of_not_mem_range` (`SimplexDesargues.lean`), `noCommonFace_iff_notMem_face` (`ExtendedDesargues.lean`), and `exists_arc_section_of_perspective` (`ExtendedDesargues.lean`) include `V₀ ∉ Set.range A ∧ V₀ ∉ Set.range B`. Conversely, `disjoint_and_notMem_range_of_notMem_simplexFace` (`ExtendedDesargues.lean`) proves that `∀ i, V₀ ∉ simplexFace A i ∧ V₀ ∉ simplexFace B i` unconditionally implies both `DisjointSimplexes A B` and `V₀ ∉ Set.range A ∧ V₀ ∉ Set.range B`.

---

### 3. Remark 4.2: Theorem 3.1 Holds in `PG(3, 2)`; The `10 > 7` Bound Rules Out 5-Arcs (`Erratum #3`)

* **Source location**: `arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`, Section 4, Remark 4.2 (lines 629–637).
* **Note**: Remark 4.2 states that over `F = GF(2)` Theorem 3.1 fails at `n = 3`, arguing via a `5`-arc section of `7 + 3 = 10 > 7` points in `PG(2, 2)`. However, Theorem 3.1 (`exists_inPerspectiveFromPoint_of_edge_meets` in `SimplexDesargues.lean`) holds at `n = 3` over every division ring, including `ZMod 2`, and `PG(3, 2)` genuinely contains pairs of disjoint `3`-simplexes in perspective from an external point `V₀` whose corresponding edges intersect pairwise. The `10 > 7` counting argument in `PG(2, 2)` is instead a valid refutation of a `5`-arc in `PG(3, 2)` disjoint from a plane `H` (and hence of two disjoint triangles in `PG(2, 2)` in perspective from an external point `V₀`).
* **Witness & obstruction**:
  * [`erratum_three_pg32_witness`](Papers/arxiv_2302_03243/DesarguesCounterexamples.lean) constructs over `ZMod 2` (`PG(3, 2)`) two `3`-simplexes `A, B : Fin 4 → ℙ (ZMod 2) (Fin 4 → ZMod 2)` with `DisjointSimplexes A B`, `InPerspectiveFromPoint A B V₀`, `V₀ ∉ Set.range A ∧ V₀ ∉ Set.range B` (`V₀ = [1, 1, 1, 1]`), and nonempty edge meets `joinLine (A i) (A j) ∩ joinLine (B i) (B j)` for all `i ≠ j`.
  * [`not_exists_five_arc_disjoint_hyperplane_card_two`](Papers/arxiv_2302_03243/ArcSections.lean) formalizes the `10 > 7` pigeonhole obstruction refuting any `5`-arc in `PG(3, 2)` disjoint from a plane, and [`not_exists_disjoint_triangles_inPerspective_card_two`](Papers/arxiv_2302_03243/ExtendedDesargues.lean) proves the matching obstruction for two disjoint triangles in `PG(2, 2)` in perspective from `V₀ ∉ Set.range A ∪ Set.range B`.

---

### 4. Theorem 10.2(c): Ambient Dimension of `Z_n` Is `Σ_{n-3}`, Not `Σ_{n-2}` (`Erratum #4`)

* **Source location**: `arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`, Section 10, Theorem 10.2(c) (, lines 1280 & 1308).
* **Note**: In Theorem 10.2(b), the edge intersections `Z_n` of the `(n - 1)`-semi-simplexes `C, D` arise from sectioning an `(n - 1)`-point subset `{5, ..., n + 3}` (1-based) of the arc `Γ` by `H`. By Theorem 5.2 (`t = n - 2`, since `t + 1 = n - 1`), the subspace spanned by `Z_n` has projective dimension `t - 1 = n - 3` (`Σ_{n-3}`, vector `finrank = n - 2`), rather than `Σ_{n-2}`, and contains two perspective `(n - 3)`-semi-simplexes `E, F` of `n - 3` vertices each. (At `n = 4`, `Z_4` consists of `\binom{3}{2} = 3` collinear points spanning a line `Σ_1`, not a plane `Σ_2`.)
* **Witness & repair**: [`exists_section_Z_finrank_eq_two_of_n_eq_four`](Papers/arxiv_2302_03243/SelfReplication.lean) constructs an explicit `7`-arc avoiding a hyperplane `H` in `ℙ ℚ (Fin 6 → ℚ)` (`n = 4`) whose subset `Z_4` has cardinality `3` and spans a subspace of vector `finrank = 2` (`projDim = 1`, `Σ_1`). [`twoSimplexes_arc_self_replication_part_c`](Papers/arxiv_2302_03243/SelfReplication.lean) and [`twoSimplexes_arc_self_replication`](Papers/arxiv_2302_03243/SelfReplication.lean) prove the exact dimension `finrank K₂ = n - 2`, `projDim K₂ = n - 3`, and perspective `(n - 3)`-semi-simplexes `E, F` for all `4 ≤ n`.

---

### 5. Theorem 11.1: Omitted Vertex-Avoidance Hypothesis on `joinLine V₁ V₂` (`Erratum #5`)

* **Source location**: `arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`, Section 11, Theorem 11.1 (lines 1353–1359).
* **Note**: In the motivating arc-section discussion (lines 1341–1342), neither semi-simplex `A, B` perspective from `(1, 2)` is allowed to contain the remaining centers `(1, 3)` or `(2, 3)` on the line of centers. Theorem 11.1 omits this condition when formulating the abstract statement for three semi-simplexes `A, B, C` in `Σ_n` pairwise perspective from three collinear points `V₁, V₂, V₃`. If vertices of `A, B, C` lie on `joinLine V₁ V₂`, the pairwise edge intersections need not lie in a common hyperplane of `Σ_n` (even when `span A`, `span B`, `span C` are pairwise distinct).
* **Counterexample**: [`exists_collinear_semiSimplexes_no_common_hyperplane_of_mem_line`](Papers/arxiv_2302_03243/CollinearExtensions.lean) exhibits three `3`-semi-simplexes `A, B, C` in `ℙ ℚ (Fin 4 → ℚ)` (`Σ_3`) with pairwise distinct spans `span A, span B, span C` that are pairwise perspective from three distinct collinear centers `V₁, V₂, V₃`, with `A 0, B 0, C 0 ∈ joinLine V₁ V₂`, such that four pairwise edge-intersection points are linearly independent (`ℚ^4`-spanning) and no hyperplane `W < ⊤` contains all pairwise edge meets.
* **Formalized resolution**: [`semiSimplexes_edge_axis_of_collinear_centers`](Papers/arxiv_2302_03243/CollinearExtensions.lean) and [`semiSimplexes_perspective_of_collinear_centers`](Papers/arxiv_2302_03243/CollinearExtensions.lean) assume `(∀ k, A k ∉ joinLine V₁ V₂ ∧ B k ∉ joinLine V₁ V₂ ∧ C k ∉ joinLine V₁ V₂)` (together with pairwise distinctness of `span A`, `span B`, `span C` for `t`-subspace perspectivity) and prove existence of a common `(n - 2)`-axis `K ≤ W ≤ H` and full `t`-subspace perspectivity over any division ring for `2 ≤ n`.

---

### 6. Note on Section 9 Edge-Intersection Index Print (`n = 4`, )

* **Source location**: `arXiv:2302.03243v1`, `BruenDesarguesExtension.tex`, Section 9, , line 1186.
* **Note**: For the two perspective triangles `{(3, 5), (3, 6), (3, 7)}` and `{(4, 5), (4, 6), (4, 7)}` with center `(3, 4)` (1-based arc indices in `X = {3, 4, 5, 6, 7}`), line 1186 prints the three intersections of corresponding triangle sides as `{(4, 5), (4, 6), (4, 7)}` instead of `{(5, 6), (5, 7), (6, 7)}`. [`sigmaFive_tenPoint_symmetric_persp`](Papers/arxiv_2302_03243/ConfigSymmetry.lean) formalizes the exact edge-meet triple `{(c, d)}` on the axis line `π₁ ⊓ π₂` for every choice of center `(a, b)`.

## Source & Attribution

- **Title**: *The Extension of the Desargues Theorem, the Converse, Symmetry and Enumeration*
- **Author(s)**: Aiden A Bruen
- **Copyright**: Copyright © 2023 Aiden A Bruen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03243 (`arXiv:2302.03243v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

Umbrella entry point: [Papers/arxiv_2302_03243/](Papers/arxiv_2302_03243/). All declarations lie strictly inside `namespace Papers.arxiv_2302_03243`.

| Module | Source Coverage | Key Formalized Results |
|:--- |:--- |:--- |
| [SimplexBasics.lean](Papers/arxiv_2302_03243/SimplexBasics.lean) | Sec. 2 (`section:preliminaries`), Sec. 3, Sec. 8 Def. 8.1 | `projDim`, Grassmann identity `projDim_sup_add_projDim_inf_eq`, `projDim_dualAnnihilator`, `IsSimplex`, `simplexSubspan`, `simplexFace`, `IsSimplex.dualSimplex`, `DisjointSimplexes`, `InPerspectiveFromPoint`, `InPerspectiveFromHyperplane`, dual face reciprocity `inPerspectiveFromPoint_iff_dualSimplex_face_le` |
| [SimplexDesargues.lean](Papers/arxiv_2302_03243/SimplexDesargues.lean) | Sec. 3 (`section:DesInNDim`: Thm 3.1, Lem 3.2, Thm 3.3, Thm 3.4, Thm 3.5), Sec. 8 Thm 8.3 | Division-ring edge-meet distinctness `edge_meet_ne_of_pair_ne`, subspace intersection dimensions (`finrank_simplexSubspan_inf_eq_of_edge_meets`, `finrank_iInf_simplexFace_sup_eq_of_edge_meets`), converse Desargues `existsUnique_inPerspectiveFromPoint_of_edge_meets` (`3 ≤ n`) & planar `existsUnique_inPerspectiveFromPoint_fin_three_of_isCollinear`, coupled 4-part Desargues `two_simplexes_in_perspective_four_parts`, strong converse `exists_inPerspectiveFromPoint_and_hyperplane_of_edge_meets`, and hyperplane-to-point perspectivity `exists_inPerspectiveFromPoint_of_inPerspectiveFromHyperplane` |
| [DesarguesCounterexamples.lean](Papers/arxiv_2302_03243/DesarguesCounterexamples.lean) | Sec. 3, Sec. 4 Remark 4.2, Sec. 8 | Non-vacuity `ℚ^4` witness `exists_inPerspectiveFromPoint_fin_four_rat`; counterexamples `erratum_one_counterexample` (`n = 2` over any division ring), `erratum_two_counterexample` (`n = 3` over `ℚ` with `V₀ = B 0`), and `PG(3, 2)` witness `erratum_three_pg32_witness` over `ZMod 2` |
| [HyperplaneLift.lean](Papers/arxiv_2302_03243/HyperplaneLift.lean) | Sec. 12 (`section:fourthProof`, Thm 12.1) | Conway–Ryba single-vertex `(n + 1)`-dimensional lift & projection in `ℙ K (V × K)`: planar `conway_ryba_planar_edge_meets_collinear` (`n = 2`) and general `exists_hyperplane_edge_meets_of_inPerspectiveFromPoint` (`2 ≤ n`) |
| [ArcCoords.lean](Papers/arxiv_2302_03243/ArcCoords.lean) | Sec. 4 (`section:ArcsAndCoordSystems`, Thm 4.1) | `IsHyperplane`, `IsArc` (`isArc_iff_forall_card_eq_simplex`), `IsCoordSystem` (`isCoordSystem_iff_isProjectiveFrame`), `exists_coordSystem_disjoint_hyperplane` (`1 ≤ n`, `2 < ENat.card F`), and `ℚ` witness `exists_coordSystem_disjoint_hyperplane_fin_three_rat` |
| [ArcSections.lean](Papers/arxiv_2302_03243/ArcSections.lean) | Sec. 4 Remark 4.2, Sec. 5 (`section:secCoordSysByHyperplane`), Sec. 9 defs | `not_exists_five_arc_disjoint_hyperplane_card_two` (`PG(3, 2)`), `hyperplaneSectionPoint`, `example_completeQuadrilateral`, `example_completeQuadrilateral_projection`, `section_subset_finrank` (Thm 5.2), `section_subspace_injOn` & `ncard_section_subspace_image` (Thm 5.3), canonical configuration sets `configPointSet` and `edgeMeetSet` |
| [ExtendedDesargues.lean](Papers/arxiv_2302_03243/ExtendedDesargues.lean) | Sec. 6–8 (`section:arcsToSimplexesInPersp`, `section:simplexesToArcs`, `section:extensionOfDesargues`) | `arcSectionSimplexLeft`, `arcSectionSimplexRight`, `arcSectionSimplexes_perspective` (Thms 6.1–6.4), `noCommonFace_iff_notMem_face`, `exists_arc_section_of_perspective`, `not_exists_arc_section_of_mem_range`, `not_exists_disjoint_triangles_inPerspective_card_two` (Thm 7.1), `perspectiveFromHyperplane_of_perspectiveFromPoint` (Thm 8.2), `perspectiveFromPoint_of_perspectiveFromHyperplane` (Thm 8.3) |
| [ConfigSymmetry.lean](Papers/arxiv_2302_03243/ConfigSymmetry.lean) | Sec. 9 (`section:theConfigs`, `unnamed:initialArcInSigma5`) | `choose_two_partition_card`, `configPointSet_eq_partition`, both proofs of Thm 9.1 (`vertex_persp_of_configPoint` and permutation proof `perm_configPoint_persp`), `n = 4` (`Σ_5`) 21-point / symmetric 10-point Desargues incidences (`sigmaFive_tenPoint_symmetric_persp`, `sigmaFive_tenPoint_incidences`, `sigmaFive_twentyOne_configs`), and Vandermonde `ℚ` 7-arc witness `exists_seven_arc_disjoint_hyperplane_rat` |
| [SemiSimplexes.lean](Papers/arxiv_2302_03243/SemiSimplexes.lean) | Sec. 10 (`section:selfReplicationOfConfigs`) foundations | `SemiSimplex`, `semiSimplex_finrank`, low-dimensional realizations (`n = 1, 2, 3`), and subspace-perspectivity core `arc_subspace_persp_core` |
| [SelfReplication.lean](Papers/arxiv_2302_03243/SelfReplication.lean) | Sec. 10 (Eq. 10.1, Thm 10.2 `theorem:twoSimplexesArcPointsn+3choose3`) | `choose_two_semiSimplex_partition_card`, `twoSimplexes_arc_self_replication_part_a`, `twoSimplexes_arc_self_replication_part_b`, `twoSimplexes_arc_self_replication_part_c` (`Σ_{n-3}` repair), combined `twoSimplexes_arc_self_replication`, and `ℚ` witness `exists_section_Z_finrank_eq_two_of_n_eq_four` |
| [CollinearExtensions.lean](Papers/arxiv_2302_03243/CollinearExtensions.lean) | Sec. 11 (`section:furtherExtensionsOfDes`, Thm 11.1) | Arc-section collinear realization `section_collinear_semiSimplexes_perspective`, general division-ring edge-axis & full `t`-subspace perspectivity `semiSimplexes_edge_axis_of_collinear_centers` / `semiSimplexes_perspective_of_collinear_centers`, `ℚ` witness `exists_semiSimplexes_perspective_of_collinear_centers_rat`, and `ℚ^4` counterexample `exists_collinear_semiSimplexes_no_common_hyperplane_of_mem_line` |

*(Sections 1 and 13 of the preprint consist of historical motivation, background exposition, and acknowledgements with no numbered mathematical claims.)*

## Formalization Notes and Non-Vacuity Notes

Five statement discrepancies identified during formalization (together with a typographical index print in Section 9) are documented in detail in `## Formalization Notes`, each backed by an explicit compiling counterexample or witness theorem:
1. **Theorem 3.1 & Theorem 3.5 (`n = 2`)** — planar counterexample `erratum_one_counterexample`; repaired with `3 ≤ n` (or collinear edge meets at `n = 2`).
2. **Theorem 3.4(a), Theorem 3.5, & Theorem 7.1 (`V₀ ∈ Set.range A ∪ Set.range B`)** — counterexamples `erratum_two_counterexample` and `not_exists_arc_section_of_mem_range`; repaired with `V₀ ∉ Set.range A ∧ V₀ ∉ Set.range B`.
3. **Remark 4.2 (`GF(2)` at `n = 3`)** — explicit `PG(3, 2)` witness `erratum_three_pg32_witness` showing Theorem 3.1 holds at `n = 3` over `ZMod 2`, while formalizing the valid `PG(3, 2)` 5-arc obstruction `not_exists_five_arc_disjoint_hyperplane_card_two`.
4. **Theorem 10.2(c) (dimension of `Z_n`)** — `Z_n` spans `Σ_{n-3}` (`projDim = n - 3`) rather than `Σ_{n-2}`, witnessed at `n = 4` by `exists_section_Z_finrank_eq_two_of_n_eq_four`.
5. **Theorem 11.1 (collinear centers)** — requires vertices of `A, B, C` to avoid the center line `joinLine V₁ V₂`, witnessed by `exists_collinear_semiSimplexes_no_common_hyperplane_of_mem_line`.

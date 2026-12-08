# A Note on the Faces of the Dual Koch Arrangement (`arXiv:2302.14125v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Bernd Gärtner and Manuel Wettstein, *A Note on the Faces of the Dual Koch Arrangement* (`arXiv:2302.14125v1`, 2023).

## Formalization Notes

- **Paper**: Bernd Gärtner, Manuel Wettstein, *A Note on the Faces of the Dual Koch Arrangement*, `arXiv:2302.14125v1` (2023).

None.

## Source & Attribution

- **Title**: *A Note on the Faces of the Dual Koch Arrangement*
- **Author(s)**: Bernd Gärtner, Manuel Wettstein
- **Copyright**: Copyright © 2023 Bernd Gärtner, Manuel Wettstein (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.14125 (`arXiv:2302.14125v1`); arXiv cs.CG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`/`## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, recursive construction, figure-based structural property, lemma, theorem, and quantitative remark in `arXiv:2302.14125v1` is formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or conditional hypotheses:

- **The Koch chain $K_s$** (`main.tex`, lines 49–125, Figures 1–2): recursive construction of the $2^s + 1$ points $p_{-2^{s-1}}, \dots, p_{+2^{s-1}}$ in `EuclideanSpace ℝ (Fin 2)` via vertical flattening, rotation, and translation onto the edges of the initial triangle $((-1, 0), (0, -1), (1, 0))$; strict interior containment of all non-initial vertices; explicit sufficient-flatness schedules (`IsSufficientlyFlat`, `defaultKochSchedule`); strict $x$-coordinate monotonicity; upper-shadow exclusion for cross-copy segments (`kochPoint_notMem_upperShadow_cross`); Goodman–Pollack order-type uniqueness (`sign_orientationDet_kochPoint`); general position (`isInGeneralPositionSet_kochChainFinset`); and unavoidability of consecutive segments $p_i p_{i+1}$ across all point-set triangulations of $K_s$ (`segment_mem_of_isPointSetTriangulation_kochChainFinset`, `exists_finite_pointSetTriangulation_kochChainFinset`).
- **The dual Koch arrangement $K^*_s$ and Lemma 1 (`lem:faces`)** (`main.tex`, lines 127–264, Figures 3–4): point-line duality $p = (a, b) \leftrightarrow y = a x - b$ (`dualLine`, `dualKochArrangement`) represented on `HyperplaneArrangement.Face` and `HyperplaneArrangement.FaceOfDim`; mutually exclusive and exhaustive 5-way categorization of all 2-dimensional faces (`face_categories_disjoint_and_exhaustive`); geometric 1-dimensional face closure incidence counts (`affineFaceEdgeCount`); the recurrence $N_s = 2 N_{s-1} + 1 + 2(s - 2) = 3 \cdot 2^{s-1} - 2s - 1$ for finite pentagons (`numFinitePentagons_succ`, `card_finitePentagonFinset`); and Lemma 1 (`lemma_1_faces`, `lemma_1_canonical_faces`).
- **Projective faces, Theorem 2 (`thm:facesprojective`), small-$s$ cases, and Welzl's question** (`main.tex`, lines 266–286): embedding of $K^*_s$ in the real projective plane `ℙ ℝ (Fin 3 → ℝ)` (`projDualKochArrangement`, `canonicalProjDualKochArrangement`) with topological connected-component faces and edges (`ProjFace`, `ProjEdge`, `projFaceEdgeCount`); Theorem 2 for $s \ge 3$ establishing $3 \cdot 2^{s-1} - 3$ pentagons and only $3$-, $4$-, and $5$-gonal faces (`theorem_2_faces_projective`, `theorem_2_canonical_faces_projective`); the $s = 2$ tetragon exception with $1$ pentagon (`projective_faces_two_exception`); the $s = 1$ triangle-only case with $0$ pentagons (`projective_faces_one`); and the affirmative resolution of Emo Welzl's GWOP 2022 bounded-face question for $k = 5$ (`welzl_bounded_face_size_five`).

The open problem posed in `main.tex` (lines 278–280), asking whether maximizing planar triangulations and having bounded dual face sizes have a deeper connection, makes no mathematical claim and is outside formalizable theorem scope.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_14125/` | Top-level umbrella re-exporting all modules for `arXiv:2302.14125v1`. |
| `Papers/arxiv_2302_14125/KochChain.lean` | Index set `KochIndex s`, recursive points `kochPoint`, initial triangle interior containment, flatness schedules `IsSufficientlyFlat` and `defaultKochSchedule`, and strict $x$-monotonicity. |
| `Papers/arxiv_2302_14125/KochOrderType.lean` | Orientation determinant scaling, recursive combinatorial order type `kochOrderType`, unique order type `sign_orientationDet_kochPoint`, general position, and open-segment disjointness of consecutive edges. |
| `Papers/arxiv_2302_14125/KochTriangulation.lean` | Closed upper shadow `upperShadow`, `kochPoint_notMem_upperShadow_cross`, `IsPointSetTriangulation`, `segment_mem_of_isPointSetTriangulation_kochChainFinset`, and `exists_finite_pointSetTriangulation_kochChainFinset`. |
| `Papers/arxiv_2302_14125/DualArrangement.lean` | Point-line duality `dualLine`, `dualKochArrangement`, `canonicalDualKochArrangement`, duality–orientation identities, and recursive intersection ordering along dual lines. |
| `Papers/arxiv_2302_14125/FaceCharacterization.lean` | Strict sign vectors, 1-dimensional walls, `edgeFinset`/`edgeCount`, `topSign` ($3$ edges), `botSign` ($2$ edges), and sign-vector characterizations of `HasNoUpperBoundary`, `HasNoLowerBoundary`, `UnboundedLeft`, `UnboundedRight`, and `Bornology.IsBounded`. |
| `Papers/arxiv_2302_14125/InfiniteFaces.lean` | Recursive boundary edges and exact edge-count distributions of `leftUnboundedSign` and `rightUnboundedSign`, plus the $s \ge 3$ projective pairing property at infinity. |
| `Papers/arxiv_2302_14125/AffineFaces.lean` | `IsFiniteFaceSign`, quadrant decomposition of bounded faces, pentagon recurrence $N_s = 2 N_{s-1} + 1 + 2(s - 2)$, emptiness of $-\sigma$ for bounded faces, and `lemma_1_faces_sign`. |
| `Papers/arxiv_2302_14125/AffineGeometricFaces.lean` | Geometric 1D-face incidence `affineFaceEdgeCount`, `affineFaceEdgeCount_dualKochArrangement_eq_edgeCount`, 5-way partition `face_categories_disjoint_and_exhaustive`, `lemma_1_faces`, and `lemma_1_canonical_faces`. |
| `Papers/arxiv_2302_14125/ProjectiveArrangement.lean` | Projective arrangement `projDualKochArrangement` in `ℙ ℝ (Fin 3 → ℝ)`, topological faces `ProjFace` and edges `ProjEdge`, `projFaceEdgeCount`, and `projFaceEdgeCount_projCell_eq`. |
| `Papers/arxiv_2302_14125/ProjectiveFaces.lean` | Projective face bijection `projFaceEquivParam`, `theorem_2_faces_projective`, `theorem_2_canonical_faces_projective`, `projective_faces_two_exception`, `projective_faces_one`, unified $k > 5$ exclusion `not_exists_projFace_edgeCount_gt_five`, `dualLine_locus_injective`, and `welzl_bounded_face_size_five`. |

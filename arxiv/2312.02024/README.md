# Concyclic Centroids and the Anti-Fuhrmann Triangle (`arXiv:2312.02024v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2312.02024v1` (*Concyclic Centroids and the Anti-Fuhrmann Triangle* by Sudharshan K and Shantanu Nene), isolated inside `namespace Papers.arxiv_2312_02024` and proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two statement omissions identified while formalizing `arXiv:2312.02024v1` (*Concyclic Centroids and the Anti-Fuhrmann Triangle* by Sudharshan K and Shantanu Nene, `main.tex`).

### 1. Non-Right-Angled Hypothesis in the Converse of Lemma 1.1

- **Source location**: `main.tex` (`arXiv:2312.02024v1`), Section 1 (`Introduction`), Lemma 1.1 (`\label{lemma:basic}`, lines 93–101).
- **Published statement**: *"A circumconic $\mathcal{H}$ of $ABC$ is a rectangular hyperbola if and only if $\mathcal{H}$ contains $H$."*
- **Note**: The forward direction holds unconditionally for any nondegenerate triangle $ABC$ (`Papers.arxiv_2312_02024.rectangularHyperbola_contains_orthocenter`). However, the converse direction requires the additional hypothesis that $ABC$ is not right-angled (equivalently, $H \notin \{A, B, C\}$). If $ABC$ has a right angle at one of its vertices—for example, at $C$—then the orthocenter $H$ coincides with $C$, and therefore lies on *every* circumconic of $ABC$. In particular, the circumcircle of a right triangle $ABC$ is a circumconic containing $H$ whose quadratic trace is $1 + 1 = 2 \neq 0$, so it is not a rectangular hyperbola. In the paper's synthetic cross-ratio proof (line 100), the pencils at $B$ and $C$ become degenerate when $H = B$ or $H = C$.
- **Verified counterexample & amended theorem** (`Papers/arxiv_2312_02024/RectangularHyperbola.lean`):
  - **Counterexample**: `Papers.arxiv_2312_02024.rightTriangle_circumcircle_contains_orthocenter` constructs the right triangle $T$ in $\mathbb{R}^2$ with vertices $(0, 0)$, $(1, 0)$, and $(0, 1)$, together with its circumcircle matrix $M = \begin{pmatrix} 1 & 0 & -1/2 \\ 0 & 1 & -1/2 \\ -1/2 & -1/2 & 0 \end{pmatrix}$, and proves that $M$ is symmetric, passes through all three vertices of $T$ and through $T.\mathrm{orthocenter} = (0, 0)$, yet $\neg \mathrm{IsRectangularHyperbola}\ M$.
  - **Amended converse**: `Papers.arxiv_2312_02024.circumconic_isRectangularHyperbola_of_contains_orthocenter` proves that any symmetric circumconic matrix $M$ of $T$ passing through $T.\mathrm{orthocenter}$ satisfies `IsRectangularHyperbola M` under the explicit non-right-angled hypotheses `T.orthocenter ≠ T.points 0`, `T.orthocenter ≠ T.points 1`, and `T.orthocenter ≠ T.points 2`.

### 2. Omitted Isogonal Conjugation and Nondegeneracy Guards in Proposition 2.2

- **Source location**: `main.tex` (`arXiv:2312.02024v1`), Section 2 (`Preliminaries`), Proposition 2.2 (`\label{prop:navneel}`, lines 156–159; proof lines 170–179).
- **Published statement**: *"Let $Q$ be the isogonal conjugate of $P$, and let $Q^*$ denote the inverse of $Q$ in the circumcircle of $ABC$. Then the circumcircles of $\tri_A, \tri_B,$ and $\tri_C$ pass through the midpoint of $QQ^*$."*
- **Note**: As established at the end of the paper's own proof (line 178: *"So, $X'$ is the isogonal conjugate of $M$. But $X'$ is common to the circumcircles of $\tri_A, \tri_B,$ and $\tri_C$ from Lemma \ref{lemma:basic2}"*), the common concurrency point $X'$ of the circumcircles of $\triangle_A, \triangle_B, \triangle_C$ is the **isogonal conjugate of** the midpoint $M_0$ of $Q Q^*$, rather than $M_0$ itself. In addition, the statement silently requires $P \notin \Omega$ (the circumcircle of $ABC$, so that $Q$ is finite) and $P \neq H$ (so that $Q \neq O$ has a well-defined finite inverse $Q^*$ in $\Omega$ and $\mathcal{H}_P$ is uniquely determined).
- **Verified counterexample & amended theorem** (`Papers/arxiv_2312_02024/OrthologicCircumspheres.lean`):
  - **Counterexample**: `Papers.arxiv_2312_02024.midpoint_isogonal_inversion_notMem_subCircumsphere` constructs the nondegenerate triangle $A = (0, 0), B = (4, 0), C = (1, 3)$, the point $P_0 = (3, -3)$, and the nondegenerate circumrectangular hyperbola $-x^2 + 4xy + y^2 + 4x - 8y = 0$, verifying all standing hypotheses ($P_0 \notin \Omega$, $P_0 \neq H$, nondegenerate $\triangle_A, \triangle_B, \triangle_C$, $Q = (2, -4) \neq O$, $Q^* = (2, 0)$), and proves that the midpoint $M_0 = (2, -2)$ of $Q Q^*$ does not lie on the circumcircle of $\triangle_A$ (which has center $(0, -5)$ and radius $5$, with $\mathrm{dist}((2, -2), (0, -5))^2 = 13 \neq 25$).
  - **Formalized statement**: `Papers.arxiv_2312_02024.orthocenterTriangles_circumspheres_mem_midpoint_isogonal_inversion` proves under `P₀ ∉ T.circumsphere` and `P₀ ≠ T.orthocenter` that `isogonalConjugate hABC (midpoint ℝ Q Q')` equals the concurrent point $X' = \mathrm{pointReflection}(Z, X)$ and lies on the circumcircles of $\triangle_A, \triangle_B$, and $\triangle_C$.

## Source & Attribution

- **Title**: *Concyclic Centroids and the Anti-Fuhrmann Triangle*
- **Author(s)**: Sudharshan K, Shantanu Nene
- **Copyright**: Copyright © 2023 Sudharshan K, Shantanu Nene (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02024 (`arXiv:2312.02024v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Context

- **Formalized version**: `arXiv:2312.02024v1` (`main.tex`).
- **Formalization notes**: Two statement omissions were identified and repaired with verified counterexamples in `## Formalization Notes`: (1) `Lemma 1.1` omits the non-right-angled hypothesis $H \notin \{A, B, C\}$ in its converse direction; (2) `Proposition 2.2` omits *"the isogonal conjugate of"* before *"the midpoint of $QQ^*$*" (as shown in the paper's own proof, line 178) as well as the nondegeneracy guards $P \notin \Omega$ and $P \neq H$.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_02024/` | Top-level barrel module re-exporting all twelve submodules |
| `Papers/arxiv_2312_02024/Basic.lean` | Rectangular hyperbola predicates, sub-orthocenters $H_A, H_B, H_C$, orthocenter triangles $\triangle_A, \triangle_B, \triangle_C$, Nagel/Feuerbach/Euler-reflection points, Fuhrmann and Anti-Fuhrmann triangles and circles |
| `Papers/arxiv_2312_02024/CoordCharts.lean` | Euclidean coordinate charts (`P ≃ᵃⁱ[ℝ] EuclideanSpace ℝ (Fin 2)`) and affine-isometry invariance |
| `Papers/arxiv_2312_02024/ConcyclicCentroids.lean` | Poncelet nine-point circle membership and Theorem 3.1 (`concyclic_centroids`) |
| `Papers/arxiv_2312_02024/FuhrmannTriangle.lean` | Section 4 specialization $P = I$: Lemma 4.1, Propositions 4.1–4.5, and Theorem 4.1 (Stevanovik) |
| `Papers/arxiv_2312_02024/ConicCharts.lean` | Projective and Euclidean normal forms for circumconics and rectangular hyperbolas |
| `Papers/arxiv_2312_02024/AntiFuhrmannCharts.lean` | Explicit rational parameterization for the Anti-Fuhrmann configuration |
| `Papers/arxiv_2312_02024/AntiFuhrmannTriangle.lean` | Section 5 Anti-Fuhrmann results: Lemma 5.1, Theorem 5.1, Corollary 5.1, and Propositions 5.1–5.3 |
| `Papers/arxiv_2312_02024/RectangularHyperbola.lean` | Section 1 results: Lemma 1.1 (with right-triangle counterexample), Corollary 1.1, and Lemma 1.2 |
| `Papers/arxiv_2312_02024/OrthologicCharts.lean` | Section 2 coordinate charts and results: Proposition 2.1, Corollary 2.1, and Lemma 2.1 |
| `Papers/arxiv_2312_02024/OrthologicCircumspheres.lean` | Section 2 isogonal midpoint characterization: Proposition 2.2 (with counterexample) |
| `Papers/arxiv_2312_02024/OrthologicHyperbola.lean` | Section 2 orthologic triangles inscribed in a rectangular hyperbola: Proposition 2.3 |
| `Papers/arxiv_2312_02024/NonvacuityWitness.lean` | Unconditional non-degenerate joint-hypothesis witness (`nondegenerate_heronian_joint_witness`) on the $13$-$14$-$15$ Heronian triangle |

## Source Correspondence (`main.tex`, `arXiv:2312.02024v1`)

| Source Item (`main.tex` lines) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Lemma 1.1 (`\label{lemma:basic}`, lines 93–101) | `rectangularHyperbola_contains_orthocenter`, `circumconic_isRectangularHyperbola_of_contains_orthocenter`, `rightTriangle_circumcircle_contains_orthocenter` | `RectangularHyperbola.lean` |
| Corollary 1.1 (`\label{cor:ortho}`, lines 103–106) | `eq_orthocenter_of_mem_rectHyperbola_of_perp` | `RectangularHyperbola.lean` |
| Lemma 1.2 (`\label{lemma:basic2}`, lines 122–129) | `orthocenter_antipodal_of_mem_circumsphere`, `pointReflection_orthocenter_mem_circumsphere` | `RectangularHyperbola.lean` |
| Proposition 2.1 (`\label{prop:common_ortho}`, lines 133–139) | `orthocenterTriangles_common_orthocenter`, `orthocenterTriangles_common_orthocenter_mem_rectHyperbola` | `OrthologicCharts.lean` |
| Remark 2.1 (lines 140–142) | Coordinate-chart methodology formalized across `CoordCharts.lean`, `ConicCharts.lean`, and `OrthologicCharts.lean` | `OrthologicCharts.lean` |
| Corollary 2.1 (`\label{cor:conc}`, lines 144–147) | `orthocenterTriangles_circumspheres_concurrent` | `OrthologicCharts.lean` |
| Proposition 2.2 (`\label{prop:navneel}`, lines 156–159) | `orthocenterTriangles_circumspheres_mem_midpoint_isogonal_inversion`, `midpoint_isogonal_inversion_notMem_subCircumsphere` | `OrthologicCircumspheres.lean` |
| Lemma 2.1 (lines 161–167) | `orthocenter_antipode_parallel_antipode` | `OrthologicCharts.lean` |
| Proposition 2.3 (`\label{prop:orthologic}`, lines 182–188) | `orthologic_triangles_other_orthology_center_mem_rectHyperbola` | `OrthologicHyperbola.lean` |
| Theorem 3.1 (`\label{thm:concyclic}`, lines 196–216) | `concyclic_centroids`, `poncelet_mem_ninePointCircle_sub`, `centroid_sub_perp_vertex_point_{A,B,C}`, `centroid_sub_vsub_eq_smul_midpoint_vsub{,_AC,_BC}` | `ConcyclicCentroids.lean` |
| Proposition 4.1 (`\label{prop:nagel}`, lines 222–225) | `orthocenterTriangles_common_orthocenter_eq_nagelPoint` | `FuhrmannTriangle.lean` |
| Lemma 4.1 (`\label{lemma:polar_incircle}`, lines 231–241) | `insphere_polar_midpoint_eq_line`, `insphere_polar_subOrthocenterA_eq_line` | `FuhrmannTriangle.lean` |
| Definition 4.1 (`\label{def:fuhrmann}`, lines 249–252) | `fuhrmannTriangle`, `fuhrmannCircle` | `Basic.lean` |
| Proposition 4.2 (`\label{prop:ortho_on_fuhrmann}`, lines 255–265) | `orthocenter_mem_fuhrmannCircle` | `FuhrmannTriangle.lean` |
| Proposition 4.3 (`\label{prop:fuhrmann_center}`, lines 267–275) | `fuhrmannCircle_center_eq_pointReflection` | `FuhrmannTriangle.lean` |
| Proposition 4.4 (`\label{prop:antipode}`, lines 278–286) | `nagelPoint_isAntipode_orthocenter_fuhrmannCircle` | `FuhrmannTriangle.lean` |
| Theorem 4.1 (`Stevanovik`, lines 287–292) | `fuhrmannTriangle_orthocenter_eq_incenter` | `FuhrmannTriangle.lean` |
| Proposition 4.5 (lines 295–300) | `fuhrmannTriangle_eulerReflectionPoint_eq_orthocenter` | `FuhrmannTriangle.lean` |
| Definition 5.1 (lines 305–307) | `antiFuhrmannTriangle`, `antiFuhrmannCircle` | `Basic.lean` |
| Theorem 5.1 (`\label{thm:anti_fuhrmann}`, lines 312–315) | `antiFuhrmannTriangle_eq_pointReflection_fuhrmannTriangle` | `AntiFuhrmannTriangle.lean` |
| Lemma 5.1 (`\label{lemma:centroid_ref}`, lines 319–325) | `centroids_pointReflection` | `AntiFuhrmannTriangle.lean` |
| Corollary 5.1 (`\label{cor:anti-fuhrmann}`, lines 334–337) | `antiFuhrmannTriangle_orthocenter_and_eulerReflectionPoint` | `AntiFuhrmannTriangle.lean` |
| Proposition 5.1 (lines 340–345) | `antiFuhrmannCircle_center_eq_pointReflection` | `AntiFuhrmannTriangle.lean` |
| Proposition 5.2 (`\label{prop:common_ortho_2}`, lines 349–355) | `common_circumsphere_point_mem_line_antiFuhrmannCenter_orthocenter`, `exists_common_circumsphere_point_mem_line_antiFuhrmannCenter_orthocenter` | `AntiFuhrmannTriangle.lean` |
| Proposition 5.3 (lines 359–364) | `reflection_antiFuhrmann_eulerLine_eq_lines` | `AntiFuhrmannTriangle.lean` |

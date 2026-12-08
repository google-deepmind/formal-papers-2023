# A coloring of the plane without monochromatic right triangles (`arXiv:2302.12215v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Balázs Bursics and Péter Komjáth, *"A coloring of the plane without monochromatic right triangles"* (`arXiv:2302.12215v1`, `main.tex`).

## Source & Attribution

- **Title**: *A coloring of the plane without monochromatic right triangles*
- **Author(s)**: Balázs Bursics, Péter Komjáth
- **Copyright**: Copyright © 2023 Balázs Bursics, Péter Komjáth (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12215 (`arXiv:2302.12215v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Cardinal.ContinuumHypothesis` (`PaperLib.SetTheory.BanachBiorthogonalConsistency.MartinsAxiom`), matching the paper's `(CH)` hypothesis in the main theorem (`exists_coloring_no_monochromatic_rightTriangle`, `exists_coloring_no_monochromatic_rightAngle`, `planarSkolemDecomposition`, `exists_stage_rightTriangle_of_decomposition`).

## Scope & Canonical Carriers

- **Source version**: `arXiv:2302.12215v1` (`main.tex`).
- **Canonical carriers**: Planar geometry is formalized on `EuclideanSpace ℝ (Fin 2)` using `rulerLine` and `compassCircle` (`PaperLib.Geometry.Euclidean.RulerCompass.Basic`), planar frame identities (`PaperLib.Geometry.Euclidean.AnnulusTrilateration`), and Mathlib's `Sphere`, `Sphere.ofDiameter`, `Affine.Simplex.circumsphere`, `EuclideanGeometry.angle`, `Cardinal`, and `Ordinal`.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_12215`) | Module |
|:--- |:--- |:--- |
| Theorem (`main.tex:216-218`) | `exists_coloring_no_monochromatic_rightTriangle`, `exists_coloring_no_monochromatic_rightAngle` | `MainTheorem.lean` |
| Claim 1 (`main.tex:250-260`) | `coloring_no_monochromatic_rightTriangle` | `MainTheorem.lean` |
| Claim 2 (`main.tex:262-269`) | `PlanarSkolemDecomposition.at_most_one_curve_of_mem_succ_diff` | `SkolemDecomposition.lean` |
| Claim 3 (`main.tex:331-340`) | `stepCurveAvail_infinite`, `stepCurveAvail_stepPointColor_infinite`, `curveColors_infinite_of_mem_succ_diff` | `ColoringStep.lean`, `MainTheorem.lean` |
| Claim 4 (`main.tex:342-396`) | `stageCond8_succ`, `coloring_stageCond8`, `coloring_cond8` | `StageInvariants.lean`, `MainTheorem.lean` |
| Claim 5 (`main.tex:398-410`) | `stageCond9_succ`, `coloring_stageCond9`, `coloring_cond9` | `StageInvariants.lean`, `MainTheorem.lean` |
| Claim 6 (`main.tex:412-423`) | `stageCond10_succ`, `coloring_stageCond10`, `coloring_cond10` | `StageInvariants.lean`, `MainTheorem.lean` |
| Claim 7 (`main.tex:425-496`) | `stageCond11_succ`, `coloring_stageCond11`, `coloring_cond11` | `StageInvariants.lean`, `MainTheorem.lean` |

## Formalization Notes

- **Skolem Decomposition Condition (4) (`main.tex:229-230`):** Condition (4) in the preprint states: *"if $x \in C \in \mathcal{E}_\alpha$, $C$ is a circle, then the antipodal point of $x$ in $C$ is in $H_\alpha$"*, omitting the membership assumption $x \in H_\alpha$ (compare Condition (5) at `main.tex:231`, which explicitly assumes $x \in H_\alpha \cap L$). Because the antipodal map on any positive-radius planar circle $C$ is an involution on $C$, requiring the antipodal point of every $x \in C$ to lie in $H_\alpha$ would force $C \subseteq H_\alpha$, conflicting with the countability of $H_\alpha$. In `PlanarSkolemDecomposition.antipodal_mem_points` (`SkolemDecomposition.lean`), this closure property is formalized with the intended hypothesis $x \in H_\alpha \cap C$ (`x ∈ points α` and `x ∈ C`), matching both Condition (5) and the application of Condition (4) in the proof of Claim 4 (`main.tex:352-353`).
- **Successor-Layer Enumeration (`main.tex:281`):** The recursive coloring step writes *"Enumerate $H_{\alpha+1} - H_\alpha$ as $\{x_j : j < \omega\}$"*, treating each successor layer as countably infinite. Because `PlanarSkolemDecomposition` only requires countability of $H_{\alpha+1} \setminus H_\alpha$ (`points_succ_diff_countable`), a successor layer may be finite or empty. In `stepPointColor` (`ColoringStep.lean`), the formalization indexes $H_{\alpha+1} \setminus H_\alpha$ via a countable injection into $\mathbb{N}$ (`Countable.exists_injective_nat`) and advances a gap-2 sequence over all $n \in \mathbb{N}$, preserving conditions (6), (7), (12), and coinfiniteness of $f[H_{\alpha+1} \setminus H_\alpha]$ uniformly whether $H_{\alpha+1} \setminus H_\alpha$ is empty, finite, or countably infinite.

## Module Structure

- `Papers/arxiv_2302_12215/` — root import module for `Papers.arxiv_2302_12215`.
- `Papers/arxiv_2302_12215/PlaneGeometry.lean` — planar lines, positive-radius circles, `planarCurves`, pairwise intersection bounds ($\lvert e_1 \cap e_2 \rvert \le 2$), and continuum cardinality bounds.
- `Papers/arxiv_2302_12215/TriangleThales.lean` — `IsRightTriangle`, `ArePerpLines`, `perpLineThrough`, `thalesCircle`, `AreAntipodalOn`, `antipodalPoint`, and `circumcircleOfTriple` with Thales and converse theorems.
- `Papers/arxiv_2302_12215/SkolemDecomposition.lean` — continuous $\omega_1$-filtration `PlanarSkolemDecomposition` with closure properties (1)--(5), birth-stage ordinals, Claim 2, and successor-stage intersection bounds.
- `Papers/arxiv_2302_12215/SkolemConstruction.lean` — countable Skolem closure and construction of `planarSkolemDecomposition` under `Cardinal.ContinuumHypothesis`.
- `Papers/arxiv_2302_12215/ColoringStep.lean` — recursive successor-layer coloring `stepPointColor` verifying conditions (6), (7), (12), and coinfiniteness, plus `stepCurveAvail` and Claim 3.
- `Papers/arxiv_2302_12215/StageInvariants.lean` — stage-$\alpha$ invariants (8)--(11), base cases, successor preservation (Claims 4--7), and limit preservation below $\omega_1$.
- `Papers/arxiv_2302_12215/MainTheorem.lean` — transfinite construction of `coloring` and `curveColors`, unconditional stage and global invariants (6)--(12), Claim 1, main theorem under `Cardinal.ContinuumHypothesis`, and concrete non-vacuity witnesses.

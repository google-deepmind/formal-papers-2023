# Short Flip Sequences to Untangle Segments in the Plane (`arXiv:2307.00853`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of all **8 lemmas and 9 theorems**
(17 results total) from Guilherme D. da Fonseca, Yan Gerard, and Bastien Rivier,
*Short Flip Sequences to Untangle Segments in the Plane* (`arXiv:2307.00853`),
proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
in `namespace Papers.arxiv_2307_00853`.

## Source & Attribution

- **Title**: *Short Flip Sequences to Untangle Segments in the Plane*
- **Author(s)**: Guilherme D. da Fonseca, Yan Gerard, Bastien Rivier
- **Copyright**: \Copyright{Guilherme D. da Fonseca, Yan Gerard, and Bastien Rivier}
- **Source**: https://arxiv.org/abs/2307.00853 (`arXiv:2307.00853v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results (All 17 Source Items)

Every compiled lemma and theorem in `main.tex` is formalized
faithfully with explicit constants under the three flip-choice untangling games:
**Insertion choice only (`UntangleI`)**, **Removal choice only (`UntangleR`)**, and
**Removal and insertion choices (`UntangleRI`)**.

| Source Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_00853.*`) | Module | Formalized Bound / Result |
| :--- | :--- | :--- | :--- |
| Lemma 1.1 (`lem:lambda`, L154) | `IsFlipOutcome.linePotential_le`, `linePotential_le_of_flipStep` | `PlanarGeometry.lean` | `λ(L, S') ≤ λ(L, S)` at every flip |
| Lemma 1.2 (`lem:split`, L159) | `crossingFree_add_of_indep`, `untangleR_add_of_indep`, `untangleRI_add_of_indep`, `untangleI_add_of_indep`, `split_of_linePotential_zero` | `ConvexOrder.lean` | Independent untangling across non-crossing vertex parts and zero-potential splitting lines |
| Theorem 2.1 (`thm:convexI`, L205) | `thm_convexI`, `thm_convexI_nlogn` | `InsertionChoice.lean` | `UntangleI S (3 * (n * (⌊log₂ max 1 |C|⌋ + 1)))` and `O(n log n)` form |
| Theorem 2.2 (`thm:separatedI`, L244) | `thm_separatedI`, `thm_separatedI_tnlogn` | `InsertionChoice.lean` | `UntangleI S (3 * ((t * |P| + n) * (⌊log₂(2 max 1 |C|)⌋ + 1)))` and `O(t n log n)` form |
| Theorem 3.1 (`thm:convexR`, L291) | `thm_convexR`, `thm_convexR_nlogn`, `isConvexUntangleBoundR_nlogn` | `RemovalConvex.lean` | `UntangleR S (n * (⌊log₂ max 1 |C|⌋ + 1))` and `O(n log n)` form |
| Lemma 3.2 (`lem:farthestFirst`, L306) | `lem_farthestFirst` | `RemovalOnePoint.lean` | `UntangleR (s(q, p₁) ::ₘ S) n` (`O(n)`) |
| Theorem 3.3 (`thm:1InsideOutsideR`, L319) | `thm_1InsideOutsideR` | `RemovalOnePoint.lean` | `UntangleR S (t * n)` (`O(t n)`) |
| Theorem 3.4 (`thm:2OutsideR`, L344) | `thm_2OutsideR` | `RemovalTwoOutside.lean` | `UntangleR S (14 * 2 ^ t * d n)` (`O(2^t d_conv(n))`, `t = degSum T S`) |
| Theorem 3.5 (`thm:2InsideR`, L408) | `thm_2InsideR` | `RemovalTwoInside.lean` | `UntangleR S (3 * d n + 10 * t * n)` (`O(d_conv(n) + t n)`) |
| Lemma 3.6 (`lem:1Inside1OutsideR`, L493) | `lem_1Inside1OutsideR` | `RemovalOneInOneOutLemma.lean` | `ReachableR (all crossings on qq') S (t * n)` (`O(t n)`) |
| Theorem 3.7 (`thm:1Inside1OutsideR`, L528) | `thm_1Inside1OutsideR_deg`, `thm_1Inside1OutsideR` | `RemovalOneInOneOut.lean` | `UntangleR S (d n + (δ(q)δ(q') + 2δ(q) + δ(q')) * n)` and `d n + 4 * t^2 * n` |
| Theorem 4.1 (`thm:separatedRI`, L562) | `thm_separatedRI`, `thm_separatedRI_tn` | `SeparatedRI.lean` | `UntangleRI S (n + t * |P|)` and `n + t * (2 * n)` (`O(t n)`) |
| Lemma 4.2 (`lem:libLine`, L586) | `lem_libLine`, `lem_libLine_of_segSeparates` | `LiberateLine.lean` | `ReachableRI (λ(line pq) = 0) (s(p, q) ::ₘ S) n` (`O(n)`) |
| Theorem 4.3 (`thm:nearConvexRI`, L645) | `thm_nearConvexRI` | `RemovalInsertion.lean` | `UntangleRI S (n + 35 * |T|^3 * n)` (`O(|T|^3 n)`) |
| Lemma A.1 (`lem:triangleHide`, L692) | `lem_triangleHide` | `TriangleHide.lean` | Existence of `x ∈ {p, q}, y ∈ {a, b, c}` with `openSegment x y` meeting `int(Δabc)` |
| Lemma B.1 (`lem:Icritical`, L715) | `lem_Icritical`, `exists_flip_linePotential_lt` | `CriticalTangent.lean` | Insertion choice avoiding `ℓ` and strictly decreasing `λ(ℓ)` |
| Lemma B.2 (`lem:criticalTangent`, L725) | `lem_criticalTangent` | `CriticalTangent.lean` | One of the six supporting lines through `q₁, q₂, q₃` crosses `q₁q₃` or `q₂q₄` |

## Upstream Carriers Reused

The formalization builds directly on canonical `Mathlib` and `PaperLib` Euclidean geometry
definitions (with no duplicated carriers):

- `EuclideanSpace ℝ (Fin 2)`, `segment`, `openSegment`, `convexHull`, `AffineSubspace`, `Sym2`, `Multiset`, `Finset` (`Mathlib`)
- `EuclideanGeometry.planarCross` (`PaperLib.Geometry.Euclidean.AnnulusTrilateration`)
- `EuclideanSpace.InAffineGeneralPosition` (`PaperLib.Geometry.Euclidean.CrescentConfiguration`)
- `EuclideanGeometry.IsInConvexPosition` (`PaperLib.Geometry.Euclidean.PointVisibility.Basic`)

## Proof Overview & Implementation Notes

- **Explicit non-asymptotic constants**: Following the paper's §1.1 convention (`main.tex` L166)
  that asymptotic factors be bounded away from zero, all bounds are stated with explicit natural-number
  formulas that remain valid at edge cases (`|C| ≤ 1`, `t = 0`, `|S| = 0`, `|T| = 0`).
- **Two points outside convex hull (Theorem 3.4)**: The proof separates the `TTI` and `TTO`
  orientations of the two outside points `q, q'`. For the `TTO` configuration (`RemovalTwoOutsideHelpers.lean`,
  `RemovalTwoOutside.lean`), the formalization picks `q'` strictly separated from `insert q C`,
  runs an active-set farthest-first loop on `CC`-crossings, flips the closest `q'`-crossing,
  and applies a quadrant barrier (`disjoint_Qactive_of_q_seg`, `disjoint_Qactive_of_cc_not_mem_Cact`)
  so the resulting `q'`-segment untangles cleanly within `14 * 2 ^ (degSum T S) * d n` flips.
- **Self-contained convex linear RI bound**: `SeparatedRI.lean` includes a direct proof of
  `untangleRI_convex_linear` (`≤ n` flips in the convex RI model), making Theorems 4.1 and 4.3
  entirely self-contained without external axioms.
- **Joint non-vacuity witnesses**: `Witnesses.lean` constructs explicit planar configurations in
  general position with genuine crossings and instantiates the main theorems across convex,
  two-outside (`TTO` and `TTI`), two-inside, one-inside/one-outside, horizontally separated, and
  near-convex matching regimes.

## Module Overview

- `Papers/arxiv_2307_00853/` — Public umbrella re-exporting all 26 submodules.
- `Defs.lean` — Segments, `orient`, `ProperCross`, `SegCross`, `IsLine`, `LineCrossSeg`,
  `linePotential`, `LineSeparates`, `SegSeparates`, `IsValidMultigraph`, `IsMatching`,
  `CrossingFree`, `IsUncrossable`, `IsFlipOutcome`, `FlipStep`, `Reachable{RI,R,I}`,
  `Untangle{RI,R,I}`, and `IsConvexUntangleBoundR`.
- `PlanarGeometry.lean` — Affine line algebra, flip geometry, and Lemma 1.1 (`lem:lambda`).
- `ConvexOrder.lean` — Splitting (`IndepSubsets`, Lemma 1.2 / `lem:split`), Carathéodory interior
  triangles, convex counterclockwise ordering, and `half_le_of_isConvexUntangleBoundR`.
- `InsertionChoice.lean` — Multiplicative depth potential and vertical `η_T` potential;
  Theorems 2.1 (`thm:convexI`) and 2.2 (`thm:separatedI`).
- `RemovalConvex.lean` — Crossing depth `δ_×` and Theorem 3.1 (`thm:convexR`).
- `RemovalOnePoint.lean` — Farthest-first untangling; Lemma 3.2 (`lem:farthestFirst`) and
  Theorem 3.3 (`thm:1InsideOutsideR`).
- `RemovalTwoHelpers.lean`, `RemovalTwoTTIStepA.lean`, `RemovalTwoOutsideTTI.lean`,
  `RemovalTwoOutsideHelpers.lean`, `RemovalTwoOutside.lean` — Shared `TTI`/`TTO` lemmas,
  active-set farthest-first loop, quadrant barrier, and Theorem 3.4 (`thm:2OutsideR`).
- `RemovalTwoInsideHelpers.lean`, `RemovalTwoInsidePhase12.lean`, `RemovalTwoInsidePhase3.lean`,
  `RemovalTwoInsidePhase4.lean`, `RemovalTwoInsidePhase4Loop.lean`, `RemovalTwoInside.lean` —
  Five-phase ear/out-depth untangling and Theorem 3.5 (`thm:2InsideR`).
- `RemovalOneInOneOutHelpers.lean`, `RemovalOneInOneOutLemma.lean`, `RemovalOneInOneOut.lean` —
  Lemma 3.6 (`lem:1Inside1OutsideR`) and Theorem 3.7 (`thm:1Inside1OutsideR`).
- `TriangleHide.lean` — Lemma A.1 (`lem:triangleHide`).
- `SeparatedRI.lean` — Linear convex RI untangling and Theorem 4.1 (`thm:separatedRI`).
- `LiberateLine.lean` — Parity-tracked line-liberation subroutine and Lemma 4.2 (`lem:libLine`).
- `CriticalTangent.lean` — Supporting-line geometry and Lemmas B.1 (`lem:Icritical`) and
  B.2 (`lem:criticalTangent`).
- `RemovalInsertion.lean` — Tangent-line potential, `CT` sweep potential, and Theorem 4.3
  (`thm:nearConvexRI`).
- `Witnesses.lean` — Concrete general-position planar configurations verifying joint non-vacuity
  for the main theorems.

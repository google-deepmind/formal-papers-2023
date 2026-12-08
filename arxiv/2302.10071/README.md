# Polynomial Conditions for Cyclic Quadrilaterals, Tilted Kites and Other Quadrilaterals

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Manuele Santoprete's preprint *Some Polynomial Conditions for Cyclic Quadrilaterals, Tilted Kites and Other Quadrilaterals* (`arXiv:2302.10071v1`).

## Formalization Notes

The notes below record mathematical discrepancies found while formalizing the compiled TeX source `cyclic-reorganized.tex` of Manuele Santoprete's preprint *Some Polynomial Conditions for Cyclic Quadrilaterals, Tilted Kites and Other Quadrilaterals* (`arXiv:2302.10071v1`, posted 2023-02-20). Uncompiled `\iffalse ... \fi` draft blocks in the TeX file are excluded.

---

### 1. Sign discrepancy in `W_T` and `-P_T W_T + S_T² + CM/2 = 0`

- **Source location**: `cyclic-reorganized.tex`, Section 4, definition of `W_T` (lines 613–614) and identity `-P_T W_T + S_T^2 + CM/2 = 0` (line 619).
- **Note**: The preprint writes
  $$W_T = -a c (-a^2 + b^2 - c^2 + d^2 + e^2 + f^2) - b d (a^2 - b^2 + c^2 - d^2 + e^2 + f^2) + e f (a^2 + b^2 + c^2 + d^2 - e^2 - f^2)$$
  and asserts `-P_T W_T + S_T^2 + CM/2 = 0`. Expanding the polynomials algebraically gives the exact discrepancy
  $$-P_T W_T + S_T^2 + \frac{CM}{2} = 2 a c (-a^2 + b^2 - c^2 + d^2 + e^2 + f^2) P_T$$
  (`tilted_identity_W_ring` and `tilted_identity_W_discrepancy` in `Polynomials.lean`), which does not vanish identically.
- **Counterexample (`tilted_identity_W_counterexample` in `Polynomials.lean`)**:
  For the unit square `A = (0, 0)`, `B = (1, 0)`, `C = (1, 1)`, `D = (0, 1)` in `EuclideanSpace ℝ (Fin 2)` (pairwise distinct planar points with `a = b = c = d = 1`, `e = f = √2`, `CM = 0`, `P_T = 2`, `S_T = 0`, `W_T = -8`), one obtains
  $$-P_T W_T + S_T^2 + \frac{CM}{2} = 16 \neq 0.$$
- **Amended formalization**: Flipping the sign of the first term from `-a c (...)` to `+a c (...)` defines `tiltedWTCorr`, for which `tilted_identity_WCorr_ring`, `tilted_identity_WCorr` (`Polynomials.lean`), and `tilted_identity_WCorr_fin_two` (`TiltedKites.lean`) prove `-P_T W_T^{\mathrm{corr}} + S_T^2 + CM/2 = 0`.

---

### 2. Omission of symmetric non-rhombus kites when `a d - b c = 0` in Theorem 10

- **Source location**: `cyclic-reorganized.tex`, Section 4, Theorem 10 (line 669) and proof (lines 724–727).
- **Note**: Theorem 10 states that under `R_T = 0`, *"if `ad - bc = 0`, then the tilted kite is a parallelogram or a rhombus."* The proof correctly deduces `(a - c)(a + c)(a - b)(a + b) = 0`, splitting into opposite sides equal (`c = a`, `d = b`) or adjacent sides equal (`a = b`, `c = d`), and then writes *"In both cases `R_T = -f^2 (2a^2 + 2b^2 - e^2 - f^2)`, and thus we must have `2a^2 + 2b^2 - e^2 - f^2 = 0`, which is the parallelogram law."* In the second case (`a = b` and `c = d`), substituting into `R_T` instead gives
  $$R_T = (a^2 - c^2)^2 - f^2 (2a^2 + 2c^2 - e^2 - f^2),$$
  which vanishes for any symmetric kite whose vertices `A` and `C` are reflections across line `B D`. Whenever `a ≠ c`, such a kite violates the parallelogram law `2a^2 + 2b^2 - e^2 - f^2 = 0`, has distinct diagonal midpoints, and is not a rhombus.
- **Counterexample (`tiltedRT_ad_eq_bc_kite_counterexample` in `TiltedKites.lean`)**:
  The non-degenerate convex kite `A = (0, 12)`, `B = (-5, 0)`, `C = (0, -12)`, `D = (9, 0)` has `PairwiseDistinct4 A B C D`, `¬ IsDegenerate4 A B C D`, `HasConvexHullQuad A B C D`, integer distances `a = b = 13`, `c = d = 15`, `e = 24`, `f = 14`, `a d - b c = 0`, and
  $$R_T = (13^2 - 15^2)^2 - 14^2 (13^2 + 13^2 + 15^2 + 15^2 - 24^2 - 14^2) = 0,$$
  yet `midpoint ℝ A C ≠ midpoint ℝ B D`, `2 a^2 + 2 b^2 - e^2 - f^2 = -96 ≠ 0`, and the quadrilateral is not a rhombus (`13 ≠ 15`).
- **Amended formalization**: `tiltedRT_eq_zero_of_ad_eq_bc` (`TiltedKites.lean`) proves that when `PairwiseDistinct4 A B C D`, `tiltedRTPts A B C D = 0`, and `a d - b c = 0`, the configuration is either a parallelogram (`a = c`, `b = d`, equal diagonal midpoints, and parallelogram law `2a^2 + 2b^2 - e^2 - f^2 = 0`) or a symmetric kite (`a = b`, `c = d`, `C` equal to the reflection of `A` across line `B D`), which is a rhombus if and only if `a = c`.

---

### 3. Degenerate collinear configurations in Theorem 4 and Theorem 7

- **Source location**: `cyclic-reorganized.tex`, Section 2, definition of convex configuration (lines 141–142) and Theorem 4 (lines 180–185); Section 3, Theorem 7 (lines 305–307).
- **Note**: On lines 141–142, a configuration of four points is defined as *convex* if it *"does not have a point contained in the convex hull of the other three points"* (`IsConvex4`). Theorem 4 states without non-degeneracy hypotheses that four points are convex iff `(N ≥ 0 ∧ M ≥ 0) ∨ (N ≤ 0 ∧ M ≤ 0)`, and convex and ordered sequentially iff `N ≥ 0 ∧ M ≥ 0`. Likewise, Theorem 7 asserts that any four planar points satisfying `P = 0` form a convex configuration and lie on a circle or straight line. On degenerate configurations with three or four collinear points, an intermediate point lies in the segment joining two others, and hence inside the closed convex hull of the remaining three points (`¬ IsConvex4`), even when `0 ≤ N`, `0 ≤ M`, or `P = 0`.
- **Verified counterexamples**:
  - `three_collinear_hullN_nonneg_hullM_nonneg_not_isConvex4` (`PlanarConfiguration.lean`): `A = (0, 0)`, `B = (1, 0)`, `C = (2, 0)`, `D = (0, 1)` satisfies `PairwiseDistinct4`, `0 ≤ hullN`, `0 ≤ hullM`, and `¬ IsConvex4`.
  - `four_collinear_hullN_zero_hullM_zero_not_isConvex4_not_orderedSequentially4` (`PlanarConfiguration.lean`): `A = (0, 0)`, `B = (2, 0)`, `C = (1, 0)`, `D = (3, 0)` satisfies `PairwiseDistinct4`, `hullN = 0`, `hullM = 0`, `¬ IsConvex4`, and `¬ OrderedSequentially4`.
  - `converse_ptolemy_collinear_not_isConvex4` (`CyclicQuadrilaterals.lean`): `A = (0, 0)`, `B = (1, 0)`, `C = (2, 0)`, `D = (3, 0)` satisfies `PairwiseDistinct4`, `pechPPts A B C D = 0`, `Collinear ℝ {A, B, C, D}`, and `¬ IsConvex4`.
- **Amended formalization**:
  - Unconditionally, `not_isConcave4_iff` (`PlanarConfiguration.lean`) shows `(0 ≤ hullN ∧ 0 ≤ hullM) ∨ (hullN ≤ 0 ∧ hullM ≤ 0)` characterizes non-concavity `¬ IsConcave4`, and `converse_ptolemy_cospherical_or_collinear` (`CyclicQuadrilaterals.lean`) shows `pechPPts A B C D = 0` implies `(Cospherical {A, B, C, D} ∨ Collinear ℝ {A, B, C, D}) ∧ ¬ IsConcave4 A B C D`.
  - Assuming non-degeneracy (`¬ IsDegenerate4`), `isConvex4_iff_of_not_isDegenerate4` and `isConvex4_and_orderedSequentially4_iff_of_not_isDegenerate4` (`PlanarConfiguration.lean`) establish the literal equivalences for `IsConvex4` and `OrderedSequentially4`. Assuming `PairwiseDistinct4` and `¬ Collinear ℝ {A, B, C, D}`, `converse_ptolemy` (`CyclicQuadrilaterals.lean`) proves `Cospherical {A, B, C, D} ∧ IsConvex4 A B C D ∧ OrderedSequentially4 A B C D`.

## Source & Attribution

- **Title**: *Some Polynomial Conditions for Cyclic Quadrilaterals, Tilted Kites and Other Quadrilaterals*
- **Author(s)**: Manuele Santoprete
- **Copyright**: Copyright © 2023 Manuele Santoprete (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10071 (`arXiv:2302.10071v1`, posted 2023-02-20; `math.MG`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source scope**: Covers all formalizable definitions, algebraic identities, and theorems in Sections 2–5 of the compiled TeX source (`cyclic-reorganized.tex`). Uncompiled draft material wrapped in `\iffalse ... \fi` blocks in the TeX source is excluded.
- **Statement discrepancies**: Three mathematical discrepancies in the compiled preprint — a sign discrepancy in `W_T`, the omission of non-rhombus kites in the `a d - b c = 0` case of `R_T = 0`, and degenerate collinear failure of strict vertex-hull convexity in convex-hull classification and the converse of Ptolemy's theorem — are documented with explicit verified counterexamples and amended statements in `## Formalization Notes`.
- **Standing formalization notes**:
  - In Sections 2–4, the preprint assumes the four planar points are distinct so that `a, b, c, d, e, f > 0`; theorems relying on positive side/diagonal lengths take `PairwiseDistinct4 A B C D` explicitly, while algebraic and reflection identities hold unconditionally.
  - Item 2 of the degenerate clause of Theorem 10 prints `A, B and c` (a lowercase typographical slip for `C`, confirmed by `A, B and C` in its proof) and is formalized with `Collinear ℝ {A, B, C}`.

## Module Structure & Source Mapping

| Source location (`cyclic-reorganized.tex`) | Lean module | Main formalized declarations |
|:--- |:--- |:--- |
| §2 Cayley–Menger `CM`, planarity, `288 V²` (Theorem 1) | [`Polynomials.lean`](Papers/arxiv_2302_10071/Polynomials.lean) | `cayleyMengerPoly`, `cayleyMengerPoly_eq_zero_of_planar`, `cayleyMengerPoly_dist_eq_288_mul_volume_sq` |
| §2 Euler & Generalized Quadrilateral Thms (Theorems 2–3) | [`Polynomials.lean`](Papers/arxiv_2302_10071/Polynomials.lean) | `euler_quadrilateral_law`, `generalized_quadrilateral_theorem` |
| §2 Radical Membership (Proposition 1) | [`Polynomials.lean`](Papers/arxiv_2302_10071/Polynomials.lean) | `adjoinedRabinowitschIdeal`, `mem_radical_span_iff_one_mem_adjoined` |
| §2 Convexity, `Δ` tables, Theorem 4 | [`PlanarConfiguration.lean`](Papers/arxiv_2302_10071/PlanarConfiguration.lean) | `triDet`, `hullN`, `hullM`, `IsConcave4`, `IsConvex4`, `thm_hulls_table_pos`, `thm_hulls_table_neg`, `not_isConcave4_iff`, `isConvex4_iff_of_not_isDegenerate4`, `isConvex4_and_orderedSequentially4_iff_of_not_isDegenerate4`, `all_triDet_eq_zero_iff_collinear` |
| §2 Concyclicity determinant (Theorem 5) | [`PlanarConfiguration.lean`](Papers/arxiv_2302_10071/PlanarConfiguration.lean) | `concyclicDet`, `concyclicDet_eq_zero_iff` |
| §3 Pech polynomials `P, Q, S, K, R, W` & identities | [`Polynomials.lean`](Papers/arxiv_2302_10071/Polynomials.lean), [`CyclicQuadrilaterals.lean`](Papers/arxiv_2302_10071/CyclicQuadrilaterals.lean) | `pechP`..`pechW`, `pech_identity1`..`pech_identity3`, `pech_identity1_fin_two`..`pech_identity3_fin_two` |
| §3 Ptolemy's Theorem (Theorem 6) | [`CyclicQuadrilaterals.lean`](Papers/arxiv_2302_10071/CyclicQuadrilaterals.lean) | `ptolemy_ineq`, `ptolemy_circle`, `ptolemy_line`, `ptolemy_line_param`, `ptolemy_theorem` |
| §3 Converse of Ptolemy (Theorem 7) | [`CyclicQuadrilaterals.lean`](Papers/arxiv_2302_10071/CyclicQuadrilaterals.lean) | `four_mul_sq_mul_hullN_of_pechP_eq_zero`, `four_mul_sq_mul_hullM_of_pechP_eq_zero`, `converse_ptolemy_cospherical_or_collinear`, `converse_ptolemy`, `converse_ptolemy_collinear_not_isConvex4` |
| §3 Pech equivalence `(K = 0 ∧ S = 0) ↔ P = 0` (Theorem 8) | [`CyclicQuadrilaterals.lean`](Papers/arxiv_2302_10071/CyclicQuadrilaterals.lean) | `pechK_and_pechS_eq_zero_iff_pechP_eq_zero` |
| §3 `R = 0` theorem & remark (Theorem 9) | [`CyclicQuadrilaterals.lean`](Papers/arxiv_2302_10071/CyclicQuadrilaterals.lean) | `supplementary_angles_of_pechR_eq_zero`, `thm_R_eq_zero_nondegenerate`, `thm_R_eq_zero_degenerate`, `dist_midpoint_diagonals_of_pechR_eq_zero`, `pechR_nondegenerate_witness` |
| §4 Tilted kite polynomials & identities (`W_T` fix) | [`Polynomials.lean`](Papers/arxiv_2302_10071/Polynomials.lean), [`TiltedKites.lean`](Papers/arxiv_2302_10071/TiltedKites.lean) | `tiltedKT`..`tiltedWTCorr`, `tilted_identityT`, `tilted_identity_S`, `tilted_identity_W_discrepancy`, `tilted_identity_W_counterexample`, `tilted_identity_WCorr` |
| §4 Cases `Q_T = 0` and `P_T = 0` | [`TiltedKites.lean`](Papers/arxiv_2302_10071/TiltedKites.lean) | `tiltedQT_eq_zero_classification`, `tiltedPT_eq_zero_classification` |
| §4 `R_T = 0` theorem (Theorem 10) | [`TiltedKites.lean`](Papers/arxiv_2302_10071/TiltedKites.lean) | `equal_angles_of_tiltedRT_eq_zero`, `tiltedRT_eq_zero_of_ad_eq_bc`, `tiltedRT_ad_eq_bc_kite_counterexample`, `thm_RT_eq_zero_nondegenerate`, `thm_RT_eq_zero_degenerate`, `tiltedRT_nondegenerate_witness` |
| §4 Reflection theorem (`R_T(A,B,C',D) = 0 ↔ P_T Q_T = 0`, Theorem 11) | [`TiltedKites.lean`](Papers/arxiv_2302_10071/TiltedKites.lean) | `tiltedRTPts_sub_tiltedPT_mul_tiltedQT`, `tiltedRTPts_reflection_bd`, `tiltedKTPts_reflection_bd`, `tiltedRT_reflection_iff` |
| §5 Symmetric `K₁, R₁` & Gröbner `K_G, Q_G, R_G` | [`Polynomials.lean`](Papers/arxiv_2302_10071/Polynomials.lean), [`TiltedKites.lean`](Papers/arxiv_2302_10071/TiltedKites.lean) | `symK1`, `symR1`, `groebnerKG`, `groebnerQG`, `groebnerRG`, `sym_identity1`..`sym_identity_sum_sq`, `groebner_identity`, `groebner_identity_fin_two` |
| Umbrella re-export | [`Papers/arxiv_2302_10071/`](Papers/arxiv_2302_10071/) | Re-exports all four submodules |

## Building

```bash
lake build
```

# Equable Triangles on the Eisenstein Lattice (`arXiv:2309.04476v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Christian Aebi and Grant Cairns, *"Equable Triangles on the Eisenstein Lattice"* (`arXiv:2309.04476v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Formalization Notes

None. All formal mathematical statements in `main.tex` (`arXiv:2309.04476v1`)—namely Theorem 1, Lemma 1, and Equations (1) and (2)—hold as stated under the paper's standard conventions $\mathbb{N} = \{1, 2, \dots\}$ and non-degenerate triangles. (In the prose proof of Theorem 1 on line 161 of `main.tex`, the radicand inside $\frac{4 + \sqrt{16 + 12x^2}}{3x}$ is once printed as $16 + 4x^2$, which does not affect any formal statement or inequality.)

## Source & Attribution

- **Title**: *Equable Triangles on the Eisenstein Lattice*
- **Author(s)**: Christian Aebi, Grant Cairns
- **Copyright**: Copyright © 2023 Christian Aebi, Grant Cairns (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04476 (`arXiv:2309.04476v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

A Euclidean triangle is *equable* if its perimeter equals its area. While the five equable integer-sided (Heron) triangles are well known, Aebi and Cairns classify all equable triangles whose vertices lie on the Eisenstein lattice $\mathbb{Z}[\omega] \subset \mathbb{C}$, where $\omega = -\frac{1}{2} + i\frac{\sqrt{3}}{2}$. Up to Euclidean motions (`ℂ ≃ᵃⁱ[ℝ] ℂ`), there are precisely two equivalence classes:

1. **Equilateral class (`equableTriangleA`)**: vertices $A = 8 + 4\omega$, $B = 4 + 8\omega$, $C = 0$, side lengths $(4\sqrt{3}, 4\sqrt{3}, 4\sqrt{3})$, and perimeter $=$ area $= 12\sqrt{3}$.
2. **Scalene class (`equableTriangleB`)**: vertices $A = 6 + 3\omega$, $B = 8 + 16\omega$, $C = 0$, side lengths $(3\sqrt{3}, 8\sqrt{3}, 7\sqrt{3})$, and perimeter $=$ area $= 18\sqrt{3}$.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2309_04476`:

- `Papers/arxiv_2309_04476/`: Public umbrella module re-exporting `EisensteinLattice` and `Classification`.
- `Papers/arxiv_2309_04476/EisensteinLattice.lean`:
  - Defines $\omega = -\frac{1}{2} + i\frac{\sqrt{3}}{2}$ (`eisensteinOmega`), the embedding `eisensteinComplexLift` from `AlternatingSignMatrix.EisensteinInt` into $\mathbb{C}$, the Eisenstein lattice `eisensteinLattice : Submodule ℤ ℂ`, and its $\mathbb{R}$-basis `eisensteinRealBasis`.
  - Proves the squared-norm formula $|a_1 + a_2 \omega|^2 = a_1^2 - a_1 a_2 + a_2^2 \in \mathbb{N}$ (`normSq_int_add_int_mul_omega`, `dist_sq_mem_eisensteinLattice_isNat`) and the triangle area formula $\mathrm{Area}(A, B, 0) = \frac{\sqrt{3}}{4}|a_1 b_2 - a_2 b_1|$ (`triangle_volume_eisenstein`, `triangle_signed_volume_eisenstein`).
  - Defines `trianglePerimeter`, `IsEquableTriangle`, and congruence up to Euclidean motions (`AreTrianglesCongruent` via `ℂ ≃ᵃⁱ[ℝ] ℂ`), establishing Heron's identity (`sixteen_mul_volume_sq_eq_heron`), equivalence with closed-interior Lebesgue measure (`isEquableTriangle_iff_measure_real_closedInterior`), non-degeneracy (`collinear_equable_degenerate`), and Euclidean normalization of any Eisenstein lattice triangle to $C = 0$ with $a_1, a_2, b_1, b_2 \in \mathbb{N}$ (`exists_congruent_eisenstein_triangle_nonneg_coords`).
- `Papers/arxiv_2309_04476/Classification.lean`:
  - Proves `isSquare_of_sum_sqrt_natCast_eq_ratCast` via Besicovitch's theorem (`Real.linearIndependent_sqrt_of_squarefree`), deducing Lemma 1: every side length of an equable Eisenstein triangle equals $\sqrt{3}n$ for some $n \in \mathbb{N}_{>0}$ (`side_lengths_sqrt_three_mul_nat`).
  - Proves Heron's equable equation (1) (`heron_equable_side_eq`), the reduced Diophantine equation $3uvw = 16(u + v + w)$ (Equation (2), `equable_eisenstein_half_perimeter_eq`), parity reduction to $3xyz = 4(x + y + z)$ (`three_mul_prod_eq_sixteen_mul_sum_even`), and uniqueness of the positive integer solutions $(1, 2, 6)$ and $(2, 2, 2)$ (`three_mul_prod_eq_four_mul_sum_solutions`).
  - Constructs `equableTriangleA` and `equableTriangleB`, verifies their lattice membership, side lengths, equability, Figure 1 Cartesian coordinates (`figure1_shifted_equableTriangleA_cartesian`, `figure1_equableTriangleB_cartesian`), and non-congruence (`not_areTrianglesCongruent_equableTriangleA_equableTriangleB`), and proves Theorem 1 (`equable_eisenstein_triangle_classification`, `existsUnique_two_equable_eisenstein_classes`).

## Canonical Upstream Reuse

- **Euclidean triangles, volume, and area**: `Affine.Triangle ℝ P` (`Mathlib.LinearAlgebra.AffineSpace.Simplex.Basic`), `Affine.Simplex.volume` (`Mathlib.Geometry.Euclidean.Volume.Def`), `Affine.Triangle.volume_eq_mul_sin` (`Mathlib.Geometry.Euclidean.Volume.Triangle`), `Affine.Simplex.volume_eq_volume_real_closedInterior` (`Mathlib.Geometry.Euclidean.Volume.MeasureSimplex`), `Complex.areaForm` (`Mathlib.Analysis.InnerProductSpace.TwoDim`).
- **Euclidean motions and congruence**: `ℂ ≃ᵃⁱ[ℝ] ℂ` (`Mathlib.Analysis.Normed.Affine.Isometry`), `Complex.conjLIE` (`Mathlib.Analysis.Complex.Basic`), `EuclideanGeometry.exists_affineIsometryEquiv_of_dist_eq` (`PaperLib.Geometry.Euclidean.Tetrahedron`).
- **Eisenstein integers**: `AlternatingSignMatrix.EisensteinInt` and `AlternatingSignMatrix.eisensteinLift` (`PaperLib.Combinatorics.AlternatingSignMatrix.DoubleStaircase`).
- **Square-root linear independence**: `Real.linearIndependent_sqrt_of_squarefree` (`PaperLib.NumberTheory.Real.Besicovitch`) and `Nat.sqfreeCore` / `Nat.sqfreeRoot` (`PaperLib.NumberTheory.Real.SquarefreeCore`).

## Source Correspondence

| Source Reference (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Section 1, Definition of Eisenstein lattice & equable triangles (lines 42–44) | `eisensteinOmega`, `eisensteinLattice`, `trianglePerimeter`, `IsEquableTriangle` |
| Section 1, Theorem 1 (lines 46–54) | `equableTriangleA`, `equableTriangleB`, `equable_eisenstein_triangle_classification`, `existsUnique_two_equable_eisenstein_classes` |
| Section 1, Figure 1 (lines 56–105) | `figure1_shifted_equableTriangleA_cartesian`, `figure1_equableTriangleB_cartesian` |
| Section 2, Lattice normalization, squared side lengths, signed area (lines 109–111) | `exists_congruent_eisenstein_triangle_nonneg_coords`, `normSq_int_add_int_mul_omega`, `dist_sq_mem_eisensteinLattice_isNat`, `triangle_volume_eisenstein`, `triangle_signed_volume_eisenstein` |
| Section 2, Lemma 1 (lines 112–121) | `isSquare_of_sum_sqrt_natCast_eq_ratCast`, `side_lengths_sqrt_three_mul_nat` |
| Section 2, Equation (1) (lines 129–132) | `heron_equable_side_eq` |
| Section 2, Equation (2) & Diophantine classification (lines 133–171) | `equable_eisenstein_half_perimeter_eq`, `three_mul_prod_eq_sixteen_mul_sum_even`, `three_mul_prod_eq_four_mul_sum_solutions` |

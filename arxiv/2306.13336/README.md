# The Determinant of Cubic-Matrix of Order 2 and Order 3: Basic Properties and Algorithms

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All definitions, propositions, theorems, and determinant algorithms (`P 1` and `P 2`) in compiled `SalihuZaka-paper1-22Jun2023.tex` (`arXiv:2306.13336v1`) are mathematically sound. Two minor arithmetic/notation discrepancies appear in the worked examples of Section 3:

### 1. Swapped variables in the concluding relation of Example 3

- **Source location**: `arXiv:2306.13336v1`, `SalihuZaka-paper1-22Jun2023.tex`, Section 3, Example 3, line 1286.
- **Note**: After correctly obtaining $\det(B) = 6$ by scaling the first horizontal layer ($i = 1$) of the $2 \times 2 \times 2$ matrix $A$ from Example 1 ($\det(A) = 2$) by $3$, the closing sentence writes $|A| = 3 \cdot |B|$ (and refers to "example 2" instead of Example 1). Since $\det(A) = 2$ and $\det(B) = 6$, we have $2 \neq 3 \cdot 6 = 18$; the scaling property gives $\det(B) = 3 \cdot \det(A)$.
- **Lean verification** (`Papers/arxiv_2306_13336/Examples.lean`):
  - Counterexample to the printed equality: `Papers.arxiv_2306_13336.cubicDet_exampleOrder2_ne_three_mul_scaleHorizontal` (`cubicDet exampleOrder2 ≠ 3 * cubicDet (scaleHorizontal exampleOrder2 0 3)`).
  - Amended equality: `Papers.arxiv_2306_13336.cubicDet_exampleOrder2_scaleHorizontal_eq_three_mul` (`cubicDet (scaleHorizontal exampleOrder2 0 3) = 3 * cubicDet exampleOrder2`).

### 2. Sign slip in the printed intermediate sum of Example 9

- **Source location**: `arXiv:2306.13336v1`, `SalihuZaka-paper1-22Jun2023.tex`, Section 3, Example 9, line 1906.
- **Note**: After interchanging the first two vertical layers ($k = 1, 2$) of the $3 \times 3 \times 3$ matrix $A$ from Example 2, the final determinant value $\det(B) = -63$ is correct, but the displayed intermediate sum `-6 + 3 - 24 - 24 - 10 - 6 + 6 - 10 - 4 - 4` evaluates to $-79$ rather than $-63$; the two terms of magnitude $4$ carry positive signs (`+4 + 4`).
- **Lean verification** (`Papers/arxiv_2306_13336/Examples.lean`):
  - Disproof of the printed intermediate sum: `Papers.arxiv_2306_13336.example9_printed_sum_ne_det`.
  - Repaired intermediate sum and exact determinant value: `Papers.arxiv_2306_13336.example9_repaired_sum_eq_det` and `Papers.arxiv_2306_13336.cubicDet_exampleOrder3_swapFrontal`.

## Source & Attribution

- **Title**: *The Determinant of Cubic-Matrix of order 2 and order 3: Some basic Properties and Algorithms*
- **Author(s)**: Armend Salihu, Orgest Zaka
- **Copyright**: Copyright © 2023 Armend Salihu, Orgest Zaka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13336 (`arXiv:2306.13336v1`); DOI: https://doi.org/10.55549/epstem.1605538; The Eurasia Proceedings of Science, Technology, Engineering & Mathematics 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers every compiled definition, proposition, theorem, worked example, and algorithm in `arXiv:2306.13336v1` (`SalihuZaka-paper1-22Jun2023.tex`) inside `namespace Papers.arxiv_2306_13336`.

Three-dimensional $m \times n \times p$ matrices over a scalar type $R$ are represented on `TubalTensor.Tensor3 R m n p` (`Fin m → Fin n → Fin p → R`), whose built-in slice projections `TubalTensor.horizontalSlice`, `TubalTensor.lateralSlice`, and `TubalTensor.frontalSlice` correspond directly to horizontal layers (fixed $i$), vertical pages (fixed $j$), and vertical layers (fixed $k$). All algebraic properties are proved in full generality for arbitrary order $n \in \mathbb{N}$ over an arbitrary commutative ring $R$ via the Cayley permutation-expansion determinant

$$\det(A) = \sum_{\sigma, \tau \in S_n} \mathrm{sgn}(\sigma)\,\mathrm{sgn}(\tau) \prod_{i=0}^{n-1} A_{i,\sigma(i),\tau(i)},$$

and explicitly matched to the paper's 4-term order-2 formula (`detOrder2`), 36-term order-3 formula (`detOrder3`), direct algorithm `P 1` (`det3DDirect`), and optimized recursive cofactor algorithm `P 2` (`det3DOptimized`). Two minor printed-arithmetic discrepancies in Examples 3 and 9 are recorded with Lean verifications in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper section / items (`arXiv:2306.13336v1`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (Def. 1, Fig. 1) & Section 2 (Def. `defOrder2`, Def. `defOrder3`) | `Papers/arxiv_2306_13336/Defs.lean` | `ofFrontalSlices`, `orderOneEquiv`, `cubicDet`, `detOrder2`, `detOrder3`, `unitCubicMatrix`, `scaleHorizontal`, `scaleLateral`, `scaleFrontal`, `permuteHorizontal`, `permuteLateral`, `permuteFrontal`, `swapHorizontal`, `swapLateral`, `swapFrontal`, `minor3D`, `cubicDet_succ_zero`, `cubicDet_two_eq`, `cubicDet_three_eq` |
| Section 3 (Def. 4, Prop. 1, Thm. 1, Prop. 2, Thm. 2, Thm. 3) | `Papers/arxiv_2306_13336/Properties.lean` | `cubicDet_unitCubicMatrix`, `cubicDet_eq_zero_of_zero_plane`, `cubicDet_scaleHorizontal`, `cubicDet_scaleLateral`, `cubicDet_scaleFrontal`, `cubicDet_permuteHorizontal`, `cubicDet_swapHorizontal`, `cubicDet_permuteLateral`, `cubicDet_permuteFrontal`, `cubicDet_swapLateral`, `cubicDet_swapFrontal`, plus `detOrder2_*` and `detOrder3_*` specializations |
| Section 4 (Algorithms `P 1` and `P 2`) | `Papers/arxiv_2306_13336/Algorithms.lean` | `cubicDet_succ_horizontal`, `cubicDetRec`, `cubicDetRec_eq_cubicDet`, `det3DDirect`, `det3DOptimized`, `det3DOptimized_eq_det3DDirect` |
| Sections 2–3 (Examples 1–9), algorithm checks, & formalization notes verifications | `Papers/arxiv_2306_13336/Examples.lean` | `exampleOrder2`, `exampleOrder3`, `detOrder2_exampleOrder2`, `det3DDirect_and_optimized_exampleOrder2`, `detOrder3_exampleOrder3`, `det3DDirect_and_optimized_exampleOrder3`, `cubicDet_exampleOrder2_scaleHorizontal`, `cubicDet_exampleOrder2_ne_three_mul_scaleHorizontal`, `cubicDet_exampleOrder2_swapHorizontal`, `cubicDet_exampleOrder3_swapHorizontal`, `cubicDet_exampleOrder2_swapLateral`, `cubicDet_exampleOrder3_swapLateral`, `cubicDet_exampleOrder2_swapFrontal`, `cubicDet_exampleOrder3_swapFrontal`, `example9_printed_sum_ne_det`, `example9_repaired_sum_eq_det` |
| Umbrella export | `Papers/arxiv_2306_13336/` | Re-exports all four modules |

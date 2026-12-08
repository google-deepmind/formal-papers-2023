# Properties of Sequence of Linear Functionals on $BV$ with Applications

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the paper by L-E. Persson, V. Tsagareishvili, and G. Tutberidze.

## Source & Attribution

- **Title**: *Properties of sequence of linear functionals on $BV$ with applications*
- **Author(s)**: L-E. Persson, V. Tsagareishvili, G. Tutberidze
- **Copyright**: Copyright © 2023 L-E. Persson, V. Tsagareishvili, G. Tutberidze (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04403 (`arXiv:2308.04403v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of every definition, preliminary lemma and theorem, main theorem, corollary, and application in `arXiv:2308.04403v1`, including self-contained proofs of the two cited classical orthogonal-series theorems used in the paper (Banach's almost-everywhere divergence theorem for general $L^2(0, 1)$ orthonormal systems and the Menshov–Rademacher almost-everywhere convergence theorem).

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2308_04403/` | Root export module re-exporting all formalization modules |
| `Papers/arxiv_2308_04403/Basic.lean` | Section 2 definitions (`IsOrthonormalSystemOnUnit`, `totalVariationOnUnit`, Banach space `AbsContUnitSpace`, `IsInLittleL2`, `HasWeightGrowth`, `fourierCoeff`, `kernelQ`, `functionalU`, `supPartialKernelIntegral`, `IsBoundedFunctionalSeq`), Lemma 1.1 (`lemma_1_1`), and $L^2$/bounded-variation estimates |
| `Papers/arxiv_2308_04403/MainBounds.lean` | Section 3 main results: uniform boundedness on $BV([0, 1])$ (`theorem_3_1`, `theorem_3_1_bound`, `theorem_3_1_limsup_lt_top`) and sharpness in the Banach space $A$ (`theorem_3_2`, `theorem_3_2_limsup_eq_top`) |
| `Papers/arxiv_2308_04403/Applications.lean` | Section 4 applications: square-summability of weighted Fourier coefficients (`theorem_3_3`), almost-everywhere convergence (`corollary_3_4`, `remark_unit_weights`), sharpness for non-zero $g \in A$ (`theorem_3_5`), uniform $O(1/n)$ antiderivative criterion (`theorem_4_1`, `theorem_4_1_bound`), and the classical trigonometric orthonormal system witness (`trigSystem`, `isOrthonormalSystemOnUnit_trigSystem`, `trigSystem_antideriv_bound`, `theorem_4_1_trigSystem`, `isBoundedFunctionalSeq_trigSystem`) |

## Paper-to-Lean Correspondence

| Paper Reference (`arXiv:2308.04403v1`) | Lean Declaration (`Papers.arxiv_2308_04403`) |
|:--- |:--- |
| Section 2, eq. `(*)` (space $A$ and norm $\|f\|_A$) | `AbsContUnitSpace`, `AbsContUnitSpace.norm_eq`, `instCompleteSpaceAbsContUnitSpace` |
| Section 2, eqs. `(2)`–`(1.4)` ($U_n$, $Q_n$, $(A_1)$, $B_n$) | `functionalU`, `kernelQ`, `HasWeightGrowth`, `supPartialKernelIntegral`, `IsBoundedFunctionalSeq` |
| Lemma 1.1 (`lemma1.1`, eq. `(1.2)`) | `lemma_1_1` |
| Theorem A (`fourier`, Banach 1932) | `MeasureTheory.exists_orthonormal_limsup_fourierPartialSum_eq_top` |
| Theorem B (`theorem1.1`, Menshov–Rademacher 1922–1923) | `MeasureTheory.tendsto_sum_ae_of_summable_sq_mul_log_sq`, `MeasureTheory.tendsto_sum_ae_of_summable_sq_mul_logb_two_sq` |
| Theorem 3.1 (`theorem3.1`) | `theorem_3_1`, `theorem_3_1_bound`, `theorem_3_1_limsup_lt_top` |
| Theorem 3.2 (`theorem3.2`) | `theorem_3_2`, `theorem_3_2_limsup_eq_top` |
| Theorem 3.3 (`theorem3.3`) | `theorem_3_3` |
| Corollary 1 (`theorem3.4`) | `corollary_3_4` |
| Section 4, Remark ($d_k = 1$) | `remark_unit_weights` |
| Theorem 3.5 (`theorem3.5`) | `theorem_3_5` |
| Theorem 4.1 (`theorem4.1`) | `theorem_4_1`, `theorem_4_1_bound` |
| Section 4, Remark (trigonometric system) | `trigSystem`, `isOrthonormalSystemOnUnit_trigSystem`, `trigSystem_antideriv_bound`, `theorem_4_1_trigSystem`, `isBoundedFunctionalSeq_trigSystem` |

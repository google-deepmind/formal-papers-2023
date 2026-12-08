# Winding Number Criterion for the Origin to Belong to the Numerical Range of a Matrix on a Loop of Matrices

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Cheng Guo and Shanhui Fan, *"Winding number criterion for the origin to belong to the numerical range of a matrix on a loop of matrices"* (`arXiv:2311.00849v1`).

## Overview

For a continuous closed loop of invertible complex $n \times n$ matrices $A : [0, 1] \to \mathrm{GL}(n, \mathbb{C})$ with $A(0) = A(1)$, let $\mathrm{wn}(A) \in \mathbb{Z}$ denote the winding number around $0$ of the closed curve $t \mapsto \det A(t)$. The main theorem of Guo and Fan proves that if $n \nmid \mathrm{wn}(A)$, then there exists $\varphi \in [0, 1]$ such that the origin belongs to the numerical range $W(A(\varphi))$ (and in fact $0 \in \mathrm{conv}\,\lambda(A(\varphi)) \subseteq W(A(\varphi))$). Equivalently, if $A(t)$ is sectorial ($0 \notin W(A(t))$) for every $t \in [0, 1]$, then $n \mid \mathrm{wn}(A)$.

Every definition, lemma, proposition, theorem, and proof in `arXiv:2311.00849v1` is formalized faithfully on canonical `Mathlib` and `PaperLib` carriers and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- [`Papers/arxiv_2311_00849/`](Papers/arxiv_2311_00849/): Public umbrella re-exporting all six formalization modules.
- [`Papers/arxiv_2311_00849/NumericalRangeProps.lean`](Papers/arxiv_2311_00849/NumericalRangeProps.lean): Quadratic-form characterization of `Matrix.numericalRange`, sectorial matrices `IsSectorialMatrix`, Toeplitz–Hausdorff properties (`toeplitz_hausdorff_properties`), `eigenvalueConvexHull_subset_numericalRange` ($\mathrm{conv}\,\lambda(M) \subseteq W(M)$), and the intermediate-value phase-opposition lemmas (`exists_phase_diff_odd_pi`, `zero_mem_segment_of_polar_phase_half`).
- [`Papers/arxiv_2311_00849/WindingNumber.lean`](Papers/arxiv_2311_00849/WindingNumber.lean): Continuous polar lifts `IsPolarLift`, integer winding number `loopWinding`, product additivity `loopWinding_mul` / `loopWinding_finset_prod`, concatenation additivity `loopWinding_loopConcat`, convex avoidance `loopWinding_eq_zero_of_convex_avoid`, contour integral formulas `loopWinding_eq_integral`, and matrix loop winding number `matrixLoopWinding` (`matrixLoopWinding_eq_integral_trace`).
- [`Papers/arxiv_2311_00849/CaseOneAndSharpness.lean`](Papers/arxiv_2311_00849/CaseOneAndSharpness.lean): Singular matrix membership `zero_mem_numericalRange_of_det_eq_zero`, Case I ($\alpha(A) = \mathrm{id}$) winding sum formula `matrixLoopWinding_eq_sum_of_closed_eigenvalues`, Case I main theorem `exists_zero_mem_tuple_convexHull_of_closed_eigenvalues`, contrapositive lemma `dvd_matrixLoopWinding_of_closed_eigenvalues_zero_not_mem_convexHull`, and the sharpness / non-necessity family `phaseScaledLoop` ($A_k(t) = e^{2\pi i k t} A_0$, `sharpness_witness_fin_two`).
- [`Papers/arxiv_2311_00849/SchurAndUnitaryExp.lean`](Papers/arxiv_2311_00849/SchurAndUnitaryExp.lean): Constructive Schur unitary upper-triangularization (`exists_unitary_upperTriangular_of_charpoly_eq_prod`) and existence of skew-Hermitian logarithms $\exp(K) = U$ for unitary matrices (`exists_skewAdjoint_exp_eq_of_mem_unitaryGroup`).
- [`Papers/arxiv_2311_00849/HomotopyBridge.lean`](Papers/arxiv_2311_00849/HomotopyBridge.lean): The 5-stage continuous homotopy bridge loop `bridgePath`, continuous eigenvalue branches `bridgeEig`, Properties 1–4 (`bridgePath_zero`, `bridgePath_one`, `bridgeEig_zero`, `bridgeEig_one`, `bridgeEig_convexHull_subset`, `bridgePath_isUnit`), and Property 5 (`loopWinding_cycle_prod_eq_zero`, `matrixLoopWinding_bridgePath_eq_zero`).
- [`Papers/arxiv_2311_00849/MainTheorem.lean`](Papers/arxiv_2311_00849/MainTheorem.lean): Matrix loop concatenation `matrixLoopConcat` (`matrixLoopWinding_matrixLoopConcat`), full Case II ($\alpha(A) \neq \mathrm{id}$) proof of the main Theorem (`origin_mem_eigenvalueConvexHull_of_not_dvd_winding`, `origin_mem_numericalRange_of_not_dvd_winding`, `dvd_matrixLoopWinding_of_forall_isSectorialMatrix`), and the $2 \times 2$ non-vacuity witness `main_theorem_witness_fin_two`.

Reusable paper-independent Kato continuous eigenvalue root selection on compact real intervals is also formalized under standard Lean axioms in [`PaperLib/Analysis/Spectral/AnalyticPerturbation/KatoRoots.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Spectral/AnalyticPerturbation/KatoRoots.lean).

## Source Correspondence

| Paper Location (`arXiv:2311.00849v1`) | Lean Declaration (`Papers.arxiv_2311_00849`) |
|:--- |:--- |
| Section 1, Eq. (1) ($W(M)$) | `numericalRange_eq_quadForm` (`Matrix.numericalRange`) |
| Section 1, Eq. (8) & Section 2, Eqs. (20)–(22) ($\mathrm{wn}(A)$) | `matrixLoopWinding`, `matrixLoopWinding_eq_integral`, `matrixLoopWinding_eq_integral_trace` |
| Section 1, Eq. (4) ($M \in \mathbb{W}_n$) | `IsSectorialMatrix` |
| Section 3, Theorem (unnumbered) & Section 1, Eq. (9) | `origin_mem_numericalRange_of_not_dvd_winding`, `origin_mem_eigenvalueConvexHull_of_not_dvd_winding` |
| Section 1, Eqs. (11)–(15) ($A_k(t) = e^{2\pi i k t} A_0$) | `phaseScaledLoop`, `matrixLoopWinding_phaseScaledLoop`, `zero_mem_numericalRange_phaseScaledLoop_iff`, `sharpness_witness_fin_two` |
| Section 2, Proposition 1 & Eq. (16) | `toeplitz_hausdorff_properties`, `eigenvalueConvexHull_subset_numericalRange` |
| Section 1, Eq. (7) (Singular criterion $\det A(\phi) = 0$) | `zero_mem_numericalRange_of_det_eq_zero` |
| Section 3, Case I ($\alpha(A) = \mathrm{id}$, Eqs. (33)–(49)) | `matrixLoopWinding_eq_sum_of_closed_eigenvalues`, `exists_zero_mem_tuple_convexHull_of_closed_eigenvalues` |
| Section 3, Lemma (unnumbered, Eqs. (50)–(51)) | `dvd_matrixLoopWinding_of_closed_eigenvalues_zero_not_mem_convexHull` |
| Section 3, Case II bridge $A'$ & Properties 1–4 (Eqs. (56)–(59), (64)–(88)) | `bridgePath`, `bridgeEig`, `bridgePath_zero`, `bridgePath_one`, `bridgeEig_zero`, `bridgeEig_one`, `bridgeEig_convexHull_subset`, `bridgePath_isUnit` |
| Section 3, Concatenation $\tilde{A} = A \star A'$ (Eqs. (61)–(63)) | `matrixLoopConcat`, `continuousOn_matrixLoopConcat`, `isUnit_matrixLoopConcat`, `matrixLoopWinding_matrixLoopConcat` |
| Section 3, Property 5 ($\mathrm{wn}(A') = 0$, Eq. (60) & Eqs. (89)–(114)) | `loopWinding_cycle_prod_eq_zero`, `matrixLoopWinding_bridgePath_eq_zero` |

## Source & Attribution

- **Title**: *Winding number criterion for the origin to belong to the numerical range of a matrix on a loop of matrices*
- **Authors**: Cheng Guo, Shanhui Fan
- **Copyright**: Copyright © 2023 Cheng Guo and Shanhui Fan
- **Source Identifier & URLs**: `arXiv:2311.00849v1`, <https://arxiv.org/abs/2311.00849>
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legalcode: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Warranty Disclaimer**: Provided without warranties as set forth in Section 5 of the CC BY 4.0 Public License (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Adaptation Notice**: This Lean 4 formalization and accompanying documentation are an AI-generated adaptation translating the mathematical definitions, statements, and proofs of `arXiv:2311.00849v1` into Lean 4.
- **Non-Endorsement**: No endorsement of this formalization by the original authors or licensors is implied.

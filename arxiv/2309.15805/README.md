# Multipoint Boundary Value Problems for Systems of Fredholm Integro-Differential Equations

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the parameterization method, well-posedness theory, and iterative
approximation algorithms for multipoint boundary value problems for systems of linear Fredholm
integro-differential equations.

## Formalization Notes

Source: Anar T. Assanova, Elmira A. Bakirova, Roza Uteshova, *Novel approach for solving multipoint boundary value problem for integro-differential equation*, `arXiv:2309.15805v2` (*Kazakh Mathematical Journal* 20:1 (2020) 103–124).

The formalization follows the source paper faithfully and incorporates four minor typographical alignments for mathematical consistency:

- **Eq. (2.3)**: In the integral term `\sum_{s=1}^m \sum_{j=1}^k \int_{t_{s-1}}^{t_s} \varphi_j(t)\psi_j(\tau)[\dots]\,d\tau`, the integrand `[u_r(\tau) + \lambda_r]` is aligned to `[u_s(\tau) + \lambda_s]` to match the summation index `s` and Eqs. (2.7)–(2.8).
- **Eq. (2.20)**: The block indices `D_{r,i+1}(\Delta_m)` and `D_{r,m}(\Delta_m)` in the boundary-condition equation are aligned to `D_{m,i+1}(\Delta_m)` and `D_{m,m}(\Delta_m)` (evaluating Eq. (2.19) at `r = m` for Eq. (2.5)).
- **Eq. (2.24) (Theorem 2.1)**: The factor `(1 + ‖C‖)` is aligned to `(1 + ‖B_m‖)`, matching Eqs. (2.27)–(2.28) in the proof; similarly, the upper bound uses `\overline{\varphi}(k) = \max_r \int_{t_{r-1}}^{t_r} \sum_{j=1}^k ‖\varphi_j(t)‖\,dt` consistently with Eq. (2.29).
- **Eq. (4.6) (Theorem 4.1) and Theorem 4.2(d)**: The contraction condition `q_m^\varepsilon = K_m \cdot \varepsilon < 1` in Eq. (4.6) is aligned to `q_k^\varepsilon = C_k \cdot \varepsilon < 1` (matching Eq. (4.7) and Eq. (4.9)), and `\delta_m^\varepsilon` in Theorem 4.2(d) is aligned to `\delta_k^\varepsilon = \mathcal{N}(k, \Delta_m) \cdot \varepsilon < 1`.

## Source & Attribution

- **Title**: *Novel approach for solving multipoint boundary value problem for integro-differential equation*
- **Author(s)**: Anar Assanova, Elmira Bakirova, Roza Uteshova
- **Copyright**: Copyright © 2023 Anar Assanova, Elmira Bakirova, Roza Uteshova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.15805 (`arXiv:2309.15805v2`); Kazakh Mathematical Journal 20:1 (2020) 103-124
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every theorem and lemma in `Papers/arxiv_2309_15805/` is proved in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero additional axioms.
- All declarations live inside `namespace Papers.arxiv_2309_15805`, re-exported via [`Papers/arxiv_2309_15805/`](Papers/arxiv_2309_15805/).

## Module Overview

| Module | Source Coverage | Main Declarations |
|:--- |:--- |:--- |
| [`KernelApprox.lean`](Papers/arxiv_2309_15805/KernelApprox.lean) | Section 4, Eq. `(4.1)` (`main.tex`, lines 629–635) | `IsEpsKernelApprox`, `exists_isEpsKernelApprox`, `isUnit_of_norm_sub_le_of_mul_lt_one`, `norm_linearPropagator_le_exp` |
| [`BVPDefs.lean`](Papers/arxiv_2309_15805/BVPDefs.lean) | Sections 1–3, Eqs. `(1.1)`–`(1.2)`, `(2.1)`–`(2.6)`, `(2.10)`–`(2.22)`, `(3.1)`–`(3.2)`, Definitions 2.1–2.3 | `Partition`, `IsSolution`, `degenerateKernel`, `IsDegenerateSolution`, `IsWellPosed`, `IsGeneralWellPosed`, `PiecewiseCont`, `IsSpecialCauchySolution`, `IsRegularPartition`, `matrixG`, `matrixQStar`, `vecFStar` |
| [`Parameterization.lean`](Papers/arxiv_2309_15805/Parameterization.lean) | Section 2, Eqs. `(2.7)`–`(2.13)` (`main.tex`, lines 155–218) | `isSpecialCauchySolution_iff_integral`, `specialCauchyUniquelySolvable_iff_isRegularPartition`, `exists_isRegularPartition` |
| [`RightEndpoint.lean`](Papers/arxiv_2309_15805/RightEndpoint.lean) | Section 2, Eqs. `(2.14)`–`(2.18)` (`main.tex`, lines 219–256) | `muOf_eq_of_isRegularPartition`, `specialCauchySolution_right_eq` |
| [`Representation.lean`](Papers/arxiv_2309_15805/Representation.lean) | Section 2, Lemma 2.1 (`main.tex`, lines 267–281) | `gluePiecewise`, `glueContinuousMap`, `lemma_2_1_a`, `lemma_2_1_b` |
| [`ExactAlgorithm.lean`](Papers/arxiv_2309_15805/ExactAlgorithm.lean) | Section 3, Eqs. `(3.1)`–`(3.4)` (`main.tex`, lines 425–593) | `muStar`, `forcingFStar`, `closedFormSolution`, `isDegenerateSolution_closedFormSolution` |
| [`DegenerateWellPosedness.lean`](Papers/arxiv_2309_15805/DegenerateWellPosedness.lean) | Section 2, Eq. `(2.24)`, Theorems 2.1–2.2; Section 3 perturbation bound (`main.tex`, lines 283–422, 594–600) | `wellPosedConstN`, `theorem_2_1`, `theorem_2_2`, `wellPosed_of_approx_matrixQStar` |
| [`NonDegenerateIteration.lean`](Papers/arxiv_2309_15805/NonDegenerateIteration.lean) | Section 4, Eqs. `(4.2)`–`(4.10)`, Theorems 4.1–4.3 (`main.tex`, lines 625–729) | `degSolve`, `iterForcing`, `iterSeq`, `theorem_4_1`, `theorem_4_2`, `theorem_4_3`, `nonvacuous_example_wellPosed` |

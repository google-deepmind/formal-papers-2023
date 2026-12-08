# On the Properties of the Linear Conjugate Gradient Method (`arXiv:2308.00598`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zexian Liu and Qiao Li, *On the properties of the linear conjugate gradient method* (`arXiv:2308.00598`, dated `2023-08-01`, compiled source `NewCGQM.tex`).

## Source & Attribution

- **Title**: On the properties of the linear conjugate gradient method
- **Authors / Creators**: Zexian Liu and Qiao Li (School of Mathematics and Statistics, Guizhou University, Guiyang, 550025, China)
- **Source**: [`arXiv:2308.00598v1`](https://arxiv.org/abs/2308.00598) (`arXiv math.OC (2023)`, publication date `2023-08-01`, compiled source `NewCGQM.tex`)
- **Copyright**: Copyright © 2023 Zexian Liu and Qiao Li (retained by the authors under the license)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work and this adaptation are provided as-is and without warranties of any kind (see Section 5 of CC BY 4.0).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2308_00598/`, `Papers/arxiv-2308.00598/*.lean`, and `README.md`) is an AI-generated adaptation translated and formalized from `NewCGQM.tex`.
- **Non-Endorsement Notice**: No endorsement of this formalization by Zexian Liu, Qiao Li, Guizhou University, or the licensor is implied.

## Scope & Foundational Assumptions

- **Axioms**: Every declaration is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, no imported megatheorems, and no unproven conjectures.
- **Compiled TeX scope**: All active mathematical definitions, equations, theorems, and corollaries in Sections 1–3 of `NewCGQM.tex` are formalized. Commented-out (`%`) draft sections in the source `.tex` file are not part of the compiled manuscript and are excluded.
- **Generality**: Core definitions and theorems are developed in `namespace Papers.arxiv_2308_00598` for an arbitrary symmetric positive definite bounded linear operator `A : E →L[ℝ] E` (`Optimization.IsSPD A`) on a real Hilbert space `E`, with explicit finite-dimensional matrix specializations to `A : Matrix (Fin n) (Fin n) ℝ` (`A.PosDef`) acting on `EuclideanSpace ℝ (Fin n)`.
- **Formalization notes**: `None.`

## Section-to-Module Mapping

| Source Section (`NewCGQM.tex`) | Labels | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Umbrella export | Entire manuscript | [`Papers/arxiv_2308_00598/`](Papers/arxiv_2308_00598/) | Re-exports `Defs`, `ClassicalCG`, `GradientConjugacy`, `OrthogonalCG` |
| Section 1: Problem setup, exact line search, conjugate parameters, and CG recurrence | Eq. (1.1), Eq. (1.2), Eq. (1.3), Eq. (1.4), Eq. (1.5), Eq. (1.6) | [`Defs.lean`](Papers/arxiv_2308_00598/Defs.lean) | `quadObj`, `quadGrad`, `hasGradientAt_quadObj`, `isMinOn_quadObj_iff_quadGrad_eq_zero`, `exactStep`, `isExactLineSearchStep_quadObj_iff`, `isPositiveExactLineSearchStep_quadObj_iff`, `betaConj`, `betaFR`, `betaHS`, `betaPRP`, `betaDY`, `CGState`, `cgIter`, `cgX`, `cgG`, `cgD`, `cgAlpha`, `cgBeta`, `matrixQuadObj`, `matrixQuadGrad` |
| Section 1: Parameter equivalence and classical CG properties | FR/HS/PRP/DY formulas, Theorem 1.1 | [`ClassicalCG.lean`](Papers/arxiv_2308_00598/ClassicalCG.lean) | `cgIter_inner_g_d_self`, `cgIter_inner_d_A_d_eq_zero`, `cgIter_inner_g_d_eq_zero`, `cgIter_inner_g_g_eq_zero`, `cgIter_alpha_isPositiveExactLineSearchStep`, `cgBeta_formulas_eq`, `cgIter_g_finrank_eq_zero`, `cgIter_x_finrank_isMinOn`, `cgIter_x_finrank_eq_sol`, `cgIter_matrix_terminates` |
| Section 2: Conjugacy of the gradients & 3D witness | Abstract, Theorem 2.1, Eq. (2.1), Eq. (2.2) | [`GradientConjugacy.lean`](Papers/arxiv_2308_00598/GradientConjugacy.lean) | `cgIter_inner_g_succ_A_g`, `cgIter_alpha_mul_inner_g_succ_A_g`, `cgIter_inner_g_succ_A_g_eq_zero`, `cgIter_inner_g_A_g_eq_zero_of_add_one_lt`, `cgIter_gradient_conjugacy`, `cgIter_matrix_gradient_conjugacy`, `exists_cgIter_gradient_conjugacy_fin_three` |
| Section 3: Orthogonal-gradient derivation, equivalence, and finite termination | Eq. (3.1), Eq. (3.2), Eq. (3.3), Theorem 3.1, Remark 2 (with Eq. (3.1)), Corollary 1 | [`OrthogonalCG.lean`](Papers/arxiv_2308_00598/OrthogonalCG.lean) | `orthStep`, `inner_quadGrad_add_smul_eq_zero_iff_eq_orthStep`, `orthCGIter`, `orthCGIter_inner_g_succ_g`, `orthCGIter_inner_g_succ_d`, `orthCGIter_alpha_eq_exactStep`, `orthCGIter_alpha_isPositiveExactLineSearchStep`, `orthCGIter_eq_cgIter`, `orthCGIter_g_finrank_eq_zero`, `orthCGIter_matrix_terminates` |

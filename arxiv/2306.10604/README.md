# Generalized Spectrum of Second-Order Differential Operators: 3D Problems (`arXiv:2306.10604`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ivana Pultarová, *Generalized spectrum of second order differential operators: 3D problems* (`arXiv:2306.10604v1`, submitted 2023-06-18).

## Source & Attribution

- **Title**: *Generalized spectrum of second order differential operators: 3D problems*
- **Author(s)**: Ivana Pultarova
- **Copyright**: Copyright © 2023 Ivana Pultarova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10604 (`arXiv:2306.10604v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Mathematical Scope

All declarations and theorems are formalized in Lean 4 (`v4.36.0`) under **standard Lean axioms** inside `namespace Papers.arxiv_2306_10604`:

- **Weak operator formulation (Section 2.1, Problem (1))**:
  - **General symmetric / uniformly elliptic `3 × 3` matrix conductivities**: On a bounded open domain $\Omega \subset \mathbb{R}^3$ (`EuclideanSpace ℝ (Fin 3)`), given a measurable, essentially bounded `3 × 3` real matrix conductivity $K : \mathbb{R}^3 \to \mathbb{R}^{3 \times 3}$ (`IsEssBoundedMatrixCoeff`), we define the weak matrix-weighted operator $\mathcal{A}$ (`weightedMatrixOp`), the preconditioned operator $\mathcal{L}^{-1}\mathcal{A}$ (`preconditionedMatrixOp`), and its Hilbert-space complexification `preconditionedMatrixOpC`. Pointwise eigenvalues of the symmetric part are given by `matrixEigenvalue`, bridged to `TauCeti.PDE.UniformlyEllipticOn` and `Matrix.PosDef`. Orthogonal coordinate changes $x = U y$ ($U^\top U = I$) induce `orthConjMatrix` and satisfy unitary spectral invariance (`spectrum_preconditionedMatrixOpC_orthConj`).
  - **Diagonal conductivities**: On homogeneous Sobolev space $H_0^1(\Omega)$ (`H01`, built on `TauCeti.W1p0 MeasureTheory.volume Ω 2`), for a measurable, essentially bounded diagonal conductivity $K(x) = \mathrm{diag}(\kappa_1(x), \kappa_2(x), \kappa_3(x))$ (`IsEssBoundedDiagCoeff`), we define the weak Dirichlet Laplacian $\mathcal{L}$ (`laplacianOp`), Lax–Milgram inverse $\mathcal{L}^{-1}$ (`invLaplacianOp`), conductivity-weighted operator $\mathcal{A}$ (`weightedOp`), preconditioned operator $\mathcal{L}^{-1}\mathcal{A}$ (`preconditionedOp`), and its complexification `preconditionedOpC`, whose complex spectrum represents $\mathrm{sp}(\mathcal{L}^{-1}\mathcal{A}) \subseteq \mathbb{C}$.
- **Main theorem (Theorem 2.1)**:
  - **General symmetric and uniformly elliptic SPD matrix conductivities**: For any bounded connected open domain $\Omega \subset \mathbb{R}^3$ and pointwise symmetric matrix conductivity $K$ continuous on $\overline{\Omega}$ (`spectrum_preconditionedMatrixOpC_eq_convexHull_image_closure`, `spectrum_preconditionedMatrixOpC_eq_convexHull_spectrum`, `spectrum_preconditionedMatrixOpC_of_continuousOn`), as well as uniformly elliptic and continuous positive-definite (`Matrix.PosDef`) specializations (`spectrum_preconditionedMatrixOpC_of_uniformlyEllipticOn`, `spectrum_preconditionedMatrixOpC_subset_Icc_of_uniformlyEllipticOn`, `spectrum_preconditionedMatrixOpC_of_posDef`),
    $$\mathrm{sp}(\mathcal{L}^{-1}\mathcal{A}) = \mathrm{Conv}\!\left(\bigcup_{i=1}^3 \lambda_i(\overline{\Omega})\right) = \mathrm{Conv}\!\left(\bigcup_{x \in \overline{\Omega}} \mathrm{sp}(K(x))\right).$$
  - **Diagonal specialization** (`spectrum_preconditionedOpC_eq_convexHull_image_closure`): for $K(x) = \mathrm{diag}(\kappa_1(x), \kappa_2(x), \kappa_3(x))$ continuous on $\overline{\Omega}$, $\mathrm{sp}(\mathcal{L}^{-1}\mathcal{A}) = \mathrm{Conv}\!\left(\bigcup_{i=1}^3 \kappa_i(\overline{\Omega})\right)$.
- **Supporting lemmas (Section 2)**:
  - **Lemma 2.2**: At any interior point of continuity $x^0 \in \Omega$, every pointwise eigenvalue $\lambda_i(x^0)$ of symmetric $K(x^0)$ (`matrixEigenvalue_mem_spectrum_of_continuousAt`, `mem_spectrum_real_mem_spectrum_preconditionedMatrixOpC_of_continuousAt`) and every diagonal entry $\kappa_i(x^0)$ (`diagCoeff_mem_spectrum_of_continuousAt`) lies in $\mathrm{sp}(\mathcal{L}^{-1}\mathcal{A})$, proved via orthogonal diagonalization and Pultarová's toroidal test functions supported in an $r^2$-neighborhood of a 2D disc orthogonal to a coordinate direction.
  - **Lemma 2.3 and Lemma 2.4**: If $\sup_\Omega \lambda_j < \inf_\Omega \lambda_m$ ($j \ne m$) and $K$ is either symmetric and constant on a nonempty open subdomain $S \subseteq \Omega$ or symmetric and continuous at a single interior point $x^0 \in \Omega$, then $[\sup_\Omega \lambda_j, \inf_\Omega \lambda_m] \subseteq \mathrm{sp}(\mathcal{L}^{-1}\mathcal{A})$ (`Icc_sup_inf_matrixEigenvalue_subset_spectrum_of_constOn`, `Icc_sup_inf_matrixEigenvalue_subset_spectrum_of_continuousAt`, and diagonal counterparts `Icc_sup_inf_subset_spectrum_of_constOn`, `Icc_sup_inf_subset_spectrum_of_continuousAt`), proved via 3D tensor-product damped sine wave packets supported in small coordinate boxes.
  - **Lemma 2.5**: Numerical-range upper bound in the $\mathcal{L}$-energy inner product for both general symmetric matrix conductivities (`weightedMatrixOp_self_bounds`, `spectrum_matrix_subset_Icc`, `spectrum_matrix_subset_convexHull_closure`) and diagonal conductivities (`spectrum_subset_convexHull_image_closure`).
- **Concrete intended-domain instantiations on `(0, 1)³` (`unitCubeOpen`)**:
  - Non-diagonal uniformly elliptic SPD matrix conductivity (`rotatedSPDMatrix`), yielding $\mathrm{sp}(\mathcal{L}^{-1}\mathcal{A}) = [2, 8]$.
  - Anisotropic diagonal conductivity (`anisotropicLinearCoeff`), yielding $\mathrm{sp}(\mathcal{L}^{-1}\mathcal{A}) = [1, 9]$.
- **Section 3 (Discussion)**: Contains prose discussion and open questions on finite-element discretization; every theorem, lemma, and definition in the paper (Sections 1–2) is formalized.

## Module Map

| Module | Source Reference | Key Declarations |
| :--- | :--- | :--- |
| `Papers/arxiv-2306.10604/OperatorSetup.lean` | Section 2.1 (Problem (1)) | `H01`, `IsEssBoundedDiagCoeff`, `laplacianOp`, `invLaplacianOp`, `weightedOp`, `preconditionedOp`, `preconditionedOpC`, `mem_spectrum_preconditionedOpC_of_approx_eigenseq`, `ofLipschitzCompactSupport` |
| `Papers/arxiv-2306.10604/UpperBound.lean` | Lemma 2.5 | `spectrum_subset_convexHull_image_closure` |
| `Papers/arxiv-2306.10604/ToroidalPointSpectrum.lean` | Lemma 2.2 | `toroidalDist`, `toroidalTestFun`, `toroidalH01`, `diagCoeff_mem_spectrum_of_continuousAt` |
| `Papers/arxiv-2306.10604/BoxWaveBasis.lean` | Lemma 2.3 | `cutIcc`, `boxSin1D`, `dampedSin1D`, `coordEquiv3`, `integral_euclid3_separable` |
| `Papers/arxiv-2306.10604/BoxWaveNorm.lean` | Lemma 2.3 | `coordBox3D`, `boxWave3D`, `boxWaveH01`, `dirichletNorm_boxWaveH01_lower`, `dirichletNorm_boxWaveH01_upper` |
| `Papers/arxiv-2306.10604/BoxGapSpectrum.lean` | Lemmas 2.3–2.4 | `Icc_sup_inf_subset_spectrum_of_constOn`, `Icc_sup_inf_subset_spectrum_of_continuousAt` |
| `Papers/arxiv-2306.10604/MatrixOperatorSetup.lean` | Section 2.1 (Problem (1)) | `IsEssBoundedMatrixCoeff`, `weightedMatrixOp`, `preconditionedMatrixOp`, `preconditionedMatrixOpC`, `orthConjMatrix`, `spectrum_preconditionedMatrixOpC_orthConj` |
| `Papers/arxiv-2306.10604/MatrixEigenvalues.lean` | Section 2.1 (Problem (1)) | `matrixEigenvalue`, `iUnion_matrixEigenvalue_image_eq_spectrum`, `continuousOn_matrixEigenvalue`, `isEssBoundedMatrixCoeff_of_uniformlyEllipticOn`, `uniformlyEllipticOn_closure_of_posDef_continuousOn` |
| `Papers/arxiv-2306.10604/MatrixUpperBound.lean` | Lemma 2.5 | `weightedMatrixOp_self_bounds`, `spectrum_matrix_subset_Icc`, `spectrum_matrix_subset_convexHull_closure` |
| `Papers/arxiv-2306.10604/MatrixLowerBound.lean` | Lemmas 2.2–2.4 | `matrixEigenvalue_mem_spectrum_of_continuousAt`, `mem_spectrum_real_mem_spectrum_preconditionedMatrixOpC_of_continuousAt`, `Icc_sup_inf_matrixEigenvalue_subset_spectrum_of_continuousAt`, `Icc_sup_inf_matrixEigenvalue_subset_spectrum_of_constOn` |
| `Papers/arxiv-2306.10604/MainTheorem.lean` | Theorem 2.1 | `spectrum_preconditionedMatrixOpC_eq_convexHull_image_closure`, `spectrum_preconditionedMatrixOpC_eq_convexHull_spectrum`, `spectrum_preconditionedMatrixOpC_of_continuousOn`, `spectrum_preconditionedMatrixOpC_of_uniformlyEllipticOn`, `spectrum_preconditionedMatrixOpC_subset_Icc_of_uniformlyEllipticOn`, `spectrum_preconditionedMatrixOpC_of_posDef`, `spectrum_preconditionedOpC_eq_convexHull_image_closure`, `unitCubeOpen`, `rotatedSPDMatrix`, `anisotropicLinearCoeff` |
| `Papers/arxiv_2306_10604/` | Root umbrella | Re-exports all modules above |

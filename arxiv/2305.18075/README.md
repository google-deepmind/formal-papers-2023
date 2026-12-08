# Improved Inequalities Between Dirichlet and Neumann Eigenvalues of the Biharmonic Operator (`arxiv-2305.18075`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Vladimir Lotoreichik,
*Improved inequalities between Dirichlet and Neumann eigenvalues of the biharmonic operator*,
`arXiv:2305.18075v1`.

## Source & Attribution

- **Title**: Improved inequalities between Dirichlet and Neumann eigenvalues of the biharmonic operator
- **Author**: Vladimir Lotoreichik
- **Copyright**: Copyright © 2023 Vladimir Lotoreichik (arXiv preprint, 2023; published in *Proceedings of the American Mathematical Society*, 2024; retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2305.18075](https://arxiv.org/abs/2305.18075) (`arXiv:2305.18075v1`, submitted 2023-05-29; published in *Proceedings of the American Mathematical Society*, 2024, DOI [https://doi.org/10.1090/proc/16749](https://doi.org/10.1090/proc/16749))
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided without warranties, as described in Section 5 of `CC BY 4.0` ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This directory (`Papers/arxiv_2305_18075/`, together with [`Papers/arxiv_2305_18075/`](Papers/arxiv_2305_18075/) and `README.md`) is an AI-generated Lean 4 formalization adapted from the source preprint/article. Statements, definitions, and proofs have been translated and formalized in Lean 4; no endorsement by or affiliation with the original author or copyright holder is implied.

## Conventions & Scope

- **Package modules**: [`Papers/arxiv_2305_18075/`](Papers/arxiv_2305_18075/) (`Papers.arxiv_2305_18075`). All paper-local declarations live strictly inside `namespace Papers.arxiv_2305_18075`; shared biharmonic Sobolev carriers and Courant–Fischer variational eigenvalue definitions are imported from `PaperLib.Analysis.PDE.BiharmonicSpectrum` (`TauCeti.PDE.Biharmonic.*`), `PaperLib.Analysis.PDE.Biharmonic` (`PaperLib.Analysis.PDE.*`), and `PaperLib.Analysis.Spectral.DirichletMaxMin.Geometry` (`TauCeti.PDE.coordReflect`).
- **Indexing convention**: Eigenvalues `dirichletBiharmonicEigenvalue Ω k` and `neumannBiharmonicEigenvalue Ω k` are `0`-indexed (`k = 0` corresponds to the paper's `1`-indexed $\lambda_1, \mu_1$, so `neumannBiharmonicEigenvalue Ω (k + d)` corresponds to $\mu_{k+d}$ and `neumannBiharmonicEigenvalue Ω (k + d + 1)` corresponds to $\mu_{k+d+1}$).
- **Real Sobolev carrier**: The Sobolev spaces $H^2(\Omega)$ (`TauCeti.Wkp volume Ω 2 2`) and $H^2_0(\Omega)$ (`TauCeti.wkp0Submodule volume Ω 2 2`) are formalized over real scalars $\mathbb{R}$, which yield the exact same variational eigenvalues and orthonormal eigenbases as the complexified Hilbert space for the real symmetric quadratic form $\sum_{i,j} \|\partial_{ij} u\|_{L^2(\Omega)}^2$.
- **Remark 2.1 (Equations (2.1)–(2.2))**: We formalize the weak-to-distributional equivalence for Dirichlet eigenfunctions (Equation (2.1)) and the interior strong PDE $\Delta^2 f = \mu f$ for $C^4$ Dirichlet and Neumann eigenfunctions. The $C^\infty$-boundary surface-divergence expression for Neumann boundary conditions (Equation (2.2)) is expository background cited from Chasman (2011) and is not used in the proofs.
- **Theorem 1.2**: Formalized directly for domains symmetric across the coordinate hyperplanes `{x_l = 0}` (`l ∈ {2, ..., d}`) as stated in Theorem 1.2, and verified on centered balls and asymmetric-in-$x_0$ rectangular boxes.

## Module Overview

| File | Mathematical Scope |
| :--- | :--- |
| [`H2Space.lean`](Papers/arxiv_2305_18075/H2Space.lean) | Re-exports weak second partial derivatives `partialDeriv2`, biharmonic forms `biharmonicBilin` / `biharmonicForm` / `biharmonicL2Bilin` (Equation (1.1)), global `C²` embedding `ofContDiff`, and Hilbert wrappers `H2Hilbert` / `H20Hilbert` from `PaperLib.Analysis.PDE.BiharmonicSpectrum`; proves twice-iterated integration by parts (Equations (3.5), (4.8)), $H^2_0$ gradient interpolation, and `euclideanSplitEquiv` |
| [`UniqueContinuation.lean`](Papers/arxiv_2305_18075/UniqueContinuation.lean) | Unique continuation for `H²₀(Ω)` Laplacian eigenfunctions (Lemma 2.3, citing Behrndt–Rohleder) via zero extension and $L^1$ Fourier uniqueness |
| [`BorsukUlamOrtho.lean`](Papers/arxiv_2305_18075/BorsukUlamOrtho.lean) | Odd sphere maps `IsOddSphereMap` (Definition 2.4), Borsuk–Ulam zero theorem (Proposition 2.5), inductive construction of $d$ orthogonal sine modes (Lemma 2.6, Equation (2.6)), and $L^2(\Omega)$ linear independence |
| [`BiharmonicSpectrum.lean`](Papers/arxiv_2305_18075/BiharmonicSpectrum.lean) | Re-exports Courant–Fischer eigenvalues `dirichletBiharmonicEigenvalue` (Equation (2.3)) / `neumannBiharmonicEigenvalue` (Equation (2.4)) and `ProvenzanoBiharmonicConjecture` (Equation (1.3)) from `PaperLib.Analysis.PDE.BiharmonicSpectrum`; proves Rellich–Kondrachov compactness, Ehrling coercivity, discrete orthonormal eigenbases, attaining subspaces (Equation (2.5)), and Neumann affine kernel characterization (Remark 2.2) |
| [`TrialModes.lean`](Papers/arxiv_2305_18075/TrialModes.lean) | Section 3 general sine/cosine trial-subspace construction (Equations (3.2)–(3.6)) |
| [`SymmetricTrialModes.lean`](Papers/arxiv_2305_18075/SymmetricTrialModes.lean) | Section 4 reflection-symmetric trial-subspace construction (Equations (1.4), (4.2)–(4.9)) |
| [`EigenvalueInequalities.lean`](Papers/arxiv_2305_18075/EigenvalueInequalities.lean) | Strong/distributional eigenpair formulations (Remark 2.1), Remark 2.2 strict inequality, **Theorem 1.1**, **Theorem 1.2**, discrete eigenbasis versions, and concrete Lipschitz symmetric domain witnesses (`Metric.ball 0 r` and `symmetricOpenBox`) |
| [`Papers/arxiv_2305_18075/`](Papers/arxiv_2305_18075/) | Root umbrella re-exporting all seven modules |

## Source Correspondence

| Source Item | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Quadratic forms (Equation (1.1)) | `TauCeti.PDE.Biharmonic.{biharmonicBilin, biharmonicForm, biharmonicL2Bilin, H2Hilbert, H20Hilbert}` | `PaperLib.Analysis.PDE.BiharmonicSpectrum`, `H2Space` |
| Provenzano's conjecture (Equation (1.3)) | `TauCeti.PDE.Biharmonic.{ProvenzanoBiharmonicConjecture, provenzanoBiharmonicConjecture_def, provenzanoBiharmonicConjecture_iff, neumannBiharmonicEigenvalue_add_dim_succ_le_of_provenzano}` | `PaperLib.Analysis.PDE.BiharmonicSpectrum`, `BiharmonicSpectrum` |
| **Theorem 1.1** | `Papers.arxiv_2305_18075.{neumannBiharmonic_add_dim_le_dirichlet, exists_biharmonic_eigenbases_add_dim_le}` | `EigenvalueInequalities` |
| Hyperplane symmetries (Equation (1.4)) | `TauCeti.PDE.coordReflect`, `Papers.arxiv_2305_18075.{IsReflectionSymmetric, isReflectionSymmetric_def, isReflectionSymmetric_iff}` | `PaperLib.Analysis.Spectral.DirichletMaxMin.Geometry`, `SymmetricTrialModes` |
| **Theorem 1.2** | `Papers.arxiv_2305_18075.{neumannBiharmonic_add_dim_succ_le_of_symmetric, exists_eigenbases_add_dim_succ_le_of_symmetric}` | `EigenvalueInequalities` |
| Remark 2.1 (Equations (2.1)–(2.2)) | `Papers.arxiv_2305_18075.{IsDirichletBiharmonicEigenpair, IsNeumannBiharmonicEigenpair, isDirichletBiharmonicEigenpair_iff_distributional, biharmonic_eq_mul_on_of_contDiff_eigenpair}` | `EigenvalueInequalities` |
| Min-max principle (Equations (2.3)–(2.5)) | `TauCeti.PDE.Biharmonic.{dirichletBiharmonicEigenvalue, neumannBiharmonicEigenvalue}`, `Papers.arxiv_2305_18075.{exists_dirichletBiharmonic_hilbertBasis, exists_neumannBiharmonic_hilbertBasis, exists_dirichletBiharmonic_subspace_le}` | `PaperLib.Analysis.PDE.BiharmonicSpectrum`, `BiharmonicSpectrum` |
| Remark 2.2 (Neumann kernel & $k=1$) | `Papers.arxiv_2305_18075.{biharmonicForm_eq_zero_iff_mem_affineSubspace, forall_biharmonicBilin_eq_zero_iff_mem_affineSubspace, neumannBiharmonicEigenvalue_eq_zero_of_le, neumannBiharmonicEigenvalue_succ_pos, dirichletBiharmonicEigenvalue_pos, neumannBiharmonic_dim_lt_dirichlet_zero}` | `BiharmonicSpectrum`, `EigenvalueInequalities` |
| **Lemma 2.3** | `Papers.arxiv_2305_18075.{eq_zero_of_neg_trace_iteratedGradient_ae_eq_smul, eq_zero_of_mem_wkp0Submodule_neg_trace_eq, eq_zero_of_mem_wkp0Submodule_neg_laplacian_eq_euclidean, eq_zero_of_mem_wkp0Submodule_neg_laplacian_eq_euclidean_two_le}` | `UniqueContinuation` |
| **Definition 2.4** | `Papers.arxiv_2305_18075.{IsOddSphereMap, isOddSphereMap_def, isOddSphereMap_iff, IsOddSphereMap.map_neg}` | `BorsukUlamOrtho` |
| **Proposition 2.5** | `Papers.arxiv_2305_18075.exists_zero_of_isOddSphereMap` | `BorsukUlamOrtho` |
| **Lemma 2.6** (Equation (2.6)) | `Papers.arxiv_2305_18075.{exists_unit_orthogonal_sin_step, exists_orthogonal_sin_vectors}` | `BorsukUlamOrtho` |
| Section 3 trial subspace (Equations (3.2)–(3.6)) | `Papers.arxiv_2305_18075.{biharmonicBilin_sinMode_sum, biharmonicForm_sinMode_sum, linearIndependent_sinMode, disjoint_wkp0Submodule_span_sinMode, exists_trialSubspace_add_dim}` | `TrialModes` |
| Section 4 trial subspace (Equations (4.2)–(4.9)) | `Papers.arxiv_2305_18075.{symmMode, linearIndependent_symmMode, inner_symmMode_zero_of_two_le, inner_symmMode_one_of_two_le, inner_symmMode_of_two_le_ne, biharmonicBilin_symmMode_sum, biharmonicForm_symmMode_sum, exists_trialSubspace_add_dim_succ_of_isReflectionSymmetric}` | `SymmetricTrialModes` |

## Formalization Notes

None.

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2305_18075'
```

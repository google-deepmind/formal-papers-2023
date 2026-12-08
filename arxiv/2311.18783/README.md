# Formalization of `arXiv:2311.18783v3`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source inspected: `paper_rerevised_arxiv.tex` (`arXiv:2311.18783v3`, DOI `10.1007/s10915-025-03061-2`).

### 1. Transposed Interaction Filter in Lemma 2.1

- **Source location**: `paper_rerevised_arxiv.tex`, Section 2, Lemma 2.1:
  $$k_0 \vcentcolon= \max_{1 \le i \le N} \#\{1 \le j \le N \mid Q_j A Q_i^T \ne 0\}.$$
- **Mathematical issue**: Under the paper's standing assumptions ($A \in \mathbb{R}^{n \times n}$ symmetric positive definite and rectangular prolongation operators $Q_i : \mathbb{R}^{n_i} \to \mathbb{R}^n$ for $1 \le i \le N$), the product $Q_j A Q_i^T$ is only defined when $n_i = n_j = n$ (since $Q_j \in \mathbb{R}^{n \times n_j}$ and $A \in \mathbb{R}^{n \times n}$). Moreover, even when $n_i = n_j = n$, the printed condition $Q_j A Q_i^T \ne 0$ fails to control the $A$-inner products $(Q_j U_j, Q_i U_i)_A = U_j^T (Q_j^T A Q_i) U_i$ needed in the Cauchy–Schwarz proof of
  $$\left(\sum_{i=1}^N Q_i U_i,\, \sum_{j=1}^N Q_j U_j\right)_A \le k_0 \sum_{i=1}^N (Q_i U_i, Q_i U_i)_A.$$
- **Formalized counterexample**: `Papers.arxiv_2311_18783.exists_not_lemma_k0_with_transposed_filter` in [`Papers/arxiv_2311_18783/SplitNearKernelAS.lean`](Papers/arxiv_2311_18783/SplitNearKernelAS.lean). Taking $N = 2$, $n = n_0 = n_1 = 2$, $A = I_2$,
  $$Q_0 = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}, \quad Q_1 = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}, \quad U_0 = \begin{pmatrix} 1 \\ 0 \end{pmatrix}, \quad U_1 = \begin{pmatrix} 0 \\ 1 \end{pmatrix},$$
  we have $Q_j A Q_i^T = 0$ for all $i \ne j$ (so $\max_i \#\{j \mid Q_j A Q_i^T \ne 0\} = 1$), whereas $Q_0 U_0 + Q_1 U_1 = \begin{pmatrix} 2 \\ 0 \end{pmatrix}$ yields
  $$(Q_0 U_0 + Q_1 U_1)^T A (Q_0 U_0 + Q_1 U_1) = 4 > 1 \cdot \sum_{i=0}^1 U_i^T (Q_i^T A Q_i) U_i = 1 \cdot (1 + 1) = 2.$$
- **Formalization**: `Papers.arxiv_2311_18783.lemma_k0_quadratic_bound` in [`Papers/arxiv_2311_18783/Setup.lean`](Papers/arxiv_2311_18783/Setup.lean) (proved via `Matrix.PosDef.dotProduct_sum_mulVec_le_interactionMultiplicity` in [`PaperLib/NumericalAnalysis/LinearAlgebra/FictitiousSpace.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/LinearAlgebra/FictitiousSpace.lean)), using the symmetric interaction multiplicity
  $$k_0 = \max_{1 \le i \le N} \#\{1 \le j \le N \mid Q_j^T A Q_i \ne 0\}$$
  (for restriction operators $R_i = Q_i^T$, $R_j A R_i^T \ne 0$, matching Eq. (2.3) of `paper_rerevised_arxiv.tex`).

## Source & Attribution

- **Title**: *A Robust and Adaptive GenEO-Type Domain Decomposition Preconditioner for $$\textbf{H}(\textbf{curl})$$ Problems in Three-Dimensional General Topologies*
- **Author(s)**: Niall Bootland, Victorita Dolean, Frédéric Nataf, Pierre-Henri Tournier
- **Copyright**: Copyright © 2023 Niall Bootland, Victorita Dolean, Frédéric Nataf, Pierre-Henri Tournier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18783 (`arXiv:2311.18783v3`); DOI: https://doi.org/10.1007/s10915-025-03061-2; *Journal of Scientific Computing* 105, 67 (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical framework, definitions, lemmas, and convergence theorems of Bootland, Dolean, Nataf, and Tournier (`arXiv:2311.18783v3`, compiled source `paper_rerevised_arxiv.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All declarations live inside `namespace Papers.arxiv_2311_18783` and are built on reusable, universe-polymorphic linear-algebra foundations in `PaperLib.NumericalAnalysis.LinearAlgebra.FictitiousSpace` and `PaperLib.NumericalAnalysis.LinearAlgebra.PencilThreshold`.

## Module Map

- [`Papers/arxiv_2311_18783/`](Papers/arxiv_2311_18783/) — Root re-export module.
- [`Papers/arxiv_2311_18783/Setup.lean`](Papers/arxiv_2311_18783/Setup.lean) — Section 1 & Section 2 algebraic setup:
  - Discrete positive Maxwell operator $A = K + \gamma M$ (Eq. (1.5)), saddle-point system $\mathcal{K}$ (Eq. (1.3)), and block preconditioner $\mathcal{P}_{M,L}$ (Eq. (1.4)).
  - Subdomain restriction matrices $R_i$, local Dirichlet solvers $A_i = R_i A R_i^T$, and algebraic partition of unity $\sum_i R_i^T D_i R_i = I$ (Eq. (2.2)).
  - Interaction multiplicity $k_0 = \max_i \#\{j \mid R_j A R_i^T \ne 0\}$ (Eq. (2.3)) and quadratic interaction bound (Lemma 2.1, `lemma_k0_quadratic_bound`).
  - Subdomain element intersection multiplicity $k_1 = \max_K \#\{i \mid K \subset \Omega_i\}$ and Neumann sum bound (Lemma 2.2, `lemma_k1_neumann_sum_bound`).
  - One-level and two-level additive Schwarz preconditioner inverses $M_{\mathrm{AS}}^{-1}$ (Eq. (2.4)) and $M_{\mathrm{AS},2}^{-1}$ (Eq. (2.5)), coarse Galerkin matrix $E = Z^T A Z$, and $A$-orthogonal coarse projector $P_0 = Z E^{-1} Z^T A$.
  - Split near-kernel coarse space $V_G = \sum_i R_i^T D_i R_i G$ (Definition 2.4) and local $B_i$-orthogonal projections $\xi_{0i}$ (Definition 2.5, Lemma 2.6, Eqs. (2.9)–(2.11)).
- [`Papers/arxiv_2311_18783/SplitNearKernelAS.lean`](Papers/arxiv_2311_18783/SplitNearKernelAS.lean) — Fictitious Space Lemma and Section 3.1 AS-SNK convergence:
  - Griebel–Oswald Fictitious Space Lemma (Lemma 2.3) in both Hilbert-space (`fsl_hilbert_spectral_sandwich`, `fsl_hilbert_eigenvalue_mem_Icc`) and SPD matrix (`fsl_matrix_quadratic_sandwich`, `fsl_matrix_eigenvalue_mem_Icc`, `fsl_matrix_spectralCond_le`) forms.
  - Concrete $2 \times 2$ counterexample `exists_not_lemma_k0_with_transposed_filter` to the transposed filter condition printed in Lemma 2.1 of `paper_rerevised_arxiv.tex`.
  - Fictitious product space $H_D = \mathbb{R}^{n_0} \times \prod_i \mathbb{R}^{n_i}$ (Eq. (2.6)), block operator $B_D$ (Eq. (2.7)), transfer operator $\mathcal{R}_{\mathrm{AS}}$ (Eq. (2.8)), and exact algebraic identity $\mathcal{R}_{\mathrm{AS}} B_D^{-1} \mathcal{R}_{\mathrm{AS}}^T = M_{\mathrm{AS},2}^{-1}$ (`asPrecondInv_eq_twoLevelASInv`).
  - Surjectivity and continuity of $\mathcal{R}_{\mathrm{AS}}$ with constant $c_R = k_0$ (Lemma 3.1, `surjective_asTransfer`, `asTransfer_continuity_bound`).
  - Local SNK Rayleigh numerator matrix `snkLocalOp`, threshold parameter $\tau_0$ (Eq. (3.3), `snkTau0`), stable decomposition with $c_T = (1 + k_1 \tau_0)^{-1}$ (Lemma 3.2, Eq. (3.1), `asSNK_stable_decomposition`), and Theorem 3.3 spectral condition number estimate $\kappa(M_{\mathrm{AS},\mathrm{SNK}}^{-1} A) \le (1 + k_1 \tau_0) k_0$ (`asSNK_eigenvalue_mem_Icc`, `asSNK_condition_number_bound`).
- [`Papers/arxiv_2311_18783/GenEOCoarseSpace.lean`](Papers/arxiv_2311_18783/GenEOCoarseSpace.lean) — Section 3.2 GenEO enrichment and main theorem:
  - Local generalised eigenvalue problem (Eq. (3.4), `IsLocalGenEOEigenpair`) and GenEO coarse space $V_{\mathrm{GenEO}}^\tau = \sum_j V_{j,\mathrm{GenEO}}^\tau$ (`localGenEOCoarseSubspace`, `genEOCoarseSpace`).
  - Spectral threshold projection $\pi_j$ (Section 3.2, `localGenEOProj`) and local GEVP bound (Lemma 3.5, Eq. (3.6), `localGenEO_gevp_bound`).
  - Combined coarse space $V_0 = V_G + V_{\mathrm{GenEO}}^\tau$ (Eq. (3.7), `snkGenEOCoarseSpace`), stable decomposition with $c_T = (1 + k_1 \tau)^{-1}$ (Lemma 3.6, Eq. (3.8), `asSNKGenEO_stable_decomposition`), and Theorem 3.7 spectral condition number estimate $\kappa(M_{\mathrm{AS},2}^{-1} A) \le (1 + k_1 \tau) k_0$ (`asSNKGenEO_eigenvalue_mem_Icc`, `asSNKGenEO_condition_number_bound`).
  - Non-degenerate overlapping two-subdomain joint-satisfiability witness `exists_asSNKGenEO_joint_witness`.

## Scope Notes

- All mathematical definitions, lemmas, and theorems in Sections 1–3 of `paper_rerevised_arxiv.tex` are formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Section 4 of `paper_rerevised_arxiv.tex` consists solely of numerical GMRES iteration-count tables and 3D mesh renders (`holes2.png`, `holes4.png`) rather than mathematical theorems; `exists_asSNKGenEO_joint_witness` provides a concrete verified overlapping domain decomposition instance jointly satisfying all hypotheses of Theorems 3.3 and 3.7.

# Formalization of `arXiv:2308.15145v2`: Limited Memory Gradient Methods for Unconstrained Optimization

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Giulia Ferrandi and Michiel E. Hochstenbach,
*Limited memory gradient methods for unconstrained optimization* (`arXiv:2308.15145v2`,
`2023-08-29`), from `lmsd2.tex`.

## Source & Attribution

- **Title**: *Limited memory gradient methods for unconstrained optimization*
- **Author(s)**: Giulia Ferrandi, Michiel E. Hochstenbach
- **Copyright**: Copyright © 2023 Giulia Ferrandi, Michiel E. Hochstenbach (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.15145 (`arXiv:2308.15145v2`, pinned `arXiv:2308.15145v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms**: Every theorem, proposition, algorithm invariant, convergence result, and
  counterexample in `Papers.arxiv_2308_15145` (as well as the companion `PaperLib` modules)
  is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero
  `sorry`s and zero external axiom pillars.
- **Mathematical scope (Sections 1–4)**: All compiled definitions, constructions, equations,
  propositions (Propositions 1, 2, 3, 5, 6, 7), Theorem 4 (`thm:sch`), Algorithms 1–2
  (`algo:lmsd`, `algo:lmsd-unconstrained`), LMSD variant decompositions (`LMSD-G`, `LMSD-G-QR`,
  `LMSD-G-SVD`, `LMSD-HG`, `LMSD-HG-RQ`, `LMSD-HY`, `LMSD-CHOL`, `LMSD-H-CHOL`, `LMSD-PERT`,
  `LMSD-LYA`, `LMSD-LYA-QR`, `LMSD-LYA-SVD`, `LMSD-H-LYA`), adaptive gradient rules (`ABB_min`,
  `ABB_bon`), sweep ratio bounds, and concrete non-vacuity witnesses are formalized in Lean 4.
- **Case-1 source erratum**: The proof of Proposition 1 displays a sign typo in
  the bottom-right diagonal entry of the transition matrix $\mathbf{M}$ in `\eqref{eq:li}`
  (`lmsd2.tex:300`, `arXiv:2308.15145v2`). Both the `n = 2, m = 2` positive-definite
  counterexample (`eq_li_last_diag_sign_counterexample`) and the sharp corrected diagonal/determinant
  formulas (`krylovTransitionMatrix_diag`, `det_krylovTransitionMatrix`) plus full Proposition 1 are
  proved in `KrylovBasis.lean` and documented in [Formalization Notes](#formalization-notes).
- **Notation clarification**: In Proposition 7 (`lmsd2.tex:678, 690`), the paper writes
  $\lambda_n(\mathbf{B})$ for the largest eigenvalue of the $m \times m$ matrix $\mathbf{B}$
  (while using $n$ for the ambient space dimension of $\mathbf{A}_+$). The formalization preserves
  the exact matrix dimension `Fin m` for $\mathbf{B}_0$ and $\mathbf{H}_0$ in `LyapunovSecant.lean`.
- **Empirical plots and narrative sections**: Performance profiles (`fig:bbcomparison`–`fig:lmsdunc`),
  SuiteSparse/CUTEst runtime benchmarks (`tab:uncpbs`, `tab:lmsd5`), Python code notes (`lmsdpy`),
  and Section 5–6 narrative prose/declarations are experimental/non-theorem material outside formal
  proof scope; the mathematical definitions of `ABB_min`, `ABB_bon`, sweep averages, and a joint
  `n = 3, m = 2` benchmark witness are formalized in `Algorithms.lean`.

## Module Map

### Paper Modules (`namespace Papers.arxiv_2308_15145`)

- [Papers/arxiv_2308_15145/](Papers/arxiv_2308_15145/) — root export umbrella.
- [Defs.lean](Papers/arxiv_2308_15145/Defs.lean) — quadratic objective/gradient (`quadObj`, `quadGrad`, `sdStep`,
  `quadObjEuclidean`), BB1/BB2 stepsizes (`bb1Step`, `bb2Step`, `secantBB1Inv`, `secantBB2Step`),
  and stored matrix relations (`gradMatrix`, `stepMatrix`, `gradDiffMatrix`, `diffMatrixK`,
  `fletcherMatrixJ`, `harmonicMatrixJ`, `IsQuadGradientChain`).
- [KrylovBasis.lean](Papers/arxiv_2308_15145/KrylovBasis.lean) — Courant–Fischer monotonicity, recursive gradient
  transition polynomial, Proposition 1 (`prop_li_linearIndependent_gradients`), Case-1 erratum
  counterexample (`eq_li_last_diag_sign_counterexample`), and Proposition 2 (`prop_bases_stepMatrix`,
  `prop_bases_stepMatrix_and_gradDiffMatrix`).
- [StandardRitz.lean](Papers/arxiv_2308_15145/StandardRitz.lean) — Section 2.1 standard Rayleigh–Ritz (`galerkinCondition_iff_pencil`,
  `ritz_mem_Icc_eigenvaluesInc`, `interlaces_orthonormal_proj`), Fletcher's `T`
  (`fletcherProjectedT_isSymm_posDef_isTridiagonal`), `LMSD-G-QR` (`qrProjectedB`), `LMSD-G-SVD`
  (`svdProjectedB`), non-tridiagonal witness (`truncated_nonKrylov_nonTridiagonal_witness`), and
  Proposition 3(i),(iii) (`prop_ls_standard_unique_min`, `prop_ls_standard_eigen_ritz`).
- [HarmonicRitz.lean](Papers/arxiv_2308_15145/HarmonicRitz.lean) — Section 2.2 harmonic Rayleigh–Ritz
  (`harmGalerkin_inv_iff_pencil`, `harmRitz_mem_Icc_eigenvaluesInc`), `LMSD-HG` pentadiagonal `P`
  (`fletcherHarmonicP`, `isBanded_two_fletcherHarmonicP`), `LMSD-HY` (`harmQRProjectedH`,
  `harmCholProjectedH`, `harmSVDProjectedH`), Morgan refined RQ (`harmRitz_rayleighQuotient_eq_T`),
  and Proposition 3(ii),(iii) (`prop_ls_harmonic_unique_min`, `prop_ls_harmonic_eigen`).
- [SecantPerturbation.lean](Papers/arxiv_2308_15145/SecantPerturbation.lean) — Section 3 Theorem 4 (`thm_sch_symm`,
  `thm_sch_posDef`, `thm_sch_non_symm_counterexample`), Schnabel perturbation `LMSD-PERT`
  (`schnabelDeltaY`, `eq_lmsd_pert0`, `eq_lmsd_pert`), Proposition 5 `LMSD-CHOL`
  (`prop_fletcher`, `isTridiagonal_symmetrized_fletcher`, `fletcherDeltaY_l2_opNorm_le`), and
  Curtis–Guo `LMSD-H-CHOL` (`curtisGuoPTilde`, `posDef_curtisGuoPTilde`,
  `curtisGuoPTilde_real_spectrum`).
- [LyapunovSecant.lean](Papers/arxiv_2308_15145/LyapunovSecant.lean) — Section 3.2 Proposition 6 (`prop_ls_sym_B`,
  `prop_ls_sym_H`, `m = 1` BB1/BB2 reductions, residual comparisons) and Proposition 7
  (`prop_lyapunov_yasuda_hirai`, `prop_lyapunov_eigenvalues_subset_hessian`); Section 3.3
  rank-deficient Cholesky/pivoted-QR/SVD Lyapunov solvers (`lmsd_lya_cholesky_gramians`,
  `lmsd_lya_pivoted_qr_gramians`, `lmsd_lya_svd_projected`, `l2CondNumber_transpose_mul_self`,
  `lmsd_h_lya_gramian`, `svd_lyapunov_diag_solve`).
- [Algorithms.lean](Papers/arxiv_2308_15145/Algorithms.lean) — Section 2.3 (`cauchyStep_exact_line_search`,
  `quad_sweep_stepsize_perm_invariant`, `symmPart_nearest_symmetric`,
  `orderedThinSVD_transpose_mul_self_eigenvaluesInc`, `submatrix_gramian_cond_le`, Algorithm 1
  `quadLmsdNextIter`, `quadLmsd_fRef_invariant`, `algo_lmsd_nonvacuity_witness`), Section 3.4
  (`raydanFallbackStep`, `safeguardStep`, Algorithm 2 `Algo2Trajectory`, `algo2_global_convergence`,
  `algo2_finite_termination`, `algo2_nonvacuity_witness`), and Section 4 (`abbMinStep`,
  `abbBonEta`, `abbBonStep`, `sweep_avg_ratio_mem_Icc`, `algo_lmsd_fin_three_benchmark`).

### Reusable `PaperLib` Modules Added

- `PaperLib/NumericalAnalysis/LinearAlgebra/SymmetricLeastSquares.lean` — diagonal Lyapunov
  Hadamard formula, symmetric-constrained Frobenius matrix least squares, Yasuda–Hirai spectral
  enclosure, Schnabel multi-secant characterizations, and $2 \times 2$ separation witnesses.
- `PaperLib/Optimization/NonmonotoneLineSearch/GlobalConvergence.lean` — window-envelope
  interval representation and monotonicity, Grippo–Lampariello–Lucidi / Raydan $C^1$ global
  convergence, finite termination, and non-vacuity/sharpness witnesses.

## Paper-to-Lean Correspondence

| Paper Reference (`lmsd2.tex`) | Lean 4 Declarations (`Papers.arxiv_2308_15145`) |
| --- | --- |
| Quadratic problem `\eqref{quad}`, BB1/BB2 `\eqref{eq:bbsteps}` | `quadObj`, `quadGrad`, `sdStep`, `bb1Step`, `bb2Step`, `bb1InvStep`, `bb2InvStep` (`Defs.lean`) |
| Proposition 1, `\eqref{eq:li}` (with sign repair) | `prop_li_linearIndependent_gradients`, `krylovTransitionMatrix_diag`, `eq_li_last_diag_sign_counterexample` (`KrylovBasis.lean`) |
| Proposition 2, `\eqref{eq:sy-and-g}` | `prop_bases_stepMatrix`, `prop_bases_stepMatrix_and_gradDiffMatrix` (`KrylovBasis.lean`) |
| Sec 2.1 Standard Ritz (`\eqref{eq:ritz}`), `LMSD-G`, `LMSD-G-QR`, `LMSD-G-SVD` | `galerkinCondition_iff_pencil`, `fletcherProjectedT_isSymm_posDef_isTridiagonal`, `qrProjectedB_posDef_and_eigenvalues`, `svdProjectedB_posDef_and_eigenvalues` (`StandardRitz.lean`) |
| Sec 2.2 Harmonic Ritz (`\eqref{eq:harmritz}`), `LMSD-HG`, `LMSD-HG-RQ`, `LMSD-HY` | `harmGalerkin_inv_iff_pencil`, `fletcherHarmonicP_posDef_and_pencil`, `isBanded_two_fletcherHarmonicP`, `harmQRProjectedH_spec`, `harmCholProjectedH_spec`, `harmSVDProjectedH_spec`, `harmRitz_rayleighQuotient_eq_T` (`HarmonicRitz.lean`) |
| Sec 2.3 Cauchy step, permutation invariance, `symmPart`, `κ`, Algorithm 1 | `cauchyStep_exact_line_search`, `quad_sweep_stepsize_perm_invariant`, `symmPart_nearest_symmetric`, `submatrix_gramian_cond_le`, `quadLmsdNextIter`, `quadLmsd_fRef_invariant` (`Algorithms.lean`) |
| Proposition 3 | `prop_ls_standard_unique_min`, `prop_ls_standard_eigen_ritz` (`StandardRitz.lean`); `prop_ls_harmonic_unique_min`, `prop_ls_harmonic_eigen` (`HarmonicRitz.lean`) |
| Theorem 4 | `thm_sch_symm`, `thm_sch_posDef`, `thm_sch_non_symm_counterexample` (`SecantPerturbation.lean`) |
| Sec 3.1 Schnabel `LMSD-PERT`, Proposition 5 `LMSD-CHOL`, `LMSD-H-CHOL` | `eq_lmsd_pert0`, `eq_lmsd_pert`, `prop_fletcher`, `isTridiagonal_symmetrized_fletcher`, `fletcherDeltaY_l2_opNorm_le`, `curtisGuoPTilde`, `posDef_curtisGuoPTilde` (`SecantPerturbation.lean`) |
| Proposition 6, Proposition 7 (Yasuda–Hirai) | `prop_ls_sym_B`, `prop_ls_sym_H`, `prop_lyapunov_yasuda_hirai`, `prop_lyapunov_eigenvalues_subset_hessian` (`LyapunovSecant.lean`) |
| Sec 3.3 Rank-deficient Lyapunov (`LMSD-LYA*`, `LMSD-H-LYA`, `\eqref{eq:lya-svd}`) | `lmsd_lya_cholesky_gramians`, `lmsd_lya_pivoted_qr_gramians`, `lmsd_lya_svd_projected`, `lmsd_h_lya_gramian`, `svd_lyapunov_diag_solve` (`LyapunovSecant.lean`) |
| Sec 3.4 Raydan safeguard, Algorithm 2, convergence | `raydanFallbackStep`, `safeguardStep`, `Algo2Trajectory`, `algo2_ref_le_windowMax`, `algo2_global_convergence`, `algo2_finite_termination` (`Algorithms.lean`) |
| Sec 4 `ABB_min`, `ABB_bon`, sweep average ratio, `n = 3, m = 2` witness | `abbMinStep`, `abbBonEta`, `abbBonStep`, `sweep_avg_ratio_mem_Icc`, `algo_lmsd_fin_three_benchmark` (`Algorithms.lean`) |

## Formalization Notes

This file records verified mathematical discrepancies found during the formalization of
*Limited memory gradient methods for unconstrained optimization* by Giulia Ferrandi and
Michiel E. Hochstenbach (`arXiv:2308.15145v2`, `lmsd2.tex`).

### 1. Bottom-Right Diagonal Sign in Transition Matrix $M$ (`lmsd2.tex:300`, `arXiv:2308.15145v2`)

- **Classification**: Case 1 (minor repairable sign typo in proof display; Proposition 1 itself holds).
- **Source location**: `lmsd2.tex:300`, inside the proof of
  Proposition 1, equation `\label{eq:li}`.
- **Published statement**: In the upper-triangular transition matrix $\mathbf{M}$ satisfying
  $\mathbf{G} = [\mathbf{g}_1 \ \mathbf{A}\mathbf{g}_1 \ \dots \ \mathbf{A}^{m-1}\mathbf{g}_1]\mathbf{M}$,
  the $(m,m)$ bottom-right entry is printed as $(-1)^m \prod_{i=1}^{m-1} \beta_i$, whereas the
  preceding $(1,1)$, $(2,2)$, and $(3,3)$ diagonal entries are displayed as $1$, $-\beta_1$, and
  $\beta_1 \beta_2$.
- **Mathematical discrepancy and sharp repair**: Since the $k$-th gradient satisfies
  $\mathbf{g}_k = \bigl(\prod_{i=1}^{k-1} (\mathbf{I} - \beta_i \mathbf{A})\bigr)\mathbf{g}_1$
  for $1 \le k \le m$, the coefficient of $\mathbf{A}^{k-1}\mathbf{g}_1$ (hence the $(k,k)$ entry
  of $\mathbf{M}$) is $(-1)^{k-1} \prod_{i=1}^{k-1} \beta_i$. For $k = m$ this equals
  $(-1)^{m-1} \prod_{i=1}^{m-1} \beta_i$, which has opposite sign to $(-1)^m \prod_{i=1}^{m-1}\beta_i$
  whenever $\prod_{i=1}^{m-1}\beta_i \neq 0$.
- **Formalized counterexample (standard Lean axioms)**:
  - `Papers.arxiv_2308_15145.eq_li_last_diag_sign_counterexample` (`Papers/arxiv_2308_15145/KrylovBasis.lean`)
    constructs an explicit strictly positive definite $n = 2, m = 2$ quadratic problem
    ($\mathbf{A} = \mathrm{diag}(1,2)$, $\beta_0 = \beta_1 = 1$, $\mathbf{g}_0 = (1,1)^T$) satisfying
    all hypotheses of Proposition 1, proves uniqueness of $\mathbf{M}$, and establishes
    $\mathbf{M}_{1,1} = -1 = (-1)^{2-1}\beta_0 \neq (-1)^2\beta_0 = 1$.
- **Formalized repair and downstream proof**:
  - `Papers.arxiv_2308_15145.krylovTransitionMatrix_diag` proves the exact $(k,k)$ formula
    $(-1)^k \prod_{i < k} \beta_i$ (in 0-based `Fin m` indexing).
  - `Papers.arxiv_2308_15145.det_krylovTransitionMatrix` proves the exact determinant
    $(-1)^{m(m-1)/2} \prod_{i=0}^{m-2} \beta_i^{m-1-i}$.
  - `Papers.arxiv_2308_15145.prop_li_linearIndependent_gradients` proves Proposition 1
    (`linearIndependent` gradients spanning $\mathcal{K}_m(\mathbf{A}, \mathbf{g}_0)$)
    unconditionally under the repaired transition formula and standard Lean axioms.

# Robust and Communication-Efficient Federated Domain Adaptation via Random Features

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Robust and Communication-Efficient Federated Domain Adaptation via Random
Features* by Zhanbo Feng, Yuanjie Wang, Jie Li, Fan Yang, Jiong Lou, Tiebin Mi, Robert. C. Qiu, and
Zhenyu Liao (`arXiv:2311.04686v2`).

Every theorem, lemma, corollary, remark, and supporting concentration result (including the
Golden–Thompson inequality and Matrix Bernstein expectation bound behind Theorem 2) is proved in
full under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero
`sorry`s and zero megatheorem axioms. All declarations live strictly in
`namespace Papers.arxiv_2311_04686` under `Papers/arxiv_2311_04686/`.

Where five literal statements in `arXiv:2311.04686` omit a necessary side condition or conditioning
factor (Lemma 1, Theorem 4, Remark 3, Corollary 1, and Theorem 1), this formalization proves both
explicit compiling counterexamples to the literal statements and repaired theorems restoring all
downstream conclusions; see [`## Formalization Notes`](#formalization-notes) below.

## Source & Attribution

- **Title**: *Robust and Communication-Efficient Federated Domain Adaptation via Random Features*
- **Author(s)**: Zhanbo Feng, Yuanjie Wang, Jie Li, Fan Yang, Jiong Lou, Tiebin Mi, Robert. C. Qiu, Zhenyu Liao
- **Copyright**: Copyright © 2023 Zhanbo Feng, Yuanjie Wang, Jie Li, Fan Yang, Jiong Lou, Tiebin Mi, Robert. C. Qiu, Zhenyu Liao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.04686 (`arXiv:2311.04686v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2311_04686/` — Top-level umbrella module exporting all 13 submodules.
- `Papers/arxiv_2311_04686/Defs.lean` — Centering matrix $\mathbf{H}$, label vector $\boldsymbol{\ell}$, vanilla TCA / R-TCA / RF-TCA losses and feasibility constraints, Schur-complement kernel $f_\gamma(\mathbf{K})$, R-TCA/RF-TCA operators $\mathbf{A}_{\mathrm{R}}, \mathbf{A}_{\mathrm{RF}}$, Gaussian kernel matrix $\mathbf{K}_{\mathrm{Gauss}}$, intrinsic dimension $\dim(\mathbf{K})$, RFF matrix $\boldsymbol{\Sigma}$ and product Gaussian measure `rffMeasure`, and UFDA/FedRF-TCA messaging structures.
- `Papers/arxiv_2311_04686/LinearAlgebra.lean` — Sherman–Morrison (Lemma 3), Weyl's inequalities (Theorem 3), Davis–Kahan (Theorem 4 + counterexample), equivalent vanilla TCA form (Lemma 1 + counterexample), TCA vs. R-TCA loss bracketing (Lemma 2), R-TCA/RF-TCA Sherman–Morrison operator identities, vanilla TCA regularization scaling (Remark 3 + counterexample), and Schur-complement perturbation Lipschitz bound (plus counterexample to the unguarded Corollary 1 proof step).
- `Papers/arxiv_2311_04686/GoldenThompson.lean` — Lie–Trotter product convergence and self-contained proof of the Golden–Thompson inequality $\operatorname{tr}(\exp(\mathbf{A} + \mathbf{B})) \le \operatorname{tr}(\exp(\mathbf{A})\exp(\mathbf{B}))$ for real Hermitian matrices.
- `Papers/arxiv_2311_04686/MatrixBernstein.lean` — Matrix Bernstein expectation bound for i.i.d. bounded real symmetric matrices, sharp RFF spectral approximation bound, Theorem 2 (`theo:RFF_approx_spectral`), and its relative spectral-norm corollary.
- `Papers/arxiv_2311_04686/RtcaOptimality.lean` — Positive semidefiniteness and spectral bounds for $\mathbf{A}_{\mathrm{R}}$, orthonormal-column characterization of TCA/RF-TCA feasibility, and global Rayleigh–Ritz optimality of the canonical R-TCA solution.
- `Papers/arxiv_2311_04686/PerformanceGuarantee.lean` — Repaired Corollary 1 (`coro_rf_tca_concentration_repaired` and its Remark 3 specialization `coro_rf_tca_concentration_of_reg_lower_bound`) and Repaired Theorem 1 in both selection-free top-$m$ subspace $\sin\Theta$ form (`theo_perf_rf_tca_subspace_lintegral_repaired`) and column-sign-aligned Frobenius eigenvector form (`theo_perf_rf_tca_eigenvectors_repaired`).
- `Papers/arxiv_2311_04686/Federated.lean` — Exact equivalence of pairwise FedRF-TCA MMD loss (`eq:def_mmd_loss`) with unregularized RF-TCA loss, Remark 2 privacy non-identifiability results (`rem:feature_protection`), and the concrete joint non-vacuity witness `nonvacuity_witness_rff_tca`.
- `Papers/arxiv_2311_04686/CounterexampleHelpers.lean` — Positive definiteness of Gaussian kernels for distinct points, Thue–Morse sign trigonometric identities, Gaussian tail bounds, Chebyshev concentration under `rffMeasure`, and zero-measure analytic zero sets.
- `Papers/arxiv_2311_04686/CounterexampleCoro1Moments.lean` — Exact moments and bounds for the Thue–Morse trigonometric kernel fluctuations used in the Corollary 1 counterexample.
- `Papers/arxiv_2311_04686/CounterexampleCoro1.lean` — Full probabilistic counterexample `coro_rf_tca_concentration_literal_false` to literal Corollary 1.
- `Papers/arxiv_2311_04686/CounterexampleTheo1Setup.lean` — 4-point symmetric 2D dataset with exact relative eigen-gap $\tilde{\Delta}_\lambda = 1$, $90^\circ$ rotation symmetry of `rffMeasure`, and limiting rank-two operator spectrum for the Theorem 1 counterexample.
- `Papers/arxiv_2311_04686/CounterexampleTheo1Solver.lean` — Almost-everywhere simplicity of the top eigenvalue of $\mathbf{A}_{\mathrm{RF}}$ and existence of an `AEStronglyMeasurable` RF-TCA top-eigenvector solver on the 4-point dataset.
- `Papers/arxiv_2311_04686/CounterexampleTheo1.lean` — Full probabilistic counterexample `theo_perf_rf_tca_literal_false` to literal Theorem 1.

### Upstream Library Dependencies

- **`Mathlib`**: Matrices, spectrum, positive (semi)definite matrices, matrix exponential, Bochner/Lebesgue integration, product Gaussian measures, real analytic functions, and elementary bounds.
- **`TauCeti`**: `TauCeti.Analysis.Matrix.{L2OpNorm,EuclideanLin,Frobenius,Sqrt}`, `TauCeti.Analysis.Matrix.Eigenvalues.{Basic,Interlacing,OperatorNorm}`, `TauCeti.Analysis.Matrix.PosSemidef.Determinant`, `TauCeti.Analysis.Normed.Algebra.{Exponential,MatrixExponential}`, `TauCeti.MeasureTheory.{Constructions.Pi,Integral.Pi}`, and `TauCeti.Probability.Distributions.Gaussian.{Moments,Transforms}`.
- **`PaperLib`**: `PaperLib.LinearAlgebra.Matrix.Woodbury` (Sherman–Morrison–Woodbury formula) and `PaperLib.LinearAlgebra.Matrix.OrderedSVD.DavisKahanWedin` (ordered Hermitian eigenvalues/eigenspans and Davis–Kahan–Wedin $\sin\Theta$ bounds).

## Source-to-Lean Mapping

All source citations refer to `main.tex` (`arXiv:2311.04686v2`). All Lean identifiers live in `namespace Papers.arxiv_2311_04686`.

| Source Item (`main.tex`) | Lean Declaration(s) | Status |
| :--- | :--- | :--- |
| Eq. `(TCA)` (`eq:vanilla_TCA`, L353), `eq:def_ell` (L356) | `centeringMatrix`, `tcaLabelVec`, `vanillaTcaLoss`, `IsTcaFeasible`, `vanillaTcaMatrix` | Faithful |
| Lemma 1 (`lem:equivalent_form`, L414) | `vanilla_tca_inv_iff`, `vanilla_tca_inv_eq`, `vanilla_tca_transformed_eigen`, `lemma1_counterexample_gamma_zero` | Repaired (note 1) |
| Definition 1 (`UFDA`, L444) | `UfdaSystem`, `compressedSourceMessage`, `compressedTargetMessage`, `fedRfTcaMmdLoss`, `fedSourceLoss` | Faithful |
| Definition 2 (`def:RFF`, L465–471) | `gaussianKernelMatrix`, `intrinsicDim`, `rffMatrix`, `rffGramMatrix`, `rffRowMeasure`, `rffMeasure` | Faithful |
| Eq. `(RF-TCA)` (`eq:RF_TCA`, L480), `eq:def_A_RF` (L1681), `eq:RF_TCA_1` (L1685) | `rfTcaLoss`, `IsRfTcaFeasible`, `rfTcaOperator`, `rfTcaOperator_eq_inv_form` | Faithful |
| Theorem 1 (`theo:perf_RF_TCA`, L517–525; Remark 1 `rem:eign-gap`, L527) | `theo_perf_rf_tca_subspace_lintegral_repaired`, `theo_perf_rf_tca_eigenvectors_repaired`, `theo_perf_rf_tca_literal_false` | Repaired (note 5) |
| Eq. `(R-TCA)` (`eq:alternative_TCA`, L540), `eq:TCA_solution_eigen_sym` (L559), `eq:R_TCA_solution_eigen_sym` (L1675) | `regularizedTcaLoss`, `rTcaOperator`, `rTcaOperator_eq_inv_form`, `exists_optimal_rtca_solution` | Faithful |
| Lemma 2 (`lem:TCA-VS-R-TCA`, L545–551) | `tca_vs_rtca_loss_bounds`, `rtca_optimal_loss_bracket` | Faithful |
| Theorem 2 (`theo:RFF_approx_spectral`, L570–577) & relative corollary (L583) | `golden_thompson`, `matrix_bernstein_iid_expectation`, `theo_rff_approx_spectral_sharp`, `theo_rff_approx_spectral`, `rff_approx_relative_spectral` | Faithful |
| Eq. `eq:def_mmd_loss` (L640) & `eq:source_loss` (L676) | `fedRfTcaMmdLoss_eq_rfTcaLoss_zero`, `fedSourceLoss` | Faithful |
| Remark 2 (`rem:feature_protection`, L852–860) | `rem_feature_protection_sample_size`, `rem_feature_protection_periodic_shift`, `rem_feature_protection_exists_distinct_of_isUnit`, `rem_feature_protection_exists_distinct_of_lt`, `rem_feature_protection_unknown_omega_scaling` | Faithful |
| Lemma 3 (`lem:sherman-morrison`, L1470–1475) | `sherman_morrison_isUnit_iff`, `sherman_morrison_inv` | Faithful |
| Theorem 3 (`theo:weyl`, L1478–1488) | `weyl_eigValAsc_add_le`, `weyl_le_eigValAsc_add`, `weyl_abs_eigValAsc_sub_le` | Faithful |
| Theorem 4 (`theo:davis-kahan`, L1491–1501) | `davis_kahan_eigenvector_sinTheta`, `norm_sub_le_sqrt_two_mul_sinThetaVec`, `davis_kahan_norm_sub_counterexample` | Repaired (note 2) |
| Remark 3 (`rem:regu_vanilla_TCA`, L1518–1532) | `rankOne_tca_eigen`, `rem_regu_vanilla_tca_bounds`, `rem_regu_vanilla_tca_only_if_counterexample` | Repaired (note 3) |
| Corollary 1 (`coro:RF_TCA_concentration`, L1695–1701; proof step `eq:part1_norm`, L1722) | `norm_schurTcaKernel_sub_le`, `coro_rf_tca_concentration_repaired`, `coro_rf_tca_concentration_of_reg_lower_bound`, `corollary1_proof_step_counterexample`, `coro_rf_tca_concentration_literal_false` | Repaired (note 4) |
| Joint intended-domain non-vacuity witness | `nonvacuity_witness_rff_tca` | Witness |

## Formalization Notes

During formalization of `arXiv:2311.04686`, five literal statements in the source preprint were found to omit a necessary hypothesis or scaling parameter. In each case, we proved a concrete counterexample to the literal statement under standard Lean axioms together with the sharpened theorem restoring all downstream results:

1. **Lemma 1 (`lem:equivalent_form`, `main.tex:414`)**: The statement writes that $\gamma \mathbf{I}_n + \mathbf{K}\boldsymbol{\ell}\boldsymbol{\ell}^\top\mathbf{K}$ is invertible if and only if $\gamma + \boldsymbol{\ell}^\top\mathbf{K}^2\boldsymbol{\ell} \neq 0$, without explicitly stating $\gamma \neq 0$. At $\gamma = 0$ with $n \ge 2$, the matrix $\mathbf{K}\boldsymbol{\ell}\boldsymbol{\ell}^\top\mathbf{K}$ has rank at most $1$ and is singular even when $\boldsymbol{\ell}^\top\mathbf{K}^2\boldsymbol{\ell} > 0$.
   - Counterexample: `Papers.arxiv_2311_04686.lemma1_counterexample_gamma_zero` ($2 \times 2$ identity $\mathbf{K}$, $\gamma = 0$, $\boldsymbol{\ell} = (1, -1)$).
   - Repaired statements (adding $\gamma \neq 0$): `Papers.arxiv_2311_04686.vanilla_tca_inv_iff`, `Papers.arxiv_2311_04686.vanilla_tca_inv_eq`, and `Papers.arxiv_2311_04686.vanilla_tca_transformed_eigen`.

2. **Theorem 4 (`theo:davis-kahan`, `main.tex:1491`, used at L1755)**: The Euclidean inequality $\|\mathbf{u}_1 - \mathbf{u}_2\|_2 \le \sqrt{2}\sin\Theta(\mathbf{u}_1, \mathbf{u}_2)$ with $\Theta(\mathbf{u}_1, \mathbf{u}_2) = \arccos(\mathbf{u}_1^\top \mathbf{u}_2 / (\|\mathbf{u}_1\|_2 \|\mathbf{u}_2\|_2))$ requires unit vectors with nonnegative inner product $\mathbf{u}_1^\top \mathbf{u}_2 \ge 0$ (sign alignment). For opposite unit eigenvectors $\mathbf{u}_2 = -\mathbf{u}_1$, $\sin\Theta(\mathbf{u}_1, -\mathbf{u}_1) = 0$ while $\|\mathbf{u}_1 - (-\mathbf{u}_1)\|_2 = 2$.
   - Counterexample: `Papers.arxiv_2311_04686.davis_kahan_norm_sub_counterexample`.
   - Repaired statements: `Papers.arxiv_2311_04686.davis_kahan_eigenvector_sinTheta` (full sign-invariant $\sin\Theta$ bound) and `Papers.arxiv_2311_04686.norm_sub_le_sqrt_two_mul_sinThetaVec` (with $\|\mathbf{u}_1\|_2 = \|\mathbf{u}_2\|_2 = 1$ and $\langle \mathbf{u}_1, \mathbf{u}_2 \rangle \ge 0$).

3. **Remark 3 (`rem:regu_vanilla_TCA`, `main.tex:1518`)**: While the exact rank-one eigenvalue formula and inequality `eq:regu_vanilla_TCA` (L1522) hold verbatim (`Papers.arxiv_2311_04686.rankOne_tca_eigen`, `Papers.arxiv_2311_04686.rem_regu_vanilla_tca_bounds`), the concluding equivalence in item 1 stating that the rank-one matrix has spectral norm $\Theta(1)$ *if and only if* $\gamma = \Theta(n^{-1})$ is stronger than what the inequality implies: any smaller regularization $0 \le \gamma = O(n^{-1})$ (in particular $\gamma = n^{-2} = o(n^{-1})$) already keeps the non-zero eigenvalue bounded both above and below by positive constants independent of $n$.
   - Counterexample: `Papers.arxiv_2311_04686.rem_regu_vanilla_tca_only_if_counterexample`.

4. **Corollary 1 (`coro:RF_TCA_concentration`, `main.tex:1695`, proof step `eq:part1_norm` at L1722)**: In the proof of Corollary 1, the step at L1721–1722 replaces $\|(\hat{\mathbf{K}} - \mathbf{K})\boldsymbol{\ell}\boldsymbol{\ell}^\top\hat{\mathbf{K}}\|_2$ by $\|\hat{\mathbf{K}} - \mathbf{K}\|_2 \cdot (\boldsymbol{\ell}^\top \hat{\mathbf{K}} \boldsymbol{\ell})$, whereas the exact spectral norm of a rank-one product $(\hat{\mathbf{K}} - \mathbf{K})\boldsymbol{\ell}\boldsymbol{\ell}^\top\hat{\mathbf{K}}$ is $\|(\hat{\mathbf{K}} - \mathbf{K})\boldsymbol{\ell}\|_2 \|\hat{\mathbf{K}}\boldsymbol{\ell}\|_2$ and can be much larger when $\boldsymbol{\ell}^\top \hat{\mathbf{K}} \boldsymbol{\ell} \ll \|\boldsymbol{\ell}\|_2^2 \|\hat{\mathbf{K}}\|_2$. Consequently, no universal constant $C > 0$ independent of $\kappa = \|\boldsymbol{\ell}\|_2^2 \|\mathbf{K}\|_2 / \gamma$ satisfies the literal relative error bound as $\gamma \to 0^+$.
   - Proof-step counterexample: `Papers.arxiv_2311_04686.corollary1_proof_step_counterexample` ($2 \times 2$ PSD matrices).
   - Full probabilistic counterexample to literal Corollary 1: `Papers.arxiv_2311_04686.coro_rf_tca_concentration_literal_false` (using a pairwise-distinct 2D Thue–Morse dataset with balanced split $n_S = n_T$, strictly positive definite Gaussian kernel $\mathbf{K}$, and small $\gamma > 0$).
   - Repaired statements: `Papers.arxiv_2311_04686.norm_schurTcaKernel_sub_le` (exact pointwise Lipschitz constant $2 + \kappa$), `Papers.arxiv_2311_04686.coro_rf_tca_concentration_repaired` ($N \ge C (2 + \kappa)^2 \dim(\mathbf{K})\log n / \varepsilon^2$), and `Papers.arxiv_2311_04686.coro_rf_tca_concentration_of_reg_lower_bound` (recovering the paper's $N = O(\dim(\mathbf{K})\log n / \varepsilon^2)$ scaling whenever $\gamma \ge c_0 \|\boldsymbol{\ell}\|_2^2 \|\mathbf{K}\|_2$, matching Remark 3).

5. **Theorem 1 (`theo:perf_RF_TCA`, `main.tex:517`, proof at L1755–1767)**: Three details affect the literal sample-complexity statement:
   - At L1763, the prefactor $\gamma^{-1}$ in $\mathbf{A}_{\mathrm{R}} = \gamma^{-1} \mathbf{H} f_\gamma(\mathbf{K}) \mathbf{H}$ and $\mathbf{A}_{\mathrm{RF}} = \gamma^{-1} \mathbf{H} f_\gamma(\hat{\mathbf{K}}) \mathbf{H}$ is omitted when passing from Corollary 1 to $\|\mathbf{A}_{\mathrm{RF}} - \mathbf{A}_{\mathrm{R}}\|_2$, so the natural scale-invariant relative eigen-gap is $\Delta_{\mathrm{rel}} = \gamma \Delta_\lambda / \|\mathbf{K}\|_2$ rather than $\tilde{\Delta}_\lambda = \Delta_\lambda / \|\mathbf{K}\|_2$.
   - The conditioning factor $(2 + \kappa)$ from Corollary 1 enters the operator perturbation bound unless $\gamma \ge c_0 \|\boldsymbol{\ell}\|_2^2 \|\mathbf{K}\|_2$.
   - Eigenvectors are defined only up to column signs $\pm 1$, so Frobenius comparison of eigenvector matrices requires either subspace $\sin\Theta$ distance or canonical column sign alignment (`colSignAlign`).
   - Full probabilistic counterexample to literal Theorem 1: `Papers.arxiv_2311_04686.theo_perf_rf_tca_literal_false` (concrete 4-point symmetric 2D dataset with $n_S = n_T = 2$, strictly positive definite $\mathbf{K}$, exact relative eigen-gap $\tilde{\Delta}_\lambda = 1$, proven existence of an `AEStronglyMeasurable` RF-TCA solver, and expected Frobenius error $> 1/10$ for every measurable solver and every $\mathbf{W} \in \mathbb{R}^{4 \times 1}$, even under optimal per-sample sign alignment).
   - Repaired statements: `Papers.arxiv_2311_04686.theo_perf_rf_tca_subspace_lintegral_repaired` (selection-free top-$m$ subspace $\sin\Theta$ expectation bound with global R-TCA optimality and Lemma 2 loss bracketing) and `Papers.arxiv_2311_04686.theo_perf_rf_tca_eigenvectors_repaired` (column-sign-aligned Frobenius eigenvector expectation bound with $N \ge C m (2 + \kappa)^2 \dim(\mathbf{K})\log n / (\Delta_{\mathrm{rel}}^2 \varepsilon^2)$).

## Non-Vacuity & Verification

The theorem `Papers.arxiv_2311_04686.nonvacuity_witness_rff_tca` (in `Federated.lean`) constructs a concrete non-degenerate 4-point 2D dataset with $n_S = n_T = 2$, $\sigma = 1$, $\gamma = 1$, strictly positive definite Gaussian kernel matrix $\mathbf{K}$, and top eigen-gap $\lambda_0(\mathbf{A}_{\mathrm{R}}) - \lambda_1(\mathbf{A}_{\mathrm{R}}) \ge 1/20 > 0$, simultaneously inhabiting all hypotheses of Theorem 2, Repaired Corollary 1, and Repaired Theorem 1.

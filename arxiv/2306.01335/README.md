# Invertible Residual Networks in the Context of Regularization Theory for Linear Inverse Problems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Clemens Arndt, Alexander Denker, Sören Dittmer, Nick Heilenkötter, Meira Iske, Tobias Kluth, Peter Maass, and Judith Nickel, *Invertible residual networks in the context of regularization theory for linear inverse problems* (`arXiv:2306.01335v2`, [https://arxiv.org/abs/2306.01335v2](https://arxiv.org/abs/2306.01335v2), *Inverse Problems* 39 125018 (2023), DOI [`10.1088/1361-6420/ad0660`](https://doi.org/10.1088/1361-6420/ad0660)), compiled from `main.tex`.

## Formalization Notes

Source reference: Clemens Arndt, Alexander Denker, Sören Dittmer, Nick Heilenkötter, Meira Iske, Tobias Kluth, Peter Maass, Judith Nickel, *Invertible residual networks in the context of regularization theory for linear inverse problems*, `arXiv:2306.01335v2` ([https://arxiv.org/abs/2306.01335v2](https://arxiv.org/abs/2306.01335v2), *Inverse Problems* 39 125018 (2023), DOI: [`10.1088/1361-6420/ad0660`](https://doi.org/10.1088/1361-6420/ad0660)), compiled source `main.tex`.

Under the standing assumptions of Section 2 ($\tilde{A} \colon X \to Y$ bounded linear between real Hilbert spaces with $\|\tilde{A}\| = 1$ and singular value decomposition $(u_j, v_j, \sigma_j)$), four compiled claims in `main.tex` exhibit statement discrepancies that admit concrete counterexamples, together with a square-root omission in the proof of Lemma 4.3 and an infinite-dimensional stabilization subtlety in the proof of Lemma 4.6. All four counterexamples are formalized on genuine Hilbert-space operators in `Papers/arxiv_2306_01335/ErrataCounterexamples.lean`, and amended versions are proved in the corresponding paper modules under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Lemma 3.3 and Equations `(3.19)`–`(3.20)`: Unsquared Filter Argument and Bias Notation

- **Compiled location**: `main.tex`, Section 3.2, Lemma 3.3 and Equations `(3.19)`–`(3.20)`.
- **Note**:
  1. Equation `(3.20)` states the parameter-choice condition using $|\hat{r}_{L(\delta)}(\sigma_i)|$ rather than $|\hat{r}_{L(\delta)}(\sigma_i^2)|$:
     $$\delta \sqrt{\sup\left\{|\hat{r}_{L(\delta)}(\sigma_i)| \;\middle|\; i \in \mathbb{N}\right\}} \to 0.$$
     Since $\hat{r}_L \colon [0, \|\tilde{A}\|^2] \to \mathbb{R}$ is evaluated at $\sigma_i^2$ in `(3.19)` and condition `(ii)`, choosing $\sigma_i$ and $\sigma_i^2$ disjointly separated allows an admissible piecewise-continuous filter family satisfying `(i)`–`(iii)` and the unsquared condition `(3.20)` while diverging for $\delta \to 0^+$ along noisy observations $\|y^\delta - \tilde{A} x^\dagger\| \le \delta$.
  2. Minor typographic detail in the same block: the opening sentence of Lemma 3.3 writes $b_L \in X$ where Equation `(3.19)` and item `(iii)` write $\hat{b}_L \in X$.
- **Compiling counterexample**: `Papers.arxiv_2306_01335.counterexample_lemma_3_3_unsquared_param` (`ErrataCounterexamples.lean`), built on the compact operator `oddPowSvdOp` on `lp (fun _ : ℕ ↦ ℝ) 2` ($\sigma_0 = 1$, $\sigma_{n+1} = 3^{-(2n+1)}$, $\|\tilde{A}\| = 1$) with ground truth $x^\dagger = 0$, $L(\delta) = \max(0, 1 - \sqrt{\delta})$, $\hat{b}_L = 0$, and an explicit piecewise-continuous perturbation supported near $\sigma_{k+1}^2$ disjoint from $\{\sigma_i\}_{i \in \mathbb{N}}$.
- **Amended formalization**: `Papers.arxiv_2306_01335.spectralFilterWithBias_apply_tsum` and `Papers.arxiv_2306_01335.tendsto_spectralFilterWithBias_repaired` (`DiagonalFilter.lean`, proved via `ContinuousLinearMap.IsSVD.tendsto_spectralFilterWithBias_of_piecewiseContinuous` in `PaperLib/Analysis/Spectral/SpectralFilter.lean`) using $|\hat{r}_{L(\delta)}(\sigma_i^2)|$.

---

### 2. Lemma 4.1: One-Parameter Lipschitz Norm Condition

- **Compiled location**: `main.tex`, Section 4.1, Lemma 4.1 and Appendix A.1.
- **Note**: Appendix A.1 states that for $f_\theta = k(\mathrm{Id} - A)$, the Lipschitz constraint $\mathrm{Lip}(f_\theta) \le L$ is equivalent to $|k| \le L$. In general, $\mathrm{Lip}(k(\mathrm{Id} - A)) = |k| \cdot \|\mathrm{Id} - A\|$, and the standing assumptions $\|\tilde{A}\| = 1$ (Section 2) and $\exists i,\, A x^{(i)} \neq x^{(i)}$ do not enforce $\|\mathrm{Id} - A\| = 1$. Whenever $\|\mathrm{Id} - A\| < 1$ (for instance when $\ker \tilde{A} = \{0\}$ and $\inf_j \sigma_j > 0$), parameter values $k \in (L, \min(1, L / \|\mathrm{Id} - A\|)]$ remain $L$-Lipschitz and attain strictly smaller training loss than $k = L$.
- **Compiling counterexample**: `Papers.arxiv_2306_01335.counterexample_lemma_4_1_subnorm` (`ErrataCounterexamples.lean`), constructing both a finite-dimensional compact diagonal operator on `EuclideanSpace ℝ (Fin 2)` and an infinite-dimensional bounded `IsSVD` diagonal operator on `lp (fun _ : ℕ ↦ ℝ) 2` (with $\sigma_0 = 1$, $\sigma_{n+1} = 3/5$, $\|\tilde{A}\| = 1$, $\|\mathrm{Id} - A\| = 16/25$, $L = 4/5$) where $k = 1$ is $L$-Lipschitz and achieves training loss $0 < l(\varphi_L, A)$.
- **Amended formalization**: `Papers.arxiv_2306_01335.lipschitzWith_oneParamMap_iff` and `Papers.arxiv_2306_01335.isMinOn_and_unique_oneParam_approxTrainingLoss` (`OneParamNetwork.lean`) add the sharp hypothesis `‖ContinuousLinearMap.id ℝ X - gramOp Atilde‖ = 1`, which is automatically proved under `‖Atilde‖ ≤ 1` whenever $\ker \tilde{A}$ is nontrivial (`norm_id_sub_gramOp_eq_one_of_ker_nontrivial`) or $\tilde{A}$ is compact on an infinite-dimensional real Hilbert space (`norm_id_sub_gramOp_eq_one_of_isCompact_infiniteDimensional`).

---

### 3. Lemma 4.3 Proof Estimate `(4.13)`: Omitted Square Root

- **Compiled location**: `main.tex`, Section 4.2, Lemma 4.3 and proof estimate `(4.13)`.
- **Note**: After establishing the squared-norm bounds $(1 - L)^2 \sum_{\sigma_j^2 \le 1-L} \langle x^\dagger, v_j \rangle^2 = \mathcal{O}((1-L)^2 \psi(1-L)^2)$ and $\sum_{\sigma_j^2 \le 1-L} \mu_j^2 = \mathcal{O}(\tilde{\psi}(1-L)^2)$, estimate `(4.13)` writes
  $$\|(\mathrm{Id} - W - A) x^\dagger\| + \|b\| = \mathcal{O}\big((1-L)^2 \tilde{\psi}(1-L)^2\big),$$
  omitting the square root; the unsquared norm bound is $\mathcal{O}((1-L)\tilde{\psi}(1-L))$, which matches the local approximation property `(3.1)`. The statement of Lemma 4.3 itself is unaffected.
- **Formalization**: Proved directly for norms in `Papers.arxiv_2306_01335.hasLocalApproxProperty_diagAffine_of_tailSum` (`AffineSoftTSVD.lean`).

---

### 4. Lemma 4.4 and Equation `(4.17)`: Unit Singular Values in the ReLU Network

- **Compiled location**: `main.tex`, Section 4.3, Lemma 4.4, Equations `(4.16)`–`(4.17)`, and Appendix A.3.
- **Note**: Standing assumption $\|\tilde{A}\| = 1$ allows $\sigma_j = 1$, whereas Appendix A.3 assumes $1 - \sigma_j^2 > 0$. When $\sigma_j = 1$ and $L \in (0, 1)$:
  1. For training data satisfying $\langle x^{(i)}, v_j \rangle \ge 0$ for all $i$ (and at least one strictly positive coordinate per mode), every weight $w_j \in [-L, 0]$ attains the exact same minimum training loss as $w_j = 0$, so the minimizer $W$ is not unique (`not_unique_reluLinear_approxTrainingLoss_harmonicSvdOp`).
  2. Any alternative minimizer $W_{\mathrm{alt}}$ with $w_j < 0$ violates the claimed filter formula `(4.16)` on negative coordinates (e.g., at $z = -v_j$, giving coordinate $-(1 - w_j)^{-1} \neq -1$).
  3. Even for the canonical choice $w_j = \min(1 - \sigma_j^2, L) = 0$ at $\sigma_j = 1$, the network acts as the identity on $v_j$, so $-v_j \in S$ (`approxPropertySet`) despite $\langle -v_j, v_j \rangle = -1 < 0$, contradicting the cone formula `(4.17)` (`mem_approxPropertySet_neg_basis_harmonicSvdOp`).
- **Compiling counterexample**: `Papers.arxiv_2306_01335.counterexample_lemma_4_4_unit_singularValue` (`ErrataCounterexamples.lean`), establishing all three failures on compact `harmonicSvdOp` ($\|\tilde{A}\| = 1$, $\sigma_0 = 1$).
- **Repaired formalization** (`ReLUActivation.lean`):
  - `isMinOn_reluLinear_approxTrainingLoss` proves global optimality of `diagAffineWeightOpt σ L` unconditionally under $\|\tilde{A}\| \le 1$;
  - `isMinOn_and_unique_reluLinear_approxTrainingLoss` establishes uniqueness under the sharp condition `L = 0 ∨ ∀ j, σ j < 1 ∨ ∃ i, ⟪xData i, v j⟫_ℝ < 0` (and `isMinOn_and_unique_reluLinear_approxTrainingLoss_of_lt_one` for $\forall j,\, \sigma_j < 1$);
  - `approxPropertySet_reluLinearOpt_eq` characterizes `approxPropertySet` as `{x ∈ (ker Atilde)ᗮ | ∀ j, σ j < 1 → 0 ≤ ⟪x, v j⟫_ℝ}`, recovering `(4.17)` verbatim when $\forall j,\, \sigma_j < 1$ (`approxPropertySet_reluLinearOpt_eq_nonneg_cone`).

---

### 5. Lemma 4.5: Piecewise Threshold Regime for Unequal Active Training Samples

- **Compiled location**: `main.tex`, Section 4.4, Lemma 4.5 and Appendix A.4.
- **Note**: In Appendix A.4, the per-mode minimization over $w_j \in [0, L]$ is reduced to the active-branch quadratic objective
  $$\min_{w_j \in [0, L]} \sum_{i \in I_j(L)} \big((1 - \sigma_j^2 - w_j)|x_j^{(i)}| + \alpha_j\big)^2, \qquad I_j(L) = \left\{i \;\middle|\; |x_j^{(i)}| > \frac{\alpha_j}{L}\right\},$$
  whose minimizer is $w_j^* = \min(\alpha_j / p_{L,j} + 1 - \sigma_j^2, L)$ with contraharmonic mean $p_{L,j}$. However, when $N \ge 2$ active samples in $I_j(L)$ have unequal magnitudes, $\alpha_j > 0$, and $\sigma_j^2 > 1 - L$, $w_j^*$ can fall strictly below $\alpha_j / \min_{i \in I_j(L)} |x_j^{(i)}|$. On such smaller active samples the true loss stays in the constant inactive branch $((1 - \sigma_j^2)|x_j^{(i)}|)^2$ rather than the active quadratic branch, so another admissible $L$-Lipschitz diagonal operator $W_{\mathrm{alt}}$ can achieve strictly smaller training loss than $W_{\mathrm{opt}}$. (Separately, non-uniqueness of $w_j$ when $\sigma_j^2 = 1$ is explicitly noted in Lemma 4.5.)
- **Compiling counterexample**: `Papers.arxiv_2306_01335.counterexample_lemma_4_5_unequal_active` (`ErrataCounterexamples.lean`), built on a compact diagonal `lp 2` operator with $\sigma_0 = 9/10$, $\sigma_1 = 1$, $\alpha_0 = 1$, $L = 9/10$, and two training vectors having active mode-$0$ magnitudes $2$ and $10$: here $w_0^* = 397/1300$ yields mode-$0$ loss $71009/422500$, whereas $w_{\mathrm{alt}, 0} = 29/100 \le L$ attains strictly smaller mode-$0$ loss $61009/422500$.
- **Repaired formalization** (`SoftThresholdTrain.lean`):
  - `isMinOn_softThreshLinear_approxTrainingLoss` proves global optimality of `orthonormalDiagOp h.orthonormal_right (softThreshWeightOpt σ α pL L) ...` (with `pL := softThreshActiveRatio xData v α L`) under `hdata : ∀ j, ∃ i, α j / L < |⟪xData i, v j⟫_ℝ|` and the sharp condition `∀ j, α j = 0 ∨ σ j ^ 2 ≤ 1 - L ∨ ∀ i₁ i₂ ∈ softThreshActiveFinset xData v α L j, |⟪xData i₁, v j⟫_ℝ| = |⟪xData i₂, v j⟫_ℝ|` (automatic when $N = 1$ in `isMinOn_softThreshLinear_approxTrainingLoss_single`);
  - Equations `(4.18)` (`hasSum_iResNetReconstruct_softThreshOpt`, continuous extension `hasSum_iResNetReconstruct_softThreshOpt_ext`), `(4.19)` (`softThreshDataDepFilter_boundary_eq_one`, `continuousOn_softThreshDataDepFilter_ext`), `(4.20)` (`softThreshDataDepFilter_apply_matched`), and Lemma 4.6 (`hasLocalApproxProperty_softThreshOpt`) hold unconditionally for that weight choice under `hdata`.

---

### 6. Lemma 4.6: Infinite-Dimensional Stabilization

- **Compiled location**: `main.tex`, Section 4.4, proof of Lemma 4.6.
- **Note**: The proof of Lemma 4.6 asserts $p_L = p^\dagger$ for $L$ sufficiently close to $1$. For a finite training dataset of size $N$ in an infinite-dimensional Hilbert space, $p_{L,j} = p_j^\dagger$ holds eventually for each fixed mode $j$ and $p_L \to p^\dagger$ in $X$ (`tendsto_softThreshActiveRatioVec_nhdsLT_one`), although a single threshold $L_0 < 1$ giving $p_{L,j} = p_j^\dagger$ uniformly for all $j$ need not exist when $\inf_j p_j^\dagger = 0$. In `SoftThresholdApprox.lean`, contraharmonic monotonicity $p_j^\dagger \le p_{L,j}$ on active modes (`softThreshFullRatio_le_activeRatio`) yields $\alpha_j(L) / p_{L,j} \le \beta(L)$ uniformly in $j$, establishing Lemma 4.6 unconditionally in arbitrary Hilbert spaces.

## Source & Attribution

- **Title**: *Invertible residual networks in the context of regularization theory for linear inverse problems*
- **Author(s)**: Clemens Arndt, Alexander Denker, Sören Dittmer, Nick Heilenkötter, Meira Iske, Tobias Kluth, Peter Maass, Judith Nickel
- **Copyright**: Copyright © 2023 Clemens Arndt, Alexander Denker, Sören Dittmer, Nick Heilenkötter, Meira Iske, Tobias Kluth, Peter Maass, Judith Nickel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.01335v2 (`arXiv:2306.01335v2`); DOI: https://doi.org/10.1088/1361-6420/ad0660; *Inverse Problems* 39 125018 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: Formalizes every mathematical definition, lemma, theorem, corollary, remark, and appendix derivation in `main.tex` (Sections 2–4, the empirical error/loss/bias-filter expressions `(5.2)`–`(5.3)`, `(5.5)`, `(5.6)`–`(5.8)`, and `(5.9)` in Section 5, noting `(5.1)` repeats `(4.1)`, plus Appendix A.1–A.5), working over real Hilbert spaces and compact/bounded singular value decompositions from `PaperLib/Analysis/Spectral/HilbertSvd.lean` and `PaperLib/Analysis/Spectral/SpectralFilter.lean`.
- **Formalization notes and amended statements**: Four compiled claims in `main.tex` (Lemma 3.3 / `(3.20)`, Lemma 4.1, Lemma 4.4 / `(4.17)`, and Lemma 4.5) are refuted under the paper's stated assumptions by compiling Hilbert-space counterexamples in `ErrataCounterexamples.lean`, with sharp amended theorems proved alongside full unconditional witnesses in `IntendedDomain.lean`. See `## Formalization Notes`.
- **Experimental and narrative sections**: Section 5 numerical experiments (discretized Radon-transform (CT) MNIST setup, relative noise schedule `(5.4)`, empirical loss curves, and plots in `main.tex`) and Section 6 discussion contain numerical simulations and narrative commentary rather than mathematical theorems; only the mathematical error, loss, and filter expressions `(5.2)`–`(5.3)`, `(5.5)`, `(5.6)`–`(5.8)`, and `(5.9)` are formalized (`(5.1)` repeats `(4.1)`).

## Module Overview

### Paper Modules (`Papers/arxiv_2306_01335/`)

- [`Papers/arxiv_2306_01335/`](Papers/arxiv_2306_01335/): Umbrella module importing all nine submodules below inside `namespace Papers.arxiv_2306_01335`.
- [`ContractionRegularization.lean`](Papers/arxiv_2306_01335/ContractionRegularization.lean): Contraction-based iResNet inversion (`iResNetPhi`, `iResNetPhiEquiv`, `iResNetInv`), normal-equation reconstruction (`gramOp`, `iResNetReconstruct`), local approximation property (`HasLocalApproxProperty`, `approxPropertySet`), convergence and Hölder rates (Theorem 3.1, Remark 3.1), weaker condition (Remark 3.2), linear-network remark (Remark 3.3), range-invariance uniqueness (Lemma 3.2), and approximation loss (`approxTrainingLoss`).
- [`DiagonalFilter.lean`](Papers/arxiv_2306_01335/DiagonalFilter.lean): Kernel/range subspace identities for `gramOp`, diagonal iResNet architecture and Lipschitz characterization (`lipschitzWith_orthonormalDiagMap_iff`), bias vectors (`diagBiasVec`), data-dependent spectral filter expansions (`hasSum_iResNetInv_orthonormalDiagMap`, `hasSum_iResNetReconstruct_diag`, `dataDepFilterF`, `hasSum_iResNetReconstruct_dataDepFilterF`), repaired filter regularization with bias (`tendsto_spectralFilterWithBias_repaired`, Lemma 3.3), and Section 5 error/loss/bias-filter definitions `(5.2)`–`(5.3)`, `(5.5)`, `(5.6)`–`(5.8)`, `(5.9)` (`sampleApproxError`, `meanApproxError`, `noisyApproxTrainingLoss`, `hasSum_iResNetReconstruct_sub_diagBiasVec`, `diagBiasCoord`, `meanRecoSqError`).
- [`OneParamNetwork.lean`](Papers/arxiv_2306_01335/OneParamNetwork.lean): One-parameter residual `oneParamMap` (Subsection 4.1), exact Lipschitz norm characterization, repaired uniqueness and optimality (Lemma 4.1), rescaled Tikhonov filter (`tikhonovRescaledFilter`, Remark 4.1), `approxPropertySet` characterization, and convergence.
- [`AffineSoftTSVD.lean`](Papers/arxiv_2306_01335/AffineSoftTSVD.lean): Affine diagonal architecture (`IsDiagLinearParam`, `IsDiagAffineParam`, Subsection 4.2), empirical coordinate mean `datasetMeanCoord`, unique optimal weights and bias (`diagAffineWeightOpt`, `diagAffineBiasVec`, Lemma 4.2), squared soft TSVD filter (`squaredSoftTSVDFilter`, Remark 4.2), spectral-filter convergence (Corollary 4.1), local approximation from source tail sums (Lemma 4.3, Hölder source condition `(4.14)`, Corollary 4.2), and `approxPropertySet = (ker Atilde)ᗮ`.
- [`ReLUActivation.lean`](Papers/arxiv_2306_01335/ReLUActivation.lean): ReLU-activated diagonal linear iResNet (`reluDiagMap`, `reluLinearResidual`, Subsection 4.3, Appendix A.3), Lipschitz equivalence, unconditional optimality and sharp uniqueness repair for Lemma 4.4, `(4.16)` filter formula (`reluDataDepFilter`), repaired cone characterization `(4.17)` (`approxPropertySet_reluLinearOpt_eq`), and convergence.
- [`SoftThresholdTrain.lean`](Papers/arxiv_2306_01335/SoftThresholdTrain.lean): Soft-thresholding diagonal iResNet (`softThreshDiagMap`, `softThreshLinearResidual`, Subsection 4.4 before Lemma 4.6, Appendices A.4–A.5), exact Lipschitz characterization, repaired training optimality (`isMinOn_softThreshLinear_approxTrainingLoss`, single-sample corollary, Lemma 4.5), and data-dependent filter formulas `(4.18)`–`(4.20)` (`hasSum_iResNetReconstruct_softThreshOpt`, `hasSum_iResNetReconstruct_softThreshOpt_ext`, `softThreshDataDepFilter_boundary_eq_one`, `continuousOn_softThreshDataDepFilter_ext`, `softThreshDataDepFilter_apply_matched`).
- [`SoftThresholdApprox.lean`](Papers/arxiv_2306_01335/SoftThresholdApprox.lean): Contraharmonic data ratios (`softThreshFullRatio`, `softThreshActiveRatio`, `(4.21)`–`(4.22)`), Hilbert-space convergence `p_L → p†`, quantitative `(I) + (II)` error estimates `(4.24)`–`(4.27)` (Remark 4.3), Lemma 4.6 (`hasLocalApproxProperty_softThreshOpt`), `approxPropertySet = (ker Atilde)ᗮ`, and reconstruction convergence.
- [`IntendedDomain.lean`](Papers/arxiv_2306_01335/IntendedDomain.lean): Non-degenerate infinite-dimensional `lp (fun _ : ℕ ↦ ℝ) 2` joint witnesses (`shiftedHarmonicOp`, `intendedGroundTruth`, `intendedNoisyObs`, `intendedPairData`) satisfying all hypotheses and conclusions of the main and amended theorems simultaneously.
- [`ErrataCounterexamples.lean`](Papers/arxiv_2306_01335/ErrataCounterexamples.lean): Compiling Hilbert-space counterexamples refuting the original statement/proof gaps in Lemma 3.3 (`(3.20)`), Lemma 4.1, Lemma 4.4 (`(4.16)`–`(4.17)`), and Lemma 4.5 under all standing assumptions.

### Supporting `PaperLib` Modules

- `PaperLib/Analysis/Spectral/HilbertSvd.lean`: Real Hilbert-space SVD predicate (`ContinuousLinearMap.IsSVD`), existence via compact operators (`IsCompactOperator.exists_isSVD`), diagonal operators (`InnerProductSpace.orthonormalDiagOp`, `orthonormalDiagMap`), and compact `lp 2` witnesses (`harmonicSvdOp`, `fstProjHalf`).
- `PaperLib/Analysis/Spectral/SpectralFilter.lean`: Index functions (`Real.IsIndexFunction`), piecewise continuity (`Real.IsPiecewiseContinuousOn`), spectral filter operators with bias (`ContinuousLinearMap.spectralFilterOp`, `spectralFilterWithBias`), convergence theorem `IsSVD.tendsto_spectralFilterWithBias_of_piecewiseContinuous`, and Tikhonov regularization.

## Source-to-Lean Correspondence

| Paper Reference (`main.tex`) | Primary Lean Declarations | Module |
| --- | --- | --- |
| Lemma 2.1 | `lipschitzWith_iResNetPhi`, `bijective_iResNetPhi`, `iResNetPhiEquiv`, `tendsto_iResNet_iterate` | `ContractionRegularization.lean` |
| Lemma 3.1 | `iResNetReconstruct`, `lipschitzWith_iResNetReconstruct` | `ContractionRegularization.lean` |
| Definition 3.1 | `HasLocalApproxProperty`, `approxPropertySet` | `ContractionRegularization.lean` |
| Theorem 3.1, Remark 3.1 | `tendsto_iResNetReconstruct_of_hasLocalApproxProperty`, `isBigO_iResNetReconstruct_rpow` | `ContractionRegularization.lean` |
| Remark 3.2 | `tendsto_iResNetInv_gram_of_hasLocalApproxProperty`, `tendsto_iResNetReconstruct_of_tendsto_iResNetInv_gram` | `ContractionRegularization.lean` |
| Remark 3.3 | `norm_gramOp_sub_linear_dataset_le`, `tendsto_iResNetReconstruct_of_linear_dataset` | `ContractionRegularization.lean` |
| Lemma 3.2, `(4.1)` | `approxPropertySet_subset_orthogonal_ker_of_range`, `eq_of_mem_approxPropertySet`, `approxTrainingLoss` | `ContractionRegularization.lean` |
| Subsection 3.2, Remark 3.4 | `lipschitzWith_orthonormalDiagMap_iff`, `diagBiasVec`, `hasSum_iResNetInv_orthonormalDiagMap`, `hasSum_iResNetReconstruct_diag`, `dataDepFilterF`, `hasSum_iResNetReconstruct_dataDepFilterF` | `DiagonalFilter.lean` |
| Lemma 3.3 (repaired) | `spectralFilterWithBias_apply_tsum`, `tendsto_spectralFilterWithBias_repaired` | `DiagonalFilter.lean` |
| Lemma 4.1 (repaired), Remark 4.1 | `isMinOn_and_unique_oneParam_approxTrainingLoss`, `tikhonovRescaledFilter`, `approxPropertySet_oneParam_eq_ker_sub`, `tendsto_iResNetReconstruct_oneParam` | `OneParamNetwork.lean` |
| Lemma 4.2, Remark 4.2, Corollary 4.1 | `isMinOn_and_unique_diagAffine_approxTrainingLoss`, `squaredSoftTSVDFilter`, `tendsto_iResNetReconstruct_diagAffine_via_filter` | `AffineSoftTSVD.lean` |
| Lemma 4.3, `(4.14)`, Corollary 4.2 | `hasLocalApproxProperty_diagAffine_of_tailSum`, `hasLocalApproxProperty_diagAffine_of_rpow_source`, `approxPropertySet_diagAffine_eq_orthogonal_ker` | `AffineSoftTSVD.lean` |
| Lemma 4.4 (repaired), `(4.16)`–`(4.17)`, App. A.3 | `isMinOn_reluLinear_approxTrainingLoss`, `isMinOn_and_unique_reluLinear_approxTrainingLoss`, `hasSum_iResNetReconstruct_reluLinearOpt`, `approxPropertySet_reluLinearOpt_eq`, `tendsto_iResNetReconstruct_reluLinearOpt` | `ReLUActivation.lean` |
| Lemma 4.5 (repaired), `(4.18)`–`(4.20)`, App. A.4–A.5 | `isMinOn_softThreshLinear_approxTrainingLoss`, `isMinOn_softThreshLinear_approxTrainingLoss_single`, `hasSum_iResNetReconstruct_softThreshOpt`, `hasSum_iResNetReconstruct_softThreshOpt_ext`, `softThreshDataDepFilter_boundary_eq_one`, `continuousOn_softThreshDataDepFilter_ext`, `softThreshDataDepFilter_apply_matched` | `SoftThresholdTrain.lean` |
| Lemma 4.6, `(4.21)`–`(4.27)`, Remark 4.3 | `tendsto_softThreshActiveRatioVec_nhdsLT_one`, `norm_sq_gramOp_sub_softThreshOpt_le`, `hasLocalApproxProperty_softThreshOpt`, `approxPropertySet_softThreshOpt_eq_orthogonal_ker`, `tendsto_iResNetReconstruct_softThreshOpt` | `SoftThresholdApprox.lean` |
| Section 5 `(5.2)`–`(5.3)`, `(5.5)`, `(5.6)`–`(5.8)`, `(5.9)` | `sampleApproxError`, `meanApproxError`, `noisyApproxTrainingLoss`, `hasSum_iResNetReconstruct_sub_diagBiasVec`, `diagBiasCoord`, `meanRecoSqError`, `datasetMeanCoord` | `DiagonalFilter.lean`, `AffineSoftTSVD.lean` |
| Intended-domain `lp 2` witnesses | `intendedDomain_convergence_and_holderRate`, `intendedDomain_spectralFilterWithBias_repaired`, `intendedDomain_oneParam_repaired`, `intendedDomain_diagAffine_and_corollaries`, `intendedDomain_reluLinear_repaired`, `intendedDomain_softThreshLinear_repaired`, `intendedDomain_softThreshApprox_repaired` | `IntendedDomain.lean` |
| Formalization notes counterexamples | `counterexample_lemma_3_3_unsquared_param`, `counterexample_lemma_4_1_subnorm`, `counterexample_lemma_4_4_unit_singularValue`, `counterexample_lemma_4_5_unequal_active` | `ErrataCounterexamples.lean` |

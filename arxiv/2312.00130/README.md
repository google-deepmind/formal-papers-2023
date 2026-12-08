# Sparse Data-Driven Random Projection in Regression for High-Dimensional Data (`arXiv:2312.00130v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, examples, and main theorem from
Roman Parzer, Peter Filzmoser, and Laura Vana-Gür, *Sparse Data-Driven Random Projection in
Regression for High-Dimensional Data* (`arXiv:2312.00130v2`).

## Source & Attribution

- **Title**: *Sparse Data-Driven Random Projection in Regression for High-Dimensional Data*
- **Author(s)**: Roman Parzer, Peter Filzmoser, Laura Vana-Gür
- **Copyright**: Copyright © 2023 Roman Parzer, Peter Filzmoser, Laura Vana-Gür (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00130 (`arXiv:2312.00130v2`); DOI: https://doi.org/10.52933/jdssv.v5i5.138; arXiv stat.ME (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: All compiled definitions, lemmas (`Lemma 2`–`Lemma 5`), `Definition 1`,
  `Example 1` (compound-symmetry covariance spectrum and SNR witness), `Theorem 1` (in both the
  conditional surjective hash model `rank(B) = m` and the unconditional i.i.d. hash model with
  empty-bin row discarding), `Remark 2` items 1–2 (near-proportional bias bound and
  intercept-centering invariance), and the SPAR thresholding and evaluation metric properties
  (`§2.4`, `§3.2`) are formalized. Empirical simulation studies (`§3`), real-data experiments
  (`§4`, Appendices B–C), and external R benchmarks are outside the mathematical theorem-proving
  scope.
- **Statement discrepancies**: Two boundary/regime discrepancies identified in Lemma 3 and
  Theorem 1 are documented with machine-checked counterexample witnesses and sharp repairs in
  [Formalization Notes](#formalization-notes).

## Module Overview

- [Defs.lean](Papers/arxiv_2312_00130/Defs.lean): Predictor centering (`sampleMeanVec`, `centeredDesign` via
  `ProbabilityTheory.sampleMean` and `ProbabilityTheory.centerVec`), active index set and signal
  floor (`activeSet`, `activeCount`, `minActiveAbs`), HOLP/SIS estimators (`altRidgeEstimate`,
  `holpEstimate`, `sisActiveSet` using `ProbabilityTheory.empiricalCorrelation`),
  Clarkson--Woodruff matrices (`cwBinaryMatrix`, `cwProjMatrix`, `effectiveCWMatrix` bridging to
  `Matrix.countSketchMatrix`), proportional diagonal weights (`proportionalDiag`), conditional
  surjective hash measure (`surjectiveHashMeasure`, paired with `Matrix.countSketchHashMeasure` and
  `Matrix.countSketchSignMeasure`), `projectedOlsPred`, `cTh1Main`, `cTh1Sharp`, SPAR thresholding
  ensemble (`hardThreshold`, `sparEnsembleEstimate`), evaluation metrics (`rMSPE`, `precisionScore`,
  `recallScore`, `f1Score` delegating to `Statistics.residualSumSquares`,
  `Statistics.totalSumSquares`, `Statistics.binaryPrecision`, `Statistics.binaryRecall`), and
  `compoundSymmetryMatrix`.
- [RidgeAndProjection.lean](Papers/arxiv_2312_00130/RidgeAndProjection.lean): Lemma 2 Woodbury equivalence
  (`inv_ridgeMatrix`, `altRidge_eq_ridge`) and `λ → 0⁺`, `λ → +∞` limits for
  `ProbabilityTheory.ridgeEstimate`; Lemma 3 HOLP minimum-norm optimality and uniqueness
  (`holpEstimate_min_norm`, `isMinOn_holpEstimate_iff`, `holp_rank_implies_le`, and the
  `0 < n` (`n = p = 1`) boundary witness `exists_posDef_mul_transpose_not_lt`); Lemma 4 CW
  projection formulas and exact proportional recovery
  (`cwProjMatrix_countSketchMatrix_mulVec_apply`, `cwProjMatrix_proportionalDiag_mulVec`,
  `cwProjMatrix_effective_proportionalDiag_mulVec`); Example 1 compound-symmetry eigenvalues
  (`Optimization.smallestEigenvalue`, `Optimization.largestEigenvalue`,
  `smallestEigenvalue_compoundSymmetryMatrix`, `largestEigenvalue_compoundSymmetryMatrix`,
  `eigenvalues₀_compoundSymmetryMatrix_of_pos`, `example1_snr_witness`); and SPAR/metric bounds.
- [BinomialMoments.lean](Papers/arxiv_2312_00130/BinomialMoments.lean): Permutation invariance and inverse fiber moments for
  `surjectiveHashMeasure` and `Matrix.countSketchHashMeasure`, `Matrix.countSketchSignMeasure`
  orthogonality, and exact/asymptotic Lemma 5 inverse binomial ratios (`lemma_expBinomRatio_first`,
  `lemma_expBinomRatio_second`, `expBinomRemainder_isBigO`, `expBinomTh1Remainder_isBigO`).
- [WishartPrediction.lean](Papers/arxiv_2312_00130/WishartPrediction.lean): Canonical Gaussian/noise product spaces
  (`gaussianSampleMeasure`, `noiseSampleMeasure`, `jointDataMeasure`), Gaussian orthogonal Schur
  decomposition (`indepFun_wishart_schurResidual`), Inverse-Wishart expectation
  `E[(Zᵀ Z)⁻¹] = (Φ Σ Φᵀ)⁻¹ / (n - m - 1)` via `TauCeti`, exact MSPE decomposition
  (`integral_predSqError_eq`), zero-bias row-space identity (`integral_predSqError_of_mem_rowSpace`),
  Rayleigh lower bound (`le_integral_predSqError`), unconditional operator-norm square
  integrability (`integrable_opNorm_sq_projectedHatMatrix`), and spectral-norm upper bound
  (`projectedHatMatrix_bias_le_largestEigenvalue`, `integral_projectedHatMatrix_bias_le`).
- [RandomSignError.lean](Papers/arxiv_2312_00130/RandomSignError.lean): First and second moments of `P_Φ β` over
  Rademacher signs (`integral_cwProjMatrix_apply_rademacher_countSketch`,
  `integral_cwProjMatrix_apply_sq_rademacher_countSketch`), exact expected squared norm error under
  both `surjectiveHashMeasure` (`integral_sq_sub_cwProjMatrix_surjective`) and
  `Matrix.countSketchHashMeasure` (`integral_sq_sub_cwProjMatrix_iid`), sharpness
  (`cTh1Main_lt_cTh1Sharp`, `cTh1Sharp_pos`), `2 * m < p` positivity
  (`cTh1Main_pos_of_two_mul_lt`), and `O(p⁻²)` remainder bound (`cTh1ExactRemainder_isBigO`,
  `cTh1Main_add_exactRemainder_le_cTh1Sharp`).
- [Theorem1.lean](Papers/arxiv_2312_00130/Theorem1.lean): Joint product-space integrability, full Theorem 1 expected
  prediction error gaps for both the surjective model (`theorem1_surjective_sharp`,
  `theorem1_surjective`, `theorem1_surjective_pos_of_two_mul_lt`,
  `theorem1_surjective_asymptotic`) and the i.i.d. empty-bin-discard model
  (`theorem1_iid_discard_sharp`, `theorem1_iid_discard`, `theorem1_iid_discard_pos_of_two_mul_lt`,
  `theorem1_iid_discard_asymptotic`), intercept-centering invariance
  (`centered_intercept_prediction_eq`, `intercept_projectedOlsPred_eq`), joint non-vacuity witness
  (`theorem1_joint_nonvacuity_witness`), and Case-1 positivity counterexamples
  (`theorem1_cTh1Main_not_pos_without_two_mul_lt`,
  `theorem1_cTh1WithExactRem_not_pos_without_two_mul_lt`).
- [Papers/arxiv_2312_00130/](Papers/arxiv_2312_00130/): Top-level module re-exporting all six
  submodules.

## Formalization Notes

This document records statement discrepancies identified during the Lean 4 formalization of
Roman Parzer, Peter Filzmoser, and Laura Vana-Gür, *Sparse Data-Driven Random Projection in
Regression for High-Dimensional Data* (`arXiv:2312.00130v2`), together with machine-checked
counterexample witnesses and sharp repairs under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

### 1. Strict Inequality `p > n` in Lemma 3

- **Source location**: `ArxivParzerSPAR.tex:882` (`arXiv:2312.00130v2`, Appendix A, Lemma 3).
- **Discrepancy**: The lemma states that $\operatorname{rank}(XX') = n$ implies $p > n$. Full row
  rank implies $n \le p$ rather than strict inequality $p > n$: when $p = n$ and $X$ is invertible,
  $XX'$ also has rank $n$.
- **Counterexample witness**: `Papers.arxiv_2312_00130.exists_posDef_mul_transpose_not_lt`
  (`Papers/arxiv_2312_00130/RidgeAndProjection.lean`), verified under standard Lean axioms, exhibits
  $0 < n$ with $n = p = 1$ and $X = I_1$, where $(XX') \succ 0$ and $\operatorname{rank}(XX') = 1 = n$
  while $\neg (n < p)$.
- **Repair**: `Papers.arxiv_2312_00130.holp_rank_implies_le` and
  `holp_rank_implies_le_of_posDef` prove the sharp dimension relation $n \le p$, and the
  minimum-norm optimality and uniqueness conclusions (`holpEstimate_min_norm`,
  `isMinOn_holpEstimate_iff`) hold whenever $\det(XX')$ is a unit (covering both $p > n$ and $p = n$).

### 2. Unconditional Positivity of `C_{Th1}` in Theorem 1

- **Source location**: `ArxivParzerSPAR.tex:357-359`
  (`arXiv:2312.00130v2`, Section 2.2, Theorem 1).
- **Discrepancy**: Under the stated dimension assumptions $1 \le m < n - 1$ and $p > n$ (with
  $\Sigma \succ 0$ and $\beta \neq 0$), Theorem 1 asserts
  $\mathbb{E}[(\tilde y - \hat y_{\mathrm{rs}})^2] - \mathbb{E}[(\tilde y - \hat y_{\mathrm{pt}})^2] \ge C_{\mathrm{Th1}} > 0$,
  where
  $C_{\mathrm{Th1}} = \|\beta\|^2 \lambda_p (1 - 2m/p) + \frac{a}{p-1} m \lambda_p \tau^2 (1 - \frac{m+1}{p-1} + \mathcal{O}(p^{-2}))$.
  Because the proof of Theorem 1 in Appendix A (`ArxivParzerSPAR.tex:1051`) bounds
  $1 - ((m - 1)/m)^p \le 1$ inside the cross-term and drops part of the positive second-moment
  contribution when passing to $\tau^2$, the resulting explicit lower bound $C_{\mathrm{Th1}}$ is not
  unconditionally positive when $p/2 \le m < n - 1 < p$.
- **Counterexample witnesses** (`Papers/arxiv_2312_00130/Theorem1.lean`, under standard Lean
  axioms):
  - `Papers.arxiv_2312_00130.theorem1_cTh1Main_not_pos_without_two_mul_lt`: for $m = 4, n = 6, p = 7$,
    $\Sigma = I_7$, and $\beta = e_1$, all stated Theorem 1 assumptions hold, yet the leading formula
    satisfies `cTh1Main = -2 / 63 < 0` (while `cTh1Sharp = 3 / 7 > 0`).
  - `Papers.arxiv_2312_00130.theorem1_cTh1WithExactRem_not_pos_without_two_mul_lt`: for
    $m = 7, n = 9, p = 10$, $\Sigma = I_{10}$, and $\beta = e_1$, all stated assumptions hold, yet
    even with the exact $\mathcal{O}(p^{-2})$ Lemma 5 remainder `cTh1ExactRemainder m p` restored,
    the resulting lower bound remains strictly negative.
  - Joint inhabitation of all standing assumptions together with the regime condition `2 * m < p`
    on a non-diagonal compound-symmetry covariance matrix is verified in
    `Papers.arxiv_2312_00130.theorem1_joint_nonvacuity_witness`.
- **Repairs**:
  - *Sharp unconditional bound*: Using the sharp constant
    `cTh1Sharp p m lamP (β ⬝ᵥ β) = ‖β‖² λ_p (1 - m / p)` yields
    $\mathbb{E}[(\tilde y - \hat y_{\mathrm{rs}})^2] - \mathbb{E}[(\tilde y - \hat y_{\mathrm{pt}})^2] \ge \mathrm{cTh1Sharp} > 0$
    for all $1 \le m < n - 1 < p$ without requiring $2m < p$ (`theorem1_surjective_sharp` and
    `theorem1_iid_discard_sharp`), and `cTh1Main` (as well as the `cTh1ExactRemainder` expression)
    strictly lies below `cTh1Sharp` (`cTh1Main_lt_cTh1Sharp`,
    `cTh1Main_add_exactRemainder_le_cTh1Sharp`).
  - *Regime positivity*: Adding the mild regime hypothesis $2m < p$ restores strict positivity
    `0 < cTh1Main` alongside the gap inequality (`theorem1_surjective_pos_of_two_mul_lt`,
    `theorem1_iid_discard_pos_of_two_mul_lt`).

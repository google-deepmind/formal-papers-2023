# Formalization of `arXiv:2306.09174v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: Daniel Potts and Pascal Schröter, *ANOVA approximation with mixed tensor product basis
on scattered points* (`NFMT.tex`, `arXiv:2306.09174v2`; published
in *Linear Algebra and its Applications*, DOI `https://doi.org/10.1016/j.laa.2024.04.023`).

**Umbrella module**: `Papers.arxiv_2306_09174` ([`Papers/arxiv_2306_09174/`](Papers/arxiv_2306_09174/)).
All paper declarations live strictly in `namespace Papers.arxiv_2306_09174`.

## Source & Attribution

- **Title**: *ANOVA approximation with mixed tensor product basis on scattered points*
- **Author(s)**: Daniel Potts, Pascal Schröter
- **Copyright**: Copyright © 2023 Daniel Potts, Pascal Schröter (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.09174 (`arXiv:2306.09174v2`); DOI https://doi.org/10.1016/j.laa.2024.04.023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Shared Foundations (`PaperLib`)

General Hilbert-basis Wiener spaces (`wienerSubmodule`, `wienerNorm`, `wienerContinuousRep`,
`wienerFunPred`, `AddCircle.flippedFourierBasis`), orthonormal 1D unit-interval systems
(`unitUniformMeasure`, `unitCosineBasis`, `unitChebyshevMeasure`, `unitChebyshevBasis`), and
product $L^2$ ANOVA decompositions (`anovaSubmodule`, `anovaTerm`, `anovaTrunc`, `probMean`,
`probVariance`, `globalSensitivityIndex`, `piContinuousMap`, `DependsOn`) are imported directly
from the leaf modules:

- [`PaperLib/Analysis/ProductAnova/AnovaDecomposition.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ProductAnova/AnovaDecomposition.lean)
- [`PaperLib/Analysis/ProductAnova/UnitIntervalBases.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ProductAnova/UnitIntervalBases.lean)
- [`PaperLib/Analysis/ProductAnova/WienerSpace.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ProductAnova/WienerSpace.lean)

## Module Structure & Source Correspondence

| Module | Source Scope | Key Declarations (`Papers.arxiv_2306_09174.*`) |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2306_09174/Defs.lean) | Sections 2.1–2.2, Definition 2.2 | `BasisKind`, `MixedDomain`, `MixedIndex`, `mixedWeightReal`, `mixedMeasure`, `mixedModeFun`, `mixedHilbertBasis`, `mixedWienerSubmodule`, `mixedWienerNorm`, `mixedWienerRep`, `mixedPolySubmodule` |
| [`MixedBasis.lean`](Papers/arxiv_2306_09174/MixedBasis.lean) | Sections 2.1–2.2, Lemma 2.1, Eq. (2.1) | `lemma_s10_wiener_continuous_rep`, `lemma_s10_l1_wiener_rep`, `remark_s10_wiener_embeddings`, `erratum_lemma_s10_discontinuous_basis`, `dense_span_mixedModeFun`, `mixedPartialSumFun`, `dependsOn_mixedWienerRep_anovaTerm`, `mixedBasis_nfmt_section5_witness` |
| [`IndexSets.lean`](Papers/arxiv_2306_09174/IndexSets.lean) | Section 3.2.1 (Eqs. (3.1)–(3.6), Lemma 3.1, Fig. 1), Eq. (4.2) | `hypercubeFreqSet`, `thinnedFreqSet`, `groupedFreqSet`, `superpositionSet`, `card_groupedFreqSet_superpositionSet_le`, `erratum_lemma_s2_superpositionSet_card`, `groupedFreqSet_nfmt_figure1_witness`, `mixedEvalMatrix` |
| [`GroupedAnova.lean`](Papers/arxiv_2306_09174/GroupedAnova.lean) | Sections 3.1, 3.2.2 (Eq. (3.8)), 3.2.3 (Eq. (3.9)) | `sum_mixedAnovaTerm_eq`, `probVariance_mixedAnovaTerm_of_ne_empty`, `analyticThresholdSet`, `norm_sq_sub_mixedAnovaTrunc_analyticThresholdSet_le`, `exists_leastSquares_coeff`, `leastSquares_coeff_iff_normalEq`, `groupedPolyLp`, `globalSensitivityIndex_groupedPolyLp`, `thresholdTruncSet` |
| [`FastMixedTransform.lean`](Papers/arxiv_2306_09174/FastMixedTransform.lean) | Sections 4.1–4.2 (Theorem 4.1, Eqs. (4.3), (4.4), (4.9), (4.10), (4.11), (4.12), Algs. 1–4) | `sum_unitCosineFun_eq_sum_fourier`, `sum_unitChebyshevFun_eq_sum_fourier`, `nfmt_eval_eq`, `mixedEvalMatrix_eq_nfmt_factorization`, `nfmt_alg1_mulVec`, `nfmt_alg2_transpose_mulVec`, `groupedBlockEval`, `mixedEvalMatrix_groupedFreqSet_conjTranspose_mulVec` |
| [`AnalyticSensitivity.lean`](Papers/arxiv_2306_09174/AnalyticSensitivity.lean) | Sections 5.1, 5.2, Appendix A (setup & 1D coefficients) | `mixedHilbertBasis_repr_L2piMul`, `empiricalMse`, `nfmtF1`, `anovaTerm_nfmtF1Lp_eq_zero`, `nfmtF2`, `dependsOn_nfmtF2`, `gExp1`–`gExp4`, `gCos1`–`gCos3`, `repr_gExp*`, `repr_gCos*` |
| [`AnalyticSensitivityValues.lean`](Papers/arxiv_2306_09174/AnalyticSensitivityValues.lean) | Section 5.2, Appendix A (exact coefficients, variances, & GSIs) | `repr_nfmtF2Lp`, `erratum_appendix_c1_f2_coeff_sign`, `erratum_appendix_c1_f2_coeff_x3_factor`, `norm_sq_nfmtF2Lp`, `probMean_nfmtF2Lp`, `probVariance_nfmtF2Lp`, `probVariance_anovaTerm_nfmtF2_*`, `globalSensitivityIndex_nfmtF2_*` |
| [`ApproximationDecay.lean`](Papers/arxiv_2306_09174/ApproximationDecay.lean) | Section 5.2 decay analysis (lines 989–1000) | `norm_sub_partialSumLp_le`, `nfmtF2Term13`, `norm_repr_nfmtF2Term13_le`, `norm_sq_sub_partialSumLp_nfmtF2Term13_le`, `norm_sq_sub_partialSumLp_nfmtF2Term13_oversampling_le`, `nfmtF2Term3Exp`, `fourier_projection_error_nfmtF2Term3Exp_ge` |

Numerical experiment plots and empirical benchmark tables in Section 5 (cross-validation MSE tables
and boxplots in Sections 5.1–5.2 and the UCI airfoil self-noise dataset benchmark in Section 5.3)
are empirical computational reports; all mathematical definitions, exact test-function identities,
vanishing ANOVA terms of $f_1$, exact analytic sensitivity indices of $f_2$ (Appendix A), and
asymptotic projection-error upper and lower bounds in Section 5.2 are formally proved.

## Formalization Notes

### 1. Missing Continuity & Density Hypotheses in Lemma 2.1 and Remark

- **Source location**: `NFMT.tex`, Section 2.1,
  Lemma 2.1 and following Remark (lines 199–213, `arXiv:2306.09174v2`).
- **Counterexample**: Lemma 2.1 assumes only
  $\sup_{k \in \mathcal{K}} \|\phi_k\|_{L^\infty(\mathbb{D})} < \infty$ for a Hilbert basis
  $(\phi_k)_{k \in \mathcal{K}}$ of $L^2(\mathbb{D}, \omega)$, without requiring each basis element
  $\phi_k$ to admit a continuous representative (nor requiring uniform span density / outer closed
  regularity for the $L^1$-moment characterization of $\mathcal{A}(\mathbb{D}, \omega)$).
  Multiplying the Fourier Hilbert basis on $\mathbb{T} = \mathrm{AddCircle}\ 1$ by the
  discontinuous unimodular step function $s(x) = +1$ on $[0, 1/2)$ and $-1$ on $[1/2, 1)$ produces
  a Hilbert basis `AddCircle.flippedFourierBasis` satisfying $\|\tilde{b}_k\|_{L^\infty} \le 1$
  for every $k \in \mathbb{Z}$ and $\tilde{b}_0 \in \mathcal{A}(\tilde{b})$ with
  $\|\tilde{b}_0\|_{\mathcal{A}(\tilde{b})} = 1$, yet $\tilde{b}_0$ admits no continuous
  almost-everywhere representative.
  Additionally, line 206 contains a codomain notation typo writing
  $C(\mathbb{D}) := \{f : \mathbb{D} \to \mathbb{R} \mid f \text{ continuous}\}$ instead of
  $\mathbb{C}$-valued continuous functions `C(α, ℂ)`.
- **Compiling Lean disproof**:
  - `Papers.arxiv_2306_09174.erratum_lemma_s10_discontinuous_basis` in
    `Papers/arxiv_2306_09174/MixedBasis.lean` (backed by
    `AddCircle.not_exists_continuous_ae_eq_flippedFourierBasis_zero` in
    `PaperLib/Analysis/ProductAnova/WienerSpace.lean`).
- **Sharp repaired theorems**:
  - `Papers.arxiv_2306_09174.lemma_s10_wiener_continuous_rep_bcf` and
    `Papers.arxiv_2306_09174.lemma_s10_wiener_continuous_rep` (requiring uniformly bounded
    continuous representatives `hφ : ∀ k, b k = ContinuousMap.toLp 2 μ ℂ (φ k)` and
    `{M : ℝ} (hM : ∀ k, ‖φ k‖ ≤ M)`).
  - `Papers.arxiv_2306_09174.lemma_s10_l1_wiener_rep` and
    `Papers.arxiv_2306_09174.mixed_wienerFunPred_continuous_rep` (adding
    `[HasOuterApproxClosed α]` and
    `hdense : Dense (Submodule.span ℂ (Set.range φ) : Set C(α, ℂ))`, discharged for the mixed basis
    by `Papers.arxiv_2306_09174.dense_span_mixedModeFun`).
  - `Papers.arxiv_2306_09174.remark_s10_wiener_embeddings`.

---

### 2. Boundary Behavior of the Mixed Chebyshev Weight $\omega^{\mathbf{d}}$

- **Source location**: `NFMT.tex`, Section 2.2,
  Definition 2.2 (lines 221 and 247, `arXiv:2306.09174v2`).
- **Counterexample**: The paper writes the codomain of $\omega^{\mathbf{d}}$ as $(0, \infty)$ on
  $\mathbb{D}^{\mathbf{d}}$, whereas any algebraic coordinate factor $(\pi \sqrt{x_j - x_j^2})^{-1}$
  has a vanishing denominator at $x_j \in \{0, 1\}$, so no real number $y$ satisfies
  $y \cdot \pi \sqrt{x_j - x_j^2} = 1$ at the endpoints.
- **Compiling Lean disproof**:
  - `Papers.arxiv_2306_09174.erratum_d1_chebyshev_weight_boundary` in
    `Papers/arxiv_2306_09174/Defs.lean` proves that no real `y` satisfies
    `y * (π √(x - x²)) = 1` at `x ∈ {0, 1}` and records the totalized boundary behavior of
    `unitChebyshevWeightReal` and `mixedWeightReal ![.alg]`.
- **Sharp repaired theorems / guards**:
  - `Papers.arxiv_2306_09174.mixedWeightReal` is measurable (`measurable_mixedWeightReal`),
    everywhere nonnegative (`mixedWeightReal_nonneg`), strictly positive at every interior point
    (`Papers.arxiv_2306_09174.mixedWeightReal_pos`), and strictly positive
    `mixedRefMeasure`-almost everywhere (`Papers.arxiv_2306_09174.ae_pos_mixedWeightReal`),
    defining the exact probability density
    `Papers.arxiv_2306_09174.mixedMeasure_eq_withDensity`.

---

### 3. Empty-Subset Variance and Threshold Truncation in Section 3.1 & Section 3.2.3

- **Source location**: `NFMT.tex`, Section 3.1
  (lines 284 and 294) and Section 3.2.3 (line 521, `arXiv:2306.09174v2`).
- **Counterexample**:
  1. Line 284 states
     $\sigma^2(f_{\mathbf{u}}) = \sum_{\mathrm{supp}\,\mathbf{k} = \mathbf{u}} |c_{\mathbf{k}}^{\mathbf{d}}(f_{\mathbf{u}})|^2 = \|f_{\mathbf{u}}\|_{L^2}^2$
     without excluding $\mathbf{u} = \emptyset$. For any function with nonzero mean
     $c_{\mathbf{0}}^{\mathbf{d}}(f) \neq 0$ (e.g., $f = 1$), $\sigma^2(f_\emptyset) = 0$ whereas
     $\|f_\emptyset\|_{L^2}^2 = |c_{\mathbf{0}}^{\mathbf{d}}(f)|^2 > 0$.
  2. Line 294 sets $U = \{\mathbf{u} \subset [d] \mid \rho(\mathbf{u}, f) > \theta\}$ for
     $\theta \in [0, 1)$. Because $\rho(\emptyset, f) = 0 \le \theta$, $\emptyset \notin U$, so
     $T_U f$ omits the constant mean term $f_\emptyset$ and $\|f - T_U f\|_{L^2}^2$ retains
     $|c_{\mathbf{0}}^{\mathbf{d}}(f)|^2$.
  3. Line 521 writes the approximated polynomial GSI ratio
     $\rho(\mathbf{u}, f^{\mathbf{d}}) = (\sum_{\mathbf{k} \in \tilde{\mathcal{I}}_{\mathbf{N}^\mathbf{u}}^{\mathbf{d}}} |\hat{f}_{\mathbf{k}}^{\mathbf{d}}|^2) / (\sum_{\mathbf{k} \in \mathcal{I}(U_{d_s}) \setminus \{\mathbf{0}\}} |\hat{f}_{\mathbf{k}}^{\mathbf{d}}|^2)$
     for all $\mathbf{u} \in U_{d_s}$. At $\mathbf{u} = \emptyset$ with
     $\mathbf{N}^\emptyset = \mathbf{0}$, $\tilde{\mathcal{I}}_{\mathbf{0}}^{\mathbf{d}} = \{\mathbf{0}\}$,
     so the right-hand side equals $|\hat{f}_{\mathbf{0}}^{\mathbf{d}}|^2 / \sigma^2(f^{\mathbf{d}}) \neq 0$
     whenever $\hat{f}_{\mathbf{0}}^{\mathbf{d}} \neq 0$, whereas $\rho(\emptyset, f^{\mathbf{d}}) = 0$.
- **Compiling Lean disproofs**:
  - `Papers.arxiv_2306_09174.erratum_sec31_anovaTerm_empty_variance` (`0` vs `1` on `![.exp]`
    with $f = 1$).
  - `Papers.arxiv_2306_09174.erratum_sec31_analyticThresholdSet_empty_omitted` (`1` vs `0` for
    `θ = 0`).
  - `Papers.arxiv_2306_09174.erratum_sec323_poly_gsi_empty` (`0` vs `1 / 3` on `![.exp]` with
    `U = {∅, {0}}`, bandwidth `4` on `{0}`, and constant coefficients `1`).
  (All in `Papers/arxiv_2306_09174/GroupedAnova.lean`.)
- **Sharp repaired theorems**:
  - `Papers.arxiv_2306_09174.probVariance_mixedAnovaTerm_empty` (`= 0`) and
    `Papers.arxiv_2306_09174.probVariance_mixedAnovaTerm_of_ne_empty` (`u ≠ ∅`).
  - `Papers.arxiv_2306_09174.norm_sq_sub_mixedAnovaTrunc_analyticThresholdSet_le` (exact
    `|c₀(f)|²` term),
    `Papers.arxiv_2306_09174.norm_sq_sub_mixedAnovaTrunc_analyticThresholdSet_le_of_probMean_eq_zero`,
    and
    `Papers.arxiv_2306_09174.norm_sq_sub_mixedAnovaTrunc_insert_empty_analyticThresholdSet_le`.
  - `Papers.arxiv_2306_09174.globalSensitivityIndex_groupedPolyLp` (guarded by `hu : u ≠ ∅`).

---

### 4. Dropped $i = 0$ Summand in the Proof of Lemma 3.1

- **Source location**: `NFMT.tex`, Section 3.2.1,
  proof of Lemma 3.1 (line 360, `arXiv:2306.09174v2`).
- **Counterexample**: The proof asserts
  $|U_{d_s}| \le \sum_{i=1}^{d_s} \binom{d}{i} \le d_s d^{d_s}$, omitting the $i = 0$ ($\emptyset$)
  term from $U_{d_s} = \{\mathbf{u} \subseteq [d] : |\mathbf{u}| \le d_s\}$ (line 344). For
  $d_s = 1$ and $d = 2$, $|U_1| = \binom{2}{0} + \binom{2}{1} = 3 > 1 \cdot 2^1 = 2$.
- **Compiling Lean disproof**:
  - `Papers.arxiv_2306_09174.erratum_lemma_s2_superpositionSet_card` in
    `Papers/arxiv_2306_09174/IndexSets.lean`
    (`(superpositionSet (Fin 2) 1).card = 3 ∧ ¬ (3 ≤ 1 * 2 ^ 1)`).
- **Sharp repaired theorems**:
  - `Papers.arxiv_2306_09174.card_superpositionSet_le` (holds for $2 \le d_s$, $2 d_s \le d$
    because $d_s! \ge 2$ absorbs the $i = 0$ term).
  - `Papers.arxiv_2306_09174.card_groupedFreqSet_superpositionSet_le` (the stated conclusion of
    Lemma 3.1, $|\mathcal{I}(U_{d_s})| \le d_s (d N_{\max})^{d_s}$, remains valid for
    all $d_s \ge 1$, $2 d_s \le d$, verified for $d_s = 1$ via $1 + d(N_{\max} - 1) \le d N_{\max}$).

---

### 5. Matrix Factorization (4.9) and Algorithm 2 (Eq. (4.10)) Index/Order Errors

- **Source location**: `NFMT.tex`, Section 4.1,
  Remark defining Eq. (4.9) (lines 629–640) and Algorithm 2 (Eq. (4.10), lines 665–675,
  `arXiv:2306.09174v2`).
- **Counterexample**:
  1. The remark defining Eq. (4.9) subscripts the diagonal weight matrix $\mathbf{D}$ by
     $\mathbf{k} \in \mathcal{I}_\mathbf{N}^{\mathbf{d}}$ (even though the $-N_j/2$ Nyquist
     zeroing branch never occurs in $\mathcal{I}_\mathbf{N}^{\mathbf{d}}$) and writes
     $\mathbf{\Phi}(\mathcal{X}, \mathcal{I}_\mathbf{N}^{\mathbf{d}}) = \mathbf{A} \mathbf{\Pi}^\top \mathbf{P}^\top \mathbf{D}$.
     Applying diagonal weights on $\mathcal{I}_\mathbf{N}^{\mathbf{d}}$ after pullback fails to
     zero out $l_j = -N_j/2$ (which maps via $s_j(-N_j/2) = 0$ to $k_j = 0$ with weight $1$
     instead of $0$). For $d = 1$, $\mathbf{d} = (\cos)$, $\mathbf{N} = (4)$, $x = 0$, the $(0, 0)$
     entry evaluates to $2 \neq 1 = \phi_0^{\cos}(0)$.
  2. Algorithm 2 (line 670) checks $k_j = 0$ and $k_j = -N_j/2$ inside the sum over
     $\mathbf{l} \in \mathcal{I}_\mathbf{N}^{\expbf}$ with $\mathbf{s}(\mathbf{l}) = \mathbf{k}$,
     instead of evaluating the weight at $l_j$. At $\mathbf{k} = \mathbf{0}$ for
     $\mathbf{d} = (\cos)$, $\mathbf{N} = (4)$, $g = (1)$ at $x = 0$, both $l = -2$ and $l = 0$
     receive weight $1$, giving $2 \neq 1 = (\mathbf{\Phi}^\top g)_0$.
- **Compiling Lean disproofs**:
  - `Papers.arxiv_2306_09174.erratum_eq3_diag_before_proj_fails` and
    `Papers.arxiv_2306_09174.erratum_alg2_weight_at_k_fails` in
    `Papers/arxiv_2306_09174/FastMixedTransform.lean`.
- **Sharp repaired theorems**:
  - `Papers.arxiv_2306_09174.mixedEvalMatrix_eq_nfmt_factorization`
    (`Φ = A * D_exp * P_exp * Πᵀ = A * D_exp * P_s`, with `D_exp` on `hypercubeFreqSet .exp N`
    applied *after* pullback / *before* adjoint summation),
    `Papers.arxiv_2306_09174.nfmt_alg1_mulVec`,
    `Papers.arxiv_2306_09174.nfmt_alg2_transpose_mulVec`, and
    `Papers.arxiv_2306_09174.nfmt_alg2_conjTranspose_mulVec`.

---

### 6. Appendix A Mixed Coefficients of $f_2$ and Section 5.2 Decay Typos

- **Source location**: `NFMT.tex`, Appendix A
  (lines 1183, 1191, 1198, 1209–1210, 1236–1237, 1239, 1246) and Section 5.2
  (lines 989, 995–996, 1022, `arXiv:2306.09174v2`).
- **Counterexample**:
  1. Lines 1236–1237 write
     $c_{(\pm 1, 0, 0, 0)}^{\mathbf{d}_2}(f_2) = -\frac{1}{\pi^2} \mp \frac{5}{12}\mathrm{i}$.
     Since $4 c(h_1) - 4 c(h_2) + c(h_3)$ comes from
     $\int_0^1 (2x_1 - 1)^2 e^{-2\pi \mathrm{i} k_1 x_1}\,dx_1 \int_0^1 x_3\,dx_3 = \frac{2}{\pi^2 k_1^2} \cdot \frac{1}{2} = +\frac{1}{\pi^2 k_1^2}$,
     the real part at $k_1 = \pm 1$ is $+\frac{1}{\pi^2}$ (not $-\frac{1}{\pi^2}$). (Squaring
     $|c_{\mathbf{k}}|^2$ for $\sigma^2(f_{\{1\}})$ leaves the variances and GSIs unaffected.)
  2. Line 1239 writes
     $c_{(0, 0, k_3, 0)}^{\mathbf{d}_2}(f_2) = \sqrt{2}\frac{(-1)^{k_3} - 1}{\pi^2 k_3^2} + \sqrt{2}\frac{(-1)^{k_3} e - 1}{\pi^2 k_3^2 + 1}$,
     omitting the factor $\frac{1}{3} = \int_0^1 (2x_1 - 1)^2\,dx_1$ on the first term. (Using
     Parseval subtraction preserves the exact value of $\sigma^2(f_{\{3\}})$ in line 1254.)
  3. Lines 989 and 1022 write $M^{-3/2} \log(M)^{-3/2}$ instead of $M^{-3/2} \log(M)^{3/2}$
     (line 999), and lines 995–996 omit the symmetric strip $k_1 \ge N+1, 1 \le k_2 \le N$ and the
     exponent $2$ on $(\sum_{k=N+1}^\infty k^{-4})^2$.
- **Compiling Lean disproofs**:
  - `Papers.arxiv_2306_09174.erratum_appendix_c1_f2_coeff_sign` and
    `Papers.arxiv_2306_09174.erratum_appendix_c1_f2_coeff_x3_factor` in
    `Papers/arxiv_2306_09174/AnalyticSensitivityValues.lean`.
- **Sharp repaired theorems**:
  - `Papers.arxiv_2306_09174.repr_nfmtF2Lp`, `Papers.arxiv_2306_09174.norm_sq_nfmtF2Lp`,
    `Papers.arxiv_2306_09174.probVariance_nfmtF2Lp`,
    `Papers.arxiv_2306_09174.probVariance_anovaTerm_nfmtF2_*`,
    `Papers.arxiv_2306_09174.globalSensitivityIndex_nfmtF2_*` in
    `AnalyticSensitivityValues.lean`.
  - `Papers.arxiv_2306_09174.norm_sq_sub_partialSumLp_nfmtF2Term13_le` and
    `Papers.arxiv_2306_09174.norm_sq_sub_partialSumLp_nfmtF2Term13_oversampling_le` in
    `ApproximationDecay.lean`.

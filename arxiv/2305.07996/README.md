# Successive Affine Learning for Deep Neural Networks

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yuesheng Xu, *"Successive Affine Learning for Deep Neural Networks"* (`arXiv:2305.07996v2`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Successive Affine Learning for Deep Neural Networks*
- **Author(s)**: Yuesheng Xu
- **Copyright**: Copyright © 2023 Yuesheng Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07996 (`arXiv:2305.07996v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Summary

All definitions, propositions, lemmas, and theorems are formalized inside `namespace Papers.arxiv_2305_07996` on canonical Mathlib carriers (`EuclideanSpace ℝ (Fin d)`, `Matrix (Fin m) (Fin n) ℝ`, `MeasureTheory.Lp (Euclid t) 2 (volume.restrict 𝔻)`, and `Submodule.starProjection`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms:

- **Section 2 (`Papers/arxiv_2305_07996/Defs.lean`)**:
  - Componentwise activation maps (`vecAct`), affine layers (`affineMap`), consecutive compositions (`consecutiveComp`), closed-form and recursive $(n + 1)$-layer deep neural networks (`dnnHiddenLayer`, `dnnEval`, `dnnRec`, and their equivalence `dnnEval_eq_dnnRec`).
  - Vector-valued Hilbert space $L_2(\mathbb{D}, \mathbb{R}^t)$ (`DomainL2`) with coordinatewise inner product and norm identities (`inner_domainL2_eq_sum_integral`, `norm_sq_domainL2_eq_sum_integral`), discrete and continuous single-grade least-squares objectives (`discreteSingleGradeObj`, `contSingleGradeObj`, `dnnHypothesisSet`), and the $l$-grade multi-grade deep learning (MGDL) model (`MGDLGradeStep`, `mgdlApproxSet`, `mgdlSuperposition`, `mgdl_error_telescoping`).
- **Sections 3 & 4 (`Papers/arxiv_2305_07996/AveragePooling.lean`)**:
  - Average pooling operator $\mathcal{P}_\mu : \mathbb{R}^{d+\mu} \to \mathbb{R}^d$ (`avgPool`, `avgPoolMatrix`, `avgPoolTo`), explicit backward-substitution right inverse (`avgPoolRightInv`, `avgPool_rightInverse`), surjectivity (`avgPool_surjective`), full row rank (`rank_avgPoolMatrix`), and reduction to the identity at $\mu = 0$ (`avgPool_zero`, `avgPoolTo_self`).
  - Local boundedness equivalence (`IsLocallyBoundedReal`, `isLocallyBoundedReal_iff_forall_isBounded`), Successive Affine Learning (SAL) with average pooling (`salHidden`, `salAtom`, `salPoolSubspace`, `IsSALSequence`), unconditional existence of $L_2$-optimal grade parameter sequences via finite-dimensional orthogonal projection (`exists_sal_step_minimizer`, `canonicalSALParams_isSALSequence`, `exists_salSequence_extending_grade1`), and square-matrix SAL equivalence (`IsSquareSALSequence`, `isSquareSALSequence_iff_isSALSequence`).
- **Sections 3 & 5 (`Papers/arxiv_2305_07996/Analysis.lean`)**:
  - Sample-indexed discrete square-matrix SAL model (`discreteSALOptError`, `discreteSALObj`, `IsDiscreteSALSequence`, `exists_discreteSAL_step_minimizer`, `discreteSAL_residual_antitone`, `discreteSALSequence_nondegenerate_witness`) and the $1 + l$ hybrid MGDL--SAL model stacking $t \times t$ SAL layers atop an initial shallow network (`hybridSALHidden`, `IsHybridMGDLAndSAL`, `exists_hybrid_sal_continuation`, `hybridMGDLAndSAL_nondegenerate_witness`).
  - Unrolled DNN expansion (`salHidden_eq_dnnHiddenLayer`, `salGradeFnPt_succ_eq_dnnHiddenLayer`, `sal_representation_pt`, `sal_representation_lp`, `sal_representation_ae`).
  - Square-integrability of hidden features and linear subspace structure (`salHiddenLp`, `lemma_cNk_in_L2`).
  - Orthogonal projection characterization (`salGradeFnLp_eq_starProjection`, `inner_salOptErrorLp_succ_salGradeFnLp_eq_zero`), Pythagorean step identity, monotone non-increase and convergence of optimal error norms, strict decrease for nonzero increments, and constancy when $\mathcal{N}_k^P = \mathbf{0}$ (`sal_pythagorean_step`, `sal_gradeFn_eq_zero_iff_norm_optError_eq`, `sal_norm_optError_succ_le`, `sal_exists_limit_norm_optError`, `sal_gradeFn_eq_zero_or_norm_optError_lt`, `sal_norm_optError_eq_of_hidden_eq_zero`, `theorem_error_pooling`).
  - Finite-grade Pythagorean energy identity, Bessel summability, Parseval's identity, and $L_2$-convergent series expansion (`sal_k_term_pythagorean`, `sal_summable_norm_sq_gradeFn`, `sal_parseval_identity`, `sal_tendsto_sum_gradeFn`, `theorem_error_pooling3`).
  - Finite-grade termination or strict norm decrease across all grades for SAL without pooling when $\sigma(0) = 0$ (`sal_square_terminates_of_gradeFn_eq_zero`, `theorem_error_pooling2`, `shiftedAct`, `shiftedAct_zero`).
  - Compiling counterexamples for the two source statement discrepancies (`erratum_gradeFn_not_mutually_orthogonal`, `erratum_hidden_not_in_L2_on_unbounded_domain`).
- **Sections 6 & 7 (`Papers/arxiv_2305_07996/Smoothing.lean`)**:
  - 1D and tensor-product Gaussian kernels (`gaussianKernel`, `scaledGaussianKernel`, `tensorGaussianKernel`), $C^\infty$ smoothness (`contDiff_gaussianKernel`, `contDiff_scaledGaussianKernel`, `contDiff_tensorGaussianKernel`), differentiability of 1D Gaussian convolution (`differentiable_gaussianSmooth1D`), 1D Lebesgue-point, continuity-point, and almost-everywhere approximate identity convergence (`gaussianSmooth1D_tendsto_of_lebesguePoint`, `gaussianSmooth1D_tendsto_of_continuousAt`, `gaussianSmooth1D_ae_tendsto`), and discrete local Gaussian smoothing quadrature convergence (`discreteLocalSmooth`, `discreteLocalSmooth_tendsto_integral`).
  - Multivariate Gaussian smoothing (`multivarGaussianSmooth`, `salSmoothedGradeFn`, `salSmoothedOptError`), sequential smoothed SAL optimality and existence (`IsSmoothedSALSequence`, `exists_smoothedSALSequence`, `smoothedSALSequence_nondegenerate_witness`), smoothed SAL subspaces (`smoothedFeatureHidden`, `smoothedSubspace`), and Tikhonov regularization for both the induced $L_2$ norm and arbitrary Hilbert norms on finite-dimensional subspaces (`tikhonovRegObj`, `exists_unique_tikhonov_minimizer`, `tikhonov_minimizer_eq_smul_starProjection`, `generalTikhonovRegObj`, `exists_unique_general_tikhonov_minimizer`). (Note: in Section 6, the matrix space in $\mathbb{H}_{i,\tau}$ has a typographical row-index slip $\mathbb{R}^{m_1 \times m_{i-1}}$ for $\mathbb{R}^{m_i \times m_{i-1}}$, formalized with `Matrix (Fin (m (k + 1))) (Fin (m k)) ℝ`.)
  - Optimal linear combinations of activation functions (`combinedAct`, `actComboAtom`, `actComboAtom_eq_sum`, `actComboSubspace`, `exists_optimal_activation_combo`, `optimal_activation_combo_inner_eq_zero`, `salOptimalActHidden`, `salOptimalActPoolErr`).
- **Section 8 (`Papers/arxiv_2305_07996/Examples.lean`)**:
  - Relative squared error metric (`relativeSquaredError`, `relativeSquaredError_eq_zero_iff`), definitions and mathematical properties of the two Section 8 benchmark target functions (`benchNonDiffFn`, `benchNonDiffFn_not_differentiableAt`, `benchNonDiffFn_not_differentiableOn`, `benchOscillatoryFn`, `memLp_benchOscillatoryFn`), and concrete non-degenerate witnesses (`mgdlGradeStep_nondegenerate_witness`, multi-grade active witnesses `salSequence_with_pooling_witness` and `squareSALSequence_witness` on the nonlinear 2D target $\mathbf{f}(x_1, x_2) = (x_1^2, x_2^2)$ on $[0, 1]^2$ with $\sigma(z) = z^2$, and the convergent pooling witness `salSequence_convergent_witness` witnessing $\|\mathbf{e}_k^{P*}\| \to 0$). Section 8's empirical HPC timing and relative squared error tables (Tables I--VII) are numerical experiment logs rather than mathematical theorems and are not formalized.

## Module Map

- [`Papers/arxiv_2305_07996/`](Papers/arxiv_2305_07996/) — Umbrella export module importing `Defs`, `AveragePooling`, `Analysis`, `Smoothing`, and `Examples`.
- [`Papers/arxiv_2305_07996/Defs.lean`](Papers/arxiv_2305_07996/Defs.lean) — Section 2: DNNs, $L_2(\mathbb{D}, \mathbb{R}^t)$, and single-grade and multi-grade deep learning models.
- [`Papers/arxiv_2305_07996/AveragePooling.lean`](Papers/arxiv_2305_07996/AveragePooling.lean) — Sections 3 & 4: Average pooling operator $\mathcal{P}_\mu$ and SAL sequence foundations.
- [`Papers/arxiv_2305_07996/Analysis.lean`](Papers/arxiv_2305_07996/Analysis.lean) — Sections 3 & 5: Discrete SAL, $1 + l$ hybrid MGDL--SAL model, unrolled DNN representation, Pythagorean/Parseval/termination theorems, and errata counterexamples.
- [`Papers/arxiv_2305_07996/Smoothing.lean`](Papers/arxiv_2305_07996/Smoothing.lean) — Sections 6 & 7: Gaussian approximate identity, discrete local smoothing, smoothed SAL, Tikhonov regularization, and optimal activation combinations.
- [`Papers/arxiv_2305_07996/Examples.lean`](Papers/arxiv_2305_07996/Examples.lean) — Section 8: Evaluation metric, benchmark target functions, and non-degenerate multivariate SAL witnesses.
- [Formalization Notes](#formalization-notes) — Statement discrepancies in `arXiv:2305.07996v2` with counterexamples and repairs.

## Formalization Notes

This section records two mathematical statement discrepancies identified while formalizing Yuesheng Xu, *"Successive Affine Learning for Deep Neural Networks"* (`arXiv:2305.07996v2`). Both discrepancies are accompanied by compiling Lean counterexamples on standard $L_2(\mathbb{D}, \mathbb{R}^t)$ carriers in [`Papers/arxiv_2305_07996/Analysis.lean`](Papers/arxiv_2305_07996/Analysis.lean) and sharp repaired theorems proved under standard Lean axioms.

---

### 1. Non-Orthogonality of Distinct-Grade Approximations $\mathbf{f}_i^P$

- **Source location**: `arXiv:2305.07996v2`, Section 4, commentary immediately following eq. (4.13) (see also the informal remarks in Section 3 and Section 9).
- **Statement in source**: Following the expansion
  $$\mathbf{f} = \sum_{i=1}^{k+1} \mathbf{f}_i^P + \mathbf{e}_{k+1}^{P*},$$
  the text states that *"$\mathbf{f}_i$, $i=1,2,\dots,K+1$ and $\mathbf{e}_{k+1}^{P*}$ are mutually orthogonal."*
- **Mathematical discrepancy**: At grade $k + 1$, $\mathbf{f}_{k+1}^P$ is the $L_2(\mathbb{D}, \mathbb{R}^t)$-orthogonal projection of the previous residual $\mathbf{e}_k^{P*}$ onto the linear subspace
  $$\mathcal{A}_{k+1}^P := \mathrm{span}\bigl\{\mathcal{P}_{\mu_{k+1}}(\mathbf{W}\mathcal{N}_k^P(\cdot) + \mathbf{b}) : \mathbf{W} \in \mathbb{R}^{m_{k+1} \times m_k},\ \mathbf{b} \in \mathbb{R}^{m_{k+1}}\bigr\}.$$
  This implies $\langle \mathbf{e}_{k+1}^{P*}, \mathbf{f}_{k+1}^P \rangle = 0$ and the one-step Pythagorean identity $\|\mathbf{e}_k^{P*}\|^2 = \|\mathbf{e}_{k+1}^{P*}\|^2 + \|\mathbf{f}_{k+1}^P\|^2$. However, $\mathcal{A}_{k+1}^P$ is not orthogonal to earlier subspaces $\mathcal{A}_i^P$ ($i \le k$) — in particular, every $\mathcal{A}_r^P$ contains all constant vectors in $\mathbb{R}^t$ (taking $\mathbf{W} = \mathbf{0}$) — so distinct-grade increments $\mathbf{f}_i^P$ and $\mathbf{f}_j^P$ ($i \ne j$) need not be orthogonal in $L_2(\mathbb{D}, \mathbb{R}^t)$.
- **Compiling Lean counterexample**: `Papers.arxiv_2305_07996.erratum_gradeFn_not_mutually_orthogonal` in [`Papers/arxiv_2305_07996/Analysis.lean`](Papers/arxiv_2305_07996/Analysis.lean) constructs an optimal SAL sequence (`IsSALSequence`) with $s = t = 1$, $\mathbb{D} = [0, 1]$, smooth polynomial activation $\sigma(z) = z^2$, and quadratic target $f(x) = x^2$. The first two grade approximations are
  $$f_1(x) = x - \frac{1}{6}, \qquad f_2(x) = \frac{3}{23}\left(\left(x - \frac{1}{6}\right)^2 - \frac{7}{36}\right),$$
  which satisfy $\langle f_1, f_2 \rangle_{L_2([0,1])} = \frac{1}{138} \ne 0$.
- **Sharp repaired form**: Orthogonality holds between the $(k + 1)$-st residual $\mathbf{e}_{k+1}^{P*}$ and the $(k + 1)$-st increment $\mathbf{f}_{k+1}^P$ (`inner_salOptErrorLp_succ_salGradeFnLp_eq_zero`), which is the exact property needed for the single-step Pythagorean identity `sal_pythagorean_step` (Theorem 5.3(i), eq. (5.8)), the finite-grade Pythagorean identity `sal_k_term_pythagorean` (Theorem 5.4), and Parseval's identity `sal_parseval_identity` (Theorem 5.4).

---

### 2. Domain Boundedness Hypothesis in Lemma 5.2

- **Source location**: `arXiv:2305.07996v2`, Section 5, Lemma 5.2 (statement and proof).
- **Statement in source**:
  > *"Let $\mathbf{f} \in L_2(\mathbb{D}, \mathbb{R}^t)$ and $\mathcal{N}_k^P$ be generated from $\mathbf{f}$ by the SAL model with the average pooling operator. If $\sigma : \mathbb{R} \to \mathbb{R}$ is bounded on any bounded set $\mathbb{D} \subset \mathbb{R}$, then (i) $\mathcal{N}_k^P \in L_2(\mathbb{D}, \mathbb{R}^{m_k})$; (ii) $\mathcal{A}_k^P$ is a linear subspace of $L_2(\mathbb{D}, \mathbb{R}^t)$."*
- **Mathematical discrepancy**: In Section 2, $\mathbb{D} \subseteq \mathbb{R}^s$ is an arbitrary domain, and in Section 3 the paper explicitly sets $\mathbb{D} := \mathbb{R}^s$. Requiring only that $\sigma : \mathbb{R} \to \mathbb{R}$ is bounded on bounded subsets of $\mathbb{R}$ (even when $\sigma$ is continuous) does not imply $\mathcal{N}_k^P \in L_2(\mathbb{D}, \mathbb{R}^{m_k})$ or $\mathcal{A}_k^P \subseteq L_2(\mathbb{D}, \mathbb{R}^t)$ when $\mathbb{D} \subseteq \mathbb{R}^s$ is unbounded with infinite Lebesgue measure. In addition, the norm-squared estimate in the proof of Lemma 5.2 bounds $\int_{\mathbb{D}} \|\mathcal{N}_k^P(\mathbf{x})\|_{\ell_2}^2 \, d\mathbf{x}$ by $L\,\mathrm{meas}(\tilde{\mathbb{D}})$ rather than $L^2\,\mathrm{meas}(\mathbb{D})$.
- **Compiling Lean counterexample**: `Papers.arxiv_2305_07996.erratum_hidden_not_in_L2_on_unbounded_domain` in [`Papers/arxiv_2305_07996/Analysis.lean`](Papers/arxiv_2305_07996/Analysis.lean) takes $s = t = 1$, $\mathbb{D} = \mathbb{R}$ (unbounded, infinite measure), continuous locally bounded activation $\sigma(z) \equiv 1$, and zero target $f = 0 \in L_2(\mathbb{R}, \mathbb{R})$. It proves that $(\mathbf{W}_1^*, \mathbf{b}_1^*) = (\mathbf{0}, \mathbf{0})$ is the unique global Grade-1 SAL minimizer on $\mathbb{R}$, yet $\mathcal{N}_1^P(x) = \sigma(0) = 1 \notin L_2(\mathbb{R}, \mathbb{R})$ (disproving (i)) and the Grade-2 atom $1 \cdot \mathcal{N}_1^P(x) + 0 = 1 \notin L_2(\mathbb{R}, \mathbb{R})$ (disproving (ii)).
- **Sharp repaired form**: `lemma_cNk_in_L2` (and `memLp_salHidden` in [`Papers/arxiv_2305_07996/AveragePooling.lean`](Papers/arxiv_2305_07996/AveragePooling.lean)) establishes both conclusions under the bounded-domain hypothesis `Bornology.IsBounded 𝔻` together with the local boundedness condition `IsLocallyBoundedReal σ` (proved equivalent to boundedness on every bounded subset of $\mathbb{R}$ in `isLocallyBoundedReal_iff_forall_isBounded`) and the standard standing Borel measurability hypotheses (`MeasurableSet 𝔻`, `Measurable σ`). Because the proofs of the Section 5 $L_2(\mathbb{D}, \mathbb{R}^t)$ theorems (`sal_representation_lp`, `sal_representation_ae`, `theorem_error_pooling`, `theorem_error_pooling3`, and `theorem_error_pooling2`) invoke Lemma 5.2 to ensure $\mathcal{A}_k^P \subseteq L_2(\mathbb{D}, \mathbb{R}^t)$ and $\mathbf{f}_k^P, \mathbf{e}_k^{P*} \in L_2(\mathbb{D}, \mathbb{R}^t)$, those $L_2$ statements carry the same four standing hypotheses (`sal_representation_pt` holds pointwise with no domain or activation assumptions).

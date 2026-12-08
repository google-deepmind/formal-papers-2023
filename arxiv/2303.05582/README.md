# Generalization Analysis of an Unfolding Network for Analysis-Based Compressed Sensing

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, unrolling identities, Lipschitz perturbation
bounds, covering-number and chaining estimates, and PAC Rademacher generalization error bounds in
**Vicky Kouni and Yannis Panagakis**, *"Generalization analysis of an unfolding network for
analysis-based Compressed Sensing"*, `arXiv:2303.05582v3`.

All mathematical results in this directory are proved under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero additional megatheorem axioms or open-conjecture
hypotheses. Numerical experiments on synthetic Gaussian vectors and MNIST images reported in
Section 4 of the source manuscript are empirical benchmarks rather than mathematical
theorems and lie outside the scope of the Lean formalization. Statement discrepancies in compiled
formulas of `arXiv:2303.05582v3` are documented with compiling counterexamples in
`## Formalization Notes`.

## Formalization Notes

The notes below record statement discrepancies observed in the compiled LaTeX source
`elsarticle_template_num_names.tex` (`arXiv:2303.05582v3`, Vicky
Kouni and Yannis Panagakis, *"Generalization analysis of an unfolding network for analysis-based
Compressed Sensing"*), together with the corresponding formulations and compiling counterexamples
in [`SourceCounterexamples.lean`](Papers/arxiv_2303_05582/SourceCounterexamples.lean).

### 1. Theorem 3.5 (line 363; Eq. (33), line 366): $\log(4\delta)$ vs. $\log(4/\delta)$

- **Compiled source (`elsarticle_template_num_names.tex`, lines 363–368)**: Theorem 3.5 cites
  Shalev-Shwartz and Ben-David (*Understanding Machine Learning: From Theory to Algorithms*, 2014,
  Theorem 26.5) for a bounded loss $|\ell(h, z)| \le c$ and $\delta \in (0, 1)$, printing the
  confidence term
  $$4c\sqrt{\frac{2\log(4\delta)}{s}}.$$
- **Note**: For $\delta \in (0, 1/4)$, $4\delta < 1$ so $\log(4\delta) < 0$, whereas both
  Theorem 26.5 of Shalev-Shwartz and Ben-David and the paper's own downstream Theorems 3.14
  (line 579) and 3.15 (line 605) use
  $\log(4/\delta)$. Under the singleton class $\mathcal{H} = \{u\}$ with globally bounded loss
  $\ell(u, z) = \max(0, \min(1, (z + 1)/2)) \in [0, 1]$ ($|\ell(u, z)| \le 1$ for all
  $z \in \mathbb{R}$, $c = 1$), symmetric Rademacher distribution
  $\mathcal{D} = \frac{1}{2}\delta_{-1} + \frac{1}{2}\delta_{1}$, $s = 1$, and $\delta = 1/8$,
  the empirical Rademacher complexity vanishes and $\log(4\delta) = -\log 2 < 0$, so the event
  $\mathcal{L}(u) \le \hat{\mathcal{L}}_{\mathrm{train}}(u)$ holds with probability
  $1/2 < 7/8 = 1 - \delta$.
- **Counterexample and formalization**: Verified in
  `Papers.arxiv_2303_05582.counterexample_thm_radem_log_four_mul_delta`. Formalized with
  `Real.log (4 / δ)` for `0 < δ ≤ 1` in `Papers.arxiv_2303_05582.thm_radem` and
  `Papers.arxiv_2303_05582.thm_radem_mse_ae` ([`RademacherComplexity.lean`](Papers/arxiv_2303_05582/RademacherComplexity.lean)).

### 2. Proposition 3.9 (lines 424–443; Eq. (44)): Inverse Bound $q$ for $R = A^\top A + \rho \Phi^\top \Phi$

- **Compiled source (`elsarticle_template_num_names.tex`, lines 312–314, 424–430, 438–443)**:
  Proposition 3.9 bounds $\|(A^\top A + \rho \Phi^\top \Phi)^{-1}\|_{2\to 2}$ by invoking Lemma 3.7
  (line 408) on $\rho S + A^\top A$ ($S = \Phi^\top \Phi$) under Assumption 3.2
  ($\rho \|S^{-1}\|_{2\to 2} \|A\|_{2\to 2} < 1$) and writes
  $$\|(A^\top A + \rho S)^{-1}\|_{2\to 2} \le \frac{\rho \|S^{-1}\|_{2\to 2}}{1 - \rho \|S^{-1}\|_{2\to 2} \|A^\top A\|_{2\to 2}} = \frac{\rho}{\alpha - \rho \|A^\top A\|_{2\to 2}} := q.$$
- **Note**: Because $(\rho S)^{-1} = \rho^{-1} S^{-1}$ rather than $\rho S^{-1}$, the factor
  $\rho > 0$ appears in the numerator instead of the denominator. Moreover, Assumption 3.2 bounds
  $\rho \|S^{-1}\|_{2\to 2} \|A\|_{2\to 2} < 1$ rather than
  $\rho^{-1} \|S^{-1}\|_{2\to 2} \|A^\top A\|_{2\to 2} < 1$. In the standing compressed-sensing
  regime $m = 1 < n = 2 < N = 3$, taking the redundant non-tight frame
  $\Phi = \bigl[\begin{smallmatrix} 1 & 0 \\ 0 & 1 \\ 1 & 0 \end{smallmatrix}\bigr]$
  ($S = \mathrm{diag}(2, 1)$, $\alpha = 1$, $\beta = 2$),
  $A = [\tfrac{3}{2}\;\; 0] \ne 0$ ($\|A\|_{2\to 2} = \tfrac{3}{2}$,
  $\|A^\top A\|_{2\to 2} = \tfrac{9}{4}$), and $\rho = \tfrac{1}{2} > 0$, both Assumption 3.1
  ($S$ invertible) and Assumption 3.2 ($\rho \|S^{-1}\|_{2\to 2} \|A\|_{2\to 2} = \tfrac{3}{4} < 1$)
  hold, yet the printed formula gives $q = (1/2)/(1 - 9/8) = -4 < 0$, which makes both
  $\|(A^\top A + \rho S)^{-1}\|_{2\to 2} \le q$ (Eq. (44)) and the $k = 1$ Frobenius bound
  $\|f_\Phi^1(Y)\|_F \le 3 \|A\|_{2\to 2} \|Y\|_F q \sqrt{\beta}$ (Eq. (42)) at $Y = [1]$ false.
- **Counterexample and formalization**: Verified under all standing assumptions in
  `Papers.arxiv_2303_05582.counterexample_prop_boundedoutput_paper_q`. Because $A^\top A \succeq 0$
  is positive semidefinite and $\rho \Phi^\top \Phi \succeq \rho \alpha I_n$ on
  `IsFrameWithBounds α β Φ`, $R = A^\top A + \rho \Phi^\top \Phi$ is unconditionally invertible for
  every $A$ and every $\rho > 0$ without needing a smallness condition on $A$, with sharp spectral
  inverse bound $\|(A^\top A + \rho \Phi^\top \Phi)^{-1}\|_{2\to 2} \le (\rho \alpha)^{-1}$. We
  define `qConst α ρ = (ρ * α)⁻¹` in [`Defs.lean`](Papers/arxiv_2303_05582/Defs.lean) and prove `isUnit_admmR`,
  `opNorm_admmR_inv_le`, `prop_boundedoutput`, `thm_lipschitz`, and `cor_lipdec` unconditionally
  for all $\rho > 0$.

### 3. Theorem 3.15 (lines 605–614; Eq. (61); cf. lines 371–379): Signal Norm Bound Under Underdetermined Measurements

- **Compiled source (`elsarticle_template_num_names.tex`, lines 371–379 and 605–614)**: In
  Section 3.1 (lines 373–379), the text assumes $\|y_i\|_2 \le B_{\mathrm{in}}$ and
  $\|h(y_i)\|_2 \le B_{\mathrm{out}}$, and then writes $\|h(y_i) - x_i\|_2^2 \le (B_{\mathrm{in}} + B_{\mathrm{out}})^2$.
  Correspondingly, Theorem 3.15 assumes i.i.d. samples
  $(x_i, y_i) \sim \mathcal{D}$ with $y_i = A x_i + e$ ($\|e\|_2 \le \varepsilon$) and
  $\|y_i\|_2 \le B_{\mathrm{in}}$ almost surely with $B_{\mathrm{in}} = B_{\mathrm{out}}$, without
  stating $\|x_i\|_2 \le B_{\mathrm{in}}$.
- **Note**: In the compressed-sensing regime $m < n$, $A \in \mathbb{R}^{m \times n}$ has a
  nontrivial nullspace, so $\|y\|_2 = \|A x + e\|_2 \le B_{\mathrm{out}}$ and $\|e\|_2 \le \varepsilon$
  do not bound $\|x\|_2$. For $m = 1 < n = 2 < N = 3$, $A = [\tfrac{1}{2}\;\; 0] \ne 0$
  (satisfying Assumption 3.2 with `cWitnessPhi` and $\rho = 1$), $e = 0$, $B_{\mathrm{out}} = 1$,
  $L = 2$, $s = 1$, $\delta = 1/4$, and $\mathcal{D}$ placing probability $1/2$ at $((0, 0), 0)$
  and $1/2$ at $((0, M), 0)$, every sample has $y = A x = 0$ ($\|y\|_2 = 0 \le 1$ almost surely)
  and `admmDecoder` maps $0 \mapsto 0$, so $\mathcal{L}(h_0) = M^2 / 2$, whereas on the
  probability-$1/2$ draw $S_1 = ((0, 0), 0)$ the right-hand side of Eq. (61) is
  independent of $M$. Choosing $M$ sufficiently large forces the high-probability bound to fail with
  probability $1/2 > \delta = 1/4$.
- **Counterexample and formalization**: Verified in
  `Papers.arxiv_2303_05582.counterexample_thm_gengentheorem_unbounded_signal`. Amended in
  `Papers.arxiv_2303_05582.thm_gentheorem` and `Papers.arxiv_2303_05582.thm_gengentheorem` by
  requiring the joint almost-sure bound `∀ᵐ z ∂𝒟, ‖z.1‖ ≤ B_in ∧ ‖z.2‖ ≤ B_in` (with
  `B_in = B_out` in `thm_gengentheorem`), matching the triangle-inequality bound
  $\|h(y_i) - x_i\|_2 \le B_{\mathrm{out}} + B_{\mathrm{in}}$ used on line 379.

### 4. Definition 3.2 / Remark 3.3 / Definition 3.4 / Corollary 3.11–Theorem 3.15 (lines 324–339, 457–614): Non-Uniform Lower Frame Bound $\alpha$ on $\mathcal{F}_\beta$

- **Compiled source (`elsarticle_template_num_names.tex`, lines 324–339, 470–480, 557–614)**:
  Definition 3.2 defines
  $\mathcal{F}_\beta = \{\Phi \in \mathbb{R}^{N \times n} : S = \Phi^\top \Phi \text{ invertible},\, \|S\|_{2\to 2} \le \beta\}$
  without a uniform lower frame bound $\alpha > 0$, and Definition 3.4 (Eq. (27))
  parametrizes $\mathbf{H}^L$ over all $\Phi \in \mathcal{F}_\beta$. Remark 3.3
  notes per-operator existence of $0 < \alpha \le \beta$ ($\forall \Phi \in \mathcal{F}_\beta,\, \exists \alpha > 0$),
  yet Proposition 3.9, Theorem 3.10, Corollary 3.11 (Eq. (47)),
  Proposition 3.13 (Eq. (56)), Theorem 3.14 (Eq. (59)),
  and Theorem 3.15 (Eq. (61)) treat $\alpha > 0$ (and hence $q$, $K_L$,
  and $\Sigma_L$) as uniform over $\mathcal{F}_\beta$.
- **Note**: Over the un-lower-bounded class $\mathcal{F}_\beta$, $\alpha = \|S^{-1}\|_{2\to 2}^{-1}$
  can approach $0$ while $\|S\|_{2\to 2} \le \beta$, causing the decoder map
  $\Phi \mapsto \sigma(T_\Phi(f_\Phi^L(Y)))$ to fail to admit any uniform Lipschitz constant over
  $\mathcal{F}_\beta$:
  1. For $\beta = 1$, $m = 1 < n = 2 < N = 3$, fixed $A = [1\;\; 0] \ne 0$, $\rho = 1$,
     $\lambda = 1$, $B_{\mathrm{out}} = 1$, $L = 2$, $Y = [1]$, and any candidate constant
     $C \in \mathbb{R}$, the pair
     $\Phi_{\pm}(d) = \bigl[\begin{smallmatrix} 1/2 & \pm d \\ 0 & d^2 \\ 0 & 0 \end{smallmatrix}\bigr] \in \mathcal{F}_1$
     with small $d > 0$ satisfies $\|\Phi_+ - \Phi_-\|_{2\to 2} \le 2d \to 0$ while
     $\|\mathrm{dec}_{\Phi_+}(1) - \mathrm{dec}_{\Phi_-}(1)\|_F > 1 > C \|\Phi_+ - \Phi_-\|_{2\to 2}$.
  2. Even when Assumption 3.2 ($\rho \|S_i^{-1}\|_{2\to 2} \|A\|_{2\to 2} < 1$) is also enforced on
     both frames and any fixed lower bound $0 < \alpha \le 1$ is posited, taking
     $d \ll \Sigma(\alpha)^{-1}$, $A = [0\;\; d^2/2] \ne 0$, $\lambda = d^3$, $\rho = 1$,
     $B_{\mathrm{out}} = 2$, $L = 2$, $Y = [1]$, and diagonal frames
     $\Phi_1 = \mathrm{diag}(1, d)$, $\Phi_2 = \mathrm{diag}(1, 2d)$ (padded with a zero third row)
     satisfies $\Phi_1, \Phi_2 \in \mathcal{F}_1$, Assumption 3.1, and Assumption 3.2, yet
     $\Sigma_2(\alpha)\|\Phi_2 - \Phi_1\|_{2\to 2} \le 1/4 < 1/2 < \|\mathrm{dec}_{\Phi_1}(1) - \mathrm{dec}_{\Phi_2}(1)\|_F$.
- **Counterexample and formalization**: Verified in
  `Papers.arxiv_2303_05582.counterexample_cor_lipdec_unbounded_over_f_beta` and
  `Papers.arxiv_2303_05582.counterexample_cor_lipdec_assume2_over_f_beta`. Repaired by defining
  `frameClass N n α β = {Φ | IsFrameWithBounds α β Φ}` with explicit uniform `0 < α ≤ β`, and
  parametrizing `enhancedHypothesisClass`, `enhancedMatrixClass`, `prop_mcover`, `thm_gentheorem`,
  and `thm_gengentheorem` by `α` and `β`.

## Source & Attribution

- **Title**: *Generalization analysis of an unfolding network for analysis-based Compressed Sensing*
- **Author(s)**: Vicky Kouni, Yannis Panagakis
- **Copyright**: Copyright © 2025 Vicky Kouni, Yannis Panagakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05582 (`arXiv:2303.05582v3`); DOI: https://doi.org/10.1016/j.acha.2025.101787; *Applied and Computational Harmonic Analysis* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source manuscript. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations reside inside `namespace Papers.arxiv_2303_05582` and are exported by
[`Papers/arxiv_2303_05582/`](Papers/arxiv_2303_05582/):

- [`Defs.lean`](Papers/arxiv_2303_05582/Defs.lean): Spectral (`opNorm`) and Frobenius (`frobNorm`) norms on finite real
  matrices; redundant analysis operators and frame bounds (`frameOpMat`, `analysisRow`,
  `IsFrameWithBounds`, `frameClass`, Definition 3.2); unrolled ADMM-DAD operator blocks (`admmR`,
  `admmW`, `admmTheta`, `admmLambda`, `admmThetaTilde`, `admmIPrime`, `admmIDoublePrime`,
  `admmTau`, `admmB`, `matSoftThreshold`), layer recurrences (`admmLayer1`, `admmLayerStep`,
  `admmIntermediateDecoder`), affine readout and Euclidean ball clipping (`admmCPhi`,
  `admmAffineMap`, `clipOut`, `clipOutMat`, `admmDecoder`); enhanced hypothesis and batch matrix
  classes (`enhancedHypothesisClass`, `enhancedMatrixClass`, Definition 3.4); empirical and
  population MSE losses (`empiricalTrainMSE`, `trueMSE`, `generalizationError`,
  `empiricalRademacherMSE`); and perturbation constants (`qConst`, `gConst`, `lipschitzK`,
  `lipschitzSigma`).
- [`BoundedOutputs.lean`](Papers/arxiv_2303_05582/BoundedOutputs.lean): Sub-multiplicative matrix perturbation and
  resolvent-difference bounds (`lemma_invab`, Lemma 3.7; `lemma_invsubtract`, Lemma 3.8); sample
  measurement Frobenius bound (`frobNorm_sampleMatY_le`); spectral frame-operator bounds
  (`remark_phibound`, Remark 3.3); unconditional Loewner invertibility and spectral inverse bound
  for $R = A^\top A + \rho \Phi^\top \Phi$ (`isUnit_admmR`, `opNorm_admmR_inv_le`); exact
  algebraic unrolling identities between analysis-ADMM iterates and ADMM-DAD layers
  (`admm_unrolling_layer1`, `admm_unrolling_step`); and the $k$-layer Frobenius output bound
  (`prop_boundedoutput`, Proposition 3.9).
- [`LipschitzDecoder.lean`](Papers/arxiv_2303_05582/LipschitzDecoder.lean): Lipschitz perturbation of the $L$-layer
  intermediate decoder with respect to $\Phi \in \mathcal{F}_{\alpha,\beta}$ (`thm_lipschitz`,
  Theorem 3.10); $1$-Lipschitz nonexpansiveness and continuity of Euclidean ball clipping
  (`norm_clipOut_sub_le`, `continuous_clipOut`); batch and single-sample Lipschitz continuity of
  the clipped ADMM-DAD decoder (`cor_lipdec`, Corollary 3.11; `norm_admmDecoder_sub_le`); and
  continuity in measurement and parameter (`continuous_admmDecoder_right`,
  `continuous_admmDecoder_phi_subtype`).
- [`RademacherComplexity.lean`](Papers/arxiv_2303_05582/RademacherComplexity.lean): One-sided PAC Rademacher
  generalization inequalities (`thm_radem`, Theorem 3.5; `thm_radem_mse_ae`); Maurer's vector
  contraction principle on $\mathbb{R}^n$ (`lem_contraction`, Lemma 3.6); clipped decoder norm
  bounds (`norm_clipOut_le`, `norm_admmDecoder_le`); batch-column equivariance
  (`admmDecoder_eq_batch_col`); and the vector-contracted empirical Rademacher MSE upper bound
  (`empiricalRademacherMSE_le_vec_contraction`).
- [`ChainingBounds.lean`](Papers/arxiv_2303_05582/ChainingBounds.lean): Frobenius radius bound on `enhancedMatrixClass`
  (`frobNorm_le_sqrt_mul_of_mem_enhancedMatrixClass`); volumetric covering number bounds on
  spectral-norm balls and Lipschitz matrix images (`lem_cover`, Lemma 3.12;
  `coveringNumber_image_opNorm_ball_frobNorm_le`); multiscale $(1/10)$-adic chaining bounds with
  constant $2$ (`radic_chaining_image_opNorm_ball_frobNorm_le`,
  `radic_chaining_image_opNorm_ball_vec_le`); and Foucart–Rauhut Lemma C.9 square-root logarithmic
  integral bound (`integral_sqrt_log_one_add_div_le`).
- [`GeneralizationBounds.lean`](Papers/arxiv_2303_05582/GeneralizationBounds.lean): Frobenius covering numbers of
  `enhancedMatrixClass` (`prop_mcover`, Proposition 3.13); shifted multiscale chaining estimate
  for `2 * empiricalRademacherMSE` (`two_mul_empiricalRademacherMSE_le_chaining`); high-probability
  ADMM-DAD generalization error bounds (`thm_gentheorem`, Theorem 3.14; `thm_gengentheorem`,
  Theorem 3.15); and concrete intended-domain non-vacuity witness
  (`exists_intended_domain_generalization_witness`).
- [`SourceCounterexamples.lean`](Papers/arxiv_2303_05582/SourceCounterexamples.lean): Compiling counterexamples
  under all standing assumptions of `arXiv:2303.05582v3` for the discrepancies documented in
  `## Formalization Notes` (`counterexample_thm_radem_log_four_mul_delta`,
  `counterexample_prop_boundedoutput_paper_q`,
  `counterexample_thm_gengentheorem_unbounded_signal`,
  `counterexample_cor_lipdec_unbounded_over_f_beta`, and
  `counterexample_cor_lipdec_assume2_over_f_beta`).

Companion reusable theory for Maurer's vector-contraction inequality (Maurer 2016, Theorem 2 and
Corollary 4) is formalized in `PaperLib.Probability.EmpiricalProcess.VectorContraction`.

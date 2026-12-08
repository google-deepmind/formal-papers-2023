# Convergence of First-Order Algorithms for Meta-Learning with Moreau Envelopes (`arXiv:2301.06806v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mishchenko, Hanzely, and Richtárik (2023), covering Moreau-envelope
meta-learning reformulations, nonconvexity and nonsmoothness counterexamples for implicit MAML
(iMAML), inexact-SGD analyses of FO-MAML and multistep FO-MuML, and virtual-iterate
(perturbed-iterate) convergence guarantees in both strongly convex and nonconvex smooth regimes.

## Source & Attribution

- **Title**: *Convergence of First-Order Algorithms for Meta-Learning with Moreau Envelopes*
- **Authors**: Konstantin Mishchenko, Slavomír Hanzely, Peter Richtárik
- **Source**: `arXiv:2301.06806v1` (2023-01-17), https://arxiv.org/abs/2301.06806 (compiled root
  `arxiv.tex` with
  `\input{algs/fo_maml}`, `\input{algs/maml_prox}`, and `\input{algs/maml2}`)
- **Copyright / Public-Domain Dedication**: Original preprint dedicated to the public domain by the
  authors (2023) under the CC0 1.0 Universal Public Domain Dedication (copyright and related rights
  waived to the fullest extent permitted by law).
- **Source Paper License**: CC0 1.0 Universal (`CC0 1.0`) —
  https://creativecommons.org/publicdomain/zero/1.0/ (full text:
  https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Disclaimer of Warranties**: Pursuant to Section 4(b) of the CC0 1.0 Universal legal code
  (https://creativecommons.org/publicdomain/zero/1.0/legalcode), the original work is provided
  "as-is", without warranties or representations of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules under [`Papers/arxiv_2301_06806/`](.)
  and [`Papers/arxiv_2301_06806/`](Papers/arxiv_2301_06806/), together with this `README.md` and
  [Formalization Notes](#formalization-notes), constitute an AI-generated formalization adapted from the source
  preprint `arXiv:2301.06806v1` (including mathematical repairs for statement discrepancies
  documented in [Formalization Notes](#formalization-notes)). No endorsement by, or affiliation with, the original
  authors is implied.

## Scope and Carrier Generality

- **Namespace isolation**: All definitions, lemmas, theorems, and instances reside strictly inside
  `namespace Papers.arxiv_2301_06806`.
- **Compiled manuscript coverage**: Covers every formalizable definition, algorithm, proposition,
  lemma, assumption, remark, and theorem in the compiled manuscript (`arxiv.tex` and its three
  active algorithm inclusions `algs/fo_maml.tex`, `algs/maml_prox.tex`, and `algs/maml2.tex`).
  Commented-out legacy sections in `arxiv.tex` and unreferenced draft algorithm files in `algs/`
  are excluded as non-compiled LaTeX.
- **Carrier generality**:
  - Task losses $f_i : H \to \mathbb{R}$, Moreau envelopes $F_i = \mathrm{moreauEnv}\;f_i\;\alpha$
    (built on `TauCeti.moreauEnvelope` and `TauCeti.proximalMap`), empirical meta-objectives $F$,
    inner-loop fixed-point iterations, and outer-loop stochastic trajectories (`FO-MAML`, `FO-MuML`,
    and general inexact-proximal updates) are formalized on arbitrary real Hilbert spaces $H$
    (`[NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]`), without finite-dimensionality
    or separability restrictions.
  - Stochastic convergence bounds (Theorems 3, 4, 5, and 6) are proved both on arbitrary probability
    spaces $(\Omega, \mu)$ carrying mutually independent uniform with-replacement minibatches and on
    the canonical infinite-horizon product space `Papers.arxiv_2301_06806.MinibatchSampleSpace ι τ`
    (`Measure.infinitePi`), accompanied by concrete non-degenerate intended-domain witnesses in
    both the strongly convex ($\sigma_*^2 > 0$) and genuinely nonconvex regimes.
  - The iMAML nonconvexity and nonsmoothness counterexamples (Theorems 1 and 2) are proved for every
    $\alpha > 0$ on $\mathbb{R}$ and lifted to `EuclideanSpace ℝ (Fin d)` for every $d > 0$.
- **Statement discrepancies**: Seven statement or intermediate-proof discrepancies in
  `arXiv:2301.06806v1` ($\beta \le \frac{1}{4L}$ vs. $\beta \le \frac{\tau}{4L}$ in Theorem 5,
  explicit $\delta \le 1$ for general proximal oracles in Theorems 5 and 6, variance scaling $L$ vs.
  $(\alpha L)^2$ in Theorem 6, outer expectation in Lemma 4, the geometric mismatch factor in the
  appendix remark, explicit proximal-regularity conditions of convexity or $\alpha L < 1$ in
  Lemmas 2 and 3, and an omitted scalar factor in an intermediate display of Theorem 1's proof) are
  documented with formal counterexamples and sharp repaired theorems; see [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

- **Umbrella entrypoint**: [`Papers/arxiv_2301_06806/`](Papers/arxiv_2301_06806/) (`Papers.arxiv_2301_06806`).

| Manuscript Section / Item | Module | Key Lean Declarations (`Papers.arxiv_2301_06806.*`) |
| :--- | :--- | :--- |
| §2.1–2.2, §2.4–2.5 (Eqs. (2)–(3), Eq. (5), Proposition 1, Eq. (6), Lemma 1) | [`MoreauProperties.lean`](Papers/arxiv_2301_06806/MoreauProperties.lean) | `moreauObj`, `moreauEnv`, `moreauProx`, `metaLoss`, `gradVarianceAt`, `hasLipschitzGrad_moreauEnvelope_ereal`, `hasLipschitzGrad_moreauEnv_of_convexOn`, `gradient_moreauEnv_eq_grad_moreauProx_of_convexOn`, `hasLipschitzGrad_moreauEnv_of_hasLipschitzGrad`, `hasLipschitzGrad_two_mul_moreauEnv_of_hasLipschitzGrad`, `hasLipschitzGrad_moreauEnv_of_convexOn_of_hasLipschitzGrad`, `hasLipschitzGrad_le_moreauEnv_of_convexOn_of_hasLipschitzGrad`, `strongConvexOn_moreauEnv_of_strongConvexOn`, `strongConvexOn_half_moreauEnv_of_strongConvexOn` |
| §2.3 (iMAML objective, Theorem 1, Theorem 2) | [`IMAML.lean`](Papers/arxiv_2301_06806/IMAML.lean) | `imamlMetaObj`, `imamlProx_fixedPoint`, `imamlMetaObj_eq_apply_sub_smul_grad`, `imamlNonconvexBase`, `convexOn_imamlNonconvexBase`, `hasLipschitzGrad_imamlNonconvexBase`, `hasLipschitzHessian_imamlNonconvexBase`, `th_imaml_nonconvex`, `th_imaml_nonconvex_euclidean`, `imamlNonsmoothBase`, `convexOn_imamlNonsmoothBase`, `hasLipschitzGrad_imamlNonsmoothBase`, `hasLipschitzHessian_imamlNonsmoothBase`, `th_imaml_nonsmooth`, `th_imaml_nonsmooth_euclidean` |
| Algorithms 1–3 (FO-MAML, general inexact-proximal, FO-MuML), inner contraction, Appendix A.1 Remark (Eq. (9)) | [`Algorithms.lean`](Papers/arxiv_2301_06806/Algorithms.lean) | `innerGradLoop`, `inexactProxStep`, `foMumlStep`, `foMamlStep`, `inexactProxIter`, `foMumlIter`, `foMamlIter`, `norm_grad_innerGradLoop_sub_le`, `inv_mul_norm_innerGradLoop_sub_le_of_step_mismatch`, `taskMean`, `minibatchMean` |
| Uniform minibatch sampling, bias-variance decomposition (Eq. (13)), infinite-horizon sample space | [`MinibatchSampling.lean`](Papers/arxiv_2301_06806/MinibatchSampling.lean) | `integral_norm_sq_eq_norm_integral_sq_add_integral_norm_sub_sq`, `integral_norm_minibatchMean_sq_eq_of_map_eq`, `integral_comp_indepFun_uniformOn_eq`, `MinibatchSampleSpace`, `minibatchMeasure`, `iIndepFun_minibatchCoord` |
| §3 & Appendix proofs (Lemma 2, Lemma 4, Theorem 3, Theorem 4) | [`InexactSGD.lean`](Papers/arxiv_2301_06806/InexactSGD.lean) | `norm_grad_innerGradLoop_sub_gradient_moreauEnv_le_of_convexOn`, `norm_grad_innerGradLoop_sub_gradient_moreauEnv_le_of_hasLipschitzGrad`, `inv_mul_norm_innerGradLoop_sub_gradient_moreauEnv_le_of_convexOn`, `maml_approx_grad_le`, `maml_approx_grad_le_of_le_one`, `convergence_of_inexactProxIter`, `convergence_of_foMumlIter_weak`, `convergence_of_foMamlIter_weak`, `exists_nontrivial_inexactSGD_witness` |
| §4 & Appendix proofs (Lemma 3, virtual iterates, Theorem 5) | [`MoreauProperties.lean`](Papers/arxiv_2301_06806/MoreauProperties.lean), [`PerturbedIterate.lean`](Papers/arxiv_2301_06806/PerturbedIterate.lean) | `eq_add_smul_grad_iff_eq_sub_smul_gradient_moreauEnv_of_convexOn`, `eq_add_smul_grad_iff_eq_sub_smul_gradient_moreauEnv_of_hasLipschitzGrad`, `virtualIter`, `norm_virtualIter_sub_le_of_hasLipschitzGrad`, `convergence_of_inexactProxIter_perturbed`, `convergence_of_foMumlIter_perturbed`, `convergence_of_foMamlIter_perturbed` |
| §4 & Appendix proofs (Assumption 1, Theorem 6, non-vacuity witnesses) | [`NonconvexConvergence.lean`](Papers/arxiv_2301_06806/NonconvexConvergence.lean) | `metaGradVariance`, `nonconvex_convergence_of_inexactProxIter`, `nonconvex_convergence_of_foMumlIter`, `nonconvex_convergence_of_foMamlIter`, `exists_nontrivial_perturbed_strongConvex_witness`, `exists_nontrivial_nonconvex_foMaml_witness` |
| Appendix basic facts (Eqs. (10)–(15), Proposition 2) | [`MoreauProperties.lean`](Papers/arxiv_2301_06806/MoreauProperties.lean) | `young_inner_le`, `norm_add_sq_le`, `norm_avg_sq_le`, `apply_le_add_inner_add_half_norm_sq_of_hasLipschitzGrad`, `sub_le_bregman_of_hasLipschitzGrad_convex`, `bregman_three_point_inner` |
| Counterexamples for statement discrepancies | [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean) | `errata_thm5_stepsize_fomaml`, `errata_thm5_stepsize_exact_prox`, `errata_thm5_delta_unconstrained`, `errata_thm6_fomaml_variance_scale`, `errata_thm6_delta_unconstrained`, `errata_lem4_missing_expectation`, `errata_remark_mismatched_stepsize`, `errata_lem2_nonconvex_large_alpha`, `errata_lem3_nonconvex_large_alpha`, `errata_thm1_hessian_formula_discrepancy` |

## Formalization Notes

This section records statement and intermediate-formula discrepancies identified during the Lean 4
formalization of Konstantin Mishchenko, Slavomír Hanzely, and Peter Richtárik,
*"Convergence of First-Order Algorithms for Meta-Learning with Moreau Envelopes"*
(`arXiv:2301.06806v1`, 2023-01-17, compiled from `arxiv.tex`).
Each item is accompanied by a self-contained counterexample theorem in [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean)
on canonical `Mathlib` and `TauCeti` carriers satisfying the standing assumptions of the paper,
together with the corresponding repaired statement proved in [`Algorithms.lean`](Papers/arxiv_2301_06806/Algorithms.lean),
[`IMAML.lean`](Papers/arxiv_2301_06806/IMAML.lean), [`InexactSGD.lean`](Papers/arxiv_2301_06806/InexactSGD.lean),
[`MoreauProperties.lean`](Papers/arxiv_2301_06806/MoreauProperties.lean), [`PerturbedIterate.lean`](Papers/arxiv_2301_06806/PerturbedIterate.lean),
or [`NonconvexConvergence.lean`](Papers/arxiv_2301_06806/NonconvexConvergence.lean).

---

### 1. Outer Stepsize Condition $\beta \le \frac{1}{4L}$ vs. $\beta \le \frac{\tau}{4L}$ in Theorem 5

- **Source location (`arXiv:2301.06806v1`)**: Theorem 5 (`arxiv.tex` lines 512–519 and proof lines
  1238, 1300).
- **Discrepancy**: Theorem 5 states the outer stepsize bound $\beta \le \frac{\tau}{4L}$. In the
  proof of Theorem 5 at line 1238, Jensen's inequality is written with an extra factor
  $\frac{1}{\tau}$ on the average squared norm:
  $$\Bigl\|\frac{1}{\tau}\sum_{i \in T_k} v_i\Bigr\|^2 \le \frac{1}{\tau} \sum_{i \in T_k} \|v_i\|^2$$
  is valid (with coefficient $\frac{1}{\tau}$ multiplying the *sum*, i.e., $1$ multiplying the
  *average* $\frac{1}{\tau} \sum_{i \in T_k} \|v_i\|^2$), whereas line 1238 writes
  $\frac{1}{\tau^2} \sum_{i \in T_k} \|v_i\|^2 = \frac{1}{\tau} \cdot \frac{1}{\tau}\sum_{i \in T_k} \|v_i\|^2$.
  When all tasks coincide ($f_1 = \dots = f_n$), minibatch averaging of size $\tau$ is identical to
  deterministic gradient descent regardless of $\tau$, so stability cannot scale linearly with $\tau$.
  For instance, on $n = 12$ identical $1$-smooth, $1$-strongly convex quadratics $f_i(x) = \frac{1}{2}x^2$
  ($\sigma_*^2 = 0$) with $\tau = 12$, setting $\beta = \frac{\tau}{4L} = 3$ causes both one-step
  FO-MAML and exact proximal steps ($\delta = 0$) to diverge exponentially rather than contract at
  rate $(1 - \beta \mu / 12)^k$.
- **Lean counterexamples**: `Papers.arxiv_2301_06806.errata_thm5_stepsize_fomaml` and
  `Papers.arxiv_2301_06806.errata_thm5_stepsize_exact_prox` in [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean).
- **Repaired statements**: Replacing $\beta \le \frac{\tau}{4L}$ by the standard batch-independent
  smoothness bound $\beta \le \frac{1}{4L}$ restores the exact convergence rate of Theorem 5
  (`Papers.arxiv_2301_06806.convergence_of_inexactProxIter_perturbed`,
  `Papers.arxiv_2301_06806.convergence_of_foMumlIter_perturbed`, and
  `Papers.arxiv_2301_06806.convergence_of_foMamlIter_perturbed` in
  [`PerturbedIterate.lean`](Papers/arxiv_2301_06806/PerturbedIterate.lean)).

---

### 2. Explicit Relative-Accuracy Bound $\delta \le 1$ in Theorems 5 and 6 for General Proximal Oracles

- **Source location (`arXiv:2301.06806v1`)**: Theorem 5 (`arxiv.tex` lines 512–519; proof line 1300)
  and Theorem 6 (`arxiv.tex` lines 536–543; proof line 1371).
- **Discrepancy**: For general inexact proximal updates (Algorithm 2), the statements of
  Theorems 5 and 6 leave $\delta \ge 0$ unconstrained, whereas the proofs explicitly substitute
  $\delta^2 \le 1$ (at line 1300 of Theorem 5 to bound $3(\alpha L_{\mathrm{meta}})^2 (1 + \alpha L)^2 \delta^2 \le \frac{1}{4}$
  under $\alpha \le \frac{1}{\sqrt{6}L}$, and at line 1371 of Theorem 6 to bound
  $\frac{\beta}{2} - \beta (\alpha L)^2 \delta^2 - 2\beta^2 L (\alpha L)^2 \delta^2 \ge \frac{\beta}{4}$).
  Without $\delta \le 1$, choosing $\delta = 10$ in Theorem 5 or $\delta = 100$ in Theorem 6 on
  $f(x) = \frac{1}{2}x^2$ ($\sigma_*^2 = \sigma^2 = 0$) produces expanding iterates that violate the
  stated bounds. Note that for $s$-step FO-MuML (Algorithm 3) and FO-MAML
  (Algorithm 1), $\delta = (\alpha L)^s \le 1$ holds automatically whenever
  $\alpha \le \frac{1}{\sqrt{6}L}$.
- **Lean counterexamples**: `Papers.arxiv_2301_06806.errata_thm5_delta_unconstrained` and
  `Papers.arxiv_2301_06806.errata_thm6_delta_unconstrained` in [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean).
- **Repaired statements**: `Papers.arxiv_2301_06806.convergence_of_inexactProxIter_perturbed` in
  [`PerturbedIterate.lean`](Papers/arxiv_2301_06806/PerturbedIterate.lean) and
  `Papers.arxiv_2301_06806.nonconvex_convergence_of_inexactProxIter` in
  [`NonconvexConvergence.lean`](Papers/arxiv_2301_06806/NonconvexConvergence.lean) include `hδ1 : δ ≤ 1`, while the
  concrete FO-MuML and FO-MAML corollaries (`convergence_of_foMumlIter_perturbed`,
  `convergence_of_foMamlIter_perturbed`, `nonconvex_convergence_of_foMumlIter`,
  `nonconvex_convergence_of_foMamlIter`) discharge $\delta = (\alpha L)^s \le 1$ automatically from
  $\alpha \le \frac{1}{\sqrt{6}L}$ without any extra hypothesis.

---

### 3. Variance-Term Scaling Factor $L$ vs. $(\alpha L)^2$ in Theorem 6

- **Source location (`arXiv:2301.06806v1`)**: Theorem 6 (`arxiv.tex` lines 536–543; appendix
  restatement line 1310; proof lines 1381–1388).
- **Discrepancy**: In the proof of Theorem 6, line 1381 derives the per-step descent bound with
  noise floor
  $$\beta (\alpha L)^2 \delta^2 \sigma^2 + 4 \beta^2 L \Bigl(\frac{1}{|T_k|} + (\alpha L)^2 \delta^2\Bigr)\sigma^2.$$
  Dividing by $\frac{\beta}{4}$ yields $4(\alpha L)^2 \delta^2 \sigma^2 + 16 \beta L \bigl(\frac{1}{|T_k|} + (\alpha L)^2 \delta^2\bigr)\sigma^2$.
  However, the main-text display at line 541 prints $32\beta (\alpha L)^2 \bigl(\frac{1}{|T_k|} + (\alpha L)^2 \delta^2\bigr)\sigma^2$
  (writing $(\alpha L)^2$ in place of $L$), and the appendix restatement at line 1310 prints
  $16\beta (\alpha L)^2 \bigl(\frac{1}{|T_k|} + (\alpha L)^2 \delta^2\bigr)\sigma^2$ while omitting
  the $4(\alpha L)^2 \delta^2 \sigma^2$ term. Because $\alpha$ can be chosen arbitrarily small while
  keeping $\beta = \frac{1}{16L}$ fixed and $|T_k| = 1$, standard minibatch SGD variance cannot
  vanish as $(\alpha L)^2 \to 0$. Indeed, for two shifted quadratics $f_{\pm}(x) = \frac{1}{2}(x \mp 1)^2$
  with $\alpha = \frac{1}{100}$, $\beta = \frac{1}{16}$, $\tau = 1$, and $k = 10000$, FO-MAML
  exceeds both printed right-hand sides.
- **Lean counterexample**: `Papers.arxiv_2301_06806.errata_thm6_fomaml_variance_scale` in
  [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean).
- **Repaired statements**: `Papers.arxiv_2301_06806.nonconvex_convergence_of_inexactProxIter`,
  `Papers.arxiv_2301_06806.nonconvex_convergence_of_foMumlIter`, and
  `Papers.arxiv_2301_06806.nonconvex_convergence_of_foMamlIter` in
  [`NonconvexConvergence.lean`](Papers/arxiv_2301_06806/NonconvexConvergence.lean) prove the sharp bound with
  $16 \beta L \bigl(\frac{1}{\tau} + (\alpha L)^2 \delta^2\bigr)\sigma^2$ (for nonempty horizons
  $k > 0$).

---

### 4. Expectation and Standing Convexity / Accuracy Conditions in Lemma 4

- **Source location (`arXiv:2301.06806v1`)**: Lemma 4 (`arxiv.tex` lines 1076–1134).
- **Discrepancy**: The displayed inequality in Lemma 4 (lines 1080–1081) writes the random
  minibatch squared norm $\bigl\|\frac{1}{|T_k|} \sum_{i \in T_k} g_i^k\bigr\|^2$ on the left-hand
  side without an outer expectation $\mathbb{E}[\,\cdot\,]$, whereas the proof immediately takes
  conditional expectation over $T_k$ at line 1097. Pointwise for a single realized minibatch
  $T_k = \{0\}$ of size $1$ across $n = 10$ quadratics, a high-gradient task realization exceeds the
  population-variance right-hand side even at $x^k = x^*$ with $\delta = 0$. In addition, the proof
  uses convexity of $f_i$ (line 1106, via smoothness + convexity of $F_i$), $\delta \le 1$ (for the
  simplified constant $20 L$ at line 1081), and $\alpha L \le 1$ (rather than the typographical
  $\beta \le \frac{1}{L}$ at line 1077) when specializing to $\delta = (\alpha L)^s$.
- **Lean counterexample**: `Papers.arxiv_2301_06806.errata_lem4_missing_expectation` in
  [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean).
- **Repaired statements**: `Papers.arxiv_2301_06806.maml_approx_grad_le`,
  `Papers.arxiv_2301_06806.maml_approx_grad_le_of_le_one`, and
  `Papers.arxiv_2301_06806.maml_approx_grad_innerGradLoop_le` in [`InexactSGD.lean`](Papers/arxiv_2301_06806/InexactSGD.lean).

---

### 5. Geometric Factor $\sum_{j=0}^{s-1} (\gamma L)^j$ in the Mismatched-Stepsize Remark

- **Source location (`arXiv:2301.06806v1`)**: Unnumbered Remark in Appendix A.1 (Eq. (9),
  `arxiv.tex` lines 856–862).
- **Discrepancy**: When $s$ inner gradient steps are run with stepsize $\gamma \ne \alpha$, line 860
  states
  $$\frac{1}{\gamma}\bigl\|z_{i,s}^k - (x^k - \gamma \nabla F_i(x^k))\bigr\| \le \bigl((\gamma L)^s + |\alpha - \gamma| L\bigr)\|\nabla F_i(x^k)\|.$$
  At each inner iteration $l$, the fixed-point mismatch $|\alpha - \gamma| L \|\nabla F_i(x^k)\|$ is
  contracted by $\gamma L$ and accumulated, producing the geometric factor
  $\sum_{j=0}^{s-1} (\gamma L)^j$ on $|\alpha - \gamma| L$. For $s = 1$ this sum equals $1$ and
  recovers the displayed formula; for $s = 2$ on the $1$-smooth function $f(z) = -\frac{1}{2}z^2$
  with $\alpha = \frac{4}{5} < \frac{1}{L}$ and $\gamma = \frac{1}{5}$, the left-hand side equals
  $\frac{19}{5}$ while the printed right-hand side equals $\frac{16}{5}$.
- **Lean counterexamples**: `Papers.arxiv_2301_06806.errata_remark_mismatched_stepsize` in
  [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean) and
  `Papers.arxiv_2301_06806.innerGradLoop_two_step_mismatch_sharpness` in
  [`Algorithms.lean`](Papers/arxiv_2301_06806/Algorithms.lean).
- **Repaired statements**: `Papers.arxiv_2301_06806.inv_mul_norm_innerGradLoop_sub_le_of_step_mismatch` in
  [`Algorithms.lean`](Papers/arxiv_2301_06806/Algorithms.lean) and
  `Papers.arxiv_2301_06806.inv_mul_norm_innerGradLoop_sub_gradient_moreauEnv_le_of_convexOn` /
  `Papers.arxiv_2301_06806.inv_mul_norm_innerGradLoop_sub_gradient_moreauEnv_le_of_hasLipschitzGrad` in
  [`InexactSGD.lean`](Papers/arxiv_2301_06806/InexactSGD.lean) (alongside the exact $s = 1$ specializations).

---

### 6. Proximal-Regularity Conditions (Convexity or $\alpha L < 1$) in Lemmas 2 and 3

- **Source location (`arXiv:2301.06806v1`)**: Lemma 2 (`arxiv.tex` lines 391–400; proof lines
  1054–1057) and Lemma 3 (`arxiv.tex` lines 493–498).
- **Discrepancy**: Lemma 2 states only that the task losses $f_i$ are $L$-smooth and $\alpha > 0$,
  and Lemma 3 states $y = z + \alpha \nabla f_i(z) \iff z = y - \alpha \nabla F_i(y)$ and
  $\nabla f_i(z) = \nabla F_i(y)$ without stating convexity of $f_i$ or $\alpha L < 1$. Both proofs
  rely on the envelope-gradient identity $\nabla F_i(x) = \frac{1}{\alpha}(x - z_i(x)) = \nabla f_i(z_i(x))$
  from Proposition 1, Eq. (6), and Lemma 1,
  which requires either convexity of $f_i$ (with $\alpha > 0$) or $L$-smoothness of $f_i$ with
  $0 < \alpha < \frac{1}{L}$. When $f_i$ is nonconvex $L$-smooth and $\alpha > \frac{1}{L}$, even
  for coercive bounded-below $1$-smooth losses on $\mathbb{R}$ whose Moreau-Yosida infimum is
  finite everywhere:
  - For $f(w) = -\frac{1}{2}w^2 + \max(0, |w| - 1)^2$ ($L = 1$, $f \ge -1$) with $\alpha = 2$, the
    Moreau envelope $F(u) = \frac{u^2 - 4|u| - 2}{6}$ is classically differentiable at
    $y = -\frac{1}{2}$ with $F'(y) = \frac{1}{2}$, and $z = \frac{1}{2}$ satisfies
    $y = z + \alpha f'(z)$, yet $z \ne y - \alpha F'(y) = -\frac{3}{2}$ and
    $f'(z) = -\frac{1}{2} \ne \frac{1}{2} = F'(y)$ (showing Lemma 3 does not hold without convexity
    or $\alpha L < 1$).
  - For the tilted coercive $1$-smooth loss $\hat f(w) = f(w) + w$ ($\hat f \ge -\frac{7}{2}$) with
    $\alpha = 2$ at $x = 2$, the Moreau envelope
    $\hat F(u) = \frac{(u - 2)^2 - 4|u - 2| - 2}{6} + u - 1$ is finite everywhere on $\mathbb{R}$
    but has distinct one-sided derivatives $\hat F'_-(2) = \frac{5}{3}$ and
    $\hat F'_+(2) = \frac{1}{3}$, so $\nabla \hat F(2)$ fails to exist classically (showing Lemma 2
    requires convexity or $\alpha L < 1$).
- **Lean counterexamples**: `Papers.arxiv_2301_06806.errata_lem2_nonconvex_large_alpha` and
  `Papers.arxiv_2301_06806.errata_lem3_nonconvex_large_alpha` in [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean).
- **Repaired statements**: Both proximal-regularity regimes from Lemma 1 (convex $f_i$ with
  $\alpha > 0$, and nonconvex $L$-smooth $f_i$ with $0 < \alpha$ and $\alpha L < 1$) are proved in
  `Papers.arxiv_2301_06806.norm_grad_innerGradLoop_sub_gradient_moreauEnv_le_of_convexOn`,
  `Papers.arxiv_2301_06806.norm_grad_innerGradLoop_sub_gradient_moreauEnv_le_of_hasLipschitzGrad`,
  `Papers.arxiv_2301_06806.norm_grad_foMamlIter_sub_gradient_moreauEnv_le_of_convexOn`, and
  `Papers.arxiv_2301_06806.norm_grad_foMamlIter_sub_gradient_moreauEnv_le_of_hasLipschitzGrad` in
  [`InexactSGD.lean`](Papers/arxiv_2301_06806/InexactSGD.lean), and in
  `Papers.arxiv_2301_06806.eq_add_smul_grad_iff_eq_sub_smul_gradient_moreauEnv_of_convexOn`,
  `Papers.arxiv_2301_06806.grad_eq_gradient_moreauEnv_of_eq_add_smul_of_convexOn`,
  `Papers.arxiv_2301_06806.eq_add_smul_grad_iff_eq_sub_smul_gradient_moreauEnv_of_hasLipschitzGrad`, and
  `Papers.arxiv_2301_06806.grad_eq_gradient_moreauEnv_of_eq_add_smul_of_hasLipschitzGrad` in
  [`MoreauProperties.lean`](Papers/arxiv_2301_06806/MoreauProperties.lean).

---

### 7. Intermediate Second-Derivative Formula in the Proof of Theorem 1

- **Source location (`arXiv:2301.06806v1`)**: Proof of Theorem 1 (`arxiv.tex` lines 971–978).
- **Discrepancy**: Line 949 correctly differentiates $\nabla \varphi(x) = \frac{dz(x)}{dx} \nabla f(z(x))$
  to obtain $\nabla^2 \varphi(x) = \frac{d^2 z(x)}{dx^2} \nabla f(z(x)) + \nabla^2 f(z(x)) \frac{dz(x)}{dx}\bigl(\frac{dz(x)}{dx}\bigr)^\top$.
  When substituting $\frac{d^2 z(x)}{dx^2}$ at lines 971–972 and evaluating at $z(x_0) = \frac{2}{5}$
  at line 976, the scalar factor $f'(z(x_0)) = \frac{14}{375}$ is omitted from the first term,
  producing $-\frac{2\alpha}{5(1 + \alpha/75)^3} + \frac{1}{75(1 + \alpha/75)^2}$ (which is negative
  for $\alpha = \frac{1}{25} > \frac{75}{2249}$, whereas the true second derivative $\varphi''(x_0) = \frac{187500}{14737387}$
  is strictly positive at $\alpha = \frac{1}{25}$). Furthermore, as noted by the authors right after
  the proof (line 980), proving nonconvexity of $\varphi$ for *every* $\alpha > 0$ on the fixed
  function $f$ requires evaluating near the point $z_1 = \frac{1}{3}$ where $f''(\frac{1}{3}) = 0$
  and $f'(\frac{1}{3}) = \frac{1}{27} > 0$.
- **Lean counterexample**: `Papers.arxiv_2301_06806.errata_thm1_hessian_formula_discrepancy` in
  [`Errata.lean`](Papers/arxiv_2301_06806/Errata.lean).
- **Theorem status**: The statement of Theorem 1 itself is valid
  without modification for every $\alpha > 0$ on the paper's exact function $f$, and is proved
  unconditionally by evaluating around $z_1 = \frac{1}{3}$ in
  `Papers.arxiv_2301_06806.not_convexOn_imamlMetaObj_nonconvex`,
  `Papers.arxiv_2301_06806.th_imaml_nonconvex`, and
  `Papers.arxiv_2301_06806.th_imaml_nonconvex_euclidean` in [`IMAML.lean`](Papers/arxiv_2301_06806/IMAML.lean).

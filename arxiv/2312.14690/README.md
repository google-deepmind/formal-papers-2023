# Distributed Stochastic Bilevel Optimization: Improved Complexity and Heterogeneity Analysis

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Youcheng Niu, Jinming Xu, Ying Sun, Yan Huang, and Li Chai,
*Distributed Stochastic Bilevel Optimization: Improved Complexity and Heterogeneity Analysis*
(`arXiv:2312.14690v3`).

## Source & Attribution

- **Title**: *Distributed Stochastic Bilevel Optimization: Improved Complexity and Heterogeneity Analysis*
- **Author(s)**: Youcheng Niu, Jinming Xu, Ying Sun, Yan Huang, Li Chai
- **Copyright**: Copyright © 2023 Youcheng Niu, Jinming Xu, Ying Sun, Yan Huang, Li Chai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14690 (`arXiv:2312.14690v3`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

- **Axioms**: Every theorem, proposition, lemma, corollary, counterexample, and non-vacuity witness
  in `Papers.arxiv_2312_14690` is proved with zero `sorry`s under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`) and zero external megatheorems.
- **Canonical carriers**: Multi-agent outer and inner Euclidean spaces
  `EuclideanSpace ℝ (Fin n)` and `EuclideanSpace ℝ (Fin p)`, doubly stochastic mixing matrices
  `doublyStochastic ℝ (Fin m)` (`Mathlib.Analysis.Convex.DoublyStochasticMatrix`), strong convexity
  `StrongConvexOn` and gradient smoothness `HasLipschitzGrad`
  (`PaperLib.Optimization.FirstOrder.{Smoothness,StrongSmooth}`), second-order differential
  operators (`PaperLib.Optimization.SecondOrder.SecondOrderStationarity`), and measure-theoretic
  stochastic filtrations (`TauCeti.Probability.blockSigma`, `MeasureTheory.Filtration`,
  `ProbabilityTheory.iIndepFun`, `MeasureTheory.MemLp`, and
  `ProbabilityTheory.condExp_norm_add_sq_ae_eq_of_condExp_zero`).
- **Mathematical coverage**: All 17 compiled mathematical statements in `LoPA_jmrl.tex` (numbered
  under `jmlr2e`'s shared theorem counter: Propositions 3–4, Lemma 5, Theorems 6 and 9, Corollaries
  7, 10, 13, and 14, and Lemmas 15–22, in both explicit non-asymptotic form and uniform
  condition-number / spectral-gap complexity form), together with Assumptions 1–5 and Algorithm 1
  for both `LoPA-LG` and `LoPA-GT` (23 items in total, as listed in the
  [Paper-to-Lean Correspondence](#paper-to-lean-correspondence) table below), are formalized,
  together with verified repairs and counterexamples for four source discrepancies documented in
  [Formalization Notes](#formalization-notes) and a non-degenerate two-agent stochastic joint
  non-vacuity witness (`joint_assumptions_nonvacuous`).
- **Empirical sections**: Section 4 (Numerical Experiments, Figures 1–8) reports experimental
  classification and hyperparameter-optimization benchmarks and is outside the scope of the formal
  proofs.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2312_14690` and are re-exported by
[`Papers/arxiv_2312_14690/`](Papers/arxiv_2312_14690/).

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2312_14690/Problem.lean` | Network mixing (`nodeAvg`, `consensusMix`), Assumptions 1–4 (`AssNetwork`, `AssOutlevel`, `AssInnerlevel`, `AssHeterogeneity`), differential operators (`outerGradX`, `outerGradTheta`, `innerGradTheta`, `innerHessThetaTheta`, `innerHessXTheta`), exact inner minimizers `thetaStar`, inverse Hessians `innerHessInv`, adjoint vectors `vStar`, objectives `localObjective` / `globalObjective`, hypergradients `localHypergrad` / `globalHypergrad`, Hessian-step contraction (`norm_sub_smul_innerHessThetaTheta_le`), and paper constants. |
| `Papers/arxiv_2312_14690/Smoothness.lean` | Proposition 4 (`pr_boundness`), implicit differentiation (`hasFDerivAt_thetaStar`, `hasFDerivAt_localObjective`), Proposition 3 (`pr_smooth`, `hasLipschitzGrad_globalObjective`, `globalObjective_descent`), and Lemma 5 (`le_hyper_heterogeneity`). |
| `Papers/arxiv_2312_14690/Algorithm.lean` | Stochastic oracle slots (`StochSlot`, `SampleSpace`, `LoPAOracles`), canonical filtration (`lopaFiltration`), Assumption 5 (`AssStochastic`), Algorithm 1 (`LoPAState`, `lopaDirD`, `lopaDirH`, `lopaDirS`, `lopaStep`, `lopaSeq` for both `LoPA-LG` and `LoPA-GT`), and node-average preservation identities. |
| `Papers/arxiv_2312_14690/StochasticOracles.lean` | Filtration measurability (`lopaSeq_stronglyMeasurable`), `L^2` regularity (`lopaSeq_memLp`, `integrable_globalObjective_nodeAvg_xSeq`), conditional expectations and variance bounds for all stochastic directions (`lopaDirD_condExp_and_variance`, `lopaDirH_condExp_and_variance`, `lopaDirS_condExp_and_variance`), and conditional-expectation orthogonality. |
| `Papers/arxiv_2312_14690/DescentVariance.lean` | Lemma 15 (`le_descent`), Lemma 16 (`le_local_hypergradient_error`, `le_hypergradient_error`, `le_avg_variance_error`), and Lemma 22 (`le_variance_error`). |
| `Papers/arxiv_2312_14690/InnerTracking.lean` | Lemma 17 (`le_vstar_error`) and Lemma 18 (`le_theta_star_error`). |
| `Papers/arxiv_2312_14690/ConsensusLyapunov.lean` | Lemma 19 (`le_consensus_error`), Lemma 20 (`le_gradient_error_lg`), Lemma 21 (`le_gradient_error_gt`), and the unified Lyapunov functional (`lopaLyapunov`, `integrable_lopaLyapunov`, `integral_lopaLyapunov_ge_of_bddBelow`). |
| `Papers/arxiv_2312_14690/ConvergenceLG.lean` | `LoPA-LG` Lyapunov weights (`lgD0`–`lgD6`, `lgLyapunov`, `varthetaLG`, `sigmaLGSq`), admissible step-size regime (`ValidLGStepsizes`, `exists_validLGStepsizes`), one-step descent (`lopaLG_lyapunov_one_step`), and Theorem 6 (`th_1_of_stepsizes`, `th_1`). |
| `Papers/arxiv_2312_14690/CorollariesLG.lean` | `LoPA-LG` variance and initial-potential decompositions (`lgSigmaP`, `lgSigmaC`, `lgSigmaHat`, `lgVhat0`), Corollary 7 (`co_1_explicit`, `co_1_kappa_rate`), and Corollary 13 (`co_3_explicit`, `co_3_kappa_rate`). |
| `Papers/arxiv_2312_14690/ConvergenceGT.lean` | `LoPA-GT` Lyapunov weights (`gtD1`–`gtD6`, `gtLyapunov`, `sigmaGTSq`), admissible step-size regime (`ValidGTStepsizes`, `exists_validGTStepsizes`), one-step descent (`lopaGT_lyapunov_one_step`), and Theorem 9 (`th_2_of_stepsizes`, `th_2`). |
| `Papers/arxiv_2312_14690/CorollariesGT.lean` | Corollary 10 (`co_2_explicit`, `co_2_kappa_rate`) and Corollary 14 (`co_4_explicit`, `co_4_kappa_rate`) for `LoPA-GT`. |
| `Papers/arxiv_2312_14690/Errata.lean` | Machine-checked counterexamples for all four verified source discrepancies (`erratum_assOutlevel_coordwise_disproves_pr_smooth`, `erratum_assInnerlevel_coordwise_disproves_le_theta_star`, `erratum_le_vstar_step_size_counterexample`, `erratum_th_1_telescoping_counterexample`, `erratum_th_2_telescoping_counterexample`, `erratum_th_1_printed_weights_mismatch`, `erratum_corollaries_unbounded_below_counterexample`) and the joint non-vacuity witness (`joint_assumptions_nonvacuous`). |

## Paper-to-Lean Correspondence

The source file `LoPA_jmrl.tex` uses `jmlr2e.sty`, in which propositions, lemmas, theorems,
corollaries, and remarks share a single sequential counter (while `assumption` and `algorithm` use
independent counters). The table below lists all 23 formalized items (5 assumptions, 1 algorithm,
and 17 propositions/lemmas/theorems/corollaries) with their compiled `jmlr2e` numbers and LaTeX
labels.

| Paper Item | Source Location (`LoPA_jmrl.tex`) | Lean Declaration (`Papers.arxiv_2312_14690`) |
| --- | --- | --- |
| Assumption 1 (`ASS-network`) | L469–471 | `AssNetwork` |
| Assumption 2 (`ASS-OUTLEVEL`) | L479–485 | `AssOutlevel` (joint Lipschitz; see [Formalization Notes](#formalization-notes)) |
| Assumption 3 (`ASS-INNERLEVEL`) | L487–492 | `AssInnerlevel` (joint Lipschitz; see [Formalization Notes](#formalization-notes)) |
| Assumption 4 (`ASS-heterogeneity`) | L501–516 | `AssHeterogeneity` |
| Algorithm 1 (`alg:1`) | L661–679 | `lopaStep`, `lopaSeq` (`useGT := false` for `LoPA-LG`, `true` for `LoPA-GT`) |
| Assumption 5 (`ASS-STOCHASTIC`) | L747–770 | `AssStochastic` |
| Proposition 3 (`PR-smooth`) | L775–783 | `pr_smooth`, `hasLipschitzGrad_globalObjective` |
| Proposition 4 (`PR-boundness`) | L792–801 | `pr_boundness` |
| Lemma 5 (`LE-hyper-heterogeneity`) | L818–833 | `le_hyper_heterogeneity` |
| Theorem 6 (`TH-1`) | L843–852 | `th_1_of_stepsizes`, `th_1` (see [Formalization Notes](#formalization-notes)) |
| Corollary 7 (`CO-1`) | L857–883 | `co_1_explicit`, `co_1_kappa_rate` (see [Formalization Notes](#formalization-notes)) |
| Theorem 9 (`TH-2`) | L896–917 | `th_2_of_stepsizes`, `th_2` (see [Formalization Notes](#formalization-notes)) |
| Corollary 10 (`CO-2`) | L923–932 | `co_2_explicit`, `co_2_kappa_rate` (see [Formalization Notes](#formalization-notes)) |
| Corollary 13 (`CO-3`) | L957–969 | `co_3_explicit`, `co_3_kappa_rate` (see [Formalization Notes](#formalization-notes)) |
| Corollary 14 (`CO-4`) | L973–984 | `co_4_explicit`, `co_4_kappa_rate` (see [Formalization Notes](#formalization-notes)) |
| Lemma 15 (`LE-descent`) | L1044–1053 | `le_descent` |
| Lemma 16 (`LE-HypergradientE`) | L1063–1082 | `le_local_hypergradient_error`, `le_hypergradient_error`, `le_avg_variance_error` |
| Lemma 17 (`LE-Vstar`) | L1086–1101 | `le_vstar_error` (see [Formalization Notes](#formalization-notes)) |
| Lemma 18 (`LE-ThetaStar`) | L1105–1125 | `le_theta_star_error` |
| Lemma 19 (`LE-CE`) | L1130–1146 | `le_consensus_error` |
| Lemma 20 (`LE-heterogeity`) | L1173–1182 | `le_gradient_error_lg` |
| Lemma 21 (`LE-TE`) | L1186–1199 | `le_gradient_error_gt` |
| Lemma 22 (`LE-stochastic-error-2`) | L1208–1233 | `le_variance_error` |

## Formalization Notes

During formalization of `LoPA_jmrl.tex` (`arXiv:2312.14690v3`, CC BY 4.0), four minor mathematical
discrepancies were identified in the compiled LaTeX source. Each entry below is paired with a
formal counterexample proved under standard Lean axioms in `Papers/arxiv_2312_14690/Errata.lean`
and a sharp repair propagated through all downstream results. All statement numbers use the
compiled `jmlr2e` shared theorem counter alongside the original LaTeX labels.

---

### 1. Coordinate-Wise vs. Joint Lipschitz Continuity in Assumptions 2(ii) and 3(ii)

- **Source locations**: Assumption 2(ii) (`ASS-OUTLEVEL`, `LoPA_jmrl.tex:482`) and Assumption 3(ii)
  (`ASS-INNERLEVEL`, `LoPA_jmrl.tex:490`).
- **Discrepancy**:
  1. Assumption 2(ii) states only coordinate-wise Lipschitz continuity: $\nabla_x f_i(\cdot, \theta)$
     is $L_{f,x}$-Lipschitz in $x$ for fixed $\theta$, and $\nabla_\theta f_i(x, \cdot)$ is
     $L_{f,\theta}$-Lipschitz in $\theta$ for fixed $x$. However, the proofs of Proposition 3
     (`PR-smooth`), Lemma 5 (`LE-hyper-heterogeneity`), and the hypergradient error bounds evaluate
     differences of $\nabla_x f_i$ and $\nabla_\theta f_i$ when both $x$ and $\theta$ vary, using
     joint Lipschitz continuity in $(x, \theta)$.
  2. Assumption 3(ii) states only that $\nabla_\theta g_i(x, \cdot)$ is $L_{g,\theta}$-Lipschitz in
     $\theta$ for fixed $x$, whereas the proof of Lemma 18 (`LE-ThetaStar`) bounds
     $\|\nabla_\theta g_i(x_i^k, \theta_i^k) - \nabla_\theta g_i(\bar{x}^k, \theta_i^k)\|$ by
     $L_{g,\theta} \|x_i^k - \bar{x}^k\|$, which requires joint Lipschitz continuity of
     $\nabla_\theta g_i$ in $(x, \theta)$.
- **Formal counterexamples**:
  - `Papers.arxiv_2312_14690.erratum_assOutlevel_coordwise_disproves_pr_smooth`: on $m = n = p = 1$
    with $g(x,\theta) = \frac{1}{2}\theta^2$ and
    $f(x,\theta) = x\theta\log\bigl(\frac{x^2 + \theta^2 + \varepsilon^2}{x^2 + \theta^2 + 1}\bigr)$
    ($\varepsilon = e^{-20}$), all literal hypotheses of Assumptions 2 and 3 hold with
    $L_{f,x} = L_{f,\theta} = 6$, $C_{f,\theta} = 2$, and
    $\mu_g = L_{g,\theta} = L_{g,x\theta} = L_{g,\theta\theta} = C_{g,x\theta} = 1$, yet the
    Proposition 3 (`PR-smooth`) Lipschitz claim $\|v_0^*(x) - v_0^*(x')\| \le L_{v^*} \|x - x'\|$
    fails at $x = \varepsilon e_0$, $x' = 0$.
  - `Papers.arxiv_2312_14690.erratum_assInnerlevel_coordwise_disproves_le_theta_star`: on $m = 2$,
    $n = p = 1$ with $W = \frac{1}{2}\mathbf{1}\mathbf{1}^\top$, $f_i \equiv 0$,
    $g_i(x,\theta) = \frac{1}{2}\theta^2 + 100 x\theta$, deterministic oracles, and initialization
    $x_0^0 = e_0$, $x_1^0 = -e_0$, $\theta_i^0 = 0$, all literal hypotheses of Assumptions 1–3 and 5
    hold with $L_{g,\theta} = 1$, $C_{g,x\theta} = 100$, yet the Lemma 18 (`LE-ThetaStar`) one-step
    inner tracking inequality fails at $k = 0$ ($\mathrm{LHS} = 5000 > 16 = \mathrm{RHS}$).
- **Repair**: `AssOutlevel` and `AssInnerlevel` in `Papers/arxiv_2312_14690/Problem.lean` state joint
  Euclidean Lipschitz continuity of $\nabla_x f_i$, $\nabla_\theta f_i$, and $\nabla_\theta g_i$ in
  $(x, \theta)$.

---

### 2. Missing Upper Bound on $\lambda$ in Lemma 17 (`LE-Vstar`)

- **Source location**: Lemma 17 (`LE-Vstar`, Eq. `EQ-lambda`, `LoPA_jmrl.tex:1087–1091`).
- **Discrepancy**: Lemma 17 (`LE-Vstar`) requires only $\lambda < 1/\mu_g$, omitting the standard
  gradient-step contraction condition $\lambda \le 2/(\mu_g + L_{g,\theta})$ needed to ensure
  $\|I - \lambda \nabla_{\theta\theta}^2 g_i(x, \theta)\| \le 1 - \mu_g \lambda$. When
  $2/(\mu_g + L_{g,\theta}) < \lambda < 1/\mu_g$, the linear iteration $v^{k+1} = v^k - \lambda
  (\nabla_{\theta\theta}^2 g(x,\theta) v^k - \nabla_\theta f(x,\theta))$ overshoots and diverges.
- **Formal counterexample**:
  - `Papers.arxiv_2312_14690.erratum_le_vstar_step_size_counterexample`: on $m = n = p = 1$ with
    $W = [1]$, $f \equiv 0$, $g(x,\theta) = 5\theta^2$ ($\mu_g = 1$, $L_{g,\theta} = 10$),
    deterministic oracles, $v^0 = e_0$, and $\lambda = 1/2 \in (2/11, 1)$, the $k = 0$ iterate is
    $v^1 = -4 e_0$, yielding $\|v^1 - v^*(\bar{x}^1)\|^2 = 16 > 1/2$ in violation of Eq. `EQ-v*-v`.
- **Repair**: `le_vstar_error` in `Papers/arxiv_2312_14690/InnerTracking.lean` (and the step-size
  predicates `ValidLGStepsizes` and `ValidGTStepsizes`) requires
  $0 < \lambda \le 2/(\mu_g + L_{g,\theta})$.

---

### 3. Telescoping Index $V^0 - \mathbb{E}[V^{K+1}]$ and Printed `LoPA-LG` Lyapunov Weights in Theorems 6 and 9

- **Source locations**: Theorem 6 (`TH-1`, `EQ-TH-1-INQ`, `LoPA_jmrl.tex:847–850`), Theorem 9
  (`TH-2`, `EQ-TH-2-INQ`, `LoPA_jmrl.tex:900`), and Appendix B.1 (`LoPA_jmrl.tex:2173–2174, 2229`).
- **Discrepancy**:
  1. Summing the one-step Lyapunov descent inequality over $k = 0, \dots, K$ yields the telescoping
     difference $V^0 - \mathbb{E}[V^{K+1}]$, whereas the printed displays `EQ-TH-1-INQ` and
     `EQ-TH-2-INQ` write $V^0 - V^K$. At $K = 0$, $V^0 - V^0 = 0$ forces the deterministic
     zero-heterogeneity right-hand side to vanish even when $\nabla\Phi(\bar{x}^0) \neq 0$.
  2. In Theorem 6 (`TH-1`), substituting $L_{fg,x} d_3 r_z + d_1 q_x + d_2 p_x = \varphi\tau$ into
     the appendix definition $d_5 = 2(\varphi\tau)\frac{2\alpha}{\tau(1-\rho)}$
     (`LoPA_jmrl.tex:2174`) gives $d_5 = \frac{4\varphi\alpha}{1-\rho}$ rather than the printed
     $\frac{2\varphi\alpha}{1-\rho}$ (`LoPA_jmrl.tex:850`). Likewise, matching the consensus
     heterogeneity term $d_5 \frac{6\tau\alpha^2}{1-\rho} \frac{b^2}{m}$ requires
     $d_4 = \frac{24\varphi\tau\alpha^3}{(1-\rho)^2\gamma}$ (power $\alpha^3$, not $\alpha^4$) and
     $\vartheta = \frac{24\varphi}{(1-\rho)^2}$ (not $\frac{24\alpha\varphi}{(1-\rho)^2\gamma}$).
- **Formal counterexamples**:
  - `Papers.arxiv_2312_14690.erratum_th_1_telescoping_counterexample` and
    `Papers.arxiv_2312_14690.erratum_th_2_telescoping_counterexample`: on $m = n = p = 1$ with
    $W = [1]$, $f(x,\theta) = \frac{1}{2}x^2$, $g(x,\theta) = \frac{1}{2}\theta^2$, deterministic
    oracles, and $x^0 = z^0 = y^0 = e_0$, the literal $V^0 - V^K$ inequalities fail at $K = 0$
    ($1 \le 0$) for every positive step-size choice and any Lyapunov weights.
  - `Papers.arxiv_2312_14690.erratum_th_1_printed_weights_mismatch`: proves for all
    $\varphi, \tau, \gamma > 0$, $0 < \alpha < 1$, and $\rho < 1$ that
    $d_5 = 4\varphi\alpha/(1-\rho) \neq 2\varphi\alpha/(1-\rho)$ and
    $d_5 \cdot 6\tau\alpha^2/(1-\rho) \neq \bigl(24\varphi\tau\alpha^4/((1-\rho)^2\gamma)\bigr)\gamma$.
- **Repair**: `th_1_of_stepsizes`, `th_1`, `th_2_of_stepsizes`, and `th_2` use the exact
  telescoping term $V^0 - \mathbb{E}[V^{K+1}]$, and `lgD4`, `lgD5`, and `varthetaLG` in
  `Papers/arxiv_2312_14690/ConvergenceLG.lean` use the consistent weights
  $d_4 = 24\varphi\tau\alpha^3/((1-\rho)^2\gamma)$, $d_5 = 4\varphi\alpha/(1-\rho)$, and
  $\vartheta = 24\varphi/(1-\rho)^2$.

---

### 4. Missing Lower-Boundedness Hypothesis on $\Phi$ in Corollaries 7, 10, 13, and 14

- **Source locations**: Corollaries 7, 10, 13, and 14 (`CO-1`, `CO-2`, `CO-3`, `CO-4`,
  `LoPA_jmrl.tex:857–984`).
- **Discrepancy**: Converting $V^0 - \mathbb{E}[V^{K+1}]$ into a horizon-independent constant upper
  bound requires $\Phi$ to be bounded below ($\exists \Phi_{\min} \in \mathbb{R},\, \forall x,\,
  \Phi_{\min} \le \Phi(x)$). This property is not implied by Assumptions 1–5; without it,
  $\|\nabla\Phi(\bar{x}^k)\|^2$ need not decay to $0$ as $K \to \infty$.
- **Formal counterexample**:
  - `Papers.arxiv_2312_14690.erratum_corollaries_unbounded_below_counterexample`: on $m = n = p = 1$
    with $W = [1]$, $f(x,\theta) = x$, $g(x,\theta) = \frac{1}{2}\theta^2$, and deterministic
    oracles, Assumptions 1–5 all hold with zero heterogeneity and zero variance, yet
    $\frac{1}{K+1}\sum_{k=0}^K \mathbb{E}[\|\nabla\Phi(\bar{x}^k)\|^2] = 1$ identically for every
    scheme (`LoPA-LG` or `LoPA-GT`), every step-size tuple, every initialization, and every horizon
    $K \in \mathbb{N}$.
- **Repair**: All formalized statements of Corollaries 7, 10, 13, and 14 (`co_1_explicit`,
  `co_1_kappa_rate`, `co_2_explicit`, `co_2_kappa_rate`, `co_3_explicit`, `co_3_kappa_rate`,
  `co_4_explicit`, `co_4_kappa_rate`) include the explicit lower-boundedness hypothesis
  `∀ x, phiMin ≤ globalObjective f g x`.

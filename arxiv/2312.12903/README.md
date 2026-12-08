# Universal Approximation of Dynamical System Control Families (`arXiv:2312.12903v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Minimal Control Family of Dynamical Systems for Universal Approximation*
- **Author(s)**: Yifei Duan, Yongqiang Cai
- **Copyright**: Copyright © 2023 Yifei Duan, Yongqiang Cai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.12903 (`arXiv:2312.12903v2`); arXiv eess.SY (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized target**: All compiled definitions, propositions, lemmas, theorems, corollaries, and Remark 1 in `root.tex` (`arXiv:2312.12903v2`, 1,078 compiled lines; 23 core numbered/named statements plus Remark 1). Section 4.6 (`Universal interpolation property`) contains only prose discussion of future work and zero formal claims.
- **Errata repaired and documented**: Two mathematical errata in `root.tex` (`arXiv:2312.12903v2`) are proved false via explicit counterexamples on canonical carriers and proved in repaired form; see [Formalization Notes](#formalization-notes).
- **Namespace & Carriers**: Every declaration lives strictly inside `namespace Papers.arxiv_2312_12903`, built over `EuclideanSpace ℝ (Fin d)` (`Vec d`), `TauCeti.flowOfLipschitz`, `Diffeomorph`, `Diffeomorph.IsOrientationPreserving`, `Real.relu`, and the universal approximation theorems in `PaperLib.NumericalAnalysis.NeuralNetwork.NonPolynomialUniversal`.

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2312_12903/`](Papers/arxiv_2312_12903/) | Top-level umbrella re-exporting all 12 formalization modules |
| [`Defs.lean`](Papers/arxiv_2312_12903/Defs.lean) | UAP (`HasCUAP`, `HasLpUAP`), `composition_approximation`, `flowMap`, `DiffZero`, `ControlFamily`, `flowHypothesisSpace`, nonlinearity classes, leaky-ReLU, and $\mathcal{F}_0, \mathcal{F}_1, \mathcal{F}_2$ |
| [`CandidateFlows.lean`](Papers/arxiv_2312_12903/CandidateFlows.lean) | Table 1 flow formulas, Eqs. (13)–(14), Remark 1, Lemma 1 (`mem_flowHypothesisSpace_linear_iff`), Lemma 2 (`vecLeakyRelu_approx_reluControlFamily`), Lemma 3 (repaired `twoPiecewiseLinear_approx_reluControlFamily` and `not_twoPiecewiseLinear_approx_with_last_index`) |
| [`OdeSplitting.lean`](Papers/arxiv_2312_12903/OdeSplitting.lean) | Lemma 4 (`ode_error_estimation`), Lemma 5 (`splitting_method_convergence`), and Lemma 6 (`flow_sum_approx`) |
| [`DiffeoFlowApprox.lean`](Papers/arxiv_2312_12903/DiffeoFlowApprox.lean) | Proposition 3 (`hasCUAP_flowHypothesisSpace_of_dense`) and Theorem 1 (`hasCUAP_flowHypothesisSpace_of_dense_span`) |
| [`WhitneyGraphDiffeo.lean`](Papers/arxiv_2312_12903/WhitneyGraphDiffeo.lean) | Whitney graph diffeomorphism approximation (`exists_linear_diffZero_approx_continuousOn`) |
| [`DiffeoContinuousApprox.lean`](Papers/arxiv_2312_12903/DiffeoContinuousApprox.lean) | Brenier–Gangbo $L^p$-density of $\mathrm{Diff}_0(\mathbb{R}^d)$ (`exists_diffZero_lp_approx_of_continuousOn`) |
| [`MainTheorems.lean`](Papers/arxiv_2312_12903/MainTheorems.lean) | Lemma 7 (`exists_line_not_isAffine1D_of_not_isAffineScalar`), Theorem 2 Part 1 (`hasCUAP_flowHypothesisSpace_affineControlFamily`), Lemma 8 (`hasCUAP_flowHypothesisSpace_symmReluControlFamily_one`, `not_hasCUAP_flowHypothesisSpace_reluControlFamily_one`), Theorem 3 (`hasCUAP_flowHypothesisSpace_reluControlFamily`, `hasCUAP_flowHypothesisSpace_symmReluControlFamily`, `hasCUAP_flowHypothesisSpace_reluControlFamily_iff_two_le`) |
| [`DiagAffineUAP.lean`](Papers/arxiv_2312_12903/DiagAffineUAP.lean) | Theorem 2 Part 2 (`hasCUAP_flowHypothesisSpace_diagAffineControlFamily`, `hasCUAP_flowHypothesisSpace_restAffineControlFamily`) |
| [`LieBracketFlows.lean`](Papers/arxiv_2312_12903/LieBracketFlows.lean) | Definition 4 (`ControlFamily.IsSmooth`, `vecLieBracket`, `LieBracketClosure`, `ControlFamily.IsLieBracketGenerating`) and 4-flow commutator approximation (`commutator_flow_approx`) |
| [`LieBracketApprox.lean`](Papers/arxiv_2312_12903/LieBracketApprox.lean) | Inductive cutoff-flow approximation over iterated Lie brackets (`ApproxCutoffFlowable`, `approx_flowMap_cutoff_of_lieBracketClosure`) |
| [`LieBracketUAP.lean`](Papers/arxiv_2312_12903/LieBracketUAP.lean) | Corollary 1 (`hasCUAP_flowHypothesisSpace_of_dense_lie`) |
| [`Applications.lean`](Papers/arxiv_2312_12903/Applications.lean) | Corollaries 2–5 (`not_hasCUAP_flowHypothesisSpace_unsignedFiniteSymmReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteSymmReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteReluFamily_iff_two_le`, `exists_piecewiseConstControl_approx_diffZero`, `isCoordNonlinear_of_nonempty_bounded_zeroSet`, `hasLpUAP_flowHypothesisSpace_of_restrictedAffine_span`, `hasCUAP_fixedProjectedFlowHypothesisSpace`, `hasCUAP_projectedFlowHypothesisSpace`) |

## Statement Inventory

| Source Location (`root.tex`) | Paper Statement | Lean Declaration(s) |
| :--- | :--- | :--- |
| Definition 1 (`101–112`) | $C(\Omega)$-UAP and $L^p(\Omega)$-UAP | `HasCUAP`, `HasLpUAP` |
| Proposition 1 (`127–131`, `th:composition_approximation`) | Composition stability of uniform approximation | `composition_approximation` |
| Proposition 2 (`144–146`) | Group law for autonomous Lipschitz flows | `flowMap_zero`, `flowMap_add`, `flowMap_comp` |
| Section 2.2 (`158`) | Orientation-preserving diffeomorphisms $\mathrm{Diff}_0(\mathbb{R}^d)$ | `DiffZero`, `diffZeroFunSet` |
| Definition 2 (`161–182`) | Control families, invariance, hypothesis space $\mathcal{H}(\mathcal{F})$ | `ControlFamily`, `flowHypothesisSpace` |
| Proposition 3 (`193–197`, `th:UAP_F_to_HF`) | Dense $\mathcal{F}$ gives $C$-UAP for $\mathrm{Diff}_0(\mathbb{R}^d)$ | `hasCUAP_flowHypothesisSpace_of_dense` |
| Theorem 1 (`204–211`, `th:UAP_span_F_to_HF`) | Dense $\mathrm{span}(\mathcal{F})$ (symmetric) gives $C(\Omega)$-UAP | `hasCUAP_flowHypothesisSpace_of_dense_span` |
| Definition 3 (`222–229`) | Nonlinear, coordinate nonlinear, fully coordinate nonlinear | `IsNonlinear`, `IsCoordNonlinear`, `IsFullyCoordNonlinear` |
| Theorem 2 Part 1 (`232–235`, `670–683`, `th:UAP_affine`) | $C$-UAP for $\mathcal{H}(\mathcal{F}_{\mathrm{aff}}(f))$ | `hasCUAP_flowHypothesisSpace_affineControlFamily` |
| Theorem 2 Part 2 (`234–235`, `757–852`, `th:UAP_affine`) | $C$-UAP for $\mathcal{H}(\mathcal{F}_{\mathrm{diag}}(f))$ and $\mathcal{H}(\mathcal{F}_{\mathrm{rest}}(f))$ | `hasCUAP_flowHypothesisSpace_diagAffineControlFamily`, `hasCUAP_flowHypothesisSpace_restAffineControlFamily` |
| Theorem 3 (`252–255`, `708–755`, `th:UAP_ReLU_family`) | $C$-UAP for $\mathcal{H}(\mathcal{F}_2)$ and for $\mathcal{H}(\mathcal{F}_1)$ iff $d \ge 2$ | `hasCUAP_flowHypothesisSpace_symmReluControlFamily`, `hasCUAP_flowHypothesisSpace_reluControlFamily`, `hasCUAP_flowHypothesisSpace_reluControlFamily_iff_two_le` |
| Table 1 (`288–305`) & Eqs. (13)–(14) | Explicit affine and $\pm\mathrm{ReLU}$ flows, conjugation, shifts | `flowMap_linear`, `flowMap_const`, `flowMap_reluVec`, `flowMap_neg_reluVec`, `flowMap_conj`, `flowMap_translate` |
| Remark 1 (`313–343`, `th:real_log_matrix`) | Real matrix logarithms of conjugates, diagonals, transvections | `linear_conj_of_exp`, `posDiagonal_mem_flowHypothesisSpace_linear`, `signDiagonal_mem_flowHypothesisSpace_linear`, `transvection_mem_flowHypothesisSpace_linear` |
| Lemma 1 (`344–355`, `th:represent_HF0`) | $\mathcal{H}(\mathcal{F}_0) = \{x \mapsto Wx + b \mid \det W > 0\}$ | `mem_flowHypothesisSpace_linear_iff` |
| Lemma 2 (`365–444`, `th:ReLU_flow`) | Vector leaky-ReLU in $\mathcal{H}(\mathcal{F}_1)$ on compacts ($d \ge 2$) | `vecLeakyRelu_approx_reluControlFamily` |
| Lemma 3 (`459–540`, `th:T_as_flowmap`) | Two-piecewise linear map $T^{(j)}$ in $\mathcal{H}(\mathcal{F}_1)$ (repaired) | `twoPiecewiseLinear_approx_reluControlFamily`, `not_twoPiecewiseLinear_approx_with_last_index` |
| Lemma 4 (`546–558`, `976–1020`, `th:ODE_error_estimation`) | Enlarged-domain ODE stability estimate | `ode_error_estimation` |
| Lemma 5 (`580–583`, `1022–1058`, `th:split_method`) | Convergence of sequential Euler splitting | `splitting_method_convergence` |
| Lemma 6 (`592–624`, `th:flow_sum_f`) | Lie–Trotter approximation of nonnegative linear combination flows | `flow_sum_approx` |
| Lemma 7 (`643–664`, `th:nonlinear_function`) | 1D non-affine slice along $\mathbb{R} e_i$ from nonlinear scalar map | `exists_line_not_isAffine1D_of_not_isAffineScalar` |
| Lemma 8 (`691–704`, `th:HF1and2_d=1`) | $d = 1$: $\mathcal{H}(\mathcal{F}_2)$ has UAP; $\mathcal{H}(\mathcal{F}_1)$ does not | `hasCUAP_flowHypothesisSpace_symmReluControlFamily_one`, `not_hasCUAP_flowHypothesisSpace_reluControlFamily_one` |
| Definition 4 (`864–877`, `def:Lie_family`) | Lie bracket-generating control family | `ControlFamily.IsSmooth`, `vecLieBracket`, `LieBracketClosure`, `ControlFamily.IsLieBracketGenerating` |
| Corollary 1 (`888–891`, `th:UAP_Lie_F_to_HF`) | Dense $\mathrm{Lie}(\mathcal{F})$ gives $C(\Omega)$-UAP for $\mathrm{Diff}_0(\mathbb{R}^d)$ | `hasCUAP_flowHypothesisSpace_of_dense_lie` |
| Corollary 2 (`906–909`, `th:th:UAP_ReLU_family_corollary`) | Finite generator families (counterexample & symmetrized repair) | `not_hasCUAP_flowHypothesisSpace_unsignedFiniteSymmReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteSymmReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteReluFamily_iff_two_le` |
| Corollary 3 (`926–930`, `th:th:UAP_ReLU_family_corollary_2`) | Piecewise-constant control $u(t) \in \mathbb{R}^{d^2 + d + 1}$ | `exists_piecewiseConstControl_approx_diffZero` |
| Corollary 4 (`936–939`, `th:UAP_well_function`) | $L^p$-UAP for continuous maps via restricted affine invariance | `isCoordNonlinear_of_nonempty_bounded_zeroSet`, `hasLpUAP_flowHypothesisSpace_of_restrictedAffine_span` |
| Corollary 5 (`954–958`) | $C$-UAP for continuous maps with $d \ge \max(2n_x + 1, n_y)$ | `hasCUAP_fixedProjectedFlowHypothesisSpace`, `hasCUAP_projectedFlowHypothesisSpace` |

## Formalization Notes

This note records mathematical errata identified while formalizing Yifei Duan and Yongqiang Cai, *A Minimal Control Family of Dynamical Systems for Universal Approximation* (`arXiv:2312.12903v2`, compiled source `root.tex`).

### 1. Index Typo in Lemma 3 (`root.tex:461`)

* **Compiled claim (`arXiv:2312.12903v2`, `root.tex:459–462`, Lemma 3)**:
  Lemma 3 states that for $d \ge 2$, $\alpha > 0$, and $\max(1, \alpha)|a w_d| < 1$, for every compact domain $\mathcal{K} \subset \mathbb{R}^d$ there exists $\Phi \in \mathcal{H}(\mathcal{F}_1)$ agreeing with $T^{(j)}$ on $\mathcal{K}$, where $T^{(j)}$ updates the $j$-th coordinate via $y^{(j)} = x^{(j)} + a \sigma_\alpha(w \cdot x + \beta)$ (`root.tex:454`). In addition, line 538 writes $\vec{\boldsymbol{\gamma}} = ((1 + \alpha a w_d a)/(1 + a w_d), 1, \dots, 1)$ with a duplicated factor $a$.
* **Mathematical obstruction**:
  The assumption $\max(1, \alpha)|a w_d| < 1$ constrains the last coordinate weight $w_d$ rather than the modified coordinate weight $w_j$. When $j \neq d$, $T^{(j)}$ need not even be injective: taking $d = 2$, $j = 0$ (first coordinate in $0$-based indexing), $w = e_0$, $a = -1$, $\beta = 0$, and $\alpha = 1$, we have $\max(1, \alpha)|a w_1| = 0 < 1$, yet $T^{(0)}(e_0) = (1 - 1, 0) = (0, 0) = T^{(0)}(0)$. Since every map in $\mathcal{H}(\mathcal{F}_1)$ is a finite composition of global Lipschitz ODE flows and therefore injective, no $\Phi \in \mathcal{H}(\mathcal{F}_1)$ can match $T^{(0)}$ on the closed unit ball around $0$.
* **Lean counterexample**:
  `Papers.arxiv_2312_12903.not_twoPiecewiseLinear_approx_with_last_index` in [`CandidateFlows.lean`](Papers/arxiv_2312_12903/CandidateFlows.lean).
* **Repaired statement & proof**:
  Replacing $|a w_d|$ with $|a w_j|$ — i.e., $\max(1, \alpha)|a w_j| < 1$, matching line 458 ($1 + a w_j > 0$ and $1 + \alpha a w_j > 0$) and fixing the duplicated factor $a$ in $\gamma_1 = (1 + \alpha a w_j)/(1 + a w_j)$ — makes Lemma 3 hold for all $j \in \mathrm{Fin}\, d$, proved in `Papers.arxiv_2312_12903.twoPiecewiseLinear_approx_reluControlFamily` (`CandidateFlows.lean`).

### 2. Omitted $\pm$ Signs in Corollary 2 (`root.tex:900–909`)

* **Compiled claim (`arXiv:2312.12903v2`, `root.tex:900–909`, Corollary 2)**:
  Eq. (17) defines the finite generator family
  $$\mathcal{F}^*_0 = \{ x \mapsto E_{ij} x \text{ or } x \mapsto e_i \mid i, j = 1, \dots, d \}$$
  without $\pm$ signs, and defines $\mathcal{F}^*_1 := \mathcal{F}^*_0 \cup \{\mathrm{ReLU}\}$ and $\mathcal{F}^*_2 := \mathcal{F}^*_0 \cup \{\pm \mathrm{ReLU}\}$. Corollary 2 states that $\mathcal{H}(\mathcal{F}^*_2)$ has the $C$-UAP for $\mathrm{Diff}_0(\mathbb{R}^d)$ and $\mathcal{H}(\mathcal{F}^*_1)$ has the $C$-UAP for $\mathrm{Diff}_0(\mathbb{R}^d)$ if and only if $d \ge 2$.
* **Mathematical obstruction**:
  By the paper's definition of the flow-map hypothesis space (`root.tex:174–182`), flow durations are restricted to $\tau_r \ge 0$. Every generator $f \in \mathcal{F}^*_0 \cup \{\pm \mathrm{ReLU}\}$ preserves nonnegativity of coordinates under forward-time evolution $\tau \ge 0$:
  - for $f(x) = E_{ij} x$, $(e^{\tau E_{ij}})_{rc} \ge 0$ for all $\tau \ge 0$;
  - for $f(x) = e_i$, $\phi_{e_i}^\tau(x) = x + \tau e_i \ge x \ge 0$ for $x \in [0, \infty)^d$ and $\tau \ge 0$;
  - for $f(x) = \pm \mathrm{ReLU}(x)$, $\phi_{\pm\mathrm{ReLU}}^\tau(x) = e^{\pm \tau} x$ on $[0, \infty)^d$.
  Consequently, for every $d \ge 1$ and every $h \in \mathcal{H}(\mathcal{F}^*_0 \cup \{\pm \mathrm{ReLU}\})$, $h([0, \infty)^d) \subseteq [0, \infty)^d$. In particular, $h(0) \in [0, \infty)^d$, so no $h \in \mathcal{H}(\mathcal{F}^*_0 \cup \{\pm \mathrm{ReLU}\})$ can approximate the orientation-preserving diffeomorphism $\Phi(x) = x - (1, \dots, 1)$ within $1/2$ on $\Omega = \{0\}$. (Nor does $\mathrm{span}(\mathcal{F}^*_0) = \mathcal{F}_0$ suffice by itself, because Lemma 6 requires nonnegative linear combinations when a control family is not symmetric.)
* **Lean counterexample**:
  `Papers.arxiv_2312_12903.not_hasCUAP_flowHypothesisSpace_unsignedFiniteSymmReluFamily` in [`Applications.lean`](Papers/arxiv_2312_12903/Applications.lean) (together with the invariance lemma `nonneg_flow_unsignedFiniteSymmReluFamily`).
* **Repaired statement & proof**:
  Replacing $\mathcal{F}^*_0$ by the symmetric finite family
  $$\mathcal{F}^{*, \pm}_0 = \{ x \mapsto \pm E_{ij} x,\ x \mapsto \pm e_i \mid i, j = 1, \dots, d \}$$
  (`signedFiniteLinearFamily`) ensures $\mathcal{F}_0 = \mathrm{span}_{\ge 0}(\mathcal{F}^{*, \pm}_0)$, so Lemma 6 yields all linear flows in the closure of $\mathcal{H}(\mathcal{F}^{*, \pm}_0)$. Both $\mathcal{H}(\mathcal{F}^{*, \pm}_2)$ (for all $d \ge 0$) and $\mathcal{H}(\mathcal{F}^{*, \pm}_1)$ (if and only if $d \ge 2$) satisfy the $C(\Omega)$-UAP for $\mathrm{Diff}_0(\mathbb{R}^d)$, proved in `hasCUAP_flowHypothesisSpace_signedFiniteSymmReluFamily`, `hasCUAP_flowHypothesisSpace_signedFiniteReluFamily`, and `hasCUAP_flowHypothesisSpace_signedFiniteReluFamily_iff_two_le` (`Applications.lean`).

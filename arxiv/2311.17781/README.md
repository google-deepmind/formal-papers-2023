# Propagate & Distill: Towards Effective Graph Learners Using Propagation-Embracing MLPs (`arXiv:2311.17781v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical definitions, propagation
operators, distillation objectives, graph signal denoising optimization analysis, and homophilous
self-correction theorems from *Propagate & Distill: Towards Effective Graph Learners Using
Propagation-Embracing MLPs* by Yong-Min Shin and Won-Yong Shin (`arXiv:2311.17781v1`), proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two statement discrepancies in Appendix H (`\label{section:theoreticalanalysis}`,
`main.tex`) of *Propagate & Distill: Towards Effective Graph Learners
Using Propagation-Embracing MLPs* by Yong-Min Shin and Won-Yong Shin (`arXiv:2311.17781v1`),
together with their Lean 4 counterexamples and sharp formulations in
`Papers/arxiv_2311_17781/SelfCorrection.lean`.

### 1. Closed Left-Endpoint Bracket in Theorem H.1 (Equation (8)) and Corollary H.2 (Equation (20))

- **Compiled location**: Appendix H, Theorem H.1 (`\label{theorem:smoothingcorrectionwitherror}`,
  Equation (8) `\label{equation:smoothingcorrectionwitherror}`, `main.tex` lines 789–797) and
  Corollary H.2 (`\label{corollary:appendix}`, Equation (20), `main.tex` lines 958–965), compared
  with their proof derivations in Equation (18) (`main.tex` lines 939–943) and Equation (23)
  (`\label{equation:qwithgoodteacher}`, `main.tex` lines 973–982).
- **Note**: Under the standing assumptions of Appendix H ($d$-regular graph with
  homophily $h \in [0, 1]$, teacher confidence $1 / |\mathcal{Y}| < p \le 1$ including the one-hot
  case $p = 1$ noted at `main.tex` line 894, target-node score $0 < q < 1 / |\mathcal{Y}|$, and
  $\gamma \in (0, 1)$), the proofs define self-correction at $v_*$ as strict post-propagation
  dominance $\beta_{q,\epsilon} > \beta'_{q,\epsilon}$ (line 939) and $\beta_q > \beta'_q$ (line
  973), deriving the strict lower bounds
  $$q > \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1 - \gamma}(C - b(\epsilon)) \qquad \text{and} \qquad q > \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1 - \gamma} C$$
  via the conservative approximation $(|\mathcal{Y}| - 2) / (|\mathcal{Y}| - 1) \approx 1$. Theorem
  H.1 and Corollary H.2, however, write closed brackets
  $[\max(0, \dots), 1 / |\mathcal{Y}|]$. Because the $(|\mathcal{Y}| - 2) / (|\mathcal{Y}| - 1)$
  approximation introduces a nonnegative slack that vanishes on the boundary $h = 1, p = 1$ (for
  $\epsilon \in (0, 1)$) and whenever $p = 1$ or $h = 1$ (for $\epsilon = 0$), evaluating at the
  closed left endpoint whenever the affine lower bound $1 / |\mathcal{Y}| - \frac{\gamma}{1 - \gamma}(C - b(\epsilon))$
  (respectively $1 / |\mathcal{Y}| - \frac{\gamma}{1 - \gamma} C$) is nonnegative yields an exact
  tie $\beta_{q,\epsilon} = \beta'_{q,\epsilon} = 1 / |\mathcal{Y}|$ (respectively
  $\beta_q = \beta'_q = 1 / |\mathcal{Y}|$) rather than strict dominance.
- **Counterexamples and sharp formulations**:
  - `Papers.arxiv_2311_17781.corollary_appendix_left_endpoint_tie` constructs a 12-vertex,
    3-class, 5-regular graph (`benchmarkHomophilousGraph`, $h = 3/5$) with $p = 1$, $\gamma = 1/2$,
    and $q = 1/15 \in (0, 1/3)$ equal to the left endpoint of Equation (20), where every class
    receives post-propagation score $1/3$.
  - `Papers.arxiv_2311_17781.corollary_appendix_left_endpoint_tie_of_homophily_one` constructs a
    12-vertex, 3-class, 3-regular graph (`benchmarkUnitHomophilyGraph`, $h = 1$) with strict
    confidence $p = 2/3 < 1$, $\gamma = 1/3$, and $q = 1/6 \in (0, 1/3)$ equal to the left endpoint
    of Equation (20), where every class receives post-propagation score $1/3$.
  - `Papers.arxiv_2311_17781.theorem_smoothing_correction_left_endpoint_tie` constructs a
    12-vertex, 3-class, 3-regular graph (`benchmarkUnitHomophilyGraph`, $h = 1$) with $p = 1$,
    $\gamma = 2/7$, $\epsilon = 1/4$, and $q = 1/6 \in (0, 1/3)$ equal to the left endpoint of
    Equation (8), where every class receives post-propagation score $1/3$ under
    `epsPerturbedTeacherMatrix`.
  - `Papers.arxiv_2311_17781.theorem_smoothing_correction_discrete_left_endpoint_tie` constructs
    a 15-vertex, 3-class, 4-regular graph (`benchmarkUnitHomophilyDiscreteGraph`, $h = 1$) with
    deterministic predictions (`benchmarkUnitHomophilyDiscretePred`) satisfying both
    `IsGlobalErrorRate` ($7 = \frac{1}{2}(15 - 1)$ errors outside $v_* = (0, 0)$) and
    `IsUniformNeighborError` at $\epsilon = 1/2$, $p = 1$, $\gamma = 1/2$, and
    $q = 1/6 \in (0, 1/3)$, where every class receives post-propagation score $1/3$ under
    `discreteTeacherMatrix`.
  - Both strict-inequality formulations (`theorem_smoothing_correction_with_error_strict`,
    `theorem_smoothing_correction_with_error_expected_strict`,
    `theorem_smoothing_correction_with_error_discrete_strict`, `corollary_appendix_strict`, matching
    Equations (18) and (23)) and closed-interval formulations
    (`theorem_smoothing_correction_with_error`, `theorem_smoothing_correction_with_error_expected`,
    `theorem_smoothing_correction_with_error_discrete`, `corollary_appendix`, proving weak dominance
    `≤` across the closed interval and strict dominance `<` whenever $h < 1 \lor p < 1$ for
    $\epsilon \in (0, 1)$, and whenever $h < 1$ and $p < 1$ for $\epsilon = 0$) are proved.

### 2. Global Error Count vs. Expected / Neighbor-Balanced Discrepancies in Theorem H.1

- **Compiled location**: Appendix H, Theorem H.1 (`\label{theorem:smoothingcorrectionwitherror}`,
  `main.tex` lines 786–797) and its proof (`main.tex` lines 921–938).
- **Note**: The prose preceding Theorem H.1 (`main.tex` lines 786–788) introduces
  an error rate $\epsilon \in (0, 1)$ assuming both a global count of $\epsilon(|\mathcal{V}| - 1)$
  incorrectly predicted nodes outside $v_*$ and class-independent error probabilities, while the
  statement of Theorem H.1 mentions only that the teacher provides incorrect predictions for
  $\epsilon(|\mathcal{V}| - 1)$ nodes other than $v_*$. In the proof (`main.tex` lines 923–936),
  each class fiber of $v_*$'s neighborhood $N_G(v_*)$ has an exact fraction $1 - \epsilon$ of
  uncorrupted neighbors and $\epsilon / (|\mathcal{Y}| - 1)$ of neighbors corrupted into each wrong
  class. Under an arbitrary deterministic placement of $\epsilon(|\mathcal{V}| - 1)$ errors
  (`IsGlobalErrorRate`), errors may concentrate inside $N_G(v_*)$ toward a single wrong class so
  that $v_*$'s prediction is not corrected.
- **Counterexample and sharp formulations**:
  - `Papers.arxiv_2311_17781.theorem_smoothing_correction_adversarial_global_error` exhibits a
    deterministic prediction assignment (`benchmarkAdversarialPred`) on the 39-vertex, 3-class,
    20-regular graph `benchmarkDiscreteGraph` ($h = 3/5$) with $19 = \frac{1}{2}(39 - 1)$ errors
    outside $v_* = (0, 0)$ ($\epsilon = 1/2$, $p = 9/10$, $\gamma = 9/10$, $q = 1/4$) satisfying
    all numerical conditions of Theorem H.1, yet post-propagation score $7/100$ on true class $0$ is
    strictly smaller than $339/400$ on class $1$.
  - Under the i.i.d. class-independent random error distribution `corruptedLabelWeight` (for which
    `expected_error_count_corruptedLabelWeight` proves the expected global error count outside $v_*$
    is $\epsilon(|\mathcal{V}| - 1)$), self-correction holds unconditionally in expectation
    (`theorem_smoothing_correction_with_error_expected_strict`,
    `theorem_smoothing_correction_with_error_expected`,
    `theorem_smoothing_correction_with_error_strict`,
    `theorem_smoothing_correction_with_error`).
  - For deterministic prediction realizations, self-correction holds under the proof's fiberwise
    neighbor condition `IsUniformNeighborError`
    (`theorem_smoothing_correction_with_error_discrete_strict`,
    `theorem_smoothing_correction_with_error_discrete`), jointly instantiated alongside
    `IsGlobalErrorRate` on `benchmarkDiscreteGraph` (`benchmarkDiscreteGraph_self_correction_with_error`).

## Source & Attribution

- **Title**: *Propagate & Distill: Towards Effective Graph Learners Using Propagation-Embracing MLPs*
- **Author(s)**: Yong-Min Shin, Won-Yong Shin
- **Copyright**: Copyright © 2023 Yong-Min Shin, Won-Yong Shin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.17781 (`arXiv:2311.17781v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, matrix propagation operators, distillation loss functions, theorems,
and corollaries in the compiled paper (`arXiv:2311.17781v1`, Section 2 and Appendices A, D, E, and
H) are formalized under standard Lean axioms on canonical shared carriers (`SimpleGraph`,
`SimpleGraph.adjMatrix`, `SimpleGraph.degMatrix`, `SimpleGraph.lapMatrix`,
`SimpleGraph.symNormAdjMatrix`, `SimpleGraph.normSymmAdjMatrix`, `SimpleGraph.normLapMatrix`,
`Finset.softmax`, `InformationTheory.discreteKLDiv`, and `Matrix.frobNorm`):

- **Formalization notes (`## Formalization Notes`)**: In Appendix H, Theorem H.1 (Equation (8)) and Corollary H.2
  (Equation (20)) state closed intervals $[\max(0, \dots), 1/|\mathcal{Y}|]$ whereas their proofs
  (Equations (18) and (23)) establish strict lower bounds via the approximation
  $(|\mathcal{Y}| - 2)/(|\mathcal{Y}| - 1) \approx 1$; on the boundary $h = 1, p = 1$ (for
  $\epsilon \in (0, 1)$) or $p = 1 \lor h = 1$ (for $\epsilon = 0$), whenever the affine lower bound
  is nonnegative, the closed left endpoint produces an exact class-score tie. In addition, the proof
  of Theorem H.1 applies the error rate $\epsilon$ within each ground-truth class fiber of $v_*$'s
  neighborhood, which holds unconditionally in expectation over an i.i.d. class-independent error
  law (whose expected global error count is $\epsilon(|\mathcal{V}| - 1)$) and deterministically
  under balanced neighbor errors (`IsUniformNeighborError`), whereas an adversarial deterministic
  placement of $\epsilon(|\mathcal{V}| - 1)$ errors (`IsGlobalErrorRate`) can concentrate
  corruptions around $v_*$. Both expected and deterministic formulations, strict and closed-interval
  bounds, and concrete 3-class counterexamples are formalized; see `## Formalization Notes`.
- **Empirical sections**: Benchmark accuracy tables, training curves, and hyperparameter descriptions
  in Section 3 and Appendices B, C, F, G, I, and J report experimental evaluations rather than
  mathematical theorems.

### Summary of Results by Topic

1. **Propagation Operators & Knowledge Distillation Losses** (`Defs.lean`, `Propagation.lean`):
   - Self-loop normalized adjacency $\tilde{A}_{\mathrm{self}} = (D + I)^{-1/2}(A + I)(D + I)^{-1/2}$
     (`symmNormAdjSelfLoopMatrix`), propagation Laplacian $L = I - \tilde{A}$ (`propLapMatrix`),
     degree identity $D = \mathrm{diag}(A \mathbf{1}_{|\mathcal{V}|})$
     (`degMatrix_eq_diagonal_mulVec_one`), and bridges to `SimpleGraph.symNormAdjMatrix`,
     `SimpleGraph.normSymmAdjMatrix`, and `SimpleGraph.normLapMatrix`.
   - One-hot label matrices (`oneHotMatrix`), row-wise softmax (`softmaxMatrix` via
     `Finset.softmax`), cross-entropy (`crossEntropyVec`), node-summed KL divergence (`klDivMatrix`
     via `InformationTheory.discreteKLDiv`) with Gibbs' inequality (`klDivMatrix_nonneg`) and
     equality characterization (`klDivMatrix_eq_zero_iff`), and mixed distillation loss
     $\mathcal{L}_{\mathrm{Distill}}$ (`distillLoss`, Equation (5)).
   - Personalized PageRank (`pprKernel`, `pprMatrix`), scale cancellation of $(1 - \gamma)^{-1}$
     under row normalization (`rowNormalize_pprMatrix_inv_mul`,
     `klDivMatrix_rowNormalize_pprMatrix_inv_mul`), skip-connected `InvKD` (`invPropMatrix`,
     `invKdLoss`, Equation (1)), convolution ablation (`convKdLoss`), truncated Neumann series
     (`pprKernel_mul_geom_sum`), and recursive `P&D` / `P&D-fix` propagation (`pndStep`,
     `pndPropagate`, `pndLoss`, `pndFixStep`, `pndFixPropagate`, `pndFixLoss`, Equations (2)–(4))
     with probability-simplex invariance.

2. **Connections to Graph Signal Denoising** (`GraphSignalDenoising.lean`):
   - Positive semidefiniteness of `propLapMatrix` and nonnegativity of
     $\mathrm{tr}(F^\top L F)$ (`gsdRegularizer`) on arbitrary finite simple graphs (including
     graphs with isolated vertices) for `G.symNormAdjMatrix`, `symmNormAdjSelfLoopMatrix G`, and
     `G.normSymmAdjMatrix`.
   - Unconditional invertibility of $I - \gamma \tilde{A}$ for $\gamma \in [0, 1)$ whenever
     `(propLapMatrix A_tilde).PosSemidef` (`isUnit_pprKernel_of_posSemidef`).
   - Theorem D.1 (`\label{theorem:originalgraphsignaldenoising}`, Equation (6)): exact quadratic
     completion (`gsdObjective_sub_eq`), unique global minimization of `gsdObjective` by
     `pprMatrix γ A_tilde * S` (`theorem_original_graph_signal_denoising`,
     `theorem_original_graph_signal_denoising_pprMatrix`), set-valued `IsMinOn` `argmin`
     characterizations (`argmin_gsdObjective_eq_singleton`), and a strict denoising witness on
     `⊤ : SimpleGraph (Fin 3)` (`gsdObjective_pprMatrix_lt_self_top_fin_three`).

3. **Homophilous Self-Correction via Propagation** (`HomophilyPropagation.lean`,
   `SelfCorrectionThresholds.lean`, `SelfCorrection.lean`):
   - Homophilous $d$-regular simple graph model (`IsHomophilousRegularGraph`), automatic bounds
     $0 \le h \le 1$, preliminary matrix propagation equations (Equations (9)–(15)), i.i.d. random
     teacher-error product weights (`corruptedLabelWeight`) with expected error count
     $\epsilon(|\mathcal{V}| - 1)$ (`expected_error_count_corruptedLabelWeight`) and linearity of
     post-propagation expectation (`expected_pndStep_discreteTeacherMatrix_eq`), and target-node
     propagation formulas $\beta_q$, $\beta'_q$, $\beta_{q,\epsilon}$, $\beta'_{q,\epsilon}$
     (Equations (16)–(17) and (21)).
   - Exact constant $C_{\mathrm{exact}}$ vs. $C$ and $C - b(\epsilon)$
     (`betaQ_gt_betaPrimeQ_iff_intermediate`, `correctionConst_sub_errorPenalty_le_exact`,
     `correctionConst_sub_errorPenalty_lt_exact`), error-rate monotonicity
     (`strictAnti_correctionConst_sub_errorPenalty`, `strictMono_lowerThreshold_with_error`,
     `strictMono_exactLowerThreshold_with_error`), Theorem H.1
     (`theorem_smoothing_correction_with_error_strict`,
     `theorem_smoothing_correction_with_error_expected_strict`,
     `theorem_smoothing_correction_with_error_discrete_strict`,
     `theorem_smoothing_correction_with_error`,
     `theorem_smoothing_correction_with_error_expected`,
     `theorem_smoothing_correction_with_error_discrete`), Corollary H.2 (`corollary_appendix_strict`,
     `corollary_appendix`), error-tolerance bound Equation (19)
     (`eps_lt_errorToleranceBound_of_correctionConst_gt_errorPenalty`,
     `correctionConst_gt_errorPenalty_iff_of_p_eq_one`, `errorToleranceBound_le_exact_error_limit`),
     and strict monotonicity in homophily (`strictMonoOn_errorToleranceBound`).
   - Concrete 3-class regular graph witnesses (`benchmarkHomophilousGraph`,
     `benchmarkUnitHomophilyGraph`, `benchmarkUnitHomophilyDiscreteGraph`, `benchmarkDiscreteGraph`)
     instantiating all structural hypotheses and exhibiting sharp boundary/placement counterexamples.

## Module Mapping

| Paper Section | Module | Key Declarations |
|:--- |:--- |:--- |
| Core definitions (Section 2, Appendices A, D, E, H) | `Papers/arxiv_2311_17781/Defs.lean` | `symmNormAdjSelfLoopMatrix`, `propLapMatrix`, `oneHotMatrix`, `softmaxMatrix`, `klDivMatrix`, `distillLoss`, `pprMatrix`, `invPropMatrix`, `invKdLoss`, `pndStep`, `pndPropagate`, `pndFixPropagate`, `gsdObjective`, `IsHomophilousRegularGraph`, `epsPerturbedTeacherMatrix`, `discreteTeacherMatrix`, `corruptedLabelWeight`, `IsGlobalErrorRate`, `IsUniformNeighborError` |
| Section 2, Appendix A, Appendix E | `Papers/arxiv_2311_17781/Propagation.lean` | `degMatrix_eq_diagonal_mulVec_one`, `propLapMatrix_normSymmAdjMatrix`, `klDivMatrix_nonneg`, `klDivMatrix_eq_zero_iff`, `pprMatrix_inv_eq`, `pprMatrix_inv_mul_eq_iff`, `rowNormalize_pprMatrix_inv_mul`, `klDivMatrix_rowNormalize_pprMatrix_inv_mul`, `pprKernel_mul_geom_sum`, `sum_pndPropagate_row_eq_one`, `sum_pndFixPropagate_row_eq_one` |
| Appendix D (Theorem D.1, Eq. 6) | `Papers/arxiv_2311_17781/GraphSignalDenoising.lean` | `frobNorm_sq_eq_trace`, `posSemidef_propLapMatrix_symNormAdjMatrix`, `posSemidef_propLapMatrix_symmNormAdjSelfLoopMatrix`, `isUnit_pprKernel_of_posSemidef`, `gsdObjective_sub_eq`, `theorem_original_graph_signal_denoising`, `theorem_original_graph_signal_denoising_pprMatrix`, `argmin_gsdObjective_eq_singleton`, `gsdObjective_pprMatrix_lt_self_top_fin_three` |
| Appendix H (Eqs. 7, 9–17, 21) | `Papers/arxiv_2311_17781/HomophilyPropagation.lean` | `IsHomophilousRegularGraph.homophily_nonneg`, `IsHomophilousRegularGraph.homophily_le_one`, `adjAddOne_mul_classOneHotMatrix_apply`, `gammaNormAdjAddOneSub_mul_classOneHotMatrix_apply`, `expected_error_count_corruptedLabelWeight`, `expected_pndStep_discreteTeacherMatrix_eq`, `gammaNormAdjAddOneSub_mul_uniformTeacherMatrix_apply`, `gammaNormAdjAddOneSub_mul_epsPerturbedTeacherMatrix_apply`, `gammaNormAdjAddOneSub_mul_discreteTeacherMatrix_apply` |
| Appendix H (Eqs. 18–19, 22–23) | `Papers/arxiv_2311_17781/SelfCorrectionThresholds.lean` | `correctionConstExact`, `correction_margin_with_error_eq`, `betaQ_gt_betaPrimeQ_iff_intermediate`, `betaQ_gt_betaPrimeQ_iff`, `betaQEps_gt_betaPrimeQEps_iff`, `correctionConst_le_exact`, `correctionConst_sub_errorPenalty_le_exact`, `correctionConst_sub_errorPenalty_lt_exact`, `strictAnti_correctionConst_sub_errorPenalty`, `strictMono_lowerThreshold_with_error`, `strictMono_exactLowerThreshold_with_error`, `eps_lt_errorToleranceBound_of_correctionConst_gt_errorPenalty`, `correctionConst_gt_errorPenalty_iff_of_p_eq_one`, `errorToleranceBound_le_exact_error_limit`, `strictMonoOn_errorToleranceBound` |
| Appendix H (Theorem H.1, Corollary H.2, Eqs. 8, 20) | `Papers/arxiv_2311_17781/SelfCorrection.lean` | `theorem_smoothing_correction_with_error_strict`, `theorem_smoothing_correction_with_error_expected_strict`, `theorem_smoothing_correction_with_error_discrete_strict`, `theorem_smoothing_correction_with_error`, `theorem_smoothing_correction_with_error_expected`, `theorem_smoothing_correction_with_error_discrete`, `corollary_appendix_strict`, `corollary_appendix`, `benchmarkHomophilousGraph`, `benchmarkUnitHomophilyDiscreteGraph`, `benchmarkDiscreteGraph`, `corollary_appendix_left_endpoint_tie`, `corollary_appendix_left_endpoint_tie_of_homophily_one`, `theorem_smoothing_correction_left_endpoint_tie`, `theorem_smoothing_correction_discrete_left_endpoint_tie`, `theorem_smoothing_correction_adversarial_global_error` |
| Paper Umbrella | `Papers/arxiv_2311_17781/` | Re-exports all modules of `Papers.arxiv_2311_17781` |

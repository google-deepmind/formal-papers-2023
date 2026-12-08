# Symmetric Rank-$k$ Methods (`arXiv:2303.16188v7`)

> This formalization is of v7 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Symmetric Rank-$k$ Methods*
- **Author(s)**: Chengchang Liu, Cheng Chen, Luo Luo
- **Copyright**: Copyright © 2023 Chengchang Liu, Cheng Chen, Luo Luo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.16188 (`arXiv:2303.16188v7`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Overview & Scope

This directory contains a complete Lean 4 formalization of every compiled mathematical
definition, assumption, proposition, lemma, theorem, corollary, and mathematical remark in
`symmetric-rank-k-preprint.tex` (v7, together with its active
`\input` macro file `math.tex`). All declarations live strictly inside `namespace
Papers.arxiv_2303_16188`, contain zero `sorry`s, and are verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

- **Non-theorem sections & expository remarks**: Section 6 (`\label{sec:exp}`, Numerical
  Experiments) presents empirical convergence plots and runtime comparisons on MNIST, sido0, and
  gisette, and Section 7 summarizes conclusions; neither section states
  mathematical theorems. Remarks 3.5 (`:725`), 4.4 (`:876`, cf.
  `initial_identity_loewner_condNumber`), 4.5 (`:881`), and 5.4 (`:1094`) are expository
  discussion and literature comparisons.
- **v7 revisions & retained compatibility definitions**: In v7, Lemma B.1
  (`symmetric-rank-k-preprint.tex:1489–1508`) corrected earlier typos (`m` → `c₁` in the
  `(1 + c₁ λ_t)^2` factor and `β ∈ (0, 1)` → `β > 1`); `StochasticSequences.lean` proves Lemma B.1
  verbatim (`integral_div_le_of_superlinear_rec` and `integral_div_le_of_superlinear_condExp`).
  `BlockBFGSMethod.lean` preserves `randBlockBFGSv1Iter` from earlier preprint revisions alongside
  Algorithm 2.

## Module Map

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2303_16188/` | Top-level umbrella re-exporting all modules below |
| `Defs.lean` | Hessians, weighted/local norms, Newton decrement, SR-$k$/BFGS measures, greedy coordinates, Assumptions 2.1–2.4, Propositions 2.3 and 2.5 |
| `Sequences.lean` | Deterministic coupled linear-convergence recurrence (Lemma B.2) and two-stage product helpers |
| `StochasticSequences.lean` | Stochastic superlinear recurrence (Lemma B.1) and high-probability Markov bound (Lemma D.2) |
| `GaussianProjection.lean` | Gaussian projection trace expectation (Lemma 3.4(a)) and 1D Gaussian norm projection expectation (Lemma A.1) |
| `SRkUpdate.lean` | SR-$k$ update (Definition 3.1), Loewner preservation (Lemma 3.2), trace/projection inequalities (Lemmas 3.3–3.4(b)), and matrix approximation convergence (Theorem 3.6) |
| `SelfConcordantStep.lean` | Quasi-Newton step bounds (Lemma 4.1), strong self-concordance Hessian rescaling (Lemmas C.1, E.2), and measure-to-Loewner comparisons (Lemmas D.1, E.3) |
| `BlockBFGSUpdate.lean` | Block BFGS and block DFP updates (Definition 5.1), Woodbury inverse, Loewner preservation (Lemma 5.2), and matrix approximation convergence (Theorem 5.3) |
| `SRkLinear.lean` | Randomized and greedy SR-$k$ algorithms (Algorithm 1), local linear convergence (Theorem 4.2), and refined step bounds |
| `SRkNewtonRecovery.lean` | Global exact-Newton quadratic contraction and $k = d$ exact Hessian recovery / quadratic convergence (Corollary 4.6) |
| `SRkPathwise.lean` | Sharp pathwise exponent and telescoping bounds for SR-$k$ iterates |
| `SRkMethod.lean` | Local superlinear convergence of randomized and greedy SR-$k$ methods (Theorem 4.3, both expectation and high-probability two-stage rates) |
| `ProjectorGeometry.lean` | Wielandt contraction ratio $\rho_{\mathrm{W}}$, whitened projector $L^2$ coefficient, and fourth-moment whitened projector bounds |
| `ProjectorBounds.lean` | Second-moment contraction and whitened inverse residual bounds for randomized block BFGS and block DFP updates |
| `BlockBFGSMethod.lean` | Randomized block BFGS/DFP (Algorithm 2), local linear convergence (Lemma E.1), $k = d$ local quadratic convergence, and legacy `randBlockBFGSv1Iter` |
| `BlockBFGSInvariant.lean` | Coupled four-variable invariant (`bfgsBound0`, `bfgsBound1`, `bfgsBound2`) and pathwise $\rho$-decay for block BFGS/DFP |
| `BlockBFGSConvergence.lean` | Integrability, $k = 0$ Theorem 5.5 bounds, and pathwise invariant helpers for randomized block BFGS/DFP |
| `BlockBFGSFourVarAux.lean` | Generic four-variable sequence definitions, integrability, Fubini contraction, and $L^2$ recurrence lemmas for randomized block quasi-Newton methods |
| `BlockBFGSFourVar.lean` | Expected one-step Newton decrement ratio decay parameterized by `bfgsBound0 ∨ bfgsBound1 ∨ bfgsBound2` |
| `BlockBFGSRegimeBounds.lean` | Rational and polynomial box criteria (`bfgsBound1_of_box`, `bfgsBound2_of_box`) |
| `BlockBFGSSmallQ.lean` | Small-$q$ polynomial box criterion (`bfgsBound2_small_q_of_box`) |
| `BlockBFGSCoverage.lean` | Universal and sharp contraction-ratio bounds, degree-6 Bernstein certification, and Branch 0 (`bfgsBound0`) coverage |
| `BlockBFGSCoverageDim2.lean` | Dimension $d = 2$ complete parameter-space coverage (`bfgs_coverage_dim2`) |
| `BlockBFGSCoverageProof.lean` | Complete parameter-space coverage (`bfgs_coverage`) across all $2 \le d$, $0 < k < d$, $0 < \mu \le L$, $1 \le \eta_0$ |
| `BlockBFGSTheorem.lean` | Unconditional Theorem 5.5 for randomized block BFGS and block DFP |
| `FasterBlockBFGSUpdate.lean` | Condition-number-free relative trace contraction (Theorem 5.6), closed-form factor update `UpdateL` (Proposition 5.7), Faster Block BFGS (Algorithm 3), linear convergence, $k = 0$ reduction, and $k = d$ recovery |
| `FasterBlockBFGSConvergence.lean` | Theorem 5.8, Remark 5.9 (`G₀ = L I_d`, `L₀ = L^{-1/2} I_d`), Remark 5.10 ($k = d$ global quadratic convergence), and non-degenerate joint-hypothesis witness |

## Theorem-to-Declaration Correspondence

Numbering follows the compiled v7 source `symmetric-rank-k-preprint.tex` (with `[section]`
numbering shared across `theorem`, `proposition`, `lemma`, `corollary`, `definition`,
`assumption`, and `remark` from `math.tex:274–283`).

| Paper Reference | Source Label / Location (`symmetric-rank-k-preprint.tex`) | Lean 4 Declaration(s) |
| --- | --- | --- |
| Assumption 2.1 ($L$-smooth) | `ass:smooth` (`:469`) | `IsLSmooth`, `isLSmooth_iff` (`Defs.lean`) |
| Assumption 2.2 ($\mu$-strongly convex) | `ass:strongconvex` (`:474`) | `IsMuStronglyConvex`, `isMuStronglyConvex_iff`, `condNumber` (`Defs.lean`) |
| Proposition 2.3 (Hessian bounds) | unlabelled (`:490`) | `hessianMatrix_bounds` (`Defs.lean`) |
| Assumption 2.4 ($M$-strongly self-concordant) | `ass:strongself` (`:498`) | `IsStronglySelfConcordant`, `isStronglySelfConcordant_iff` (`Defs.lean`) |
| Proposition 2.5 (Lipschitz Hessian $\Rightarrow$ strongly self-concordant) | unlabelled (`:514`) | `isStronglySelfConcordant_of_lipschitzHessian` (`Defs.lean`) |
| Definition 3.1 (SR-$k$ update) | `eq:srk` (`:526`) | `srkUpdate` (`SRkUpdate.lean`) |
| Lemma 3.2 (SR-$k$ Loewner preservation) | `lm:sr1good`, `eq:srk_good` (`:544`) | `le_srkUpdate`, `srkUpdate_le_self`, `srkUpdate_le_smul`, `posDef_srkUpdate`, `srkUpdate_mul_eq` (`SRkUpdate.lean`) |
| Lemma 3.3 (Trace inequality for projection) | `lm:pdneq2`, `eq:keyeq` (`:601`) | `trace_proj_mul_le_trace_pinv_of_rank_eq`, `trace_proj_mul_le_trace_pinv_of_isUnit`, `trace_proj_mul_le_trace_pinv_of_mulVec_injective` (`SRkUpdate.lean`) |
| Lemma 3.4 (Gaussian & greedy projection expectations) | `lm:explicitbound`, `eq:random-up`, `eq:greedy-up` (`:666`) | `integral_proj_stdGaussianMatrix`, `integral_trace_proj_mul_stdGaussianMatrix` (`GaussianProjection.lean`), `trace_transpose_mul_greedyCoordMatrix_ge` (`Defs.lean`), `trace_proj_mul_ge_of_orthonormal` (`SRkUpdate.lean`) |
| Theorem 3.6 (SR-$k$ matrix approximation) | `thm:matrix` (`:730`) | `integral_srkMeasure_srkUpdate_le`, `srkMeasure_srkUpdate_greedyCoordMatrix_le` (`SRkUpdate.lean`) |
| Lemma 4.1 (Quasi-Newton step bound) | `lm:linear-quadra`, `eq:linear-quadra` (`:778`) | `quasiNewton_step_bounds`, `quasiNewton_step_localNorm_le`, `quasiNewton_step_newtonDecrement_le` (`SelfConcordantStep.lean`) |
| Theorem 4.2 (SR-$k$ linear convergence) | `thm:srklinear`, `eq:srklinear` (`:803`) | `randSRk_linear_convergence`, `greedySRk_linear_convergence` (`SRkLinear.lean`) |
| Algorithm 1 (SR-$k$ method) | `alg:SRK` (`:819`) | `randSRkIter`, `greedySRkIter` (`SRkLinear.lean`) |
| Theorem 4.3 (SR-$k$ superlinear convergence) | `thm:srk`, `eq:initial`, `eq:E_lambda_srk` (`:845`) | `integral_div_newtonDecrement_randSRkIter_le`, `div_newtonDecrement_greedySRkIter_le`, `prob_two_stage_randSRkIter`, `measureReal_two_stage_randSRkIter`, `two_stage_greedySRkIter` (`SRkMethod.lean`) |
| Corollary 4.6 ($k = d$ quadratic convergence) | `cor:recoverNewton` (`:890`) | `newtonDecrement_qnNextPoint_hessian_le_sq`, `greedySRkEst_self_eq_hessianMatrix`, `greedySRkIter_self_newtonDecrement_le_sq`, `greedySRkIter_self_newtonDecrement_le_sq_of_init`, `ae_randSRkEst_self_eq_hessianMatrix`, `ae_randSRkIter_self_newtonDecrement_le_sq`, `ae_randSRkIter_self_newtonDecrement_le_sq_of_init` (`SRkNewtonRecovery.lean`) |
| Definition 5.1 (Block BFGS & DFP updates) | `update:RaBFGS`, `eq:dfp-update` (`:923`) | `blockBFGSUpdate`, `blockDFPUpdate` (`BlockBFGSUpdate.lean`) |
| Lemma 5.2 (Block BFGS/DFP Loewner preservation) | `lm:bfgsnofar` (`:945`) | `le_blockBFGSUpdate`, `blockBFGSUpdate_le_smul`, `le_blockDFPUpdate`, `blockDFPUpdate_le_smul`, `inv_blockBFGSUpdate` (`BlockBFGSUpdate.lean`) |
| Theorem 5.3 (Block BFGS/DFP matrix approximation) | `thm:bfgs`, `eq:bfgsupdate`, `eq:bfgssigma` (`:1002`) | `integral_bfgsMeasure_blockBFGSUpdate_le`, `integral_bfgsMeasure_blockDFPUpdate_le` (`BlockBFGSUpdate.lean`) |
| Algorithm 2 (Randomized block BFGS/DFP) | `alg:bfgs` (`:1133`) | `randBlockBFGSIter`, `randBlockDFPIter` (`BlockBFGSMethod.lean`) |
| Theorem 5.5 (Randomized block BFGS/DFP superlinear convergence) | `thm:BFGS`, `eq:bfgsini` (`:1152`) | `integral_div_newtonDecrement_randBlockBFGSIter_le`, `integral_div_newtonDecrement_randBlockDFPIter_le` (`BlockBFGSTheorem.lean`) |
| Theorem 5.6 (Scaled block BFGS trace contraction) | `thm:bfgs-1`, `eq:bfgsupdate-1`, `eq:fasterbfgssigma-1` (`:1193`) | `integral_bfgsMeasure_blockBFGSUpdate_scaled_eq`, `integral_bfgsMeasure_blockBFGSUpdate_scaled_le` (`FasterBlockBFGSUpdate.lean`) |
| Proposition 5.7 (Closed-form inverse factor update `UpdateL`) | `prop:efficientL` (`:1230`) | `updateL`, `transpose_mul_updateL`, `isUnit_updateL` (`FasterBlockBFGSUpdate.lean`) |
| Algorithm 3 (Faster randomized block BFGS) | `alg:fasterbfgs` (`:1247`) | `fasterRandBlockBFGSState`, `fasterRandBlockBFGSIter`, `fasterRandBlockBFGSEst`, `fasterRandBlockBFGSFactor`, `fasterRandBlockBFGS_invariants`, `fasterRandBlockBFGS_linear_convergence` (`FasterBlockBFGSUpdate.lean`) |
| Theorem 5.8 (Faster randomized block BFGS superlinear convergence) | `thm:fasterBFGS`, `eq:fasterbfgsini` (`:1263`) | `integral_div_newtonDecrement_fasterRandBlockBFGSIter_le` (`FasterBlockBFGSConvergence.lean`) |
| Remark 5.9 (Identity initialization $\mathbf{G}_0 = L\mathbf{I}_d$, $\mathbf{L}_0 = L^{-1/2}\mathbf{I}_d$) | unlabelled (`:1278`) | `initial_identity_loewner_condNumber`, `nonvacuous_joint_hypotheses_witness` (`FasterBlockBFGSConvergence.lean`) |
| Remark 5.10 ($k = 1$ comparison & $k = d$ quadratic rate) | unlabelled (`:1284`) | `ae_randBlockBFGSIter_self_le_sq`, `ae_randBlockDFPIter_self_le_sq` (`BlockBFGSMethod.lean`), `ae_fasterRandBlockBFGSEst_self_eq_hessianMatrix` (`FasterBlockBFGSUpdate.lean`), `ae_randBlockBFGSIter_self_newtonDecrement_le_sq`, `ae_randBlockDFPIter_self_newtonDecrement_le_sq`, `ae_fasterRandBlockBFGSIter_self_newtonDecrement_le_sq` (`FasterBlockBFGSConvergence.lean`) |
| Lemma A.1 (1D Gaussian projection) | `lem:1d_gauss` (`:1391`) | `integral_normProj_matrixNormalMeasure`, `integral_normProj_vec_stdGaussianMatrix` (`GaussianProjection.lean`) |
| Lemma B.1 (Stochastic superlinear recurrence) | `lm:superlinear`, `eq:supercondi`, `eq:supercondi_2`, `eq:supercondiini` (`:1489`) | `integral_div_le_of_superlinear_condExp`, `integral_div_le_of_superlinear_rec` (`StochasticSequences.lean`) |
| Lemma B.2 (Coupled linear convergence) | `lm:linear` (`:1563`) | `coupled_linear_convergence` (`Sequences.lean`) |
| Lemma C.1 (SR-$k$ strong self-concordance rescaling) | `lm:strong_self` (`:1629`) | `strong_selfConcordant_srk_bounds`, `rescaled_hessian_loewner_bounds`, `srkMeasure_rescaled_le` (`SelfConcordantStep.lean`) |
| Lemma D.1 (SR-$k$ measure vs. Loewner order) | `lm:GHneq` (`:1702`) | `le_one_add_srkMeasure_smul`, `srkMeasure_div_trace_le` (`SelfConcordantStep.lean`) |
| Lemma D.2 (High-probability Markov bound) | `lm:randomsequence_lin` (`:1728`) | `prob_forall_le_of_integral_geometric`, `measureReal_forall_le_of_integral_geometric` (`StochasticSequences.lean`) |
| Lemma E.1 (Block BFGS/DFP linear convergence) | `lm:BFGSlinear` (`:1857`) | `randBlockBFGS_linear_convergence`, `randBlockDFP_linear_convergence`, `ae_randBlockBFGS_linear_convergence`, `ae_randBlockDFP_linear_convergence` (`BlockBFGSMethod.lean`) |
| Lemma E.2 (Block BFGS strong self-concordance rescaling) | `lm:strong_self_bfgs` (`:1872`) | `strong_selfConcordant_bfgs_bounds`, `bfgsMeasure_rescaled_le` (`SelfConcordantStep.lean`) |
| Lemma E.3 (Block BFGS measure vs. Loewner order) | `lm:GHneq_bfgs` (`:1881`) | `bfgsMeasure_bounds`, `le_one_add_bfgsMeasure_smul`, `bfgsMeasure_le_card_mul_sub_one` (`SelfConcordantStep.lean`) |

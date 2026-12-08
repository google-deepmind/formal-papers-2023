# Data-Driven Control of Nonlinear Systems from Input-Output Data

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Xiaoyan Dai, Claudio De Persis, Nima Monshizadeh, Pietro Tesi
- **Title**: *Data-driven control of nonlinear systems from input-output data*
- **Source**: `arXiv:2309.09208v1` (IEEE Conference on Decision and Control (CDC), 2023, pp. 1018–1023, DOI: `10.1109/CDC49753.2023.10384071`)

## Source & Attribution

This Lean 4 formalization is an adapted work (AI-generated mathematical translation and formalization) based on:

- **Authors**: Xiaoyan Dai, Claudio De Persis, Nima Monshizadeh, Pietro Tesi
- **Title**: *Data-driven control of nonlinear systems from input-output data*
- **arXiv**: `arXiv:2309.09208v1` (https://arxiv.org/abs/2309.09208)
- **DOI**: https://doi.org/10.1109/CDC49753.2023.10384071
- **Copyright**: Copyright (c) 2023 the author(s).
- **Source License**: Creative Commons Attribution 4.0 International (`CC-BY-4.0`, https://creativecommons.org/licenses/by/4.0/), provided without warranties (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications**: Mathematical definitions, propositions, lemmas, corollaries, examples, and proofs have been translated and formalized in Lean 4; no endorsement by the original authors is implied.

## Scope & Verification

All formalizable definitions, assumptions, lemmas, propositions, corollaries, remarks, and analytical examples in Sections II–V and Appendix A of `arXiv:2309.09208v1` are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or imported megatheorems:

- **Section II & Appendix A (`Papers/arxiv_2309_09208/AuxiliarySystem.lean`)**:
  - Single-input single-output discrete-time nonlinear plant `(1)` (`IsSystemTrajectory`), multi-step state transition $F^k$ (`iteratedTransition`, bridged to `Dynamics.stateRollout`), and $N$-step observability map $\Phi_N$ (`observabilityMap`).
  - Horizon monotonicity of uniform observability (`injOn_observabilityMap_of_le`), Assumption 1 (`IsUniformlyObservableOn`), left inverse $\Psi_N$ (`observabilityLeftInv`), auxiliary state and output mappings $\psi$ and $\tilde{h}$ (`auxStateMap`, `auxOutputMap`), and auxiliary dynamics `(6)` (`auxTransitionMap`) built on canonical Brunovsky shift/insertion matrices (`Matrix.brunovskyA`, `Matrix.brunovskyB`).
  - **Lemma 1 & Appendix A** (`auxSystem_equivalence`): trajectory equivalence between plant `(1)` and auxiliary system `(6)` for $k \ge k_0 + N$.
  - **Example 1** (`pendulumTransition`, `pendulumOutput`, `pendulumPsi2`, `pendulum_injective_observabilityMap_two`, `pendulum_isUniformlyObservableOn_two`, `pendulum_auxStateMap_two`, `pendulum_auxOutputMap_two`): uniform observability with $N = 2$ and closed-form auxiliary dynamics of the Euler-discretized nonlinear pendulum.
- **Section III.A–III.C (`Papers/arxiv_2309_09208/DataRepresentation.lean`)**:
  - Input integrator chain `(10)` (`IsIntegratorChainTrajectory`), exact deadbeat convergence in $N$ steps (`IsIntegratorChainTrajectory.eq_windowVec_of_ge_add`), and extended auxiliary system `(9)` trajectory equivalence (`extendedAuxSystem_equivalence`).
  - Domain of definition $\Omega_{\mathcal{X}, \mathcal{U}}$ (`InExtendedDomain`), dictionary vector $Z(w, \xi) = [w; \xi; Q(w, \xi)]$ (`dictionaryVec`), Assumption 2 (`IsDictionarySpanOn`), feedback law $u = \kappa Z(w, \xi)$ (`feedbackControl`), and closed-loop equivalence `(13)` vs. `(19)` (`actualExtendedClosedLoopStep_eq_dictExtendedClosedLoopStep`).
  - Assumption 3 (`IsDatasetInDomain`), single-experiment and multi-experiment dataset matrices `(14)` and Remark 1 (`multiExperiment_datasetMatrices_identity`, `datasetMatrices_identity`), rich-data factorization `(16)` (`IsRichDataFactorization`), and **Lemma 2** (`dataDependent_closedLoop_repr`, `actualExtendedClosedLoopStep_eq_dataDependent`).
- **Section III.C–III.D (`Papers/arxiv_2309_09208/StabilizationSDP.lean`)**:
  - Data-dependent semidefinite program `(18)` (`IsSDPFeasible`), controller gain `(22)` (`sdpGain`), Schur complement positivity (`IsSDPFeasible.posDef_schurComplement`), Stein Lyapunov positivity (`IsSDPFeasible.posDef_steinLinearMap`), and Schur stability of $M = (\mathcal{X}_1 \mathcal{Y}_1)\mathcal{P}_1^{-1}$ (`IsSDPFeasible.isSchurStable_closedLoopMatrixM`).
  - Quadratic Lyapunov function $V(w, \xi) = [w^\top \; \xi^\top]\mathcal{P}_1^{-1}[w; \xi]$ (`sdpLyapunovV`), exact Lyapunov difference expansion (`IsSDPFeasible.sdpLyapunovDiff_eq_expansion`), vanishing nonlinearity condition `(19)` (`HasVanishingNonlinearityAtOrigin`), punctured-neighborhood negativity (`IsSDPFeasible.eventually_sdpLyapunovDiff_lt_zero`), and **Proposition 1** (`prop_approx_dictClosedLoop_asymptoticallyStable`, `prop_approx_actualClosedLoop_asymptoticallyStableIn`).
  - **Definition 1** (`regionOfAttraction`), **Definition 2** (`Dynamics.IsPositiveInvariantSet`, `isPositiveInvariantSet_univ_iff_mapsTo_iterate`), and **Corollary 1** (`lyapunovDecreaseSet`, `lyapunovSublevelSet`, `IsSDPFeasible.exists_pos_lyapunovSublevelSet_subset_decreaseSet`, `corol1_dictClosedLoop_positiveInvariant_and_roa`, `corol1_actualClosedLoop_positiveInvariant_and_roa`).
- **Section IV & Section V (`Papers/arxiv_2309_09208/MainResult.lean`)**:
  - Deadbeat output observer `(24)` and Remark 2 (`deadbeat_observer_and_input_reconstruction`, `deadbeat_observer_reconstructs_true_state`).
  - Time-varying dynamic output-feedback controller `(20)`, `(24)`, `(25)` (`timeVaryingOutputFeedbackControl`, `IsTimeVaryingClosedLoopTrajectory`), origin neighborhood inclusion (`exists_nhds_origin_observabilityMap_mem_lyapunovSublevelSet`), deadbeat handoff (`IsTimeVaryingClosedLoopTrajectory.handoff_at_add_N`), and **Proposition 2** (`prop_approx_cancell_via_output_feedback`, `prop_approx_cancell_via_output_feedback_of_sublevel_mapsTo`).
  - Section V discretized pendulum dictionary verification (`pendulumDictionaryQ`, `pendulumTrueAlpha`, `pendulum_isDictionarySpanOn`, `pendulum_hasVanishingNonlinearityAtOrigin`, `pendulumNumericalGain`, `pendulum_joint_assumptions_verified`) and end-to-end joint non-vacuity witness (`exists_nonvacuous_nonlinear_dataDriven_stabilization`).

## Section-to-Module Mapping

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section II.A–II.B & Appendix A | `Papers/arxiv_2309_09208/AuxiliarySystem.lean` | `IsSystemTrajectory`, `iteratedTransition`, `observabilityMap`, `injOn_observabilityMap_of_le`, `IsUniformlyObservableOn`, `observabilityLeftInv`, `auxStateMap`, `auxOutputMap`, `auxTransitionMap`, `auxSystem_equivalence`, `pendulumTransition`, `pendulumOutput`, `pendulumPsi2`, `pendulum_isUniformlyObservableOn_two`, `pendulum_auxStateMap_two`, `pendulum_auxOutputMap_two` |
| Section III.A–III.C | `Papers/arxiv_2309_09208/DataRepresentation.lean` | `IsIntegratorChainTrajectory`, `extendedAuxSystem_equivalence`, `InExtendedDomain`, `dictionaryVec`, `IsDictionarySpanOn`, `feedbackControl`, `actualExtendedClosedLoopStep`, `dictExtendedClosedLoopStep`, `IsDatasetInDomain`, `multiExperiment_datasetMatrices_identity`, `datasetMatrices_identity`, `IsRichDataFactorization`, `dataDependent_closedLoop_repr`, `actualExtendedClosedLoopStep_eq_dataDependent` |
| Section III.C–III.D | `Papers/arxiv_2309_09208/StabilizationSDP.lean` | `IsSDPFeasible`, `sdpGain`, `IsSDPFeasible.posDef_schurComplement`, `IsSDPFeasible.posDef_steinLinearMap`, `IsSDPFeasible.isSchurStable_closedLoopMatrixM`, `sdpLyapunovV`, `sdpLyapunovDiff`, `HasVanishingNonlinearityAtOrigin`, `prop_approx_dictClosedLoop_asymptoticallyStable`, `prop_approx_actualClosedLoop_asymptoticallyStableIn`, `regionOfAttraction`, `lyapunovDecreaseSet`, `lyapunovSublevelSet`, `corol1_dictClosedLoop_positiveInvariant_and_roa`, `corol1_actualClosedLoop_positiveInvariant_and_roa` |
| Section IV & Section V | `Papers/arxiv_2309_09208/MainResult.lean` | `deadbeat_observer_and_input_reconstruction`, `deadbeat_observer_reconstructs_true_state`, `timeVaryingOutputFeedbackControl`, `IsTimeVaryingClosedLoopTrajectory`, `exists_nhds_origin_observabilityMap_mem_lyapunovSublevelSet`, `prop_approx_cancell_via_output_feedback`, `prop_approx_cancell_via_output_feedback_of_sublevel_mapsTo`, `pendulumDictionaryQ`, `pendulumTrueAlpha`, `pendulum_isDictionarySpanOn`, `pendulum_hasVanishingNonlinearityAtOrigin`, `pendulumNumericalGain`, `pendulum_joint_assumptions_verified`, `exists_nonvacuous_nonlinear_dataDriven_stabilization` |
| Umbrella | `Papers/arxiv_2309_09208/` | Re-exports all modules under `namespace Papers.arxiv_2309_09208` |

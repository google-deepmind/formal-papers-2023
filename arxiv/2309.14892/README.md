# Combinatorial Characterization for Global Identifiability of Separable Networks with Partial Excitation and Measurement

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Antoine Legat and Julien M. Hendrickx, *"Combinatorial Characterization for Global Identifiability of Separable Networks with Partial Excitation and Measurement"* (`arXiv:2309.14892v1`).

## Source & Attribution

- **Title**: *Combinatorial Characterization for Global Identifiability of Separable Networks with Partial Excitation and Measurement*
- **Author(s)**: Antoine Legat, Julien M. Hendrickx
- **Copyright**: Copyright © 2023 Antoine Legat, Julien M. Hendrickx (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.14892 (`arXiv:2309.14892v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Exact formalized source**: `arXiv:2309.14892v1`, covering all compiled mathematical content reachable from `0-cdc23.tex` (`1-intro.tex`, `2-identif.tex`, `3-separable.tex`, `4-combi.tex`, and `6-conclusion.tex`). Uncompiled draft text (`archive.tex` and `%`-commented appendix hooks) is excluded.
- **Scalar frequency setup**: Consistent with Section I.B (`subsec:framework`) of the preprint, network matrices are formalized in the complex scalar setup `G : Matrix V V ℂ` under Schur stability (`∀ μ ∈ spectrum ℂ G, ‖μ‖ < 1`), accompanied by the algebraic LTI state and output identities (`lti_state_eq_iff`, `lti_output_eq_of_state`).
- **Source discrepancy**: In Section III (`3-separable.tex`, line 154), Theorem 3.1 writes `\det K = m_\circ` where `\det K \neq 0` (matching `\rank K = m_\circ`) is intended; see [Formalization Notes](#formalization-notes) for the compiling counterexample `detEqNumUnknownCounterexample` and the repaired equivalence.

## Module Overview

The umbrella module `Papers.arxiv_2309_14892` ([`Papers/arxiv_2309_14892/`](Papers/arxiv_2309_14892/)) re-exports eight modules:

| Module | Sections / Labels | Key Declarations |
| :--- | :--- | :--- |
| [`Network.lean`](Papers/arxiv_2309_14892/Network.lean) | Sec. I (`eq:networkModel`, `subsec:framework`), Sec. II (`def:global_identif`, `def:local_identif`, `eq:def_K`) | `DynamicalNetwork`, `IsStableMatrix`, `closedLoopMatrix`, `globalTransferMatrix`, `lti_state_eq_iff`, `lti_output_eq_of_state`, `stableParamSet`, `HoldsForAlmostAll`, `analytic_genericity_dichotomy`, `mvPolynomial_genericity_dichotomy`, `IsGloballyIdentifiableAt`, `IsLocallyIdentifiableAt`, `sensitivityMatrix`, `sensitivitySquareMatrix`, `isLocallyIdentifiableAt_of_rank_eq` |
| [`Decoupled.lean`](Papers/arxiv_2309_14892/Decoupled.lean) | Sec. II (`def:decoupled_identif`, `def:decoupled_network`) | `IsDecoupledIdentifiableAt`, `IsGenericallyDecoupledIdentifiable`, `decoupledSensitivityMatrix`, `decoupledNetwork`, `decoupledMatrix`, `closedLoopMatrix_decoupledMatrix`, `globalTransferMatrix_decoupledNetwork_apply` |
| [`Identifiability.lean`](Papers/arxiv_2309_14892/Identifiability.lean) | Sec. I ($m_\circ > n_B n_C$), Sec. II (`thm:network_local_identif`, `prop:equivalence_bili_decoupled`, `prop:bili_necessary`) | `not_isLocallyIdentifiableAt_of_forall_rank_lt`, `network_local_identifiability_dichotomy`, `not_identifiable_of_numExcited_mul_numMeasured_lt`, `isGenericallyDecoupledIdentifiable_iff_decoupledNetwork`, `IsGenericallyLocallyIdentifiable.isGenericallyDecoupledIdentifiable`, `decoupled_identifiability_dichotomy`, `minimalIdentifiableNetwork`, `minimalOverUnknownNetwork` |
| [`WalkSeries.lean`](Papers/arxiv_2309_14892/WalkSeries.lean) | Sec. IV (`eq:Taylor_T`, `eq:power_of_G`, `eq:Tji`, Lemma IV.1) | `closedLoopMatrix_eq_tsum_pow`, `toDigraph`, `NetworkWalk`, `walkWeight`, `pow_apply_eq_sum_walkWeight`, `closedLoopMatrix_apply_eq_tsum_walkWeight_by_length`, `polydiscRadius`, `hasSum_walkWeight_matrixOfParam_of_bound`, `mvPowerSeries_coeff_eq_zero_of_tsum_eq_zero` |
| [`PathCollections.lean`](Papers/arxiv_2309_14892/PathCollections.lean) | Sec. IV (`eq:leibniz_formula`, `def:pi`, `eq:detK_sum_pi`, `eq:detK_sum_mu`) | `Assignation`, `assignSign`, `det_sensitivitySquareMatrix_eq_sum_assignation`, `BijectivePathCollection`, `evalMonomial`, `finsetPathCollectionsWithMonomial`, `IsRealizableMonomial`, `repetition`, `hasSum_det_sensitivitySquareMatrix_monomial`, `exists_stableParam_det_sensitivitySquareMatrix_ne_zero_iff` |
| [`Separable.lean`](Papers/arxiv_2309_14892/Separable.lean) | Sec. III (`def:separable_net`, `prop:separable_global_decoupled`, `thm:identif_separable_detK`) | `IsSeparablePartition`, `IsSeparable`, `separableNetwork`, `IsSeparable.isLocallyIdentifiableAt_iff_isGloballyIdentifiableAt`, `IsSeparable.separable_global_identifiability_dichotomy`, `det_sensitivitySquareMatrix_ne_zero_iff_separable_implication`, `detEqNumUnknownCounterexample` |
| [`Combinatorial.lean`](Papers/arxiv_2309_14892/Combinatorial.lean) | Sec. IV (`thm:combinatorial_charac`, general-topology necessary condition) | `IsSeparable.isGenericallyGloballyIdentifiable_iff_exists_repetition_ne_zero`, `IsSeparable.combinatorial_identifiability_dichotomy`, `IsGenericallyLocallyIdentifiable.exists_decoupled_repetition_ne_zero`, `IsGenericallyGloballyIdentifiable.exists_decoupled_repetition_ne_zero`, `not_locally_identifiable_at_all_of_forall_decoupled_repetition_eq_zero`, `bottleneckCancelNet` |
| [`FigureExample.lean`](Papers/arxiv_2309_14892/FigureExample.lean) | Sec. III, Fig. 1 (`fig:separable_ex`) | `Fig1Node`, `fig1Network`, `fig1Network_isSeparable`, `fig1Network_hasDirectedCycle`, `fig1StarMonomial`, `fig1Network_finsetPathCollectionsWithMonomial_eq`, `fig1Network_repetition_star`, `fig1Network_isGenericallyGloballyIdentifiable` |

Supporting reusable complex-analytic infrastructure for finite-dimensional isolated holomorphic fibers (used to prove local non-identifiability when `K(G)` drops rank everywhere in `Identifiability.lean`) resides in `PaperLib.Geometry.ComplexAnalytic.IsolatedFiber` ([`../../PaperLib/Geometry/ComplexAnalytic/IsolatedFiber.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/ComplexAnalytic/IsolatedFiber.lean)).

## Formalization Notes

1. **Typographical determinant condition in Theorem 3.1 (`3-separable.tex`, line 154)**:
   - **Compiled source statement (`arXiv:2309.14892v1`)**: After introducing the square $m_\circ \times m_\circ$ sensitivity matrix $K$ in the preceding paragraph (`3-separable.tex`, line 143) with the equivalence $\mathrm{rank}\, K = m_\circ \iff \det K \neq 0$, the concluding sentence of Theorem 3.1 (`3-separable.tex`, line 154) writes that $\det K = m_\circ$ is equivalent to the implication $C^\dag T(G_C) \Delta T(G_B) B^\dag = 0 \Rightarrow \Delta = 0$ holding for all $\Delta$ with the same zero entries as $G^\circ$.
   - **Discrepancy**: In general, $\det K$ need not equal $m_\circ$ when the implication holds; rather, the implication is equivalent to $\mathrm{rank}\, K = m_\circ$, i.e., $\det K \neq 0$ (as stated in parts (i)–(ii) of Theorem 3.1 and `3-separable.tex`, line 143).
   - **Counterexample (`Papers.arxiv_2309_14892.detEqNumUnknownCounterexample` and `detEqNumUnknownCounterexample_refutes_iff` in [`Separable.lean`](Papers/arxiv_2309_14892/Separable.lean))**: The 2-node separable network `detEqNumUnknownCounterexampleNet` with $V = \{0, 1\}$, excited node $\mathcal{B} = \{0\}$, measured node $\mathcal{C} = \{1\}$, known edge $(0, 0)$, unknown edge $(0, 1)$, and Schur-stable matrix `detEqNumUnknownCounterexampleMat` $=\begin{bmatrix} 1/2 & 0 \\ 1 & 0 \end{bmatrix}$ satisfies $m_\circ = n_B n_C = 1$, nonvanishing entries on all edges, eigenvalues $\{1/2, 0\}$ inside the open unit disc, and the block sensitivity implication $C^\dag T(G_C) \Delta T(G_B) B^\dag = 0 \Rightarrow \Delta = 0$, yet $\det K(G) = 2 \neq 1 = m_\circ$.
   - **Formalized statement**: `det_sensitivitySquareMatrix_ne_zero_iff_separable_implication` and `IsSeparablePartition.det_sensitivitySquareMatrix_ne_zero_iff_block_implication` in [`Separable.lean`](Papers/arxiv_2309_14892/Separable.lean) formalize the sharp equivalence using $\det K(G) \neq 0$.

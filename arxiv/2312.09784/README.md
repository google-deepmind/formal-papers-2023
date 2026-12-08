# Quantum Algorithm for Solving the Advection Equation using Hamiltonian Simulation

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A Lean 4 formalization of the analytical and mathematical results from *"Quantum Algorithm for Solving the Advection Equation using Hamiltonian Simulation"* by Peter Brearley and Sylvain Laizet (`arXiv:2312.09784`, *Phys. Rev. A* 110, 012430 (2024)), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *Quantum Algorithm for Solving the Advection Equation using Hamiltonian Simulation*
- **Author(s)**: Peter Brearley, Sylvain Laizet
- **Copyright**: Copyright © 2023–2024 Peter Brearley, Sylvain Laizet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09784 (`arXiv:2312.09784v3`, June 14, 2024); DOI: https://doi.org/10.1103/PhysRevA.110.012430
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source manuscript. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

All mathematical claims and analytical derivations in the source manuscript (`main.tex`, Sections I–V.A, Eqs. (1)–(25)) are formalized under `namespace Papers.arxiv_2312_09784` and re-exported by `Papers/arxiv_2312_09784/`. Numerical statevector simulation plots (Sections V.B–V.C and figures) are empirical experiments rather than mathematical theorems and are outside formal proof scope.

### Module Structure

| Module | Paper Section(s) | Key Formalized Results |
| :--- | :--- | :--- |
| `Defs.lean` | §§II–V.A (Eqs. (2)–(9), (11), (14), (17), (19), (22)–(25)) | `centralDiffOperator`, `advectionMatrix`, `heatMatrix`, `matrixSparsity`, `hamiltonianEmbedding`, `omegaOperator`, `approxA`, `approxI`, `approxILeft`, `evolveState`, `stepSuccessProb`, `minSuccessProb`, `advectionErrorMatrixA/I`, `advectionOverallErrorPerTime`, `heatErrorMatrixA/I`, `heatOverallErrorPerTime`, `poiseuilleCFL`, `channelInitial`, `channelAnalytical` |
| `ClassicalAdvection.lean` | §II (Eqs. (2)–(5)) | `centralDiffOperator_antiHermitian`, `exp_centralDiffOperator_mem_unitaryGroup`, `advectionMatrix_normal`, `advectionMatrix_not_unitary`, `advectionMatrix_classical_unstable`, `advectionMatrix_sqrt_gram_sub_one_norm`, `advectionMatrix_sparsity`, `hamiltonianEmbedding_sparsity` |
| `HamiltonianEmbedding.lean` | §II (Eqs. (6)–(9)), §III.B | `hamiltonianEmbedding_isHermitian`, `omegaOperator_mem_unitaryGroup`, `exp_fromBlocks_offDiag_toBlocks{₁₁,₁₂,₂₁,₂₂}`, `approxILeft_eq_cfc`, `approxI_eq_cfc`, `approxA_eq_mul_cfc`, `approxILeft_eq_approxI_of_normal`, `approxILeft_ne_approxI_counterexample`, `approxA_conjTranspose_mul_self_eq_cfc`, `approxA_l2_opNorm_le_one`, `approxA_pow_l2_opNorm_le_one`, `approxA_of_unitary`, `approxI_of_unitary`, `evolveState_condState_zero/one`, `evolveState_measure_zero/one`, `stepSuccessProb_add_failureProb`, `minSuccessProb_le_stepSuccessProb`, `exists_unit_stepSuccessProb_eq_minSuccessProb` |
| `Circulant4.lean` | §III (4×4 analysis) | Unitary 4×4 DFT `dft4Matrix`, `circulant4_eq_conj_diagonal`, `circulant4_l2_opNorm`, `approxA_circulant4`, `approxI_circulant4` |
| `AdvectionErrorAnalysis.lean` | §§III.A–III.C (Eqs. (10)–(17)) | `advection_approxA_eq`, `advection_errorMatrixA_eq`, `advection_norm_errorMatrixA`, `advection_approxI_eq`, `advection_errorMatrixI_eq`, `advection_norm_errorMatrixI`, `advection_minSuccessProb_eq_piecewise`, `advection_minSuccessProb_optimal`, `advection_minSuccessProb_optimal_tendsto_one`, `advection_overallErrorPerTime_eq`, `advection_overallErrorPerTime_div_r_tendsto`, `advection_overallErrorPerTime_tendsto_zero`, `advection_linear_slope_pos` |
| `HeatEquationComparison.lean` | §III.D (Eq. (19)) | `dft4Eig_heatRow`, `heat_norm_errorMatrixA_eq`, `heat_norm_errorMatrixI_eq`, `heat_minSuccessProb_eq`, `heat_overallErrorPerTime_eq`, `heat_overallErrorPerTime_tendsto_atTop_quarter`, `heat_overallErrorPerTime_tendsto_atTop_half`, `heat_overallErrorPerTime_tendsto_zero_right`, `heat_zero_limit_pi_div_two`, `heat_zero_limit_pos`, `heat_overallErrorPerTime_one_third_pi_div_two`, `heat_overallErrorPerTime_isLocalMin_one_third` |
| `ComplexityAndChannelFlow.lean` | §IV (Eqs. (20)–(21)), §V.A (Eqs. (22)–(25)) | `qubitCount_logb`, `grid64x64_qubitCount`, `timeSteps_scaling_rpow`, `timeSteps_halve_cfl`, `classical_timeComplexity_rpow`, `classical_quantum_speedup_ratio`, `advection_1d_sparsity_matches_formula`, `berryGateCount_le_of_bounded_hmax`, `poiseuilleCFL_bounds`, `channelInitial_l2_norm_sq`, `channelAnalytical_pde`, `channelAnalytical_periodic`, `channelAnalytical_wall_dirichlet`, `channelAnalytical_l2_norm_sq`, plus unconditional non-degenerate witnesses `witness_advection_evolve_and_error`, `witness_heat_local_min`, `witness_poiseuille_channel` |

### Upstream Reuse

- `CslibFrontier.Foundations.Quantum.Bipartite` and `CslibFrontier.Foundations.Quantum.Measurement`: bipartite state space (`Cslib.Quantum.ket`, `Cslib.Quantum.prodState`, `Cslib.Quantum.condState`, `Cslib.Quantum.measure`, `Cslib.Quantum.measureProb`, `Cslib.Quantum.measure_map_fst_apply`) for ancilla-solution state evolution and postselection probabilities in Eq. (9).
- `TauCeti.Analysis.Matrix.L2OpNorm` and `TauCeti.Analysis.Matrix.Eigenvalues.OperatorNorm`: `L²` operator-norm bounds (`Matrix.l2_opNorm_one_le`, `Matrix.l2_opNorm_conjTranspose_mul_self`).
- `Mathlib`: circulant matrices (`Matrix.circulant`), block matrices (`Matrix.fromBlocks`), matrix exponential (`NormedSpace.exp`), Hermitian continuous functional calculus (`cfc`), Euclidean operator norm (`Matrix.toEuclideanCLM`), `Real.sinc`, real calculus/limits, and interval integration.

## Formalization Notes

- **Block identification for $\widetilde{I}$ in Eqs. (8)–(9) (`main.tex:182-193`, `arXiv:2312.09784`)**: The prose immediately following Eq. (8) (`main.tex:182`) refers to the top-left block $\Omega_{00} = \cos(\theta \sqrt{A A^\dagger})$ as $\widetilde{I}$, whereas applying $\Omega$ to $|1\rangle|\phi_t\rangle$ in Eq. (9) (`main.tex:184-193`) multiplies $|\phi_t\rangle$ by the bottom-right block $\Omega_{11} = \cos(\theta \sqrt{A^\dagger A})$. For every normal matrix $A$ (including all periodic circulant advection and heat matrices analyzed in Sections II–III), the two blocks coincide (`Papers.arxiv_2312_09784.approxILeft_eq_approxI_of_normal`). For general non-normal matrices they can differ, as shown by the explicit $2 \times 2$ witness `Papers.arxiv_2312_09784.approxILeft_ne_approxI_counterexample` with $A = \bigl(\begin{smallmatrix}1 & 1\\ 0 & 0\end{smallmatrix}\bigr)$ and $\theta = \pi / \sqrt{2}$. Accordingly, `approxI` denotes the bottom-right block $\Omega_{11}$ appearing in Eq. (9) and `approxILeft` denotes the top-left block $\Omega_{00}$, with both block formulas proved in full.

# Lean 4 Formalization of `arXiv:2312.07690`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This package formalizes all analytical results of Pedro C. S. Costa, Dong An, Ryan Babbush, and
Dominic Berry, *"The discrete adiabatic quantum linear system solver has lower constant factors
than the randomized adiabatic solver"* (`arXiv:2312.07690`), covering Sections 2 and 4 and
Appendices A and B. All definitions and theorems are proved unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 3 and Appendix C report empirical
numerical simulations, tables, and scatter plots without formal mathematical theorems and are
outside the scope of theorem formalization.

## Source & Attribution

- **Title**: *The discrete adiabatic quantum linear system solver has lower constant factors than the randomized adiabatic solver*
- **Author(s)**: Pedro C. S. Costa, Dong An, Ryan Babbush, Dominic Berry
- **Copyright**: Copyright © 2023 Pedro C. S. Costa, Dong An, Ryan Babbush, Dominic Berry (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07690 (`arXiv:2312.07690v3`); DOI: https://doi.org/10.22331/q-2025-10-20-1887
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All public declarations live in `namespace Papers.arxiv_2312_07690` and are re-exported by
[`Papers/arxiv_2312_07690/`](Papers/arxiv_2312_07690/).

| Module | Source Coverage | Summary |
| :--- | :--- | :--- |
| `Defs.lean` | §2.1 (`main.tex:172-256`) | Qubit projectors `ketBraBit`, orthogonal projector `projPerp`, positive-definite Hamiltonians (`pdH0`, `pdH1`, `pdHamiltonian`), Hermitian dilation `hermitianDilation`, and non-Hermitian `nonHermAf` / `nonHermHamiltonian`. |
| `Adiabatic.lean` | §2.1–§2.2 (`main.tex:187-352`) | General off-diagonal spectral-gap lemma, PD and non-Hermitian gap bounds (`Δ_0(f)` and `√((1-f)² + (f/κ)²)`), discrete quantum-walk schedule `qwSchedule` and ODE, randomized schedule `rmSchedule`, `Θ(log κ)` length bounds on `v_b - v_a`, evolution unitarity, fidelity step bound, and `2 < 3e/2`. |
| `FilterCost.lean` | §4 (`main.tex:490-553`) | Phase-aligned 2-norm / infidelity equivalences (`δ = Δ² - Δ⁴/4`), geometric-series repetition analysis, filtering cost factoring (`eq:complex`, `eq:complex2`), post-filter fidelity bound `filteredFidelityBound`, and sharp 2-norm error bound `≤ ε_f` for `δ ≤ 1/2`. |
| `BlockEncoding.lean` | App. B (`main.tex:816-989`) | Factorizations of `H_0`, `H_1`, `H(s)`, rotation matrix `rotMatrix`, prefactor bounds `[1/√2, 1]`, Hermitian involutive unitary block encodings `pdBlockEncoding` and `nonHermBlockEncoding`, Szegedy walk operator `pdWalkOperator` with zero-eigenstate invariance, and a concrete non-degenerate witness. |
| `ClockSystem.lean` | App. A (`main.tex:795-808`) | `3T`-step HHL clock unitary `clockUnitary`, linear system `hhlMatrix` / `hhlNormMatrix`, Neumann-series inverse, `TauCeti.conditionNumber` upper bounds, exact normalized solution `hhlSolutionState`, and exact plateau measurement probability. |
| `LowerBound.lean` | App. A (`main.tex:795-814`) | Unbounded-error parity lower bound (`T ≤ 2Q`) via the polynomial method (`CslibFrontier`), 1-query block-encoding simulation `exists_phaseOracle_sim_of_hhlBlockEncoding`, the `Ω(κ log(1/ε))` query lower bound `qlsp_omega_kappa_log_inv_eps`, literal-`r` companion at precision `ε/4`, and a concrete non-degenerate witness. |

## Formalized Results

### Section 2: Adiabatic Hamiltonians, Schedules, and Randomized Method

- **Positive-definite Hamiltonians and spectral gap** (`main.tex:187-210`, `\eqref{eq:H0}`, `\eqref{eq:H1}`, `\eqref{eq:gapSc}`):
  - `Papers.arxiv_2312_07690.pdH0_isHermitian`, `pdH1_isHermitian`, `pdHamiltonian_isHermitian`
  - `Papers.arxiv_2312_07690.pdH0_mulVec_zeroKetProd`, `pdH1_mulVec_zeroKetProd_inv`, `pdHamiltonian_mulVec_zeroKetProd_inv`
  - `Papers.arxiv_2312_07690.pdHamiltonian_eigenvalue_norm_ge` (proves `|λ| ≥ 1 - f + f/κ` for every nonzero eigenvalue `λ` of `H(f)`, derived from the general off-diagonal lemma `blockOffDiag_eigenvalue_norm_ge`)
- **Discrete quantum-walk schedule** (`main.tex:211-227`, `\eqref{eq:gapCon}`, `\eqref{eq:sched1}`, `\eqref{eq:Gaps}`):
  - `Papers.arxiv_2312_07690.qwSchedule_zero`, `qwSchedule_one`, `qwSchedule_mem_Icc`
  - `Papers.arxiv_2312_07690.hasDerivAt_qwSchedule` (proves `f'(s) = d_p · Δ_0(f(s))^p`)
  - `Papers.arxiv_2312_07690.integral_pdGapLowerBound_rpow` (proves `∫₀¹ Δ_0(u)^{-p} du = d_p`)
- **Non-Hermitian dilation and spectral gap** (`main.tex:230-274`, `\eqref{eq:Avec}`, `\eqref{eq:Hsencoding}`, `\eqref{eq:Af}`, `\eqref{eq:H0H1_general}`):
  - `Papers.arxiv_2312_07690.hermitianDilation_isHermitian`, `nonHermAf_isHermitian`, `nonHermHamiltonian_isHermitian`, `nonHermAf_mul_self`
  - `Papers.arxiv_2312_07690.nonHermHamiltonian_eigenvalue_norm_ge` (proves `|λ| ≥ √((1-f)² + (f/κ)²)`), `nonHermGapLowerBound_ge_pdGapLowerBound_div_sqrt_two`
  - `Papers.arxiv_2312_07690.nonHermHamiltonian_zero_mulVec`, `nonHermHamiltonian_one_mulVec`, `nonHermHamiltonian_eq_linear`
- **Randomized adiabatic method** (`main.tex:276-352`, `\eqref{eqn:RM_operator}`, `\eqref{eqn:Hsim_bound_JLPSS}`, `\eqref{eqn:Hsim_bound_BBN}`):
  - `Papers.arxiv_2312_07690.rmSchedule_rmVa`, `rmSchedule_rmVb`, `rmVa_lt_rmVb`, `hasDerivAt_rmSchedule`, `rmSchedule_strictMono`
  - `Papers.arxiv_2312_07690.rmVb_sub_rmVa_eq`, `rmVb_sub_rmVa_le`, `log_two_mul_le_rmVb_sub_rmVa` (proves `v_b - v_a = Θ(log κ)`)
  - `Papers.arxiv_2312_07690.rmEvolutionOp_mem_unitaryGroup`, `rmFidelity_step_bound` (`(1 - L²/q²)^q ≥ 1 - δ`), `hsim_leading_constant_lt` (`2 < 3e/2`)

### Section 4: Cost with Eigenstate Filter

- **2-norm and infidelity conversions** (`main.tex:494-496, 530`):
  - `Papers.arxiv_2312_07690.norm_sub_eq_twoNormOfInfidelity`, `infidelity_eq_infidelityOfTwoNorm`
  - `Papers.arxiv_2312_07690.infidelityOfTwoNorm_twoNormOfInfidelity`, `twoNormOfInfidelity_infidelityOfTwoNorm`
- **Repetition series and total cost factoring** (`main.tex:509-537`, `\eqref{eq:complex}`, `\eqref{eq:complex2}`):
  - `Papers.arxiv_2312_07690.hasSum_paper_repetition_series`, `hasSum_geometric_expected_repetitions`, `geometric_expected_repetitions_le_paper_series`
  - `Papers.arxiv_2312_07690.filterCostPaper_eq_half_failure`, `qwTotalCostPaper_factor_kappa`, `rmTotalCostPaper_factor_kappa`
- **Post-filter fidelity and error inversion** (`main.tex:497, 542-552`):
  - `Papers.arxiv_2312_07690.hasSum_filtered_correct_prob`, `hasSum_filtered_wrong_prob`
  - `Papers.arxiv_2312_07690.twoNormOfInfidelity_filteredFidelityBound_eq`, `twoNormOfInfidelity_filteredFidelityBound_le_of_le_half`

### Appendix B: Block Encodings and Walk Operator

- **Hamiltonian factorizations and reflection identity** (`main.tex:855-894, 930-940`, `\eqref{eq:Hs}`):
  - `Papers.arxiv_2312_07690.pdH1_eq_factorization`, `pdH0_eq_factorization`, `pdHamiltonian_eq_factorization`, `diagProjQb_eq_reflection`
- **Positive-definite block encoding and walk operator** (`main.tex:820-963`, `\eqref{eq:C-rot}`, `\eqref{eq:sel_2}`, Fig. `\ref{fig:block}`):
  - `Papers.arxiv_2312_07690.rotMatrix_mem_unitaryGroup`, `blockEncodingPrefactor_mem_Icc` (`1/√2 ≤ prefactor ≤ 1`)
  - `Papers.arxiv_2312_07690.pdBlockEncoding_isHermitian`, `pdBlockEncoding_mul_self`, `pdBlockEncoding_mem_unitaryGroup`
  - `Papers.arxiv_2312_07690.blockProject_pdBlockEncoding` (proves exact projection `⟨0|U_{H(s)}|0⟩ = prefactor(f) · H(f)`)
  - `Papers.arxiv_2312_07690.pdWalkOperator_mem_unitaryGroup`, `pdWalkOperator_sq_mulVec_zeroEigenstate`
- **Non-Hermitian block encoding and witness** (`main.tex:965-989`, Fig. `\ref{fig:block2}`):
  - `Papers.arxiv_2312_07690.nonHermBlockEncoding_isHermitian`, `nonHermBlockEncoding_mem_unitaryGroup`, `blockProject_nonHermBlockEncoding`
  - `Papers.arxiv_2312_07690.blockEncoding_nondegenerate_witness`

### Appendix A: `Ω(κ log(1/ε))` Query Lower Bound

- **HHL clock system and conditioning** (`main.tex:798-807`):
  - `Papers.arxiv_2312_07690.clockUnitary_mem_unitaryGroup`, `clockUnitary_pow_plateau`, `clockUnitary_pow_three_mul_mulVec_zero`
  - `Papers.arxiv_2312_07690.hasSum_hhlMatrix_inv`, `norm_hhlNormMatrix_le_one`, `conditionNumber_hhlNormMatrix_le`, `conditionNumber_hhlNormMatrix_rpow_le`, `conditionNumber_hhlNormMatrix_rpow_two_le`
  - `Papers.arxiv_2312_07690.norm_hhlSolutionState`, `hhlNormMatrix_mulVec_hhlSolutionState`, `measureProb_hhlSolutionState_plateau`
- **Parity reduction and block-encoding query lower bound** (`main.tex:807-814`):
  - `Papers.arxiv_2312_07690.card_le_two_mul_of_measureProb_bias_parity`, `card_le_two_mul_of_unboundedError_parity` (via `Cslib.Quantum.measureProb_run_mem_lowDegree` and Boolean Fourier analysis from `CslibFrontier`)
  - `Papers.arxiv_2312_07690.hhlBlockEncoding_mem_unitaryGroup`, `blockProject_hhlBlockEncoding`
  - `Papers.arxiv_2312_07690.exists_phaseOracle_sim_of_hhlBlockEncoding` (1-query simulation of `hhlBlockEncoding` and its adjoint by `Cslib.Quantum.phaseOracle`)
  - `Papers.arxiv_2312_07690.qlsp_query_lower_bound_general`, `qlsp_omega_kappa_log_inv_eps` (proves `∀ κ ≥ 6, 0 < ε ≤ 1/6`, an explicit family of normalized QLSP instances with `‖A_x‖ ≤ 1` and `κ(A_x) ≤ κ` forces `((κ - 2) · log(1/ε) / 4 - 1) / 2 ≤ Q` block-encoding queries), `qlsp_query_lower_bound_literal_rpow`, and `qlsp_lower_bound_nondegenerate_witness`.

## Formalization Notes

During formalization of `arXiv:2312.07690` (`main.tex`), six localized discrepancies in the source text were identified, proved via counterexample theorems under standard Lean axioms, and paired with their sharp repaired statements:

1. **Schedule normalization integral variable (`main.tex:216`, Section 2.1.1, `arXiv:2312.07690`)**:
   Line 216 defines `d_p = ∫₀¹ Δ_0^{-p}(u) du`, overloading the symbol `Δ_0` from `\eqref{eq:gapSc}` (`Δ_0(s) = 1 - f(s) + f(s)/κ`). Integrating the schedule-value function `u ↦ (1 - u + u/κ)^{-p}` over `u ∈ [0, 1]` yields the intended normalization constant `d_p = (κ^{p-1} - 1) / ((p - 1)(1 - 1/κ))` (`Papers.arxiv_2312_07690.integral_pdGapLowerBound_rpow`), whereas integrating the time-parametrized function `s ↦ Δ_0(f(s))^{-p}` over `s ∈ [0, 1]` does not equal `d_p`: at `κ = 2, p = 2`, the time integral equals `7/3` while `d_p = 2` (`Papers.arxiv_2312_07690.qwSchedule_time_integral_ne_normConst`).

2. **Pauli raising/lowering orientation in general `H_0, H_1` (`main.tex:259-263`, Section 2.1.2, `\eqref{eq:H0H1_general}`, `arXiv:2312.07690`)**:
   With the stated convention `σ_+ = |1⟩⟨0|` and `σ_- = |0⟩⟨1|`, the off-diagonal blocks of `(1 - f) H_0 + f H_1` in `\eqref{eq:H0H1_general}` are transposed relative to `\eqref{eq:Hsencoding}` (`main.tex:243-248`). On the concrete 1-dimensional system `A = 1`, `b = |0⟩`, `f = 1`, the literal combination differs from `\eqref{eq:Hsencoding}` (`Papers.arxiv_2312_07690.nonHermHamiltonianLiteral_ne_nonHermHamiltonian`). Using `|0⟩⟨1|` on the `A(f) Q_b` block and `|1⟩⟨0|` on the `Q_b A(f)` block restores exact equality with `\eqref{eq:Hsencoding}` (`Papers.arxiv_2312_07690.nonHermHamiltonian_eq_linear`).

3. **Inequality direction for post-filter 2-norm error (`main.tex:497`, Section 4, `arXiv:2312.07690`)**:
   Line 497 writes that the post-filter 2-norm error is at most `ε_f` `(for δ > 1/2)`. Using the fidelity lower bound `f ≥ (1 - δ) / (1 - δ + δ ε_f²)` (`main.tex:545`), the sharp condition for `√(2 - 2√f) ≤ ε_f` across `ε_f ≥ 0` is `δ ≤ 1/2` (`Papers.arxiv_2312_07690.twoNormOfInfidelity_filteredFidelityBound_le_of_le_half`). For `δ = 3/4 > 1/2` and `ε_f = 1/10`, the bound strictly exceeds `ε_f` (`Papers.arxiv_2312_07690.not_twoNorm_le_filterParam_of_gt_half`).

4. **Average repetition count under geometric failure probability (`main.tex:509-513`, Section 4, `arXiv:2312.07690`)**:
   Line 512 writes the average number of repetitions for per-round failure probability `r = δ(1 - ε_f²)` as `∑_{n=0}^∞ (n + 1) r^n = (1 - r)^{-2}`. That series identity holds (`Papers.arxiv_2312_07690.hasSum_paper_repetition_series`) and upper-bounds the true expected number of trials `∑_{n=0}^∞ (n + 1)(1 - r) r^n = (1 - r)^{-1}` (`hasSum_geometric_expected_repetitions`, `geometric_expected_repetitions_le_paper_series`), omitting the stopping-event factor `(1 - r)`. At `r = 1/2`, the exact geometric expectation is `2 < 4 = (1 - 1/2)^{-2}` (`Papers.arxiv_2312_07690.expected_repetitions_strict_lt_paper_series`). The paper's cost expressions `\eqref{eq:complex}` and `\eqref{eq:complex2}` (`main.tex:527-535`) remain valid upper bounds and are formalized verbatim (`filterCostPaper_eq_half_failure`, `qwTotalCostPaper_factor_kappa`, `rmTotalCostPaper_factor_kappa`).

5. **Plateau probability exponent in the `Ω(κ log(1/ε))` lower bound (`main.tex:801-807`, Appendix A, `arXiv:2312.07690`)**:
   With the literal choice `A = I - U ε^{1/T}` (`main.tex:801`), the normalized solution state has probability `ε² / (1 + ε² + ε⁴)` (`Θ(ε²)`, not `Θ(ε)`) on the plateau `t ∈ [T, 2T)` (`Papers.arxiv_2312_07690.measureProb_hhlSolutionState_plateau_literal`). Consequently, a unit vector supported entirely outside the plateau still lies within 2-norm distance strictly less than `ε` for every `0 < ε ≤ 1`, so precision `ε` does not by itself force nonzero plateau mass (`Papers.arxiv_2312_07690.l806_zero_plateau_error_lt_eps`). Both natural repairs preserve the `Ω(κ log(1/ε))` bound: taking `r = ε^{1/(2T)}` gives exact plateau probability `ε / (1 + ε + ε²)` (`measureProb_hhlSolutionState_plateau_half`) and proves the full `Ω(κ log(1/ε))` lower bound at precision `ε` (`Papers.arxiv_2312_07690.qlsp_omega_kappa_log_inv_eps`), while keeping the literal `r = ε^{1/T}` yields `T ≤ 2Q` at precision `ε / 4` (`Papers.arxiv_2312_07690.qlsp_query_lower_bound_literal_rpow`).

6. **Controlled projector `CU_{Q_b}` indices and conjugation order (`main.tex:942-946`, Appendix B.1, `arXiv:2312.07690`)**:
   The displayed expression for `CU_{Q_b}` has two typographical slips: (a) the second branch repeats `|0⟩⟨0|_{a_h}` instead of `|1⟩⟨1|_{a_h}`, making the operator non-unitary (`Papers.arxiv_2312_07690.ctrlProjQbLiteral_not_mem_unitaryGroup`), and (b) the outer conjugation applies `U_b†` on the left and `U_b` on the right instead of `U_b (·) U_b†` (as written in `main.tex:939`), which fails to implement `Q_b = I - |b⟩⟨b|` when `U_b |0⟩ = |b⟩` and `U_b† |0⟩ ≠ |b⟩` (`Papers.arxiv_2312_07690.ctrlProjQbSwapped_ne_projPerp`). Fixing both yields a Hermitian involutive unitary (`ctrlProjQbOp_mem_unitaryGroup`) and exact block encoding of `H(s)` (`Papers.arxiv_2312_07690.blockProject_pdBlockEncoding`, `blockProject_nonHermBlockEncoding`).

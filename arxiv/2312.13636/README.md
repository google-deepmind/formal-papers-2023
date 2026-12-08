# Quantum Optimization Algorithms in Operations Research (`arXiv:2312.13636`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical formulations, equations, asymptotic
complexity comparisons, and complexity-theoretic statements in Florian Klug, *"Quantum
Optimization Algorithms in Operations Research: Methods, Applications, and Implications"*
(`arXiv:2312.13636`).

## Source & Attribution

- **Title**: *Quantum Optimization Algorithms in Operations Research: Methods, Applications, and Implications*
- **Author(s)**: Florian Klug
- **Copyright**: Copyright © 2023 Florian Klug (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13636 (`arXiv:2312.13636`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The source manuscript (`paper.md`) is an Operations Research
overview and survey paper without formal theorem environments. Sections 2.3–2.5 (qualitative
architectural comparison and literature overview tables across sequencing, routing, scheduling,
batching, inventory, and finance), Implications 4–5 of Section 3, and Section 4 (Conclusion)
consist of qualitative expository discussion rather than mathematical theorems.

This package formalizes every explicit mathematical equation, equivalence, asymptotic scaling
comparison, and computational-complexity statement appearing in Sections 2.1, 2.2, and 3
(Implications 1–3 and Fig. 6), built directly on canonical `Mathlib` and `CslibFrontier`
carriers with zero `sorry`s under standard Lean axioms.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2312_13636.NPNotSubsetBQP` models the widely believed open complexity separation `NP ⊈ BQP` (Section 3, Implication 3, `paper.md:328`) strictly as an explicit `Prop` hypothesis on conditional corollaries.

## Modules

- `Papers/arxiv_2312_13636/` — Umbrella re-export module (`Papers.arxiv_2312_13636`).
- `Papers/arxiv_2312_13636/QuantumAnnealing.lean` — Section 2.1 (Eqs. 1–6): Schrödinger
  evolution, unitary propagator `U(t) = exp((-i t / ħ) H)`, energy-eigenbasis expansion,
  variational ground-state bound, spectral gap, linear adiabatic interpolation, uniform
  superposition `|e₀⟩` and ground-state optimality for both `I - |e₀⟩⟨e₀|` and `-∑ᵢ Xᵢ`, and
  exact affine QUBO–Ising equivalence preserving global minimizers.
- `Papers/arxiv_2312_13636/GateBasedHHL.lean` — Section 2.2 (Eqs. 7–10 and Table 1): unitary
  reversibility and probability normalization, canonical quantum gates (`X`, `H`, `CNOT`,
  `R_{π/4}`) and 1-qubit QFT Fourier basis, Hermitian spectral decomposition `A` and `A⁻¹`,
  exact HHL eigenbasis linear-system inversion, local Hamiltonian phase simulation `e^(-i A t)`,
  condition-number bounds `κ(A) ≥ 1`, and Table 1 asymptotic dominance (`=o[atTop]`) theorems.
- `Papers/arxiv_2312_13636/Implications.lean` — Section 3 (Implications 1–3 and Fig. 6):
  Turing decidability of `BQP`, exact quadratic-speedup cost break-even equivalence
  (`c_qbit √n < c_cbit n ↔ n > (c_qbit / c_cbit)²`) and its `10⁸ ↦ 10¹⁶` specialization,
  complexity-class hierarchy (`P ⊆ NP ∩ BQP`, `NP ∪ BQP ⊆ PSPACE`), `BQP` complement closure
  and error amplification, `NP`-completeness of `TSP` and `SymTSP`, and conditional
  consequences of `NP ⊈ BQP`.
- `Papers/arxiv_2312_13636/NonVacuity.lean` — Unconditional non-degenerate intended-domain
  witnesses inhabiting the main quantum-annealing, QUBO–Ising, non-diagonal HHL, break-even,
  and 3-city `TSP` theorems.

## Source Correspondence

| Source Reference (`paper.md`) | Lean Declaration(s) (`Papers.arxiv_2312_13636.*`) |
| :--- | :--- |
| §2.1 Eq. (1) (`paper.md:51`) | `schrodingerPropagator`, `schrodingerState`, `hasDerivAt_schrodingerState`, `schrodinger_eq`, `schrodingerPropagator_mem_unitaryGroup`, `norm_schrodingerState`, `measureProb_schrodingerState_univ`, `schrodingerPropagator_add` |
| §2.1 Eq. (2) (`paper.md:57`) | `schrodingerState_eigenbasis_expansion`, `eq2_literal_eigenvalue_coeffs_ne` |
| §2.1 Eq. (3) & ground state (`paper.md:63-66, 85`) | `hamiltonian_eigenvalue_eq`, `energyExpectation`, `energyExpectation_eq_sum`, `groundEnergy`, `groundEnergy_mul_norm_sq_le_energyExpectation`, `exists_groundState`, `spectralGap`, `spectralGap_nonneg` |
| §2.1 Eq. (4) (`paper.md:76`) | `adiabaticHamiltonian`, `adiabaticHamiltonian_zero`, `adiabaticHamiltonian_final`, `adiabaticHamiltonian_isHermitian`, `hasDerivAt_adiabaticHamiltonian_clm`, `energyExpectation_adiabaticHamiltonian` |
| §2.1 Eq. (5) & transverse field (`paper.md:79-83, 104`) | `uniformSuperposition`, `uniformSuperposition_apply`, `norm_uniformSuperposition`, `measureProb_uniformSuperposition_singleton`, `projectorInitialHamiltonian_uniformSuperposition`, `projectorInitialHamiltonian_of_orthogonal`, `transverseFieldHamiltonian_uniformSuperposition`, `neg_card_mul_norm_sq_le_energyExpectation_transverseField` |
| §2.1 Eq. (6) & QUBO–Ising (`paper.md:85-97`) | `quboEnergy`, `quboScheduleEnergy`, `isingEnergy`, `quboEnergy_eq_isingEnergy`, `isMin_quboEnergy_iff_isingEnergy`, `eq6_schedule_final_drops_linear_bias` |
| §2.2 Unitary gates & QFT (`paper.md:115-120, 171`) | `unitary_reversible`, `unitaryEquiv_injective`, `measureProb_unitaryEquiv_univ`, `measureProb_unitaryEquiv_univ_of_unit`, `pauliXGate`, `hadamardGate`, `cnotGate`, `phasePiDiv4Gate`, `qft_two_ket_zero`, `qft_two_ket_one`, `orthonormal_qft_two_basis` |
| §2.2 Eqs. (7)–(10) & HHL (`paper.md:126, 130, 155-176`) | `ketBra`, `isUnit_det_iff_eigenvalues_ne_zero`, `hermitian_spectral_sum`, `hermitian_inv_spectral_sum`, `eigenbasis_expansion`, `hhlSolution`, `hhlSolution_eq_inv_mulVec`, `mulVec_hhlSolution`, `linearSystem_eq_iff_eq_hhlSolution`, `hhl_hamiltonian_simulation`, `conditionNumber`, `one_le_conditionNumber`, `conditionNumber_mul_norm_bound`, `eq8_fixed_eigenvalue_index_ne` |
| §2.2 Table 1 (`paper.md:130-152`) | `conjugateGradientCost_isLittleO_gaussianElimination`, `hhlCost_isLittleO_conjugateGradient`, `ambainisCost_isLittleO_hhl_in_kappa`, `hhlCost_isLittleO_ambainis_in_inv_eps`, `ssoCost_isLittleO_hhl_in_kappa`, `cksCost_isLittleO_sso_in_inv_eps` |
| §3 Implication 1 (`paper.md:309-311`) | `bqp_subset_isDecidable`, `p_subset_bqp_subset_isDecidable` |
| §3 Implication 2 (`paper.md:318-322`) | `quadratic_speedup_breakeven`, `quadratic_speedup_breakeven_le`, `quadratic_speedup_breakeven_ten_pow_eight` |
| §3 Implication 3 & Fig. 6 (`paper.md:325-334`) | `p_subset_bqp`, `p_subset_np`, `np_subset_pspace`, `bqp_subset_pspace`, `fig6_complexity_hierarchy`, `bqp_compl_closed`, `bqp_error_amplification`, `tsp_npComplete`, `symTSP_npComplete`, `tsp_mem_P_iff_P_eq_NP`, `NPNotSubsetBQP`, `p_ne_np_of_npNotSubsetBQP`, `tsp_not_mem_P_of_npNotSubsetBQP` |

## Upstream Reuse

- **`Mathlib`**: `Matrix.IsHermitian.spectral_theorem`, `Matrix.IsHermitian.eigenvalues`,
  `Matrix.IsHermitian.eigenvectorBasis`, `Matrix.toEuclideanCLM`, `Matrix.exp_conj`,
  `Matrix.exp_diagonal`, `Matrix.exp_add_of_commute`, `hasDerivAt_exp_smul_const'`,
  `Asymptotics.IsLittleO`, `isLittleO_log_rpow_atTop`, `isLittleO_pow_pow_atTop_of_lt`.
- **`CslibFrontier`**: `Cslib.Quantum.Qubits`, `Cslib.Quantum.ket`, `Cslib.Quantum.measureProb`,
  `Cslib.Quantum.unitaryEquiv`, `Cslib.Quantum.Gate.{not, hadamard, cnot, phaseT}`,
  `Cslib.Quantum.qft`, `Cslib.Complexity.{P, NP, BQP, PSPACE, EXP, NPComplete, TSP, SymTSP}`,
  `Cslib.Complexity.{P_subset_BQP, P_subset_NP, NP_subset_PSPACE, BQP_subset_PSPACE,
  PSPACE_subset_EXP, isDecidable_of_mem_EXP, compl_mem_BQP,
  mem_BQP_iff_forall_errorExponent, TSP_npComplete, SymTSP_npComplete}`, and
  `Turing.MultiTapeTM.IsDecidable`.

## Formalization Notes

Three minor notational slips appear in the expository display equations of
`paper.md` (`arXiv:2312.13636`). In each case we formalize
the intended standard mathematical statement in full and include a short witness theorem
documenting the literal typographical form:

1. **Eq. (2) expansion coefficients (`paper.md:57`)**: The displayed superposition writes
   `Ψ(t) = ∑ Eᵢ |eᵢ⟩`, reusing the energy eigenvalue symbol `Eᵢ` for the complex state
   amplitudes. Using the eigenvalues themselves cannot represent arbitrary eigenstates (for
   `H = diag(0, 1)`, the zero-energy eigenstate `|e₀⟩` does not equal `∑ᵢ Eᵢ |eᵢ⟩`,
   witnessed by `Papers.arxiv_2312_13636.eq2_literal_eigenvalue_coeffs_ne`). The standard
   phase-evolved eigenbasis expansion with amplitudes `cⱼ(t) = ⟨eⱼ | Ψ₀⟩ exp(-i Eⱼ t / ħ)` is
   proved in `Papers.arxiv_2312_13636.schrodingerState_eigenbasis_expansion`.
2. **Eq. (6) schedule weights (`paper.md:89, 97`)**: The displayed QUBO schedule writes
   `H(k) = A(k) ∑ aᵢ qᵢ + B(k) ∑_{i < j} bᵢⱼ qᵢ qⱼ` while the accompanying prose describes
   reducing `A(k)` from `1` to `0` and increasing `B(k)` from `0` to `1`. Setting `A(1) = 0`
   omits the linear bias term `∑ aᵢ qᵢ` from the final QUBO objective whenever `a ≠ 0`
   (witnessed by `Papers.arxiv_2312_13636.eq6_schedule_final_drops_linear_bias`), whereas
   in standard quantum annealing `A(k)` weights the transverse-field driver `-∑ Xᵢ` and `B(k)`
   weights the full QUBO Hamiltonian `∑ aᵢ qᵢ + ∑_{i < j} bᵢⱼ qᵢ qⱼ`. Both the transverse-field
   driver (`transverseFieldHamiltonian`) and the full QUBO–Ising equivalence
   (`quboEnergy_eq_isingEnergy`, `isMin_quboEnergy_iff_isingEnergy`) are formalized in full.
3. **Eq. (8) summation index (`paper.md:158`)**: The spectral decomposition prints
   `A = ∑_{j=1}^N λᵢ |uⱼ⟩⟨uⱼ|` and `A⁻¹ = ∑_{j=1}^N λᵢ⁻¹ |uⱼ⟩⟨uⱼ|` with `λᵢ` instead of
   `λⱼ`. Holding a fixed eigenvalue `λᵢ` outside the sum collapses the sum to `λᵢ I`, which
   disagrees with any Hermitian matrix having two distinct eigenvalues (witnessed by
   `Papers.arxiv_2312_13636.eq8_fixed_eigenvalue_index_ne`). The intended decompositions with
   `λⱼ` and `λⱼ⁻¹` are proved in `Papers.arxiv_2312_13636.hermitian_spectral_sum` and
   `Papers.arxiv_2312_13636.hermitian_inv_spectral_sum`.

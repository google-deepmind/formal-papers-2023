# Formalization of arXiv:2311.03719

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, propositions, commutator-scaling bounds,
encoding identities, QPE/Trotter resource derivations, and VSCF variational identities in
Trenev et al., *Refining resource estimation for the quantum computation of vibrational molecular
spectra through Trotter error analysis* (`arXiv:2311.03719`).

All formalized results are proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero megatheorem axioms. Empirical quantum-chemistry benchmark tables and plots
derived from external potential-energy-surface simulations (the non-zero and cutoff term counts in
Table 2, the numerical Trotter curves in Figure 3, the 100-run randomized greedy circuit-depth
ratios in Table 3, and the molecular comparison sizes in Appendix B Table 4) lie outside the
scope of pure mathematical proof and are not formalized.

## Source & Attribution

- **Title**: *Refining resource estimation for the quantum computation of vibrational molecular spectra through Trotter error analysis*
- **Author(s)**: Dimitar Trenev, Pauline J Ollitrault, Stuart M. Harwood, Tanvi P. Gujarati, Sumathy Raman, Antonio Mezzacapo, Sarah Mostame
- **Copyright**: Copyright © 2023 Dimitar Trenev, Pauline J Ollitrault, Stuart M. Harwood, Tanvi P. Gujarati, Sumathy Raman, Antonio Mezzacapo, Sarah Mostame (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03719 (`arXiv:2311.03719v2`); DOI: https://doi.org/10.22331/q-2025-02-11-1630
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

- `Papers/arxiv_2311_03719/` — Top-level umbrella importing all submodules.
- `Papers/arxiv_2311_03719/NestedCommutator.lean` — Section 3.2: nested commutators in general
  associative rings, Propositions 1 and 2 (`prop:zero_or_not`, `prop:zero_iff`), Hermitian and
  weighted multi-qubit Pauli strings built on `Cslib.Quantum.pauliString`, norm dichotomy,
  `p(p + 1) / 2` pair-check count, and concrete 2-qubit non-vacuity witnesses.
- `Papers/arxiv_2311_03719/CommutatorScaling.lean` — Sections 3.1 and 3.3: commutator scaling
  `α_p(S)` (`eq:comm_scaling`), weight sum `N(S)`, scaling homogeneity, monotonicity, repaired
  crude, binomial-splitting, and recursive second-order bounds (`eq:crude_bound`,
  `eq:first_approx`, Eqs. (25)–(26)), dominance of the recursive bound over the crude cross-term
  bound, and compiling Pauli counterexamples to the unscaled literal inequalities.
- `Papers/arxiv_2311_03719/VibrationalEncoding.lean` — Sections 2.1, 2.2, 4.2, and 4.3:
  `D`-truncated `L`-mode Hamiltonian term counts (`eq:num_terms_asymp`), exact verification of
  all seven `N_H` values in Table 2 (`tab:num_terms`), linear polyyne mode and qubit counts
  (`eq:num_modes`), and unary/binary qubit encoding identities (Eqs. (6)–(8), (11)).
- `Papers/arxiv_2311_03719/QpeResourceAnalysis.lean` — Sections 2.3, 2.4, and Appendix A:
  shifted/rescaled Hamiltonian spectrum normalization, QPE ancilla sizing, unitary `2^n`-dim QFT
  and exact phase kickback, Trotter-QPE scaling derivations (Eqs. (13)–(17), Table 1), VSCF
  unitary exponentiation, first-order variational energy gradient (`eq:derivative_VSCF_Energy`,
  `eq:Optimal_Criterion`), and the one-body effective mean-field Fock matrix (`eq:EMF`).

## Main Formalized Results

All declarations live in `namespace Papers.arxiv_2311_03719`.

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Proposition 1 (`\label{prop:zero_or_not}`, `main.tex:651-665`) | `nestedCommutator_eq_pow_two_mul_orderedProd`, `nestedCommutator_eq_zero_of_not_allOddAntiComm` |
| Proposition 2 (`\label{prop:zero_iff}`, `main.tex:706-714`) | `nestedCommutator_weightedPauliString_eq_zero_iff`, `nestedCommutator_weightedPauliString_eq_zero_iff_symplectic` |
| Norm dichotomy & `p(p + 1)/2` checks (`main.tex:727`) | `l2_opNorm_nestedCommutator_weightedPauliString_of_allOdd`, `l2_opNorm_nestedCommutator_weightedPauliString_of_not_allOdd`, `card_strictLowerPairs` |
| Pauli string commutation & norm (`main.tex:569, 615`) | `hermitianPauliString_mul_comm`, `WeightedPauliString.comm_or_anticomm`, `WeightedPauliString.l2_opNorm_toMatrix` |
| Eq. (19) commutator scaling & homogeneity (`\label{eq:comm_scaling}`, `main.tex:431, 573-585`) | `commutatorScaling`, `weightSum`, `commutatorScaling_smul`, `commutator_add_central_left` |
| Eq. (21) crude bound (`\label{eq:crude_bound}`, `main.tex:603`) | `commutatorScaling_le_crude_bound` (repaired), `crude_bound_literal_false` (counterexample) |
| Eq. (24) splitting bounds & boundaries (`\label{eq:first_approx}`, `main.tex:813-826`) | `commutatorScaling_mono`, `commutatorScaling_le_splitting_binomial`, `splitting_boundary_cases`, `splitting_upper_bound_literal_false` |
| Eqs. (25)–(26) second-order cross bounds (`main.tex:830-863`) | `secondOrderCrossSum_le_crude`, `secondOrderCrossSum_le_recursive`, `secondOrderCrossSum_le_recursive_relaxed`, `recursive_bound_le_crude_bound`, `commutatorScaling_two_le_recursive`, `secondOrderCrossSum_bounds_literal_false_and_sharp` |
| Eq. (3) & Table 2 term counts (`\label{eq:num_terms_asymp}`, `main.tex:259, 1019-1025`) | `vibrationalTermCount`, `vibrationalTermCount_le`, `table2_polyyne_term_counts` |
| Eq. (27) polyyne modes & qubit counts (`\label{eq:num_modes}`, `main.tex:961-974`) | `polyyneModes_eq_carbon`, `polyyneModes_eq_triple`, `polyyneModes_examples`, `polyyne_qubit_counts` |
| Eqs. (6)–(8), (11) qubit encodings (`\label{eq:SQBosonicDefinition}`, `main.tex:293-350`) | `unaryCreation_mulVec_of_false`, `unaryCreation_mulVec_of_true`, `unaryAnnihilation_mulVec_of_true`, `unaryAnnihilation_mulVec_of_false`, `unaryCreation_eq_pauli`, `unaryAnnihilation_eq_pauli`, `unary_pauli_mapping_literal_false`, `commutator_unaryAnnihilation_unaryCreation_same`, `ketBra_false_true_eq_pauli`, `ketBra_true_false_eq_pauli`, `ketBra_false_false_eq_pauli`, `ketBra_true_true_eq_pauli`, `binaryKetBra_apply` |
| Section 2.3 QPE scaling, ancillas & QFT (`main.tex:384-402`) | `scaledHamiltonian_eigenvalue_mem_Icc`, `l2_opNorm_pauliHamiltonian_le`, `qpePrecisionBits_accuracy`, `qpeAncillaQubits_eq_add_two`, `qftMatrix_mem_unitaryGroup`, `qpePhaseState_norm_sq`, `qftMatrix_mulVec_qpePhaseState_exact` |
| Section 2.4 Trotter-QPE scaling & Table 1 (`\label{eq:trotter_step}`–`\label{eq:trotter_number_2}`, `main.tex:428-522`) | `trotterStepFormula_scale_invariance`, `qpe_success_prob_lower_bound`, `trotter_approach1_per_power`, `trotter_approach1_total`, `trotter_approach2_per_power`, `trotter_approach2_total`, `qpe_controlled_repetitions`, `binaryDepth_eq_two_mul_log_sq_mul_unaryDepth` |
| Appendix A VSCF unitarity, gradient & EMF (`\label{eq:derivative_VSCF_Energy}`, `main.tex:1159-1180`) | `exp_mem_unitaryGroup_of_skewHermitian`, `hasDerivAt_vscfEnergy_zero`, `vscf_stationarity_iff`, `emf_oneBody_eq` |

## Formalization Notes

During formalization of `arXiv:2311.03719`, we identified and resolved the following small
normalization and convention discrepancies in the compiled TeX source (`main.tex`). In each case we prove an explicit counterexample theorem on genuine
carriers under all standing hypotheses together with the sharp repaired statement:

1. **Commutator-triangle factors `2^p` in Eqs. (21), (24), (25), and (26) (`main.tex:603, 818-821, 839, 856-862`)**:
   Since `‖[A, B]‖ = ‖AB - BA‖ ≤ 2 ‖A‖ ‖B‖` (and each nonzero nested commutator of weighted Pauli
   strings has norm `2^p ∏ |c_{i_k}|`, as noted in `main.tex:727`), bounding `m` commutator
   brackets via the triangle inequality introduces a factor `2^m`:
   - Eq. (21) (`\label{eq:crude_bound}`, `main.tex:603`) omits `2^p` and writes `α_p(S) ≤ N(S)^{p+1}`. On the three unit-weight single-qubit Pauli operators `{σ^x, σ^y, σ^z}` at `p = 1`, `α_1(S) = 12 > 9 = N(S)^2` (`crude_bound_literal_false`). The sharp bound `α_p(S) ≤ 2^p N(S)^{p+1}` is proved in `commutatorScaling_le_crude_bound`; for fixed Trotter order `p`, the asymptotic scaling in Eq. (14) (`main.tex:438`) is unaffected.
   - Eq. (24) (`\label{eq:first_approx}`, `main.tex:818-821`) omits `2^p` on the binomial tail. On `H = {2 σ^x, 1 σ^y}` split at threshold `tol = 3/2` (`S_big = {0}`, `S_small = {1}`) at `p = 1`, `α_1(S) = 8 > 5 = α_1(S_big) + 2 N(S_big) N(S_small) + N(S_small)^2` (`splitting_upper_bound_literal_false`). The lower bound `α_p(S_big) ≤ α_p(S)` holds literally (`commutatorScaling_mono`), and the sharp upper bound with factor `2^p` is proved in `commutatorScaling_le_splitting_binomial`.
   - Eq. (25) (`main.tex:839`) omits `2^2 = 4` (writing `3 N(S_small) N(S_big)^2` instead of `12 N(S_small) N(S_big)^2`), and Eq. (26) (`main.tex:856-862`) omits `2^1 = 2` on the outer commutator bracket. On the same threshold split `H = {2 σ^x, 1 σ^y}` at `tol = 3/2`, the cross sum equals `32`, exceeding both literal bounds `12` and `16`, while attaining exact equality with the repaired Eq. (26) bound `2 · 16 = 32` (`secondOrderCrossSum_bounds_literal_false_and_sharp`). The repaired bounds, the dominance of the recursive bound over the crude bound, and the resulting full sharpened `p = 2` splitting inequality are proved in `secondOrderCrossSum_le_crude`, `secondOrderCrossSum_le_recursive`, `secondOrderCrossSum_le_recursive_relaxed`, `recursive_bound_le_crude_bound`, and `commutatorScaling_two_le_recursive`.

2. **Normalization factor `1/2` in the unary Pauli representation Eq. (8) (`main.tex:321-322`)**:
   Eq. (8) writes `a_{k_l}^\dagger = σ^x_{k_l} - i σ^y_{k_l}` and `a_{k_l} = σ^x_{k_l} + i σ^y_{k_l}`, omitting the factor `1/2` that is present in Eq. (11) (`main.tex:344-345`). Without `1/2`, `(σ^x - i σ^y) |0⟩ = 2 |1⟩ ≠ |1⟩` (`unary_pauli_mapping_literal_false`). Including `1/2` restores exact agreement with Eq. (6) (`unaryCreation_eq_pauli`, `unaryAnnihilation_eq_pauli`).

3. **Hard-core vs. canonical bosonic same-modal commutator in Eq. (7) (`main.tex:313`)**:
   The two-level unary operators defined by Eq. (6) (`main.tex:293-304`) act on single qubits with `a_q^\dagger |1⟩ = 0` and therefore satisfy `[a_q, a_q^\dagger] = σ^z_q ≠ I` and `{a_q, a_q^\dagger} = I` on the same modal `q` (`commutator_unaryAnnihilation_unaryCreation_same`), while commuting on distinct modals (`commutator_unaryAnnihilation_unaryCreation_ne`, `commutator_unaryCreation_eq_zero`, `commutator_unaryAnnihilation_eq_zero`). For Appendix A Eq. (33) (`main.tex:1174-1180`), where canonical bosonic commutation relations `[a_k, a_h^\dagger] = δ_{k,h} I` are assumed on Fock space, `emf_oneBody_eq` formalizes the canonical CCR directly.

4. **Summation upper limit in the QPE phase state Eq. (12) (`main.tex:385`)**:
   Eq. (12) writes `∑_{x=0}^{2^n}` for an `n`-qubit ancilla register; the normalized `2^n`-state superposition sums over `x ∈ {0, ..., 2^n - 1}` (`Fin (2 ^ n)` in `qpePhaseState`, verified unit-norm in `qpePhaseState_norm_sq` and exact under the unitary QFT `qftMatrix n` in `qftMatrix_mulVec_qpePhaseState_exact`).

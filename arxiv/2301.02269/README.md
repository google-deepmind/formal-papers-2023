# Taming the Rotating Wave Approximation (`arXiv:2301.02269v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daniel Burgarth, Paolo Facchi, Robin Hillier, and Marilena Ligabò, *"Taming the Rotating Wave Approximation"* (`arXiv:2301.02269v2`; published in *Quantum* **8**, 1262 (2024)).

## Formalization Notes

This file records source discrepancies identified while formalizing Daniel Burgarth, Paolo Facchi, Robin Hillier, and Marilena Ligabò, *"Taming the Rotating Wave Approximation"* (`arXiv:2301.02269v2`, `RWA_22_12_31_arXiv7.tex`).

### 1. Index shift typo in `b_n(t)` in Lemma `lemma:U2` (`RWA_22_12_31_arXiv7.tex:455`)

- **Compiled source claim**: In the proof of Lemma `lemma:U2` (`RWA_22_12_31_arXiv7.tex:442–463`), the Fock matrix element `b_n(t) = ⟨e₂ ⊗ φ_{n+1}, U₂(t)(e₁ ⊗ φ_n)⟩` (Eq. `(455)`) is written as:
  $$b_n(t) = -i \lambda \sqrt{n + 1} \frac{\sin\!\bigl(t \sqrt{\lambda^2 (n + 2) + (\Delta / 2)^2}\bigr)}{\sqrt{\lambda^2 (n + 2) + (\Delta / 2)^2}}.$$
- **Note**: In both square roots inside Eq. `(455)`, `(n + 2)` should be `(n + 1)`, matching the common Jaynes–Cummings block eigenfrequency $\sqrt{\lambda^2 (n + 1) + (\Delta / 2)^2}$ that appears in `a_n(t)` (`line 452`) and `c_{n+1}(t) = b_n(t)` (`line 458`) on the invariant two-dimensional subspace $\mathrm{span}\{e_1 \otimes \varphi_n,\, e_2 \otimes \varphi_{n+1}\}$. With `n + 2`, the coefficients fail unitarity (`|a_n(t)|² + |b_n(t)|² ≠ 1`) and disagree with the actual matrix element of `U₂(t)(e₁ ⊗ φ_n)`.
- **Formal counterexample (under standard Lean axioms)**: `Papers.arxiv_2301_02269.errata_u2CoeffB_paper_counterexample` (`Papers/arxiv_2301_02269/U2Schwartz.lean`) establishes at `λ = 1`, `Δ = 0`, `t = π / 2`, `n = 0` that:
  1. `‖u2CoeffA 1 0 (Real.pi / 2) 0‖ ^ 2 + ‖bPaper‖ ^ 2 < 1`, and
  2. `bPaper ≠ ⟪fockState 1 1, U2 1 0 (Real.pi / 2) (fockState 0 0)⟫_ℂ`.
- **Repair and downstream recovery**: Replacing `n + 2` with `n + 1` in `Papers.arxiv_2301_02269.u2CoeffB` yields the exact unitary action `U₂(t)(e₁ ⊗ φ_n) = a_n(t) e₁ ⊗ φ_n + b_n(t) e₂ ⊗ φ_{n+1}` (`Papers.arxiv_2301_02269.U2_fockState_zero`), Schwartz-core invariance (`Papers.arxiv_2301_02269.U2_mapsTo_schwartzCore`, Lemma `lemma:U2`), and all downstream theorems in the paper.

## Source & Attribution

- **Title**: *Taming the Rotating Wave Approximation*
- **Author(s)**: Daniel Burgarth, Paolo Facchi, Robin Hillier, Marilena Ligabò
- **Copyright**: Copyright © 2023 Daniel Burgarth, Paolo Facchi, Robin Hillier, Marilena Ligabò (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.02269 (`arXiv:2301.02269v2`); DOI: https://doi.org/10.22331/q-2024-02-21-1262; Quantum 8, 1262 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2301_02269`, with zero `sorry`s and no additional axioms.

The formalization is built on canonical Hilbert-space and Schwartz-space carriers:
- Bosonic Hilbert space `L²(ℝ; ℂ)` (`Lp ℂ 2 (volume : Measure ℝ)`) with Schwartz core `𝓢(ℝ, ℂ)` and orthonormal Hermite basis (`TauCeti.hermiteFunctionLp`, `TauCeti.hermiteHilbertBasis`).
- Spin-boson Hilbert space `SpinBosonH := EuclideanSpace ℂ (Fin 2) ⊗[ℂ] L2C` and dense Schwartz core `SpinBosonCore := EuclideanSpace ℂ (Fin 2) ⊗[ℂ] 𝓢(ℝ, ℂ)`.
- Unbounded self-adjoint Hamiltonians `H0Op`, `HRWAOp`, `H2Op`, and `HOp` as `LinearPMap` closures of their Schwartz-core restrictions, with Stone unitary groups `evolH0`, `evolHRWA`, `evolH2`, and `evolH`.

Notes on source conventions, figures, and minor discrepancies:
- **Section 2 parameter assumptions**: Following `RWA_22_12_31_arXiv7.tex` (Section 2, line 542), theorems dividing by `ω` (`lemmaaction`, `eqn:intparts1`, and Section 2 bounds) explicitly include `ω ≠ 0` or `0 < ω` (`0 < λ, ω` for Section 2 bounds and Eq. `lb`, noting `λ = 0` yields `e^{-itH} - e^{-itH_RWA} = 0`).
- **Source figures**: `rwa2.png` (Fig. `nicepic`) is an illustrative cavity QED schematic, and `bound.pdf` (Fig. `fig:upperlower`) is a numerical comparison plot (`g = 1/100`, `Δ = 0`, `t ≈ 0.04/ω`); neither figure introduces definitions or theorem statements absent from the LaTeX text.
- **Typographical correction in `b_n(t)`**: The preprint's expression for `b_n(t)` in Lemma `lemma:U2` (`RWA_22_12_31_arXiv7.tex:455`) writes `n + 2` inside the square roots instead of `n + 1`. A formal counterexample (`Papers.arxiv_2301_02269.errata_u2CoeffB_paper_counterexample`) and full repair (`Papers.arxiv_2301_02269.u2CoeffB`) are documented in `## Formalization Notes`.

## Module Map

| File | Mathematical Contents |
|:--- |:--- |
| `Papers/arxiv_2301_02269/` | Top-level umbrella module exporting all submodules |
| `Papers/arxiv_2301_02269/Ladder.lean` | Complex Hermite Schwartz functions `hermiteSchwartzC`, `a`, `a†`, `N`, `[a, a†] = I`, and `L²` Parseval identities |
| `Papers/arxiv_2301_02269/OscillatorPhase.lean` | Schwartz `N`-representation theorem (`hasSum_hermiteSchwartzC`, `existsUnique_schwartz_of_rapidDecay`) and oscillator phase group `oscillatorPhase` |
| `Papers/arxiv_2301_02269/SpinBoson.lean` | `SpinBosonH`, `SpinBosonCore`, completeness, Fock Hilbert basis `fockHilbertBasis`, Pauli operators, and `qubitPhase` |
| `Papers/arxiv_2301_02269/CoreOperators.lean` | Core operators `H0Core`, `HRWACore`, `HCore`, `H1Core`, `H2Core`, diagonal realizations `numberOp`, `NtotOp`, `H0Op`, and unitary flow `evolH0` |
| `Papers/arxiv_2301_02269/JaynesCummings.lean` | Exact `2×2` Jaynes–Cummings eigenbasis `jcHilbertBasis`, self-adjoint `H2Op` and `HRWAOp`, propagators `evolH2`, `evolHRWA`, and `[H₂, 𝒩] = 0` |
| `Papers/arxiv_2301_02269/RabiHamiltonian.lean` | Self-adjoint quantum Rabi Hamiltonian `HOp` (Kato–Rellich for `ω ≠ 0`, `σ_x` diagonalization for `ω = 0`) and propagator `evolH` |
| `Papers/arxiv_2301_02269/U2Schwartz.lean` | Interaction-picture propagators `U1`, `U2`, Schrödinger equations, `H₂` powers, explicit `U₂` Fock matrix elements, `b_n(t)` formalization note counterexample, and `U₂` Schwartz-core invariance |
| `Papers/arxiv_2301_02269/U2LadderDeriv.lean` | Polynomial nuclear seminorm bounds and strong `L²`-differentiability of `A ⊗ B` along `U₂(t)` orbits |
| `Papers/arxiv_2301_02269/IntegrationByParts.lean` | Action operator `S21Op` (`lemmaaction`), commutator `XCore`, and unbounded integration-by-parts formula (`eqn:intparts1`) |
| `Papers/arxiv_2301_02269/UpperLowerBounds.lean` | Spectral powers of `N`, conservation `U₂(t)† N U₂(t) = N + P_+ - U₂(t)† P_+ U₂(t)`, Section 2.1 upper bound & uniform strong convergence (`approxim`, `eq:main`), and Section 2.2 lower bound |
| `Papers/arxiv_2301_02269/FockBounds.lean` | Trigonometric `H₁(t)`, Section 2.3 Fock-state bounds, optimal time `t_*`, exact/simplified bounds (`loweratto`, `lowerbound1`, `lowerbound2`, `lowerbound4`), and `1 / 6` operator-norm lower bound (`lb`) |

## Paper-to-Lean Correspondence

All source references are to `RWA_22_12_31_arXiv7.tex` (`arXiv:2301.02269v2`).

| Source Section / Label (`line`) | Main Lean Declarations (`Papers.arxiv_2301_02269.*`) |
|:--- |:--- |
| Main text Eq. `lb` (`308–310`) & `745–748` | `opNorm_rwa_sub_sup_ge_one_sixth`, `exists_time_opNorm_evolH_sub_evolHRWA_ge_one_sixth` |
| Main text Eq. `eq:main` (`312–314`) | `rwa_tendstoUniformlyOn_freq`, `rwa_tendstoUniformlyOn_coupling` |
| Main text Eq. `lowerbound2` (`318–322`) | `fock_error_sandwich`, `fock_error_sandwich_U2_sub_U1` |
| Appendix `[a, a†] = I` (`339–342`) | `annihilCLM_comp_createCLM_sub`, `annihilCLM_createCLM_sub` |
| Appendix `H`, `H_RWA`, `H₀`, Pauli matrices (`344–365`) | `HOp`, `isSelfAdjoint_HOp`, `closure_liftCorePMap_HCore`, `HRWAOp`, `isSelfAdjoint_HRWAOp`, `closure_liftCorePMap_HRWACore`, `H0Op`, `isSelfAdjoint_H0Op`, `sigmaX`, `sigmaY`, `sigmaZ`, `sigmaPlus`, `sigmaMinus` |
| Appendix §1.1 `U₁, U₂`, `eqn:SEtime`, `H₁(t)`, `H₂` (`366–403`) | `U1`, `U2`, `H1Op`, `H2Op`, `hasDerivAt_U1`, `hasDerivAt_U2`, `coreH0Flow_conj_H_sub_H0`, `coreH0Flow_conj_HRWA_sub_H0`, `H1Core_eq_trig` |
| Appendix §1.2 `H₂^{2j}`, `H₂^{2j+1}` (`419–431`) | `H2Core_pow_two_mul_e1`, `H2Core_pow_two_mul_e2`, `H2Core_pow_two_mul_add_one_e1`, `H2Core_pow_two_mul_add_one_e2` |
| Appendix §1.2 Lemma `lemma:U2` & `N`-rep (`433–482`) | `hasSum_hermiteSchwartzC`, `existsUnique_schwartz_of_rapidDecay`, `u2CoeffA`, `u2CoeffB`, `u2CoeffC`, `u2CoeffD`, `U2_fockState_zero`, `U2_fockState_one`, `U2_mapsTo_schwartzCore` (`errata_u2CoeffB_paper_counterexample` for line 455) |
| Appendix §1.2 Lemma `lemmaaction` (`485–505`) | `S21Core`, `S21Op`, `S21Op_mapsTo_schwartzCore`, `hasDerivAt_coreToHilbert_S21Core`, `intervalIntegral_H2_sub_H1_eq_S21` |
| Appendix §1.2 Lemma `eqn:intparts1` (`507–538`) | `integration_by_parts`, `U2_sub_U1_eq_intparts` |
| Appendix §2.1 `[H₂, 𝒩] = 0`, `eqn:consN`, `estact`, `eq:Xt`, `boundXt` (`561–646`) | `H2Core_comm_NtotCoreOp`, `re_inner_numberOp_U2_eq`, `norm_numberAddOneSqrtOp_U2_le`, `norm_numberAddOneTwoSqrtOp_U2_le`, `norm_S21Core_coreU2Flow_le`, `XCore_eq`, `norm_XCore_coreU2Flow_le` |
| Appendix §2.1 Theorem `upperbound` & `approxim` (`544–662`) | `upper_bound`, `upper_bound_evol`, `rwa_tendstoUniformlyOn_freq`, `rwa_tendstoUniformlyOn_coupling` |
| Appendix §2.2 Lower Bound Theorem (`666–713`) | `norm_numberSubOnePosSqrtOp_le_numberSqrtOp_U2`, `norm_S21Core_coreU2Flow_ge`, `lower_bound`, `lower_bound_evol` |
| Appendix §2.3 Fock bounds, `t_*`, `loweratto`, `lowerbound1`, `lowerbound4` (`715–748`) | `fock_upper_bound`, `fock_upper_bound_evol`, `fock_lower_bound`, `fock_lower_bound_evol`, `fockOptTime`, `fockLowerAtOpt`, `fockOptTime_mem_Icc`, `fockLowerExpr_at_opt_eq`, `fockLowerExpr_le_at_opt`, `fock_lower_bound_at_opt`, `fockLowerAtOpt_ge_simplified`, `fock_lower_bound_simplified`, `fock_linear_upper_bound`, `fock_error_sandwich` |

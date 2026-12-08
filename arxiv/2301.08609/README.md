# Approximate Quantum Compiling for Quantum Simulation: A Tensor Network based approach (`arXiv:2301.08609`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, identities, circuit-synthesis
theorems, Suzuki–Trotter error bounds, Matrix Product State (MPS) theory, cost-function
faithfulness bounds, and barren-plateau gradient-variance analysis in Niall F. Robertson, Albert
Akhriev, Jiri Vala, and Sergiy Zhuk, *"Approximate Quantum Compiling for Quantum Simulation:
A Tensor Network based approach"* (`arXiv:2301.08609v2`, preprint 2023 / revised 2024; published
2025, DOI: `10.1145/3731251`).

All definitions and proofs live under `namespace Papers.arxiv_2301_08609`, are exported via
`Papers/arxiv_2301_08609/`, contain zero `sorry`, and depend only on standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`). Empirical 100-qubit Qiskit MPS simulation
benchmarks (§4, Fig. 9) are outside formal-proof scope; two mathematical clarifications to the
compiled source text are documented in `## Formalization Notes` below alongside compiling Lean
theorems.

## Source & Attribution

- **Title**: *Approximate Quantum Compiling for Quantum Simulation: A Tensor Network based approach*
- **Author(s)**: Niall F. Robertson, Albert Akhriev, Jiri Vala, Sergiy Zhuk
- **Copyright**: Copyright © 2023 Niall F. Robertson, Albert Akhriev, Jiri Vala, Sergiy Zhuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08609 (`arXiv:2301.08609v2`, preprint 2023 / v2 revised 2024); Journal publication (2025) DOI: https://doi.org/10.1145/3731251
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2301_08609/` | Public umbrella re-exporting all submodules. |
| `Papers/arxiv_2301_08609/Defs.lean` | Spin-1/2 operators, 1D XYZ Hamiltonian, exact & Suzuki–Trotter evolution, open-boundary MPS, parameterized CNOT-block circuits, brickwork & staircase layouts, circuit depth, and state-preparation cost functions. |
| `Papers/arxiv_2301_08609/Trotter.lean` | Spin-1/2 `su(2)` algebra, Hermiticity and splitting of `H_XYZ`, XXZ/XXX specializations, Schrödinger ODE, five-exponential form & half-step fusion of `U_trott(dt)`, and `O(dt³)` local / `O(t³/r²)` global Suzuki–Trotter bounds. |
| `Papers/arxiv_2301_08609/MPS.lean` | Product/Néel/zero MPS, universal exact MPS representation (`χ_k = 2^{min(k, n-k)}`), bipartite unfolding rank bound, tensor-network inner-product & transfer-matrix contraction, fidelity bounds, and single-qubit / adjacent CNOT MPS updates. |
| `Papers/arxiv_2301_08609/TwoSiteSynthesis.lean` | Closed-form matrix exponentials for involutions, Pauli rotations `R_x`/`R_y`/`R_z`, and two-site XYZ evolutions, plus the exact 3-CNOT-block synthesis identity with absorbed `R_z` rotations (Fig. 3, App. A). |
| `Papers/arxiv_2301_08609/CircuitAnsatz.lean` | Brickwork layout block & parameter counts (`108` free parameters at `n = 4, l = 2`), exact Trotter initialization of the `l`-layer brickwork ansatz for all `m ≥ 1, l ≥ 1`, `O(l)` vs. `Ω(n)` parallel circuit-depth separation, and the Algorithm 1 (`AQCtensor`) total evolution error bound. |
| `Papers/arxiv_2301_08609/CostFunction.lean` | Bit-flip overlap Parseval identity, faithfulness and two-sided inequalities for `C_hs^state`, `C_lhs^state`, `C_L^{(k)}(α)`, and `C_L^{(1)}(α)`, sharpness counterexample at `α = 1`, and a 4-qubit non-degenerate joint non-vacuity witness. |
| `Papers/arxiv_2301_08609/GradientVariance.lean` | Exact partial derivatives, zero mean, and closed-form gradient variances on `V(θ) = ⨂ R_x(θ_m)` under i.i.d. uniform angles on `[0, 2π]` for `C_hs^state`, `C_lhs^state`, `C_L^{(k)}(α)`, `C_L^{(1)}(α)`, and the `k`-qubit marginalized cost, plus `n = 3, 4` counterexamples for Eq. (17). |

## Upstream Carriers Reused

The formalization builds directly on canonical upstream types and lemmas rather than duplicating
foundations:

- **`CslibFrontier` (`Cslib.Quantum`)**: `Qubits n`, computational basis `ket`, `Gate`,
  `Gate.cnot`, `PlacedGate`, `Circuit`, `Circuit.matrix`, `place`, Pauli operators `pauliX`,
  `pauliY`, `pauliZ`, multi-qubit `pauliXPow`, and `Matrix.toEuclideanCLM`.
- **`Mathlib`**: `Matrix`, `Matrix.unitaryGroup`, `Matrix.IsHermitian`, `Matrix.kroneckerMap`,
  `NormedSpace.exp` (matrix exponential), `HasDerivAt`, `Asymptotics.IsBigO`, `MeasureTheory.Measure.pi`,
  `intervalIntegral`, and `Finset.powersetCard` / `symmDiff`.

## Paper-to-Lean Coverage Map

| Source reference (`main.tex`) | Mathematical statement | Lean declaration(s) in `Papers.arxiv_2301_08609` |
| :--- | :--- | :--- |
| §2.1, Eq. (1) (`main.tex:86–90`) | 1D XYZ Hamiltonian `H_XYZ = H_1 + H_2 + H_Z`, Hermiticity, XXZ/XXX specializations | `xyzHamiltonian`, `xyzHamiltonian_isHermitian`, `xyzHamiltonian_eq_add`, `xxzParams`, `xxxParams`, `spinX_spinY_commutator` |
| §2.1, Eq. (2) (`main.tex:94–99`) | Exact Schrödinger time evolution `U(t) = e^{-i H_XYZ t}`, unitarity, group law, ODE, Néel state | `exactTimeEvolution`, `schrodingerState`, `neelState`, `exactTimeEvolution_mem_unitaryGroup`, `exactTimeEvolution_add`, `hasDerivAt_exactTimeEvolution`, `hasDerivAt_schrodingerState`, `norm_neelState` |
| §2.1, Eq. (3) (`main.tex:103–115`) | Symmetric second-order Suzuki–Trotter step `U_trott(dt)`, five-exponential form, unitarity, half-step fusion | `suzukiTrotter2`, `suzukiTrotter2_eq_five_exps`, `suzukiTrotter2_mem_unitaryGroup`, `suzukiTrotter2_neg_eq_conjTranspose`, `trotterEvenHalf_mul_self`, `suzukiTrotter2_pow_succ_fused` |
| §2.1, Eq. (4) (`main.tex:111–113`) | Second-order Suzuki–Trotter local `O(dt³)` and global `r`-step `O(t³/r²)` error bounds | `strang2_error_bound`, `strang3_error_bound`, `suzukiTrotter2_error_bound`, `suzukiTrotter2_isBigO`, `suzukiTrotter2_pow_error_bound` |
| §2.1, Fig. 3 & App. A (`main.tex:117–122, 283`) | Exact 3-CNOT-block synthesis of `exp(i (α S^x⊗S^x + β S^y⊗S^y + Δ S^z⊗S^z))` with `θ = π/2 - Δ/2`, `φ = α/2 - π/2`, `λ = π/2 - β/2` | `exp_localTwoSiteTerm_apply`, `fig3_three_cnot_local_identity`, `fig3_three_cnot_placed_identity` |
| §2.2, Eq. (5)–(6) (`main.tex:136–146`) | Open-boundary MPS definition, universality (`χ_k = 2^{min(k, n-k)}`), bipartite unfolding rank bound | `MatrixProductState`, `mpsState`, `productMPS`, `neelMPS`, `exists_mps_of_state`, `mpsUnfolding`, `rank_mpsUnfolding_le_bondDim` |
| §2.2, Fig. 6 & §3, Eq. (9)–(11) (`main.tex:154–158, 212–235`) | Tensor-network MPS inner product, transfer-matrix contraction, fidelity bounds & characterization, gate updates (including CNOT bond-dimension `≤ 2χ`) | `mpsContractInner`, `mpsTransferProd`, `stateFidelity`, `inner_mpsState_eq_mpsContractInner`, `mpsTransferProd_eq_mpsEnv`, `stateFidelity_mpsState`, `stateFidelity_le_one`, `stateFidelity_eq_one_iff`, `mpsState_applySingleQubit`, `mpsState_applyBitFlip`, `mpsState_applyTwoQubitDecomp`, `exists_mps_apply_adjacent_cnot` |
| §3, Fig. 7–8 & App. A, Eq. (12) (`main.tex:163–175, 274–284`) | Parameterized CNOT-block circuits `V_ct(θ)`, brickwork layout, exact parameter count (`108` at `n = 4, l = 2`), exact Trotter initialization of `(U_trott(dt))^l` | `cnotBlockGate`, `paramCircuit`, `paramCount`, `brickworkCnotLayout`, `length_brickworkCnotLayout`, `paramCount_brickwork`, `paramCount_brickwork_fig8`, `exists_trotter_init_brickwork`, `trotter_init_fidelity_eq_one` |
| §1, Fig. 1 (`main.tex:51, 57–65`) | Constant-in-`n` depth `≤ 1 + 3(2l + 1)` of brickwork ansatz vs. linear-in-`n` depth `≥ n - 1` of staircase ansatz; `> 10×` separation at `n = 100, l = 1` | `circuitDepth`, `staircaseLayout`, `circuitDepth_brickwork_blocks_le`, `circuitDepth_brickwork_le`, `circuitDepth_staircase_blocks_ge`, `circuitDepth_staircase_ge`, `depth_separation_brickwork_vs_staircase` |
| §3, Alg. 1 (`main.tex:179–188`) | `AQCtensor` output `(U_trott(dt))^k V(θ₀) |ψ(0)⟩` total evolution error bound `≤ K |t₂|³/k² + ε` | `aqcTensorOutput`, `aqcTensorOutput_error_bound` |
| §3, Eq. (7)–(8) & App. A, Eq. (13)–(14) (`main.tex:196–209, 288–302`) | Global `C_hs^state`, full local `C_lhs^state`, truncated `C_L^{(k)}(α)` and `C_L^{(1)}(α)`: faithfulness, `(1/n) C_hs ≤ C_lhs ≤ C_hs`, two-sided bounds, `α = 1` sharpness, 4-qubit joint witness | `hilbertSchmidtStateCost`, `localHilbertSchmidtCost`, `truncatedLocalCost`, `truncatedLocalCost1`, `hilbertSchmidtStateCost_eq_zero_iff`, `localHilbertSchmidtCost_le_hs`, `hs_le_mul_localHilbertSchmidtCost`, `localHilbertSchmidtCost_eq_zero_iff`, `truncatedLocalCost_full_eq_lhs`, `truncatedLocalCost_le_hs`, `one_sub_max_mul_hs_le_truncatedLocalCost`, `truncatedLocalCost_eq_zero_iff`, `truncatedLocalCost1_eq_zero_iff`, `truncatedLocalCost1_one_not_faithful`, `joint_nonvacuity_witness_four_qubits` |
| App. A, Eq. (15)–(17) (`main.tex:303–322`) | Product `R_x` ansatz `V(θ) = ⨂ R_x(θ_m)` targeting `|0⟩`: exact overlaps, exact partial derivatives, zero mean, closed-form gradient variances for `C_hs`, `C_lhs`, `C_L^{(k)}`, `C_L^{(1)}` (strict boost for `n ≥ 4, α > 0`), `k`-qubit marginalized cost (`(1/8)(3/8)^{n-k-1}`), and `n = 3, 4` counterexamples | `rxProductAnsatz`, `uniformAnglesMeasure`, `bitFlipOverlapSq_rxProductAnsatz`, `hasDerivAt_truncatedLocalCost_rxProduct`, `hasDerivAt_hilbertSchmidtStateCost_rxProduct`, `hasDerivAt_localHilbertSchmidtCost_rxProduct`, `hasDerivAt_marginalizedCost_rxProduct`, `mean_grad_truncatedLocalCost_eq_zero`, `var_grad_truncatedLocalCost`, `var_grad_hilbertSchmidtStateCost`, `var_grad_localHilbertSchmidtCost`, `var_grad_truncatedLocalCost1`, `var_grad_truncatedLocalCost1_gt_hs`, `var_grad_marginalizedCost`, `var_grad_marginalizedCost_succ`, `truncatedLocalCost_var_not_const_factor_three`, `truncatedLocalCost_var_not_const_factor_four` |

## Formalization Notes

1. **Single-step exponent notation in Eq. (4) (`main.tex:112`, `arXiv:2301.08609v2`)**:
   Equation (4) is typeset as $\mathcal{U}_{\mathrm{trott}}(dt) = e^{-i H_{XYZ} t} + O(dt^3)$,
   writing $t$ in place of $dt$ inside the single-step exponential. In the formalization,
   `suzukiTrotter2_error_bound` and `suzukiTrotter2_isBigO` prove the single-step local error
   bound $\|\mathcal{U}_{\mathrm{trott}}(dt) - e^{-i H_{XYZ} dt}\|_{\mathrm{op}} \le K |dt|^3$,
   and `suzukiTrotter2_pow_error_bound` proves the composed $r$-step global bound
   $\|\mathcal{U}_{\mathrm{trott}}(t/r)^r - e^{-i H_{XYZ} t}\|_{\mathrm{op}} \le K |t|^3 / r^2$.

2. **Gradient-variance scaling of symmetric `C_L^{(k)}(α)` vs. marginalized cost in Eq. (17) (`main.tex:315–319`, `arXiv:2301.08609v2`)**:
   Appendix A (`main.tex:315–319`) states that for the product ansatz $V(\theta) = \bigotimes_{j=1}^n e^{-i \theta_j \sigma_x / 2}$ targeting $|0\rangle$, each additional bit-flip order $k$ in the symmetric truncated cost $C_L^{(k)}(\alpha_1,\dots,\alpha_k)$ (Eq. (14)) multiplies the gradient variance by a constant factor so that $\mathrm{Var}[\partial C_L^{(k)} / \partial \theta_j] \propto (3/8)^{n-k-1}$.
   Formal evaluation yields two complementary exact results:
   - For the symmetric truncated cost $C_L^{(k)}(\alpha)$, `var_grad_truncatedLocalCost` gives the
     exact closed form
     $$\mathrm{Var}\!\left[\frac{\partial C_L^{(k)}(\alpha)}{\partial \theta_j}\right]
     = \frac{1}{8}\left(\frac{3}{8}\right)^{n-1}
       \sum_{r_1,r_2=0}^{k} c_{r_1} c_{r_2}
       \sum_{|T_1|=r_1,\,|T_2|=r_2} \left(\frac{1}{3}\right)^{|T_1 \triangle T_2|},$$
     where $c_r = \alpha_r - \alpha_{r+1}$ ($\alpha_0 = 1$, $\alpha_{k+1} = 0$). In particular,
     `var_grad_truncatedLocalCost1_gt_hs` proves that $C_L^{(1)}(\alpha)$ strictly increases
     gradient variance over $C_{hs}^{\mathrm{state}}$ for all $n \ge 4$ and $\alpha > 0$.
     However, with the canonical local-cost weights $\alpha_r = (n - r)/n$, the variance of
     symmetric $C_L^{(k)}(\alpha)$ neither grows by a constant factor $8/3$ per increment of $k$
     nor increases monotonically in $k$, as verified by two explicit counterexamples:
     - `Papers.arxiv_2301_08609.truncatedLocalCost_var_not_const_factor_three` ($n = 3$):
       variances are $9/512$ ($k=0$), $113/4608$ ($k=1$, $\ne (8/3)\cdot 9/512 = 216/4608$), and
       $1/72 = 64/4608 < 113/4608$ ($k=2$).
     - `Papers.arxiv_2301_08609.truncatedLocalCost_var_not_const_factor_four` ($n = 4$):
       variances are $27/4096$ ($k=0$), $135/8192$ ($k=1$, $\ne (8/3)\cdot 27/4096$), and
       $1/128 = 64/8192 < 135/8192$ ($k=3$).
   - By contrast, the $k$-qubit marginalized cost `marginalizedCost k` (summing over all bit-flips
     supported on the first $k$ qubits, which corresponds to tracing out $k$ qubits in the
     projector $|0\rangle\langle 0|^{\otimes (n-k)} \otimes I^{\otimes k}$) satisfies the exact
     closed form `var_grad_marginalizedCost` ($\mathrm{Var}[\partial_j C_{\mathrm{marg}}^{(k)}] =
     (1/8)(3/8)^{n-k-1}$ for $j \ge k$) and the exact constant $8/3$ step ratio
     `var_grad_marginalizedCost_succ`, explaining the $(3/8)^{n-k-1}$ scaling written in Eq. (17).

3. **Figure image files and empirical simulations (`main.tex`)**:
   Only `main.tex` is present in the source bundle without separate raster figure files.
   All mathematical gate identities and circuit parameters shown in Fig. 3, Fig. 4, Fig. 7, and
   Fig. 8 are completely specified by the text and figure captions in `main.tex` (notably
   `main.tex:120, 128, 173, 274–284`) and formalized directly; the 100-qubit Qiskit MPS simulator
   benchmark plots in §4 (Fig. 9, `main.tex:239–263`) are empirical measurements outside
   formal-proof scope.

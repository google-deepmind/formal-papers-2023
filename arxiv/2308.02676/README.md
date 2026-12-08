# Target-Mounted Intelligent Reflecting Surface for Secure Wireless Sensing (`arXiv:2308.02676v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, optimization formulations, and optimality proofs in Xiaodan Shao and Rui Zhang, *"Target-Mounted Intelligent Reflecting Surface for Secure Wireless Sensing"* (`arXiv:2308.02676v1`).

## Formalization Notes

1. **Missing complex conjugate in the intermediate Hadamard product of Equation (25) (`ISAC_Mag_1.tex`, line 288)**:
   - *Source statement*: Equation (25) writes
     $$\mathbf{v} = \mathbf{a}_u(\pi - \phi_U, \pi + \eta_U) \odot \mathbf{a}_l(\phi_L, \eta_L) \triangleq \mathbf{d}(N_x, \zeta_u^{\bar{a}} - \zeta_l^a) \otimes \mathbf{d}(N_y, \zeta_u^{\bar{e}} - \zeta_l^e).$$
   - *Discrepancy*: Without complex conjugation on $\mathbf{a}_l(\phi_L, \eta_L)$, the Hadamard product $\mathbf{a}_u(\pi - \phi_U, \pi + \eta_U) \odot \mathbf{a}_l(\phi_L, \eta_L)$ equals $\mathbf{d}(N_x, \zeta_u^{\bar{a}} + \zeta_l^a) \otimes \mathbf{d}(N_y, \zeta_u^{\bar{e}} + \zeta_l^e)$, which differs from the $\triangleq$ expression and from the cascaded link identity $\mathbf{a}_u^H(\pi-\phi_U,\pi+\eta_U)\mathrm{diag}(\boldsymbol{\theta})\mathbf{a}_l(\phi_L,\eta_L) = \mathbf{v}^H\boldsymbol{\theta}$ in Equation (23) whenever $\zeta_l^a \neq 0$ or $\zeta_l^e \neq 0$ (as in Equations (24), (30), and (31), which conjugate the second factor).
   - *Formal verification & adjusted formulation*: `errata_eq25_unconjugated_hadamard_counterexample` in `Papers/arxiv-2308.02676/OptimalityAndNulling.lean` constructs an explicit counterexample ($N_x = 2, N_y = 1, d = 1, \lambda = 4, \phi_L = \pi/2, \eta_L = 0, \phi_U = 0, \eta_U = 0$), and `errata_eq25_conjugated_hadamard_repair` proves equality for $\mathbf{a}_u(\pi - \phi_U, \pi + \eta_U) \odot \mathbf{a}_l^*(\phi_L, \eta_L)$.

## Source & Attribution

- **Title**: *Target-Mounted Intelligent Reflecting Surface for Secure Wireless Sensing*
- **Author(s)**: Xiaodan Shao, Rui Zhang
- **Copyright**: Copyright © 2023 Xiaodan Shao, Rui Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02676 (`arXiv:2308.02676v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formal definitions and theorems in `Papers.arxiv_2308_02676` are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms. The Section III signal-estimation protocol narrative, the Section IV.C asymptotic KKT convergence remark for repeated $(\mathcal{P}_9)$ iterations (citing an unpublished Ph.D. thesis) and heuristic complexity orders ($\mathcal{O}(J_0 J_1 J_2 N^2)$ vs. $\mathcal{O}(N^{6.5})$), and the Section V numerical Monte Carlo simulation plots (Figures 5–13) lie outside the formal theorem scope.

## Module Map

- [`Papers/arxiv_2308_02676/`](Papers/arxiv_2308_02676/): Root umbrella importing all modules below.
- [`Papers/arxiv-2308.02676/ChannelAndSignal.lean`](Papers/arxiv_2308_02676/ChannelAndSignal.lean):
  - 1D and 2D UPA steering vectors (`steeringVec`, `irsSteerLrsInc`, `irsSteerLrsRef`, `irsSteerUrsInc`, `irsSteerUrsRef`, `lrsSteerTx`, `lrsSteerRx`, `ursSteerTx`, `ursSteerRx`) and mono-static reciprocity lemmas (`lrsSteerRx_eq_map_star`, `ursSteerRx_eq_map_star`).
  - Rank-one LoS channel matrices (`channelIrsToLrs`, `channelLrsToIrs`, `channelIrsToUrs`, `channelUrsToIrs`) and cascaded IRS channel vectors (`vecU`, `vecV`, `vecR`, `vecG`) with their Kronecker-product expansions (`vecU_eq_kronecker`, `vecV_eq_kronecker`, `vecR_eq_kronecker`, `vecG_eq_kronecker`).
  - Instantaneous received signal powers (`qLL_eq`, `qLU_eq`, `qUL_eq`, `qUU_eq`) in Cases 1–2 and phase-averaged received signal powers (`qOL_eq`, `qOU_eq`) over independent uniform random phases $\nu_l, \nu_u \in [0, 2\pi)$ in Case 3 (`phase_avg_norm_sq_add`, `phase_avg_norm_sq_add_symm`).
- [`Papers/arxiv-2308.02676/ReflectionDesign.lean`](Papers/arxiv_2308_02676/ReflectionDesign.lean):
  - Unit-modulus / relaxed unit-disk constraints and global optimality (`IsUnitModulus`, `IsSubUnitModulus`, `isUnitModulus_implies_isSubUnitModulus`, `IsGlobalMax`), together with feasible sets and objective functions for $(\mathcal{P}_1)$–$(\mathcal{P}_5)$ (`FeasibleP1`–`FeasibleP5`, `objP1`–`objP5`, guarded by $0 < P_{U,\min}$).
  - Compactness and attainability (`continuous_objP5`, `feasibleP5_isCompact`, `exists_globalMax_P5`, `exists_globalMax_P1`–`exists_globalMax_P4`), feasible-set inclusions (`feasibleP4_implies_feasibleP1`, `feasibleP4_implies_feasibleP2`, `feasibleP4_iff_feasibleP3`), the short-term versus long-term LRS received-energy upper bound in Equation (42) (`longTerm_energy_le_shortTerm_energy`), the full-overlap equality criterion $t_o = t_L = t_U$ (`longTerm_energy_eq_shortTerm_energy_of_full_overlap`), and the joint non-degenerate instantiation (`nondegenerate_shortTerm_vs_longTerm_witness`).
  - Unified equivalence of $(\mathcal{P}_1)$–$(\mathcal{P}_4)$ with $(\mathcal{P}_5)$ (`P1_equiv_P5`–`P4_equiv_P5`), variable-splitting equivalence $(\mathcal{P}_5) \leftrightarrow (\mathcal{P}_6)$ (`FeasibleP6`, `P5_equiv_P6`), and convexity of the relaxed inner subproblem $(\mathcal{P}_9)$ (`FeasibleP9`, `convex_feasibleP9`, `convexOn_pddSurrogateObj`).
  - Penalty dual decomposition (PDD) first-order Taylor minorization inequality for $(\mathcal{P}_9)$ (`taylor_lower_bound_sq`, `pddInnerObj_le_pddSurrogateObj`, guarded by $0 < \rho$), closed-form unit-modulus projection optimality for $(\mathcal{P}_{10})$ (`unitModulusProj`, `unit_modulus_proj_sq_le`, `pddVarthetaUpdate_optimal`), and dual update complementarity (`pddLambdaUpdate_sub_smul`).
- [`Papers/arxiv-2308.02676/OptimalityAndNulling.lean`](Papers/arxiv_2308_02676/OptimalityAndNulling.lean):
  - LRS-present-only global optimality of $\boldsymbol{\theta}_L^o = \mathbf{u}$ (`lrsOnly_array_gain_le`, `lrsOnly_optimal_solution`).
  - URS-present-only geometric-series and Dirichlet-kernel identities (`steeringVec_inner_eq_geom_sum`, `steeringVec_inner_sq_eq_dirichlet`), DFT nulling (`steeringVec_inner_eq_zero_of_dft_offset`), Kronecker gain factorization (`kronecker_inner_sq_factorization`), global optimality of $\boldsymbol{\theta}_U^o = \boldsymbol{\theta}_x^o \otimes \boldsymbol{\theta}_y^o$ (`ursOnlyOptimalVec`, `ursOnly_nulling_zero`, `proposition1_ursOnly_optimal`, Proposition 1 and Appendix A), and 2D UPA non-vacuity check (`ursOnly_nondegenerate`).
  - Counterexample and adjusted formulation for the intermediate Hadamard product in Equation (25) (`errata_eq25_unconjugated_hadamard_counterexample`, `errata_eq25_conjugated_hadamard_repair`).
- `## Formalization Notes`: Statement discrepancies and formalization notes for `arXiv:2308.02676v1`.

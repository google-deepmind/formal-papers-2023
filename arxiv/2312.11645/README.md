# Transformation-Dependent Performance-Enhancement of Digital Annealer for 3-SAT

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical constructions, 3-SAT-to-QUBO transformations, exact
diagonalization liftings, and automatic temperature-schedule derivations in Christian Münch,
Fritz Schinkel, Sebastian Zielinski, and Stefan Walter, *Transformation-Dependent
Performance-Enhancement of Digital Annealer for 3-SAT* (`arXiv:2312.11645`), verified
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Transformation-Dependent Performance-Enhancement of Digital Annealer for 3-SAT*
- **Author(s)**: Christian Münch, Fritz Schinkel, Sebastian Zielinski, Stefan Walter
- **Copyright**: Copyright © 2023 Christian Münch, Fritz Schinkel, Sebastian Zielinski, Stefan Walter (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11645 (`arXiv:2312.11645v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization proves all mathematical definitions, algebraic identities, reduction
correctness theorems, ground-state degeneracy analyses, exact diagonalization spectral
identities, and Appendix A temperature-schedule derivations in `main.tex`
under standard Lean axioms. Hardware benchmark runs on Fujitsu Digital Annealer V2 and D-Wave
Advantage 4.1, empirical random-instance statistics (Figs. 1–4 and Table 2), and `dadk` SDK
timing measurements (Sections 2.5 and 3) are experimental evaluations outside formal proof; the
structural mathematical properties used in Section 4 to explain the observed two-group behavior
(`AlgorithmQUBO` / `ChancellorJ1` vs. `CountTrue` / `ChancellorJ5`) are formalized in full.

## Modules and Source Correspondence

All declarations live in `namespace Papers.arxiv_2312_11645`, exported through
`Papers/arxiv_2312_11645/`, reusing `Cslib.Logic.PL.CNF` (`CslibFrontier.Logics.Propositional.CNF`),
`Cslib.Quantum.pauliZ` (`CslibFrontier.Foundations.Quantum.Pauli`), `Matrix.kronecker`
(`Mathlib.LinearAlgebra.Matrix.Kronecker`), and `hammingDist` (`Mathlib.InformationTheory.Hamming`).

| Source section / item (`main.tex`) | Module | Main Lean declarations |
| :--- | :--- | :--- |
| §2.1, Eq. (1) `eqn:3sat_ex` (`L70–83`) | `Defs.lean` | `ThreeClause`, `ThreeFormula`, `ThreeFormula.toCNF`, `examplePhi0`, `examplePhi0_eval_eq_true` |
| §2.1, Eq. (2) `eqn:qubo` & Ising map (`L90–96`) | `Defs.lean` | `quboEnergy`, `isingEnergy`, `quboEnergy_eq_quadForm_of_upperTriangular`, `quboEnergy_eq_isingEnergy_add_offset`, `isQuboGroundState_iff_isIsingGroundState` |
| §2.2, Eqs. (3)–(6) `eqn:chan0`–`eqn:chan3` (`L106–160`) | `Chancellor.lean` | `chanCubicClause_eq_neg_eval`, `chanCubicReduction_min_eq`, `chanClauseIsing_min_sat`, `chanClauseIsing_min_unsat`, `chanFormulaQubo_lower_bound`, `chanFormulaQubo_satisfiable_iff` |
| §2.2 & §4.1 `ChancellorJ1` vs. `ChancellorJ5` degeneracy (`L159, L466–488`) | `Chancellor.lean` | `chanFormula_groundState_bijective_of_gt_one`, `chancellorJ5_groundState_card`, `chanClauseIsing_J1_both_ancillas_eq`, `chancellorJ1_strictly_more_groundStates_than_J5` |
| §2.3, Table 1 `tab:patterns` (`L163–256`) | `PatternQubo.lean` | `ClauseType`, `canonicalizeClause_eval`, `upperTriangular4_entry_count`, `patternFormulaQubo_satisfiable_iff`, `algQubo_valid`, `algQubo_excited_gap`, `algQubo_groundState_card`, `chanPatternSuite` |
| §2.4, Eq. (7) `eqn:hobo1` & quadratization (`L259–280`) | `CountTrue.lean` | `countTrueHobo_eq_six_mul_countUnsat`, `countTrueHobo_eq_zero_iff`, `rosenbergPenalty_eq_zero_iff`, `rosenberg_cubic_reduction_le`, `countTrueAuxPairs_length_le_choose_two`, `countTrueQubo_satisfiable_iff`, `countTrueQubo_groundState_card` |
| §4.1, Eqs. (8)–(10) `eqn:ed11`, `eqn:qi_map_x`, `eqn:qi_map_xx` (`L423–478`) | `ExactDiag.lean` | `pauliZReal_cast_eq_cslib_pauliZ`, `kronProd_succ_eq_kronecker`, `quboHamiltonian_isDiag`, `quboHamiltonian_mulVec_configVec`, `quboHamiltonian_eigenvalue_multiplicity` |
| §4.2, Hamming distance on ground states (`L497–538`) | `ExactDiag.lean` | `hammingDist_combineVar`, `chancellor_gt_one_distinct_groundStates_hammingDist`, `countTrue_distinct_groundStates_hammingDist`, `unique_solution_implies_unique_groundState` |
| App. A, Eqs. (A1)–(A7), (A9) (`L772–830, L845–851`) | `AutoTemp.lean` | `bitVal_bitFlip_apply`, `hammingDist_bitFlip`, `flipProb_mem_Icc_of_isLocalMin`, `estimatedTemp_pos`, `approxFlipProb_eq_iff_temp_eq`, `estimatedTemp_strictMono_p`, `mul_dynOffset_eq` |
| App. A, Eq. (A8) `eqn:app8` (`L833–843`) | `AutoTemp.lean` | `expSchedule_trans_eq`, `expSchedule_endTemp_eq`, `expSchedule_endTemp_eq_estimatedTemp`, `expSchedule_eq_app8_counterexample` |

## Formalization Notes

1. **Exponent sign in the end-temperature formula Eq. (A8) (`main.tex:838, 841`, `arXiv:2312.11645`)**:
   Starting from $T_{\mathrm{start}} d^I = T_{\mathrm{end}}$ and $T_{\mathrm{start}} d^{\nu I} = T_{\mathrm{trans}}$ with $0 < \nu \le 1$, the intermediate step $T_{\mathrm{start}} T_{\mathrm{start}}^{-\nu} T_{\mathrm{end}}^{\nu} = T_{\mathrm{trans}}$ (`main.tex:837`, proved as `Papers.arxiv_2312_11645.expSchedule_trans_eq`) implies $T_{\mathrm{end}}^{\nu} = T_{\mathrm{start}}^{\nu - 1} T_{\mathrm{trans}}$, hence $T_{\mathrm{end}} = T_{\mathrm{start}}^{1 - 1/\nu} T_{\mathrm{trans}}^{1/\nu}$ rather than $T_{\mathrm{start}}^{1 - 1/\nu} T_{\mathrm{trans}}^{-1/\nu}$ as printed in `main.tex:838` and Eq. (`eqn:app8`) (`main.tex:841`). The theorem `Papers.arxiv_2312_11645.expSchedule_eq_app8_counterexample` constructs an explicit parameter tuple satisfying all standing hypotheses of Appendix A ($N = 1$, $I = 4$, $p_{\mathrm{trans}} = 1/2$, $\mu = 2 \ln 2$, $T_{\mathrm{start}} = 8$, $d = 1/2$, $\nu = 1/2$, yielding $T_{\mathrm{trans}} = 2$ and $T_{\mathrm{end}} = 1/2$) for which the printed formula evaluates to $1/32 \neq 1/2$, while the repaired formula is proved in `Papers.arxiv_2312_11645.expSchedule_endTemp_eq` and `Papers.arxiv_2312_11645.expSchedule_endTemp_eq_estimatedTemp`.

2. **Lower index bound in the Kronecker products Eqs. (9)–(10) (`main.tex:438, 444`, `arXiv:2312.11645`)**:
   In Eqs. (`eqn:qi_map_x`) and (`eqn:qi_map_xx`), the leading identity tensor product is written $\bigotimes_{0 < \alpha < i} I_{\alpha}$ over `0`-indexed variables $x_0, \dots, x_{n-1}$, which omits the $\alpha = 0$ factor whenever $i \ge 1$ and produces an operator on $\mathbb{R}^{2^{n-1}}$ rather than $\mathbb{R}^{2^n}$. The theorem `Papers.arxiv_2312_11645.eq_qi_map_x_index_bound_witness` verifies the factor-count difference at $n = 2, i = 1$ ($1$ vs. $2$ factors), and `liftedLinearOp` / `liftedQuadOp` formalize the intended range $0 \le \alpha < i$.

3. **Prose clause/variable count for Example $\Phi_0$ (`main.tex:74, 76–81`, `arXiv:2312.11645`)**:
   The sentence introducing Eq. (`eqn:3sat_ex`) at `main.tex:74` mentions "$m = 3$ clauses and $n = 3$ variables", whereas the displayed formula Eq. (1) has $4$ clauses (with the second and third clauses identical) over $5$ variables $x_1, \dots, x_5$, matching the 5-variable satisfying assignment at `main.tex:83`. The formalization encodes the displayed 4-clause, 5-variable formula (`Papers.arxiv_2312_11645.examplePhi0`), recording `Papers.arxiv_2312_11645.examplePhi0_length` (`= 4`) and verifying satisfaction in `Papers.arxiv_2312_11645.examplePhi0_eval_eq_true`.

4. **Variable-index alignment in the Rosenberg quadratization example (`main.tex:277–278`, `arXiv:2312.11645`)**:
   At `main.tex:277–278`, the cubic reduction example replaces $x_2 x_3$ by $y$ in $x_1 x_2 x_3$ and then writes the penalty for enforcing $y = x_1 x_2$ as $x_1 x_2 - 2 x_1 y - 2 x_2 y + 3 y$. The formalization states the general Rosenberg penalty $P(u, v, y) = u v - 2 u y - 2 v y + 3 y$ (`Papers.arxiv_2312_11645.rosenbergPenalty`) and proves exact cubic reduction for arbitrary variable triples (`Papers.arxiv_2312_11645.rosenberg_cubic_reduction_le`, `Papers.arxiv_2312_11645.rosenberg_cubic_reduction_eq_iff`).

# A Regularized Interior Point Method for Sparse Optimal Transport on Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system, under standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`) of the theoretical results in Stefano Cipolla, Jacek Gondzio, and Filippo Zanetti, *A regularized Interior Point Method for sparse Optimal Transport on Graphs* (`arXiv:2307.05186v1`).

## Formalization Notes

Statement discrepancies and formalization notes relative to Stefano Cipolla, Jacek Gondzio, and Filippo Zanetti, *A regularized Interior Point Method for sparse Optimal Transport on Graphs* (`arXiv:2307.05186v1`, `main.tex`).

### 1. Proof of Theorem 7: Operator Ordering in Resolvent Bound

- **Source location**: `arXiv:2307.05186v1`, Section 5, proof of Theorem 7, `main.tex:1128`.
- **Note**: While the statement of Theorem 7 (`main.tex:1111–1116`) holds unconditionally (`‖(S^{C_t\mu}_{\rho,\delta})^{-1} \mathbf{v} - S^{-1}_{\rho,\delta} \mathbf{v}‖ \le \frac{2 \max_v \deg(v) \cdot C_t \mu}{\delta^2 (1 + \rho \mu)} ‖\mathbf{v}‖`), line 1128 of the proof writes the intermediate bound
  $$\|(S_{\rho,\delta}^{-1} - (S_{\rho,\delta}^{C_t\mu})^{-1})\mathbf{v}\| \leq \|(S_{\rho,\delta}^{C_t\mu})^{-1}\| \|S_{\rho,\delta}^{-1}\| \|(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu})\mathbf{v}\|,$$
  placing $S_{\rho,\delta}^{-1}$ to the left of $(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu})\mathbf{v}$. Under the true resolvent identity
  $$(S_{\rho,\delta}^{C_t\mu})^{-1} - S_{\rho,\delta}^{-1} = (S_{\rho,\delta}^{C_t\mu})^{-1}(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu}) S_{\rho,\delta}^{-1},$$
  the factor $S_{\rho,\delta}^{-1}$ acts on $\mathbf{v}$ first; moving it outside leaves $(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu})\mathbf{v}$ in the norm, which can vanish even when $(S_{\rho,\delta}^{-1} - (S_{\rho,\delta}^{C_t\mu})^{-1})\mathbf{v} \neq 0$.
- **Compiling Lean counterexample**: `Papers.arxiv_2307_05186.exists_k3_search_direction_proof_step_counterexample` (`Papers/arxiv_2307_05186/Sparsification.lean`) constructs a genuine feasible Beckmann OT instance on the connected triangle graph $K_3$ (`Fin 3` vertices and edges $0 \to 1$, $1 \to 2$, $0 \to 2$), with $\rho = \delta = 1$, $C_t = 1/4$, interior iterate $(\mathbf{x}, \mathbf{y}, \mathbf{s}) \in \mathcal{N}_k(3, 1/50, 1, 1)$ (`x = ![1/200, 1/20, 1/2]`, `s = ![1, 1, 1]`, $\mu = 37/200$), and test vector $\mathbf{v} = ![1, 1, 0]$ satisfying $(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu})\mathbf{v} = 0$ (since edge $0$ joins vertices $0$ and $1$ where $v_1 - v_0 = 0$, while edges $1$ and $2$ lie above the truncation threshold and are retained) yet $(S_{\rho,\delta}^{-1} - (S_{\rho,\delta}^{C_t\mu})^{-1})\mathbf{v} \neq 0$. Consequently, for every real constant $C : \mathbb{R}$,
  $$C \cdot \|(S_{\rho,\delta}^{C_t\mu})^{-1}\| \cdot \|S_{\rho,\delta}^{-1}\| \cdot \|(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu})\mathbf{v}\| = 0 < \|(S_{\rho,\delta}^{-1} - (S_{\rho,\delta}^{C_t\mu})^{-1})\mathbf{v}\|.$$
- **Formalized statement**: `Papers.arxiv_2307_05186.l2_opNorm_sparsified_inv_sub_regNormal_inv_le` and `Papers.arxiv_2307_05186.vecNorm_sparsified_inv_sub_regNormal_inv_le` (`Papers/arxiv_2307_05186/Sparsification.lean`) prove the theorem statement directly from the valid resolvent factorization $(S_{\rho,\delta}^{C_t\mu})^{-1} - S_{\rho,\delta}^{-1} = (S_{\rho,\delta}^{C_t\mu})^{-1}(S_{\rho,\delta} - S_{\rho,\delta}^{C_t\mu}) S_{\rho,\delta}^{-1}$.

## Source & Attribution

- **Title**: *A regularized Interior Point Method for sparse Optimal Transport on Graphs*
- **Author(s)**: Stefano Cipolla, Jacek Gondzio, Filippo Zanetti
- **Copyright**: Copyright © 2023 Stefano Cipolla, Jacek Gondzio, Filippo Zanetti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.05186 (`arXiv:2307.05186v1`, 11 July 2023; arXiv math.OC (2023); TeX sourcemain.tex`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2307_05186/` and `Papers/arxiv_2307_05186/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, algorithms, lemmas, propositions, theorems, remarks, and corollaries in Sections 1–5 (lines 54–1199 of `main.tex`) of `arXiv:2307.05186v1`:

- **Section 1 & Section 2** (`Basic.lean`): Beckmann optimal transport formulation on directed graphs, probability distributions (`ProbabilityTheory.IsProbDist`), primal-dual regularized proximal point subproblems `PPM(k)`, KKT optimality and natural residuals (`IsPPMSolution`, `ppmNaturalResidualX`, `ppmNaturalResidualY`), regularized normal matrix $S_{\rho,\delta} = A (\Theta^{-1} + \rho I)^{-1} A^\top + \delta I$, infeasible central-path neighbourhood $\mathcal{N}_k(\bar\gamma, \underline\gamma, \gamma_p, \gamma_d)$, the inexact Newton system, exact normal-equations reduction, and single-step algebraic progress identities.
- **Section 3 (Well-definedness & global convergence)** (`Convergence.lean`): the five neighbourhood and Armijo step test functions, single-step well-definedness (`ipm_well_defined`), uniform boundedness of Newton right-hand sides (`uniform_boundedness_rhs`) and search directions (`uniform_boundedness_newton_direction`), and global convergence of inner iterates to the unique KKT solution of `PPM(k)` (`ipm_convergence_solution`).
- **Section 3.1 (Polynomial complexity)** (`NewtonBounds.lean`, `PolynomialComplexity.lean`, `PolynomialWitness.lean`): the primal Schur complement $H = \rho I + \Theta^{-1} + \delta^{-1} A^\top A$, explicit $3\times 3$ block inverse $J^{-1}$, Sherman–Morrison–Woodbury bounds (`l2_opNorm_primalSchurH_inv_le_woodbury`), dimension-independent `O(n \sqrt{\mu})` Newton direction bounds (`poly_newton_direction_bound`, `IsIPMIterateSeq.poly_newton_direction_bound`), quadratic cross-term bounds (`poly_quad_deltas_bound`), polynomial stepsize lower bound `C_8 / n^2` (`IsIPMIterateSeq.polyMinStepsize_le`), and `O(n^2 \ln(1/\varepsilon))` polynomial iteration complexity (`psipm_poly_iteration_complexity`).
- **Section 4 (Graph Laplacian properties)** (`RegularizedLaplacian.lean`): oriented graph incidence representation (`SimpleGraph.IsGraphOrientation`), weighted adjacency/degree/Laplacian matrices (`weightedLapMatrix`, `shiftedWeightedLap`), factorization $A (\Theta^{-1} + \rho I)^{-1} A^\top = \mathcal{L}_\Theta$ (`regNormalMatrix_eq_shiftedWeightedLap`), strict row diagonal dominance (`isStrictlyRowDiagDominant_regNormalMatrix`), unweighted Laplacian bound $\lambda_{\max}(AA^\top) \le 2 \max_{v \in V} \deg(v)$ (`maxEigenvalue_graphIncMatrix_mul_transpose_le`), and spectral bounds $\delta \le \lambda < \delta + \frac{2}{\rho}\max_{v\in V}\deg(v)$ (`eigenvalue_regNormal_bounds_strict`).
- **Section 5 (Sparsification)** (`Sparsification.lean`, `SparsifiedIPM.lean`): optimal basic/nonbasic partition and Assumption 2 (`IsAsymptoticSplitting`), threshold truncation `truncThreshold`, sparsified normal matrix $S^{C_t\mu}_{\rho,\delta}$ with unconditional positive definiteness and strict diagonal dominance, support identification (`sparsifiedSupport_eq_optimalBasicSet`), operator-norm truncation error (`l2_opNorm_regNormalMatrix_sub_sparsified_le`), spectral conditioning bounds (`spectralCond_regNormal_le`, `spectralCond_sparsified_le`), search-direction discrepancy (`vecNorm_sparsified_inv_sub_regNormal_inv_le`), uniform bound on the reduced primal right-hand side (`vecNorm_reducedRhsPrimal_le`), and convergence and polynomial complexity of the sparsified PS-IPM (`sparsified_ipm_well_defined`, `isIPMIterateSeq_of_sparsified`, `sparsified_ipm_convergence_solution`, `sparsified_ipm_poly_iteration_complexity`).

Sections 6–7 (, lines 1201–1349) report empirical MATLAB vs. Lemon network-simplex numerical experiments and concluding remarks, which are out of scope for formalization.

## Section-to-Module Mapping

| Source Location (`main.tex`) | Mathematical Content | Lean Module |
|:--- |:--- |:--- |
| §1 (`eqn:problem_formulation`), §2 (`eq:LP_r_problem`, `eq:Newton_System`, `eqn:neighbourhood`, `ass:residual`), §3 (progress eqs.) | Beckmann OT on graphs, PPM(k) KKT & natural residual, `regNormalMatrix`, `InInfeasibleNbhd`, `IsInexactNewtonStep`, `exists_k2_psipm_witness` | `Papers/arxiv_2307_05186/Basic.lean` |
| §3 (`alg:IPM`, `th:IPM_well_definitness`, `rem:uniform_boundedness_rhs`, `th:convergence`) | Step test functions, `ipm_well_defined`, `IsIPMIterateSeq`, `uniform_boundedness_rhs`, `uniform_boundedness_newton_direction`, `ipm_convergence_solution`, `exists_k2_ipm_well_defined_witness` | `Papers/arxiv_2307_05186/Convergence.lean` |
| §3.1 (`eq:Newton_System_Symmetric_inverse`, `eq:H_inverse`, `thm:poly_Newton`) | `primalSchurH`, `newtonKKTMatrixInv`, Woodbury `O(1)` bounds, `poly_newton_direction_bound`, `exists_newton_bounds_witness_fin_two` | `Papers/arxiv_2307_05186/NewtonBounds.lean` |
| §3.1 (`thm:poly_Newton`, `eq:uniform_bound_deltas_polynomial`, Theorem 4, Theorem 5) | `IsIPMIterateSeq.poly_newton_direction_bound`, `poly_quad_deltas_bound`, `polyMinStepsize`, `psipm_poly_iteration_complexity` | `Papers/arxiv_2307_05186/PolynomialComplexity.lean` |
| §3.1 (`thm:poly_Newton`, Theorem 4, Theorem 5) | `exists_poly_complexity_witness_fin_two`, `exists_isIPMIterateSeq_fin_two` | `Papers/arxiv_2307_05186/PolynomialWitness.lean` |
| §4 (`lem:Laplacian_Graph`, `lemma:diagdom`, `lem:max_eig_lap`, `lem:eigs_schur`) | `exists_fin_isGraphOrientation`, `weightedLapMatrix`, `regNormalMatrix_eq_shiftedWeightedLap`, strict diagonal dominance, spectral bounds, `exists_k3_regularized_laplacian_witness` | `Papers/arxiv_2307_05186/RegularizedLaplacian.lean` |
| §5 (`ass:asymptotic`, `eq:theta_sparsification`, `th:difeerence_truncation`, `lem:conditioning_Schir_Complements`, `theo:search_directions_discrepancy`, Reduced RHS Lemma) | Optimal partition, `sparsifiedNormalMatrix`, support identification, truncation error, Lemma 5 conditioning, Theorem 7, `K₃` proof-step counterexample, `vecNorm_reducedRhsPrimal_le` | `Papers/arxiv_2307_05186/Sparsification.lean` |
| §5 (`cor:final`, lines 1176–1198) | `sparsifiedDy`/`Dx`/`Ds`, `sparsifiedThresholdBound`, `sparsified_ipm_well_defined`, `isIPMIterateSeq_of_sparsified`, `sparsified_ipm_poly_iteration_complexity`, `exists_k3_sparsification_witness` | `Papers/arxiv_2307_05186/SparsifiedIPM.lean` |

## Non-Vacuity Witnesses

- Concrete non-vacuity witnesses (`Fin 2`, `K₂`, and `K₃`) verify joint satisfiability of all constructed hypotheses and conclusions, including an explicit infinite `IsIPMIterateSeq` trajectory (`exists_isIPMIterateSeq_fin_two`) and a feasible `K₃` sparsification step (`exists_k3_sparsification_witness`).

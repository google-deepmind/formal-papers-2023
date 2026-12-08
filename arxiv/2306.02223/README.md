# Prescriptive PCA: Dimensionality Reduction for Two-stage Stochastic Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Long He and Ho-Yin Mak, *Prescriptive PCA: Dimensionality Reduction for Two-stage Stochastic Optimization* (`arXiv:2306.02223v1`, ACM KDD 2023).

## Formalization Notes

The notes below record mathematical statement discrepancies identified in the compiled LaTeX source (`main.tex` up to `\end{document}`) of Long He and Ho-Yin Mak, *Prescriptive PCA: Dimensionality Reduction for Two-stage Stochastic Optimization* (`arXiv:2306.02223v1`, DOI `10.1145/3580305.3599474`), together with compiling genuine-carrier counterexamples and sharp amended formulations in `namespace Papers.arxiv_2306_02223` (all proved under standard Lean axioms).

---

### 1. Centered Covariance vs. Raw Second-Moment Matrix in Moment Blocks

- **Source location**: Proposition 3 (Eq. (6), `main.tex:247-263`) and Theorem 1 (unnumbered `Z_C^+` display labeled `eq:Z_C` inside `eqnarray*`, `main.tex:397-438`; also Appendix A.2, `main.tex:1221-1241`).
- **Note**: For a random vector $\tilde{\bm{z}}$ with mean $\boldsymbol{\mu} = \mathbb{E}[\tilde{\bm{z}}]$ and covariance matrix $\boldsymbol{\Sigma} = \mathrm{Cov}(\tilde{\bm{z}})$, the second-moment matrix of $(1, \tilde{\bm{z}}, \mathbf{w}(\tilde{\bm{z}}))^T$ has $(2,2)$ block $\mathbb{E}[\tilde{\bm{z}}\tilde{\bm{z}}^T] = \boldsymbol{\Sigma} + \boldsymbol{\mu}\boldsymbol{\mu}^T$. Both Eq. (6) and the unnumbered `Z_C^+` display in Theorem 1 place $\boldsymbol{\Sigma}$ directly in the $(2,2)$ block alongside $\boldsymbol{\mu}$ in the $(1,2)$ and $(2,1)$ blocks. When $\boldsymbol{\mu} = \mathbf{0}$ (such as $\bar{h}(\mathbf{0}, \boldsymbol{\Sigma}_e)$ in Eq. (7)), $\mathbb{E}[\tilde{\bm{z}}\tilde{\bm{z}}^T] = \boldsymbol{\Sigma}$ and the statements agree; however, when $\boldsymbol{\mu} \ne \mathbf{0}$ and $\boldsymbol{\Sigma} \prec \boldsymbol{\mu}\boldsymbol{\mu}^T$, the leading $2 \times 2$ principal minor $\begin{pmatrix} 1 & \boldsymbol{\mu}^T \\ \boldsymbol{\mu} & \boldsymbol{\Sigma} \end{pmatrix}$ fails positive semidefiniteness, rendering the moment programs infeasible even though $\mathbb{E}[h(\tilde{\bm{z}})]$ is finite.
- **Compiling counterexamples**:
  - `Papers.arxiv_2306_02223.persistency_covMatrix_infeasible_counterexample` (`PersistencyMoment.lean`)
  - `Papers.arxiv_2306_02223.exactConicFeasible_cov_infeasible_counterexample` (`ExactBound.lean`)
  Both instantiate $n = m = 1$ with $\mathbf{A} = (1)$, $\mathbf{b} = (1)$, and $\mathbb{P} = \frac{1}{2}\delta_{1/2} + \frac{1}{2}\delta_{3/2}$, which satisfies complete recourse, dual feasibility, $\mu = 1$, $\mathrm{Cov}(\tilde{z}) = 1/4 < 1 = \mu^2$, $\mathbb{E}[\tilde{z}^2] = 5/4$, and $\mathbb{E}[h(\tilde{z})] = 1$, yet both moment problems have empty feasible sets when $\mathbf{M}_{22} = \mathrm{Cov}(\tilde{z}) = 1/4$.
- **Formalization**: Parameterizing the $(2,2)$ moment block by the raw second-moment matrix $\mathbf{S}_2 = \mathbb{E}[\tilde{\bm{z}}\tilde{\bm{z}}^T]$ (`persistency_bound_le`, `exact_mae_bound`), together with the exact covariance-parameterized corollaries substituting $\boldsymbol{\Sigma} + \boldsymbol{\mu}\boldsymbol{\mu}^T$ (`persistency_bound_le_cov_add_outer`, `exact_mae_bound_cov_add_outer`) and the zero-mean specialization (`persistency_bound_le_zero_mean`).

---

### 2. Omission of Entrywise Nonnegativity $\mathbf{X} \ge 0$ in the Inner Dual SDP

- **Source location**: Proposition 4 (Eqs. (11)–(13), `main.tex:288-309`) and Appendix A.1 (`main.tex:1138-1189`).
- **Note**: In Eq. (6), the primal moment matrix variable $\mathbf{X}$ is constrained to be entrywise nonnegative ($\mathbf{X} \ge \mathbf{0}$). In the Appendix A.1 reformulation (`main.tex:1141-1156`) and Lagrangian (`main.tex:1159-1175`), the dual multiplier $\boldsymbol{\rho} \ge \mathbf{0}$ is included for $\mathbf{p} \ge \mathbf{0}$, whereas the constraint $\mathbf{X} \ge \mathbf{0}$ is omitted. Consequently, stationarity with respect to $\mathbf{X}$ produces the matrix equality
  $$\mathbf{G}_{33} = \sum_{i=1}^m \beta_i \mathbf{a}_i \mathbf{a}_i^T$$
  in Eq. (13) (`main.tex:302`) rather than the entrywise inequality
  $$\mathbf{G}_{33} \le \sum_{i=1}^m \beta_i \mathbf{a}_i \mathbf{a}_i^T.$$
  Because $\mathbf{G} \succeq 0$ has off-diagonal block $\mathbf{G}_{32} = -\frac{1}{2}\mathbf{I}$, any vector $\mathbf{u} \in \ker(\mathbf{A}^T)$ satisfies $\mathbf{u}^T \mathbf{G}_{33} \mathbf{u} = \sum_{i=1}^m \beta_i (\mathbf{a}_i^T \mathbf{u})^2 = 0$, which forces $\mathbf{G}_{33}\mathbf{u} = \mathbf{0}$ and hence $\mathbf{G}_{32}^T \mathbf{u} = -\frac{1}{2}\mathbf{u} = \mathbf{0}$. Thus the literal dual constraints Eqs. (12)–(13) admit **no** feasible solution (even with $\mathbf{G} \succeq 0$, let alone $\mathbf{G} \succ 0$) whenever $\ker(\mathbf{A}^T) \ne \{\mathbf{0}\}$. Notably, the two-stage transshipment recourse matrix in Eq. (15) always has $(\mathbf{1}, \mathbf{0}, -\mathbf{1}) \in \ker(\mathbf{A}^T)$.
- **Compiling counterexamples and characterization**:
  - `Papers.arxiv_2306_02223.ker_transpose_eq_bot_of_persistencyDualFeasibleLiteral` and `Papers.arxiv_2306_02223.literal_prop4_infeasible_of_ker_transpose_ne_bot` (`PersistencySDP.lean`): prove that literal dual feasibility (even with $\mathbf{G} \succeq 0$) implies $\ker(\mathbf{A}^T) = \{\mathbf{0}\}$.
  - `Papers.arxiv_2306_02223.literal_prop4_counterexample_two_by_one` (`PersistencySDP.lean`): exhibits $n = 2, m = 1$ with $\mathbf{A} = (1, 1)^T$, $\mathbf{b} = (1)$, where complete recourse and dual feasibility hold and $\bar{h}(\mathbf{0}, \mathbf{I}_2) \le 3/2$, while the literal dual is infeasible and the $\mathbf{X}$-sign-relaxed primal is unbounded above.
  - `Papers.arxiv_2306_02223.literal_prop4_counterexample_transshipment` (`PersistencySDP.lean`): exhibits the same infeasibility on the two-node transshipment matrix `transshipmentMatrix (Fin 2)`.
- **Formalization**: Formalizing both (i) the literal equality dual under its exact non-degeneracy hypothesis (`sInf_ppcaPrimalObj_eq_sInf_literal`, `literal_prop4_fin_two_witness`) and (ii) the repaired dual `PersistencyDualFeasibleRepaired` with entrywise inequality $\mathbf{G}_{33} \le \sum_{i=1}^m \beta_i \mathbf{a}_i \mathbf{a}_i^T$, for which strong duality holds unconditionally under complete recourse (`sInf_ppcaPrimalObj_eq_sInf_repaired`, `sampleTransshipmentProblem_sInf_ppcaPrimalObj_eq_repaired`).

---

### 3. Constraint Specification for $Z_C^-$ in Theorem 1

- **Source location**: Theorem 1 (unnumbered `Z_C^-` display following `eq:Z_C` inside `eqnarray*`, `main.tex:441-446`) and Appendix A.2 (`main.tex:1427`).
- **Note**: In Theorem 1, $Z_P = \max\{Z_P^+, Z_P^-\}$ where $Z_P^+ = \sup_{\tilde{\bm{z}} \sim (\boldsymbol{\mu}, \boldsymbol{\Sigma})} \mathbb{E}[H(\tilde{\bm{z}})]$ and $Z_P^- = \sup_{\tilde{\bm{z}} \sim (\boldsymbol{\mu}, \boldsymbol{\Sigma})} \mathbb{E}[-H(\tilde{\bm{z}})]$. For $Z_P^+$, $H(\tilde{\bm{z}}) = \max_{\mathbf{w} \in \mathbf{P},\, \mathbf{A}\mathbf{y} - \mathbf{s} = \tilde{\bm{z}},\, \mathbf{s} \ge 0} (\mathbf{w}^T \mathbf{V}\mathbf{V}^T \tilde{\bm{z}} - \mathbf{b}^T \mathbf{y})$ minimizes $\mathbf{b}^T \mathbf{y}$ over $\mathbf{A}\mathbf{y} \ge \tilde{\bm{z}}$ (which is bounded below since $\mathbf{b} = \mathbf{A}^T \mathbf{w} \ge \mathbf{0}$ for $\mathbf{w} \in \mathbf{P}$). The unnumbered `Z_C^-` display in Theorem 1 (`main.tex:441-446`) and `main.tex:1427` define $Z_C^-$ by negating the objective to $\mathbf{b}^T \mathbf{p}_y - \langle \mathbf{V}\mathbf{V}^T, \mathbf{Y}_w \rangle$ while keeping the *exact same* constraints as $Z_C^+$. Because the primal recourse constraint $\mathbf{A}\mathbf{y} - \mathbf{s} = \tilde{\bm{z}}$ admits homogeneous slack rays $(\mathbf{y}_0, \mathbf{s}_0)$ with $\mathbf{A}\mathbf{y}_0 = \mathbf{s}_0 \ge \mathbf{0}$ and $\mathbf{b}^T \mathbf{y}_0 > 0$, scaling $(\mathbf{y}, \mathbf{s})$ along such a ray preserves all moment constraints in $Z_C^+$ while sending $\mathbf{b}^T \mathbf{p}_y \to +\infty$.
- **Compiling counterexample**:
  - `Papers.arxiv_2306_02223.exact_bound_neg_literal_unbounded_counterexample` (`ExactBound.lean`): instantiates $n = m = 1$ with $\mathbf{A} = (1)$, $\mathbf{b} = (1)$, $\mathbf{V} = (1)$, $\mu = 0$, and $\Sigma = 0$ ($\mathbb{P} = \delta_0$), where complete recourse and dual feasibility hold and $Z_P^- = 0$, whereas the rank-one moment matrix generated by $(1, 0, 1, t, t)^T$ is feasible for `ExactConicFeasibleLiteralNeg` for every $t \ge 0$ with objective value $t \to +\infty$.
- **Formalization**: Expressing $-H(\tilde{\bm{z}}) = h(\tilde{\bm{z}}) - h(\mathbf{V}\mathbf{V}^T \tilde{\bm{z}}) = \max_{\mathbf{w} \in \mathbf{P},\, \mathbf{A}\mathbf{y} - \mathbf{s} = \mathbf{V}\mathbf{V}^T \tilde{\bm{z}},\, \mathbf{s} \ge 0} (\mathbf{w}^T \tilde{\bm{z}} - \mathbf{b}^T \mathbf{y})$ by swapping $\mathbf{V}\mathbf{V}^T$ from the dual objective into the primal recourse constraint $\mathbf{A}\mathbf{y} - \mathbf{s} = \mathbf{V}\mathbf{V}^T \tilde{\bm{z}}$ (`conicErrorBound A b 1 (V * Vᵀ) μ S₂`), which yields the exact identity $Z_P = \max(Z_C^+, \tilde{Z}_C^-)$ (`exact_mae_bound`).

## Source & Attribution

- **Title**: *Prescriptive PCA: Dimensionality Reduction for Two-stage Stochastic Optimization*
- **Author(s)**: Long He, Ho-Yin Mak
- **Copyright**: Copyright © 2023 Long He, Ho-Yin Mak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02223 (`arXiv:2306.02223v1`); DOI: https://doi.org/10.1145/3580305.3599474; arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Mathematical Scope

All declarations in this formalization reside strictly inside `namespace Papers.arxiv_2306_02223` and are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) without custom axioms or external axiomatized theorems.

The formalization covers every mathematical definition, construction, intermediate lemma, proposition, theorem, and corollary in the compiled source (`main.tex` up to `\end{document}`):

1. **Two-Stage Recourse Linear Programming & Subadditive Error Bounds (`Recourse.lean`)**:
   - First-stage problem Eq. (1), second-stage primal recourse LP Eq. (2), dual LP Eq. (3), complete recourse (`IsCompleteRecourse`), and strong LP duality (`recourseValue_eq_sInf_primal`, `exists_primal_dual_optimal_recourse`).
   - Compactness of the dual polyhedron (`isCompact_dualPolyhedron`), global Lipschitz continuity (`exists_lipschitzWith_recourseValue`), and Bochner integrability (`integrable_recourseValue_of_memLp`).
   - Subspace-projected recourse Eq. (4) (`projVec`, `projectedDualPolyhedron`, `recourseValue_projVec_eq_sSup`) and orthogonality collapse (`recourseValue_projVec_eq_zero_of_orth`, `recourseValue_projVec_eq_zero_of_orth_projected`).
   - Subadditivity (`recourseValue_subadditive`, Proposition 1), mean-invariant expected recourse error bound Eq. (5) (`abs_integral_recourseValue_sub_le`, Proposition 2), and invariance under first-stage shifts (`abs_firstStageObj_sub_le`).

2. **Measurable Optimal LP Selectors (`Selectors.lean`)**:
   - Construction of Borel-measurable, linearly-bounded primal optimal selectors (`exists_measurable_primal_selector`) and uniformly-bounded dual optimal selectors (`exists_measurable_dual_selector_id`, `exists_measurable_dual_selector`), together with $L^2$ transfer lemmas (`memLp_two_of_measurable_norm_le_mul`, `memLp_two_of_measurable_norm_le`).

3. **Joint Production-Inventory Transshipment & Applications (`Transshipment.lean`)**:
   - Two-stage joint production-inventory allocation with transshipment Eq. (15) (`TransshipmentProblem`, `transshipmentMatrix`, `transshipmentCost`, `transshipmentRhs`, `transshipmentSecondStageCost`).
   - Proofs of complete recourse (`isCompleteRecourse_transshipmentMatrix`), dual feasibility (`nonempty_dualPolyhedron_transshipment`), and exact equivalence to the general recourse LP (`transshipmentSecondStageCost_eq_recourseValue`).
   - Synthetic demand generators (`syntheticDemand`, `syntheticDemandNoisy`) and the NYC Manhattan taxi pre-allocation specialization (`nycTaxiProblem`, `nonempty_dualPolyhedron_nycTaxi`, `nycTaxiProblem_secondStageCost_eq`).

4. **Persistency Moment SDP & Spectral Low-Rank Characterization (`PersistencyMoment.lean`)**:
   - Distributionally-robust persistency moment semidefinite relaxation Eq. (6) (`persistencyMomentMatrix`, `PersistencyMomentFeasible`, `persistencyBound`, Proposition 3) and distribution-free expected recourse bounds (`persistency_bound_le`, `persistency_bound_le_cov_add_outer`, `persistency_bound_le_zero_mean`, `abs_integral_recourseValue_sub_le_persistencyBound`).
   - Self-duality and regularity of the entrywise nonnegative symmetric proper cone (`nonnegSymmCone`, `isSelfDual_nonnegSymmCone`).
   - Spectral rank-`k` characterization of the outer Prescriptive PCA feasible set Eqs. (7)–(10) (`PPCAFeasible`, `posSemidef_and_rank_le_iff_exists_mul_diagonal_transpose`, `posSemidef_and_rank_le_iff_exists_mul_transpose`).

5. **Prescriptive PCA Semidefinite Dual Reformulation (`PersistencySDP.lean`)**:
   - Strong duality for the inner persistency SDP and outer Prescriptive PCA min-max problem Eqs. (11)–(13) (Proposition 4 and Appendix A.1), both for the unconditional repaired dual incorporating the entrywise $\mathbf{X} \ge 0$ slack (`PersistencyDualFeasibleRepaired`, `sInf_ppcaPrimalObj_eq_sInf_repaired`, `sampleTransshipmentProblem_sInf_ppcaPrimalObj_eq_repaired`) and for the literal equality dual under $\ker(\mathbf{A}^T) = \{\mathbf{0}\}$ (`PersistencyDualFeasibleLiteral`, `sInf_ppcaPrimalObj_eq_sInf_literal`, `literal_prop4_fin_two_witness`).

6. **Alternating Algorithm, PCA Initialization & Regularization (`AlternatingAlgorithm.lean`)**:
   - Orthonormal rank-`k` spectral factorization (`posSemidef_and_rank_le_iff_exists_orthonormal_mul_diagonal_transpose`) and conventional PCA spectral initialization (`pcaCov`, `pcaResidual`, `ppcaFeasible_pcaSplit`, `trace_pcaCov_transpose_mul_pcaResidual`, `ppcaPrimalObj_pcaSplit`).
   - Bi-convex alternating algorithm (Algorithm 1, `IsAlternatingStep1Optimal`, `IsAlternatingStep2Optimal`, `IsAlternatingRun`), monotone descent (`antitone_ppcaJointObj_of_isAlternatingRun`, `antitone_ppcaPrimalObj_of_isAlternatingRun`), convergence (`tendsto_ppcaPrimalObj_of_isAlternatingRun`), PCA initialization superiority (`ppcaPrimalObj_le_pca_of_isAlternatingRun`), and termination stationarity (`isAlternatingStep2Optimal_self_of_eq`).
   - Frobenius and nuclear norm regularized Prescriptive PCA formulation (`norm_pcaResidual_sq`, `ppcaRegPrimalObj`, `ppcaRegJointObj`, `sInf_ppcaRegPrimalObj_eq_sInf_repaired`).

7. **Exact Distributionally Robust MAE Bound (`ExactBlockCone.lean`, `ExactBound.lean`)**:
   - Second-moment ambiguity set (`HasSecondMomentDist`, `hasSecondMomentDist_iff_covMatrix`), joint primal-dual representation of the recourse approximation error (`approxError`, `isGreatest_approxError_proj_one`), and five-block completely-positive-style matrix cone (`exactBlockCone`, `mem_exactBlockCone_iff_exists_fin`, `integral_outerSelf_mem_exactBlockCone`).
   - Exact conic reformulation (Theorem 1, unnumbered `eq:Z_C` display in `eqnarray*`) (`ExactConicFeasible`, `conicErrorBound`), rank-one block feasibility lemmas (`lemma_feasible_y_s`, `lemma_feasible_w`, Lemmas 1–3), discrete moment-matched perturbation construction, and exact equality $Z_P = \max(Z_C^+, \tilde{Z}_C^-)$ (`exact_mae_bound`, `exact_mae_bound_cov_add_outer`, `sampleTransshipmentProblem_exact_mae_bound_witness`, Theorem 1).

## Module Map

| Module | Role |
|:--- |:--- |
| [`Papers/arxiv_2306_02223/`](Papers/arxiv_2306_02223/) | Root umbrella module exporting all submodules |
| [`Papers/arxiv-2306.02223/Recourse.lean`](Papers/arxiv_2306_02223/Recourse.lean) | Two-stage recourse LP, projections, Propositions 1–2 |
| [`Papers/arxiv-2306.02223/Selectors.lean`](Papers/arxiv_2306_02223/Selectors.lean) | Measurable primal/dual optimal LP selectors and $L^2$ bounds |
| [`Papers/arxiv-2306.02223/Transshipment.lean`](Papers/arxiv_2306_02223/Transshipment.lean) | Transshipment LP, synthetic demand, NYC taxi specialization |
| [`Papers/arxiv-2306.02223/PersistencyMoment.lean`](Papers/arxiv_2306_02223/PersistencyMoment.lean) | Persistency moment SDP (Proposition 3), nonnegative cone, low-rank spectrum |
| [`Papers/arxiv-2306.02223/PersistencySDP.lean`](Papers/arxiv_2306_02223/PersistencySDP.lean) | Prescriptive PCA SDP duality (Proposition 4) & kernel counterexamples |
| [`Papers/arxiv-2306.02223/AlternatingAlgorithm.lean`](Papers/arxiv_2306_02223/AlternatingAlgorithm.lean) | Orthonormal factorization, PCA split, Algorithm 1 convergence, regularization |
| [`Papers/arxiv-2306.02223/ExactBlockCone.lean`](Papers/arxiv_2306_02223/ExactBlockCone.lean) | Second-moment ambiguity set, reconstruction error, 5-block conic hull |
| [`Papers/arxiv-2306.02223/ExactBound.lean`](Papers/arxiv_2306_02223/ExactBound.lean) | Exact conic MAE bound (Theorem 1), Lemmas 1–3, discrete perturbation proof |

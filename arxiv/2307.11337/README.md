# Fundamental CRB-Rate Tradeoff in Multi-Antenna ISAC Systems (`arXiv:2307.11337v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All notes below refer to the compiled LaTeX source `MulticastISACDraftarxiv.tex` of Zixiang Ren et al., *Fundamental CRB-Rate Tradeoff in Multi-Antenna ISAC Systems with Information Multicasting and Multi-Target Sensing* (`arXiv:2307.11337v1`).

### 1. Appendix B, Lemma 5 (`MulticastISACDraftarxiv.tex`, lines 1985–1997, `arXiv:2307.11337v1`)

- **Source statement**: Lemma 5 (citing Ohno and Giannakis, *IEEE Trans. Inf. Theory* 2004, Appendix A) states that for a positive semi-definite matrix $\boldsymbol{B}_0 \in \mathbb{C}^{M \times M}$ with $(m, n)$-th entry $a(m, n)$, $\mathrm{tr}(\boldsymbol{B}_0^{-1}) \ge \sum_{i=1}^M \frac{1}{a(i, i)}$, with equality if and only if $\boldsymbol{B}_0$ is diagonal.
- **Note**: Positive semidefiniteness alone (even with strictly positive diagonal entries $a(i, i) > 0$) does not ensure invertibility of $\boldsymbol{B}_0$; for example, the rank-$1$ positive semidefinite matrix $\boldsymbol{B}_0 = \begin{bmatrix} 1 & 1 \\ 1 & 1 \end{bmatrix}$ has $a(1, 1) = a(2, 2) = 1 > 0$ and $\sum_{i=1}^2 \frac{1}{a(i, i)} = 2$, whereas $\boldsymbol{B}_0$ is singular (and even under the Moore–Penrose pseudoinverse $\boldsymbol{B}_0^+ = \frac{1}{4}\boldsymbol{B}_0$, $\mathrm{tr}(\boldsymbol{B}_0^+) = \frac{1}{2} < 2$). Strict positive definiteness $\boldsymbol{B}_0 \succ \boldsymbol{0}$ is required, matching the cited Ohno–Giannakis lemma.
- **Counterexample & amended theorem**:
  - Counterexample: `Papers.arxiv_2307_11337.lemma5_singular_psd_counterexample` (`ScenarioIDuality.lean`).
  - Amended statements: `Papers.arxiv_2307_11337.ohnoGiannakis_ineq` and `Papers.arxiv_2307_11337.ohnoGiannakis_eq_iff_isDiag` (`ScenarioIDuality.lean`), proved for positive-definite `B₀.PosDef`.

### 2. Appendix A, Lemma 3 (lines 1909–1920) & Appendix B (lines 2004–2024, `arXiv:2307.11337v1`)

- **Source statement**:
  1. Lemma 3 states that for any dual-feasible $(\lambda, \{\mu_k\}) \in \mathcal{D}$ with $\mathrm{rank}(\boldsymbol{A}(\lambda, \{\mu_k\})) = N \le N_t$, the optimal solution $\boldsymbol{S}_x^*$ minimizing the Lagrangian $\mathcal{L}(\boldsymbol{S}_x, \lambda, \{\mu_k\})$ in `(56)` is $\boldsymbol{S}_x^* = \boldsymbol{U}\boldsymbol{\Sigma}\boldsymbol{U}^H$ with $\tau_i = \alpha_i^{-1/2}$ for $i \le N$ and $\tau_i \to +\infty$ for $N < i \le N_t$.
  2. Line 2022 at the end of Appendix B writes $\boldsymbol{S}_x^* = \boldsymbol{U}^H \boldsymbol{\Sigma} \boldsymbol{U}$ for the full-rank case, after defining $\tilde{\boldsymbol{S}}_x = \boldsymbol{U}^H \boldsymbol{S}_x \boldsymbol{U}$ at line 1977.
- **Note**:
  1. When $N < N_t$ (so $\boldsymbol{A}(\lambda, \{\mu_k\})$ has at least one zero eigenvalue), the dual value $g(\lambda, \{\mu_k\}) = \Gamma \sum_{k=1}^K \mu_k - \lambda P + 2 \sum_{i=1}^N \sqrt{\alpha_i}$ is a finite infimum approached as $\tau_i \to +\infty$ on $\ker \boldsymbol{A}$, and no finite positive-definite matrix $\boldsymbol{S}_x \succ \boldsymbol{0}$ attains it. (At the dual optimum $(\lambda^{\mathrm{opt}}, \{\mu_k^{\mathrm{opt}}\})$, Proposition 1 proves $N = N_t$, where the unique finite minimizer exists.)
  2. Inverting $\tilde{\boldsymbol{S}}_x = \boldsymbol{U}^H \boldsymbol{S}_x \boldsymbol{U} = \boldsymbol{\Sigma}$ yields $\boldsymbol{S}_x^* = \boldsymbol{U} \boldsymbol{\Sigma} \boldsymbol{U}^H$ (matching `(58)` and line 2010), rather than $\boldsymbol{U}^H \boldsymbol{\Sigma} \boldsymbol{U}$.
- **Counterexamples & amended theorems**:
  - Non-attainment when `¬ (dualChannelMat h lam μ).PosDef`: `Papers.arxiv_2307_11337.not_attained_p11Dual_of_not_posDef` (`ScenarioIDuality.lean`).
  - Conjugation-order counterexample for line 2022: `Papers.arxiv_2307_11337.appB_conjTranspose_order_counterexample` (`ScenarioIDuality.lean`).
  - Exact infimum for all PSD `A(λ, μ)` and unique finite minimizer when `A(λ, μ) ≻ 0`: `Papers.arxiv_2307_11337.p11Dual_eq_of_posSemidef`, `Papers.arxiv_2307_11337.p11Lagrangian_minimizer_of_posDef`, and `Papers.arxiv_2307_11337.p11Lagrangian_eq_p11Dual_iff` (`ScenarioIDuality.lean`).

### 3. Section IV, Remark 3 (`MulticastISACDraftarxiv.tex`, line 1237, `arXiv:2307.11337v1`)

- **Source statement**: For the truncated SVD $[\boldsymbol{A}_t, \dot{\boldsymbol{A}}_t, \boldsymbol{h}_1, \dots, \boldsymbol{h}_K] = \boldsymbol{U} \boldsymbol{\Lambda} \boldsymbol{V}^H$ with $\boldsymbol{U} \in \mathbb{C}^{N_t \times J}$ ($J \le N_t$) and reduced covariance $\bar{\boldsymbol{S}}_x \in \mathbb{C}^{J \times J}$, line 1237 writes $\boldsymbol{S}_x = \boldsymbol{U}^H \bar{\boldsymbol{S}}_x \boldsymbol{U}$.
- **Note**: For $\boldsymbol{U} \in \mathbb{C}^{N_t \times J}$ and $\bar{\boldsymbol{S}}_x \in \mathbb{C}^{J \times J}$, the product $\boldsymbol{U}^H \bar{\boldsymbol{S}}_x \boldsymbol{U}$ is unsupported when $J \ne N_t$, and even when $J = N_t$ with a non-Hermitian unitary $\boldsymbol{U}$, $\boldsymbol{U}^H \bar{\boldsymbol{S}}_x \boldsymbol{U}$ maps into the conjugate-transpose subspace rather than $\mathrm{col}(\boldsymbol{U})$. The intended lift to $\mathbb{C}^{N_t \times N_t}$ is $\boldsymbol{S}_x = \boldsymbol{U} \bar{\boldsymbol{S}}_x \boldsymbol{U}^H$.
- **Counterexample & amended theorems**:
  - Counterexample (`J = N_t = 2`): `Papers.arxiv_2307_11337.remark3_conj_erratum_fin_two` (`ScenarioIISDP.lean`).
  - Repaired subspace projection, preservation, and reduced-optimization equivalence theorems: `Papers.arxiv_2307_11337.exists_subspaceBasis_sensingCommCols`, `Papers.arxiv_2307_11337.subspace_proj_trace_re_le`, `Papers.arxiv_2307_11337.subspace_proj_chanQuad_eq`, `Papers.arxiv_2307_11337.subspace_conj_scenarioIIFIM_eq`, `Papers.arxiv_2307_11337.subspace_proj_scenarioIIFIM_eq`, `Papers.arxiv_2307_11337.subspace_proj_scenarioIICRB_eq`, `Papers.arxiv_2307_11337.remark3_isMinOn_p21_iff`, and `Papers.arxiv_2307_11337.remark3_sInf_p21_eq` (`ScenarioIISDP.lean`).

### 4. Section V-B, Subproblem `(P3.3-i)` (`MulticastISACDraftarxiv.tex`, lines 1396 & 1405, `arXiv:2307.11337v1`)

- **Source statement**:
  1. Line 1396 writes the inline lower-bound expression as $\mathrm{Re}(\boldsymbol{w}^H \boldsymbol{h}_k \boldsymbol{h}_k^H \boldsymbol{w}^{(i)}) - \boldsymbol{w}^{(i)H} \boldsymbol{h}_k \boldsymbol{h}_k^H \boldsymbol{w}^{(i)}$ (between displayed equations `(47)` at line 1393 and `(48)` at line 1400, both of which include the factor of $2$).
  2. Line 1405 writes the objective of subproblem `(P3.3-i)` as $\max_{\boldsymbol{w}, \boldsymbol{S}_x} \mathrm{tr}(\boldsymbol{S}_x^{-1})$.
- **Note**:
  1. Without the factor of $2$, the expression evaluates to $0$ at $\boldsymbol{w} = \boldsymbol{w}^{(i)}$, so a feasible iterate $\boldsymbol{w}^{(i)}$ with $\Gamma > 0$ fails its own linearized constraint.
  2. On the feasible set of `(P3.3-i)` for $N_t \ge 2$, $\mathrm{tr}(\boldsymbol{S}_x^{-1})$ is unbounded above as an eigenvalue orthogonal to $\boldsymbol{w}$ approaches $0^+$; `(P3.3-i)` is a convex minimization subproblem $\min_{\boldsymbol{w}, \boldsymbol{S}_x} \mathrm{tr}(\boldsymbol{S}_x^{-1})$, matching `(P3)`–`(P3.2)` and the monotonically decreasing CRB analysis in Section V-C.
- **Counterexamples & amended theorems**:
  - Missing-factor-of-$2$ counterexample: `Papers.arxiv_2307_11337.scaTaylorLBMissingTwo_self` and `Papers.arxiv_2307_11337.scaTaylorLBMissingTwo_counterexample` (`JointBeamforming.lean`).
  - Unboundedness of maximization in `(P3.3-i)`: `Papers.arxiv_2307_11337.p33Feasible_not_bddAbove_invTraceC` (`JointBeamforming.lean`).
  - Repaired convex subproblem attainment and convergence theorems: `Papers.arxiv_2307_11337.scaTaylorLB_le_chanQuad`, `Papers.arxiv_2307_11337.convex_p33Feasible`, `Papers.arxiv_2307_11337.convexOn_invTraceC_p33Feasible`, `Papers.arxiv_2307_11337.exists_minimizer_p33Feasible`, `Papers.arxiv_2307_11337.sca_antitone`, `Papers.arxiv_2307_11337.sca_tendsto`, and `Papers.arxiv_2307_11337.exists_sca_seq_tendsto` (`JointBeamforming.lean`).

## Source & Attribution

- **Title**: *Fundamental CRB-Rate Tradeoff in Multi-Antenna ISAC Systems with Information Multicasting and Multi-Target Sensing*
- **Author(s)**: Zixiang Ren, Yunfei Peng, Xianxin Song, Yuan Fang, Ling Qiu, Liang Liu, Derrick Wing Kwan Ng, Jie Xu
- **Copyright**: Copyright © 2023 Zixiang Ren, Yunfei Peng, Xianxin Song, Yuan Fang, Ling Qiu, Liang Liu, Derrick Wing Kwan Ng, Jie Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.11337 (`arXiv:2307.11337v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical definitions, optimization problem equivalences, Cramér–Rao bound (CRB) derivations, Lagrangian duality and spectral optimality results, semidefinite programming (SDP) reformulations, and successive convex approximation (SCA) convergence analysis of `arXiv:2307.11337v1` (`MulticastISACDraftarxiv.tex`) inside `namespace Papers.arxiv_2307_11337`:

- **Mathematical coverage**: Sections II, III, IV, and V, together with Appendices A and B, formalize every mathematical definition, lemma (Lemmas 1–5), proposition (Proposition 1), mathematical remark (Remarks 1–3), Cramér–Rao bound derivation, optimization reformulation (`(P1)`–`(P4)` and `(P1.1)`–`(P3.3-i)`), and SCA convergence theorem of `arXiv:2307.11337v1`. In Section V, `(P4)` is modeled by `p4Feasible` and inhabited by a concrete witness while the source develops the SCA algorithm for `(P3)` and notes a Razaviyayn et al. KKT-stationarity reference and interior-point big-O complexity estimate.
- **Empirical & conclusion sections**: Section VI (*Numerical Results*) presents CVX and Monte-Carlo simulation plots and empirical root-mean-square error benchmarks, and Section VII (*Conclusion*) outlines future research directions.
- **Statement clarifications**: Minor statement discrepancies in the preprint (such as positive definiteness versus positive semidefiniteness in Lemma 5, infimum attainment on the kernel of `A(λ, μ)` in Lemma 3, matrix conjugation order in Appendix B and Remark 3, and the minimization sign and factor of `2` in `(P3.3-i)`) are documented with Lean counterexamples and amended theorems in `## Formalization Notes`.

## Module Mapping

| Source Section (`arXiv:2307.11337v1`) | Lean Module | Key Results |
|:--- |:--- |:--- |
| Section II-A, II-B, II-C & Remark 1 | `Papers/arxiv_2307_11337/SystemModel.lean` | Multicast SNR, rate, and capacity (`multicastSNR`, `multicastRate`, `concaveOn_multicastRate`, `multicastCapacity`), Scenario I vectorized Gram-inverse & Scenario II CRBs (`scenarioICRBMat`, `scenarioICRB`, `scenarioIIFIM`, `scenarioIICRB`, `convexOn_scenarioICRB`, `convexOn_scenarioIICRB`), convexity of C-R regions (`convex_crRegion₁`, `convex_crRegion₂`), `(P1) ↔ (P1.1)` and `(P2) ↔ (P2.1)`, Pareto efficiency (`isWeaklyEfficient_crRegion_of_isMinOn_crb`, `isEfficient_crRegion_of_isMinOn_crb`), and Remark 1 corner Pareto efficiency and isotropic optimality (`rankDeficient_crb1_eq_top`, `isotropicCov_optimal_scenarioI`). |
| Section II-B (Lemma 1 & Eqs. `(13)`–`(17)`) | `Papers/arxiv_2307_11337/FisherMatrix.lean` | Quadratic-mean score operator on `TauCeti.Probability.properComplexGaussianMeasure` (`cscgMeanScoreOp`, `hasLinearScoreOpAt_properComplexGaussianMeasure`), Lemma 1 Fisher matrix formula (`cscgFisherMatrix_apply`, `cscgFisherMatrix_apply_eq_deriv`), Fréchet derivative of the Scenario II echo mean (`hasFDerivAt_scenarioIIMean`), and exact derivation of `scenarioIIFIM` (`fisherMatrix_scenarioIIDerivCLM_eq_scenarioIIFIM`, `posSemidef_scenarioIIFIM`). |
| Section III & Appendices A–B (Lemmas 2–5) | `Papers/arxiv_2307_11337/ScenarioIDuality.lean` | `(P1.1)` Lagrangian and dual (`p11Lagrangian_eq`, `p11Dual_le_invTraceC`), Lemma 2 (`dualChannelMat_posSemidef_of_bddBelow`), amended Lemma 5 (`ohnoGiannakis_ineq`, `ohnoGiannakis_eq_iff_isDiag`), Lemma 3 spectral dual value and unique minimizer (`p11Dual_eq_of_posSemidef`, `p11Lagrangian_minimizer_of_posDef`), dual convexity/concavity and objective subgradient (`convex_dualFeasibleSet`, `concaveOn_p11Dual`, `neg_p11Dual_subgradient`), and Lemma 4 concavity and subgradient (`concaveOn_minEigChannelMat`, `neg_minEigChannelMat_subgradient`). |
| Section III & Appendix A (Proposition 1 & Remark 2) | `Papers/arxiv_2307_11337/ScenarioIOptimal.lean` | Slater strict feasibility from `R̄ < C₀`, strong duality, and primal-dual attainment (`hasSlaterP11_of_lt_multicastCapacity`, `exists_primalOptimal_p11`, `exists_primalDualOptimal_of_slater`, `strongDuality_p11_of_slater`), Proposition 1 (`proposition1_of_primalDualOptimal`, `proposition1_of_slater`, `proposition1_of_lt_multicastCapacity`), Remark 2 dedicated-sensing / ISAC subspace decomposition (`remark2_subspace_decomposition`), and `Fin 2` witness (`scenarioI_slater_proposition1_witness_fin_two`). |
| Section IV & Remark 3 | `Papers/arxiv_2307_11337/ScenarioIISDP.lean` | Schur-complement LMI equivalence (`fimSchurBlock_posSemidef_iff`, `forall_fimSchurBlock_posSemidef_iff`), `(P2) ↔ (P2.1) ↔ (P2.2) ↔ (P2.3)` and primal/SDP attainment (`isMinOn_p2_iff_isMinOn_p23`, `isMinOn_p21_iff_isMinOn_p23`, `sInf_p21_eq_sInf_p23`, `exists_primalOptimal_p21`, `exists_optimal_p23`, `convex_p23Feasible`), Remark 3 truncated column-space basis and reduced-dimension equivalence (`exists_subspaceBasis_sensingCommCols`, `remark3_isMinOn_p21_iff`, `remark3_sInf_p21_eq`), and Scenario II witness (`scenarioII_nonvacuity_witness`). |
| Section V (`(P3)`–`(P4)` & SCA) | `Papers/arxiv_2307_11337/JointBeamforming.lean` | Joint covariance model (`jointCov`, `beamformingRate`), `(P3) ↔ (P3.1) ↔ (P3.2)` (`isMinOn_p3_iff_isMinOn_p31`, `jointCovLMI_posSemidef_iff`, `isMinOn_p31_iff_isMinOn_p32`), SCA first-order lower bound and convex subproblem `(P3.3-i)` attainment (`scaTaylorLB_le_chanQuad`, `convex_p33Feasible`, `exists_minimizer_p33Feasible`), monotonic descent and convergence (`sca_antitone`, `sca_tendsto`, `exists_sca_seq_tendsto`), and intended-domain witness (`jointBeamforming_nonvacuity_witness_fin_two`). |
| Top-level re-export | `Papers/arxiv_2307_11337/` | Public umbrella module re-exporting all six leaf modules above. |

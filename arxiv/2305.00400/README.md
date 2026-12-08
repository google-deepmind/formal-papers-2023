# On LinDistFlow Model Congestion Pricing: Bounding the Changes in Power Tariffs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the mathematical theory of single-phase radial LinDistFlow Optimal Power Flow (LDF-OPF), conic strong duality, marginal demand and flow pricing, and congestion tariff-variation upper bounds from Bose, Chen, and Zhang (`arXiv:2305.00400v1`).

## Source & Attribution

- **Title**: *On LinDistFlow Model Congestion Pricing: Bounding the Changes in Power Tariffs*
- **Authors**: Shourya Bose, Kejun Chen, and Yu Zhang
- **Identifier & Staged Source**: `arXiv:2305.00400v1` (published `2023-04-30`; staged compiled LaTeX source `ISIECameraReady.tex`; no DOI is supplied)
- **Source URL**: https://arxiv.org/abs/2305.00400
- **Copyright**: `Copyright © 2023 Shourya Bose, Kejun Chen, and Yu Zhang` (retained under CC BY 4.0)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — deed: https://creativecommons.org/licenses/by/4.0/ , legalcode: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: Provided without warranties as specified in Section 5 (Disclaimer of Warranties and Limitation of Liability) of CC BY 4.0.
- **Modifications / Adaptation Notice**: This directory (`Papers/arxiv_2305_00400/`, `Papers/arxiv_2305_00400/*.lean`, `README.md`, and `formalization.yaml`) is an AI-generated Lean 4 formalization adapted from the source preprint. Where compiled statements in `ISIECameraReady.tex` required dimension or hypothesis clarifications, the Lean statements make those conditions explicit and document them alongside compiling counterexamples under `## Formalization Notes` below.
- **Non-Endorsement Notice**: Neither the original authors nor their institutions endorse this adapted formalization.

## Formalized Coverage

All declarations live strictly in `namespace Papers.arxiv_2305_00400` and are proved with zero `sorry`s under standard Lean axioms. The formalization covers all mathematical definitions, lemmas, remarks, assumptions, theorems, and explicit illustrative matrix computations in Sections I–III of `ISIECameraReady.tex` (strictly before `\end{document}`):

- Radial distribution network rooted-tree topology, signed/reduced branch-bus incidence invertibility (`Lemma 1`), flow matrix `F = A⁻ᵀ`, positive semidefinite canonical `R` and `X` matrices, and generator/load selection operators.
- Exact bijection and constant objective shift between original LDF-OPF (`Eq. (3)`) and reduced LDF-OPF (`Eq. (4)`) (`Remark 1`), plus joint convexity of the reduced optimal value `J(ℓ, f̄)`.
- Explicit matrix entries, constraint rows, branch flows, and sensitivity norms on the Section II.C 4-bus `case4ba` radial example (`case4baNetwork`, `case4baOpf`).
- Downstream-set cardinality formulas for `‖r_j‖`, `‖s_j‖`, `‖t_j‖`, nonzero counts `n_nz^(j)`, and `K_{f̄₁}` (`Lemma 2`), together with the sharp positivity characterization `congestionBoundConst_pos_iff`.
- Augmented Lagrangian conic dual derivation (`Lemma 3`), weak duality, unconditional strong duality (`dualOptVal_eq_reducedOptVal`), Slater primal-dual attainment and KKT existence (`Assumption 1`, `Remark 2`), and conic complementary slackness.
- Closed-form flow marginal costs `C^{flow}` and monotonicity under tightened branch limits (`Lemma 4`), congested/uncongested load marginal costs `C^{load}`, real and reactive congestion price bounds (`Theorem 1`), and a concrete joint witness `exists_joint_thm1_witness` on `case4baNetwork`.
- Compiling counterexamples on `case4baNetwork` and `outStarNetwork` for four statement discrepancies in `ISIECameraReady.tex` (detailed under `## Formalization Notes`).

Note on non-theorem sections of `ISIECameraReady.tex`: Section IV (*Simulation Result*, lines 509–516) consists of empirical MATLAB/CVX numerical experiments and plots on a 141-bus distribution network adapted from MATPOWER `case141` with 25 randomly placed distributed generators; `Remark 3` (*Use cases of Theorem 1*, lines 409–422) is informal commentary on applied pricing thresholds, deep learning, event-triggered distributed optimization, and probabilistic power flow; and Section II.A nonlinear DistFlow (`Eq. (1)`, lines 113–120) is background physics motivation preceding the linearized LinDistFlow model (`Eq. (2)`).

## Section-to-Module Mapping

| Source Location (`ISIECameraReady.tex`) | Topic / Reference | Lean Module(s) |
| :--- | :--- | :--- |
| Sec. I–II.A, lines 105–135 (`Eq. (2)`) | Radial tree topology, `GenBus`/`LoadBus`, `R`, `X`, `A_g`, `A_l` | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean) |
| Sec. II.A, lines 136–147 (`Lemma 1`) | Signed/reduced incidence, invertibility of `A`, `F = A⁻ᵀ` | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean), [`Incidence.lean`](Papers/arxiv_2305_00400/Incidence.lean) |
| Sec. II.B, lines 151–186 (`Eq. (3)`, `Eq. (4)`, `Remark 1`) | Original vs. reduced LDF-OPF equivalence, joint convexity of `J` | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean), [`OpfEquivalence.lean`](Papers/arxiv_2305_00400/OpfEquivalence.lean) |
| Sec. II.C, lines 243–276 | 4-bus `case4ba` matrices, constraints, flows, `r_2, s_2, t_2` | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean), [`OpfEquivalence.lean`](Papers/arxiv_2305_00400/OpfEquivalence.lean) |
| Sec. II.C, lines 278–290 (`Lemma 2`) | Norms of `r_j, s_j, t_j`, `n_nz^(j)`, `congestionBoundConst` | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean), [`Incidence.lean`](Papers/arxiv_2305_00400/Incidence.lean) |
| Sec. III, lines 293–335 (`Lemma 3`) | Augmented Lagrangian & conic dual problem (repaired `Eq. (5b)`) | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean), [`Duality.lean`](Papers/arxiv_2305_00400/Duality.lean) |
| Sec. III, lines 337–354 (`Assumption 1`, `Remark 2`) | Assumption 1 KKT conditions, strong duality, slackness | [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean), [`Duality.lean`](Papers/arxiv_2305_00400/Duality.lean) |
| Sec. III, lines 356–366 (`Lemma 4`) | Flow marginal costs `C^{flow}` & branch-limit monotonicity | [`MarginalPricing.lean`](Papers/arxiv_2305_00400/MarginalPricing.lean) |
| Sec. III, lines 368–407 (`Theorem 1`) | Congested `C^{load}`, tariff bounds (with `hG`), joint witness | [`MarginalPricing.lean`](Papers/arxiv_2305_00400/MarginalPricing.lean) |
| Sec. III, lines 303 & 387–395 | Counterexamples for 4 compiled statement discrepancies | [`DualCounterexamples.lean`](Papers/arxiv_2305_00400/DualCounterexamples.lean), [`PricingCounterexamples.lean`](Papers/arxiv_2305_00400/PricingCounterexamples.lean) |

## Main Declarations by Module

All declarations below reside in `namespace Papers.arxiv_2305_00400`:

- [`Papers/arxiv_2305_00400/`](Papers/arxiv_2305_00400/): public umbrella module re-exporting all seven submodules.
- [`Defs.lean`](Papers/arxiv_2305_00400/Defs.lean): `RadialNetwork`, `GenBus`, `LoadBus`, `GenVec`, `LoadDemand`, `BranchLimit`, `LinConsIdx`, `RadialNetwork.signedIncidence`, `RadialNetwork.reducedIncidence`, `RadialNetwork.flowMatrix`, `RadialNetwork.canonicalR`, `RadialNetwork.canonicalX`, `RadialNetwork.posSemidef_canonicalR`, `RadialNetwork.posSemidef_canonicalX`, `RadialNetwork.genSelMatrix`, `RadialNetwork.loadSelMatrix`, `LinDistFlowOpf`, `LinDistFlowOpf.ofBranchImpedances`, `OrigDispatch`, `LinDistFlowOpf.OrigFeasible`, `LinDistFlowOpf.origOptVal`, `LinDistFlowOpf.IsOrigOptimal`, `RadialNetwork.rVec`, `RadialNetwork.sVec`, `RadialNetwork.tVec`, `RadialNetwork.bindingBranches`, `congestionBoundConst`, `LinDistFlowOpf.ReducedFeasible`, `LinDistFlowOpf.reducedOptVal`, `LinDistFlowOpf.IsReducedOptimal`, `LinDistFlowOpf.ReducedSlater`, `DualMultipliers`, `LinDistFlowOpf.dualObj`, `LinDistFlowOpf.DualFeasible`, `LinDistFlowOpf.dualOptVal`, `LinDistFlowOpf.IsDualOptimal`, `LinDistFlowOpf.IsAssumption1Kkt`, `LinDistFlowOpf.congestedLoadCost`, `case4baNetwork`, `case4baOpf`.
- [`Incidence.lean`](Papers/arxiv_2305_00400/Incidence.lean): `RadialNetwork.reducedIncidenceInv`, `RadialNetwork.isUnit_reducedIncidence`, `RadialNetwork.reducedIncidence_inv_eq`, `RadialNetwork.flowMatrix_apply_eq_ite_mem`, `RadialNetwork.norm_rVec_eq`, `RadialNetwork.norm_sVec_eq`, `RadialNetwork.norm_tVec_eq`, `RadialNetwork.sVecNonzeroCount_eq`, `RadialNetwork.norm_prod_sVec_tVec_eq`, `congestionBoundConst_nonneg`, `congestionBoundConst_eq_sqrt_two_mul_sup'`, `congestionBoundConst_pos_iff`, `case4baNetwork_norms_branch_one`.
- [`OpfEquivalence.lean`](Papers/arxiv_2305_00400/OpfEquivalence.lean): `LinDistFlowOpf.toOrigDispatch`, `LinDistFlowOpf.origFeasibleEquivReduced`, `LinDistFlowOpf.origObj_eq_reducedObj_sub`, `LinDistFlowOpf.origOptVal_eq_reducedOptVal_sub`, `LinDistFlowOpf.isOrigOptimal_iff_isReducedOptimal`, `LinDistFlowOpf.convex_epigraph_reducedOptVal`, `LinDistFlowOpf.convex_effectiveDomain_reducedOptVal`, `case4baNetwork_flowMatrix_eq`, `case4baNetwork_canonicalR_apply`, `case4baNetwork_canonicalX_apply`, `case4baOpf_linMp_row`, `case4baOpf_linMq_row`, `case4baOpf_linG_row`.
- [`Duality.lean`](Papers/arxiv_2305_00400/Duality.lean): `conicPairInf`, `LinDistFlowOpf.lagrangian`, `LinDistFlowOpf.lagrangian_eq_dualObj_add`, `LinDistFlowOpf.dualObj_le_reducedObj`, `LinDistFlowOpf.dualOptVal_le_reducedOptVal`, `LinDistFlowOpf.dualOptVal_eq_reducedOptVal`, `LinDistFlowOpf.ReducedSlater.exists_isDualOptimal`, `LinDistFlowOpf.exists_isReducedOptimal_of_nonempty`, `LinDistFlowOpf.ReducedSlater.exists_isAssumption1Kkt`, `LinDistFlowOpf.IsAssumption1Kkt.reducedOptVal_eq_dualObj`, `LinDistFlowOpf.IsAssumption1Kkt.conic_term_eq_zero`, `LinDistFlowOpf.IsAssumption1Kkt.eq_zero_of_notMem_bindingBranches`.
- [`MarginalPricing.lean`](Papers/arxiv_2305_00400/MarginalPricing.lean): `LinDistFlowOpf.flowMarginalCost`, `LinDistFlowOpf.loadMarginalCost`, `LinDistFlowOpf.ReducedSlater.eventually_reducedSlater_branchLimit`, `LinDistFlowOpf.ReducedSlater.eventually_reducedSlater_loadDemand`, `LinDistFlowOpf.IsAssumption1Kkt.neg_mu_mem_subdifferential_branchLimit`, `LinDistFlowOpf.IsAssumption1Kkt.flowMarginalCost_eq`, `LinDistFlowOpf.reducedOptVal_antitone_branchLimit`, `LinDistFlowOpf.reducedObj_le_of_le_branchLimit`, `LinDistFlowOpf.IsAssumption1Kkt.congestedLoadCost_mem_subdifferential_loadDemand`, `LinDistFlowOpf.IsAssumption1Kkt.loadMarginalCost_eq_congestedLoadCost`, `LinDistFlowOpf.IsAssumption1Kkt.loadMarginalCost_eq_of_bindingBranches_empty`, `LinDistFlowOpf.loadMarginalCost_sub_abs_le_real`, `LinDistFlowOpf.loadMarginalCost_sub_abs_le_imag`, `LinDistFlowOpf.loadMarginalCost_sub_abs_le`, `LinDistFlowOpf.loadMarginalCost_sub_abs_le_of_reducedSlater`, `exists_joint_thm1_witness`.
- [`DualCounterexamples.lean`](Papers/arxiv_2305_00400/DualCounterexamples.lean): `LiteralReactiveStationarity`, `LinDistFlowOpf.LiteralDualFeasible`, `outStarDigraph`, `outStarNetwork`, `outStarGenLoadEquiv`, `outStarOpf`, `erratum_case4ba_dual_dim_mismatch`, `erratum_eqc2_tVec_fails_weak_duality`, `erratum_load_index_lt_n`, `erratum_case4ba_load_index_out_of_bounds`.
- [`PricingCounterexamples.lean`](Papers/arxiv_2305_00400/PricingCounterexamples.lean): `errataVoltageOpf`, `erratum_thm1_missing_lam_eq_counterexample`, `case4baKZeroOpf`, `erratum_thm1_K_strict_pos_counterexample`.

## Formalization Notes

During formalization of the compiled source `ISIECameraReady.tex` (`arXiv:2305.00400v1`, strictly before `\end{document}`), four statement-level mathematical discrepancies were identified on genuine radial-network LDF-OPF instances (`RadialNetwork` and `LinDistFlowOpf.ofBranchImpedances`). Each is witnessed by a compiling standard-Lean-axioms counterexample and resolved by a sharp repaired formulation in the main modules:

1. **Reactive stationarity in the conic dual (`Lemma 3`, `Eq. (5b)`, `ISIECameraReady.tex:303`, `arXiv:2305.00400v1`)**:
   Lemma 3 prints reactive stationarity as $\mathbf{M}_q^\top \boldsymbol{\lambda} + \boldsymbol{\beta}_{ub} - \boldsymbol{\beta}_{lb} - \sum_{i=1}^n \phi_i \mathbf{t}_i = 0$. In the augmented Lagrangian $\mathcal{L}$ (`ISIECameraReady.tex:320–326`), $\mathbf{q}_g \in \mathbb{R}^{n_g}$ couples with $-\sum_{i=1}^n \phi_i \mathbf{r}_i \in \mathbb{R}^{n_g}$ rather than $-\sum_{i=1}^n \phi_i \mathbf{t}_i \in \mathbb{R}^{2 n_l}$. Whenever $n_g \neq 2 n_l$ the dimensions do not match, and even when $n_g = 2 n_l$ under an explicit coordinate bijection $e : \mathcal{N}^g \simeq \mathcal{N}^l \sqcup \mathcal{N}^l$, substituting $\mathbf{t}_i \circ e$ for $\mathbf{r}_i$ violates weak duality under Slater's condition.
   - **Counterexamples**: `Papers.arxiv_2305_00400.erratum_case4ba_dual_dim_mismatch` (on `case4baNetwork`, $n_g = 1 \neq 4 = 2 n_l$) and `Papers.arxiv_2305_00400.erratum_eqc2_tVec_fails_weak_duality` (on the 4-bus out-star network `outStarNetwork` with `outStarGenLoadEquiv`, where Slater and primal optimality hold at objective `0` while a `LiteralDualFeasible` multiplier achieves dual objective `8 > 0`).
   - **Repair**: `Papers.arxiv_2305_00400.LinDistFlowOpf.DualFeasible` uses `∑ i : Fin n, Γ.phi i • (N.rVec i).ofLp`, under which both weak duality (`dualOptVal_le_reducedOptVal`) and unconditional strong duality (`dualOptVal_eq_reducedOptVal`) hold in `Duality.lean`.

2. **Implicit dual multiplier-projection equality in Theorem 1 (`Theorem 1`, `ISIECameraReady.tex:387–395`, `arXiv:2305.00400v1`)**:
   The proof of Theorem 1 (`ISIECameraReady.tex:398`) cancels the linear-constraint dual term $-\mathbf{G}^\top \boldsymbol{\lambda}^*$ when forming $C^{\mathrm{load}}_{\bar{\mathbf{f}}_1} - C^{\mathrm{load}}_{\bar{\mathbf{f}}_2}$, which requires $\mathbf{G}^\top \boldsymbol{\lambda}_1^* = \mathbf{G}^\top \boldsymbol{\lambda}_2^*$. Changing the branch limits from $\bar{\mathbf{f}}_1$ to $\bar{\mathbf{f}}_2$ can activate a different linear constraint (such as a nodal voltage bound) and shift $-\mathbf{G}^\top \boldsymbol{\lambda}^*$ by more than $K_{\bar{\mathbf{f}}_1} \sum_{j \in \mathcal{I}(\bar{\mathbf{f}}_1)} \lvert C^{\mathrm{flow}}_{\bar{\mathbf{f}}_1}(j) \rvert$.
   - **Counterexample**: `Papers.arxiv_2305_00400.erratum_thm1_missing_lam_eq_counterexample` on `errataVoltageOpf : LinDistFlowOpf case4baNetwork` (built via `ofBranchImpedances` with tight voltage ceiling $v_{\max}(2) = 1.012$) satisfies `ReducedSlater`, `IsAssumption1Kkt`, differentiability of `reducedOptVal`, nonempty binding set `{1}`, $K_{\bar{\mathbf{f}}_1} = \sqrt{2} > 0$, empty uncongested binding set, and $\sum_{j \in \{1\}} \lvert C^{\mathrm{flow}}_{\bar{\mathbf{f}}_1}(j) \rvert = 1 > 0$, yet the reactive load marginal price jumps by $2 > \sqrt{2}$.
   - **Repair**: `Papers.arxiv_2305_00400.LinDistFlowOpf.loadMarginalCost_sub_abs_le` and its companions in `MarginalPricing.lean` carry the explicit hypothesis `hG : P.linGᵀ *ᵥ Γ₁.lam = P.linGᵀ *ᵥ Γ₂.lam` (jointly witnessed on `case4baNetwork` by `Papers.arxiv_2305_00400.exists_joint_thm1_witness`).

3. **Strict positivity claim $K_{\bar{\mathbf{f}}_1} > 0$ in Theorem 1 (`Theorem 1`, `ISIECameraReady.tex:394`, `arXiv:2305.00400v1`)**:
   Theorem 1 asserts $K_{\bar{\mathbf{f}}_1} > 0$, whereas $\lVert \mathbf{s}_j \rVert_2 = \lVert \mathbf{t}_j \rVert_2 = \sqrt{\lvert \mathcal{H}_j \cap \mathcal{N}^l \rvert}$ vanishes whenever every binding branch $j \in \mathcal{I}(\bar{\mathbf{f}}_1)$ has no downstream load buses.
   - **Counterexample**: `Papers.arxiv_2305_00400.erratum_thm1_K_strict_pos_counterexample` on `case4baKZeroOpf : LinDistFlowOpf case4baNetwork` satisfies all hypotheses of the repaired Theorem 1 (including `hG`, binding set `{0}`, and flow marginal cost `-1`), yet `congestionBoundConst case4baNetwork {0} = 0`.
   - **Repair**: `Papers.arxiv_2305_00400.congestionBoundConst_nonneg` proves $0 \le K_{\bar{\mathbf{f}}_1}$ unconditionally, `Papers.arxiv_2305_00400.congestionBoundConst_pos_iff` characterizes strict positivity $0 < K_I \iff \exists j \in I,\, (\mathcal{H}_j \cap \mathcal{N}^l) \neq \emptyset$, and Theorem 1 holds with $K_{\bar{\mathbf{f}}_1} \ge 0$.

4. **Load-demand index range `for all i ∈ [n]` in Theorem 1 (`Theorem 1`, `ISIECameraReady.tex:394`, `arXiv:2305.00400v1`)**:
   Theorem 1 quantifies the real and reactive bounds over $i \in [n]$, whereas $\boldsymbol{\ell}, C^{\mathrm{load}}_{\bar{\mathbf{f}}} \in \mathbb{R}^{2 n_l}$ have dimension $2 n_l$ with $n_l < n$ whenever there is at least one generator bus ($n_g \ge 1$).
   - **Witnesses**: `Papers.arxiv_2305_00400.erratum_load_index_lt_n` (for every radial network with `Nonempty (GenBus N)`) and `Papers.arxiv_2305_00400.erratum_case4ba_load_index_out_of_bounds` (on `case4baNetwork`, $n_l = 2 < 3 = n$ and $2 n_l = 4 < 5 = n_l + n$).
   - **Repair**: `LoadDemand N` is indexed by `LoadBus N ⊕ LoadBus N` and all forms of Theorem 1 quantify over `l : LoadBus N`.

### Minor Notational Clarifications

The following minor typographical slips in `ISIECameraReady.tex` do not affect mathematical validity once read in context:

- **Line 134**: $\mathbf{f}^q$ is printed as $[\mathbf{f}^{\mathbf{p}}(1), \dots, \mathbf{f}^q(n)]$; the first entry is $\mathbf{f}^q(1)$.
- **Line 135**: The dimension of $\tilde{\mathbf{A}}$ is printed as $\mathbb{R}^{n \times n+1}$ for $\mathbb{R}^{n \times (n+1)}$.
- **Line 288**: The proof of `Lemma 2` refers to `Assumption 1` for $\mathbf{F} = \mathbf{A}^{-\top}$ where `Lemma 1` is intended.
- **Line 311**: The proof of `Lemma 3` refers to dual constraint `Eq. (5c)` when introducing the auxiliary-variable reformulation of primal constraint `Eq. (4c)`.
- **Line 325**: The norm in the augmented Lagrangian prints `\norm{y_i,z_i]^\top}_2` missing the opening bracket `[`.
- **Line 394**: $K_{\bar{\mathbf{f}}_1}$ places $(n_{nz}^{(j)})^{1/2}$ outside $\max_{j \in \mathcal{I}(\bar{\mathbf{f}}_1)}$; proof line 402 applies $(n_{nz}^{(j)})^{1/2}$ per branch $j$ inside the maximum, which `congestionBoundConst` matches.
- **Line 401**: Writes $| - \sum_{j \in \mathcal{I}(\bar{\mathbf{f}}_1)} \theta_j^* \mathbf{s}_j + \phi_j^* \mathbf{t}_j |$ without component indexing $(i)$ on $\mathbf{s}_j, \mathbf{t}_j$; `MarginalPricing.lean` establishes the bound directly componentwise for each load bus `l : LoadBus N`.
- **Lines 509 and 516**: Section IV commentary refers to `Lemma 1` (printed as "Theorem 1" due to a wrong label reference) where `Theorem 1` (bounding marginal prices) is intended.

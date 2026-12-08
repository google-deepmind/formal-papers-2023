# Risk-Adaptive Local Decision Rules (`arXiv:2310.09844`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Johannes O. Royset and Miguel A. Lejeune, *Risk-Adaptive Local Decision
Rules* (`arXiv:2310.09844v2`, source `RoysetLejeune_decisionrules_revision2a.tex`, submitted
2023-10-15, updated 2024-04-22).

## Formalization Notes

All references below refer to the compiled LaTeX source
`RoysetLejeune_decisionrules_revision2a.tex` (`arXiv:2310.09844v2`,
submitted 2023-10-15, updated 2024-04-22). Each note records a statement or proof step that requires a slight
strengthening or qualification beyond the verbatim hypotheses written in the preprint, together with
a compiling Lean 4 counterexample on genuine carriers in [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean) and the
repaired Lean 4 statement.

1. **Theorem 1, final sentence (`lines 303, 1273–1277`) — missing normalization `h(0, 0) = 0`**:
   - *Source discrepancy*: The final sentence of Theorem 1 states that if $\mathcal{F}$ and $\mathcal{G}$ contain their respective zero mappings and "$h(F, G) = 0$ only when $F$ and $G$ are constant mappings", then $F^\star$ and $G^\star$ are constant and $h(F^\star, G^\star) = 0$. The proof at line 1277 sets $F^{\star\star}(\xi) = F^\star(\bar\xi)$, $G^{\star\star}(\xi) = G^\star(\bar\xi)$ and asserts $0 = h(F^{\star\star}, G^{\star\star})$. However, translation invariance $h(F + a, G + b) = h(F, G)$ plus "$h(F, G) = 0$ only when $F, G$ constant" only gives the one-way implication $h(F, G) = 0 \implies F, G$ constant, not $h(0, 0) = 0$. For $h^\nu \equiv h \equiv 1$, all hypotheses of Theorem 1 (including $0 \in \mathcal{F}, \mathcal{G}$ and vacuously $h(F, G) = 0 \implies F, G$ constant) hold, while non-constant exact minimizers $(F^\star, G^\star)$ satisfy $h(F^\star, G^\star) = 1 \ne 0$.
   - *Counterexample*: `Papers.arxiv_2310_09844.erratum_thm_convergence_const_reg_counterexample` in [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean).
   - *Repaired formalization*: `Papers.arxiv_2310_09844.thm_convergence_const_reg` in [`LocalConsistency.lean`](Papers/arxiv_2310_09844/LocalConsistency.lean) adds `h (0, 0) = 0` alongside `0 ∈ Fset`, `0 ∈ Gset`, and `0 ≤ h (Fstar, Gstar)`.

2. **Corollary 1 (`lines 327–348`) — omitted $C$-interiority hypothesis and $G$-shift margin bound**:
   - *Source discrepancy*: Corollary 1 drops the Slater/interiority assumption `(e)` of Theorem 1 completely when $q = 0$, leaving $C$ merely closed. When $C$ has an isolated continuous slice (such as $C = (\{0\} \cup [1, 2]) \times \{0, 1\}$ or $C = (\{0\} \cup [1/2, 2]) \times \{0, 1\}$), sequences of training points $\xi^\nu(0) = -(\nu+5)^{-1}, \xi^\nu(1) = +(\nu+5)^{-1}$ can prevent shifted rules in $\mathcal{F}$ (either $\mathcal{F} = \{\xi + a\}$ with $h = 0$, or $\mathcal{F} = \{A\xi + a \mid A \in \{0, 1\}\}$ with $0 \in \mathcal{F}, 0 \in \mathcal{G}$ and $h(F, G) = \max(0, 1 - |A|)$) from achieving the isolated optimum at $(0, 0)$, so the limiting decision $(F^\star(\bar\xi), \mathbb{H}(G^\star(\bar\xi)))$ fails to minimize $(\mathrm{AP})(\bar\xi)$. Separately, the proof step at line 346 constructs $G(\xi) = \hat{G}^\nu(\xi) + \hat{G}^\nu(\xi^\nu(\hat\omega)) - \hat{G}^\nu(\bar\xi)$ and claims $G(\bar\xi) \in D_\epsilon(\delta)$, which fails when $\delta < \delta^\nu$ and $\hat{G}^\nu(\xi^\nu(\hat\omega)) = \delta^\nu$.
   - *Counterexamples*: `Papers.arxiv_2310_09844.erratum_cor_convergenceNoIneq_shift_counterexample`, `erratum_cor_convergenceNoIneq_zero_mem_counterexample`, and `erratum_cor_convergenceNoIneq_margin_shift_counterexample` in [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean).
   - *Repaired formalization*: `Papers.arxiv_2310_09844.cor_convergenceNoIneq` in [`LocalConsistency.lean`](Papers/arxiv_2310_09844/LocalConsistency.lean) supplies the $q = 0$ $C$-interiority hypothesis (`∀ x y, (x, y) ∈ C → x ∈ closure (interior {z | (z, y) ∈ C})`), `Continuous ψ₀`, and `ContinuousOn h (Fset ×ˢ Gset)` (along with `C ⊆ ℝ^n × {0, 1}^m`).

3. **Section 4 affine sign-constancy remark (`line 599`) — $< 2\epsilon$ guarantees constancy on training points, not on all $\Xi$**:
   - *Source discrepancy*: Following Theorem 3, the prose remarks that when $\mathcal{G}$ consists of $\kappa_\mathcal{G}$-Lipschitz affine mappings, relaxing $\kappa_\mathcal{G}\,\mathrm{diam}\,\Xi < \epsilon$ to $\kappa_\mathcal{G}\,\mathrm{diam}\,\Xi < 2\epsilon$ still forces each component $g_i^\nu(\xi)$ to keep a constant strict sign across all $\xi \in \Xi$. In fact, $\kappa_\mathcal{G}\,\mathrm{diam}\,\Xi < 2\epsilon$ precludes opposite-side margins $g_i^\nu(\xi^\nu(\omega_1)) \le -\epsilon$ and $g_i^\nu(\xi^\nu(\omega_2)) \ge \epsilon$ across training points, ensuring $\mathbb{H}(G^\nu(\xi^\nu(\omega)))$ is constant over $\omega \in \Omega$, but does not prevent $g_i^\nu(\xi)$ from crossing $0$ elsewhere in $\Xi$ (e.g., $\Xi = [0, 1]$, $\epsilon = 1$, $\delta^\nu = 2$, $\xi^0 = 0$, $G(\xi) = \frac{3}{2}\xi - 1$ satisfies $\kappa_\mathcal{G}\,\mathrm{diam}\,\Xi = \frac{3}{2} < 2$ and $G(0) = -1 \in D_1(2)$, yet $G(1) = \frac{1}{2} > 0$).
   - *Counterexample*: `Papers.arxiv_2310_09844.erratum_affine_two_eps_not_const_on_domain` in [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean).
   - *Repaired formalization*: `heaviside_const_on_domain_of_diam_lt_eps` (full-domain constancy under $\kappa_\mathcal{G}\,\mathrm{diam}\,\Xi < \epsilon$) and `heaviside_const_on_training_of_diam_lt_two_eps` (training-set constancy under $\kappa_\mathcal{G}\,\mathrm{diam}\,\Xi < 2\epsilon$) in [`NonasymptoticBounds.lean`](Papers/arxiv_2310_09844/NonasymptoticBounds.lean).

4. **Section 5.1 Decomposition Algorithm Step 1 (`lines 648, 673`) — lower bound $L^\nu \le m^\nu$ requires matching $\psi_k^\nu = \psi_k$ (or solving $(\mathrm{AP})^\nu$)**:
   - *Source discrepancy*: Step 1 (line 648) computes a lower bound $L^\nu(\omega)$ on the minimum value of $(\mathrm{AP})(\xi^\nu(\omega))$ (defined in line 103 with the exact functions $\psi_0, \dots, \psi_q$), sets $L^\nu = \mathcal{R}_0(L^\nu)$, and line 673 concludes that $L^\nu$ is a valid lower bound on the minimum value of $(\mathrm{TP})^\nu$. When $\psi_k^\nu \ne \psi_k$ (for instance $\psi_0 \equiv 1$ while $\psi_0^\nu \equiv 0$), $(\mathrm{AP})(\xi^\nu(\omega))$ can have a strictly higher optimal value than $(\mathrm{TP})^\nu$, giving $L^\nu > m^\nu$.
   - *Counterexample*: `Papers.arxiv_2310_09844.erratum_decom_step1_inexact_lower_bound` in [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean).
   - *Repaired formalization*: `Papers.arxiv_2310_09844.decom_step1_lower_bound` in [`DecompositionSearch.lean`](Papers/arxiv_2310_09844/DecompositionSearch.lean) states the valid lower bound for `actualMinVal C ψ₀ν ψν (ξ ω)` (matching $(\mathrm{AP})(\xi^\nu(\omega))$ whenever $\psi_k^\nu = \psi_k$).

## Source & Attribution

- **Title**: *Risk-Adaptive Local Decision Rules*
- **Author(s)**: Johannes O. Royset, Miguel A. Lejeune
- **Copyright**: Copyright © 2023 Johannes O. Royset, Miguel A. Lejeune (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09844 (`arXiv:2310.09844v2`); arXiv math.OC (2023, updated 2024-04-22)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axiom footprint**: Every theorem, lemma, proposition, and counterexample in this formalization is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no custom axioms.
- **Formalized mathematical scope**: Covers the formal mathematical development of Sections 1–5 and Supplementary Material Subsections 7.1–7.2:
  - Multivariate Heaviside map, margin sets $D_\epsilon(\delta)$, parameterized mixed-binary problems $\mathrm{(AP)}(\xi)$, training problems $\mathrm{(TP)}$ and $\mathrm{(TP)}^\nu$, affine decision rules, and the Rockafellar–Uryasev superquantile reformulation $\mathrm{(TP\text{-}super)}$.
  - Risk-measure properties (risk constancy, continuity of monetary risk measures on finite probability spaces, Rockafellar–Uryasev cash-translation equivariance from convexity and constancy, and standard examples: expectation, worst-case, superquantile / CVaR, quantile / VaR with non-convexity counterexample, mean-variance, and mean-standard-deviation with non-monotonicity counterexamples).
  - Solution recovery (Proposition 1 parts (a) and (b)) and exact equivalence between $\mathrm{(TP)}$ and $\mathrm{(TP\text{-}super)}$ under superquantile risk measures.
  - Asymptotic local consistency via $\Gamma$-convergence (`TauCeti.TendstoGamma`): Theorem 1 (including amended constant-mapping regularization), Corollary 1 (repaired), and Corollary 2 (limiting upper bound).
  - Nonasymptotic analysis: uniform lower bound (Theorem 2), MDR and AMDR suboptimality guarantees (Theorem 3 parts (i)–(iii)), Lipschitz sign-constancy regimes ($<\epsilon$ on $\Xi$ and $<2\epsilon$ on training points), and a concrete joint intended-domain witness.
  - Decomposition algorithm (Section 5.1 Steps 1–3: valid lower bound, Step 2 linear-independence separation and minimizer attainment, Step 3 feasibility and upper bound), search-theory models $\mathrm{(SP2)}(\xi)$ and $\mathrm{(SP1)}(\xi)$ on the $9\times 9$ grid, exact exponential linearization and $[0, 1]$ relaxation equivalence via strict convexity, training instances $\mathrm{(EW\text{-}SP2)}^\nu$, $\mathrm{(WW\text{-}SP2)}^\nu$, and $\mathrm{(\beta\text{-}SP1)}^\nu$, and the $\sqrt{I}$-Lipschitz bound.
  - Four minor statement clarifications from the compiled source are documented with compiling counterexamples and amended statements in `## Formalization Notes` and [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean).
- **Out of scope**: Empirical solver runs (Gurobi timings), random Uniform/Beta scenario generation, and reported numerical test tables/plots in Sections 5.2–5.3 and Subsection 7.3 (Tables 1–8 and Figure 1).

## Module Map

| Module | Sections | Main Declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2310_09844/Defs.lean) | §§1–2.1 | `heaviside`, `binaryVecSet`, `marginSet`, `heaviside_mem_marginSet_iff`, `IsActualFeasible`, `actualPhi`, `actualMinVal`, `IsActualTauMinimizer`, `affineRule`, `affineContRule` |
| [`TrainingProblems.lean`](Papers/arxiv_2310_09844/TrainingProblems.lean) | §§2.1, 3 | `IsTpFeasible`, `tpObj`, `IsTpMinimizer`, `tpContObj`, `IsTpContFeasible`, `tpContPhi`, `tpContMinVal`, `IsTpContTauMinimizer`, `tpSuperObj`, `IsTpSuperFeasible` |
| [`RiskMeasures.lean`](Papers/arxiv_2310_09844/RiskMeasures.lean) | §§2–4 | `IsRiskConstancy`, `IsRealRiskConstancy`, `lipschitzWith_of_isMonetaryRiskMeasure`, `map_add_smul_of_convexOn_constancy`, `expectationRisk`, `worstCaseRisk`, `isCoherentRiskMeasure_finCVaR`, `isMonetaryRiskMeasure_finVaR`, `not_isConvexRiskMeasure_finVaR_fin3`, `meanVarianceRisk`, `not_monotone_meanVarianceRisk`, `meanStdRisk`, `not_monotone_meanStdRisk` |
| [`Recovery.lean`](Papers/arxiv_2310_09844/Recovery.lean) | §§2, 7.1 | `prop_recovery_a`, `prop_recovery_b`, `finCVaR_le_rockafellarUryasevObj`, `tpSuper_to_tp`, `tp_to_tpSuper`, `tpSuper_minimizer_to_tp`, `tp_minimizer_to_tpSuper`, `exists_nonvacuous_recovery_and_tpSuper` |
| [`LocalConsistency.lean`](Papers/arxiv_2310_09844/LocalConsistency.lean) | §§3, 7.1 | `tendsto_eval_of_tendsto`, `mem_marginSet_of_tendsto`, `tpLimitPhi`, `liminf_le_tpContPhi`, `cor_convergence`, `tendstoGamma_tpContPhi`, `thm_convergence`, `thm_convergence_const_reg`, `cor_convergenceNoIneq` |
| [`NonasymptoticBounds.lean`](Papers/arxiv_2310_09844/NonasymptoticBounds.lean) | §4 | `thm_lower`, `mdrOmega`, `mdrDecision`, `amdrOmega`, `amdrRule`, `thm_error_i`, `thm_error_ii`, `thm_error_iii`, `heaviside_const_on_domain_of_diam_lt_eps`, `heaviside_const_on_training_of_diam_lt_two_eps`, `exists_nonvacuous_error_bounds_witness` |
| [`DecompositionSearch.lean`](Papers/arxiv_2310_09844/DecompositionSearch.lean) | §§5, 5.1, 5.3, 7.2 | `decom_step2_argmin_exists`, `decom_step2_exists_of_linearIndependent`, `decom_step1_lower_bound`, `decom_step3_feasible_upper_bound`, `gridNeighbors`, `IsSpPath`, `IsSp2Feasible`, `IsSp1Feasible`, `exp_neg_mul_linearize`, `exp_neg_mul_le_sum_relaxation`, `sum_relaxation_eq_iff_binary_of_ne_zero`, `sp2_linearized_iff`, `sp2_relaxation_eq`, `ewSp2_iff_tpCont`, `wwSp2_iff_tpCont`, `exists_wwSp2Feasible_and_obj_eq`, `betaSp1_iff_tpCont`, `betaSp1_iff_tpSuper`, `sp_nonDetectProb_lipschitz` |
| [`Errata.lean`](Papers/arxiv_2310_09844/Errata.lean) | §§3, 4, 5.1 | `erratum_thm_convergence_const_reg_counterexample`, `erratum_cor_convergenceNoIneq_shift_counterexample`, `erratum_cor_convergenceNoIneq_zero_mem_counterexample`, `erratum_cor_convergenceNoIneq_margin_shift_counterexample`, `erratum_affine_two_eps_not_const_on_domain`, `erratum_decom_step1_inexact_lower_bound` |
| [`Papers/arxiv_2310_09844/`](Papers/arxiv_2310_09844/) | All | Root aggregator exporting all submodules of `Papers.arxiv_2310_09844` |

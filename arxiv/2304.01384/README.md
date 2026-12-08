# Formalization of *Large Deviations for Empirical Measures of Self-Interacting Markov Chains* (`arXiv:2304.01384v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete, `sorry`-free Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the large deviation principle for empirical measures of finite-state self-interacting Markov chains (SIMCs), covering the main theorem (**Theorem 2.6**), both Laplace bounds (**Theorems 4.1 & 5.1**), rate-function goodness (**Proposition 7.1**), and all worked examples (**Example 2.9** and **Section 8, Examples 1–5**).

## Source & Attribution

- **Title**: *Large deviations for empirical measures of self-interacting Markov chains*
- **Author(s)**: Amarjit Budhiraja, Adam Waterbury, Pavlos Zoubouloglou
- **Copyright**: Copyright © 2023 Amarjit Budhiraja, Adam Waterbury, Pavlos Zoubouloglou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01384v3 (`arXiv:2304.01384v3`); DOI: https://doi.org/10.1016/j.spa.2025.104640; Stochastic Processes and their Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Carriers

- **Canonical carriers**: State spaces are modeled as finite nonempty discrete Borel spaces `S`; probability distributions as `MeasureTheory.ProbabilityMeasure S`; transition matrices as `Matrix S S ℝ` with `ProbabilityTheory.IsStochasticMatrix` and `Matrix.IsIrreducible`; relative entropies as `InformationTheory.klDiv`; empirical measures as `TauCeti.Probability.empiricalMeasure`; continuous paths as `C(ℝ≥0, ProbabilityMeasure S)`; discounted occupational random measures as `MeasureTheory.LocallyFiniteMeasure`; and large deviation / Laplace principles via `TauCeti.Probability.{HasLDP,IsGoodRateFunction,contractedRate}` and `ProbabilityTheory.{HasLaplaceUpperBound,HasLaplaceLowerBound,HasLaplacePrinciple}`.

## Formalization Notes

Three localized discrepancies in `main.tex` (`arXiv:2304.01384v3`, DOI `10.1016/j.spa.2025.104640`) have been verified in Lean 4 under standard Lean axioms and paired with sharp repaired statements and full downstream proofs:

1. **Remark 2.4(1) (`main.tex`, lines 283–284) — Lipschitz constant under affine linearity**:
   - *Source claim*: Under Assumption 2.3(1) (Linearity), Remark 2.4(1) states that Assumption 2.2 (Lipschitz Continuity) holds with $L_G = 1$, where Assumption 2.2 sums $|G(m)_{x, y} - G(\tilde m)_{x, y}|$ over both $x, y \in \Delta^o$.
   - *Observation & counterexample*: Each row $x$ independently contributes at most $\|m - \tilde m\|_1$, giving the sharp universal constant $L_G = |\Delta^o| = d$ (`IsKernelAffine.hasKernelLipschitz_card` and `IsKernelAffine.isKernelLipschitz` in `Defs.lean`). On $S = \mathrm{Fin}\, 2$ with `counterexampleKernel` (satisfying all hypotheses of Assumption 2.3), `not_hasKernelLipschitz_one_counterexampleKernel` (`Defs.lean`) establishes $\sum_{x, y \in \mathrm{Fin}\, 2} |G(\delta_0)_{x, y} - G(\delta_1)_{x, y}| = 3 > 2 = 1 \cdot \|\delta_0 - \delta_1\|_1$.

2. **Section 8, Example 3 (`main.tex`, lines 2768–2770) — Block-decay inequality for empirical nondegeneracy**:
   - *Source claim*: For the state-independent reinforced urn $G(m)_{x, y} = (m M)_y$ driven by an irreducible stochastic matrix $M$ of size $d = |\Delta^o|$ with $\alpha \doteq \inf_{x, y} \sum_{k=1}^d M^k(x, y) > 0$, the proof of Assumption 2.3(4) asserts $P(L^{k(d+1)}(x) = 0) \le (1 - \alpha) P(L^{kd}(x) = 0)$.
   - *Observation & counterexample*: For the deterministic $3$-cycle `cycle3Matrix` on $\mathrm{Fin}\, 3$ started at $x_0 = 0$, we have $d = 3$ and $\alpha = 1$, while at $k = 1$ and $x = 2$, `not_block_decay_cycle3Matrix` (`Examples.lean`) proves $(1 - \alpha) P(L^3(2) = 0) = 0 < 1/6 = P(L^4(2) = 0)$. Assumption 2.3(4) (`hasEmpiricalNondegeneracy_stateIndepUrnKernel`) and the full LDP (`example3_stateIndepUrn_ldp` in `MainLDP.lean`) hold unconditionally via graph-distance induction along irreducibility paths of $M$ and divergence of $\sum_n (n + 1)^{-1}$.

3. **Section 6.1 (`main.tex`, lines 1826–1881) & Section 6.3 (`main.tex`, line 2505) — Block-entry control support constraint**:
   - *Source claim*: At block-entry step $k = m^n_l$ of the Section 6.1 controlled construction, the controlled transition kernel is specified as the state-independent marginal $\bar\mu^{n, m^n_l}(e_y) \doteq \beta^l_{(1)}(y)$ with finite KL cost bounded by $|\log(\delta_1 / 2)|$ (Section 6.3, `main.tex`, line 2505).
   - *Observation & counterexample*: Whenever the adjacency matrix $A$ has a zero entry (such as any nontrivial directed cycle), assigning the strictly positive marginal $\beta^l_{(1)}$ assigns positive mass to transitions $(x, y) \notin A_+$, yielding infinite KL cost (`not_isSupportFeedbackPolicy_blockEntry_const` and `klDiv_blockEntry_const_eq_top` in `ControlledConstructionHelpers.lean` for `cycle3Matrix` from `Examples.lean`). Using the state-dependent block transition kernel `p.sub.blockTrans j` at block entry (`constructedFeedbackPolicy` in `ControlledConstruction.lean`) preserves `IsSupportFeedbackPolicy`, satisfies `(stepKLCost p n k ω).toReal ≤ |Real.log p.δ₁| ≤ |Real.log (p.δ₁ / 2)|` (`stepKLCost_pointwise_bounds` and `abs_log_delta1_le_half` in `ControlledCostHelpers.lean`), and completes the proof of Theorem 5.1 (`hasLaplaceLowerBound_simc`) and Theorem 2.6 (`simc_ldp`).

## Section-to-Module Mapping

| Paper Section / Result | Lean 4 Module(s) | Key Public Declarations |
| --- | --- | --- |
| Harmonic time grid, Lemma 4.2, Euler–Mascheroni bounds | `HarmonicTimeGrid.lean` | `harmonicTime`, `stepIndex`, `stepWeight`, `abs_stepWeight_div_sub_exp_neg_le`, `tendsto_stepIndex_div_exp_neg` |
| Harmonic interpolation & Cesàro summation by parts | `HarmonicInterpolation.lean` | `harmonicInterp`, `harmonicTimeRev`, `cesaroShiftAvg`, `sum_inv_smul_eq_cesaroShiftAvg`, `sum_Ico_inv_smul_succ_eq_cesaroShiftAvg` |
| Section 2 model, Assumptions 2.2–2.3, Remark 2.4(1) | `Defs.lean` | `IsSelfInteractingChain`, `simcCanonicalLaw`, `IsKernelLipschitz`, `IsCompatibleAdjacency`, `IsKernelAffine`, `HasCommunicationStructure`, `HasPositiveFixedPoint`, `HasEmpiricalNondegeneracy`, `IsRegularSelfInteractingModel`, `IsKernelAffine.hasKernelLipschitz_card`, `not_hasKernelLipschitz_one_counterexampleKernel` |
| Section 2 rate functions `I` and `Ĩ`, Remark 2.7 | `RateFunction.lean` | `IsAdmissibleRateControl`, `rateControlCost`, `simcRate`, `staticRate`, `simcRate_le_staticRate` |
| Section 3 stochastic control & variational formula (Proposition 3.1) | `StochasticControl.lean` | `FeedbackPolicy`, `feedbackCanonicalLaw`, `isAdaptedControlledChain_feedbackCanonicalLaw`, `scaledNegLogLaplace_le_of_isAdaptedControlledChain` |
| Section 3 discounted random measures & chain rule (Lemma 3.2, Proposition 3.3) | `ControlledMeasures.lean` | `probHarmonicInterp`, `controlledRevLambda`, `controlledGamma`, `controlledBeta`, `controlledTheta`, `klDiv_controlledBeta_controlledTheta`, `scaledNegLogLaplace_eq_iInf_controlledMeasures` |
| Section 4.1 Lemma 4.3 (tightness) & Lemma 4.4 setup | `ControlledTightness.lean`, `LaplaceUpperBoundHelpers.lean`, `LaplaceUpperBoundMartingale.lean`, `LaplaceUpperBoundTheta.lean`, `LaplaceUpperBound.lean` | `isTightMeasureSet_controlledTupleLaw`, `WeakLimitCharacterization`, `ae_weakLimitCharacterization`, `ae_weakLimitCharacterization_unitCoord` |
| Section 4.2 **Theorem 4.1** (Laplace upper bound) | `LaplaceUpperBoundTheorem.lean` | `hasLaplaceUpperBound_simc`, `hasLaplaceUpperBound_simc_add_one`, `laplaceUpperBound_simc_apply` |
| Section 5 near-optimal control (Lemmas 5.2–5.4) | `NearOptimalPath.lean`, `IntervalAverageEstimates.lean`, `NearOptimalMollified.lean`, `NearOptimalControl.lean` | `exists_nearOptimal_admissibleControl`, `exists_nondegenerate_timeReversed_control`, `PiecewiseConstantNearOptimalControl`, `exists_piecewiseConstant_nearOptimal_control` |
| Section 7 compactness of sublevel sets of `I` (Proposition 7.1) | `LevelSetCompactness.lean` | `isCompact_sublevel_simcRate`, `lowerSemicontinuous_simcRate`, `isGoodRateFunction_simcRate` |
| Section 2 Remark 2.4(4)–(5), Example 2.9, Appendix Lemmas A.1–A.2 | `AuxiliaryAndRemarks.lean` | `exists_ergodic_family_thresholds_hasLaw`, `exists_empirical_positivity_stopping_bound`, `hasEmpiricalNondegeneracy_of_ae_tendsto_empiricalMeasure`, `hasPositiveFixedPoint_of_forall_isIrreducible`, `isRegularSelfInteractingModel_qsdSimcKernel` |
| Section 8 Examples 1–5 & 3-cycle counterexample | `Examples.lean` | `simcRate_constSimcKernel_eq_staticRate`, `isRegularSelfInteractingModel_polyaUrnKernel`, `isRegularSelfInteractingModel_stateIndepUrnKernel`, `not_block_decay_cycle3Matrix`, `isRegularSelfInteractingModel_genQsdKernel`, `isRegularSelfInteractingModel_personalizedPageRankKernel`, `isRegularSelfInteractingModel_edgeReinforcedKernel`, `edgeFirstVertexMap_empiricalMeasure` |
| Section 6.1 controlled process construction & block-entry counterexample | `ControlledConstructionHelpers.lean`, `ControlledConstruction.lean` | `not_isSupportFeedbackPolicy_blockEntry_const`, `klDiv_blockEntry_const_eq_top`, `ControlledConstructionParams`, `constructedFeedbackPolicy`, `constructedLaw`, `prob_not_goodEvent_le`, `expected_window_l1Dist_goodEvent_le` |
| Section 6.2 Lemmas 6.5–6.7, Corollary 6.8 (process convergence) | `ControlledProcessConvergence.lean` | `controlledMacroPath`, `prob_controlledMacroPath_zero_ge_le`, `prob_sup_l1Dist_firstBlock_le`, `prob_sup_l1Dist_rec_step`, `prob_sup_l1Dist_Icc_T_le`, `expected_sup_l1Dist_Icc_T_le` |
| Section 6.3–6.4 **Lemma 6.9** & **Theorem 5.1** (Laplace lower bound) | `ControlledCostHelpers.lean`, `ControlledCostConvergence.lean` | `stepKLCost_pointwise_bounds`, `expected_controlCost_le_nonasymptotic`, `limsup_expected_controlCost_le`, `hasLaplaceLowerBound_simc`, `hasLaplaceLowerBound_simc_add_one`, `laplaceLowerBound_simc_apply` |
| **Theorem 2.6** (Full LDP), Example 2.9, Section 8 Examples 1–5 LDPs | `MainLDP.lean` | `simc_ldp_upperBound`, `simc_ldp`, `simc_ldp_add_one`, `simc_laplacePrinciple`, `simc_laplacePrinciple_add_one`, `example25_qsd_ldp`, `example1_markov_ldp`, `example2_polyaUrn_ldp`, `example3_stateIndepUrn_ldp`, `example4_genQsd_ldp`, `example4_personalizedPageRank_ldp`, `example5_edgeReinforced_edge_ldp`, `example5_edgeReinforced_vertex_ldp` |
| Public umbrella export | `Papers/arxiv_2304_01384/` | Exports all 25 modules under `Papers.arxiv_2304_01384` |

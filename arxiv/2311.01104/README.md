# On the Convergence of Projected Policy Gradient for Any Constant Step Sizes

> This formalization is of v6 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On the Convergence of Projected Policy Gradient for Any Constant Step Sizes* by Jiacai Liu, Wenye Li, Dachao Lin, Ke Wei, and Zhihua Zhang (`arXiv:2311.01104v6`).

## Formalization Notes

**Paper**: Jiacai Liu, Wenye Li, Dachao Lin, Ke Wei, and Zhihua Zhang, *"On the Convergence of Projected Policy Gradient for Any Constant Step Sizes"*, `arXiv:2311.01104v6` (`https://arxiv.org/abs/2311.01104`).

None.

## Source & Attribution

- **Title**: *On the Convergence of Projected Policy Gradient for Any Constant Step Sizes*
- **Author(s)**: Jiacai Liu, Wenye Li, Dachao Lin, Ke Wei, Zhihua Zhang
- **Copyright**: Copyright © 2023 Jiacai Liu, Wenye Li, Dachao Lin, Ke Wei, Zhihua Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01104 (`arXiv:2311.01104v6`, formalized version `arXiv:2311.01104v6`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, theorems, corollaries, and numbered remarks in `arXiv:2311.01104v6` (Sections 1–5) are formalized in `namespace Papers.arxiv_2311_01104` and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms, megatheorems, or conditional conjecture hypotheses.

Every result is stated directly on shared canonical carriers:
- Finite discounted tabular Markov decision processes (`S → A → PMF S`), Bellman operators, value functions, greedy policies, and discounted state occupancy measures from `PaperLib.Probability.Decision.MarkovDecisionProcess.Basic` and `PaperLib.Probability.Decision.MarkovDecisionProcess.LinearProgramming`.
- Probability mass functions (`PMF`) and finite probability distributions from `PaperLib.Probability.ProbabilityMassFunction.Basic` and `TauCeti.Probability.ProbabilityMassFunction.Finite`.
- Euclidean probability simplex projection (`Optimization.stdSimplex`, `Optimization.projSimplex`), quadratic descent recurrences (`Optimization.quad_descent_le_universal`), and convex normal cones (`VariationalAnalysis.convexNormalCone`) from `PaperLib.Optimization.FirstOrder.SemismoothSimplex`, `PaperLib.Optimization.FirstOrder.DescentRecurrence`, and `PaperLib.Optimization.VariationalAnalysis.HilbertClarke`.

## Module Map

| Module | Sections | Summary of Main Results |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_01104/Basic.lean` | §1, §2.1 | Discounted MDP state/action values (`stateVal`, `optStateVal`, `actionVal`, `optActionVal`), advantage functions (`advantage`, `optAdvantage`), weighted objectives (`weightedVal`), normalized discounted visitation distributions (`stateVisitation`, lower bound `stateVisitation_ge`), optimal action sets (`optActions`, `policyOptActions`), non-optimal mass (`nonOptProb`), optimal advantage gap (`optAdvantageGap`), Lemmas 2.1–2.2 (`stateVal_mem_Icc`, `actionVal_mem_Icc`, `advantage_mem_Icc`, `norm_optActionVal_sub_actionVal_le`, `norm_optAdvantage_sub_advantage_le`, `norm_optStateVal_sub_stateVal_le_div`), Lemma 2.3 (`weightedVal_sub_weightedVal_eq_visitation`), and Lemmas 2.4–2.5 (`weightedVal_opt_sub_le_visitation_nonOptProb`, `sum_mul_nonOptProb_le_weightedVal_opt_sub_div`). |
| `Papers/arxiv_2311_01104/SimplexUpdate.lean` | §1, §2.2, §2.3 | Simplex projection on `PMF A` (`projSimplexPMF`), Lemma 2.6 (`exists_projSimplexPMF_eq_max_add`), Remark 2.1 (`projSimplexPMF_add_const`), Lemma 2.7 (`projSimplexPMF_eq_zero_on_iff_gap`), directional policy gradient formula (`mixPolicy`, `hasDerivWithinAt_weightedVal_mixPolicy`), prototype update (`prototypeStep`, `prototypeUpdate`), PPG and PQA iterates (`ppgStep`, `ppgSeq`, `pqaStep`, `pqaSeq`), active support sets (`supportSet`), Lemmas 2.8–2.10 (`supportSet_trichotomy`, `supportSet_anti`, `advantage_ge_max_sub_of_mem_supportSet`), and one-step value monotonicity (`stateVal_le_stateVal_prototypeUpdate`, `actionVal_le_actionVal_prototypeUpdate`). |
| `Papers/arxiv_2311_01104/SublinearConvergence.lean` | §3 | One-step state-wise improvement function (`improvementFn`), Lemma 3.1 (`improvementFn_eq`, `improvementFn_eq_sdiff`), Theorem 3.2 (`improvementFn_ge`), supremum visitation ratio (`visitationRatioSup`), Theorem 3.3 (`ppgSeq_sublinear_convergence`, `ppgSeq_sublinear_convergence_of_pos`, `ppgSeq_sublinear_convergence_init`), and Remark 3.1 step-size specializations (`ppgSeq_sublinear_smoothness_step`, `ppgSeq_sublinear_large_step`). |
| `Papers/arxiv_2311_01104/FiniteTimeOptimality.lean` | §4.1 | Advantage estimation error (`advantageError`), Lemma 4.1 (`isOptimalPolicy_prototypeUpdate_of_nonOptProb_add_err_le`), Lemma 4.2 (`isOptimalPolicy_prototypeUpdate_of_norm_val_le`), Theorem 4.3 (`ppgFiniteTimeBound`, `isOptimalPolicy_ppgSeq_of_ge`), self-contained PQA sublinear convergence (`pqaSeq_sublinear_convergence`), and Theorem 4.4 (`pqaFiniteTimeBound`, `isOptimalPolicy_pqaSeq_of_ge`). |
| `Papers/arxiv_2311_01104/FiniteTimeDiscussions.lean` | §4.1.1, §4.1.2 | Normal-cone characterization on `Optimization.stdSimplex` (`prototypeStep_mem_convexNormalCone`, `mem_convexNormalCone_stdSimplex_iff`, `isOptimalPolicy_of_normalCone_gap`, `norm_sq_prototypeUpdate_sub_le_weightedVal`, `isOptimalPolicy_prototypeUpdate_of_normalCone_cond`) and homotopic PQA step-size lower-bound analysis on two-action bandits (`homotopicPQAStep`, `banditReward`, `isOptimalPolicy_homotopicPQAStep_bandit_iff`). |
| `Papers/arxiv_2311_01104/FiniteTimePIVI.lean` | §4.2 | Lemma 4.5 (`greedyActions_subset_optActions_of_norm_le`, `isOptimalPolicy_of_greedy_of_norm_le`), Policy Iteration and Theorem 4.6 (`IsPolicyIterationStep`, `IsPolicyIterationSeq`, `greedyPolicyIterationSeq`, `piFiniteTimeBound`, `isOptimalPolicy_of_isPolicyIterationSeq`), and Value Iteration and Theorem 4.7 (`valueIterationSeq`, `viFiniteTimeBound`, `isOptimalPolicy_of_valueIterationSeq`). |
| `Papers/arxiv_2311_01104/LinearAndPI.lean` | §5 | Theorem 5.1 (`prototypeSeq_linear_convergence`), Proposition 5.2 (`ppgSeq_linear_convergence`), Remark 5.1 (`ppgIncreasingFiniteTimeBound`, `isOptimalPolicy_ppgSeq_increasing_of_ge`), policy advantage gap and PI threshold (`policyAdvantageGap`, `piThreshold`), Theorem 5.3 (`isPolicyIterationStep_prototypeUpdate_of_ge`, `isPolicyIterationStep_prototypeUpdate_of_gt`), Corollaries 5.4 and 5.5 (`isPolicyIterationStep_ppgSeq_of_ge`, `isPolicyIterationStep_pqaSeq_of_ge`), and joint non-vacuity witness (`exists_fin_two_joint_mdp_witness`). |
| `Papers/arxiv_2311_01104/` | Umbrella | Re-exports all seven modules above. |

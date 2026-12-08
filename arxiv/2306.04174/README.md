# End-to-End Learning for Stochastic Optimization: A Bayesian Perspective (`arXiv:2306.04174v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *End-to-End Learning for Stochastic Optimization: A Bayesian Perspective*
- **Author(s)**: Yves Rychener, Daniel Kuhn, Tobias Sutter
- **Copyright**: Copyright © 2023 Yves Rychener, Daniel Kuhn, Tobias Sutter (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04174 (`arXiv:2306.04174v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This formalization covers every compiled mathematical definition, remark, assumption, algorithm recursion, lemma, proposition, theorem, corollary, and analytical example in `main.tex` (`arXiv:2306.04174v2`, staged on 2023-06-07). All declarations live in `namespace Papers.arxiv_2306_04174` under `Papers/arxiv_2306_04174/`.

Empirical neural-network training experiments and simulation plots in Sections 4.2.2, 4.3.1, 5.1, 5.2, and Appendix C are outside theorem scope, while the underlying analytical decision models (Normal–Normal conjugate posterior and MMSE shrinkage formula, noisy measurement posterior limit, Economic Dispatch loss convexity and Lipschitz continuity, and Newsvendor loss convexity and conditional expectation identity) are formalized in `DecisionModels.lean`.

## Module Map

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2306_04174/` | Public umbrella re-exporting all paper modules. |
| `Papers/arxiv_2306_04174/Defs.lean` | Bayesian, ERM, and DRO objectives; Assumption 4.2 smoothness predicates (`IsBoundedLoss`, `IsSmoothLoss`, `IsSmoothDecisionMap`); chain-rule gradients and $L$-smoothness bounds; explicit SGD recursions for Algorithms 1–3. |
| `Papers/arxiv_2306_04174/Approximation.lean` | Proposition 3.1 (supremum and $L^q$ universal approximation of $m = p \circ f$); Corollary 3.2 (expected-loss universal approximation on bounded measurable domains without compactness or uniform loss boundedness, on closures of bounded domains, on compact domains, and on unbounded measurable domains with bounded losses); noncompact uniform-step counterexample (`cor_universal_approx_loss_noncompact_uniform_step_counterexample`); intended-domain witnesses. |
| `Papers/arxiv_2306_04174/BayesianTraining.lean` | Section 2 interchangeability equivalence between static and posterior problems; Remarks 2.1 and 4.1 (generalized datasets, pointwise-to-measurable conditional-expectation upgrade, unbiasedness, $O(1/\sqrt{K})$ convergence rate, non-Dirac witness); Theorem 4.3 (Algorithm 1 unbiased gradients, $O(1/\sqrt{K})$ convergence rate, Markov inequality, convergence in probability); decomposability equivalence; Proposition 4.4 (finite observation spaces). |
| `Papers/arxiv_2306_04174/ErmTraining.lean` | Lemma B.1 (equivalence of ERM and static ERM problems); Theorem 4.5 (Algorithm 2 unbiased gradients, $O(1/\sqrt{K})$ convergence rate, Markov inequality, convergence in probability). |
| `Papers/arxiv_2306_04174/DroTraining.lean` | Lemma B.2 (equivalence of DRO and static DRO problems); Theorem 4.6 (Algorithm 3 Danskin envelope differentiation and unbiased stochastic gradients); non-uniqueness sharpness counterexample; two-dimensional intended-domain witness. |
| `Papers/arxiv_2306_04174/GradientProjection.lean` | Section 4.4 and Figure 4 Euclidean unit-ball projection layer: boundary non-differentiability, radial perpendicularity of exterior gradients, exterior trapping of Algorithm 1 iterates, spurious local-minimum ray $\{(0, t) : t > 1\}$, unstable stationary south anti-ray $\{(0, -t) : t > 1\}$, exterior convergence to $\{(0, t) : t > 1\}$, and global convergence from the interior. |
| `Papers/arxiv_2306_04174/DecisionModels.lean` | Analytical models from Section 2, Section 4.2.2, Section 5, and Appendix C (Normal–Normal conjugate posterior and MMSE optimality, noisy measurement model, Economic Dispatch and Newsvendor losses) and two-dimensional joint non-vacuity witnesses for Theorems 4.3 and 4.5. |

## Paper-to-Lean Correspondence

| Paper Reference (`arXiv:2306.04174`) | Lean Declaration(s) in `Papers.arxiv_2306_04174` |
| --- | --- |
| Section 2, Eq. (SP) & (SP-static) interchangeability | `interchangeability_sp_static`, `interchangeability_sp_static_univ`, `exists_measurable_posterior_bayes_action_of_isCompact`, `sInf_staticExpectedLoss_eq_integral_sInf_posterior`, `interchangeability_null_set_sharpness` |
| Remarks 2.1 & 4.1 (Generalized Data Sets) | `diracProbMeasure`, `dirac_generalizedExpectedLoss_eq`, `dirac_condExp_generalizedExpectedLoss_ae_eq`, `condExp_generalizedExpectedLoss_comp_ae_eq`, `integral_generalizedExpectedLoss_eq_parametric`, `integral_generalizedExpectedLoss_eq_parametric_of_pointwise`, `remark_generalized_grad_unbiased`, `remark_generalized_grad_unbiased_of_pointwise`, `alg1GenIterate`, `alg1GenGrad`, `thm_equivalence_algo_1_generalized_rate`, `remark_generalized_non_dirac_witness` |
| Proposition 3.1 (`prop:universal_approximation`) | `prop_universal_approximation_pointwise`, `prop_universal_approximation_sup_on`, `prop_universal_approximation_sup`, `prop_universal_approximation_Lp` |
| Corollary 3.2 (`cor:universal-approx-loss`) | `cor_universal_approx_loss_of_isBounded`, `cor_universal_approx_loss_of_isBounded_closure`, `cor_universal_approx_loss_of_isCompact`, `cor_universal_approx_loss_of_measurable_boundedLoss`, `cor_universal_approx_loss_upper_bounds`, `cor_universal_approx_loss_noncompact_uniform_step_counterexample` |
| Algorithm 1 (`algo:training`) & Assumption 4.2 (`ass:smoothness`) | `IsBoundedLoss`, `IsSmoothLoss`, `IsSmoothDecisionMap`, `alg1Iterate`, `alg1Grad` |
| Theorem 4.3 (`thm:equivalence:algo:1`) | `thm_equivalence_algo_1_part_i`, `thm_equivalence_algo_1_part_i_comap`, `thm_equivalence_algo_1_part_ii_rate`, `thm_equivalence_algo_1_part_ii_isBigO`, `thm_equivalence_algo_1_markov_bound`, `thm_equivalence_algo_1_tendsto_prob_zero`, `parametric_eq_static_of_contains_minimizer`, `decomposable_contains_bounded_measurable`, `decomposable_parametric_eq_static_of_isCompact` |
| Proposition 4.4 (`prop:bayesian-discrete`) | `prop_bayesian_discrete_equiv`, `prop_bayesian_discrete_posterior_iff`, `prop_bayesian_discrete_fin_real` |
| Section 4.2.2 & Appendix C.1 (MMSE) | `normalPosteriorMean`, `normalPosteriorVar`, `gaussianPDFReal_commonParent_marginal_eq`, `isMinOn_gaussianPosterior_sq_loss_iff`, `mmseExperiment_posteriorMean_eq`, `mmseExperiment_posteriorVar_eq`, `mmseExperiment_shrinkage_towards_two`, `ermMean_unbiased_gaussian` |
| Algorithm 2 (`algo:training-erm`) & Lemma B.1 (`lemma:erm-equivalence`) | `alg2Iterate`, `alg2Grad`, `lemma_erm_equivalence`, `lemma_erm_equivalence_univ`, `lemma_erm_optimal_value_eq` |
| Theorem 4.5 (`thm:equivalence:algo:2`) | `thm_equivalence_algo_2_part_i`, `thm_equivalence_algo_2_part_i_comap`, `thm_equivalence_algo_2_part_ii_rate`, `thm_equivalence_algo_2_part_ii_isBigO`, `thm_equivalence_algo_2_markov_bound`, `thm_equivalence_algo_2_tendsto_prob_zero` |
| Algorithm 3 (`algo:training-dro`) & Lemma B.2 (`lemma:dro-equivalence`) | `alg3Iterate`, `alg3Grad`, `lemma_dro_equivalence`, `lemma_dro_equivalence_univ`, `lemma_dro_optimal_value_eq` |
| Theorem 4.6 (`thm:equivalence:algo:3`) | `hasGradientAt_droLoss_of_unique_maximizer`, `hasGradientAt_droParametricExpectedLoss`, `thm_equivalence_algo_3`, `thm_equivalence_algo_3_comap`, `dro_nonunique_maximizer_not_differentiable` |
| Section 4.4 & Figure 4 (`sec:additional-considerations`, `fig:cvxlayer-problem`) | `unitBallProj`, `not_differentiableAt_unitBallProj_of_norm_eq_one`, `hasGradientAt_gradProjObjective_of_one_lt_norm`, `inner_gradient_gradProjObjective_self`, `inner_gradient_gradProjObjective_sub_proj`, `gradProjIterate_notMem_closedBall_of_one_lt`, `isLocalMin_gradProjObjective_ray`, `gradProjObjective_south_ray_stationary`, `gradProjIterate_exterior_converges`, `gradProjIterate_exterior_converges_invSqrt`, `gradProjIterate_interior_converges`, `gradProjIterate_interior_converges_invSqrt` |
| Section 2 & Section 5 Models (Noisy Measurement, Economic Dispatch, Newsvendor) | `noisyMeasurementPosterior_density_factorization`, `economicDispatchLoss`, `convexOn_economicDispatchLoss`, `newsvendorLoss`, `convexOn_newsvendorLoss`, `newsvendor_condExp_eq_sum_of_condLaw` |

## Reusable `PaperLib` Prerequisites

Four paper-independent library modules were added under `PaperLib/` and proved entirely under standard Lean axioms:

- `PaperLib.Analysis.Approximation.ShallowNetwork.Cybenko`: Cybenko's universal approximation theorem for single-hidden-layer sigmoid neural networks on compact subsets of Euclidean spaces, lifted to multi-output networks.
- `PaperLib.MeasureTheory.Integral.Interchangeability`: Rockafellar–Wets interchangeability principle for Carathéodory integrands and measurable selection on compact domains.
- `PaperLib.Optimization.Minimax.UniqueDanskin`: Danskin envelope differentiability theorem for compactly parameterized families with a unique maximizer.
- `PaperLib.Probability.StochasticApproximation.InvStepWeight`: $O(1/\sqrt{K})$ convergence rate for nonconvex smooth SGD under inverse-step-size weighting and dominated gradient-expectation interchange.

## Formalization Notes

- **Appendix A proof of Corollary 3.2 (`main.tex:871–878`, `arXiv:2306.04174v2`)**: The proof in Appendix A invokes Cybenko's uniform approximation theorem on a bounded domain $\mathcal{X}$ assuming only that $f : \mathcal{X} \to \mathcal{R}$ is continuous on $\mathcal{X}$. When $\mathcal{X}$ is noncompact and $f$ does not extend continuously to $\overline{\mathcal{X}}$, uniform approximation on all of $\mathcal{X}$ does not hold in general (illustrated by `Papers.arxiv_2306_04174.cor_universal_approx_loss_noncompact_uniform_step_counterexample` for $f(x) = x^{-1}$ on $\mathcal{X} = (0, 1) \subset \mathbb{R}$). Nevertheless, the stated expected-loss conclusion of Corollary 3.2 (`main.tex:379–385`) holds verbatim on arbitrary bounded measurable domains $\mathcal{X} \subset \mathbb{R}^d$ via inner regularity, outer regularity, and Tietze–Urysohn truncation (`Papers.arxiv_2306_04174.cor_universal_approx_loss_of_isBounded`). Note that when $\ell$ is unbounded, `Papers.arxiv_2306_04174.cor_universal_approx_loss_of_isBounded` explicitly requires `Integrable (fun ω ↦ ℓ (Y ω) (p 0)) P` alongside `Integrable (fun ω ↦ ℓ (Y ω) (p (f (X ω)))) P`; both integrability conditions are automatic under the bounded-loss standing assumption of Section 2, under which `Papers.arxiv_2306_04174.cor_universal_approx_loss_of_measurable_boundedLoss` further extends expected-loss approximation to unbounded measurable domains. Uniform pointwise approximation holds whenever $f$ extends continuously to $\overline{\mathcal{X}}$ (`Papers.arxiv_2306_04174.cor_universal_approx_loss_of_isBounded_closure`) or $\mathcal{X}$ is compact (`Papers.arxiv_2306_04174.cor_universal_approx_loss_of_isCompact`).

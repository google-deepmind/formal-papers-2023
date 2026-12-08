# A Stochastic Proximal Polyak Step Size (`arXiv:2301.04935v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### Statement discrepancy in `thm:exact-nonconv-reg` for `λ > 0`

- **Source location (`arXiv:2301.04935v2`)**: `main.tex`, `thm:exact-nonconv-reg` (lines 632–659, equation `eqn:moreau-env-recurse-reg` at line 648) and its proof in Appendix A.3 (`sec:proof-thm-nonconv`, line 1428).
- **Description**: In Appendix A.3 (line 1428), the derivation simplifies the ratio
  $$\frac{1 + \alpha_k (\rho - \eta^{-1})}{1 + \alpha_k \lambda} = 1 + \frac{\alpha_k(\rho - \eta^{-1} - \lambda)}{1 + \alpha_k \lambda} \leq 1 + \alpha_k(\rho - \eta^{-1} - \lambda).$$
  By condition `eqn:cond-eta-alpha-reg` (line 644), $\eta \in (0, (\rho - \lambda)^{-1})$ when $\rho > \lambda$ and $\eta > 0$ when $\rho \le \lambda$, so $\rho - \eta^{-1} - \lambda < 0$ in all cases. When $\alpha_k > 0$ and $\lambda > 0$, we have $1 + \alpha_k \lambda > 1$, so dividing the negative quantity $\alpha_k(\rho - \eta^{-1} - \lambda)$ by $1 + \alpha_k \lambda$ yields
  $$1 + \frac{\alpha_k(\rho - \eta^{-1} - \lambda)}{1 + \alpha_k \lambda} > 1 + \alpha_k(\rho - \eta^{-1} - \lambda),$$
  reversing the inequality claimed at line 1428. Equivalently, retaining $(1 + \alpha_k \lambda)^{-1}$ leaves the step-dependent weight $\frac{\alpha_k}{1 + \alpha_k \lambda}$ on the left-hand side of `eqn:moreau-env-recurse-reg` (and similarly multiplies the right-hand side of the $\min_{k}$ and uniform-iterate bounds by $1 + \alpha_0 \lambda$ and $1 + \frac{\alpha_0}{\sqrt{K}}\lambda$, respectively).
  When $\lambda = 0$, the denominator $1 + \alpha_k \lambda = 1$ disappears and all three conclusions of `thm:exact-nonconv-reg` hold verbatim (`proxSPS_exact_nonconv_reg_weighted_sum`, `proxSPS_exact_nonconv_reg_min_iterate`, and `proxSPS_exact_nonconv_reg_uniform_iterate` in `Papers/arxiv_2301_04935/NonconvexRates.lean`).
- **Lean counterexample (`λ > 0`)**: `Papers.arxiv_2301_04935.proxSPS_exact_nonconv_reg_pos_lam_counterexample` in `Papers/arxiv_2301_04935/NonconvexRates.lean` exhibits an instance on $E = \mathbb{R}$ with Dirac sample/probability measures ($P = \mu = \delta_{()}$), $\lambda = 10$, $\varphi(x) = 5x^2$, $f(x; \cdot) \equiv 0$ ($L = 1$, $\rho \equiv 0$, $\beta = 0$), $C \equiv 0$, $\theta = 10$, $\eta = 1$, $K = 1$, $\alpha_0 = \frac{9}{20}$, and $x_0 = 1$. Every hypothesis of `thm:exact-nonconv-reg` is verified (`IsPhiAssum`, `HasLowerBound`, `IsWeaklyConvex`, `HasLipschitzGrad`, `HasGradNoise`, `BddBelow`, $\eta(\bar{\rho} - \lambda) < 1$, and $\alpha_k \le \frac{1-\theta^{-1}}{L+\eta^{-1}}$), while all three literal unscaled bounds for $\lambda > 0$ fail simultaneously (for example, the weighted-sum left-hand side evaluates to $\frac{9}{20} \cdot \frac{100}{121} = \frac{45}{121} \approx 0.3719$, whereas the right-hand side evaluates to $\frac{2 \cdot 5 / 11}{1 + 10} = \frac{10}{121} \approx 0.0826$).
- **Amended statements**: `Papers/arxiv_2301_04935/NonconvexRates.lean` proves the corrected bounds valid for all $\lambda \ge 0$:
  - `proxSPS_nonconvex_weighted_sum_le` and `proxSPS_nonconvex_weighted_sum_le_sq`: replaces the weight $\alpha_k$ by $\frac{\alpha_k}{1 + \alpha_k \lambda}$ (with $\frac{\alpha_k^2}{1 + \alpha_k \lambda}$ in the noise sum).
  - `proxSPS_nonconvex_min_iterate_le`: multiplies the right-hand side by $(1 + \alpha_0 \lambda)$.
  - `proxSPS_nonconvex_uniform_iterate_le`: multiplies the right-hand side by $(1 + \frac{\alpha_0}{\sqrt{K}} \lambda)$.

## Source & Attribution

- **Title**: *A Stochastic Proximal Polyak Step Size*
- **Author(s)**: Fabian Schaipp, Robert M. Gower, Michael Ulbrich
- **Copyright**: Copyright © 2023 Fabian Schaipp, Robert M. Gower, Michael Ulbrich (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04935 (`arXiv:2301.04935v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all theoretical definitions, algorithms, assumptions, lemmas, propositions, corollaries, and theorems from Sections 1–4 and Appendices A–C of the compiled source (`main.tex` with `header.tex`, `arXiv:2301.04935v2`).

- **Discrepancy disclosure**: In `thm:exact-nonconv-reg` (`main.tex`, lines 632–659 and 1428), the literal unscaled statements hold verbatim when the regularizer strong-convexity modulus is `λ = 0`; when `λ > 0`, dropping `(1 + α_k λ)⁻¹` on a negative term omits a `1 + α_k λ` scaling factor. Both the repaired `λ ≥ 0` rates and the exact `λ = 0` bounds—along with a compiling 1D counterexample for `λ > 0`—are proved in `NonconvexRates.lean` and documented in `## Formalization Notes`.
- **Excluded sections**: Section 5 (`\section{Numerical experiments}`), Section 6 (`\section{Conclusion}`), and Appendix D (`\section{Additional information on numerical experiments}`) contain empirical evaluations, plots, and concluding remarks with no formal mathematical theorem statements, and are omitted. Uncompiled commented blocks and the un-`\input`ted file `aux_lemma.tex` are likewise excluded.

## Module Map

All declarations live in `namespace Papers.arxiv_2301_04935` and are built on canonical types from Mathlib, TauCeti (`TauCeti.compositeObj`, `TauCeti.erealCompositeObj`, `TauCeti.gradMapping`, `TauCeti.spsStepsize`, `TauCeti.spsStep`, `TauCeti.HasLipschitzGrad`, `TauCeti.moreauYosida`), and `PaperLib.Optimization`.

| Module | Paper correspondence | Key declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_04935/` | Umbrella export | Re-exports all 11 submodules below |
| `Defs.lean` | Sections 1–4 (`prob:composite`, `eqn:model-sps-prox`, `eqn:prox-sps-update-general`, `assum:lower-bound`, `asum:phi`, `eqn:glob-bounded-grads`) | `HasLowerBound`, `IsPhiAssum`, `IsBoundedSubgradOn`, `fModel`, `psiModel`, `proxSPSNext`, `proxSPSIter`, `proxSPSL2Step`, `shiftedComposite`, Moreau calculus on `TauCeti.erealCompositeObj` / `TauCeti.compositeObj` |
| `Appendix.lean` | Appendix B (`lem:env-gradient-mapping`, `lem:bound-series`) | `norm_grad_moreauEnv_vs_proxGradMapping` (on `TauCeti.gradMapping`), `sum_inv_succ_le_one_add_log`, `two_mul_sqrt_add_one_sub_two_le_sum_inv_sqrt` |
| `Model.lean` | Section 4.3 & Appendix B (`lem:sps-model-properties`, `prop:one-sided-model-reg`, `lem:smooth-basic-ineq`, `prop:one-sided-model-reg-appendix`) | `strongConvexOn_toReal_psiModel`, `fModel_self`, `fModel_le_add_weak_convex`, `toReal_psiModel_le_add_weak_convex`, `proxSPSNext_basic_ineq`, `psiModel_proxSPSNext_ge`, `integrable_fModel_of_isWeaklyConvex`, `integral_fModel_le_add_weak_convex`, `fModel_self_sub_fModel_le`, `one_sided_model_reg_properties` |
| `Update.lean` | Sections 3.1, 4.1–4.2 & Appendices A–C (`lem:prox-sps-update`, `lem:prox-sps-update-long`, `lem:sps-update-unreg`, `lem:update-prob-general`, `sec:sgd-equiv`) | `proxSPSNext_l2_eq`, `proxSPSNext_l2_eq_proximalOp`, `toReal_psiModel_proxSPSNext_l2_eq`, `proxSPSNext_unreg_eq`, `fModel_spsUnregStep_eq_sub`, `proxSPSNext_cases`, `sgdProxStep_eq_sgdNaiveStep` |
| `Stochastic.lean` | Section 2.2 & Section 4.3.2 (`assum:inf-samples`, `asum:gradient-noise`), measurability & `iIndepFun` | `proxStepParam`, `continuous_proxStepParam`, `measurable_proxSPSIter`, `indepFun_proxSPSIter_sample`, `HasGradNoise`, `uniformIterateMeasure`, `integral_uniformIterate` |
| `DavisWeaklyConvex.lean` | Section 4.3.1 & Appendix B (`prop:one-sided-model-reg`, `prop:one-sided-model-reg-appendix`, `cor:davis-weakly-convex`, `ρ_s > 0`) | `one_sided_model_reg`, `weaklyConvex_proxSPS_moreau_rate` |
| `DavisStronglyConvexBounds.lean` | Supporting convexity, Lipschitz, series, and polynomial decay estimates for Section 4.3.1 | `strongConvexOn_compositeReal`, `abel_weighted_sum_identity`, `endpoint_ineq_ge_four`, `proxSPSNext_convex_pointwise_step`, `strong_convex_poly_dist_decay` |
| `DavisStronglyConvex.lean` | Section 4.3.1 (`Corollary ((Strongly) convex case)`, `ρ_s = 0`, `λ > 0`) | `stronglyConvex_proxSPS_rate`, `stronglyConvex_proxSPS_rate_zeroWeak` |
| `SmoothRates.lean` | Section 4.3.2 & Appendix A.2 (`main.tex:578-579`, `thm:convex-smooth-reg` `eqn:main-recursion-reg`, (a), (b), (c)) | `hasGradNoise_iff_integral_norm_sq_le`, `convexSmooth_recursion`, `convexSmooth_stronglyConvex_decay_rate`, `convexSmooth_convex_decay_rate`, `convexSmooth_stronglyConvex_const_rate` |
| `NonconvexBounds.lean` | Supporting Moreau Lipschitz/continuity, `L¹` quadratic growth, pointwise descent, and inductive integrability for Section 4.3.2 & Appendix A.3 | `norm_proximalOp_compositeEReal_sub_le`, `continuous_toReal_moreauYosida_compositeEReal`, `integral_abs_fLoss_le_add_mul_sq`, `proxSPSNext_nonconvex_pointwise_step`, `integrable_proxSPSIter_and_moreauEnv` |
| `NonconvexRates.lean` | Section 4.3.2 & Appendix A.3 (`thm:exact-nonconv-reg` repaired `λ ≥ 0`, exact `λ = 0`, and `λ > 0` counterexample) | `proxSPS_nonconvex_weighted_sum_le`, `proxSPS_nonconvex_min_iterate_le`, `proxSPS_nonconvex_uniform_iterate_le`, `proxSPS_exact_nonconv_reg_*`, `proxSPS_exact_nonconv_reg_pos_lam_counterexample` |

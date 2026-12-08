# Safe Adaptive Multi-Agent Coverage Control (`arXiv:2306.05187`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Safe Adaptive Multi-Agent Coverage Control*
- **Author(s)**: Yang Bai, Yujie Wang, Xiaogang Xiong, Mikhail Svinin
- **Copyright**: Copyright © 2023 Yang Bai, Yujie Wang, Xiaogang Xiong, Mikhail Svinin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.05187 (`arXiv:2306.05187v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all theoretical definitions, assumptions, lemmas, theorems, controller constructions, and analytical case-study properties in `arXiv:2306.05187` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Zeroing Control Barrier Functions (ZCBFs) & Forward Invariance**: Lie derivatives, admissible CBF control sets $K_{bf}(\bm{x})$, and exponential barrier lower bounds implying forward invariance of $\{\bm{x} : h(\bm{x}) \ge 0\}$.
- **Function Approximation Technique (FAT)**: Fourier series basis functions $\psi_j(t)$ (constant, cosine, and sine modes with period $T$), continuity, periodicity, uniform amplitude bounds, and truncated multi-term expansions.
- **Centroidal Voronoi Tessellations (CVTs)**: Domain-restricted Voronoi cells $V_i(\bm{p}) = \mathcal{D} \cap \mathrm{voronoiCell}(\{\bm{p}_1,\dots,\bm{p}_n\}, \bm{p}_i)$, convexity and partition properties, cell mass $m_i$, center of mass $\bm{c}_i$, locational cost $\mathcal{H}(\bm{p})$, parallel-axis centroid variance decomposition, and CVT optimality condition $\bm{p}_i = \bm{c}_i$.
- **Smooth Projection Operator (Lemmas 1 & 2)**: Convex quadratic level function $l(\bm{x}) = (\|\bm{x}\|^2 - \bar{x}^2) / (2\eta\bar{x} + \eta^2)$, projection operator $\mathrm{Proj}(\bm{x}, \bm{y}, l)$, inner-product inequality $(\bm{x} - \bm{x}^*)^\top (\mathrm{Proj}(\bm{x}, \bm{y}, l) - \bm{y}) \le 0$ for $l(\bm{x}^*) \le 0$ (`lemma1_proj_ineq`), and sublevel invariance $l(\bm{x}(t)) \le 1$ / $\|\bm{x}(t)\| \le \bar{x} + \eta$ (`lemma2_proj_invariant`).
- **Safe Adaptive Coverage Controller (Theorem 1 & CBF-QP)**: Actuator-fault reparameterization $\theta_i = \theta_i^* + (1 + \alpha_i)/2$, collision-avoidance barrier $h_i(\bm{p}_i, \bm{z}_i) = \|\bm{p}_i - \bm{z}_i\|^2 - (2 r_{\mathrm{safe}})^2$, adaptive update laws for $\hat{\theta}_i$ and $\hat{\bm{d}}_{ij}$, augmented Lyapunov-barrier function $\bar{h}_i$, safety invariance $h_i(t) \ge 0$ and controllability preservation $\hat{\theta}_i(t) + (1 + \alpha_i)/2 \in [\alpha_i/2, 1 + \alpha_i/2]$ (`theorem1_safe_adaptive_cbf`), collision-avoidance corollary (`theorem1_collision_avoidance`), and closed-form minimum-norm CBF-QP safe control law (`cbfQPControl`).
- **Planar Case Study**: Bivariate Gaussian spatial density positivity and boundedness (`caseDensity`), five-piece piecewise-linear disturbance bounds (`caseDisturbance`), and concrete parameter verification for the 8-agent, 11-mode planar scenario (`caseStudy_collision_avoidance`). Numerical time-stepping plots from Section IV are outside scope.

## Module Structure

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section II-A (CBF) | `Papers/arxiv_2306_05187/Preliminaries.lean` | `cbfSafeSet`, `lieDerivF`, `lieDerivG`, `IsZeroingCBF`, `cbfControlSet`, `cbf_exp_lower_bound`, `cbf_forward_invariant` |
| Section II-B (FAT) | `Papers/arxiv_2306_05187/Preliminaries.lean` | `fourierBasis`, `fatApprox`, `fourierBasis_periodic`, `abs_fourierBasis_le_one`, `norm_fatApprox_le` |
| Section II-C (CVT) | `Papers/arxiv_2306_05187/Preliminaries.lean` | `domainVoronoiCell`, `voronoiMass`, `voronoiCentroid`, `locationalCost`, `IsCVTConfig`, `voronoiMass_pos`, `cellCost_eq_centroidCost_add` |
| Section III-B (Lemmas 1–2) | `Papers/arxiv_2306_05187/Projection.lean` | `projLevel`, `projLevelGrad`, `projOp`, `lemma1_proj_ineq`, `lemma2_proj_invariant` |
| Section III-A–B (Theorem 1 & CBF-QP) | `Papers/arxiv_2306_05187/AdaptiveCBF.lean` | `thetaBar`, `thetaStar`, `collisionBarrier`, `thetaUpdateRHS`, `distWeightUpdateRHS`, `adaptiveCBFSet`, `augBarrier`, `theorem1_safe_adaptive_cbf`, `theorem1_collision_avoidance`, `cbfQPControl`, `cbfQPControl_mem_adaptiveCBFSet`, `cbfQPControl_norm_sq_le` |
| Section IV (Case Study) | `Papers/arxiv_2306_05187/CaseStudy.lean` | `bivariateNormalDensity`, `caseDensity`, `caseDisturbance1D`, `caseDisturbance`, `caseStudy_gain_bounds_valid`, `caseStudy_collision_avoidance` |
| Umbrella | `Papers/arxiv_2306_05187/` | Re-exports all four modules above |

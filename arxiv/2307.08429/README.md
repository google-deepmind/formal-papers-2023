# `arxiv-2307.08429` — Global Convergence of a BFGS-Type Algorithm for Nonconvex Multiobjective Optimization Problems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of:

> L. F. Prudente and D. R. Souza, *Global convergence of a BFGS-type algorithm for nonconvex multiobjective optimization problems*, `arXiv:2307.08429v2` (2023; updated 2024); *Computational Optimization and Applications*, DOI: `10.1007/s10589-024-00571-x`.

## Source & Attribution

- **Title**: *Global convergence of a BFGS-type algorithm for nonconvex multiobjective optimization problems*
- **Author(s)**: L. F. Prudente, D. R. Souza
- **Copyright**: Copyright © 2023 L. F. Prudente, D. R. Souza (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08429 (`arXiv:2307.08429v2`); DOI: https://doi.org/10.1007/s10589-024-00571-x; *Computational Optimization and Applications*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, lemmas, propositions, theorems, and regularization-parameter schemes in Sections 2, 3, and 4 (including Sections 4.1 and 4.2) of `arXiv:2307.08429v2` under standard Lean axioms, without external axioms or unproven conjecture hypotheses. Section 5 of the paper reports empirical Fortran 90 numerical experiments and performance profiles on multiobjective test problems, and Section 6 provides concluding remarks without formal theorems.

Multiobjective maps $F : \mathbb{R}^n \to \mathbb{R}^m$ (`m ≥ 1`) are formalized inside `namespace Papers.arxiv_2307_08429` over `EuclideanSpace ℝ (Fin n) → Fin m → ℝ` with symmetric positive definite Hessian approximations in `Matrix (Fin n) (Fin n) ℝ`, building directly on `Multiobjective.StronglyDominates`, `Multiobjective.IsEfficient`, `Multiobjective.IsWeaklyEfficient`, `Multiobjective.IsLocallyEfficient`, `Multiobjective.IsLocallyWeaklyEfficient`, `Multiobjective.IsParetoCritical`, `Multiobjective.stdSimplexSet`, `Multiobjective.steepestDescentSubObj`, `Multiobjective.steepestDescentDir`, `Optimization.bfgsUpdate`, and `Optimization.hessianMatrix`.

## Section-to-Module Mapping

| Module | Paper Sections & Main Results |
|:--- |:--- |
| `Papers/arxiv_2307_08429/` | Top-level umbrella re-exporting all seven modules of the formalization. |
| `Papers/arxiv_2307_08429/Preliminaries.lean` | Section 2 & Algorithm 1 setup: directional derivative $\mathcal{D}(x, d)$ (`maxDirDeriv`), descent directions (`IsDescentDirection`), Jacobian-image Pareto criticality eq. (2), Lemma 2.1 (`criticality_optimality_convexity`), strongly convex quasi-Newton subproblem eq. (4) (`quasiNewtonSubObj`, `quasiNewtonDir`, `quasiNewtonVal`), epigraph QP eq. (7), KKT system eqs. (8)–(12) (`IsQuasiNewtonKKTMultiplier`, `exists_isQuasiNewtonKKTMultiplier`), Lemma 2.2 (`quasiNewton_pareto_characterization`), Lemma 2.3 (`steepestDescentDirAt_properties`), multiobjective Wolfe conditions eqs. (17)–(18) (`IsMultiobjectiveWolfeStep`), Li–Fukushima-type regularization eqs. (19)–(21) (`mbfgsEta`, `mbfgsRegParam`, `mbfgsGamma`), curvature bound eq. (23), and `IsMBFGSSequence` with hereditary positive definiteness (`IsMBFGSSequence.posDef_B`). |
| `Papers/arxiv_2307_08429/BFGSPotential.lean` | Lemma 2.4 (`natal_log_inequalities`), trace–log-determinant potential $\psi(B) = \mathrm{tr}(B) - \ln\det(B)$ eq. (35) (`bfgsPotential`), one-step potential identity eq. (36) (`bfgsPotential_bfgsUpdate_eq`), multiobjective Byrd–Nocedal good-angle fraction bound (`exists_good_bfgsCosAngle_fraction`), and positive-definite $H^{\pm 1/2}$ BFGS congruence equivariance (`rpow_neg_half_conj_bfgsUpdate`). |
| `Papers/arxiv_2307_08429/GlobalConvergence.lean` | Section 3 global convergence: open-interval existence of multiobjective Wolfe step sizes (`exists_open_interval_isMultiobjectiveWolfeStep`), Theorem 3.1 constructive well-definedness (`mbfgs_algorithm_wellDefined`), Proposition 3.2 Zoutendijk condition eq. (26) (`summable_maxDirDeriv_sq_div_norm_sq`), Proposition 3.3 multiobjective angle fraction (`exists_good_bfgsCosAngle_fraction_of_isMBFGSSequence`), Lemma 3.4 curvature and secant bounds (`exists_mbfgs_curvature_and_secant_bounds`), Theorem 3.5 global convergence without convexity (`global_convergence_isMBFGSSequence`), and Theorem 3.6 full convergence to a Pareto optimal point under strict convexity (`exists_isEfficient_and_tendsto_of_strictConvexOn`). |
| `Papers/arxiv_2307_08429/LinearConvergence.lean` | Section 4.1 local strong convexity eq. (31) (`exists_ball_hessian_bounds`), steepest-descent distance bound (`norm_sub_le_div_steepestDescentDirAt_of_quad_lower`), and Proposition 4.1 R-linear convergence (`exists_rLinear_convergence_of_isMBFGSSequence`) and Hölder-power summability eq. (32) (`summable_norm_sub_rpow_of_isMBFGSSequence`). |
| `Papers/arxiv_2307_08429/WeightedBFGS.lean` | Sections 4.1 and 4.2: Hessian-whitened BFGS quantities (`mbfgsSTilde`, `mbfgsYTilde`, `mbfgsGammaTilde`, `mbfgsBTilde`, `mbfgsATilde`, `mbfgsBTildeSecant`, `mbfgsCosBetaTilde`, `mbfgsQTilde`), curvature bound eq. (34), Hessian-whitened BFGS potential and secant helper lemma supporting Theorem 4.2 (`weighted_mbfgs_lemma`), and Section 4.2 regularization-parameter summability under Choice 1 (`summable_mbfgsRegParam_of_steepestDescentMultiplier`) and Choice 2 (`exists_norm_kkt_grad_le_mul_steepestDescentDirAt`, `summable_mbfgsRegParam_of_kktMultiplier`). |
| `Papers/arxiv_2307_08429/SuperlinearConvergence.lean` | Sections 4.1 and 4.2 main local theorems: Theorem 4.2 componentwise Dennis–Moré characterization (`tendsto_mbfgsQTilde_one`, `tendsto_dennisMore_isMBFGSSequence`; see also Theorem A.4), Theorem 4.3 eventual admissibility of unit step sizes $\alpha_k = 1$ (`eventually_unitStep_isMultiobjectiveWolfeStep`, `eventually_step_eq_one_of_isMBFGSSequence`; Theorem A.5) and superlinear local convergence (`unitStep_and_superlinear_convergence_isMBFGSSequence`, `isLittleO_superlinear_isMBFGSSequence`, `tendsto_superlinear_rate_isMBFGSSequence`; Theorem A.7), end-to-end Section 4.2 Choice 1 and Choice 2 superlinear corollaries (`superlinear_convergence_of_steepestDescentMultiplier`, `superlinear_convergence_of_kktMultiplier`), and instantiations on concrete two-variable, two-objective benchmarks. |
| `Papers/arxiv_2307_08429/Witnesses.lean` | Concrete $n = 2, m = 2$ nonconvex (`nonconvexBenchObj`) and strictly convex (`strictConvexBenchObj`) smooth multiobjective problems with conflicting gradients and explicit infinite modified BFGS trajectories (`isMBFGSSequence_nonconvexBench`, `isMBFGSSequence_strictConvexBench`) jointly satisfying Assumptions 3.1, 4.1, and 4.2 as well as Choices 1 and 2. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2307_08429
```

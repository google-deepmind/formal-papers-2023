# Verification and Synthesis of Robust Control Barrier Functions (`arXiv:2303.10081`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None.

All mathematical statements, proofs, and appendix derivations in `arXiv:2303.10081` (*Verification and Synthesis of Robust Control Barrier Functions: Multilevel Polynomial Optimization and Semidefinite Relaxation*, Shucheng Kang, Yuxiao Chen, Heng Yang, Marco Pavone) were verified and formalized faithfully without formalization notes.

## Source & Attribution

- **Title**: *Verification and Synthesis of Robust Control Barrier Functions: Multilevel Polynomial Optimization and Semidefinite Relaxation*
- **Author(s)**: Shucheng Kang, Yuxiao Chen, Heng Yang, Marco Pavone
- **Copyright**: Copyright © 2023 Shucheng Kang, Yuxiao Chen, Heng Yang, Marco Pavone (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10081 (`arXiv:2303.10081v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of *Verification and Synthesis of Robust Control Barrier Functions: Multilevel Polynomial Optimization and Semidefinite Relaxation* (`arXiv:2303.10081`, 2023-03-17), together with reusable semidefinite relaxation infrastructure in `PaperLib`. All results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

### Paper Modules (`Papers/arxiv_2303_10081/`)

- [`Papers/arxiv_2303_10081/`](Papers/arxiv_2303_10081/): Top-level public export module importing all five paper modules.
- [`Formulation.lean`](Papers/arxiv_2303_10081/Formulation.lean): Control-affine uncertain dynamical systems (Eq. (1)), standing assumptions (Assumptions 1–3), robust control barrier functions (Definition 1), Nagumo boundary characterization (`isRobustCBF_iff_forall_zeroLevel_ge_zero`), trajectory forward invariance (`mem_safeSet_of_isRobustCBF`), and the verification and synthesis optimization problems (Problems 1–2).
- [`Reduction.lean`](Papers/arxiv_2303_10081/Reduction.lean): Lie derivatives along $f$, $g$, and $J$ (Eq. (10)), closed-form worst-case disturbance $V_\epsilon^\star = -M_\epsilon \|L_J b(x,\theta)\|$ (Eq. (13)), KKT reformulation of inner control maximization $V_u^\star$ via Slater's condition and MFCQ (Eqs. (14)–(15)), lifted single-level polynomial optimization problem (Eqs. (16)–(18)), and uniform dual multiplier bounds for polytope, box, and ellipsoid control sets (Proposition 1 and Appendix A).
- [`Relaxation.lean`](Papers/arxiv_2303_10081/Relaxation.lean): Archimedean ball-bound regularization (Assumption 4), Lasserre moment-SOS relaxation convergence and Curto–Fialkow flat extraction for verification (Theorem 1), and polynomial lower-bound approximation convergence for min-max synthesis (Theorem 2).
- [`VanDerPolClean.lean`](Papers/arxiv_2303_10081/VanDerPolClean.lean): Clean controlled Van der Pol oscillator (Section 4.1), circular CBF candidate $b(x,\theta) = \theta - \|x\|^2$, exact closed-form $V(\theta)$ on $\theta \ge 0$, verification certificates and counterexamples ($V(0) = 0$, $V(0.1) = -0.09 < 0$, $V(\theta) = 0$ for $\theta \ge 1$ including $\theta = 1.1$, and $V(\theta) < 0$ on $(0, 1)$), explicit lifted variable bounds (Appendix B), and univariate uniform moment formulas (Appendix E.1).
- [`VanDerPolUncertain.lean`](Papers/arxiv_2303_10081/VanDerPolUncertain.lean): Uncertain Van der Pol oscillator (Section 4.2), non-positivity of circular CBF candidates ($V(\theta) \le 0$ for all $\theta \ge 0$, Proposition 2 and Appendix C), elliptical robust CBF candidate $b(x,\theta) = 1 - x^\top A(\theta) x$ with $A(\theta) \succ 0$, explicit strictly positive verification witness ($V(\theta_0) > 0$), extremal ellipse determinant bounds, explicit lifted variable bounds (Appendix D), and 3D parameter-space moment formulas (Appendix E.2).

### Reusable `PaperLib` Modules

- [`PaperLib/Optimization/SumOfSquares/LasserreHierarchy.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/SumOfSquares/LasserreHierarchy.lean): General Lasserre moment-SOS hierarchy for semialgebraic polynomial optimization problems, weak duality, monotonicity, asymptotic convergence under Putinar's Archimedean condition, and Curto–Fialkow flat-truncation finite-order exactness and global minimizer extraction.
- [`PaperLib/Optimization/SumOfSquares/ParametricMinimaxSOS.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/SumOfSquares/ParametricMinimaxSOS.lean): Parametric semialgebraic min-max polynomial optimization and Lasserre's bounded-degree SOS polynomial lower-bound approximation scheme (uniform lower bounds, $L^1$ convergence, Egorov almost-uniform convergence of running maxima, and convergence of maximizing parameter values).

## Formalization Correspondence

| Source Reference (`arXiv:2303.10081`) | Formalized Statement | Lean Declaration | Module | Proof Status | Axiom Footprint | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Eq. (1) | Control-affine uncertain system $\dot{x} = f(x) + g(x) u + J(x)\epsilon$ | `ControlAffineUncertainSystem`, `ControlAffineUncertainSystem.rhs` | `Formulation.lean` | Proved | Standard Lean axioms | Universe-polymorphic over `ℝ` |
| Assumption 1 (`assume:dynamics`) | Polynomial entries for $f, g, J$ | `IsPolynomialDynamics` | `Formulation.lean` | Proved | Standard Lean axioms | Implies continuity of `rhs` |
| Assumption 2 (`assume:control`) | Compact convex polynomial control set $\mathbb{U}$ with Slater point | `ConvexPolyControlConstraint` | `Formulation.lean` | Proved | Standard Lean axioms | Bundled strict-feasibility Slater point |
| Assumption 3 (`assume:epsilon`) | Euclidean disturbance ball $\|\epsilon\| \le M_\epsilon$ | `disturbanceBall` | `Formulation.lean` | Proved | Standard Lean axioms | Compact convex ball in `EuclideanSpace ℝ (Fin d)` |
| Definition 1 (`def:robustcbf`) | Robust control barrier function & Nagumo boundary equivalence | `IsRobustCBF`, `isRobustCBF_iff_forall_zeroLevel_ge_zero`, `mem_safeSet_of_isRobustCBF` | `Formulation.lean` | Proved | Standard Lean axioms | Class-$\mathcal{K}$ witness built constructively via integral envelope |
| Problem 1 (`prob:cbfverification`, Eq. (8)) | Robust CBF verification value $V(\theta)$ | `verificationValue`, `isRobustCBF_of_verificationValue_nonneg` | `Formulation.lean` | Proved | Standard Lean axioms | Includes boundary refuter extraction when $V(\theta) < 0$ |
| Problem 2 (`prob:cbfsynthesis`, Eq. (9)) | Robust CBF synthesis value $V^\star = \sup_{\theta \in \Theta} V(\theta)$ | `synthesisValue`, `exists_isRobustCBF_of_synthesisValue_nonneg` | `Formulation.lean` | Proved | Standard Lean axioms | Links $\sup_{\theta} V(\theta)$ to existence of valid robust CBF |
| Eqs. (10)–(13) | Lie derivative expansion & closed-form $V_\epsilon^\star = -M_\epsilon \|L_J b(x,\theta)\|$ | `barrierRate_eq_lieDeriv`, `disturbanceInnerInf_eq_neg_mul_norm` | `Reduction.lean` | Proved | Standard Lean axioms | Proved via Cauchy–Schwarz and worst-case direction $\epsilon^\star$ |
| Eqs. (14)–(15) | KKT optimality equivalence for inner linear maximization $V_u^\star$ | `ControlKKTSet`, `controlInnerSup_eq_of_mem_controlKKTSet`, `exists_mem_controlKKTSet_of_isMaxOn` | `Reduction.lean` | Proved | Standard Lean axioms | Necessity proved via Slater's condition and MFCQ |
| Eqs. (16)–(18) | Lifted single-level POP reformulation of $V(\theta)$ | `LiftedVerificationState`, `verificationValue_eq_liftedVerificationInf`, `toSemialgebraicPOP` | `Reduction.lean` | Proved | Standard Lean axioms | Bridges lifted POP to `SemialgebraicPOP` |
| Proposition 1 (`prop:boundeddual`, Appendix A) | Uniform KKT dual multiplier bounds for polytope, box, and ellipsoid $\mathbb{U}$ | `exists_polytope_dual_uniform_bound`, `exists_box_dual_uniform_bound`, `exists_ellipsoid_dual_uniform_bound` | `Reduction.lean` | Proved | Standard Lean axioms | Covers all three cases (i), (ii), and (iii) |
| Assumption 4 (`assume:archimedeanness`) | Feasibility and Archimedean quadratic module via redundant ball bound $M_y - \|y\|^2 \ge 0$ | `HasFeasibleArchimedeanLiftedPOP`, `exists_archimedean_of_uniform_bounds` | `Relaxation.lean` | Proved | Standard Lean axioms | Preserves feasible set and optimal value $V(\theta)$ |
| Theorem 1 (`thm:lasserre`) | Lasserre hierarchy convergence $\rho_\kappa^\star \to V(\theta)$ & Curto–Fialkow flat extraction | `tendsto_verifyMomentRelaxInf`, `eq_verificationValue_and_extract_refuters_of_flat` | `Relaxation.lean` | Proved | Standard Lean axioms | Derived from `SemialgebraicPOP` convergence and flat truncation |
| Theorem 2 (`thm:globalconvergence`) | Global convergence of SOS polynomial lower bounds $V_\nu(\theta)$ for synthesis | `synthesis_global_convergence`, `tendsto_polyLowerBoundSup_integral` | `Relaxation.lean` | Proved | Standard Lean axioms | Covers all five claims (i)–(v) of Theorem 2 |
| Section 4.1 (`sec:cleanvanderpol`) | Clean Van der Pol system, circular CBF $V(\theta)$, and exact values at $\theta = 0, 0.1, 1.1$ | `cleanVdp_verificationValue_eq`, `cleanVdp_verificationValue_one_tenth`, `cleanVdp_verificationValue_eq_zero_of_one_le`, `isRobustCBF_circularCBF_iff` | `VanDerPolClean.lean` | Proved | Standard Lean axioms | Exact values $V(0) = 0$, $V(0.1) = -0.09$, $V(\theta) = 0$ for $\theta \ge 1$ |
| Appendix B (`app:bound:y:cleanvdp`) | Explicit lifted variable bounds for clean Van der Pol POP | `cleanVdp_lifted_bounds`, `cleanVdp_archimedean` | `VanDerPolClean.lean` | Proved | Standard Lean axioms | Proves $(\zeta^\star)^2 \le \theta^2 / (4 u_{\max}^2)$ and Archimedeanness |
| Section 4.2, Proposition 2 (`prop:wrongvdpocbf`, Appendix C) | Failure of circular CBF on uncertain Van der Pol ($V(\theta) \le 0$ for all $\theta \ge 0$) | `uncertainVdp_circularCBF_verificationValue_nonpos` | `VanDerPolUncertain.lean` | Proved | Standard Lean axioms | Witnessed at $x = (\sqrt{\theta}, 0)$ |
| Section 4.2 (`sec:uncertainvanderpol`) | Elliptical robust CBF $b(x,\theta) = 1 - x^\top A(\theta) x$, $A(\theta) \succ 0$, $V(\theta_0) > 0$, extremal ellipses | `posDef_ellipsoidMatrix_of_mem`, `exists_strictly_positive_ellipsoidalCBF`, `min_ellipsoidDet_on_paramSet`, `max_ellipsoidDet_on_paramSet` | `VanDerPolUncertain.lean` | Proved | Standard Lean axioms | Proves $V(\theta_0) > 0$ at $\theta_0 = (3/10, 1/4, 3/20)$ |
| Appendix D (`app:bound:y:uncertainvdp`) | Explicit $x, z, \zeta^\star$ bounds and Archimedean certificate for elliptical CBF | `uncertainVdp_ellipsoidal_bounds`, `uncertainVdp_archimedean` | `VanDerPolUncertain.lean` | Proved | Standard Lean axioms | Proves Eqs. (27)–(31) uniformly over $\Theta$ |
| Appendix E (`sec:app:computemoments`, Eqs. (32)–(33)) | Exact uniform parameter-space moment formulas for 1D and 3D parameter domains | `cleanVdp_uniform_moment`, `uncertainVdp_ellipsoidal_moment` | `VanDerPolClean.lean`, `VanDerPolUncertain.lean` | Proved | Standard Lean axioms | Closed-form iterated Lebesgue integrals |

## Verification Scope

- Every mathematical definition, assumption, proposition, theorem, and appendix derivation in `arXiv:2303.10081` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.
- Numerical SDP solver outputs in Section 4 (specific floating-point MOSEK/SDP iterates plotted in Figures 1 and 2, such as $\theta_\nu^\star \approx 1.3997$ or $V_3^\star \approx 0.2376$) are empirical solver runs rather than theorem statements; the formalization proves the exact analytical values ($V(0) = 0$, $V(0.1) = -0.09$, $V(\theta) = 0$ for $\theta \ge 1$), the non-positivity of circular CBFs under uncertainty ($V(\theta) \le 0$), the existence of a strictly positive elliptical robust CBF ($V(\theta_0) > 0$ on $\Theta$), the extremal ellipse parameters, the variable bounds, and the exact moment integrals.

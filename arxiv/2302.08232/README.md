# Learning Discrete Lagrangians for Variational PDEs from Data and Detection of Travelling Waves (`arXiv:2302.08232`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Christian Offen and Sina Ober-Blöbaum,
*Learning discrete Lagrangians for variational PDEs from data and detection of travelling waves*,
`arXiv:2302.08232` (submitted 2023-02-16, updated 2023-08-02).

## Source & Attribution

- **Title**: Learning discrete Lagrangians for variational PDEs from data and detection of travelling waves
- **Authors**: Christian Offen and Sina Ober-Blöbaum
- **Copyright**: Copyright © 2023 Christian Offen and Sina Ober-Blöbaum (retained by the authors under the source license)
- **Source**: [arXiv:2302.08232v3](https://arxiv.org/abs/2302.08232) (`arXiv:2302.08232`, submitted 2023-02-16, updated 2023-08-02), published in *Geometric Science of Information* (GSI 2023), Lecture Notes in Computer Science, vol. 14071, pp. 569–579, Springer Nature Switzerland (`DOI: 10.1007/978-3-031-38271-0_57`), compiled from `LDensityLearning.tex` and `proof_Proposition.tex`.
- **Source Paper License**: CC BY 4.0 — Creative Commons Attribution 4.0 International ([https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The source work is provided under CC BY 4.0 without warranties of any kind (see Section 5 of the [CC BY 4.0 legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2302_08232/`, `Papers/arxiv_2302_08232/`, and `README.md` constitute an AI-generated Lean 4 formalization adapted from the source preprint above by translating and proving its mathematical definitions, propositions, remarks, examples, and formalization-note counterexamples. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Completeness & verification**: Zero `sorry`, zero warnings, and zero custom axioms; every theorem is proved in `namespace Papers.arxiv_2302_08232` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Scope**: Formalizes all deductive mathematical theory across Sections 2–5 and Appendix A (`prop:SolveDELNewton`):
  - Continuous and discrete first-order variational principles, continuous and discrete nonlinear wave equations, total-divergence and discrete gauge freedom, implicit-function local solvability, and forward time propagation.
  - Quadratic convergence of Newton iterations for the discrete Euler--Lagrange equations over arbitrary vector norms on $\mathbb{R}^d$ and their induced matrix operator norms (as well as Hilbert and Euclidean spectral-norm specializations), machine-learning consistency loss, singular-guarded extended-real regularisation $\ell_{\mathrm{reg}} : \dots \to [0, \infty]$ ruling out constant Lagrangians, $d$-dimensional and scalar feedforward neural-network discrete Lagrangian smoothness (including the 3-layer, 10-node hidden architecture of Section 5), and the spectral-norm / smallest-Gram-eigenvalue conditioning identity.
  - Periodic travelling waves, the shadow travelling wave functional equation, exact dispersion and non-resonant Fourier uniqueness for the scalar discrete wave equation on `AddCircle l` bridged directly to `shadowTWResidual`, Palais's principle of symmetric criticality on both $L^2(X_c, \mathbb{R})$ and the periodic Hilbert Sobolev space $H^1(X_c, \mathbb{R})$ (for both the quadratic wave Lagrangian and general $C^2$ bounded-gradient discrete Lagrangians bridged to `shadowTWResidualScalar`), the direct 1D periodic variational principle, and travelling-wave detection losses on both general periodic profiles and the discrete Fourier series ansatz.
  - Stochastic optimization trajectories (`adam` batch training) and numerical plots in Section 5 are empirical computations outside formal deductive proof; the Section 5 dispersion existence claim is proved formally in `Papers.arxiv_2302_08232.exists_experiment_waveSpeed` and instantiated in $H^1(X_c, \mathbb{R})$ by `Papers.arxiv_2302_08232.exists_palais_H1_wave_witness`.

## Section-to-Module Mapping

| Source Location (`LDensityLearning.tex` / `proof_Proposition.tex`) | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Sec. 2 | `DiscreteVariational.lean` | `continuousAction`, `continuousEL`, `hasDerivAt_continuousAction`, `isStationary_continuousAction_iff_continuousEL` |
| Sec. 2, Ex. 1 | `DiscreteVariational.lean` | `waveLagrangian`, `continuousEL_waveLagrangian`, `continuousEL_waveLagrangian_eq_zero_iff` |
| Sec. 2, Rem. 1 | `DiscreteVariational.lean` | `totalDivLagrangian`, `continuousEL_totalDivLagrangian_eq_zero`, `continuousEL_eq_zero_iff_of_totalDiv` |
| Sec. 2 | `DiscreteVariational.lean` | `discreteAction`, `discreteEL`, `discreteELStencil`, `hasDerivAt_discreteAction`, `isStationary_discreteAction_iff_discreteEL`, `exists_critical_discreteActionLiteral_not_discreteEL` |
| Sec. 2, Ex. 2 | `DiscreteVariational.lean` | `waveDiscreteLagrangian`, `waveDiscretisedResidual`, `discreteEL_waveDiscreteLagrangian_eq_zero_iff`, `exists_waveDiscretised_not_discreteEL_literal` |
| Sec. 2, Rem. 3 | `DiscreteVariational.lean` | `gaugeLagrangian`, `discreteEL_gaugeLagrangian_eq_zero`, `discreteEL_eq_zero_iff_of_gauge` |
| Sec. 2, Rem. 4 | `DiscreteVariational.lean` | `hasFDerivAt_discreteELStencil_second`, `exists_local_solver_discreteEL`, `waveForwardPropagate`, `discreteEL_waveForwardPropagate_eq_zero`, `witness_euclideanSpace_wave_discrete` |
| Sec. 2 & App. A | `NewtonConvergence.lean` | `newton_quadratic_convergence_min_bound`, `delPointCoord`, `coordMatrixCLM`, `del_newton_quadratic_convergence_normed`, `del_newton_quadratic_convergence_normed_matrix`, `del_newton_quadratic_convergence`, `del_newton_quadratic_convergence_matrix_min_bound`, `exists_counterexample_prop_solveDELNewton_without_closedBall`, `exists_del_newton_witness_linf_fin2`, `exists_del_newton_witness_fin2` |
| Sec. 3 & Sec. 5 | `RegularisedLoss.lean` | `lossDEL`, `lossReg`, `totalLoss`, `lossRegReal`, `totalLossReal`, `lossDEL_const_eq_zero`, `lossReg_const_eq_top`, `totalLoss_const_eq_top`, `nnDiscreteLagrangianVec`, `nnDiscreteLagrangian`, `contDiff_nnDiscreteLagrangianVec_tanh`, `exists_nnDiscreteLagrangianVec_tanh_lossReg_lt_top`, `witness_threeLayer_tenNode_nnDiscreteLagrangian`, `l2_opNorm_inv_sq_eq_inv_minEigenvalue`, `lossReg_eq_sum_inv_minEigenvalue`, `l2_opNorm_inv_fin_one` |
| Sec. 4 | `TravellingWaves.lean` | `travellingWave`, `travellingWave_shift`, `eq_travellingWave_of_shift_invariant`, `sampleTravellingWave`, `shadowTWResidual`, `discreteEL_sampleTravellingWave_eq_shadowTWResidual`, `discreteEL_sampleTravellingWave_eq_zero` |
| Sec. 4, Ex. 3 & Sec. 5 | `TravellingWaves.lean` | `waveQuadLagrangian_eq_waveDiscreteLagrangian`, `waveDispersionFactor`, `waveDispersionFactor_eq_zero_iff`, `harmonicMode`, `shadowTWResidualScalar_wave_harmonicMode_eq_zero_iff`, `waveTWOp_coe_eq_neg_shadowTWResidualScalar`, `shadowTWResidual_waveDiscreteLagrangian_eq_zero_iff`, `eq_harmonicMode_of_shadowTWResidual_wave_eq_zero_of_nonresonant`, `exists_waveSpeed_of_cfl`, `exists_experiment_waveSpeed` |
| Sec. 4, Rem. 5 | `PalaisVariational.lean`, `PalaisGeneral.lean`, `TravellingWaves.lean` | `SpaceTimeTorus`, `SpaceTimeH1`, `spaceTimeH1Submodule`, `twShiftH1`, `twFixedSubspaceH1`, `shiftedActionH1`, `palais_symmetricCriticality_shiftedActionH1`, `hasFDerivAt_shiftedActionH1_waveQuad`, `harmonicWaveTorusH1`, `harmonicWaveTorusH1_mem_twFixedSubspaceH1`, `harmonicWaveTorusH1_critical_of_dispersion`, `not_mem_spaceTimeH1Submodule_constDeriv`, `exists_palais_H1_wave_witness`, `hasFDerivAt_shiftedActionL2`, `hasFDerivAt_shiftedActionH1`, `critical_shiftedActionH1_uTorusH1_iff_shadowTWResidualScalar`, `critical_twFixedSubspaceH1_uTorusH1_iff_shadowTWResidualScalar`, `exists_palais_H1_general_nonlinear_witness`, `twAction1D`, `twAction1D_stationary_iff` |
| Sec. 4 | `TravellingWaves.lean` | `l2NormSq`, `lossTW`, `lossTWReg`, `lossTWReg_lt_one_of_ne_zero`, `lossTW_eq_zero_of_shadowTWResidual_eq_zero`, `exists_swapped_twGrid_not_periodic_and_not_del`, `fourierIndexSet`, `fourierSeriesAnsatz`, `lossTWFourier`, `lossTWRegFourier`, `totalLossTWFourier`, `lossTWFourier_wave_eq_zero_of_dispersion` |

## Formalization Notes

Four minor discrepancies between the printed formulas/statements in `arXiv:2302.08232`
(revision updated 2023-08-02; `LDensityLearning.tex` and
`proof_Proposition.tex`) and the corresponding mathematical proofs
were resolved with compiling Lean counterexamples (proved under standard Lean axioms) and sharp
repaired statements:

1. **Lower summation index in the discrete action functional (`sec:DiscreteDEL`, `eq:SdGeneral`,
   `LDensityLearning.tex:156-162`, `arXiv:2302.08232`, updated 2023-08-02)**:
   - The printed discrete action $S_d(U) = \Delta t\,\Delta x \sum_{i=1}^{N-1} \sum_{j=0}^{M-1}
     L_d(u_j^i, u_j^{i+1}, u_{j+1}^i)$ starts at $i = 1$, omitting the initial boundary slice
     $i = 0$ so that $\partial S_d / \partial u_j^1$ lacks the middle term
     $\partial_2 L_d(u_j^0, u_j^1, u_{j+1}^0)$ of `eq:DEL`.
   - `Papers.arxiv_2302_08232.exists_critical_discreteActionLiteral_not_discreteEL`
     (`Papers/arxiv_2302_08232/DiscreteVariational.lean`) exhibits a configuration on
     $N = 2, M = 2, \Delta t = \Delta x = 1$ with $V(u) = \frac{1}{2}u^2$ that is stationary for
     `discreteActionLiteral` while failing `discreteEL = 0` at $i = 1$. Starting the outer sum at
     $i = 0$ (`Papers.arxiv_2302_08232.discreteAction`) recovers exact equivalence in
     `Papers.arxiv_2302_08232.isStationary_discreteAction_iff_discreteEL`.

2. **Step-width exponents in the discrete wave Lagrangian (`ex:waveDiscrete`, `eq:LdWave`,
   `LDensityLearning.tex:192-196`, `arXiv:2302.08232`, updated 2023-08-02)**:
   - The printed formula squares $\Delta t^2$ and $\Delta x^2$ inside the kinetic and
     spatial-difference squares, yielding factors $\Delta t^{-4}$ and $\Delta x^{-4}$ in `eq:DEL`
     instead of $\Delta t^{-2}$ and $\Delta x^{-2}$ whenever $\Delta t \ne 1$ or $\Delta x \ne 1$.
   - `Papers.arxiv_2302_08232.exists_waveDiscretised_not_discreteEL_literal`
     (`Papers/arxiv_2302_08232/DiscreteVariational.lean`) shows at $\Delta t = 1/40$,
     $\Delta x = 1/20$ with $V(u) = \frac{1}{2}u^2$ that an exact solution of `eq:waveDiscretised`
     fails `discreteEL` for `waveDiscreteLagrangianLiteral`. Replacing $\Delta t^2, \Delta x^2$
     inside the squares with $\Delta t, \Delta x$
     (`Papers.arxiv_2302_08232.waveDiscreteLagrangian`) recovers exact equivalence in
     `Papers.arxiv_2302_08232.discreteEL_waveDiscreteLagrangian_eq_zero_iff`.

3. **Missing closed-ball containment in Newton convergence (`prop:SolveDELNewton`,
   `LDensityLearning.tex:220-237` and `proof_Proposition.tex:1-33`, `arXiv:2302.08232`,
   updated 2023-08-02)**:
   - The induction step in Appendix A uses $u^{(n)} \in O$ at every step $n$. When $O$ is convex
     and open around $u^\ast$ but asymmetric, $\|u^{(1)} - u^\ast\| \le \frac{1}{2}\|u^{(0)} -
     u^\ast\|$ does not imply $u^{(1)} \in O$.
   - `Papers.arxiv_2302_08232.exists_counterexample_prop_solveDELNewton_without_closedBall`
     (`Papers/arxiv_2302_08232/NewtonConvergence.lean`) constructs a $C^\infty$ 1D discrete
     Lagrangian $L_d(a, b, c) = a\,g(b)$ and convex open neighborhood $O = (-1/100, 1/2)$ of
     $u^\ast = 0$ with $u^{(0)} = 1/4 \in O$ attaining the exact step bound $\min(1/4, 1/2) = 1/4$,
     where $u^{(1)} = -1/24 \notin O$ has nonzero derivative $p(u^{(1)}) = 1/100$ and $u^{(2)} > 1$
     violates $|u^{(2)} - u^\ast| \le \rho^\ast \theta |u^{(1)} - u^\ast|^2$. Requiring
     $\overline{B}(u^\ast, \|u^{(0)} - u^\ast\|) \subseteq O$ repairs the induction in
     `Papers.arxiv_2302_08232.newton_quadratic_convergence_min_bound`,
     `Papers.arxiv_2302_08232.del_newton_quadratic_convergence_normed`, and
     `Papers.arxiv_2302_08232.del_newton_quadratic_convergence`.

4. **Swapped space-time arguments in the travelling-wave grid (`sec:TW`, `eq:lossTW`,
   `LDensityLearning.tex:341`, `arXiv:2302.08232`, updated 2023-08-02)**:
   - Evaluating $u(t, x) = f(x - c t)$ at $(t_i, x_j) = (i\Delta t, j\Delta x)$ yields
     $f(j\Delta x - c i\Delta t)$ rather than the printed $f(i\Delta t - c j\Delta x)$, which
     breaks spatial $l$-periodicity when $c \notin \mathbb{Z}$ and fails `eq:DEL` even for exact
     shadow travelling waves. (Similarly, the discrete Fourier sum at `LDensityLearning.tex:336`
     prints the upper limit as $-\frac{M}{2}$ instead of $+\frac{M}{2}$, formalized with
     `fourierIndexSet M` of exact cardinality $M$.)
   - `Papers.arxiv_2302_08232.exists_swapped_twGrid_not_periodic_and_not_del`
     (`Papers/arxiv_2302_08232/TravellingWaves.lean`) proves at $l = 1, M = 2, N = 2, \Delta x =
     1/2, \Delta t = 1/4$ with $f(\xi) = \sin(2\pi\xi)$ that the swapped array fails both spatial
     periodicity and `eq:waveDiscretised`, while `Papers.arxiv_2302_08232.sampleTravellingWave`
     satisfies `Papers.arxiv_2302_08232.discreteEL_sampleTravellingWave_eq_shadowTWResidual` and
     `Papers.arxiv_2302_08232.lossTW_eq_zero_of_shadowTWResidual_eq_zero`.

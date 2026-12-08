# Stochastic Methods in Variational Inequalities: Ergodicity, Bias and Refinements (`arXiv:2306.16502v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Emmanouil-Vasileios Vlatakis-Gkaragkounis, Angeliki Giannou, Yudong Chen,
and Qiaomin Xie, *"Stochastic Methods in Variational Inequalities: Ergodicity, Bias and
Refinements"* (`arXiv:2306.16502v1`).

## Source & Attribution

- **Title**: *Stochastic Methods in Variational Inequalities: Ergodicity, Bias and Refinements*
- **Author(s)**: Emmanouil-Vasileios Vlatakis-Gkaragkounis, Angeliki Giannou, Yudong Chen, Qiaomin Xie
- **Copyright**: Copyright © 2023 Emmanouil-Vasileios Vlatakis-Gkaragkounis, Angeliki Giannou, Yudong Chen, Qiaomin Xie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.16502 (`arXiv:2306.16502v1`); arXiv stat.ML (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All compiled mathematical definitions, examples, assumptions, facts, lemmas,
  propositions, theorems, and corollaries in `Arxiv-Main.tex` (Sections 1–3 and Appendices A–E) are
  formalized in `namespace Papers.arxiv_2306_16502`. Section 3.3 (`Body/Arxiv_experiments.tex`,
  Figures `fig:bias`, `fig:normal-different-iterations`, `fig:normal-steps`, and
  `fig:extrapolation_new`) consists of empirical numerical simulations and plots and is outside the
  scope of formal proof; Section 4 (`Body/Discussion.tex`) contains informal concluding remarks.
- **Formalization notes**: Six repairable mathematical discrepancies in the compiled source are
  collegially documented with explicit counterexamples and sharp repairs in
  [Formalization Notes](#formalization-notes); every main theorem and downstream application of the
  paper holds and is formally proved.
- **Joint non-vacuity**: `Papers.arxiv_2306_16502.exists_joint_nonvacuity_witness`
  (`Papers/arxiv_2306_16502/LimitTheorems.lean`) verifies that all standing operator, oracle,
  decomposed-noise, monotonicity, and fourth-order smoothness assumptions hold simultaneously on a
  non-degenerate 1D Gaussian variational inequality instance on `EuclideanSpace ℝ (Fin 1)`.

## Module Map

Entry point: `Papers/arxiv_2306_16502/` re-exports all 14 leaf modules:

| Module | Summary |
| --- | --- |
| `Papers.arxiv_2306_16502.ProblemDefs` | Unconstrained VIs (`viSolutions`), canonical examples (nonlinear systems, loss minimization, saddle-point problems), operator assumptions (`HasBoundedSolution`, `IsWQSM`, `HasLinearGrowth`, `IsLipschitzOp`, `IsMonotoneOp`), and the WQSM pairwise-diameter repair & counterexample. |
| `Papers.arxiv_2306_16502.Defs` | Filtered SGDA/SEG stochastic oracles, zero-mean bounded-variance noise, decomposed uniform-density noise (`HasDecomposedUniformBoundedDensity`), fourth-order smoothness (`HasFourthOrderSmoothNoise`), SGDA/SEG Markov kernels, Lyapunov energy, merit/duality gaps, and Cesàro averages. |
| `Papers.arxiv_2306_16502.MarkovChainDefs` | Continuous-space Markov chain definitions (`IsTimeHomogeneousMarkovChain`, `IsPhiIrreducible`, recurrence, positive/Harris recurrence, `IsStronglyAperiodic`, `SatisfiesMinorization`, `IsSmallSet`, `IsPetiteSet`, `SatisfiesGeometricDrift`) and `prop:petite`. |
| `Papers.arxiv_2306_16502.ConvergenceSGDA` | Markov-chain representation of SGDA and SEG, `fact:norm`, finite-time SGDA convergence (`lem:exponentialSGDA`), and SGDA Lyapunov energy quasi-descent (`cor:energy`) across all `x₁ ∈ viSolutions V`. |
| `Papers.arxiv_2306_16502.Convergence` | SEG auxiliary & drift bounds (`prop:auxiliary`, `prop:drift`), SEG convergence (`lem:ratesSEG`), unified convergence (`thm:convergence`), SEG and unified energy quasi-descent (`cor:energy`), and the conditional-expectation counterexample. |
| `Papers.arxiv_2306_16502.Minorization` | One-step Lebesgue minorization on closed balls and energy sublevel sets (`lem:minor` / `lem:minor-app`) and the dependent-noise counterexample. |
| `Papers.arxiv_2306_16502.DriftProperties` | Geometric drift for `E` and `√E` (`cor:geomdrift` / `cor:geomdrift-app`), `volume`-irreducibility, strong aperiodicity, Harris and positive recurrence (`lem:properties` / `lem:properties-app`), and the fat-Cantor counterexample. |
| `Papers.arxiv_2306_16502.Ergodicity` | Quantitative geometric ergodicity in weighted total variation and stationary bias bounds (`thm:close` / `thm:close-app`). |
| `Papers.arxiv_2306_16502.Games` | Stationary anchor-gap `O(γ)` bounds, convex-concave game-value convergence (`eq:game_value_bound`), and duality-gap counterexamples. |
| `Papers.arxiv_2306_16502.GamesMerit` | Unconditional merit-gap `O(γ)` convergence (`thm:minmax` / `thm:app-minmax`) for SGDA and SEG across all `λ ≥ 0`, plus appendix counterexamples. |
| `Papers.arxiv_2306_16502.LimitTheorems` | Strong Law of Large Numbers (`cor:LLN`), Markov Chain CLT (`thm:CLT`, `thm:app-Limits`), `Main Result` synthesis (`thm_main_result`), joint non-vacuity witness, and the `L¹ \ L²` CLT counterexample. |
| `Papers.arxiv_2306_16502.Moments` | Moments of orders `k ∈ {1, 2, 3, 4}` for zero-shift SGDA (`lem:moments`). |
| `Papers.arxiv_2306_16502.BiasTaylor` | Ray Taylor remainder bounds, canonical 2- and 3-tensor operators, coercive Jacobian inverse, and covariance-tensor regularity API. |
| `Papers.arxiv_2306_16502.Extrapolation` | First-order step-size stationary bias expansion (`thm:bias_expansion` / `thm:app-bias_expansion`) and Richardson–Romberg `O(γ²)` bias refinement. |

Reusable paper-independent Markov-chain foundations added in `PaperLib`:
- `PaperLib.Probability.MarkovChain.WeightedPoisson`: Weighted Poisson equation solution,
  martingale-difference decomposition, and asymptotic variance limit identity under weighted
  total-variation geometric ergodicity.
- `PaperLib.Probability.MarkovChain.WeightedCLT`: Martingale-difference Central Limit Theorem
  and Markov Chain CLT for polynomially/Lyapunov-bounded observables.

## Claim-to-Formalization Correspondence

All declarations live in `namespace Papers.arxiv_2306_16502`.

| Source Item (`arXiv:2306.16502v1`) | Lean Declaration(s) | Module |
| --- | --- | --- |
| VI definition (`\label{eq:vi}`, `Body/Prelims.tex:11-20`) | `viSolutions`, `mem_viSolutions_iff_isVariationalInequalitySol` | `ProblemDefs` |
| Examples (`\label{ex:non-linear-systems}`, `ex:loss-min`, `ex:min-max`) | `nonlinearSystemRoots`, `lossMinOperator`, `mem_viSolutions_lossMinOperator_iff`, `saddleOperator`, `mem_viSolutions_saddleOperator_iff_isSaddlePointOn`, `isMonotoneOperatorOn_saddleOperator` | `ProblemDefs` |
| Assumptions (`\label{asm:solutionset}`, `asm:wqsm`, `asm:lipschitz-lineargrowth`) | `HasBoundedSolution`, `IsWQSM`, `HasLinearGrowth`, `IsLipschitzOp` | `ProblemDefs` |
| Remark after `\label{asm:wqsm}` (`Body/Prelims.tex:58`, see Note 1) | `IsWQSM.norm_sub_sq_le_of_mem_viSolutions`, `IsWQSM.norm_sub_sq_le_four_mul`, `exists_isWQSM_norm_sub_sq_gt_div` | `ProblemDefs` |
| Stochastic oracle & algorithms (`\label{asm:oracle}`, `eq:SGDA`, `eq:SEG`) | `IsFilteredSGDAOracle`, `IsFilteredSEGOracle`, `IsZeroMeanBoundedVarNoise`, `sgdaStep`, `segHalfStep`, `segStep`, `sgdaKernel`, `segKernel` | `Defs` |
| Markov-chain representation (`Appendix/App-convergence.tex:4-46`) | `isTimeHomogeneousMarkovChain_markovChainLaw_sgda`, `isTimeHomogeneousMarkovChain_markovChainLaw_seg`, `isTimeHomogeneousMarkovChain_of_sgda_prefixLaw`, `isTimeHomogeneousMarkovChain_of_seg_prefixLaw` | `ConvergenceSGDA` |
| `\label{fact:norm}` (`Appendix/App-convergence.tex:52-56`) | `fact_norm_add_three_sq` | `ConvergenceSGDA` |
| `\label{lem:exponentialSGDA}` (see Note 2) | `sgda_condExp_one_step`, `lem_exponentialSGDA`, `lem_exponentialSGDA_const`, `erratum_lem_exponentialSGDA_condExp` | `ConvergenceSGDA`, `Convergence` |
| `\label{prop:auxiliary}`, `\label{lem:ratesSEG}` (see Note 2) | `prop_auxiliary_seg`, `prop_drift_seg`, `seg_condExp_one_step`, `lem_ratesSEG`, `lem_ratesSEG_const` | `Convergence` |
| `\label{thm:convergence}` / `\label{app:thm:convergence}` | `thm_convergence` | `Convergence` |
| `\label{cor:energy}` / `\label{cor:energy_app}` | `lyapunovEnergy`, `cor_energy_sgda`, `cor_energy_seg`, `cor_energy`, `sgdaKernel_energy_quasi_descent`, `segKernel_energy_quasi_descent` | `Defs`, `ConvergenceSGDA`, `Convergence` |
| Main Result (`Body/Results.tex:4-6`) | `thm_main_result` | `LimitTheorems` |
| `\label{asm:uniformbound}` (see Note 3) | `HasDecomposedUniformBoundedDensity`, `LiteralWeakUniformBound`, `erratum_literalWeakUniformBound_not_minorized` | `Defs`, `Minorization` |
| `\label{lem:minor}` / `\label{lem:minor-app}` | `lem_minor_sgda`, `lem_minor_seg`, `lem_minor` | `Minorization` |
| `\label{cor:geomdrift}` / `\label{cor:geomdrift-app}` | `cor_geomdrift_sgda`, `cor_geomdrift_seg`, `cor_geomdrift` | `DriftProperties` |
| `\label{lem:properties}` / `\label{lem:properties-app}` (see Note 4) | `lem_properties_sgda`, `lem_properties_seg`, `lem_properties`, `erratum_positive_volume_empty_interior` | `DriftProperties` |
| `\label{thm:close}` / `\label{thm:close-app}` | `thm_close_sgda`, `thm_close_seg`, `thm_close` | `Ergodicity` |
| Cesàro mean (`Body/Results.tex:92-95`), `\label{cor:LLN}` | `cesaroMean`, `cesaroMeanIcc`, `cor_LLN_sgda`, `cor_LLN_seg`, `cor_LLN`, `cor_LLN_dirac` | `Defs`, `LimitTheorems` |
| `\label{thm:CLT}` / `\label{thm:app-Limits}` (see Note 5) | `thm_CLT_sgda`, `thm_CLT_seg`, `thm_CLT`, `thm_app_Limits`, `erratum_clt_L1_not_L2` | `LimitTheorems` |
| `\label{asm:monotone}`, `\label{thm:minmax}` / `\label{thm:app-minmax}` (see Note 6) | `IsMonotoneOp`, `meritGap`, `meritGap_nonneg`, `meritGap_nonneg_of_isWQSM`, `thm_minmax_sgda`, `thm_minmax_seg`, `thm_minmax`, `erratum_app_minmax_without_monotone`, `erratum_meritGap_gt_lip_norm_sub_sq` | `ProblemDefs`, `Defs`, `Games`, `GamesMerit` |
| Game value bound (`\label{eq:game_value_bound}`, `Body/Games.tex:32-37`, see Note 6) | `dualityGap`, `eq_game_value_bound_sgda`, `eq_game_value_bound_seg`, `erratum_dualityGap_gt_meritGap`, `erratum_dualityGap_unbounded` | `Defs`, `Games` |
| `\label{asm:fourth_noise}` (`Body/Extra.tex:9-13`) | `noiseCovOp`, `HasFourthOrderSmoothNoise` | `Defs` |
| `\label{lem:moments}` (`Appendix/App-extrapolation.tex:7-9`) | `lem_moments`, `sgda_markovChainLaw_moments`, `sgda_invariant_moment1_le`..`sgda_invariant_moment4_le` | `Moments` |
| `\label{thm:bias_expansion}` / `\label{thm:app-bias_expansion}` | `thm_bias_expansion` | `Extrapolation` |
| Richardson–Romberg bias refinement (`Body/Extra.tex:27-32`) | `vecCesaroMean`, `vecCesaroMeanIcc`, `richardsonRomberg_bias_refinement` | `Extrapolation` |
| Appendix A Markov chain definitions & `\label{prop:petite}` | `IsTimeHomogeneousMarkovChain`, `IsPhiIrreducible`, `IsChainRecurrent`, `IsChainPositiveRecurrent`, `IsChainHarrisRecurrent`, `IsStronglyAperiodic`, `SatisfiesMinorization`, `IsSmallSet`, `IsPetiteSet`, `IsSmallSet.isPetiteSet_dirac`, `SatisfiesGeometricDrift` | `MarkovChainDefs` |

## Formalization Notes

This section records verified mathematical discrepancies found in the compiled LaTeX source of
Emmanouil-Vasileios Vlatakis-Gkaragkounis, Angeliki Giannou, Yudong Chen, and Qiaomin Xie,
*"Stochastic Methods in Variational Inequalities: Ergodicity, Bias and Refinements"*
(`arXiv:2306.16502v1`, compiled from `Arxiv-Main.tex`). Every item below is backed by a formal
counterexample and sharp repair proved under standard Lean axioms in `Papers.arxiv_2306_16502`.
All downstream claims of the paper hold and are formally proved in full.

---

### 1. Pairwise solution-set diameter under WQSM (`Body/Prelims.tex:58`)

- **Location**: Remark following Assumption `\label{asm:wqsm}` (`Body/Prelims.tex:56-60`).
- **Source statement**: The remark states that `\label{eq:wqsm}` implies directly that
  $\|x_1^* - x_2^*\|^2 \le \lambda / \mu$ for any two solutions $x_1^*, x_2^* \in \mathcal{X}^*$.
- **Discrepancy**: Substituting an arbitrary solution $x_1 \in \mathcal{X}^*$ into the WQSM
  inequality anchored at $x^*$ yields $\|x_1 - x^*\|^2 \le \lambda / \mu$
  (`Papers.arxiv_2306_16502.IsWQSM.norm_sub_sq_le_of_mem_viSolutions`), so $\mathcal{X}^*$ lies
  in the closed ball of radius $\sqrt{\lambda / \mu}$ around $x^*$
  (`IsWQSM.viSolutions_subset_closedBall`). By the triangle inequality, two arbitrary solutions
  $x_1, x_2 \in \mathcal{X}^*$ satisfy $\|x_1 - x_2\|^2 \le 4\lambda / \mu$, and the bound
  $\lambda / \mu$ fails when $x_1, x_2$ sit on opposite sides of $x^*$.
- **Counterexample & repair**:
  - Counterexample: `Papers.arxiv_2306_16502.exists_isWQSM_norm_sub_sq_gt_div`
    (`Papers/arxiv_2306_16502/ProblemDefs.lean`) constructs a 1D operator satisfying
    `IsWQSM V 0 (1 / 2) (1 / 2)` with two solutions $x_1, x_2 \in \mathrm{viSolutions}\;V$ such that
    $\|x_1 - x_2\|^2 > \lambda / \mu$.
  - Sharp repair: `Papers.arxiv_2306_16502.IsWQSM.norm_sub_sq_le_four_mul` proves
    $\|x_1 - x_2\|^2 \le 4\lambda / \mu$ for all $x_1, x_2 \in \mathrm{viSolutions}\;V$, and
    `IsWQSM.viSolutions_eq_singleton_of_lam_zero` recovers uniqueness when $\lambda = 0$.

---

### 2. Conditional vs. unconditional expectation in finite-time convergence lemmas (`Appendix/App-convergence.tex:62,230`)

- **Location**: Lemma `\label{lem:exponentialSGDA}` (`Appendix/App-convergence.tex:60-65`) and
  Lemma `\label{lem:ratesSEG}` (`Appendix/App-convergence.tex:227-233`).
- **Source statement**: Both lemmas state the geometric multi-step inequality for the conditional
  expectation $\mathbb{E}[\|x_{t+1} - x^*\|^2 \mid \mathcal{F}_t]$ with the initial state
  $\|x_0 - x^*\|^2$ on the right-hand side.
- **Discrepancy**: Because the conditional expectation given $\mathcal{F}_t$ depends on the random
  iterate $x_t$ (not $x_0$), on an unbounded-noise trajectory (such as 1D Gaussian noise) the event
  that $\|x_t - x^*\|^2$ exceeds the deterministic right-hand side has positive probability, so the
  almost-sure conditional inequality fails. Taking total expectation in the one-step recursion
  yields the intended unconditional bound on $\mathbb{E}[\|x_{t+1} - x^*\|^2]$, with constants
  $(c, c')$ depending solely on step-sizes and problem parameters (independent of initial point
  $x_0$ and trajectory realization), which is what Theorem `\label{thm:convergence}` uses, while
  Corollary `\label{cor:energy}` holds conditionally for all $x_1 \in \mathcal{X}^*$ via the
  one-step quasi-descent recursion.
- **Counterexample & repair**:
  - Counterexample: `Papers.arxiv_2306_16502.erratum_lem_exponentialSGDA_condExp`
    (`Papers/arxiv_2306_16502/Convergence.lean`) constructs a 1D Gaussian SGDA chain satisfying all
    standing assumptions for which the conditional inequality fails on an event of positive
    probability at $t = 1$.
  - Repair: `Papers.arxiv_2306_16502.sgda_condExp_one_step` and `seg_condExp_one_step` prove the
    exact one-step conditional bounds; `lem_exponentialSGDA`, `lem_exponentialSGDA_const`,
    `lem_ratesSEG`, `lem_ratesSEG_const`, and `thm_convergence` prove the unconditional multi-step
    convergence bounds with `(c, c')` independent of initial state and probability space; and
    `cor_energy_sgda`, `cor_energy_seg`, and `cor_energy` prove one-step conditional quasi-descent
    uniformly across all `x₁ ∈ viSolutions V`.

---

### 3. Independence, tightness, and local uniformity in the noise decomposition (`Body/Results.tex:25`; `Appendix/App-minor.tex:34,59`)

- **Location**: Assumption `\label{asm:uniformbound}` (`Body/Results.tex:24-26`), its integral
  bound (`Appendix/App-minor.tex:34`), and the SEG minorization display in Lemma
  `\label{lem:minor-app}` (`Appendix/App-minor.tex:59`).
- **Source statement**: Assumption `\label{asm:uniformbound}` (`Body/Results.tex:25`) decomposes
  the noise as $U_t(x) = U_t^a(x) + U_t^b(x)$ where $U_t^a(x)$ has a Lebesgue density satisfying
  the pointwise-in-$t$ bound $\inf_{x \in C} p_{U_t^a(x)}(t) > 0$ for every bounded $C \subseteq
  \mathbb{R}^d$ and each $t \in \mathbb{R}^d$, without explicitly assuming independence of
  $U_t^a(x)$ and $U_t^b(x)$, uniform tightness of $U_t^b(x)$ on bounded $C$, or uniform positivity
  of $p_{U_t^a(x)}(t)$ jointly over bounded $(x, t) \in C \times K$ (needed in
  `Appendix/App-minor.tex:34` to integrate a strictly positive lower bound over $C(r)$).
- **Discrepancy**: Without independence between $U_t^a(x)$ and $U_t^b(x)$, one may take
  $U_t^b(x) = -U_t^a(x)$ with $U_t^a(x) \sim \mathcal{N}(0, 1)$, so $U_t(x) \equiv 0$ identically;
  the resulting deterministic SGDA transition kernel is a Dirac mass and violates both Lebesgue
  minorization on bounded sets and Lebesgue-irreducibility. Moreover, pointwise-in-$t$ positivity
  alone does not guarantee a positive integral infimum over bounded sets $C \times K$ as invoked at
  `Appendix/App-minor.tex:34`. In addition, `Appendix/App-minor.tex:59` contains a benign display
  typo evaluating $V(\rho)$ outside the outer $u_1$-integral.
- **Counterexample & repair**:
  - Counterexample: `Papers.arxiv_2306_16502.erratum_literalWeakUniformBound_not_minorized`
    (`Papers/arxiv_2306_16502/Minorization.lean`) shows that the literal uncoupled pointwise-in-$z$
    predicate `LiteralWeakUniformBound` is satisfied by the zero noise kernel, for which SGDA fails
    both minorization on `closedBall 0 1` and `volume`-irreducibility.
  - Repair: `Papers.arxiv_2306_16502.HasDecomposedUniformBoundedDensity`
    (`Papers/arxiv_2306_16502/Defs.lean`) formalizes the independent convolution decomposition
    $\nu_U(x) = \nu_a(x) * \nu_b(x)$ with uniform local density lower bound for $\nu_a$ on bounded
    $C \times K$ and uniform tightness for $\nu_b$ on bounded $C$. Under this condition,
    `lem_minor_sgda`, `lem_minor_seg`, and `lem_minor` (`Papers/arxiv_2306_16502/Minorization.lean`)
    prove full one-step Lebesgue minorization on arbitrary closed balls and Lyapunov energy sublevel
    sets (handling the SEG half step inside the outer $u_1$-integral).

---

### 4. Choice of irreducibility measure and open-ball claim in `lem:properties-app` (`Appendix/App-minor.tex:129,133`)

- **Location**: Proof of Lemma `\label{lem:properties-app}` (`Appendix/App-minor.tex:129-135`).
- **Source statement**: Line `129` states that the chain is $\varphi$-irreducible for any nonzero
  $\sigma$-finite measure $\varphi$ on $\mathbb{R}^d$, and line `133` asserts that any Borel set
  $A \subset \mathbb{R}^d$ with $\varphi(A) > 0$ contains an open ball.
- **Discrepancy**: First, for $\varphi = \delta_0$ (a nonzero finite measure), an absolutely
  continuous transition kernel assigns probability $0$ to $\{0\}$, so $\delta_0$-irreducibility
  fails. Second, even for Lebesgue measure $\varphi = \mathrm{vol}$, a Borel set of positive
  Lebesgue measure (such as a fat Cantor set) need not contain any non-empty open ball.
- **Counterexample & repair**:
  - Counterexample: `Papers.arxiv_2306_16502.erratum_positive_volume_empty_interior`
    (`Papers/arxiv_2306_16502/DriftProperties.lean`) constructs a Borel subset of
    `EuclideanSpace ℝ (Fin 1)` with strictly positive Lebesgue measure and empty interior.
  - Repair: `sgdaKernel_isPhiIrreducible_volume`, `segKernel_isPhiIrreducible_volume`, and
    `lem_properties` (`Papers/arxiv_2306_16502/DriftProperties.lean`) prove irreducibility with
    respect to Lebesgue measure `volume` (and hence with respect to the unique invariant measure
    `π`) directly via minorization on `A ∩ closedBall xStar (n + 1)` using $\sigma$-additivity,
    without assuming $A$ contains an open ball.

---

### 5. Integrability hypothesis for the restated CLT (`Appendix/App-minor.tex:224`)

- **Location**: Restated Theorem `\label{thm:app-Limits}` (`Appendix/App-minor.tex:222-238`,
  specifically line `224`).
- **Source statement**: When restating Theorems `\label{cor:LLN}` and `\label{thm:CLT}` together,
  line `224` assumes only $\pi(|\varphi|) < \infty$ for both the SLLN and the CLT, dropping the
  linear-growth condition $|\varphi(x)| \le L_\varphi (1 + \|x\|)$ stated in `\label{thm:CLT}`
  (`Body/Results.tex:109`).
- **Discrepancy**: Mere $L^1(\pi)$-integrability is sufficient for the SLLN (`cor_LLN`), but does
  not guarantee finite second moment $\pi(\varphi^2) < \infty$ or finiteness of the CLT asymptotic
  variance $\sigma_\varphi^2$.
- **Counterexample & repair**:
  - Counterexample: `Papers.arxiv_2306_16502.erratum_clt_L1_not_L2`
    (`Papers/arxiv_2306_16502/LimitTheorems.lean`) constructs the 1D Gaussian SGDA chain ($V = \mathrm{id}$,
    $\gamma = 1/2$, standard normal noise, unique invariant measure $\pi = \mathcal{N}(0, 1/3)$)
    and observable $\varphi(x) = \exp(x_0^2)$, proving `Integrable φ π` while
    `¬ Integrable (fun x ↦ (φ x) ^ 2) π` and
    `¬ Integrable (fun ω ↦ (cesaroSumIcc (fun x ↦ φ x - ∫ y, φ y ∂π) ω 1) ^ 2) (markovChainLaw π κ)`.
  - Repair: `thm_CLT_sgda`, `thm_CLT_seg`, `thm_CLT`, and `thm_app_Limits`
    (`Papers/arxiv_2306_16502/LimitTheorems.lean`) prove the SLLN under `Integrable φ π` and the
    CLT (with explicit asymptotic variance limit identity) under the linear-growth hypothesis of
    `Body/Results.tex:109`.

---

### 6. Min-max games restatement, merit-gap step, and duality-gap comparison (`Body/Games.tex:30`; `Appendix/App-convexconcave.tex:9,37,44-53`)

- **Location**: `Body/Games.tex:30` and `Appendix/App-convexconcave.tex`:
  - `Appendix/App-convexconcave.tex:9`: restatement of `\label{thm:minmax}` omits Assumption
    `\label{asm:monotone}` (`Body/Games.tex:8-15`).
  - `Appendix/App-convexconcave.tex:37`: intermediate bound claiming $\mathrm{Gap}_V(x) \le \ell \|x - x^*\|^2$ in the proof
    of `\label{thm:app-minmax}`.
  - `Body/Games.tex:30` and `Appendix/App-convexconcave.tex:44-53`: claim that the unconstrained convex-concave duality gap satisfies
    $\mathrm{Duality\text{-}Gap}_f(\theta, \varphi) \le \mathrm{Gap}_V(\theta, \varphi)$ where
    $V = (\nabla_\theta f, -\nabla_\varphi f)$ is the saddle-point operator.
- **Discrepancies**:
  - **(a)** Without monotonicity, a 1D non-monotone WQSM operator with two
    solutions can have $\mathrm{Gap}_V(x)$ bounded below by a positive constant independent of
    $\gamma$ on the stationary distribution, refuting the $O(\gamma)$ bound.
  - **(b)** When $\lambda > 0$ (non-unique solutions), $\mathrm{Gap}_V(x)$ maximizes
    $\langle V(x), x - x' \rangle$ over all $x' \in \mathcal{X}^*$, not just $x' = x^*$; near $x^*$
    where $\|x - x^*\|^2$ is small while $\langle V(x), x^* - x' \rangle > 0$ for another solution
    $x' \in \mathcal{X}^*$, $\mathrm{Gap}_V(x)$ can strictly exceed $\ell \|x - x^*\|^2$.
  - **(c)** For a convex-concave saddle function $f(\theta, \varphi)$, the unconstrained
    $\mathrm{Duality\text{-}Gap}_f(\theta, \varphi) = \sup_{\varphi'} f(\theta, \varphi') -
    \inf_{\theta'} f(\theta', \varphi)$ takes extrema over the entire ambient space
    $\mathbb{R}^{d_1} \times \mathbb{R}^{d_2}$, whereas $\mathrm{Gap}_V(\theta, \varphi)$
    maximizes $\langle V(\theta, \varphi), (\theta, \varphi) - z^* \rangle$ only over the solution
    set $\mathcal{X}^*$. For the strongly convex-concave quadratic
    $f(\theta, \varphi) = \frac{1}{2}\|\theta\|^2 + 2\langle \theta, \varphi \rangle -
    \frac{1}{2}\|\varphi\|^2$ on $\mathbb{R} \times \mathbb{R}$ (satisfying WQSM with $\mu = 1,
    \lambda = 0$, Lipschitzness, linear growth, and monotonicity), at $(1, 0)$ we have
    $\mathrm{Duality\text{-}Gap}_f(1, 0) = 5/2 > 1 = \mathrm{Gap}_V(1, 0)$. For the bilinear game
    $f(\theta, \varphi) = \langle \theta, \varphi \rangle$, $\mathrm{Duality\text{-}Gap}_f(1, 0)$
    is unbounded above while $\mathrm{Gap}_V(1, 0) = 0$.
- **Counterexamples & repairs**:
  - Counterexamples:
    - `Papers.arxiv_2306_16502.erratum_app_minmax_without_monotone`
      (`Papers/arxiv_2306_16502/GamesMerit.lean`): constructs a 1D non-monotone WQSM operator
      violating the $O(\gamma)$ merit-gap conclusion of `\label{thm:app-minmax}`.
    - `Papers.arxiv_2306_16502.erratum_meritGap_gt_lip_norm_sub_sq`
      (`Papers/arxiv_2306_16502/GamesMerit.lean`): exhibits a monotone Lipschitz WQSM operator
      with $\lambda > 0$ and a point $x$ where `meritGap V x > ell * ‖x - x*‖ ^ 2`.
    - `Papers.arxiv_2306_16502.erratum_dualityGap_gt_meritGap` and
      `Papers.arxiv_2306_16502.erratum_dualityGap_unbounded`
      (`Papers/arxiv_2306_16502/Games.lean`): exhibit, respectively, a strongly convex-concave
      quadratic with $\mathrm{Duality\text{-}Gap}_f > \mathrm{Gap}_V$ and the bilinear game
      $f(\theta, \varphi) = \langle \theta, \varphi \rangle$ where $\mathrm{Duality\text{-}Gap}_f$
      is unbounded above while $\mathrm{Gap}_V$ is finite.
  - Repairs & full downstream theorems:
    - `Papers.arxiv_2306_16502.monotoneOp_meritGap_le_span_simplex`, `thm_minmax_sgda`,
      `thm_minmax_seg`, and `thm_minmax` (`Papers/arxiv_2306_16502/GamesMerit.lean`) prove
      Theorem `\label{thm:minmax}` unconditionally for all $\lambda \ge 0$ under Assumption
      `\label{asm:monotone}` via a finite-dimensional span-simplex reduction, bypassing the
      invalid line-`37` step.
    - `Papers.arxiv_2306_16502.eq_game_value_bound_sgda` and `eq_game_value_bound_seg`
      (`Papers/arxiv_2306_16502/Games.lean`) prove the game-value convergence bound
      `\label{eq:game_value_bound}` (`Body/Games.tex:32-37`) directly from the stationary
      merit-gap / anchor-gap inequality and convex-concave first-order inequalities without
      passing through the invalid `dualityGap ≤ meritGap` intermediate inequality.

# Formalization of `arXiv:2311.07411v3`: A Large Deviations Perspective on Policy Gradient Algorithms

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Large Deviations Perspective on Policy Gradient Algorithms*
- **Author(s)**: Wouter Jongeneel, Daniel Kuhn, Mengmeng Li
- **Copyright**: Copyright © 2023 Wouter Jongeneel, Daniel Kuhn, Mengmeng Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07411 (`arXiv:2311.07411v3`, submitted 2023-11-13); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers **every** compiled assumption, lemma, theorem, and corollary (Assumptions 1–4, Lemmas 1–3, Theorems 1–3, and Corollary 1 including the power-$p$ escort policy parametrization specialization) from Jongeneel, Kuhn, and Li, *A Large Deviations Perspective on Policy Gradient Algorithms* (`mainVDec9.tex`, `arXiv:2311.07411v3`), **under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)** with zero additional axioms.

All declarations in `Papers/arxiv_2311_07411/` reside strictly inside `namespace Papers.arxiv_2311_07411`. Paper-independent Markov decision process, softmax policy gradient, Polyak–Łojasiewicz, and Euclidean Gärtner–Ellis infrastructure lives in reusable `PaperLib/` modules.

To verify joint non-vacuity across Sections 2–5 under all standing assumptions of `mainVDec9.tex`, [`RademacherWitness.lean`](Papers/arxiv_2311_07411/RademacherWitness.lean) proves an end-to-end realization theorem (`exists_fin_two_spg_ldp_witness`) on a non-degenerate two-state, two-action discounted MDP ($\gamma = 1/2 \in (0, 1)$, distinct action costs, and nontrivial Rademacher gradient noise).

Four statement discrepancies in `arXiv:2311.07411v3`—the entropy-regularization sign in Section 2, the omitted $(1-\gamma)$ effective-horizon factor in Lemma 2, the omitted $\mu$ factor in the first $t_0$ threshold of Lemma 3, and the state-shift kernel forcing both row-centered projection onto $\mathrm{im}(P_0)$ and conditional-LMGF shift invariance `hκ_shift` (when $L_\Lambda > 0$) in Theorems 1–2 and Corollary 1—are documented with compiling `Fin 2 × Fin 2` counterexamples ($\gamma \in (0, 1)$) in [Formalization Notes](#formalization-notes), [`Errata.lean`](Papers/arxiv_2311_07411/Errata.lean), and [`ErrataShift.lean`](Papers/arxiv_2311_07411/ErrataShift.lean), and their repairs are reflected in the formalized theorem statements.

## Module Inventory

### Paper-Independent `PaperLib/` Modules

- [`SoftmaxPolicy.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Decision/MarkovDecisionProcess/SoftmaxPolicy.lean): finite discounted MDPs, Bellman operators, entropy-regularized cost/reward objectives, Gibbs/softmax policies, row-centering projection `rowCenterLogits`, and escort logit parametrizations.
- [`SoftmaxPolicyGradient.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Decision/MarkovDecisionProcess/SoftmaxPolicyGradient.lean): explicit softmax regularized policy gradient `softmaxRegGrad`, $L_1$-smoothness, Hessian `softmaxOptHessian` at $\theta^\star_\tau$, and $C^3$ regularity.
- [`SoftmaxPolyakLojasiewicz.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Decision/MarkovDecisionProcess/SoftmaxPolyakLojasiewicz.lean): soft performance-difference identity and non-uniform Polyak–Łojasiewicz modulus `softmaxPlConst` with sharp $(1-\gamma)$ dependence.
- [`EuclideanGartnerEllis.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/LargeDeviations/EuclideanGartnerEllis.lean): Fenchel–Legendre transform `fenchelLegendre`, goodness and unique-zero criteria, exponential tightness from local quadratic CGF bounds, and Borel/shifted Gärtner–Ellis upper bounds.

### Paper Modules (`Papers/arxiv_2311_07411/`)

- [`Papers/arxiv_2311_07411/`](Papers/arxiv_2311_07411/): root module re-exporting all modules below.
- [`Defs.lean`](Papers/arxiv_2311_07411/Defs.lean): optimal parameter set (`optimalParamSet`), warm-start exploration (`IsWarmStart`, Assumption 1), stochastic policy gradient iterates (`spgIterate`), zero-mean Markov noise (`IsMarkovZeroMeanNoise`, Assumption 2), conditional LMGF (`condLMGF`), sub-Gaussian noise (`IsSubGaussianNoise`, Assumption 3), Lipschitz conditional LMGF (`IsLipschitzCondLMGF`, Assumption 4), and `Fin 2 × Fin 2` Rademacher witness.
- [`SmoothnessAndMGF.lean`](Papers/arxiv_2311_07411/SmoothnessAndMGF.lean): Lemma 1 (`exists_smooth_mdpRegCostValue_softmax`), gradient-norm suboptimality bound, and conditional norm-squared MGF bound (`condNormSqMGF_le_exp_of_isSubGaussianNoise`).
- [`PolyakLojasiewicz.lean`](Papers/arxiv_2311_07411/PolyakLojasiewicz.lean): Lemma 2 (`softmaxPlConst_pl_ineq_of_warmStart`) and high-probability uniform PL trajectory floor (`exists_pos_softmaxPlConst_spgIterate_prob_ge`, `exists_pos_softmaxPlConst_spgIterate_prob_ge_of_sched`) via Doob's $L^2$ maximal inequality.
- [`PrefixSuboptMGF.lean`](Papers/arxiv_2311_07411/PrefixSuboptMGF.lean): prefix PL superlevel events (`plPrefixEvent`), Harvey et al. Claim A.7 (`harvey_claim_a7`), and one-step suboptimality MGF recursions.
- [`ExponentialBound.lean`](Papers/arxiv_2311_07411/ExponentialBound.lean): exponential MGF induction (`exp_subopt_mgf_induction_le`), Lemma 3 (`exp_subopt_upper_bound_at`, `exp_subopt_upper_bound_prefix`, `exp_subopt_upper_bound_le_T`, `exists_pos_softmaxPlConst_exp_subopt_upper_bound`), quadratic growth (`exists_quadGrowth_rowCentered_of_softmaxPlConst_ge`), and parameter ball tail bound (`exp_rowCentered_ball_tail_bound`).
- [`SpectralSchedule.lean`](Papers/arxiv_2311_07411/SpectralSchedule.lean): spectral diagonalization of `softmaxOptHessian` on `rowCenterSubmodule`, backward dual vector schedule (`hessStepDualVec`), and limiting power-scaled operator (`hessPowerScale`).
- [`SequenceSandwich.lean`](Papers/arxiv_2311_07411/SequenceSandwich.lean): Bajovic et al. (2023) Lemma 2 product sandwich bounds and uniform dual-vector norm estimates.
- [`CumulantSchedule.lean`](Papers/arxiv_2311_07411/CumulantSchedule.lean): Bajovic et al. (2023) Lemma C.3 Riemann-sum to integral limit, outer Gaussian tail integral bound, and $C^3$ Taylor remainder estimates.
- [`ShiftScheduleBridge.lean`](Papers/arxiv_2311_07411/ShiftScheduleBridge.lean): global uniform PL event (`plGlobalEvent`), Hessian spectral threshold $1 < \eta \rho_i$ (`one_lt_eta_mul_rowCenterHessianEigenvalues_of_prob_pos`), and $-1 < t_0$ shift bridge.
- [`FiniteHorizonLMGF.lean`](Papers/arxiv_2311_07411/FiniteHorizonLMGF.lean): `limitingK`, `plQuadGrowthConst`, `limitingLMGFRemainder`, and finite-horizon unrolling (`lintegral_exp_inner_rowCentered_pref_le`).
- [`LimitingLMGF.lean`](Papers/arxiv_2311_07411/LimitingLMGF.lean): Theorem 1 (`limitingLMGF`, `limitingLMGF_upper_bound`) and conditioned CGF boundedness.
- [`LargeDeviations.lean`](Papers/arxiv_2311_07411/LargeDeviations.lean): rate function `limitingRateFn`, Theorem 2 (`spg_conditioned_ldp_upper_bound`, `spg_highProb_ldp_upper_bound`), Theorem 3 (`contraction_goodRateFunction`), Corollary 1 (`spg_contraction_ldp_upper_bound`, `spg_contraction_shift_ldp_upper_bound`), and power-$p$ escort specialization (`spg_escort_contraction_ldp_upper_bound`).
- [`RademacherWitness.lean`](Papers/arxiv_2311_07411/RademacherWitness.lean): joint `Fin 2 × Fin 2` witness (`exists_fin_two_spg_ldp_witness`) verifying Assumptions 1–4, Lemmas 1–3, Theorems 1–3, and Corollary 1 (`p = 2`) with strictly positive exponential decay rates.
- [`Errata.lean`](Papers/arxiv_2311_07411/Errata.lean): compiling `Fin 2 × Fin 2` counterexamples for Errata 1–4 (Section 2 sign, Lemma 2 horizon factor, Lemma 3 missing $\mu$, and unprojected Theorem 1–2 Hessian/walk failure).
- [`ErrataShiftSetup.lean`](Papers/arxiv_2311_07411/ErrataShiftSetup.lean), [`ErrataShiftMGF.lean`](Papers/arxiv_2311_07411/ErrataShiftMGF.lean), [`ErrataShift.lean`](Papers/arxiv_2311_07411/ErrataShift.lean): state-dependent Rademacher kernel setup, lower/upper tilted MGF bounds, and counterexample (`erratum_4_projected_requires_shift_invariance_fin_two`) showing row-centered Theorems 1–2 fail when $L_\Lambda > 0$ without `hκ_shift`.

## Formalization Notes

This document records the mathematical statement discrepancies found while formalizing Jongeneel,
Kuhn, and Li, *A Large Deviations Perspective on Policy Gradient Algorithms* (`arXiv:2311.07411v3`,
compiled source `mainVDec9.tex`, submitted 2023-11-13). Each item is
accompanied by a compiling counterexample under all standing paper assumptions in
[`Papers/arxiv_2311_07411/Errata.lean`](Papers/arxiv_2311_07411/Errata.lean) or
[`Papers/arxiv_2311_07411/ErrataShift.lean`](Papers/arxiv_2311_07411/ErrataShift.lean), and the corresponding repair used
across the formalization.

### 1. Entropy-Regularization Sign in the Cost Objective (`mainVDec9.tex`, line 150)

- **Source statement**: Section 2 defines
  $V^\pi_\tau(\rho) := V^\pi(\rho) + \tau \cdot \mathbb{H}(\rho, \pi)$ while minimizing
  $V^\pi_\tau(\rho)$ over stationary policies $\pi \in \Pi$.
- **Discrepancy**: Because $\mathbb{H}(\rho, \pi) \ge 0$ vanishes on deterministic policies and is
  strictly positive on every full-support softmax policy $\pi_\theta$, adding $+\tau\,\mathbb{H}$
  penalizes rather than rewards entropy when minimizing cost, leaving no softmax parameter
  $\theta^\star$ minimizing $V^{\pi_\theta}_\tau(\rho)$ (contrast the $-c$ reward convention in
  Mei et al. 2020, and note that line 170 and Lemma 2 in `mainVDec9.tex` implicitly assume the
  exploration-promoting objective $V^\pi(\rho) - \tau\,\mathbb{H}(\rho, \pi)$).
- **Counterexample**:
  `Papers.arxiv_2311_07411.erratum_1_plus_entropy_no_softmax_min` exhibits a two-state,
  two-action MDP with zero cost, $\gamma = 1/2$, $\tau = 1$, and uniform initial distribution
  $\rho$ where no $\theta^\star$ minimizes $V^{\pi_\theta}_\tau(\rho)$ under the $+\tau\,\mathbb{H}$
  sign.
- **Formalization repair**: [`mdpRegCostValue`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Decision/MarkovDecisionProcess/SoftmaxPolicy.lean)
  uses $V^\pi(\rho) - \tau\,\mathbb{H}(\rho, \pi)$, matching the policy gradient formula on line 170
  and guaranteeing global optimality of `softmaxOptLogits`.

### 2. Omitted Horizon Factor $(1 - \gamma)$ in Lemma 2 (`mainVDec9.tex`, line 236)

- **Source statement**: Lemma 2 states
  $\|g(\theta)\|_2^2 \ge \mu(\theta)\bigl(V^\theta_\tau(\rho) - V^{\theta^\star}_\tau(\rho)\bigr)$
  with
  $\mu(\theta) = 2\tau |\mathcal{S}|^{-1} \min_s \rho(s) \min_{s,a} \pi_\theta(a \mid s)^2 \|d^{\pi_{\theta^\star}}_\rho / \rho\|_\infty^{-1}$.
- **Discrepancy**: In discounted MDPs, the normalized visitation measure $d^\pi_\rho$ introduces a
  factor $(1 - \gamma)$ relative to the unnormalized occupancy measure appearing in the gradient
  (line 170) and soft performance-difference bound (Mei et al. 2020, Lemma 15), so the modulus
  without $(1 - \gamma)$ can overestimate the true Polyak–Łojasiewicz constant by $(1 - \gamma)^{-1}$.
- **Counterexample**:
  `Papers.arxiv_2311_07411.erratum_2_pl_missing_horizon_factor` exhibits a two-state, two-action
  MDP with $\gamma = 99/100$, $\tau = 1$, and uniform $\rho$ where the un-scaled quantity
  `μPaper = softmaxPlConst / (1 - γ)` strictly violates the PL inequality at $\theta = 0$.
- **Formalization repair**:
  [`softmaxPlConst`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Decision/MarkovDecisionProcess/SoftmaxPolyakLojasiewicz.lean)
  includes the exact $(1 - \gamma)$ factor, matching Mei et al. (2020, Lemma 15).

### 3. Omitted Factor $\mu$ in the First $t_0$ Lower Bound of Lemma 3 (`mainVDec9.tex`, line 307)

- **Source statement**: Lemma 3 requires
  $t_0 \ge \max\bigl\{\frac{\eta^2 L_1}{(\mu\eta - 1) - B_0 C_0 \eta^2} - 1, \dots\bigr\}$
  and defines $K$ via the denominator $1 - (a_t + B_0 C_0 b_t^2)$ in eq. `(equ:K)`.
- **Discrepancy**: The numerator in the first term omits the factor $\mu$ (whereas the proof on
  line 393 correctly writes $\mu\eta^2 L_1$). When $\mu > 1$, satisfying line 307 without $\mu$
  allows $a_1 + B_0 C_0 b_1^2 \ge 1$, making $1 - (a_1 + B_0 C_0 b_1^2) < 0$ and the expression
  $2 c_1 C_{\mathsf{M}} / (1 - (a_1 + B_0 C_0 b_1^2))$ negative.
- **Counterexample**:
  `Papers.arxiv_2311_07411.erratum_3_lemma3_missing_mu_in_t0` exhibits a two-state, two-action
  Rademacher SPG realization with $\gamma = 1/2 \in (0, 1)$, $\tau = 32$, $L_1 = 64$, $\mu = 3/2$,
  $\eta = 2$, $\sigma = 1/1000$, $C = 2$, $\varepsilon = 1/2$, $\Delta = 1$, and $t_0 = 190$
  satisfying every hypothesis of Lemma 3 (including the line-307 bound without $\mu$) where
  $1 - (a_1 + B_0 C_0 b_1^2) < 0$.
- **Formalization repair**: [`PrefixSuboptMGF.lean`](Papers/arxiv_2311_07411/PrefixSuboptMGF.lean),
  [`ExponentialBound.lean`](Papers/arxiv_2311_07411/ExponentialBound.lean), and [`LimitingLMGF.lean`](Papers/arxiv_2311_07411/LimitingLMGF.lean)
  use the sharp lower bound $\frac{\mu\eta^2 L_1}{(\mu\eta - 1) - B_0 C_0 \eta^2} - 1 \le t_0$
  matching line 393.

### 4. Shift Invariance, Hessian Kernel, and Row-Centered Projection in Theorems 1–2 (`mainVDec9.tex`, lines 460–608)

- **Source statement**: Theorem 1 invokes
  $\eta \lambda_{\min}(H(\theta^\star)) > 1$ for $H(\theta^\star) = \nabla^2 V^{\pi_{\theta^\star}}_\tau(\rho)$,
  and Theorem 2 states the LDP upper bound for the unprojected iterates
  $(\theta_t - \theta^\star)_t$ with good rate function $I = \Psi^*$ satisfying $I(0) = 0$ and
  $I(\theta') > 0$ for all $\theta' \ne 0$.
- **Discrepancy**: Because $\pi_\theta$ is invariant under state-only logit shifts
  $\theta(s, a) \mapsto \theta(s, a) + b(s)$, every state-constant direction $u_0 \in \ker P_0$
  satisfies $H(\theta^\star) u_0 = 0$ and $\langle u_0, g(\theta)\rangle = 0$. Consequently:
  1. $H(\theta^\star)$ is singular on $\mathbb{R}^{|\mathcal{S}||\mathcal{A}|}$, so no global
     $\mu_H > 0$ satisfies $\eta \mu_H > 1$;
  2. when gradient noise $Z_t$ has non-zero component along $\ker P_0$, the unprojected coordinate
     $\langle u_0, \theta_t - \theta^\star\rangle$ executes a driftless random walk whose probability
     outside $\{x \mid \|x\|_2 \ge \eta_1 / 2\}$ remains at least $1/32$ for all $t$, contradicting
     an LDP upper bound with a good rate function having unique zero at $0$; and
  3. even after projecting iterates onto $\Delta_t = P_0 \theta_t - \theta^\star_\tau \in \mathrm{im}(P_0)$,
     when $L_\Lambda > 0$ in Assumption 4, the kernel component $(I - P_0)\theta_t$ remains undamped
     and Assumption 1 allows $\theta_1 \equiv \theta^\star_\tau + b \in \Theta^\star$ for any
     $b \in \ker P_0$. Thus $\Lambda(\lambda; \theta_t)$ need not approach $\Lambda(\lambda; \theta^\star_\tau)$
     (nor need $\Lambda(\lambda; \theta_t) - \Lambda(\lambda; P_0\theta_t)$ vanish) unless the
     conditional LMGF is invariant under state-only shifts ($L_\Lambda = 0$ or
     $\Lambda(v; P_0 \theta) = \Lambda(v; \theta)$ for all $v, \theta$).
- **Counterexamples**:
  - `Papers.arxiv_2311_07411.erratum_4_hessian_not_pos_def_fin_two` constructs a non-trivial
    `Fin 2 × Fin 2` MDP where $u_0 \ne 0$ lies in $\ker H(\theta^\star)$ while
    $H(\theta^\star)$ is strictly positive definite on the row-centered complement $\mathrm{im}(P_0)$.
  - `Papers.arxiv_2311_07411.erratum_4_unprojected_ldp_false_fin_two` proves that for the
    `Fin 2 × Fin 2` Rademacher SPG process at any $\eta > 0, t_0 \ge 0$, the unprojected residual
    $\theta_{n+1} - \theta^\star$ satisfies $1/32 \le \mathbb{P}(\|\theta_{n+1} - \theta^\star\|_2 \ge \eta_1 / 2)$
    for all $n$ and therefore admits no good rate function vanishing solely at $0$.
  - `Papers.arxiv_2311_07411.erratum_4_projected_requires_shift_invariance_fin_two`
    ([`ErrataShift.lean`](Papers/arxiv_2311_07411/ErrataShift.lean)) exhibits a `Fin 2 × Fin 2` MDP with $\gamma = 1/2 \in (0, 1)$,
    $L_\Lambda = (1/1000)^2 > 0$, and deterministic warm start $\theta_1 \equiv b \in \ker P_0$ ($\|b\| = 1$)
    satisfying Assumptions 1–4, Lemma 3's $t_0$ thresholds, $1 - \varepsilon / 6 \le \mathbb{P}(E_\mu)$, and
    $\Lambda(v; \theta^\star_\tau) = 0 < \Lambda(v; \theta_1)$, yet violating **both** the row-centered
    Theorem 1 LMGF bound and the row-centered Theorem 2 LDP upper bound (`HasLDP` fails).
- **Formalization repair**: Theorems 1–2 and Corollary 1 are formalized on the orthogonal
  row-centered residual $\Delta_t = P_0 \theta_t - \theta^\star_\tau$ (in $\mathrm{im}(P_0)$, where
  $\pi_{\theta_t} = \pi_{P_0 \theta_t}$ and $H(\theta^\star_\tau)|_{\mathrm{im}(P_0)}$ is strictly
  positive definite) under the additional shift-invariance condition
  `(hκ_shift : L_Λ = 0 ∨ ∀ v θ, condLMGF κ v (rowCenterLogits θ) = condLMGF κ v θ)`.

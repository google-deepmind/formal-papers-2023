# Computing Unique Information for Poisson and Multinomial Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Chaitanya Goswami, Amanda Merkley, Pulkit Grover
- **Title**: *Computing Unique Information for Poisson and Multinomial Systems*
- **Preprint**: `arXiv:2305.07013v1` (2023), https://arxiv.org/abs/2305.07013

## Scope & Verification

All compiled definitions, constructions, lemmas, theorems, corollaries, and proofs of
`arXiv:2305.07013v1` are formalized inside `namespace Papers.arxiv_2305_07013` and exported via
`Papers/arxiv_2305_07013/`. Every declaration is proved under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and
zero unproved conjecture hypotheses. Four mathematical discrepancies in the compiled preprint
(Corollary 1 `\myleq` (`<`), Lemma 4 full-tuple vs. $(k_2 - 1)$-prefix support, Appendix B eq. (85)
omitted minus sign, and Theorem 2 proof eqs. (21), (23)–(24) boundary cases) are documented in
`## Formalization Notes` together with compiling counterexamples and amended theorems.

## Module Map

| Module | Paper Sections | Summary of Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_07013/BivariatePID.lean` | Section II-B | Marginal projections, coupling family $\Delta_P$, conditional slices $Q(M, Z \mid Y = y)$ and $Q(M, Y \mid Z = z)$, countable conditional mutual information, BROJA unique information $UI(M; Z \setminus Y)$ and $UI(M; Y \setminus Z)$, `swapYZ` symmetry, and `BivariatePID` identities |
| `Papers/arxiv_2305_07013/PartialInformation.lean` | Section II-B | Countable-conditioning mutual information chain rules, disintegration bridges `condMutualInfoM{Z,Y}_eq_condMutualInfoRV` and `eUniqueInfoM{ZY,YZ}_eq_iInf_condMutualInfoRV` to `InformationTheory.condMutualInfoRV`, BROJA redundancy consistency, strict positivity for $I(M; Y) < I(M; Z)$, and `brojaPID` |
| `Papers/arxiv_2305_07013/MarkovChainCoupling.lean` | Section II-B, Section III-B (Lemma 1), Appendix A-A | 3-stage Markov chain couplings $M \to Y \to Z$ and $M \to Z \to Y$ in $\Delta_P$, Lemma 1 (`uniqueInfoMZY_eq_zero_of_markovChain_in_deltaP`), and vanishing BROJA unique information under `ProbabilityTheory.IsBlackwellSufficient` |
| `Papers/arxiv_2305_07013/PoissonIncidence.lean` | Section II-A, Appendices A-B & B | Ordered tuple sets $\mathbb{A}_j^d$ (`OrderedTuple`, `StrictMonoTuple`), incidence sets $\mathbb{B}_{jl}^d$, binary incidence matrices $A = [A_1 \dots A_{d'}]$ and $A' = [A_2 \dots A_{d'}]$, column-sum identity, and generator fiber bijection $\mathcal{S}_{\mathbf{k}} \simeq C(\mathbf{k})$ |
| `Papers/arxiv_2305_07013/MultivariatePoisson.lean` | Section II-A, Appendix B | Generator and truncated multivariate Poisson laws $\mathrm{Poisson}(d, d', \boldsymbol{\Lambda})$, closed-form PMF derivation (`multivariatePoissonMeasure_real_singleton_eq_closed_form`), Appendix B eq. (85) minus-sign counterexample, and $d' = 1$, $d = d' = 1$, $d = d' = 2$ specializations |
| `Papers/arxiv_2305_07013/PoissonPosterior.lean` | Section III-A, Section III-B (Lemma 2), Appendix A-B | Power-scaled generator rates $\Lambda_\alpha(m) = \gamma_\alpha m^{|\alpha|}$, Markov channels `poissonGenKernel` and `poissonChannelKernel`, $m$-cancelled fiber weights, and Lemma 2 proving posterior generator independence $P(\mathbf{Y}^g \mid \mathbf{Y}, M) = P(\mathbf{Y}^g \mid \mathbf{Y})$ |
| `Papers/arxiv_2305_07013/PoissonThinning.lean` | Section III-B (Lemma 3), Appendix A-C (Lemma 5) | Multinomial thinning simplex `poissonThinSimplex`, degree-$n$ independent Poisson thinning (`indepPoissonThin_mem_deltaP`, Lemma 5), and multi-degree blockwise product-of-multinomials thinning (`blockPoissonThin_mem_deltaP`, `finBlockPoissonThin_mem_deltaP`, Lemma 3) |
| `Papers/arxiv_2305_07013/PoissonSystem.lean` | Section III-A, Section III-B (Theorem 1) | Multivariate Poisson broadcast systems (`IsPoissonBroadcast`, `poissonBroadcastMeasure`), 5-stage degradation kernel $\mathbf{Y} \to \mathbf{Y}^g \to \mathbf{Z}^g \to \mathbf{Z}$, Blackwell sufficiency on $\mathbb{R}_{\ge 0}$, Theorem 1 (`uniqueInfoMZY_eq_zero_of_isPoissonBroadcast`), and closed-form PID atom recovery |
| `Papers/arxiv_2305_07013/PoissonCorollary.lean` | Section III-B (Corollary 1) | Independent-channel specializations (`cor_indep_poisson_uniqueInfoMZY_eq_zero`, `cor_indep_poisson_uniqueInfoMYZ_eq_zero`), UI trichotomy, Blackwell totality, $RI = \min$, counterexample to literal `<` (`counterexample_cor_indep_poisson_lt`), and bivariate dependent witness (`dependentBivariatePoissonWitness`) |
| `Papers/arxiv_2305_07013/MultinomialChannel.lean` | Section II-A (eq. (8)), Section IV | Multinomial observation channel $n \mapsto \mathrm{Multinomial}(n, \mathbf{p})$ (`multinomialChannelKernel`), conditionally independent broadcast measure, $(k_2 - 1)$-prefix projection `prefixProj`, and thinned simplex $\mathbf{q}^*$ (`thinnedSimplex`) |
| `Papers/arxiv_2305_07013/MultinomialThinning.lean` | Section IV (Lemma 4), Appendix A-D | Multinomial sub-vector thinning in both full-$k_2$-tuple replenished form (`bind_multinomialMeasure_multinomialThinKernel`) and $(k_2 - 1)$-prefix marginal form (`bind_multinomialMeasure_map_prefixProj`), plus counterexample `not_bind_multinomialMeasure_unreplenished_eq` |
| `Papers/arxiv_2305_07013/MultinomialSystem.lean` | Section IV (Theorem 2) | Minimum simplex weights, rescaled target vector $\mathbf{p}_Z^*$, Blackwell sufficiency & totality, Theorem 2 (`uniqueInfoMZY_multinomial_eq_zero`), unconditional zero-UI disjunction, refutation of proof eqs. (23)–(24) (`not_sum_nonMinClassFinset_ge_weights_one`), closed-form PID atoms, and $s_Y = 3, s_Z = 2$ non-vacuity check |

## Key Formalized Results

- **Closed-form PMF of truncated multivariate Poisson** (Section II-A, eq. (5); Appendix B, eq. (92);
  `MultivariatePoisson.lean`):
  `Papers.arxiv_2305_07013.multivariatePoissonMeasure_real_singleton_eq_closed_form`
- **Bivariate PID, chain rule & disintegration bridge** (Section II-B; `BivariatePID.lean`,
  `PartialInformation.lean`):
  `Papers.arxiv_2305_07013.condMutualInfoMZ_eq_condMutualInfoRV`,
  `Papers.arxiv_2305_07013.eUniqueInfoMZY_eq_iInf_condMutualInfoRV`,
  `Papers.arxiv_2305_07013.mutualInfo_marginalMY_add_eUniqueInfoMZY_eq`,
  `Papers.arxiv_2305_07013.brojaPID`
- **Lemma 1 — Markov chain optimality in $\Delta_P$** (Section III-B, Lemma 1; Appendix A-A;
  `MarkovChainCoupling.lean`):
  `Papers.arxiv_2305_07013.uniqueInfoMZY_eq_zero_of_markovChain_in_deltaP`,
  `Papers.arxiv_2305_07013.uniqueInfoMZY_eq_zero_of_isBlackwellSufficient`
- **Lemma 2 — Generator posterior independence of $M$** (Section III-B, Lemma 2; Appendix A-B;
  `PoissonPosterior.lean`):
  `Papers.arxiv_2305_07013.cond_generatorPoissonMeasure_scaledGenRate_eq`,
  `Papers.arxiv_2305_07013.posteriorGenKernel_comp_poissonChannelKernel_of_nonneg`,
  `Papers.arxiv_2305_07013.isMarkovChainMYZ_jointGenObsMeasure`,
  `Papers.arxiv_2305_07013.isMarkovChainMYZ_jointGenObsMeasure_of_le_zero`
- **Lemma 5 & Lemma 3 — Single-degree and multi-degree independent Poisson thinning** (Section III-B,
  Lemma 3; Appendix A-C, Lemma 5; `PoissonThinning.lean`):
  `Papers.arxiv_2305_07013.bind_pi_poissonMeasure_indepPoissonThinKernel`,
  `Papers.arxiv_2305_07013.indepPoissonThin_mem_deltaP`,
  `Papers.arxiv_2305_07013.indepPoissonThin_mem_deltaP_of_pos_support`,
  `Papers.arxiv_2305_07013.blockPoissonThin_mem_deltaP`,
  `Papers.arxiv_2305_07013.finBlockPoissonThin_mem_deltaP`
- **Theorem 1 — Vanishing unique information in dependent Poisson systems** (Section III-B,
  Theorem 1; `PoissonSystem.lean`):
  `Papers.arxiv_2305_07013.poissonDegradation_mem_deltaP_and_uniqueInfoMZY_eq_zero`,
  `Papers.arxiv_2305_07013.uniqueInfoMZY_eq_zero_of_isPoissonBroadcast`,
  `Papers.arxiv_2305_07013.isBlackwellSufficient_poissonChannelKernelNNReal`,
  `Papers.arxiv_2305_07013.pid_atoms_of_isPoissonBroadcast`
- **Corollary 1 — Independent Poisson channels & dependent non-vacuity** (Section III-B,
  Corollary 1; `PoissonCorollary.lean`):
  `Papers.arxiv_2305_07013.cor_indep_poisson_uniqueInfoMZY_eq_zero`,
  `Papers.arxiv_2305_07013.cor_indep_poisson_uniqueInfoMYZ_eq_zero`,
  `Papers.arxiv_2305_07013.cor_indep_poisson_ui_zero_or`,
  `Papers.arxiv_2305_07013.counterexample_cor_indep_poisson_lt`,
  `Papers.arxiv_2305_07013.dependentBivariatePoissonWitness`
- **Lemma 4 — Multinomial sub-vector thinning** (Section IV, Lemma 4; Appendix A-D;
  `MultinomialThinning.lean`):
  `Papers.arxiv_2305_07013.bind_multinomialMeasure_multinomialThinKernel`,
  `Papers.arxiv_2305_07013.bind_multinomialMeasure_map_prefixProj`,
  `Papers.arxiv_2305_07013.not_bind_multinomialMeasure_unreplenished_eq`
- **Theorem 2 — Vanishing unique information & zero-UI disjunction in multinomial systems**
  (Section IV, Theorem 2; `MultinomialSystem.lean`):
  `Papers.arxiv_2305_07013.uniqueInfoMZY_multinomial_eq_zero`,
  `Papers.arxiv_2305_07013.isBlackwellSufficient_multinomialChannelKernel`,
  `Papers.arxiv_2305_07013.uniqueInfoMZY_eq_zero_or_uniqueInfoMYZ_eq_zero_multinomial`,
  `Papers.arxiv_2305_07013.brojaPID_multinomial_of_minSimplexWeight_le`,
  `Papers.arxiv_2305_07013.multinomialBroadcastMeasure_three_two_nonvacuity`

## Formalization Notes

The notes below record compiled mathematical statements or intermediate formulas in Chaitanya
Goswami, Amanda Merkley, and Pulkit Grover, *Computing Unique Information for Poisson and
Multinomial Systems*, `arXiv:2305.07013v1` (`Computing_UI_poisson_multinomial.tex`), that do not
hold literally as typeset under the paper's standing assumptions, together with the corresponding
formalized counterexamples and amended statements in `Papers/arxiv_2305_07013/`.

---

### 1. Reversed SNR Inequality in Corollary 1

- **Compiled location**: Section III-B, Corollary 1 (`\label{cor:ui_indep_poisson}`,
  `Computing_UI_poisson_multinomial.tex`, lines 602–608, using macro `\myleq` defined at line 74).
- **Literal statement in `arXiv:2305.07013v1`**: For conditionally independent Poisson channels
  ($d_1' = d_2' = 1$), Corollary 1 displays the hypothesis
  $$\sum_{i=1}^{d_1} \gamma_i^{\mathbf{Y}} \myleq \sum_{i=1}^{d_2} \gamma_i^{\mathbf{Z}},$$
  where `\myleq` expands to `<`, and concludes $UI(M; \mathbf{Z} \setminus \mathbf{Y}) = 0$ by
  specializing Theorem 1 (`\label{theorem:1:poisson_depend}`, eq. (18), line 544).
- **Note**: Theorem 1 requires the opposite inequality
  $\sum_{i=1}^{d_1} \gamma_i^{\mathbf{Y}} \ge \sum_{i=1}^{d_2} \gamma_i^{\mathbf{Z}}$ in order for
  $\mathbf{Z}$ to be a stochastically degraded version of $\mathbf{Y}$ (matching the accompanying
  prose at lines 610–612). When $\sum_{i=1}^{d_1} \gamma_i^{\mathbf{Y}} <
  \sum_{i=1}^{d_2} \gamma_i^{\mathbf{Z}}$, $\mathbf{Z}$ has strictly higher total SNR than
  $\mathbf{Y}$, so $UI(M; \mathbf{Y} \setminus \mathbf{Z}) = 0$ while
  $UI(M; \mathbf{Z} \setminus \mathbf{Y})$ can be strictly positive.
- **Formalized counterexample**: `Papers.arxiv_2305_07013.counterexample_cor_indep_poisson_lt`
  (`PoissonCorollary.lean`) constructs a positive scalar message $M \sim \frac{1}{2}\delta_1 +
  \frac{1}{2}\delta_2$ ($P(M \le 0) = 0$) with $d_1 = 1, d_2 = 2, d_1' = d_2' = 1$,
  $\gamma^{\mathbf{Y}} = (1)$, and $\gamma^{\mathbf{Z}} = (1, 1)$, satisfying
  $\sum_{i=1}^{d_1} \gamma_i^{\mathbf{Y}} = 1 < 2 = \sum_{i=1}^{d_2} \gamma_i^{\mathbf{Z}}$ and
  $I(M; \mathbf{Y}, \mathbf{Z}) < \infty$, and proves $UI(M; \mathbf{Z} \setminus \mathbf{Y}) > 0$.
- **Formalized repairs**:
  - `Papers.arxiv_2305_07013.cor_indep_poisson_uniqueInfoMZY_eq_zero` (`PoissonCorollary.lean`):
    $\sum_{i=1}^{d_2} \gamma_i^{\mathbf{Z}} \le \sum_{i=1}^{d_1} \gamma_i^{\mathbf{Y}} \implies
    UI(M; \mathbf{Z} \setminus \mathbf{Y}) = 0$.
  - `Papers.arxiv_2305_07013.cor_indep_poisson_uniqueInfoMYZ_eq_zero` (`PoissonCorollary.lean`):
    $\sum_{i=1}^{d_1} \gamma_i^{\mathbf{Y}} \le \sum_{i=1}^{d_2} \gamma_i^{\mathbf{Z}} \implies
    UI(M; \mathbf{Y} \setminus \mathbf{Z}) = 0$.

---

### 2. Full-Tuple vs. $(k_2 - 1)$-Prefix Representation in Lemma 4

- **Compiled location**: Section IV, Lemma 4 (`\label{lemma:multinom_conditional}`,
  `Computing_UI_poisson_multinomial.tex`, lines 621–631) and Appendix A-D
  (`\label{appx:proof-lemma-multinomial}`, lines 1252–1323), relative to Section II-A, eq. (8)
  (`\label{eq:poisson:multinomial_defn}`, lines 361–370).
- **Literal statement in `arXiv:2305.07013v1`**: Section II-A, eq. (8), defines a $d$-class
  multinomial random vector on full $d$-tuples $\mathbf{k} \in \mathbb{N}_0^d$ summing to $n$
  ($\sum_{i=1}^d k_i = n$). Lemma 4 states that if $Y \sim \mathrm{Multinomial}(\mathbf{y}; n,
  \mathbf{p})$ and $Z \mid Y \sim \mathrm{Multinomial}(\mathbf{z}; \sum_{j \in \mathcal{I}} Y_j,
  \mathbf{q})$, then $Z \sim \mathrm{Multinomial}(\mathbf{z}; n, \mathbf{q}^*)$.
- **Note**: On full $k_2$-tuples $\mathbf{z} = (z_1, \dots, z_{k_2}) \in \mathbb{N}_0^{k_2}$,
  the conditional distribution $\mathrm{Multinomial}(\sum_{j \in \mathcal{I}} Y_j, \mathbf{q})$ is
  supported on $\sum_{i=1}^{k_2} z_i = \sum_{j \in \mathcal{I}} Y_j$, whereas
  $\mathrm{Multinomial}(n, \mathbf{q}^*)$ is supported on $\sum_{i=1}^{k_2} z_i = n$; whenever
  $\mathcal{I} \subsetneq [k_1]$, $n \ge 1$, and $\sum_{j \notin \mathcal{I}} p_j > 0$, the event
  $\sum_{j \in \mathcal{I}} Y_j < n$ has positive probability, so the two full-tuple distributions
  have distinct supports. In Appendix A-D (lines 1254, 1260, and 1313–1320), the proof treats a
  $k_2$-class multinomial through its $(k_2 - 1)$ free prefix counts $(z_1, \dots, z_{k_2 - 1})$,
  leaving the $k_2$-th count implicit ($z_{k_2} = \sum_{j \in \mathcal{I}} y_j - z_s$ inside
  $Z \mid Y$, and $z_{k_2} = n - z_s$ in the marginal of $Z$). On full $k_2$-tuples, routing the
  unsampled counts $\sum_{j \notin \mathcal{I}} Y_j = n - \sum_{j \in \mathcal{I}} Y_j$ (which
  depend only on $Y$) into the $k_2$-th class reconciles both representations and yields Theorem 2
  verbatim.
- **Formalized counterexample**:
  `Papers.arxiv_2305_07013.not_bind_multinomialMeasure_unreplenished_eq`
  (`MultinomialThinning.lean`) shows for $n = 1$, $k_1 = k_2 = 2$, $\mathbf{p} = \mathbf{q} =
  (1/2, 1/2)$, and $\mathcal{I} = \{0\}$ that the unreplenished full-tuple bind assigns probability
  $1/2$ to $(0, 0)$, whereas $\mathrm{Multinomial}(1, \mathbf{q}^*)$ assigns probability $0$ to
  $(0, 0)$.
- **Formalized repairs**:
  - `Papers.arxiv_2305_07013.bind_multinomialMeasure_map_prefixProj`
    (`MultinomialThinning.lean`): the $(k_2 - 1)$-prefix marginal of the unreplenished conditional
    multinomial equals the $(k_2 - 1)$-prefix marginal of $\mathrm{Multinomial}(n, \mathbf{q}^*)$.
  - `Papers.arxiv_2305_07013.bind_multinomialMeasure_multinomialThinKernel`
    (`MultinomialThinning.lean`): routing $\sum_{j \notin \mathcal{I}} Y_j$ into class $k_2$ gives
    exact equality with $\mathrm{Multinomial}(n, \mathbf{q}^*)$ on full $k_2$-tuples.

---

### 3. Omitted Minus Sign in Generator PMF Formula

- **Compiled location**: Appendix B, eq. (85) (`\label{eq:pmf:2}`,
  `Computing_UI_poisson_multinomial.tex`, line 1332).
- **Literal statement in `arXiv:2305.07013v1`**: Equation (85) writes the joint
  PMF of the independent generator vector $\mathbf{K}^g$ as
  $$P(\mathbf{K}^g = \mathbf{k}^g) = \prod_{j=1}^{d'} \prod_{(i_1,\dots,i_j) \in \mathbb{A}_j^d}
    e^{\lambda_{i_1,\dots,i_j}} \frac{\lambda_{i_1,\dots,i_j}^{k_{i_1,\dots,i_j}^g}}{k_{i_1,\dots,i_j}^g!},$$
  omitting the minus sign in $e^{-\lambda_{i_1,\dots,i_j}}$ (the immediately following eq. (86),
  `\label{eq:pmf:4}` at line 1340, uses the intended factor $e^{-\mathbf{1}^T \boldsymbol{\Lambda}}$).
- **Formalized counterexample**:
  `Papers.arxiv_2305_07013.generatorPoissonMeasure_real_singleton_ne_pos_exp`
  (`MultivariatePoisson.lean`) proves that for $d = d' = 1$, $\lambda_1 = 1 > 0$, and $k^g = 0$, the
  generator PMF equals $e^{-1} \ne e^{1}$.
- **Formalization**: `Papers.arxiv_2305_07013.generatorPoissonMeasure_real_singleton`
  (`MultivariatePoisson.lean`) proves the product formula with $e^{-\lambda_\alpha}$.

---

### 4. Boundary Division and Monotonicity Step in Theorem 2 Proof (`\label{theorem:multinom_pid}`, eqs. (21), (23)–(24))

- **Compiled location**: Section IV, proof of Theorem 2 (`\label{theorem:multinom_pid}`,
  `Computing_UI_poisson_multinomial.tex`, lines 645–657).
- **Literal statement in `arXiv:2305.07013v1`**: The proof defines
  $$\mathbf{p}_Z^* = \left[\frac{p_{z_1}}{\sum_{i \in I_Y^-} p_{y_i}} \ \dots \
    \frac{p_{z_{s_z - 1}}}{\sum_{i \in I_Y^-} p_{y_i}} \
    1 - \frac{\sum_{i = 1}^{s_z - 1} p_{z_i}}{\sum_{i \in I_Y^-} p_{y_i}}\right]^T$$
  and argues via eqs. (23)–(24) (lines 654–656) that
  $$\min_{i \in I_Z} p_{z_i} \ge \min_{i \in I_Y} p_{y_i}
    \implies \sum_{i \in I_Y^-} p_{y_i} \ge \sum_{i \in I_Z^-} p_{z_i} \ge p_{z_i}, \; \forall i \in I_Z
    \implies 1 \ge \frac{p_{z_i}}{\sum_{i \in I_Y^-} p_{y_i}} \ge 0, \; \forall i \in I_Z.$$
- **Note**:
  1. When $s_Y = 1$, $I_Y^- = \emptyset$, so $\sum_{i \in I_Y^-} p_{y_i} = 0$ and the quotient
     definition in eq. (21) divides by zero (yielding $1 - 0/0$).
  2. When $s_Z = 1$ ($I_Z^- = \emptyset$, $\mathbf{p}_Z = (1)$), $\sum_{i \in I_Z^-} p_{z_i} = 0 < 1 = p_{z_1}$, so both $\sum_{i \in I_Z^-} p_{z_i} \ge p_{z_1}$ in eq. (23) and $1 \ge p_{z_1} / \sum_{i \in I_Y^-} p_{y_i}$ in eq. (24) fail even when $s_Y = 2$ and $\sum_{i \in I_Y^-} p_{y_i} > 0$.
  The inequality that holds for all $s_Y, s_Z \ge 1$ and directly makes $\mathbf{p}_Z^*$ a valid
  probability simplex vector is instead $\sum_{i = 1}^{s_z - 1} p_{z_i} \le \sum_{i \in I_Y^-} p_{y_i}$
  (with $\mathbf{p}_Z^* = (1)$ when $s_Y = 1$), so Theorem 2 itself remains true for all
  $s_Y, s_Z \ge 1$.
- **Formalized counterexample**:
  `Papers.arxiv_2305_07013.not_sum_nonMinClassFinset_ge_weights_one` (`MultinomialSystem.lean`)
  proves that at $s_Y = 2, s_Z = 1$, $\mathbf{p}_Y = (1/2, 1/2)$, and $\mathbf{p}_Z = (1)$, both
  $\min_i p_{Y,i} \le \min_i p_{Z,i}$ and $\sum_{j \in I_Y^-} p_{Y,j} > 0$ hold while both eq. (23)
  and eq. (24) fail.
- **Formalized repairs**:
  - `Papers.arxiv_2305_07013.sum_erase_lastClassIdx_le_sum_nonMinClassFinset`
    (`MultinomialSystem.lean`): proves $\sum_{i = 1}^{s_Z - 1} p_{Z,i} \le \sum_{j \in I_Y^-} p_{Y,j}$
    for all $s_Y, s_Z \ge 1$.
  - `Papers.arxiv_2305_07013.rescaledTargetSimplex` (`MultinomialSystem.lean`): handles the
    $\sum_{j \in I_Y^-} p_{Y,j} = 0$ case cleanly and validates
    `uniqueInfoMZY_multinomial_eq_zero` for all $s_Y, s_Z \ge 1$.

## Source & Attribution

- **Title**: *Computing Unique Information for Poisson and Multinomial Systems*
- **Author(s)**: Chaitanya Goswami, Amanda Merkley, Pulkit Grover
- **Copyright**: Copyright © 2023 Chaitanya Goswami, Amanda Merkley, Pulkit Grover (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07013 (`arXiv:2305.07013v1`); arXiv cs.IT / math.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. Mathematical statements and proofs were translated into Lean 4, and typographical or representational adjustments noted in `## Formalization Notes` were incorporated alongside formal counterexamples. No endorsement by or affiliation with the original authors or copyright holders is implied.

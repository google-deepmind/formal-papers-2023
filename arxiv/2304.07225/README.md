# Distributed Detection of ARMA Signals (`arXiv:2304.07225v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of João Domingos and João Xavier, *"Distributed detection of ARMA signals"*
(`arXiv:2304.07225v1`).

## Formalization Notes

Source: João Domingos and João Xavier, *"Distributed detection of ARMA signals"*,
`arXiv:2304.07225v1`.

Every item below records a mathematical discrepancy in the source preprint under the paper's
standing assumptions, paired with a compiling counterexample on canonical carriers and a proved
amended statement in `Papers/arxiv_2304_07225/SourceErrata.lean`.

---

### 1. Section II-B (ARMA Filters): Transposed $\mathcal{Z}$-Domain ARMA Transfer Ratio

- **Source location**: Section II-B (*ARMA filters*), comparing the time-domain $\mathrm{ARMA}(p, q)$
  recursion with its displayed $\mathcal{Z}$-domain representation.
- **Source statement**: The time-domain $\mathrm{ARMA}(p, q)$ recursion is defined as
  $$y(k) = \sum_{j=1}^p b(j)\,y(k-j) + x(k) + \sum_{j=1}^q a(j)\,x(k-j),$$
  and the immediately following display writes its $\mathcal{Z}$-domain representation as
  $$Y(z^{-1}) = \frac{1 - \sum_{j=1}^q b(j)\,z^{-j}}{1 + \sum_{j=1}^p a(j)\,z^{-j}}\,X(z^{-1}).$$
- **Note**: Multiplying the time-domain recursion by $z^{-k}$ and summing over $k \ge 0$ yields
  $\left(1 - \sum_{j=1}^p b(j)\,z^{-j}\right) Y(z^{-1}) =
  \left(1 + \sum_{j=1}^q a(j)\,z^{-j}\right) X(z^{-1})$, so the $\mathcal{Z}$-domain display
  inverts the ratio and swaps the summation limits $p$ and $q$. For $p = q = 1$, $b(1) = 1/2$,
  $a \equiv 0$, unit impulse input $x = \delta$, and $z = 2$, the time-domain recursion produces
  $y(k) = (1/2)^k$ with $Y(2^{-1}) = 4/3$, whereas the displayed right-hand side evaluates to
  $3/4 \ne 4/3$.
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2304_07225.erratum1_arma_zTransform_eq274_counterexample`
  - Amended identities: `Papers.arxiv_2304_07225.erratum1_arma_zTransform_repaired_complex`,
    `Papers.arxiv_2304_07225.erratum1_arma_zTransform_repaired`, and
    `Papers.arxiv_2304_07225.arLagPoly_mul_powerSeries_armaRec`.

---

### 2. Section III-B (Assumption 3) and Section VI-B (Theorem 4): Swapped Noise Filter Orders $p_i$ and $q_i$

- **Source location**: Section III-B, Assumption 3 (rational $\mathcal{Z}$-transform of the whitened
  signal) and Section VI-B (the matching whitened-signal $\mathcal{Z}$-transform display used in
  Theorem 4).
- **Source statement**: With the Section III-A noise recursion having autoregressive order $p_i$
  (coefficients $a_i(1), \dots, a_i(p_i)$) and moving-average order $q_i$ (coefficients
  $b_i(1), \dots, b_i(q_i)$) and the Theorem 2 whitening filter of Section V-C, the displays in
  Assumption 3 and Section VI-B write the $\mathcal{Z}$-transform of $\widehat{\theta}_i(k)$ as
  $$\widehat{\Theta}_i(z^{-1}) = \frac{A}{\sigma}
    \frac{1 - \sum_{j=1}^{q_i} a_i(j)\,z^{-j}}{1 + \sum_{j=1}^{p_i} b_i(j)\,z^{-j}}
    \frac{1 + \sum_{j=1}^{\bar q_i} \bar b_i(j)\,z^{-j}}{1 - \sum_{j=1}^{\bar p_i} \bar a_i(j)\,z^{-j}},$$
  with pole count $P_i = p_i + \bar p_i$ and zero count $Q_i = q_i + \bar q_i$.
- **Note**: By Theorem 2 (Section V-C), the whitening filter sums $b_i(j)$ up to $q_i$ on
  the autoregressive side of $\widehat{\theta}_i$ and sums $a_i(j)$ up to $p_i$ on the input side
  $\theta_i$, so the actual transfer function sums $a_i(j)$ up to $p_i$ in the numerator and sums
  $b_i(j)$ up to $q_i$ in the denominator (giving unreduced denominator degree $q_i + \bar p_i$ and
  numerator degree $p_i + \bar q_i$ when $p_i \ne q_i$). For $N = 1$, $A = \sigma = 1$, $p_0 = 1$
  ($a_0(1) = 1/5$), $q_0 = 2$ ($b_0(1) = 2/3$, $b_0(2) = 1/12$), $\bar p_0 = 3$ with denominator
  $(1 - z^{-1})(1 - \tfrac{1}{3}z^{-1})(1 - \tfrac{1}{4}z^{-1})$, and $\bar q_0 = 0$, the
  Assumption 3 display satisfies all stated conditions of Assumption 3 and predicts dominant residue
  $r_{0,1} = 24/25$ at $z = 1$ (energy slope $(24/25)^2$), whereas the actual whitened signal has
  Cesàro energy limit
  $\lim_{k \to \infty} \frac{1}{k+1}\sum_{m=0}^k \widehat{\theta}_0(m)^2 = (32/35)^2 \ne (24/25)^2$.
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2304_07225.erratum2_whitened_transfer_eq415_counterexample`
  - Repaired transfer polynomials and Theorem 4: `Papers.arxiv_2304_07225.rawWhitenedDenom`,
    `Papers.arxiv_2304_07225.rawWhitenedNum`,
    `Papers.arxiv_2304_07225.rawWhitenedDenom_mul_powerSeries_whitenedSignal`,
    `Papers.arxiv_2304_07225.theorem4_single_agent_energy_regimeA`, and
    `Papers.arxiv_2304_07225.theorem4_single_agent_energy_regimeB`.

---

### 3. Section III-B (Assumption 1) and Section VI-A (Theorem 3): Equal-Time vs. Process-Level Spatial Independence

- **Source location**: Section III-B, Assumption 1 (*Noise is spatially independent*) and
  Section VI-A, Theorem 3 (together with the whitened-observation independence step in its proof).
- **Source statement**: Assumption 1 requires that for each fixed time instant $k$, the vector
  $n(k) = (n_1(k), \dots, n_N(k))$ has independent components across agents, and Theorem 3 invokes
  only Assumptions 1 and 2 (explicitly noting that Assumption 3 is not used) to conclude that the
  whitened sequence $(\widehat{y}(k))_{k \ge 0}$ is uncorrelated across time and agents and that
  $-\log \mathbb{P}_{F,i}(k) / (k + 1) \to \alpha / 8$ in regime (a).
- **Note**: Pointwise-in-$k$ independence of $(n_1(k), \dots, n_N(k))$ allows cross-agent
  lagged dependence such as $n_1(k) = \omega(k + 1)$ and $n_2(k) = \omega(k)$ for i.i.d.
  $\omega(m) \sim \mathcal{N}(0, 1)$. On $N = 2$ with complete graph $G = K_2$, equal-averaging
  consensus matrix $W = \frac{1}{2}\mathbf{1}\mathbf{1}^T$, constant signal $\theta_i(k) = 1$, and
  threshold $\gamma = 0$, each agent's noise trajectory is locally white Gaussian
  ($\pmb{\Sigma}_i(k) = I_{k+1}$), equal-time spatial independence holds at every $k$, Assumption 2
  holds, and $\|\widehat{\pmb{\theta}}(k)\|^2 = 2(k + 1)$ ($\alpha = 2$), yet the false-alarm decay
  rate is $\lim_{k \to \infty} -\log \mathbb{P}_{F,1}(k) / (k + 1) = 1/8 \ne \alpha / 8 = 1/4$.
  Independence of the full agent noise processes $(n_i(\cdot))_{i=1}^N$ across agents (which holds
  automatically when the Section III-A ARMA noise filters are driven by independent white Gaussian
  noise across agents) repairs the whitened-noise covariance identity and Theorem 3.
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2304_07225.erratum3_equal_time_spatial_indep_counterexample`
  - Amended hypothesis, ARMA satisfaction, and Theorem 3:
    `Papers.arxiv_2304_07225.HasSpatiallyIndepGaussianNoise`,
    `Papers.arxiv_2304_07225.armaNoiseSeq_hasSpatiallyIndepGaussianNoise`, and
    `Papers.arxiv_2304_07225.theorem3_rcd_asymptotic_performance`.

---

### 4. Section VI-A (Lemma 1 and $H_1$-Mean/Covariance Recursions) vs. Appendix Proof of Lemma 1: Recursion Indexing at $k = 0$

- **Source location**: Section VI-A (the $H_1$-mean and covariance recursions for $l(k)$ in the
  proof of Theorem 3, and Lemma 1) and the Appendix (proof of Lemma 1).
- **Source statement**: Lemma 1 writes $v(k + 1) = \mathcal{W} v(k) + u(k)$ for $k \ge 0$ "(with
  $v(-1) = 0$)" without constraining $v(0)$, and the Section VI-A $H_1$-mean recursion writes
  $\mu(k + 1) = W \mu(k) + \frac{1}{2}\widehat{\Theta}(k)^2 \mathbf{1}$ (and analogously for the
  covariance recursion $\Omega(k + 1)$). Meanwhile, the Appendix proof of Lemma 1 writes
  $\overline{v}(k) = \overline{v}(k - 1) + \mathbf{1}_n^T u(k) / \sqrt{n}$ with
  $\overline{v}(-1) = v(-1) = 0$, corresponding to $v(k) = \mathcal{W} v(k - 1) + u(k)$ for
  $k \ge 0$ (matching the Section IV RCD update $l(k) = W l(k - 1) + \eta(k)$ with $l(-1) = 0$).
- **Note**:
  1. If $v(k + 1) = \mathcal{W} v(k) + u(k)$ for $k \ge 0$ leaves $v(0)$ unconstrained, then in
     regime (b) ($f_b(k) = 1$) with $n = 1$, $\mathcal{W} = I_1$, $u(0) = 1$, $u(k + 1) = 0$
     ($\theta = 1$), and $v(0) = 1$, one has $v(k) = 2$ for all $k \ge 1$, so $v(k) / f_b(k) \to
     2 \ne \theta / n = 1$. Either the Appendix convention $v(k) = \mathcal{W} v(k - 1) + u(k)$ with
     $v(-1) = 0$ (i.e., $v(0) = u(0)$ and $v(k + 1) = \mathcal{W} v(k) + u(k + 1)$) or imposing
     $v(0) = 0$ on $v(k + 1) = \mathcal{W} v(k) + u(k)$ restores the limit $(\theta / n)\mathbf{1}_n$.
  2. Similarly, because $l(0) = \widehat{\Theta}(0)\widehat{y}(0) - \frac{1}{2}\widehat{\Theta}(0)^2
     \mathbf{1}$ has $H_1$-mean $\mu(0) = \frac{1}{2}\widehat{\Theta}(0)^2 \mathbf{1}$, step $k + 1$
     of $l(k + 1) = W l(k) + \eta(k + 1)$ satisfies $\mu(k + 1) = W \mu(k) +
     \frac{1}{2}\widehat{\Theta}(k + 1)^2 \mathbf{1}$ (and $\Omega(k + 1) = W \Omega(k) W^T +
     \widehat{\Theta}(k + 1)^2$) rather than adding $\widehat{\Theta}(k)^2$ a second time at $k = 0$.
- **Counterexample and formalization**:
  - Counterexamples: `Papers.arxiv_2304_07225.erratum4_lemma1_unconstrained_init_counterexample`
    and `Papers.arxiv_2304_07225.erratum4_rcd_mean_eq803_mismatch`
  - Amended statements: `Papers.arxiv_2304_07225.lemma1_consensus_recursion`,
    `Papers.arxiv_2304_07225.lemma1_consensus_recursion_zero_init`,
    `Papers.arxiv_2304_07225.erratum4_rcd_mean_repaired`,
    `Papers.arxiv_2304_07225.rcdWGN_H1_vecMean`, and
    `Papers.arxiv_2304_07225.rcdWGN_H1_vecCov`.

## Source & Attribution

- **Title**: *Distributed detection of ARMA signals*
- **Author(s)**: João Domingos, João Xavier
- **Copyright**: Copyright © 2023 João Domingos, João Xavier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.07225 (`arXiv:2304.07225v1`); arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All declarations live in `namespace Papers.arxiv_2304_07225` and are verified under **standard
Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms, external
megatheorems, or unproved conjecture hypotheses.

- **Formalized analytical content**:
  - **Section II (Preliminaries)**: one-sided complex $\mathcal{Z}$-transforms, region of absolute
    convergence, simple-pole partial fraction decomposition and residue limits, causal
    $\mathrm{ARMA}(p, q)$ time-domain recursions, and lag-polynomial formal power series.
  - **Sections III–IV (Problem formulation & extended RCD)**: multi-agent binary hypothesis testing
    ($H_0$ vs. $H_1$) with ARMA signals and temporally correlated ARMA Gaussian noise, connected
    communication graphs and symmetric consensus weight matrices, and the running consensus
    detector (RCD) state recursion and threshold decision rule.
  - **Section V (Recursive Cholesky & constant-memory ARMA whitening)**: single-agent quadratic
    log-likelihood ratio equivalence and Cholesky horizon nesting, **Theorem 1** (recursive bordered
    matrix representation of the Cholesky factor $\pmb{L}_i(k) = \sigma (I_{k+1} -
    \pmb{A}_i(k))^{-1} \pmb{B}_i(k)$ and positive definiteness of $\pmb{\Sigma}_i(k)$), and
    **Theorem 2** (exact equivalence between $\pmb{L}_i(k)^{-1}\pmb{z}_i(k)$ and the
    constant-memory causal $\mathrm{ARMA}(p_i, q_i)$ whitening filter, including exact noise
    whitening).
  - **Section VI & Appendix (Asymptotic detection analysis)**: Gaussian law and mean/covariance
    recursions of $l(k)$ under $H_0$ and $H_1$, **Lemma 1** (asymptotic consensus recursion via
    contracting $\limsup$ and Kronecker-product eigendecomposition), **Lemma 2** (logarithmic
    Gaussian $Q$-function tail asymptotics via Mills-ratio bounds), **Theorem 3** (asymptotic
    false-alarm and miss rates $\beta_F, \beta_M$ in exponential-decay regime (a) and error-floor
    regime (b), threshold $\gamma \to \pm\infty$ limits, and $N = 1$ Chernoff-exponent
    specialization), **Theorem 4** (single-agent asymptotic whitened signal energy in critical
    $\rho_i = 1$ and subcritical $\rho_i < 1$ pole regimes), network aggregation $\rho = \max_i
    \rho_i$ with $\alpha > 0$, and **Section VI-C** weakly informative agent muting invariance in
    regime (a) versus strict floor degradation in regime (b).
  - **Section VII (Xiao–Boyd Laplacian consensus & DC-level ARMA(1,1) regimes)**: proof that the
    Laplacian distributed averaging matrix $W = I_N - (\lambda_2 + \lambda_N)^{-1}\mathcal{L}$
    satisfies Assumption 2 on every connected simple graph with $N \ge 2$, analytical derivation of
    both Section VII-A (regime (a) exponential decay rate $A^2 / (8\sigma^2)$) and Section VII-B
    (regime (b) error floor $\mathcal{Q}(\sqrt{\alpha}/2)$ with $\alpha = \sum_{i=1}^N
    \frac{A^2}{\sigma^2}(1 - b_i^2)^{-1}$), and unconditional $N = 3$ non-complete path-graph
    witnesses inhabiting all model hypotheses.
- **Empirical boundary**: Monte Carlo sample averages and empirical trajectory plots (Figures 1–3 in
  Section VII) are numerical illustrations; every analytical formula and asymptotic limit in Section VII
  is proved formally.
- **Source discrepancies**: Four mathematical discrepancies in `arXiv:2304.07225v1` (transposed
  $\mathcal{Z}$-transform ratio in Section II-B, swapped orders $p_i \leftrightarrow q_i$ in
  Section III-B Assumption 3 and Section VI-B, equal-time vs. process-level spatial independence in
  Assumption 1 / Theorem 3, and $k = 0$ recursion indexing in Lemma 1 and the Section VI-A
  $H_1$-mean/covariance recursions) are documented in `## Formalization Notes` alongside
  compiling counterexamples and amended theorems in `Papers/arxiv_2304_07225/SourceErrata.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2304_07225/Defs.lean` | Core ARMA recursions, lag polynomials, `TimeScaling`, `HasEnergyGrowth`, `Assumption2`, Cholesky whitening, RCD dynamics, and `IsReducedARMATransfer` |
| `Papers/arxiv_2304_07225/CholeskyARMA.lean` | Bordered AR/MA matrices, **Theorem 1** (recursive Cholesky factorization), process-level ARMA Gaussian noise independence, and **Theorem 2** (constant-memory ARMA whitening filter & formal power series transfer) |
| `Papers/arxiv_2304_07225/GaussianWhitening.lean` | Cholesky leading-principal nesting, Section V-A single-agent LLR recursion, cumulative network energy identity, and general Gaussian innovation whitening |
| `Papers/arxiv_2304_07225/AuxLimits.lean` | Appendix contracting $\limsup$ lemma, Kronecker closure of consensus eigendecompositions, **Lemma 1**, and **Lemma 2** |
| `Papers/arxiv_2304_07225/RCDAsymptotics.lean` | Finite-horizon Gaussian laws and mean/covariance recursions under $H_0$ and $H_1$, **Theorem 3**, threshold $\gamma \to \pm\infty$ trade-offs, and $N = 1$ constant-signal specialization |
| `Papers/arxiv_2304_07225/ARMAPolesEnergy.lean` | Complex $\mathcal{Z}$-transform & ROC, simple-pole partial fraction inversion, **Theorem 4**, network energy aggregation ($\alpha > 0$), and Section VI-C weakly informative agent theorems |
| `Papers/arxiv_2304_07225/LaplacianConsensus.lean` | Xiao–Boyd Laplacian consensus matrix $W = I_N - (\lambda_2 + \lambda_N)^{-1}\mathcal{L}$ (`Assumption2`), `SimpleGraph.pathGraph 3` sparsity witness, and canonical infinite-product standard Gaussian WGN measure |
| `Papers/arxiv_2304_07225/DCLevelExample.lean` | End-to-end ARMA RCD synthesis (combining Theorems 1–4 & Section VI-C detector muting), Section VII DC-level ARMA(1,1) regimes (a) and (b), and unconditional $N = 3$ path-graph witnesses |
| `Papers/arxiv_2304_07225/SourceErrata.lean` | Compiling genuine-carrier counterexamples and sharp amended statements for all four discrepancies in `## Formalization Notes` |
| `Papers/arxiv_2304_07225/` | Top-level umbrella re-exporting all modules of the formalization |

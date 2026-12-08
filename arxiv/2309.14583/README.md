# On the Dynamic Behavior of the Network SIR Epidemic Model (`arXiv:2309.14583v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the transient and asymptotic theory of the $n$-subpopulation network
Susceptible–Infected–Recovered (SIR) ordinary differential equation model, focusing on rank-one
interaction matrices, invariants of motion, limit equilibria, Lyapunov stability, and single-node
multimodal infection curves.

## Formalization Notes

The notes below record five statement discrepancies encountered while formalizing the compiled
LaTeX source `TCNS-Revision6.tex` of **Martina Alutto, Leonardo Cianfanelli, Giacomo Como, and
Fabio Fagnani**, *"On the dynamic behavior of the network SIR epidemic model"*
(`arXiv:2309.14583v2`, <https://arxiv.org/abs/2309.14583v2>). Each item cites the exact compiled
source location, gives a mathematical explanation, provides a Lean 4 counterexample on the network
or scalar SIR system satisfying all standing model assumptions, and points to the sharp repaired
Lean 4 theorem(s).

---

### 1. Initial Susceptible Positivity in Proposition 1(v) and Single-Node Extremum / Classification Results

* **Compiled source locations (`arXiv:2309.14583v2`, `TCNS-Revision6.tex`)**:
  * Section 2, Proposition 1 (lines 242–245): for irreducible
    $A \in \mathbb{R}_+^{n \times n}$, $\gamma > 0$, and every initial state
    $(x(0), y(0)) \in \mathcal{S} = \{(x, y) \in [0, 1]^{2n} : x + y \le \mathbf{1}\}$, item (v)
    states *"if $y(0) \gneq \mathbf{0}$, then $y(t) > \mathbf{0}$ for every $t > 0$."*
  * Section 4.1, Lemma 3(v) (line 702; Appendix C, lines 1263–1280),
    Proposition 3 (lines 711–725; proof at line 744), Theorem 3(i)–(ii)
    (lines 776–790; proof at line 802), and the post-Theorem 3 global
    initial-decay observation (lines 929–930): for a connected rank-one interaction matrix
    $A = a b^T$ ($a > \mathbf{0}$, $b > \mathbf{0}$), $\gamma > 0$, and
    $(x(0), y(0)) \in \mathcal{S}$ with $y(0) \gneq \mathbf{0}$, these statements assert for every
    node $i \in \{1, \dots, n\}$ that stationary points $t \ge \bar{t}_i$ are not local minima of
    $y_i$, that $y_i$ admits at most one local minimum time $\check{t}_i \ge 0$, that $y_i$ is
    strictly decreasing on $[0, +\infty)$ when $\dot{y}_i(0) \le 0$ and $w_i(0) \le 0$, and that
    $y_i$ is strictly unimodal when $\dot{y}_i(0) = 0$ and $w_i(0) > 0$.
* **Explanation**:
  In the cited reference Mei et al. (2017, Theorem 5.2), strict entrywise positivity
  $y(t) > \mathbf{0}$ for $t > 0$ assumes $x(0) > \mathbf{0}$. When $\mathcal{S}$ permits a
  subpopulation $i$ to start completely recovered ($x_i(0) = 0$ and $y_i(0) = 0$, while
  $y_j(0) > 0$ for another node $j$), the ODE $\dot{x}_i = -x_i \sum_j A_{ij} y_j$,
  $\dot{y}_i = x_i \sum_j A_{ij} y_j - \gamma y_i$ forces $x_i(t) = 0$ and $y_i(t) = 0$
  identically for all $t \ge 0$. Consequently, $y_i(t) > 0$ fails for node $i$; every $t \ge 0$ is
  a stationary local minimum of $y_i \equiv 0$; and $y_i$ is neither strictly decreasing nor
  strictly increasing on any nondegenerate interval. (In line 802 of the proof of Theorem 3(ii),
  the stationary identity $a_i x_i(0) \bar{y}(0) = \gamma y_i(0)$ is written as
  $\gamma \bar{y}^2(0)$, masking the vanishing of $\ddot{y}_i(0) = \gamma y_i(0) w_i(0)$ when
  $x_i(0) = y_i(0) = 0$.) By contrast, Theorem 1 and Theorem 3(iii)
  hold unconditionally as stated: $y(0) \gneq \mathbf{0}$ guarantees
  $\bar{y}(t) > 0$ for all $t \ge 0$ (`Papers.arxiv_2309_14583.sirWeightedInfected_pos`), and in Theorem 3(iii) the
  strict inequality $\dot{y}_i(0) < 0$ already implies $y_i(0) > 0$ and hence
  $x_i(0) + y_i(0) > 0$.
* **Lean counterexamples**:
  * `Papers.arxiv_2309_14583.exists_counterexample_prop_basic_v` (`Papers/arxiv-2309.14583/NetworkBasic.lean`):
    on $n = 2$ with irreducible $A = \mathbf{1}\mathbf{1}^T$, $\gamma = 1$, and
    $(x(0), y(0)) = ((0, 1/2), (0, 1/2)) \in \mathcal{S}$ ($y(0) \gneq \mathbf{0}$), the unique
    global trajectory satisfies $x_1(t) = y_1(t) = 0$ for all $t \ge 0$.
  * `Papers.arxiv_2309_14583.exists_counterexample_lemma2new_v_and_coro_main_i` and
    `Papers.arxiv_2309_14583.exists_counterexample_coro_main_ii` (`Papers/arxiv-2309.14583/SingleNodeDynamics.lean`):
    connected rank-one two-node trajectories in $\mathcal{S}$ with $y(0) \gneq \mathbf{0}$ and
    $x_1(0) = y_1(0) = 0$ (including $a = (2, 2)$, $b = (1, 1)$, $\gamma = 1$,
    $x(0) = (0, 9/10)$, $y(0) = (0, 1/10)$ where $\dot{y}_1(0) = 0$ and $w_1(0) = 3/5 > 0$) for
    which $y_1(t) = 0$ for all $t \ge 0$.
* **Sharp amended statements**:
  * Proposition 1(v): `Papers.arxiv_2309_14583.infected_ne_zero_of_init_ne_zero` (unconditional persistence
    $y(0) \neq \mathbf{0} \implies y(t) \neq \mathbf{0}$ for all $t \ge 0$) and
    `Papers.arxiv_2309_14583.infected_pos_of_susceptible_pos` ($y(t) > \mathbf{0}$ for all $t > 0$ under
    $x(0) > \mathbf{0}$ and $y(0) \neq \mathbf{0}$).
  * Section 4.1: in the connected rank-one model with $y(0) \neq \mathbf{0}$, $y_i(t) > 0$ holds
    for all $t > 0$ if and only if $x_i(0) + y_i(0) > 0$ (`Papers.arxiv_2309_14583.infected_pos_of_add_pos` vs.
    `Papers.arxiv_2309_14583.infected_eq_zero_of_add_eq_zero`). Under $x_i(0) + y_i(0) > 0$, Lemma 3(v)
    (`Papers.arxiv_2309_14583.not_isLocalMinOn_infected_of_ge_turnTime`), Proposition 3(i)–(iii)
    (`Papers.arxiv_2309_14583.subsingleton_localMinOn_infected`, `Papers.arxiv_2309_14583.localMinOn_infected_bounds`,
    `Papers.arxiv_2309_14583.localMinOn_infected_eq_turnTime_zero_iff`,
    `Papers.arxiv_2309_14583.not_localMinOn_after_stationary_localMaxOn`), Theorem 3(i)–(ii)
    (`Papers.arxiv_2309_14583.infected_strictAntiOn_of_deriv_nonpos_of_logRate_nonpos`,
    `Papers.arxiv_2309_14583.infected_exists_peak_of_deriv_pos_or_zero_logRate_pos`), and the global initial-decay
    corollary (`Papers.arxiv_2309_14583.infected_strictAntiOn_forall_of_deriv_nonpos_forall`) hold in full, while
    Theorem 3(iii) (`Papers.arxiv_2309_14583.infected_strictAntiOn_or_bimodal_of_deriv_neg_of_logRate_pos`) holds
    without any additional hypothesis.

---

### 2. Disease-Free Initial Condition in Proposition 2(ii) (Scalar SIR Limit Equation)

* **Compiled source location (`arXiv:2309.14583v2`, `TCNS-Revision6.tex`)**:
  Section 2, Proposition 2(ii) (lines 258–267; Equation (5)).
* **Explanation**:
  Proposition 2 assumes $\beta > 0$, $\gamma > 0$, and $0 < x(0) \le 1 - y(0) \le 1$, introducing
  the condition $y(0) > 0$ only after item (ii) (line 272). When $y(0) = 0$ and
  $\beta x(0) > \gamma$, the state $(x(0), 0)$ is a disease-free equilibrium of
  $\dot{x} = -\beta x y$, $\dot{y} = (\beta x - \gamma) y$, so $x(t) = x(0)$ for all $t \ge 0$ and
  $x^* = \lim_{t \to +\infty} x(t) = x(0) > \gamma / \beta$ lies outside the stated interval
  $(0, \gamma / \beta]$ (whose unique root of Equation (5) is the conjugate subcritical
  branch). In the cited textbook reference Brauer, Castillo-Chavez, and Feng (2019, Chapter 2.4),
  $y(0) > 0$ is assumed throughout.
* **Lean counterexample**:
  `Papers.arxiv_2309_14583.exists_counterexample_scalarSIR_ii_zero_infected`
  (`Papers/arxiv-2309.14583/ScalarModel.lean`): for $\beta = 2$, $\gamma = 1$, and
  $(x(0), y(0)) = (1, 0)$ (satisfying $0 < 1 \le 1 - 0 \le 1$), the unique global trajectory is
  constant at $(1, 0)$, so $\lim_{t \to +\infty} x(t) = 1 \notin (0, 1/2]$.
* **Sharp amended statements**:
  `Papers.arxiv_2309_14583.scalarSIR_tendsto_unique_root_in_Ioc` (under $y(0) > 0$),
  `Papers.arxiv_2309_14583.scalarSIR_tendsto_unique_root_in_Ioc_of_pos_or_le` (under the necessary and sufficient
  condition $y(0) > 0 \lor \beta x(0) \le \gamma$), and the exact characterization
  `Papers.arxiv_2309_14583.scalarSIR_limit_mem_Ioc_iff` (`Papers/arxiv-2309.14583/ScalarModel.lean`).

---

### 3. Exponent Variable in Equation (24) (Lemma 2(i)) and Equilibrium Domain in Theorem 2(ii)

* **Compiled source locations (`arXiv:2309.14583v2`, `TCNS-Revision6.tex`)**:
  Section 3.2, Lemma 2(i) (Equation (24), lines 537–544),
  Theorem 2(ii) (lines 577–581), and Appendix B (lines 1208–1210).
* **Explanation**:
  1. Equation (24) in Lemma 2(i) prints
     $\xi = \sum_{i=1}^n b_i x_i \exp(a_i(x_i - \bar{x} - \bar{y}) / \gamma)$ with $x_i$ in place
     of $\xi$ inside the exponential, whereas Appendix B (lines 1209–1210) and the proof of
     Theorem 2(ii) (line 623) write the intended fixed-point equation
     $\xi = \sum_{i=1}^n b_i x_i \exp(a_i(\xi - \bar{x} - \bar{y}) / \gamma)$. Under the literal
     printed formula, the right-hand side is independent of $\xi$ and can exceed $\bar{x}$ on
     $\mathcal{S} \setminus \{(x, \mathbf{0}) : \tilde{x} \ge \gamma\}$, leaving no solution in
     $[0, \bar{x}]$.
  2. Theorem 2(ii) states $\lim_{t \to +\infty} x(t) = \Phi(x(0), y(0))$ for every
     $(x(0), y(0)) \in \mathcal{S}$, referencing $\varphi(x, y)$ from Lemma 2(i), whereas
     Lemma 2(i) restricts $(x, y)$ to $\mathcal{S} \setminus \{(x, \mathbf{0}): \tilde{x} \ge
     \gamma\}$ because at a supercritical equilibrium $(x, \mathbf{0}) \in \mathcal{S}$ with
     $\tilde{x} > \gamma$ the fixed-point equation admits two distinct roots in $[0, \bar{x}]$
     (while the equilibrium trajectory stays constant at $x$, corresponding to $\xi = \bar{x}$).
* **Lean counterexamples**:
  * `Papers.arxiv_2309_14583.exists_counterexample_lemma_varphi_printed_rhs`
    (`Papers/arxiv-2309.14583/InvariantsStability.lean`): on $n = 2$ with $a = (1, 1)$,
    $b = (1/4, 1/4)$, $\gamma = 1$, and $(x, y) = ((1, 1), (0, 0)) \in \mathcal{S} \setminus
    \{(x, \mathbf{0}): \tilde{x} \ge \gamma\}$ ($\tilde{x} = 1/2 < 1$, $\bar{x} = 1/2$), the
    literal printed formula evaluates to $\frac{1}{2} e^{1/2} > \frac{1}{2}$ and admits no solution
    in $[0, \bar{x}]$.
  * `Papers.arxiv_2309_14583.exists_two_fixedPoints_supercritical_equilibrium`
    (`Papers/arxiv-2309.14583/InvariantsStability.lean`): on $n = 2$ with $a = (2, 2)$,
    $b = (1, 1)$, $\gamma = 1$, and $(x, y) = ((1, 1), (0, 0)) \in \mathcal{S}$ ($\tilde{x} = 4 >
    1$), the fixed-point equation admits two distinct solutions $\xi_1 < \xi_2$ in $[0, \bar{x}]$.
* **Sharp amended statements**:
  Lemma 2(i)–(iv) is formalized for the fixed-point equation
  $\xi = \sum_{i=1}^n b_i x_i \exp(a_i(\xi - \bar{x} - \bar{y}) / \gamma)$ on
  $\mathcal{S} \setminus \{(x, \mathbf{0}) : \tilde{x} \ge \gamma\}$
  (`Papers.arxiv_2309_14583.existsUnique_sirFixedPoint_in_Icc`, `Papers.arxiv_2309_14583.sirLimitSusceptibleAgg_unique`,
  `Papers.arxiv_2309_14583.sirLimitSusceptibleAgg_eq_sirWeightedSusceptible_iff`,
  `Papers.arxiv_2309_14583.sirLimitSusceptibleAgg_eq_zero_iff`, `Papers.arxiv_2309_14583.continuousOn_sirLimitSusceptibleAgg`). Defining
  `Papers.arxiv_2309_14583.sirLimitSusceptibleAgg` to evaluate to $\bar{x}$ whenever $y = \mathbf{0}$ (which agrees
  with the unique root in $[0, \bar{x}]$ on $\tilde{x} < \gamma$) makes Theorem 2(ii)
  (`Papers.arxiv_2309_14583.tendsto_susceptible_sirLimitMap`) hold unconditionally for every initial state
  $(x(0), y(0)) \in \mathcal{S}$.

---

### 4. Initial Positivity Condition in the Turn-Time Ordering Equivalence ($\bar{t}_i \le \bar{t}_j \iff a_j \le a_i$)

* **Compiled source location (`arXiv:2309.14583v2`, `TCNS-Revision6.tex`)**:
  Section 4.1, inline observation following Equation (37) (line 685):
  *"$\bar{t}_i \le \bar{t}_j$ if and only if $a_j \le a_i$."*
* **Explanation**:
  Since $\bar{t}_k = \inf\{t \ge 0 : w_k(t) \le 0\}$ with $w_k(t) = \tilde{x}(t) - \gamma - a_k
  \bar{y}(t)$ and $\bar{y}(t) > 0$, the implication $a_j \le a_i \implies \bar{t}_i \le \bar{t}_j$
  holds unconditionally. However, when $w_j(0) \le 0$ and $a_i < a_j$, one also has
  $w_i(0) \le 0$ or $w_j(0) \le 0$; in particular, whenever both $w_i(0) \le 0$ and
  $w_j(0) \le 0$, both infima evaluate to $\bar{t}_i = \bar{t}_j = 0$ even when $a_i < a_j$. When
  $w_j(0) > 0$ (equivalently $\bar{t}_j > 0$), the full equivalence
  $\bar{t}_i \le \bar{t}_j \iff a_j \le a_i$ holds.
* **Lean counterexample**:
  `Papers.arxiv_2309_14583.exists_counterexample_turnTime_le_iff_nonpos`
  (`Papers/arxiv-2309.14583/SingleNodeDynamics.lean`): on $n = 2$ with $a = (1, 2)$, $b = (1, 1)$,
  $\gamma = 3$, and $(x(0), y(0)) = ((1/2, 1/2), (1/2, 1/2)) \in \mathcal{S}$ ($y(0) \gneq
  \mathbf{0}$), one has $\bar{t}_1 = \bar{t}_2 = 0$, so $\bar{t}_1 \le \bar{t}_2$ holds while
  $a_2 = 2 \not\le 1 = a_1$.
* **Sharp amended statements**:
  `Papers.arxiv_2309_14583.sirNodeTurnTime_le_of_le` (unconditional implication $a_j \le a_i \implies \bar{t}_i \le
  \bar{t}_j$) and `Papers.arxiv_2309_14583.sirNodeTurnTime_le_iff` ($\bar{t}_i \le \bar{t}_j \iff a_j \le a_i$ under
  $w_j(0) > 0$) in `Papers/arxiv-2309.14583/SingleNodeDynamics.lean`.

---

### 5. Missing Factor $\beta$ in the Logarithmic Term of the Stationary Peak Bound (Remark 8)

* **Compiled source location (`arXiv:2309.14583v2`, `TCNS-Revision6.tex`)**:
  Section 4.2, Remark 8 (lines 1104–1115, specifically lines 1109–1111).
* **Explanation**:
  Substituting the aggregate peak formula
  ($\bar{y}(\hat{t}) = 1 - \frac{\gamma}{\beta} + \frac{\gamma}{\beta}\log\frac{\gamma}{\beta
  \bar{x}(0)}$) into $y_i(\hat{t}_i) \le \frac{\beta x_i(0)}{\gamma} \bar{y}(\hat{t})$ yields
  $$y_i(\hat{t}_i) \le x_i(0)\left(\frac{\beta}{\gamma} - 1 + \log\frac{\gamma}{\beta
  \bar{x}(0)}\right),$$
  whereas lines 1110–1111 print $\gamma \log\frac{\bar{x}(\hat{t})}{\bar{x}(0)}$ in place of
  $\frac{\gamma}{\beta}\log\frac{\bar{x}(\hat{t})}{\bar{x}(0)}$ and arrive at
  $x_i(0)\left(\frac{\beta}{\gamma} - 1 + \log\frac{\gamma}{\bar{x}(0)}\right)$ (omitting $\beta$
  in the denominator of the logarithm). When $0 < \gamma < \beta < 1$ is small with fixed ratio
  $\beta / \gamma > 1$, the printed right-hand side becomes strictly negative even though
  $y_i(\hat{t}_i) > 0$.
* **Lean counterexample**:
  `Papers.arxiv_2309_14583.exists_counterexample_remark_peak_bound_omitted_beta`
  (`Papers/arxiv-2309.14583/MultimodalSufficient.lean`): on $n = 3$ with
  $b = (1/6, 1/3, 1/2)$, $\beta = 1/4$, $\gamma = 1/8$, and
  $\varepsilon = \bar{\varepsilon}_1 / 2$ satisfying all hypotheses of Proposition 4,
  the stationary peak time $\hat{t}_1 > 0$ satisfies
  $\dot{y}_1(\hat{t}_1) = 0$ and $y_1(\hat{t}_1) > 0$, whereas the printed right-hand side
  $x_1(0)(\beta / \gamma - 1 + \log(\gamma / \bar{x}(0)))$ is strictly negative.
* **Sharp amended statements**:
  `Papers.arxiv_2309_14583.infected_stationary_peak_le` and `Papers.arxiv_2309_14583.sirSpecial_infected_bimodal_peak_le`
  (`Papers/arxiv-2309.14583/MultimodalSufficient.lean`), establishing the $\beta$-general upper
  bound $y_i(\hat{t}_i) \le x_i(0)\left(\frac{\beta}{\gamma} - 1 + \log\frac{\gamma}{\beta
  \bar{x}(0)}\right)$.

## Source & Attribution

* **Title**: *On the dynamic behavior of the network SIR epidemic model*
* **Authors / Creators**: Martina Alutto, Leonardo Cianfanelli, Giacomo Como, and Fabio Fagnani
* **Source e-print**: `arXiv:2309.14583v2` (`TCNS-Revision6.tex`),
  <https://arxiv.org/abs/2309.14583v2>
* **Copyright**: Copyright © 2023–2024 Martina Alutto, Leonardo Cianfanelli, Giacomo Como, and
  Fabio Fagnani, retained under the license below.
* **Source License**: Creative Commons Attribution 4.0 International (**CC BY 4.0**) —
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
* **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0, the source work is provided
  "as-is" and "as-available", without warranties or representations of any kind.
* **Modification / Adaptation Notice**: All Lean 4 files under `Papers/arxiv_2309_14583/` and
  `Papers/arxiv-2309.14583/`, together with `README.md`, constitute an
  AI-generated formal mathematical adaptation of the `arXiv:2309.14583v2` LaTeX preprint into
  Lean 4.
* **Non-Endorsement Notice**: Nothing in this formalization implies that the original authors
  endorse this adaptation or its presentation.

## Mathematical Scope & Verification Summary

Every formalizable definition, lemma, proposition, theorem, worked example, and analytical remark
in `arXiv:2309.14583v2` (`TCNS-Revision6.tex`, Sections 2–4 and Appendices A–C) is proved in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external
axiomatized pillars or unproven conjecture hypotheses. Section 1 (introductory survey and notation),
Section 5 (numerical ODE trajectory plots for five-node rank-one and four-node full-rank networks),
and Section 6 (concluding remarks) contain no formal theorems.

The continuous-time network SIR system
$$\dot{x}_i = -x_i \sum_{j=1}^n A_{ij} y_j, \qquad \dot{y}_i = x_i \sum_{j=1}^n A_{ij} y_j - \gamma y_i \qquad (i = 1, \dots, n)$$
is formalized directly as a smooth autonomous vector field `Papers.arxiv_2309_14583.networkSIRField` on
$(\mathrm{Fin}\,n \to \mathbb{R}) \times (\mathrm{Fin}\,n \to \mathbb{R})$ equipped with the
$\ell_\infty$ product norm, using `ODE.IsGlobalForwardODESol` on `[0, \infty)`, `Matrix.IsIrreducible`,
and `Matrix.perronRoot`.

## Section-to-Module Mapping

| Source Section (`TCNS-Revision6.tex`) | Lean Module | Key Formalized Results |
|:--- |:--- |:--- |
| Section 2 (Proposition 1) | `Papers/arxiv-2309.14583/NetworkBasic.lean` | `Papers.arxiv_2309_14583.networkSIRField`, `Papers.arxiv_2309_14583.sirStateSpace`, `Papers.arxiv_2309_14583.sirEquilibriumSet`, global forward existence and uniqueness (`Papers.arxiv_2309_14583.existsUnique_networkSIR_globalSol`), positive invariance (`Papers.arxiv_2309_14583.isPositivelyInvariant_sirStateSpace`), equilibrium set characterization (`Papers.arxiv_2309_14583.sirStateSpace_equilibrium_eq`), spectral instability when $\lambda_{\max}([x^*]A) > \gamma$ (`Papers.arxiv_2309_14583.not_isLyapunovStableOn_sirStateSpace_of_perronRoot_gt`, `Papers.arxiv_2309_14583.not_isLyapunovStable_of_perronRoot_gt`), susceptible monotonicity and positivity (`Papers.arxiv_2309_14583.susceptible_antitoneOn_and_pos_iff`), infected positivity (`Papers.arxiv_2309_14583.infected_pos_of_susceptible_pos`), and asymptotic convergence (`Papers.arxiv_2309_14583.exists_tendsto_sir_limit`). |
| Section 2 (Equation (4), Proposition 2) | `Papers/arxiv-2309.14583/ScalarModel.lean` | `Papers.arxiv_2309_14583.scalarSIRField`, motion invariant `Papers.arxiv_2309_14583.scalarSIRInvariant`, unique subcritical limit root in $(0, \gamma / \beta]$ (`Papers.arxiv_2309_14583.scalarSIR_tendsto_unique_root_in_Ioc`), strict decrease for $\beta x(0) \le \gamma$ (`Papers.arxiv_2309_14583.scalarSIR_infected_strictAntiOn_of_le`), and single-peak unimodality for $\beta x(0) > \gamma$ (`Papers.arxiv_2309_14583.scalarSIR_infected_exists_peak_of_gt`). |
| Section 3.1 & Appendix A (Assumption 1, Lemma 1, Theorem 1) | `Papers/arxiv-2309.14583/RankOneAggregate.lean` | Equivalence between irreducible rank-one matrices and positive outer products $A = a b^T$ (`Papers.arxiv_2309_14583.isIrreducible_and_rank_eq_one_iff`), weighted aggregates `Papers.arxiv_2309_14583.sirWeightedInfected` ($\bar{y}$), `Papers.arxiv_2309_14583.sirWeightedSusceptible` ($\bar{x}$), and `Papers.arxiv_2309_14583.sirEffectiveSusceptible` ($\tilde{x}$), aggregate ODE laws (`Papers.arxiv_2309_14583.hasDerivWithinAt_sirWeightedSusceptible`, `Papers.arxiv_2309_14583.hasDerivWithinAt_sirWeightedInfected`), strict decrease and sub-$\gamma$ limit of $\tilde{x}(t)$ (`Papers.arxiv_2309_14583.strictAntiOn_sirEffectiveSusceptible`, `Papers.arxiv_2309_14583.exists_tendsto_sirEffectiveSusceptible_lt`), and unimodality dichotomy of $\bar{y}(t)$ (`Papers.arxiv_2309_14583.strictAntiOn_sirWeightedInfected_of_le`, `Papers.arxiv_2309_14583.exists_peak_sirWeightedInfected_of_gt`). |
| Section 3.2 & Appendix B (Lemma 2, Theorem 2) | `Papers/arxiv-2309.14583/InvariantsStability.lean` | Fixed-point root `Papers.arxiv_2309_14583.sirLimitSusceptibleAgg` ($\varphi(x, y)$), uniqueness, boundary characterizations, and continuity on $\mathcal{S} \setminus \{(x, \mathbf{0}) : \tilde{x} \ge \gamma\}$ (`Papers.arxiv_2309_14583.existsUnique_sirFixedPoint_in_Icc`, `Papers.arxiv_2309_14583.continuousOn_sirLimitSusceptibleAgg`), the $n$ motion invariants `Papers.arxiv_2309_14583.sirMotionInvariant` ($h_i$), limit equilibrium map `Papers.arxiv_2309_14583.sirLimitMap` ($\Phi$) and convergence (`Papers.arxiv_2309_14583.tendsto_susceptible_sirLimitMap`), Lyapunov stability for $\tilde{x}^* < \gamma$ (`Papers.arxiv_2309_14583.isLyapunovStableOn_sirStateSpace_of_sirEffectiveSusceptible_lt`), and the rank-one stability/instability dichotomy (`Papers.arxiv_2309_14583.rankOne_stability_dichotomy`). |
| Section 4.1 & Appendix C (Lemma 3, Proposition 3, Remark 7, Theorem 3) | `Papers/arxiv-2309.14583/SingleNodeDynamics.lean` | Logarithmic infection-rate derivative `Papers.arxiv_2309_14583.sirNodeLogRate` ($w_i$), threshold times `Papers.arxiv_2309_14583.sirAggregatePeakTime` ($\hat{t}$) and `Papers.arxiv_2309_14583.sirNodeTurnTime` ($\bar{t}_i$), turn-time ordering equivalence (`Papers.arxiv_2309_14583.sirNodeTurnTime_le_iff`), uniqueness and bounds for local minima of $y_i(t)$ (`Papers.arxiv_2309_14583.subsingleton_localMinOn_infected`, `Papers.arxiv_2309_14583.localMinOn_infected_bounds`, `Papers.arxiv_2309_14583.not_localMinOn_after_stationary_localMaxOn`), post-peak regression (`Papers.arxiv_2309_14583.strictAntiOn_infected_Ici_of_aggregate_deriv_nonpos`), and the three-way single-node monotonicity classification (`Papers.arxiv_2309_14583.infected_strictAntiOn_of_deriv_nonpos_of_logRate_nonpos`, `Papers.arxiv_2309_14583.infected_exists_peak_of_deriv_pos_or_zero_logRate_pos`, `Papers.arxiv_2309_14583.infected_strictAntiOn_or_bimodal_of_deriv_neg_of_logRate_pos`). |
| Section 2 (Example 1) & Section 4.2 (Proposition 4, Remark 8) | `Papers/arxiv-2309.14583/MultimodalSufficient.lean` | Homogeneous two-node bimodality (`Papers.arxiv_2309_14583.example_multimodal_bimodal`) and explicit parameter witness $\varepsilon = 3 / 20 = 0.15$ (`Papers.arxiv_2309_14583.example_multimodal_three_twentieths_bimodal`), auxiliary threshold `Papers.arxiv_2309_14583.sirSpecialThreshold` ($\bar{\varepsilon}_i$), general sufficient conditions for three-phase bimodality under $A = \beta \mathbf{1} b^T$ (`Papers.arxiv_2309_14583.sirSpecial_infected_bimodal`), parameter nonemptiness when $b_i < \min\{\gamma / \beta, 1 - \gamma / \beta\}$ (`Papers.arxiv_2309_14583.prop_special_nonempty_of_weight_lt`), heterogeneous three-node witness (`Papers.arxiv_2309_14583.exists_concrete_fin3_bimodal_witness`), and stationary peak upper bounds (`Papers.arxiv_2309_14583.infected_stationary_peak_le`). |
